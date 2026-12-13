# Plan verificado de ataque a Goldbach (v2, 2026-12-09)

> Corrección de rumbo: la v1 de este plan (PTT/Perron) era demasiado especulativa
> y no integraba el trabajo que ya existe.  Esta v2 se basa en una auditoría de
> los repositorios `one-turn-program` y `parity-constant`, distingue lo verificado
> de lo paper-level y de lo numérico, y elige como ruta principal la
> **descomposición de paridad ya desarrollada en `parity-constant`**, que es
> exactamente el mismo objeto que el certificado `H3` de la reducción `R2`.

> **Retractación de una falsa alarma (2026-12-09, tarde).**  Un borrador
> anterior afirmó que `H4` era falsa porque para `m=1` se obtenía
> `E(w)=C_2=0.66016...<1.31`.  Ese cálculo omitió el factor `p=2`: para `m=1`,
> `2∣2m`, el factor local es `1+1/2+1/4+...=2`, y el producto correcto es
> `E(w)=2C_2=1.3203236...>1.31`.  Por tanto `H4` **no** es falsa; sigue siendo
> una hipótesis analítica abierta, y la reducción `R2` es condicional a ella,
> no vacua.  El plan mantiene `R2`/`parity-constant` como ruta principal, con
> la corrección de la tasa de Mertens (§4.1) y las rutas A′/B′.

> **Revisión 2026-12-12:** el repo `openai/math` (`history.md`, `CONTENTS.md`, Lean docs 007/003/384/383/013) fue revisado a fondo.  No da un input directo, explícito y uniforme para Goldbach ni para `H3`: Chowla 007 es de shifts fijos; la quasi-RH 003 es cualitativa y sin constantes explícitas; la ERH 384 es para Dedekind/Hecke/Artin, no para el operador espectral de Li–Liu; abc/Vojta 383 no tienen implicación conocida a Goldbach; 013 es Ostmann inverso.  Detalle en `docs/OPENAI_MATH_REVIEW.md`.  El plan principal sigue.

---

## 0. Auditoría: qué hay realmente

### 0.1 Lean verificado (recompilado en esta sesión)

Los ocho archivos de `OneTurn/` compilan con `lake env lean -j 1` y sus teoremas
dependen sólo de `[propext, Classical.choice, Quot.sound]`:

| Archivo | Teoremas principales | Estado |
|---|---|---|
| `OneTurn/Harmonic.lean` | `star_harmonic` | Lean verificado |
| `OneTurn/AffineCore.lean` | `affine_m0_core` | Lean verificado |
| `OneTurn/Convexity.lean` | `hasOneTurn_of_convex`, `star_of_ratio`, `star_of_moment_doubling` | Lean verificado |
| `OneTurn/DenseLimit.lean` | `star_continuum`, `quadratic_core_cont` | Lean verificado |
| `OneTurn/AffineKernel.lean` | `moment_second_difference_nonneg`, `star_affine_kernel` | Lean verificado |
| `OneTurn/HarmonicCushion.lean` | `hF_nonneg`, `middle_quad_nonneg` | Lean verificado |
| `OneTurn/LiuLiuProjection.lean` | `oddCharSum_projection`, `oddCharSum_weighted`, `oddCharPlancherel` | Lean verificado |
| `OneTurn/HostGroup.lean` | `inflateDirichlet_injective` | Lean verificado |
| `OneTurn/ParityConstant.lean` | `local_factor`, `special_multiplicative`, `special_powers` | Lean verificado (nuevo) |
| `OneTurn/TotientMoebius.lean` | `sum_moebius_sq_div_totient`, `g_zeta_eq_h` | Lean verificado (nuevo) |

Comando de auditoría usado: compilación secuencial de los ocho archivos y
`#print axioms` sobre los quince teoremas.  El alcance es el que declara
`VERIFICATION.md`: **núcleos algebraicos**, no la identificación con productos
de Hadamard ni la aplicación aritmética completa.

### 0.2 Paper-level verificado por lectura (no Lean)

| Resultado | Fuente | Estado |
|---|---|---|
| GRH para `L` de Dirichlet | Alpöge 2026, Lean FRO/Mathlib | Teorema formal externo verificado |
| `one-turn ⇔ L(1/2,χ)≠0` para `q>97` bajo RH | `docs/CHOWLA_OBSTRUCTION.md` | Paper-level, usa Hadamard + cota de ceros |
| Fórmula exacta del límite de `S(n,D)` | `parity-constant/paper/parity_constant.md` §4 | Paper-level, usa PNT |
| Descomposición exacta `S=B+R` | `parity-constant/paper/parity_constant.md` §5.2.2 | Paper-level |
| Reducción `R2` de Goldbach a `H1,H2,H3,H4` | wiki LTS, declaraciones 959600/959520 | Kernel-checked; `H4` es hipótesis analítica abierta (no falsa) |
| Núcleo algebraico de `parity-constant` (convolución, factores locales, hipérbola) | R2, declaraciones 959470–959512 | Kernel-checked en Lean (wiki) |
| Reducción de Bombieri–Vinogradov a `H1,H2` | wiki LTS, declaración 842942 | Kernel-checked en Lean (wiki) |

### 0.3 Numérico verificado en esta sesión

Ejecutados desde `parity-constant/numerics/`:

* `verify_limit.py 1000000`: reproduce `B(D)` y el límite `-2C_2 =
  -1.320323631693739`.
* `verify_general.py 1000000`: reproduce la fórmula general para
  `n=6,74,202,185074`.
* `scan_parity.py 1000000`: `max S = -1.103046716136` en `n=185074`, `D=96`;
  `max correction S-B(D) = 0.357291979861` en `n=52762`, `D=59`.

