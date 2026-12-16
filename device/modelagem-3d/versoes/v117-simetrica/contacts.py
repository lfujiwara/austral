"""Generate nominal wire centerline meshes for the 6S prototype."""
from pathlib import Path
import runpy
import sys
import numpy as np

w=Path(sys.argv[1])
w.mkdir(parents=True,exist_ok=True)
tube=runpy.run_path(str(Path(__file__).resolve().parent.parent/'v104-base-aberta'/'contacts.py'))['tube']
def end(i,dock):
 side,row=divmod(i,3)
 x,y=[8.5,24.8][side],8.55+row*16.3
 spring=((row%2==0)!=bool(side))==dock
 edge=-1 if side==0 else 1
 direction=np.array([edge,0,0]) if dock else np.array([0,1,0])
 cross=np.array([-direction[1],direction[0],0])
 seat=(60.04 if spring else 58.21) if dock else (3.08 if spring else 4.90)
 length=(4.04 if dock else 3.97) if spring else 0
 return [np.array([x,y,seat+(-1 if dock else 1)*(.15+length*np.clip((t-.17)/.7,0,1))])+(3.13-1.49*t if spring else 1.68)*(direction*np.cos(t*2*np.pi*(4 if spring else .84))+cross*np.sin(t*2*np.pi*(4 if spring else .84))) for t in np.linspace(0,1,241 if spring else 57)][::-1]
def route(path,name):
 p=np.asarray(path)
 for _ in range(2):
  p=np.vstack([p[0],np.stack([.75*p[:-1]+.25*p[1:],.25*p[:-1]+.75*p[1:]],axis=1).reshape(-1,3),p[-1]])
 tube(p,w/(name+'.stl'))
for i in range(6):
 p=end(i,True);x,y,z=p[-1];edge=-1 if i<3 else 1
 route(p+[(x,y,68.9),(x+edge*3,y,68.9),(x+edge*11,y,68.9)],f'contact-{i}')
for idx,(i,j) in enumerate([(0,1),(2,5),(4,3)]):
 p,q=end(i,False),end(j,False);x,y,z=p[-1];X,Y,Z=q[-1]
 xi=-1 if i<3 else 34.3
 xj=-1 if j<3 else 34.3
 points=[(x,y,-.93),(X,Y,-.93)]
 if i==2:points.insert(1,(16.65,(y+Y)/2,-.93))
 start,finish=np.asarray(points[0]),np.asarray(points[-1])
 u=np.asarray(points[1])-start; e=np.asarray(points[-2])-finish
 route(p+[(x,y,-.43),start,start+.45*u/np.linalg.norm(u)]+points[1:-1]+
       [finish+.45*e/np.linalg.norm(e),finish,(X,Y,-.43)]+q[::-1],f'bridge-{idx}')
