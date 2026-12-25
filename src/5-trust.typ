#import "style.typ": plate, soundtrack, trail, finale, lab

= Trust! <trust>

#soundtrack("Secret", "The Pierces")

Our little creature promised his friend half of tomorrow's food. This morning the postman brought me two letters. In each one our creature promises somebody the *whole* lunch. Both letters are genuine. The two friends have just shown up to eat.

Let's go back to the first letter. I'll play the part of the guy who wrote it. We'll start by keeping the postman from reading it. Then we'll let him read every word and try to convince you that I wrote it. After that we'll have to worry about the possibility that *I'm* the dishonest guy!

Keep an eye on what the postman learns from a #trail(5, "definition-of-secure")[private letter] and whose key we check on a #trail(5, "signing-a-letter")[public promise]. Neither tells us #trail(5, "proof-of-work-on-financial-transactions")[who gets the lunch].

Use Python 3.12. Keep `trust.py` for the running examples. The game has its own `choose.py` and `reveal.py`, the lockers use `shares.py`, and the last conversation uses `conversation.py`. All the keys, signatures and coins here are for doing math on our own computers. Don't use these little programs for real secrets or money.

== From a face to a signature <from-faces-to-letters>

I hide a piece of chocolate. You recognize my face. Does that mean you should believe me when I tell you which locker I put it in? Keep that chocolate in mind.

Now imagine your friend has sent you a letter. Where is the face of the writer?! How can you know whether a message you have received in a letter was really sent by your friend, or by someone acting in bad faith (E.g. your enemy)?

*Signatures*

In ordinary conversation I might call your handwriting or your voice your “signature”. It's a clue I recognize. A *_digital signature_* has a much more specific job. Given a particular message and a particular public key, a program can check the signature. How I learned that the key belongs to you is a separate story.

A signature doesn't solve all of the problems. Sometimes you might need to say something to a friend but do not want anybody else to hear it. In face to face communication, this might be fixed easily (At some level!). You both can go into a private room, and make sure nobody else is nearby. But how can you do this when your message is on a piece of paper, and you don't want to carry the message yourself, but you want a middleman to send it for you? How can you be sure that someone won't read the letter in the middle of the way?

These are questions for *_cryptography_*. Let's give our postman the shortest possible letter. One bit!

== What did the postman learn? <definition-of-secure>

The output of an encryption algorithm may look like rubbish, totally random. Does this mean that the encryption algorithm is secure?

Let's say we agree that 0 means no and 1 means yes, and I want to send you my answer to a question. I throw a fair coin. If it's heads I'll swap my bit, otherwise I'll leave it untouched. Now, what's the probability of getting a 1 on the wire if my answer is yes? Half. What if it's no? Half!

This is what I like about this method. If someone already knew that I say yes 90% of the time, he can still guess my answer with a 90% chance of success. But looking at the wire doesn't help him a bit! (Neither does it help *_you_*, unless you know the result of my coin flip!)

By the way, in a string of 100 independent fair coin flips we expect to see 50 ones, but we don't necessarily get exactly 50. `01010101` repeated a million times has exactly the same number of zeros and ones. How random does that look to you?

== XOR and the one-time pad <xor-is-the-answer-to-everything>

For $n$ bits, share $n$ independent fair coin tosses in secret. One toss tells us what to do with one bit.

Now which gate in the first chapter could do this job for us? XORing a bit with 0 leaves it untouched and XORing it with 1 negates it! Even more interestingly, doing the very same operation again gives us back the original bit. In Python the XOR operator is `^`:

```python
import secrets

def xor(a, b):
    return bytes(x ^ y for x, y in zip(a, b, strict=True))

message = b"hello"
key = secrets.token_bytes(len(message))
ciphertext = xor(message, key)
print(xor(ciphertext, key))
```

In our mathematical model, generating an $n$-bit key is as easy as throwing a fair coin independently $n$ times and fortunately, *we all trust the coin flips already!* For every possible message of this length, there is exactly one key which could have produced the ciphertext you are looking at. And all those keys were equally probable. This is known as the *_one-time pad_*. For a fixed message length this hides the contents, but tells you nothing about who sent them or whether anyone changed them. We need the key to be secret, independent of the message, and used only once. In the code we asked our operating system for random bytes instead of throwing a coin 40 times.

Why only once?

Suppose we have two messages $m_1$ and $m_2$, and a key $k$ which we'll use for encrypting both messages:

$ M_1 = m_1 xor k $

$ M_2 = m_2 xor k $

An eavesdropper doesn't learn anything new about $m_1$ by knowing $M_1$ alone, but in case he also has a second encrypted message $M_2$, he can XOR these two messages together and something interesting will happen:

$ M_1 xor M_2 = m_1 xor k xor m_2 xor k = \( m_1 xor m_2 \) xor \( k xor k \) = m_1 xor m_2 $

If you take the XOR of a number with itself, you will get zero, so the $k xor k$ part is removed from the equation and what you get is basically the XOR of the messages, which is definitely a dangerous leak.

To show the importance of the leak, let's say we want to encrypt two images using this method.

By XORing the encrypted images together, you will get a new image which is leaking a lot of information on what the encrypted messages contain.

#plate("cipheraddition.svg", 76%)[Look at the last picture. We didn't even have to know a single bit of the key to draw it!]

We need as many fresh secret bits as message bits. Stretching a short seed with a program doesn’t buy us that promise: the program can’t give us more possible outputs than there are seeds.

We’ll need a different tool to sign a letter: a *_hash function_*. Give SHA-256 a whole book and it returns 32 bytes. Give it the same book tomorrow and you’ll get the same 32 bytes. Can that short fingerprint tell us who wrote the book?

*Following the letter?* Go to #trail(5, "signing-a-letter")[the signature] to see what the recipient checks, then to #trail(5, "electronic-cash-revolution")[the two payments]. If you're building `trust.py`, keep going here for the arithmetic we'll need.

== Finite fields made of fruit <inventing-a-new-math>

I’m going to divide inside a computer that knows only three numbers. Let an apple stand for zero, an orange for one and a banana for two. What’s a banana plus an orange?

#table(
    columns: 3,
    table.header([A], [B], [A + B],),
    [Apple], [Apple], [Apple],
    [Apple], [Orange], [Orange],
    [Apple], [Banana], [Banana],
    [Orange], [Apple], [Orange],
    [Orange], [Orange], [Banana],
    [Orange], [Banana], [Apple],
    [Banana], [Apple], [Banana],
    [Banana], [Orange], [Apple],
    [Banana], [Banana], [Orange],
)

Add or multiply and take the remainder modulo 3. What times a banana gives an orange? Another banana! Every nonzero number has a multiplicative inverse. With the usual rules for addition and multiplication this little world is a *_finite field_*. Division by a nonzero number means multiplying by its inverse.

You can use any prime number instead of 3 here and you'll get a finite field. Why not 256 like our computer in the first chapter? Try multiplying 128 by 2. You'll get zero. Now if you could divide both sides by 2 you would conclude that 128 is equal to zero! It's the arithmetic *modulo* 256 that doesn't give us a field. There actually is a field with 256 elements, but you have to change the rules of the game!

== Adding points on an elliptic curve <signatures>

Let's give the postman a vacation. You and I are sitting in the same room and we both know the secret we used for writing our letters. If we disagree about who wrote one of them, how are you going to convince a third person it was me? You knew how to write it too!

Let's get back to our letter. If I sign a letter on a piece of paper and give it to you, you can show it to someone else and have him compare the signature with a sample of my handwriting. Now what if our letter is an array of bytes? Should I scan my signature and append the pixels to the end of the letter? What's stopping you from appending the very same pixels to the end of a completely different letter?!

We need a signature which is a function of *_both_* the person signing the letter and the contents of the letter. But there is something very strange about this function. I want to give the entire world the ability to check its output, without giving them the ability to calculate it themselves!

Remember the matrices we invented in the third chapter? Matrices are made-up mathematical things that behave very similarly to numbers in some aspects: $\( A B \) C = A \( B C \)$ and $A \( B + C \) = A B + A C$ and so on. Of course you might get disappointed if you expect $A B$ to always be equal to $B A$ too.

Making up other things that behave just like regular numbers is fun. One of the most exciting mathematical inventions that ended up similar to numbers is a way of adding *_points that reside on an elliptic curve_*.

An elliptic curve can be defined with a polynomial equation like this:

$ y^2 = x^3 + a x + b $

We have to be a little bit careful with the choice of $a$ and $b$ so that our curve doesn't have a sharp cusp or cross itself. For example, let's use:

$ y^2 = x^3 + 7 $

By "points", we mean the $\( x \, y \)$ pairs that make the curve equation hold true. E.g. $\( 1 \, 2 sqrt(2) \)$ and $\( 1 \, - 2 sqrt(2) \)$ are valid points on the curve.

Let's assume that these points are "things" that can be added together, just like numbers. So we have to invent an addition rule that preserves some of the typical rules that apply when working with actual numbers. E.g. we would like to have: $\( P_1 + P_2 \) + P_3 = P_1 + \( P_2 + P_3 \)$

Join two different points $P_1$ and $P_2$ with a nonvertical line $y = m x + c$. Substitute in the curve equation. We have a cubic and we already know two roots! The line meets the curve again at $P_3$, possibly one of the first two points.

Now let's make a brilliant assumption: if you add the three points that reside on a straight line together, the result will be *_some imaginary point_* that behaves like a zero. So: $P_1 + P_2 + P_3 = P_("zero")$

What do I mean by "behaves like a zero"? Just like the regular 0, when you add the zero-point to a point, it should leave it untouched, so: $P + P_("zero") = P$. You can't find a regular $\( x \, y \)$ pair on our curve that acts as this zero-point, so we have to make it up, and pretend it always existed! (Very similar to our approach with imaginary numbers!) It's called the point at infinity.

When the line you draw is parallel to the vertical axis, we take the third point to be the point at infinity, which means: $P_1 + P_2 = P_("zero")$. By moving one of the points to the right hand side, we'll get: $P_2 = - P_1$. This means that you can get the negative of a point by simply negating its $y$ coordinate!

Also, in the case in which the line intersects the curve in 3 points, we can move the third point to the right hand side and then we'll have: $P_1 + P_2 = - P_3$. We'll just need to draw a line between the points we are going to add, find the third intersection, and then negate it by finding the mirrored point, as illustrated below:

#plate("elliptic.svg", 70%)[Adding two points. Notice that the result of the addition isn't even on the line passing through the two points!]

What if we want to add a point to *_itself_*? Imagine moving the two points closer and closer to each other on the curve. What will happen to the line? It'll become tangent to the curve! In this case we can get its slope by taking the derivative of both sides of $y^2 = x^3 + 7$, which gives us $2 y times m = 3 x^2$. If $y = 0$, the tangent is vertical.

By the way, expand $\( x - x_1 \) \( x - x_2 \) \( x - x_3 \)$ and compare the coefficient of $x^2$ with the one in $x^3 + 7 - \( m x + c \)^2$. See? $x_1 + x_2 + x_3 = m^2$. We didn't even have to solve a cubic equation!