El escaneo completo del autor cubre `n ≤ 3·10^8` (149.975.000 pares) con el
mismo mínimo.  Es evidencia numérica fuerte, **no** una prueba formal.

### 0.4 Lo que no se puede rescatar como prueba

* `docs/PARITY_BREAKING.md` (BSH/theta-lift): programa, no teorema.  La
  obstrucción de rango alto (§3.12) sigue vigente.
* `docs/GOLDBACH_ATTACK_PLAN.md` v1 (PTT/Perron): conjetura de trabajo; la
  constante de Perron no está controlada.
* Los escaneos numéricos de `parity-constant`: evidencia, no certificado Lean.
* El preprint Li–Liu: condicional a `S`/`R`; no es una prueba de Goldbach.

---

## 1. El objeto unificado

Para `n ≥ 1`, `D ≥ 1`:

```
S(n,D) = ∑_{d≤D, (d,n)=1} μ(d) log(d)/φ(d).
```

La reducción `R2` usa `n = 2m` y

```
D(n) = isqrt( n div isqrt(isqrt(n)) ).
```

El certificado `H3` es exactamente

```
S(2m, D(2m)) < -1        para todo m > 40000.          (H3)
```

El peor caso conocido es

```
n = 185074 = 2·37·41·61,   D = 96,   S = -1.103046716...
```

### 1.1 Fórmula exacta del límite (paper-level, PNT)

`parity-constant/paper/parity_constant.md`, Teorema (1.1):

```
lim_{D→∞} S(n,D)
  = - (n/φ(n)) · ∏_{p∤n} (1 - 1/(p-1)^2).              (1.1)
```

Para `n=2`:

```
lim S(2,D) = -2C_2,   C_2 = ∏_{p>2}(1 - 1/(p-1)^2) = 0.6601618158...
```

y `2C_2 = 1.3203236316...`.  Para `n` par, `n/φ(n) ≥ 2` y el producto sobre
`p∤n` es `≥` el producto sobre los impares, así que el límite es `≤ -2C_2`.
Esto da el margen asintótico `0.3203`.

La prueba de (1.1) usa la convolución de Dirichlet `f_n = h_n * μ`, la
convergencia dominada y las estimaciones clásicas del PNT
`∑_{m≤y} μ(m)/m → 0`, `∑_{m≤y} μ(m) log m/m → -1`.  Es una prueba corta y
legible; el punto pendiente es hacerla Lean.

---

## 2. La ruta principal: `S = B + R`

### 2.0 Estado de la reducción `R2`: `H4` no es falsa

Un cálculo anterior omitió el factor `p=2` en `H4`.  Para `m=1`, `2∣2m`, el
factor local de `p=2` es `1+1/2+1/4+...=2`, y el producto correcto es
`E(w)=2C_2=1.3203236...>1.31`.  El segundo y tercer clauses también se cumplen
(`E(|w|)/E(w)≈2.1407≤2.17`; `E(|w|√p^i)/E(w)≈7.10`, muy por debajo de la
constante del tercer clause para `D≥10^6`).  El script `scripts/verify_h4.py`
reproduce estos valores y comprueba los tres clauses para
`m=1,3,5,7,15,30030,510510` en `D=10^6` (todos `True/True/True`).  Por tanto
`H4` **no** es falsa;
es una hipótesis analítica abierta, y la reducción `R2` es condicional a ella,
no vacua.  El “fix del factor 2” no es necesario; la falsa alarma queda
retractada.

La única corrección real es la **tasa de Mertens** (§4.1): la cota
`ε(y)=O(y^{-1/2}log^2 y)` no está en la literatura.  Por tanto la ruta
principal sigue siendo `R2`/`parity-constant`, pero el input analítico que hay
que probar es A′ (extender `transfer_large`/`H4` a `D_0≤1500`) o B′
(dominación directa con cotas finas de `A(k;m)`).

**Progreso en `H4`:** `docs/H4_PROOF_SKETCH.md` prueba a nivel paper los
clauses primero y segundo, `131/100 < E(w)` y `E(|w|) ≤ (217/100)E(w)`, para
todo `m≥1` y `D≥10^9`.  El primero usa `E(w) ≥ 2C_2` (el factor `p=2` es `2`;
quitar primos aumenta el producto) y `2C_2 = 1.3203236... > 1.31`.  El segundo
usa que `E(|w|)/E(w)` se maximiza en `m=1` y vale `2.140702... < 2.17` en
`D=10^7`.  Las cotas usan productos finitos certificables.  El tercer clause
de `H4` sigue abierto.

Definir

```
B(D) = S(2,D) = ∑_{d≤D, d odd} μ(d) log(d)/φ(d),
R(n,D) = S(n,D) - B(D).
```

La descomposición exacta (paper §5.2.2) es

```
R(n,D) = ∑_{∅≠E⊆P} (1/φ(e)) [ log(e) A(D/e;e) + C(D/e;e) ],   (2.1)
```

donde `P` son los primos impares que dividen a `n`, `e=∏E`, y `A,C` son las
sumas de Möbius-totient restringidas.  Para `D≥100` y primos `p>D/10`, sólo
contribuye `E={p}`, con el término explícito `R_p(D)` de la fórmula (5.8) del
paper.

### 2.1 Conjetura de dominación de la corrección

El paper define `R_max(D)` como el máximo de `∑_{p∈Q} R_p(D)` sobre conjuntos
`Q` de primos `D/10<p≤D` con `∏Q ≤ n_max(D)/2`, conservando sólo términos
positivos.  La conjetura es

```
R(n,D(n)) ≤ R_max(D(n))       para todo n par.          (2.2)
```

Verificada exhaustivamente para `n≤3·10^8` y en tests aleatorios hasta
`D=10^5`; **no probada**.

