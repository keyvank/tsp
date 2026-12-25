from physics import Body

def go_to(target, kp, ki, kd):
    dt = 0.01
    car = Body(0, 0, 1)
    total = 0
    previous = target - car.position
    heights = []
    for i in range(3000):
        error = target - car.position
        total += error * dt
        derivative = (error - previous) / dt
        previous = error
        force = kp * error + ki * total + kd * derivative
        car.push(force - 1, dt)
        heights.append(car.position)
    return heights

p = go_to(10, 4, 0, 0)
pd = go_to(10, 4, 0, 2)
pid = go_to(10, 4, 1, 2)
print(round(pd[-1], 3), round(pid[-1], 3))

def limited(forget):
    car = Body(0, 0, 1)
    total = 0
    dt = 0.01
    trip = []
    for i in range(3000):
        error = 10 - car.position
        wanted = 4 * error + total - 2 * car.velocity
        force = min(3, max(-3, wanted))
        if not forget or (wanted - force) * error <= 0:
            total += error * dt
        car.push(force - 1, dt)
        trip.append(car.position)
    return trip

for forget in [False, True]:
    trip = limited(forget)
    print(round(max(trip), 2), round(trip[-1], 3))
