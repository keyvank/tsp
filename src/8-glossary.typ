#import "style.typ": trail, lab
= Glossary <glossary>

Here is what I meant by these words when I used them. Follow a term back to the experiment if the short answer isn't enough.

== A–C <terms-a-c>

#trail(2, "acknowledgment")[*Acknowledgment*] — A reply identifying what arrived. Losing the reply can cause a repeat delivery.

#trail(1, "counters-on-steroids")[*Address*] — The number of the storage location, not the value living there. Our data pointer holds an address.

#trail(2, "the-gates")[*ADSR*] — Attack, decay, sustain, release. A note rises, falls to a level, stays there and dies away. Sustain is the level, not the time spent there.

#trail(2, "fourier-transform")[*Aliasing*] — Different signals giving exactly the same samples. A wheel going backwards in a movie may be moving forwards in the street.

#trail(6, "envelope-detector")[*AM*] — Amplitude modulation. The size of the carrier's oscillations follows the signal we want to send.

#trail(1, "exploiting-the-indeterminism")[*Amplitude*] — In a wave, a measure of the size of the oscillation. For a quantum outcome, a complex number whose squared magnitude gives its probability.

#trail(5, "transaction-log")[*Atomicity*] — All the changes of a transaction take effect together or none do.

#trail(4, "all-you-need-is-attention")[*Attention*] — Using a query and a set of keys to decide how much of each value to mix into an answer.

#trail(6, "motor-load")[*Back EMF*] — The voltage a spinning motor generates in opposition to its supply. Slow our motor down and more current flows.

#trail(4, "worlds-tiniest-gradient-engine")[*Backpropagation*] — Working backwards from an error and adding up the contributions of all the paths by which a number affected it.

#trail(3, "rasterization")[*Barycentric coordinates*] — Three weights locating a point relative to the corners of a triangle. They add up to one.

#trail(3, "utah-teapot")[*Bézier patch*] — A piece of a surface described by a grid of control points. Our teapot uses four curves to supply the control points of a fifth.

#trail(4, "tunable-gates")[*Bias*] — A number added to a weighted sum. Subtracting a threshold of 2 is the same as adding a bias of −2.

#trail(1, "hello-world-circuit")[*Bit and byte*] — A bit gives us two choices, 0 and 1. Eight bits form a byte, with 256 possible patterns.

#lab("fpga-serial")[*Bitstream*] — The sequence of bits we send to configure the FPGA. In our simple chain the first bit ends up in the farthest cell.

#trail(1, "routing")[*Breadth-first search*] — Visit a graph in waves of equal distance from the start. With equal edge costs the first route found is shortest.

#trail(4, "tensor")[*Broadcasting*] — Match dimensions from the right. Equal sizes fit; a missing dimension or one of size 1 can stretch to match the other array.

#trail(3, "beyond-spheres")[*BVH*] — Bounding volume hierarchy. Miss a container and you can skip everything inside it.

#trail(3, "locality")[*Cache*] — A small store of data we might need again soon. Nearby pixels can share a single fetch.

#trail(6, "when-capacitors-finally-become-useful")[*Capacitor*] — A component storing energy in an electric field. Its current depends on how quickly the voltage across it changes.

#trail(2, "distribute-sound-radio-stations")[*Carrier*] — A wave we change in a controlled way to carry another signal.

#trail(4, "a-learning-algorithm-made-by-humans")[*Chain rule*] — Multiply the local rates of change along a chain to find its overall rate of change.

#trail(1, "fpga-matrix")[*CLB*] — Configurable logic block. One tile in our FPGA, with look-up tables and flip-flops. Wires can pass a tile without using any of its gates.

#trail(2, "let-your-computer-speak")[*Clipping*] — Limiting a sample to the range we can store. In #trail(3, "d-cube")[graphics], cutting a shape at the boundary of the visible region.

#trail(1, "make-it-count")[*Clock*] — A repeating signal coordinating changes of state. Our counter's visible answer changes at a falling edge.

#trail(2, "the-gates")[*Closure*] — A function that keeps access to variables from the scope in which we made it. Our delayed singer remembers how long to wait.

#trail(6, "five-axis-milling")[*CNC*] — Computer numerical control. A controller translates a program of moves into coordinated commands for a machine's axes.

#trail(4, "convolutional-networks")[*CNN*] — Convolutional neural network. A filter uses the same weights on local patches to produce a map of responses.

#trail(5, "cryptographic-games")[*Commitment*] — A digital envelope. Hiding keeps its contents private; binding prevents the sender from changing them.