### 2.2 Envolvente de una variable

Numéricamente (paper §5.2.2):

```
B(D) + R_max(D) ≤ -1.0820088968     para 59 ≤ D ≤ 1518,
```

con el máximo en `D=95`.  Para `427≤D≤3000` el máximo es `-1.2091374134` en
`D=553`.  Si (2.2) y esta envolvente valen para todo `D≥59`, entonces

```
S(n,D(n)) = B(D(n)) + R(n,D(n))
          ≤ B(D(n)) + R_max(D(n))
          < -1,
```

que es `H3`.  Por tanto la ruta principal se reduce a:

1. probar la dominación (2.2);
2. probar la envolvente `B(D)+R_max(D)<-1` para todo `D≥59`.

---

## 3. Los dos lemas combinatorios

### 3.0 Correcciones del referee (2026-12-09)

El informe completo está en `docs/PARITY_CONSTANT_ERRATA.md`.  Resumen:

* El teorema límite (1.1), Lemma 3.1, (4.1)–(4.6), (5.1), (5.3) y (5.7) son
  correctos.
* Lemma 3.2 tiene un gap menor: la serie no es multiplicativa; falta la
  dominación \(1+\log d\le\prod(1+a\log p)\).
* (5.5) es falsa para \(n\) general (suma primos \(p\mid n\) que el lado
  izquierdo excluye).
* (5.9) es falsa para todo \(D\ge59\): \(n=510510\), \(D=59\),
  \(R=0.5034055\ldots>R_{\max}=0.3772492\ldots\).  La versión restringida a
  \(D=D(n)\) no está refutada; es la que el argumento final usa.
* “Todo \(E\) con \(|E|\ge2\) tiene \(e>D\)” es falsa:
  \(n=210012\), \(D=100\), \(E=\{3,11\}\), término \(0.174825\ldots\).
* La cota de cola firmada \(3\cdot10^{-5}\) es falsa: el máximo es
  \(1.728\cdot10^{-3}\) en \(X=1150\).  El scan cubre \(D\le1513\), no
  \(D\le10^6\).  \(n>50000\) no implica \(D\ge59\) (\(n=50626\), \(D=58\)).
  “Todo \(n\le3\cdot10^8\)” es falso para \(n\) pequeño.
* El lema de primos medios tiene gaps: \(A(x;2)\le1/12\) no está probado,
  \(11\le p\le\sqrt D\) no está cubierto, y los cross terms small–middle no
  están cubiertos.

**Progreso nuevo (2026-12-10):** `docs/MIDDLE_PRIME_RECURSION.md` da una
recursión exacta que elimina la condición `p∤f` y ataca el rango
`11≤p≤√D` que el referee marcó como no cubierto:

```
A(x;pn) = A(x;n) + (1/(p-1)) A(x/p;pn),
C(x;pn) = C(x;n) + (1/(p-1)) (log p A(x/p;pn) + C(x/p;pn)).
```

Iterándola, el término de primo medio se reduce a argumentos más pequeños
`D/p^j`; el input que queda es la cota uniforme de las sumas `p`-free
(`A(x;2)≤1/12` es el caso `n=2`, verificado numéricamente hasta `10^9`).  La
identidad está verificada numéricamente a `1e-16`; falta formalizarla en Lean.

Consecuencia: la ruta `parity-constant` **no prueba `H3`** todavía; es una
colección de identidades exactas, escaneos numéricos y lemas parciales.  `H3`
sigue abierto.
La conjetura restringida a \(D=D(n)\), \(50000<n\le3\cdot10^8\), sigue siendo
numérica y no refutada; el tail \(n>3\cdot10^8\) queda abierto.

El paper §5.2.3 descompone `P = S ∪ M ∪ L`, con
`S⊆{3,5,7}`, `M⊆[11,D/10]`, `L⊆(D/10,D]`.  Para `m∈M`, `ℓ∈L` se tiene
`mℓ>D`, así que `M` no interactúa con `L`; sólo `S` se acopla con `L`.

### 3.1 Primos medios son inofensivos

Para `S⊆[11,D/10]`, se conjetura

```
R(S,D) ≤ 0.                                             (3.1)
```

Para un primo `p>√D`, esto se reduce a

```
log(D/x)/12 + B(x) ≤ 0,     x = D/p ∈ [10, D/11],
```

y por tanto a la cota uniforme

```
B(x) ≤ -1.254        para todo x ≥ 59.                  (3.2)
```

Numéricamente `B(x)≤-1.254` para `59≤x≤2·10^7`; el límite es `-1.3203`, así
que el margen es `0.066`.  **Este es el input analítico central.**

**Caveat verificado (2026-12-09):** el término de un primo medio aislado puede
ser positivo si `n` también es divisible por `3,5,7`.  Ejemplo calculado:
`D=10^6`, `p=111119`, `n=2·3·5·7·p`; el término `R_p(D)` vale
`≈ +1.05·10^{-4}` (con `A(9;105)=1`, `C(9;105)=0`), no negativo.  Por tanto el
lema de primos medios **no es independiente**: hay que combinarlo con el
trade-off de primos pequeños.  La conjetura de dominación (2.2) sigue siendo el
enunciado exacto; la reducción a `B(x)≤-1.254` es sólo la parte sin acoplamiento
con `3,5,7`.  Esto refuerza el gate G2.

Sin embargo, la corrección **completa** para ese mismo `n` es negativa:
calculando `S(n,10^6)-B(10^6)` con el sieve exacto se obtiene
`R(23334990,10^6)≈-2.9035`.  El término positivo aislado del primo medio queda
absorbido por los términos negativos de `3,5,7`.  La dominación no se rompe en
este caso; el acoplamiento es real pero el trade-off lo compensa.

