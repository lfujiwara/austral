#pragma once

#include "esphome/core/component.h"
#include "esphome/components/sensor/sensor.h"
#include "esphome/components/one_wire/one_wire.h"

namespace esphome::dallas_temp {

class DallasTemperatureSensor : public PollingComponent, public sensor::Sensor, public one_wire::OneWireDevice {
 public:
  void setup() override;
  void update() override;
  void dump_config() override;
  /// Log the ROM selected by the One-Wire search, or that none was found.
  void log_search_result();

  /// Set the resolution for this sensor.
  void set_resolution(uint8_t resolution) { this->resolution_ = resolution; }

 protected:
  uint8_t resolution_;
  uint8_t scratch_pad_[9] = {0};
  // True after a successful scratch-pad read. Used to log absence only once per gap.
  bool was_present_{false};

  /// Get the number of milliseconds we have to wait for the conversion phase.
  uint16_t millis_to_wait_for_conversion_() const;
  bool read_scratch_pad_();
  bool check_scratch_pad_();
  float get_temp_c_();
};

}  // namespace esphome::dallas_temp
