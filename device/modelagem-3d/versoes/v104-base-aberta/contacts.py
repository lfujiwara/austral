"""AA v11 wire paths in cassette coordinates, in mm. Requires NumPy."""
from pathlib import Path
import struct
import numpy as np

centers = dict(A=(8.5,24.85), B=(24.8,24.85), C=(8.5,8.55), D=(24.8,8.55))
wire = .30

def terminal(cell, top, length):
    x,y = centers[cell]
    spring = top == (cell in 'AD')
    axis = np.array(dict(A=[-1,0,0],B=[0,1,0],C=[0,-1,0],D=[1,0,0])[cell] if top else [0,np.sign(y-16),0])
    cross = np.array([-axis[1],axis[0],0])
    seat = (60.04 if top else 3.08) if spring else (58.21 if top else 4.90)
    depth = (seat-4.90 if top else 55.13)-length-wire if spring else wire
    side = -1 if top else 1
    path = []
    for t in np.linspace(0,1,241 if spring else 57):
        r = 3.13-1.49*t if spring else 1.68
        angle = t*2*np.pi*(4 if spring else .84)*(1 if cell in 'AC' else -1)
        z = seat+side*(wire/2+(depth-wire)*np.clip((t-.17)/.7,0,1))
        path.append(np.array([x,y,z])+r*(axis*np.cos(angle)+cross*np.sin(angle)))
    return path[::-1]

def routes(length):
    for key in ('AC','DB','A','B','C','D'):
        a=terminal(key[0],len(key)==1,length)
        if len(key)==2:
            b=terminal(key[1],False,length)
            u,v=[np.array([*q[-1][:2],.7]) for q in (a,b)]
            direction=(v-u)/np.linalg.norm(v-u)
            points=a+[u,u+direction,v-direction,v]+b[::-1]
        else:
            u=np.array([*a[-1][:2],68.9])
            direction=u-np.array([*centers[key],68.9])
            direction/=np.linalg.norm(direction)
            points=a+[u-[0,0,1],u,u+direction,u+direction*12]
        p=np.array(points)
        for _ in range(2):
            p=np.vstack([p[0],np.stack([.75*p[:-1]+.25*p[1:],.25*p[:-1]+.75*p[1:]],axis=1).reshape(-1,3),p[-1]])
        yield key,p

def tube(path,filename):
    unit=lambda x:x/np.linalg.norm(x)
    normal=np.array([0.,0.,1.])
    rings=[]
    for point,tangent in zip(path,np.gradient(path,axis=0)):
        u=unit(tangent)
        normal=unit(normal-u*(normal@u))
        theta=np.arange(12)[:,None]*np.pi/6
        rings.append(point+wire/2*(np.cos(theta)*normal+np.sin(theta)*np.cross(u,normal)))
    faces=[]
    for a,b in zip(rings,rings[1:]):
        for j in range(12):
            faces.extend([(a[j-1],a[j],b[j]),(a[j-1],b[j],b[j-1])])
    for j in range(1,11):
        faces.extend([(rings[0][0],rings[0][j+1],rings[0][j]),(rings[-1][0],rings[-1][j],rings[-1][j+1])])
    with filename.open('wb') as f:
        f.write(struct.pack('<80sI',b'AA v11',len(faces)))
        for a,b,c in faces:
            f.write(struct.pack('<12fH',0,0,0,*a,*b,*c,0))

if __name__=='__main__':
    for key,p in routes(50.5):
        tube(p,Path(__file__).with_name(key+'.stl'))
        print(key,round(np.linalg.norm(np.diff(p,axis=0),axis=1).sum(),2))
    for key,p in routes(48.63):
        if key in ('A','D'):
            tube(p,Path(__file__).with_name(key+'-free.stl'))