La verificación segmentada en Python (`numerics/verify_B_python.py`) da un
detalle importante: el máximo de `B(x)` para `x≥59` es

```
B(1417) = -1.254140965...,
```

es decir, el margen sobre `-1.254` es sólo `1.4·10^{-4}`.  El punto ajustado es
`x=1417`, no el rango asintótico.  Por tanto la estrategia debe ser:

* verificación finita/certificada para `59≤x≤X_0` (incluye `x=1417`);
* cota analítica para `x≥X_0`, donde el error es pequeño (`≈0.003` en `10^6`).

No se puede debilitar la constante `-1.254` sin rehacer la reducción de primos
medios; el margen es genuinamente fino.

### 3.2 Trade-off de primos pequeños

Para cada uno de los ocho subconjuntos `S⊆{3,5,7}`, hay que comprobar que

```
R(S,D) + (contribución máxima de L acoplada) ≤ R_max(D).   (3.3)
```

Es una verificación finita de 8 casos, numéricamente holgada (por ejemplo, en
`D=10^4`, `S={3,5,7}` da `-2.73` frente a `R_max=0.00648`).

---

## 4. El input analítico: `B(x) ≤ -1.254`

El paper §5.2.4 da la descomposición exacta

```
B(D) + 2C_2
  = ∑_{d≤D} h_2(d) ( I_d(D/d) + 1/d )
    + ∑_{d>D} h_2(d)/d,                                 (4.1)
```

con `h_2 = f_2 * 1`, `f_2(m)=μ(m)m/φ(m)` para `m` impar, y

```
I_d(y) = ∑_{e≤y} μ(e) log(de)/(de).
```

El segundo sumando es una cola **firmada**; numéricamente es
`≤3·10^{-5}` para `10^3≤X≤10^6`, mucho menor que la cola absoluta
(`≈0.2` en `X=10^3`).  Para el primer sumando, se parte en `d≤√D` y
`d>√D`; en `d≤√D` se usa

```
|I_d(y)+1/d| ≤ (1+log d)/d · ε(y),
ε(y) = sup_{t≥y} (|M_1(t)| + |M_2(t)+1|),
M_1(t)=∑_{e≤t} μ(e)/e,   M_2(t)=∑_{e≤t} μ(e)log(e)/e.
```

### 4.1 Corrección importante (2026-12-09): la tasa no está en la literatura

El paper escribe `ε(y)=O(y^{-1/2} log^2 y)` bajo GRH.  Una búsqueda de fuentes
primarias (subagente, PDFs abiertos; re-verificar antes de publicar) muestra
que **esa cota no es un teorema conocido**: es más fuerte que el estado del
arte condicional a RH.

Argumento decisivo: si `|M_1(t)|≤C t^{-1/2}(log t)^A`, la sumación por partes
`M(x)=xM_1(x)-∫_1^x M_1(t)dt` da `M(x)≪x^{1/2}(log x)^A`.  Pero la mejor cota
conocida bajo RH es

```
M(x) ≪ x^{1/2} exp( (log x)^{1/2} (log log x)^{5/2+ε} )
```

(Balazard–Roton 2008, mejorando Soundararajan 2009), que **no** es
`O(x^{1/2}(log x)^A)` para ningún `A` fijo.  Por tanto la cota de `ε` del
paper implica una cota de `M` mejor que la conocida; es un problema abierto,
no una consecuencia de RH/GRH.

Lo que sí está disponible:

| Cota | Fuente | Estado |
|---|---|---|
| `ε(y) ≪ 1/log y` (explícita, incondicional) | JLT 2025 Thm A.2 + Ramaré 2015 Thm 1.5 | PDFs abiertos; constante ~15 para `y≥e^{390}` |
| `M(x) ≪ x^{1/2} exp((log x)^{1/2}(log log x)^{5/2+ε})` | Balazard–Roton 2008 | RH-condicional; PDF abierto |
| `M(x) ≪ x^{1/2}(log x)^{3/2}` | Ng 2004, bajo RH + Gonek–Hejjal | condicional extra |
| `B(x)` con tasa `x^{-1/2}log^2 x` | — | **no encontrada; abierta** |

Consecuencia: la ruta “GRH ⇒ `B(x)≤-1.254` para `x≥10^6`” **no está
disponible** con la literatura actual.  El límite exacto y la descomposición
siguen siendo válidos; lo que falta es la **tasa**.  El escaneo numérico
`B(x)≤-1.254` hasta `10^9` es evidencia, no una prueba para todo `x`.

### 4.2 Las rutas reales que quedan

#### A″ (ruta principal): transferencia híbrida con `A,V` exactos

La cota de transferencia del `R2` usa las cotas `H1/H2` para todo `y`.  Si se
usan `A(y),V(y)` **exactos** hasta un cutoff `Y0` y las cotas `H1/H2` sólo para
`y>Y0`, el error baja y la desigualdad de transferencia se cumple para
`D≥Y0`.  Evidencia numérica (scan completo `scripts/hybrid_scan.py 1000000`): para
`m=1`, `Y0=5000`, `A,V` exactos hasta `5000` y cotas `H1/H2` por encima, el
máximo de `err/(H-1)` sobre `5000≤D≤10^6` es

```
0.3902152818...   en D = 5616.
```

Valores de control: `D=5000:0.0759`, `5500:0.2463`, `5616:0.3902`,
`10000:0.1760`, `100000:0.1583`, `10^6:0.1120`.  La tabla preliminar
(`0.5124`, `0.6999`, ...) venía de un código directo con una inconsistencia de
normalización; el scan por convolución es la fuente autoritativa.  El margen
es ahora `≈0.61`, no `0.30`.

