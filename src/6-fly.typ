#import "style.typ": plate, soundtrack

= Fly! <fly>

#soundtrack("Space Oddity", "David Bowie")

== The Software-Engineer's world of unknowns! <the-software-engineers-world-of-unknowns>

Throughout my career in software-engineering, I have always avoided engineering activities which involved any interactions with the physical world (Except a short period of time when I was working on line-following robots as a high-school student). That's partly because I live in an economically poor country, where modern industries are nearly non-existent and you can't find a lot of companies building cyber-physical systems (Systems composed of software controlling/sensing a physical thing), except when politics is involved, if you know what I mean.

Unlike pure software engineering, where you can never run out of characters, building software that interacts with the real world involves physical objects, things that you can touch and feel, and the unfortunate truth about non-imaginary objects is that they cost money, and they can break, which means, you can't experiment with them as much as with software (Unless you are a rich engineer, having a giant laboratory inside your house, with plenty of money).

I have never been that rich, and I also couldn't find any company doing respectable cyber-physical projects in my country either. Therefore I have never had the opportunity to unleash my passion for classical fields of engineering, in which you have to actually build something that can be touched. You can see throughout this book that I'm a great fan of computer simulations though! This chapter is all about the mechanical/electrical world surrounding us, and how computation can help us understand and control it better!

== New is always better <new-is-always-better>

I named this chapter of the book "Fly", because flying is probably one of the most amazing and spiritual dreams of humans that has come to reality, and computers are one of the most important components of the flying machines we have today. Even the guys who first landed on the Moon took a computer with them!

I would like to start this chapter by mentioning two of the most ambitious companies associated with the multi-billionaire entrepreneur Elon Musk (Good to know, he was initially a computer programmer!). Tesla and SpaceX are companies that are producing cyber-physical products, one is building electric cars and working on self-driving software and the other is building rockets, aiming to make humans a multi-planetary species.

When Elon Musk started SpaceX and later on invested in Tesla (Started by Martin Eberhard and Marc Tarpenning), it wasn't obvious at all that they'd become successful. Who could think that the government funded NASA that once put humans on the Moon would one day pay a private rocket-building company to take its astronauts to the space station? That's also true for Tesla, there were plenty of automobile companies with decades of experience, even in designing electric cars, but how did Tesla manage to compete with them? Besides the fact that Elon himself is one of the most ambitious people of our time, I think there is a more important reason why those two companies became insanely successful: *_It's much easier to experiment with new stuff when your business is still small!_*

It's too risky for an already giant business to switch and explore new ways of building things. When companies grow, they start to become heavily bureaucratic, which slows things down by a lot. That also makes sense, because, as your business grows, taking giant risks will also become more dangerous. That's why startups are so fast, they are small, and there is plenty of room for making mistakes. Imagine having a few bright-minded people exploring new ways of building rockets, without being scared too much of the failures.

My point is, old technology isn't always taking the best approach in doing stuff, in fact, old technology is pretty bad, because when engineers were designing the old technology, they didn't have the knowledge and experience they have right now. So it makes a lot of sense to get brave and try to redesign things that were working correctly and stably even for a long time! (This is also true for today's software standards, just imagine how we would design our OS and networking infrastructures if we could throw away something as sacred as UNIX or TCP/IP!)

== Life in a Newtonian world <life-in-a-newtonian-world>

Building and experimenting with cyber-physical systems is going to cost you a lot, and it makes sense to check if everything is going to work as expected, before building your prototype. Since your brand-new cars/airplanes/rockets/etc are going to live in our world, they are going to obey the laws of physics of our world. So if you are willing to simulate them before doing serious experiments, you will have to apply the laws of physics to them, in a simulated environment.

== Physics before the apple hit Newton's head <physics-before-the-apple-hit-newtons-head>

Students nag that they would have much less to study if that damn apple never hit Newton's head (Apparently the apple fell, but the part about his head is a later improvement to the story!). But the truth is, the science of physics existed even before Newton formulated his laws in his precious works. Even if Newton never figured out gravity, sooner or later, someone else would do it! So, what were the statements of "Physicists" before Newton, when you asked them to explain the mechanical phenomena we experience every day?

Aristotle, the Greek scientist and philosopher who lived in the 4th century B.C., was of the first famous scientists trying to explain the laws of motion. Surprisingly, Aristotle's ideas about motion continued to influence physics for almost 2000 years. Galileo Galilei, the Italian polymath, was one of the people who were brave enough to make new statements about motion and to break Aristotle's empire that ruled for so long.

Aristotle made a distinction between natural motion (E.g. a stone falling towards the ground) and forced motion. Very roughly speaking, in case of the second one:

- Something has to keep moving the object.

Although this statement seems funny and so wrong nowadays, try pushing a book on your table and then stop pushing it. What happens to the book? Put yourself in the shoes of people back then, how would you formulate physics, if you had never heard the laws of physics written by Newton?

Another idea of Aristotle was that heavier objects fall faster than lighter objects of the same shape in the same medium. Nowadays we know that if you remove the air, a feather and a book dropped together will fall side by side.

Interestingly, Aristotle himself was thinking about the resistance of the medium too! Now let's get back to the book we were pushing. Put it on a smoother table and repeat the experiment. How far will it go this time? What if we keep making the table smoother and smoother?

We are getting close to the idea of *_inertia_* that Galileo worked on and which you probably know in this form:

- If you put an object in a state of motion, it'll keep moving with the same speed and in the same direction if the external forces on it add up to zero.

And lastly we reach Newton's formulation of motion and gravity, which although we know its limitations thanks to legends like Albert Einstein, is still accurate enough to explain and predict a lot of the macroscopic motions happening around us. The physics of motion discovered by Newton is still a fundamental guide for us to build cars, airplanes and rockets that can bring humans to the Moon and put satellites in space.

Newton was a legend. Not only did he discover a very accurate theory for motion, he also invented (Co-invented? Gottfried Wilhelm Leibniz developed it independently too!) a fresh mathematical tool that has made significant contributions to the other fields of science too. This field of mathematics is known as Calculus. We played with differentiation when training our neural networks and with integration when calculating the phase of a sound with a changing frequency. So let's jump to Newton's laws:

+ If the forces applied to an object cancel each other out, its velocity won't change. This also includes a very boring case, where the velocity is zero!
+ Add up all the forces applied to an object and you'll get the rate of change of its momentum (Mass multiplied by velocity).
+ If I apply a force to you, you are applying a force of the very same size to me, but in the opposite direction!

Now if the third one is true, why the hell doesn't it cancel out all the forces in the world, making the first law the only law we need?! Notice that the two forces in the third law are applied to two *_different_* objects!

For a constant mass, the second law gives us Newton's famous formula $arrow(F) = m arrow(a)$, where $arrow(F)$ is the sum of the forces applied to a single object. Let's look at one dimension for now. Velocity is the rate of change of position and acceleration is the rate of change of velocity:

$ v = frac(d x, d t) $

$ a = frac(d v, d t) $

Now if we know the acceleration we can go backwards, just like what we did with frequency and phase:

$ v \( t \) = v_0 + integral_0^t a \( u \) d u quad quad x \( t \) = x_0 + integral_0^t v \( u \) d u $

In the special case where $a$ is constant we get $v = v_0 + a t$ and $x = 1 / 2 a t^2 + v_0 t + x_0$. Unfortunately, one of the most interesting forces we are going to play with keeps changing its direction and sometimes its magnitude too!

I recall once I was watching a science-fiction movie, in which an astronaut lost his rope handle and started to slowly get attracted by a planet nearby. His friends tried to save him but he was already too far from them, practically impossible for them to save him. His nozzles (They are connected to an astronaut dress, allowing them to move in space, where friction is not present) were also out of fuel, so he couldn't fight gravitation in any way, and he knew it. He knew his destiny and the fact that he was soon going to fall into the planet with a freaking high speed and die with pain.

He said goodbye to his friends, and committed suicide by removing his helmet.

Now, there is a very important piece of information missing from the story I just told you. What was his velocity in the direction *_perpendicular_* to the direction of gravity?

Perhaps the most exciting outcome of Newton's formulation of gravity is its explanation of why the Moon doesn't fall on the Earth. Well, it is falling! It's just that by the time it has fallen a little bit, it has also moved sideways and the Earth has curved away from under it!

Just like how we learnt everything in this book, a good way to understand the concept could be yet another computer simulation!

Here we are going to build a program which can simulate a system of planets, purely by applying Newton's gravitational forces to each of them. We will see if we can have an "orbiting" behavior by just letting planets attract each other.

Throughout our series of simulations in this chapter, we'll use the vector classes we defined in the 3rd chapter. Our simulations will be done in a 2D world, since it will be enough for understanding the concept. Adding the 3rd dimension could be an optional feature which you can implement later!

Let's get to the keyboard! Surprisingly, there are only two formulas you'll need to use in order to predict the movement of masses in space in our model:

+ Law of gravity: how strongly do objects attract each other, given their masses and the distance between them? $F = G m_1 m_2 \/ r^2$.
+ $arrow(F) = m arrow(a)$: the acceleration an object gets when a force is applied.

We first need a model of an object in space. Let's call it a `Planet` (A moon is technically not a planet, but let's call all space objects in our simulation Planets for simplicity).

