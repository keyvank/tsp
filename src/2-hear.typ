#import "style.typ": plate, soundtrack

= Hear! <hear>

#soundtrack("Giorgio by Moroder", "Daft Punk")

== Human senses <human-senses>

Before starting this chapter, I want you to think of human brains as biologically evolved computers. They are massive networks of interconnected cause/effect gates, which can dynamically change their behavior (Unlike the NAND gate we built in the previous chapter) to learn stuff. These interconnected gates can excite or inhibit each other. Our neurons talk with each other using electrical and chemical signals. So, in order to sense something from the external world, some kind of translation is needed, and that's why we have *Senses*.

Regular computers have sensors too. For example, we can think of a keyboard as a computer's way of sensing the world. It allows humans to communicate with it, much like ears and eyes allow a human to receive input from the world around them, including other people. Here are 6 examples. In the last column I tried to come up with something you can use to stimulate the respective sense of another human being (You can help me with the `?!`s):

#table(
    columns: 4,
    table.header([Name], [Organ], [Stimulus], [Stimulator],),
    [Sight], [Eyes], [Light], [Physical self],
    [Hearing], [Ears], [Sound], [Larynx],
    [Balance], [Inner-ears], [Acceleration], [?!],
    [Smell], [Nose], [Chemical substances], [Sweat],
    [Taste], [Tongue], [Chemical substances], [?!],
    [Touch], [Skin], [Pressure/Vibration], [Touch/Hit],
)

We used to refer to the human senses as the five main senses, but there are also less obvious types of sensory inputs. For example, there's something like a gyroscope in your inner ear that allows you to sense rotation and movement through space. This is what lets you feel the acceleration of a car even when your eyes are closed. Similarly, different kinds of pain or bodily sensations can also be considered sensory inputs. The key point is that your brain's neurons are not only connected to each other, but also to various peripheral systems. These peripherals enable you to function as a complete, integrated human system.

Human brains need to communicate with each other to maximize their evolutionary goals, but they aren't directly wired together. (Imagine if they were actually connected by wires---an interesting question would be: would they then become a single brain? A single "person"?) So, what's the solution? How can a conscious piece of meat, trapped inside a hard skull, communicate with other brains?

Much like the regular computers in your home, human brains also have external auxiliary hardware connected to them, primarily designed to perceive input from other computers---or, in this case, other humans. The eyes, ears, nose, tongue, and skin are examples of input devices connected to the brain, allowing it to sense the effects of the external world.

In addition, there are organs connected to the brain that enable it to produce various outputs or effects in the world. Some examples include generating sound, giving a smile, or even producing attractive scents for mating!

Now, you can't just connect one of your axons to a dendrite of your friend! For a brain to connect with the external world and transmit data to another brain, a series of cause-and-effect conversions is required. Messages must be transformed into some other form of signal that can travel through the environment, and then be converted back into electrical signals upon reaching the receiving brain.

Imagine you're designing a communication system for human-like creatures that allows them to exchange information through their environment. How would you do it? That's right---the most obvious method is sound: one creature produces vibrations (speech), and another perceives them (hearing). This process is what we know as speaking and listening.

This chapter explores one of the most effective mediums of human communication: sound. Voices, music, and auditory signals have not only shaped human interaction, but also inspired the foundations of modern communication systems.

Today, computers can produce and perceive sound too! You hear digital sounds and voices every day, whether it's a song playing on your laptop, or the sound your phone makes when you press a key. Computers can generate sounds, and more impressively, they can also "hear" them. Your computer communicates with your Wi-Fi router using waves too, although those waves are electromagnetic and have nothing to do with shaking the air!

In fact, programming a computer to generate and interpret sound is one of the most exciting and creative things you can do as an engineer.

We'll begin by exploring the history of sound, starting with the earliest inventions that enabled us to record audio. The good news is that sound waves---the basic building blocks of any sound---can be generated quite easily by a computer. That's because sound is, at its core, a mechanical disturbance that propagates through the air. There are many ways to convert alternating electrical signals in a wire into mechanical vibrations. And guess what kind of output computers are great at producing? Electrical signals! (Not all human senses are this easy to simulate---smell and taste, for example, are still challenging to reproduce with current technology.)

