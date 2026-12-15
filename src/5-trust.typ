#import "style.typ": plate, soundtrack

= Trust! <trust>

#soundtrack("Secret", "The Pierces")

I want to tell you something fascinating about baby humans. Remember the experiment with the mirror in the previous chapter? Now, being able to distinguish between yourself and others in a mirror is one thing, and figuring out that your mind is isolated from other minds is another thing.

Imagine you are hiding a piece of chocolate from your mother. You know where it is. How come you are even able to imagine a world in which someone doesn't know something that you know? And not only that, you may even be able to convince her that the chocolate is somewhere else! One of the interesting things about studying the development of this ability in children is that you can study it by watching them *_lie_*!

Humans have their own reasons to lie. Perhaps evolution has led us to learn to lie and hide what we know from others, because lying is sometimes vital for survival, and those humans who couldn't lie couldn't survive as well. Evolution made us liars, and we should thank nature for that.

Despite its goodness, lying brings distrust. Humans cannot build teams and do great stuff without having a solid foundation of trust. You might wonder why evolution has made humans untrustable, when civilization and progress can be made only in a trusted environment? Not completely sure about this, but this is my own personal guess: negative and unethical behaviors are very advanced forms of intelligence. Emergence of bad behavior is the first step of huge intellectual progress. You can imagine a big group of animals (Or even stones), who happily live together, because bad behavior has not evolved in them. This might seem nice at first, but it will quickly get boring for Mother Nature, because without distrust, there will be no need for more advanced forms of intelligence.

How do you trust someone as a human? The most naive way for us humans to trust other people is to remind ourselves of the history of their interactions with us. We can't read their minds, but we can at least predict and guess how they are going to treat us in the future by analyzing their past behaviors. In order to remember the history of someone, we need to recognize that person. As a human, we normally recognize others by looking at their face (Or hearing their voice, or even their smell).

Humans show different behaviors to different people. They may not talk to a stranger the way they talk to their friend, as an example. It is some form of intelligence to show different behavior to different people. Imagine having a common strategy for dealing with all other humans, either to trust all of them by default, or consider the worst case in all your interactions!

Being able to recognize your friend is definitely something that helps. Imagine if everyone looked exactly the same! Knowing that people recognize, predict and judge others' behaviors by their looks, speech and the history they have with them opens a lot of ways to hack it. Knowing all this, *_people started to take advantage of other people, by putting on masks_*.

This chapter is all about secrets, honesty and trust, and also about facts, dishonesty and distrust.

One of the ingredients of a civilized nation is the ability to send messages to people, even when they aren't near you. One of the nice things you can do with writing is to send messages without speaking, by putting symbols on a piece of paper. That was the start of all of the problems, because now you can't see the face of the writer. How can you know whether a message you have received in a letter was really sent by your friend, or by someone acting in bad faith (E.g. your enemy)?

*Signatures*

I would like to define signature as a more general term: a signature is something that is special to someone/something. Your face, your voice, the way you speak, your fingerprint, your handwriting are all examples of signatures. They are special to you, and it's hard to find someone other than you that has the exact same handwriting or face or etc. Therefore, they are an important ingredient of trust. If you know your friend's handwriting well, you may catch a faker/pretender easily, because most probably he can't fake your friend's handwriting very well.

A signature doesn't solve all of the problems. Sometimes you might need to say something to a friend but do not want anybody else to hear it. In face to face communication, this might be fixed easily (At some level!). You both can go into a private room, and make sure nobody else is nearby. But how can you do this when your message is on a piece of paper, and you don't want to carry the message yourself, but you want a middleman to send it for you? How can you be sure that someone won't read the letter in the middle of the way?

These questions are all discussed and answered in a vast field of science called Cryptography. Cryptography has a long history. One of the examples people mention when talking about this history is an Egyptian tomb inscription from around 1900 BC, in which some of the usual symbols were replaced with unusual ones. Though the interesting thing is that the purpose wasn't necessarily secret communication. You know, it's fun to break codes and solve riddles too!

Substitution ciphers were a popular way of coding messages among ancient people. In a simple substitution cipher, there is a fixed one-to-one mapping that tells you which character to use instead of a character in the original message. As an example, let's say our mapping simply maps a character to its next character in the English alphabet (And `z` back to `a`. This is an example of a Caesar cipher). So the coded version of "hello" would be: "ifmmp". Though this is a very simple mapping and can be easily hacked (Someone can just try different numbers of character shifts until something meaningful comes out of the text).

A harder to crack version of a substitution cipher uses random character mappings. In the 9th century an Arab mathematician named Al-Kindi described a very interesting method for finding such mappings, called frequency analysis. In this method, we first count the number of times each letter happens in large amounts of text (From books and etc), and then build a frequency graph out of it, which shows us which letters are most/least used in the target language. We then do the same thing with the ciphertext, and then try to find the mapping with the help of frequency data.

E.g. if `K` is the most common letter in a long encrypted English text, `E` might be a good guess for it. Now try doing the same thing on the title of this book. Out of 18 letters, `E` appears 3 times, while `R` appears 4 times! The frequencies depend on what you are counting, and our book has a very short title!

So far we have been describing monoalphabetic substitutions, which means we have a single substitution alphabet. We can change the alphabet we use from one position to another (Polyalphabetic substitution). Or we can do something else, substitute multiple letters with multiple letters at a time (Polygraphic substitution). In order to apply the same frequency analysis to pairs of letters, we now have to calculate frequencies of `aa`, `ab`, `ac`, ..., `zx`, `zy`, `zz`.

But there is a problem: in order to encrypt and decrypt using an arbitrary $n$-character to $n$-character mapping, both the encryptor and decryptor should have a copy of it (Let's call this mapping the *_secret key_*). Assuming our target alphabet has $alpha$ letters, and we want to substitute $n$ characters per block, our mapping should have $alpha^n$ entries. In case of the English language (Without punctuation marks, spaces, etc and ignoring case), we have 26 characters. Let's say we would like to use 5-character to 5-character ciphers for encryption, then our code-book would need to have $26^5 = 11881376$ entries, which is already a very giant secret key for an algorithm that still gives the same output for every occurrence of the same block.

Let's analyze the problem by using more primitive pieces of data as our source texts. Imagine we are working with binary strings. In a binary string, the smallest piece of information is stored inside a bit, which can be either 0 or 1. Our alphabet has 2 characters in a binary string so $alpha = 2$. Now let's say we want to use a monoalphabetic cipher for encrypting/decrypting the string. So we should create a 1-bit to 1-bit mapping for our encryption algorithm. There are only two ways we can build such a mapping!

$ e n c_1 \( 0 \) = 0 quad quad e n c_1 \( 1 \) = 1 $

And:

$ e n c_2 \( 0 \) = 1 quad quad e n c_2 \( 1 \) = 0 $

So, either the ciphertext itself is the original message, or you just have to swap the bits (I.e. change zeros to ones and vice versa). Hopefully both versions won't make sense at the same time!

So far, we have seen that our secret keys in this scheme have 2 entries. Can we somehow compress this?

Instead of storing the entries for each bit (Which takes 2 bits), we can use a single bit, telling us if we should swap the bits or not!

Let's map 2 characters to 2 characters each time now. How many different mappings do we have? We have 4 choices for the first output, 3 for the next one and etc. That's $4 ! = 24$ mappings! But if we insist on our bit-swapping idea, deciding separately for each bit whether to swap it or not, we only get the following 4:

#table(
    columns: 5,
    table.header([Input], [Mapping 1], [Mapping 2], [Mapping 3], [Mapping 4],),
    [`00`], [`00`], [`01`], [`10`], [`11`],
    [`01`], [`01`], [`00`], [`11`], [`10`],
    [`10`], [`10`], [`11`], [`00`], [`01`],
    [`11`], [`11`], [`10`], [`01`], [`00`],
)

Just like how we compressed the 1-char to 1-char mappings into a single bit, we can compress each of these 4 mappings into two bits (Instead of passing all the 4 entries). Interestingly, the compressed version of each column is already there in the table! Can you see it? Look at the row corresponding to `00`.

== Definition of secure <definition-of-secure>

The output of an encryption algorithm may look like rubbish, totally random. Does this mean that the encryption algorithm is secure?

Let's say we agree that 0 means no and 1 means yes, and I want to send you my answer to a question. I throw a fair coin. If it's heads I'll swap my bit, otherwise I'll leave it untouched. Now, what's the probability of getting a 1 on the wire if my answer is yes? Half. What if it's no? Half!

This is what I like about this method. If someone already knew that I say yes 90% of the time, he can still guess my answer with a 90% chance of success. But looking at the wire doesn't help him a bit! (Neither does it help *_you_*, unless you know the result of my coin flip!)

By the way, in a string of 100 independent fair coin flips we expect to see 50 ones, but we don't necessarily get exactly 50. `01010101` repeated a million times has exactly the same number of zeros and ones. How random does that look to you?

== XOR is the answer to everything <xor-is-the-answer-to-everything>

We can now conclude that, for this scheme, we don't need to store a mapping of size $2^n$ ($alpha = 2$ since we are working with binary strings) in order to encrypt/decrypt binary texts. We just need to store a key of size $n$ bits, which shows us, for each bit, whether we should swap the corresponding bit or not.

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

In our mathematical model, generating an $n$-bit key is as easy as throwing a fair coin independently $n$ times and fortunately, *we all trust the coin flips already!* For every possible message of this length, there is exactly one key which could have produced the ciphertext you are looking at. And all those keys were equally probable. This is known as the *_one-time pad_*. We need the key to be secret, independent of the message, and used only once. In the code we asked our operating system for random bytes instead of throwing a coin 40 times.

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

So, the problem here is that both parties should already have as many shared random bits as the total number of bits they want to communicate! Let's see what happens if we use two independent random keys:

$ M_1 = m_1 xor k_1 $

$ M_2 = m_2 xor k_2 $

$ M_1 xor M_2 = \( m_1 xor m_2 \) xor \( k_1 xor k_2 \) $

The XOR of two random keys $k_1$ and $k_2$ (If both of the keys are totally random and independent of each other) is somehow like a new encryption key $k_3 = k_1 xor k_2$ which has all the randomness properties of $k_1$ and $k_2$. This means that $M_1 xor M_2$ will remain encrypted:

$ M_1 xor M_2 = \( m_1 xor m_2 \) xor k_3 $

Unfortunately, our computer memory is limited. What if we define a function that gets a key $k$ with a small, fixed size, and tries to expand the binary string to an arbitrary length? A naive method (That just came to my mind while writing this, and has potentially critical security problems!) is to somehow concatenate a pseudo-random binary string to the current string, which is dependent on the current string.

An interesting tool for generating such a thing is a *_hash function_*. You feed it a piece of data (A single character, a book, a movie and etc) and it gives you back a fixed number of bits. E.g. the SHA-256 function gives us 256 bits, or 32 bytes. You can give it the same book a million times and get the same 32 bytes. Now change a single character of the book, and you'll probably get 32 bytes which have almost no resemblance to the previous ones!

```python
import hashlib

def expand(k, n):
    result = b""
    while len(result) < n:
        result += hashlib.sha256(k + result).digest()
    return result[:n]

print(len(expand(b"hello", 1000)))
```