Detalle completo y estrategia de prueba: `docs/HYBRID_TRANSFER.md`.

**Monotonía exacta en `m` (probada a nivel paper):** `h_m = h_1 * g_m` con
`g_m≥0`, donde `g_m(p^a)=1/(p-1)^a` para `p|m` impar y `0` en otro caso.  Por
convolución, `Err_m(D;T) ≤ ∑_{d≤D} g_m(d) Err_1(D/d;T)` y
`H_m(D)=∑ g_m(d)H_1(D/d)`.  Por tanto HTL para todo `m` se sigue de la
**desigualdad maestra ponderada**

```
∑_{d≤D} g_m(d) Err_1(D/d;T) ≤ c ∑_{d≤D} g_m(d)(H_1(D/d)-1),   (M_w)
```

`T=log D`, con `c<1`.  Para `m=1` es el HTL de `m=1` en `X=D`.  La versión
sin pesos para todo `X≤D` sería demasiado fuerte (`T/log X` crece con `D`);
la forma ponderada es la correcta.  Detalle en `docs/HYBRID_TRANSFER.md` §7.

**Reducción del caso `m=1` a una cota positiva de masa:** con
`I(R)=∑_{R<r≤2R}|h_1(r)|`, la evidencia numérica da `I(R)≤1/log²R` para
`R≥200` (`I(200)log²200≈0.831`, decreciente).  Con esa cota, el sumatorio
diádico del error da `0.296` en `D=10^6`, `0.285` en `10^8`, `0.168` en
`10^12`, `0.256` en `10^20`, todos por debajo del margen `0.3203`.  El scan
por convolución cubre `5000≤D≤10^6` con máximo `0.3902`.  Por tanto el HTL de
`m=1` se reduce a la cota positiva `I(R)≤1/log²R` (`R≥200`), mucho más
concreta que la tasa de Mertens.  Detalle en `docs/HYBRID_TRANSFER.md` §8.1.

**Lema HTL (target):** para todo `m≥1` y `D≥Y0`,

```
1 + ∑_{r≤D} |h_m(r)| ( Ṽ(D/r) + log D · Ã(D/r) ) < ∑_{r≤D} h_m(r),
```

donde `Ã(y)=|A(y)|` para `y≤Y0` y la cota `H1` para `y>Y0`, y `Ṽ` es
análogo con `H2`.  Si HTL vale, el argumento de `transfer_large` da
`S(2m,D)<-1` para todo `D≥Y0`.  Entonces `H3` se reduce a:

* chequeo finito `D<Y0` (scan/bloques),
* HTL para `D≥Y0`.

Esto **bypasea** la conjetura de dominación de la corrección y los gaps del
referee para el tail: no necesitamos probar `R(n,D)≤R_max(D)` para `D≥Y0`.
El problema restante es doble: (i) probar HTL para todo `m,D≥Y0`; (ii)
certificar el rango finito `D<Y0`, que es una computación grande pero finita.

* **A′ (subsumido por A″):** el archivo `R2` ya prueba la
  desigualdad de paridad para `D≥10^9` usando sólo `H1`/`H2` de Ramaré y `H4`.
  El escaneo cubre `n≤3·10^8`, que corresponde a `D≤1500`.  Si se extiende
  `transfer_large`/`H4` a `D≥1500` (o a un umbral `D_0` factible), `H3` queda
  cerrado sin necesidad de la tasa de `B(x)`.  Target concreto: reproducir las
  cotas de `boxed_coefficients` para `D_0=1500` y ver si las constantes
  alcanzan; si no, bajar el umbral del escaneo con bloques.

  **Obstrucción cuantitativa verificada:** la cota `combined_constant` del
  propio archivo `R2` vale `12.45` en `D=1500`, `6.94` en `10^4`, `1.55` en
  `10^6`, `0.377` en `10^8` y `0.217` en `10^9`.  El umbral `10^9` está
  forzado por esas estimaciones; bajarlo a `1500` requiere cotas de Mertens
  nuevas, no sólo recalibrar `H4`.

  **Corrección importante (2026-12-12): el umbral real es ~3155, no 10^9.**
  Un cálculo anterior con `A(y),V(y)` exactos solo hasta `1500` fallaba en
  `D=2000` (`err=0.3225375 > H-1=0.3202788`, por `0.00226`).  Pero si se
  extiende el certificado exacto hasta `3470` y se usan las cotas `H1/H2` solo
  para `y>3470`, la desigualdad de transferencia se cumple en la malla
  `D=3155,3470,5000,10^4,5·10^4,10^5` para `m=1,3,15,30030`; el peor ratio es
  `0.7365` en `D=3470, m=1`.  El fallo en `D=2000` queda **por debajo** del
  umbral y se cubre con el rango finito `1513<D<3155`.

  Nuevo target A′: probar la **transferencia híbrida** para todo `m` y
  `D≥3155`, con `A,V` exactos hasta `3470` y las cotas `H1/H2` para `y>3470`.
  Si se prueba, `H3` se reduce a:
  * el escaneo/certificado `D≤1513` (n≤3·10^8),
  * el rango finito `1513<D<3155`,
  * la transferencia híbrida `D≥3155`.
  Esto es mucho más concreto que el umbral `10^9`.
* **B′ (dominación directa):** probar la versión **restringida**
  `R(n,D(n))≤R_max(D(n))` para `50000<n≤3·10^8` (y el tail por separado), sin
  pasar por la cota uniforme de `B(x)`, usando cotas directas de `A(k;m)` y
  `C(k;m)` para `k=D/p`.  Hay que cubrir los gaps del referee
  (`PARITY_CONSTANT_ERRATA.md`): `11≤p≤√D`, la desigualdad `A(x;2)≤1/12`, y
  los cross terms small–middle como `{3,11}`.  La cota cruda `A≤1/12` es la
  que fuerza `B(x)≤-1.254`; una cota más fina de `A(k;m)` para `k` grande
  puede evitar ese cuello de botella.  El contraejemplo de acoplamiento con
  `3,5,7` (§3.1) muestra que hay que tratar el término completo.