A planet has a position in our 2D space. It also has a mass. Given the law of inertia, we can claim that the velocity of the planet is indeed an important property of the planet which doesn't change over time (Unless a net force is applied to it). Here is our `Vec2D` again, with some of the operations we implemented for `Vec3D`, and our model of a planet:

```python
import math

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


class Planet:
    def __init__(self, position, velocity, mass):
        self.position = position
        self.velocity = velocity
        self.mass = mass
```

Assuming there are no gravitational forces yet, they would continue moving on a straight line according to their velocity. Let's update the position of the planets in a loop in intervals of `dt` seconds:

```python
planets = [Planet(Vec2D(0, 0), Vec2D(0, 0), 1),
           Planet(Vec2D(1, 0), Vec2D(0, 1), 0.01)]
dt = 0.001
t = 0
for i in range(1000):
    for p in planets:
        p.position += p.velocity * dt
    t += dt
print(round(t, 3), round(planets[1].position.y, 3))
```

You can also render the planets as filled circles on your screen. They'll be moving on straight lines as expected! After a second our second planet is at $\( 1 \, 1 \)$. Notice that the time is incremented once for the whole universe, not once per planet!

Now let's apply gravitational forces and make this more interesting. An important thing you should be aware of is that when you put 2 (Or more) planets near each other, they will both start attracting each other at the same time. You can't calculate the force applied to $p_1$, update its position, and then go for $p_2$, because when you change $p_1$'s position, the force applied to $p_2$ will be different, compared to when the position was not updated. What you have to do is to first calculate all the accelerations (Without changing the positions), and then apply the side-effects.

Let's choose our units in this imaginary universe in a way that makes $G = 1$. Now divide the force applied to the first planet by its mass. Interestingly, its own mass will be cancelled out! So we can even put a very very light object in the simulation by giving it a mass of 0, meaning that we want it to be attracted by the other planets but we don't want to bother calculating its effect on them.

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
        p.velocity += a * dt

def step(planets, dt):
    accelerate(planets, dt / 2)
    for p in planets:
        p.position += p.velocity * dt
    accelerate(planets, dt / 2)
