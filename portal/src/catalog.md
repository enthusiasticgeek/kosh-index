# Package Catalog

All packages currently published to the Kosh registry.

---

## matrix

**Version:** 0.2.1 &nbsp;|&nbsp; **Deps:** none

Dense linear algebra library for the vāṇī compiler. Matrices are flat
row-major `Vec<f64>` with explicit dimension arguments (no hidden metadata).

Includes construction (`mat_zeros`/`mat_identity`/`mat_from_diag`),
element-wise arithmetic, transpose, vector ops (`dot_n`, `vec_norm2`,
`vec_outer`), matrix multiply (square and rectangular), closed-form 2×2/3×3
determinant and inverse, general n×n Gauss-Jordan inversion, LU decomposition
with partial pivoting, Cholesky decomposition, dominant eigenvalue/eigenvector
via power iteration with deflation, condition number, Householder QR, and
Golub-Kahan SVD bidiagonalization.

- **Repository:** [enthusiasticgeek/vani-matrix](https://github.com/enthusiasticgeek/vani-matrix)
- **Checksum (0.1.0):** `0ab90c55…403448`
- **Checksum (0.2.0):** `9133b183…1877345`

```toml
[deps]
matrix = { registry = "kosh", version = "^0.2" }
```

---

## calculus

**Version:** 0.3.3 &nbsp;|&nbsp; **Deps:** none

Numerical calculus library for the vāṇī compiler.

Provides integration (trapezoidal, Simpson's, Romberg, Gauss-Legendre,
adaptive), differentiation (central/forward/second difference, gradient,
Jacobian, Hessian diagonal), root-finding (bisection, secant, Newton,
Brent), optimization (golden section, Brent, Newton), explicit ODE solvers
(Euler, RK4, RK45, Adams-Bashforth), implicit ODE solvers (backward Euler,
Crank-Nicolson -- A-stable, stay bounded on stiff systems where the
explicit solvers diverge, each step solved via Newton's method), an ODE
boundary-value-problem solver (shooting method: secant search over the
initial slope, paired RK4 for the underlying first-order system),
polynomial arithmetic, interpolation (Lagrange, linear table, natural
cubic spline), and numerically stable series summation (Kahan sum, running
mean).

- **Repository:** [enthusiasticgeek/vani-calculus](https://github.com/enthusiasticgeek/vani-calculus)
- **Checksum (0.1.0):** `4131d2cd…e626a3e`
- **Checksum (0.2.0):** `9cfe9db8…04ca6a`
- **Checksum (0.3.0):** `b3a728d6…de24b20e`
- **Checksum (0.3.2):** `a525e8b6…79c9fc`

```toml
[deps]
calculus = { registry = "kosh", version = "^0.3" }
```

---

## probability

**Version:** 0.4.9 &nbsp;|&nbsp; **Deps:** matrix ^0.1 (real registry dependency)

Probability and statistics library for the vāṇī compiler.

Includes descriptive statistics (including quantiles, IQR, and mode),
discrete and continuous distributions, correlation and OLS regression,
information theory, hypothesis testing, nonparametric tests (Spearman
rank correlation, Mann-Whitney U, Kolmogorov-Smirnov), Bayesian inference,
Markov chains, time series and streaming (Welford) statistics, regularised
incomplete gamma/beta special functions with CDFs and p-values (t,
chi-squared, F, z), multiple linear regression, covariance and correlation
matrices, PCA via power iteration, and stochastic processes (random walks,
geometric Brownian motion, Kalman filtering).

- **Repository:** [enthusiasticgeek/vani-probability](https://github.com/enthusiasticgeek/vani-probability)
- **Checksum (0.1.0):** `0538b26e…26c1d1`
- **Checksum (0.4.0):** `762ad554…11f364`
- **Checksum (0.4.1):** `ef4eeed2…a7a5a34`
- **Checksum (0.4.2):** `0d1a729a…655680`
- **Checksum (0.4.8):** `72e92be4…e90992`

```toml
[deps]
probability = { registry = "kosh", version = "^0.4.2" }
```

---

## complex

**Version:** 0.1.3 &nbsp;|&nbsp; **Deps:** none

Complex number library for the vāṇī compiler. `Complex` is a plain
`{ re: f64, im: f64 }` struct (no heap-owning fields, so it's freely copyable --
no `ref`/`mut ref` ceremony anywhere in this API, unlike the `Vec<f64>`-based
sibling libraries).

Includes arithmetic (add/sub/mul/div/scale/reciprocal), modulus/argument/polar
form, exponential/logarithm/integer-power/square-root, trigonometric and
hyperbolic functions, and roots of unity.

- **Repository:** [enthusiasticgeek/vani-complex](https://github.com/enthusiasticgeek/vani-complex)
- **Checksum (0.1.0):** `ff1b45a2…9371cf`

```toml
[deps]
complex = { registry = "kosh", version = "^0.1" }
```

---

## optimize

**Version:** 0.1.8 &nbsp;|&nbsp; **Deps:** matrix ^0.2 (real registry dependency)

Numerical optimization library for the vāṇī compiler.

Includes unconstrained gradient-based methods (fixed-step and
Armijo-backtracking gradient descent, Newton's method with analytic or
finite-difference derivatives, coordinate descent), numerical differentiation
(gradient and Hessian via finite differences), closed-form and iterative
quadratic-objective solvers, a penalty-method constrained optimizer, and a
tableau simplex linear-programming solver.

- **Repository:** [enthusiasticgeek/vani-optimize](https://github.com/enthusiasticgeek/vani-optimize)
- **Checksum (0.1.0):** `56db6d36…44b48`
- **Checksum (0.1.6):** `22817b79…fcb2ed`
- **Checksum (0.1.7):** `ecaea2bc…e480c7`

```toml
[deps]
optimize = { registry = "kosh", version = "^0.1" }
```

---

## geometry

**Version:** 0.1.3 &nbsp;|&nbsp; **Deps:** none

Computational and analytic geometry library for the vāṇī compiler.
`Point2D`/`Point3D`/`Plane` are plain `f64`-field structs (freely copyable,
same convention as `complex`'s `Complex`).

Includes 2D/3D point and vector arithmetic, line/segment distance and
intersection, triangle/polygon area/perimeter/centroid, point-in-polygon,
convex hull (Andrew's monotone chain), brute-force closest pair, circumcircle
construction, conic-section classification (ellipse/parabola/hyperbola), 3D
planes and skew-line distance, and the law-of-cosines triangle angle.
`circumcenter` and `convex_hull` reject degenerate input (collinear points,
fewer than 3 points) with a clean assertion rather than returning a
meaningless result (0.1.2).

- **Repository:** [enthusiasticgeek/vani-geometry](https://github.com/enthusiasticgeek/vani-geometry)
- **Checksum (0.1.2):** `e423941b…3a1a0d7`

```toml
[deps]
geometry = { registry = "kosh", version = "^0.1" }
```

---

## signal

**Version:** 0.1.6 &nbsp;|&nbsp; **Deps:** complex ^0.1 (real registry dependency)

Digital signal processing library for the vāṇī compiler. Time/sample-domain
data is `Vec<f64>`; frequency-domain data is `Vec<Complex>` (from `complex`).

Includes naive DFT/IDFT (any length), Cooley-Tukey radix-2 FFT/IFFT (power-of-2
length, with a real-input convenience wrapper), magnitude/power spectrum and
frequency-bin helpers, zero-padding utilities, linear/circular convolution,
cross-correlation, Hann/Hamming/Blackman/Bartlett/Kaiser/Tukey/rectangular
windowing, and numeric (trapezoidal) Laplace and Z transforms.

- **Repository:** [enthusiasticgeek/vani-signal](https://github.com/enthusiasticgeek/vani-signal)
- **Checksum (0.1.4):** `43fb2c64…a7a3293`
- **Checksum (0.1.5):** `ace61620…59f111`

```toml
[deps]
signal = { registry = "kosh", version = "^0.1" }
```

---

## sbc

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

Bluetooth SBC (A2DP low-complexity subband codec) encoder and decoder plus mSBC (HFP wideband speech), pure vani, heap-free, integer-only fixed point: caller-owned [i32; 2048] state, generated unrolled filterbanks with symmetry-folded matrices, untrusted-frame validation (sync, spec bitpool limits, length, CRC-8). Interop-tested against BlueZ libsbc; 44.1 kHz stereo encode at 8.7% of a Raspberry Pi 1. Written for DhruvaOS A2DP/HFP.

- **Repository:** [enthusiasticgeek/vani-sbc](https://github.com/enthusiasticgeek/vani-sbc)
- **Checksum (0.1.0):** `940b9d9f…a5fddc`

```toml
[deps]
sbc = { registry = "kosh", version = "^0.1" }
```

---

## vad

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

Energy-based voice activity detection (speech / silence segmentation of an audio stream), pure vani, hardware-agnostic, heap-free, integer only: caller-owned [i32; 24] state, a self-calibrating noise floor (down fast, up slowly, so a steady fan is learned and does not hold it in speech), onset / hangover / maximum-length block counts, and a bounded mean-square energy helper for 16-bit samples. O(1) per block with `#[bounded_stack]`/`#[wcet]` on every function. Written for the DhruvaOS voice assistant.

- **Repository:** [enthusiasticgeek/vani-vad](https://github.com/enthusiasticgeek/vani-vad)
- **Checksum (0.1.0):** `542a0af6…a94417`

```toml
[deps]
vad = { registry = "kosh", version = "^0.1" }
```

---

## tensor

**Version:** 0.1.5 &nbsp;|&nbsp; **Deps:** matrix ^0.2 (real registry dependency)

N-dimensional array library for the vāṇī compiler. A tensor is a flat
row-major `Vec<f64>` plus an explicit `Vec<i64>` shape (no hidden metadata) --
a rank-2 tensor's data is byte-for-byte the same layout as a `matrix` matrix.

Includes shape/stride/index utilities (with flatten/unflatten round-tripping),
construction (zeros/ones/full/copy), get/set indexing, reshape, elementwise
arithmetic and reductions (add/sub/mul/scale/sum/mean/max/min), last-axis
broadcasting, general N-D axis permutation, and tensor contraction
(implemented as a thin wrapper over `matrix`'s `mat_mul_rect`, since a
row-major tensor's data is already exactly the matrix that function expects).

- **Repository:** [enthusiasticgeek/vani-tensor](https://github.com/enthusiasticgeek/vani-tensor)
- **Checksum (0.1.0):** `e6c2475c…16f56a`
- **Checksum (0.1.4):** `567bf7a0…e2e777`

```toml
[deps]
tensor = { registry = "kosh", version = "^0.1" }
```

---

## pde

**Version:** 0.1.6 &nbsp;|&nbsp; **Deps:** matrix ^0.2 (real registry dependency)

Finite-difference PDE solver library for the vāṇī compiler. Grids are flat
row-major `Vec<f64>` (1D: length `n`; 2D: length `nx*ny`, same layout as a
`matrix` matrix), Dirichlet boundary conditions only.

Includes 1D/2D Laplace-Poisson (elliptic, solved directly by assembling the
stencil into a dense matrix and calling `matrix`'s `mat_solve`), 1D/2D heat
(parabolic, explicit FTCS time marching with a stability-number helper), and
1D/2D wave (hyperbolic, explicit central-difference time marching with a
Courant-number helper and a Taylor-series first step). Every solver is
validated against a closed-form solution (harmonic polynomials for Laplace,
decaying/standing sine solutions for heat/wave), not just plausible-looking
output.

- **Repository:** [enthusiasticgeek/vani-pde](https://github.com/enthusiasticgeek/vani-pde)
- **Checksum (0.1.0):** `a1de34fd…7fdd3224`
- **Checksum (0.1.4):** `34e7fccf…daa4c3`
- **Checksum (0.1.5):** `de28bb1a…453fae`

```toml
[deps]
pde = { registry = "kosh", version = "^0.1" }
```

---

## algebra

**Version:** 0.1.6 &nbsp;|&nbsp; **Deps:** matrix ^0.2, calculus ^0.2 (real registry dependencies)

Polynomial root-finding and nonlinear equation system library for the vāṇī
compiler. Polynomial coefficients are ascending `Vec<f64>`, matching
`calculus`'s `poly_eval`/`poly_deriv_coeffs`/`poly_mul` convention.

Includes a closed-form cubic real-root solver (Cardano's method), a general
real-root finder for any degree (degree >= 4 via companion matrix +
`matrix`'s `mat_eig_power` + synthetic polynomial deflation + Newton
polishing -- deliberately not a hand-derived quartic closed form, see the
package's own README), a `algebra_quartic_roots_real` convenience wrapper
over that same path, and Newton-Raphson solvers for systems of nonlinear
equations (analytic or finite-difference Jacobian, `matrix`'s `mat_solve`
at every step). Real roots only -- no complex-root support in v0.1.0.

- **Repository:** [enthusiasticgeek/vani-algebra](https://github.com/enthusiasticgeek/vani-algebra)
- **Checksum (0.1.0):** `c4f8f759…d42b169fdb`
- **Checksum (0.1.4):** `14ab167a…9d7eac`
- **Checksum (0.1.5):** `fd35fe2c…c22d32`

```toml
[deps]
algebra = { registry = "kosh", version = "^0.1" }
```

---

## sparse

**Version:** 0.1.6 &nbsp;|&nbsp; **Deps:** matrix ^0.2 (test/interop only, not used by src/lib.vani itself)

Sparse matrix format and operations library for the vāṇī compiler. Two
struct types: `SparseCOO` (easy to build incrementally) and `SparseCSR`
(the efficient format every operation works on); a CSR matrix's dense form
is byte-for-byte vani-matrix's row-major layout.

Includes COO/CSR/dense conversions (with duplicate-entry summing),
`sparse_csr_matvec` (O(nnz) matrix-vector product), transpose, scale, add,
and `sparse_csr_matmul` (sparse-sparse multiply via Gustavson's algorithm).
`sparse_csr_get` looks up a single element via binary search within its row
(0.1.3), relying on `col_idx`'s existing per-row-sorted invariant. Every
operation is cross-checked against the equivalent dense vani-matrix
operation on the same data.

- **Repository:** [enthusiasticgeek/vani-sparse](https://github.com/enthusiasticgeek/vani-sparse)
- **Checksum (0.1.3):** `b3d59282…366a4c0`

```toml
[deps]
sparse = { registry = "kosh", version = "^0.1" }
```

---

## vectorcalc

**Version:** 0.1.5 &nbsp;|&nbsp; **Deps:** calculus ^0.2 (real registry dependency)

Vector calculus library for the vāṇī compiler: gradient, divergence, curl,
Laplacian (2D and 3D, central finite differences), and double/triple/line
integrals.

Multi-dimensional integration reuses `calculus`'s `integrate_simpson` via
pre-sampling instead of closures (vāṇī has no closures) -- see the
package's own README for how. Validated against hand-computed closed
forms plus two composed identities: `curl(grad f) = 0` for any scalar
field, and the 2D divergence theorem on a square (double integral of
divergence equals the sum of outward flux across all four edges).

- **Repository:** [enthusiasticgeek/vani-vectorcalc](https://github.com/enthusiasticgeek/vani-vectorcalc)
- **Checksum (0.1.0):** `280173fa…7024967d1ab1661`
- **Checksum (0.1.4):** `68f88155…ea3995`

```toml
[deps]
vectorcalc = { registry = "kosh", version = "^0.1" }
```

---

## discrete

**Version:** 0.1.4 &nbsp;|&nbsp; **Deps:** none

Graph algorithms and combinatorics enumeration library for the vāṇī
compiler. Uses its own flat row-major `Vec<f64>` adjacency-matrix encoding
rather than the compiler's builtin `Graph` type, which is opaque from vāṇī
source (no accessor to enumerate edges/neighbors).

Includes all-pairs shortest path (Floyd-Warshall), strongly-connected
components (Kosaraju), max-flow/min-cut (Edmonds-Karp), bipartite matching
(Kuhn's algorithm), greedy graph coloring, permutation/combination/subset
enumeration (iterator-style, matching `std::next_permutation`), and integer
partition counting. Validated against textbook examples plus two composed
checks: the max-flow-min-cut theorem, and permutation/combination totals
cross-checked against the compiler's `i64_factorial`/`i64_binomial`.

- **Repository:** [enthusiasticgeek/vani-discrete](https://github.com/enthusiasticgeek/vani-discrete)
- **Checksum (0.1.0):** `7fba0d10…7a7c21ecf60`
- **Checksum (0.1.3):** `47d2ba94…4d2b62`

```toml
[deps]
discrete = { registry = "kosh", version = "^0.1" }
```

---

## interval

**Version:** 0.1.5 &nbsp;|&nbsp; **Deps:** none

Rigorous interval arithmetic and first-order error propagation for
the vāṇī compiler. Two distinct techniques share this package: interval
arithmetic (`iv_*`), an `[lo, hi]` range provably containing the true
value; and error propagation (`ep_*`), the linearized
`σ_f ≈ sqrt(Σ(∂f/∂xi)²σxi²)` formula, which reuses `calculus`'s
`diff_central` for the single-variable case.

Includes core interval arithmetic (add/sub/mul/div/reciprocal/neg),
interval elementary functions (sqrt/exp/log/integer-power/sin/cos),
set operations (contains/width/midpoint/intersect/union-hull), and a
multi-candidate interval-bisection root-finder (`iv_bisect_root`
returns `Vec<Interval>`, not a single `Interval` -- a single-bracket
version isn't actually rigorous once interval arithmetic's
"dependency problem" is accounted for; see the package's own README).
Error propagation covers single-variable, n-variable independent, and
n-variable-with-covariance forms, plus closed-form shortcuts for
sums/products/quotients.

- **Repository:** [enthusiasticgeek/vani-interval](https://github.com/enthusiasticgeek/vani-interval)
- **Checksum (0.1.0):** `f93ca7f2…f6f7ef36f`
- **Checksum (0.1.1):** `e79dfac2…08d0b43f3`
- **Checksum (0.1.2):** `1d004b40…2897cc227`
- **Checksum (0.1.3):** `104ce8cf…16540ed92`
- **Checksum (0.1.4):** `3579ca9b…9b6c74`

```toml
[deps]
interval = { registry = "kosh", version = "^0.1" }
```

---

## bignum

**Version:** 0.2.3 &nbsp;|&nbsp; **Deps:** none

Arbitrary-precision integer library for the vāṇī compiler -- numeric
foundation for the symbolic-math tier (`symbolic`, below). `BigInt` owns a `Vec<i64>`
of base-1,000,000,000 (1e9) digit limbs (not Copy, unlike `complex`'s
`Complex`), chosen because vāṇī has no integer type wider than `i64` and
`+`/`-`/`*` trap on overflow rather than wrap.

Includes construction/IO (from `i64`, from a decimal string, to a decimal
string, to `i64`), sign/predicates, comparison (`bn_cmp` plus wrappers,
and `implement Eq for BigInt` so `==`/`!=` work directly), arithmetic
(add/sub/mul -- schoolbook multiply with immediate per-product carry
propagation, the overflow-safety-critical design choice), truncating
division/modulo (long division, binary-searching each quotient digit
against the running remainder), GCD (Euclidean algorithm), and
exponentiation -- `bn_pow_i64` (squaring) and `bn_pow_mod` (modular,
reducing after every multiply so intermediates stay bounded by the
modulus) (0.1.2). A full `Rational` type as of v0.2.0: `struct Rational
{ num: BigInt, den: BigInt }`, always kept in lowest terms via a smart
constructor (`bn_gcd` reduction + sign normalization onto the
denominator), with arithmetic, comparison, and string conversion.

- **Repository:** [enthusiasticgeek/vani-bignum](https://github.com/enthusiasticgeek/vani-bignum)
- **Checksum (0.1.2):** `f16d692c…e4e12b2`
- **Checksum (0.2.0):** `28a11584…82276b`
- **Checksum (0.2.1):** `cd3dee98…300f31`

```toml
[deps]
bignum = { registry = "kosh", version = "^0.2" }
```

---

## symbolic

**Version:** 0.7.2 &nbsp;|&nbsp; **Deps:** algebra ^0.1 (real registry
dependency, equation solving + factorization); calculus ^0.3
(tests/examples-only cross-check, not a production dependency)

Symbolic-math (CAS) foundation for the vāṇī compiler -- expression
construction, numeric evaluation, precedence-aware printing,
simplification, differentiation, equation solving, integration, and
polynomial factorization. The full roadmap shipped 2026-08-16.
`ExprNode` is a Copy struct (four `i64` fields) living in a flat
`Vec<ExprNode>` arena with `i64` child indices instead of pointers,
chosen because a recursive `Box<Self>` enum doesn't compile in vāṇī
today (single-payload-field enum restriction plus no self-referential
`box()` payloads) -- the same workaround `ml`'s autodiff `GraphNode`
arena reuses.

Includes construction (`sym_num`/`sym_var`/`sym_add`/`sym_sub`/`sym_mul`/
`sym_div`/`sym_pow`/`sym_neg`, symbol-table interning), introspection
(`sym_kind`/`sym_is_leaf`), numeric evaluation (`sym_eval`, nonnegative-
integer `Pow` exponents only), a precedence-aware pretty-printer
(`sym_to_str`, matching SymPy's `str()` spacing convention), structural
equality (`sym_eq_structural`, same-shape only -- not commutative),
simplification (`sym_simplify`: constant folding + identities for
`Mul`/`Div`/`Pow`/`Neg`, plus flatten-and-collect like-term collection
for `Add`/`Sub` -- deliberately scoped to flat linear combinations of
monomials, not general polynomial normal form), and symbolic
differentiation (`sym_diff`: sum/product/quotient/power+chain rules,
one per node kind, cross-checked against `calculus::diff_central`).

Equation solving (`sym_solve_poly_le2`/`sym_solve_equation_le2`, degree
<=2): extracts polynomial coefficients from an expression tree, then
reuses `algebra::algebra_poly_roots_real` rather than reimplementing a
closed-form solver. Polynomial integration (`sym_integrate`): a fixed
pattern table over the power rule, linearity, constant-multiple/divisor
rules, and linear `u`-substitution (`(ax+b)^n`), scoped to polynomials
only -- not the transcendental (`exp`/`ln`/`sin`/`cos`) antiderivatives
originally proposed, since `ExprNode`'s kind set never grew past its
original 8 kinds. Validated via the fundamental theorem of calculus
(`sym_diff(sym_integrate(f))` evaluated against `f` at sample points).
Polynomial factorization (`poly_rational_roots`/`poly_factor_rational`,
plus symbolic-tree wrappers `sym_poly_coeffs`/`sym_factor_rational`):
rational-root theorem via exact integer arithmetic (zero floating-point
error in detection) plus synthetic division, reusing
`algebra::algebra_poly_deflate` for repeated-root multiplicity and
whatever's left over. Gröbner bases and non-rational factorization stay
out of scope -- this folds in what would have been a separate
`vani-polyalgebra` repo.

Every simplification/differentiation phase was validated via property-
based random-sampling or cross-package numeric checks
(`seed_rng`/`rand_in_range`, `calculus::diff_central`), not just
hand-picked examples.

- **Repository:** [enthusiasticgeek/vani-symbolic](https://github.com/enthusiasticgeek/vani-symbolic)
- **Checksum (0.7.0):** `a9574c5c…4b8ff2fd`
- **Checksum (0.7.1):** `322cbbf2…1aaaf8`

```toml
[deps]
symbolic = { registry = "kosh", version = "^0.7" }
```

---

## ml

**Version:** 0.6.3 &nbsp;|&nbsp; **Deps:** probability ^0.4, optimize ^0.1 (real registry dependencies)

Machine learning library for the vāṇī compiler. Staged: classical ML
first (v0.1.0-v0.2.0), then a full autodiff/neural-net engine on top
(v0.3.0-v0.6.0) -- the whole roadmap now shipped.

Classical ML: linear regression (thin wrapper over `probability::mlr_*`),
logistic regression (own gradient-descent loop -- `optimize`'s fixed
function-pointer signature can't thread training data through without a
ref-capturing closure), k-means clustering (Lloyd's algorithm), train/test
split, core metrics. Data utilities (v0.2.0): feature scaling, one-hot
encoding, k-fold cross-validation.

Autodiff core (v0.3.0): a flat-arena computation graph (`GraphNode` +
`i64` child indices, same workaround `symbolic` uses for its expression
tree) with reverse-mode automatic differentiation -- both the forward
and backward passes are single linear loops (no recursion, no
topological sort needed, since the append-only arena is already in
topological order by construction). Validated via finite-difference
gradient checking cross-checked against `calculus::diff_central`,
including a dedicated test for correct gradient accumulation when one
value is used by multiple graph nodes.

Layers/activations/losses (v0.4.0): `relu`/`sigmoid`/`tanh`/`log` as new
graph node kinds; dense layers and MSE/binary-cross-entropy losses
composed from existing primitives rather than new kinds (matmul emerges
from scalar-op composition -- no `matrix`/`tensor` dependency needed for
any of this).

Optimizers (v0.5.0): SGD, Momentum, Adam over the graph's parameter
vector, each returning a fresh state struct per step.

v0.6.0 closes the roadmap with a full worked example: a 2-2-1 MLP
trained on XOR (the canonical problem a single dense+sigmoid layer
provably cannot solve), converging from ~0.72 to ~0.0001 loss over 3000
Adam epochs, identical on both backends -- real end-to-end proof the
whole stack composes correctly.

- **Repository:** [enthusiasticgeek/vani-ml](https://github.com/enthusiasticgeek/vani-ml)
- **Checksum (0.6.0):** `0689a73b…77d7aa4`
- **Checksum (0.6.1):** `fad443f7…30574b`
- **Checksum (0.5.0):** `e16747c8…19d8d96`
- **Checksum (0.4.0):** `0fa33001…9add90ef6`
- **Checksum (0.3.0):** `aeabc328…be31aa`
- **Checksum (0.1.0):** `7dab3082…480880`

```toml
[deps]
ml = { registry = "kosh", version = "^0.6" }
```

---

## aes

**Version:** 0.4.0 &nbsp;|&nbsp; **Deps:** none

AES-128 (FIPS-197), pure vani, hardware-agnostic and heap-free -- fixed-size array parameters, no allocator, no extern "C" dependency. Block cipher (encrypt AND decrypt -- decrypt added new, since every prior consumer only ever needed CTR-mode/CBC-MAC encryption) plus RFC 3394 AES Key Wrap/Unwrap and RFC 4493 AES-CMAC, built on the same block cipher; constant-time bitsliced S-box. Extracted from DhruvaOS's own encrypt-only implementation so any consumer can share one implementation.

- **Repository:** [enthusiasticgeek/vani-aes](https://github.com/enthusiasticgeek/vani-aes)
- **Checksum (0.1.0):** `03e122df…14649c`
- **Checksum (0.2.0):** `dbb79920…4c138f`
- **Checksum (0.4.0):** `a3f33639…3272b5`

```toml
[deps]
aes = { registry = "kosh", version = "^0.4" }
```

---

## chacha20_poly1305

**Version:** 0.4.0 &nbsp;|&nbsp; **Deps:** none

ChaCha20 (RFC 8439), Poly1305, and the ChaCha20-Poly1305 AEAD construction, pure vani, hardware-agnostic and heap-free -- fixed-size array parameters, no allocator, no extern "C" dependency, one-shot (512-byte cap) and unbounded-length streaming APIs. Extracted from DhruvaOS's Pi 1 kernel (the only crypto primitive in the roadmap with no Pi 4/5-side counterpart to extract from).

- **Repository:** [enthusiasticgeek/vani-chacha20-poly1305](https://github.com/enthusiasticgeek/vani-chacha20-poly1305)
- **Checksum (0.2.0):** `a3002ef1…cc61f7`
- **Checksum (0.2.1):** `4aa19e37…636003`

```toml
[deps]
chacha20_poly1305 = { registry = "kosh", version = "^0.4" }
```

---

## crypto_hash

**Version:** 0.5.0 &nbsp;|&nbsp; **Deps:** none

SHA-256, SHA-512, and SHA-1 (FIPS 180-4), pure vani, hardware-agnostic and heap-free -- fixed-size array parameters, no allocator, no extern "C" dependency, one-shot and unbounded-length streaming APIs. Extracted from DhruvaOS's Pi 4/5 port so any consumer can share one implementation. SHA-1 added for legacy-protocol interop only (e.g. WPA2-PSK's own PBKDF2/PRF), not recommended for new designs.

- **Repository:** [enthusiasticgeek/vani-crypto-hash](https://github.com/enthusiasticgeek/vani-crypto-hash)
- **Checksum (0.3.0):** `cae31226…07e7bf`
- **Checksum (0.3.1):** `d73c4052…8b5f6e`
- **Checksum (0.5.0):** `679bdc58…79e0b7`

```toml
[deps]
crypto_hash = { registry = "kosh", version = "^0.5" }
```

---

## curve25519

**Version:** 0.3.1 &nbsp;|&nbsp; **Deps:** none (vendors crypto_hash)

field25519 (GF(2^255-19)), X25519 (RFC 7748), and Ed25519 (RFC 8032, unbounded-length msg via streaming SHA-512), pure vani, hardware-agnostic and heap-free. core.vani variant for consumers with a naming conflict. Extracted from DhruvaOS's Pi 4/5 port so any consumer can share one implementation.

- **Repository:** [enthusiasticgeek/vani-curve25519](https://github.com/enthusiasticgeek/vani-curve25519)
- **Checksum (0.2.0):** `0cda6e3c…575e20`

```toml
[deps]
curve25519 = { registry = "kosh", version = "^0.3" }
```

---

## p256

**Version:** 0.3.0 &nbsp;|&nbsp; **Deps:** none

NIST P-256 (secp256r1) ECDH, pure vani, heap-free and constant time in secret data: Montgomery field arithmetic on [u32; 8], complete projective addition formulas (Renes-Costello-Batina 2016), Montgomery ladder, mandatory peer-point validation. Written for Bluetooth LE Secure Connections in DhruvaOS.

- **Repository:** [enthusiasticgeek/vani-p256](https://github.com/enthusiasticgeek/vani-p256)
- **Checksum (0.1.0):** `8ec33fb7…d1c705`
- **Checksum (0.2.0):** `52d455ab…d8ed25`
- **Checksum (0.3.0):** `de0b4eb7…a62666`

```toml
[deps]
p256 = { registry = "kosh", version = "^0.3" }
```

---

## slhdsa

**Version:** 0.1.2 &nbsp;|&nbsp; **Deps:** none (vendors crypto_hash)

SLH-DSA (NIST FIPS 205) signature verification, parameter set SLH-DSA-SHA2-128s, pure mode -- stateless hash-based post-quantum signatures in pure vani, hardware-agnostic, heap-pointer API. Verified against OpenSSL 3.5. Extracted for DhruvaOS's post-quantum kernel-update signatures.

- **Repository:** [enthusiasticgeek/vani-slhdsa](https://github.com/enthusiasticgeek/vani-slhdsa)
- **Checksum (0.1.0):** `323138ea…0fade2`

```toml
[deps]
slhdsa = { registry = "kosh", version = "^0.1" }
```

---

## csprng

**Version:** 0.1.1 &nbsp;|&nbsp; **Deps:** none (vendors crypto_hash)

A minimal hash-based (SHA-256) cryptographic pseudo-random generator, pure vani, hardware-agnostic and heap-free -- fixed-size array parameters, no allocator, no extern "C" dependency. Reseed-then-generate-then-ratchet construction (Fortuna-style forward secrecy via a fixed-array state, not a NIST SP 800-90A DRBG). Extracted from DhruvaOS's WPA2 4-way-handshake work (SNonce/ANonce generation needs real random bytes; this package supplies the hash-based conditioning logic, deliberately separate from any board-specific hardware entropy source that feeds it).

- **Repository:** [enthusiasticgeek/vani-csprng](https://github.com/enthusiasticgeek/vani-csprng)
- **Checksum (0.1.0):** `591473d6…92b625`

```toml
[deps]
csprng = { registry = "kosh", version = "^0.1" }
```

---

## pki

**Version:** 0.2.1 &nbsp;|&nbsp; **Deps:** none (vendors curve25519)

Raw public-key trust (no X.509/CA chain, a compile-time-pinned key never runtime-settable), pure vani, hardware-agnostic and heap-free. data cap raised to 512 bytes (matches curve25519 v0.2.0). Extracted from DhruvaOS's Pi 4/5 port so any consumer can share one implementation.

- **Repository:** [enthusiasticgeek/vani-pki](https://github.com/enthusiasticgeek/vani-pki)
- **Checksum (0.2.0):** `80cd874e…ff9ea5`

```toml
[deps]
pki = { registry = "kosh", version = "^0.2" }
```

---

## tls13

**Version:** 0.2.2 &nbsp;|&nbsp; **Deps:** none (vendors crypto_hash, curve25519, chacha20_poly1305)

TLS 1.3 (TLS_CHACHA20_POLY1305_SHA256, X25519, Ed25519, RFC 7250 raw public keys) handshake + record layer, pure vani, hardware-agnostic and heap-free -- fixed-size array parameters, no allocator, no extern "C" dependency. Extracted from DhruvaOS's Pi 4/5 port so any consumer (Pi 1 included) can share one implementation instead of each board keeping its own copy.

- **Repository:** [enthusiasticgeek/vani-tls13](https://github.com/enthusiasticgeek/vani-tls13)
- **Checksum (0.1.0):** `74353212…0169ff`
- **Checksum (0.2.0):** `1ffea60c…4eda2d`

```toml
[deps]
tls13 = { registry = "kosh", version = "^0.2" }
```

---

## ssh

**Version:** 0.2.3 &nbsp;|&nbsp; **Deps:** none (vendors crypto_hash, curve25519, chacha20_poly1305)

SSH-2.0 transport + userauth + connection protocol (curve25519-sha256 KEX, ssh-ed25519 host key, chacha20-poly1305@openssh.com, publickey auth), pure vani, hardware-agnostic, heap-pointer API. Extracted for DhruvaOS's Pi 1 kernel, verified against a real OpenSSH client.

- **Repository:** [enthusiasticgeek/vani-ssh](https://github.com/enthusiasticgeek/vani-ssh)
- **Checksum (0.1.0):** `5dd2a272…10fd40`
- **Checksum (0.2.0):** `ad5199a2…af6a55`
- **Checksum (0.2.3):** `6bf0494c…15ecb3bd`

```toml
[deps]
ssh = { registry = "kosh", version = "^0.2" }
```

---

## netstack

**Version:** 0.8.1 &nbsp;|&nbsp; **Deps:** none

Hardware-agnostic network protocol stack (packet filter, ARP, IPv4, UDP, TCP, DHCP -- growing incrementally), pure vani, heap-free. Every stateful subsystem is a plain value-type struct threaded through pure functions, no persistent extern state inside the package -- each board keeps its own storage and round-trips it through. Extracted from DhruvaOS's Pi 1/Pi 4/5 ports so any consumer, including future non-RPi boards, can share one implementation. v0.6.0: packet filter + ARP + IPv4 (standalone 20-byte header codec) + UDP (streaming checksum, 8-byte header codec) + DHCP (BOOTP header/options build-parse + 4-slot server lease table) + TCP (standalone 20-byte header codec + streaming checksum, reusing UDP's own checksum-update accumulator). Networking-generification effort CLOSED -- connection state machines stay board-specific. v0.6.1: packet filter derives its L4 (TCP/UDP port) offset from the IP header's own IHL nibble instead of assuming a fixed 20-byte IP header -- a real packet carrying IP options would otherwise have its port fields misread (protocol audit, 2026-10-03). v0.7.0: DNS -- a single A-record query/response client (RFC 1035), scoped like u-boot's own bare-metal DNS client (net/dns.c): one QTYPE=A/QCLASS=IN query, no CNAME-chain following, no EDNS0, no TC-bit/retry-over-TCP. A server's answer-section name is never dereferenced even when compressed (a leading 0xc0 byte), since a minimal client only needs the record's type/data.

- **Repository:** [enthusiasticgeek/vani-netstack](https://github.com/enthusiasticgeek/vani-netstack)
- **Checksum (0.6.1):** `9d560cd8…b3d344`
- **Checksum (0.7.0):** `7a4815a0…f3f0a8`
- **Checksum (0.7.1):** `e33e839d…476c19`

```toml
[deps]
netstack = { registry = "kosh", version = "^0.7" }
```

---

## http

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

Minimal HTTP/1.1 request/response build+parse (GET/POST, headers, Content-Length body framing -- no chunked transfer-encoding), pure vani, hardware-agnostic and heap-free. Operates on a standalone [u8;512] buffer, same bounded-message precedent as DHCP (vani-netstack). Transport-agnostic -- pairs naturally with an existing TLS 1.3 stack for HTTPS, or plain TCP for HTTP.

- **Repository:** [enthusiasticgeek/vani-http](https://github.com/enthusiasticgeek/vani-http)
- **Checksum (0.1.0):** `7a76085e…f509d6`

```toml
[deps]
http = { registry = "kosh", version = "^0.1" }
```

---

## mqtt

**Version:** 0.4.1 &nbsp;|&nbsp; **Deps:** none

Minimal MQTT v3.1.1 build+parse (CONNECT/CONNACK, PUBLISH/SUBSCRIBE/SUBACK at QoS 0/1/2 -- PUBACK for QoS 1, full PUBREC/PUBREL/PUBCOMP handshake for QoS 2 -- PINGREQ/PINGRESP, DISCONNECT; no retained/will messages, no username/password auth), pure vani, hardware-agnostic and heap-free. Operates on a standalone [u8;512] buffer, same bounded-message precedent as DHCP/HTTP. Transport-agnostic -- pairs with an existing TLS 1.3 stack or plain TCP.

- **Repository:** [enthusiasticgeek/vani-mqtt](https://github.com/enthusiasticgeek/vani-mqtt)
- **Checksum (0.4.0):** `3110b84f…64ae7b99`

```toml
[deps]
mqtt = { registry = "kosh", version = "^0.2" }
```

---

## ieee80211

**Version:** 0.2.1 &nbsp;|&nbsp; **Deps:** none

IEEE 802.11 management-frame build/parse (Probe Request/Response, Open System Authentication, Association Request/Response) and the WPA2-PSK/CCMP RSN Information Element, pure vani, hardware-agnostic and heap-free -- fixed-size array parameters, no allocator, no extern "C" dependency, no RF/USB dependency of any kind. Extracted from DhruvaOS's WPA2 4-way-handshake work: real association with an access point has to complete before EAPOL-Key even starts, a gap the 4-way handshake state machine's own header comment already called out as separately scoped.

- **Repository:** [enthusiasticgeek/vani-ieee80211](https://github.com/enthusiasticgeek/vani-ieee80211)
- **Checksum (0.1.0):** `fc60dbdb…e93e37`
- **Checksum (0.2.0):** `d477cd97…84e274`

```toml
[deps]
ieee80211 = { registry = "kosh", version = "^0.2" }
```

---

## json

**Version:** 0.1.2 &nbsp;|&nbsp; **Deps:** none

Bounded, heap-free JSON (RFC 8259) pull parser and writer, plus NDJSON line framing. Strict validation (numbers, escapes, UTF-8 per RFC 3629, I-JSON surrogate pairs), no recursion (explicit depth stack, depth <= 64), every call WCET- and stack-bounded. Works on caller buffers through the byte-accessor contract (`buf_read_byte`/`buf_write_byte`, 40 cycles / 64 bytes declared). Streaming output through a small buffer (`json_w_drain`, 0.1.1). Differential-tested against Python's json (12,000 documents, 0 disagreements).

- **Repository:** [enthusiasticgeek/vani-json](https://github.com/enthusiasticgeek/vani-json)
- **Checksum (0.1.1):** `10517a6d…6b40dacf`
- **Checksum (0.1.2):** `5292d8cf…c858dd59cf`

```toml
[deps]
json = { registry = "kosh", version = "^0.1" }
```

---

## blake2s

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

BLAKE2s (RFC 7693) on slices: init/update/final streaming and one-shot, keyed mode, HMAC-BLAKE2s, and the WireGuard key derivation (`wg_kdf`, 1-3 outputs). Heap-free, every function stack- and WCET-bounded. Verified against the RFC 7693 self-test, the official keyed KAT, and Python's hashlib/hmac (including WireGuard chaining key and KDF outputs) on both backends.

- **Repository:** [enthusiasticgeek/vani-blake2s](https://github.com/enthusiasticgeek/vani-blake2s)
- **Checksum (0.1.0):** `27d908d6…ae42510c`

```toml
[deps]
blake2s = { registry = "kosh", version = "^0.1" }
```

---

## cbor

**Version:** 0.2.0 &nbsp;|&nbsp; **Deps:** none

Deterministic CBOR (RFC 8949) writer (shortest heads, shortest float encoding) and a bounded pull parser with skip, depth <= 16, strict UTF-8 and well-formedness rejection (11 error codes). 0.2.0 adds an opt-in lenient parse mode (`cbor_set_lenient`: map keys in any order, wider heads; still no indefinite lengths or adjacent duplicate keys) for signed formats whose producers do not sort keys, and `cbor_tok_head` (where a token's encoding starts). Heap-free, no recursion, every function stack- and WCET-bounded. Passes the RFC 8949 Appendix A vectors byte for byte, 44 round trips, 33 malformed-input cases and 12 lenient-mode cases on both backends.

- **Repository:** [enthusiasticgeek/vani-cbor](https://github.com/enthusiasticgeek/vani-cbor)
- **Checksum (0.2.0):** `b96fb01a…a3f1ebba`

```toml
[deps]
cbor = { registry = "kosh", version = "^0.2" }
```

---

## cose

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** cbor (bundled)

COSE_Sign1 (RFC 9052): parse a signed message (tagged or untagged, attached or detached payload; alg, kid, content type; `crit` and duplicate labels refused), build its Sig_structure, encode messages. The signature primitive stays with the caller (Ed25519, P-256, a secure element). Heap-free, slices, every function stack- and WCET-bounded. Tested against messages made by pycose (EdDSA attached and detached, ES256 with external AAD and unsorted labels), with the expected Sig_structures confirmed by verifying the signatures, and 14 malformed messages.

- **Repository:** [enthusiasticgeek/vani-cose](https://github.com/enthusiasticgeek/vani-cose)
- **Checksum (0.1.0):** `4105c5b4…2b9e4a74`

```toml
[deps]
cose = { registry = "kosh", version = "^0.1" }
```

---

## suit

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** cbor (bundled)

SUIT firmware-update envelope parser (draft-ietf-suit-manifest-38, the CBOR serialization of RFC 9124): authentication wrapper, manifest, common, command sequences. Gives the digested manifest bytes, the COSE block and its detached payload, the sequence number, image digest / size / URI and vendor / class ids; no crypto inside. One component; unsupported features (severed members, try-each, copy, swap, several components) are refused, never skipped. Tested against the signed examples of the draft's Appendix B (checked independently: SHA-256 and the ES256 signature), 18 mutated envelopes refused and 3 accepted.

- **Repository:** [enthusiasticgeek/vani-suit](https://github.com/enthusiasticgeek/vani-suit)
- **Checksum (0.1.0):** `0a8aaf4a…f65435b8`

```toml
[deps]
suit = { registry = "kosh", version = "^0.1" }
```

---

## ber

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

Bounded, heap-free ASN.1 BER/DER (X.690) TLV reader and DER writer: INTEGER (signed and unsigned to 2^64-1), OCTET STRING, NULL, OBJECT IDENTIFIER, constructed values with back-patched lengths, high tag numbers. No recursion, no indefinite lengths. Pure vani on slices; written for the SNMPv3 agent in DhruvaOS.

- **Repository:** [enthusiasticgeek/vani-ber](https://github.com/enthusiasticgeek/vani-ber)
- **Checksum (0.1.0):** `47081de4…7b97df`

```toml
[deps]
ber = { registry = "kosh", version = "^0.1" }
```

---

## crc

**Version:** 0.2.0 &nbsp;|&nbsp; **Deps:** none

CRC32 (IEEE 802.3/zlib, reflected, poly 0xEDB88320) for the vāṇी compiler. Pure vani, hardware-agnostic, heap-free. Extracted from Dhruva OS's own from-scratch kernelslot_crc32, byte-for-byte compatible with Python's zlib.crc32 and any standard CRC32 implementation.

- **Repository:** [enthusiasticgeek/vani-crc](https://github.com/enthusiasticgeek/vani-crc)
- **Checksum (0.1.0):** `b53972c6…b06e0d`

```toml
[deps]
crc = { registry = "kosh", version = "^0.1" }
```

---

## galois

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

Generic GF(2^m) finite-field arithmetic (caller-supplied degree and primitive polynomial, not hardcoded to one field) plus a binary BCH encoder/decoder with real bit-flip correction built on top. Pure vani, hardware-agnostic, heap-free -- fixed-size array parameters only.

- **Repository:** [enthusiasticgeek/vani-galois](https://github.com/enthusiasticgeek/vani-galois)
- **Checksum (0.1.0):** `14f5214d…35ddb9`

```toml
[deps]
galois = { registry = "kosh", version = "^0.1" }
```

---

## gpio

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

SoC-agnostic GPIO pull-mode contract (none/down/up) -- a board's own driver translates these canonical values to/from its real hardware register encoding, which differs across chip families (and even within the same vendor's own SoC lineup). Extracted from Dhruva OS.

- **Repository:** [enthusiasticgeek/vani-gpio](https://github.com/enthusiasticgeek/vani-gpio)
- **Checksum (0.1.0):** `920103ac…ef5ca2`

```toml
[deps]
gpio = { registry = "kosh", version = "^0.1" }
```

---

## rpi-mmio

**Version:** 0.1.0 &nbsp;|&nbsp; **Deps:** none

Reusable, compile-time-checked MMIO register-address constants for Raspberry Pi SoCs, using vani-compiler's DHDL v0.1 #[mmio(size=N)] attribute. Currently covers BCM2835 (Pi 1 Model B / QEMU raspi1ap) and BCM2711 (Pi 4 -- QEMU raspi4b only, not yet verified on real hardware). Extracted from Dhruva OS's kernel_main.vani / kernel_main_rpi4.vani.

- **Repository:** [enthusiasticgeek/vani-rpi-mmio](https://github.com/enthusiasticgeek/vani-rpi-mmio)
- **Checksum (0.1.0):** `a5d3d631…edeca9`

```toml
[deps]
rpi-mmio = { registry = "kosh", version = "^0.1" }
```

---

## cuda

**Version:** 0.1.1 &nbsp;|&nbsp; **Deps:** none

Host-side CUDA Runtime API bindings via `extern "C"` FFI: device memory (classic and stream-ordered async allocators), host/device copies including typed f32 helpers, kernel launch, streams and events. Targets 2026-era CUDA Toolkits and NVIDIA GPUs only.

**Caveat: needs validation on a real accelerator**: the bindings type-check and codegen references every shim symbol by its exact name, but no run on a real GPU has been done. Requires the vendor SDK and the package's C/C++ shim at link time (see its README).

- **Repository:** [enthusiasticgeek/vani-cuda](https://github.com/enthusiasticgeek/vani-cuda)
- **Checksum (0.1.1):** `0f793180…d3e7f73a` (README caveat added)
- **Checksum (0.1.0):** `2abc73bb…88f5fd82`

```toml
[deps]
cuda = { registry = "kosh", version = "^0.1" }
```

---

## rocm

**Version:** 0.1.1 &nbsp;|&nbsp; **Deps:** none

Host-side HIP Runtime API bindings for AMD GPUs via `extern "C"` FFI, mirroring vani-cuda (device memory incl. async allocator, copies, kernel launch, streams, events). Targets 2026-era ROCm only.

**Caveat: needs validation on a real accelerator**: the bindings type-check and codegen references every shim symbol by its exact name, but no run on a real GPU has been done. Requires the vendor SDK and the package's C/C++ shim at link time (see its README).

- **Repository:** [enthusiasticgeek/vani-rocm](https://github.com/enthusiasticgeek/vani-rocm)
- **Checksum (0.1.1):** `16553089…75cdd8cf` (README caveat added)
- **Checksum (0.1.0):** `5a3b5293…fe5b1dd1`

```toml
[deps]
rocm = { registry = "kosh", version = "^0.1" }
```

---

## tensorrt

**Version:** 0.1.1 &nbsp;|&nbsp; **Deps:** none

Host-side TensorRT inference bindings via a C++ shim: load a pre-built engine, inspect input/output tensors by name, run inference. Engine building (and DLA selection) is out of scope. Targets 2026-era TensorRT only.

**Caveat: needs validation on a real accelerator**: the bindings type-check and codegen references every shim symbol by its exact name, but no run on a real GPU has been done. Requires the vendor SDK and the package's C/C++ shim at link time (see its README).

- **Repository:** [enthusiasticgeek/vani-tensorrt](https://github.com/enthusiasticgeek/vani-tensorrt)
- **Checksum (0.1.1):** `799aa2e0…e9c42833` (README caveat added)
- **Checksum (0.1.0):** `76b95ff8…f3bba6b8`

```toml
[deps]
tensorrt = { registry = "kosh", version = "^0.1" }
```

---

## hello-kosh

**Version:** 0.2.1 &nbsp;|&nbsp; **Deps:** none

Minimal example package. Use this as a starting point when creating a new
kosh package or when testing your local `vanic publish` setup.

- **Checksum (0.2.1):** `fd8e9da7…c4d20c90` (0.2.0 no longer compiled: `str` return type)
- **Checksum (0.2.0):** `73aa4fa6…38ac9`
- **Checksum (0.1.0):** `1719dcb1…3222b`

```toml
[deps]
hello-kosh = { registry = "kosh", version = "^0.2" }
```

---

*Want your package listed here? See [Publishing](publishing/README.md).*
