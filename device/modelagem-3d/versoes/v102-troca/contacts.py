"""AA v11 wire paths in cassette coordinates, in mm. Requires NumPy."""
from pathlib import Path
import struct
import numpy as np

centers = dict(A=(8.5,24.85), B=(24.8,24.85), C=(8.5,8.55), D=(24.8,8.55))
wire = .30

def terminal(cell, top, length):
    x,y = centers[cell]
    spring = top == (cell in 'AD')
    axis = np.array([np.sign(x-16),0,0] if top else [0,np.sign(y-16),0])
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
    for key,top,level in [('AC',False,.7),('DB',False,.7),('CD',True,61.45),('A',True,61.45),('B',True,61.45)]:
        a=terminal(key[0],top,length)
        def bend(p):
            return np.array([*p[-1][:2],level])
        if len(key)==2:
            b=terminal(key[1],top,length)
            u,v=bend(a),bend(b)
            direction=(v-u)/np.linalg.norm(v-u)
            points=a+[u,u+direction,v-direction,v]+b[::-1]
        else:
            points=a+[np.array([a[-1][0],24.85,62.43]),
                      np.array([centers[key][0],24.85,62.43])]
        p=np.array(points)
        for _ in range(2):
            p=np.vstack([p[0],np.stack([.75*p[:-1]+.25*p[1:],.25*p[:-1]+.75*p[1:]],axis=1).reshape(-1,3),p[-1]])
        yield key,p

def dock_contact(x, height=4.42):
    # Reference wire, insertion direction +Z. Tail exits the side slit.
    points = [[x,38,67.05],[x,29,67.05]]
    for t in np.linspace(0,1,241):
        r=3.13-1.49*t
        a=8*np.pi*t
        points.append([x+r*np.sin(a),24.85+r*np.cos(a),
                       67.05-(height-wire)*np.clip((t-.17)/.7,0,1)])
    return np.array(points)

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
    for name,x in [('negative',8.5),('positive',24.8)]:
        for state,h in [('loaded',4.42),('free',6.2)]:
            tube(dock_contact(x,h),Path(__file__).with_name(name+'-'+state+'.stl'))
