# Research program (status: partial)

> This document describes a research program. Only the items explicitly marked
> **Lean-verified** in `README.md` are formally proved. Everything else is a paper-level
> argument, numerical evidence, or an open conjecture, and is labelled as such.

# ONE-TURN PROGRAM (new mathematics, 2026-12-06)
# Convexity of the central even derivatives of completed quadratic L-functions
# Target: HasOneTurn (Sheth--Voo Conjecture 1.5) => (Li--Liu) Goldbach.

## 0. Reduction to convexity
Let chi be a primitive even quadratic character mod N with rootNumber 1, W(t)=sum_{n>=1}chi(n)e^{-pi t n^2/N},
W(1/t)=sqrt(t)W(t), phi(u)=2e^{u/2}W(e^{2u}) (even), M_k = int_0^inf u^{2k}phi(u)du = (1/2)Lambda^{(2k)}(1/2)
where Lambda(s)=(N/pi)^{s/2}Gamma(s/2)L(s,chi) is the completed L-function.
If M_{m+2}-2M_{m+1}+M_m >= 0 for all m (convexity), then the sequence has at most one turn; eventual
increase is unconditional. So convexity suffices for HasOneTurn.

## 1. The algebraic target (star)
Under RH (now a theorem, Alpoge 2026) all zeros are 1/2+i gamma, gamma real. Hadamard gives
  Lambda(1/2+it) = Lambda(1/2) prod_{gamma>0}(1-t^2/gamma^2),
hence with x_k=1/gamma_k^2 and e_k=e_k(x):
  M_k = ((2k)!/2) Lambda(1/2) e_k.
Then convexity is EXACTLY, for all m>=0,
  (2m+4)(2m+3)(2m+2)(2m+1) e_{m+2} - 2(2m+2)(2m+1) e_{m+1} + e_m >= 0.     (star)
Notice the FOUR factorial factors. Equivalent operator form: with P(t)=prod_k(1+x_k t^2),
  (star)_m = [t^{2m}] (D^2-1)^2 P(t),  D=d/dt,
so (star) <=> (D^2-1)^2 P has nonnegative coefficients.

## 2. Theorem H (proved): exact harmonic zeros
If gamma_k = c k (c>0), then (star) holds for every m, with a uniform margin.
Proof: prod_{k>=1}(1+t^2/(c^2k^2)) = sinh(pi t/c)/(pi t/c) = sum (pi t/c)^{2m}/(2m+1)!,
so e_m=(pi/c)^{2m}/(2m+1)!, and using (2m+3)!=(2m+1)!(2m+2)(2m+3),
(2m+5)!=(2m+1)!(2m+2)(2m+3)(2m+4)(2m+5), one gets
  (star)_m = e_m * [ (2m+1)( y^2/(2m+5) - 2y/(2m+3) ) + 1 ],   y=(pi/c)^2.
The bracket times (2m+5)(2m+3)>0 is (2m+1)(2m+3)y^2-2(2m+1)(2m+5)y+(2m+5)(2m+3), with
discriminant -16(2m+1)(2m+5)<0 and positive leading coefficient. Hence (star)_m>0. QED

## 3. Theorem A0 (proved): affine zeros, m=0
If gamma_k = c k + b (c>0, b>=0), then 24e_2-4e_1+1>0 (=(star)_0).
Proof: A=1+b/c; e_1=psi'(A)/c^2, e_2=(psi'(A)^2-psi'''(A)/6)/(2c^4);
24e_2-4e_1+1 = 12(psi'^2-psi'''/6)u^2-4psi'u+1, u=1/c^2; leading coeff 12psi'^2-2psi'''>0 and
discriminant 8(psi'''-4psi'^2)<=0 because psi'''=6 sum(A+n)^{-4} <= 6psi'/A^2 and
psi' >= A^{-2}+1/(A+1) >= 3/(2A^2) for A>=1. QED

## 4. m=1 affine (reduced to a monotone ratio)
(star)_1 = u[60u^2(p1^3-3p1p2+2p3)-12u(p1^2-p2)+p1], p_j=psi^{(2j-1)}(A)/(2j-1)!.
Discriminant<=0 <=> 2e_2^2 <= 5e_1e_3 <=> R(A):=e_2^2/(e_1e_3) <= 5/2.
Exact value R(1)=21/10 (e_1=pi^2/6, e_2=pi^4/120, e_3=pi^6/5040). Numerically R(A) decreases
monotonically to 3/2 as A->inf. So the m=1 affine case follows from monotonicity of R.

## 5. Mixed vertex (first zero dense, tail harmonic)
x_1=a in [0,1], x_k=1/(ck)^2 (k>=2), c<=2:
P(t)=(1+at^2)/(1+t^2/c^2)*sinh(pi t/c)/(pi t/c); with y=pi/c, gamma=1/c^2, s_m=y^{2m}/(2m+1)!,
b_m=s_m-gamma b_{m-1} (b_0=1), we have e_m=b_m+a b_{m-1}; hence (star)_m=F_m+aG_m is LINEAR in a.
Suffices: F_m>=0 and F_m+G_m>=0 for y^2>=pi^2/4. Verified with exact polynomials for m=0..12;
shifted coefficients in w=y^2-pi^2/4 are all positive for m>=1 (F_0 has one negative coefficient but
is still positive on the interval).

## 6. Structural facts
- Concave sequences (gamma_k/k non-increasing) satisfy (star) numerically: k/(1+a log k),
  k/log(k+b), k^p (p<1), ck+d(1-e^{-k/tau}) (this last one models L-zeros: they sit above the
  asymptotic line and approach it). These are the natural shapes for L-zeros.
- Concavity alone is NOT sufficient: dangerous configurations with gamma_1 << gamma_2 fail, e.g.
  gamma_1=0.1, rest 2k gives -12.5; gamma_1=1, rest 100+k gives -2.8. So the correct hypothesis
  must control the first zeros, consistent with the m=0 analysis (first zero is dangerous).
- Log-convexity (H_k=M_kM_{k+2}-M_{k+1}^2 >=0) is NOT universal: H_0<0 for D=293,1397,1493,1877,
  1997 and H_0,H_1<0 for D=5003. So the "ratios increasing" route is dead. Convexity (star) survives.