* **C′ (nueva tasa de Mertens):** demostrar la cota `ε(y)=O(y^{-1/2}log^2 y)`
  (o una suficiente) sería un teorema nuevo más fuerte que el estado del arte
  condicional a RH.  Es la ruta más ambiciosa; sólo tiene sentido si A′/B′
  fallan.  No se presenta como disponible.

La variante A′ es la más concreta y no requiere matemática nueva profunda:
usa la maquinaria `R2` ya verificada y sólo hay que recalibrar las constantes
de `H4`/`transfer_large` para un `D_0` menor.  La variante B′ es la que más
probablemente requiere una idea nueva, pero está bien acotada por el
contraejemplo y la estructura de `A(k;m)`.

---

## 5. Verificación finita

El escaneo `scan_parity.py`/`scan_parity_fast.cs` cubre `n≤3·10^8`.  Para una
prueba formal hacen falta:

1. **Rango pequeño `D<59`:** `n` es pequeño; se puede certificar con el mismo
   método de bloques de la wiki (`finite_box`, `decide +kernel`) o con un
   certificado de intervalos.
2. **Rango `59≤D<D_0`:** si el input analítico sólo cubre `D≥D_0`, este rango
   se certifica por bloques.  Para `D_0=10^6`, el número de bloques es grande
   pero la función `B(D)+R_max(D)` es de una variable; se puede certificar con
   intervalos y `norm_num`.
3. **Rango `D≥D_0`:** lo cubre el input analítico.

El escaneo numérico existente sirve como **test de falsación** y como fuente de
los intervalos; no sustituye al certificado.

---

## 6. Ensamblaje con la reducción `R2`

Una vez probado `H3` (vía §2–§5):

1. `H1` y `H2` son los Teoremas 1.2 y 1.5 de Ramaré (2015).  Son teoremas
   publicados; en la reducción LTS pueden quedar como hipótesis verdaderas y
   no triviales, con crédito.
2. `H4` es el producto de Euler finito.  Se prueba con las cotas explícitas de
   Chebyshev/PNT que ya están en la wiki
   (`Chebyshev.theta_explicit_lower_large`, `...upper_large`) y las identidades
   locales del archivo `R2.H2.R1.H1.R1.H2.R3`.
3. Se crea una reducción LTS
   `H1_Ramaré → H2_Ramaré → Goldbach` usando `R2.main`, `H3` probado y `H4`
   probado.
4. Se compila sólo el archivo nuevo y se ejecuta `tools/oma.sh check` una vez.

### 6.1 Lo que ya está formalizado en `R2` (no hay que rehacerlo)

El núcleo algebraico de la descomposición de `parity-constant` ya está
kernel-checked en el archivo `R2.H2.R1.H1.R1.H2.R3.lean`:

| Paper `parity_constant.md` | Declaración Lean en `R2` | Estado |
|---|---|---|
| `f_n = h_n * μ` (conv. de Dirichlet) | `mobius_factorization` (959473) | probado |
| Regla del producto logarítmico | `log_product_rule` (959470) | probado |
| Identidad de hipérbola de Ramaré | `ramare_hyperbola` (959474) | probado |
| `h_n` multiplicativa y factores locales | `special_multiplicative` (959510) | probado |
| Valores en potencias de primos (Lemma 3.1) | `special_powers` (959511) | probado |
| Producto de Euler local `F * ζ` | `local_factor` (959476) | probado |
| Producto de Euler finito sobre divisores | `divisor_euler` (959509) | probado |
| Cotas de los coeficientes en caja | `boxed_coefficients` (959512) | probado |

Las declaraciones de `R2` usan la normalización `h(r)/r` (dividen por `r`); la
identidad del paper se recupera multiplicando por `r`.  No es una diferencia
matemática, pero hay que tenerla en cuenta al citar los lemas: `mobius_factorization`
prueba `h * (μ/id) = f`, que es equivalente a `f_n = h_n * μ` tras multiplicar
por `id`.

Además, el repo `one-turn-program` tiene ahora su propia copia adaptada y
verificada de esos tres lemas en `OneTurn/ParityConstant.lean`
(`local_factor`, `special_multiplicative`, `special_powers`), con axiomas
estándar.  Así el núcleo algebraico no depende del archivo LTS.

Por tanto la parte algebraica de la fórmula exacta y de la descomposición
`S=B+R` **ya está verificada en Lean** (con la notación de `R2`).  Lo que falta
no es reescribir esos lemas, sino:

* la parte analítica del límite (PNT: `∑ μ(e)/e → 0`,
  `∑ μ(e)log e/e → -1`), que no está en Mathlib;
* la cota explícita `B(x) ≤ -1.254`;
* la dominación de la corrección y la envolvente;
* `H4` y el ensamblaje final.

Esto reduce el trabajo formal pendiente de "formalizar toda la fórmula" a
"formalizar la cola analítica y el certificado finito", que es mucho más
acotado.  Si se quiere evitar el PNT en Lean, la ruta `R2` puede usar `H1`/`H2`
de Ramaré directamente (como ya hace `transfer_large`) y dejar la fórmula
exacta como guía paper-level.

Si se quiere Goldbach incondicional en Lean, falta formalizar `H1`/`H2`
(Ramaré).  Es un proyecto separado, pero la reducción ya sería un avance
verificado.

### 6.2 Auditoría de Mathlib (2026-12-09)

