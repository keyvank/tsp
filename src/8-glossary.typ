#import "style.typ": trail
= Glossary <glossary>

Here is what I meant by these words when I used them. Follow a term back to the experiment if the short answer isn't enough.

== A–C <terms-a-c>

#trail(1, "counters-on-steroids")[*Address*] — The number of the storage location, not the value living there. Our data pointer holds an address.

#trail(2, "the-gates")[*ADSR*] — Attack, decay, sustain, release. A note rises, falls to a level, stays there and dies away. Sustain is the level, not the time spent there.

#trail(2, "fourier-transform")[*Aliasing*] — Different signals giving exactly the same samples. A wheel going backwards in a movie may be moving forwards in the street.

#trail(6, "envelope-detector")[*AM*] — Amplitude modulation. The size of the carrier's oscillations follows the signal we want to send.

#trail(1, "exploiting-the-indeterminism")[*Amplitude*] — In a wave, a measure of the size of the oscillation. For a quantum outcome, a complex number whose squared magnitude gives its probability.

#trail(4, "all-you-need-is-attention")[*Attention*] — Using a query and a set of keys to decide how much of each value to mix into an answer.

#trail(4, "worlds-tiniest-gradient-engine")[*Backpropagation*] — Working backwards from an error and adding up the contributions of all the paths by which a number affected it.

#trail(3, "rasterization")[*Barycentric coordinates*] — Three weights locating a point relative to the corners of a triangle. They add up to one.

#trail(4, "tunable-gates")[*Bias*] — A number added to a weighted sum. Subtracting a threshold of 2 is the same as adding a bias of −2.

#trail(1, "hello-world-circuit")[*Bit and byte*] — A bit gives us two choices, 0 and 1. Eight bits form a byte, with 256 possible patterns.

#trail(4, "tensor")[*Broadcasting*] — Reusing a smaller array along compatible dimensions as if it had been repeated.

#trail(3, "beyond-spheres")[*BVH*] — Bounding volume hierarchy. Miss a container and you can skip everything inside it.

#trail(6, "when-capacitors-finally-become-useful")[*Capacitor*] — A component storing energy in an electric field. Its current depends on how quickly the voltage across it changes.

#trail(2, "distribute-sound-radio-stations")[*Carrier*] — A wave we change in a controlled way to carry another signal.

#trail(4, "a-learning-algorithm-made-by-humans")[*Chain rule*] — Multiply the local rates of change along a chain to find its overall rate of change.

#trail(1, "make-it-count")[*Clock*] — A repeating signal coordinating changes of state. Our counter's visible answer changes at a falling edge.

#trail(5, "cryptographic-games")[*Commitment*] — A digital envelope. Hiding keeps its contents private; binding prevents the sender from changing them.

#trail(3, "mathematical-spinners")[*Complex number*] — A number with real and imaginary parts. Multiplying by the imaginary unit rotates its arrow a quarter turn.

#trail(1, "a-playground")[*Compiler*] — A program that translates a program into another representation. An interpreter performs the operations as it reads them.

#trail(2, "impulse-response")[*Convolution*] — Add copies of an impulse response, shifted and scaled according to successive input samples.

#trail(1, "the-manipulator")[*CPU*] — Central processing unit. The part that fetches instructions and makes the specified changes to the machine's state.

#trail(4, "crossentropy")[*Cross-entropy*] — For one known answer here, the negative logarithm of the probability the model gave that answer.

== D–H <terms-d-h>

#trail(4, "a-learning-algorithm-made-by-humans")[*Derivative*] — How quickly the output changes per unit change of the input, in the limit of very small changes.

#trail(2, "fourier-transform")[*DFT and FFT*] — The discrete Fourier transform represents samples by complex frequency coefficients. A fast Fourier transform is an efficient way of calculating it.

#trail(3, "ray-tracing")[*Dot product*] — Multiply matching coordinates and add. For unit vectors the answer is the cosine of their angle. A 3D cross product instead gives a perpendicular vector, or zero for parallel vectors.

#trail(4, "embedding")[*Embedding*] — A row of numbers representing a choice, such as a word. We let the network change the row while learning.

#trail(2, "information")[*Entropy*] — In information theory, the average surprise under a probability model. Fair independent bits give one bit of entropy each.

#trail(5, "inventing-a-new-math")[*Field*] — An arithmetic in which we can add, subtract, multiply and divide by every nonzero element, with the familiar field laws.

#trail(1, "make-it-count")[*Flip-flop*] — A bit of memory that samples its input at a clock edge. A latch instead passes changes throughout an enabled interval.

#trail(2, "frequency-modulation")[*FM*] — Frequency modulation. Change the rate at which the carrier goes through its cycles, keeping track of the cycles already completed.

#trail(1, "one-circuit-to-rule-them-all")[*FPGA*] — Field-programmable gate array. Configurable logic and connections let the same chip implement different circuits.

#trail(2, "frequency-combos")[*Frequency*] — Cycles per second, measured in hertz (Hz). For a spectrum of samples, the index of a bin is not necessarily its frequency in Hz.

#trail(6, "to-add-or-to-remove-thats-the-question")[*G-code*] — A family of languages for commanding machines. In our invented dialect one command moves and another works along a row of cubes.

#trail(4, "gpt")[*GPT*] — Generative pre-trained transformer. Our small imitation predicts the next token using a masked attention block.

#trail(4, "gradient-engines")[*Gradient*] — One partial derivative for each input number, showing how a scalar result responds to small changes.

#trail(2, "hamming")[*Hamming code*] — A code that uses overlapping parity checks to locate a single wrong bit in a block.