```

By the way, why didn't I calculate a list of accelerations? None of those accelerations depend on the *_velocities_*, so I can happily change them as I go! We have another little trick here too. We change the velocities for half a time step, use those velocities to move the planets for a full time step, and then use the new positions to calculate the remaining half of the change in velocities. Try doing the whole thing in one step instead, and see what happens to your orbit after a lot of iterations. For now don't put two planets at the same position, since our planets are points, and we don't know how to divide by zero!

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

Look at the code again. Where did we tell the satellite to move on a circle? We didn't! The only reason I used $2 pi$ in the code was that I wanted to stop the simulation after one revolution. For moving on a circle of radius $r$ with speed $v$ we need an acceleration of $v^2 \/ r$ towards the center. Equate it with $1 \/ r^2$ and you get $v = 1 \/ sqrt(r)$. Now try changing the initial speed of our satellite from 1 to 1.2!

== Fly me to the Moon! <fly-me-to-the-moon>

Remember those guys who took a computer with them to the Moon? Let's see if we can get there too! Our solar system simulator could be a nice environment for experimenting with a rocket that wants to reach and land on the Moon.

There will be many challenges:

+ Our fuel will be limited.
+ Escaping the source-planet's gravity is not easy.
+ We can't expect the target planet to be in its initial position after launching.
+ The rocket is launched with an initial velocity due to the source planet's rotation.

Well, let's cheat a little bit. Let's assume someone has already done the hard job of putting our rocket in the very same orbit that our satellite was in. Let's also make a ridiculously small Moon, with a radius of 0.1, orbiting at a distance of 4.1 from the center of the Earth. Our Moon doesn't rotate around itself and is so light that we are going to ignore its gravity too. We are building a game here, not sending the poor astronaut to the actual Moon!

When I told you to change the speed from 1 to 1.2, what happened to the circle? It became an ellipse. Now, can we make the other end of the ellipse reach the point $\( - 4 \, 0 \)$? Try playing with the speed until it does! (Hint: It's somewhere between 1.26 and 1.27.)

If you don't like trial and error, here is a shortcut. At the two ends of the ellipse, the distance from the center of the Earth multiplied by the speed is the same (Conservation of angular momentum). So if we start with a speed of $v$, we'll get there with a speed of $v \/ 4$. The sum of kinetic and potential energy per unit mass, $v^2 \/ 2 - 1 \/ r$, should also be the same:

$ v^2 / 2 - 1 = frac(\( v \/ 4 \)^2, 2) - 1 / 4 $

Solve this equation and you'll get $v = sqrt(1.6)$. How long is it going to take? We can simply count the number of iterations until the rocket crosses the horizontal axis again. Or we can cheat once more and use Kepler's third law. In our units, the time it takes to go around an ellipse with a long diameter of $2 a$ is $2 pi a^(3 \/ 2)$. We want to travel half of an ellipse with a long diameter of 5.

Now where should we put the Moon? If you put it at $\( - 4.1 \, 0 \)$, I can guarantee you that it won't be there when you get there! Calculate how much it will rotate around the Earth during our trip and rotate it *_backwards_* by the same amount before starting the simulation!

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

Our fuel is measured in units of how much we can change our velocity, and we assume the engine can do it instantaneously. How many times did we turn on the engine? Twice! You might be surprised to know that the second time we had to *_speed up_* the rocket in order to land. It's just like trying to jump into a moving car. Being at the same place is not enough, you have to have the same velocity too!

Change 10000 to 1000 and try it again. Did we just miss our appointment? The exact solution hasn't changed a bit, it's our calculation that wasn't accurate enough. In fact we only checked for contact within a small error at the appointed time, not for collisions during the trip. And even after our imaginary landing we would have to attach the rocket to the Moon, since we didn't give the Moon any gravity to keep us there. I'll leave making our universe a bit more realistic to you guys!

== Exciting Electronics <exciting-electronics>

I started to admire the joy of programming computers at a very young age, but even before that, I was a fan of toy electrical kits. I used to buy and solder them back then. I always wanted to know how the circuit of a blinking LED works for example. Why? Because understanding them was the first step to my dream of designing circuits of my own. Unfortunately, I couldn't find appropriate resources that could convince a kid why a circuit like that works, and how he can get creative and build circuits of his own, by putting the right components in the right places.

So, electronics, and the way it works, remained a secret to me for years, and one of the reasons I gave up and switched my focus to building software was that computer programming is much easier. Even after 15 years, and multiple tries at reading different books on electronics, I'm still afraid to say that I'm still not capable of designing a circuit as simple as a blinker all by myself, without cheating from other circuits, and that's one of the reasons I decided to write this chapter; to finally break the curse and learn this complicated, yet fascinating field of science.

How did I do it? Well I tried reading books on this topic, but I didn't find many of them useful. All the books I read on this matter (Even the good ones!) were starting by explaining the laws of electricity and then describing different electronic components and their use cases in separate chapters. I'm not really a fan of learning things this way.

Here, I'm going to explain electronic circuit design with a bottom-up approach (Just like the way we discussed other fields of computer science). We will start by learning a little bit about the history of electricity and some of the first experiences humans had with electricity, and then describe the ways we can generate electricity, and then we will try to build useful stuff out of electricity. (From things as simple as light bulbs to computers!)

Along the way, we will also learn about different electronic components!

I would say that studying electricity is one of the most important foundations of human modernity, and just like the history of mechanical physics, electricity also has its own fascinating stories.

Have you ever rubbed a plastic comb against your hair and used it to pick up small pieces of paper? People knew about a very similar behavior of amber in ancient Greece. In fact, the name electricity itself comes from the Greek word for amber!

Now imagine trying to keep a light bulb on by rubbing stuff against your hair! What we need is something that can keep pushing the charges around a circuit. In 1800 an Italian physicist named Alessandro Volta described a very interesting arrangement of disks of different metals, with pieces of wet material in between. By putting a lot of these little sandwiches on top of each other he made what is known as the *_voltaic pile_*. Remember the unit we were using for measuring the potential difference in the first chapter? Yes, the volt!

Here is one of the reasons I don't like some of the electronics tutorials out there: they will tell you exactly what a resistor is, how it works and why it works, but they'll never tell you when and where you should put a resistor in your circuit, and how you should calculate the resistance needed, in practical examples! E.g. by only knowing Ohm's law $V = R I$, calculate the resistance needed to connect a 2V LED to a 5V battery!

Well, you can't! I didn't tell you how much current I want to pass through the LED! A Light Emitting Diode (LED) doesn't behave like a resistor with a fixed resistance. Let's say according to the specifications of our particular LED, at 10 milliamps the voltage difference between its pins will be about 2 volts. Now put a resistor in series with the LED. The very same 10 milliamps should go through our resistor too. How much of the 5 volts is left for the resistor? 3 volts! So we need a resistance of $3 \/ 0.01 = 300$ ohms.

Now, should we put the resistor *_before_* the LED or *_after_* it? Think about it for a second!

== How to push the electrons? <how-to-push-the-electrons>

Before jumping straight to the things you can do with electricity, it's good to know how electricity is generated. There are various ways you can get a stream of electrons in your circuit. Batteries for example, they give you a potential difference between their poles using chemical reactions, and unfortunately, they will run out of energy after some time. A lot of the electricity we get in our homes is generated in a completely different way. Remember how we used a coil of wire and a magnet for recording sound in the second chapter? Change the magnetic flux passing through a coil and you get a voltage between the ends of the wire!

You can keep changing that flux by spinning a magnet in front of the coil. Now, you don't need to spin that magnet by hand, you can let nature do it for you. You can connect a propeller to the generator, causing it to spin when the wind blows. That's in fact how wind turbines convert wind into electricity!

Even if you don't have wind, you can use artificially generated "wind" (E.g. by burning fuel or even using a nuclear reaction to make water hot and vaporize it, leading to high-pressure steam) to spin a turbine for you.

== Alternating vs Direct current <alternating-vs-direct-current>

Unfortunately, the voltage generated by our simple generator alternates like a sine function, and although we can still directly use such a current for heating things (E.g. the filament of a light bulb), we can't connect it directly to the power pins of our digital circuits. Such a power supply is known as an AC supply (AC stands for Alternating Current, as opposed to DC, Direct Current).

If you plot the voltage difference between the two ends of our AC power source, you will get something like the first plot below (Negative voltage means that the poles are reversed and the current through a resistor will flow in the reverse direction). Let's play with an imaginary 5V peak source in our simulator, not the electricity coming out of the wall!

The best thing we can do right now is to try to limit the current to only one direction. We'll deal with the frequent drops in the voltage later!

There is an electronic component, named a diode, which ideally allows the flow of current in a single direction. Let's not bother ourselves with how/why it works, but instead, focus on its application and see if we can use it for something practical, such as converting an AC voltage to a DC one.

By putting a diode in series with a resistor, we will get the second plot across the resistor. Now let's reverse the direction of the diode and see what happens:

#plate("rectify.svg", 88%)[From top to bottom: The original AC, a diode in one direction, the diode in the other direction, and what we wish we had!]

Although it's a good step towards our goal, you can see that half of the time we aren't using our generator at all. Is there any way we can turn the negative pieces of the third plot upside down and put them in the gaps of the second plot? In terms of Python, how can we build an `abs` function out of electronic components?!

Before reading the answer, try to design such a circuit yourself! (Hint: you will need 4 diodes.) Imagine choosing, between the two wires coming out of the generator, the one with the higher voltage to connect to the top of our resistor, and the other one to connect to its bottom.

#plate("bridge.svg", 64%)[A bridge rectifier. Follow the path from A to B through the resistor. Now start from B instead.]

This specific combination of diodes is called a "bridge". Notice that in both cases the current passes through the resistor in the very same direction! Also notice that we always have to pass through 2 diodes. Real diodes are not as generous as our imaginary ones, we'll lose some voltage on each of them.

== When capacitors finally become useful <when-capacitors-finally-become-useful>

So far, we have been able to make the current flow in only a single direction, but the output voltage we are getting is not yet stable. It alternates between 0 and the peak voltage of the AC supply in our ideal circuit. If you look closely at the output voltage, you will see that there are "gaps" in the voltage that need to be filled. It would be good if there was an electronic component that could temporarily store some of the energy and give it back to us in those gaps. Fortunately, there is such a component! It is called a *_capacitor_*.

#plate("smoothing.svg", 84%)[Putting a capacitor across a 1000 ohm load. The dotted line is what we had before adding the capacitor.]

The output voltage is now much better and smoother than the version without a capacitor. Though it's still not completely flat, as you can still see some gaps in the voltage, it still is much better than the previous version!

In case you use capacitors with higher capacitance (The unit used for capacitance is the farad), the capacitor will be able to store more energy at the same voltage, and keep the voltage up for you for a longer time, leading to smaller gaps.

You just saw that capacitors have obvious use cases, here we used them as a temporary storage of energy in order to fill the voltage gaps in the process of converting an AC voltage to a DC one, but they have other use cases too! Before examining them, let's get a deeper understanding of what a capacitor is and how it is made!

A simple capacitor is made of two conducting plates that are very close to each other (You can see that from the symbol of a capacitor too!). They are very close, but not connected! If you connect a battery to an uncharged capacitor through a resistor, you might think that no current will flow (As the plates are not connected to each other), but surprisingly, current will flow! The voltage source will slowly grab electrons from one plate and put them on the other plate, effectively making a potential difference between the plates. The process will eventually make the potential difference between the plates practically equal to the potential difference of the voltage source, and the current will approach zero! The capacitor is charged!

If you plot the current flowing in this circuit, you will see that in the very first moment, the uncharged capacitor will act like a wire, it allows the current as if there is no capacitor, and as time passes, the potential difference between the plates will slowly increase, slowly cancelling out the potential difference of the battery, leading to less and less current flowing.

Now imagine we had put an ideal battery directly across the uncharged capacitor, without anything to limit the current. How much current would be needed to charge the capacitor in *_zero_* seconds?! Even wires and real batteries have some resistance. Let's explicitly put a resistor in the way:

#plate("rc.svg", 54%)[A resistor and a capacitor. We are interested in the voltage at A relative to the negative pole of the battery.]

Now what happens if the resistance of the resistor along the way increases? The capacitor will get charged with a higher delay! You can either increase the resistance in the way, or the capacitance of the capacitor itself, in order to make this charging delay higher. In this circuit, the time needed to reach a certain fraction of the final voltage is directly proportional to both the resistance and capacitance. We'll refer to such a pair of a resistor and a capacitor as an RC circuit.

If electrical current is analogous to the speed of a ball falling from a higher height, then capacitors are like springs on the ground. As the ball pushes the spring, the spring will get potential energy, slowly preventing the ball from squeezing the spring further.

In this fancy, not fully accurate analogy, we can also assume that air resistance is pretty similar to a resistor. It will slow down the ball. Imagine a very very light ball with a lot of air resistance, so that it doesn't keep jumping up and down! The ball will practically stop when the force of the spring balances the weight of the ball.

Now, imagine we suddenly remove gravity from the equation, the energy stored in the spring will be released and will push the ball up, just like when we disconnect the battery from the capacitor and let it light up an LED through a resistor!

We saw that capacitors can also help you to have some kind of "delayed" voltage source, which can sometimes come in handy. As an example, imagine you want to turn an LED on, with a delay. If we connect an LED with its own current limiting resistor across the capacitor, the LED may slowly become brighter and brighter, and by consuming current it will also affect the charging of the capacitor. Here, although the LED got its maximum brightness with a delay, it isn't exactly what we wanted. We want the LED to stay off for some time, and then suddenly become lit!

== Revisiting transistors <revisiting-transistors>

Remember the transistors we discussed in the first chapter? Transistors might come in handy here! This time we'll use a type of transistor called an NPN bipolar junction transistor, or BJT. It has 3 pins named base, collector and emitter. Increase the voltage of the base relative to the emitter enough and the current flowing from the collector to the emitter can increase very rapidly. Unlike the switches we invented in the first chapter, this guy needs some current through the base too.

Now let's connect the delayed voltage source we made out of a resistor and a capacitor to the base pin of the transistor, and put the LED and its resistor on the collector side. The change in brightness can be much faster now, although our transistor is still not an ideal switch.

== Breaking the curse <breaking-the-curse>

Ok, we just saw four of the most useful electronic components so far, and we also saw some of the very obvious use cases of these components. Now it's a good time to explore the "Hello World!" circuit of the world of electronics! An Astable Multivibrator!

While the name of this circuit seems scary, the circuit itself doesn't do anything extraordinary. We can use it as a 2 LED blinker! Unfortunately, although the circuit does such a simple thing, it's surprisingly complicated for those who have just started to learn electronics! You have to have a very accurate understanding of resistors, capacitors and transistors in order to understand how an Astable Multivibrator works. Fortunately, since we now understand how we can turn an LED on with a delay, it's not super hard to understand this new circuit.

Our approach in studying a blinker circuit is very similar to how we learned other things in this book. Instead of looking at an astable multivibrator's circuit and trying to understand it, we will go through a bottom-up approach, and will try to build a blinker circuit from scratch, using our current knowledge!

The problem with our delayed switch is that after getting turned on, it has absolutely no reason to get turned off! What if we had a second delayed switch whose job was to turn off the first one? And who is going to turn the second one off? The first one!

#plate("blinker.svg", 87%)[Two transistors taking turns in turning each other off. The diagonal wires cross without touching. For now we have removed the LEDs.]

Look at the collector of the first transistor, `o1`. When the transistor is off, the resistor above it pulls the voltage up towards 5 volts. Now imagine the transistor suddenly turns on and `o1` drops to almost zero. What will happen to `b2`, the base of the other transistor?

Remember that the voltage *_difference_* between the two plates of a capacitor can't suddenly change with a finite current. We pulled one plate down by almost 5 volts, so the poor guy on the other side is also pulled down by almost 5 volts! The second transistor turns off. Now the resistor connected to `b2` starts charging that plate back up, until the second transistor gets turned on. And the very moment it turns on, it does the very same nasty thing to the first transistor!

Do you believe me? I don't know about you, but I would like to see it work. Let's build an electronic circuit simulator!

== Ohm's and Kirchhoff's laws <ohms-and-kirchhoffs-laws>

When analyzing circuits, there are two important laws in electricity that can help you calculate the potential difference between any two points, or the amount of current flowing through a component, and these master laws are:

+ Ohm's law
+ Kirchhoff's current law

Ohm's law, as previously discussed, describes the relation between voltage, resistance and current in a resistor.

$ V = R I $

Kirchhoff's current law on the other hand states that the sum of the incoming currents at a junction is equal to the sum of the outgoing currents. Assuming that we state an incoming current as an outgoing current that is negative, we can define Kirchhoff's current law like this: the algebraic sum of currents that meet at a point is zero.

By the way, how many ways did the current have to get out of the junction between the LED and the resistor? Just one! That's why it didn't matter on which side of the LED we put the resistor.

Now let's see how these laws can help us analyze a circuit.

== Analyzing circuits <analyzing-circuits>

Analyzing an electronic circuit is all about predicting and calculating the currents and voltages in the circuit. Obviously, the voltages of any two points directly connected through an ideal wire are equal. Electronic components are connected together through wires, and your circuit consists of junctions where 2 or more components meet. Since the voltage values of all the points in a junction are equal, there is only one voltage to be calculated. Let's refer to each such set of connected points as a *_node_*. In the RC circuit we drew earlier there are 3 nodes. Our goal is to calculate the voltages of all the nodes at any given time.

Now, add 100 volts to the voltage of every single node of our circuit. What will happen to the current through the resistor? Nothing! The voltage *_difference_* hasn't changed. So we are free to choose one of the nodes as our reference, call it ground and always put a zero there.

Many electronic components can be modeled by the amount of current they allow to pass given the voltages applied to their pins. For example, the current through a resistor is linearly dependent on the voltage difference applied to its pins. Let's call the current going from pin $a$ to pin $b$ positive. As in the first chapter we'll be using conventional current, not the direction in which the electrons move.

$ i = frac(V_a - V_b, R) $

There are components that have non-linear behaviors too! For example, a diode in a simple model has an exponential behavior. Apply more voltage difference in the correct direction and it allows exponentially more current to pass. Apply the voltage difference in the reverse direction and the current becomes very small (We are ignoring the breakdown of the diode at high reverse voltages).

$ i = I_s \( e^(k \( V_a - V_b \)) - 1 \) $

(The coefficients $I_s$ and $k$ depend on the diode and the temperature.)

There are also some electronic components with time-dependent behaviors. Their current output depends on the input applied to them in the past too. A capacitor for example. It doesn't matter if there are 100 volts between its two plates or just 1 volt. What matters for calculating the current is how fast that voltage is changing:

$ i = C frac(d \( V_a - V_b \), d t) $

I would like to introduce you to a new source of electricity, referred to as a current source. As opposed to voltage sources which try to keep the potential difference between two points at a specific number, current sources try to keep the current stable at a chosen number. Imagine building a "smart" voltage source that can measure the current and increase/decrease its voltage accordingly to keep the current at a specific number. How much voltage should it apply if you don't give the current a path to get back to the source?! Just like a perfect voltage source, a perfect current source is imaginary. Real ones have limitations.

The reason I'm introducing current sources is that, it's much easier to analyze circuits that use current-sources instead of voltage sources (For now!).

$ i = I $

By summing all the currents flowing out of each node, we will get a set of equations. Given Kirchhoff's law, we know that these functions must be equal to zero. This puts a constraint on the voltages of the nodes in our system, helping us to find the correct voltage of each node.

In other words, the problem of solving the circuit is reduced to finding the solution of a system of equations.

== Newton, Newton everywhere! <newton-newton-everywhere>

Finding the roots of functions has been an interesting problem for mathematicians since ancient times. Remember the magical formula we had for finding the roots of a quadratic equation? Now how the hell would you find a root of a function containing our lovely diode's exponential?!

Newton, besides doing physics, was a pioneer in mathematics and one of his discoveries was a numerical method for finding roots. The method, which is known as Newton-Raphson nowadays (Joseph Raphson independently worked on the problem too), is an iterative algorithm which tries to guess a root of the function, and make its guess better and better through iterations, until reaching a final answer! Yes, Newton was doing machine-learning in the 1600s, what a legend!

$ x_(n + 1) = x_n - frac(f \( x_n \), f' \( x_n \)) $

Remember that the derivative told us how much the output would change by changing the input a little bit? Here we know how much we want the output to change. Exactly $- f \( x_n \)$, so that the result becomes zero! Divide it by the derivative and we have an estimate for the change needed in our input. Of course we are in trouble if that derivative is zero, or if our guess is so bad that we keep going away from the answer.

Here is some Python code that tries to find a root of a simple single-input/single-output function through this method:

$ f \( x \) = x^3 - 4 x^2 - x + 5 $

$ f' \( x \) = 3 x^2 - 8 x - 1 $

```python
def f(x):
    return x**3 - 4 * x**2 - x + 5


