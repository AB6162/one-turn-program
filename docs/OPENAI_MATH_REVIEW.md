# Review of `openai/math` for Goldbach (2026-12-12)

The repository was reviewed through `history.md`, `CONTENTS.md`, the Lean scope
notes `lean/docs/007.md`, `003.md`, `384.md`, `383.md`, `013.md`, and the
corresponding paper abstracts.  The question was narrow: does anything there
give a **direct, explicit, uniform** input for binary Goldbach, or for the
`R2`/parity-constant `H3` gap?

## Verdict

**No direct input.**  The repository contains major results, but none of them
closes binary Goldbach or the `H3` gap.  The closest entries are qualitative or
non-uniform.  The main plan should continue.

## Relevant entries

### 007. Ordinary two-point correlations and the corrected Elliott conjecture

* File: `preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf`.
* Lean scope (`lean/docs/007.md`): for the Liouville function on every **fixed**
  pair of nonproportional affine forms, the correlation is
  `O(X/(log X)^c)` with an absolute `c>0`, the implied constant depending on
  the forms; and ordinary Elliott cancellation under uniform
  nonpretentiousness.
* Why it does not give Goldbach: the shift is fixed and the constant depends on
  the forms.  Binary Goldbach needs the shift `h = N` with `X = N`, i.e. a
  variable shift growing with `X`.  The paper's scope explicitly does not
  assert uniformity for coefficients growing with `X`.  This is the same
  limitation recorded in `.agent_memory/SOURCES.md`.
* Possible use: none for `H3`; at most a structural input for fixed-shift
  Chowla, not for Goldbach.

### 003. The quasi-Riemann hypothesis (`Re s > 7/8`)

* Files: `preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/paper.pdf`,
  `preprints/Uniform-exclusion-of-Landau-Siegel-zeros-October-1-2026/paper.pdf`.
* Lean scope (`lean/docs/003.md`): every Dirichlet `L`-function, including
  `ζ`, is zero-free in `Re s > 7/8`; a uniform Landau–Siegel gap
  `1-β ≥ c/log q`; the constant `c` is not explicit.
* Why it does not directly give `H3`: a fixed zero-free half-plane is
  qualitative.  It can give a power-saving rate for Möbius-totient sums in
  principle, but the implied constant is not explicit in the Lean statement
  and the paper does not state an explicit numerical zero-free region of the
  form `1 - c/log t`.  The parity-constant bound needs an explicit constant at
  a feasible cutoff, or a certified finite range.  The quasi-RH does not supply
  that.
* Possible use: if the paper's internal constants are extracted, it could give
  a power-saving estimate for `B(x)+2C_2` or `A(x;2)`.  That is a separate,
  large project; it is not a ready tool.

### 384. Extended Riemann hypothesis for Dedekind zeta functions

* File: `preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf`.
* Lean scope (`lean/docs/384.md`): every zero of `ζ_K(s)` in the strip has real
  part `1/2`; the same for finite-order Hecke and Artin `L`-functions.
* Why it does not directly give Goldbach: the Li--Liu Hypothesis `S` is a
  zero-free region for a **quaternionic spectral function** `X_N`, not for a
  Dedekind/Hecke/Artin `L`-function.  The ERH is stronger than the verified GRH
  for Dirichlet `L`-functions, but it does not control `X_N`.  It also does not
  provide an explicit Mertens rate.
* Possible use: a stronger input for `L`-function zero locations in the
  Li--Liu/BV track, but not a direct solution of `S` or `H3`.

### 383. The abc conjecture and Vojta

* Files: `preprints/The-abc-conjecture-December-11-2026/paper.pdf`,
  `preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf`.
* Why it does not directly give Goldbach: there is no known implication from
  abc/Vojta to binary Goldbach or to the parity barrier.  These are
  Diophantine/arithmetic-geometry results, not additive prime-pair estimates.
* Possible use: none known for `H3`.

### 013. Ostmann's inverse Goldbach conjecture

* File: `preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf`.
* Why it does not give binary Goldbach: it proves that the primes are not a
  finite modification of a sumset `A+B`; it is an inverse/additive
  indecomposability statement, not a statement that every even number is a sum
  of two primes.

## What this means for the plan

* The OpenAI repository does **not** provide a shortcut to Goldbach.
* The fixed-shift Chowla result does not cover the variable shift needed for
  Goldbach.
* The quasi-RH/ERH results are qualitative and do not supply the explicit
  Mertens rate needed by the parity-constant route.
* abc/Vojta have no known Goldbach implication.
* The main plan remains: prove the restricted correction-domination / `H3`
  via the `R2`/parity-constant route, with the `p<=sqrt D` recursion and the
  `A(x;2)<=1/12` input; or the parallel Bombieri--Vinogradov/Li--Liu track.

This is a negative review, but it is useful: it rules out spending more time on
the OpenAI repository as a source of a direct Goldbach input.