#trail(3, "mathematical-spinners")[*Complex number*] — A number with real and imaginary parts. Multiplying by the imaginary unit rotates its arrow a quarter turn.

#trail(1, "a-playground")[*Compiler*] — Translates a program into another representation. An interpreter executes instructions. A language implementation can use both.

#trail(5, "proof-of-work-on-financial-transactions")[*Confirmations*] — In Bitcoin, the number of blocks from the one containing a payment through the tip of the chain your node is following, counting both ends.

#trail(2, "impulse-response")[*Convolution*] — Add copies of an impulse response, shifted and scaled according to successive input samples.

#trail(1, "the-manipulator")[*CPU*] — Central processing unit. The part that fetches instructions and makes the specified changes to the machine's state.

#trail(4, "crossentropy")[*Cross-entropy*] — For one known answer here, the negative logarithm of the probability the model gave that answer.

#trail(6, "crt-tv")[*CRT*] — Cathode-ray tube. An electron beam scans the phosphor on the inside of the screen. The video signal controls the brightness of the spot.

== D–H <terms-d-h>

#trail(3, "little-jpeg")[*DCT*] — Discrete cosine transform. Describes a list by how much of each cosine it contains. In our picture we do this along both axes of a block.

#trail(4, "a-learning-algorithm-made-by-humans")[*Derivative*] — How quickly the output changes per unit change of the input, in the limit of very small changes.

#trail(2, "fourier-transform")[*DFT and FFT*] — The discrete Fourier transform represents samples by complex frequency coefficients. A fast Fourier transform is an efficient way of calculating it.

#lab("diffusion-transformer")[*DiT*] — Diffusion Transformer. A Transformer processes noisy patches at a specified noise level. We use its guesses to turn noise into a drawing.

#trail(2, "fourier-transform")[*Divide and conquer*] — Solve smaller versions of the problem and combine their answers.

#trail(3, "ray-tracing")[*Dot product*] — Multiply matching coordinates and add. For unit vectors the answer is the cosine of their angle. A 3D cross product instead gives a perpendicular vector, or zero for parallel vectors.

#trail(5, "transaction-log")[*Durability*] — After a successful commit the result survives a restart.

#trail(4, "embedding")[*Embedding*] — A row of numbers representing a choice, such as a word. We let the network change the row while learning.

#trail(2, "information")[*Entropy*] — In information theory, the average surprise under a probability model. Fair independent bits give one bit of entropy each.

#trail(6, "landing-pid")[*Feedforward*] — The force we plan to apply before measuring any error. Feedback corrects the plan when our rocket turns out to be heavier than we thought.

#trail(5, "inventing-a-new-math")[*Field*] — An arithmetic in which we can add, subtract, multiply and divide by every nonzero element, with the familiar field laws.

#trail(1, "make-it-count")[*Flip-flop*] — A bit of memory that samples its input at a clock edge. A latch instead passes changes throughout an enabled interval.

#trail(2, "frequency-modulation")[*FM*] — Frequency modulation. Change the rate at which the carrier goes through its cycles, keeping track of the cycles already completed.

#trail(1, "one-circuit-to-rule-them-all")[*FPGA*] — Field-programmable gate array. Configurable logic and connections let the same chip implement different circuits.

#trail(2, "frequency-combos")[*Frequency*] — Cycles per second, measured in hertz (Hz). For a spectrum of samples, the index of a bin is not necessarily its frequency in Hz.

#trail(6, "to-add-or-to-remove-thats-the-question")[*G-code*] — A family of languages for commanding machines. In our invented dialect one command moves and another works along a row of cubes.

#trail(6, "gps")[*GPS*] — Global Positioning System. The receiver uses signals from satellites to work out its position and the error in its own clock.

#trail(4, "gpt")[*GPT*] — Generative pre-trained transformer. Our small imitation predicts the next token using a masked attention block.

#trail(2, "fourier-transform")[*Growth rate*] — How the work changes as the input gets larger. Doubling a quadratic job’s input quadruples its work.

#trail(4, "gradient-engines")[*Gradient*] — One partial derivative for each input number, showing how a scalar result responds to small changes.

#trail(2, "hamming")[*Hamming code*] — A code that uses overlapping parity checks to locate a single wrong bit in a block.

#trail(5, "its-time-to-commit")[*Hash*] — A fixed-size result calculated from data. A cryptographic hash is designed to make certain tasks, such as finding two distinct inputs with equal outputs, very difficult.

== I–P <terms-i-p>

#trail(2, "impulse-response")[*Impulse response*] — What a system gives us when the only nonzero input sample is a single 1.