There is a very important problem with this trick. How many different 1000-byte strings can you generate with this function if I only allow you to use a single byte as `k`? At most 256! No matter how clever our expansion algorithm is, we have lost the mathematical guarantee we had with the one-time pad. In practice we settle for making it computationally infeasible to tell the difference. Don't use my made-up function for encrypting your letters! We haven't even discussed how to make sure that the postman hasn't *_changed_* a bit on the way.

== Signatures <signatures>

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

Here is the trick: if you pick two different points $P_1$ and $P_2$, and connect them through a straight line, the line will hit the curve again in an extra point $P_3$ (Unless the line is completely vertical, and sometimes that extra point coincides with one of the first two). Notice that this happens because there is an $x^3$ component within our equation! Substitute $y = m x + c$ in the equation. You have a cubic equation and already know two of its roots. Remember how we found the missing roots in the third chapter?

Now let's make a brilliant assumption: if you add the three points that reside on a straight line together, the result will be *_some imaginary point_* that behaves like a zero. So: $P_1 + P_2 + P_3 = P_(z e r o)$

What do I mean by "behaves like a zero"? Just like the regular 0, when you add the zero-point to a point, it should leave it untouched, so: $P + P_(z e r o) = P$. You can't find a regular $\( x \, y \)$ pair on our curve that acts as this zero-point, so we have to make it up, and pretend it always existed! (Very similar to our approach with imaginary numbers!) It's called the point at infinity.

When the line you draw is parallel to the vertical axis, we take the third point to be the point at infinity, which means: $P_1 + P_2 = P_(z e r o)$. By moving one of the points to the right hand side, we'll get: $P_2 = - P_1$. This means that you can get the negative of a point by simply negating its $y$ coordinate!

Also, in the case in which the line intersects the curve in 3 points, we can move the third point to the right hand side and then we'll have: $P_1 + P_2 = - P_3$. We'll just need to draw a line between the points we are going to add, find the third intersection, and then negate it by finding the mirrored point, as illustrated below:

#plate("elliptic.svg", 70%)[Adding two points. Notice that the result of the addition isn't even on the line passing through the two points!]

What if we want to add a point to *_itself_*? Imagine moving the two points closer and closer to each other on the curve. What will happen to the line? It'll become tangent to the curve! In this case we can get its slope by taking the derivative of both sides of $y^2 = x^3 + 7$, which gives us $2 y times m = 3 x^2$. If $y = 0$, the tangent is vertical.

By the way, expand $\( x - x_1 \) \( x - x_2 \) \( x - x_3 \)$ and compare the coefficient of $x^2$ with the one in $x^3 + 7 - \( m x + c \)^2$. See? $x_1 + x_2 + x_3 = m^2$. We didn't even have to solve a cubic equation!

Now, we programmers are not very good at storing infinitely precise numbers in our computers. Remember how we were doing all our additions modulo 256 in the first chapter? Let's do the same thing with the coordinates of the points, but this time modulo a very large prime number $P$. We keep all the formulas, but we have to be careful when dividing two numbers.

For example, how much is 1 divided by 3, modulo 19? Which number multiplied by 3 gives us 1? 13! Because $13 times 3 = 39$, and the remainder of dividing 39 by 19 is 1. This guy, 13, is called the *_multiplicative inverse_* of 3. So, if you want to divide anything by 3 in this strange math, just multiply it by 13! We'll play a lot more with this kind of math later in this chapter.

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

I have borrowed the numbers from a curve named `secp256k1` which is used in Bitcoin. The point `G` is called the generator. Notice that multiplying a point by 13 simply means adding 13 copies of it together. In `__rmul__` we calculated $G \, 2 G \, 4 G \, 8 G$ by repeatedly doubling a point and added the ones we needed together (Remember how we were representing 13 in binary?).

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

You should get `True` and `False`. This is a simplified version of a *_Schnorr signature_*, not the format Bitcoin uses. We are playing with the math here. For signing anything of value use an established cryptography library. E.g. even using the same random number $r$ in two different signatures can cost you your private key!

Have we solved the problem with the postman? What if the very first letter he delivered to you, the one containing my public key, was written by the postman himself?! You still need some way of knowing which public key belongs to me.

== Electronic Cash revolution <electronic-cash-revolution>

You may already know that I am from Iran, a mysterious country under plenty of sanctions, withholding me from doing any financial activity with people outside our isolated world. We don't have international credit-cards in Iran, and our banking system is completely isolated from the rest of the world (At least when I'm writing this book!). As a young, passionate programmer, spending his teenage years working on "open-source" projects, I was dreaming of getting donations for the work I was publishing online, but I couldn't find any way I could accept money from people on the internet. I couldn't even have something like a PayPal account, it was like a dead-end for me, but you know the end of the story, I found about Bitcoin. I don't remember exactly if I myself looked for an "uncontrollable" (Permissionless?) way of receiving money and found Bitcoin as a result, or a Bitcoin company popped onto my eyes while surfing the internet, anyways, Bitcoin was a saviour for me.

So far we have used cryptography for encryption and authentication. Now, can we use computers to build some kind of currency that is not controlled by a single party? Many people might wonder why someone might need something like Bitcoin? Bitcoin helped me, an innocent boy, to escape the limitations I had in my country and transact money with people on the Internet. Bitcoin has been useful for me, and for me, this single use case is enough to say that Bitcoin is awesome and is already solving problems. If you are a privileged person and have not ever faced problems like this, here might be some reasons why you might need a decentralized currency:

- Privacy - You don't want your government to track every small financial activity you are doing
- Control over your money - You don't want your government to be able to block your money anytime it wants.
- Transaction fees - You don't want to pay excessive transaction fees
- Fault tolerance - You want a payment system that is stable and is available 24/7

We need P2P technologies like Bitcoin to stay safe against governments that are (Or may become) evil (And of course, escape from limitations that are unfair!).

By the way, those are things we *_want_* from a currency. You might get very disappointed with Bitcoin if you expect all of them to be guaranteed, especially the first one!