def f_prime(x):
    return 3 * x**2 - 8 * x - 1


guess = 0.5

for _ in range(10):
    guess = guess - f(guess) / f_prime(guess)

print(guess, f(guess))
```

And the output is: `1.16296185677753 0.0`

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

== Circuits <circuits>

Let's start a new Python file with the `Var` class above. A `Circuit` in this file will have nothing to do with the `Circuit` class in the first chapter. Instead of asking each component to change the value of some wires, we'll ask it to give us some equations. Guess whose job it is to solve all those equations together!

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

== Solver <solver>

There is a little trick we can do to avoid calculating the inverse of the Jacobian matrix. Let's call the thing we want to subtract from our guess $D$. What do we know about $D$? Multiplying it by the Jacobian gives us $F \( X \)$! This is a regular system of linear equations.

Remember how we used to solve two linear equations with two unknowns in high school? Multiply one of the equations by a number, subtract it from the other one in order to get rid of one of the unknowns and etc. Let's put the right hand sides of our equations in an extra column and do the same thing:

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
            for h in range(i, n + 1):
                rows[j][h] -= factor * rows[i][h]
    return [row[-1] for row in rows]
```

In fact, we got rid of each variable in all the equations except one, so now we can simply read the answers from the last column!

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

We are playing with small numbers of volts and amps. Instead of insisting on exact zeros, we accept errors smaller than `1e-10` in our equations. You can even ask Newton to take only a fraction of his suggested step by making `alpha` smaller than 1. This guy isn't very different from the learning rate we had in our neural network!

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

