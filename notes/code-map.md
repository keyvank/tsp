# Code in reading order

For the expanded Typst edition see [the reader's file map](../examples/README.md). Run `make examples` if you want a scratch copy.

Source line numbers at `e038148`. This is a map for assembling examples in Phase 3, not an execution log. Preserve intermediate versions and their outputs before applying later edits marked `# ...`.

## `src/0-preface.md`

No Python definitions. 121–123 is displayed output. 173–178 is a Makefile `pdf` target (Pandoc, `pdfunite`, `pdftotext`, `wc`), to exercise in a scratch directory with chapter inputs and cover.

## `src/1-compute.md`

| Lines | Introduced in order | Assembly / check |
|---|---|---|
| 177–343 | `FREE`, `UNK`, `ZERO`, `ONE`; `Wire.assume/get/put`; `NTransistor.update`, `PTransistor.update`; `Circuit.one/zero/new_wire/add_component/num_components/update/stabilize` | Driver keys distinguish sources. Keep full passes through all components even after a change. |
| 367–517 | class `Not.update` → function `Not` → `Nand` → replacement `Not`; `And`, `Or`, `Nor`, `Xor`, `Forward` | Run primitive example before shadowing the class. Last `Not` wins for subsequent counts. |
| 540–630 | `HalfAdder`, `FullAdder`, `Adder8`, `num_to_wires`, `wires_to_num` | Byte lists are LSB first. Standalone double loop checks sums. |
| 681–842 | `SRLatch`, `DLatch`, `Reg8.snapshot`, `Counter.snapshot`, `DFlipFlop` | `Counter` driver toggles a clock. Keep separate bounded pre/post substitution runs; carry **revised Reg8** forward. |
| 906–1105 | `Equals`, `MultiEquals`, `Mux1x2`, `Mux(bits, sub_mux)` returning `f`, `Mux2x4` through `Mux8x256`, `RAM.snapshot`, `FastRAM.snapshot/update` | Compare RAMs on same operations; use fast version for CPU. |
| 1168–1467 | `Decoder`, `Mux1x2Byte`, `InstructionPointer`, `InstructionMemory`, `DataPointer`, `DataMemory`, `CPU.snapshot` | PC and DP registers, two separate memories, six instruction flags. Test both assembly listings at 1216–1239. |
| 1478–1532 | `compile(bf)` (shadows built-in), CPU clock driver | Hardware subset; `out_ready` gates numeric output on high phase. |
| 1618–1833 | Brainfuck examples, script-level `memory`, `ptr`, `pc`, `stack`; separate `bf2c.py` with `mapping` | Run interpreter, C pipeline and raw BF examples separately. Named cells at 1811–1831 are notation. |
| 1851–1968 | `Pointer.pos`; `BrainfuckGenerator.append/alloc/free/move`, `zeroize`, `fill`, `copy`, `For.__enter__/__exit__` | Feed generated `bf.code` to the language tools. |
| 2049–2056 | Gerber listing | One flash; no Python generator yet. |
| 2142–2265 | `math`, `random`, `QuantumState.is_unitary/apply/observe/sample`, `not_gate`, `cnot_gate`, `swap_gate`, `kronecker`, `apply_single_bit_gate_at`, `apply_two_adjacent_bit_gate_at` | New program. Flat complex amplitudes. Check normalization, zero-state sample. Missing bindings in inventory. |
| 2269–2367 | `zeros`, `identity`, `matmul`, `apply_two_bit_gate_at`, `basis_state`, `basis_state_to_bitstring` | Column vectors, MSB first. CNOT trace is output. |
| 2373–2439 | Classical search sketch, `hadamard_all`, `grover_oracle`, `diffusion`, `grover_search` | Return to flat `QuantumState`; 3 qubits, target 5. Separate deterministic amplitudes from random counts. |

## `src/2-hear.md`

| Lines | Introduced in order | Assembly / check |
|---|---|---|
| 93–192 | `pacat`; `sys`, `struct`, `math`, `put(x)`, `sample_rate`, `step`, `length`, `freq`, `f(t)` | Reinsert each replacement `f` **before** the output loop at 144. Capture binary output separately from text. |
| 303–456 | `SILENCE`, A through G♯ constants, `SONG`, `DURATION`, `WIDTH`, more `f` variants, `A_MAJOR`, `A_MINOR`, harmonic/melodic minor, `next_octave` | Test scales, Twinkle repeats, two chords, extended scales. |
| 464–600 | `C_MAJOR`, `ratios`, `HALF_STEP`, `WHOLE_STEP`, `apply_scale`, `minor`, `major`, `major_triad`, `minor_triad`, `diminished_triad`, `augmented_triad`, `triads`, `triad_of`, `combo`, chord `f` | Keep original song and scale values for comparison. |
| 611–673 | `parse_rtttl` with `NOTES` | Three input tunes, missing `re` and playback bridge. |
| 693–861 | `Sine`, `Square`, `Sawtooth`, `Triangle`, `Gain`, `Speed`, `Mask`, `Delay`, `Compose`, `Adsr` | Factories return `out(t)` or `f(t)`; retain same output loop. |
| 881–941 | `simple_instrument`, `ComposeMML` stub | FM, reverb, audio file code missing. |
| 986–1035 | `parec`, `pacat`; `filter.py` defines `get` and a second `put` | Separate stream processor; finite PCM fixtures. |
| 1050–1125 | `cmath`, `math`, `matplotlib.pyplot as plt`, `fft`, `get_freqs`, `sine`, `sampler`, direct inverse loop, `ifft` | Independent plot script (32768 samples); check peaks and round trip. DMAE can reuse `get_freqs`. |

## `src/3-see.md`

| Lines | Introduced in order | Assembly / check |
|---|---|---|
| 112–177 | `Color.__add__/__mul__`, `io`, `save_ppm`, red then trigonometric `color_of`, `math` | Reuse the `WIDTH`, `HEIGHT`, `rows` loop for each new generator. Save outputs separately. |
| 227–257, 311–333 | `Line.get_y/from_points`, `Circle`, `is_stable`, Mandelbrot `color_of` | Need `Vec2D` from 904 earlier. Python complex `1j`. |
| 345–408 | `deepcopy`, `fft2`, `ifft2`, frequency mask, `interpolate`, FFmpeg | Needs chapter 2 `fft`, `ifft`, scalar image; FFmpeg expects `out%d.ppm`. |
| 447–647 | `Vec3D` extended with `__add__`, `__neg__`, `__sub__`, `dot`, `cross`, `length`, `__mul__`, `norm`; `Ray`, `Environment.trace_ray` sketch, two camera `color_of` versions | Merge `# ...` methods, resolve `Vec`, initialize camera and environment before pixel loop. |
| 655–741 | `Shape.intersects/color_of`, `Sphere`, standalone `trace_ray`, `ASPECT_RATIO`, `Checkerboard.norm_at/color_of/intersects` | Align object interfaces and nearest positive distance. |
| 749–850 | `Light.apply`, `AmbientLight`, `PointLight` then replacement `apply`; full `Environment.nearest_hit/trace_ray` | Needs reflection method and small offset, populated scene, progressive renders. |
| 860–891 | `random`, `math`, `is_in_circle`, `rand`, π loop | No mesh/BVH code yet. |
| 903–1049 | `Vec2D`, `Triangle2D`, `Matrix4x4.translate/apply` (stub), `Mesh.cube` (partial) | Rotation, camera, projection are formulas only. No working fill/texture driver yet. |

## `src/4-think.md`

| Lines | Introduced in order | Assembly / check |
|---|---|---|
| 95–161 | `f`, `deriv` returning `f_prime`, `g`, `fog`, `fog_prime`, `g_prime`; gate `f` then `sigmoid` and replacement `f` | Run composition before rebinding global `f`; `math` missing. |
| 168–278 | `Value`, overloads for `+`, `*`, powers, negation, subtraction, division, reversed arithmetic and repr; `relu`, `backward`, inner `_backward` and `build_topo` | Scalar engine. Plain `a,b,c` then undefined `Wrapper`. |
| 299–399 | `shape_size`, `Tensor.const/zeros/ones/sub_tensors/to_list/__str__`, `add_shapes` | Merge `Tensor` fragments. Data is flat, shape a tuple. No element operations yet. |
| 409–467 | `ABC`, `abstractmethod`, `Operator.run/grad`, `Add.run/grad` | Separate tensor engine. `List` and tensor `+` unresolved. |
| 469–612 | Embedding, GPT forward outline, MatMul, ReLU, LayerNorm, Softmax, Mask, CrossEntropy | Descriptions, not callable classes. Missing training and generation path. |

## `src/5-trust.md`

| Lines | Introduced in order | Assembly / check |
|---|---|---|
| 135–141 | `expand(k, n)` | Toy sketch; `hash` isn't a byte string. |
| 179–251 | `P`, `egcd`, `modinv`, `Point.is_zero/is_valid/__neg__/__add__/__str__/__repr__/__eq__`, `G` | Modular inverse tied to global `P`. Only associativity example shown. |
| 295–375 | `hashlib`, `h`, `MAX_VAL`, `THRESHOLD`, `MY_EMAIL`, then new threshold, `is_valid_block`, `mine`, three linked blocks | Digest read little-endian. Keep distinct work examples. |
| 477–490 | `memory_consuming_hash` | Independent illustration. |
| 552–600 | `random`, `hashlib`, interactive commitment and two-player checks | Two scripts. Fixture choices and generated reveal values. |
| 615–919 | Arithmetic tables and constraints | Mathematical illustrations, no executable proof engine here. |
| 1017–1099 | `socket`, `threading`, `struct`, `BUFFER_SIZE`, `relay`, `handle_client`, `start_proxy` | Standalone long-running script in testimony. Keep separate from sequential example runner. |

## `src/6-fly.md`

| Lines | Introduced in order | Assembly / check |
|---|---|---|
| 89–112 | `Planet`, positions, velocities, mass, `dt`, `t` | Needs chapter 3 `Vec2D` with arithmetic. No force step or rocket yet. |
| 268–285 | `f`, `f_prime`, ten scalar Newton iterations | Compare printed pair exactly. New program, independent of 4's functions. |
| 325–355 | `Var` (`index`, `old_value`, `value`); `Circuit.new_var/new_component/solver` | Analog names reuse chapter 1's `Circuit` name only. Ground index `None`; defer annotations. |
| 360–440 | `ConvergenceError`, `Solver.add_func/add_deriv/jacobian/eval/eval_deriv/is_solved/step` | Residuals and derivatives are callbacks over variables. Resolve `random` and unimported `numpy` dependency. |
| 444–815 | `Component.apply`; `CurrentSource`, `VoltageSource`, `Resistor`, `Capacitor`, `Inductor`, `Diode`, `Bjt` each implement `apply` | `VoltageSource` and `Inductor` need auxiliary current variables; `math` required. Check signs and all derivatives. |
| 894–931 | Astable example `c`, `solver`, `points`, `plt` | One standalone driver; add plotting import and verify physical time. No antenna implementation. |
| 948–994 | PID formula; `RenderingLibrary.clear/draw_box/draw_sphere` sketch | Missing controller, rendering implementation and simulated G-code path. |

## `src/7-unorganized.md`, `src/8-appendix-a.md`

7:27–66 imports `math`, constructs `database`, `keys`, `values`, defines `closeness` and `softmax`, sums a weighted result `res` for `to_find`. Reuse in chapter 4; distinguish this scalar-list helper from the trainable tensor operator. No code in Appendix A.

## Baseline static check

After the complete read: 204 fenced blocks, 166 labeled as some form of Python, including one output block. Three more Python fragments lack a language tag (2:440, 3:792, 4:385). Python 3.12 `compile(..., 'exec')` on individual snippets reported seven failures: 1:2358 (output), 1:2378 (search sketch), 3:597, 751, 762, 945–947 (incomplete methods) and 6:980 (missing colon). This does **not** check names, semantics, assembled versions or output. For Phase 3 use a scratch directory per program and keep a run record, including limits on intentional loops, hardware and randomized examples.