#trail(6, "when-stables-and-unstables-meet")[*Inductor*] — A component storing energy in a magnetic field. Its voltage depends on how quickly its current changes.

#trail(2, "frequency-modulation")[*Integral*] — The accumulated effect of a quantity. Integrating frequency over time tells us how many cycles have gone by.

#trail(3, "gradients")[*Interpolation*] — Estimating a value between known values. Halfway between two samples, linear interpolation gives their average.

#lab("tool-center")[*Inverse kinematics*] — Given the position and orientation we want, find settings of the machine's joints that will put it there. There may be several answers or none.

#trail(6, "newton-newton-everywhere")[*Jacobian*] — A table of partial derivatives. Each row describes one output and each column corresponds to one input.

#trail(3, "little-jpeg")[*JPEG*] — A family of image coding standards. Our postcard borrows block transforms and quantization from baseline JPEG and uses its own file format.

#trail(1, "a-more-user-friendly-latch")[*Latch*] — A bit of memory that follows its input while enabled and holds the last value when disabled. Compare flip-flop.

#trail(4, "layernorm")[*LayerNorm*] — Here, centering and rescaling each row independently so that a later word can't influence an earlier row.

#trail(4, "crossentropy")[*Logit*] — A score before softmax. It needn't be positive or less than one.

#trail(1, "fpga-experiment")[*LUT*] — Look-up table. In our FPGA the inputs select a stored bit. Changing the stored bits changes the logic function.

#trail(3, "matrices-programmable-math-objects")[*Matrix*] — A rectangular array. A row of coefficients can describe how to mix several inputs into one output.

#trail(5, "committing-to-a-set-of-values")[*Merkle tree*] — A tree of hashes summarizing an ordered collection. Neighboring hashes along a path let us check inclusion under a known root.

#trail(2, "dummiest-modulation-algorithm-ever-dmae")[*Modem*] — A modulator and a demodulator. One turns data into a signal and the other tries to get the data back.

#trail(1, "when-addition-is-subtraction")[*Modulo*] — Wrapping around at a specified number. For our byte, 257 and 1 give the same remainder modulo 256.

#trail(1, "selective-reading")[*Multiplexer*] — A circuit picking one of several inputs according to a selection number.

#trail(1, "mother-of-the-gates")[*NAND*] — NOT of AND. On two bits, it gives zero only when both inputs are one.

#trail(3, "lighting")[*Normal*] — A vector perpendicular to a surface at a point. The direction we choose as outward matters to both our lamp and our milling cutter.

#trail(2, "fourier-transform")[*Nyquist rate*] — Twice the highest frequency in a band-limited baseband signal. We use a sampling rate above it to avoid ambiguity.

#trail(2, "invent-your-sound-palette")[*Octave*] — An interval with a frequency ratio of two to one.

#trail(2, "noises-noises-everywhere...")[*Parity*] — Whether the count of ones is even or odd.

#trail(1, "fetching-the-instruction")[*PC*] — Program counter. The address of the instruction our computer is about to fetch.

#trail(2, "sound-is-data")[*PCM*] — Pulse code modulation. Represent a waveform with samples rounded to a finite set of values and encoded as numbers.

#trail(2, "fourier-transform")[*Phase*] — Where we are in a cycle, expressed as an angle. A sine and a cosine of the same frequency differ in phase by a quarter turn.

#trail(6, "physics-engine")[*Physics engine*] — Code that advances a model of motion in time. We supply the forces and decide when they change.

#trail(6, "controlling-the-world")[*PID*] — A controller using the present error, its accumulated value and its rate of change.

#trail(3, "anatomy-of-a-computer-image")[*Pixel*] — One entry in our image array. In our PPM files each entry contains three bytes for red, green and blue.

#lab("goofy-hash")[*Preimage*] — An input that produces a given output. Two different inputs that produce the same hash are a collision.

#trail(5, "proof-of-work-on-financial-transactions")[*Proof of work*] — Evidence of solving a puzzle that usually costs much more to solve than to check.

#trail(6, "gps")[*Pseudorange*] — The apparent travel time of a satellite signal multiplied by the speed of light. A fast receiver clock makes the trip look longer.

== Q–Z <terms-q-z>

#trail(3, "little-jpeg")[*Quantization*] — Mapping a range of numbers to one representative. After rounding, the decoder can't tell which member of the range we started with.

#trail(1, "routing")[*Queue*] — Take out the oldest item first.

#trail(1, "exploiting-the-indeterminism")[*Qubit*] — A quantum bit. A pure state of one qubit has two complex amplitudes whose squared magnitudes add up to one.