```python
class VoltageSource(Component):
    def __init__(self, volts, a: Var, b: Var, i: Var):
        super().__init__()
        self.volts = volts
        self.a = a
        self.b = b
        self.i = i

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.i.value)
        solver.add_func(self.b.index, lambda: -self.i.value)
        solver.add_func(self.i.index,
                        lambda: self.b.value - self.a.value - self.volts)

        solver.add_deriv(self.a.index, self.i.index, lambda: 1)
        solver.add_deriv(self.b.index, self.i.index, lambda: -1)
        solver.add_deriv(self.i.index, self.a.index, lambda: -1)
        solver.add_deriv(self.i.index, self.b.index, lambda: 1)
```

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

        solver.add_deriv(self.a.index, self.a.index, lambda: 1 / self.ohms)
        solver.add_deriv(self.a.index, self.b.index, lambda: -1 / self.ohms)
        solver.add_deriv(self.b.index, self.a.index, lambda: -1 / self.ohms)
        solver.add_deriv(self.b.index, self.b.index, lambda: 1 / self.ohms)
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

*_Capacitor_*

Unlike the components discussed so far, a capacitor is a component that has memory (Its current behavior is dependent on voltages previously applied to it). A charged capacitor has a different behavior compared to a discharged one. We somehow need to bring this memory-behavior to the table. We do this by introducing an `old_value` field for our variables, and using it in our equations. Note that the old values of variables act as constant numbers when taking derivatives with respect to the new values. I.e. $frac(d \( V - V_("old") \), d V) = 1$.

Let's approximate the derivative of the voltage difference by subtracting the old difference from the new one and dividing by our time step:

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
        solver.add_deriv(a.index, a.index, lambda: self.farads / solver.dt)
        solver.add_deriv(a.index, b.index, lambda: -self.farads / solver.dt)
        solver.add_deriv(b.index, a.index, lambda: -self.farads / solver.dt)
        solver.add_deriv(b.index, b.index, lambda: self.farads / solver.dt)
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

#plate("charging.svg", 82%)[The voltage of our capacitor and the current through our resistor. What does the sum of the two numbers remind you of?]