If you read about the history of electronic currencies, you already know that Bitcoin is not the first project that brought the concept to the table. There have been many different attempts by different people to design electronic payment systems that do not rely on a centralized party (E.g. Wei Dai's b-money). Instead of getting into the details, let's try to model an electronic currency from the ground up, given our limited knowledge, and discover one of the most important problems of such systems ourselves!

Since you already know some asymmetric cryptography and understand how digital signatures work, let's assume we have a few servers that are connected to each other in a network (Internet perhaps?), and are running the same software. The software is a simple key-value store, mapping public keys to balances. If a public key does not exist in the database, we assume the balance of that public key is 0. Creating an account in such a system does not need any interaction, you just need to generate a new private key on your local machine, and whenever you want to know how much money you have (Which is 0 by default), you will just need to query one of those servers.

Transacting money in such a system is as easy as creating a message, in which you clarify who you are (I.e. your public key), how much money you are sending and whom you are sending it to (I.e. destination public key), and then signing the message with your private key. When those servers receive and read your message, they'll try to validate and process your transaction, and update the balance sheet accordingly.

The signed messages also include a unique identifier, so that the servers can recognize if a transaction has already been processed and should not be processed again.

The system works nicely, until someone tries to confuse the network by spending his money twice.

Let's say we have Alice, Bob and Charlie in the network, each having 5 coins according to the balance sheet. Charlie creates two transactions, sending 3 coins to Alice in one, and sending 3 coins to Bob in the other. Obviously, the servers can only process one of those transactions and not both of them, since Charlie doesn't have sufficient funds. Which one of the signatures is fake? Neither!

This means the network will have two possible states after hearing those two transactions:

- State \#1 Alice: 8 - Bob: 5 - Charlie: 2
- State \#2 Alice: 5 - Bob: 8 - Charlie: 2

If Alice and Bob ask different servers and are both happy with the answers, Charlie may buy a product from both of them, effectively spending his coins twice. The problem arises due to the fact that the servers in our network cannot agree on the state. Some servers may stop in the \#1 state and some in \#2, and both states are indeed valid. This problem is known as the Double-Spending problem. Interestingly, we don't even care which transaction actually occurred first. We just want everybody to agree on which one to consider the first one!

The classic approach to solving the double-spending problem is to have a central authority deciding the order of transactions. Imagine writing two cheques for Alice and Bob, spending 3 of your coins on each one (While you only have 5). If they go to the bank and try to cash the cheques at the exact same time, the bank can put them in some order and reject the second one because of insufficient balance.

The main innovation behind Bitcoin was its creative solution to the Double-Spending problem, using something called Proof-of-Work. Its inventor, writing under the name Satoshi Nakamoto, described a decentralized way of "timestamping" transactions. Now what's the relationship between a timestamp and an annoying email?!

== The most precious spam-fighter! <the-most-precious-spam-fighter>

Back in 1997, Adam Back, a British cryptographer and cypherpunk, proposed something called Hashcash. Hashcash was a method people could use to fight denial-of-service attacks (An excessive number of requests trying to bring a service down). The idea was to require users to solve a moderately hard puzzle before allowing them to use the service. The solution could also be used as a spam filter (Imagine recipients only accept a mail in their inbox when a solved Hashcash puzzle is attached to the mail). Hashcash was assuming that we can make the life of spammers much harder by requiring them to put significant computational resources into every email they send.

Let's make up our own version of the puzzle, using the SHA-256 function. We want to find an input for the hash function such that the output, interpreted as a number, is below a threshold. I can't explain this better than a piece of Python code:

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

In our Hashcash example, we require the email sender to "work" approximately as much as running SHA-256 a million times on average! He might get very lucky and find the answer on his first try too. In fact for this particular email you should get `Nonce: 8100`. Now how many times do I have to run SHA-256 to *_check_* his answer? Just once!

== Chaining proofs of work! <chaining-proofs-of-work>

Satoshi Nakamoto took advantage of an interesting fact about proof-of-work puzzles. After solving a proof-of-work puzzle, you can append some more data to the hash of the whole thing and try to solve the proof-of-work puzzle again for the new data.

Suppose we first find $n o n c e_0$ such that: $H \( d a t a_0 \| n o n c e_0 \) < theta$. We then append $d a t a_1$ to the hash of old data and find $n o n c e_1$ such that $H \( H \( d a t a_0 \| n o n c e_0 \) \| d a t a_1 \| n o n c e_1 \) < theta$

Here `|` means concatenation. Notice that although we were busy solving a puzzle for $d a t a_1$, we have also done some extra work committing to $d a t a_0$! Altering $d a t a_0$ will almost certainly invalidate the first proof-of-work, and changing its hash in the second puzzle will almost certainly invalidate the second one too. Assuming that it takes 1 minute on average to find an appropriate nonce for a piece of data, altering $d a t a_0$ requires us to solve 2 proof-of-work puzzles, spending on average two minutes of CPU time. The longer the chain is, the harder it becomes to alter older data.

== Proof-of-Work on financial transactions <proof-of-work-on-financial-transactions>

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

Now here is the thing: try changing the contents of `block_2`. E.g. remove `, Edward sent Charlie 0.2 BTC`. If you rerun the code, you'll see that not only has block 2 been invalidated, its subsequent block which is block 3 has also been invalidated! So, in order to change the contents of block 2, you'll have to run the `mine` function on block 2 and also on block 3, and that's because the hash of block 2 has appeared in the contents of block 3. Now imagine the block "chain" has thousands of blocks and mining each block requires 1 minute of computation on average. Changing a block with 500 blocks on top of it requires 501 minutes of computational work on average. And what the hell do you think all the other miners have been doing during those 501 minutes?!

Now here's what happens in practice: in the actual Bitcoin network, the mining process is actually rewarding. The rules allow the one building a block to put a special transaction at the beginning of it, called the *_coinbase transaction_*. In the early days of Bitcoin it could say something like "Generate 50 BTC for me!" and the other nodes would still consider the block valid. The allowed subsidy halves every 210000 blocks and the miner can also collect the transaction fees. So a competition happens on generating the blocks, and the difficulty of the puzzle is periodically adjusted so that with all that competition we still get a block roughly every 10 minutes on average.

Now imagine two miners find a block `i` almost simultaneously. In one of them Charlie has paid Alice and in the other one he has paid Bob. Some miners may start working on top of the first one and some on top of the second one. Now if somebody finds a block `i+1` on top of the first one, assuming the same difficulty, which one of those two branches would you rather work on? Remember you are not going to get any money for your hard work if your block doesn't end up in the accepted chain!

Nodes follow the valid chain with the most accumulated proof-of-work. With most of the computational power following the rules, the more blocks get built on top of Alice's transaction, the less likely it becomes for Bob's version of the story to win. But don't forget the word *_valid_*. No amount of work will convince my node that Charlie can spend 6 of his 5 coins in the same history!

== Vanilla KV Stores <vanilla-kv-stores>

Blockchains are one of the coolest types of software you can build from scratch. Implementing one teaches you a lot of things, especially about how data is stored and managed.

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

== Bitcoin as a platform <bitcoin-as-a-platform>

Now let's say we have built a very expensive machine, spread all over the world, that makes it very very hard for people to change their mind about things they have already agreed upon. What a waste to only use this machine for transferring money! What else can we do with it?

== Coins with custom locks <coins-with-custom-locks>

Bitcoin's way of accounting is weird and not so obvious. As a software engineer, you would expect a financial system like Bitcoin to have some kind of database that maps addresses to balances, just like the one we implemented. But that's not the case for Bitcoin. Bitcoin keeps track of its users' coins through a concept known as UTXOs. UTXO stands for *_Unspent Transaction Output_*.

Imagine I have received 5000 satoshis (A satoshi is one hundred millionth of a bitcoin) from someone in a single transaction output. I would like to give 3000 of them to Bob. Can I simply reduce the number 5000 to 2000 in the database? No! I have to spend the *_entire_* 5000 and create new outputs:

```
Input:  Output number 0 of transaction X   5000

Output number 0: For Bob                  3000
Output number 1: For myself               1900
```

Where did the remaining 100 go? That's the transaction fee! And why did I pay myself? For the very same reason that when you buy something with a banknote, the shopkeeper gives you some money back, instead of cutting your banknote into two pieces!

The key in our KV store can now be a pair of numbers, the transaction ID and the index of the output in that transaction. Remove one entry, add two new ones. If someone tries to spend the old output again, there is no such key in our database. You can also spend multiple outputs in a single transaction. Remember the coinbase transaction? That guy doesn't have to spend any previous outputs.

Now, what exactly does "For Bob" mean? How does my stupid program know who Bob is? Interestingly, one of the things stored in an output is a little *_program_*, written in a language called Bitcoin Script! Instead of writing the name of the owner, you specify the conditions under which the money can be spent.

As an example, here is a very simple kind of lock:

```
<Bob's public key> OP_CHECKSIG
```

Bitcoin Script is a stack-based language. Imagine Bob has already put his signature on the stack. The first instruction of our program puts his public key on top of it. The next one takes both of them off the stack, checks the signature against the appropriate transaction data and puts the result back on the stack. If the result is false, goodbye! Of course, Bob has to sign the transaction in which he is *_spending_* the money, not the transaction in which I sent it to him.

Can we put two locks on the same coin, requiring both Alice and Bob to sign in order to spend it? Yes! How about giving 3 people keys, any 2 of whom can spend the money together? That's called a multisignature. Keep the two-lock coin in mind, we'll need it very soon.

== Your brand new token hosted by Bitcoin <your-brand-new-token-hosted-by-bitcoin>

Bitcoin's scripting was sufficient for a lot of use cases, but people began to wonder: what if we want to build custom “tokens” that are transferable, just like Bitcoin, but without all those consensus complexities? Do we really need to implement an entirely new Bitcoin software suite from scratch just to create a new coin? That's not a great idea. What if there are too few users mining our new coin? There must be a smarter way to create new coins without having to worry about double-spending attacks every time.

The answer is simple: instead of viewing Bitcoin purely as a cryptocurrency, think of it as a platform that can host other “tokens” as well. Bitcoin already keeps track of which outputs have been spent. Why not give some of those outputs an additional meaning? If people cannot spend the same Bitcoin output twice, they also won't be able to spend that particular piece of your meme cryptocurrency twice, even if no one is really using it.

This idea led to the concept of hosting sub-currencies within a currency through a technique known as “colored coins.” Imagine you have 1,000,000 satoshis in an output in your wallet. Now you tell everyone that the satoshis in this particular output are also CAT coins. If everyone agrees to treat this as true, those satoshis may gain additional value because people handle them differently. Just like that, you've introduced a new coin.

Of course, this is not the most robust way to do it. Imagine spending a red coin and a blue coin in a single transaction with two outputs. Which of the new coins is red? What color is the transaction fee?! You have to agree on some extra rules for following the colors, and it's your CAT software that has to enforce those rules. Bitcoin itself doesn't give a damn about your cats!

So why make things complicated? Let's embed an entire virtual machine (VM) within a blockchain. This was one of the ideas behind Ethereum, proposed by Vitalik Buterin. A VM is essentially software that simulates an abstract processor with its own instruction set. Remember the first chapter? You have already implemented one! The Ethereum Virtual Machine (EVM), specified in detail by Gavin Wood in the Ethereum Yellow Paper, defines instructions that Ethereum nodes can execute.

This instruction set supports typical operations a regular processor can perform---basic arithmetic, loops, and more. In addition to temporary memory, it allows programs deployed on the blockchain to maintain persistent key-value storage, enabling them to keep track of state over time.

E.g. we can write a program that maintains a KV store mapping addresses to CAT balances, just like our naive implementation of a currency. This time the computers running the program already agree on the order in which the instructions for transferring CATs should be executed!

Ethereum allows us to assign blockchain addresses to programs stored on the blockchain. Just as real users have Ethereum addresses controlled by private keys, Ethereum allows programs to have addresses as well. This means a program can receive ETH just like a user can. The interesting thing is that when you make a call to such a program (Which is known as a *_smart contract_*), you can send it some ETH together with the arguments of the function!

That code determines what happens to the funds. If the call fails, the changes made by that call, including that transfer, are reverted. This doesn't mean you'll get back the money you paid for the computation though!

You can implement multisignature wallets, Rock/Paper/Scissors games (How the hell do you play that game when everybody can see everybody else's transactions? We'll get back to it!) and even programs that help the blockchain itself handle more transactions.

== Scale <scale>

Blockchain transactions are expensive. For every transaction you make, data must be processed not just on one computer, but on many computers around the world (Recall that cryptocurrencies are decentralized systems). You can't simply assume that node runners are willing to sacrifice their precious hard disk space for meaningless data.

Even if they don't receive direct payment for storing your data, the system must at least limit spam. Otherwise, people could fill up the blocks by sending large numbers of tiny transactions across the network. Transaction fees are one way of making this expensive.

Unfortunately, fees are the enemy of scalability. What if I want to make thousands of legitimate microtransactions per second? What if I want to pay a video streamer \$0.0001 per millisecond of video I watch? Do I really have to store all those transactions on the blockchain?

Assuming each transaction occupies 250 bytes, that's 250000 bytes per second. Now, how many people are watching the video? If there are 10000 of us, we are generating 2.5 gigabytes of transactions per second! Clearly, we cannot assume infinite storage or take node runners' resources for granted.

Even if storage were unlimited, someone would still have to validate all those transactions. However, there are some clever techniques that allow blockchains to scale. I'd like to discuss a few of them---not to turn you into a blockchain engineer, but because these ideas are elegant and interesting, and worth exploring in a book like this.

Let's start with a *_payment channel_*. Here's a real-world analogy:

Imagine the blockchain is a bank. You and your friend want to transact frequently, but you don't want to visit the bank every time you make a small payment and incur a fee. At the same time, you still want the security and enforceability that the bank provides.

Here's a clever solution:

Suppose you and your friend each deposit \$50 into the bank (for a total of \$100) and sign a contract stating that \$50 belongs to Alice and \$50 belongs to Bob. Since both of you have signed it, either of you can present this contract to the bank, which can verify the signatures and distribute the funds accordingly.

Now imagine you both sign a new contract stating that \$49 belongs to you and \$51 belongs to your friend. This effectively represents you paying your friend \$1---but without going to the bank or paying any fees.

These contracts include timestamps, and naturally, the contract with the latest timestamp is considered the valid one. But how does the bank know whether a submitted contract is the most recent? What prevents Alice from submitting an older contract (where she still had \$50) and reclaiming money she already paid to Bob?

The solution is this: the bank does not process withdrawals immediately. Instead, it introduces a delay (say, one week) and notifies the other party when a withdrawal request is made.

During this delay, the other party can submit a newer contract if one exists. This proves that the original submitter presented an outdated agreement. As a penalty, the bank can punish the dishonest party---for example, by confiscating their entire balance and awarding it to the other party.

Now replace the \$100 in the bank with our two-lock coin. The signed pieces of paper are transactions spending that coin. This is roughly the idea behind a channel in Bitcoin's *_Lightning Network_*. Of course Bitcoin doesn't call you to see if you have a newer transaction! In the traditional Lightning channel, when replacing an agreement, each party gives the other one a secret which can be used to take the first party's share if he publishes his old version of the agreement. That's why there is a delay before he can spend that part. You, or someone on your behalf, have to be watching the blockchain.

Now here is the interesting part. What if Alice has a channel with Bob, and Bob has a channel with Charlie? Can Alice pay Charlie without having to open yet another channel? Charlie picks a secret number and gives Alice its hash. Alice promises Bob a coin if he can give her the number before Friday. Bob promises Charlie a coin if he can give him the number before Thursday. By claiming his coin, Charlie gives Bob the very thing he needs to claim his own coin! And if nothing happens, each payer can eventually get his money back. Notice why I gave Bob an extra day.

We have just put two very interesting things in the lock of a coin, a hash and a time limit. This kind of contract is known as an *_HTLC_* (Hash Time-Locked Contract).

Another idea, called *_Plasma Cash_*, was proposed for Ethereum. Imagine giving each coin a serial number and moving the history of the coins to a separate, smaller blockchain. Every once in a while we send a single hash representing a whole bunch of transactions to a smart contract on Ethereum. Now if I want to take a coin back to Ethereum, I have to convince the contract I can withdraw it, and give others time to challenge my claim. But how do I show the history of my coin without giving the contract the entire history of everybody's coins? Keep this question in mind when we get to Merkle trees!

== Making Proof-of-Work work less! <making-proof-of-work-work-less>

Without any doubt, using an incentivized Proof of Work as a way to bring consensus to a public payment network is a revolutionary idea, but there are some obstacles in this method that had been annoying some people, making them wonder if there are any better ideas.

The biggest problem of PoW is its excessive use of energy. In 2023 researchers at the University of Cambridge estimated that Bitcoin mining had consumed about 95.5 TWh of electricity in 2022, and this surely may seem unacceptable to engineers. So people started to play with PoW and try to make it consume less. People have built specialized hardware for calculating SHA-256 hashes (Known as Application-Specific Integrated Circuits, or ASICs), which can do a lot more calculations per unit of energy than a regular computer. It makes much more sense and profit for people to use these devices instead of wasting their full-featured computers which are designed to do general-purpose computations.

Now here is the annoying part. If I give you a machine that does twice as many calculations with the same amount of electricity, are you going to turn it off half of the time, or are you going to double your chance of winning the next block?!

There is another reason why some people don't like ASICs. Remember that in the beginning you could participate in the competition with your own personal computer. So people thought, if we somehow design a new hash function, so that building an ASIC for it is almost the same as building a full-featured computer, we may remove the incentive for people to build specialized hardware for it.

One of the ideas in this regard was to make the PoW hash function more dependent on RAM, by requiring a lot of memory to be consumed while generating the hash. Such a hash function will require a big RAM, and RAMs are surely complicated stuff. Algorithms that do memory operations very often may suffer from memory-access delays. The CPU in this case may be mostly idle, waiting for the memory to return the result. In this case, building specialized hardware for doing the calculations faster may not give you a lot of speed-up, since the memory will be the bottleneck. This by itself doesn't guarantee less overall usage of energy though.

Ready to build a hash function that consumes a lot of memory? Here is a made-up example that is also very inefficient:

```python
import hashlib


def memory_consuming_hash(x):
    farm = [x]
    for i in range(100000):
        farm.append(hashlib.sha256(farm[-1]).digest())
    data = b''.join(reversed(farm))
    return hashlib.sha256(data).digest()


print(memory_consuming_hash(b"123"))
```

The hash function starts with a list containing the input data. It then goes through a big loop, adding to the list the hash of the last element in the list. Finally, all the items in the list are concatenated with each other and hashed. The reason we are reversing the list before hashing is that we want to prevent the hasher from simultaneously calculating the hash of the final input, throwing away the old data. If we didn't reverse it, the programmer could simply rewrite the code in a better way so that it requires a very small amount of memory. Even now you can forget some of the numbers if you are willing to calculate them again. How much time would you have to sacrifice to save half of the memory?

The proposed hash function is completely made-up, very inefficient and might be insecure. Designing memory-intensive hash functions is a broad topic to discuss, but this example gives you the core idea.

== Proof-of-Work as an AGI test <proof-of-work-as-an-agi-test>

I once read someone on X (formerly Twitter) proposing a really interesting test for language models to see whether they've achieved AGI-level creativity and intelligence. The idea was to train a model only on data before 2009, before Bitcoin even existed, and then ask it to design a solution for the double-spending problem. If the model independently discovers Proof-of-Work (or some similar mechanism), we could arguably claim that AGI has been achieved! The idea was so clever and compelling that I decided to dedicate a paragraph to it in this book.

There is a little bug in the date of the experiment though! The Bitcoin network started in 2009, but Satoshi had already published the paper in October 2008, and we just saw that the idea of Proof-of-Work itself was even older. We would have to be very careful about what we let our student read!

== Proof of Stake <proof-of-stake>

Bitcoin had an intellectual community back then (It still has!). There were a lot of people talking about ways they could improve Bitcoin in public forums and chat-rooms. In July 2011 someone named QuantumMechanic started a topic on Bitcointalk titled "Proof of stake instead of proof of work". What if instead of caring about how much computational power someone has, we care about how much money he has at stake?

Let's try to invent such a system ourselves. If you remember, our Proof-of-Work puzzle expected you to try, on average, $2^256 / theta$ different nonces in order to find the appropriate nonce. Here we are going to make the puzzle easier for people with more coins. So we somehow have to *_increase_* $theta$ in case of a higher stake and reduce it for lower stakes. One way we can handle this is by multiplying $theta$ by $S_(u s e r) / S_(t o t a l)$ (Where $S_(u s e r)$ is this user's stake and $S_(t o t a l)$ is the sum of the stakes of all users). This way, someone with twice as much money at stake will on average need half as many trials.

