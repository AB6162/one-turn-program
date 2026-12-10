# Left to Solve wiki review: what is actually usable for Goldbach

Review date: 2026-12-09.  Wiki build: `2026-12-09T04:18:29Z`,
`ltsCommit = 5c7296f11e353b44d8afec0bd5c42238ddabdc68`
(1,250,800 declarations, 44,963 problems).

The purpose of this review was narrow: find *proved* wiki declarations that can
help break the parity barrier for binary Goldbach, and reject anything that only
looks like a reduction.  The conclusions below distinguish carefully between

* a `proved theorem` / `proved lemma` (kernel-checked in Lean), and
* a `solved def` / `open def` (a proposition that typechecks; **not** a proof).

This distinction is essential: the wiki marks many reduction hypotheses as
`def`, and the word "solved" in the declaration list only means that the
definition elaborated, not that the proposition was proved.

---

## 1. Goldbach reductions on LTS

### 1.1 The `R1.H2.R1` "frontier" is not a genuine reduction

The wiki frontier currently advertises one open leaf for Goldbach,

```
GoldbachConjecture.goldbach.R1.H2.R1.H2
```

in `reductions/GoldbachConjecture.goldbach.R1.H2.R1.lean`.  The file defines

```lean
def H1 : Prop :=
  (squarefree-pair statement) → (Goldbach for n > 10000)

def H2 : Prop :=
  (squarefree-pair statement)

theorem main : H1 → H2 → GoldbachConjecture.goldbach.R1.H2 :=
  fun h1 h2 => h1 h2
```

The implication `H1` is *the hard direction*: it says that a squarefree pair
statement implies Goldbach.  It is not proved, and it is essentially as strong
as the original problem.  The frontier counts `H1` as `solved def` only because
it is a definition.  Consequently, proving `H2` alone does **not** prove
Goldbach; the advertised "one open leaf" is an artifact of the status labels.
We should not spend time on `H2` as if it were a genuine remaining target.

The same pattern appears in
`reductions/GoldbachConjecture.goldbach.R2.H2.R1.H1.R1.lean`: its `H1` is the
implication from the parity inequality to the Möbius sum, and its `H2` is the
parity inequality.  The `main` is again `fun h1 h2 => h1 h2`.  Such a file is a
logical decomposition, not a reduction of the hard mathematics.

### 1.2 The `R2` chain is a genuine reduction

The useful Goldbach reduction is the `R2` chain.  Its top-level theorem

```
OMA.R_GoldbachConjecture_goldbach_R2.main :
  H1 → H2 → H3 → type_of% @GoldbachConjecture.goldbach
```

is a `proved theorem` (declaration 959600), with a long proof in
`reductions/GoldbachConjecture.goldbach.R2.lean`.  The hypotheses are:

* `H1` (959591): the finite range `2 < n ≤ 50000` is Goldbach (kernel check).
* `H2` (959592): for every even `n > 50000`,
  ```
  (4/5) n < - ∑_{d ≤ D(n), (d,n)=1} μ(d) log d
                 ∑_{x ≤ n-2, x prime, (x,n)=1, d | (n-x)} log x,
  ```
  where `D(n) = sqrt(n / sqrt(sqrt n))`.
* `H3` (959593): a second Möbius-weighted prime-sum inequality.

The chain then reduces `H2` further:

```
R2.H2.R1.main          : H1 → H2 → R2.H2
R2.H2.R1.H1.R1.main    : H1 → H2 → R2.H2.R1.H1
R2.H2.R1.H1.R1.H2.R3.main :
  H1 → H2 → H3 → H4 → R2.H2.R1.H1.R1.H2
```

All of these `main` theorems are kernel-checked.  The final four hypotheses of
the last file are the real remaining targets:

* `H1` (959497, Ramaré's ordinary-sum bound):
  ```
  |∑_{d ≤ y} μ(d)/d| · log y ≤
    if 96955 ≤ y then 1/69
    else if 24270 ≤ y then 1/40
    else if 3470 ≤ y then 1/25
    else 1/12,          for y ≥ 687.
  ```
* `H2` (959498, Ramaré's logarithmically smoothed bound):
  ```
  |∑_{d ≤ y} (μ(d)/d) log(y/d) - 1| · log y ≤
    if 3155 ≤ y then 1/389
    else if 16 ≤ y then 203/10000
    else 213/1000,      for y ≥ 1.
  ```
* `H3` (959499): the **parity certificate**, an integer-only inequality over
  squarefree `d ≤ D(n)` split by the parity of `cardFactors d` (see below).
* `H4` (959500): three finite Euler-product bounds for the local factors
  `(1 - 1/((p-1)p^i))`.

`H1` and `H2` are explicit published estimates of Ramaré (2015); `H4` is a
finite Euler-product computation.  The genuinely new and difficult statement is
`H3`, the parity certificate.

### 1.3 The parity certificate `H3`

Let

```
D(m) = sqrt( (2m) / sqrt(sqrt(2m)) ),
row(X,j) = { 2 ≤ d ≤ X : gcd(d,2m)=1, d squarefree,
             cardFactors(d) ≡ j (mod 2) }.
```

`H3` says: for every `m` with `40000 < m`, `2m < 10^24`, `58 ≤ D(m) < 10^9`,

```
262144·10^10
  + ∑_{d ∈ row(D,0)} (6931471808·((d^262144).log2 + 1)/φ(d) + 1)
  < ∑_{d ∈ row(D,1)} 6931471803·(d^262144).log2/φ(d).
```

The constants are chosen so that `(d^262144).log2` is an integer approximation
to `262144·log_2 d`, and `6931471803 ≤ 10^10 log 2 ≤ 6931471808`.  The lemma
`finite_box` in the same file converts this integer inequality into the clean
real inequality

```
1 + ∑_{d ∈ row(D,0)} log d/φ(d) < ∑_{d ∈ row(D,1)} log d/φ(d).       (P)
```

Thus `H3` is a sharpened, integer-only form of the parity statement (P).

The clean statement (P) is the mathematical heart.  Write `μ(d) = (-1)^{Ω(d)}`
on squarefree `d`.  Then (P) is equivalent to

```
- ∑_{d ≤ D, (d,2m)=1} μ(d) log d/φ(d) > 1.                           (P')
```

The left-hand side is a weighted Möbius sum.  Its infinite version is an Euler
product: for `s > 0`,

```
F_m(s) = ∑_{d ≥ 1, (d,2m)=1} μ(d)/(φ(d) d^s)
       = ∏_{p ∤ 2m} (1 - 1/((p-1)p^s)).
```

`F_m(s)` has a simple zero at `s = 0`, and

```
F_m(s) ~ c(m) s,     c(m) = lim_{D→∞} - ∑_{d ≤ D, (d,2m)=1} μ(d) log d/φ(d).
```

Numerically (see `scripts/parity_minimizer.py`) the constant `c(m)` is smallest
when `2m` has the fewest prime divisors, i.e. for `m` a power of two:
`c ≈ 1.32`.  Removing more primes increases `c`.  The finite sum (P') oscillates
around `c(m)` and is minimized at relatively small `D`, where the excluded
primes remove positive contributions.

The wiki file contains a kernel check at the numerically worst point

```
m = 92537 = 37 · 41 · 61,     D = 96,
```

in `theorem at_scan_minimum` (lines 477–489).  At that point the clean margin is

```
∑_{odd} log d/φ(d) - ∑_{even} log d/φ(d) - 1 ≈ 0.103 > 0.
```

The file also contains block checks for `m ≤ 40000` (`initial_block`,
`block_26001`, `block_30001`, `block_35001`) and the analytic transfer
`transfer_large` for `D ≥ 10^9`.  The only gap is a proof that the parity sum is
minimized at `m = 92537` (or, more generally, that (P') holds for every
`40000 < m` with `D(m) < 10^9`).  This is a concrete, finite-looking
computer-assisted target, not a vague analytic conjecture.

The same inequality is the subject of the companion repository
`AB6162/parity-constant`.  Its note proves at paper level (using the PNT) the
exact limit

```
lim_{D→∞} S(n,D)
  = - (n/φ(n)) · ∏_{p∤n} (1 - 1/(p-1)^2) ≤ -2C_2 = -1.3203236...
```

for even `n`, and the exact decomposition `S(n,D) = B(D) + R(n,D)`.  It reduces
`H3` to the correction-domination inequality `R(n,D(n)) ≤ R_max(D(n))`, the
one-variable envelope `B(D)+R_max(D)<-1`, and the uniform odd-sum bound
`B(x) ≤ -1.254`.  The numerical scan covers `n ≤ 3·10^8` with worst case
`n = 185074 = 2·92537`.  The audited, prioritized plan is
`docs/GOLDBACH_ATTACK_PLAN.md` (v2); its primary analytic target is
`B(x) ≤ -1.254`, not a generic global minimization.

**Referee corrections (2026-12-09).**  The exact limit and the decomposition
are correct, but the Goldbach half of the parity-constant note contains
false/overstrong claims: (5.9) for all `D≥59` is false (`n=510510`, `D=59`,
`R=0.5034... > R_max=0.3772...`); (5.5) is false for general `n`; the claim
“every subset `|E|≥2` has `e>D`” is false (`n=210012`, `D=100`, `E={3,11}`,
term `0.1748...`); the signed-tail bound and the scan range are wrong; and the
middle-prime lemma has gaps (`p≤√D`, `A≤1/12`, small–middle cross terms).
Therefore the note does **not** prove `H3`; the restricted conjecture for
`D=D(n)` remains numerical/open.  See `docs/PARITY_CONSTANT_ERRATA.md`.

### 1.4 What the `R2` reduction does and does not give

The `R2` chain is a genuine reduction of Goldbach to `H1`, `H2`, `H3`, `H4`.
It does **not** prove Goldbach, and `H3` is not a consequence of the other three
in the wiki.  The numerical evidence strongly supports `H3`, but the wiki has no
global minimality proof.  Any claim that Goldbach is reduced to "just a finite
check" must include that global minimality proof; without it, `H3` remains an
open parity statement.

**Correction of a false alarm (2026-12-09).**  An earlier draft claimed that
`H4` is false because for `m=1` one gets `E(w)=∏_{p≤D,p odd}(1-1/(p-1)^2)=C_2
= 0.66016... < 1.31`.  That computation omitted the prime `p=2`.  In `H4`, for
`m=1`, `2 ∣ 2m`, so `w(2,i)=1/2^i` and the local sum is
`1+1/2+1/4+...=2`.  The correct product is

```
E(w) = 2 · ∏_{p≤D, p odd}(1 - 1/(p-1)^2) = 2C_2 = 1.3203236... > 1.31,
```

with margin `0.0103`.  The second and third clauses also hold for `m=1`
(`E(|w|)/E(w) ≈ 2.1407 ≤ 2.17`; `E(|w|√p^i)/E(w) ≈ 7.10`, well below the
third constant for `D≥10^6`).  Therefore `H4` is **not** false; the earlier
"vacuous R2" claim was a false alarm and is retracted.  `H4` remains an open
analytic hypothesis (not proved in the wiki), but it is numerically consistent
and the `R2` main is conditional on it, not vacuous.  The factor-2 repair
proposed in the false-alarm note is unnecessary.

### 1.5 The R3 singular-series step (2026-12-09)

The step

```
GoldbachConjecture.goldbach.R3.H1.R2.H2
```

was proved on 2026-12-09 (PR #200841, file
`proofs/GoldbachConjecture.goldbach.R3.H1.R2.H2.lean`).  Its statement is

```lean
def H2 : Prop :=
  ∀ n : ℕ, 0 < n → Even n → (1.32 : ℝ) ≤ S n
```

where, in the parent module `R3.H1.R2`,

```
S n = 1.3203236316 *
  ∏ p ∈ (range (n+1)).filter (p.Prime ∧ 2 < p ∧ p ∣ n),
    ((p : ℝ) - 1) / ((p : ℝ) - 2).
```

The proof is 12 lines: every factor `(p-1)/(p-2)` is `> 1`, the empty product
is `1`, hence `S n ≥ 1.3203236316 > 1.32`; `nlinarith` closes.  There is no
`sorry` and the declaration is kernel-checked.  **The proof is correct.**  We
also reproduced it independently in `OneTurn/SingularSeries.lean`
(`OneTurn.SingularSeries.singular_series_ge`), which compiles with axioms
`[propext, Classical.choice, Quot.sound]`.

What it does and does not help:

* It is a necessary piece of the **R3/Hardy–Littlewood route**: the parent
  reduction proves `R3.H1` (`T(n) > 3n/10` for even `n > 50000`) from a
  quantitative Hardy–Littlewood asymptotic `H1`, the singular-series lower
  bound `H2`, and a finite check `H3`.
* It does **not** help the current `R2` bottlenecks: the Möbius-totient
  `A(x;2) ≤ 1/12`, the middle-prime lemma, the correction-domination gap, or
  the Mertens rate.  Those involve `S(n,D)`, not the Hardy–Littlewood singular
  series.
* The R3 route still needs its `H1` (quantitative Hardy–Littlewood with
  `|T(n) - n S(n)| ≤ n/100` for `n > 10^8`, conditional on GRH plus the
  Ratios Conjecture `RC_D` in the parent note) and its `H3` finite check
  (`T(n) > 3n/10` for `50000 < n ≤ 10^8`).  The proved `H2` is the easy
  piece; it does not close R3.

Verdict: correct and useful as a **Track D** ingredient, but not a tool for
the current `H3`/parity-constant gap.

---

## 2. The Liouville–Goldbach theorem

### 2.1 The theorem

`LiouvilleGoldbach.liouville_goldbach` (declaration 814295, file
`proofs/oeis-a400541.lean`, lines 1040–1043) is a `proved theorem`:

```lean
theorem liouville_goldbach (N : ℕ) (hEven : Even N) (hN : 2 < N) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ a + b = N ∧
      ArithmeticFunction.liouville a = -1 ∧
      ArithmeticFunction.liouville b = -1
```

This is a genuine parity-breaking theorem: it produces, for every even `N > 2`,
a decomposition into two integers each having an odd number of prime factors
(with multiplicity).  It is *not* Goldbach: the summands are not required to be
prime.

### 2.2 The mechanism

The proof (declarations 814292–814295) is a rigidity argument on `ZMod p`:

1. Suppose there is no positive Liouville pair at `2p` (both values `+1`).
2. Define an odd completion `F` of the Liouville sign on the interval
   `(0, p/2)`.
3. The absence of a positive pair forces `F(2n) = -F(n)` and `F(3n) = -F(n)`,
   because `λ(2n) = -λ(n)` and `λ(3n) = -λ(n)`.
4. `half_interval_extension_via_invariance` extends the local multiplicativity
   from the half-interval to all of `ZMod p`.
5. `no_multiplicative_agreement_of_odd` (and
   `no_square_character_agreement_of_odd`) contradict the existence of a prime
   quadratic residue below `p/2`.

The key inputs are that `λ` is **completely multiplicative**, takes values in
`{±1}`, and satisfies the exact relations `λ(2n) = -λ(n)`, `λ(3n) = -λ(n)`.

### 2.3 Why it does not transfer to primes

A prime indicator `1_ℙ` is not multiplicative, and there is no relation between
`1_ℙ(2n)` and `1_ℙ(n)`; `2n` is never prime for `n > 0`.  The von Mangoldt
function `Λ` is not multiplicative either (it is additive on coprime arguments,
and zero at `1`).  The Möbius function `μ` is multiplicative, but `μ(2n)` is not
`-μ(n)` for even `n` (it is zero), and the interval-sign argument requires
nonzero signs.  Therefore the Liouville–Goldbach rigidity mechanism does not
apply to `1_ℙ`, `Λ`, or `μ` without a new idea.

This is a negative transfer result, but it is informative: the parity barrier is
specific to the prime indicator, not to all multiplicative functions.  The
theorem is a template for parity-breaking statements about `λ` and `μ` on
squarefree integers; the `R2` parity certificate is exactly such a statement for
`μ`.  Whether the Liouville–Goldbach rigidity can be adapted to the weighted
sum `(P')` is an open question; no such adaptation is proved in the wiki.

### 2.4 Related proved statements

* `LiouvilleGoldbach.positive_prime_pairs` (814294) is the positive-pair input;
  despite its name, it is a theorem about Liouville signs, not about primes.
* `A294.large_pair` (714700, file `proofs/oeis-a294472.lean`) proves that every
  `n ≥ 15625` is a sum of two coprime squarefree positive integers.  This is a
  genuine squarefree-pair theorem, but it carries no parity information and does
  not imply Goldbach.
* `CyclotomicLiouville.sum_moebius_squarePairs` and the `sign_mul`/`sign_sq`
  lemmas are identities for Liouville signs, not a route to primes.

---

## 3. The Bombieri–Vinogradov reduction

The wiki contains a second, independent reduction of the Bombieri–Vinogradov
theorem (the `θ < 1/2` case of Elliott–Halberstam).  The problem statement is

```lean
theorem elliott_halberstam.variants.bombieri_vinogradov
    (θ : ℝ) (hθ : θ < 1/2) (A : ℝ) (hA : 0 < A) :
    ∃ C > 0, ∀ x : ℕ, 2 < x →
      ∑ q ∈ Finset.Icc 1 ⌊x^θ⌋₊, E x q ≤ C x / (log x)^A.
```

The chain

```
R1.main              : H1 → H2 → BV
R1.H1.R1.main        : H1 → H2 → R1.H1
R1.H1.R1.H2.R1.main  : H1 → H2 → R1.H1.R1.H2
```

is kernel-checked.  The final two hypotheses in
`reductions/ElliottHalberstamConjecture...R1.H1.R1.H2.R1.lean` are:

* `H1` (declaration 842939): a pointwise GRH-strength bound
  ```
  ∀ A B > 0, ∃ C > 0, ∀ᶠ x, ∀ d ≤ (log x)^B,
    ∀ primitive nonprincipal χ mod d, ∀ y ≤ x,
      ‖∑_{n≤y} Λ(n)χ(n)‖ ≤ C x/(log x)^A.
  ```
  This is a consequence of GRH for Dirichlet `L`-functions, which is now
  verified in Lean (Alpöge 2026).
* `H2` (declaration 842940): the second-moment bound
  ```
  ∃ C > 0, ∀ x k ≥ 2,
    ∑_{d≤k} d · P(x,d)
      ≤ C (log(xk))^3 (x + x^{5/6} k + x^{1/2} k^2),
  ```
  where `P(x,d)` is the average over primitive nonprincipal characters mod `d`
  of the supremum of the partial sums of `Λχ`.

`H2` is a large-sieve / Vaughan-identity second moment.  It is the kind of
character-average input that the Li–Liu Hypothesis `S` needs, but it is not the
same average: `H2` averages over conductors `d ≤ k`, while Li–Liu uses a fixed
large conductor `N` and the odd characters mod `N`.  There is no proved
implication from `H2` to `S` in the wiki.  Nevertheless, `H2` is a concrete
second-moment target, and the pointwise `H1` is already available from the
verified GRH.  This is the most promising *analytic* lead from the wiki.

The wiki also contains many proved lemmas in the `BombieriVinogradov` namespace
(declarations 21016–21064), including the character orthogonality, the
imprimitive-to-primitive reduction, Vaughan-type decompositions, and the
large-sieve bookkeeping.  These are the ingredients for a future proof of `H2`.

---

## 4. Negative checks

* `TwinPrimeSieveEngine.gpy_k2_parity_barrier` (declaration 526182, file
  `proofs/oeis-a006512.R1.H1.lean`) is a `proved theorem`: for every log-power
  parameter `l` and every level `r < 1/2`, the GPY `k=2` sieve ratio is `< 2/3`,
  and for `r < 1/4` it is `< 1/3`.  In particular, the standard `k=2` GPY sieve
  cannot break the parity barrier at any level `θ < 1/2`.  This is a negative
  result, but it is useful: it rules out the naive sieve route and confirms that
  the `R2` parity certificate is not a standard sieve statement.
* `ElliottHalberstamConjecture.elliott_halberstam.variants.friedlander_granville`
  (declaration 1230900) is a `proved theorem`: Elliott–Halberstam fails at the
  endpoint `θ = 1`.  This is another negative check; it does not affect the
  `θ < 1/2` Bombieri–Vinogradov range.
* `Erdos441.erdos_441.variants.chen` (declaration 169254) is **not** Chen's
  prime theorem; it is Chen's theorem on the asymptotic size of admissible sets
  (Erdős Problem 441).  It is irrelevant to Goldbach.

---

## 5. Assessment

The wiki does contain useful proved mathematics, but no proved theorem that
directly breaks the parity barrier for binary Goldbach.  The concrete findings
are:

1. **The `R2` Goldbach reduction is genuine.**  It reduces Goldbach to Ramaré's
   two explicit Mertens estimates, a finite Euler-product computation, and the
   parity certificate `H3`.  `H3` is the only genuinely new parity statement.
2. **The `R1.H2.R1` frontier is a status artifact.**  Its `H1` is the hard
   implication, not a proved reduction.  Do not treat its `H2` as the remaining
   Goldbach target.
3. **Liouville–Goldbach is a real parity-breaking theorem, but it does not
   transfer to primes.**  The rigidity proof uses complete multiplicativity and
   the exact relations `λ(2n) = -λ(n)`, `λ(3n) = -λ(n)`, which the prime
   indicator does not satisfy.
4. **The Bombieri–Vinogradov reduction is a real second-moment lead.**  Its
   pointwise input is a consequence of the verified GRH; its remaining `H2` is a
   large-sieve second moment.  It is not directly the Li–Liu `S`, but it is the
   right kind of input and deserves a separate attempt.
5. **The GPY parity barrier is a proved negative result.**  It rules out the
   standard `k=2` sieve route, not the `R2` parity certificate.

The next concrete targets, in order of directness to Goldbach, are:

* **A. Prove the `R2` parity certificate `H3`.**  The numerical minimum is at
  `m = 92537`, `D = 96`, with margin `≈ 0.103`.  A rigorous proof needs either
  (i) a certified global minimization over `m` (branch-and-bound over the
  excluded prime sets, plus the block checks), or (ii) an RH-strength tail bound
  for the weighted Möbius sum that covers `D ≥ D0` with a small `D0`, plus a
  finite check for `D < D0`.
* **B. Prove the Bombieri–Vinogradov second moment `H2`.**  The pointwise `H1`
  is available from the verified GRH; the remaining estimate is a large-sieve /
  Vaughan second moment.  A proof would give an unconditional (from GRH)
  Bombieri–Vinogradov theorem in Lean and a second-moment tool for the Li–Liu
  program.
* **C. Test whether the Bombieri–Vinogradov `H2` can be adapted to the Li–Liu
  odd-character moment.**  The conductor average in `H2` is not the fixed-`N`
  average in `S`; this requires a new comparison, not a citation.
* **D. Continue the BSH theta-lift program** if A–C stall.  The high-rank
  obstruction recorded in `PARITY_BREAKING.md` §3.12 remains in force.

No step above is currently proved.  The honest status of Goldbach is unchanged:
open.

---

## 6. References

Wiki declarations (all accessed 2026-12-09):

* `LiouvilleGoldbach.liouville_goldbach` — id 814295,
  <https://wiki.lefttosolve.com/api/decl/814295>
* `LiouvilleGoldbach.positive_prime_pairs` — id 814294,
  <https://wiki.lefttosolve.com/api/decl/814294>
* `LiouvilleGoldbach.liouville_intervalSigns` — id 814293
* `LiouvilleGoldbach.half_interval_extension_via_invariance` — id 814292
* `LiouvilleGoldbach.Final.no_multiplicative_agreement_of_odd` — id 814241
* `LiouvilleGoldbach.Final.no_square_character_agreement_of_odd` — id 814240
* `A294.large_pair` — id 714700
* `TwinPrimeSieveEngine.gpy_k2_parity_barrier` — id 526182
* `ElliottHalberstamConjecture.elliott_halberstam.variants.friedlander_granville`
  — id 1230900
* `OMA.R_GoldbachConjecture_goldbach_R2.main` — id 959600
* `OMA.R_GoldbachConjecture_goldbach_R2_H2_R1_H1_R1_H2_R3.main` — id 959520
* `OMA.R_ElliottHalberstamConjecture_elliott_halberstam_variants_bombieri_vinogradov_R1_H1_R1_H2_R1.main`
  — id 842942

Source files (LTS commit `5c7296f`):

* `reductions/GoldbachConjecture.goldbach.R1.H2.R1.lean`
* `reductions/GoldbachConjecture.goldbach.R2.lean`
* `reductions/GoldbachConjecture.goldbach.R2.H2.R1.H1.R1.H2.R3.lean`
* `reductions/ElliottHalberstamConjecture.elliott_halberstam.variants.bombieri_vinogradov.R1.H1.R1.H2.R1.lean`
* `proofs/oeis-a400541.lean`
* `proofs/oeis-a006512.R1.H1.lean`
* `proofs/oeis-a294472.lean`

The numerical script `scripts/parity_minimizer.py` reproduces the parity-sum
values and the minimizer quoted above.  It is evidence, not a proof.