Se revisó el Mathlib pinneado (`leanprover/lean4:v4.33.1`) para la parte
analítica de la fórmula (1.1).  Resultado:

* **No hay PNT ni Mertens en Mathlib.**  No existe `∑ μ(n)/n → 0`,
  `∑ μ(n) log n/n → -1`, ni cotas de la función de Mertens.  El único
  “Mertens” es el lema de Dedekind–Mertens de contenido de polinomios.
* **Sí hay** productos de Euler (`EulerProduct.Basic`,
  `IsMultiplicative.eulerProduct*`), `ArithmeticFunction.μ/ζ`, inversión de
  Möbius, convolución con `ζ`, convergencia dominada de Tannery
  (`tendsto_tsum_of_dominated_convergence`), y cotas explícitas de Chebyshev
  (`Chebyshev.theta_le_log4_mul_x`, `psi_le`, `theta_ge`, etc.).
* **No hay** PNT (`ψ ~ x`, `π ~ x/log x`); sólo cotas tipo Chebyshev.
* La identidad `1/φ(d) = (1/d)∑_{e|d} μ(e)^2/φ(e)` no estaba empaquetada en
  Mathlib; ahora está formalizada en `OneTurn/TotientMoebius.lean`
  (`sum_moebius_sq_div_totient`, `g_zeta_eq_h`), con axiomas estándar.

Consecuencia: la fórmula exacta (1.1) **no se puede probar en Lean sólo con
Mathlib**; requiere PNT/Mertens, que no está formalizado.  Por eso la ruta `R2`
toma `H1`/`H2` de Ramaré como hipótesis: evita el PNT y ya tiene la parte
algebraica (factores locales) formalizada en `OneTurn/ParityConstant.lean`.
La fórmula (1.1) queda como guía paper-level y como objetivo de una
formalización futura del PNT, no como un paso bloqueante de la reducción.

---

## 7. Track B: one-turn / Chowla (activos verificados, no ruta principal)

Los ocho archivos Lean y `CHOWLA_OBSTRUCTION.md` forman un track independiente:

* Lean verificado: cojín armónico, núcleo afín, proyección de caracteres
  impares, inyección al grupo de Alpöge.
* Paper-level: bajo RH, `one-turn ⇔ L(1/2,χ)≠0` para `q>97`.
* Consecuencia: el one-turn no es un atajo a Goldbach; contiene Chowla
  cuadrático.  Este track se conserva como resultado estructural y como
  infraestructura para el Track C, pero **no** es la ruta principal.

El intento de adaptar el grupo de Alpöge al toro `U(1)^r` está obstruido por el
rango `r ~ x^5` (docs/PARITY_BREAKING.md §3.12); no se reintenta sin una idea
nueva para el rango.

---

## 8. Track C: segundo momento de Bombieri–Vinogradov

La wiki tiene una reducción kernel-checked de BV a:

* `H1` pointwise GRH-strength (disponible desde la GRH verificada);
* `H2` segundo momento de large sieve:
  ```
  ∑_{d≤k} d·P(x,d) ≤ C (log(xk))^3 (x + x^{5/6}k + x^{1/2}k^2).
  ```

Plan:

1. Probar `H2` con el large sieve y Vaughan (los lemas
   `BombieriVinogradov.*` de la wiki contienen el bookkeeping).
2. Adaptar el promedio sobre conductores `d≤k` al promedio sobre caracteres
   impares de un `N` fijo, usando `OneTurn/LiuLiuProjection.lean`.
3. Si la adaptación funciona, se obtiene una segunda vía a `S` y a Goldbach.

Es un track paralelo; no bloquea la ruta principal.

### 8.1 Track D: R3 / Hardy–Littlewood (verificado 2026-12-09)