This really brings in some kind of PoS at first look but, unfortunately, people with hardware advantages can still take advantage of them. The discussed algorithm is a step towards PoS, but it is not a pure PoS, as it inherits a lot of the weaknesses of a PoW algorithm.

What if we completely forget about solving PoW puzzles and simply perform an election between the stakers? The more you stake, the more chance you will have to win the next block. In order to perform such a lottery in a computer, you will need some *_source of randomness_*. Let's suppose we have a source of randomness which gives us uniformly distributed values $0 lt.eq r < 1$.

Assuming we have $n$ stakers with stakes $S_1 \, S_2 \, dots.h \, S_n$ in some agreed upon order, where $S_T$ is the sum of all staked amounts, we know that $S_1 / S_T + S_2 / S_T + dots.h + S_n / S_T = 1$. Thus, if we put these fractions beside each other on a ribbon, the length of the ribbon will become 1. Now if we mark the corresponding location of $r$ on the ribbon, it will go inside one of the stakers' pieces (If it's exactly on a border we'll give it to the guy on the right). We can consider that staker to be the one who is able to generate the next block!

E.g. if Alice, Bob and Charlie have staked 5, 3 and 2 coins respectively, Alice will get anything below 0.5, Bob will get 0.5 up to but not including 0.8, and Charlie will get the rest. In this example we can even forget about floating point numbers altogether and simply ask for a random digit from 0 to 9!

The million dollar question in this method is, who decides the value of $r$? Obviously, we don't want to rely on a single party to decide the random number $r$ for the whole network. The members of the network cannot verify if the number provided by the centralized entity is indeed random, or if it has been purposefully chosen in a way to maximize his own profit.

An interesting method for deciding the random number here is by using a hash function. If you divide the output of our hash function by $2^256$, you'll get a fraction between 0 and 1 (Not including 1). The input given to the hash function can be obtained from the blockchain itself! We can use the hash of the last block to get the random value $r$ used to elect the winner of the next block!

Unfortunately, there is a problem with our method. Imagine Charlie is elected to produce block $n$. How many different valid blocks could he have made? Even the order in which he puts two independent transactions in the block will affect the hash. Now if one of the two orders happens to elect Charlie again and the other one elects Alice, which order do you think Charlie will prefer?!

Isn't this familiar? That's very similar to what we were doing in Proof-of-Work! The more different versions of the block we have time to consider, the more chances we get in the next lottery. We can claim that our proposed PoS algorithm is still a PoW in its heart!

If we somehow take this power from Charlie, and only give him a single chance to participate in generating the random number, we might be able to do better.

== Trust me, it's random! <trust-me-its-random>

Let's get back to our example with 10 digits. Alice, Bob and Charlie each pick a digit, then we add up the 3 digits and take the remainder of dividing the result by 10. Assuming even one of them has picked his digit uniformly at random, independently of the other two, how random will the result be?

Imagine the other two digits add up to 7. As our honest guy goes from 0 to 9, the result goes through 7, 8, 9, 0, 1, 2, 3, 4, 5 and 6. Every possible answer appears *_exactly once_*!

Unfortunately, if Alice says 3 and Bob says 4 before Charlie has picked his number, Charlie will be more than happy to say 1 and win the lottery! What if we ask each of them to write down his digit on a piece of paper, put it in an envelope, seal it and put it on the table? Once we have all three envelopes on the table, we open them and do our summation.

Now, how can we put a number in an envelope on the internet? I want you to have the envelope, so that I won't be able to change my mind, but at the same time I don't want you to be able to open it until I give you permission!

By the way, we are only discussing the election part of the problem. Even after electing a guy, the rest of the network has to check his block, agree on a history and decide what to do if the guy simply goes to sleep!

== It's time to commit <its-time-to-commit>

Now you probably have some intuition on how cryptographic hash functions work (If you are convinced that the Proof-of-Work algorithm really works). But it's also good to know some of the properties we expect a cryptographic hash function to have:

+ Collision-resistant: It's hard to find a pair of *_different_* $x$ and $y$ where $H \( x \) = H \( y \)$.
+ Preimage-resistant: Given a hash output $y$ of an unknown random input from a large space, it's hard to find $x$ where $H \( x \) = y$.
+ Second-preimage-resistant: Given $x_1$, it's hard to find a different $x_2$ where $H \( x_2 \) = H \( x_1 \)$.

Besides generating proofs of work, there are other interesting things you can do with hash functions. You can use one to *_commit_* to a secret value, and reveal it later. Before opening our 3 envelopes, let's play a much more interesting game with only 2 of them.

== Cryptographic games <cryptographic-games>

A useful example is when you want to play Rock/Paper/Scissors with your friend over the phone. You can agree to shout out your choices simultaneously, but there is always the chance that your friend may hear your choice and make his choice based on that, always winning the game. What if you guys want to play Rock/Paper/Scissors over physical letters? It'll become much harder to prevent cheating! Cryptographic hash functions come in handy here:

+ Alice chooses her option $a$, but instead of revealing $a$ (One of `R`, `P` and `S`), she reveals $H \( a \)$.
+ Just like Alice, Bob chooses $b$ and reveals $H \( b \)$.
+ Now both Alice and Bob have committed to their choices, so they can reveal them.
+ They both check if their opponent's choice matches the committed value.
+ If everything is alright, the winner is determined according to $a$ and $b$.

There is a problem with this approach. Since the options are very limited, both Alice and Bob can calculate a table of all 3 possible choices and their respective hashes. Then they'll be able to know their opponent's move based on the committed value. We can prevent this by introducing an extra random value appended to the input of the hash function. Let's call it a _salt_. Unlike the salt you may have seen stored beside a password hash in a database, this one must be kept *_secret_* until it's time to open the envelope.

Now there are two things we want from our envelopes. I shouldn't be able to figure out what's inside yours, and you shouldn't be able to give me two different ways of opening it. The first property is called *_hiding_* and the second one is called *_binding_*. For our little game we'll use SHA-256 with 16 fresh random bytes per move. We'll also put the name of the player in there, so that Bob can't just send Alice a copy of her own envelope!

The following Python code will let you generate commitments for participating in a cryptographic Rock/Paper/Scissors game:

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

Send only the `Commit` line for now! After both you and your opponent have got each other's commitments, you may reveal your choices and respective salts. The following Python code may be used for finding the winner (Keep the `commitment` function from above):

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

== Committing to a set of values <committing-to-a-set-of-values>

Not only can you commit to a single value, but you can commit to multiple values, and later prove the existence of a certain value in the set. Here is a silly cryptographic game where committing to a set of values might be useful. Imagine I have chosen a number between 0 and 1000, and I want you to make 20 guesses on what my number is. You may take 20 random guesses and commit to them by taking the hash of a comma-separated string containing all of your guesses and a random salt. I can then tell you my number, you can reveal your guesses and the salt and I can check:

+ If you really have only chosen 20 numbers, and not more (Just split the comma-separated string by `,` and check its length, accounting for the salt)
+ If your guess list includes my number

Now, there is a problem. What if the guess list is very large? (Imagine millions of numbers, and of course a much bigger range to choose from!) You have to reveal all of your guesses, otherwise I can't check if your commitment matches your numbers. Is there any way you can prove the existence of a certain number in your list, without revealing all the other numbers you have in the list? (Both for privacy and performance reasons.) There is!

Binary trees are your best friend, any time you want to optimize the space-efficiency or computation-efficiency of something related to computer science!