Our program gives us `3.16` volts after one second. Interestingly, $1000 times 0.001 = 1$ too. After $R C$ seconds, a capacitor starting from zero in this circuit will have reached about 63% of its final voltage. This number of seconds is called the *_time constant_*. Try doubling the capacitance and halving the resistance. Which one of the two plots will change?

*_Inductor_*

An inductor can be as simple as a coil of wire. Here is a very funny thing about the coil. By changing the current through it, you are changing the magnetic field it generates, and by changing the magnetic field passing through a coil you are generating a voltage! In which direction? In the direction that opposes the change of current. Does this remind you of inertia?

In case of a capacitor we had to remember the previous voltage. In case of an inductor we have to remember the previous *_current_*. Let's introduce an extra variable like we did with the voltage source. The extra equation is $L \( i - i_("old") \) \/ d t - \( V_a - V_b \) = 0$, where $L$ is the inductance of the coil in henries.

```python
class Inductor(Component):
    def __init__(self, henries, a: Var, b: Var, i: Var):
        super().__init__()
        self.henries = henries
        self.a = a
        self.b = b
        self.i = i

    def apply(self, solver: Solver):
        solver.add_func(self.a.index, lambda: self.i.value)
        solver.add_func(self.b.index, lambda: -self.i.value)
        solver.add_func(
            self.i.index,
            lambda: self.henries * (self.i.value - self.i.old_value)
            / solver.dt
            - (self.a.value - self.b.value),
        )

        solver.add_deriv(self.a.index, self.i.index, lambda: 1)
        solver.add_deriv(self.b.index, self.i.index, lambda: -1)
        solver.add_deriv(self.i.index, self.i.index,
                         lambda: self.henries / solver.dt)
        solver.add_deriv(self.i.index, self.a.index, lambda: -1)
        solver.add_deriv(self.i.index, self.b.index, lambda: 1)
```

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

*_Transistor_*

Remember that I told you about the current going into the base of a transistor? Very roughly speaking, when the transistor is working as an amplifier, we can get $beta_f$ times as much current going into the collector. So why not simply multiply the base current by a constant and get it over with?

Imagine I connect the collector to the positive pole of a 5 volt battery through a 1000 ohm resistor, and the emitter to ground. Now what if your multiplication tells me that 10 milliamps should go through the collector?! We'll need 10 volts just for the resistor!

We'll use a simplified version of a model known as the *_Ebers-Moll_* model. We have two diode-like functions, one looking at the voltage difference between the base and the emitter, and the other one between the base and the collector. Let's call their results $F$ and $R$. In our model, the current going from the collector to the emitter due to the action of the transistor is $F - R$. Add to this the currents coming from the base, $F \/ beta_f$ towards the emitter and $R \/ beta_r$ towards the collector. How much current do we have going into each of the 3 pins?

$ I_c = F - R - R \/ beta_r quad quad I_b = F \/ beta_f + R \/ beta_r $

$ I_e = - \( F - R \) - F \/ beta_f $

Add these 3 numbers together. If you got anything other than zero, I have invented a transistor which is accumulating electrons inside it!

```python
class Bjt(Component):
    def __init__(
        self,
        coeff_in,
        coeff_out,
        beta_r,
        beta_f,
        base: Var,
        collector: Var,
        emitter: Var,
    ):
        super().__init__()
        self.coeff_in = coeff_in
        self.coeff_out = coeff_out
        self.base = base
        self.emitter = emitter
        self.collector = collector
        self.beta_r = beta_r
        self.beta_f = beta_f

    def apply(self, solver: Solver):
        b = self.base.index
        c = self.collector.index
        e = self.emitter.index
        k = self.coeff_in
        scale = self.coeff_out
        f, r = 1 / self.beta_f, 1 / self.beta_r

        def forward():
            return scale * (math.exp(k * (self.base.value
                                          - self.emitter.value)) - 1)

        def reverse():
            return scale * (math.exp(k * (self.base.value
                                          - self.collector.value)) - 1)

        def df():
            return k * (forward() + scale)

        def dr():
            return k * (reverse() + scale)

        solver.add_func(c, lambda: forward() - (1 + r) * reverse())
        solver.add_func(b, lambda: f * forward() + r * reverse())
        solver.add_func(e, lambda: reverse() - (1 + f) * forward())

        solver.add_deriv(c, c, lambda: (1 + r) * dr())
        solver.add_deriv(c, b, lambda: df() - (1 + r) * dr())
        solver.add_deriv(c, e, lambda: -df())

        solver.add_deriv(b, c, lambda: -r * dr())
        solver.add_deriv(b, b, lambda: f * df() + r * dr())
        solver.add_deriv(b, e, lambda: -f * df())

        solver.add_deriv(e, c, lambda: -dr())
        solver.add_deriv(e, b, lambda: dr() - (1 + f) * df())
        solver.add_deriv(e, e, lambda: (1 + f) * df())
```

`df` and `dr` are the derivatives of the two diode-like functions with respect to the voltage of the base. Can you see why we added `scale` back to the result before multiplying it by `k`?

== Hello World! <hello-world>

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

You can use the `matplotlib` library for plotting the result:

```python
import matplotlib.pyplot as plt

times = [(j + 1) * DT for j in range(len(points))]
plt.plot(times, points)
plt.plot(times, other_points, "--")
plt.xlabel("Time (seconds)")
plt.ylabel("Collector voltage (V)")
plt.show()
```

#plate("astable.svg", 84%)[Our astable multivibrator's output. When one collector goes down, the other one goes up!]

Look at the horizontal axis. How come the thing is taking about a third of a second to change its mind when our simulation steps are only a thousandth of a second long? Try multiplying `R_BASE` by 2. And if you really want to see the LEDs blink, you can use the code we wrote in the third chapter and draw two circles, making each one brighter when the corresponding collector voltage is *_lower_* (Imagine an LED and a resistor between the positive pole of the battery and the collector).

Getting a zero in all the equations doesn't necessarily mean we have followed the right solution in time. E.g. if you change `DT`, make sure you are still getting similar results. We are engineers, but don't try selling our circuit simulator to other engineers yet!

== When stables and unstables meet! <when-stables-and-unstables-meet>

Revisiting capacitors, we know they are elements that resist a *_change_* in the voltage applied to them. E.g. if you connect a DC voltage source to one through a resistor, it will slowly get charged and cancel out the voltage of the DC voltage source. After that, no current flows. Capacitors are DC blockers!

On the other hand, inductors are components that resist a change in the *_current_* flowing through them. If you suddenly connect a voltage source to an inductor, the current will go up gradually, and if you replace the voltage source with a wire, leaving a resistor in the loop, the current will not get to zero instantly, but it will slowly approach zero (Very similar to the law of inertia in mechanics!). If you don't leave a path for that current, you might end up with a surprisingly high voltage!

In fact, both capacitors and inductors store energy, but in different ways. A capacitor stores energy in the electric field between its plates, but an inductor stores energy in a magnetic field.

When working with sine waves you can think of both capacitors and inductors as some kind of frequency-dependent resistors, with the very important difference that our ideal components give the energy back to us instead of turning it into heat! The name of this opposition to alternating current is *_reactance_*. The magnitude of a capacitor's reactance is $1 \/ \( 2 pi f C \)$ and that of an inductor is $2 pi f L$.

