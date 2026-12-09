# One-Turn Program

New mathematics toward the *one-turn conjecture* (Sheth--Voo, arXiv:2611.12152) for the central
even derivatives of completed quadratic Dirichlet L-functions, and its application to the binary
Goldbach problem via Li--Liu (2026).

**Author / credit:** Alejandro Blackburn (@AB6162), 2026

## What is in this repository

| Item | Statement | Status |
|---|---|---|
| `OneTurn/Harmonic.lean` | `star_harmonic`: for `y>0` and `E_m = y^m/(2m+1)!`, the sequence satisfies `(2m+4)(2m+3)(2m+2)(2m+1)E_{m+2} - 2(2m+2)(2m+1)E_{m+1} + E_m > 0` | **Lean-verified**, no `sorry`, axioms `[propext, Classical.choice, Quot.sound]` |
| `OneTurn/AffineCore.lean` | `affine_m0_core`: if `p1>0`, `p3>=0`, `p3<=4 p1^2`, then `12(p1^2-p3/6)u^2-4p1 u+1 >= 0` for all real `u` | **Lean-verified**, same axioms |
| `OneTurn/Convexity.lean` | `hasOneTurn_of_convex`: discrete convexity plus eventual strict increase implies `HasOneTurn`; `star_of_ratio` and `star_of_moment_doubling`: the ratio bound `M_{m+2} >= 2 M_{m+1}` implies the `(star)` inequality | **Lean-verified**, same axioms |
| `OneTurn/AffineKernel.lean` | `moment_second_difference_nonneg`: the moments of any nonnegative weight are discretely convex; `star_affine_kernel`: the moments of `(1 + cos u)^k` satisfy `(star)` for all `k, m` (analytic core of the affine kernel theorem) | **Lean-verified**, same axioms |
| `OneTurn/DenseLimit.lean` | `star_continuum`: the dense limit `E_m = S^m/m!` satisfies `(star)` for every `S>0` and every `m` (completing square `4A(AS^2-BS+1)=(2AS-B)^2+32(2m+1)`) | **Lean-verified**, same axioms |
| `OneTurn/HarmonicCushion.lean` | `hF_nonneg`: for `y>=1` and `E_m=y^m/(2m+1)!`, the whole family `F_{s,m}=A_m E_{s+1}-B_m E_s+E_{s-1}` is nonnegative for every `0<=s<=m+1` (the `s=m+1` case is `star_harmonic`; the new cases are `s<=m`) | **Lean-verified**, same axioms |
| `OneTurn/LiuLiuProjection.lean` | `oddCharSum_projection`, `oddCharSum_weighted`, `oddCharPlancherel`: the odd-character orthogonality, weighted Plancherel and finite `G(N)=D(N)-P(N)` projection identities used by Li–Liu as the starting point of their Goldbach reduction | **Lean-verified**, same axioms |
| `OneTurn/HostGroup.lean` | `inflateDirichlet_injective`: if `N ∣ m`, inflation of Dirichlet characters modulo `N` to modulo `m` is injective; the group-theoretic step for embedding the full odd-character family in the Alpöge host group | **Lean-verified**, same axioms |
| Theorem H (paper) | For the harmonic zero sequence `gamma_k = c k`, `E_m = (pi/c)^{2m}/(2m+1)!` are the elementary symmetric functions of `1/(c k)^2`, by the Weierstrass product `prod(1+t^2/(c^2k^2)) = sinh(pi t/c)/(pi t/c)`; combined with `star_harmonic` this gives the convexity inequality | Paper identity + Lean core |
| Affine kernel theorem | `G_{A,c}(z) = Gamma(A)^2/(Gamma(A+iz/c)Gamma(A-iz/c)) = (1/I_A) int_{-pi}^{pi} e^{zu/c}(1+cos u)^{A-1}du` for `A>1/2`, `c>0`; hence `(star)` holds for every affine zero sequence `gamma_n=c(A+n)` | **Paper proof** via Cauchy's beta integral + 40-digit checks (`scripts/affine_kernel.py`), 2026-12-07 |
| Theorem A0 (paper) | For affine zeros `gamma_k = c k + b`: `e_1 = psi'(A)/c^2`, `e_2 = (psi'(A)^2 - psi'''(A)/6)/(2c^4)` with `A=1+b/c`, and `psi'''(A) <= 4 psi'(A)^2` for `A>=1`; combined with `affine_m0_core` this proves the `m=0` inequality | Paper identities + Lean core |
| Numerical evidence | Convexity for real quadratic L-zeros, discriminants up to 5003; one-turn and convexity audit for all fundamental discriminants with `|D| <= 300` (185 characters, moments up to `k=8`): no violations; D=5003 high-precision moments | Reproducible scripts, **not proofs** |
| Harmonic-cushion theorem | If the zero ordinates satisfy `gamma_k <= pi*k` for all `k`, then the actual elementary symmetric sequence satisfies `(star)`; the required bound is proved for all primitive quadratic characters with conductor `q>97` via BMOB Theorem 1.1 and a finite check for `97<q<1323` | **Paper proof** + Lean algebraic core (`hF_nonneg`); zero bound via published explicit RvM + finite computation |
| Main conjecture (star) | Convexity for every primitive even quadratic character | **Open**; for `q>97` it is now equivalent to the nonvanishing `L(1/2,chi)!=0` (Chowla for quadratic characters) — see `docs/PROGRAM.md` §18 |
| Weaker target (M) | `M_{k+1} >= M_k` for all k, for conductor > 97 (then finitely many small conductors) | **Open** (see `docs/PROGRAM.md` §8) |