Now, we programmers are not very good at storing infinitely precise numbers in our computers. Remember how we were doing all our additions modulo 256 in the first chapter? Let's do the same thing with the coordinates of the points, but this time modulo a very large prime number $P$. We keep all the formulas, but we have to be careful when dividing two numbers.

For example, how much is 1 divided by 3, modulo 19? Which number multiplied by 3 gives us 1? 13! Because $13 times 3 = 39$, and the remainder of dividing 39 by 19 is 1. This guy, 13, is called the *_multiplicative inverse_* of 3. So, if you want to divide anything by 3 in this strange math, just multiply it by 13! We'll play a lot more with this kind of math later in this chapter.

Let's finish one actual addition before changing 19 to an enormous number. Take $\(0 \, 8\)$ and $\(8 \, 5\)$. Check both points in $y^2 = x^3 + 7$ modulo 19. The slope is $-3 \/ 8$. What's the inverse of 8? Try 12. So our slope is $-3 times 12 = 2$ modulo 19. The third x coordinate is $2^2 - 0 - 8 = 15$ modulo 19 and the straight line gives us $2 times 15 + 8 = 0$ modulo 19. Flipping that particular y doesn't do anything! Our answer is $\(15 \, 0\)$.

Figuring out where the line hits was the easy part. I'm taking for granted a theorem here: this particular rule for adding points on a nonsingular elliptic curve really is associative. Trying it on three points isn't a proof!

The extended Euclidean algorithm gives us two numbers $x$ and $y$ such that $a x + P y$ is the greatest common divisor of $a$ and $P$. For $0 < a < P$ that divisor is 1. Now take the remainder of both sides modulo $P$. What happened to $y$? And what is $x$?!

```python
P = 2**256 - 2**32 - 977


def egcd(a, b):
    if a == 0:
        return (b, 0, 1)
    else:
        g, y, x = egcd(b % a, a)
        return (g, x - (b // a) * y, y)


def modinv(a):
    g, x, y = egcd(a, P)
    if g != 1:
        raise Exception("modular inverse does not exist")
    else:
        return x % P


class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def is_zero(self):
        return (self.x is None) and (self.y is None)

    def is_valid(self):
        if self.is_zero():
            return True
        return (0 <= self.x < P and 0 <= self.y < P
                and self.y**2 % P == (self.x**3 + 7) % P)

    def __neg__(self):
        if self.is_zero():
            return self
        return Point(self.x, -self.y % P)

    def __add__(self, other):
        if self.is_zero():
            return other
        elif other.is_zero():
            return self
        elif self.x == other.x and (self.y + other.y) % P == 0:
            return Point(None, None)

        if self.x == other.x and self.y == other.y:
            m = (3 * self.x * self.x) * modinv((2 * self.y) % P)
        else:
            m = (self.y - other.y) * modinv((self.x - other.x) % P)

        x = m * m - self.x - other.x
        return Point(
            x % P,
            (-(self.y + m * (x - self.x))) % P,
        )

    def __str__(self):
        if self.is_zero():
            return "Point(Inf)"
        else:
            return f"Point({self.x}, {self.y})"

    def __repr__(self):
        return str(self)

    def __eq__(self, other):
        return self.x == other.x and self.y == other.y

    def __rmul__(self, n):
        if n < 0:
            return (-n) * (-self)
        result = Point(None, None)
        p = self
        while n:
            if n % 2:
                result = result + p
            p = p + p
            n = n // 2
        return result


G = Point(
    int("79BE667EF9DCBBAC55A06295CE870B07"
        "029BFCDB2DCE28D959F2815B16F81798", 16),
    int("483ADA7726A3C4655DA4FBFC0E1108A8"
        "FD17B448A68554199C47D08FFB10D4B8", 16),
)

print((G + G) + G == G + (G + G))
print(13 * G == G + 4 * G + 8 * G)
```

I have borrowed the numbers from a curve named `secp256k1` which is used in Bitcoin. The point `G` is called the generator. Notice that multiplying a point by 13 simply means adding 13 copies of it together. In `__rmul__` we calculated $G \, 2 G \, 4 G \, 8 G$ by repeatedly doubling a point and added the ones we needed together. It's #trail(1, "shift-and-add")[our four-bit multiplier] all over again! `1101` tells us to keep the first, third and fourth rows, reading from the right. Only the meaning of addition has changed.

Now here is the interesting thing. I can pick a huge random number $d$ and calculate $D = d G$ very easily. I can give you both $G$ and $D$ and ask you to find $d$. What are you going to do? Divide a point by another point?!

This is an example of a problem known as the *_discrete logarithm problem_*. We don't know an efficient way of solving it for this curve on an ordinary computer. Let's keep $d$ as our *_private key_* and give $D$, our *_public key_*, to anybody who is interested in checking our signatures.

=== Signing a letter <signing-a-letter>

Imagine you want to make sure that I really know $d$. Let's play a game:

+ I pick another random number $r$, calculate $R = r G$ and send you $R$.
+ You give me a random number $e$.
+ I calculate $s = r + e d$ modulo the order of the point $G$ (We'll see what that means in a moment) and send you $s$.

How can you check my answer without knowing either of the numbers I kept secret? Multiply both sides of the last equation by $G$!

$ s G = r G + e \( d G \) = R + e D $

You know everything in the first and last parts of this equation! By the way, why didn't I let you give me $e$ in the very beginning? In that case I could have picked any $s$ I liked and calculated $R = s G - e D$, without even knowing $d$!

Now what if I want to sign a letter when you are not even around to give me that random number? Let's ask a hash function to do your job! We'll feed it $R$, my public key and the letter itself. Now whoever receives the letter can calculate the very same $e$ and check the equation. Change a single word in the letter and you have changed the question I had to answer!

One last thing. If you keep adding $G$ to itself, after a certain number of additions you'll get back to the zero-point. This number is called the order of $G$, and for our particular choice of $G$ it's the number `N` below. So we can take the remainder of $s$ modulo $N$ without changing $s G$. Notice that `N` is different from `P`, which we used for the coordinates.

```python
import hashlib
N = int("FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE"
        "BAAEDCE6AF48A03BBFD25E8CD0364141", 16)

def random_number():
    return 1 + secrets.randbelow(N - 1)

def point_bytes(p):
    return p.x.to_bytes(32, "big") + p.y.to_bytes(32, "big")

def question(R, D, letter):
    data = point_bytes(R) + point_bytes(D) + letter
    return int.from_bytes(hashlib.sha256(data).digest(), "big") % N

def sign(d, letter):
    r = random_number()
    R = r * G
    e = question(R, d * G, letter)
    return R, (r + e * d) % N

def verify(D, letter, signature):
    R, s = signature
    if not 0 <= s < N:
        return False
    for p in (R, D):
        if p.is_zero() or not p.is_valid():
            return False
    e = question(R, D, letter)
    return s * G == R + e * D


d = random_number()
D = d * G
signature = sign(d, b"Give Bob 5 coins")
print(verify(D, b"Give Bob 5 coins", signature))
print(verify(D, b"Give Bob 6 coins", signature))
```

`P` is where our coordinates wrap around, `N` is where our count of copies of `G` wraps around. A point isn't either of those numbers! You should get `True` and `False`. This is a simplified version of a *_Schnorr signature_*, not the format Bitcoin uses. We are playing with the math here. For signing anything of value use an established cryptography library. E.g. even using the same random number $r$ in two different signatures can cost you your private key!

Try the first `verify` again, this time with `b"Give Bob 5 coins\n"`. How much did I change the amount by? Nothing! But I added a byte. If my program signs a piece of paper and yours types it all over again, even a disagreement about how to end a line can get us a `False`. We'll need to agree on the exact bytes representing a payment. And by the way, could the postman read the amount? Of course! We signed the letter. We never encrypted it.

Have we solved the problem with the postman? What if the very first letter he delivered to you, the one containing my public key, was written by the postman himself?! You still need some way of knowing which public key belongs to me.

== Two genuine payments, one balance <electronic-cash-revolution>

Suppose we met in person and you got the right key. I sign a letter saying “I owe you lunch” and your program prints `True`. Can you order lunch now? Well, you may want to find out how many other people got exactly the same offer!

As a teenager in Iran I was working on open-source projects and dreaming of getting donations for the work I was publishing online. Between sanctions and the restrictions on the banking and payment services I could use, I couldn't find a way to receive those donations. I couldn't even get a PayPal account! I don't remember exactly if I went looking for a way of receiving money without asking anybody's permission and found Bitcoin, or if I just stumbled upon a Bitcoin company while surfing the internet. Anyway, Bitcoin was a saviour for me.

*What I wanted from a payment system.* Could I open an account without asking a particular company? Could I keep my purchases private? What would each payment cost? Would it work when I needed it? Being able to receive that donation mattered enormously to me. It didn't settle the other questions, particularly the one about privacy.

If you read about the history of electronic currencies, you already know that Bitcoin is not the first project that brought the concept to the table. There have been many different attempts by different people to design electronic payment systems that do not rely on a centralized party (E.g. Wei Dai's b-money). Instead of getting into the details, let's try to model an electronic currency from the ground up, given our limited knowledge, and discover one of the most important problems of such systems ourselves!

Since you already know some asymmetric cryptography and understand how digital signatures work, let's assume we have a few servers that are connected to each other in a network (Internet perhaps?), and are running the same software. The software is a simple key-value store, mapping public keys to balances. If a public key does not exist in the database, we assume the balance of that public key is 0. Creating an account in such a system does not need any interaction, you just need to generate a new private key on your local machine, and whenever you want to know how much money you have (Which is 0 by default), you will just need to query one of those servers.

Transacting money in such a system is as easy as creating a message, in which you clarify who you are (I.e. your public key), how much money you are sending and whom you are sending it to (I.e. destination public key), and then signing the message with your private key. When those servers receive and read your message, they'll try to validate and process your transaction, and update the balance sheet accordingly.

Unlike our single letter, the signed messages also include a unique identifier, so that the servers can recognize if a transaction has already been processed and should not be processed again.

Suppose I buy lunch from you twice, for exactly the same price. You should get paid twice. Now suppose I buy it once and your computer sends my letter twice because it didn't hear back from the server. You should get paid once! In the first case I signed two orders with different numbers. In the second case the server sees the same number again. It had better remember that number along with the change in your balance. Otherwise what happens if the server goes to sleep between the two jobs?

Try sorting these receipts. The number in the first column identifies the order. How many lunches did you sell?

```
41   lunch   3
41   lunch   3
42   lunch   3
```

Those are the numbers from #trail(2, "acknowledgment")[our two Cs]! We can recognize a duplicate. Now let me send you two *different* orders that can’t both be honored.

Let's say we have Alice, Bob and Charlie in the network, each having 5 coins according to the balance sheet. Charlie creates two transactions, sending 3 coins to Alice in one, and sending 3 coins to Bob in the other. Obviously, the servers can only process one of those transactions and not both of them, since Charlie doesn't have sufficient funds. Which one of the signatures is fake? Neither!

This means the network will have two possible states after hearing those two transactions:

- State \#1 Alice: 8 - Bob: 5 - Charlie: 2
- State \#2 Alice: 5 - Bob: 8 - Charlie: 2

If Alice and Bob ask different servers and are both happy with the answers, Charlie may buy a product from both of them, effectively spending his coins twice. The problem arises due to the fact that the servers in our network cannot agree on the state. Some servers may stop in the \#1 state and some in \#2, and both states are indeed valid. This problem is known as the Double-Spending problem. Interestingly, we don't even care which transaction actually occurred first. We just want everybody to agree on which one to consider the first one!

The classic approach to solving the double-spending problem is to have a central authority deciding the order of transactions. Imagine writing two cheques for Alice and Bob, spending 3 of your coins on each one (While you only have 5). If they go to the bank and try to cash the cheques at the exact same time, the bank can put them in some order and reject the second one because of insufficient balance.

The main innovation behind Bitcoin was its creative solution to the Double-Spending problem, using something called Proof-of-Work. Its inventor, writing under the name Satoshi Nakamoto, described a decentralized way of "timestamping" transactions. Now what's the relationship between a timestamp and an annoying email?!

== Why would an email need work? <the-most-precious-spam-fighter>

Back in 1997, Adam Back, a British cryptographer and cypherpunk, proposed something called Hashcash. Hashcash was a method people could use to fight denial-of-service attacks (An excessive number of requests trying to bring a service down). The idea was to require users to solve a moderately hard puzzle before allowing them to use the service. The solution could also be used as a spam filter (Imagine recipients only accept a mail in their inbox when a solved Hashcash puzzle is attached to the mail). Hashcash was assuming that we can make the life of spammers much harder by requiring them to put significant computational resources into every email they send.

Let’s make our own puzzle with SHA-256. I’ll accept *any* output below a certain number. How much work do I have to do to check your answer?

```python
import hashlib


def h(inp):
    return int.from_bytes(hashlib.sha256(inp).digest(), "little")


NUM_VALUES = 1 << 256
THRESHOLD = NUM_VALUES // 1000000

MY_EMAIL = b"Hey, I'm not trying to spam you! :)"

i = 0
while True:
    if h(MY_EMAIL + i.to_bytes(8, "little")) < THRESHOLD:
        print("Nonce:", i)
        break
    i += 1

```

Imagine a fair die with 6 sides.

- If you want to get a 1, on average you'll roll the die $6 / 1 = 6$ times.
- For a number $lt.eq 2$, on average $6 / 2 = 3$ times.
- For a number $lt.eq 3$, on average $6 / 3 = 2$ times.
- For a number $lt.eq 6$, exactly $6 / 6 = 1$ time!

Let's assume our hash function behaves like a giant die for different inputs. As an example the SHA-256 hash function generates outputs between $0$ and $2^256 - 1$. In order to get an output below $theta$, you will need to try different inputs (Roll the die) an average of $2^256 / theta$ times. You can roll a hash function by "slightly" changing its input (In our Hashcash example, we append a small piece of data, called a nonce, to the original data and keep incrementing it until we get our desired output).

In our Hashcash example, we require the email sender to "work" approximately as much as running SHA-256 a million times on average! He might get very lucky and find the answer on his first try too. In fact for this particular email you should get `Nonce: 8100`. That's 8,101 attempts, since we started at zero. I can't tell you how many attempts someone actually made by looking at the winning nonce. Now how many times do I have to run SHA-256 to *_check_* his answer? Just once!

=== Chaining proofs of work <chaining-proofs-of-work>

Satoshi Nakamoto took advantage of an interesting fact about proof-of-work puzzles. After solving a proof-of-work puzzle, you can append some more data to the hash of the whole thing and try to solve the proof-of-work puzzle again for the new data.

Suppose we first find $"nonce"_0$ such that: $H \( "data"_0 \| "nonce"_0 \) < theta$. We then append $"data"_1$ to the hash of old data and find $"nonce"_1$ such that $H \( H \( "data"_0 \| "nonce"_0 \) \| "data"_1 \| "nonce"_1 \) < theta$

Here `|` means concatenation. Notice that although we were busy solving a puzzle for $"data"_1$, we have also done some extra work committing to $"data"_0$! Altering $"data"_0$ will almost certainly invalidate the first proof-of-work, and changing its hash in the second puzzle will almost certainly invalidate the second one too. Assuming that it takes 1 minute on average to find an appropriate nonce for a piece of data, altering $"data"_0$ requires us to solve 2 proof-of-work puzzles, spending on average two minutes of CPU time. The longer the chain is, the harder it becomes to alter older data.

== When two histories disagree <proof-of-work-on-financial-transactions>

Here is the idea: Let's solve proof-of-work puzzles on batches of transactions, and give priority to the valid chain that has the most accumulated work! If we apply the chaining trick here too, the older transactions will become harder and harder to revert. Let's see an example in code. We first define two functions which allow us to do proof-of-work on arbitrary pieces of data (aka "blocks"):

```python
THRESHOLD = NUM_VALUES // 100000

def is_valid_block(block: bytes):
    return h(block) < THRESHOLD

def mine(block: bytes):
    nonce = 0
    while True:
        if is_valid_block(block + nonce.to_bytes(8, "little")):
            return nonce.to_bytes(8, "little")
        nonce += 1
```

Our `is_valid_block` function simply checks if the hash of the block is below a threshold. It has absolutely no idea how much money Charlie has! In order to make a block's hash fall below the threshold, we introduce a function which tries adding different nonces to that piece of data and returns the nonce that satisfies the condition. Now let's chain some blocks which contain financial data together:

```python
block_1 = "Alice sent Bob 1 BTC, Charlie sent David 2 BTC".encode()
nonce_1 = (88356).to_bytes(8, "little")  # mine(block_1)
block_1_hash = h(block_1 + nonce_1)
if block_1_hash >= THRESHOLD:
    print("Block 1 invalid!")

block_2 = (f"Previous hash: {block_1_hash}, "
           "David sent Alice 0.5 BTC"
           ", Edward sent Charlie 0.2 BTC").encode()
nonce_2 = (275643).to_bytes(8, "little")  # mine(block_2)
block_2_hash = h(block_2 + nonce_2)
if block_2_hash >= THRESHOLD:
    print("Block 2 invalid!")

block_3 = f"Previous hash: {block_2_hash}, Nothing happened!".encode()
nonce_3 = (65352).to_bytes(8, "little")  # mine(block_3)
block_3_hash = h(block_3 + nonce_3)
if block_3_hash >= THRESHOLD:
    print("Block 3 invalid!")
```

As you can see, `block_1` and `block_2` contain transactions that happen in the network and in `block_3` nothing happened! Practically, those transactions should be structured data which contain real cryptographic signatures, but for simplicity we just assume strings. You can see that I've already found correct nonces and put them in the code for all these three blocks, but finding each of those takes on average about 100000 hash runs, so it requires computational "work".

Now here is the thing: try changing the contents of `block_2`. E.g. remove `, Edward sent Charlie 0.2 BTC`. If you rerun the code, you'll see that not only has block 2 been invalidated, its subsequent block which is block 3 has also been invalidated! Notice that Python *rebuilt* the text of block 3 using the new hash. If you had kept the old block 3 it would still pass its own puzzle, but its link would be pointing to the wrong block! So, in order to change the contents of block 2, you'll have to run the `mine` function on block 2 and also on block 3, and that's because the hash of block 2 has appeared in the contents of block 3. Now imagine the block "chain" has thousands of blocks and mining each block requires 1 minute of computation on average. Changing a block with 500 blocks on top of it requires 501 minutes of computational work on average. And what the hell do you think all the other miners have been doing during those 501 minutes?!

Here's one difference between our empty third block and a real Bitcoin block. Even a miner who includes no ordinary payments *must* put a special transaction first, the *_coinbase transaction_*. It can claim up to the block subsidy plus the transaction fees. The subsidy started at 50 BTC and halves every 210,000 blocks on Bitcoin's main network. The difficulty is normally adjusted every 2,016 blocks, aiming for an average of ten minutes per block. That's a target, not a timetable!

Now imagine two miners find a block `i` almost simultaneously. In one of them Charlie has paid Alice and in the other one he has paid Bob. Some miners may start working on top of the first one and some on top of the second one. Now if somebody finds a block `i+1` on top of the first one, assuming the same difficulty, which one of those two branches would you rather work on? Remember you are not going to get any money for your hard work if your block doesn't end up in the accepted chain!

Nodes follow the valid chain with the most accumulated proof-of-work. With most of the computational power following the rules, the more blocks get built on top of Alice's transaction, the less likely it becomes for Bob's version of the story to win. But don't forget the word *_valid_*. No amount of work will convince my node that Charlie can spend 6 of his 5 coins in the same history!

```
                   +--- pays Alice --- another block
last common block -+
                   +--- pays Bob
```

Imagine the upper two blocks arrived a second apart and the lower one took an hour. At equal difficulty the upper branch still counts for twice as much. We're adding up how much work we'd *expect* each puzzle to take, not how long someone says he spent on it.

Where did the word *_confirmation_* come from? Put your finger on the tip of the upper branch and walk backwards until you find Alice's payment. Count the blocks you touched, including the one with the payment. Two! A hundred computers sending me copies of that same tip won't give me a third confirmation. And if my computer is still following the lower branch, how many confirmations do I see for Alice's payment? None.

== Storing and undoing a block <vanilla-kv-stores>

Let's say your computer heard about Charlie's payment to Alice first. You've already subtracted 3 from Charlie's balance and added 3 to Alice's. Now the other branch wins, and in that branch Charlie paid Bob instead. Go ahead and process the payment to Bob. What the hell?! Charlie only has 2 coins!

Cover the last two rows. What has to happen between hearing about the other branch and paying Bob?

#table(
    columns: (46%, 18%, 18%, 18%),
    table.header([My copy of the ledger], [Alice], [Bob], [Charlie]),
    [Common starting point], [5], [5], [5],
    [Apply Alice’s branch], [8], [5], [2],
    [Undo Alice’s branch], [5], [5], [5],
    [Apply Bob’s branch], [5], [8], [2],
)

Before putting Bob's 3 coins in the books, we have to give Charlie his 3 coins back and take them away from Alice. So much for the idea that you never have to undo anything in a blockchain!

One of the most interesting parts of building a Bitcoin-inspired system is handling storage. If you look at Bitcoin Core, you'll notice it uses a simple persistent key-value (KV) database called LevelDB for keeping track of the unspent outputs.

Because of that, you need to learn how to safely update the state of the blockchain. Updates should be atomic (they either fully happen or not at all) and reversible (in case you need to roll back a block).

I've implemented this kind of system many times out of personal interest.

Let's try the most inefficient solution that comes to mind for our little balance sheet. Before doing anything, make a copy of the entire database!

```python
def apply_block(balances, payments):
    new = balances.copy()
    for sender, receiver, amount in payments:
        if amount <= 0 or new.get(sender, 0) < amount:
            raise ValueError("Invalid payment")
        new[sender] -= amount
        new[receiver] = new.get(receiver, 0) + amount
    return new


balances = {"Alice": 5, "Bob": 5, "Charlie": 5}
old = balances
balances = apply_block(balances, [("Charlie", "Alice", 3)])
print(balances)
balances = old
balances = apply_block(balances, [("Charlie", "Bob", 3)])
print(balances)
```

We got the exact two states we were talking about! Try putting both payments inside the same block, starting with `old`. If anything goes wrong even in the very last transaction, we never get to the assignment, and the original dictionary hasn't changed a bit. And undoing the whole block is as simple as changing a pointer!

Of course we are assuming a single program playing with some integers in RAM. We haven't solved the problem of someone pulling the plug on your computer in the middle of writing to a hard disk! But here is something to think about. If you have a billion entries and are only going to change 5 of them, how many of the old values do you really have to keep to be able to undo the changes? (What if one of the 5 keys didn't exist before?)

