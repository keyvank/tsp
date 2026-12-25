class Body:
    def __init__(self, position, velocity, mass):
        self.position = position
        self.velocity = velocity
        self.mass = mass

    def kick(self, acceleration, dt):
        self.velocity += acceleration * dt

    def drift(self, dt):
        self.position += self.velocity * dt

    def push(self, force, dt):
        if self.mass <= 0:
            raise ValueError("A push needs a positive mass")
        self.kick(force * (1 / self.mass), dt)
        self.drift(dt)

def slide(n):
    book = Body(0, 0, 2)
    dt = 1 / n
    for i in range(n):
        book.push(4, dt)
    book.drift(1)
    return book.position, book.velocity

if __name__ == "__main__":
    for n in [1, 2, 10, 100]:
        x, v = slide(n)
        print(n, round(x, 3), round(v, 3))

def move(x, v, a, dt):
    return x + v*dt + a*(dt**2/2), v + a*dt