El step `GoldbachConjecture.goldbach.R3.H1.R2.H2` fue probado el 2026-12-09
(PR #200841).  Su enunciado es `S(n) ≥ 1.32` para todo `n` par positivo, con

```
S(n) = 1.3203236316 *
  ∏_{p | n, p > 2} (p-1)/(p-2).
```

La prueba es correcta: cada factor es `>1`, el producto es `≥1`, y
`1.3203236316 > 1.32`.  Reproducida independientemente en
`OneTurn/SingularSeries.lean` (`OneTurn.SingularSeries.singular_series_ge`),
con axiomas estándar.  Es la parte fácil de la reducción `R3`:

* `H1`: asintótica cuantitativa de Hardy–Littlewood
  `|T(n) - n S(n)| ≤ n/100` para `n > 10^8`; en la nota del padre es
  condicional a GRH + Ratios Conjecture `RC_D` (Gou–Wang–Xu).
* `H2`: serie singular `S(n) ≥ 1.32`; **probado** (este step).
* `H3`: chequeo finito `T(n) > 3n/10` para `50000 < n ≤ 10^8`; abierto.

El step `H2` **no** ayuda a los gaps actuales de `R2`/`parity-constant`
(`A(x;2)≤1/12`, primos medios, dominación de la corrección, tasa de Mertens):
esos usan `S(n,D)`, no la serie singular de Hardy–Littlewood.  Pero es un
ingrediente correcto del Track D, y si algún día se prueban `H1` (RC_D) y `H3`,
la ruta `R3` sería una vía paralela a Goldbach.  Estado: Track D abierto,
`H2` proved, `H1`/`H3` abiertos.

---

## 9. Go/no-go y falsación

| Gate | Criterio | Si falla |
|---|---|---|
| G0 | Tasa de Mertens `ε(y)=O(y^{-1/2}log^2 y)` | Es una cota nueva más fuerte que el estado del arte; sólo ruta C′ |
| G1 | A′: extender `transfer_large`/`H4` a `D_0≤1500` | Bajar `D_0` con bloques; o pasar a B′ |
| G2 | B′: dominación directa `R(n,D)≤R_max(D)` sin `B(x)` uniforme | Reforzar cotas de `A(k;m)`; tratar el acoplamiento `3,5,7` |
| G3 | Trade-off de 8 casos (3.3) | Verificación finita más fina |
| G4 | Envolvente `B(D)+R_max(D)<-1` para `D≥59` | Certificado de intervalos en una variable |
| G5 | `H3` formalizado en Lean | Reducción LTS con `H3` como hipótesis (no cierra Goldbach) |
| G6 | `H4` + ensamblaje | Reducción con `H4` como hipótesis |

El orden de prioridad es **G1 > G2 > G4 > G3 > G5 > G6**.  G0 no es un gate
operativo: es la ruta de investigación a largo plazo si G1/G2 fallan.

Tests de falsación:

* Ejecutar `scan_parity.py` hasta `3·10^8` y comparar el mínimo.
* Buscar violaciones de (2.2) para `n>3·10^8` con `D` grande y primos
  pequeños; el paper ya hizo tests aleatorios hasta `D=10^5`.
* Comprobar `B(x)≤-1.254` en el mayor rango posible (ya hasta `10^9`).
* Comprobar el trade-off de los 8 casos para `D` en una malla amplia.
* Comprobar numéricamente las cotas de `H4`/`boxed_coefficients` para
  `D_0=1500, 10^4, 10^5` y ver a partir de qué `D_0` se cumplen.

---

## 10. Estado honesto

* La fórmula exacta del límite y la descomposición `S=B+R` están probadas a
  nivel paper (PNT); no están en Lean.
* **La tasa `ε(y)=O(y^{-1/2}log^2 y)` no está en la literatura**; es más
  fuerte que el estado del arte condicional a RH.  El paper la usaba como si
  fuera un teorema; queda corregido en §4.1.
* La cota `B(x)≤-1.254` está verificada numéricamente hasta `10^9`, con el
  máximo en `x=1417` (margen `1.41·10^{-4}`).  Es evidencia, no prueba para
  todo `x`.
* La dominación de la corrección (2.2) y la envolvente siguen abiertas.
* **El referee encontró errores en la mitad Goldbach del paper
  `parity-constant`** (ver `docs/PARITY_CONSTANT_ERRATA.md`): (5.9) es falsa
  para todo `D≥59` (`n=510510`, `D=59`: `R=0.5034>R_max=0.3772`), (5.5) es
  falsa para `n` general, el lema de primos medios tiene gaps (`p≤√D`,
  `A≤1/12`, cross terms small–middle), y el scan cubre `D≤1513`, no `D≤10^6`.
  Por tanto la ruta `parity-constant` **no prueba `H3`**; la conjetura
  restringida a `D=D(n)` sigue abierta y es numérica, no probada.
* La reducción `R2` es kernel-checked; `H4` es una **hipótesis analítica
  abierta, no falsa**.  Para `m=1`, el factor `p=2` es `2`, así que
  `E(w)=2C_2=1.3203236...>1.31`; el `main` es condicional a `H4`, no vacuo.
  La falsa alarma del factor `2` queda retractada.
* Goldbach sigue abierto.  La ruta principal sigue siendo
  `R2`/`parity-constant`; el **Track C** (Bombieri–Vinogradov → Li–Liu `S`) es
  paralelo.  La prioridad es A′ (extender `transfer_large`/`H4` a `D_0≤1500`)
  o B′ (dominación directa con cotas finas de `A(k;m)`).
* La ruta C′ (nueva tasa de Mertens) es un teorema nuevo, no una consecuencia
  de RH; sólo tiene sentido si A′/B′ fallan.

El objetivo del plan es producir una cadena verificada que termine en Goldbach.
La prioridad actual es: (1) A′/B′ para `H3`; (2) Track C (BV → Li–Liu).  La
matemática nueva necesaria sigue siendo la dominación de la corrección o el
segundo momento de BV; ambas tienen un enunciado preciso y datos numéricos que
las hacen falsables.

---

## 11. Criterios de éxito

| Hito | Entregable | Verificación |
|---|---|---|
| H1 | Prueba paper-level de `B(x) ≤ -1.254` para `x ≥ X_0` | Proofread + scripts numéricos |
| H2 | Prueba paper-level de primos medios inofensivos | Reduce a H1 + álgebra |
| H3 | Prueba paper-level del trade-off de 8 casos | Verificación finita certificada |
| H4 | Prueba paper-level de `B(D)+R_max(D)<-1` | Cálculo de una variable + intervalos |
| H5 | Prueba paper-level de `S(n,D(n))<-1` para todo `n` par grande | H1–H4 + R2 |
| H6 | Formalización Lean de `H3` | `lake env lean -j 1`, axiomas estándar |
| H7 | `H4` formalizado y ensamblaje `R2` | `tools/oma.sh check` |
| H8 | `H1`/`H2` de Ramaré formalizados | Goldbach incondicional en Lean |

El orden no es rígido: H6 puede empezar con la fórmula exacta (1.1) y la
descomposición `S=B+R`, que son las piezas más autocontenidas.  H8 es el
proyecto más largo y no bloquea H5/H7: la reducción LTS puede dejar `H1`/`H2`
como hipótesis publicadas.

**Criterio de falsación:** si aparece un `n` con `S(n,D(n)) ≥ -1`, o una
violación de `R(n,D(n)) ≤ R_max(D(n))`, o un `x` con `B(x) > -1.254` en el rango
relevante, el plan se detiene y se revisa la descomposición.  Los scripts
`scan_parity.py`, `verify_limit.py` y `verify_general.py` son los tests
inmediatos.