=== How do you undo something that didn't exist? <undo>

Let's say Alice receives 3 coins and immediately sends 1 to David. If I ask you to undo the two transactions, how much did Alice have before we started? If you wrote down her old balance every time she showed up, you may have overwritten 5 with 8. We need the balance *before the first change*! And David didn't even have an account. Is having an account with 0 in it the same as not having an account at all?

```python
def change(book, payments):
    before = {}
    try:
        for sender, receiver, amount in payments:
            if amount <= 0 or book.get(sender, 0) < amount:
                raise ValueError("Invalid payment")
            for name in (sender, receiver):
                if name not in before:
                    before[name] = book.get(name)
            book[sender] -= amount
            book[receiver] = book.get(receiver, 0) + amount
    except ValueError:
        undo(book, before)
        raise
    return before

def undo(book, before):
    for name, value in before.items():
        if value is None:
            del book[name]
        else:
            book[name] = value

book = old.copy()
log = change(book, [("Charlie", "Alice", 3), ("Alice", "David", 1)])
print(log)
undo(book, log)
assert book == old
```

`{'Charlie': 5, 'Alice': 5, 'David': None}`. We used `None` because it couldn't be anybody's balance. This little dictionary is an *_undo log_*. Try making Alice send 9 instead of 1, catch the `ValueError` and check `book` again. Now imagine undoing yesterday's block without undoing today's block first! Even with our imaginary coins, the order matters.

== I paid for lunch. Then the power went out. <crash>

Charlie pays Alice 3 coins. That’s order 41. What if my server goes to sleep just after saving Charlie’s new balance? Our beautiful undo log lived in RAM. It’s asleep too!

Start `crash.py`. My disk is a list. Pretend only this list survives when the function returns. Put Alice first, Bob second and Charlie last. What should the three numbers add up to?

// program: crash.py
```python
def pay(disk, stop):
    disk[2] -= 3
    if stop == "debit":
        return
    disk[0] += 3
    if stop == "credit":
        return
    disk[3].add(41)

for stop in ["debit", "credit"]:
    disk = [5, 5, 5, set()]
    pay(disk, stop)
    print(disk[:3], sum(disk[:3]), 41 in disk[3])
```

I got `[5, 5, 2]`, a total of 12 instead of 15. Three coins disappeared between Charlie's account and Alice's. Move the failure past the credit and I get `[8, 5, 2]`. All fifteen coins accounted for. Can I throw away the receipt now?

Charlie asks about 41. I can’t tell whether I paid Alice for 41 or for another identical lunch, 42. A fresh payment would fail because Charlie has only 2 left. “Insufficient funds” is a pretty annoying answer to get for an order that *succeeded*. Saving the receipt first is no better. Can you find the point at which the server will insist Alice has been paid when she hasn’t?

Draw two disks. On one write 41 on the receipt. On the other write 42. Cover the receipts with your thumb. If I send you order 41 now, should the two disks give me the same answer? This is why checking the total isn’t enough.

=== What if the receipt were the payment? <transaction-log>

Throw away the saved balances. Write one *_transaction log_* instead. An order is a number, a payer, a payee and an amount. For this one client the number is unique. We serve one request at a time and assume we’ve already checked who sent it. A retry must bring back the same order.

Here’s the entire bargain with our imaginary disk. We can lose the tail we’re still writing. Once the final marker is on it, the whole record survives, in order. Append this to the file:

Number Alice, Bob and Charlie `0, 1, 2`. The last item on disk might be `(41, 2, 0, 3)`. Can you spend those three coins? No. I haven’t finished writing! Look for the extra word `commit`. We throw an unfinished record away *before* appending anything else.

// program: crash.py
```python
def restart(log):
    balances = [5, 5, 5]
    receipts = {}
    if log and log[-1][-1] != "commit":
        log.pop()  # discard an unfinished tail
    for number, src, dst, amount, marker in log:
        if number not in receipts:
            balances[src] -= amount
            balances[dst] += amount
            receipts[number] = (src, dst, amount)
    return tuple(balances), receipts

def send(log, order, stop=None):
    number, src, dst, amount = order
    balances, receipts = restart(log)
    if number in receipts:
        return receipts[number] == (src, dst, amount)
    if not 0 < amount <= balances[src]:
        return False
    log.append(order)
    if stop == "before commit":
        return
    log[-1] += ("commit",)
    if stop == "before reply":
        return
    return True

lunch = (41, 2, 0, 3)
for stop in ["before commit", "before reply", "after reply"]:
    log = []
    answer = send(log, lunch, stop)
    before = restart(log)[0]
    retry = send(log, lunch)
    print(stop, answer, before, retry, restart(log)[0])
```

Stop the program in your head at each return. On the last trip let the reply get through and pull the plug immediately afterwards. I’ll be a particularly suspicious client and ask again even then. Cover the last column.

#table(
    columns: 3,
    table.header([Power fails], [On restart], [After retrying 41]),
    [Before commit], [`(5, 5, 5)`], [`(8, 5, 2)`],
    [Before reply], [`(8, 5, 2)`], [`(8, 5, 2)`],
    [After reply], [`(8, 5, 2)`], [`(8, 5, 2)`],
)

All three retries say `True`. In the first row the retry paid for lunch. In the other two it only looked up a receipt. Try `send(log, (42, 2, 0, 3))`. Same price, different order. Why is the answer `False`?

Now print `log`. Make a copy of the complete record with `log.append(log[0])`. What do you expect `restart(log)` to say? Try it twice. The payments start from five coins apiece *each time*. We don’t apply yesterday’s log to today’s balances.

One last trap. Send `send(log, (41, 2, 1, 3))`. It’s still numbered 41. Should the server say Bob has been paid? Look for the line that compares all three fields before it returns an answer.

Both changes or neither: *_atomicity_*. Once I’ve reported success you can unplug the machine and the payment will still be there: *_durability_*. We bought both by making a very strong assumption. A Python list doesn’t survive a real crash. Even writing a marker to a file doesn’t guarantee the preceding bytes reached the disk first. A real database has to enforce write ordering, flush data to stable storage and detect incomplete writes.

Why didn’t we use `undo`? After a crash I want the committed history *back*. When another branch wins, my disk can be perfectly healthy and my old block perfectly valid. Which history am I supposed to replay now?

=== Which particular coin? <coins-with-custom-locks>

Let's change what we put in the dictionary. A balance says “Charlie: 5.” A list of spendable outputs might say “this 3 and that 2.” Same total. Which particular piece did Charlie spend?

Bitcoin's way of accounting is weird and not so obvious. As a software engineer, you would expect a financial system like Bitcoin to have some kind of database that maps addresses to balances, just like the one we implemented. But that's not the case for Bitcoin. Bitcoin keeps track of its users' coins through a concept known as UTXOs. UTXO stands for *_Unspent Transaction Output_*.

Imagine I have received 5000 satoshis (A satoshi is one hundred millionth of a bitcoin) from someone in a single transaction output. I would like to give 3000 of them to Bob. Can I simply reduce the number 5000 to 2000 in the database? No! I have to spend the *_entire_* 5000 and create new outputs:

```
Input:  Output number 0 of transaction X   5000

Output number 0: For Bob                  3000
Output number 1: For myself               1900
```

Where did the remaining 100 go? That's the transaction fee! And why did I pay myself? For the very same reason that when you buy something with a banknote, the shopkeeper gives you some money back, instead of cutting your banknote into two pieces!

The key in our KV store can now be a pair of numbers, the transaction ID and the index of the output in that transaction. Remove one entry, add two new ones. If someone tries to spend the old output again, there is no such key in our database. You can also spend multiple outputs in a single transaction. Remember the coinbase transaction? That guy doesn't have to spend any previous outputs.

Suppose Bob already had an output worth 700 satoshis. His wallet can now show him 3,700. Where's the entry with 3,700 in it? There isn't one! His wallet found two outputs he can spend and added them up. To pay Alice 3,200 with a fee of 100 he can use both as inputs and get 400 back in a new output. Try undoing his payment on paper. Which two entries do you have to put back? Would knowing just the number 3,700 have been enough?

What stops somebody else spending Bob’s output? Try #lab("platform")[locks and payment channels] in the companion.

== The electricity bill for a block <making-proof-of-work-work-less>

What bothers me about proof of work is the electricity bill. In its August 2023 revision the Cambridge Bitcoin Electricity Consumption Index estimated that Bitcoin mining used about 95.5 TWh of electricity *in 2022*. That's an estimate for a year, not a meter reading for one payment! Dedicated chips called Application-Specific Integrated Circuits (ASICs) can do many more hashes per joule than a general-purpose CPU. Does that mean that the whole network consumes less electricity?

If I give you a machine that does twice as many calculations with the same amount of electricity, are you going to switch it off half the time? Or will you keep it running? Now imagine I gave the very same machine to *every* miner. Whose share of the total computing power doubled?!

== Proof of Stake <proof-of-stake>

Imagine a box of tickets. You get one ticket for each coin you lock up as a stake. We’ll draw one ticket to choose a proposer. What did that save us, and what did it leave undecided?

What if we completely forget about solving PoW puzzles and simply perform an election between the stakers? The more you stake, the more chance you will have to win the next block. In order to perform such a lottery in a computer, you will need some *_source of randomness_*. Let's suppose we have a source of randomness which gives us uniformly distributed values $0 lt.eq r < 1$.

Assuming we have $n$ stakers with stakes $S_1 \, S_2 \, dots.h \, S_n$ in some agreed upon order, where $S_T$ is the sum of all staked amounts, we know that $S_1 / S_T + S_2 / S_T + dots.h + S_n / S_T = 1$. Thus, if we put these fractions beside each other on a ribbon, the length of the ribbon will become 1. Now if we mark the corresponding location of $r$ on the ribbon, it will go inside one of the stakers' pieces (If it's exactly on a border we'll give it to the guy on the right). We can consider that staker to be the one who is able to generate the next block!

E.g. if Alice, Bob and Charlie have staked 5, 3 and 2 coins respectively, Alice will get anything below 0.5, Bob will get 0.5 up to but not including 0.8, and Charlie will get the rest. In this example we can even forget about floating point numbers altogether and simply ask for a random digit from 0 to 9!

```
|  0   1   2   3   4  |  5   6   7  |  8   9  |
|        Alice        |     Bob     | Charlie |
```

Suppose we all got 5. We know whose turn it is to *propose* a block. Did we agree on what to do if Bob goes to sleep, or sends two different blocks to two groups of people? A lottery alone isn't a consensus protocol!