#trail(5, "its-time-to-commit")[*Hash*] — A fixed-size result calculated from data. A cryptographic hash is designed to make certain tasks, such as finding two distinct inputs with equal outputs, very difficult.

== I–P <terms-i-p>

#trail(2, "impulse-response")[*Impulse response*] — What a system gives us when the only nonzero input sample is a single 1.

#trail(6, "when-stables-and-unstables-meet")[*Inductor*] — A component storing energy in a magnetic field. Its voltage depends on how quickly its current changes.

#trail(2, "frequency-modulation")[*Integral*] — The accumulated effect of a quantity. Integrating frequency over time tells us how many cycles have gone by.

#trail(3, "gradients")[*Interpolation*] — Estimating a value between known values. Halfway between two samples, linear interpolation gives their average.

#trail(6, "newton-newton-everywhere")[*Jacobian*] — A table of partial derivatives. Each row describes one output and each column corresponds to one input.

#trail(4, "layernorm")[*LayerNorm*] — Here, centering and rescaling each row independently so that a later word can't influence an earlier row.

#trail(4, "crossentropy")[*Logit*] — A score before softmax. It needn't be positive or less than one.

#trail(3, "matrices-programmable-math-objects")[*Matrix*] — A rectangular array. A row of coefficients can describe how to mix several inputs into one output.

#trail(5, "committing-to-a-set-of-values")[*Merkle tree*] — A tree of hashes summarizing an ordered collection. Neighboring hashes along a path let us check inclusion under a known root.

#trail(2, "dummiest-modulation-algorithm-ever-dmae")[*Modem*] — A modulator and a demodulator. One turns data into a signal and the other tries to get the data back.

#trail(1, "when-addition-is-subtraction")[*Modulo*] — Wrapping around at a specified number. For our byte, 257 and 1 give the same remainder modulo 256.

#trail(1, "selective-reading")[*Multiplexer*] — A circuit picking one of several inputs according to a selection number.

#trail(1, "mother-of-the-gates")[*NAND*] — NOT of AND. On two bits, it gives zero only when both inputs are one.

#trail(2, "fourier-transform")[*Nyquist rate*] — Twice the highest frequency in a band-limited baseband signal. We use a sampling rate above it to avoid ambiguity.

#trail(2, "invent-your-sound-palette")[*Octave*] — An interval with a frequency ratio of two to one.

#trail(2, "noises-noises-everywhere...")[*Parity*] — Whether the count of ones is even or odd.

#trail(1, "fetching-the-instruction")[*PC*] — Program counter. The address of the instruction our computer is about to fetch.

#trail(2, "sound-is-data")[*PCM*] — Pulse code modulation. Represent a waveform with samples rounded to a finite set of values and encoded as numbers.

#trail(6, "controlling-the-world")[*PID*] — A controller using the present error, its accumulated value and its rate of change.

#trail(3, "anatomy-of-a-computer-image")[*Pixel*] — One entry in our image array. In our PPM files each entry contains three bytes for red, green and blue.

#trail(1, "goofy-hash")[*Preimage*] — An input that produces a given output. Two different inputs that produce the same hash are a collision.

#trail(5, "proof-of-work-on-financial-transactions")[*Proof of work*] — Evidence of solving a puzzle that usually costs much more to solve than to check.

== Q–Z <terms-q-z>

#trail(1, "exploiting-the-indeterminism")[*Qubit*] — A quantum bit. A pure state of one qubit has two complex amplitudes whose squared magnitudes add up to one.

#trail(1, "chaotic-access")[*RAM*] — Random-access memory. We can ask directly for the byte at a chosen address.

#trail(3, "rasterization")[*Rasterization*] — Given a projected primitive such as a triangle, find the pixels it covers.

#trail(3, "ray-tracing")[*Ray tracing*] — Given a starting point and a direction, find what the ray meets. We begin at the eye.

#trail(6, "when-stables-and-unstables-meet")[*Resonance*] — A particularly strong response at a certain frequency. In our driven series RLC circuit the inductive and capacitive reactances cancel there.

#trail(2, "let-your-computer-speak")[*Sample rate*] — Number of samples per second per channel. Bit depth instead describes the number of bits in each sample.

#trail(5, "signing-a-letter")[*Signature*] — Data verifiable against a message and a public key. It doesn't establish the truth of the message.

#trail(4, "softmax")[*Softmax*] — Exponentiate scores and divide by their sum to get shares adding up to one.

#trail(4, "tensor")[*Tensor*] — In our library, a flat list of numbers together with a shape telling us how to index them.

#trail(4, "all-you-need-is-attention")[*Token*] — One item in the sequence a language model processes. Our example uses whole words.

#trail(5, "coins-with-custom-locks")[*UTXO*] — An unspent transaction output. Spending it consumes the entire output, even if part of the amount comes back as change.

#trail(6, "to-add-or-to-remove-thats-the-question")[*Voxel*] — The three-dimensional cousin of a pixel. We use one little cube per occupied location.

#trail(5, "lets-hide-the-wires")[*Witness*] — The values used to satisfy the equations of a statement we want to prove.

#trail(1, "mother-of-the-gates")[*XOR*] — Exclusive OR. For two bits the answer is one if the bits differ and zero otherwise.

#trail(3, "d-cube")[*Z-buffer*] — An array containing the nearest depth found so far for each pixel.

#trail(5, "how-can-i-prove-that-i-know-something-without-telling-you-what-it-is")[*Zero knowledge*] — In our interactive example, an honest verifier can simulate the conversation from public information without being given the witness.