Nothing in this repository is claimed beyond what is stated above. The Lean files contain no
`sorry`, no custom axioms, no `native_decide`. The paper-level identities (Weierstrass product,
polygamma series) are classical and are not formalized here.

## The mathematical content

Let `chi` be a primitive even quadratic character mod `N` with root number 1, and
`W(t) = sum_{n>=1} chi(n) e^{-pi t n^2/N}`. Under the Riemann Hypothesis (now a theorem, Alpoge
2026) all zeros are `1/2 + i gamma`, and the Hadamard product gives
`Lambda(1/2+it) = Lambda(1/2) prod_{gamma>0}(1 - t^2/gamma^2)`. Consequently the moments
`M_k = int_0^inf u^{2k} phi(u) du = (1/2) Lambda^{(2k)}(1/2)` satisfy
`M_k = ((2k)!/2) Lambda(1/2) e_k`, where `e_k` are the elementary symmetric functions of
`x_k = 1/gamma_k^2`.

The central target is
```
(star)   (2m+4)(2m+3)(2m+2)(2m+1) e_{m+2} - 2(2m+2)(2m+1) e_{m+1} + e_m >= 0   for all m,
```
equivalently `M_{m+2} - 2M_{m+1} + M_m >= 0` (convexity). Convexity implies the one-turn property,
and Li--Liu's theorem turns the one-turn property into Goldbach for all sufficiently large even
integers (together with GRH).

The verified harmonic case is the model in which the zeros are exactly `gamma_k = c k`; the
verified affine core is the `m = 0` case for `gamma_k = c k + b`.

The new harmonic-cushion theorem (`OneTurn/HarmonicCushion.lean`) proves that the whole
`F`-family of the harmonic sequence `z_k = 1/(pi^2 k^2)` is nonnegative, and the elementary
multi-affine identity

```
F_{s,m}(a,y) = F_{s,m}(y) + a F_{s-1,m}(y)
```

transfers this to any zero sequence with `gamma_k <= pi*k`.  The explicit
Bennett--Martin--O'Bryant--Rechnitzer zero-counting bound gives exactly this inequality for
all primitive quadratic characters of conductor `q>97` (with a finite check for
`97<q<1323`; `scripts/zero_bound.py`).  Hence, under the Riemann/Generalized Riemann Hypothesis (a theorem, Alpoge 2026) and the
nonvanishing `L(1/2,chi) != 0` (which gives positivity), the one-turn conjecture holds for `q>97`.

Conversely, if `L(1/2,chi)=0`, the central zero has even order `2r` and the moment sequence is
eventually alternating in sign, so it has infinitely many turns.  Therefore, for `q>97`,
the one-turn conjecture is *equivalent* to Chowla's nonvanishing conjecture for quadratic
Dirichlet characters.  This is the precise remaining obstruction; see `docs/PROGRAM.md` §18
and the short proof in [`docs/CHOWLA_OBSTRUCTION.md`](docs/CHOWLA_OBSTRUCTION.md).

## Build and verification

* Lean: `leanprover/lean4:v4.33.1`
* Mathlib: `0df444a360eaa60ab8c11dca51a86af692955474`

```
lake exe cache get
lake build
```

or simply `./check.sh`.

Verification record (commands and axioms) in [`VERIFICATION.md`](VERIFICATION.md).
Numerical checks: `python3 scripts/numerics.py` (quick) and `--heavy` for the D=5003 moments;
`python3 scripts/convexity_audit.py 300 8` for the one-turn/convexity audit of all fundamental
discriminants with `|D| <= 300`. The audit is numerical evidence, not a proof.

## License and credits

Apache-2.0 (same as Mathlib). The author of this repository holds the credit for the new results
(Theorem H, Theorem A0, the reductions and the program). Classical inputs are cited: Alpoge (RH),
Sheth--Voo (arXiv:2611.12152), Li--Liu (2026), Riemann--von Mangoldt.