The million dollar question in this method is, who decides the value of $r$? Obviously, we don't want to rely on a single party to decide the random number $r$ for the whole network. The members of the network cannot verify if the number provided by the centralized entity is indeed random, or if it has been purposefully chosen in a way to maximize his own profit.

An interesting method for deciding the random number here is by using a hash function. If you divide the output of our hash function by $2^256$, you'll get a fraction between 0 and 1 (Not including 1). The input given to the hash function can be obtained from the blockchain itself! We can use the hash of the last block to get the random value $r$ used to elect the winner of the next block!

Unfortunately, there is a problem with our method. Imagine Charlie is elected to produce block $n$. How many different valid blocks could he have made? Even the order in which he puts two independent transactions in the block will affect the hash. Now if one of the two orders happens to elect Charlie again and the other one elects Alice, which order do you think Charlie will prefer?!

Isn't this familiar? That's very similar to what we were doing in Proof-of-Work! The more different versions of the block we have time to consider, the more chances we get in the next lottery. We can claim that our proposed PoS algorithm is still a PoW in its heart!

If we somehow take this power from Charlie, and only give him a single chance to participate in generating the random number, we might be able to do better.

=== A lottery without a referee <trust-me-its-random>

Let's get back to our example with 10 digits. Alice, Bob and Charlie each pick a digit, then we add up the 3 digits and take the remainder of dividing the result by 10. Assuming even one of them has picked his digit uniformly at random, independently of the other two, how random will the result be?

Imagine the other two digits add up to 7. As our honest guy goes from 0 to 9, the result goes through 7, 8, 9, 0, 1, 2, 3, 4, 5 and 6. Every possible answer appears *_exactly once_*!

Unfortunately, if Alice says 3 and Bob says 4 before Charlie has picked his number, Charlie will be more than happy to say 1 and win the lottery! What if we ask each of them to write down his digit on a piece of paper, put it in an envelope, seal it and put it on the table? Once we have all three envelopes on the table, we open them and do our summation.

Now, how can we put a number in an envelope on the internet? I want you to have the envelope, so that I won't be able to change my mind, but at the same time I don't want you to be able to open it until I give you permission!

By the way, we are only discussing the election part of the problem. Even after electing a guy, the rest of the network has to check his block, agree on a history and decide what to do if the guy simply goes to sleep!

=== What a hash promises <its-time-to-commit>

Now you probably have some intuition on how cryptographic hash functions work (If you are convinced that the Proof-of-Work algorithm really works). But it's also good to know some of the properties we expect a cryptographic hash function to have:

+ Collision-resistant: It's hard to find a pair of *_different_* $x$ and $y$ where $H \( x \) = H \( y \)$.
+ Preimage-resistant: Given a hash output $y$ of an unknown random input from a large space, it's hard to find $x$ where $H \( x \) = y$.
+ Second-preimage-resistant: Given $x_1$, it's hard to find a different $x_2$ where $H \( x_2 \) = H \( x_1 \)$.

Besides generating proofs of work, there are other interesting things you can do with hash functions. You can use one to *_commit_* to a secret value, and reveal it later. Before opening our 3 envelopes, let's play a much more interesting game with only 2 of them.

== Rock, paper, scissors by mail <cryptographic-games>

A useful example is when you want to play Rock/Paper/Scissors with your friend over the phone. You can agree to shout out your choices simultaneously, but there is always the chance that your friend may hear your choice and make his choice based on that, always winning the game. What if you guys want to play Rock/Paper/Scissors over physical letters? It'll become much harder to prevent cheating! Cryptographic hash functions come in handy here:

+ Alice chooses her option $a$, but instead of revealing $a$ (One of `R`, `P` and `S`), she reveals $H \( a \)$.
+ Just like Alice, Bob chooses $b$ and reveals $H \( b \)$.
+ Now both Alice and Bob have committed to their choices, so they can reveal them.
+ They both check if their opponent's choice matches the committed value.
+ If everything is alright, the winner is determined according to $a$ and $b$.

There is a problem with this approach. Since the options are very limited, both Alice and Bob can calculate a table of all 3 possible choices and their respective hashes. Then they'll be able to know their opponent's move based on the committed value. We can prevent this by introducing an extra random value appended to the input of the hash function. Let's call it a _salt_. Unlike the salt you may have seen stored beside a password hash in a database, this one must be kept *_secret_* until it's time to open the envelope.

Now there are two things we want from our envelopes. I shouldn't be able to figure out what's inside yours, and you shouldn't be able to give me two different ways of opening it. The first property is called *_hiding_* and the second one is called *_binding_*. For our little game we'll use SHA-256 with 16 fresh random bytes per move. We'll also put the name of the player in there, so that Bob can't just send Alice a copy of her own envelope!

Save this as `choose.py`. The following Python code will let you generate commitments for participating in a cryptographic Rock/Paper/Scissors game:

```python
import secrets, hashlib

def commitment(name, choice, salt):
    data = name + ":" + choice + ":" + salt
    return hashlib.sha256(data.encode("ascii")).hexdigest()

name = input("Name? (Alice/Bob) ")
choice = input("Choice? (R/P/S)")
if name not in ("Alice", "Bob") or choice not in ("R", "P", "S"):
    raise ValueError("Invalid name or choice")

salt = secrets.token_hex(16)

commit = commitment(name, choice, salt)

print("Salt (Reveal it later!):", salt)
print("Commit:", commit)

# Reveal choice and salt later
```

Send only the `Commit` line for now! After both you and your opponent have got each other's commitments, you may reveal your choices and respective salts. The following Python code may be used for finding the winner (Save it in `reveal.py` with the imports and just the `commitment` definition from above):

```python
alice_commit = input("Alice commitment? ")
bob_commit = input("Bob commitment? ")

def reveal(name, saved):
    choice = input(name + " choice? ")
    salt = input(name + " salt? ")
    if choice not in ("R", "P", "S"):
        raise ValueError(name + " has made an invalid move!")
    if commitment(name, choice, salt) != saved:
        raise ValueError(name + "'s envelope doesn't match!")
    return choice


alice_choice = reveal("Alice", alice_commit)
bob_choice = reveal("Bob", bob_commit)

if alice_choice == bob_choice:
    print("Draw!")
elif alice_choice + bob_choice in ("RS", "SP", "PR"):
    print("Alice wins!")
else:
    print("Bob wins!")
```

For our lottery, simply do the same thing with the digits and add them together modulo 10 after checking all 3 commitments. Make sure everybody has the same 3 envelopes before opening any of them.

Have we solved the problem? Well, Charlie opens the first two envelopes, does a little addition in his head and figures out that he isn't going to win. "Sorry guys, I seem to have lost the key to my envelope!" What are you going to do now? If you repeat the lottery you have given him a second chance. If you wait for him, you might be waiting forever! Remember the smart contracts we were talking about? How about asking each player to deposit some money in a contract before playing, and lose it if he doesn't open his envelope in time? Even then, how much is winning the game worth to Charlie?!

== Twenty guesses and a Merkle tree <committing-to-a-set-of-values>

Not only can you commit to a single value, but you can commit to multiple values, and later prove the existence of a certain value in the set. Here is a silly cryptographic game where committing to a set of values might be useful. Imagine I have chosen a number between 0 and 1000, and I want you to make 20 guesses on what my number is. You may take 20 random guesses and commit to them by taking the hash of a comma-separated string containing all of your guesses and a random salt. I can then tell you my number, you can reveal your guesses and the salt and I can check:

+ If you really have only chosen 20 numbers, and not more (Just split the comma-separated string by `,` and check its length, accounting for the salt)
+ If your guess list includes my number

Now, there is a problem. What if the guess list is very large? (Imagine millions of numbers, and of course a much bigger range to choose from!) You have to reveal all of your guesses, otherwise I can't check if your commitment matches your numbers. Is there any way you can prove the existence of a certain number in your list, without revealing all the other numbers you have in the list? (Both for privacy and performance reasons.) There is!

Can I convince you about the contents of a single envelope without mailing you the entire pile? Try grouping the envelopes into pairs!

#plate("merkle.svg", 76%)[Counting from 0 on the left, look at guess number 2. You'll need the hash of its neighbor, number 3, and one hash for the whole left half of the tree.]

Let's play with 4 guesses for now. Take the hash of each guess together with its own random salt. Now put the hashes beside each other two by two and take the hash of each pair. Keep doing this until you have a single hash. This is called a *_Merkle tree_* and that last hash, the root of the tree, is the only thing you give me before I tell you my number.

```python
import hashlib, secrets

def leaf(guess, salt):
    data = b"L" + guess.to_bytes(2, "big") + salt
    return hashlib.sha256(data).digest()

def parent(left, right):
    return hashlib.sha256(b"P" + left + right).digest()

guesses = [17, 91, 42, 301]
salts = [secrets.token_bytes(16) for i in range(4)]
a, b, c, d = [leaf(x, s) for x, s in zip(guesses, salts)]
root = parent(parent(a, b), parent(c, d))
```

Now I tell you that my number was 42. You shout "I knew it!" and tell me it was your guess number 2 (Starting from 0). How are you going to convince me?

```python
# The only things you send me for this position
my_salt = salts[2]
neighbor = d
other_half = parent(a, b)

# My calculations
my_leaf = leaf(42, my_salt)
right_half = parent(my_leaf, neighbor)
print(parent(other_half, right_half) == root)
```

You didn't even tell me your first two hashes separately! Now imagine the tree had $2^20$ leaves. I would only need one neighbor per level, i.e. 20 hashes, to get all the way up to the root. Remember the question we had about Plasma Cash? A whole block can be represented by a single root, and I can ask you for the path corresponding to my coin. That path proves inclusion under this particular root. It doesn't magically give me missing data or prove that every transfer of the coin was valid.

Notice the `L` and `P`. I don't want a pair of hashes to be mistaken for a guess! We also have to agree on the shape of the tree beforehand. E.g. for our game with 20 guesses we can use a tree with 32 leaves, require exactly 5 neighbors and only accept positions 0 to 19. I'll use the bits of the position, starting from the least significant one, to decide whether to put each neighbor on the right (0) or on the left (1). Just giving me a path of arbitrary length to a hash doesn't prove that you had only 20 chances! And proving one guess is there doesn't tell me if all the others are different from each other. We're committing to an ordered list.

// example: making-things-hard

== Two painters and Diffie–Hellman <diffie-hellman>

Alice wants Bob to paint his door exactly the same color as hers. She has a little card with a sample of the paint on it. Guess who's going to carry it to Bob! Can we arrange for our nosy postman to see the card only through colored filters?

Give the frame two slots. Alice slides her filter into one of them and sends the card to Bob. Bob slides his into the other slot and sends the whole thing back. Now Alice can pull out *her* filter without disturbing Bob's. Off it goes to Bob again.

*First job: deliver something.* Watch the postman's three trips.

#plate("color-slides.svg", 100%)[Read the pictures from left to right. The three in the middle are the postman's three trips. Follow the tabs: $a$, both, $b$. Only when Bob pulls out the last filter does he see Alice's yellow.]

Of course the postman could pull the filters out too! I'm only interested in the order in which we did things. Alice put her filter in first and took it out first. Now try this with actual paint. How the hell am I supposed to take the blue back out of a can of green paint?!

