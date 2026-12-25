#import "style.typ": plate, soundtrack, trail, finale, lab

= Fly! <fly>

#soundtrack("Space Oddity", "David Bowie")

== When a broken part costs money <the-software-engineers-world-of-unknowns>

I used to work on line-following robots in high school. After that, almost everything I built was software. It wasn't for lack of interest. I couldn't find a company where I lived that would pay me to work on the kind of machines I wanted to build, and I certainly couldn't afford a laboratory of my own.

Remember how happy I was that I couldn't run out of characters? Well, I can run out of transistors. They cost money, and I can burn them! So let me show you the workshop I could afford.

I have two appointments for you in this chapter. The first one is with a moving Moon and the second one is with a floor of a building. Can you get to the right place, at the right time, with the right velocity? In between the two trips I'd like to settle a very old argument I have with a blinking LED.

Choose a trip in `examples/6`:

- *Motion.* Start `physics.py` below. Meet the Moon, then go to #trail(6, "controlling-the-world")[the elevator] and #trail(6, "landing-a-rocket")[the returning rocket]. Both `lift.py` and `landing.py` need only `physics.py` beside them.
- *Circuits.* Start with #trail(6, "exciting-electronics")[the blinking light]. The same solver will help us tune a radio and #trail(6, "gps")[locate a phone].
- *Making things.* Start at #trail(6, "to-add-or-to-remove-thats-the-question")[the two spheres] with `boxes.py`. Keep `patches.py` and `teapot.json` beside `mill.py` for the teapot.

== From a sliding book to an orbit <physics-before-the-apple-hit-newtons-head>

Push a book across the table and let go. It stops. Now try a smoother table. What if we keep making the table smoother and smoother? Aristotle distinguished natural motion from motion that needed a continued push. What would you have concluded from that first table?

We are getting close to the idea of *_inertia_* that Galileo worked on and which you probably know in this form:

- If you put an object in a state of motion, it'll keep moving with the same speed and in the same direction if the external forces on it add up to zero.

Newton's laws give us a way to calculate the next position. We already played with rates of change in *Think!* and accumulated cycles in *Hear!* Let's put them together:

+ In an inertial frame of reference (Imagine watching from a platform that isn't accelerating or rotating), if the forces applied to an object cancel each other out, its velocity won't change. This also includes a very boring case, where the velocity is zero!
+ Add up all the forces applied to an object and you'll get the rate of change of its momentum (Mass multiplied by velocity).
+ If I apply a force to you, you are applying a force of the very same size to me, but in the opposite direction!

Now if the third one is true, why the hell doesn't it cancel out all the forces in the world, making the first law the only law we need?! Notice that the two forces in the third law are applied to two *_different_* objects!

For a constant mass, the second law gives us Newton's famous formula $arrow(F) = m arrow(a)$, where $arrow(F)$ is the sum of the forces applied to a single object. Let's look at one dimension for now. Velocity is the rate of change of position and acceleration is the rate of change of velocity:

$ v = frac(d x, d t) $

$ a = frac(d v, d t) $

Now if we know the acceleration we can go backwards, just like what we did with frequency and phase:

$ v \( t \) = v_0 + integral_0^t a \( u \) d u quad quad x \( t \) = x_0 + integral_0^t v \( u \) d u $

In the special case where $a$ is constant we get $v = v_0 + a t$ and $x = 1 / 2 a t^2 + v_0 t + x_0$. Unfortunately, one of the most interesting forces we are going to play with keeps changing its direction and sometimes its magnitude too!

== A physics engine for a book <physics-engine>

How much of a physics engine do I need to simulate the motion of this very book? Give me an infinitely long, perfectly slippery table. Put a 2 kilogram book at rest on it. Push it to the right with 4 newtons for one second. Take your hand away and wait another second. Where's the book?

Let's split the job in two. A `kick` changes the velocity without moving the book. A `drift` moves the book without changing its velocity. I'll let `push` do one of each, in that order. Give it the *sum* of the forces on the book. Put this in `physics.py`:

```python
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
```

I'll push the book for a second and let it slide for another second. Let's try it with a single call to `push`, then divide the first second into two, ten and a hundred little pushes. The force stays the same.

```python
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
```

```
1 4.0 2.0
2 3.5 2.0
10 3.1 2.0
100 3.01 2.0
```

What the hell?! We all agree on 2 meters per second. How did we manage to disagree by almost a meter on the position? In the first second our velocity went from 0 to 2. Its average was 1. So we traveled one meter. In the next second we traveled another two. Where did the fourth meter in the first experiment come from?

#plate("slide.svg", 100%)[Distance is the area under the velocity graph. Our program paid for a whole second at the *final* velocity. Try cutting the first second in four. How much extra distance are we getting now?]

We're using the new velocity for the entire step. This is called the *_semi-implicit Euler_* method. With four steps we've stolen a quarter of a meter. For constant acceleration there's an easy way to stop stealing. Use the formula we just derived! I'd also like to be able to ask where we'll end up *without* moving anything yet:

```python
def move(x, v, a, dt):
    return x + v*dt + a*(dt**2/2), v + a*dt
```

Try `move(0, 0, 4/2, 1)`. It gives us `(1.0, 2.0)`. Keep the second number and take your hand away. What acceleration do we have now? Try `move(1, 2, 0, 1)`. Now give the table some friction. If it pulls back with 2 newtons once I let go, when should I stop applying that force? Try `move(1, 2, -1, 3)`. Did your book just decide to come back all by itself?!

Friction opposing the slide should stop the book after two seconds, at the third meter. The engine knows how to move things. *We* have to tell it when a force changes. Keep `physics.py` around. I'd like to see if the very same code can move a planet, turn a shaft, take us upstairs and land a rocket!

== What keeps the Moon up? <orbit-gravity>

I recall watching a science-fiction movie in which an astronaut lost his grip and was drifting away from his friends. They couldn't reach him and the poor guy was apparently going to fall into a planet.

Now, there is a very important piece of information missing from the story I just told you. What was his velocity in the direction *_perpendicular_* to the direction of gravity?

The Moon is falling too. By the time it has fallen a little bit, it has also moved sideways and the Earth has curved away from under it!

I'd like to see that happen in a program. I refuse to put a circle anywhere in the code. We'll just let the planets attract each other and see what kind of path we get.

We'll use a two-dimensional world. This works particularly well if all the bodies and their velocities start in one plane. Gravity in our model will keep them in that plane. We're still using the usual inverse-square law, not inventing a new law of gravity for a flat universe!

#finale[
Let’s start with the size of the force between two point masses a distance $r$ apart. Here’s Newton’s law of gravitation:

$ F = G frac(m_1 m_2, r^2) $

Now go back to those two electric charges we were trying to pull apart when we talked about #trail(1, "everything-is-relative")[voltage]. Here’s Coulomb’s law for the size of the force between two stationary point charges in a vacuum:

$ F = k frac(abs(q_1 q_2), r^2) $

I could almost use the same function for both! Change the constant and give it charges instead of masses. In either case, double the distance and you get a quarter of the force. Now put two electrons side by side and replace one of them with a proton. The number the function returns stays exactly the same, and I've got to reverse the arrow! Like charges repel and opposite charges attract. Our two masses always attract.

Once we have the arrow, $arrow(F) = m arrow(a)$ gives us the acceleration. Even for a charged particle we divide the force by its *mass*.
]

Start `orbit.py` beside `physics.py`. Let's call everything in our little universe a `Planet`, even the Moon. A `Planet` needs a position, a velocity and a mass. Our sliding book already had all three! Import `Body` under the name `Planet` and give it vectors for position and velocity. Here is our `Vec2D` again, with some of the operations we implemented for `Vec3D`:

```python
import math
from physics import Body as Planet

class Vec2D:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __add__(self, b):
        return Vec2D(self.x + b.x, self.y + b.y)

    def __sub__(self, b):
        return Vec2D(self.x - b.x, self.y - b.y)

    def __mul__(self, k):
        return Vec2D(self.x * k, self.y * k)

    def length(self):
        return math.sqrt(self.x**2 + self.y**2)
```

Assuming there are no gravitational forces yet, they would continue moving on a straight line according to their velocity. Let's update the position of the planets in a loop in intervals of `dt` seconds:

```python
planets = [Planet(Vec2D(0, 0), Vec2D(0, 0), 1),
           Planet(Vec2D(1, 0), Vec2D(0, 1), 0.01)]
dt = 0.001
t = 0
for i in range(1000):
    for p in planets:
        p.drift(dt)
    t += dt
print(round(t, 3), round(planets[1].position.y, 3))
```

You can also render the planets as filled circles on your screen. They'll be moving on straight lines as expected! After a second our second planet is at $\( 1 \, 1 \)$. Notice that the time is incremented once for the whole universe, not once per planet!

Now turn on gravity. Here's the problem I mentioned in the preface. If I move $p_1$ before calculating the force on $p_2$, the two planets won't even agree on how far apart they are! We'll calculate all the accelerations while the planets are still in their old positions. Then we'll let them move.

Let's choose our units in this imaginary universe in a way that makes $G = 1$. Now divide the force applied to the first planet by its mass. Interestingly, its own mass will be cancelled out! So we can even put a very very light object in the simulation by using 0 in our code as a special name for a test particle (We cancelled the mass *before* taking this limit!), meaning that we want it to be attracted by the other planets but we don't want to bother calculating its effect on them.

Our old `push` would move the first planet too soon. `kick` changes only the velocity and accepts acceleration directly, so we never have to divide by the mass of our test particle.

```python
def accelerate(planets, dt):
    for p in planets:
        a = Vec2D(0, 0)
        for other in planets:
            if other is p or other.mass == 0:
                continue
            d = other.position - p.position
            r = d.length()
            direction = d * (1 / r)
            a += direction * (other.mass / r**2)
        p.kick(a, dt)

def step(planets, dt):
    accelerate(planets, dt / 2)
    for p in planets:
        p.drift(dt)
    accelerate(planets, dt / 2)
```

Remember the argument about moving the Earth before the Moon? In each call to `accelerate` every body sees the same set of positions. We move *all* the bodies before asking about gravity again.

By the way, why didn't I calculate a list of accelerations? None of those accelerations depend on the *_velocities_*, so I can happily change them as I go! We have another little trick here too. We change the velocities for half a time step, use those velocities to move the planets for a full time step, and then use the new positions to calculate the remaining half of the change in velocities. This kick, drift and another kick is a form of the velocity Verlet method. For now don't put two planets at the same position, since our planets are points, and we don't know how to divide by zero!

```python
def earth():
    return Planet(Vec2D(0, 0), Vec2D(0, 0), 1)

satellite = Planet(Vec2D(1, 0), Vec2D(0, 1), 0)
planets = [earth(), satellite]
orbit = []
for i in range(10000):
    orbit.append(satellite.position)
    step(planets, 2 * math.pi / 10000)
print(round(satellite.position.x, 5), round(satellite.position.y, 5))
```

#plate("orbit.svg", 54%)[The straight line we would have traveled without gravity and the circle we ended up traveling instead.]

There's our circle, without a single instruction telling the satellite to move in one! For a circle of radius $r$ at speed $v$ we need an inward acceleration of $v^2 \/ r$. Equate it with $1 \/ r^2$ for our unit-mass Earth and you get $v = 1 \/ sqrt(r)$. At radius 1 a revolution takes $2 pi$ time units. Now try an initial speed of 1.2. The path becomes an ellipse. Leave the loop alone and you'll see only *part* of it. Why should the new trip take the old amount of time?

Where did that $v^2 \/ r$ come from? Go back to the *circular* orbit. Draw the velocity arrow at the beginning of a very short trip and again at the end. Move their tails together. The angle between them is exactly the angle we went around the Earth, since each arrow is perpendicular to its own radius. So we have two similar triangles! The distance between the tips of the velocity arrows divided by $v$ is the straight-line distance between the two positions divided by $r$. Divide both distances by the time of the trip. As we make the trip shorter and shorter, the first distance per second approaches the magnitude of the acceleration and the second one approaches the speed. So $a \/ v = v \/ r$.

== Who is giving the satellite energy? <orbit-error>

Let's leave the satellite alone for ten trips. In the first experiment we'll move it according to the old velocity and change its velocity according to the old position. This is called the forward Euler method. In the second one we'll use our two half kicks. Put this in `orbit.py` too:

```python
def travel(n, naive, measure_peak=False):
    p = Planet(Vec2D(1, 0), Vec2D(0, 1), 0)
    pair = [earth(), p]
    dt = 2 * math.pi / n
    peak = 0
    for i in range(10 * n):
        if naive:
            next_pos = p.position + p.velocity * dt
            accelerate(pair, dt)
            p.position = next_pos
        else:
            step(pair, dt)
        peak = max(peak, p.position.length() - 1)
    if measure_peak:
        return round(peak, 8)
    return round(p.position.length(), 4)

for n in [200, 400, 800]:
    peak = travel(n, False, measure_peak=True)
    print(n, travel(n, True), travel(n, False), f"{peak:.8f}")
```

```
steps  Euler   two kicks   peak outward error (two kicks)
200    2.2011     1.0               0.00049336
400    1.9168     1.0               0.00012336
800    1.6074     1.0               0.00003084
```

What the hell?! Who turned on the engine in the first experiment? Look at the very first step. We went from `(1,0)` to `(1,dt)`. Are we farther away from the Earth? Yes. Our velocity went from `(0,1)` to `(-dt,1)`. Are we going faster too?! We're gaining both potential and kinetic energy. And nobody paid for either of them!

Ten trips means the time ten revolutions *should* have taken. Cover the last column. Which of the three runs with two kicks looks best? They all finish at radius `1.0` to four decimal places. Uncover it. That's the farthest we got outside the circle at any step. Double the number of steps per revolution. What happens to that error?

== An appointment with the Moon <fly-me-to-the-moon>

For once I'm actually interested in getting farther away from the Earth! But I'd rather pay for the extra energy with fuel instead of getting it for free by making a mistake in my calculations. Remember those guys who took a computer with them to the Moon? Let's see if we can get there too!

There will be many challenges:

+ Our fuel will be limited.
+ Getting into orbit takes a lot of energy. By the way, we don't have to escape the Earth's gravity to get to the Moon. The Moon itself is in orbit around the Earth!
+ By the time we get there the Moon will have moved.
+ Even a rocket sitting on the launchpad is moving along with the rotating Earth.

Let's cheat a little bit. Somebody has already put us in our satellite's circular orbit. Give our imaginary Moon a radius of 0.1 and put its center 4.1 units from the center of the Earth. We won't give it any spin or let it exert any gravity. The #link("https://science.nasa.gov/moon/facts/")[real Moon] has gravity and rotates once per orbit. That's *why* we keep seeing roughly the same side of it! Our game is about meeting a moving target.