- No counterexample to one-turn: D=5003 high-precision moments are M_0=3.810, M_1=56.107,
  M_2=780.663, M_3=10690.32, M_4=149838 (all differences positive).

## 7. Remaining targets
(T1) Prove (star) for the actual zero sets: via concavity + first-zero control (mixed vertex +
     induction on initial-segment perturbations), or via a direct analytic argument.
(T2) Prove the required zero structure for L(s,chi) (Riemann-von Mangoldt explicit: density
     pi/log N, increasing with height, control of gamma_1, gamma_2).
(H3) Odd characters: same architecture with weight t^{-1/4} and n chi(n).
(Assembly) (star) => convexity => HasOneTurn => (Li--Liu, published 2026) Goldbach.
(Formalization) The LTS checker pins Mathlib 0df444a3 (2026-08-21), before the RH proof; a Lean
submission would need the platform to update Mathlib or an RH-free proof of (star).

## 8. Weaker target (2026-12-06): monotonicity for large conductor

Sheth--Voo (arXiv:2611.12152) state in their numerical section: they verified the conjecture for
the first ten derivatives for all quadratic characters of conductor up to 10,000, and "did not
find any example [of a turning point] once the conductor exceeds 97". Since eventual increase is
unconditional, this means that for conductor > 97 the moment sequence is expected to be
monotonically increasing, i.e.

  (M)  M_{k+1} >= M_k for all k >= 0, equivalently  (2k+2)(2k+1) e_{k+1} >= e_k,

with e_k the elementary symmetric functions of 1/gamma_k^2. This is strictly weaker than the
convexity inequality (star) and it suffices for the one-turn property (a monotone sequence has no
turn). The remaining small conductors (N <= 97) form a finite set in which at most one turn is
expected; this is a finite check.

Evidence collected here: for all fundamental discriminants D <= 100 the sign pattern of
M_{k+1}-M_k (k=0..4) has the form (-...-)(+...+), i.e. at most one turn; for D >= 53 the pattern is
+++++ (already increasing from k=0); for the tested D > 97 (152, 197, 293, 397, 1397, 1493, 1877,
1997, 2029, 2503, 3001, 4001, 5003) the sequence increases (in the cases where all differences were
computed) and no +->- transition was observed.

In the harmonic model gamma_k = c k, (M) reads (pi/c)^2 (2k+1)/(2k+3) >= 1, which holds for all k
as soon as c < pi/sqrt(3) ~ 1.81; for L-zeros c = pi/log N, so c <= 0.69 for N > 97. This is the
regime in which the harmonic comparison is favourable.

Status: OPEN. This is now the primary mathematical target of the program, because (M) is a
first-order (monotonicity) statement rather than a second-order convexity statement, and because
the finite range is genuinely finite.

### Refined structural hypothesis (2026-12-06)

The model experiments indicate that (M) is a statement about *concave and dense* zero sets:

* concave shapes (gamma_k/k non-increasing): k^p (p<1), k/(1+a log k), c(k + a k/(k+a)), and
  ck + d(1-e^{-k/tau}) with moderate d/tau, all satisfy (M);
* sparse/concentrated shapes (a single very large first zero, or a large offset d with small tau)
  fail (M) at k=0, but they have S = sum 1/gamma^2 small, whereas for N > 97,
  S ~ (log N)^2/24 and M_1/M_0 = 2S > 1.

So the refined hypothesis is: for N > 97, the zero set is concave (gamma_k/k non-increasing) and
dense (S >= 1/2). Proving (M) under this hypothesis, plus a finite check for the characters of
conductor at most 97, would give the one-turn property.

### Sharp thresholds and the refined conjecture M'' (2026-12-06)

In the affine family `gamma_k = k + A - 1`, the monotonicity inequality fails only at `k = 0`,
exactly when `2S < 1` with `S = psi'(A)`. The thresholds `S_k = psi'(A_k)` (smallest `S` above
which the inequality at index `k` holds) are

  k :    0      1       2       3       4       5
  S_k:  0.5000 0.1770  0.1075  0.0771  0.0601  0.0493

(decreasing roughly like `1/(4k)`). Hence `S >= 1/2` covers every `k` in this family.

Sweeps over concave shapes (`k^p`, `k/(1+a log k)`, `k + b sqrt(k)`, `k + d(1-e^{-k/tau})`, and
random sequences with non-increasing gaps), rescaled to `S` in `[0.5, 3]`, produced no failure of
the monotonicity inequality; every observed failure has `S < 0.5`. Slow variation alone is not
enough (a non-concave random sequence with `S = 1.08` fails at `k = 12`); the concavity of the zero
sequence is essential.

In the model shapes the minimum of `R_k = (2k+2)(2k+1) e_{k+1}/e_k` is attained at `k = 0`, where
`R_0 = 2S`, so `R_k >= 2S` for all `k`. For actual L-zeros with large `Q/S^2` this stronger bound
can fail (e.g. `Q/S^2 = 0.79` for D=293), but `R_k >= 1` still holds with a large margin.

**Conjecture M'' (primary target).** If the zero sequence is concave (`gamma_k/k` non-increasing)
and `S = sum 1/gamma_k^2 >= 1/2`, then `(M)` holds. For L-zeros with conductor `N > 97` one has
`c = pi/log N <= 0.69` and `S ~ (log N)^2/24 >> 1/2`, so the hypothesis is expected to hold.

## 9. First LTS submission (2026-12-06)

A verified reduction of the LTS step `arxiv-2611.12152.R1.H2` (the at-most-one-turn statement of
Sheth--Voo for even quadratic characters) was submitted: it splits the statement by conductor into

* `H1`: conductors `> 97` (the analytic range in which Sheth--Voo report no turning point), and
* `H2`: conductors `<= 97` (a finite range, where turning points do occur).

The implication `H1 -> H2 -> H2` is a case split and is fully proved; the local official check
accepted it with axioms `[propext, Classical.choice, Quot.sound]`. Submission:
<https://github.com/lefttosolve2/open-math-agents/pull/218309>. This is a reduction, not a proof of
the one-turn conjecture: the two hypotheses are the remaining open sub-goals.