Here's a much more interesting problem. Neither of them has painted a door yet. They don't care *which* color they end up with, as long as the doors match. Can they make the same paint without ever sending a sample of the finished color?

Start each of them off with one spoonful of the same yellow paint, $g$. Everybody knows which yellow, including the postman. Alice has two spoonfuls of a blue she picked privately, $a$. Bob has two of his own red, $b$. Each mixes *one* spoonful of their own paint into the yellow. Now exchange the cups. What would you do with the spoonful you have left?

*Second job: agree on something.* Which color did neither painter send?

#plate("paint-exchange.svg", 100%)[Follow the green cup $A$ from Alice to Bob and the orange cup $B$ from Bob to Alice. The dotted lines show the spoonfuls they kept. Cover up the bottom two cups. What went into each one?]

Alice adds blue to Bob's orange. Bob adds red to Alice's green. Each now has one spoonful of yellow, one of blue and one of red. Same ingredients, same quantities, different order. Nobody had to take anything out! And neither of the two cups the postman carried contained the final color $K$.

=== Agreeing on a number <agreeing-on-a-number>

The paint explains why the two answers agree. It tells us nothing about how hard it is for the postman to make the same color. Let's replace the paint with numbers and see how *_Diffie-Hellman key exchange_* works.

Alice and Bob publicly agree on a prime number $p$ and a base $g$. Mixing in your own color now means raising a number to your secret power and taking the remainder modulo $p$. Alice picks a secret number $a$ and sends Bob $A = g^a med mod med p$. Bob picks a secret number $b$ and sends Alice $B = g^b med mod med p$. Now follow the crossing arrows again. Alice raises $B$ to the power of $a$, and Bob raises $A$ to the power of $b$. Why do they get the same remainder?

$ \( g^b \)^a = g^(b a) = g^(a b) = \( g^a \)^b $

```python
p, g = 23, 5
a, b = 6, 15
alice = pow(g, a, p)
bob = pow(g, b, p)
print(alice, bob)
print(pow(bob, a, p), pow(alice, b, p))
```

Put the numbers on the drawing. The postman carried $A = 8$ and $B = 19$. The two cups at the bottom both say $K = 2$! Of course in our example the postman can try all the numbers on a piece of paper. In practice, with appropriately chosen large parameters, we assume calculating the shared value from the two public values is very difficult. We can derive an encryption key from the result.

You might remember that our postman was not only nosy, he could also write letters! What's stopping him from doing one key exchange with Alice and a separate one with Bob? Nothing in the above algorithm. That's why knowing *_who_* you are exchanging keys with is still important.

For two more uses of arithmetic with remainders see #lab("making-things-hard")[cycles and the mailbox] and #lab("stealth-addresses")[a fresh address].

== A computer made of equations <do-my-computation>

I can show you that one of my guesses was 17 without showing you the other 19. What if I want to convince you that the sum of two of my guesses is 17 without telling you *either one*? Even opening just two envelopes would be giving away too much!

Remember those two guesses that were supposed to add up to 17? On a piece of paper I can write `a + b = 17` without telling you what `a` and `b` are. Writing it down is ridiculously easy. Convincing you that the numbers in my two sealed envelopes actually satisfy that equation is a different story. Let's do the easy part first. Can I write down an entire *program* this way?

I have always been very curious about different ways we can write programs. Object Oriented, Functional, imperative and so on, all require different kinds of thinking, and it was always exciting for me to learn new languages that introduce a new kind of thinking. For years I had been out of languages that were truly introducing a completely new concept, but R1CS is one of the most interesting ways you can program stuff.

R1CS doesn't actually give you a set of instructions to write your program with, it is not a language at all. It's a way you can specify the computation you desire, by giving someone a bunch of math equations to solve. You don't even care how he solves them, as long as all of the equations hold true!

R1CS, short for Rank-1 Constraint System, is a system of equations in which each equation has the form $A times B = C$. Each of the 3 guys can be a sum of variables multiplied by constants, plus a constant. E.g. $\( 2 x + 3 y - 1 \) times \( z + 1 \) = 4 x$ is fine. All our calculations are done in a finite field.

Put `[1, a, b, c]` in a row. To pick out `a` we can take its dot-product with `[0,1,0,0]`. To pick out `1-a` use `[1,-1,0,0]`. A third row of all zeros will give us zero. So three rows are enough to describe `a * (1-a) = 0`. Where does the 1 in the name come from? Expand the product of those two dot-products. The table of coefficients of the products of variables is made by multiplying every number in one coefficient row by the entire other row. All its rows are multiples of a single row!

Imagine I give you the following equations and ask you to find all possible $a$, $b$ and $c$ values that satisfy all the equations at the same time.

+ $a times \( 1 - a \) = 0$
+ $b times \( 1 - b \) = 0$
+ $a times b = c$

If a product in our field is zero, one of the two factors has to be zero. (Remember why we didn't use arithmetic modulo 256?) So each of the first two equations leaves us just two possibilities, zero and one. Knowing the different possible values for a and b we can write a table for it.

#table(
    columns: 3,
    table.header([a], [b], [c],),
    [0], [0], [0],
    [1], [0], [0],
    [0], [1], [0],
    [1], [1], [1],
)

You can see that the table is identical to that of a logical AND gate. We can do OR gates too, the last constraint needs to be:

$ \( 1 - a \) times \( 1 - b \) = \( 1 - c \) $

You might think that you can't do much by simply multiplying and adding variables together, but remember how much stuff we built using only a single kind of gate in the first chapter! We can represent any finite circuit this way. For our CPU, we can even put a copy of the circuit for each clock cycle beside the previous one, and use the same variables for the outputs of the registers of one and the corresponding inputs of the next. Of course you have to tell me how many clock cycles you want before I start writing the equations!

For more wires try the #lab("extra-wires")[bit and zero tests]. For the private AND gate you can go straight to #trail(5, "how-can-i-prove-that-i-know-something-without-telling-you-what-it-is")[the three checks]. The next two experiments take a separate trip through interpolation.

== Computer programs inside polynomials <computer-programs-inside-polynomials>

Remember the 3 equations we wrote for our AND gate? Let's ask the person who solved the equations to write down the 3 numbers he has multiplied on the left hand side, the 3 numbers he has multiplied them by, and the 3 results we expect him to get. Let's say he claims to have found a solution with $a = 1$, $b = 0$ and $c = 0$:

#table(
    columns: 4,
    table.header([Equation], [Left], [Right], [Result],),
    [1], [1], [0], [0],
    [2], [0], [1], [0],
    [3], [1], [0], [0],
)

Now instead of a table I would like to have a function which I can give the row number to and get back the corresponding number in a column. You might say, well, isn't that the very definition of an array?! Yes! But I want my function to be a *_polynomial_*. Why bother? I want to do something very silly. Instead of multiplying all the entries of the two columns one by one, I'd like to multiply the two columns themselves and see whether the answer agrees with the last column at all our row numbers.

Let's try to design a function that gives us the first number when we give it 1, but gives us zero at 2 and 3. What happened to our good old $\( x - 2 \) \( x - 3 \)$? It's zero at 2 and 3 already! How much is it at 1? It's 2. Divide it by 2 and multiply it by the first number and you are done! Now do the same thing for the other two numbers and add all three polynomials together. This method is known as Lagrange interpolation.

```python
def column(values, x):
    a, b, c = values
    half = 10  # 2 * 10 = 1 modulo 19
    first = a * (x - 2) * (x - 3) * half
    second = -b * (x - 1) * (x - 3)
    third = c * (x - 1) * (x - 2) * half
    return (first + second + third) % 19


def difference(a, b, c, x):
    left = column([a, b, a], x)
    right = column([1 - a, 1 - b, b], x)
    result = column([0, 0, c], x)
    return (left * right - result) % 19


for c in [0, 1]:
    print([difference(1, 0, c, i) for i in [1, 2, 3, 4]])
```

```
[0, 0, 0, 7]
[0, 0, 18, 4]
```

Oops! Why the hell didn't we get a zero for the 4th number even in the first case? Well, did we have a 4th equation?! In the second case we lied about the output of the AND gate. Notice how the 3rd equation is complaining about it by giving us a $- 1$ (Which is 18 in our math).

Let's account for that 7. At 4 the three little recipes for picking out rows 1, 2 and 3 give us 1, −3 and 3. So the left column `[1, 0, 1]` gives us 4 and the right column `[0, 1, 0]` gives us −3. Their product is −12, i.e. 7 modulo 19. But if you multiply the entries of the two columns *first*, you get `[0, 0, 0]`, whose polynomial gives you zero everywhere! Interpolating the products and multiplying the interpolations only have to agree at the rows we started with.

Now we can say something very interesting about our little program. The result is correct if and only if the polynomial calculated by `difference` is divisible by $\( x - 1 \) \( x - 2 \) \( x - 3 \)$, without any remainder. Why? Because a polynomial having a root at $i$ is divisible by $x - i$. We have converted the problem of checking a whole bunch of multiplications into a single polynomial divisibility problem!

We still have a long way to go before being able to build a general-purpose zero-knowledge proof system. E.g. if I let you give me 3 arbitrary polynomials, you can give me 3 zeros and I'll be more than happy with the result of my division! The polynomials have to be tied to the very same values of the variables in the very same program. And giving me the polynomials themselves can reveal the values you used.

== How can three people share a secret? <secret-sharing>

*Start a separate file,* `shares.py`. We'll borrow the idea of interpolation for a different job. The 19 lockers in this game have their own arithmetic. Don't replace `P` in `trust.py`!

Before throwing away `column`, try something for me. Give it three numbers and ask it for the value in row number 0. What the hell is row number 0?! We didn't have such a row. But the polynomial has an answer for it anyway!

Remember that piece of chocolate? I've hidden it in one of 19 lockers numbered 0 through 18. I'm going to give five friends one envelope each. Any three of them should be able to find my chocolate. If only two show up, opening both envelopes shouldn't even help them decide which locker to try first.

Let's work backwards. I'll put the locker number $s$ in row number 0. Pick two more numbers $a$ and $b$ and make the polynomial $f(x) = s + a x + b x^2$, doing everything modulo 19. Give friend number 1 the pair $\( 1 \, f(1) \)$, friend number 2 the pair $\( 2 \, f(2) \)$ and so on. Each pair is called a *_share_*. Who should get the share with $x = 0$?

```python
from secrets import randbelow
from itertools import combinations

P = 19

def share(s):
    if not 0 <= s < P:
        raise ValueError("No such locker")
    a, b = randbelow(P), randbelow(P)
    return [(x, (s + a*x + b*x*x) % P) for x in range(1, 6)]
```

For once, I'll tell you the random numbers. Suppose I picked 2 and 5, and put the chocolate in locker 7. Here are the envelopes, along with two other ways I could have filled them:

#table(
    columns: 6,
    table.header([Locker], [Friend 1], [Friend 2], [Friend 3], [Friend 4], [Friend 5]),
    [7], [*14*], [12], [*1*], [0], [9],
    [10], [*14*], [11], [*1*], [3], [17],
    [4], [*14*], [13], [*1*], [16], [1],
)

