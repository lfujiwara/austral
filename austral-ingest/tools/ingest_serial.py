import argparse
import http.client
import json
import os
import re
import sys
from contextlib import closing
from urllib.parse import urlsplit


READING = re.compile(rb"\bGPIO(\d{1,2}): (?:([0-9]+\.[0-9]+) cm|no valid echo)\b")


def send_readings(lines, connection, path, token):
    headers = {"Authorization": f"Bearer {token}", "Content-Type": "application/json"}
    for line in lines:
        match = READING.search(line)
        if not match:
            continue
        pin, distance = match.groups()
        body = {
            "data_type_id": "sensor/ultrasonic_distance",
            "data": {
                "sensor_id": f"gpio{pin.decode()}",
                "distance_m": round(float(distance) / 100, 3) if distance else None,
            },
        }
        connection.request("POST", path, json.dumps(body), headers)
        response = connection.getresponse()
        response.read()
        if response.status != 204:
            raise SystemExit(f"Ingest returned HTTP {response.status}")


def main():
    parser = argparse.ArgumentParser(description="Send ultrasonic readings to Austral Ingest.")
    parser.add_argument("--port", help="Serial port. Reads stdin when omitted.")
    args = parser.parse_args()
    token = os.environ.get("INGEST_TOKEN")
    if not token:
        parser.error("Set INGEST_TOKEN")

    url = urlsplit(os.environ.get("INGEST_URL", "http://127.0.0.1:3000/ingest"))
    if url.scheme not in ("http", "https") or not url.hostname:
        parser.error("Set INGEST_URL to an HTTP or HTTPS endpoint")
    connect = http.client.HTTPSConnection if url.scheme == "https" else http.client.HTTPConnection
    with closing(connect(url.hostname, url.port, timeout=5)) as connection:
        if not args.port:
            send_readings(sys.stdin.buffer, connection, url.path or "/ingest", token)
            return

        import serial

        with serial.Serial(baudrate=115200, exclusive=True) as port:
            port.port = args.port
            port.dtr = False
            port.rts = False
            port.open()
            send_readings(port, connection, url.path or "/ingest", token)


if __name__ == "__main__":
    main()