#plate("merkle.svg", 76%)[Making a tree out of the values you want to commit to! How many hashes do you need to send me together with guess number 2?]

Let's play with 4 guesses for now. Take the hash of each guess together with its own random salt. Now put the hashes beside each other two by two and take the hash of each pair. Keep doing this until you have a single hash. This is called a *_Merkle tree_* and that last hash, the root of the tree, is the only thing you give me before I tell you my number.

```python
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

You didn't even tell me your first two hashes separately! Now imagine the tree had $2^20$ leaves. I would only need one neighbor per level, i.e. 20 hashes, to get all the way up to the root. Remember the question we had about Plasma Cash? A whole block can be represented by a single root, and I can ask you for the path corresponding to my coin.

Notice the `L` and `P`. I don't want a pair of hashes to be mistaken for a guess! We also have to agree on the shape of the tree beforehand. E.g. for our game with 20 guesses we can use a tree with 32 leaves, require exactly 5 neighbors and only accept positions 0 to 19. I'll use the bits of the position, starting from the least significant one, to decide whether to put each neighbor on the right (0) or on the left (1). Just giving me a path of arbitrary length to a hash doesn't prove that you had only 20 chances!

== Inventing a new math <inventing-a-new-math>

Remember that we defined an addition operation on a bunch of points, and also claimed that 1 divided by 3 can be equal to 13? Now I would like to take a few steps back and see how far we can go with this idea of inventing new kinds of math.

The math we are used to is all about different operations you can perform on numbers. You can add them, subtract them, multiply them or divide them by each other. These operations (If you are not really into math) only make sense if the operands are numbers. For example, you can't add an apple to an orange and get another fruit, it's meaningless, because the definition of addition is meaningless in case of fruits. But let's assume it's possible, and try to invent some new kind of math for fruits. Imagine the fruits we are working with in our new math are: Apple, Orange and Banana. There are 9 different possibilities when fruits are added together ($3 times 3$), and since the result of adding two fruits is also a fruit, there will be a total of $3^9$ ways we can invent the $+$ operation on fruits. Here is an example:

#table(
    columns: 3,
    table.header([A], [B], [A + B],),
    [Apple], [Apple], [Orange],
    [Apple], [Orange], [Orange],
    [Apple], [Banana], [Apple],
    [Orange], [Apple], [Banana],
    [Orange], [Orange], [Orange],
    [Orange], [Banana], [Banana],
    [Banana], [Apple], [Apple],
    [Banana], [Orange], [Orange],
    [Banana], [Banana], [Banana],
)

Unfortunately, the math we have just invented on fruits does not obey some of the properties we are used to when adding numbers. For example, you might expect that $O r a n g e + B a n a n a$ is equal to $B a n a n a + O r a n g e$, but in our new, randomly invented math, that's not the case. There are other missing features too, for example: $\( A p p l e + O r a n g e \) + B a n a n a$ is not equal to $A p p l e + \( O r a n g e + B a n a n a \)$! Try to redesign the $+$ operation, so that we have the mentioned properties in our fruit-math too.

Here is an example of a fruit-math that perfectly obeys the mentioned laws:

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

Let's make our fruit-math more interesting. Addition is not the only operation we can do on numbers. We can do multiplications too. Just like addition, multiplication of fruits is also meaningless (Even more meaningless than addition!), but that's ok, just like what we did with the addition operator, we can also design a table for multiplication. There will be $3^9$ different possible definitions for $times$. If we start with a random table, we will lose some of the properties the $times$ operator has on regular numbers. In case of regular numbers, we know that $a times b$ is equal to $b times a$. There is also one very important property that we have on regular numbers. $a times \( b + c \)$ is equal to $a times b + a times c$. Try to design a $times$ operator on fruits so that it obeys these properties too. You might reach a table like this:

#table(
    columns: 3,
    table.header([A], [B], [A \* B],),
    [Apple], [Apple], [Apple],
    [Apple], [Orange], [Apple],
    [Apple], [Banana], [Apple],
    [Orange], [Apple], [Apple],
    [Orange], [Orange], [Orange],
    [Orange], [Banana], [Banana],
    [Banana], [Apple], [Apple],
    [Banana], [Orange], [Banana],
    [Banana], [Banana], [Orange],
)

Now which fruit is playing the role of 0? Add an Apple to anything and see what happens! How about 1? Multiply anything by an Orange. How much is minus an Orange? Which fruit should I add to an Orange to get an Apple? A Banana!

Let's insist on having all these properties. In both operations, changing the order of the operands or moving the parentheses shouldn't matter. Multiplication should distribute over addition. We need two different fruits playing the roles of 0 and 1, every fruit should have a negative and every fruit except 0 should have a multiplicative inverse (Try dividing an Orange by a Banana!). Mathematicians refer to such a math with a finite number of elements as a *_finite field_*.

One clever way to easily extract new fruit-maths is to substitute the fruits in our current tables with another permutation of fruits (E.g. change Apple to Banana, Banana to Orange and Orange to Apple). But who are we going to fool! These tables are still somehow equal to the first ones, and we haven't really invented a new math! There is even a scientific word for it, the fields generated this way are actually *_isomorphic_* to each other.

Strangely, out of $3^9 times 3^9$ possible ways we can fill the two tables, only 6 of them give us a field, and all 6 are isomorphic to each other! You can choose your zero in 3 different ways and your one in 2 different ways. Now what can $1 + 1$ be? It can't be 1 (Subtract 1 from both sides). And if it were 0, adding 1 would exchange 0 and 1, leaving the third guy unchanged, which is also impossible! So we have found our third fruit. Try filling the rest of the tables yourself.

Now imagine we substitute Apples, Oranges and Bananas with numbers under 3 (0, 1, 2), respectively. Here is how the addition and multiplication tables will look:

#table(
    columns: 3,
    table.header([A], [B], [A + B],),
    [0], [0], [0],
    [0], [1], [1],
    [0], [2], [2],
    [1], [0], [1],
    [1], [1], [2],
    [1], [2], [0],
    [2], [0], [2],
    [2], [1], [0],
    [2], [2], [1],
)

#table(
    columns: 3,
    table.header([A], [B], [A \* B],),
    [0], [0], [0],
    [0], [1], [0],
    [0], [2], [0],
    [1], [0], [0],
    [1], [1], [1],
    [1], [2], [2],
    [2], [0], [0],
    [2], [1], [2],
    [2], [2], [1],
)

Strangely, we can see that the addition/multiplication tables are basically just modular addition/multiplication! (I.e addition and multiplication modulo 3).

You can use any prime number instead of 3 here and you'll get a finite field. Why not 256 like our computer in the first chapter? Try multiplying 128 by 2. You'll get zero. Now if you could divide both sides by 2 you would conclude that 128 is equal to zero!

== Making things hard <making-things-hard>

Now, let's discuss one of the most fundamental assumptions that made modern cryptography possible. I would like to start with a simple equation. Find $x$ such that:

$ 3^x = 243 $

Finding the correct value of $x$ in such an equation is not going to be difficult. You'll just need to take the logarithm of the right hand side of the equation, and you'll have the correct $x$. You'll basically divide the right hand side by $3$, until it gets $1$. $x$ is the number of times you have done the division.

Let's change the equation a little bit, by switching to a made-up mathematics (E.g mathematics defined on numbers modulo 19) that we discussed earlier! Here is the new equation, try to solve it:

$ 3^x mod med 19 = 4 $

Unfortunately, this equation is not as simple to solve as the previous one. We know how to divide by 3 (Multiply by 13!). But remember, when dividing 243 by 3, the numbers kept getting smaller and smaller. Now divide 4 by 3 in our new math. You get 14! We can still keep dividing until we reach 1, but imagine having to do that with a 256-bit exponent! Let's try the other direction for our little example, by trying different $x$s:

- $3^0 mod med 19 = 1$
- $3^1 mod med 19 = 3$
- $3^2 mod med 19 = 9$
- $3^3 mod med 19 = 8$
- $3^4 mod med 19 = 5$
- $3^5 mod med 19 = 15$
- $3^6 mod med 19 = 7$
- $3^7 mod med 19 = 2$
- $3^8 mod med 19 = 6$
- $3^9 mod med 19 = 18$
- $3^10 mod med 19 = 16$
- $3^11 mod med 19 = 10$
- $3^12 mod med 19 = 11$
- $3^13 mod med 19 = 14$
- $3^14 mod med 19 = 4$

Voila! The solution is $x = 14$! Let's not stop here and keep trying higher $x$s:

- $3^15 mod med 19 = 12$
- $3^16 mod med 19 = 17$
- $3^17 mod med 19 = 13$
- $3^18 mod med 19 = 1$
- $3^19 mod med 19 = 3$
- $3^20 mod med 19 = 9$
- $3^21 mod med 19 = 8$
- $dots.h$

After $3^18$, we'll see that the results are repeating again. It looks like a cycle! In fact, you can start with any number under 19, after multiplying it by 3 for 18 times, you'll get back to that number again!

$ a times 3^18 mod med 19 = a $

Let's try a different modulus this time. For example, let's try 23. This time, you'll see that we are back at 1 after only 11 iterations! Well, what will we get after 22 iterations? Again 1. It seems like:

$ 3^(m - 1) mod med m = 1 $

But that is not the case! Try 25:

- $3^0 mod med 25 = 1$
- $3^1 mod med 25 = 3$
- $3^2 mod med 25 = 9$
- $3^3 mod med 25 = 2$
- $3^4 mod med 25 = 6$
- $3^5 mod med 25 = 18$
- $3^6 mod med 25 = 4$
- $3^7 mod med 25 = 12$
- $3^8 mod med 25 = 11$
- $3^9 mod med 25 = 8$
- $3^10 mod med 25 = 24$
- $3^11 mod med 25 = 22$
- $3^12 mod med 25 = 16$
- $3^13 mod med 25 = 23$
- $3^14 mod med 25 = 19$
- $3^15 mod med 25 = 7$
- $3^16 mod med 25 = 21$
- $3^17 mod med 25 = 13$
- $3^18 mod med 25 = 14$
- $3^19 mod med 25 = 17$
- $3^20 mod med 25 = 1$

Our prediction didn't work out, the cycle happened after 20 iterations and $3^24$ gave us 6 instead of 1! When the modulus is a prime number other than 3, the prediction is guaranteed to work (Fermat's little theorem). Don't try using the reverse of this statement for recognizing primes though. Try 91!

So, how can we predict a number of steps after which we'll get back to 1 in case of a non-prime modulus? Let's count the numbers between 1 and $m$ that have no common divisor with $m$ other than 1. This number is known as Euler's totient function, named after the Swiss mathematician Leonhard Euler, and can be calculated using the formula below:

$ phi \( m \) = p_1^(k_1 - 1) \( p_1 - 1 \) times p_2^(k_2 - 1) \( p_2 - 1 \) dots.h.c p_r^(k_r - 1) \( p_r - 1 \) $

(Assuming $m = p_1^(k_1) p_2^(k_2) p_3^(k_3) dots.h.c p_r^(k_r)$ where the $p$s are different primes)

Now, Euler's theorem tells us that if $a$ and $m$ have no common divisor other than 1:

$ a^(phi \( m \)) equiv 1 med \( mod med m \) $

So, in the previous example, we know that $25 = 5^2$, therefore, $phi \( 25 \) = 5^(2 - 1) \( 5 - 1 \) = 20$. Start with 1 and multiply by 3 for 20 times, we'll get back to 1! Notice that the actual cycle length might be smaller, but it has to divide the number of steps we took, just like how 11 divided 22 in our experiment with 23.

== A mathematical private mailbox <a-mathematical-private-mailbox>

Now, using the facts mentioned above, we would like to design a public-key cryptography system. In such a cryptographic protocol, one can encrypt a message $a$ by calculating $A = a^e med mod med m$ (Where $e$ and $m$ are public for everyone), and the receiver can decrypt it by calculating $a = A^d med mod med m$. We are assuming our message is a number between 0 and $m - 1$.

Let's forget about the generalized form of the totient function and only focus on composite numbers of the form $m = p q$ where $p$ and $q$ are two different primes. In this case, the output of the totient function is $phi \( m \) = \( p - 1 \) \( q - 1 \)$ which means, for a message relatively prime to $m$:

$ a^(\( p - 1 \) \( q - 1 \)) equiv 1 med \( mod med m \) $

(You might first think that $e = p - 1$ and $d = q - 1$ are practical candidates for $e$ and $d$, but they are not, since the right hand side of the equation above is $1$ instead of $a$)

Therefore:

$ a^(\( p - 1 \) \( q - 1 \) + 1) equiv a med \( mod med m \) $

We need to find $e$ and $d$ such that $\( a^e \)^d equiv a med \( mod med m \)$. It would be sufficient for $e d$ to be one more than *_any_* positive multiple of $\( p - 1 \) \( q - 1 \)$. In other words, $d$ can be the multiplicative inverse of $e$ modulo $phi \( m \)$. We already wrote the `egcd` function for this job!

Now let's say Bob calculates $e$ and $d$, gives the numbers $e$ and $m$ to Alice and keeps $d$, $p$ and $q$ for himself. Let's say Alice has a message $a$ which she wants to send to Bob. Instead of $a$, she can send $A$ to Bob. Upon receiving it, Bob can get the original message back:

```python
p, q = 11, 13
m = p * q
phi = (p - 1) * (q - 1)
e = 7
g, x, y = egcd(e, phi)
assert g == 1
d = x % phi
print(m, e, d)