Changing the speed from 1 to 1.2 stretched our circle into an ellipse. Keep increasing the speed until the other end of the ellipse reaches $\( - 4 \, 0 \)$. (Hint: It's somewhere between 1.26 and 1.27.)

If you don't like trial and error, here is a shortcut. At the two ends of the long axis the velocity is perpendicular to the radius. At those two points, the distance from the center of the Earth multiplied by the speed is the same (Conservation of angular momentum). So if we start with a speed of $v$, we'll get there with a speed of $v \/ 4$. The sum of kinetic and potential energy per unit mass, $v^2 \/ 2 - 1 \/ r$, should also be the same:

$ v^2 / 2 - 1 = frac(\( v \/ 4 \)^2, 2) - 1 / 4 $

Solve this equation and you'll get $v = sqrt(1.6)$. How long is it going to take? We can simply count the number of iterations until the rocket crosses the horizontal axis again. Or we can cheat once more and use Kepler's third law. In our units, the time it takes to go around an ellipse with a long diameter of $2 a$ is $2 pi a^(3 \/ 2)$. We want to travel half of an ellipse with a long diameter of 5.

Now where should we put the Moon? If you put it at $\( - 4.1 \, 0 \)$, I can guarantee you that it won't be there when you get there! Calculate how much it will rotate around the Earth during our trip and rotate it *_backwards_* by the same amount before starting the simulation!

Let's agree on the rules of our game first. At the appointed time we want the distance from the center of the Moon to be within 0.0001 of its radius. We also want enough fuel for one instantaneous change of velocity to match the Moon. That's what `Landed!` is going to mean. We're not checking the path for earlier contact.

```python
class Rocket(Planet):
    def __init__(self, fuel):
        super().__init__(Vec2D(1, 0), Vec2D(0, 1), 0)
        self.fuel = fuel

    def change_velocity(self, change):
        cost = change.length()
        if cost > self.fuel:
            raise ValueError("Out of fuel!")
        self.fuel -= cost
        self.velocity += change


def flight(n):
    duration = math.pi * 2.5**1.5
    r = 4.1
    speed = 1 / math.sqrt(r)
    angle = math.pi - duration * speed / r
    x, y = math.cos(angle), math.sin(angle)
    moon = Planet(Vec2D(x, y) * r, Vec2D(-y, x) * speed, 0)
    rocket = Rocket(0.5)
    planets = [earth(), moon, rocket]

    rocket.change_velocity(Vec2D(0, math.sqrt(1.6) - 1))
    path = [(rocket.position, moon.position)]
    for i in range(n):
        step(planets, duration / n)
        path.append((rocket.position, moon.position))

    distance = (moon.position - rocket.position).length()
    print(round(distance, 5))
    if abs(distance - 0.1) < 0.0001:
        rocket.change_velocity(moon.velocity - rocket.velocity)
        print("Landed!", round(rocket.fuel, 4))
    return path


path = flight(10000)
```

```
0.1
Landed! 0.0575
```

#plate("flight.svg", 75%)[Our rocket and our Moon, at equal intervals of time. Both guys have appointments at the left side of the picture!]

We fired the engine twice. The first burn took us out of our circular orbit. Here's the part I find funny about the second one: why did we have to *_speed up_* to land?

Put your finger on the left end of the ellipse. The rocket is doing about 0.3162 and the Moon is doing 0.4939 in the same direction. Imagine trying to jump into a moving car. We're right beside the door, but the door is getting away from us!

In this game we measure fuel by how much we can change our velocity, and each change takes no time at all. The first burn took us from 1 to about 1.2649. The second made up the difference between the two speeds at the door. With `v = math.sqrt(1.6)`, try `0.5 - (v - 1) - (1 / math.sqrt(4.1) - v / 4)`. There's the `0.0575` we had left in the tank.

Try 1,000 steps. The answer is `0.09963`. We missed our appointment by ending up a little bit *inside* the Moon! Now double the number of steps twice. The errors in the distance go from about 0.000373 to 0.000094 and then 0.000023. Halve the step and we seem to be dividing the error by four. The Moon didn't move to a better place. Our calculations got better!

Even the `0.1` above is rounded. With the original 10,000 steps, try `min((r - m).length() for r, m in path)`. I got about 0.09999625. The rocket is already slightly inside at step 9,997! `Landed!` means we passed our tolerance test and could afford to match velocities at the appointed time. Our program never stopped at first contact.

Would we stay there? The real Apollo crew had to brake on the way down under lunar gravity. We didn't even give our Moon any gravity, and matching velocities once doesn't make the two accelerations equal. We'd have to attach the rocket to our Moon! Keep those two jobs, getting there and staying there, separate in your head. I'll try to fool you with an elevator later on.

If you came for the return trip, keep `physics.py` and head straight for #trail(6, "controlling-the-world")[the elevator]. I have a light on the dashboard that needs my attention.

== Why won't my LED blink? <exciting-electronics>

Suppose I want a little light on the dashboard of our rocket to start blinking when we're running out of fuel. In Python I can just look at the clock and change a 0 to a 1 every once in a while. Now take the computer away. I have a battery sitting on my desk, giving me the very same voltage all day long. Where am I going to get a clock from?!

As a kid I could solder a blinker from a kit. Fifteen years later I was still afraid to design one from scratch. Let's buy a component only when we can say what we need it for. First, can we keep the light on? I've got a 5 V battery, a 2 V LED and Ohm's law. Can you tell me what resistor to buy?

Well, you can't! I didn't tell you how much current I want to pass through the LED! A Light Emitting Diode (LED) doesn't behave like a resistor with a fixed resistance. Let's say according to the specifications of our particular LED, at 10 milliamps the voltage difference between its pins will be about 2 volts. Now put a resistor in series with the LED. The very same 10 milliamps should go through our resistor too. How much of the 5 volts is left for the resistor? 3 volts! So we need a resistance of $3 \/ 0.01 = 300$ ohms.

Now, should we put the resistor *_before_* the LED or *_after_* it? Think about it for a second!

#plate("led.svg", 72%)[Follow the conventional current from the positive terminal. At 10 mA the resistor drops 3 V, leaving 2 V across the LED. The bar on the LED symbol is on the cathode side.]

Does 300 ohms work for every LED? No! We picked a point on the current-versus-voltage curve of *one* LED. The voltage drop depends on the current, the particular device and its temperature. If you put a different LED in there, the current can change too.

Go ahead and exchange their positions, keeping the LED pointing the same way. How much of the current can escape between the LED and the resistor? There's nowhere else to go! The voltage at the junction, on the other hand, will change from 2 V to 3 V relative to the negative terminal.

== Batteries, magnets and generators <how-to-push-the-electrons>

We have a drop of 3 volts across the resistor and 2 across the LED. I've been taking the guy who keeps supplying the 5 volts for granted. Can we give the battery a rest?

Before jumping straight to the things you can do with electricity, it's good to know how electricity is generated. There are various ways you can get a stream of electrons in your circuit. Batteries for example, they give you a potential difference between their poles using chemical reactions, and unfortunately, they will run out of energy after some time. A lot of the electricity we get in our homes is generated in a completely different way. Remember how we used a coil of wire and a magnet for recording sound in the second chapter? Change the magnetic flux passing through a coil and you get a voltage between the ends of the wire!

You can keep changing that flux by spinning a magnet in front of the coil. Now, you don't need to spin that magnet by hand, you can let nature do it for you. You can connect a propeller to the generator, causing it to spin when the wind blows. That's in fact how wind turbines convert wind into electricity!

Even if you don't have wind, you can use artificially generated "wind" (E.g. by burning fuel or even using a nuclear reaction to make water hot and vaporize it, leading to high-pressure steam) to spin a turbine for you.

== Making current go one way <alternating-vs-direct-current>

Unfortunately, the voltage generated by our simple generator alternates like a sine function, and although we can still directly use such a current for heating things (E.g. the filament of a light bulb), we can't connect it directly to the power pins of our digital circuits. Such a power supply is known as an AC supply (AC stands for Alternating Current, as opposed to DC, Direct Current).

If you plot the voltage difference between the two ends of our AC power source, you will get something like the first plot below (Negative voltage means that the poles are reversed and the current through a resistor will flow in the reverse direction). Let's play with an imaginary 5 V peak source in our simulator, not the electricity coming out of the wall!

The best thing we can do right now is to try to limit the current to only one direction. We'll deal with the frequent drops in the voltage later!

There is an electronic component, named a diode, which ideally allows the flow of current in a single direction. Let's not bother ourselves with how/why it works, but instead, focus on its application and see if we can use it for something practical, such as converting an AC voltage to a DC one.

By putting a diode in series with a resistor, we will get the second plot across the resistor. Now let's reverse the direction of the diode and see what happens:

#plate("rectify.svg", 88%)[From top to bottom: The original AC, a diode in one direction, the diode in the other direction, and what we wish we had!]

Although it's a good step towards our goal, you can see that half of the time we aren't using our generator at all. Is there any way we can turn the negative pieces of the third plot upside down and put them in the gaps of the second plot? In terms of Python, how can we build an `abs` function out of electronic components?!

Before reading the answer, try to design such a circuit yourself! (Hint: you will need 4 diodes.) Imagine choosing, between the two wires coming out of the generator, the one with the higher voltage to connect to the top of our resistor, and the other one to connect to its bottom.

#plate("bridge.svg", 64%)[A bridge rectifier. Follow the path from A to B through the resistor. Now start from B instead.]

This specific combination of diodes is called a "bridge". Notice that in both cases the current passes through the resistor in the very same direction! Also notice that we always have to pass through 2 diodes. Real diodes are not as generous as our imaginary ones, we'll lose some voltage on each of them.

== Filling the gaps with a capacitor <when-capacitors-finally-become-useful>

So far, we have been able to make the current flow in only a single direction, but the output voltage we are getting is not yet stable. It alternates between 0 and the peak voltage of the AC supply in our ideal circuit. If you look closely at the output voltage, you will see that there are "gaps" in the voltage that need to be filled. It would be good if there was an electronic component that could temporarily store some of the energy and give it back to us in those gaps. Fortunately, there is such a component! It is called a *_capacitor_*.

#plate("smoothing.svg", 84%)[An ideal bridge, a 50 Hz input and 47 µF across a 1,000 Ω load. After rectification we get a peak every 10 ms. The dotted line is what we had before adding the capacitor.]

The output voltage is now much better and smoother than the version without a capacitor. Though it's still not completely flat, as you can still see some gaps in the voltage, it still is much better than the previous version!

In case you use capacitors with higher capacitance (The unit used for capacitance is the farad), the capacitor will be able to store more energy at the same voltage, and keep the voltage up for you for a longer time, leading to smaller gaps.

You just saw that capacitors have obvious use cases, here we used them as a temporary storage of energy in order to fill the voltage gaps in the process of converting an AC voltage to a DC one, but they have other use cases too! Before examining them, let's get a deeper understanding of what a capacitor is and how it is made!

A simple capacitor is made of two conducting plates that are very close to each other (You can see that from the symbol of a capacitor too!). They are very close, but not connected! If you connect a battery to an uncharged capacitor through a resistor, you might think that no current will flow (As the plates are not connected to each other), but surprisingly, current will flow! The voltage source will slowly grab electrons from one plate and put them on the other plate, effectively making a potential difference between the plates. The process will eventually make the potential difference between the plates practically equal to the potential difference of the voltage source, and the current will approach zero! The capacitor is charged!

If you plot the current flowing in this circuit, you will see that in the very first moment, the uncharged capacitor will act like a wire, it allows the current as if there is no capacitor, and as time passes, the potential difference between the plates will slowly increase, slowly cancelling out the potential difference of the battery, leading to less and less current flowing.

Now imagine we had put an ideal battery directly across the uncharged capacitor, without anything to limit the current. How much current would be needed to charge the capacitor in *_zero_* seconds?! Even wires and real batteries have some resistance. Let's explicitly put a resistor in the way:

#plate("rc.svg", 54%)[A resistor and a capacitor. We are interested in the voltage at A relative to the negative pole of the battery.]

Now what happens if the resistance of the resistor along the way increases? The capacitor will get charged with a higher delay! You can either increase the resistance in the way, or the capacitance of the capacitor itself, in order to make this charging delay higher. In this circuit, the time needed to reach a certain fraction of the final voltage is directly proportional to both the resistance and capacitance. We'll refer to such a pair of a resistor and a capacitor as an RC circuit.

We saw that capacitors can also help you to have some kind of "delayed" voltage source, which can sometimes come in handy. As an example, imagine you want to turn an LED on, with a delay. If we connect an LED with its own current limiting resistor across the capacitor, the LED may slowly become brighter and brighter, and by consuming current it will also affect the charging of the capacitor. Here, although the LED got its maximum brightness with a delay, it isn't exactly what we wanted. We want the LED to stay off for some time, and then suddenly become lit!

=== Revisiting transistors <revisiting-transistors>

Remember the transistors we discussed in the first chapter? Transistors might come in handy here! This time we'll use a type of transistor called an NPN bipolar junction transistor, or BJT. It has 3 pins named base, collector and emitter. Increase the voltage of the base relative to the emitter enough and the current flowing from the collector to the emitter can increase very rapidly. Unlike the switches we invented in the first chapter, this guy needs some current through the base too.

Now let's connect the delayed voltage source we made out of a resistor and a capacitor to the base pin of the transistor, and put the LED and its resistor on the collector side. The change in brightness can be much faster now, although our transistor is still not an ideal switch.

== Two switches taking turns <breaking-the-curse>

Time for the “Hello World!” of electronics! I wanted to make two LEDs blink and ended up having to learn how an *_astable multivibrator_* works. What a name for a blinker!

The problem with our delayed switch is that after getting turned on, it has absolutely no reason to get turned off! What if we had a second delayed switch whose job was to turn off the first one? And who is going to turn the second one off? The first one!

#plate("blinker.svg", 87%)[Two transistors taking turns in turning each other off. The diagonal wires cross without touching. For now we have removed the LEDs.]

Here's what success will look like. Each collector takes a turn being low. Imagine an LED lighting up on its low turn.

```
time          ------->
collector 1   ___---___---
collector 2   ---___---___
```

For a preview, run `python3 plot.py` beside `electronics.py` with Matplotlib installed. To change the pace, look for `R_BASE`. To build the solver yourself, stay here.

Look at the collector of the first transistor, `o1`. When the transistor is off, the resistor above it pulls the voltage up towards 5 volts. Now imagine the transistor suddenly turns on and `o1` drops to almost zero. What will happen to `b2`, the base of the other transistor?

Remember that the voltage *_difference_* between the two plates of a capacitor can't suddenly change with a finite current. We pulled one plate down by almost 5 volts, so the poor guy on the other side is also pulled down by almost 5 volts! The second transistor turns off. Now the resistor connected to `b2` starts charging that plate back up, until the second transistor gets turned on. And the very moment it turns on, it does the very same nasty thing to the first transistor!

Do you believe me? I don't know about you, but I would like to see it work. Let's build an electronic circuit simulator!

Didn't we already build one in *Compute!*? Well, try telling our old `Wire` that its voltage is slowly climbing up from −4 volts. Which of its four answers would you like to use?! And if I call `stabilize()` a thousand times, how many *seconds* have passed?

=== Ohm's and Kirchhoff's laws <ohms-and-kirchhoffs-laws>

When analyzing circuits, there are two important laws in electricity that can help you calculate the potential difference between any two points, or the amount of current flowing through a component, and these master laws are:

+ Ohm's law
+ Kirchhoff's current law

Ohm's law, as previously discussed, describes the relation between voltage, resistance and current in a resistor.

$ V = R I $

Kirchhoff's current law on the other hand states that the sum of the incoming currents at a junction is equal to the sum of the outgoing currents. Assuming that we state an incoming current as an outgoing current that is negative, we can define Kirchhoff's current law like this: the algebraic sum of currents that meet at a point is zero.

By the way, how many ways did the current have to get out of the junction between the LED and the resistor? Just one! That's why it didn't matter on which side of the LED we put the resistor.

Now let's see how these laws can help us analyze a circuit.

== One equation per node <analyzing-circuits>

Analyzing an electronic circuit is all about predicting and calculating the currents and voltages in the circuit. Obviously, the voltages of any two points directly connected through an ideal wire are equal. Electronic components are connected together through wires, and your circuit consists of junctions where 2 or more components meet. Since the voltage values of all the points in a junction are equal, there is only one voltage to be calculated. Let's refer to each such set of connected points as a *_node_*. In the RC circuit we drew earlier there are 3 nodes. Our goal is to calculate the voltages of all the nodes at any given time.

Now, add 100 volts to the voltage of every single node of our circuit. What will happen to the current through the resistor? Nothing! The voltage *_difference_* hasn't changed. So we are free to choose one of the nodes as our reference, call it ground and always put a zero there.

Many electronic components can be modeled by the amount of current they allow to pass given the voltages applied to their pins. For example, the current through a resistor is linearly dependent on the voltage difference applied to its pins. Let's call the current going from pin $a$ to pin $b$ positive. As in the first chapter we'll be using conventional current, not the direction in which the electrons move.

$ i = frac(V_a - V_b, R) $

There are components that have non-linear behaviors too! For example, a diode in a simple model has an exponential behavior. Apply more voltage difference in the correct direction and it allows exponentially more current to pass. Apply the voltage difference in the reverse direction and the current becomes very small (We are ignoring the breakdown of the diode at high reverse voltages).

$ i = I_s \( e^(k \( V_a - V_b \)) - 1 \) $

(The coefficients $I_s$ and $k$ depend on the diode and the temperature.)

There are also some electronic components with time-dependent behaviors. Their current output depends on the input applied to them in the past too. A capacitor for example. It doesn't matter if there are 100 volts between its two plates or just 1 volt. What matters for calculating the current is how fast that voltage is changing:

$ i = C frac(d \( V_a - V_b \), d t) $

Can we now guess the size of one of those gaps in the 50 Hz example? At 5 volts our 1,000 ohm load takes 5 milliamps. If we had to supply that much current for the whole 0.01 seconds between peaks, our 47 microfarad capacitor would lose about $0.005 times 0.01 \/ (47 times 10^(-6))$, or 1.06 volts. Look back at the picture. The drop is smaller! The load current decreases as the voltage goes down, and the next rising wave starts helping us even before reaching its peak.

I would like to introduce you to a new source of electricity, referred to as a current source. As opposed to voltage sources which try to keep the potential difference between two points at a specific number, current sources try to keep the current stable at a chosen number. Imagine building a "smart" voltage source that can measure the current and increase/decrease its voltage accordingly to keep the current at a specific number. How much voltage should it apply if you don't give the current a path to get back to the source?! Just like a perfect voltage source, a perfect current source is imaginary. Real ones have limitations.

The reason I'm introducing current sources is that, it's much easier to analyze circuits that use current-sources instead of voltage sources (For now!).

$ i = I $

By summing all the currents flowing out of each node, we will get a set of equations. Given Kirchhoff's law, we know that these functions must be equal to zero. This puts a constraint on the voltages of the nodes in our system, helping us to find the correct voltage of each node.

Let's do one node by hand. Put two 1,000 ohm resistors in series between 5 volts and ground. Call the voltage in the middle $x$. If I guess 4 volts, how much current leaves the middle through the bottom resistor? 4 milliamps. How much leaves through the top one? *Minus* 1 milliamp! We have 3 milliamps going out of a junction that has nowhere to get them from.

Try 2.5 volts instead. The two guys give us 2.5 and −2.5 milliamps. They add up to zero. That's what I want the computer to do for me, find voltages that make all the complaints disappear at the same time. Now replace one of the resistors with a diode. Do you still feel like guessing?

== Newton’s other trick: finding roots <newton-newton-everywhere>

Finding the roots of functions has been an interesting problem for mathematicians since ancient times. Remember the magical formula we had for finding the roots of a quadratic equation? Now how the hell would you find a root of a function containing our lovely diode's exponential?!

Newton, besides doing physics, was a pioneer in mathematics and one of his discoveries was a numerical method for finding roots. The method, which is known as Newton-Raphson nowadays (Joseph Raphson independently worked on the problem too), is an iterative algorithm which tries to guess a root of the function, and make its guess better and better through iterations, until reaching a final answer! Newton was already correcting his guesses in the seventeenth century! It reminds me of training our neural networks, although here we are looking for a root, not minimizing an error.

$ x_(n + 1) = x_n - frac(f \( x_n \), f' \( x_n \)) $

Remember that the derivative told us how much the output would change by changing the input a little bit? Here we know how much we want the output to change. Exactly $- f \( x_n \)$, so that the result becomes zero! Divide it by the derivative and we have an estimate for the change needed in our input. Of course we are in trouble if that derivative is zero, or if our guess is so bad that we keep going away from the answer.

By the way, the complaint of our two resistors, in milliamps, was `f(x) = x + (x - 5)`. Its derivative is 2. Start with our lousy guess of 4 and apply Newton's formula: `4 - 3 / 2`. We got the correct voltage in a single iteration! Is that going to happen every time our function is a straight line with a nonzero slope?

Fortunately, a very similar approach can be applied to finding a root of a multi-input/multi-output function. (Here, an electronic circuit can be mapped into a multi-input/multi-output function, where the inputs are voltages of the nodes, and the outputs are the sums of currents flowing out of the nodes.)

The derivative of a multi-input/multi-output function is known as the *Jacobian* of that function. We have been working with Jacobians while training neural-networks too!

Assuming that our function accepts $3$ inputs and gives out $3$ outputs, the Jacobian of that function will be a $3 times 3$ matrix:

$ F' \( X \) = mat(delim: "[", frac(partial f_0 \( X \), partial x_0), frac(partial f_0 \( X \), partial x_1), frac(partial f_0 \( X \), partial x_2); frac(partial f_1 \( X \), partial x_0), frac(partial f_1 \( X \), partial x_1), frac(partial f_1 \( X \), partial x_2); frac(partial f_2 \( X \), partial x_0), frac(partial f_2 \( X \), partial x_1), frac(partial f_2 \( X \), partial x_2)) $

Where: $X = \( x_0 \, x_1 \, x_2 \)$ and $F \( X \) = \( f_0 \( X \) \, f_1 \( X \) \, f_2 \( X \) \)$

In the Newton-Raphson method, in each iteration, we were dividing the result of the function at the previous guess by the result of the derivative of the function at that guess. Since the derivative of our function is now a matrix, we can use the inverse of the Jacobian matrix, when it exists. The iteration formula becomes:

$ X_(n + 1) = X_n - F' \( X_n \)^(- 1) F \( X_n \) $

Now, the remaining challenge is converting a circuit to a multi-input/multi-output function, and then, by finding a root of that function through the Newton-Raphson method, the circuit is solved!

#plate("nodes.svg", 61%)[A 2 milliamp current source feeding two resistors. How many different voltages do we have to guess?]

There are 2 nodes in this circuit. One is ground, so we only have to guess a single number, let's call it $V$. We have 3 guys connected to the top node. How much current is leaving the node through each one of them?

$ f \( V \) = - 0.002 + V / 1000 + V / 1000 $

Let's make a very stupid guess, $V = 0$. The result is $- 0.002$, and the derivative is $0.002$. Using Newton's method our next guess will be $0 - \( - 0.002 \) \/ 0.002 = 1$ volt. Try it! We found the answer in a single iteration. Was that because we were very lucky, or because our function was a straight line in the first place?!

Let's assume we have $n$ nodes besides ground. Applying Kirchhoff's current law will give us $n$ equations that need to be zeroed. For some components we are also going to introduce extra unknowns, but we'll add one equation per extra unknown, so the numbers of inputs and outputs in our multi-input/multi-output function will remain equal.

Each node function is in fact the sum of contributions of different components connected to it. So a first step could be creating a framework in which components may add their contributions to the node functions.

Let's assume each function is represented as a sum of sub-functions (If there are $k$ components connected to the $i$th node, the corresponding node function will be the sum of $k$ sub-functions: $f_i \( X \) = f_(i \, 0) \( X \) + f_(i \, 1) \( X \) + dots.h + f_(i \, k - 1) \( X \)$)

Since the nodes are simple variables that need to be calculated by a solver, it might make more sense to instantiate `Var` instances when introducing new nodes.

```python
class Var:
    def __init__(self, index):
        self.index = index  # Keep track of the index of variable
        self.old_value = 0
        self.value = 0
```

=== A circuit that writes equations <circuits>

Let's start `electronics.py` with the `Var` class above. A `Circuit` in this file will have nothing to do with the `Circuit` class in the first chapter. Instead of asking each component to change the value of some wires, we'll ask it to give us some equations. Guess whose job it is to solve all those equations together!

Keep the definitions at the top level and put the demonstrations under `if __name__ == "__main__":` from the start. Otherwise importing the solver into a radio will also run the blinker. To use the assembled solver, open `examples/6/electronics.py` and go to #trail(6, "components-are-equations")[the components].

```python
class Circuit:
    def __init__(self):
        self.gnd = Var(None)
        self.vars = []
        self.components = []

    def new_var(self) -> Var:
        n = Var(len(self.vars))
        self.vars.append(n)
        return n

    def new_component(self, comp):
        self.components.append(comp)

    def solver(self, dt):
        solver = Solver(self.vars, dt)
        for comp in self.components:
            comp.apply(solver)
        return solver
```

=== Solving for the unknown voltages <solver>

There is a little trick we can do to avoid calculating the inverse of the Jacobian matrix. Let's call the thing we want to subtract from our guess $D$. What do we know about $D$? Multiplying it by the Jacobian gives us $F \( X \)$! This is a regular system of linear equations.

Remember how we used to solve two linear equations with two unknowns in high school? Multiply one of the equations by a number, subtract it from the other one in order to get rid of one of the unknowns and so on. Let's put the right hand sides of our equations in an extra column and do the same thing:

```python
import math

class ConvergenceError(Exception):
    pass


def solve(matrix, values):
    n = len(values)
    rows = [row + [v] for row, v in zip(matrix, values)]
    for i in range(n):
        # Pick an equation with a large coefficient for variable i
        k = max(range(i, n), key=lambda k: abs(rows[k][i]))
        rows[i], rows[k] = rows[k], rows[i]
        divisor = rows[i][i]
        if divisor == 0:
            raise ConvergenceError("Singular matrix")
        rows[i] = [v / divisor for v in rows[i]]
        for j in range(n):
            if j == i:
                continue
            factor = rows[j][i]
            if factor == 0:
                continue
            for h in range(i, n + 1):
                rows[j][h] -= factor * rows[i][h]
    return [row[-1] for row in rows]
```

In fact, we got rid of each variable in all the equations except one, so now we can simply read the answers from the last column! This is Gauss-Jordan elimination with partial pivoting. What if the very first coefficient is zero? Try solving $y=2$ and $x+y=5$:

```
0  1 | 2       1  1 | 5       1  0 | 3
1  1 | 5   ->  0  1 | 2   ->  0  1 | 2
```

Try `solve([[0,1], [1,1]], [2,5])`. The first swap saves us from dividing by zero, and subtracting the second row from the first gives us `[3.0, 2.0]`. Now try two copies of the very same equation instead. Swapping won't save us this time. The equations don't tell us enough to find a unique answer.

Our `Solver` has two lists, one for the functions themselves and one for the derivatives of those functions. Notice that just like how we can add up the contributions of all 3 guys to get $f \( V \)$, we can add up the derivatives of those contributions to get $f' \( V \)$. We'll let each component register little Python functions for both jobs. Why functions instead of numbers? Because every time Newton changes his guess, we need to ask the components the same questions all over again!

```python
class Solver:
    def __init__(self, variables, dt) -> None:
        self.variables = variables
        self.funcs = [list() for _ in range(len(variables))]
        self.derivs = [dict() for _ in range(len(variables))]
        self.dt = dt
        self.t = 0

    def add_func(self, ind, f):
        if ind is not None:
            self.funcs[ind].append(f)

    def add_deriv(self, ind, by_ind, f):
        if ind is not None and by_ind is not None:
            if by_ind not in self.derivs[ind]:
                self.derivs[ind][by_ind] = []
            self.derivs[ind][by_ind].append(f)

    def jacobian(self):
        res = []
        for f in range(len(self.funcs)):
            row = []
            for v in range(len(self.funcs)):
                row.append(self.eval_deriv(f, v))
            res.append(row)
        return res

    def eval(self, ind):
        res = 0
        for f in self.funcs[ind]:
            res += f()
        return res

    def eval_deriv(self, ind, by_ind):
        res = 0
        if by_ind in self.derivs[ind]:
            for f in self.derivs[ind][by_ind]:
                res += f()
        return res

    def is_solved(self):
        for i in range(len(self.funcs)):
            if not abs(self.eval(i)) < 1e-10:
                return False
        return True

    def step(self, max_iters=200, alpha=1):
        try:
            for _ in range(max_iters):
                f_x = [self.eval(v.index) for v in self.variables]
                change = solve(self.jacobian(), f_x)
                for v, d in zip(self.variables, change):
                    v.value -= alpha * d
                if self.is_solved():
                    for v in self.variables:
                        v.old_value = v.value
                    self.t += self.dt
                    return
        except (OverflowError, ConvergenceError):
            pass
        for v in self.variables:
            v.value = v.old_value
        raise ConvergenceError("Try a smaller step or another guess")
```

There are two completely different kinds of iterations here. Each time you call `step`, you are asking for the state of the universe `dt` seconds later. Inside `step` we may go through the loop a hundred times trying to figure out what that state is going to be. How many seconds have passed during those hundred iterations? *_Zero_*! That's why we only change `old_value` and `t` when we are satisfied with the solution.

We are playing with small numbers of volts and amps. Instead of insisting on exact zeros, we accept errors smaller than `1e-10` in our equations. That's a tolerance on the remaining current imbalance or voltage discrepancy, depending on the equation, not a promise that every voltage is correct to ten decimal places. You can even ask Newton to take only a fraction of his suggested step by making `alpha` smaller than 1. This guy isn't very different from the learning rate we had in our neural network!

== Components are equations <components-are-equations>

For each component we'll call `add_func` with the index of the equation we want to contribute to and a function that calculates our share. `add_deriv` also needs to know with respect to which variable we have taken the derivative. Remember that ground doesn't have an index, so we simply ignore its equation and never try to change its value.

```python
class Component:
    def __init__(self):
        pass

    def apply(self, solver: Solver):
        raise NotImplementedError()
```

*_Current Source_*

A current source passes a fixed amount of current $i$ from $a$ to $b$. So we'll add $i$ to the equation of $a$ and $- i$ to the equation of $b$. Where are the derivatives? What's the derivative of a constant?!

```python
class CurrentSource(Component):
    def __init__(self, amps, a: Var, b: Var):
        super().__init__()
        self.amps = amps
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.amps)
        solver.add_func(self.b.index, lambda: -self.amps)
```

*_Voltage Source_*

Let's connect the negative pole of a voltage source to $a$ and the positive one to $b$. Now how much current is going through it? I don't know! It completely depends on what you connect to it. Let's introduce an auxiliary variable $i$ for that current, again going from $a$ to $b$ inside the source, and do exactly what we did with the current source.

We are missing one equation though! Well, what was the one thing we knew about our voltage source? $V_b - V_a - v = 0$. We'll put this equation in the row corresponding to our newly invented variable. Interestingly, the equation doesn't even mention the variable itself!

Keep an eye on the units. The unknowns `a` and `b` are node voltages relative to ground. Their rows are sums of currents leaving the nodes, in amperes. Our extra unknown `i` is a current from `a` to `b`, but *its* row is a difference of voltages, in volts.

// example: voltage-source

Use #lab("voltage-source")[`VoltageSource` from `electronics.py`] when you get to the capacitor.

*_Resistor_*

The resistor component makes sure that the amount of current flowing through it is linearly dependent on the voltage difference applied to it. In other words: $i = frac(V_a - V_b, R)$. Notice that the 2 contributions have 2 derivatives each, but apart from the sign, all 4 of them are the very same number!

```python
class Resistor(Component):
    def __init__(self, ohms, a: Var, b: Var):
        super().__init__()
        self.ohms = ohms
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        def current():
            return (self.a.value - self.b.value) / self.ohms

        solver.add_func(self.a.index, current)
        solver.add_func(self.b.index, lambda: -current())

        a, b = self.a.index, self.b.index
        solver.add_deriv(a, a, lambda: 1 / self.ohms)
        solver.add_deriv(a, b, lambda: -1 / self.ohms)
        solver.add_deriv(b, a, lambda: -1 / self.ohms)
        solver.add_deriv(b, b, lambda: 1 / self.ohms)
```

Let's see what our solver thinks about the 2 milliamp example:

```python
c = Circuit()
v = c.new_var()
c.new_component(CurrentSource(0.002, c.gnd, v))
c.new_component(Resistor(1000, v, c.gnd))
c.new_component(Resistor(1000, v, c.gnd))
solver = c.solver(0.001)
solver.step()
print(v.value)
```

`1.0`. Very good! We can even remove one of those resistors, add another one in series with the first one and see what happens. By the way, how many nodes do we have now?

Let's follow the two milliamps through the two 1,000 ohm resistors in series. Call the voltage at the top $x$ and the one in the middle $y$. I'll count currents in milliamps so I don't have to write a thousandth all over the place. The top node complains by $x - y - 2$. The middle one complains by $y - x + y$. Try moving just $y$ up by one volt. The first complaint goes down by 1 and the second goes up by 2. We just filled in a whole *column* of the Jacobian!

$ J = mat(delim: "[", 1, -1; -1, 2) quad quad F(0,0) = vec(-2, 0) $

Give `solve([[1, -1], [-1, 2]], [-2, 0])` a try. Minus 4 and minus 2 volts?! Remember that `step` *subtracts* the answer from our guess. So the top is at 4 volts and the middle at 2. Check the current through each resistor. And look where the 2 in the bottom right corner came from: both resistors called `add_deriv` for that very same spot.

*_Capacitor_*

Unlike the components discussed so far, a capacitor is a component that has memory (Its current behavior is dependent on voltages previously applied to it). A charged capacitor has a different behavior compared to a discharged one. We somehow need to bring this memory-behavior to the table. We do this by introducing an `old_value` field for our variables, and using it in our equations. Note that the old values of variables act as constant numbers when taking derivatives with respect to the new values. I.e. $frac(d \( V - V_("old") \), d V) = 1$.

Let's use a method called backward Euler. We'll evaluate the currents at the *new* voltages and approximate the derivative of the voltage difference by subtracting the old difference from the new one and dividing by our time step:

$ i = C frac(\( V_a - V_b \) - \( V_(a \, "old") - V_(b \, "old") \), d t) $

```python
class Capacitor(Component):
    def __init__(self, farads, a: Var, b: Var):
        super().__init__()
        self.farads = farads
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        a, b = self.a, self.b

        def current():
            old = a.old_value - b.old_value
            return self.farads * (a.value - b.value - old) / solver.dt

        solver.add_func(a.index, current)
        solver.add_func(b.index, lambda: -current())
        def slope():
            return self.farads / solver.dt

        solver.add_deriv(a.index, a.index, slope)
        solver.add_deriv(a.index, b.index, lambda: -slope())
        solver.add_deriv(b.index, a.index, lambda: -slope())
        solver.add_deriv(b.index, b.index, slope)
```

Let's charge the capacitor in our RC circuit and see how long it takes:

```python
c = Circuit()
top, a, i = c.new_var(), c.new_var(), c.new_var()
c.new_component(VoltageSource(5, c.gnd, top, i))
c.new_component(Resistor(1000, top, a))
c.new_component(Capacitor(0.001, a, c.gnd))
solver = c.solver(0.001)
charging = []
for j in range(5000):
    solver.step()
    charging.append((solver.t, a.value, i.value))
print(round(charging[999][1], 3))
```

#plate("charging.svg", 82%)[The voltage of our capacitor and the current through our resistor. Multiply the current by 1 kΩ first. The two voltages add up to 5 V!]

Our program gives us `3.16` volts after one second. Interestingly, $1000 times 0.001 = 1$ too. After $R C$ seconds, a capacitor starting from zero in this circuit will have reached about 63% of its final voltage. This number of seconds is called the *_time constant_*. Try doubling the capacitance and halving the resistance. Which one of the two plots will change? The voltage has exactly the same time constant, but it takes twice the current to charge twice the capacitance that quickly!

Why 63%? The current through the resistor is the voltage still missing from the capacitor divided by $R$. Equate it with our capacitor current and solve for the new missing voltage. At every step we multiply the old gap by $1 \/ (1 + d t \/ (R C))$. Take a thousand steps of a millisecond each in our example. The fraction of the original gap that's still there is `1 / 1.001**1000`, about 0.368. As we make the steps smaller this approaches $e^(-1)$ after one time constant. We filled in the rest!

*_Inductor_*

An inductor can be as simple as a coil of wire. Here is a very funny thing about the coil. By changing the current through it, you are changing the magnetic field it generates, and by changing the magnetic field passing through a coil you are generating a voltage! In which direction? In the direction that opposes the change of current. Does this remind you of inertia?

In case of a capacitor we had to remember the previous voltage. In case of an inductor we have to remember the previous *_current_*. Let's introduce an extra variable like we did with the voltage source. The extra equation is $L \( i - i_("old") \) \/ d t - \( V_a - V_b \) = 0$, where $L$ is the inductance of the coil in henries.

// example: coil

We’ll need #lab("coil")[`Inductor` in `electronics.py`] for the radio.

*_Diode_*

Let's get back to the exponential function we used to model our one-way current blocker. `coeff_in` is the number we multiply the voltage by before calculating the exponential and `coeff_out` is the number we multiply the result by after subtracting 1. Why did we subtract 1? How much current do you want to have when the voltage difference is zero?

```python
class Diode(Component):
    def __init__(self, coeff_in, coeff_out, a: Var, b: Var):
        super().__init__()
        self.coeff_in = coeff_in
        self.coeff_out = coeff_out
        self.a = a
        self.b = b

    def apply(self, solver: Solver):
        a, b = self.a, self.b
        k = self.coeff_in

        def exp():
            return math.exp((a.value - b.value) * k)

        def current():
            return self.coeff_out * (exp() - 1)

        def derivative():
            return self.coeff_out * k * exp()

        solver.add_func(a.index, current)
        solver.add_func(b.index, lambda: -current())
        solver.add_deriv(a.index, a.index, derivative)
        solver.add_deriv(a.index, b.index, lambda: -derivative())
        solver.add_deriv(b.index, a.index, lambda: -derivative())
        solver.add_deriv(b.index, b.index, derivative)
```

You might wonder why we are bothering ourselves with all these derivatives when we have already implemented a whole gradient engine in the fourth chapter. Very good question! Can you make the job of the person writing the next component easier by using the `Value` class instead? Which mathematical operation do we have to add to that class for implementing a diode?

Use `import math` and the complete #trail(4, "worlds-tiniest-gradient-engine")[`Value` class] from `examples/4/gradients.py`, including subtraction and multiplication from the left. Here’s the experiment in `diode.py`. Can we get the first row of the Jacobian without giving it the derivative of the diode formula?

```python
def exponential(x):
    out = Value(math.exp(x.data), (x,), "exp")
    def backward():
        x.grad += out.grad * out.data
    out._backward = backward
    return out

va, vb = Value(0.6), Value(0.1)
current = 1e-12 * (exponential(40 * (va - vb)) - 1)
current.backward()
print(round(va.grad, 5), round(vb.grad, 5))
```

`0.01941 -0.01941`. Compare the first number with `40 * 1e-12 * math.exp(20)`. Increase both voltages by the same amount. Can you see why those two numbers had to cancel? Now let's go back to `electronics.py`.

*_Transistor_*

Remember that I told you about the current going into the base of a transistor? Very roughly speaking, when the transistor is working as an amplifier, we can get $beta_f$ times as much current going into the collector. So why not simply multiply the base current by a constant and get it over with?

Imagine I connect the collector to the positive pole of a 5 volt battery through a 1000 ohm resistor, and the emitter to ground. Now what if your multiplication tells me that 10 milliamps should go through the collector?! We'll need 10 volts just for the resistor!

We'll use a simplified version of a model known as the *_Ebers-Moll_* model. We have two diode-like functions, one looking at the voltage difference between the base and the emitter, and the other one between the base and the collector. Let's call their results $F$ and $R$. In our model, the current going from the collector to the emitter due to the action of the transistor is $F - R$. Add to this the currents coming from the base, $F \/ beta_f$ towards the emitter and $R \/ beta_r$ towards the collector. How much current do we have going into each of the 3 pins?

$ I_c = F - R - R \/ beta_r quad quad I_b = F \/ beta_f + R \/ beta_r $

$ I_e = - \( F - R \) - F \/ beta_f $

Add these 3 numbers together. If you got anything other than zero, I have invented a transistor which is accumulating electrons inside it!

// example: transistor-model

Use #lab("transistor-model")[`Bjt` in `electronics.py`]. Increase the collector voltage. Only the reverse term changes, and its input decreases. What sign should that entry of the Jacobian have?

== Did we get the blinker to blink? <hello-world>

Remember the 2 transistors which kept annoying each other? Let's put all the components of that circuit in our simulator. `b1` and `b2` are the bases, `o1` and `o2` are the collectors, and the emitters are both connected to ground.

```python
DT = 0.001
VOLTAGE = 5
R_COLLECTOR = 470
R_BASE = 47000
CAP = 0.000010

c = Circuit()
top = c.new_var()
o1 = c.new_var()
o2 = c.new_var()
b1 = c.new_var()
b2 = c.new_var()
i = c.new_var()

c.new_component(VoltageSource(VOLTAGE, c.gnd, top, i))
c.new_component(Resistor(R_COLLECTOR, top, o1))
c.new_component(Resistor(R_COLLECTOR, top, o2))
c.new_component(Resistor(R_BASE, top, b1))
c.new_component(Resistor(R_BASE, top, b2))
c.new_component(Capacitor(CAP, o1, b2))
c.new_component(Capacitor(CAP, o2, b1))
c.new_component(Bjt(1 / 0.026, 1e-14, 10, 250, b1, o1, c.gnd))
c.new_component(Bjt(1 / 0.026, 1e-14, 10, 250, b2, o2, c.gnd))

solver = c.solver(DT)
```

We have two problems. First of all, in our perfect imaginary world, both sides of this circuit are *_exactly_* the same. What reason does the first transistor have to turn on before the second one?! Let's put a little bit of charge on one of the capacitors to start with. Secondly, Newton sometimes has a very hard time figuring out what has happened, especially when the transistors are exchanging their roles. Let's do something very naive. If he gives up, start from another random guess! Notice that we are changing `value`, not `old_value`.

```python
import random

random.seed(42)
o1.old_value = o1.value = 0.01
duration = 3  # Seconds
points = []
other_points = []
for j in range(round(duration / DT)):
    for attempt in range(100):
        try:
            solver.step(max_iters=75)
            break
        except ConvergenceError:
            for v in solver.variables:
                v.value = random.random()
    else:
        raise ConvergenceError("I give up!")
    points.append(o1.value)
    other_points.append(o2.value)
```

That `else` belongs to the `for`. If all 100 attempts fail, we stop with an exception. During the retries the *clock hasn't advanced*. Each attempt is trying to get through the very same millisecond.

// example: plot-blink

With Matplotlib installed, #lab("plot-blink")[`python3 plot.py`] draws both collectors.

#plate("astable.svg", 84%)[Our astable multivibrator's output. When one collector goes down, the other one goes up!]

Look at the horizontal axis. Why does it take about a third of a second to change sides when a simulation step is only a thousandth of a second? Try doubling `R_BASE`. For a blinking picture use the code from *See!* to draw two circles. Light up each circle when its collector voltage is low. Think of an LED and a resistor between the positive supply and the collector. The plot is of *voltage*. We haven't put LEDs in the simulation. Adding them would change the circuit, and to estimate brightness we'd want to know their currents.

Let's make a very rough prediction before changing the resistor. Suppose a base has just been pulled from 0.6 to −4.4 volts. It has to charge towards 5 volts through 47,000 ohms. The initial gap is 9.4 volts. When the base reaches 0.6 again, how big is the gap? 4.4 volts, roughly half the original! Since the remaining fraction is approximately $e^(-t \/ (R C))$, halving it takes $R C ln(2)$ seconds. That's `47000 * 0.000010 * math.log(2)`, about 0.326 seconds for one side to change its mind. Not bad for a guess that didn't even involve the transistor equations!

Getting a zero in all the equations doesn't necessarily mean we have followed the right solution in time. E.g. if you change `DT`, make sure you are still getting similar results. We are engineers, but don't try selling our circuit simulator to other engineers yet!

== Filters, coils and resonance <when-stables-and-unstables-meet>

We finally got a clock out of a battery! Suppose I have two such clocks, one a little bit faster than the other, and I give you the sum of their signals on a single wire. In *Hear!* we would have used a Fourier Transform to find out which frequencies were present. Can I make a piece of wire and a capacitor prefer one frequency to another without running a single line of Python?

Revisiting capacitors, we know they are elements that resist a *_change_* in the voltage applied to them. E.g. if you connect a DC voltage source to one through a resistor, it will slowly get charged and cancel out the voltage of the DC voltage source. After that, no current flows. Capacitors are DC blockers!

On the other hand, inductors are components that resist a change in the *_current_* flowing through them. If you suddenly connect a voltage source to an inductor, the current will go up gradually, and if you replace the voltage source with a wire, leaving a resistor in the loop, the current will not get to zero instantly, but it will slowly approach zero (Very similar to the law of inertia in mechanics!). If you don't leave a path for that current, you might end up with a surprisingly high voltage!

In fact, both capacitors and inductors store energy, but in different ways. A capacitor stores energy in the electric field between its plates, but an inductor stores energy in a magnetic field.

In the steady state, after the initial disturbances die away, when working with sine waves you can think of both capacitors and inductors as some kind of frequency-dependent resistors, with the very important difference that our ideal components give the energy back to us instead of turning it into heat! The name of this opposition to alternating current is *_reactance_*. The magnitude of a capacitor's reactance is $1 \/ \( 2 pi f C \)$ and that of an inductor is $2 pi f L$.

#plate("filters.svg", 87%)[Two ways of getting rid of some of the frequencies of a signal. We are measuring the voltage across the resistor in both cases.]

If we apply DC voltages to the circuits in the figure, $V_1$ in the circuit with the capacitor will eventually become zero, while the voltage in the circuit with the inductor will slowly increase and become $V$. Now replace the DC voltage source with an AC one and slowly increase its frequency, the situation will be reversed! You will see higher voltage amplitudes across the resistor in the capacitor circuit and lower ones in the inductor circuit.

We can claim that the first circuit is a *_high-pass filter_*, whereas the second one is a *_low-pass filter_*. By the way, what if I took my output from the two pins of the capacitor instead of the resistor?

Now, here is a fascinating idea: the voltages of a capacitor and an inductor connected in series, when we pass a sine wave of current through them, are exactly in opposite phases! The inductor voltage is proportional to the derivative of the current, while the capacitor voltage depends on its integral. For a sine these give us a cosine and a negative cosine, apart from the coefficients. At a certain frequency they will be of the very same size too, cancelling each other out! The current in our series RLC circuit (Resistor, inductor and capacitor) will be maximum at this frequency for a given input voltage amplitude. Equate those two reactances to find this magical frequency:

$ f = frac(1, 2 pi sqrt(L C)) $

where $C$ is the capacitor's capacitance in farads and $L$ is the inductor's inductance in henries.

Remember both capacitors and inductors could be used for storing energy? Let's trap some energy in them, and let it go back and forth between the two guys! In the absence of resistance it would keep doing so with the same magical frequency. Let's see what happens with a small resistance. We'll start with one volt on our capacitor, and zero current in our coil.

```python
def rlc(dt, resistance, inductance, capacitance, initial=0):
    c = Circuit()
    top, a, b = c.new_var(), c.new_var(), c.new_var()
    i = c.new_var()
    source = VoltageSource(0, c.gnd, top, c.new_var())
    c.new_component(source)
    c.new_component(Resistor(resistance, top, a))
    c.new_component(Inductor(inductance, a, b, i))
    c.new_component(Capacitor(capacitance, b, c.gnd))
    b.value = b.old_value = initial
    return c.solver(dt), source, i


solver, source, i = rlc(DT, 1, 1, 0.01, 1)
ring = []
for j in range(4000):
    solver.step()
    ring.append(i.value)
```

A voltage source of 0 volts? That's just a fancy wire! I could have connected the resistor directly to ground, but we'll soon need this wire to have a voltage.

#plate("rlc.svg", 84%)[Current in the RLC loop. Besides the loss in the resistor, our approximate way of calculating derivatives also introduces a little bit of damping.]

Now, an oscillating current in a piece of metal can cause disturbances that propagate in space! (Recall the second chapter where we discussed waves.) A bigger surprise is that if you have another piece of metal connected to another tuned circuit somewhere else, a slight oscillation can also be induced in the second circuit. Remember the experiment of the German physicist Heinrich Hertz?

=== Detecting a distant signal <lets-teleport>

Now that we have an idea of how to recognize the presence of some frequency in space through an antenna, a good next step might be to turn an LED on when the frequency is present. Unfortunately, as an electromagnetic wave propagates through space, its energy can get distributed over a very large area (Imagine the surface of a sphere that is getting bigger and bigger, the energy on the sphere is constant but the area is increasing, that's why a point light source will look less bright as you get farther from it). So the amplitude of the signal you receive on the other side can be very small.

Remember how we were able to convert AC to DC in previous sections? Assuming we have enough voltage for the diode to work, we can limit the flow of current to a single direction with a diode, and fill the voltage gaps using a capacitor. This way, the presence of a wave is converted to a DC voltage. (You might think that the capacitor will store the energy and keep it even when the signal is not present anymore, that is somehow true, but we are going to put a resistor across it, eventually discharging the capacitor when the signal is not present anymore.)

#plate("detector.svg", 80%)[A tuned circuit followed by a detector. The capacitor on the right is doing a completely different job from the one on the left!]

The output of such a circuit might not be strong enough for turning an LED on. But didn't we have a component that allowed a small current to control a much bigger one? Let's connect our detector to the base of a transistor and put the LED together with a current limiting resistor at the collector. Who is paying for the electricity consumed by the LED? The battery of the *_receiver_*!

#plate("indicator.svg", 60%)[The detector controls the transistor, the battery provides the energy for the LED.]

Unfortunately, what if the voltage doesn't even get high enough for the transistor to get interested in it? Remember that exponential in the transistor's equations. The impact of increasing the base-emitter voltage from 0.60 V to 0.61 V can be much higher than the impact of increasing it from 0 V to 0.01 V. So in order to make our transistor sensitive to small changes, it might make sense to give the base pin an initial voltage, using a pair of resistors (For voltage splitting). This is called *_biasing_*.

#plate("bias.svg", 66%)[Biasing a transistor. Pass the changes in the input voltage through a capacitor and let the two resistors on the left set the initial base voltage.]

In this last circuit, a small increase in the base voltage can cause a large *_decrease_* in the collector voltage. Why a decrease? Think about the voltage drop on the collector resistor. We have an amplifier! We can even use an amplifier before the detector if the original signal is too small. Notice that the capacitor on the input of this amplifier won't let us detect a constant DC level. Where would you put the amplifier if you wanted to keep the LED on as long as there is a signal?

== Tuning an AM receiver <can-you-hear-me-now>

By turning the signal on and off we can send Morse code for example. What if we want to send something like audio through space? Remember the telephone in the second chapter? This time we don't have a wire between the two guys. Audio itself is a wave containing many frequencies, and our circuit was able to recognize the presence of a wave with a certain frequency in space.

Let's get back to our previous circuit. We were able to control the flow of electrons by a radio wave, but there is more to that circuit! Within a certain range, the stronger (Higher amplitude) the source signal is, the higher the voltage we get from our detector. This means that the data we are sending through our transmitter doesn't necessarily have to be single bits (On/offs), but can also be floating-point values!

Waves themselves can be represented as streams of values. Now, let's suppose the voice we are going to transfer is encoded as the strength of the retrieved signal. This kind of encoding is known as Amplitude Modulation or AM. Our wave-recognizer circuit can actually receive AM signals if we choose the appropriate components! We need a capacitor big enough to fill the gaps between consecutive peaks of the carrier, but not so big that it fills the gaps in the voice itself! We can then get rid of the DC part, amplify the sound and give it to a speaker.

#plate("receiver.svg", 96%)[One possible arrangement of the pieces of an AM receiver. Notice the shape of the signal at each step.]

If we want to allow the user to listen to different stations, we'll need a tuned circuit with a variable resonant frequency. The resonant frequency can become variable if either the capacitor or the inductor becomes variable. A variable inductor is pretty straightforward: since an inductor is a wire coil, you can select how much of the coil you want to use in the circuit.

#plate("taps.svg", 62%)[Picking different numbers of turns of a coil. Which connection would you choose for the higher frequency?]

So far we have been able to detect signals and we didn't discuss much about how we can generate those signals. Remember the plot of the current in our RLC circuit? Unfortunately, the signal generated using this method is not a steady one and needs someone/something to persistently give back the energy lost in the resistor, otherwise the swing will stop!

Our blinker keeps oscillating as long as we give it power. Its output looks more like a square wave than a sine wave. An ideal square wave of frequency $f$ spending equal time in both states has a fundamental at $f$ and odd harmonics ($3 f \, 5 f \, 7 f \, dots.h$), possibly with a DC component. That's the Fourier *series*. Our FFT of a finite recording won't necessarily give us such a tidy list. Remember leakage and aliasing?

Using square waves as a medium for transmitting data might cause you legal problems! That's because not all frequencies are allowed to be transmitted since they can interfere with signals sent by other entities. Fortunately we are going to build an imaginary radio station that doesn't even exist outside our Python program!

We'll call our next function `antenna`, but look what a lousy antenna it is! At about 1.5 Hz the wavelength of a radio wave in free space would be about 200,000 kilometers. Our little function just subtracts an offset, reduces the amplitude and adds noise. We can test a filter with it. We can't use it to predict whether a wire on my desk will pick up a blinker on yours.

```python
def antenna(signal):
    for v in signal:
        noise = random.uniform(-0.004, 0.004)
        yield (v - 2.5) * 0.02 + noise

random.seed(42)
received = list(antenna(points))
```

Now, let's see if an RLC loop can detect the signal generated by an Astable Multivibrator. From the plot, a cycle takes about 0.68 seconds. Let's tune one receiver to this frequency and another one to twice this frequency, and apply the very same signal to both of them. Remember the wire with a voltage? Here you go:

```python
def tune(frequency):
    L = 1
    C = 1 / ((2 * math.pi * frequency)**2 * L)
    solver, source, i = rlc(DT, 1, L, C)
    result = []
    for v in received:
        source.volts = v
        solver.step()
        result.append(i.value)
    return result

right = tune(1 / 0.68)
wrong = tune(2 / 0.68)
for signal in [right, wrong]:
    print(round(max(abs(v) for v in signal[-1000:]), 4))
```

#plate("tuning.svg", 91%)[The noisy voltage and the currents in our two receivers. The guy who is listening to the wrong station is having a very boring time!]

How come the first current looks so much like a sine wave when we never used the sine function in our blinker or our receiver?! Remember how we got rid of the high frequencies of an image using the Fourier transform? We have built a circuit which is particularly interested in a small neighborhood of one frequency.

Try `tune(3 / 0.68)` instead of `tune(2 / 0.68)`. Looking at the largest absolute current in the last second, I got 0.0458 A at the original frequency, 0.0033 A at twice that frequency and 0.0120 A at three times the frequency. We moved *farther* away and got a stronger signal! Remember the odd harmonics of a square wave? Don't expect exactly zero at twice the frequency either. Our blinker isn't an ideal square wave, the receiver isn't interested in just one frequency and we added noise ourselves.

== Can we get our song back? <envelope-detector>

So far we have measured a current. We've tuned our circuit to one very very low frequency. Nobody has got a song out of it yet! Let's assume we've selected the station and see what happens *after* that part of the circuit.

I'll sing a ridiculously slow song, a 5 Hz sine. You won't hear it, but you can count the five ups and downs of its graph. We'll make the amplitude of a 1,000 Hz carrier equal to `1 + song / 2`. Why not simply multiply by `song`? At the bottom of the wave our amplitude would be negative. A detector looking for the height of the peaks wouldn't know the difference between −1 and 1!

Start a new file, `radio.py`. Let's make the diode ideal. Whenever the incoming voltage exceeds the voltage of the capacitor it charges the capacitor immediately. Otherwise the capacitor is on its own with the resistor, losing a little bit of its voltage as we just calculated. How much does it remember after one sample?

```python
import math

def listen(tau):
    rate = 16000
    keep = math.exp(-1 / (rate * tau))
    voltage = 0
    heard = []
    for i in range(rate):
        t = i / rate
        song = math.sin(2 * math.pi * 5 * t)
        carrier = math.cos(2 * math.pi * 1000 * t)
        incoming = (1 + song / 2) * carrier
        voltage = max(incoming, voltage * keep)
        heard.append((song, 2 * (voltage - 1)))
    return heard

for tau in [0.00005, 0.02, 0.5]:
    pairs = listen(tau)
    error = sum(abs(a - b) for a, b in pairs) / len(pairs)
    print(tau, round(error, 3))
```

```
5e-05 1.352
0.02 0.046
0.5 0.62
```

#plate("envelope.svg", 92%)[The first fifth of a second. The dotted line is what I sang. How long should the receiver remember the last peak?]

Let's disconnect the antenna just as the voltage reaches 1. After 16 samples, i.e. one cycle of the carrier, how much is left? With `tau = 0.02` we get `keep**16`, about 0.951. Now wait a total of 1,600 samples, half a cycle of the song. We're down to about 0.007! Connect the antenna again. `max` lets a new peak rescue us from that slow death. If the voltage follows `1 + song / 2` closely enough, subtracting 1 and multiplying by 2 gives us our song back.

One carrier cycle takes 0.001 seconds. A whole cycle of my song takes 0.2 seconds. Our middle `tau` (The product of resistance and capacitance) is long compared to the first one but short compared to the second one. The first receiver keeps forgetting the peak between two visits of the carrier. The last guy remembers the loudest part so well that he can't hear me getting quieter!

We just used the very same idea we used for getting rid of the gaps in the output of our bridge. This time, some of the gaps were the very information we wanted to keep.

== Four radio circuits on one desk <four-radio-circuits>

I have two transmitters on my desk, one AM and one FM. Both get the same 1,000 Hz whistle from my microphone. I give you two receivers and four identical sockets. I forgot to label the sockets! What will you hear if you connect the wrong pair?

There's one thing I didn't like about our last experiment. I sat there calculating the voltage of the carrier myself! Didn't we just spend God knows how many pages building a circuit simulator? Let's give it a microphone voltage and a bunch of components and see if we can get it to produce the carrier too.

Open #lab("radio-wiring")[`stations.py`] beside `electronics.py`. Before running it, mark the two boxes where you expect the smallest errors. Which wrong connection will give us nearly complete silence?

#table(
    columns: (36%, 32%, 32%),
    table.header([Mean error in volts], [AM receiver], [FM receiver]),
    [AM transmitter], [?], [?],
    [FM transmitter], [?], [?],
)

Follow one signal from the transmitter to the speaker. You can compare your predictions at #trail(6, "radio-bench")[the bench] and come back to wire the other pair.

=== Three more components <radio-parts>

Remember the equation our voltage source gave us? If we ground its negative terminal and ask it for zero volts, its equation simply says that the voltage of the positive terminal is zero. Now subtract `gain*x.value` from the left side of that equation. What have we built? An amplifier! What should we add to the corresponding entry of the Jacobian?

// example: radio-wiring

The answer was `-self.gain`. We're assuming an ideal powered amplifier. Its input draws no current. With a gain of 1, why the hell would I pay for a component that gives me back the exact voltage I gave it? Because I can now draw current from the copy without discharging the poor capacitor I was measuring!

For our second component, give me two inputs. If the voltage at the first one is greater than or equal to the second one give me 2 V, otherwise give me −2 V. That's a *_comparator_*. And for the third one give me a resistor whose resistance is either 2 Ω or 100 million ohms, depending on another voltage. There's our electronic switch!

Why does `drop` return −2 when I asked for a positive 2? Because we're solving `output - 2 = 0`! Both the comparator and the switch look at `old_value`. Otherwise Newton might turn the switch on and off a hundred times in the middle of solving *one* set of equations. The price we pay is a delay of one step per decision. Here that's half a microsecond. The `@property` lets the old `Resistor` ask for `self.ohms` just as it always did.

=== AM transmitter: who keeps flipping the switch? <am-transmitter>

Cover up the bottom half of the circuit. Suppose the capacitor is empty and the comparator has just given us 2 V at Q. The two resistors on the positive input give us a quarter of that at H, i.e. 0.5 V. Meanwhile, through the 23 kΩ resistor, the capacitor is trying to get to 2 V. Will it ever get there?

#plate("am-tx.svg", 100%)[AM transmitter. Q charges and discharges the capacitor at V. Q also selects which of the two switches conducts. Follow X to T. Below, the dashed curve is V and the solid one is T. Both windows are 125 µs wide.]

As soon as V gets past 0.5 V the comparator changes its mind. Q becomes −2 V. The really cool thing is that *the finish line moves too*! H is now −0.5 V. By the time the capacitor gets to that one, the guy is going to change his mind again. We have an oscillator. And who started it? Both inputs were zero. Remember the equal sign in `>=`?

Now uncover the rest. The two equal resistors put E halfway between the microphone voltage M and 4 V. One amplifier gives us E and the other gives us its negative. When Q is positive we close the upper switch, otherwise the lower one, once we've started oscillating. If M goes from −1 to 1 V, the size of the swings at X goes from about 1.5 to 2.5 V on either side of zero. Did the capacitor notice anything? No! That's AM.

The last 50 Ω resistor is our *_dummy load_*. It takes the place of an antenna on our desk. The other 50 Ω is the output resistance. With M at zero, predict the height of a positive peak at T. Did you remember the 2 Ω of the switch? I got about 0.98 V. Our carrier is a square wave. Remember those harmonics? Let's keep this station on our imaginary desk!

Give each circuit one input and as many voltmeters as you like. Put their probes on the nodes in the last tuple we returned. Let the solver worry about *all* the currents and voltages, including the ones we're not looking at.

Stop here for a minute and try `period(am_tx(), 0)`. I got 50 steps between two consecutive rising edges of Q. That's 25 µs, i.e. 40 kHz. Search our program for the number 40000. Who told the circuit to oscillate at this frequency?!

Let's check it on paper. On the way from −0.5 to 0.5 V we're aiming for 2 V. So the distance still to go shrinks from 2.5 to 1.5 V. Remember the exponential in our blinker? With a time constant of 23 µs, half a trip around our loop should take about $23 ln(2.5 / 1.5) approx 11.75$ microseconds. The program gave us 12.5. We check the finish line only once every half microsecond and the comparator takes a step to react. Now try `period(am_tx(2e-9), 0)`. I got 96 steps. Which component did you just change?

=== AM receiver: catch the peaks <am-receiver>

Let's record the voltmeter at T and use a voltage source to play the recording into the receiver. This gives us the effect of an ideal buffer between the two circuits. Change anything you like in the receiver. It won't change the voltage we recorded.

#plate("am-rx.svg", 100%)[AM receiver. Compare the square wave we fed it with the voltage at U. Follow the current through the diode into the 10 nF capacitor. The dashed curve is D. P is a buffered copy for the audio circuit.]

Check the resonance of the coil and the 15.83 nF capacitor. Now remember the `max` we used in `radio.py`? Look for it in `am_rx`. Where did it go? This time it's up to our exponential diode to decide how much current gets through. In fact, when the diode takes current from U, it changes U itself. The solver has to satisfy both the tuned circuit and the detector at the same time!

The 10 kΩ resistor gives the capacitor a way to discharge when the diode hardly conducts. Their product is 100 µs. Compare that with 25 µs between visits of the carrier and 1,000 µs between visits of my whistle. We'll connect the speaker in `audio` in a minute.

=== FM transmitter: exchange two wires <fm-transmitter>

Give me back my AM transmitter. I'll disconnect the wire feeding the timing resistor and the one feeding the load. Now let X charge the capacitor and let Q drive the load. What did I just do?!

#plate("fm-tx.svg", 100%)[FM transmitter. Compare the two wires on the right with those in the AM drawing. They cross without touching. The finish lines at H are still the same. Does V take as long to get from one to the other?]

Put a finger on V when it's zero and Q has been positive for a while. With 2.5 V at X we have more current going into that capacitor than with 1.5 V. Same amount of charge to get to the finish line, less time! Who controls the voltage at X? My microphone! We just built the *_voltage-controlled oscillator_* (VCO) we needed for #trail(2, "frequency-modulation")[FM].

```python
def fm_tx(cap=1e-9):
    c, mic, h, v, q, x = parts()
    c.new_component(Resistor(22000, x, v))
    c.new_component(Capacitor(cap, v, c.gnd))
    t = load(c, q)
    return c, mic, (h, v, q, x, t)
```

You caught me! I also changed the 23 kΩ resistor to 22 kΩ. We've put the delay of the switches inside the loop. I trimmed the resistance to get back to 50 steps with a silent microphone. Q still goes from −2 to 2 V. How big a swing do we get at T?

=== FM receiver: pay me once per cycle <fm-receiver>

How do I get paid more when you make me work faster? Give me a fixed amount of money every time I finish a job. Now if I finish twice as many jobs in a second I'll be making twice as much money per second. Let's get paid in pulses!

#plate("fm-rx.svg", 100%)[FM receiver. The first comparator turns U into a square wave at Z. The 330 pF capacitor and the resistor turn the edges into spikes at D. The second comparator pays us only for the part above 1 V. Count the pulses at P.]

Imagine Z jumping from −2 to 2 V. Can the voltage *across* the capacitor jump? No. So the other end has to jump up too! Then the resistor pulls D back towards zero. When Z goes down we get a negative spike. How many times does that one get above 1 V? There's our one payment per cycle!

With the microphone at zero I measured 9 steps at the high level of P out of every 50. Its average is $(9 times 2 + 41 times (-2)) / 50 = -1.28$ volts. Squeeze more pulses into a second and the average goes up. Try `fm_rx(680e-12)`. I got 17 high steps per cycle. Did we change a counter in the program? We changed a capacitor!

=== Which receiver goes with which transmitter? <radio-bench>

Both receivers give us something at P that changes very rapidly, something constant and, hopefully, my whistle. We want the part *in between*. Recognize these guys?

#plate("radio-audio.svg", 100%)[Two low-pass sections followed by a high-pass section. The amplifier drives an 8 Ω resistor standing in for the speaker. I picked gains of 7 and 9 to get roughly a volt of audio out of the AM and FM receivers respectively.]

Notice that when we charge the 4.7 nF capacitor we're taking current from the circuit with the 47 nF capacitor. We can't pretend they're two independent filters. Fortunately nobody told our `Solver` to pretend anything!

```python
if __name__ == "__main__":
    n = fs//500
    for tx in [am_tx, fm_tx]:
        print(tx.__name__, [period(tx(), m) for m in (-1, 0, 1)])
        t = run(tx(), song)[-1]
        for rx in [am_rx, fm_rx]:
            out = run(rx(), t)[-1]
            pairs = zip(song[-n:], out[-n:])
            error = sum(abs(x-y) for x, y in pairs)/n
            print(tx.__name__, rx.__name__, round(error, 3))
```

```
am_tx [50, 50, 50]
am_tx am_rx 0.09
am_tx fm_rx 0.638
fm_tx [66, 50, 40]
fm_tx am_rx 0.766
fm_tx fm_rx 0.077
```

#plate("radio-test.svg", 100%)[The last two milliseconds of our four millisecond recording. The dotted curve is the microphone voltage. The solid one is the voltage across the speaker. The first name on each plot is the transmitter.]

Run `python3 stations.py`. The lists give the period in steps when we hold M at −1, 0 and 1 V. The other four numbers are mean absolute errors in volts. Neither receiver got to peek at `song`. Only the guy marking the exam did!

Why is the FM receiver almost silent on AM? The peaks change height, but the zero crossings hardly move. So why isn't the AM receiver completely silent on FM? Our tuned circuit doesn't give the same gain at every frequency. Even the time the detector has to discharge between peaks changes!

Want to see where I got that 9 from? Start Python in the same folder. Give the FM transmitter 500 samples of absolute silence. Look at the last cycle, after the receiver has settled.

```
>>> from stations import *
>>> t = run(fm_tx(), [0]*500)[-1]
>>> u, d, p, speaker = run(fm_rx(), t)
>>> sum(v > 0 for v in p[-50:])
9
>>> u, d, p, speaker = run(fm_rx(680e-12), t)
>>> sum(v > 0 for v in p[-50:])
17
```

Here's another experiment. Give `run(am_rx(1e-6), t)` a recording of your whistle, this time made with `t = run(am_tx(), song)[-1]`. Before you run it, multiply the new capacitance by 10 kΩ. How many whole cycles of the whistle is that capacitor going to remember? Now try the opposite extreme, `am_rx(1e-10)`. Look at D before blaming the poor speaker!

== A television with one dot <crt-tv>

Let's replace the speaker of our radio with a lamp. I can now sit in my house and change the brightness of a lamp in yours. Congratulations! We just built a television with a resolution of one pixel!

Now I want to send you a picture with a million pixels. How many radio stations do you think I'm going to need?

Turn off the lights, point a flashlight at the wall and draw a circle with it as fast as you can. How many light bulbs did you use to draw the circle? What if I could move that little spot on your wall and, at the same time, do whatever the hell I wanted with its brightness?

#plate("crt-tube.svg", 100%)[Inside a black-and-white TV. Follow the electrons from the hot cathode on the left to the bright spot on the right. The dashed paths show two other places we could have sent the same beam. Only one spot is being hit at a time.]

Instead of moving a flashlight around, let's shoot electrons at the inside of a glass screen. Coat it with something that gives off light when hit by electrons, a *_phosphor_*. Heat up a piece of metal, the cathode, so that electrons can escape from it. A positive voltage on the anode accelerates them and electric fields focus them into a narrow beam. We take most of the air out of the tube so the electrons can get to the screen. There's our *_cathode-ray tube_* or CRT.

Remember the transistor? We have a similar job for the little grid near the cathode. Make it sufficiently negative relative to the cathode and it repels the electrons. Let more through and our spot gets brighter. That's one of our three controls, B.

What about the other two? Send a current through a coil and you get a magnetic field. A magnetic field can bend the path of a moving electron. Put two sets of coils around the neck of the tube. Change the current in one set to move the spot left and right, X. Use the other set to move it up and down, Y. Now we have a ridiculously fast flashlight!

=== How would you send me a T? <crt-sweep>

Get a piece of paper and draw fifteen little squares, five across and three down. Put your pencil on the top left square. I'll tell you when to press down. Move to the right, one square at a time. Press, press, press, press, press. Good! Go back to the left and come down one row.

Did you lift the pencil before going back?!

#plate("crt-sweep.svg", 100%)[The path, the picture and the three signals that produced it. Read down the graphs at tick 5. The spot is halfway back, halfway down to the next row and completely dark. Find the two ticks that draw the stem of the T.]

Let's write `crt.py`. My picture is a list of rows, just like the ones we made in #trail(3, "anatomy-of-a-computer-image")[See!]. Let's measure deflection in squares instead of amperes. Zero on both axes puts us at the top left. For brightness I'll use 0 for black and 255 for white. Each time you ask `scan` for the next sample you get the values of all three signals at the next tick of our imaginary clock.

```python
letter = [[255, 255, 255, 255, 255],
          [  0,   0, 255,   0,   0],
          [  0,   0, 255,   0,   0]]

def scan(picture, blank=True):
    h, w = len(picture), len(picture[0])
    back = max(2, w//4)
    for y, row in enumerate(picture):
        for x, brightness in enumerate(row):
            yield x, y, brightness
        next_y = (y + 1) % h
        for i in range(1, back + 1):
            t = i/back
            yield (w-1)*(1-t), y+(next_y-y)*t, 0 if blank else 255
```

Look at the first seven triples. At tick 4 we're at `(4, 0, 255)`. At tick 5 we have `(2.0, 0.5, 0)` and at tick 6 we have `(0.0, 1.0, 0)`. This fast trip back is called *_flyback_* and lifting the pencil is called *_blanking_*. What does the `% h` do on the last row? We have to get all the way back to the top left to draw the next picture!

=== Where do the other fourteen dots live? <crt-screen>

The guy who wrote `scan` has a whole picture in his memory. I'm not going to give the tube access to that memory. I'm not even going to tell it that it's drawing a T! Let's put a camera in front of our TV and leave the shutter open for one frame.

// example: crt-camera

Look for `photograph` in #lab("crt-camera")[`crt.py`]. It gets only the triples. The test compares its exposure with the original T, byte for byte.

What's all this business with `steps`? Suppose the spot moves four squares in one tick. It didn't disappear from here and magically appear over there. It went through the other squares too! So we divide that tick into four little intervals and give each square a quarter of the light. Notice the `+=`. Going over a bright spot with the beam off doesn't erase the light that has already entered our camera.

On the TV itself, the phosphor keeps glowing for a little while after the beam leaves. Our eyes also collect light over time. Keep repeating the trip fast enough and we see a steady T. Slow it down and we start noticing the flicker. The array `light` belongs to our camera. We didn't solder fifteen little memory cells to the glass!

=== Can you see the return trip? <crt-moon>

Let's put our #trail(3, "circle")[Moon] on television. Remember how we made it out of two circles?

#plate("crt-moon.svg", 100%)[Three exposures of our screen. From the left: close the shutter halfway through the frame, wait for the whole frame, forget to lift the pencil. Which trip made that long diagonal line?]

Run `python3 crt.py`. Open `beam.csv` in a text editor. That's all we gave our tube! For every 96 ticks of drawing we spent 24 coming back. That's $120 times 72 = 8640$ ticks per picture. If we want 50 pictures a second, how fast does our clock have to tick? Now compare `tv.pgm` with `oops.pgm`. We changed one argument and didn't touch a single pixel of the Moon.

Wait a minute! I promised you *one* lamp whose brightness I could change from my house. Now I have to send you X and Y as well? Look at the graphs again. If I replace the T with a picture of your face of the same size, which of the three graphs changes? Only B! Your TV can generate the two sweeps itself. It just needs to know when to start a new line and when to go back to the top. That's what the *_synchronizing pulses_* in a television signal are for.

I expected the diagonal. I didn't expect that dotted vertical line! Halfway back we're at column 47.5 and halfway between two rows. Ask Python for `round(0.5)`, `round(1.5)` and `round(2.5)`. Which row got picked twice? Those dots tell us something about *our simulation*, not about the glass!

Here's a silly experiment. In `photograph` replace `col` with `w-1-col` on the line containing `+=`. Did I send you a different Moon or did you connect one of your coils backwards?

And a color TV? Remember how we fooled the eye in #trail(3, "history-of-colors")[See!]? Give me three beams, red, green and blue phosphors and a metal mask full of little holes. The beams come at each hole from slightly different directions, so each lands on its own color. We steer them together but control their brightness separately. There's a job for those three numbers in each pixel of your PPM file!

== How does your phone know where you are? <gps>

You can start with `examples/6/gps.py`. It includes the solver from the circuit experiment. Keep an eye on the clock as well as the position.

Here's another job for our radio receiver. Instead of asking it *what* the guy at the other end said, let's ask it *when* he said it. And let's put the guy in orbit!

I'm standing somewhere on a straight road 10 kilometers long. There's a transmitter at each end. Both have very good clocks and keep telling me what time it is. Subtract the time a message was sent from the time I received it and multiply by the speed of light. According to my watch I'm 5 kilometers from one end and 9 from the other. Where am I?

#plate("pseudorange.svg", 85%)[The road hasn't grown by 4 kilometers! The two arrows on top show what I measured from A and B. Shorten both by the same amount until they meet.]

My watch is fast. Both messages seem to have spent a little too much time on the way. Take 2 kilometers off each answer and you'll find me 3 kilometers from A. Notice what just happened. With no idea where I was *or* what time it was, we figured out both!

That's my favorite part of the Global Positioning System (GPS). The satellites don't have to know that my phone exists. They broadcast timing signals and information from which the receiver can calculate where they were when the signals left. The phone compares the arriving codes with copies it generates itself. Let's skip the job of identifying and timing those signals and pretend we already have four readings.

Start `gps.py` with `Var`, `ConvergenceError`, `solve` and `Solver` from our circuit simulator, including `import math`. We'll use kilometers and seconds. Make the Earth a ball of radius 6,370 centered at the origin. Put four satellites on a much bigger ball. These are snapshots of their positions at transmission, all expressed in the same coordinate system.

```python
c = 299792.458

def satellite(direction):
    length = math.hypot(*direction)
    return tuple(26560 * v / length for v in direction)

sky = [satellite(d) for d in [(6, 3, 2), (1, -1, 0),
                              (0, 1, 1), (1, 1, -1)]]

def receive(position, fast):
    return [math.dist(position, s) + c * fast for s in sky]

phone = (5460, 2730, 1820)
readings = receive(phone, 80e-6)
print(round(readings[0], 3))
```

The first satellite is directly overhead. You can check the answer without Python. Subtract 6,370 from 26,560 and you'll get 20,190. My clock is fast by only 80 millionths of a second and the answer is `20213.983`. I just added almost 24 kilometers to the distance! No wonder they call this measurement a *_pseudorange_*.

Why four satellites? With an accurate clock, one distance would put us somewhere on the surface of a sphere around one satellite. Two such spheres usually intersect in a circle if they meet, and the third can narrow the circle down to two points. We might be able to rule one out because it's nowhere near the Earth. But we don't even know the radii of the spheres yet! Just like the road, we have one extra unknown, the same error in all the radii.

Let's call the three coordinates of our guess $x$, $y$ and $z$, and the extra distance on account of our lousy clock $b$. For a satellite at $\( X \, Y \, Z \)$ which gave us the reading $p$, here's one of the four functions we'd like to make zero:

$ r = sqrt((x - X)^2 + (y - Y)^2 + (z - Z)^2) quad quad f = r + b - p $

What's the derivative with respect to $x$? The square root gives us $1 \/ (2 r)$ and the square inside gives us $2 (x - X)$. Multiply them. We have the first entry of a row of our Jacobian! The last entry is even easier. If I increase $b$ by 1, how much does $f$ increase?

```python
def locate(satellites, readings):
    if len(satellites) != 4 or len(readings) != 4:
        raise ValueError("Four equations, please!")
    variables = [Var(i) for i in range(4)]
    xyz, bias = variables[:3], variables[3]
    solver = Solver(variables, dt=0)

    def observe(i, s, p):
        def distance():
            return math.dist([v.value for v in xyz], s)

        solver.add_func(i, lambda: distance() + bias.value - p)
        for j in range(3):
            solver.add_deriv(i, j, lambda j=j:
                             (xyz[j].value - s[j]) / distance())
        solver.add_deriv(i, 3, lambda: 1)

    for i, s in enumerate(satellites):
        observe(i, s, readings[i])
    solver.step()
    return tuple(v.value for v in xyz), bias.value / c

position, fast = locate(sky, readings)
print([round(v, 3) for v in position], round(fast * 1e6, 3))
```

`[5460.0, 2730.0, 1820.0] 80.0`. Did you notice that we started at the *center of the Earth* with a perfect clock? We even called `step` with `dt=0`. We're trying to find out where we were at one instant, not where we'll be a second later. The `j=j` saves the current column number for when the solver calls the function. Otherwise all three guys would wait until the loop was over and give us the derivative with respect to $z$!

Now delay the signal from just the first satellite by a millionth of a second. Perhaps it bounced off a building. How far did we move?

```python
late = readings.copy()
late[0] += c * 1e-6
wrong, clock = locate(sky, late)
print(round(1000 * math.dist(wrong, phone), 1))
```

`401.0` meters! We didn't move at all. Yet Newton found a new position and a new clock setting that satisfy all four equations to our tolerance.

Hold on! Light travels about 300 meters in a millionth of a second. How did we manage to move 401?! For the experiment with just one late signal, print `clock * 1e6`. I got about 79.691 instead of 80. Our clock now contributes about 92.6 meters *less* to every reading. Try `math.dist(wrong, s) - math.dist(phone, s)` for each `s` in `sky`. In kilometers I got about `0.3924, 0.0926, 0.0926, 0.0926`. Subtract the missing 92.6 meters from each. There's our extra 299.8 meters on the first reading and practically nothing on the other three. Moving a point doesn't change its distance from every satellite by the length of the move!

Try delaying *all four* signals by the same amount instead. You should get the old position back, with a clock that's 81 microseconds fast. Can our program tell the difference between four identical delays and a change in the clock?

Four equations don't guarantee four useful pieces of information. Try putting a copy of the first satellite in place of the last one and giving it the same reading. Even with four different satellites, bad geometry can magnify small errors and a different initial guess can lead to trouble. Real receivers can use more satellites and look for a best fit. They also have to account for satellite clock errors, the atmosphere and the rotation of the Earth while the signals are on their way. And a phone can use other navigation systems, Wi-Fi and cellular signals too.

I have a much shorter trip in mind now. For this one let's give ourselves a perfectly good position sensor. Will knowing where we are be enough to get us where we want to go?

== How do I get a wire to turn a wheel? <electric-motors>

Keep `motors.py`, `physics.py` and `electronics.py` together. For a rotating field instead of a cable drum, try the #lab("ac-motor")[AC motor workshop].

Before we go anywhere, I need a motor. Come to think of it, didn't we already have one? Remember how we turned a shaft and got electricity out of our #trail(6, "how-to-push-the-electrons")[generator]? What if I give the damn thing electricity and ask for the rotation back?!

Put a piece of wire between the poles of a magnet and pass a current through it, perpendicular to the magnetic field. The wire gets pushed sideways. Reverse the current and it gets pushed the other way. Now bend the wire into a loop. The current is coming towards you on one side and going away from you on the other. Didn't I just arrange for the two forces to cancel each other?!

=== A DC motor that keeps changing its mind <dc-motor>

Put both hands on a steering wheel. Push up with your left hand and down with your right hand. Did you move the car upwards? No. Did you turn the wheel? Of course! The forces cancel but their turning effects, their *_torques_*, add up. The part that turns is called the *_rotor_* and the part that sits still is the *_stator_*.

#plate("motor-dc.svg", 100%)[Looking down the shaft. The field goes from N to S. A dot means current coming out of the page, a cross means going in. Follow the piece of copper marked A through half a turn. It has changed sides. What else has changed?]

If I keep pushing A up after it gets to the right, I'll be trying to undo all my hard work! And if I solder the battery wires to the rotating loop, how many turns do you think I can get out of it before I have a knot?

Cut a copper ring in half. Attach one end of the winding to each half and let the ring turn with the shaft. Press two stationary contacts, called *_brushes_*, against it. Each half takes turns touching the positive brush. This rotating switch is the *_commutator_*. The battery is giving us DC and yet the current in A reverses every half turn! With a single loop there's an awkward position where we have no turning effect at all. Give the rotor several windings at different angles and the commutator more segments.

=== Who told the battery I was holding the shaft? <motor-load>

I've got a 12 V motor. The resistance of its winding is 2 Ω. How much current does it draw? If you said 6 A, you're assuming the shaft isn't turning and we've waited for the current in the coil to settle. Let go of the shaft. What did we say would happen if we turned a generator?

The motor generates a voltage of its own, opposing the one we applied. This is called the *_back EMF_*. For my imaginary permanent magnet motor, every radian per second of angular speed gives me 0.1 V and every ampere gives me 0.1 newton meters of torque. Let's put the generator right back into our circuit simulator!

Start `motors.py` beside `electronics.py` and `physics.py`. I'll give the wire an inductance of 20 mH. Remember how we divided force by mass to get acceleration? Divide the net torque by the *_moment of inertia_* to get angular acceleration. I've picked 0.001 kilogram meters squared. Subtract a little friction proportional to speed and, after a second and a half, apply a brake.

Have another look at `Body`. Call its position an angle, its velocity an angular velocity and its mass a moment of inertia. Can you find a single line of our physics engine that we have to change?!

```python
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
```

```
1 0.55 0.05
34 5.33 13.93
1500 1.0 99.99
3000 2.5 70.0
```

#plate("motor-load.svg", 100%)[Milliseconds, amperes and radians per second in the printout. The extra voltage source in the drawing is the motor acting as a generator. At the vertical line I applied 0.18 newton meters of braking torque. Which changed first, the speed or the current?]

At 100 radians per second our generator gives us 10 V. That leaves only 2 V across the resistor once the current settles. There's our 1 A! My brake slows the shaft down. That reduces the opposing voltage, which increases the current, which increases the torque. At 70 radians per second we're down to 7 V. Check the last line: $(12 - 7) / 2 = 2.5$ amperes. Now check the torques. Does $0.1 times 2.5$ cover both $0.001 times 70$ and the brake?

One last check. The battery is now paying $12 times 2.5 = 30$ watts. The wire is wasting $2 times 2.5^2 = 12.5$ watts as heat. Multiply torque by angular speed. Did you find the missing 17.5 watts? We're averaging over the turns of the commutator here. We haven't tried to simulate each brush bouncing on the copper.

// example: ac-motor
Now wind a cable around a drum of radius 0.1 meters. To pull the cable with a force of 20 newtons I need $20 times 0.1 = 2$ newton meters at the drum. I can finally turn a request for force into a request for torque. But who decides how much force to ask for?

== An elevator with a memory: PID <controlling-the-world>

Time for our second appointment. This one should be a piece of cake. In the reference frame of the building both the floor and my destination mark are sitting still. Let's ignore the rotation and motion of the Earth for this short trip.

Start `lift.py` beside `physics.py`. Here's my first attempt at a `go_to` function for an elevator. Turn the motor on, keep reading the height in a `while` loop, and the moment we reach our floor, turn the motor off.

We're right beside the door again. This time the door is standing still and we're the ones getting away from it!

Let's make a very very simple imaginary elevator which can go up and down as much as we want, even below the ground. Let's also choose the units in such a way that both the mass of the elevator and the gravitational acceleration are 1. I want to go from the height of 0 to 10. Let me propose a solution. Subtract the current height from 10, call the result `error`, multiply it by a constant and use the result as the force of the motor (A negative force means that the motor is pulling us down).

Well, this is very similar to attaching the elevator to a spring! If you are 1 meter away, the spring pulls you a little bit, and if you are 10 meters away, it'll pull you 10 times as hard. Can you guess what's going to happen in the absence of air resistance? How about adding some artificial air resistance, by subtracting a multiple of the velocity from the force of the motor?

Suppose we've finally stopped at a height of 10. Both the error and the velocity are zero. So the force our motor is applying is also *_zero_*. Who the hell is going to hold the elevator there?!

We can simply add 1 to our force, but what if someone else gets into the elevator too? Instead, let's remember all the errors we have had so far. If we are a little bit below the destination for a long time, even though the error is small, the *_sum_* of all those little errors is going to get pretty big, increasing the force of the motor. And the interesting part is, when the error becomes zero, the sum is still there!

What we just invented is known as a *_PID controller_*. P stands for Proportional, I for Integral and D for Derivative. Here is the scary version of what I just told you:

$ u \( t \) = K_p e \( t \) + K_i integral_0^t e \( tau \) d tau + K_d frac(d e \( t \), d t) $

Notice the plus sign before the derivative. Didn't I tell you to subtract the velocity? Well, what's the derivative of 10 minus the height?! This trick relies on the target being fixed. If the target moves, the rate of change of the error is the *difference* between its velocity and ours.

```python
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
```

Look only at the two final heights first. Which elevator would you take? Now look at the highest point of each trip.

#plate("pid.svg", 91%)[Our elevator with a P, a PD and a PID controller. Which one would you like to be in?!]

`9.75 10.0`. Where did that 0.25 come from? Multiply it by 4 and you'll know! Now, how did I come up with the 3 coefficients? Try playing with them a little bit. Can you make the elevator reach its destination without first visiting the guys living upstairs?!

Try `max(pd)` and `max(pid)`. PD only went up to 11.32. PID, the one that ended up in the right place, went all the way up to 12.94! If you tell me which of my elevators is better, I'll ask you how long you waited before looking at them.

Let's say I'm happy anywhere between 9.9 and 10.1. Find the *last* index where the elevator was outside this interval. Try `max(i for i, h in enumerate(pid) if abs(h - 10) > 0.1)`. I got 893. Since the first measurement was at 0.01 seconds, the first one that stayed inside for the rest of the trip was at 8.95 seconds. Try `pd` instead. Still outside after 30 seconds! Measuring the first time we passed 10 would have told us a completely different story.

Where could we start looking for those coefficients? Forget the integral for a moment. Our unit mass has an acceleration of `kp * (target - height) - kd * velocity - 1`. Its equilibrium is where `kp * error` pays for gravity. So if I'm willing to tolerate a quarter of a unit of error, `kp = 4` makes sense. For this continuous spring model, critical damping, the boundary between oscillating and not oscillating, occurs at $K_d = 2 sqrt(K_p)$. Try 4 instead of 2. We're taking discrete steps so don't expect an exact match.

Try stopping the PID program after just two trips around the loop. On the first one `previous` and `error` are both 10. Our three contributions to the force are 40, 0.1 and 0. Subtract gravity and we have an acceleration of 39.1. Our new velocity is 0.391 and our new height is 0.00391. On the second trip the derivative is `(9.99609 - 10) / 0.01`, i.e. −0.391. Look who's already trying to slow us down, when we have practically the entire trip ahead of us!

== A very forgetful elevator <windup>

By the way, how much force did we ask for when we were 10 units away? Just the proportional part was 40! Now imagine the salesman tells you that the strongest motor he has can only give you 3. What is our integral going to be doing all the time we're impatiently waiting for the elevator to arrive?!

```python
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
```

```
17.8 10.06
11.32 10.0
```

Why would I keep asking the poor motor for *more* when it's already giving me all it's got?! In the second experiment we stop accumulating errors which would push the motor even farther past its limit. We still allow errors that help us come back. This is one way of avoiding *_integral windup_*. Both trips use the previous integral when choosing the force and the current velocity instead of estimating it from two errors.

Try changing the target or the available force. If the most your motor can give you is 0.9 and gravity is pulling you down with a force of 1, how long are you planning to tune your controller?!

== Could our elevator controller land a booster? <landing-a-rocket>

I have a better job for the guy who wrote the elevator program. I'll cut the cable, put a rocket engine under the elevator and drop it from a height of 200 meters. By the way, the ground floor is on a ship. Good luck!

Have you seen one of those videos in which a SpaceX rocket comes down backwards and stands on its feet? Which part of the rocket are we looking at? On March 14, 2023, when the first stage of a Falcon 9 landed on a ship called _A Shortfall of Gravitas_, the second stage was still taking a Dragon spacecraft towards orbit!

#plate("booster-return.svg", 100%)[Follow the two pieces after separation. The upper stage keeps going. The booster turns its engines into the direction of travel, slows down on the way in, steers in the atmosphere and finally extends its legs. A trip to a ship out at sea, drawn out of scale.]

Why bother turning around? Imagine throwing a whole lot of gas out of the bottom of the rocket. Which way does the rocket get pushed? During the climb the thrust and the velocity can both point up. During the landing burn the thrust can point up while the velocity points *down*. Same engine, opposite job!

If we're going back to the launch site, we also have to undo a hell of a lot of horizontal motion. That's a job for a *_boostback burn_*. A ship can wait for us farther along our path. An entry burn slows the booster before it gets into the thick air. See those four little pieces of fence near the top? The booster turns these *_grid fins_* to steer in the airflow. The last burn takes care of the remaining speed. The legs have a much easier job if we do that part right!

I don't have SpaceX's flight program. Let's write our own `landing.py` beside `physics.py` for the last few seconds. I'll make up a much smaller rocket, hold its mass constant, keep the deck still and give you perfect measurements. We'll even assume the engine gives us the thrust we ask for immediately, within its limits. How much trouble can we get into with such a nice rocket?!

There are three jobs here. Where am I and how fast am I moving? That's *_navigation_*. Our #trail(6, "gps")[GPS experiment] gave us a taste of that one. Where should I be a second from now? That's *_guidance_*. Now which way do I point the engine and how hard do I push to get there? That's *_control_*.

=== Why not stop ten meters above the ship? <landing-burn>

My rocket weighs 10,000 newtons. Its mass is one tonne and I've rounded gravity to 10 meters per second per second. Let's measure forces in kilonewtons. Divide 16 kilonewtons by one tonne and you get exactly the same acceleration as dividing 16,000 newtons by 1,000 kilograms. The thousands cancel!

With the engine on, I can give you anything from 12 to 20 kN. How much do you need to stay put in midair? 10 kN. Sorry, I don't have it! Even at the lowest setting, if you manage to stop ten meters above the ship you'll start going *up*. Turn the engine off and you're falling again.

We're 200 meters above the deck, coming down at 49 meters per second. I'd like to touch the deck at one meter per second, going down. Let's try a constant 16 kN. Take away the weight and we're losing 6 meters per second of downward speed every second. How long do we need to lose 48? Eight seconds. What's our average downward speed during those eight seconds? $(49 + 1) / 2 = 25$. Multiply it by 8. Hey, there's our 200 meters!

#plate("booster-burn.svg", 100%)[Five photographs, two seconds apart. Read the height at the feet. Why are the last two positions so close together even though the engine is still giving us the very same 16 kN?]

Now play the movie backwards. One second before landing we're going down at 7 meters per second. In that last second we cover $(7 + 1) / 2 = 4$ meters. So at the seven-second mark, what should we tell our elevator program to aim for? The fourth meter! *Not zero.* With $r$ seconds remaining, the speed downwards should be $1 + 6 r$ and the remaining distance should be $r + 3 r^2$.

```python
import math

from physics import move

def target(t):
    r = 8 - t
    return r + 3*r*r, -1 - 6*r
```

I've taken upwards to be positive. Remember `move` from our sliding book? Thrust is fixed for one little step, so we can use the average velocity to work out the displacement. `target` gives us an imaginary second rocket that always does exactly what we planned. Let's race it!

=== A hundred extra kilograms <landing-pid>

I've hidden a 100 kg passenger in the rocket. The engine is still giving us 16 kN. Now what's our acceleration? `16/1.1 - 10`, about 4.55 instead of 6. Before looking at the answer, guess how fast we're going to hit the deck.

Let's give our friend from the elevator a chance. I'll start him off with the force I calculated on paper. This part is called *_feedforward_*. Even before I've made a mistake, I know I'll need about 16 kN. Now let the controller *correct* that number, using the difference between the two rockets.

```python
off = (0, 0, 0)
pd = (3, 0, 3)
pid = (3, 1, 3)

class Controller:
    def __init__(self, gains, guard=True):
        self.p, self.i, self.d = gains
        self.guard = guard
        self.total = 0

    def push(self, error, rate, base, low, high, dt):
        wanted = base + self.p*error + self.d*rate
        wanted += self.i*self.total
        force = min(high, max(low, wanted))
        if not self.guard or (wanted - force)*error <= 0:
            self.total += error*dt
        return force
```

That last `if` is the trick we stole from our #trail(6, "windup")[forgetful elevator]. And what should I give the derivative guy? At the beginning of the trip I'm falling at 49 meters per second. Should he be screaming at the engine to stop me? My imaginary friend is falling at exactly the same speed. The derivative of our error is *zero*!

#plate("booster-loop.svg", 100%)[One second into the heavy rocket's flight. Follow the three corrections to the engine. Which of the two guys, the controller or the simulator of the physical world, did I tell about the passenger?]

```python
def drop(mass=1, gains=pid, h=200, v=-49, dt=0.01):
    assert mass > 0 and h > 0 and v < 0 and dt > 0
    motor = Controller(gains)
    path = []
    for k in range(math.ceil(15/dt)):
        t = k*dt
        goal, speed = target(t)
        up = motor.push(goal-h, speed-v, 16, 12, 20, dt)
        path.append((t, h, v, up))
        a = up/mass - 10
        step = min(dt, -v/a) if a > 0 else dt
        height, velocity = move(h, v, a, step)
        if height <= 0:
            velocity = -math.sqrt(max(0, v*v - 2*a*h))
            step = 2*h / (-v - velocity)
            height = 0
        h, v = height, velocity
        if h == 0 or v >= -1e-9:
            path.append((t+step, h, v, 0))
            return path
    raise ValueError("Still falling")
```

Read just the first few lines of the loop. Every hundredth of a second we look at our instruments, choose a thrust and hold it for one step. Now look at the mess I made at the end of the loop. Suppose our feet are one centimeter above the deck and in the next step we're going to go down three centimeters. What height do I report? And which of the two velocities?

Stop the step at the first of two events: the feet touch the deck or we run out of downward velocity in midair. In the first case, if we started the step at height $h$, the square of our impact speed is $v^2 - 2 a h$. Take the negative root. Now divide the remaining distance by the average downward speed to get the fraction of a second we actually used. The last row contains time, height, velocity just before contact or reversal, and a zero telling us we've shut the engine off.

```python
if __name__ == "__main__":
    for name, mass, gains in [
        ("Plan", 1, off), ("Heavy", 1.1, off),
        ("P", 1.1, (3, 0, 0)),
        ("PD", 1.1, pd), ("PID", 1.1, pid)
    ]:
        t, h, v, _ = drop(mass, gains)[-1]
        print(name, round(t, 3), round(h, 2), round(v, 2))
```

Read each row as the experiment, time in seconds, height in meters and vertical velocity in meters per second. How much does that passenger change the last number?

```
Plan 8.0 0 -1.0
Heavy 5.469 0 -24.14
P 7.95 0 -1.8
PD 7.713 0 -2.72
PID 7.984 0 -1.08
```

24.14 meters per second! Our passenger probably regrets getting in. With PD we hit at 2.72. Now look at the last line. We added an integral and got 1.08. How the hell did the integral find out about the passenger?!

Go back to the drawing. At one second we wanted to be at 154 meters, going down at 43 meters per second. We were at 153.71, going down at 43.30. P gave us about 0.87 kN and D another 0.91. I had already saved up 0.12. Add them to 16. Now try `drop(1.1)[100]`.

#plate("booster-pid.svg", 100%)[Height error and upward thrust for the same extra passenger. The curves end at contact. Look at P alone. Would you call it a better controller than PD just because it had a smaller speed at the instant we happened to hit the deck?]

To keep up with the other rocket we really needed $1.1 times (10 + 6) = 17.6$ kN. With PD, once the velocities match, P has to come up with the missing 1.6 all by itself. That costs us about `1.6/3` meters of height error. With PID, by the last full step the integral is supplying about 1.58 kN. It never weighed the passenger. It just kept the receipts!

=== When is it too late? <landing-limits>

Take the passenger out. Try `drop(1, off, h=210)` and look at the last row. We stopped about 9.92 meters above the ship. Now start at 200 meters again but spend a tenth of a second arguing about whether to light the engine. With the engine off our velocity goes from −49 to −50 and we lose 4.95 meters. Try `drop(1, off, h=195.05, v=-50)`. Same engine, same thrust. We hit at 12.63 meters per second!

How about `drop(h=80)`? I'll let you pick *any* PID coefficients. At full thrust your net acceleration is at most 10. To go from 49 to 1 you need at least $(49^2 - 1) / (2 times 10) = 120$ meters. You're short of forty meters, my friend. Try fixing that with a bigger `kp`!

=== Who moved the ship? <landing-wind>

I've cheated. So far we could have landed on a nail! Let's put the center of the ship at $x = 0$. I'm 8 meters to the right of it and moving another 2 meters to the right every second. Give me a little wind that adds another 0.6 meters per second to my sideways velocity every second. Where will I be after eight seconds if I do absolutely nothing about it?

#plate("booster-thrust.svg", 100%)[Blow gas down and to the right. The reaction points up and to the left. We want 16 kN upwards and 4 kN to the left. How much thrust do we have to buy? The arrows represent forces, not the direction we're traveling.]

About $sqrt(16^2 + 4^2) approx 16.49$ kN. Tilt a fixed thrust sideways and you lose some of the upward force. I'll give the vertical controller first pick. If it asks for all 20 kN, how much is left for steering? Zero! Otherwise, even if we have plenty of thrust left, I'll only let the sideways component get as big as a quarter of the upward one.

The real engine can pivot. If the line of thrust misses the center of mass it also turns the rocket. Imagine balancing a broom on the palm of your hand! A real vehicle has to control that rotation too. I'm going to assume somebody has already done that job for us and can point the thrust where we ask. We'll use the one-tonne flight so that a kilonewton sideways gives us one unit of acceleration.

// example: steer

Try #lab("steer")[`steer` in `landing.py`]. Predict the final error with no steering, then compare the three runs:

```
43.2 6.8 False
6.554 6.67 False
0.012 -0.004 True
```

Run `python3 landing.py`. The last three lines give us the sideways position in meters, sideways velocity in meters per second and the result of my very picky exam. Come within a meter of the center with less than half a meter per second of sideways speed. All three have the same gentle vertical touchdown.

#plate("booster-wind.svg", 100%)[Above, the three paths with the horizontal scale stretched. Below, the sideways thrust. Look at the dots at 3 seconds. One controller is still pushing left as hard as it can. The other is already braking!]

Check the first result on paper: $8 + 2 times 8 + 0.6 times 8^2 / 2 = 43.2$. In the other two trips the very first request is `4*(-8) + 3*(-2)`, i.e. −38 kN. We get −4. The integral in the second trip keeps remembering how much we wanted to go left. By the time we get to the center we're moving left at a ridiculous speed and the damn thing is still asking to go left!

Here's one row of `landing.csv`, rounded. Cover the last column. Which way would you push?

```
time (s)   height (m)   x (m)   speed (m/s)   thrust (kN)
   3          80        +0.46      -3.28        +3.50
```

Still to the right of the ship and pushing *right*?! Remember the elevator flying past our floor? We're moving left too fast. Thank the D in PID.

Did we just prove that we can land a real rocket within twelve millimeters of a spot in the ocean? Try `steer(lateral, dt=0.005)` first. Then change the wind. Then imagine the deck itself going up and down. Which velocity do you want to match now? Remember our appointment with the Moon?!

== From software to solid objects <make-it-real>

I have one last job for our elevator. Make a very small version of it and put a pen in it instead of a passenger. Now lay it down on its side. We can move the pen to any position along a line! How many more elevators do I need to draw a circle on a piece of paper? And how about lifting the pen off the paper when I'm done?

Manufacturing has always been a mystery to me. How the hell do you tell a machine to make a part of a rocket engine? I can draw the part in a Computer-Aided Design (CAD) program. But the poor motor moving the tool doesn't know anything about rocket engines. It wants to know where to go next!

Let's replace our pen with the nozzle of a 3D printer, or the cutting tool of a CNC (Computer Numerical Control) milling machine. To make life a little bit easier for ourselves we'll assume somebody has already taken care of making each motor go where we ask it to. We have seen how much trouble even one of them can give us.

== Printing and milling the same sphere <to-add-or-to-remove-thats-the-question>

Let's consider two ways of building a shape out of some material. You either:

+ Take a solid, cube-like piece of material, and start cutting it until you get the shape you want. Just like sculpting!

+ Add very small amounts of material, little by little, layer by layer, until you get the shape you want.

The first one is called *_subtractive_* manufacturing and the second one *_additive_* manufacturing. Which one is simpler? Which one has less waste?

As a human, which one is simpler? Well, I guess that depends on whether you give me a piece of marble or a box of Legos!

Start `boxes.py`. We can compare both machines with just Python. For pictures, each little cube can go to #trail(3, "d-cube")[our renderer] as twelve triangles.

Imagine dividing a piece of material into little cubes, each one having a side of length 1. Let's represent the whole thing by a Python `set` containing the coordinates of the centers of those cubes. How would you draw a sphere with those little cubes? Remember how we drew a circle in the third chapter?

```python
class RenderingLibrary:
    def __init__(self):
        self.clear()

    def clear(self):
        self.boxes = set()

    def draw_box(self, x, y, z):
        self.boxes.add((x, y, z))

    def draw_sphere(self, r):
        for z in range(-r, r + 1):
            for y in range(-r, r + 1):
                for x in range(-r, r + 1):
                    if x*x + y*y + z*z <= r*r:
                        self.draw_box(x, y, z)
```

You might think we're done. We know the exact location of every little cube. Well, our Python `set` doesn't even care in what order I put the cubes in it. The guy driving the printer would be very unhappy if I asked him to go from the basement to the roof and back to the basement to put three cubes in place!

A popular language for communicating with both kinds of machines is a computer language named G-code. There are different dialects of this language, some of them even let you have loops, conditions and so on. For our purpose, the interesting part is that we can ask a machine to go to an arbitrary location! (How would you make the motor of each axis stop at the right position? Remember our elevator?)

G-code is a big language and has a lot of commands, so our simulated 3D printer and CNC machine will use a very funny dialect of our own. `G0 X2 Y3 Z4` means go to the point $\( 2 \, 3 \, 4 \)$ and `G1 X7` means go from there to $\( 7 \, 3 \, 4 \)$, working on all the cubes along the way, including both ends. Let's be very lazy and only work in the direction of the X axis! Our printer will add the cubes, and our milling machine will remove them.

Notice that we can magically move our tool through the material, print in the air and ignore the size of the tool. A real machine also has to deal with tool clearance, support and the order of the moves. In particular, real `G1` means a coordinated move at a specified feed rate in many dialects. It doesn't by itself turn on a cutter or extrude plastic! Keep our invented commands inside the simulator.

```python
def simulate(commands, r, printing):
    screen = RenderingLibrary()
    if not printing:
        for z in range(-r, r + 1):
            for y in range(-r, r + 1):
                for x in range(-r, r + 1):
                    screen.draw_box(x, y, z)

    position = None
    for command in commands:
        words = command.split()
        if (len(words) == 4 and words[0] == "G0" and
                [w[0] for w in words[1:]] == list("XYZ")):
            position = [int(w[1:]) for w in words[1:]]
        elif (len(words) == 2 and words[0] == "G1" and
              words[1].startswith("X") and position is not None):
            x, y, z = position
            end = int(words[1][1:])
            step = 1 if end >= x else -1
            for i in range(x, end + step, step):
                if printing:
                    screen.draw_box(i, y, z)
                else:
                    screen.boxes.discard((i, y, z))
            position = [end, y, z]
        else:
            raise ValueError(command)
    return screen
```

Our goal in this section is to generate G-code commands for building a 3D sphere in both additive/subtractive manufacturing machines. We also want to see the outcome of those two using our `RenderingLibrary`.

Let's say we are at a certain height $z$. Which part of the sphere are we seeing if we cut it horizontally at this height? A disk! Cut the disk itself at a certain $y$ and all we are left with is a line segment. How long is it? Solve the equation of the sphere for $x$!

$ x = plus.minus sqrt(r^2 - y^2 - z^2) $

If the thing inside the square root is negative, we don't have a line segment at all. Good news for the printer! Bad news for the milling machine, it has to get rid of the whole row!

Let's give the two guys one row to work on. Take a sphere of radius 8 and put `y = 4` and `z = 4`. The square root of 32 is somewhere between 5 and 6. So the printer has to go from −5 to 5, including both ends. Eleven cubes. Where should the milling machine go? From −8 to −6, skip the eleven cubes and go from 6 to 8. We just accounted for all 17 cubes without the two guys ever working on the same one!

```python
import math

def gcode(r, printing):
    commands = []

    def line(start, end, y, z):
        if start <= end:
            commands.append(f"G0 X{start} Y{y} Z{z}")
            commands.append(f"G1 X{end}")

    for z in range(-r, r + 1):
        for y in range(-r, r + 1):
            d = r*r - y*y - z*z
            if d < 0:
                if not printing:
                    line(-r, r, y, z)
                continue
            x = int(math.sqrt(d))
            if printing:
                line(-x, x, y, z)
            else:
                line(-r, -x - 1, y, z)
                line(x + 1, r, y, z)
    return commands


r = 8
target = RenderingLibrary()
target.draw_sphere(r)
for printing in [True, False]:
    commands = gcode(r, printing)
    result = simulate(commands, r, printing)
    matches = result.boxes == target.boxes
    print(len(commands), len(result.boxes), matches)
```

```
394 2109 True
968 2109 True
```

Isn't it interesting? The guy who had to get rid of the material had to execute more than twice as many commands! Try giving only the first half of the commands to `simulate` and rendering the result. Now you can actually see which machine has been doing the job!

One pass takes two commands: get to the beginning, then do the work. That's why 394 commands amount to 197 passes.

Don't confuse the number of instructions with time or waste. Our original block contained $17^3 = 4913$ cubes. The milling machine removed 2,804 of them. A single long `G1` could remove 17, while a very short one could remove just one. Can you think of a way of measuring the distance the tool traveled *without* doing any useful work?

#plate("manufacturing.png", 100%)[After half of the 197 printing passes (rounded down), half of the 484 milling passes, and at the end. Both machines made exactly the same shape.]

By the way, how would you make a *_hollow_* sphere? Try removing a slightly smaller sphere from the one you just made. Our imaginary milling machine won't even complain. Now try telling me how you got the tool inside without making a hole!

== Five axes and a block of aluminum <five-axis-milling>

Let's give the machine a much easier job. Remember the #trail(3, "utah-teapot")[Utah teapot]? I don't even want to put tea in it. Make me a little aluminum paperweight in the shape of that teapot. You can leave the lid stuck to the pot and the spout full of aluminum. All I ask is that I be able to put a piece of string through the handle.

Put a pencil on your desk, standing on its tip. You're allowed to move it to the left, right, towards you, away from you, up and down. Six directions, three axes. Now imagine the teapot sitting on the desk. Touch the *underside* of the handle with the tip of your pencil. Don't let it lean!

The problem isn't the tip. It's the rest of the bloody pencil! Of course I could take the teapot off the desk and lay it on its side. As soon as I do that, my program has a new problem. Where the hell did the handle go?!

=== Who turns the teapot? <tilting-table>

Bolt a little turntable to a cradle. The table can spin the work around its own Z axis. Let's call that angle C. The cradle can tilt the whole thing about the Y axis. Call that one B. Our spindle, the guy spinning the cutter, stays vertical. Three slides place the cutter at X, Y and Z. That's one arrangement of a *_five-axis milling machine_*. On another machine the head might do some or all of the tilting. The rotation that makes the teeth of the cutter bite into the metal isn't one of these five axes.

#plate("trunnion.svg", 94%)[Look at the same hole from above and from the side. The dashed line is the axis of the tool. A turn of the table followed by a tilt of the cradle brings a different face under the spindle.]

Turn the work, lock the two rotary axes in position and use the other three to cut. That’s *_indexed_* or *_3+2_* machining. We’ll use it for the handle. Changing the orientation *while* cutting is a different job. Try #lab("shoulder")[the simultaneous motion project] on the shoulder afterwards.

First let's divide up the work. The drawing tells us what we want to keep. In a Computer-Aided Manufacturing (CAM) program we tell the computer about the block we started with (the *_stock_*), how we're holding it, the cutters we have and how we'd like to use them. The program can now calculate paths for the cutters. A *_postprocessor_* writes those instructions in the dialect and conventions of our particular machine. The CNC controller has to turn them into a beautifully timed dance of five motors.

We forgot a rather important character in this story. Who's going to hold the block when we've cut away the part he's holding?! One possible plan is to start with extra material below the pot. Grip that in a vise, leave a little pedestal under the foot and machine the exposed surfaces. Then support the finished shape in a second fixture, locate it again and remove the pedestal. The jaws, table and fixture have to miss the cutter, the tool holder and the spindle throughout the trip, including the trips between cuts.

=== From pixels to stock <teapot-stock>

Remember our Z-buffer? In each pixel it remembered the closest triangle we'd seen so far. Put an imaginary camera a long way up the tool axis, looking straight down with parallel rays. What would the depth of a pixel tell you? How far a ridiculously thin cutter could go before hitting the part!

Let's try this in `examples/6/mill.py`. I brought `patches.py` and `teapot.json` along from *See!* and put our `Vec3D` right in the module so you don't need the renderer. We'll give each little cube a side of one millimeter and each unit of Newell's drawing 16 millimeters.

```python
import math
from itertools import product
from patches import Vec3D, nets, patch

def solid(n):
    half = {}
    for net in nets:
        for i in range(n + 1):
            for j in range(n + 1):
                p = patch(net, i/n, j/n) * 16
                x, y, z = [round(round(v, 8)) for v in (p.x, p.y, p.z)]
                half[x, z] = max(half.get((x, z), 0), abs(y))
    return {(x, y, z) for (x, z), d in half.items()
            for y in range(-d, d + 1)}

X, Y, Z = range(-54, 60), range(-35, 36), range(56)
stock = set(product(X, Y, Z))
goal = solid(80)
assert goal <= stock
```

I cheated! Newell gave us surfaces, not a list of the points inside a piece of metal. Our particular teapot is symmetric about the plane `y = 0`. For each pair of X and Z coordinates I kept the greatest distance from that plane and filled the whole interval between the two sides. A pair with no samples gets no metal. That's why we can still have a hole in the handle. It's also why we can't have an empty belly. Try this recipe on two balls, one behind the other, and you'll get a very interesting third object connecting them!

The first rounding keeps a tiny error in the last decimal places from deciding which side of half a millimeter we're on. Even so, missing a surface between samples is quite possible. We'll check our cuts against *this set* of cubes, not claim that every point of the original drawing survived.

=== How low can a round cutter go? <ball-end-mill>

Replace the pencil with a *_ball end mill_*. The envelope swept by its spinning end is a hemisphere. Suppose the ball has radius 5 and a point we want to keep is 3 millimeters to the right of its axis. When the ball touches that point, how far above it is the center of the ball? Pythagoras says 4! If the point is at height 12, I can't lower the center past 16. Even if the point *directly underneath* the center is at height 2.

#plate("ball-tool.svg", 94%)[Left: a neighbor gets a vote in how deep we cut. Right: two adjacent passes leave a little ridge between them. The white dots are the centers of the ball.]

Let's make a list of all the neighbors and their votes. We'll keep the center at integer heights and round the required clearance *up*. In the coordinate system of the cutter I'll call the two sideways coordinates `u` and `v`, and the height towards the spindle `w`. For a view from above these are simply X, Y and Z.

```python
def footprint(r):
    offsets = []
    for i in range(-r, r+1):
        for j in range(-r, r+1):
            d = r*r - i*i - j*j
            if d > 0:
                offsets.append((i, j, math.ceil(math.sqrt(d))))
    return offsets

def heights(points, view):
    result = {}
    for p in points:
        u, v, w = view(*p)
        result[u, v] = max(result.get((u, v), -math.inf), w)
    return result

def cut(stock, goal, view, r, leave):
    cap = footprint(r)
    protect = heights(goal, view)
    left = heights(stock, view)
    for u, v in left:
        stop = max(protect.get((u+i, v+j), -math.inf) + h
                   for i, j, h in cap) + leave
        for i, j, h in cap:
            cell = u+i, v+j
            if cell in left:
                left[cell] = min(left[cell], stop - h)

    def survives(p):
        u, v, w = view(*p)
        return w <= left[u, v]
    return {p for p in stock if survives(p)}
```

Read those two loops again. In the first one, *many points tell one cutter* where to stop. The highest demand wins. In the second one, *one cutter tells many points* how much material is left. If more than one visit reaches the same column, the deepest cut wins. Why would using `max` both times leave us with a perfectly good block of aluminum?!

Go back to our two points at heights 2 and 12. Suppose they're the only two columns to protect, both buried in stock, and `leave` is zero. Right under the axis we ask for $2 + 5 = 7$. Three millimeters to the right we ask for $12 + 4 = 16$. So `stop` is 16. Now run the second loop on the very same two columns. We can cut the first down to $16 - 5 = 11$ and the second to $16 - 4 = 12$. Nine unwanted cubes are still sitting on the first one after this visit! Try moving the axis one millimeter to the left. Which of the two votes changes?

If there's nothing to protect under the entire footprint, minus infinity just means we can clear that column all the way through. We're calculating the combined effect of bringing the tool straight in from outside at each grid position and withdrawing it. Imagine an infinitely long cutting portion with no bulky holder. We've omitted the pedestal too. This is a reach experiment in a simulator, not a sequence of plunges to send to a mill.

```python
def above(x, y, z):
    return x, y, z

def front(x, y, z):
    return z, -x, -y

def back(x, y, z):
    return z, x, y

def photo(part, name):
    depth = heights(part, front)
    with open(name, "wb") as file:
        file.write(f"P5 {len(X)} {len(Z)} 255\n".encode())
        for z in reversed(Z):
            file.write(bytes(110 + 3*depth.get((z, -x), -35)
                             for x in X))

roof = cut(stock, goal, above, 5, 2)
rough = cut(cut(roof, goal, front, 5, 2), goal, back, 5, 2)
finish = cut(cut(rough, goal, front, 2, 0), goal, back, 2, 0)
for part in [stock, roof, rough, finish]:
    print(len(part), len(part - goal))
    assert goal <= part
photo(rough, "rough.pgm")
photo(finish, "finish.pgm")
```

#plate("machining.png", 100%)[A: the stock. B: the cut from above leaves a curtain under the handle. C: two side views let us get behind it. D: the smaller tool gets closer to the drawing. The numbers count the cubes left.]

Open `rough.pgm` and `finish.pgm`. Here's what I got for the number of cubes left and the number of those cubes I didn't want:

```
453264 337690
146384 30810
128338 12764
117493 1919
```

Try threading the string through the handle at X = −37 and Z = 24. Is `(-37, 0, 24)` still in `roof`? Yes! Now try `any((-37, y, 24) in finish for y in Y)`. False! Our string goes all the way through. Did we make the teapot we asked for? Almost. All 115,574 cubes we wanted are there, but we have 1,919 extra ones. Try coloring just those cubes. Are they on the high spots or tucked into the corners?

We spent all this time making a hole in a handle that our rasterizer got for free. Try putting a lid on the pot, sealing it shut and asking the same cutter to empty it. How many more axes do you think we need?!

// example: shoulder

#finale[

Do you remember what I told you about Legos at the very beginning of this book? I told you that characters became my new Lego pieces. Look at what we just did! We put a bunch of characters beside each other in order to tell a machine how to put a bunch of little Lego pieces beside each other!

Remember those books we managed to save from the ashes? Suppose one of them gave us the exact coordinates of all 2,109 little cubes. Another one had nothing but the few lines of code for drawing a sphere. Which book would you keep? By the way, I just changed my mind. I want a bigger ball!

I have one last question for you. Think of something you used today which you have absolutely no idea how to build. If you had to explain a ridiculously small version of it to your computer, what would the first line of your program look like?

Thanks for reading my book!
]