## 10. Relation to Goldbach (honest scope, 2026-12-06)

* The LTS Goldbach problem has a single open leaf, `GoldbachConjecture.goldbach.R1.H2.R1.H2`,
  which is Goldbach verbatim (even `n > 10000`, mod-6 wheel, Eratosthenes sqrt-sieve). The
  one-turn program is a *different* LTS problem (`arxiv-2611.12152`); proving or reducing it does
  not close the Goldbach leaf and is not counted as a Goldbach proof on LTS.
* The mathematical route is conditional: Li--Liu (2026) prove that GRH for Dirichlet L-functions
  together with hypothesis S (or R) implies binary Goldbach for all sufficiently large even
  integers. GRH is now a theorem (Alpoge 2026); R has been refuted (2026); S is open.
  Sheth--Voo's one-turn conjecture is discussed in the LTS brief as an analytic input in this
  circle, and the (star)/(M) program is an attempt at it.
* Caveat: the precise implication "one-turn => S" is not verified here. Li--Liu's S is a spectral
  norm bound on odd-character log-derivative correlations, while Sheth--Voo's conjecture concerns
  central derivatives of completed quadratic L-functions (with an even and an odd branch). The
  route is therefore research-level and conditional, not a direct proof of Goldbach.
* The first LTS submission (PR 218309) is a reduction of the one-turn step, not a Goldbach proof;
  the Goldbach leaf remains untouched.

## 11. Correction: L-zeros are not concave at the start (2026-12-06)