a = 42
A = pow(a, e, m)
print(A, pow(A, d, m))
```

```
143 7 103
81 42
```

What if Alice's message was 11? Our proof doesn't work anymore! But try the code. It still works. Look at the result modulo each prime separately. For each of them either the message is zero modulo that prime and remains zero, or we can use Fermat's little theorem. So the difference between the original and the recovered messages is divisible by both primes, and thus by their product.

This is the mathematical idea behind *_RSA_*. Why did Bob hide $p$ and $q$? Remember how easily we calculated $d$ once we knew those two numbers! In practice very large primes are used. And even with very large primes you shouldn't directly encrypt your letters with this formula. If my message is either "yes" or "no", you can simply encrypt both of them with my friend's public key and compare the results with what I sent him! Real encryption schemes like RSA-OAEP use randomized encoding.

== Diffie-Hellman <diffie-hellman>

We have two people who want to send physical letters to each other. They can send their letters through a postman (Who unfortunately is very nosy!). They don't want the postman to read the letter. Sender and receiver both have a lock that they can put on a box, and the key to their own lock. They can't send their keys to each other! How can the sender privately send the letter?

+ The sender puts the letter in the box and locks it and sends it to the receiver.
+ The receiver locks the box with his key too, and sends it back to the sender.
+ The sender opens his own lock and sends it back to the receiver.
+ The receiver may now open the box and read the letter.

#plate("lock.svg", 57%)[The box can be locked with two locks at the same time. Both parties need to remove their locks in order to open the box.]

This is a three-pass solution. Now let's make the life of our postman easier. Instead of sending the letter back and forth, can we agree on a secret number by sending each other a single message each? This is the problem solved by *_Diffie-Hellman key exchange_*.

Alice and Bob publicly agree on a prime number $p$ and a base $g$. Alice picks a secret number $a$ and sends Bob $g^a med mod med p$. Bob picks a secret number $b$ and sends Alice $g^b med mod med p$. Now Alice raises what she received to the power of her own secret number, and Bob does the same. What have they calculated?

$ \( g^b \)^a = g^(b a) = g^(a b) = \( g^a \)^b $

```python
p, g = 23, 5
a, b = 6, 15
alice = pow(g, a, p)
bob = pow(g, b, p)
print(alice, bob)
print(pow(bob, a, p), pow(alice, b, p))
```

The postman saw 8 and 19, and both of our friends calculated 2! Of course in our example the postman can try all the numbers on a piece of paper. In practice, with appropriately chosen large parameters, we assume calculating the shared value from the two public values is very difficult. We can derive an encryption key from the result.

You might remember that our postman was not only nosy, he could also write letters! What's stopping him from doing one key exchange with Alice and a separate one with Bob? Nothing in the above algorithm. That's why knowing *_who_* you are exchanging keys with is still important.

== Stealth addresses! <stealth-addresses>

The Diffie-Hellman key-exchange algorithm allows you to calculate a shared secret between two parties, even when someone is eavesdropping on your communication line. Now instead of two people, imagine there are many people participating in a similar scheme, each having their own public key. Assume one of them wants to send a message to another one in the network, but doesn't want other people in the network to know whom he wants to talk with. As a first step, let's broadcast the message to everyone, instead of routing it to the desired destination. Now how does the poor receiver even figure out that the message was meant for him?

Let's do the same calculation with points on our elliptic curve. Remember that instead of multiplying two numbers we were adding two points, so instead of raising a number to a power we'll be multiplying a point by a number!

- Bob generates a key $m$ (Master private key), and computes $M = m G$ (Master public key).
- Alice generates a temporary key $r$, and publishes the temporary public key $R = r G$.
- Alice can compute a shared secret $S = r M$, and Bob can compute the same shared secret $S = m R$. Both of them are calculating $\( m r \) G$!
- Let's interpret the hash of the shared point as a number $t$ modulo $N$. Alice can calculate a new public key for Bob: $B = M + t G$.
- Bob can compute the corresponding private key $b = \( m + t \) med mod med N$. Multiply it by $G$ and see what you get!

Now, the receiver may listen to all the temporary points broadcast in the network, calculate the corresponding public keys and see if someone was meaning to communicate with him. As an example, Alice could put a lock on a coin using $B$ instead of $M$. Alice knows whose coin it is. Bob can recognize the coin and spend it. But the poor guy sitting there looking for Bob's public key in the transactions never sees that key!

Of course we haven't made the whole transaction invisible. We haven't even tried to hide the amount or the time at which it happened. And how can Bob later prove that he was entitled to something, without having to show everybody which transaction we are talking about?

== Do my computation! <do-my-computation>

I have always been very curious about different ways we can write programs. Object Oriented, Functional, imperative and etc, all require different kinds of thinking, and it was always exciting for me to learn new languages that introduce a new kind of thinking. For years I had been out of languages that were truly introducing a completely new concept, but R1CS is one of the most interesting ways you can program stuff.

R1CS doesn't actually give you a set of instructions to write your program with, it is not a language at all. It's a way you can specify the computation you desire, by giving someone a bunch of math equations to solve. You don't even care how he solves them, as long as all of the equations hold true!

R1CS, short for Rank-1 Constraint System, is a system of equations in which each equation has the form $A times B = C$. Each of the 3 guys can be a sum of variables multiplied by constants, plus a constant. E.g. $\( 2 x + 3 y - 1 \) times \( z + 1 \) = 4 x$ is fine. All our calculations are done in a finite field.

Imagine I give you the following equations and ask you to find all possible $a$, $b$ and $c$ values that satisfy all the equations at the same time.

+ $a times \( 1 - a \) = 0$
+ $b times \( 1 - b \) = 0$
+ $a times b = c$

Obviously, since the first and second equations are just quadratic equations, they have two roots, which are zero and one. Knowing the different possible values for a and b we can write a table for it.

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

== Migrating to bit representations <migrating-to-bit-representations>

Obviously, since we can emulate logical operators through plain math operations, we can do pretty amazing stuff too, but the variables in our circuits are normally holding numerical values, and not bits. Fortunately, there are ways we can migrate a numerical variable into its bit representation, by putting constraints like this:

- $a_0 times \( 1 - a_0 \) = 0$
- $a_1 times \( 1 - a_1 \) = 0$
- $a_2 times \( 1 - a_2 \) = 0$
- $dots.v$
- $a_(n - 1) times \( 1 - a_(n - 1) \) = 0$
- $2^0 a_0 + 2^1 a_1 + 2^2 a_2 + dots.h + 2^(n - 1) a_(n - 1) = a$

Assuming the original value is in the variable $a$, given these constraints, the solver has no way but to put the bit representation of $a$ into the variables $a_0 \, a_1 \, dots.h \, a_(n - 1)$, provided that the number fits in $n$ bits and our prime modulus is bigger than $2^n - 1$. Why the second condition? Try describing 0 using 5 bits modulo 19. Both `00000` and `10011` will satisfy your equations!

== Checking zeroness <checking-zeroness>

Given two variables $a$ and $z$ (And an auxiliary variable $t m p$), we would like to check if the value of $a$ is zero, by enforcing the value of $z$ to be 1 in case $a = 0$ and making it $0$ otherwise.

- $t m p times a = 1 - z$
- $z times a = 0$

Now, if $a$ is not zero, $z$ has no choice but to be zero in order to satisfy the second constraint. If $z$ is 0, then $t m p$ should be set to the inverse of $a$ in order to satisfy the first constraint. The inverse of $a$ exists, since $a$ is not zero. If $a$ is zero, then the first constraint is reduced to $z = 1$. In this case what should we put in `tmp`? Whatever the hell we want!

== Computer programs inside polynomials <computer-programs-inside-polynomials>

Remember the 3 equations we wrote for our AND gate? Let's ask the person who solved the equations to write down the 3 numbers he has multiplied on the left hand side, the 3 numbers he has multiplied them by, and the 3 results we expect him to get. Let's say he claims to have found a solution with $a = 1$, $b = 0$ and $c = 0$:

#table(
    columns: 4,
    table.header([Equation], [Left], [Right], [Result],),
    [1], [1], [0], [0],
    [2], [0], [1], [0],
    [3], [1], [0], [0],
)

Now instead of a table I would like to have a function which I can give the row number to and get back the corresponding number in a column. You might say, well, isn't that the very definition of an array?! Yes! But I want my function to be a *_polynomial_*.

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

Now we can say something very interesting about our little program. The result is correct if and only if the polynomial calculated by `difference` is divisible by $\( x - 1 \) \( x - 2 \) \( x - 3 \)$, without any remainder. Why? Because a polynomial having a root at $i$ is divisible by $x - i$. We have converted the problem of checking a whole bunch of multiplications into a single polynomial divisibility problem!

We still have a long way to go before being able to build a general-purpose zero-knowledge proof system. E.g. if I let you give me 3 arbitrary polynomials, you can give me 3 zeros and I'll be more than happy with the result of my division! The polynomials have to be tied to the very same values of the variables in the very same program. And giving me the polynomials themselves can reveal the values you used.

=== How can I prove that I know something without telling you what it is? <how-can-i-prove-that-i-know-something-without-telling-you-what-it-is>

Imagine I tell you that I know two bits which when ANDed together give me a 0. I would like to prove this to you without telling you which of the 3 possibilities I have in mind. The 0 is public, the values I put in the wires in order to satisfy the equations are called a *_witness_*. Of course proving such a thing to you is very stupid since you yourself can instantly come up with a witness too!

Let's pick a much more interesting problem. I give you a point $D$ on our elliptic curve and claim that I know a number $d$ such that $D = d G$. Does this sound familiar? We have already played this game in the section on signatures!

Let's play the interactive version of the game again, with the public key `D` we generated in the section on signatures. This time let's allow our random numbers to be anything from 0 to $N - 1$, including 0. I give you $R$, you pick a random $e$ independently of what I gave you, I give you $s = \( r + e d \) med mod med N$, and you check if $s G = R + e D$.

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

=== Let's hide the wires! <lets-hide-the-wires>

But I cheated a little bit. I promised you a proof about a program, and ended up proving that I know a single number! Let's get back to our AND gate. This time, before you tell me what to calculate, I'll put each of the two bits in a separate envelope and give you the envelopes. Now ask me to AND the contents of the envelopes and tell you the answer. How would you check my answer without opening the envelopes?

We'll need a very special kind of envelope, called a *_Pedersen commitment_*. Let's pick another point $H$ on our curve, for which neither of us knows how many copies of $G$ were added together to get it. To put the number $x$ in an envelope, I pick a fresh random number $r$ and give you the point:

$ X = x G + r H $

Notice that even if $x$ is a single bit, adding that random point completely hides it. And here is the lovely feature of our new envelopes. Add two envelopes together. You have an envelope containing the *_sum_* of the two numbers inside, with the sum of their random numbers as its randomness! You can even multiply an envelope by a constant. What part of our R1CS equations can't we do yet?

Yes, multiplying the contents of two envelopes together. Let's say our equation is $x y = z$ and the corresponding envelopes are $X = x G + r H$, $Y = y G + s H$ and $Z = z G + t H$. All the numbers we put inside the envelopes are now calculated modulo $N$, the order of the group, not 19.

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

You should get 3 `True`s. Try changing `z` from 0 to 1 just before the last check! Unless you managed to pick 0 out of $N$ possible questions, the last check will fail. And just like the previous game, if you knew the question beforehand, you could pick the 3 answers at random and calculate `first` and `second` backwards, without having to know the contents of the envelopes.

Now how many lines of Python did we write in order to convince someone that we have correctly executed a *_single AND gate_*?! You can imagine putting an envelope on every internal wire of a bigger circuit, using the very same envelope everywhere that wire is used, and repeating this game for all the constraints. The verifier is going to be very busy though. One of the reasons people go through all the trouble of putting programs inside polynomials is to make it possible to check a large computation with a small proof. Our little interactive example doesn't do that. And of course no one has proved that I have actually run any particular Python code. I have proved something about the relationship between the inputs and the output.

== Anonymous transactions <anonymous-transactions>

In the section on privacy in the Bitcoin paper, Satoshi describes an interesting difference between Bitcoin and the traditional banking system. In case of a bank, we try to keep the transaction itself private. In case of Bitcoin we publish the transaction to the whole world and hope that people won't know who the parties are! This is a form of *_pseudonymity_*. In some aspects Bitcoin ended up even less private than conventional bank transfers!

In Bitcoin, it's the transaction outputs with those funny locks that are being spent, and not a single one of them has to have your name on it. But the problem is, as soon as an address gets related to an actual identity in the real world, the money may get easily traceable afterwards. The creation of this relation can be as simple as depositing your cryptocurrency to an exchange, in which you have disclosed your identity by going through KYC (Know Your Customer) procedures.

Now, can we make it hard for others to understand the interactions between different addresses within a public blockchain?

== Tornado Cash <tornado-cash>

Imagine a bank with 100 customers, each of whom has deposited exactly 1 coin. At the time of the deposit, instead of asking for your name, the bank asks you for a commitment to a secret and puts it in a Merkle tree. Now how can you convince the bank that one of those coins is yours?

Easy! Open your envelope and show the path from your leaf to the root of the tree. Unfortunately, now the bank knows which deposit you are talking about. But what if you could give the bank a zero-knowledge proof that you know how to do this, without actually showing the bank the contents of your envelope or even the path?!

There is a very serious bug in our bank. How many times can you withdraw your coin? Remember that the poor bank doesn't even know which leaf to remove from the tree after paying you!

Let's put two random numbers in each envelope. One of the things you have to give the bank when withdrawing your coin is the hash of the first number, called a *_nullifier hash_*. As part of the very same proof you have to convince the bank that this is indeed the hash of the first number inside the envelope you know how to open. Now the bank simply keeps a list of the nullifier hashes it has already seen. You can produce a new proof, but you can't change the number you have already committed to!

This is roughly the idea behind the fixed amount pools of Tornado Cash, where our imaginary bank is a smart contract on Ethereum. The 100 deposits in our example form what we call an *_anonymity set_*. Now imagine you happen to be the very first customer of our bank, and want to withdraw your coin before anybody else has made a deposit. How much privacy did all our fancy mathematics buy you?!

== You don't need to tell everyone you're getting private! <you-dont-need-to-tell-everyone-youre-getting-private>

I would like to include a section about one of the exciting discoveries that my colleagues and I made in a blockchain research lab where I worked. Here is the story.

When I joined the lab in 2023, one of the first things we began researching was privacy solutions for blockchains. We were bold enough to try thinking about a completely new way of achieving privacy on blockchains, but we quickly faced a fundamental issue: the concept of privacy in cryptocurrencies depends heavily on the number of users who actually use the protocol. In fact, it doesn't matter how sophisticated a privacy protocol is---if only a few people use it, it is essentially useless.

So creating a completely new privacy-oriented cryptocurrency with zero users seemed worse than simply trying to build a cryptocurrency-mixing smart contract on a popular blockchain with a virtual machine (like Ethereum). However, convincing users to actually use such a smart contract was also difficult. There were also cases where developers of these kinds of smart contracts ended up in jail (a sad story---we still live in a world where you can be arrested merely for writing open-source software; see the story behind Tornado Cash). Governments can also easily ban the use of privacy-related smart contracts.

The legal uncertainty around privacy protocols makes many crypto users paranoid about using them at all. People often refuse to use Tornado Cash because as soon as they deposit funds into those contracts, they come under scrutiny. But software with a cypherpunk spirit should be powerful enough to allow you to go private *without anyone noticing*.

What if I want to use Tornado Cash without announcing to the entire world that I'm using it? I want my entrance into a privacy protocol to be *plausibly deniable*. In other words, I want to transfer my crypto to a privacy protocol in such a way that no one can ever prove that I made that deposit. That was exactly what we were thinking about.

At first it seemed like a dead end, but the breakthrough happened at lunchtime. I was discussing the problem with my friend Hamid when an idea came to mind: what if we sent ETH to an address that has no private key behind it and somehow created a zero-knowledge proof to demonstrate that fact? Is there any way we could create a *provably unspendable address*?

I mean, sure---I could generate a random string, give it to you, and say that if you send your ETH to this address, it will be burned. But would you believe me? You would probably assume that I'm lying and that I actually possess the private key corresponding to that address. There would be no way for me to prove that the address I gave you is truly random unless we used a source of randomness that we both trust---like a third party that generates random values.

After thinking about it for a while, the solution became obvious: a cryptographic hash function is an excellent source of randomness.

Imagine I tell you to send your ETH to the address `0xf7Adb1...4F23` and claim that it is a random address with no private key. You wouldn't believe me. But now imagine that I give you a string, like `"Hello"`, and you run a hash function on it: `H("Hello")`. Suppose the output of that hash function turns out to be `0xf7Adb1...4F23`. Now you can be confident that I do not possess the private key to that address, because it is extremely difficult (essentially impossible) to find a private key such that:

`PubKey(PrivKey) = H(Something)`.

Now imagine that the blockchain we are working with maintains a Merkle tree of all accounts that exist in the ledger. With the help of zero-knowledge proofs, we could prove that:

+ There exists an account within the Merkle tree with address `A` and balance `X`.
+ Address `A` is equal to `H(secret)`.

This would give us a *Private Proof of Burn*. If we then added a new transaction type to the hosting blockchain that allows the secretly burned currency to be re-minted, we would have a plausibly deniable privacy solution built directly into the blockchain itself. The anonymity set would consist of all accounts with zero outgoing transactions---and in a mainstream blockchain there are many of them. That means a massive anonymity set from day one.

We eventually published this idea as an improvement proposal for the Ethereum blockchain (although the idea could be applied to other blockchains as well). If you're curious to learn more about it, it is numbered *EIP-7503*. It hasn't been implemented by the core developers yet, but people are still discussing it.

Let's see what happens!

== Tor network <tor-network>

Tor is a famous piece of software, but its usage is interpreted differently around the world. For someone living in a free country, Tor is mostly a tool for achieving privacy on the internet. On the other hand, in a country with restricted internet, Tor is known as a tool for circumventing censorship!

There are times you want to access a website, but you don't want anyone to know you have accessed it. Tor is different from a simple proxy. In case of a simple proxy, the proxy server knows the IP address of the requester, and knows the IP address that the requester wants to connect to (Even when the contents of the messages cannot be understood by the proxy thanks to the magic of HTTPS). So we have to trust the proxy server, which is not guaranteed not to be evil!

The Tor network has a smart and innovative idea. What if we make it so that even the guy carrying your letter doesn't know both ends of the story? This is done through entities known as *_onion routers_*.

Imagine putting your letter inside an envelope addressed to your friend. Now put that envelope inside another one addressed to a third postman, and put the result inside yet another one addressed to a second postman. Give the whole thing to the first postman. He knows you, and upon opening the outermost envelope he knows which postman he has to give the rest of the envelopes to. The last postman knows your friend, but he got the letter from another postman, not from you!

In a typical Tor circuit to an ordinary website, 3 relays do something similar with layers of encryption. Each one peels off a layer, hence the onion! Of course the letter itself should still be encrypted all the way to your friend. And if you start your letter with "Hi, it's me, Keyvan!", don't blame the onion for not hiding your identity from the receiver! Even without introducing yourself, someone able to observe both ends may be able to relate the two by the timing and amount of traffic.

== When they cut your voice <when-they-cut-your-voice>

I'm writing this at midnight on March 10th, 2026, from Tehran, Iran, in the middle of one of the heaviest air attacks my country has ever seen. The war started nearly seven days ago, and the internet has been shut down since day one. The government is clearly scared of people connecting with each other, since regime change is something that has been on people's minds for a long time. Even the most sophisticated VPNs do not work, yet I, and many others, are still able to connect. Because when there is a will, there is a way! Especially if you are good with computers.

In this section, I'm going to discuss one of the coolest kinds of software that exist today (thanks to dictatorial governments): internet anti-censorship software.

I'll explain the concept using the analogy of you (i.e., the client) and your friend (i.e., the server) trying to communicate through a telephone line, while bad guys try to prevent you from doing so. We'll start with the simplest ways the bad guy can cut your connection, then gradually move to more sophisticated methods, and try to mitigate them. The main rule is this: you have to make it *_costlier_* for the bad guy to cut your voice.

=== What if they eavesdrop? <what-if-they-eavesdrop>

Imagine the bad guys are spying on your telephone lines and listening to what you and your friend say. Based on the content, they can, and will, decide to hang up your call. Well, in that case, the solution is simple! You and your friend communicate using encrypted messages. The spy may no longer understand what you are talking about and will have no excuse to end your call.

Back in the old HTTP era, internet providers could easily eavesdrop on what you were searching for on Google and decide not to send back Google's response if they did not like what you were looking for. When HTTPS came along, they could no longer do that, because all the communication they could see between you and Google became a random stream of gibberish bytes.

As a result, the only way to prevent you from searching for “that specific thing” would be to completely block access to Google. Completely blocking Google is a costly decision, so they may decide to give up on this one and simply allow you to search for whatever you want.

=== What if they don't let me dial at all? <what-if-they-dont-let-me-dial-at-all>

The bad guy may have some kind of blacklist---numbers that you are not allowed to call. Assuming that you still have access to most numbers, you may ask a third person (i.e., a proxy) who has unlimited access to all other numbers to do the dialing for you. You dial the proxy, the proxy dials your friend, and then the proxy simply puts both telephone handsets near each other so that you can talk with your friend as if you had dialed them directly.

Ah, but what if I don't want the proxy to listen to my messages? Well, that's not a serious problem thanks to modern cryptography. You can always securely exchange an encryption key with the other party and start talking privately, even if every single bit of information passing through your communication line is being eavesdropped on.

=== What if the bad guys detect you're proxying? <what-if-the-bad-guys-detect-youre-proxying>

When you want to use a third person as a proxy for your call, you would probably start the conversation with something like this:

`Hey friend, do me a favor: dial Keyvan for me and proxy my voice!`

If you put yourself in the bad guy's shoes, you can clearly see that there is something suspicious about this call. Someone is trying to bypass your blacklist. The bad guy might get triggered when he sees someone saying a specific phrase like “Hey friend, do me a favor” and block the connection right away.

A practical example is when your connection gets terminated when you try to communicate with a server using something too obvious, like the SOCKS5 protocol. That's a kind of protocol-level filtering.

Again, we're smarter than the bad guy. The incredible fact is that once our connection with someone becomes encrypted, the bad guy may no longer be able to tell whether we are using the intermediary person as a proxy or simply talking to them directly. We just have to pretend that we are doing something normal, like having a simple encrypted conversation.

For example, what if we simply start with something like:

`Hey friend, what's up? Let's communicate privately!` _The rest is encrypted._

Then, inside the encrypted section, we include the real instruction: `Hey! Dial Keyvan for me ;)`

Some protocols take this *_pretending_* idea to the extreme. For example, there is a protocol called Trojan that follows this general idea.

Imagine you have a real website---for example, a blog. By _real_, I mean that when you visit the website with a browser, you actually receive legitimate content. The bad guy cannot easily recognize that something suspicious is happening on that server, because everything appears normal. In fact, he can make an HTTPS request himself and see that the server returns real content.

The Trojan protocol suggests the following: let the web server secretly listen for certain clues that trigger it to become a proxy server. For example, imagine there is a password. If you somehow include this password in the body of your HTTPS request, the server will recognize you and start acting as a proxy. However, if the password is not present, the server behaves as if you simply sent a malformed or meaningless request.

For example:

If you send:

```
"Hey, the password is Ginger. Dial Keyvan for me ;)"
```

and the password is correct, the server might respond with something like:

```
"Alright, here is the result:"
```

But if the password is incorrect, it may respond as if it has no idea what you're talking about:

```
"What password? What the hell are you talking about?"
```

Now imagine you are the bad guy. What can you do to prevent people from connecting like this? Other than blocking all HTTPS traffic (which is certainly not practical) or massively expanding your blacklist, there are not many easy options.

In other words, it becomes *much more costly* for the bad guy to block your internet access. Mission accomplished.

You get the point! Again, I'm not going to explore the implementation details, since this book focuses on general ideas rather than low-level specifics. But from here, you should be able to understand how these protocols work---and maybe even design your own if your internet provider decides to restrict your access.

Cryptography is the main reason why it has got difficult for the governments to prevent people from getting whatever information they want out of the internet. Encrypted information is impossible to analyze, and there is no way a man-in-the-middle can distinguish between someone actually opening a legit (In the government's opinion!) website and someone who is trying to break the rules.

Both of those people are putting bit streams on the wires which look completely random to an external observer.

Anti-filtering software is typically software that proxies your internet traffic through a third computer, a computer that is accessible by you, and has access to the free internet. So, instead of directly communicating with the target computer (Which is black-listed by your government and all the incoming/outgoing data from/to that computer is blocked) you will ask someone else to do it for you and return you the result. There are internet protocols designed exactly for that purpose. The simplest one of them is a protocol named SOCKS (If you know what SOCKS is, chances are you are living in an awful country!)

The SOCKS protocol, although very simple, is easily detectable by internet providers. Because in the SOCKS protocol, you shout out, in plain text, that you are using SOCKS5 and asking the other computer to proxy the traffic for you.

Many browsers and operating systems allow you to set SOCKS proxies and natively support them. But, if SOCKS is such an obvious and easy target for internet blockers, why is it so popular across anti-filter software?

The truth is, the SOCKS proxy protocol is mostly used as a means for sending data from your browser to an executable on your own computer (Fortunately, governments can't restrict the processes in your computer from communicating with each other!), and that executable might simply be an internet usage tracker, or anti-filter software that uses an entirely different and more sophisticated protocol for proxying your traffic!

Let's simulate a single conversation with a SOCKS5 server in Python. Remember those two telephone handsets? `socket.socketpair()` gives us two telephones that are already connected to each other! We'll use one pair for the conversation between our imaginary browser and the proxy, and another pair between the proxy and our imaginary website. All 3 guys live inside the very same Python program.

The browser is going to ask for a connection to `127.0.0.1`, port 8000, which in our imaginary world is the only website that exists. We don't even need to have a real web server listening on that port.

```python
import socket
import struct