#trail(1, "race")[*Race condition*] — Correctness depends on how operations interleave. Two writers can both use the same old value.

#trail(1, "chaotic-access")[*RAM*] — Random-access memory. We can ask directly for the byte at a chosen address.

#trail(3, "rasterization")[*Rasterization*] — Given a projected primitive such as a triangle, find the pixels it covers.

#trail(3, "ray-tracing")[*Ray tracing*] — Given a starting point and a direction, find what the ray meets. We begin at the eye.

#trail(4, "visual-pathway")[*Receptive field*] — The region of the input that can influence a particular response. Our second filter sees five columns through three overlapping windows.

#trail(4, "lets-teach-our-computer-how-to-talk")[*Residual connection*] — Add the input of a group of layers to its output. The layers can learn a correction to what they received.

#trail(6, "when-stables-and-unstables-meet")[*Resonance*] — A particularly strong response at a certain frequency. In our driven series RLC circuit the inductive and capacitive reactances cancel there.

#trail(1, "fpga-routing")[*Routing*] — Choosing paths for signals. In our FPGA a switch box connects tracks to tracks and a connection box links a track to a logic block.

#trail(2, "let-your-computer-speak")[*Sample rate*] — Number of samples per second per channel. Bit depth instead describes the number of bits in each sample.

#trail(3, "beyond-spheres")[*Search tree*] — Organize candidates into branches. One failed sphere test can rule out a whole branch of triangles.

#trail(5, "secret-sharing")[*Secret sharing*] — Distributing pieces of information called shares. In Shamir's scheme a threshold number of shares recovers the secret; fewer reveal nothing about it.

#trail(1, "when-you-hate-wires")[*Shift register*] — A row of cells that all take a new value on the same clock edge. Each cell after the first copies its neighbor’s previous bit.

#trail(5, "signing-a-letter")[*Signature*] — Data verifiable against a message and a public key. It doesn't establish the truth of the message.

#lab("motor-slip")[*Slip*] — In our induction motor, the difference between field speed and shaft speed divided by field speed.

#trail(4, "softmax")[*Softmax*] — Exponentiate scores and divide by their sum to get shares adding up to one.

#trail(2, "spectrogram")[*Spectrogram*] — A picture of how a spectrum changes with time. Each column in ours comes from a short stretch of sound.

#trail(1, "a-playground")[*Stack*] — Take out the newest item first, like the opening bracket of the innermost loop.

#lab("tool-center")[*TCP*] — Here, tool center point control. Coordinate the slides and rotations to keep a chosen point of the tool on its path relative to the workpiece.

#trail(4, "tensor")[*Tensor*] — In our library, a flat list of numbers together with a shape telling us how to index them.

#trail(4, "all-you-need-is-attention")[*Token*] — One item in the sequence a language model processes. Our example uses whole words.

#trail(4, "worlds-tiniest-gradient-engine")[*Topological order*] — Each input comes before every operation that uses it. Backpropagation goes the other way.

#trail(5, "transaction-log")[*Transaction log*] — The ordered record of changes from which we rebuild balances and receipts.

#trail(5, "coins-with-custom-locks")[*UTXO*] — An unspent transaction output. Spending it consumes the entire output, even if part of the amount comes back as change.

#trail(6, "fm-transmitter")[*VCO*] — Voltage-controlled oscillator. In our FM transmitter the input voltage sets the rate at which a capacitor charges, hence the number of cycles per second.

#trail(1, "important-questions-you-should-ask-yourself")[*Virtual memory*] — The memory a program sees through its own addresses. Different addresses can lead to the same byte in RAM, and the same address in two programs can lead to different bytes.

#trail(6, "to-add-or-to-remove-thats-the-question")[*Voxel*] — The three-dimensional cousin of a pixel. We use one little cube per occupied location.

#trail(4, "convolutional-networks")[*Weight sharing*] — Use a parameter in several places. Its gradient gets a contribution from each use.

#trail(6, "windup")[*Windup*] — A controller keeps accumulating error while the motor is already at its limit. The stored error can drive the elevator past its floor.

#trail(5, "lets-hide-the-wires")[*Witness*] — The values used to satisfy the equations of a statement we want to prove.

#trail(1, "mother-of-the-gates")[*XOR*] — Exclusive OR. For two bits the answer is one if the bits differ and zero otherwise.

#trail(3, "d-cube")[*Z-buffer*] — An array containing the nearest depth found so far for each pixel.

#trail(5, "how-can-i-prove-that-i-know-something-without-telling-you-what-it-is")[*Zero knowledge*] — In our interactive example, an honest verifier can simulate the conversation from public information without being given the witness.