Direct computation of the first zero ordinates shows that the ratio `gamma_k / k` is not
non-increasing at the start. For D = 293 (fundamental discriminant) the first ordinates are
0.527, 2.453, 3.836, 5.339, 6.467, so `gamma_k/k` = 0.527, 1.226, 1.279, 1.335, 1.293:
it rises and then falls. The first zero is much smaller than the linear trend (the "mixed
vertex" case). Hence the concavity hypothesis M'' must be applied to the **tail** (k >= 2), with
the first zero handled separately:

* split off the first zero: the moments are `e_m = b_m + a b_{m-1}` with `b` the tail and
  `a = 1/gamma_1^2`;
* the tail (with `A` close to 2 and `c = pi/log N <= 0.69` for N > 97) satisfies the affine
  monotonicity, and the `a`-term is dominated by the previous step, so the mixed vertex reduces to
  the affine tail;
* the remaining task is the affine-tail monotonicity for `A` in the relevant range
  (empirically `A <= 2.5` for `c <= 1`), which is a concrete polygamma inequality.

This correction does not change Theorem H or Theorem A0; it changes the hypothesis needed for (M).

## 12. The exact remaining core, and why continuous convexity is not enough (2026-12-07)

**Status of the LTS decomposition.**  The reduction `arxiv-2611.12152.R1` splits the conjecture
into `H1` (root number one), `H2` (even characters, theta not everywhere positive) and `H3`
(odd characters).  `H1` has been proved on Left to Solve (merged
`proofs/arxiv-2611.12152.R1.H1.lean`).  The only open nodes are `H2` and `H3`; our conductor-97
reduction of `H2` is PR 218309 (open).  Numerically, no turning point of the *max* type exists
for any tested character, including small conductors (small conductors do show *min*-type turns,
which `HasOneTurn` allows).

**The paper's mechanism.**  Sheth--Voo set
`f_chi(x) = 2 int_1^inf theta(t,chi) ((1/2) log t)^{2x} t^{-3/4} dt`, so `f_chi(m) =
Lambda^{(2m)}(1/2,chi)`.  If `theta >= 0` on `[1,inf)` then `f_chi''(x) = 8 int theta (log log
sqrt t)^2 ((1/2)log t)^{2x} t^{-3/4} dt >= 0`, hence `f_chi` is convex, eventually increasing, with
at most one turn.

**Evenness.**  Put `u = (log t)/2` and `phi(u) = 2 e^{u/2} theta(e^{2u})`.  The automorphy relation
`theta(t) = t^{-1/2} theta(1/t)` gives `phi(-u) = phi(u)`; the central derivatives are
`M_m = int_0^inf phi(u) u^{2m} du`.  This evenness is an exact structural constraint not used in
the paper's proof.  For odd characters the same computation with
`theta_odd(t) = t^{-3/2} theta_odd(1/t)` and `phi_odd(u) = theta_odd(e^{2u}) e^{3u/2}` also gives
`phi_odd(-u) = phi_odd(u)`, so both parities reduce to the same abstract inequality below.

**The exact missing statement.**  The *discrete* convexity of the moment sequence is

    (star)   M_{m+2} - 2 M_{m+1} + M_m = int_0^inf phi(u) (u^2-1)^2 u^{2m} du >= 0,   all m >= 0.

`phi` is even but not nonnegative, so `(star)` is not immediate.  We verified in Lean
(`OneTurn/Convexity.lean`) that discrete convexity together with eventual strict increase implies
`HasOneTurn`; therefore `(star)` for all characters would prove `H2` and `H3`.

**Continuous convexity fails.**  The continuous second derivative is
`f_chi''(x) = 4 int_0^inf phi(u) (log u)^2 u^{2x} du`.  It is *negative at small real `x`* for
8 even characters with `|D| <= 300` (`D = 53, 77, 152, 173, 188, 237, 248, 293`, minimum at
`x = 0.05`; for `D = 293` confirmed at 40 digits: `-0.4607...` at `x = 0.05`, `-0.1182...` at
`x = 0.1`, positive at `x = 0.2`) and for 14 odd characters (`D = -19, -40, -43, -52, -67, -88,
-123, -148, -163, -228, -232, -247, -267, -291`).  Hence the paper's continuous convexity argument
cannot be extended to all characters, in either parity; the *discrete* inequality `(star)`, which
the audit does not see failing, is the correct target.

**A sufficient condition.**  If `2 e_{m+1} <= (2m+4)(2m+3) e_{m+2}` (equivalently
`M_{m+2} >= 2 M_{m+1}` when `M_m = (2m)! e_m`), then
`A_m e_{m+2} - B_m e_{m+1} + e_m >= e_m >= 0`, with `A_m = (2m+4)(2m+3)(2m+2)(2m+1)` and
`B_m = 2(2m+2)(2m+1)`.  This implication is verified in Lean (`star_of_ratio`,
`star_of_moment_doubling`).  The doubling condition fails for 32 of the 185 audited characters,
all with `|D| <= 73` (starting 1, 5, 8, 12, 13, ...); proving it for large conductor is one
possible route to `(star)`.

**Audit (numerical, not a proof).**  `scripts/convexity_audit.py 300 8` checks all 185 fundamental
discriminants with `|D| <= 300` (91 even, 94 odd), moments `k = 0..8`:
no one-turn violation, no `(star)` violation; the smallest relative convexity margin is 9.3%
(`D = -4`).  An earlier run with `|D| <= 500` (307 characters) and the same moment range also found
no violation.

## 13. The dense-limit model and the correct tail comparison (2026-12-07, second session)

**Dense limit, verified in Lean.**  Besides the harmonic model `e_m = y^m/(2m+1)!`
(`star_harmonic`), the opposite extreme is the *dense limit* `e_m = S^m/m!`, which is the
elementary symmetric sequence of infinitely many infinitesimal coordinates with total mass `S`.
In `OneTurn/DenseLimit.lean` we prove

    star_continuum :  0 < S  ->  forall m,
      A_m (S^{m+2}/(m+2)!) - B_m (S^{m+1}/(m+1)!) + S^m/m!  >  0,

equivalently `S^m/m! * (4(2m+3)(2m+1) S^2 - 4(2m+1) S + 1) > 0`; the quadratic has negative
discriminant, with completing square
`4A(AS^2-BS+1) = (2AS-B)^2 + 32(2m+1)`, `A = 4(2m+3)(2m+1)`, `B = 4(2m+1)`.
This shows that `(star)` is stable in the dense (infinitesimal) limit; the tail of the actual
zero set is expected to be in this regime after the first few zeros are removed.

**Coordinate splitting identity (exact).**  If `y` is a sequence and `x = (a, y)`, then
`e_m(x) = e_m(y) + a e_{m-1}(y)` and therefore

    (star)_m(x) = (star)_m(y) + a * ( A_m e_{m+1}(y) - B_m e_m(y) + e_{m-1}(y) ).

So adding a coordinate preserves `(star)` whenever the tail satisfies `(star)` and the bracket
inequality `A_m e_{m+1} - B_m e_m + e_{m-1} >= 0`.  The bracket inequality is implied by the
ratio bound `A_m e_{m+1} >= B_m e_m`.

**The mixed vertex needs a dense tail.**  The model with first coordinate `a` and harmonic tail
`x_k = 1/(c^2 k^2)`, `k >= 2`, has (for `m = 0`)

    (star)_0 = a (24 T - 4) + (24 E_2 - 4 T + 1),    T = (pi^2/6 - 1)/c^2,

so the slope in `a` is nonnegative exactly when `c^2 <= 24 (pi^2/6 - 1)`, i.e.
`c <= 1.9667...`.  For `c = 2` the slope is negative and `(star)_0` fails for `a >= 5`
(checked numerically); for `c = 1.5` it holds for all tested `a <= 8`.  This corrects the earlier
mixed-vertex test, which only covered `a in [0,1]`: actual first zeros can give `a = 1/gamma_1^2`
as large as ~8.5 (e.g. `D = 1877`), so the comparison model must use the true (much denser) tail,
not a `c = 2` harmonic tail.  For actual zero sets the effective tail spacing is
`c = pi/log N <= 0.69` for `N > 97`, well inside the safe range.

**Affine model.**  For `gamma_k = c(k + A - 1)` the generating function is
`Gamma(A)^2/(Gamma(A+iz/c) Gamma(A-iz/c))` and `(star)` was verified numerically for
`A in {1, 1.25, 1.5, 2, 3, 5, 8, 12, 20, 50}`, `c in {0.3, 0.5, 0.8, 1, 1.5, 2, 3, 5}` and
`m <= 11` (all positive; margins decrease as `A` grows).  Note this is `(star)`, not the stronger
monotonicity target `(M)`; the latter does fail for large `A`.

**Negative result on the PF/Jensen route.**  The polynomial `h = (D^2+1)^2 F`, whose Taylor
coefficients are `(-1)^m (star)_m`, is *not* real-rooted even for the harmonic model (numerical
root test on the truncated series); so `(star)` is strictly weaker than the Pólya-frequency /
Jensen hyperbolicity of `h`.  The route through real-rootedness of `h` is therefore closed.

**Profile sensitivity (60-digit checks).**  The algebraic statement "`(star)` holds for every
positive sequence with `max x_k <= 1/4` and `sum x_k >= 1/6`" is *false*.  For the normalized
power profile `x_k ∝ (k+1)^{-p}`:
`p = 2.0, 2.1` pass at `T = 0.2, 0.3, 0.5`; `p = 2.2, T = 0.3` fails for `m = 5..8`;
`p = 3, T = 0.5` fails for `m = 0,1` (mpmath, 60 digits).  The actual L-profile
`x_k ≈ (log(Dk/2pi))^2/(pi^2 k^2)` has `p ≈ 2` with a slowly varying numerator, in the safe class,
but the smooth density model does not reproduce the low-lying zeros: for `D = 293` the model gives
`S = 3.39`, `M_1 = 6.78`, while the actual values are `S = 4.06`, `M_1 = 21.4` (the first zero
0.527 is much smaller than the model's 0.818).  Hence a proof must combine (i) the exact treatment
of the first few zeros via the splitting identity, and (ii) a density/profile estimate for the
tail.  This is the precise remaining analytic content.

**Equivalence of the two formulations.**  Under RH the moments are `M_m = (2m)! e_m` (up to the
positive constant `Lambda(1/2)`), so `(star)` is exactly `M_{m+2} - 2 M_{m+1} + M_m >= 0`; this is
the discrete convexity verified numerically for every fundamental discriminant with `|D| <= 500`
and `m <= 8` (`scripts/convexity_audit.py`).

## 14. The F-family certificate and where the proof must use the zero profile (2026-12-07)

**Definition.**  For a positive sequence `x` with elementary symmetric functions `e_s`, define
for `0 <= s <= m`

    F_{s,m} = A_m e_{s+1} - B_m e_s + e_{s-1},    e_{-1} = 0.

Then `F_{m,m}` is exactly the `(star)` expression.  `F` is multi-affine in the coordinates:
`d/dx_j F_{s,m}` is `F_{s-1,m}` evaluated on the sequence with `x_j` removed.

**Numerical fact (both parities).**  For the actual moment sequences (computed from the theta
integrals with mpmath), `F_{s,m} >= 0` for all `0 <= s <= m <= 14` and all tested discriminants
(`53, 197, 293, -4, -163, ...`).  The worst relative margin is 21.7 at `D = -4`; for even
`D >= 53` it is 230--300.  The full sequence therefore satisfies a much stronger, coordinate-
monotone family than `(star)` alone.  The audit is reproducible with the moment part of
`scripts/convexity_audit.py`; the affine part is `scripts/family_audit.py`.

**Where the uniform box argument fails.**  On the affine lower box
`x_k >= 1/(c^2 (k+A-1)^2)` the family propagates from the lower corner if the boxes with a
removed coordinate also satisfy it.  This fails once the box is sparse: `A = 10, c = 2` gives
`F_{1,3} < 0` (`F = -0.2636`), and `A = 15, c = 1.2` gives `F_{0,1} < 0`.  The reason is simple:
the lower-corner mass is `psi'(A)/c^2`, which drops below the threshold `B_m/A_m ~ 1/(2m)` for
large `A`.  The actual zero tail has a much larger mass than this affine minorant (e.g. for
`D = 293` the tail after the first zero still has mass 0.45 against the affine corner value
`~0.33` for `A=2, c=1.4`), which is why the actual `F` values are safely positive.

**Consequence for the program.**  The proof of `(star)` must use the true zero profile (mass and
density of the tail), not just the crude bound `gamma_k <= Ck`.  The F-family is the right
certificate to aim at: it is equivalent to coordinatewise monotonicity of `(star)` at the actual
sequence, and it is numerically far from equality.  The remaining analytic inputs are:
(i) an explicit lower bound for the tail mass `sum_{k>J} 1/gamma_k^2` (Riemann--von Mangoldt),
and (ii) the positivity of the F-family for the actual sequence, which the box method reduces to
the dense-tail regime where `max x_k` is small.

**High-order audit.**  `scripts/high_m_moments.py 20` reaches `k = 20` (the paper checked ten
derivatives) for `D = 5, 53, 77, 293, -4, -19, -163` with 60-digit mpmath arithmetic.  No
`+ -> -` pattern of the first differences appears and `(star)` is positive in every case; the only
initial decreases are the min-type ones for `D = 5` and `D = -4` (`k = 0..4`).  This is evidence,
not a proof.

**Lead (unverified connection).**  Sra, *On some positivity properties of the Riemann Xi function*
(arXiv:2611.02944, 2 Nov 2026), proves strict log-concavity (PF_2) of the positive functions whose
Laplace transforms are `1/xi(1/2+sqrt s)` and `1/Xi`, and PF_k for a huge `k` using the verified RH
range; the method treats the density as a *small signed perturbation* of an all-orders PF density
with an error bound independent of the order.  This is conceptually close to the dense-tail
perturbation we need, but no implication for `(star)` is established here: the objects (`Xi` versus
its reciprocal) and the inequalities are different.  It is recorded as a lead, not as a result.

## 15. The affine kernel theorem (proved, 2026-12-07)

**Theorem.**  Let `A > 1/2`, `c > 0`, and let `e_m` be the elementary symmetric functions of
`x_n = 1/(c^2 (A+n)^2)`, `n >= 0` (so the zero ordinates are `gamma_n = c (A+n)`).  Then `(star)`
holds for every `m`.  More precisely, with

    G_{A,c}(z) = Gamma(A)^2 / (Gamma(A + i z / c) Gamma(A - i z / c))
               = prod_{n >= 0} (1 + z^2 / (c^2 (A+n)^2))

and `I_A = int_{-pi}^{pi} (1 + cos u)^{A-1} du`,

    G_{A,c}(z) = (1/I_A) int_{-pi}^{pi} e^{z u / c} (1 + cos u)^{A-1} du,

    (2m)! e_m = (1/I_A) int_{-pi}^{pi} (u/c)^{2m} (1 + cos u)^{A-1} du,

and therefore

    A_m e_{m+2} - B_m e_{m+1} + e_m
      = (1/I_A) int_{-pi}^{pi} ((u/c)^2 - 1)^2 (u/c)^{2m} (1 + cos u)^{A-1} du  >= 0.

**Proof.**  Cauchy's beta integral, for `Re x, Re y > 0`, `Re(x+y) > 1`,

    int_R dt / ((1+it)^x (1-it)^y) = 2^{2-x-y} pi Gamma(x+y-1) / (Gamma(x) Gamma(y)).

Take `x = A + i z / c`, `y = A - i z / c` and substitute `t = tan(u/2)`, `u in (-pi, pi)`.
Then `1 + t^2 = 2/(1 + cos u)` and `dt = (1+t^2) du / 2`, so the left side becomes
`2^{-A} int e^{zu/c} (1+cos u)^{A-1} du`.  Comparing with the right side and using Legendre's
duplication formula `Gamma(A) Gamma(A-1/2) = 2^{2-2A} sqrt(pi) Gamma(2A-1)` gives the identity.
Since `(1+cos u)^{A-1} >= 0` on `[-pi,pi]` for `A >= 1`, the moments are those of a nonnegative
kernel and `(star)` follows.  QED.

**Consequences.**

* The affine model is now proved for every `A > 1/2` and every `c > 0`, not only the harmonic
  case `A = 1` (Theorem H) and the numerical checks for `A > 1`.  This removes the numerical gap
  in the affine base of the box/comparison program.
* **Mixed vertex.**  Adding a zero at `z^2 = -1/a` multiplies `G` by `1 + a z^2`, which applies
  the operator `phi -> phi + a phi''` to the kernel.  For `A = 2` (first zero plus harmonic tail)
  the kernel is `phi(u) = (c/(2 pi))(1 + cos(cu))` on `|u| < pi/c`, so
  `phi + a phi'' = (c/(2 pi))[1 + (1 - a c^2) cos(cu)]`, which is nonnegative on the support
  exactly when `a c^2 <= 2`, i.e. `a <= 2/c^2`.  This is a *proved* mixed-vertex range
  (`a <= 2/c^2`); the numerical range is larger (`a in [0,1]` passes for `c <= 2`, and `c=2,
  a=3.6` passes) because `(star)` is weaker than kernel positivity.  For `a` large enough
  (e.g. `c=2`, `a=5`) `(star)` does fail.
* The affine kernel is nonnegative, but the actual theta weight is signed (`theta(1) < 0` for many
  characters, e.g. `D = 293`), so the general conjecture is not a special case.  The affine
  theorem supplies the base models for the tail comparison, not the full proof.

**Verification.**  `scripts/affine_kernel.py 6` checks the generating identity and the moment
identity to relative error below `1e-38` for `A = 1, 1.5, 2, 2.5, 3, 3.7, 5`, `z = 0.3, 1, 2` and
`m <= 6` (50-digit arithmetic; mpmath).

**Lean verification of the analytic core.**  `OneTurn/AffineKernel.lean` verifies, with only the
standard axioms, that the moments of a nonnegative weight are convex
(`moment_second_difference_nonneg`) and, in particular, that

    star_affine_kernel : 0 <= int_{-pi}^{pi} (u^2-1)^2 u^{2m} (1 + cos u)^k du   for all k, m,

which is the analytic positivity at the heart of the affine kernel theorem for `A = k+1`.  The
generating-function identity itself (Cauchy's beta integral, relating these moments to the
elementary symmetric functions of `1/(c^2(A+n)^2)`) is paper-level and checked numerically in
`scripts/affine_kernel.py`.

## 16. Moment matching by unions of arithmetic progressions (lead, 2026-12-07)

**Logic.**  Under RH, `G(z) = Lambda(1/2+z)/Lambda(1/2) = prod_k (1 + z^2/gamma_k^2)`.  For a
finite union of arithmetic progressions `gamma_n = c_i (A_i+n)` (`i=1..N`, `n>=0`), the
generating function is a product of affine factors, whose kernel is the convolution of the
positive affine kernels (Theorem in §15); hence the model moments satisfy `(star)` for every `m`.

The power sums `p_j = sum_k 1/gamma_k^{2j}` determine `e_m` for `m <= J` by Newton's identities.
Therefore, if a model has the same `p_1,...,p_J` as the true zeros, it has the same
`e_m, e_{m+1}, e_{m+2}` for `m <= J-2`, hence the same `(star)_m`; since the model satisfies
`(star)`, so do the true zeros.  Consequently:

> If for every `J` the first `J` power sums of the true zero sequence can be matched (or
> approximated) by a finite union of arithmetic progressions, then the one-turn conjecture
> follows from the affine kernel theorem.

**Numerical evidence (D = 293, 60-digit theta moments, corrected normalisation).**  The true
power sums are

    p_1..p_6 = 4.055252, 13.019442, 46.792598, 168.59447, 607.507601, 2189.081613

(with `p_1 = S = sum 1/gamma^2 = 4.05525`, matching the independent zero-sum computation).  A fit
with `N = 2` progressions matches `p_1..p_4` to machine precision (relative residual `0`); the
parameters are `(c_1,A_1) = (1.91814, 0.27464)`, `(c_2,A_2) = (2.05619, 2.20529)`.  Note
`c_1 A_1 = 0.5267`, exactly the first zero `gamma_1 = 0.527` of `L(s,chi_293)`.  A fit with
`N = 3` progressions matches `p_1..p_6` with relative residual `6.1e-9`.
Reproducible: `scripts/moment_matching.py 293`.

**Caveat.**  This cannot hold for arbitrary zero sequences: the power-law profile
`x_k ∝ (k+1)^{-p}` with `p = 2.2` fails `(star)` at `m = 5..8` (60-digit check), so it admits no
such matching for `J = 10`.  The actual L-zero structure is essential.  The existence of the
matching for every `J` and every character is **open**; it is a finite-dimensional approximation
problem for Hurwitz-zeta moment vectors.  This is recorded as a lead, not as a result.

**Correction and obstruction (same day).**  The fits above use `A_1 = 0.2746 < 1/2`, which is
*outside* the range of the affine kernel proof (`A > 1/2`).  Imposing `A_i >= 1/2` makes the
matching of `p_1, p_2` impossible.  Indeed, for one progression define

    r(A) = p_2 / p_1^2 = (psi'''(A)/6) / (psi'(A))^2,

which is decreasing on `(0, inf)` with maximum `r(1/2) = (pi^4/6)/(pi^2/2)^2 = 2/3`.  For a union
of progressions with `A_i >= 1/2`,

    (sum_i p_2^{(i)}) / (sum_i p_1^{(i)})^2
      = sum_i r(A_i) (p_1^{(i)})^2 / (sum_j p_1^{(j)})^2  <=  max_i r(A_i) <= 2/3.

But for `D = 293` the true power sums give `p_2/p_1^2 = 13.019442 / 4.055252^2 = 0.791 > 2/3`.
Hence no union of progressions with all `A_i >= 1/2` can match even the first two power sums; the
unconstrained fit found `A = 0.341`, below the proof range.

**The affine `(star)` beyond the kernel range.**  The affine inequality itself is numerically
positive for all `A in (0, 1]`: checking `A = 0.10, 0.20, 0.25, 0.30, 0.34, 0.40, 0.45, 0.49,
0.50, 0.60, 1.00`, `c = 1`, `m <= 11`, gives all signs positive, with relative margins >= 78 for
`A < 1/2` (and >= 14 at `A = 1`).  The kernel proof does not apply below `1/2` (the integral of
`(1+cos u)^{A-1}` diverges at the endpoints), but the algebraic inequality seems to survive.

Consequently the matching strategy is **not dead**, but it now requires:
(i) extending the affine `(star)` theorem to `A in (0, 1/2]` by another argument (analytic
continuation, or a splitting induction using the F-family); and
(ii) proving the existence of the moment matching with `A_i in (0, 1/2]` for every `J`.
Both are open; the numerical evidence is recorded, not claimed as proof.

## 17. Extending the affine theorem below `A = 1/2`: the F-family induction (2026-12-07)

**Exact recurrence.**  For the affine sequence `x_n = 1/(c^2 (A+n)^2)` one has
`G_A(z) = G_{A+1}(z) (1 + z^2/(c^2 A^2))`, hence, with `x = 1/(c^2 A^2)`,

    e_m(A) = e_m(A+1) + x e_{m-1}(A+1).

Substituting into `(star)` gives the exact identity

    (star)_m(A) = (star)_m(A+1) + x * F_{m,m}(A+1),

where `F_{s,m} = A_m e_{s+1} - B_m e_s + e_{s-1}` is the F-family of §14 (and `F_{m,m}` is the
derivative of `(star)_m` with respect to adding the zero `gamma = cA`).

**Conditional extension.**  If the F-family satisfies `F_{m,m}(A) >= 0` for every `A > 1/2` and
every `m`, then `(star)_m(A) >= 0` for every `A > 0`: choose `A_0 = A + N > 1/2`, use the proven
affine theorem at `A_0`, and iterate the recurrence downward:

    (star)_m(A) = (star)_m(A+N) + sum_{j=0}^{N-1} (1/(c^2 (A+j)^2)) F_{m,m}(A+j+1)  >= 0.

**Numerical status of the F-family.**  For `c = 1`, `m <= 10` and
`A in {0.51, 0.55, 0.60, 0.70, 0.80, 0.90, 1.00}`, all `F_{s,m}` with `0 <= s <= m` are positive,
with relative margins around `3.3e2`.  So the induction hypothesis is numerically very safe; the
open point is its proof.  Note that `F_{m,m}(A)` is the second difference of the shifted moment
sequence `e_{k-1}`, whose generating function is `z^2 G_A(z)` and whose kernel is the second
derivative of the positive affine kernel; that kernel changes sign, so kernel positivity alone
does not prove it.  This is the next concrete target.

**Consequence for the moment-matching lead (§16).**  If §17 is completed, the affine `(star)` holds
for all `A > 0`, and the matching fits with `A = 0.341` (D = 293) become admissible.  The remaining
open step is then the existence of the matching for every `J` (Hurwitz-zeta approximation).

**Further correction: the `A < 1/2` range is not uniform in `c`.**  Checking the fitted parameters
directly shows that the affine `(star)` for `A < 1/2` can fail when the spacing `c` is large:

| `A` | `c` | signs of `(star)_m`, `m<=9` | minimum |
|---|---|---|---|
| 0.27464 | 1.91814 | all `+` | `2.77e-11` |
| 0.341 | 1 | all `+` | `4.47e-5` |
| 0.341 | 2 | all `+` | `4.82e-12` |
| 0.341 | 3 | `--++++++++` | `-0.413` |
| 0.13064 | 4.03230 | `---+++++++` | `-6.367` |
| 0.09603 | 5.48601 | `-+++++++++` | `-9.447` |

So for `A < 1/2` there is a boundary `c_max(A)` (dense models pass, sparse ones fail), and the
`A < 1/2` extension would have to respect it.  The `N = 3` matching fit of §16 uses
`(A,c) = (0.131,4.032)` and `(0.096,5.486)`, which are **outside** the numerically admissible
region; only the `N = 2` fit `(0.2746, 1.918)` is numerically admissible, and it covers
`p_1..p_4` (`m <= 2`).  Consequently the moment-matching lead is heavily constrained and is not a
viable proof path at present; the uniform statement "affine `(star)` for all `A>0, c>0`" is false.

**Caveat on §17.**  The induction hypothesis `F_{m,m}(A) >= 0` for *every* `A > 1/2` and *every*
`c` is false for sparse models: `F_{0,0}(A) = 24 psi'(A)/c^2 - 4` becomes negative once
`c^2 > 6 psi'(A)`.  The conditional implication is still correct, but it applies only in the dense
range where the F-family is positive; it does not extend the affine `(star)` to sparse `(A,c)`.
This is consistent with the explicit failures at `(A,c) = (0.341,3)`, `(0.131,4.032)`,
`(0.096,5.486)` recorded above.

## 18. The harmonic cushion, explicit zero counting, and Chowla (2026-12-07)

This section records a new proof architecture for the one-turn conjecture in the range
`conductor > 97`, and a structural consequence which changes the status of the conjecture.

### 18.1 The harmonic cushion (Lean-verified)

Let `y >= 1`, `E_s = y^s/(2s+1)!`, and for `0 <= s <= m+1` put

    F_{s,m} = A_m E_{s+1} - B_m E_s + E_{s-1},     E_{-1}=0,

with `A_m=(2m+4)(2m+3)(2m+2)(2m+1)`, `B_m=2(2m+2)(2m+1)`.  Then `F_{s,m} >= 0`.

The case `s=m+1` is exactly the `(star)` inequality for the harmonic model, already
proved (`star_harmonic`).  For `1 <= s <= m` the expression, after multiplying by the
positive factor `(2s+3)!`, becomes `y^{s-1} Q(y)` with

    Q(y) = A_m y^2 - B_m (2s+2)(2s+3) y + (2s)(2s+1)(2s+2)(2s+3).

Writing `u=2s+2`, `w=2m+2` (so `u <= w`), one has the exact decomposition

    Q(y) = A_m (y-1)^2 + (2A_m - B_m u(u+1)) (y-1) + Q(1),

and both `2A_m - B_m u(u+1) >= 0` (because `u <= w < w+2`) and

    Q(1) = (w-u)(w-u+1) ((u+w)^2 - (u-w) - 2) >= 0.

Hence `Q(y) >= 0` for `y >= 1`, and `F_{s,m} >= 0`.  The case `s=0` is
`A_m y/6 - B_m >= 0`, again for `y >= 1`.

This is formalized in `OneTurn/HarmonicCushion.lean`
(`OneTurn.hF_nonneg`, axioms `[propext, Classical.choice, Quot.sound]`).

### 18.2 Monotone extension

For a positive summable sequence `x=(x_k)`, let `e_s(x)` be its elementary symmetric
functions and `F_{s,m}(x)=A_m e_{s+1}(x)-B_m e_s(x)+e_{s-1}(x)`.  If `x=(a,y)` with
`a>=0`, then `e_s(x)=e_s(y)+a e_{s-1}(y)`, hence

    F_{s,m}(x) = F_{s,m}(y) + a F_{s-1,m}(y),     F_{-1,m}(y)=A_m.

Therefore, if a base sequence `z` satisfies `F_{s,m}(z)>=0` for all `0<=s<=m+1`, then
every sequence `x` with `x_k >= z_k` for all `k` also satisfies `F_{s,m}(x)>=0` for all
`0<=s<=m+1` (add the nonnegative differences one coordinate at a time; the finite
truncations converge, and `F` is continuous in the summable coordinates).

In particular, if `x_k >= 1/(pi^2 k^2)` for all `k`, then with the harmonic base
`z_k=1/(pi^2 k^2)` (`y=1`) we obtain `F_{m+1,m}(x)>=0`, i.e. the `(star)` inequality

    A_m e_{m+2}(x) - B_m e_{m+1}(x) + e_m(x) >= 0     for every m.

### 18.3 The explicit zero bound `gamma_k <= pi k`

Let `chi` be a primitive quadratic character of conductor `q>97`, and let
`gamma_1<gamma_2<...` be the positive ordinates of its nontrivial zeros (under RH).
We claim `gamma_k <= pi k` for every `k>=1`.

* For `k>=2`, use Bennett--Martin--O'Bryant--Rechnitzer, *Counting zeros of Dirichlet
  L-functions*, Math. Comp. 90 (2021), Theorem 1.1.  For `T=pi k`, `q>=97`, their lower
  bound is

      N(T,chi) >= (T/pi) log(qT/(2 pi e)) - 1/4
                    - (0.22737 ell + 2 log(1+ell) - 0.5),
      ell = log(q(T+2)/(2 pi)).

  At `q=97` and `k=2` this is `2.763... > 2`; it increases with `q` and with `k`.
  Since `N(T,chi)` is an even integer for a real character (zeros are symmetric
  `+/- gamma`, and a central zero has even multiplicity), `N(pi k) >= 2k`, hence
  `gamma_k <= pi k`.
* For `k=1`, the same bound is positive for `q>=1323`, hence `N(pi)>=2` and
  `gamma_1<=pi`.  For `97<q<1323` there are 498 fundamental discriminants; the
  theta-kernel zero computation in `scripts/zero_bound.py --quick` gives
  `max gamma_1 = 2.208...` at `D=145`, with no failure.

Thus `1/gamma_k^2 >= 1/(pi^2 k^2)` for all `k`.  By 18.2, the actual elementary
symmetric sequence satisfies `(star)` for every `m`.

### 18.4 Main conditional theorem

Assume RH/GRH (a theorem, Alpoge 2026) and let `chi` be a primitive quadratic character of
conductor `q>97` with `L(1/2,chi) != 0`.  Under GRH one has `Lambda(1/2,chi) >= 0` for primitive
quadratic characters (the even case is Waldspurger positivity; the odd case follows from GRH),
so nonvanishing gives `Lambda(1/2,chi)>0`.  Then the
central even derivatives `M_m = Lambda^{(2m)}(1/2)` satisfy

    M_{m+2} - 2 M_{m+1} + M_m = Lambda(1/2) (2m)! ((star)_m) >= 0,

so the moment sequence is discretely convex.  Since it is eventually strictly
increasing (Sheth--Voo, unconditional), `HasOneTurn` follows.  This proves Conjecture
1.5 for all primitive quadratic characters of conductor `>97`, modulo the finite check
`97<q<1323` and the sign/positivity of the central value.  (The finite range `q<=97` is
the finite check of the LTS reduction PR 218309.)

### 18.5 The equivalence with Chowla's conjecture

The converse is a new structural observation.  Suppose `Lambda(1/2,chi)=0`.  Under RH,
the zero at `s=1/2` has even order `2r` (`r>=1`), and the Hadamard product gives

    Lambda(1/2+it) = C t^{2r} prod_{gamma>0} (1 - t^2/gamma^2),    C != 0.

Hence `M_m=0` for `m<r`, while for `m=r+k`,

    M_{r+k} = C (2r+2k)! (-1)^k e_k,

with `e_k>0`.  Thus the moment sequence is eventually alternating in sign, so it has
infinitely many turns and `HasOneTurn` fails.  Therefore, under RH,

> **One-turn for all primitive quadratic characters of conductor `q>97`
> is equivalent to `L(1/2,chi) != 0` for all such characters.**

The latter is Chowla's conjecture for quadratic Dirichlet characters.  The sign condition
`Lambda(1/2,chi)>0` is automatic from GRH (Alpoge 2026), so no extra hypothesis is needed.

**Consequence.**  The Sheth--Voo one-turn conjecture is not a purely analytic positivity
statement: it implies the nonvanishing of the central values of quadratic Dirichlet
L-functions.  An unconditional proof would therefore solve a well-known open problem
(Chowla for quadratic characters).  Conversely, the harmonic cushion plus the explicit
zero bound reduces the one-turn conjecture, in the range `q>97`, exactly to that
nonvanishing.  This is the precise sense in which the conjecture is currently out of
reach: the remaining gap is not a technical zero estimate, but a central nonvanishing
theorem.

The finite checks are reproducible with `scripts/zero_bound.py`; the algebraic core is
`OneTurn/HarmonicCushion.lean`.