Put yourself in the shoes of friends 1 and 3. I made the second row by adding $\( x - 1 \) \( x - 3 \)$ to my polynomial, and the third one by subtracting it. What's the value of the thing I added at *your* two positions? Zero! And at my position? Three!

Can we get *every* locker number this way? Yes! Multiply that little polynomial by any number you like before adding it. Since 3 has an inverse, the 19 multiples of 3 give us all 19 answers. For any two different friends $i$ and $j$ the trick works just as well. The corresponding number at zero is $i j$, which can't be zero in our field.

It's important that the answers aren't just *possible*. For each proposed locker there's exactly one polynomial of degree at most two going through that locker at 0 and the two readings. Two different such polynomials would have a nonzero difference of degree at most two with three roots! So for *each* locker exactly one of the $19 times 19$ equally likely pairs of coefficients gives those readings. If you already suspected locker 7, you still have exactly the same reason to suspect it. That's why I let even `b` be zero, and why I pick both numbers independently and afresh every time.

Now let friend number 5 in. We have three rows again, except that they aren't necessarily numbered 1, 2 and 3. Let's write `column` for arbitrary row numbers, and only calculate its value at zero. For the contribution of friend 1, I want a polynomial which is 0 at 3 and 5 and 1 at 1. Take $\( x - 3 \) \( x - 5 \)$ and divide it by its value at 1. At zero that's $15 \/ 8$, i.e. 9 in our field. Do the same for the other two guys:

```python
def recover(trio):
    if len(trio) != 3 or len({x for x, y in trio}) != 3:
        raise ValueError("I need three different friends")
    result = 0
    for x, y in trio:
        if x not in range(1, 6) or y not in range(P):
            raise ValueError("Bad share")
        weight = 1
        for u, v in trio:
            if u != x:
                weight = weight * (-u) * pow(x - u, -1, P) % P
        result += weight * y
    return result % P

print(recover([(1, 14), (3, 1), (5, 9)]))
friends = share(7)
answers = [recover(group) for group in combinations(friends, 3)]
print(answers)
assert answers == [7] * 10
```

Run `python3 shares.py` with both pieces above. I got 7, followed by ten more 7s! For the first calculation the weights are 9, 13 and 17. Check $9 times 14 + 13 times 1 + 17 times 9$ modulo 19 on paper. `pow` with that −1 gave us the inverse we needed for each division.

Here's a way of checking those three weights without knowing where I put the chocolate. Suppose the polynomial was just 1. We'd get three 1s, so our weights had better add up to 1. They do! $9 + 13 + 17 = 39$, which is 1 in our field. Now try the polynomial $x$. We get $9 times 1 + 13 times 3 + 17 times 5 = 133$, i.e. zero. Try $x^2$. We get 551, again zero. So when we add up the weighted answers for $s + a x + b x^2$, which of the three terms survives?

This is *_Shamir's secret sharing_*. Try making it a two-out-of-five game. Which term of the polynomial would you leave out? And if a friend puts a perfectly legal but *wrong* number in his envelope, how would the other two know? Our little program assumes an honest dealer, private delivery and genuine shares. Use it for imaginary chocolate!

Isn't this the same thing as requiring three signatures out of five? Imagine using the envelopes to back up the key to our shop. Once we put the key back together, whoever keeps a copy can use it again tomorrow, all by himself. With a three-out-of-five multisignature the shopkeepers each have their *own* key. Getting three signatures for today's payment doesn't give me three signatures for tomorrow's payment.

== Proving knowledge without revealing it <how-can-i-prove-that-i-know-something-without-telling-you-what-it-is>

*Return to* `trust.py`. Put the lockers aside. We're starting a different experiment: what can I convince you of without handing you the answer?

The three friends got together and learned the secret. Now I'd like to do almost the opposite. Can I convince you that I know a secret and let you go home *without* it? Let's go back to our AND gate and solve a much smaller problem directly, without using the result of `difference`.

Imagine I tell you that I know two bits which when ANDed together give me a 0. I would like to prove this to you without telling you which of the 3 possibilities I have in mind. The 0 is public, the values I put in the wires in order to satisfy the equations are called a *_witness_*. Of course proving such a thing to you is very stupid since you yourself can instantly come up with a witness too!

Let's pick a much more interesting problem. I give you a point $D$ on our elliptic curve and claim that I know a number $d$ such that $D = d G$. Does this sound familiar? We have already played this game in the section on signatures!

Let's play the interactive version of the game again, with the public key `D` we generated when #trail(5, "signing-a-letter")[signing a letter]. This time let's allow our random numbers to be anything from 0 to $N - 1$, including 0. I give you $R$, you pick a random $e$ independently of what I gave you, I give you $s = \( r + e d \) med mod med N$, and you check if $s G = R + e D$.

Now imagine you have recorded our entire conversation and would like to show it to a friend to convince him that you have actually talked to me. Unfortunately, your friend is a programmer. He writes the following program:

```python
def imaginary_conversation(D):
    e = secrets.randbelow(N)
    s = secrets.randbelow(N)
    R = s * G + (-(e * D))
    return R, e, s

R, e, s = imaginary_conversation(D)
print(s * G == R + e * D)
```

He has generated a perfectly valid conversation without even knowing my private key! How can he get away with it? He is doing things in the wrong order. If he had to talk to you in real time, he would have to tell you what $R$ is *_before_* hearing your question.

But look at the result. For any particular question $e$, the real $s$ is just a uniformly random number $r$ shifted by a constant $e d$ modulo $N$ (Remember our lottery?). And once you have $e$ and $s$, there is only one possible $R$. So even the probability of getting each possible conversation is exactly the same in both cases!

This is the idea behind *_zero knowledge_* in this example. Whatever you, an honest person asking random questions, got to see during the proof, you could have generated yourself without my help. Yet when you get to choose the question after hearing my first answer, you can be convinced that I know something you don't! Don't confuse this game with the signature we made out of it. In the signature, you don't get to choose $e$ yourself. It has to be the hash of some very specific data including $R$.

== A private AND gate <lets-hide-the-wires>

But I cheated a little bit. I promised you a proof about a program, and ended up proving that I know a single number! Let's get back to our AND gate. This time, before you tell me what to calculate, I'll put each of the two bits in a separate envelope and give you the envelopes. Now ask me to AND the contents of the envelopes and tell you the answer. How would you check my answer without opening the envelopes?

We'll need a very special kind of envelope, called a *_Pedersen commitment_*. Let's pick another point $H$ on our curve, for which neither of us knows how many copies of $G$ were added together to get it. To put the number $x$ in an envelope, I pick a fresh random number $r$ and give you the point:

$ X = x G + r H $

Notice that even if $x$ is a single bit, adding that random point completely hides it. And here is the lovely feature of our new envelopes. Add two envelopes together. You have an envelope containing the *_sum_* of the two numbers inside, with the sum of their random numbers as its randomness! You can even multiply an envelope by a constant. What part of our R1CS equations can't we do yet?

Yes, multiplying the contents of two envelopes together. Let's say our equation is $x y = z$ and the corresponding envelopes are $X = x G + r H$, $Y = y G + s H$ and $Z = z G + t H$. All the numbers we put inside the envelopes are now calculated modulo $N$, the order of the group, not 19. As before, we assume an honest verifier who asks a fresh uniform question after receiving the first messages. The public points must be valid elements of our group, and we assume nobody knows the relation between the two generators. All the points in our little program will be made locally.

Multiply both sides of the equation for $Y$ by $x$:

$ x Y = x y G + x s H = z G + x s H $

We are almost there! Just add $\( t - x s \) H$ and we have $Z$. So I have to convince you that I know 3 numbers $x \, r \, u$ such that:

$ X = x G + r H quad quad Z = x Y + u H $

Where $u = t - x s$. Remember the little game we just played? Let's play it twice, simultaneously, using the *_same_* question and the *_same_* answer for the variable $x$ in both equations.

```python
# A point with x coordinate 1, i.e. y squared is 8.
H = Point(1, pow(8, (P + 1) // 4, P))
assert H.is_valid()

def rand():
    return secrets.randbelow(N)

def envelope(x, r):
    return x * G + r * H

def begin(x, r, s, t, Y):
    u = (t - x * s) % N
    i, j, k = rand(), rand(), rand()
    first = i * G + j * H
    second = i * Y + k * H

    def answer(e):
        return (i + e*x) % N, (j + e*r) % N, (k + e*u) % N

    return (first, second), answer

def check_product(X, Y, Z, points, e, answers):
    first, second = points
    a, b, c = answers
    return (a * G + b * H == first + e * X and
            a * Y + c * H == second + e * Z)
```

By the way, since $P$ gives a remainder of 3 when divided by 4, we can use this trick to find a square root of 8. Square the result and check! `answer` is a function that stays with me. I only send you the two points. Later on you send me your question and I send you the 3 numbers `answer` returns. Just like in our signature example, never answer a second question with the same random numbers.

Substitute `a = i + e*x` and `b = j + e*r` into the first check. The result is `i*G + j*H + e*(x*G + r*H)`, i.e. `first + e*X`. Now do the same thing with `a` and `c` in the second one. Notice that I wasn't allowed to give a different `a` the second time!

Now, we have 3 multiplications to check, not one! Otherwise I could have put 2 and 0 inside my envelopes and given you 0 as the result of ANDing two *_bits_*. How do you get an envelope containing $1 - x$ without knowing $x$? Subtract $X$ from $G$! And for the numbers that everybody is allowed to see, we'll simply use 0 for the randomness.

```python
# My side of the table
x, y = 1, 0
r, s = rand(), rand()
X, Y = envelope(x, r), envelope(y, s)
z = x * y

p1, f1 = begin(x, r, -r, 0, G + (-X))
p2, f2 = begin(y, s, -s, 0, G + (-Y))
p3, f3 = begin(x, r, s, 0, Y)

# You have received X, Y, z, p1, p2 and p3
e = rand()  # Your question

# My answers
a1, a2, a3 = f1(e), f2(e), f3(e)

# Your side of the table
zero = 0 * G
assert z in (0, 1)
print(check_product(X, G + (-X), zero, p1, e, a1))
print(check_product(Y, G + (-Y), zero, p2, e, a2))
print(check_product(X, Y, z * G, p3, e, a3))
```

You should get 3 `True`s. Try changing `z` from 0 to 1 just before the last check! Unless you managed to pick 0 out of $N$ possible questions, the last check will fail. And just like the previous game, if you knew the question beforehand, you could pick the 3 answers at random and calculate `first` and `second` backwards, without having to know the contents of the envelopes. Accept the result only if *all three* checks pass. By the way, if I tell you the output of the AND gate is 1, how many possibilities do you have left for the two inputs? Just one! Zero knowledge doesn't hide what the answer itself has already told you.

*What did we actually check?*

Now how many lines of Python did we write in order to convince someone that we have correctly executed a *_single AND gate_*?! You can imagine putting an envelope on every internal wire of a bigger circuit, using the very same envelope everywhere that wire is used, and repeating this game for all the constraints. The verifier is going to be very busy though. One of the reasons people go through all the trouble of putting programs inside polynomials is to make it possible to check a large computation with a small proof. Our little interactive example doesn't do that. And of course no one has proved that I have actually run any particular Python code. I have proved something about the relationship between the inputs and the output.

