# Referee corrections to `parity-constant/paper/parity_constant.md`

Date: 2026-12-09.  The referee read the whole note, checked the algebra by
hand, and independently recomputed the quoted numerical constants.  This file
records the corrections.  It does **not** change the main limit theorem; it
corrects the Goldbach/numerical half.

## 1. What is correct

* The main limit theorem (1.1):
  \[
  \lim_{D\to\infty}S(n,D)
  =-\frac{n}{\phi(n)}\prod_{p\nmid n}\left(1-\frac1{(p-1)^2}\right).
  \]
* Lemma 3.1 (local values of \(h_n\)).
* The finite rearrangement (4.1), the identity for \(I_d(y)\), the limit
  \(I_d(y)\to-1/d\), the bound (4.4), the dominated-convergence argument
  (4.5), and the Euler product (4.6).
* The exact decomposition (5.1), (5.3), (5.7).
* The numerical tables for \(B(D)\) and for
  \(S(n,10^6)\) at \(n=6,74,202,185074\).
* The worst case \(S(185074,96)=-1.103046716136\ldots\) and the second-worst
  \(S(184334,96)=-1.104349953731\ldots\).
* The numerical bound \(B(x)\le-1.254140964569\ldots\) for
  \(59\le x\le2\cdot10^7\), with the maximum at \(x=1417\).
* The values \(R_{\max}(63),R_{\max}(95),R_{\max}(553),R_{\max}(10^4)\) and the
  \(D=63\) non-monotonicity example.

## 2. Minor gap in Lemma 3.2

The series
\[
\sum_d \frac{|h_n(d)|(1+\log d)}{d}
\]
is **not** multiplicative because \(1+\log d\) is not multiplicative.  The
local factors computed in the proof are those of
\[
\sum_d \frac{|h_n(d)|}{d}\prod_{p^a\parallel d}(1+a\log p).
\]
The missing domination is
\[
1+\log d
=1+\sum_{p^a\parallel d}a\log p
\le \prod_{p^a\parallel d}(1+a\log p).
\]
With this line, the proof of Lemma 3.2 is correct.  As written, “By
multiplicativity … the local factors are” is not literally valid.

## 3. False or overstrong claims

### 3.1 (5.5) is false for general \(n\)

The inequality
\[
S_{\mathrm{large}}(n,D)
\le-\sum_{k=1}^9 a_k\sum_{D/(k+1)<p\le D/k}\frac{\log p}{p-1}
\]
excludes primes \(p\mid n\) on the left but sums over all primes on the right.
Counterexample: \(n=2310\), \(D=19=D(2310)\):
\[
S_{\mathrm{large}}=-0.5544\ldots,
\qquad
\text{RHS}=-1.5148\ldots.
\]
The inequality fails because \(3,5,7,11\mid n\).  The correct statement must
restrict the prime sum to \(p\nmid n\), or subtract the \(p\mid n\) terms.

### 3.2 “Every subset \(E\) with \(|E|\ge2\) has \(e>D\)” is false

If \(p>D/10\) is a large prime and \(3\mid n\), then \(E=\{3,p\}\) has
\(e=3p\le D\) whenever \(p\le D/3\).  Explicit example:
\[
n=210012,\quad D(n)=100,\quad P=\{3,11,37,43\}.
\]
For \(E=\{3,11\}\), \(e=33\le100\), and the term is
\[
\frac1{\phi(33)}\left(\log33\,A(100/33;33)+C(100/33;33)\right)
=0.174825378\ldots\ne0.
\]
The correct statement is only that two **large** primes \(>D/10\) have product
\(>D\); a large prime can pair with \(3,5,7\).  The derivation of (5.8) and
\(R_{\max}\) uses the false claim; the paper later acknowledges the
small–large coupling, but the text is internally inconsistent.

### 3.3 (5.9) is false for all \(D\ge59\)

The conjecture
\[
R(n,D)\le R_{\max}(D)\qquad\text{for all even }n,\ D\ge59
\]
is false.  Counterexample:
\[
n=510510=2\cdot3\cdot5\cdot7\cdot11\cdot13\cdot17,\quad D=59.
\]
Then
\[
S(510510,59)=-1.053877172\ldots,\quad
B(59)=-1.557282673\ldots,
\]
so
\[
R(510510,59)=0.503405501\ldots,
\]
while
\[
R_{\max}(59)=0.377249270\ldots.
\]
Thus \(R(510510,59)>R_{\max}(59)\).

The scanner only checks \(D=D(n)\); for \(n=510510\), \(D(n)=140\) and
\(R=-0.338\ldots<R_{\max}(140)\), so the scanner does not see this.  The
**weaker** statement \(R(n,D(n))\le R_{\max}(D(n))\) is what the final
argument uses; it is not refuted by this example and remains
numerical/conjectural for the tail.  The paper must state (5.9) only for
\(D=D(n)\) (or add the missing small-\(D\) verification).

### 3.4 Signed-tail bound is wrong

The claim
\[
\left|\sum_{d>X}\frac{h_2(d)}d\right|\le3\cdot10^{-5}
\qquad(10^3\le X\le10^6)
\]
is false.  The maximum over that range is
\[
1.728366\cdot10^{-3}\quad\text{at }X=1150,
\]
about 58 times the claimed bound.  Over \(10^4\le X\le10^6\), the maximum is
\(1.317\cdot10^{-4}\) at \(X=16031\).  The qualitative cancellation is real,
but the quantitative claim and range are wrong.

The “absolute tail about \(0.2\) at \(X=10^3\)” is also wrong for the
unweighted sum: it is \(0.023016\ldots\).  The value \(0.212357\ldots\) is the
**weighted** sum \(\sum_{d>X}|h_2(d)|(1+\log d)/d\).