def receive(src, n):
    data = b""
    while len(data) < n:
        part = src.recv(n - len(data))
        if not part:
            raise EOFError()
        data += part
    return data

def relay(src, dst, n):
    dst.sendall(receive(src, n))


browser, client = socket.socketpair()
remote, website = socket.socketpair()
with browser, client, remote, website:
    # Version 5, one method, no authentication
    browser.sendall(bytes([5, 1, 0]))
    version, nmethods = receive(client, 2)
    methods = receive(client, nmethods)
    if version != 5 or 0 not in methods:
        raise ValueError("Unexpected greeting")
    client.sendall(bytes([5, 0]))
    print(list(receive(browser, 2)))

    # CONNECT, IPv4 address, port
    addr = socket.inet_aton("127.0.0.1")
    browser.sendall(bytes([5, 1, 0, 1]) + addr)
    browser.sendall(struct.pack("!H", 8000))

    if receive(client, 4) != bytes([5, 1, 0, 1]):
        raise ValueError("Unexpected request")
    ip = socket.inet_ntoa(receive(client, 4))
    port, = struct.unpack("!H", receive(client, 2))
    print(ip, port)
    if (ip, port) != ("127.0.0.1", 8000):
        raise ValueError("No such website!")

    # We already have a connection to our imaginary website
    client.sendall(bytes([5, 0, 0, 1]) + addr + struct.pack("!H", 9000))
    reply = receive(browser, 10)
    print("Success?", reply[1] == 0)

    browser.sendall(b"Hello!")
    relay(client, remote, 6)
    print(receive(website, 6))
    website.sendall(b"Hi!")
    relay(remote, client, 3)
    print(receive(browser, 3))