Along the way, we'll also take a brief detour into music theory. In fact, understanding music is a fun and intuitive way to start learning about sound. As you progress through this chapter, you'll discover how you can play a melody by writing a program that outputs nothing but numbers. (We'll start with Twinkle Twinkle Little Star, I'll leave Beethoven's symphonies for you!) Musical notes are like the LEGO pieces of our minds. Putting the right ones in the right order can influence human emotion---evoking sadness, joy, excitement, fear, wonder, and more. Learning how to create music will not only deepen your appreciation for sound, but also make you a better programmer. After all, programming is also about assembling the right pieces in the right sequence to create something meaningful.

Once you're comfortable generating sound, we'll shift our focus to how a computer can "hear." You'll learn that a single sound can actually be a combination of many simpler, "primitive" sounds---and that we can break down complex audio into these basic components. Just like humans, computers can be trained to detect specific primitive sounds within a more complicated mix. We use this principle to build systems that allow computers to communicate with each other through sound.

== History of vibration <history-of-vibration>

Thomas Alva Edison---some people think of him as a villain who stole Tesla's ideas. We're not here to judge. Regardless of the controversy, he was an inventor whose creations had a significant impact on history and inspired many. In this piece, I want to talk about one of his inventions that I personally find both primitive and impressive: the phonograph, the first device capable of both recording and replaying sound.

Sound itself is the result of mechanical waves traveling through the air. In a vacuum, where air (the medium) is absent, sound cannot travel. Humans can produce sound because they have an organ---the larynx---that vibrates the air. These vibrations eventually reach the eardrums of another person, causing them to move in a specific pattern. To record and replay sound, we must capture these air movements and then recreate them in the same way. Phonographs offer a mechanical approach to this problem.

The idea behind them is both clever and elegant. Imagine a needle on a rotating cylinder covered with tin foil. The needle is connected to a thin sheet called a *_diaphragm_*, which vibrates when someone speaks nearby. As the needle vibrates, it makes indentations of varying depths in the foil. Over time, as the cylinder rotates and the needle moves along it, these indentations represent the air's movement---the sound---captured over that period. This is what Edison did in 1877. The rotating disk you may have seen on a gramophone came later.

Here's what makes the phonograph fascinating: after recording, you can place the needle back at the starting position and play it again. This time, instead of engraving, the needle follows the previously made indentations, causing it to vibrate. This vibration transfers to the diaphragm, which in turn vibrates the surrounding air. The air vibrations reach our eardrums, the movement is transmitted to the inner ear where tiny hair cells help convert it into electrical signals understood by our brain---and voilà, we hear the sound again. This reveals something profound: any arbitrary sound can be described by a stream of numbers. In the case of the phonograph, the "numbers" are the depths of the indentations in the foil!

Phonographs were an early mechanical solution to the challenge of recording and replaying audio. Now, how can we convert electrical signals into air movement? The way an electric speaker works is surprisingly straightforward. Imagine an electromagnet---a magnet whose field is generated by electrical current flowing through a coil---placed near a permanent magnet attached to a flexible diaphragm. When electric current flows through the coil, the resulting magnetic field either attracts or repels the nearby magnet (depending on the direction of the current), causing the diaphragm to move. When the current stops, the field of the coil disappears, and the diaphragm tends to return to its resting position. In a typical moving-coil speaker, they actually keep the heavy magnet fixed and attach the coil to the diaphragm instead!

#plate("speaker.svg", 74%)[Our imaginary speaker. Reverse the current in the coil and instead of pulling the magnetic plate, it will push it!]

The system surprisingly works in reverse too! (Remember how a phonograph could both record and play music?) Vibrations in the air can cause the magnet---connected to the diaphragm in our picture---to move, which in turn induces a voltage across the coil. Eureka! You can convert sound into a stream of voltages on one side, transmit it through a wire, and play it back on the other side. This is a very basic explanation of how a simple telephone can work.

One important detail is that the electrical signal generated during recording can be very weak and not strong enough to move the magnet and diaphragm on the receiving end appreciably. The solution is to amplify the signal along the way.

A similar problem exists in phonographs. How much air can you move by vibrating the tip of a needle?! That's why the needle is connected to a much larger diaphragm.

(If you're curious about how the amplification process works, stay tuned for Chapter 6!)

#plate("telephone.svg", 89%)[When the person on the left talks, the magnetic plate vibrates. After amplification, the signal from the first coil makes the plate on the other side vibrate.]

When people speak, a neural process triggers a mechanical response---specifically, the vibration of the larynx. This vibration causes the surrounding air to vibrate as well, creating a wave that travels through the air and reaches the ears of others. In this way, neural activity in one brain leads to neural activity in another, effectively linking minds.

This process forms the basis of a meta-computer we call "society." Human communication acts like neural transistors, enabling the construction of complex systems---essentially large-scale cognitive networks---that are capable of doing remarkably sophisticated and sometimes unexpected things.

== Selective hearing <selective-hearing>

We are now convinced that what we perceive as audio can be described by a stream of numbers. What those numbers represent can take different forms: mechanical (like the position of the phonograph needle), electrical (alternating voltage in a wire), or simply numbers in a computer. From now on, let's refer to these streams as *_signals_*.

The main question is: why is something as simple as a signal---a single stream of alternating air pressure---such a perfect medium for humans (or even computers) to communicate with each other? The answer lies in our incredible ability to selectively focus on what's important to us.

Imagine you're at a party, and everyone is dancing to loud music. There's a lot of noise, yet you can still hear what your friend is saying. That's remarkable because at each of your eardrums all you have is a single signal---a single stream of pressure variations. The loud music and your friend's voice are combined into that same signal.

The reason you can still make sense of your friend's voice in a noisy environment is similar to how you can recognize the taste of an energy drink inside a cocktail---even when it contains many ingredients and is “loud” in flavor. This is because we have specialized receptors that detect different primitive elements of a sensory experience, whether it's hearing or tasting. In the case of taste, the primitive elements might be sweetness, sourness, bitterness, etc. Each specific taste is a unique combination of these basic flavors. But what are the primitive elements of an audio signal?

The answer to this is one of the most incredible and important discoveries in engineering. In his book on the flow of heat, published in 1822, French mathematician Joseph Fourier described how complicated functions could be expressed as sums of sine and cosine terms. In case of a repeating signal, we call such a sum a *_Fourier series_*. This means we can treat pure sine waves as the primitive elements of our signals. Later in this chapter we'll do something very similar with a finite list of numbers, using the Discrete Fourier Transform.

If you record someone speaking and decompose the recording into its sine components, you'll find that most of the energy lies within a specific frequency range. Different people speak in different frequency ranges. So, theoretically, if one person speaks in one range and someone else in another, our brain can distinguish between them---even if they speak at the same time!

Well, the frequencies of two people's voices usually overlap! And you can still have a conversation with your friend. Your brain has other tricks up its sleeve too (E.g. figuring out from which direction a sound is coming). But let's see how far we can get with just the frequencies.

== Let your computer speak! <let-your-computer-speak>

Enough talking. As I always say, the best way to understand something is to explain it to a computer. In this section, we will learn how you can shake the diaphragm of the speaker on your computer and use that to create different sounds. As we mentioned earlier, sound can be represented as a stream of numbers. This stream can be stored or generated by a computer as well. Computers generally come with hardware that can take a stream of data as input and turn it into an electrical signal that can move the coil of a speaker back and forth. This movement vibrates the nearby air, allowing the computer to produce sound on its own. So, our first step is to find a way to send this data stream to your hardware.

If you have a Linux machine, your life will be easier! There is a program called `pacat` (PulseAudio Cat) that allows you to directly send sound samples to your computer's audio device. Let's tell it exactly what kind of numbers we are going to feed it. Type this in your shell:

```bash
play_raw() {
    pacat --raw --channels=1 --format=s16le --rate=44100 --volume=20000
}
```

`s16le` means each number is a signed 16-bit integer (From −32768 to 32767), and we send the less significant byte first. We are going to send 44100 of these numbers per second, all of them to a single channel (*_mono_*). If we had two channels, we would have to send a sample for the left ear, a sample for the right ear, one for the left ear and etc. Imagine forgetting to tell `pacat` that we are sending mono audio. In how many seconds would it finish playing our 44100 numbers?!

You can think of positive and negative numbers as telling our speaker to move in opposite directions. The obvious implication is: if you keep sending the very same number, you won't hear a continuous sound. You might hear a click at the beginning and another one at the end! You'll start to hear a tone when the input stream of numbers goes up and down periodically. The faster it repeats, the higher the frequency of the sound you'll hear (Up to a certain point!).

Since `pacat` can accept any data as input, we can try passing non-audio data to it too, just to see what happens! Turn down the volume of your speakers before trying this. Let's listen to one second of random data generated by `/dev/urandom`:

```bash
head -c 88200 /dev/urandom | play_raw
```

You'll hear random noise! It might be fun to hear the voice of the `ls` program too:

```bash
head -c 88200 /usr/bin/ls | play_raw
```

Random noise is boring. Now it's time to generate sounds that actually make sense to our brain. For the beginning, we are going to write a program that can generate sounds of different frequencies. This will become a playground for our experiments and will help us to understand the concepts much better. Throughout this chapter, we'll be generating waves of different frequencies, combining them, manipulating them in weird ways and then hearing how it sounds! Let our journey begin!

The formula for a sine wave with frequency $f$ is something like this:

$ sin \( 2 pi f t \) $

$t$ is the variable of time in seconds, and $f$ is the frequency. Plot this function and you'll see that the function oscillates between -1 and 1, for exactly $f$ times during 1 second.

#plate("sine.svg", 74%)[A 5 Hz sine wave does 5 full cycles in 1 second.]

Since $t$ is a real number, there are infinitely many possible values for it (Even in a limited range like $\[ 0 \, 1 \]$). We can't send infinitely many numbers to `pacat` in a finite time. A solution is to increase $t$ by a fixed number, and take a *sample* out of the function. How fast we take samples from our function determines our *_sampling rate_*. A sampling rate of 100 means that we are taking 100 samples per second. In order to reach a sampling rate of 100, we have to increase $t$ by 0.01 every time we take a new sample. The sampling rate should be high enough so that we are able to generate a wide range of frequencies, otherwise it'll become useless.

A very standard sampling rate for sounds is 44100. The next step is to substitute the $t$ variable with $n / 44100$ where $n$ is the sample number: $sin \( 2 pi f n / 44100 \)$. Then we should just create a loop in which we increment the value of $n$ by 1 (Effectively causing the value of $t$ to increase by $1 / 44100$). Here is our `music.py`:

```python
import sys
import struct
import math


def encode(x):
    x = max(-1, min(1, x))
    return struct.pack("<h", round(x * 32767))


def put(x):
    sys.stdout.buffer.write(encode(x))


sample_rate = 44100  # Rate per second
length = 5  # Seconds
freq = 440


def f(t):
    return math.sin(t * 2 * math.pi * freq)


def play(sampler, seconds):
    for n in range(round(sample_rate * seconds)):
        put(sampler(n / sample_rate))


play(f, length)
```

The `put(x)` function is getting a floating point value $- 1 lt.eq x lt.eq 1$ as its input and putting a signed short integer into the stdout. It is the main gate which allows us to convert an electrical cause to a mechanical effect, by vibrating a diaphragm in your computer! We are leaving one value (−32768) unused to make our lives easier. And if you give `encode` a number bigger than 1, it will simply pretend you gave it 1. This is called *_clipping_* and it can do some nasty things to your sound!

Redirect your script's output to the `pacat` program and hear the voice of your program:

```bash
python3 music.py | play_raw
```

Keep the last line, `play(f, length)`, at the very end of `music.py`. From now on, we'll just change `f` and sometimes `length` above that line. If you don't have `pacat`, you can run `python3 music.py > music.raw` and use the little program we'll write in "Sound is data" to convert it to a WAV file.

== Frequency combos! <frequency-combos>

Remember that we can think of a signal as a composition of sine waves? A fascinating fact is, our ears are actually able to recognize the existence of two different frequencies in a single signal, and we can actually experiment with that! Instead of defining our `f(t)` function as a single sine, we can embed two sine components in a single signal by adding them together:

```python
def f(t):
    a = math.sin(t * 2 * math.pi * 440) * 0.5
    b = math.sin(t * 2 * math.pi * 660) * 0.5
    return a + b
```

We are multiplying both sines by `0.5` so that the output value remains between -1 and 1, otherwise the value of `a + b` may go below -1 or above 1. Here we are halving the amplitude of our original sine function so that some space remains for the other sine component. Notice that multiplying a sine by 0.5 doesn't change its frequency!

Try hearing each of these two functions separately, and then listen to the combination. Can you recognize the 440Hz and 660Hz sounds in the output of this script? Remember, we didn't tell `pacat` anything about the number of people singing in our room!

== Invent your sound palette! <invent-your-sound-palette>

Now that we are able to generate sounds of different frequencies, I want you to do an experiment. Try generating frequencies that are of the form $2^n f$. E.g. try hearing these frequencies: $440 \, 880 \, 1760 \, 3520 \, dots.h$

```python
length = 4

def f(t):
    if t < 1:
        return math.sin(t * 2 * math.pi * 440)
    elif t < 2:
        return math.sin(t * 2 * math.pi * 440 * 2) # 880Hz
    elif t < 3:
        return math.sin(t * 2 * math.pi * 440 * 2 * 2) # 1760Hz
    else:
        return math.sin(t * 2 * math.pi * 440 * 2 * 2 * 2) # 3520Hz
```

In the code above, we are generating different frequencies through time. We start with 440Hz, and we double the frequency every 1 second.

Hear them carefully, and then compare how they sound when their frequency is doubled. Try a different coefficient. Generate sounds that are of the form: $1.5^n f$: $440 \, 660 \, 990 \, 1485 \, dots.h$

We can discover something very strange and important here. Sounds that are generated when the frequency is doubled each time are very similar to each other (At least, to our brain), while in the second experiment, sounds seem to be different from each other. If the sounds that are generated in the first experiment are similar, then what makes them different?

Let's try another experiment (This time without coding!). Play one of your favorite songs and try to sing along with it. Try to sing the same notes with lower and higher pitches. Even though you have changed your voice, your singing still "fits" the song. One way to do this is to sing an *_octave_* higher. You are not shifting all the frequencies by the same number, you are actually multiplying them by 2! A man and a woman with totally different frequency ranges can both sing along with the same song this way. I think it's now safe to say, frequencies that are doubled (Or halved) every time, have similar feelings.

Let's start with 300Hz. We calculate powers of two multiplied by the base frequency. Here is what we get:

`..., 37.5Hz, 75Hz, 150Hz, 300Hz, 600Hz, 1200Hz, 2400Hz, ...`

Although they have different pitches, let's agree that they are all basically the same "sound" (Musicians call this a pitch class), and let's put a name on them. Let's call them *sound number 1* or S1.

Whatever frequency we take from the range 300Hz-600Hz, there will also exist the corresponding "same-feeling" sound in ranges 75-150, 150-300, 600-1200, 1200-2400 and etc.

Conversely, we can also conclude that any positive frequency has a corresponding "same-feeling" frequency in the 300Hz-600Hz range. In order to find its same-feeling frequency, we just need to halve/double it, until it gets into this range. (E.g. let's start with 1500Hz, we halve it 2 times and we get 375Hz which exists in the range, so 375Hz is the equivalent same-feeling sound of 1500Hz). We know there are infinitely many frequencies between 300Hz and 600Hz. A single S1 is not enough for the melodies we want to play. We could build Morse codes out of a single sound though! So let's discover and define other sounds in the same range.

Imagine we define S2 as a sound that is in the middle of two S1s. Given that the same-feeling sounds are repeated in a loop, here is what we should expect:

```
S1 - 75Hz
S2 - ?Hz
S1 - 150Hz
S2 - ?Hz
S1 - 300Hz
S2 - ?Hz
S1 - 600Hz
S2 - ?Hz
S1 - 1200Hz
```

What is the definition of middle? Let's say, $C$ is in the middle of $A$ and $B$, when the distance between $C$ and $A$ is equal to the distance between $C$ and $B$. How is _distance_ defined in case of frequencies? As a first guess, we can take the average of two S1 frequencies in order to find the S2 frequency.

```
S1 - 75Hz
S2 - (75 + 150)/2 = 112.5Hz
S1 - 150Hz
S2 - (150 + 300)/2 = 225Hz
S1 - 300Hz
S2 - (300 + 600)/2 = 450Hz
S1 - 600Hz
S2 - (600 + 1200)/2 = 900Hz
S1 - 1200Hz
```

As you can see in the calculations, you can get other S2 sounds by multiplying/dividing any S2 sound by powers of 2, just like what happened with S1. So the derived S2 frequencies are all valid and all same in terms of their feelings.

This is not the only way one can define the "middle" frequency here. Imagine instead of taking the average, we multiply the numbers, and take the square root of the result instead. This is called a "multiplicative" average, or a geometric mean (As opposed to the arithmetic mean that we used in the first example):

$ m = sqrt(a b) $

We know that the frequencies are doubled in each iteration, so $b = 2 a$. Substituting this in the equation we get: $m = sqrt(2 a^2) = a sqrt(2)$

```
S1 - 75Hz
S2 - 75 x sqrt(2)  ~ 106.07Hz
S1 - 150Hz
S2 - 150 x sqrt(2) ~ 212.13Hz
S1 - 300Hz
S2 - 300 x sqrt(2) ~ 424.26Hz
S1 - 600Hz
S2 - 600 x sqrt(2) ~ 848.53Hz
S1 - 1200Hz
```

As you can see, both of these definitions of "middle" give us valid sounds (By valid, I mean they are frequencies that are same-feeling), that indeed are in the middle of the S1 frequencies. The first definition of "middle" gives us numbers that have the same arithmetic distance from the S1 frequencies ($m - a = b - m$), while in the second definition, the results are numbers that have the same multiplicative distance from the S1 frequencies ($m / a = b / m$). Unfortunately, these definitions of middle give us different middle frequencies.

So, the million dollar question is, which one is the more appropriate definition of "middle" here?

Let's look at those numbers again, this time without considering the middle frequencies. Take 3 consecutive S1s in a row. (E.g. `300Hz 600Hz 1200Hz`). By definition, if we take 3 consecutive sounds, the second one is in the middle of the first and third sounds. If we forget about our artificial middle frequencies and take a stream of S1s as our reference sounds, are the middle frequencies the arithmetic or the geometric mean of the other frequencies?

Let's say our 3 consecutive sounds are $2^k a$, $2^(k + 1) a$ and $2^(k + 2) a$. How could we calculate the middle frequency if we only had the values for the first and the third frequency? Let's try both arithmetic and geometric means.

$ m_a = frac(2^k a + 2^(k + 2) a, 2) = frac(2^k \( a + 4 a \), 2) = 5 times 2^(k - 1) a $

$ m_g = sqrt(2^k a times 2^(k + 2) a) = 2^(k + 1) a $

Obviously, geometric mean is the natural definition of "middle" in a raw stream of S1 frequencies, so it makes a lot of sense to define middle as the geometric mean.

Good to mention that another bug also happens when we try to define middle frequencies with arithmetic means. Although S2 resides in the middle of two S1s, S1s do not reside in the middle of S2s! $frac(112.5 + 225, 2) eq.not 150$. This does not happen when we use geometric means: $sqrt(106.07 times 212.13) tilde.eq 150$.

Fortunately, we have been able to find a way to halve frequency ranges and create new same-feeling sounds out of them! But are 2 sounds enough for making a song? Well, we don't have to stop here. We can still find the middle of a S1 and a S2 and define a new S3 sound. The middle of the gap between an S2 and the next S1 can also define a new S4 sound. We can build infinitely many sounds just by halving the frequency gaps!

#plate("pallete.svg", 83%)[Musical notes are the colors of music!]

Enough explanation. Given that you now know how same-feeling sounds are derived, let's talk about a very popular way of choosing frequencies for the music we hear every day. Just like how we defined a base frequency S1 for deriving new sounds, let's pick a base frequency for a note named *A* (By convention, 440Hz for A4). Now, instead of halving the gap over and over, let's split the gap between two consecutive #strong[A];s into 12 equal steps and name the 11 other sounds `A# B C C# D D# E F F# G G#`.

How can you take 12 sounds out of a base frequency? Remember what we meant by "equal"? New sounds can be derived by multiplying the previous sound by $r = root(12, 2) tilde.eq 1.05946$. Starting from A, if you do this 12 times, you get back to the next same-feeling A sound again, because $r^12 = 2$.

```
A = 440Hz
A# = 440 * r    ~ 466.16
B  = 440 * r^2  ~ 493.88
C  = 440 * r^3  ~ 523.25
C# = 440 * r^4  ~ 554.37
D  = 440 * r^5  ~ 587.33
D# = 440 * r^6  ~ 622.25
E  = 440 * r^7  ~ 659.26
F  = 440 * r^8  ~ 698.46
F# = 440 * r^9  ~ 739.99
G  = 440 * r^10 ~ 783.99
G# = 440 * r^11 ~ 830.61
A  = 440 * r^12 = 880
```

Just like painters, we now have a sound palette!

== Let your computer sing! <let-your-computer-sing>

Now that we have our palette of sounds ready, we may start playing simple pieces of melodies! A simple melody consists of musical notes that come, stay for some time and then fade away. There can also be times when no musical note is being played, silence itself is an ingredient of music.

Defining the frequencies of musical notes as a list of constants may come in handy in the next sections:

```python
SILENCE = 0
A = 440           # La
A_SHARP = 466.16
B = 493.88        # Si
C = 523.25        # Do
C_SHARP = 554.37
D = 587.33        # Re
D_SHARP = 622.25
E = 659.26        # Mi
F = 698.46        # Fa
F_SHARP = 739.99
G = 783.99        # Sol
G_SHARP = 830.61
```

We can have a chain of `if`s in order to play different notes at different times. Here is an example that goes through the musical notes in a C major scale (We'll have a quick look into the theory of music and scales soon):

```python
# Play Do, Re, Mi, Fa, Sol, La, Si!
def f(t):
    if t < 0.2:
        f = C
    elif t < 0.4:
        f = D
    elif t < 0.6:
        f = E
    elif t < 0.8:
        f = F
    elif t < 1.:
        f = G
    elif t < 1.2:
        f = A * 2
    elif t < 1.4:
        f = B * 2
    else:
        f = SILENCE
    return math.sin(t * 2 * math.pi * f)
```

Notice that we define `SILENCE` as a sine wave with frequency 0. And since our list of constants starts with A4, the `C` in it is already C5. To continue going up after G5 we need A5 and B5, thus the multiplications by 2.

Instead of defining a melody as a long list of `if`s, we may have a list of notes and calculate the index of the note that should be played in any given time by doing a division:

```python
SONG = [C, D, E, F, G, A * 2, B * 2]

def f(t):
    note_index = int(t / 0.5) % len(SONG)
    f = SONG[note_index]
    return math.sin(t * 2 * math.pi * f) if f else 0
```

We are now ready to synthesize our first melody: let's go ahead and play Twinkle Twinkle Little Star:

```python
TWINKLE = [C, C, G, G, A * 2, A * 2, G, SILENCE, F, F, E, E, D, D, C]
SONG = TWINKLE
length = len(SONG) * 0.5
```

(Note: the reason we are multiplying `A` by two is that we want the version of `A` with higher pitch (Or the `A` note on the next *_octave_*), remember the same feeling sounds? We discussed that if you multiply a note by a power of two, you will get the same sound, but in a higher pitch, so effectively, `A * 2` is still `A`!)

Ok, there is a small problem here, the subsequent notes which have same frequency are connecting together. `[C, C]` doesn't sound like two independent `C`s, but it sounds like a long-lasting `C`. Here is a quick solution:

```python
DURATION = 0.5  # Seconds
WIDTH = 0.8  # 80% of the note is filled with sound, the rest is silence
length = len(SONG) * DURATION

def f(t):
    i = int(t / DURATION)
    local_time = t - i * DURATION

    if local_time >= DURATION * WIDTH:
        return SILENCE

    freq = SONG[i % len(SONG)]
    return math.sin(local_time * 2 * math.pi * freq)

play_song = f  # Let's keep this one for later!
```

Here we are silencing the last 20% of each note. This makes it possible for us to distinguish between the notes! Try different `WIDTH`s to see the difference. Now double `length`. Did you notice why we calculated `local_time` *_before_* taking the remainder of the division by `len(SONG)`?

== Yins and Yangs <yins-and-yangs>

Years ago when I was a high-school student, once our chemistry teacher wanted to give us an oral quiz. He randomly chose a student, brought him to the blackboard and asked him an unusual question. Why does a proton have a positive electrical charge, while an electron has a negative electrical charge? Why isn't it the other way round?

The question has a fairly simple answer, negativity and positivity are merely names assigned to these primitive particles, so that we can analyze their behaviors. The question is like asking why humans with male reproductive systems are called men, while humans with female reproductive systems are called women?

Genders and electrical charges are not the only dualities in our universe. In fact, we have infinitely many concepts in our universe that have duals. Good and bad, happiness and sadness, light and dark, love and hate, forward and backward, angel and devil, heaven and hell, or even zeros and ones in our computers, they are all examples of dualities.

In many of these duals, one thing refers to the presence of something while the other thing refers to the absence of that thing. In the context of zeros and ones, we can say one refers to the existence of some quantity while zero defines the absence of it.

Duals are interestingly two sides of a single coin. A single side cannot exist alone: it can only have a meaning when the other side also exists. Would happiness mean anything if there wasn't any sadness? Would we even bother calling a number *_positive_* if there weren't any negative numbers? (If we didn't have negative numbers, our algebra would become bogus!)

You can see that many of these interesting phenomena emerge when we try to pull "numbness" from two sides and break it into two *_meaningful pieces_*.

Some of these halvings are conceptual, meaning that they are not things that emerged in our universe like protons and electrons, or women and men. An example is negative and positive numbers, or real and imaginary numbers. We can somehow argue that negative and positive numbers are things that exist even if our universe does not exist.

And some of them look like reflections of these conceptual Yins and Yangs. When I think about how a living creature can simply split into two to reproduce, and how in our case you need two people to make a third one, it's almost as if evolution decided to mimic duality, maybe because duality is good!

You might wonder why I'm saying all this. Well, I thought thinking about duals could be a good starting point for understanding why melodies have feelings in themselves. Why do some of them bring joy, while the others bring sadness?

== Recipes of feelings! <recipes-of-feelings>

Play these two frequency combos with your synthesizer, and think about how you feel about them. If you were supposed to attribute the happy/sad feelings to these sounds, how would you do it?

The first one is a sound composed of three frequencies `A`, `C_SHARP`, and `E`, known as an A-major triad:

```python
def f(t):
    a = math.sin(t * 2 * math.pi * A) * 0.33
    c_sharp = math.sin(t * 2 * math.pi * C_SHARP) * 0.33
    e = math.sin(t * 2 * math.pi * E) * 0.33
    return a + c_sharp + e
```

The second one is a sound composed of three frequencies `A`, `C`, and `E`, known as an A-minor triad:

```python
def f(t):
    a = math.sin(t * 2 * math.pi * A) * 0.33
    c = math.sin(t * 2 * math.pi * C) * 0.33
    e = math.sin(t * 2 * math.pi * E) * 0.33
    return a + c + e
```

Perhaps you will perceive joy when listening to the A-major sound, while feeling confusion and sadness when listening to the A-minor sound. What I find interesting is that we only changed a single number in our code, from 554.37 to 523.25! There is also a cultural side to this. Although music has somehow become an international language among humans, don't expect everybody in the world to associate the same feelings with these two sounds.

Sequences may have minor/major feelings too. Go back to the `f` function that plays `SONG` with a little bit of silence after each note. Play these two sequences of notes and think about how you feel about them:

```python
A_MAJOR = [A, B, C_SHARP, D, E, F_SHARP, G_SHARP]
A_MINOR = [A, B, C, D, E, F, G]
f = play_song
SONG = A_MAJOR + [A * 2, SILENCE] + A_MINOR + [A * 2]
length = len(SONG) * DURATION
```

Just like the frequency combos, it's very probable that you'll find the `A_MAJOR` sequence happy and confident, while the `A_MINOR` one has a bit of confusion and probably sadness.

If you are already excited about the way a simple note sequence might feel, you might want to try these two:

```python
A_MINOR_HARMONIC = [A, B, C, D, E, F, G_SHARP]
A_MINOR_MELODIC = [A, B, C, D, E, F_SHARP, G_SHARP]
SONG = A_MINOR_HARMONIC + [A * 2, SILENCE] + A_MINOR_MELODIC + [A * 2]
length = len(SONG) * DURATION
```

The feelings of both of them are very similar to the `A_MINOR` sequence, but they have even more confusion, one might even say that these sequences have some kind of "magical" feelings.

You can keep going and expanding the sequences by appending the same notes that are in the next octaves. It's easier to catch the feelings of the sequences this way:

```python
def next_octave(m):
    return [n * 2 for n in m]


SONG = A_MINOR_MELODIC.copy()
SONG += next_octave(A_MINOR_MELODIC)
SONG += next_octave(next_octave(A_MINOR_MELODIC))
length = len(SONG) * DURATION
```

Now, think of these notes not as sequences, but as ingredients which you can use for making melodies. Choose a sequence and cook a melody by picking notes only from that sequence. You will have a melody which can have a happy, sad, confusing or even a more complicated feeling! These sequences, or note-ingredients, are what musicians call *_musical scales_*. We just explored A-major and A-minor scales.

Now tell me, what is the musical scale of the Twinkle Twinkle Little Star melody we synthesized earlier? Wrong! Although the musical notes that are used in this song are the notes of the A-minor scale, it has a happy feeling, it has a "major" feeling! So what has happened?

To understand what is happening, let's first play the expanded version of the A-minor scale again, but this time, we'll cut the first two notes and stop after two octaves:

```python
A_MINOR = [A, B, C, D, E, F, G]
SONG = A_MINOR.copy()
SONG += next_octave(A_MINOR)
SONG += next_octave(next_octave(A_MINOR))
SONG = SONG[2:17]
length = len(SONG) * DURATION
```

Weird, it seems like the location from which we start and end our sequence has a strong effect on the way the melody feels!

We started with a C and kept going up until we reached another C. Does it sound like we have reached home? Musicians call this home note the *_tonic_*. It's not necessarily the first note of a melody. In Twinkle Twinkle Little Star, all the notes we used belong to A-minor, but our home is C. It's C-major!

```python
C_MAJOR = [C, D, E, F, G, A * 2, B * 2]
```

What is the pattern that makes `A_MAJOR` and `C_MAJOR` have similar feelings, although using different notes? The truth lies in the ratio by which the frequency is increasing!

```python
def ratios(song):
    res = []
    curr = song[0]
    for i in range(1, len(song)):
        res.append(song[i] / curr)
        curr = song[i]
    return res

A_MAJOR = [A, B, C_SHARP, D, E, F_SHARP, G_SHARP]
C_MAJOR = [C, D, E, F, G, A * 2, B * 2]

for scale in [A_MAJOR, C_MAJOR]:
    print([round(r, 3) for r in ratios(scale)], file=sys.stderr)
```

The resulting lists are equal (We rounded them since our frequencies were rounded too). This means that the particular note we start with isn't what makes a scale major, it's the way the frequencies are increasing! By the way, why did I print the numbers to `stderr`? Remember who is listening to our `stdout`?!

We can have functions that can make minor/major scales for us:

```python
HALF_STEP = math.pow(2, 1 / 12)
WHOLE_STEP = HALF_STEP * HALF_STEP

def apply_scale(starting_note, scale):
    result = [starting_note]
    for step in scale:
        result.append(result[-1] * step)
    return result


def minor(starting_note):
    return apply_scale(
        starting_note,
        [WHOLE_STEP, HALF_STEP, WHOLE_STEP,
         WHOLE_STEP, HALF_STEP, WHOLE_STEP]
    )


def major(starting_note):
    return apply_scale(
        starting_note,
        [WHOLE_STEP, WHOLE_STEP, HALF_STEP,
         WHOLE_STEP, WHOLE_STEP, WHOLE_STEP]
    )
```

Now you can make musical scales on the fly!

== Chords <chords>

Our ears are wonderful. They can distinguish between different frequencies and notes, even when they are mixed up with each other. It might be worth noting that this isn't always true for our eyes. Our eyes can mistake a mixture of red and green lights for a single yellow light! (Yes, they are different, and this unfortunate fact isn't that bad: it has made it much easier for us to build color displays! More on this in the next chapter)

So if the ears are able to make sense of "frequency mixtures", why not try to bake new sounds by mixing different frequencies with each other? It'll be like mixing different colors with each other and making new colors!

In the world of music, these mixtures are often referred to as "chords". Musicians have found ways to make up chords that feel nice and good. Let's explore a few of them. I would like to start with _triads_ (We already explored the A-major and A-minor triads if you remember): these are chords that are made of 3 different notes. Just like how we categorize musical scales as majors and minors, some triad chords are also categorized in this way too.

Given a starting note, here are some of the triads you can make:

```python
def major_triad(root):
    return [root, root * (HALF_STEP ** 4), root * (HALF_STEP ** 7)]

def minor_triad(root):
    return [root, root * (HALF_STEP ** 3), root * (HALF_STEP ** 7)]

def diminished_triad(root):
    return [root, root * (HALF_STEP ** 3), root * (HALF_STEP ** 6)]

def augmented_triad(root):
    return [root, root * (HALF_STEP ** 4), root * (HALF_STEP ** 8)]
```

Besides the minor and major triads, we have two new patterns here too: diminished and augmented triads somehow sound mysterious, disturbing and some people say melancholic!

Now, you may want to use chords in your music to go beyond building pure melodies. Not all chords are going to "fit" the musical scale you are using in your music! Here is how you can make triads out of the notes of your scale: start with a root note in the scale, count it as the first one, and also pick the third and fifth notes. E.g. in the scale of A-major, here are the triads you can use:

- *A* B *C\#* D *E* F\# G\#
- A *B* C\# *D* E *F\#* G\#
- A B *C\#* D *E* F\# *G\#*
- A B C\# *D* E *F\#* G\# *A*
- A B C\# D *E* F\# *G\#* A *B*
- A B C\# D E *F\#* G\# *A* B *C\#*
- A B C\# D E F\# *G\#* A *B* C\# *D*

Let's automate this and write a function that can generate the triad chords of a given scale for us on the fly:

```python
def triads(scale):
    # The scale is repeated twice to avoid overflows!
    notes = scale + next_octave(scale)
    res = []
    for i in range(7):
        res.append([notes[i], notes[i+2], notes[i+4]])
    return res
```

Sometimes we already have a note in a given scale, and we just want to extract the corresponding triad of it:

```python
def triad_of(note, scale):
    i = scale.index(note)
    return triads(scale)[i]
```

Now let's substitute the notes in Twinkle Twinkle Little Star with their corresponding triads, and play the triad notes simultaneously on every note. We'll define a new function `combo` to make it easier for us to play a note-combination given a list of frequencies:

```python
def combo(t, freqs):
    return sum([
        math.sin(t * 2 * math.pi * f) for f in freqs
    ]) / len(freqs)

SONG = TWINKLE
length = len(SONG) * DURATION

def f(t):
    i = int(t / DURATION)
    local_time = t - i * DURATION
    note = SONG[i % len(SONG)]
    if note == SILENCE or local_time >= WIDTH * DURATION:
        return SILENCE
    return combo(local_time, triad_of(note, C_MAJOR))
```

See how much richer our output has got!

Our toolset is almost enough for generating random pieces that feel somewhat good to our ears. Given we now have some knowledge on musical scales and feelings, we may even inject our desired feelings to these pieces.

Our brief journey in theory of music has now ended. In the next sections, we are mostly going to study more on the waves themselves.

== Storing melodies <storing-melodies>

It's a shame to limit your synthesizer to the Twinkle Twinkle Little Star melody. You perhaps are more interested in synthesizing the sound of your favorite music, so perhaps you want your synth to be able to read some sort of a standardized format for storing melodies. This way, you'll be able to play a lot of other melodies which people have made and published over the internet for you! There actually is a very commonly used format for exactly that purpose named Standard MIDI File. MIDI (Or Musical Instrument Digital Interface) lets musical instruments communicate with each other. Imagine a piano telling your computer "Someone just pressed the A key!" and a bit later "He released it!". Now put these messages along with their timings in a file and you can play the music again. You might challenge yourself to write a MIDI file parser and interpreter for your synth, but one might need to read an enormous document before he can implement it, so I decided to start with something simpler:

There is a simple format for storing ringtones on old mobile phones like Nokia's, named RTTTL (Ring Tone Text Transfer Language). We are going to implement an RTTTL parser since it's a relatively simple format. An RTTTL version of the Star Wars theme looks something like this:

```
StarWars:d=4,o=5,b=45:32p,32f#,32f#,32f#,8b.,8f#.6,
32e6,32d#6,32c#6,8b.6,16f#.6,32e6,32d#6,32c#6,8b.6,
16f#.6,32e6,32d#6,32e6,8c#.6,32f#,32f#,32f#,8b.,8f#.6,
32e6,32d#6,32c#6,8b.6,16f#.6,32e6,32d#6,32c#6,8b.6,
16f#.6,32e6,32d#6,32e6,8c#6
```

An RTTTL file is composed of 3 sections, separated by `:`. Here is the description of each section:

+ First comes the name of the song, e.g: `StarWars`
+ Then comes a comma (`,`) separated list of parameters: `d=4,o=5,b=45`
  - `d` is the default duration of each note (4 means a quarter note)
  - `o` is the octave which we are in
  - `b` is the beats per minute.
+ And at last we have another comma separated list of notes, e.g. `32p,32f#,32f#,32f#,8b.,8f#.6`
  - For each note, we first have its duration as a fraction of a whole note (32 means 1/32). If there isn't any, then the default one is used.
  - Then comes the note (`p` means pause)
  - If there is a `.` after the note, it means you should multiply the duration with `1.5`
  - And then comes the octave (Otherwise, the default octave is used)

If you are playing 60 beats per minute, how many seconds does a single beat take? One second! We'll consider each beat to be a quarter note. So a whole note will take 4 seconds and an eighth note half a second. Here is a function that accepts an RTTTL script and returns a list of frequencies and durations in seconds:

```python
import re


def parse_rtttl(rtttl: str):
    NOTES = {
        "p": 0,
        "a": A * 2,
        "a#": A_SHARP * 2,
        "b": B * 2,
        "c": C,
        "c#": C_SHARP,
        "d": D,
        "d#": D_SHARP,
        "e": E,
        "f": F,
        "f#": F_SHARP,
        "g": G,
        "g#": G_SHARP,
    }
    title, settings, body = rtttl.lower().split(":")
    params = {"d": 4, "o": 6, "b": 63}
    for pair in settings.split(","):
        if pair.strip():
            key, value = pair.split("=")
            params[key.strip()] = int(value)
    whole_note = 4 * 60 / params["b"]
    res = []
    for note in body.split(","):
        match = re.fullmatch(
            r"(\d*)([a-g]#?|p)(\.?)(\d?)(\.?)", note.strip()
        )
        if not match:
            raise ValueError(note)
        divisor, name, dot, octave, last_dot = match.groups()
        octave = int(octave or params["o"])
        freq = NOTES[name] * 2 ** (octave - 5)
        dur = whole_note / int(divisor or params["d"])
        if dot or last_dot:
            dur *= 1.5
        res.append((freq, dur))
    return res
```

Notice how I multiplied `A`, `A_SHARP` and `B` by 2? All of the notes in our dictionary are now in octave 5. Let's play the result. Instead of dividing `t` by a fixed duration, we'll go through the list and subtract the duration of each note from `t` until we find the note we should be playing:

```python
notes = parse_rtttl("Test:d=4,o=5,b=120:c,e,g,p,8g,8a,2c6")
length = sum(dur for freq, dur in notes)

def f(t):
    for freq, dur in notes:
        if t < dur:
            if t >= dur * WIDTH:
                return 0
            return math.sin(2 * math.pi * freq * t)
        t -= dur
    return 0
```

Try substituting the ringtone above for the whole string starting with `Test` (Use triple quotes for a string that occupies more than one line).

Here are some other RTTTL melodies you might want to try!

```
GoodBad:d=4,o=5,b=56:32p,32a#,32d#6,32a#,32d#6,8a#.,16f#.,16g#.,d#,
32a#,32d#6,32a#,32d#6,8a#.,16f#.,16g#.,c#6,32a#,32d#6,32a#,32d#6,
8a#.,16f#.,32f.,32d#.,c#,32a#,32d#6,32a#,32d#6,8a#.,16g#.,d#

Gadget:d=16,o=5,b=50:32d#,32f,32f#,32g#,a#,f#,a,f,g#,f#,
32d#,32f,32f#,32g#,a#,d#6,4d6,32d#,32f,32f#,32g#,a#,f#,a,f,g#,f#,8d#
```

== More than Sines! <more-than-sines>

After playing some melodies by generating different frequencies in a sequence, you might nag that the notes are very pure, emotionless, and not at all close to what we hear when we press a key on a piano, and you are right. We are generating pure sine waves for each note. If you analyze the sound coming out of a musical instrument, you will notice that not only does it contain frequencies other than the main frequency, but also the strengths of those frequencies change over time.

It's not easy to generate a piano sound using pure sine frequencies, but there are other ways we can oscillate a loudspeaker, letting us get more creative and generate sounds that are more interesting and weird.

As an example, imagine jumping between -1 and +1 instead of smoothly going up and down like a sine wave. This will make a square wave that feels very different. Square waves have a vintage feeling. You might remember hearing them in old video games. Now imagine you are the guy designing the sound hardware of a game console. Which one would you rather implement using our stupidly simple counter from the previous chapter? A sine function, or simply connecting one of the output pins of the counter to the input of an amplifier?!

== Sounds as gates <sounds-as-gates>

Engineering is all about making new things, by gluing already existing things together. When synthesizing a sound, the "things" that are being glued together are math functions that produce samples given time. Let's call these functions *_samplers_*.

So far, we have been putting all of the sound sampling logic inside a single `f` function. In case `f` was simply generating a sine wave, any change on the frequency of the wave would need direct changes in the definition of the `f` function. A nicer, more engineer-friendly (!) approach would be to define some *_primitive samplers_* and provide toolings for combining them together and making new samplers (Like chapter 1, where we defined transistors as primitive elements and started building logic gates and more complex circuits on top of them). In case of producing sound samples, periodic functions like sine-wave generators are basic enough to be considered *_primitive_*. Since these functions are kind of oscillating your speaker, we call them *_oscillators_*!

Unfortunately there isn't a single sine-wave oscillator since sine-wave oscillators with different frequencies are different and thus sound different. Creating a new function for each of the frequencies is neither practical nor smart, so, thanks to Python we are able to define a function that is able to get a frequency as an input and return a sampler function as its output!

As an example, here is a sampler-creator function that accepts a frequency as its input and returns a sine-wave sampler as its output:

```python
import math

def Sine(freq):
    def out(t):
        return math.sin(2 * math.pi * freq * t)
    return out
```

#plate("sinewave.svg", 74%)[Sine wave with frequency 3.0]

Now, `f` can be defined by the output of an oscillator like `Sine`:

```python
length = 3
f = Sine(440.0)
```

See how much better it looks? Here are some other ways you can oscillate a speaker. Try hearing them all!

*_Square_*

```python
import math

def Square(freq):
    def out(t):
        if math.floor(2 * freq * t) % 2 == 0:
            return 1
        else:
            return -1
    return out
```

#plate("squarewave.svg", 74%)[Square wave with frequency 3.0]

*_Sawtooth_*

```python
def Sawtooth(freq):
    def out(t):
        return 2*(t*freq - math.floor(1/2 + t*freq))
    return out
```

#plate("sawtoothwave.svg", 74%)[Sawtooth wave with frequency 3.0]

*_Triangle_*

```python
def Triangle(freq):
    def out(t):
        return 2*abs(t*freq - math.floor(1/2 + t*freq))
    return out
```

#plate("triangularwave.svg", 74%)[Triangular wave with frequency 3.0]

Notice that our `Triangle` goes from 0 to 1 instead of −1 to 1. How can you fix that? Multiply the result by 2 and subtract 1!

=== The gates <the-gates>

In our model of a synthesizer, we assumed that there is a set of *_primitive_* samplers, which we can pick as a starting point for building more complicated samplers, thus now we kind of need sampler generators which will accept other samplers as their input. Let's start with a simple example: imagine we want to synthesize a sine wave which has a lower volume compared to the original `Sine` sampler. We can either create a completely new sampler like `LowVolumeSine`, or create a general-purpose sampler named `Gain`, which will accept a sampler as input and return a new one in which the samples are scaled by some constant:

```python
def Gain(inp, s):
    def out(t):
        return inp(t) * s
    return out
```

Now, if we want to hear `Sine(440.0)` with 50% of its original amplitude, we would only need to pass it to the `Gain` sampler like this:

```python
f = Gain(Sine(440.0), 0.5)
```

Another interesting example would be to get a sampler and apply a coefficient to its input:

```python
def Speed(inp, s):
    def out(t):
        return inp(t * s)
    return out
```

The following sampler will sound like an 880Hz sound wave, because we are going through the original wave twice as fast!

```python
f = Speed(Sine(440.0), 2)
```

When composing a melody, we had to make the notes stay only for a limited time. Such behavior can be described with a sampler! The mask sampler will get an input sampler, and only allow the first `dur` seconds to pass!

```python
def Mask(inp, dur):
    def out(t):
        if 0 <= t < dur:
            return inp(t)
        else:
            return 0
    return out
```

You can also shift a sampler in time:

```python
def Delay(inp, delay):
    def out(t):
        if t < delay:
            return 0
        return inp(t - delay)
    return out
```

The `Delay` and `Mask` samplers together can allow you to play a specific sampler, for a limited time, starting at a specific time. The given sampler will start playing a 440Hz sine wave at 5.0s and end at 6.0s. Don't give up on it after 4 seconds!

```python
length = 6
f = Delay(Mask(Sine(440.0), 1), 5)
```

Just like the multi-input logical gates we explored in the first chapter, you may also compose a new sampler by combining more than a single sampler. This is where the magic slowly starts to show itself!

```python
def Compose(samplers):
    def f(t):
        v = sum([sampler(t) for sampler in samplers])
        return v
    return f
```

These three alone are enough for composing melodies:

```python
f = Compose([
    Delay(Mask(Sine(440), 1), 0),
    Delay(Mask(Sine(440), 1), 1.5),
    Delay(Mask(Sine(440), 1), 3),
    Delay(Mask(Sine(440), 1), 4.5),
])
```

This way of describing a sound is definitely less-efficient (Performance wise) than directly implementing the wave-generator as a plain Python function, but look how manageable and beautiful the code has got. (Perhaps we can achieve the same speed if we write some kind of compiler that is able to translate the modular definition into plain code).

*ADSR*

Hearing all these compositions of different oscillators, you may still notice that the sounds are far from being pleasant to your ears, and one of the main reasons is that the intensity of those sounds is constant in time, while in real-world, a note gets loud with a delay, and will smoothly lose its intensity as time passes. One way we can bring such effect in our simulation is to actually manipulate the volume of our oscillator through time.

One of those methods, known as ADSR (Attack, Decay, Sustain, Release), assumes that a musical note starts with a volume of 0, quickly reaches its peak volume and then quickly gets down to a relatively quieter volume, stays there for a while and then starts decreasing its volume until it reaches zero.

These timings might be different for different instruments, and the volume doesn't necessarily change linearly. For the sake of simplicity, we will assume the changes all happen in a linear fashion. Here is a graph:

#plate("adsr.svg", 82%)[Attack takes 0.1s and decay takes 0.3s. We stay at half the original amplitude for 0.5s and release the note in 0.1s.]

Fortunately, applying an ADSR effect is as simple as multiplying the ADSR function by the oscillator function! Notice that sustain is a *_level_*. How long do we stay there? Well, how long are you planning to keep your finger on the piano key?! We'll pass that extra piece of information as `s_dur`.

```python
def Adsr(sampler, a_dur, d_dur, s_dur, r_dur, a_level, s_level):
    def f(t):
        if t < 0:
            coeff = 0
        elif t < a_dur:
            coeff = (t / a_dur) * a_level
        elif t < a_dur + d_dur:
            coeff = a_level - ((t - a_dur) / d_dur) * (a_level - s_level)
        elif t < a_dur + d_dur + s_dur:
            coeff = s_level
        elif t < a_dur + d_dur + s_dur + r_dur:
            elapsed = t - a_dur - d_dur - s_dur
            coeff = s_level * (1 - elapsed / r_dur)
        else:
            coeff = 0
        return sampler(t) * coeff
    return f


length = 1
f = Adsr(Sine(440), 0.1, 0.3, 0.5, 0.1, 1.0, 0.5)
```

== Music Macro Language <music-macro-language>

Music Macro Language (MML) is a very old music description language for storing melodies on computers. I chose to introduce and implement this format since it's fairly simple to implement and there is plenty of music available in this format which you can test your synthesizer with. And unlike RTTTL, we can have multiple lines of melodies which are played in parallel. There are several versions of this language. Here is a brief spec of the one we'll implement:

An MML program consists of commands.

- `cdefgab` the notes. You may get the sharp/flat versions of them by appending `#`/`-` respectively. You may also specify the duration as a fraction of the whole note. E.g `a2` is a half-note and `b#8` is an eighth note. If a duration is not specified, a default duration is used. If a `.` appears after the note duration, the duration should be multiplied by 1.5.
- `r`/`p` rest/pause! Just like the regular notes it may have a duration as a fraction. E.g `p4` pauses as long as a quarter note.
- `o` followed by a number, selects the octave.
- `>`, `<` used for going to the next/previous octave.
- `l` sets the default duration for note, as a fraction of the whole note. E.g `l8` sets the default duration to 1/8 of a whole note.
- `v` followed by a number from 0 to 15, sets the volume of the instrument.
- `t` followed by a number, sets the tempo in beats per minute.

In our version we'll use `&` to separate lines of melodies which should be played at the same time.

Now we would like to write our MML synthesizer as a sampler, just like all the samplers we defined in the previous sections. The `ComposeMML` sampler accepts an MML text and an instrument as its inputs, and produces a sampler as its output. The instrument is simply a function that returns a sampler given a pitch and a duration.

```python
import re

def simple_instrument(pitch, dur):
    return Adsr(Sine(pitch), dur * 0.1, dur * 0.3,
                dur * 0.5, dur * 0.1, 1.0, 0.5)

def melody(line, instrument):
    steps = dict(c=0, d=2, e=4, f=5, g=7, a=9, b=11)
    octave, divisor, volume, tempo = 4, 4, 15, 120
    start = 0
    samplers = []
    line = "".join(line.lower().split())
    while line:
        cmd = line[0]
        line = line[1:]
        if cmd in "<>":
            octave += 1 if cmd == ">" else -1
            continue
        if cmd in "olvt":
            number = re.match(r"\d+", line)
            if not number:
                raise ValueError(cmd)
            value = int(number.group())
            line = line[number.end():]
            if cmd == "o":
                octave = value
            elif cmd == "l":
                divisor = value
            elif cmd == "v":
                volume = value
            elif cmd == "t":
                tempo = value
            continue

        match = re.match(r"([#-]?)(\d*)(\.?)", line)
        sign, size, dot = match.groups()
        line = line[match.end():]
        dur = 4 * 60 / tempo / int(size or divisor)
        if dot:
            dur *= 1.5
        if cmd not in "rp":
            step = steps[cmd] + {"": 0, "#": 1, "-": -1}[sign]
            pitch = 440 * 2 ** (octave - 4 + (step - 9) / 12)
            note = Gain(instrument(pitch, dur), volume / 15)
            samplers.append(Delay(Mask(note, dur), start))
        start += dur
    return Compose(samplers)
```

Look what happens when we encounter a rest. Absolutely nothing! We just increment `start` without adding anything to the list. And if we want to start another melody from the beginning of time, all we need to do is to call `melody` again!

```python
def ComposeMML(mml, instrument):
    lines = mml.split("&")
    parts = [melody(line, instrument) for line in lines]
    return Gain(Compose(parts), 1 / len(parts))


length = 4
f = ComposeMML("t120 o5 l4 c c g g a a g2 & "
               "t120 o3 l2 v9 c e f c", simple_instrument)
```

Try removing the `&` and the second string. Familiar? Yes, it's the same Twinkle Twinkle Little Star again! Now replace `Sine` with `Square` inside `simple_instrument`. Did you notice that in order to change the instrument playing our song, we didn't even have to look at the MML code of the song?

== Frequency Modulation <frequency-modulation>

One of the interesting sounds you can try to generate is the sound of a siren. A siren can generate a loud sound, with alternating frequency. Let's alternate the frequency itself in a sine pattern. Assuming the sound's frequency alternates between $f_1$ and $f_2$, we can calculate the frequency at any given time as follows:

$ f \( t \) = f_1 + \( f_2 - f_1 \) frac(sin \( t \) + 1, 2) $

We already know altering the amplitude of a sound is as simple as applying a coefficient to its sampler function. If you multiply an oscillator by another slowly alternating function, its volume will alternate. Knowing that we can generate a sine wave with frequency $f$ with $sin \( 2 pi f t \)$, you may conclude that the sound of a siren can be modeled by substituting $f$ with the alternating $f \( t \)$ formula:

```python
def siren(t):
    f1, f2 = 440, 880
    return f1 + (f2 - f1) * (math.sin(t) + 1) / 2

length = 8

def f(t):
    return math.sin(2 * math.pi * t * siren(t))
```

Try to generate and play this sound. It will sound weird, not at all like a siren. But why?

If you want to understand why this weird sound happens, try plotting the formula we came up with. In fact let's plot only the `t * siren(t)` part. How many times has our sine wave gone through a complete cycle since the beginning of time?

#plate("fm.svg", 82%)[Number of cycles. The dashed line is what we get by multiplying the time by the current frequency. Notice how it even goes backwards!]

It looks strange, right? Just multiplying the frequency function by $2 pi t$ doesn't really work---and that actually makes sense. If the frequency (f) is constant, everything is fine. The input to the sine function just keeps increasing, so you get a normal wave.

But if the frequency changes over time, things break. Imagine I drive my car for an hour at 60km/h and right at the end of the hour I stop the car. How far have I gone? Well, according to our formula, since the current speed of the car is 0, I haven't moved a single centimeter!

There is nothing wrong with feeding decreasing numbers to a sine function. The problem is, by changing the frequency now, we are also changing the number of cycles we think we have done *_in the past_*. If you know a little bit of calculus, the speed at which $t f \( t \)$ changes is $f \( t \) + t f' \( t \)$. Where the hell did we ask for that second term?!

What we're trying to get is just a sine wave that smoothly shifts between high and low pitch---like a siren.

The correct way to do this is to keep track of the distance we have already driven, and only add the distance we drive in the next little piece of time. This is called *_integration_*:

$ x \( t \) = sin (2 pi integral_0^t f \( u \) thin d u) $

For example:

- If $f \( t \) = 440$, after $t$ seconds we have gone through $440 t$ cycles. We got our old `Sine(440)` back!
- If $f \( t \) = f_(upright("base")) + f_(upright("alt")) cos \( t \)$, the number of cycles is $f_(upright("base")) t + f_(upright("alt")) sin \( t \)$.

But we are programmers, we don't have to learn how to integrate every possible function somebody might give us. How long do we have to drive our car before we take the next sample? $1 \/ 44100$ of a second! Let's assume that during this tiny period of time, the speed doesn't change:

```python
def FM(frequency, seconds):
    cycles = 0
    samples = []
    for n in range(round(sample_rate * seconds)):
        samples.append(math.sin(2 * math.pi * cycles))
        cycles += frequency(n / sample_rate) / sample_rate

    def out(t):
        i = round(t * sample_rate)
        if 0 <= i < len(samples):
            return samples[i]
        return 0
    return out

f = FM(siren, length)
```

Why did I bother storing all the samples in a list? Imagine I ask you for the sample at the 5th second, then at the 2nd second and then at the 5th second again. If we simply incremented `cycles` every time somebody called our sampler, we would give him three completely bogus answers!

What we just did, using one signal to change the frequency of another one, is known as *_Frequency Modulation_*. Now you know what the FM on your radio stands for!

== Reverb, sound tracing and … <reverb-sound-tracing-and>

Have you ever heard the echo of your voice in the mountains? Or in an echo chamber, like a church? Not only can you hear yourself back, but also the reflected sound has a very fuzzy, dreamy, spiritual and psychedelic effect, making it a perfect ingredient for musicians to add to their music. The effect of all those reflections mixing up with each other is also known as reverberation, and is pretty common in many styles of music we hear nowadays. The fact is, the musicians don't have to record their music in echo chambers, thanks to the advancements of electronics and signal processing algorithms. We can trap the sound inside an electrical wire, or even a computer simulated chamber, and allow it to chaotically reverberate.

Reverberation is perhaps the most complicated and exciting part of building an audio synthesizer, and here we are going to implement a very simple version of it!

Imagine you are standing 17 meters away from a wall and clap your hands. There are at least two ways the sound of the clap can reach your ears. It can come directly from your hands, or it can travel all the way to the wall and come back to you. Sound travels about 343 meters per second in air at 20 degrees Celsius. So how long after the first clap will you hear the second one? $34 \/ 343$ seconds, almost a tenth of a second!

Now, in order to simulate the wall, do I have to know how you clapped your hands? No! Whatever the hell you do with your hands, I'll just give you back a weaker version of it, with a delay! Haven't we already built both of these components?

```python
def Reverb(inp, walls):
    sounds = [inp]
    total = 1
    for distance in walls:
        delay = 2 * distance / 343
        gain = 1 / (1 + distance)
        sounds.append(Delay(Gain(inp, gain), delay))
        total += gain
    return Gain(Compose(sounds), 1 / total)


clap = simple_instrument(440, 0.05)
f = Reverb(clap, [2, 3, 5, 7, 11, 17])
length = 1
```

Ok, a very short musical note doesn't sound like clapping your hands, but try comparing it with and without the walls. `gain` is just a number I made up to make distant walls sound quieter. We assumed that our hands and ears are at the same point, and only traced the paths in which the sound hits a single wall and comes back. What about the sound that hits the first wall, then the second one, and *_then_* comes back? How many paths are we missing if we allow the sound to hit 10 walls on its way back to us?! Remember this question when we get to ray tracing in the next chapter.

== Sound is data <sound-is-data>

Imagine I send you the `music.raw` file we generated earlier, without sending you this book. You have 441000 bytes of data. How are you supposed to know that they are the sound of a 440Hz sine wave? How do you even know that every *_two_* bytes of this file are supposed to be considered a single number? What if you thought the sampling rate was 22050? You'll hear a 220Hz sound for 10 seconds, and you can't prove to me that you are wrong by looking at the file!

We have come a long way from making indentations in a piece of tin foil. In a tape recorder, a plastic tape covered with magnetic material passes in front of an electromagnet. The current coming from the microphone changes the magnetic field, leaving a trace of those changes on the moving tape. Now move the same tape in front of a coil and you can get an electrical signal back! If you move the tape twice as fast, what happens to the pitch of the recorded sound?

Interestingly, the idea of taking samples of someone's voice, rounding them to a limited set of values and sending the resulting numbers to the other side of a telephone line goes back to the 1930s and a British engineer named Alec Reeves. This is known as *_Pulse Code Modulation_* or PCM. We have been doing it all along in `music.py`!

Once you have converted the sound to numbers, why bother inventing a storage device specifically for sound? You can use the very same device you use to store the salaries of your employees! In 1956 IBM shipped its first commercial hard disk drive. In 1966, an American inventor named James Russell filed for a patent describing how to convert an analog signal to numbers and record them using light.

Now let's solve our problem. All we have to do is to put some extra information at the beginning of our file, describing the numbers that come after it. This extra piece of information is usually called a *_header_*. Here is a separate program, `save.py`, which asks Python to put an appropriate header on our raw data and make a WAV file out of it:

```python
import wave

with open("music.raw", "rb") as file:
    data = file.read()

with wave.open("music.wav", "wb") as file:
    file.setnchannels(1)
    file.setsampwidth(2)
    file.setframerate(44100)
    file.writeframes(data)

with wave.open("music.wav", "rb") as file:
    print(file.getnchannels(), file.getsampwidth())
    print(file.getframerate(), file.getnframes())
    assert file.readframes(file.getnframes()) == data
```

For our very first 5-second sine wave you should get:

```
1 2
44100 220500
```

Go ahead and open `music.wav` with your favorite music player. By the way, how many lines of our synthesizer did we have to change to support this file format? Zero!

== Electromagnetism <electromagnetism>

Sound is a kind of wave. When you disturb still water at some point, the disturbance will start propagating from that point. A cause at a point will have effects on points far from the original point. Just like water (Or any other liquid), waves can propagate through gases too. Waves are a very important means of communication. We disturb the air by vibrating the vocal folds in our larynx, and the disturbance will propagate in air until it reaches the ears of the listener. Computers can communicate through sound too. Using what you have learnt so far, you can write programs that can encode data as sound and send it through the air to another computer.

Since the sounds we make propagate through air, without air between us, we won't be able to speak with each other the way we usually do. Imagine two astronauts floating outside their spaceship. All they'll see is their friend's lips moving behind the glass of his helmet without hearing anything! That's why astronauts use radios to communicate with each other!

The world is a strange place, besides particles and materials, there are non-mechanical things too. Ever wondered what prevents you from easily bringing the same poles of two magnets close to each other? If you try to get them close, you'll feel there is "something" in between them, even if you have taken all the air out. It turns out that you can disturb the magnetic field around you too, just like when you move inside water.

Here's another way to think about it: Imagine your entire body is floating in the water in a swimming pool. Assume that the water is completely still, and it will remain so as long as you also remain still and don't move any part of your body. A very slight movement of your hand will create a disturbance in the water (in this case, the water represents the context). Your hand's disturbance will start propagating and reach all parts of the pool. The effect is not immediate, and it will take some time for the motion to reach other areas of the pool. If you start vibrating your hand with some frequency, you will soon see that a slighter vibration (with the same frequency) will begin happening in other parts of the water. The farther the destination point, the more time it takes for the motion to reach, and the less powerful the vibration will be. The very same thing happens in the air. We are all floating in a pool of air, and any movement in the air will have effects on the way air moves. That's why we can communicate with each other. In this case, the context is "air."

Now, there exists a more unusual kind of context in which waves can occur. Changes in electric and magnetic fields can propagate through space. The strange thing is that in this case we don't even need the pool! Electromagnetic waves can travel through a vacuum. This is how our cell phones, wireless networks, GPS satellites and remote controls communicate. In a vacuum, these waves propagate at the speed of light (Well, light itself is an electromagnetic wave!).

Imagine having two very long wires connected to a power source with a voltage of 5V. Assume we decrease the voltage to 0. The fact is, the effect is not immediate, and the decrease in voltage will reach the other end of the wires with some delay!

Remember the bad news Einstein gave us in the previous chapter? Even if you could stretch those wires all the way to the Sun, you couldn't use them to tell us what happened there before we saw it ourselves!

James Clerk Maxwell predicted the existence of electromagnetic waves. Heinrich Hertz, the German physicist after whom the unit of frequency is named, managed to generate and detect radio waves in his lab. He could make a tiny spark appear in a loop of wire without even connecting the loop to his transmitter! It's amusing to read this remark attributed to Hertz:

"It's of no use whatsoever... This is just an experiment that proves Maestro Maxwell was right---we just have these mysterious electromagnetic waves that we cannot see with the naked eye. But they are there."

It's challenging to imagine our world nowadays without his invention. Hertz's story is a good example that demonstrates the potential and impact of studying seemingly useless science in our lives.

Although your computer can generate electromagnetic waves in specific frequency ranges (such as Wi-Fi and Bluetooth), unfortunately, you can't just pipe the output of `music.py` to your Wi-Fi card and expect it to broadcast your song! I always wished there was a way to generate electromagnetic waves by putting wave samples on some wave generator hardware (just like what we do with audio). In fact there is such hardware, but you can't just start broadcasting on somebody else's frequency!

Waves are waves, whether mechanical or electromagnetic; they all share very similar traits. The most important and useful feature of a wave is its ability to transfer data.

Studying waves and how you can utilize them to connect people together is a fascinating topic in both computer and electrical engineering. As I always say, experimenting is the best way to learn. So, throughout the next sections, we are going to experiment with waves using an easy-to-generate kind of wave. We'll stick to sound waves and try to transfer data between computers through sounds!

== Distribute sound, radio stations <distribute-sound-radio-stations>

Sound is a primary medium of communication for humans, but unfortunately, speaking becomes ineffective when your audience is far away. Even if none of the energy of your voice was lost, it would be spread over a larger and larger area as the wave travels away from you.

The world was a very different place before the invention of modern telecommunication technologies. One way you could communicate with your beloved ones (Who were far away) was to send them physical letters. In the best case, your letter could be delivered in the time it took to transfer a physical object from you to your destination (Which was not very fast obviously). There are faster things in the universe by which you can transfer messages of course, light is an example. Light also travels in waves, just like sound, but unfortunately we can't "hear" electromagnetic waves, so we can't use them directly as a medium of "verbal" communication. We can try to design an intermediary language for translating sentences to visual effects and vice versa. A simple example of such a protocol is a coding technique known as Morse code.

In the 1830s an American artist, Samuel Morse (Yes, sometimes artists are pioneers of technology), started working on an electrical telegraph. Morse and his collaborators, including Alfred Vail, worked on encoding letters into a series of signals. You can send them electrically through a wire, turn a light on and off, or even use a single one of our `Sine` samplers! The code changed over time. Here is the international version. Notice how short the codes of two very common letters in English, `E` and `T`, are.

#plate("morse.svg", 85%)[International Morse code. How many times do you need to turn on your light to send an SOS?]

Assume a dot takes one unit of time. A dash takes 3 units. Leave one unit of silence between parts of a letter, 3 between letters and 7 between words. Now how many of the components you need for writing a Morse code synthesizer have we already built?

But what if instead of sending you the name of a song, I want to send you the song itself? Well, remember the siren we just built? We used a very slowly alternating sine to determine the frequency of a much faster sine. What prevents us from replacing the first sine with the output of our entire synthesizer?!

That's the idea behind an FM radio station. The second wave, which is an electromagnetic wave in this case, is called the *_carrier_*. Another station can pick a different carrier frequency and broadcast a completely different song, at the same time and in the very same space! Now your radio has to do two things. First, separate one station from the rest of them, and then figure out what the hell the first wave was, by looking at the variations of the frequency of the second wave. In the last chapter we'll also play with a radio in which it's the *_amplitude_* of the carrier that changes.

== Hearing with your computer <hearing-with-your-computer>

PulseAudio's `pacat` program lets you put raw audio samples on your computer's speakers. On the other hand, there is another program `parec` which allows you to record audio samples. `pacat` puts whatever it gets through stdin on your computer's speaker, while `parec` puts audio samples it gets through your computer's microphone on stdout. Using these commands together you can record and play audio. Try saying something and press Ctrl+C after a few seconds to stop recording. Then use the `play_raw` function we defined earlier:

```bash
parec --raw --channels=1 --format=s16le --rate=44100 > record.raw
play_raw < record.raw
```

Another interesting thing to think about is what would happen if we directly piped the output of `parec` into `pacat`. Your microphone may hear the sound of your own speaker and give it back to the speaker again and again! Let's work with the recording instead. We'll pass the output of `parec` through a filter that we'll write in Python, and hear its output via `pacat`:

```bash
python3 filter.py < record.raw | play_raw
```

Here is a simple filter that allows only half of the samples to go through (`filter.py`):

```python
import sys, struct

def get():
    data = sys.stdin.buffer.read(2)
    if not data:
        return None
    return struct.unpack("<h", data)[0]

def put(x):
    sys.stdout.buffer.write(struct.pack("<h", round(x)))

while True:
    x = get()
    if x is None:
        break
    put(x)
    get()  # Skip one sample
```

Notice that this time we are working directly with the integers in the file. You will hear a high-pitched version of your voice! (Since skipping samples will make the waves in the input sound seem like they are alternating two times faster).

By skipping one out of every two samples, we were able to halve the length of the sound. But we are also losing information. We'll see what happens to the higher frequencies shortly.

Looking carefully, by skipping the samples, what we are actually doing is taking the samples like this:

$ "out" \[ i \] = "in" \[ 2 i \] $

Changing the coefficient to 3 makes our input sound 3 times faster. But what if we want to make it only 1.5 times faster?

$ "out" \[ i \] = "in" \[ 1.5 i \] $

Unfortunately, the digital signals we are processing in our computer are discrete, meaning that they are sequences of numbers, the result of sampling the signal at fixed intervals, and you don't directly have the signal in between two samples. Although we don't have that data, we can try to guess it! A very simple prediction model assumes that we can connect two consecutive samples with a straight line. This is called *_linear interpolation_*.

In other words, you can assume that $"inp" \[ 5.5 \] tilde.eq frac("inp" \[ 5 \] + "inp" \[ 6 \], 2)$

Let's substitute the `while` loop in `filter.py` with the following code. It's very inefficient, it will read the whole recording into memory before giving us a single sample!

```python
samples = []
while True:
    x = get()
    if x is None:
        break
    samples.append(x)

pos = 0
while pos <= len(samples) - 1:
    i = int(pos)
    j = min(i + 1, len(samples) - 1)
    weight = pos - i
    put((1 - weight) * samples[i] + weight * samples[j])
    pos += 1.5
```

We have learnt to compose sounds, now it's time to decompose them! Putting samples on your computer's speaker allows you to make a disturbance in the air around your computer's speaker. The disturbance, as seen in the previous sections, will propagate through the air and finally reach your ears and you will hear it. Computers can hear those disturbances too, through microphones. Using these two devices together you can build protocols with which computers can talk with each other, without any wire connection.

The disturbance doesn't necessarily need to happen in the air, for example you can basically build devices that can disturb the water in a pool in one side and build a device to detect and listen to the disturbances in the other side of the pool. Using these two, two computers may communicate with each other through water waves!

In the real world, what your computer is generating is an electrical signal that is given to a speaker. With the appropriate hardware we can send the same data in a lot of other ways too:

- Use a speaker, and the data will propagate through air.
- Use a pair of wires, and an electrical signal can carry the data to the destination computer.
- Use a radio transmitter and an antenna, and the data will propagate through space.
- Use a light emitter and an optical fiber cable, and the data will propagate through light (Which need not even be visible to us!).

== Fourier Transform <fourier-transform>

How can we emulate an ear in a computer? Remember we could generate sounds that were compositions of two sine waves with different frequencies? Now imagine I give you the resulting wave without telling you which two numbers I used in my program. How can you figure out whether 440Hz is present in my wave or not?

Here is a very stupid idea. Generate a 440Hz sine wave yourself, multiply each one of the numbers I gave you by the corresponding number in your list and add up the results. What happens if my wave is exactly the same as yours? You are multiplying every number by *_itself_*! Even when we are both giving out negative numbers, the product will be positive. Now try it with my 440Hz sine and your 660Hz sine, for exactly one second. Sometimes we disagree on the sign, and interestingly enough, all the positive and negative products cancel each other out!

There is a little bug though. What if I start playing my 440Hz sine a quarter of a cycle earlier than you? Again, the result will be zero! So let's do the same thing with a cosine too. A cosine is nothing but the very same sine, shifted by a quarter of a cycle.

Now, we have two numbers for each frequency. Just for the sake of not having to carry two numbers around, put the result for the cosine in the real part of a complex number and the negative of the result for the sine in the imaginary part. If you haven't worked with complex numbers before, don't worry, we'll play with them in the next chapter. Here is a scary way of writing what I just said:

$ X_k = sum_(n = 0)^(N - 1) x_n e^(- i 2 pi k n \/ N) $

$N$ is the number of samples I gave you, $x_n$ is the nth sample, and $k$ is the number of full cycles you generate during the entire experiment. That exponential thing is just $cos \( 2 pi k n \/ N \) - i sin \( 2 pi k n \/ N \)$. Congratulations! We just came up with the *_Discrete Fourier Transform_* (DFT).

Now imagine the amount of time it takes to do this for 32768 samples and 32768 different values of $k$. We can do a lot better! Let's split our list into two lists, one containing the even-numbered samples and the other one the odd-numbered ones. For the even ones, substituting $2 n$ for $n$ in the formula is just like halving $N$. For the odd ones we have $2 n + 1$ instead, which means we have an extra coefficient of $e^(- i 2 pi k \/ N)$ to multiply the result by.

So far we haven't saved anything. Here is the trick: what happens if I add $N \/ 2$ to $k$? On every even sample I have added a whole number of cycles and on every odd sample I have added an extra half a cycle. I.e. the even part doesn't change at all, and the odd part only changes its sign! We can calculate two outputs for the price of one. And we can do the same thing to each half, and each half of each half and etc. This is a *_Fast Fourier Transform_* (FFT):

```python
import cmath  # Math for complex numbers
import math


def fft(x):
    N = len(x)
    if N == 1:
        return x
    if N == 0 or N % 2:
        raise ValueError("Expected a power of two!")
    even = fft(x[0::2])
    odd = fft(x[1::2])
    T = [cmath.exp(-2j * math.pi * k / N) * odd[k]
         for k in range(N // 2)]
    return [even[k] + T[k] for k in range(N // 2)] + [
        even[k] - T[k] for k in range(N // 2)
    ]


def get_freqs(x):
    N = len(x)
    result = [abs(v) / N for v in fft(x)[:N // 2 + 1]]
    for i in range(1, N // 2):
        result[i] *= 2
    return result
```

Our `fft` expects the *_length_* of the input list to be a power of two so that we can keep halving it until we have a single sample left. `get_freqs` only keeps the magnitudes, and that too for only a little more than half of the frequencies. Why? For real inputs, the magnitudes at positions $k$ and $N - k$ are equal. We are putting the contributions of both of them in one place. The very first element (The magnitude of the average of all the samples) and the one at $N \/ 2$ don't have a separate pair, so we don't double them.

Let's test our implementation. We'll use `matplotlib` just for drawing the graph. The numbers we are about to generate can get a lot bigger than 1, don't send them to `put`!

```python
def sine(freq, t):
    return math.sin(2 * math.pi * freq * t)


def sampler(t):
    return (
        sine(440, t)
        + 5 * sine(1000, t)
        + 2 * sine(2000, t)
        + 0.5 * sine(9000, t)
        + 8 * sine(16000, t)
    )


samples = [sampler(t / 32768) for t in range(32768)]
freqs = get_freqs(samples)

import matplotlib.pyplot as plt

plt.plot(freqs)
plt.xlabel("Frequency (Hz)")
plt.ylabel("Amplitude")
plt.show()
```

#plate("fft.svg", 88%)[The FFT result of a signal composed of 5 different sine frequencies.]

Did you notice that `freqs[1000]` is almost exactly 5? And `freqs[9000]` is 0.5! Now, be careful. The only reason the indices of our list happen to be frequencies in Hz is that we gave it exactly one second of sound. In general the frequency at index $k$ is $k times upright("sample rate") \/ N$ Hz. E.g. if you give it half a second, 440Hz will be at index 220. And if a wave doesn't do a whole number of cycles in our list, you may see its effect in a lot of different indices.

Don't believe that all the information in the signal is in the result of our FFT? We can do an experiment, we can actually loop over the frequencies, generate the sinusoids according to their phase and magnitude, and then reconstruct the original signal. For this we'll need the full output of `fft`, not the list of magnitudes we gave to `plt.plot`. Let's use a small piece of our sound:

```python
N = 256
piece = samples[:N]
fft_result = fft(piece)

res = [0 for _ in range(N)]
for freq, val in enumerate(fft_result):
    phase = cmath.phase(val)
    magn = abs(val)
    for i in range(N):
        angle = 2 * math.pi * freq * i / N + phase
        res[i] += magn * math.cos(angle) / N

assert max(abs(a - b) for a, b in zip(piece, res)) < 0.000001
```

Although the code above verifies the fact that the FFT algorithm really works in our example, it's very inefficient (The computational complexity is $O \( N^2 \)$ because of the nested loops). In fact, you can use the FFT algorithm itself (Which is of order $O \( N log N \)$) in order to get back from the frequency domain into the original signal. In the inverse formula the minus sign inside the exponential becomes a plus sign, and we divide the result by $N$. Taking the complex conjugate (Negating the imaginary part) before and after the FFT takes care of that little minus sign for us!

```python
def ifft(x):
    fft_conj = fft([n.conjugate() for n in x])
    return [n.conjugate() / len(x) for n in fft_conj]


res = ifft(fft(samples))
assert max(abs(a - b) for a, b in zip(samples, res)) < 0.000001
```

What if I had put a 20000Hz sine in our original list too? Where the hell would I find it in `freqs`? Our last index is 16384! Well, I can give you a 12768Hz sine with its sign reversed and you will get the very same samples. Try substituting $32768 - 12768$ for 20000 in the formula for a sample. You can't possibly tell which wave I used in my program! This unfortunate phenomenon is called *_aliasing_*.

#plate("nyquist.svg", 84%)[An example of undersampling. Both waves go through all of our samples!]

Some people can hear sounds with frequencies as high as around 20000Hz, that's why a sampling rate a bit higher than twice 20000 is pretty popular for audio files. (Remember 44100?!) Now go back to `filter.py`. Before throwing away half of the samples, what should we do with all the frequencies that are too high for the remaining samples to represent?

== Dummiest Modulation Algorithm Ever (DMAE) <dummiest-modulation-algorithm-ever-dmae>

Assuming that we can generate waves of a single frequency in one machine, and recognize the existence of that exact frequency in another machine, let's try to design an algorithm to transfer data through audio, by encoding the bits into sound waves on one side, and decoding them, converting the audio waves back into bits on the other side (The encoding/decoding parts are usually referred to as Modulation and Demodulation).

Let's start by simply generating a sine wave of frequency $f_d$ (Data frequency) when we want to transmit a 1, and avoid generating it when we want to transmit a 0. On the other computer, we will listen to the sound samples and perform a Fourier transform on them. Whenever we recognize the $f_d$ frequency, we will output a 1, and otherwise a 0. Obviously, we have to agree on a fixed time interval in which a bit is sent, otherwise we won't know how many consecutive 1s are meant to be received when we hear the same sound for a long period of time.

As an extra feature, we would like to let the other machine know whenever we have finished sending our data. Right now, we will probably stop generating any sound when there are no more bits to be sent. The receiver machine is not able to know whether we are out of bits, or we are just sending a lot of 0 bits. A simple solution to that problem is to include another frequency $f_e$ in our generated signal, which is only generated when there are data to be sent.

#plate("modulation.svg", 84%)[From top to bottom: clock, enable and data. We sent a 1, a 0, took a break and sent another 0.]

In this case, the receiver will only accept bits when the $f_e$ frequency is also present in the received signal. Remember the `out_ready` pin of our CPU? We are going through all this trouble just to make a couple of invisible wires!

Where do we get the clock from? Let's cheat a bit and assume that both computers start counting samples at exactly the same time and that we have agreed to send one bit per 2048 samples. We don't have to generate a third sound for the first row of the picture then. We'll use the `fft`, `get_freqs` and `sine` functions we just wrote:

```python
rate = 44100
size = 2048
enable = 32
data = 64

def modulate(bits):
    samples = []
    for bit in bits:
        for i in range(size):
            x = 0
            if bit is not None:
                x = 0.4 * sine(enable * rate / size, i / rate)
                if bit == 1:
                    x += 0.4 * sine(data * rate / size, i / rate)
            samples.append(x)
    return samples

def demodulate(samples):
    bits = []
    for start in range(0, len(samples) - size + 1, size):
        freqs = get_freqs(samples[start:start + size])
        if freqs[enable] > 0.2:
            bits.append(1 if freqs[data] > 0.2 else 0)
    return bits

signal = modulate([None, 1, 0, None, 0])
print(demodulate(signal))  # [1, 0, 0]
```

I have intentionally chosen the frequencies so that I can find them at indices 32 and 64 of the result of `get_freqs`. The first one goes through 32 full cycles and the other one goes through 64 full cycles in the time it takes us to send a single bit. `None` means we don't have anything to say. Try listening to `signal` by feeding the samples one by one to `put` (Don't send the `print` statement to your speakers though!).

Now, in the real world, who is going to tell the second computer when to start counting?! You might want to start each transmission with a very specific pattern of sounds that both computers already know. Try adding 1024 zeros to the *_beginning_* of our `signal` to see why this is important. For now we are sending our samples from one Python function to another one, without even bothering to go through the air!

By the way, take the first few letters of the words #strong[_mo_];dulator and #strong[_dem_];odulator and put them together. Familiar?! Back in the 1950s, people were already working on connecting computers through telephone lines using modems.

== Noises, noises everywhere...
<noises-noises-everywhere...>
Unfortunately, the air is full of noises, if you start speaking while two computers are transmitting data through audio, the disruption may corrupt the data received by the destination computer. Even the echo/reflections of the sound in the environment may have negative effects (Remember, all waves share similar traits, reflections happen for electromagnetic waves too).

There are methods and algorithms by which you can detect and correct errors in data transfers.

For the sake of simplicity, we won't discuss error correction. We will try to provide an effective way for error detection, and ask the sender computer to resend the data in case it detects errors.

If you have some knowledge of data structures, you probably have heard of hash functions, which are building blocks of hashmaps and hashsets. A hash function can get inputs of arbitrary size and give out outputs of fixed size. Now here is a very stupid example of such a function. Give me as many bits as you want, I'll add them up and give you the remainder of the division by 2. A single bit!

Hash functions (At least the idea behind them!) can be useful for detecting errors that happen in data transfers. It's simple, just append the hash of the data to the data you are going to send. The receiver will cut the postfix for you, hash the data and then check if the hash matches with the postfix. If there is a mismatch, then either the data or the hash itself has got corrupted, and the receiver may ask the sender to retransmit the data.

Now, imagine the sender transfers gigabytes of data and the receiver detects an error. Isn't it overkill to ask the sender to send the entire data again? Of course it is! A better idea is to chunk the data into smaller pieces and ask for retransmission of the smaller parts. That's one of the benefits of sending data in *_packets_*. Packets may also have numerical identifiers, so that the receiver can tell the sender exactly which packet it wants to receive again.

Let's try it. To make sure our receiver actually complains, I'll intentionally play the data frequency while the sender is busy sending his second bit, which happens to be a 0:

```python
def checksum(bits):
    return sum(bits) % 2

message = [1, 0, 1, 0, 0]
packet = message + [checksum(message)]

for attempt in range(2):
    sound = modulate(packet)
    if attempt == 0:
        for i in range(size):
            sound[size + i] += 0.4 * sine(data, i / size)

    received = demodulate(sound)
    if len(received) != len(packet):
        print("Send it again!")
    elif checksum(received[:-1]) != received[-1]:
        print("Send it again!")
    else:
        print(received[:-1])
        break
```

```
Send it again!
[1, 0, 1, 0, 0]
```

Our one-bit checksum is called a *_parity bit_*. Change any single bit and we'll notice it. Change two of them and we'll happily accept the wrong message! And if you ask me to come up with a message having a specific checksum, I won't even need a computer to do it. In chapter 5 we'll need hash functions for which this last problem is extremely difficult.

Try sending a computer image through sound. E.g. how long will it take us to send an 800 by 600 image if we need 3 bytes per pixel? With our present speed of $44100 \/ 2048$ bits per second, even if we don't send a single extra bit for error detection, it'll take us more than 6 days! Good thing we can use a wire to connect our computer to our monitor!

== Telephone revolution <telephone-revolution>

We just went through a lot of trouble to let two computers talk with each other using sound. Now think about how strange this is. We started this chapter by trying to let two humans talk with each other using electricity!

When talking about the invention of the telephone, many people will give all the credit to the Scottish-born inventor Alexander Graham Bell, while just like many other inventions, the telephone has a long history too, which includes several names. Bell was not the first one who had the idea of building a device which could transmit sound through a wire. One of the notable people who worked on a similar idea was a German inventor named Johann Philipp Reis, who demonstrated his telephone in 1861, 15 years before Bell's famous patent.

In Reis's telephone, a vibrating membrane could make and break an electrical contact. Imagine connecting our `Square` function to the vocal folds of a singer! You may be able to recognize the melody he is singing, but good luck figuring out the lyrics! One of the important ideas in Bell's patent was to let the current vary continuously with the vibrations of the air, instead of just turning it on and off.

It's very interesting to know that Edison's phonograph came *_after_* this (1877)! In a phonograph, the vibrations of the needle were causing mechanical effects on a spinning cylinder. In the telephone, vibrations were causing electrical effects in a wire. With one of them you could hear a person who was far away from you in space. And with the other one you could hear a person who was far away from you in time!

== Information <information>

Our world is continuous (At least it seems to be) but our computer can only work with discrete data.

- The number of pixels our cameras can capture in a fixed area is limited
- The number of frames we capture per second in a video-camera is limited
- The number of audio samples we capture per second with a microphone is limited

These limitations cause interesting phenomena: have you ever seen a video recording of helicopter rotor blades? Or anything that spins very fast? In some of those recordings you may see the blades spinning very slowly, or not spinning at all, or even spinning in reverse! This happens due to the fact that we are limited in the number of frames we're capturing per second. Suppose it takes 10 milliseconds for our camera to take a new frame, and it also takes exactly 10 milliseconds for the spinning object to do a full spin. When the camera takes the new frame, the spinner has already made a full rotation and is back in its original position, so it looks as if it has not spun at all. Now, slightly increase the rotation speed of the spinner, the spinner will start moving, but very slowly. Decrease the rotation speed and now it looks as if it's spinning in reverse!

It's interesting to know that human eyes don't have a fixed "frame-rate" like video-cameras. If you look at a spinning blade directly through your eyes in daylight, you will probably see something blurry. A camera may give you a blurry picture too, if the blade moves a lot while you're taking a single picture. Let's assume we can take each picture instantaneously and have made a little mark on one of the blades so that we can recognize it in all the pictures.

If your video-camera is able to capture 60 frames per second, you can't tell if the blade is spinning at:

- 0 RPS, or 60 RPS in reverse
- 10 RPS, or 50 RPS in reverse
- 15 RPS, or 45 RPS in reverse
- 29 RPS, or 31 RPS in reverse
- Generally: $n$ RPS, or $60 - n$ RPS in reverse

If you don't believe this, here is a proof:

- We know that the camera captures a new frame every $1 / 60$ seconds.
- Let's assume the blade spins at speed 15 RPS. Thus the blade does a complete rotation every $1 / 15 = 4 / 60$ seconds. This means that, when a frame is taken, the blade has gone $1 / 4$ rotation.
- Let's assume the blade spins at a speed of 45 RPS in reverse. Thus the blade does a complete rotation every $1 / 45 = 4 / 3 / 60$ seconds. This means that, when a frame is taken, the blade has gone $3 / 4$ of a rotation in reverse. Now look at the little mark. Isn't it exactly where it would be if the blade had gone $1 / 4$ of a rotation forward?!

This is definitely some kind of data-loss! Now try 30 RPS. Half a rotation to the left looks exactly like half a rotation to the right! Extracting a general rule out of this: *_If you are sure that the blade spins no faster than $n$ RPS, then, in order to tell both the speed and direction of the spin, your video camera has to capture more than $2 n$ frames per second._* Twice the maximum frequency is known as the *_Nyquist rate_*. Remember what happened to the sine wave we sampled too slowly?

Another kind of aliasing effect happens when you try to take a picture of something with a lot of alternations, like a net! Imagine the distance between two consecutive threads in the picture is exactly one pixel. If the first pixel happens to be looking through a hole in the net, guess what all other pixels will be looking at!

*_Zeno's paradox_*

Zeno's paradoxes are a series of arguments made by the Greek philosopher Zeno, some of which try to illustrate the problematic concept of *_infinite divisibility_* in space and time.

Here is one of those paradoxes which you may have heard of before:

Suppose Atalanta wishes to walk a path. Before she can reach the destination, she must get half-way there, and before reaching that point she must go $1 / 4$ of the way, and before that $1 / 8$ of the way, and so on. Seems like she has to perform an infinite number of tasks in order to move, which Zeno believes is impossible!

Fortunately, it doesn't take Atalanta an equal amount of time to walk all those distances! Assuming that she walks at a constant speed and the whole thing takes her a second, walking half of the path will take her half a second, a quarter of it will take her a quarter of a second and etc. We can keep dividing that one second as much as we want, without making it any longer.

Now, imagine I have recorded a second of absolute silence using the `put` function we wrote earlier. How much data do I have? $44100 times 2 = 88200$ bytes. How about a second of random noise? Again, 88200 bytes!

But if I want you to reproduce the first file on your computer, all I have to tell you is: write 88200 zeros! What should I tell you in order for you to reproduce the second file? (I want the *_exact same noise_*, don't just generate another one for me!)

=== A very lucky rock! <a-very-lucky-rock>

A hard, solid piece of rock is a creature that perhaps doesn't experience any of the human feelings. A rock doesn't fall in love, or become happy or sad. A rock will experience no pain, doesn't need to breathe and eat to survive, you might think that a rock has a wonderful life (And in some ways, it has).

A rock's luckiness perhaps partly comes back to the fact that it has a fairly simple structure. Imagine a crystal in that rock. If you knew how a few of its atoms were arranged, you could guess the locations of a lot of other atoms too! A human being on the other hand has a much more complicated structure. While a rock has a wonderful life, its life is very boring (From the viewpoint of an observer), a human life on the other hand, despite having sadness, pain and suffering, is much more interesting and worth living. Perhaps nature's goal has never been to build a long-lasting life, without any happiness and pain like a rock, but to build a life that maximizes *_interestingness_*.

You might now already know that I'm going to talk about one of the most interesting laws of physics, the second law of thermodynamics. Sadi Carnot, the French engineer, was of the first people to study how much of the heat you give to an engine it can convert to mechanical work. Unfortunately, an engine that keeps repeating the same cycle can't convert 100% of the heat it receives into work. It has to give some of it away.

The same law can be expressed in other ways too. E.g. you can't build a refrigerator that takes heat out of a cold area and puts it in a hotter area, without doing some work. In fact, the back of your refrigerator gives out even more heat than what it takes from inside of it. (Now, what happens if you try to cool down your room by leaving the door of your refrigerator open?!)

What does any of this have to do with my rock? Imagine I tell you the temperature, volume and pressure of the air inside your room. Have I told you where each of the molecules of the air is and in which direction it's moving? Obviously not! There are an insane number of ways you can arrange the molecules and their velocities and still have the exact same readings on your measuring devices. A measure of how many such possibilities we have is called *_entropy_*. In terms of entropy, the second law says that the total entropy of an isolated system doesn't decrease.

Interestingly, we have a very similar concept in information theory. Let's get back to our sound files. Assuming that I already told you the first file contains silence, how many possibilities do you have for the value of its 1234th sample? Only one! What if I told you that I tossed a fair coin independently for every single bit of the second file? Now you have $2^16$ equally probable values for that sample, and I will have to give you 16 bits of information to tell you which one I got.

It's funny that the most boring sound we generated in this chapter, the random noise, has the highest possible entropy per sample! By information here we don't necessarily mean something that is of any use to a human.

Humans love to store and copy. If you can copy or store something, you can transfer it. You can write your thoughts in a letter and then give it to your lover to read. Or you can put a needle on a rotating piece of metal and let someone hear your voice a hundred years later!

It's a human dream, being able to share our past experiences with people in the present and future. With the people that are not near us. With people in the future even after we physically die, because life has evolved in a way to keep you alive as long as possible, sometimes the conceptual version of you, and not the physical you. That's probably why people proudly compromise their lives for something they believe in, because it will make them eternal. Life is strange.