### 3.5 Scan range

The scan over \(n\le3\cdot10^8\) covers \(D(n)\le1513\), not \(D\le10^6\).
The statement “the finite range \(D\le10^6\) is already covered by the scan”
is false; the interval \(10^3<D<10^6\) (at least) is covered by neither the
scan nor the analytic tail.

### 3.6 \(n>50000\Rightarrow D(n)\ge59\) is false

\(n=50626\) is even, \(>50000\), and \(D(50626)=58\).  The correct threshold is
\(n\ge52216\), or include \(D=58\).  Note
\(B(58)+R_{\max}(58)=-1.109731\ldots<-1\), so \(D=58\) also works.

### 3.7 “All even \(n\le3\cdot10^8\)” is false

The inequality \(S(n,D(n))<-1\) fails for small \(n\):
\[
n=2:\ D=1,\ S=0;\quad
n=4:\ D=2,\ S=0;\quad
n=10:\ D=3,\ S=-0.5493\ldots>-1;
\]
\[
n=2310:\ D=19,\ S=-0.5544\ldots>-1.
\]
The correct verified range is the scanner's \(50000<n\le3\cdot10^8\).

### 3.8 Middle-prime lemma gaps

The reduction to \((\log(D/x))/12+B(x)\le0\) implicitly requires
\[
A(x;2)\le\frac1{12}\qquad(x\ge10).
\]
This is true numerically (maximum \(1/12\) at \(x=10\)) but is not stated or
proved.  The displayed reduction is only for \(p>\sqrt D\); the range
\(11\le p\le\sqrt D\) is not covered.  The small–middle cross terms (e.g.
\(\{3,11\}\)) are not covered by either the middle-prime lemma or the
small-prime trade-off.  Therefore the two lemmas as stated do not formally
imply (5.9), even if proved.

## 4. Consequence for the plan

* The exact limit and the decomposition \(S=B+R\) are valid.  The main limit
  theorem (1.1) is correct.
* The correction-domination conjecture must be restricted to \(D=D(n)\) and
  the scanned range \(50000<n\le3\cdot10^8\); the all-\(D\) statement is false.
* The middle-prime lemma and the small-prime trade-off are not yet a proof of
  the restricted conjecture; the \(p\le\sqrt D\) range, the \(A\le1/12\) lemma,
  and the small–middle cross terms need to be addressed.
* Therefore the parity-constant route to \(H3\) is a collection of exact
  identities, numerical scans, and partial lemmas, not a complete proof
  sketch.  \(H3\) remains open.
* The R2 reduction is still conditional on \(H3\) (and \(H4\)); the referee
  report does not invalidate the R2 reduction itself, but it removes the
  claim that the parity-constant paper already supplies a clean proof of
  \(H3\).

## 5. Minimal repair checklist

1. Restrict (5.9) to \(D=D(n)\) and \(50000<n\le3\cdot10^8\); state the open
   tail \(n>3\cdot10^8\) separately.
2. Correct (5.5) to sum only over \(p\nmid n\), or subtract the \(p\mid n\)
   terms.
3. Replace “every subset \(|E|\ge2\) has \(e>D\)” by the correct statement:
   only two large primes \(>D/10\) have product \(>D\); include the
   small–large cross terms.
4. Add and prove \(A(x;2)\le1/12\) for \(x\ge10\) (or avoid it).
5. Cover \(11\le p\le\sqrt D\) and the small–middle cross terms.
6. Correct the signed-tail bound and the scan range.
7. Correct the threshold \(n>50000\Rightarrow D\ge59\) and the “all even
   \(n\le3\cdot10^8\)” claim.
8. Add the missing references (Bruckman 2001, OEIS A005597) and fix the typos
   `rac` and the tab character in line 58.

## 6. Status update (2026-12-09)

* **Lemma 3.2 fix is now Lean-verified.**  `OneTurn/LogProduct.lean` proves
  `one_add_sum_le_prod` and
  `one_add_log_le_prod_primeFactors`, i.e.
  `1 + log d ≤ ∏_{p^a || d}(1 + a log p)`, with standard axioms.  This closes
  the minor multiplicity/domination gap in Lemma 3.2.
* **`A(x;2) ≤ 1/12` is numerically verified for `10 ≤ x ≤ 10^9`.**
  `parity-constant/numerics/verify_A.py 1000000000` gives
  `max = 0.083333333333` at `x=10` and `A(10^9) = -0.000004020728...`;
  the bound passes.  This is evidence, not a proof; the paper-level lemma is
  still open.
* The other referee gaps remain open: (5.5) for general `n`, the restricted
  correction-domination conjecture for `n>3·10^8`, the `p≤√D` range, and the
  small–middle cross terms (`{3,11}` etc.).
* **New exact recursion for the `p <= sqrt D` gap.**
  `docs/MIDDLE_PRIME_RECURSION.md` proves (paper level, numerically checked to
  `1e-16`) the identities
  ```
  A(x;pn) = A(x;n) + (1/(p-1)) A(x/p;pn),
  C(x;pn) = C(x;n) + (1/(p-1)) (log p A(x/p;pn) + C(x/p;pn)).
  ```
  Iterating removes the `p`-coprimality condition and reduces the missing
  `11 <= p <= sqrt D` range to smaller arguments `D/p^j`.  The remaining hard
  input is the uniform bound on the `p`-free sums (`A(x;2) <= 1/12` is the
  `n=2` case, numerically checked to `10^9`).  Lean formalization of the
  recursion is pending.