```

```
[5, 0]
127.0.0.1 8000
Success? True
b'Hello!'
b'Hi!'
```

By the way, why did I write a whole function for receiving 2 stupid bytes? When you ask a stream socket to give you 2 bytes, it may give you a single byte for now and the other one later! We have also cheated a little bit by knowing the length of the conversation in advance. In a real proxy the two guys can keep talking simultaneously, without having to tell us how much they are going to talk.

It's not a very useful proxy yet, since the traffic isn't going through a second server. It's just an extra hop on your own machine.

But you can still do interesting things with it. For example, you could track the amount of traffic passing through the proxy and log it somewhere, or impose limitations on connections when certain rules are met (which is, of course, exactly the opposite of what we were aiming to do).

Now, if you run a SOCKS5 server on another computer and then set your browser's proxy to the IP address of that server along with the port on which the proxy is running, your traffic will effectively go through another computer. If that computer is located in a network with fewer internet restrictions, you may be able to bypass those limitations.

However, your internet provider can easily prevent you from making SOCKS5 requests altogether, and doing so is fairly straightforward. SOCKS5 requests have very distinctive patterns, and detecting them is quite easy.

So what is the point of the SOCKS5 protocol at all if it can be easily detected and blocked? Well, you can use a SOCKS5 proxy as an interface for your browser to pass its traffic to a program running on your own machine, which then proxies your packets using a completely different protocol.

#plate("proxy.svg", 92%)[SOCKS5 is the bridge between your browser and your favorite anti-censorship software!]

Now, there are infinite ways you can implement that *"custom protocol"* part. I'll list some of them here. I won't go into the details since you probably already have good clues about how each of them can be implemented. The general idea is what you need to know:

+ The custom proxy might be a simple protocol hidden inside an HTTPS request on port 443, which from our side looks just like an ordinary web request. Since the body of HTTPS requests is encrypted, an outsider may not be able to distinguish your traffic from other HTTPS requests. There are dozens of different ways and implementations of such a protocol that you can study.

+ Imagine the bad guy has completely shut down the internet and only allows you to use some kind of internal network (intranet). He provides his own "eavesdropped" messenger, which luckily can still be used to communicate with people outside the country. You can exploit that messenger to pass traffic to a server that is listening to the messenger on a free network. Just convert the bytes the browser sends through SOCKS5 into a base64 encoding or something similar (which the messenger allows you to transfer), read the messages on the second server, and respond accordingly. This is something people actually implemented during Iran's protests in 2022. See how creative people can get under severe limitations!

+ Now imagine the intranet no longer exists either. There is still hope. If you are still able to communicate with people outside the restricted area in any way, you may still automate packet transfer and implement your own custom protocol. For example, imagine phone calls are still available. As mentioned in Chapter 2, you can transmit data using sound waves. What if you write software that encodes the packets you receive through the SOCKS5 proxy from your browser into sound, and transmit that sound through your phone line to a server listening on the other side? That server could decode what it hears and send responses back. You could literally transfer a video through your favorite messenger without feeling that you are connected through such an unusual medium.

+ Here is another clever way people managed to connect to the internet during Iran's 2026 protests without transferring packets through a strange medium: the DNS protocol. DNS is probably the costliest service to block and likely the last thing the bad guy can disable. I do not yet know the exact reason, but somehow the bad guy cannot easily block DNS requests (even those going outside). For example, if you try to resolve the address `hello-my-dear-proxy-protocol.my-domain.com`, even through the bad guy's internet provider DNS server, it will still ask the nameserver of `my-domain.com` for the IP address of `hello-my-dear-proxy-protocol.my-domain.com`, even if you have zero access to `my-domain.com`. See? You were able to send something (the string `hello-my-dear-proxy-protocol`) to a server you otherwise cannot access. Now imagine placing your browser packets inside those subdomains and having your DNS server respond with response packets. Pretty cool, right? This method is known as *DNS Tunnel Tool (DNSTT)* in case you want to learn more.

A true cypherpunk will always find a way to stay connected. I hope these ideas help ensure your voice never gets cut off!
