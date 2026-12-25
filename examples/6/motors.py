from physics import Body
from electronics import Circuit, VoltageSource, Resistor, Inductor

def dc(load=0.18):
    c = Circuit()
    a, b, d, i = [c.new_var() for _ in range(4)]
    c.new_component(VoltageSource(12, c.gnd, a, c.new_var()))
    c.new_component(Resistor(2, a, b))
    c.new_component(Inductor(0.02, b, d, i))
    emf = VoltageSource(0, c.gnd, d, c.new_var())
    c.new_component(emf)

    dt = 0.001
    solver = c.solver(dt)
    rotor = Body(0, 0, 0.001)
    for n in range(3000):
        speed = rotor.velocity
        emf.volts = 0.1*speed
        solver.step()
        torque = 0.1*i.value
        brake = 0 if n < 1500 else load
        net = torque - 0.001*speed - brake
        rotor.push(net, dt)
        yield i.value, rotor.velocity

if __name__ == "__main__":
    history = list(dc())
    for n in [0, 33, 1499, 2999]:
        i, speed = history[n]
        print(n+1, round(i, 2), round(speed, 2))

from math import pi, cos, sin, hypot, atan2, degrees

def field(t, reverse=False):
    axes = [0, 2*pi/3, 4*pi/3]
    angle = 2*pi*50*t
    amps = [cos(angle-a) for a in axes]
    if reverse:
        amps[1], amps[2] = amps[2], amps[1]
    x = sum(i*cos(a) for i, a in zip(amps, axes))
    y = sum(i*sin(a) for i, a in zip(amps, axes))
    return amps, x, y

if __name__ == "__main__":
    for n in range(6):
        amps, x, y = field(n/300)
        direction = round(degrees(atan2(y, x))) % 360
        print([round(i, 1) for i in amps],
              round(hypot(x, y), 1), direction)