== Pseudonyms on a public ledger <anonymous-transactions>

So which one of Charlie's letters won? In the history where Bob got the money, we can all check that Alice didn't get it. In fact, if we publish our little dictionary, you can tell me exactly how much money Alice has, although you didn't have anything to do with either payment! Whose business was it to know that?

In the section on privacy in the Bitcoin paper, Satoshi describes an interesting difference between Bitcoin and the traditional banking system. In case of a bank, we try to keep the transaction itself private. In case of Bitcoin we publish the transaction to the whole world and hope that people won't know who the parties are! This is a form of *_pseudonymity_*. In some aspects Bitcoin ended up even less private than conventional bank transfers!

In Bitcoin, it's the transaction outputs with those funny locks that are being spent, and not a single one of them has to have your name on it. But the problem is, as soon as an address gets related to an actual identity in the real world, the money may get easily traceable afterwards. The creation of this relation can be as simple as depositing your cryptocurrency to an exchange, in which you have disclosed your identity by going through KYC (Know Your Customer) procedures.

Now, can we make it hard for others to understand the interactions between different addresses within a public blockchain?

=== Tornado Cash <tornado-cash>

Imagine a bank with 100 customers, each of whom has deposited exactly 1 coin. At the time of the deposit, instead of asking for your name, the bank asks you for a commitment to a secret and puts it in a Merkle tree. Now how can you convince the bank that one of those coins is yours?

Easy! Open your envelope and show the path from your leaf to the root of the tree. Unfortunately, now the bank knows which deposit you are talking about. But what if you could give the bank a zero-knowledge proof that you know how to do this, without actually showing the bank the contents of your envelope or even the path?!

There is a very serious bug in our bank. How many times can you withdraw your coin? Remember that the poor bank doesn't even know which leaf to remove from the tree after paying you!

Let's put two random numbers in each envelope. One of the things you have to give the bank when withdrawing your coin is the hash of the first number, called a *_nullifier hash_*. As part of the very same proof you have to convince the bank that this is indeed the hash of the first number inside the envelope you know how to open. Now the bank simply keeps a list of the nullifier hashes it has already seen. You can produce a new proof, but you can't change the number you have already committed to!

This is roughly the idea behind the fixed amount pools of Tornado Cash, where our imaginary bank is a smart contract on Ethereum. The 100 deposits in our example form what we call an *_anonymity set_*. Now imagine you happen to be the very first customer of our bank, and want to withdraw your coin before anybody else has made a deposit. How much privacy did all our fancy mathematics buy you?!

== A lunchtime idea: EIP-7503 <you-dont-need-to-tell-everyone-youre-getting-private>

I would like to include a section about one of the exciting discoveries that my colleagues and I made in a blockchain research lab where I worked. Here is the story.

When I joined the lab in 2023, one of the first things we began researching was privacy solutions for blockchains. We ran into a problem with hiding in a crowd. Imagine a hundred people deposited money, but only one of them deposited before my withdrawal. How many of those hundred people could I be? The number that matters here is how many possibilities remain plausible to the observer. Keeping the amount of a payment secret is a different problem.

So creating a completely new privacy-oriented cryptocurrency with zero users seemed worse than simply trying to build a cryptocurrency-mixing smart contract on a popular blockchain with a virtual machine (like Ethereum). However, convincing users to actually use such a smart contract was also difficult. The legal cases around Tornado Cash were very disturbing to me as a programmer. I'm talking about my reaction here; the allegations in individual cases are a separate question.

One thing that bothered me was that a deposit into a known privacy contract could itself attract attention. What if the very act of asking for privacy made you stand out?

Could there be another plausible explanation for the payment an observer saw on the public ledger? That's the kind of *_plausible deniability_* we were hoping for. What somebody might learn from other records or from the people involved is another story.

At first it seemed like a dead end, but the breakthrough happened at lunchtime. I was discussing the problem with my friend Hamid when an idea came to mind: what if we sent ETH to an address that has no private key behind it and somehow created a zero-knowledge proof to demonstrate that fact? Is there any way we could create a *provably unspendable address*?

Imagine I hand you a random-looking address. How do you know I didn't generate it in the usual way and keep the private key for myself?!

What we wanted instead was a way of deriving an address that you could check. We thought of using a hash of a secret. A hash function is deterministic. If we agree on the input, we can both check the address. This is a different calculation from deriving an ordinary Ethereum address from a public key.

Now there is an important difference between saying that no key exists and saying that we don't expect anyone to be able to *find* a way to spend from that address by the ordinary rules. It's the second kind of argument that we're making. It depends on the assumptions behind the construction.

In the little world of our imaginary bank, we'd want a proof of the deposit and of the relationship between the address and the secret, without giving away which deposit we're talking about. And what bug would we get if we stopped there? The very same customer could come back tomorrow with a new proof! We need a one-use check just like the nullifier we discussed earlier.

This was the intuition behind our *Private Proof of Burn*. The hope was to have a large set of possible deposits from day one. How much privacy that would buy a particular user is a different question.

We eventually published the idea as an Ethereum improvement proposal, *EIP-7503*. The published specification goes into much more detail, including proofs about receipts. It's a proposal, not a feature you can assume is available on Ethereum.

_Edition note:_ The #link("https://eips.ethereum.org/EIPS/eip-7503")[proposal page] lists EIP-7503, “Zero-Knowledge Wormholes”, as *Stagnant* at the time of this revision.

Let's see what happens!

== Tor network <tor-network>

I forgot to ask our postman a question. Suppose he has never opened any of my letters. Can he still tell you who gets a letter from me every single day? Of course he can. I've been writing the address on the *outside* of the envelope for his convenience!

There are times you want to access a website, but you don't want anyone to know you have accessed it. Tor is different from a simple proxy. In case of a simple proxy, the proxy server knows the IP address of the requester, and knows the IP address that the requester wants to connect to (Even when the contents of the messages cannot be understood by the proxy thanks to the magic of HTTPS). So we have to trust the proxy server, which is not guaranteed not to be evil!

The Tor network has a smart and innovative idea. What if we make it so that even the guy carrying your letter doesn't know both ends of the story? This is done through entities known as *_onion routers_*.

Imagine putting your letter inside an envelope addressed to your friend. Now put that envelope inside another one addressed to a third postman, and put the result inside yet another one addressed to a second postman. Give the whole thing to the first postman. He knows you, and upon opening the outermost envelope he knows which postman he has to give the rest of the envelopes to. The last postman knows your friend, but he got the letter from another postman, not from you!

In a typical Tor circuit to an ordinary website, 3 relays do something similar with layers of encryption. Each one peels off a layer, hence the onion! Of course the letter itself should still be encrypted all the way to your friend. And if you start your letter with "Hi, it's me, Keyvan!", don't blame the onion for not hiding your identity from the receiver! Even without introducing yourself, someone able to observe both ends may be able to relate the two by the timing and amount of traffic.

== When they cut your voice <when-they-cut-your-voice>

I'm writing this at midnight on March 10th, 2026, from Tehran, Iran, in the middle of one of the heaviest air attacks my country has ever seen. The internet has been shut down since day one of the war. The government is clearly scared of people connecting with each other, since regime change is something that has been on people's minds for a long time. Even the most sophisticated VPNs do not work, yet I, and many others, are still able to connect. Because when there is a will, there is a way! Especially if you are good with computers.

_Edition note:_ This is a personal account from Tehran. #link("https://blog.cloudflare.com/q1-2026-internet-disruption-summary/")[Cloudflare's traffic measurements] show a nationwide disruption starting on February 28 and traffic falling below 1% of earlier levels. That doesn't mean every connection failed, or tell us what worked for any particular person. Encryption can protect the contents while leaving timing and length visible. It doesn't promise anonymity, availability or safety.

In this section, I'm going to discuss one of the coolest kinds of software that exist today (thanks to dictatorial governments): internet anti-censorship software.

Imagine you (the client) are trying to talk to your friend (the server) over the telephone. There are three different questions I want to ask you. Can somebody else understand what you're saying? Can you even make the call? And how much could somebody learn by just looking at the telephone bill?

Let's check our progress with that first letter:

#table(
    columns: (48%, 52%),
    table.header([What I can check], [What I still want to know]),
    [The signature matches the message and key.], [Whose key is it? Is the promise true?],
    [Both payments were authorized.], [Which history are we using?],
    [The contents were kept private in transit.], [Did the letter arrive? Who saw the envelope?],
)

=== What if they eavesdrop? <what-if-they-eavesdrop>

Suppose you and your friend have a private language. Someone listening to you may still know when you started talking and for how long, without having any idea what you said! In much the same way, HTTPS normally protects the contents of your request on the way to a website. It doesn't make the connection itself disappear.

=== What if they don't let me dial at all? <what-if-they-dont-let-me-dial-at-all>

The bad guy may have some kind of blacklist---numbers that you are not allowed to call. Assuming that you still have access to most numbers, you may ask a third person (i.e., a proxy) who has unlimited access to all other numbers to do the dialing for you. You dial the proxy, the proxy dials your friend, and then the proxy simply puts both telephone handsets near each other so that you can talk with your friend as if you had dialed them directly.

What if I don't want the proxy to listen to our conversation? Remember our nosy postman. We still need to authenticate the other end of the conversation and protect the message all the way to that end.

=== What can an observer still see? <what-if-the-bad-guys-detect-youre-proxying>

Here's a problem with the telephone analogy. Imagine two conversations in a language you don't understand. In the first one somebody asks a very short question and gets an hour-long answer. In the second one the two guys keep interrupting each other every few seconds. Do you really know *nothing* about those two conversations?!

Let's come back to our own computer. How do two programs, e.g. a browser and a proxy, agree on what each byte means? SOCKS5 is one such agreement. It doesn't itself encrypt the conversation.

#plate("proxy.svg", 92%)[The interface between two programs. Our experiment stops at a pair of local conversations. It never makes a connection to a website.]

*Optional programming exercise.* Run `python3 conversation.py` in `examples/5`. Why might we need more than one read to get two bytes?

// example: local-stream

In #lab("local-stream")[the local conversation] all three actors live inside one program. Look for `Success? True`. Read the loop in `receive` before you believe the reply.

By the way, why did I write a whole function for receiving 2 stupid bytes? When you ask a stream socket to give you 2 bytes, it may give you a single byte for now and the other one later! We have also cheated a little bit by knowing the length of the conversation in advance. In a real proxy the two guys can keep talking simultaneously, without having to tell us how much they are going to talk.

#finale[

Notice how far we have come from the letter we started this chapter with. In order to get a `Hi!` out of a second program on my very own computer, I first had to convince a third program that I wanted to talk to it! And knowing which bytes to send still doesn't tell me who is listening, whether I can trust the answer, or whether I'll get an answer at all.

Remember the picture that would have taken more than six days to send through #trail(2, "noises-noises-everywhere...")[our imaginary modem]? How long would it take to send `I'm alright` instead? Eleven bytes, 88 bits, a little over four seconds, ignoring all the extra work of our protocol. It's funny how little bandwidth some of the most important messages in our lives need.

I hope your voice never gets cut off!
]