#plate("filters.svg", 87%)[Two ways of getting rid of some of the frequencies of a signal. We are measuring the voltage across the resistor in both cases.]

If we apply DC voltages to the circuits in the figure, $V_1$ in the circuit with the capacitor will eventually become zero, while the voltage in the circuit with the inductor will slowly increase and become $V$. Now replace the DC voltage source with an AC one and slowly increase its frequency, the situation will be reversed! You will see higher voltage amplitudes across the resistor in the capacitor circuit and lower ones in the inductor circuit.

We can claim that the first circuit is a *_high-pass filter_*, whereas the second one is a *_low-pass filter_*. By the way, what if I took my output from the two pins of the capacitor instead of the resistor?

Now, here is a fascinating idea: the voltages of a capacitor and an inductor connected in series, when we pass a sine wave of current through them, are exactly in opposite phases! At a certain frequency they will be of the very same size too, cancelling each other out! The current in our series RLC circuit (Resistor, inductor and capacitor) will be maximum at this frequency for a given input voltage amplitude. Equate those two reactances to find this magical frequency:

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

== Let's teleport <lets-teleport>

Now that we have an idea of how to recognize the presence of some frequency in space through an antenna, a good next step might be to turn an LED on when the frequency is present. Unfortunately, as an electromagnetic wave propagates through space, its energy can get distributed over a very large area (Imagine the surface of a sphere that is getting bigger and bigger, the energy on the sphere is constant but the area is increasing, that's why a point light source will look less bright as you get farther from it). So the amplitude of the signal you receive on the other side can be very small.

Remember how we were able to convert AC to DC in previous sections? Assuming we have enough voltage for the diode to work, we can limit the flow of current to a single direction with a diode, and fill the voltage gaps using a capacitor. This way, the presence of a wave is converted to a DC voltage. (You might think that the capacitor will store the energy and keep it even when the signal is not present anymore, that is somehow true, but we are going to put a resistor across it, eventually discharging the capacitor when the signal is not present anymore.)

#plate("detector.svg", 80%)[A tuned circuit followed by a detector. The capacitor on the right is doing a completely different job from the one on the left!]

The output of such a circuit might not be strong enough for turning an LED on. But didn't we have a component that allowed a small current to control a much bigger one? Let's connect our detector to the base of a transistor and put the LED together with a current limiting resistor at the collector. Who is paying for the electricity consumed by the LED? The battery of the *_receiver_*!

#plate("indicator.svg", 60%)[The detector controls the transistor, the battery provides the energy for the LED.]

Unfortunately, what if the voltage doesn't even get high enough for the transistor to get interested in it? Remember that exponential in the transistor's equations. The impact of increasing the base-emitter voltage from 0.60V to 0.61V can be much higher than the impact of increasing it from 0V to 0.01V. So in order to make our transistor sensitive to small changes, it might make sense to give the base pin an initial voltage, using a pair of resistors (For voltage splitting). This is called *_biasing_*.

#plate("bias.svg", 66%)[Biasing a transistor. Pass the changes in the input voltage through a capacitor and let the two resistors on the left set the initial base voltage.]

In this last circuit, a small increase in the base voltage can cause a large *_decrease_* in the collector voltage. Why a decrease? Think about the voltage drop on the collector resistor. We have an amplifier! We can even use an amplifier before the detector if the original signal is too small. Notice that the capacitor on the input of this amplifier won't let us detect a constant DC level. Where would you put the amplifier if you wanted to keep the LED on as long as there is a signal?

== Can you hear me now? <can-you-hear-me-now>

By turning the signal on and off we can send Morse code for example. What if we want to send something like audio through space? Remember the telephone in the second chapter? This time we don't have a wire between the two guys. Audio itself is a wave containing many frequencies, and our circuit was able to recognize the presence of a wave with a certain frequency in space.

Let's get back to our previous circuit. We were able to control the flow of electrons by a radio wave, but there is more to that circuit! Within a certain range, the stronger (Higher amplitude) the source signal is, the higher the voltage we get from our detector. This means that the data we are sending through our transmitter doesn't necessarily have to be single bits (On/offs), but can also be floating-point values!

Waves themselves can be represented as streams of values. Now, let's suppose the voice we are going to transfer is encoded as the strength of the retrieved signal. This kind of encoding is known as Amplitude Modulation or AM. Our wave-recognizer circuit can actually receive AM signals if we choose the appropriate components! We need a capacitor big enough to fill the gaps between consecutive peaks of the carrier, but not so big that it fills the gaps in the voice itself! We can then get rid of the DC part, amplify the sound and give it to a speaker.

#plate("receiver.svg", 96%)[One possible arrangement of the pieces of an AM receiver. Notice the shape of the signal at each step.]

If we want to allow the user to listen to different stations, we'll need a tuned circuit with a variable resonant frequency. The resonant frequency can become variable if either the capacitor or the inductor becomes variable. A variable inductor is pretty straightforward: since an inductor is a wire coil, you can select how much of the coil you want to use in the circuit.

#plate("taps.svg", 62%)[Picking different numbers of turns of a coil. Which connection would you choose for the higher frequency?]

So far we have been able to detect signals and we didn't discuss much about how we can generate those signals. Remember the plot of the current in our RLC circuit? Unfortunately, the signal generated using this method is not a steady one and needs someone/something to persistently give back the energy lost in the resistor, otherwise the swing will stop!

We have to think of a circuit which is able to oscillate for us as long as we give it power. An example of such a circuit is the Astable Multivibrator circuit we discussed in the previous sections. An astable multivibrator generates something like a square wave instead of a sine wave, but that's ok! In fact, if you take the FFT of an ideal square wave of frequency $f$, spending equal amounts of time in both states, you will see that a sine wave of frequency $f$ is present, and the only problem is that there are also other signals present. Those extra signals are odd harmonics of $f$ ($3 f \, 5 f \, 7 f \, dots.h$). We may have a DC component too.

Using square waves as a medium for transmitting data might cause you legal problems! That's because not all frequencies are allowed to be transmitted since they can interfere with signals sent by other entities. Fortunately we are going to build an imaginary radio station that doesn't even exist outside our Python program!

Let's model the whole trip from one antenna to the other with a single component. It'll just add some noise to a weakened version of the input and put it on the output. We are going to use the output of the blinker itself, without even bothering to change its ridiculously low frequency!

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

How come the first current looks so much like a sine wave when we never used the sine function in our blinker or our receiver?! Remember how we got rid of the high frequencies of an image using the Fourier Transform? We have somehow built a piece of hardware which is interested in a very small neighborhood of a single frequency. Try tuning it to 3 times the original frequency instead of twice!

== Controlling the world <controlling-the-world>

Imagine I want to write a function named `go_to` for an elevator. How hard can it be? Turn the motor on, keep reading the height of the elevator in a `while` loop, and when it reaches the height we are interested in, turn the motor off!

Remember Newton? He has some very bad news for us! How fast is the elevator moving at the very moment we turn the motor off?!

Let's make a very very simple imaginary elevator which can go up and down as much as we want, even below the ground. Let's also choose the units in such a way that both the mass of the elevator and the gravitational acceleration are 1. I want to go from the height of 0 to 10. Let me propose a solution. Subtract the current height from 10, call the result `error`, multiply it by a constant and use the result as the force of the motor (A negative force means that the motor is pulling us down).

Well, this is very similar to attaching the elevator to a spring! If you are 1 meter away, the spring pulls you a little bit, and if you are 10 meters away, it'll pull you 10 times as hard. Can you guess what's going to happen in the absence of air resistance? How about adding some artificial air resistance, by subtracting a multiple of the velocity from the force of the motor?

Here is a very funny thing. Let's say we have finally stopped at the height of 10. How much is the error? Zero. How much is the velocity? Zero. How much force is our motor applying? *_Zero_*! Who the hell is going to hold the elevator there?!

We can simply add 1 to our force, but what if someone else gets into the elevator too? Instead, let's remember all the errors we have had so far. If we are a little bit below the destination for a long time, even though the error is small, the *_sum_* of all those little errors is going to get pretty big, increasing the force of the motor. And the interesting part is, when the error becomes zero, the sum is still there!

What we just invented is known as a *_PID controller_*. P stands for Proportional, I for Integral and D for Derivative. Here is the scary version of what I just told you:

$ u \( t \) = K_p e \( t \) + K_i integral_0^t e \( tau \) d tau + K_d frac(d e \( t \), d t) $

Notice the plus sign before the derivative. Didn't I tell you to subtract the velocity? Well, what's the derivative of 10 minus the height?!

```python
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
```

#plate("pid.svg", 91%)[Our elevator with a P, a PD and a PID controller. Which one would you like to be in?!]

`9.75 10.0`. Where did that 0.25 come from? Multiply it by 4 and you'll know! Now, how did I come up with the 3 coefficients? Try playing with them a little bit. Can you make the elevator reach its destination without first visiting the guys living upstairs?!

== Make it real! <make-it-real>

Manufacturing has always been a mystery to me. My most important question always was, how do manufacturers turn any kind of material into the shape they want? How do they automate the process to mass produce stuff? I never got a completely convincing answer, because some of the techniques companies use to shape materials and mass produce them are kind of their intellectual property, and you can't find a lot of resources (At least, to the point and understandable ones) on the internet! Software engineering is a lazy kind of engineering. There is a magical, general-purpose machine that can do literally anything you want for you. That's not the case with other kinds of engineering.

Over the years, the laziness of software engineers turned out to be a good thing for the industry too. People started to use software to describe the way they wanted to shape materials (Computer-Aided Design or CAD software) and software engineers' fetish for abstraction and general purposeness has now inspired building machines that can convert solid blocks into extremely complicated parts for us.

Nowadays, parts of car engines, rocket engines, gearboxes and many other kinds of complicated machines have got much simpler to produce thanks to the invention of computer sculptors. Not only easier, but also extremely more accurate!

In this section, we are going to discuss and learn about CNC (Computer Numerical Control) milling machines and 3D printers, the Silicon Valley style of manufacturing stuff!

== To add or to remove? That's the question <to-add-or-to-remove-thats-the-question>

Let's consider two ways of building a shape out of some material. You either:

+ Take a solid, cube-like piece of material, and start cutting it until you get the shape you want. Just like sculpting!

+ Add very small amounts of material, little by little, layer by layer, until you get the shape you want.

The first one is called *_subtractive_* manufacturing and the second one *_additive_* manufacturing. Which one is simpler? Which one has less waste?

As a human, which one is simpler? Well, I guess that depends on whether you give me a piece of marble or a box of Legos!

It's crucial for us to visualize what is happening in our 3D printing simulator in order to see if it is working smoothly, so we perhaps need a 3D rendering library for doing so. We definitely can use our codes in chapter 3 for this reason. You can also use a more efficient, production grade library like PyOpenGL (We already know how 3D rendering works so we are not cheating!). I'm going to define an abstracted interface over our 3D rendering library and use that instead of directly dealing with triangles in the codes.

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

Our library has 3 simple functions, one for clearing the screen, one for drawing a cube and one for drawing a sphere. We can now write a function that converts each box to 12 triangles using `Mesh.cube`, puts all the triangles together and gives them to `rasterize`. I've put this boring part in `tools/render_boxes.py` in the git repo of the book. It'll even get rid of the faces you can't see because there's another box glued to them!

I unfortunately didn't find any article explaining how G-code is generated from CAD files, but here are some guesses and intuitions of how it really works. Never be scared of designing challenging stuff all on your own, that's where true creativity resides!

A popular language for communicating with both kinds of machines is a computer language named G-code. There are different dialects of this language, some of them even let you have loops, conditions and etc. For our purpose, the interesting part is that we can ask a machine to go to an arbitrary location! (How would you make the motor of each axis stop at the right position? Remember our elevator?)

G-code is a big language and has a lot of commands, so our simulated 3D printer and CNC machine will use a very funny dialect of our own. `G0 X2 Y3 Z4` means go to the point $\( 2 \, 3 \, 4 \)$ and `G1 X7` means go from there to $\( 7 \, 3 \, 4 \)$, working on all the cubes along the way, including both ends. Let's be very lazy and only work in the direction of the X axis! Our printer will add the cubes, and our milling machine will remove them.

Notice that we can magically move our tool through the material, we can print in the air and we don't even care how big the tool is. None of these assumptions is going to make the owner of a real machine happy, so please keep these commands inside our simulator!

```python
def simulate(commands, r, printing):
    screen = RenderingLibrary()
    if not printing:
        for z in range(-r, r + 1):
            for y in range(-r, r + 1):
                for x in range(-r, r + 1):
                    screen.draw_box(x, y, z)

    for command in commands:
        words = command.split()
        if words[0] == "G0":
            x, y, z = [int(w[1:]) for w in words[1:]]
        elif words[0] == "G1":
            end = int(words[1][1:])
            for i in range(x, end + 1):
                if printing:
                    screen.draw_box(i, y, z)
                else:
                    screen.boxes.discard((i, y, z))
            x = end
    return screen
```

Our goal in this section is to generate G-code commands for building a 3D sphere in both additive/subtractive manufacturing machines. We also want to see the outcome of those two using our `RenderingLibrary`.

Let's say we are at a certain height $z$. Which part of the sphere are we seeing if we cut it horizontally at this height? A disk! Cut the disk itself at a certain $y$ and all we are left with is a line segment. How long is it? Solve the equation of the sphere for $x$!

$ x = plus.minus sqrt(r^2 - y^2 - z^2) $

If the thing inside the square root is negative, we don't have a line segment at all. Good news for the printer! Bad news for the milling machine, it has to get rid of the whole row!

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
    print(len(commands), len(result.boxes), result.boxes == target.boxes)
```

```
394 2109 True
968 2109 True
```

Isn't it interesting? The guy who had to get rid of the material had to execute more than twice as many commands! Try giving only the first half of the commands to `simulate` and rendering the result. Now you can actually see which machine has been doing the job!

#plate("manufacturing.png", 100%)[Halfway through the commands of the printer, halfway through those of the milling machine, and what both of them ended up making.]

Do you remember what I told you about Legos at the very beginning of this book? I told you that characters became my new Lego pieces. Look at what we just did! We put a bunch of characters beside each other in order to tell a machine how to put a bunch of little Lego pieces beside each other!

By the way, how would you make a *_hollow_* sphere?

Thanks for reading my book!
