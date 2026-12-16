def go_to(target, kp, ki, kd):
    dt = 0.01
    height = velocity = total = 0
    previous = target - height
    heights = []
    for i in range(3000):
        error = target - height
        total += error * dt
        derivative = (error - previous) / dt
        previous = error
        force = kp * error + ki * total + kd * derivative
        velocity += (force - 1) * dt
        height += velocity * dt
        heights.append(height)
    return heights

p = go_to(10, 4, 0, 0)
pd = go_to(10, 4, 0, 2)
pid = go_to(10, 4, 1, 2)
print(round(pd[-1], 3), round(pid[-1], 3))

def limited(forget):
    height = velocity = total = 0
    dt = 0.01
    trip = []
    for i in range(3000):
        error = 10 - height
        wanted = 4 * error + total - 2 * velocity
        force = min(3, max(-3, wanted))
        if not forget or (wanted - force) * error <= 0:
            total += error * dt
        velocity += (force - 1) * dt
        height += velocity * dt
        trip.append(height)
    return trip

for forget in [False, True]:
    trip = limited(forget)
    print(round(max(trip), 2), round(trip[-1], 3))
