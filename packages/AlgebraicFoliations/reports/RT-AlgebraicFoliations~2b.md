<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26758#issuecomment-7490985483 -->
Red team round 2 pass b (claude) of e744901

Verdict: accepted

**Source independence:** 11 passages compared with 8 sources (the route of 3.1 and its two Checks against brownKuan1972 Theorem 6 and Examples 2, 3; the Checks of 2.2 and the route of 2.3 against seidenberg1966 §§4–5; 9.5 (a) and (iii) against araujoDruel2013 Lemma 2.7 and cascSpicer2025 §2.2; the definitions of 9.6 against rebeloReis §1 and matteiMoussu1980 p. 498; 11.2 against cascSpicer2021 Definition 2.2; 10.1 against saito1980 (1.1); 6.1 against stacksDivisors 31.11), none shared beyond formulas, standard names and the hypotheses of a lemma; largest share druel2021, 15 of 128 locators; contents compared with druel2021 (its §§2–5): independent, Layers 7–11 meet its §§3–5 in five places and not in a run.

**Research link:** Layers 7–11 are the definitions and first lemmas of the minimal model programme of foliated varieties (McQuillan 2008; Cascini–Spicer 2021 and 2025; Druel 2021); Layers 1–3 are Seidenberg 1966 and Brown–Kuan 1972; Layers 4–5 the formal part of Martinet 1981; Layer 10 is Saito 1980. Rests on the README's citations and the texts read.

No finding (P1 or P2) in this second pass. Three small corrections and one format note, none
blocking. Every correction and note of the first round is repaired at this head, and the repairs
introduced no false statement; one sentence added by the repair (the imperfect-field Check of 10.2)
is the subject of C02.

## Round 1, item by item

Pass a.

- C01 (the denominator in the route of 2.3 must clear mixed monomials): repaired. 2.3, lines
  347–352, now takes nonzero `d_0, …, d_{i−1}` with `d_0αⁿ ∈ A`, `d_j(δ_jα)ⁿ ∈ A` and
  `d' = d_0 ⋯ d_{i−1}`, "so that `d'·m ∈ A` for every monomial `m`". Recomputed: each term of the
  expansion is an integer times `τ_δ(d'αᵃ)·(d'm)·t^e`, and the coefficient of `t^{in}` is
  `d'²(δ_iα)ⁿ`.
- C02 (the cone example argued about the wrong ring): repaired. Layer 3, Examples, lines 439–443:
  "no derivation `D` of the completion `Ô` at the vertex has `D(x)` a unit for an `x` in its
  maximal ideal", by the splitting argument; 9.3 is cited only for the coordinate ring.
- C03 (a second part written as if it existed): repaired. Lines 1370–1373 ("would build on",
  "would start from") and 1418–1419 ("is outside this roadmap; a second part … would contain").
- N01: repaired, line 477 ("For a field `k`, `R = k⟦x⟧`"). N02: repaired, lines 308–310 and
  349–352 use the exponent `n`. N03: repaired, line 1021 ("integral and locally of finite type
  over `k`").

Pass b.

- C01 (11.2 against pairs): repaired. Lines 1318–1321: the log terminal and log canonical
  conditions "are the klt and lc inequalities `a > −1`, `a ≥ −1` of §9.10a, which that section
  imposes on every prime divisor of every normal birational model and this one on the exceptional
  divisors only; the terminal and canonical conditions have no counterpart in §9.10a". The cited
  section, read again, defines klt and lc only, "exceptional or not". The added Check (lines
  1332–1334) holds: `a(E) = 1 − 1 = 0` on the blow-up of a point of the line, and
  `a(V(x); 𝔸², V(x)) = −1`.
- C02 (three hypotheses): repaired in two parts, answered in the third.
  Saito's criterion now asks for a perfect field (10.2, lines 1181–1192, and
  `free_logDerivations_iff` with `[PerfectField k]`); I recomputed the route in characteristic `p`
  (below) and it holds. 3.1 and 3.2 no longer ask for a Noetherian ring (lines 377–378, 420–421);
  I checked the whole route without it (below), including the claim that `O_1` is complete for
  `m ∩ O_1`, and the rewritten non-zero-divisor step (lines 399–401). The field in 9.3 is kept
  because the Lie derivative is taken from NashBlowups §4.2, whose Conventions take `k` a field
  (that README, line 74): the reason is right.
- C03: as pass a, C03. C04: as pass a, C01.
- N01: repaired, lines 1178–1180; LogCalabiYauPairs §7.8 does define `T_Y(−log D)` as the dual of
  `Ω¹_Y(log D)`. N02: repaired, line 398 ("char `k ≠ 2`"); `O_1 = k⟦y + x²⟧`, coefficient `−1`
  against `τ_x(δ_2 y) = 1`. N03: repaired, line 1143.

## C01 — The docstring says the libraries have no submodules of a sheaf of modules; Mathlib has them

The module docstring of `Suggested.lean` (lines 36–38) gives as the reason the birational
description of 7.3 cannot be stated that "neither library has quasi-coherent submodules of a sheaf
of modules on a scheme with their saturation". An implementer who believes it will build a new
carrier for the subsheaves of Layer 6. The pinned Mathlib has `SheafOfModules.Submodule` (file
`Mathlib/Algebra/Category/ModuleCat/Sheaf/Submodule.lean`: a submodule of the underlying presheaf
with local membership, with its complete lattice structure and `toSheafOfModules`) and
`SheafOfModules.IsQuasicoherent`; Tau Ceti adds `TauCeti.SheafOfModules.liftToSubmodule` and
`TauCeti.SheafOfModules.Submodule.homOfLE` on top of it. What is missing at the pins is narrower:
the saturation, the bracket on the sections of `SheafOfModules.dual` of the differentials, and the
identification of the generic stalk of that dual with `Der_k(K)` (7.1 plans it;
`TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv` is for the differentials, not
their dual). I agree that 7.3 is not statable without a long encoding, so the conclusion stands;
the sentence would say which three things are missing, and the *Needs* line of 6.1 (line 655,
"Tau Ceti `SheafOfModules` API") would name Mathlib's `SheafOfModules.Submodule` as the carrier of
"quasi-coherent submodule `F ⊆ E`".

## C02 — The imperfect-field example does not refute the equivalence of Saito's criterion, only its last clause

The third Check of 10.2 (lines 1209–1211) and the docstring of `free_logDerivations_iff` (lines
213–216) offer `k = 𝔽_p(s)`, `h = x^p − s` in `k[x]_{(h)}` as the reason the criterion needs a
perfect field: the logarithmic derivations are free on `d/dx`, "with determinant `1`, not a unit
times `h`". But the equivalence as stated holds in this example. Every derivation is logarithmic
there (`d/dx(h) = 0`), so `v = h·d/dx` is a logarithmic derivation whose coefficient "matrix" is
`(h)`, of determinant `h`: the right-hand side is true, and so is the left. What fails is the
clause after the equivalence in the README ("and then they form a basis": `h·d/dx` does not span),
and the last item of 10.1. A reader of the Lean file, which has the equivalence without that
clause, is told by the docstring that this example shows why `[PerfectField k]` is there, and it
does not. The smallest change: in the Check and the docstring say that over `𝔽_p(s)` the
derivation `h·d/dx` has determinant `h` and is not a basis, so the clause "and then they form a
basis" needs `k` perfect. I found no example over an imperfect field refuting the bare
equivalence (see the question below).

## C03 — `free_logDerivations_iff` omits the clause "and then they form a basis" that 10.2 states

10.2 (lines 1184–1186) states Saito's criterion as: free iff there are `n` logarithmic derivations
with determinant a unit times `h`, "and then they form a basis". The Lean statement (lines
221–223) has the equivalence only. The omitted clause is the part of the criterion that is used
(to show that given fields, such as the Euler and Hamiltonian fields of the cusp, are a basis), and
it is the part the route proves by Cramer's rule; it is also the clause that the hypothesis on `k`
is shown to be needed for (C02). The statement would agree with the README with one more
conjunct, for instance: for every `v` with all `v i ∈ logDerivations h` and determinant associated
to `h`, `Submodule.span O (Set.range v) = logDerivations h`. Tested on the instances of C02: over a
perfect field with `h = x`, `v = x·d/dx` spans; over `𝔽_p(s)` the conjunct fails for `h·d/dx`, as
it should outside the hypothesis.

## N01 — "by the first item" in 5.2 refers to the bracket formula, and the commutation needs the resonance condition too

In 5.2 (line 609) "the two commute by the first item": the first item computes
`[S, x^P ∂/∂x_i]`, and the bracket vanishes because the monomials of `N` are resonant, which is the
hypothesis on `N`. "by the first item, `N` being a sum of resonant fields" would say it.

## Questions for the author

- Is the equivalence of `free_logDerivations_iff`, without the basis clause, false over some
  imperfect field? In `k[x]_{(h)}`, `h = x^p − s`, it is true (C02), and for
  `h = (x^p − s)·g` with `g` the generic arrangement of four planes in three further variables both
  sides are false (the determinants of four logarithmic fields lie in `g·J` with `J ⊆ (y, z, w)`).
  I could not decide the general case, so I raise no remark on `[PerfectField k]` itself.

## The adversarial pass: `Suggested.lean`

Twelve declarations, no `variable` block, so each signature carries its own binders; the elaborated
types recorded for this head were compared with the README statements. No Lean was run in this
pass.

| Declaration (README section; context) | Instances tried | Values computed | Result |
|---|---|---|---|
| `IsHigherDerivationStable` (1.1; `CommRing A`) | Taylor on `𝔽_p[x]`, `(x^p)`; `ℚ[x]`, exponential of `d/dx`, `(x²)` | `(x + t)^p = x^p + t^p`, coefficient `1 ∉ (x^p)`; coefficient of `t` in `(x + t)²` is `2x ∉ (x²)` | real body, separates |
| `stable_associatedPrimes_and_primaryDecomposition` (1.4; Noetherian; `Submodule.associatedPrimes`, the radical-of-colon primes) | zero ring; `I = ⊤`; `(x², xy)`, `D = x∂_x + (x + y)∂_y`; `(x^p)` with Taylor | `⊤`: no prime, `t = ∅` with `inf ∅ = ⊤`; `D(x²) = 2x²`, `D(xy) = 2xy + x²`; `Q_i = (I + P_iⁿ)^{A∖P_i}` gives `(x)`, `(x, y)²`; `(x², y)` unstable since `D(y) = x + y`; Taylor: hypothesis fails | true; existence is the right quantifier |
| `derivation_mem_completeIntegralClosure` (2.1; domain, `Algebra ℚ A`, `D` a `ℤ`-derivation of `K`) | `A = K`; cusp, `D = t d/dt`, `α = t`, `d = t²`; `y^p = x^p + x^{p+1}` | `d·E(d)(Eα − α)ⁿ = Σ ± binom(n, j)(dα^{n−j})·E(dαʲ)`, coefficient of `tⁿ` is `d²(Dα)ⁿ`; cusp: `t⁴·tⁿ ∈ A`; char `p`: `D(y/x) = 1/x` not integral, excluded | true; `ℚ` used |
| `higherDerivation_mem_completeIntegralClosure` (2.3) | `n = 0` (identity); `i = 2` on the cusp | coefficient of `t^{in}` is `d'²(δ_iα)ⁿ` with `d' = d_0 ⋯ d_{i−1}`; `d' = t⁴`, `t⁸(t/2)ⁿ ∈ A` | true |
| `exists_powerSeries_equiv_of_higherDerivation` (3.1; local, `IsAdicComplete m`, not Noetherian) | `x = 0` (excluded: `δ_1(0) = 0` is no unit); `k⟦x, y⟧` with `τ(x) = x + t`, `τ(y) = y + t²`; `R⟦x⟧`, `R = k ⊕ V`, `V² = 0`, `dim V = ∞` | `τ_x(a) = a(0, y + x²)`, `O_1 = k⟦y + x²⟧`; `ker τ_x = xO` and `τ_x(b) ∈ xO ⇒ b ∈ xO ⇒ τ_x(b) = 0`, so `O_1 ∩ xO = 0`; `τ_x(mʲ) = (m ∩ O_1)ʲ`, so `mʲ ∩ O_1 = (m ∩ O_1)ʲ` and `O_1` is complete; non-Noetherian `R⟦x⟧`: `O_1 = R` | true without Noetherian |
| `exists_powerSeries_equiv_ker_derivation` (3.2; `Algebra ℚ O`) | `(1 + x)∂_y`, parameter `y`; Brown–Kuan Example 2 | `D'(τ_x a) = Σ[−(−x)^{i−1}D'ⁱa/(i−1)! + (−x)ⁱD'^{i+1}a/i!] = 0`; `ker = k⟦x⟧`; char `q`: `a_0^q a_q = 1` with `a_0 ∈ m` | true; `ℚ` used |
| `existsUnique_formalJordanDecomposition` (4.4; perfect `k`, Noetherian, residue field `k`) | `j = 0`; `(x + y)∂_x + y∂_y`; `x∂_x + (2y + x²)∂_y` in char 0 and 2; `x²∂_x` | `j = 0`: zero module, both conditions hold; `[x∂_x + 2y∂_y, x²∂_y] = (2 − 2)x²∂_y = 0`; uniqueness: on each `O/mʲ` commuting semisimple and nilpotent with sum `D_j` are the Jordan–Chevalley parts, and `⋂ mʲ = 0` | true |
| `coefficientJacobian` (4.2) | `y∂_x`; `x∂_x + (2y + x²)∂_y` | entry (row `x`, column `y`) `= 1`, matrix of `D̄` is its transpose; `diag(1, 2)` | as README |
| `exists_formalCoordinates_poincareDulac` (5.2; perfect `k`, charpoly splits) | `n = 0`; `P = 0`; wrong model `μ = 0`, `N = D`; `λ = (1, 2), (1, −1), (1, 1)`; `ℝ`, rotation | `P = 0` would force `μ_i = 0` but `N = φ⁻¹Dφ − S` preserves `m`, so that coefficient is `0`; wrong model excluded by nilpotency of the Jacobian of `N` unless `D̄` is nilpotent; resonances `x²∂_y`; `(xy)^m x∂_x`, `(xy)^m y∂_y`; char `p`: `x^{p+1}∂_x`; rotation: charpoly `X² + 1` does not split | true |
| `fittingIdeal_kaehlerDifferential_stable` (9.3; field, finite type) | cusp in char 0, 2, 3; `𝔽_p[x]/(x^p)`; index `j > n` | `(x², y)`, `(x²)`, `(y)`; `Fitt_0 = 0`; `D̃(∇f) = ∇(D̃f) − G∇f`, so a minor differentiates to minors of relation columns plus the first-order term of `det((1 + εG)M)`, a combination of minors by Cauchy–Binet; `n − j = 0` in ℕ gives the unit ideal | true in every characteristic |
| `logDerivations` (10.1) | `h = xy`; variant `∂h = 0` | `x∂_x(xy) = xy`; `∂_x(xy) = y ∉ (xy)` | real body |
| `free_logDerivations_iff` (10.2; perfect `k`, local, essentially of finite type, formally smooth, `h ≠ 0`, `(h)` radical) | `O = k(x)`; `k[x, y]_{(x)}`, `h = x`; `h` a unit; char 2 and 3 cusps; `h = x²` (excluded); `𝔽_p(s)`, `x^p − s` (excluded) | field: `det b = 1 ∼ h`; DVR: basis `x∂_x, ∂_y`, `det = x`; cusps: `h∂_x, ∂_y` and `∂_x, h∂_y`, `det = h`; `x²`: free on `x d/dx` and `x² d/dx` has determinant `x²`, both sides true; imperfect: `h d/dx` has determinant `h`, both sides true | true; see C02, C03 |

## The adversarial pass: README targets

All 42 numbered sections and the twelve Examples paragraphs were read line by line and every Check
recomputed. Rows whose computation is more than inspection:

| Statement | Computed | Result |
|---|---|---|
| Conventions, bracket and linear part | `[∂_x, x∂_x](x) = 1`; `y∂_x`: matrix of `D̄` is `[[0,0],[1,0]]`, Jacobian `[[0,1],[0,0]]` | true |
| Conventions, `K_F` | `∂_x = −u²∂_u`, `div θ = 2[∞]`; sections of `det F` are `fθ` with `div f + div θ ≥ 0` | true |
| 0.1 | `aD(y) = D(ya) − yD(a)`; `s²D(a) = sD(sa) − saD(s)`; `Derivation.liftQuotient` takes a derivation into a module killing `I`, as used | true |
| 1.2 saturation, colon | `sδ_n(a) = δ_n(sa) − Σ_{i≥1} δ_i(s)δ_{n−i}(a)`; `δ_n(y)a = δ_n(ya) − Σ_{i<n} δ_i(y)δ_{n−i}(a)` | true |
| 1.3 | zero divisors of `(A/q)⟦t⟧` lie in `N⟦t⟧`, and `N⟦t⟧^m ⊆ N^m⟦t⟧ = 0` | true |
| 2.2 Checks | `(y/x)^p = 1 + x`; conductor `t²k[t]`; char 2: `D(t²) = 0`, `D(t³) = 1` | true |
| 3.1 Check, Example 2 | `i·a_i = 0`, then coefficient of `y^q` in `x^q(1 + x)`: `a_0^q a_q = 1` | true |
| 4.3 | `(D − λ − μ)ⁿ(ab) = Σ binom(n, i)(D − λ)ⁱa·(D − μ)^{n−i}b`; `D²(x²) = 4x² ≠ 2x²` | true |
| Layer 4 Examples | `D(y + x²) = 3(y + x²)`; char 3 weights `(1, 0)`: `xy∂_x`, `y²∂_y`; char 5: `y²∂_x` | true |
| 6.1 Checks | `O²/O(x, y) ≅ (x, y)` by `(a, b) ↦ ay − bx` | true |
| 7.1 Check | `t⁻¹A ∩ t⁻²A = (kt⁻¹ + tk[t]) ∩ (kt⁻² + k[t]) = tk[t]` | true |
| 7.5 toric Check | dual basis `(n + 1, −1)`, `(−n, 1)`; `uv = x`, `uⁿv^{n+1} = y`; Jacobian `(n + 1)uⁿv^{n+1} − nuⁿv^{n+1}` | true |
| 8.1 | `dω(∂_x, ∂_y) = 1` for `x dy`; `ω ∧ dω = dz ∧ dx ∧ dy` for `dz − y dx` | true |
| 8.3 | at a codimension-one point `(∧^q Ω)/torsion = ∧^q(Ω/torsion)`, so the saturation of `∧^q W` is `det N*_F` | true |
| 9.1 third item | `dπ, dy_i` generate `Ω_{O_{X,D}/k}` and are `n` generators of a module of rank `n` | true |
| 9.5 (c), (d) | a `k`-derivation of a finite separable `κ(x)` is zero; `∂(A) ⊆ J`, so `∂(√J) ⊆ √J` | true |
| 9.6 | Seidenberg-reduced implies Mattei–Moussu-reduced, cases `μ_j = 0` and `μ_j ≠ 0` | true |
| 10.1 | `∂h ≡ ∂(h_i)∏_{j≠i} h_j mod h_i`; `xy·d(dx/y) = (x/y)dx ∧ dy`; `h·d(1/h) = −dh/h = 0` over `𝔽_p(s)` | true |
| 10.2 | `E(h) = 6h`, `H(h) = 0`, `det = −6h`; char 2: `∂_x h = x²`, `∂_y h = 0` | true; see C02 |
| 10.4 | `f∂(h_i) ∈ (h_i)` iff `h_i ∣ f` when `∂(h_i) ∉ (h_i)` | true |
| 11.1 Checks | `∂_x ∧ ∂_y = x⁻¹∂_x ∧ ∂_t`; `(x∂_x − y∂_y)(y/x) = −2t`; `a = 1, −1, 0` | true |
| 11.3 Check | `K_G = p^*K_F − E`, `Γ = E`, `a(E, G, Γ) = −1` | true |

Dependency check of the README against the merge order:

    depcheck: 48 roadmaps, 217 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Headline theorems and padding

The Summary names four results. Three are stated (`stable_associatedPrimes_and_primaryDecomposition`;
`derivation_mem_completeIntegralClosure` with `higherDerivation_mem_completeIntegralClosure`;
`existsUnique_formalJordanDecomposition` with `exists_formalCoordinates_poincareDulac`), together
with the splitting theorem, Zariski's lemma, the stability of Fitting ideals and Saito's criterion.
The fourth (the birational description, with the integrability criterion and the conormal and
twisted-form correspondences) and the discrepancies of Layer 11 are named in the module docstring
as not statable. I agree for each: no de Rham differential on exterior powers of Kähler
differentials at either pin, no saturation, no bracket on sections of the dual of the
differentials (C01 corrects the reason given, not the conclusion). No declaration is padding: the
three definitions are used by the theorems, and none of the nine theorems follows from one
library lemma.

## Verified sound

- Declarations read: 12 of 12 (3 definitions with real bodies, 9 theorems with `sorry`); one
  `import Mathlib` and one Tau Ceti module that exists at the pin
  (`TauCeti/RingTheory/FittingIdeal/Basic.lean`); no `set_option`, no `lemma`, no sorry'd data, no
  placeholder, no process words or pull-request numbers in either file.
- Targets read: 42 of 42, with Conventions, Scope and the supplier contracts; Checks recomputed: all
  (88), none false, none vacuous.
- Locators opened in the texts in this pass: 31 in 9 sources (brownKuan1972: Lemma 1, Theorem 1,
  Theorem 5 and its Corollary, Examples 2 and 3, Theorem 6, Corollary 1, printed pages 402–403 and
  412–413; seidenberg1966 §§3–5; matteiMoussu1980 p. 498; cascSpicer2021 Definition 2.2;
  cascSpicer2025 §2.2 and Lemma 2.1; araujoDruel2013 Lemma 2.7; rebeloReis §1; saito1980 (1.1);
  stacksDivisors Definition 31.11.2, Lemmas 31.11.3, 31.11.12, 31.33.2, Definition 31.12.1). The
  rest stand on the first round's reading.
- Sibling citations checked: 16 roadmaps, 26 sections, each located under its number at the head
  named; the cited content was read in JetSchemesAndArcSpaces §0.2,
  MultiplierIdealsOfPairsAndPointSeparation §9.10a, DiophantineApproximationAndTranscendence §§5.4
  and 5.6, K3Surfaces §0.2, AlgebraicModuliForArithmeticGeometry §9.10, NashBlowups §4.2,
  LogCalabiYauPairs §§1.2 and 7.8 and SchemeAndStackFoundations §0.6, and the others stand on the
  first round's reading. The sections:
  JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2 (`existsUnique_subst_inverse_iff`)
  and LogCalabiYauPairs §§1.2, 7.8 at their open heads; on main NashBlowups §§4.2–4.4,
  DiophantineApproximationAndTranscendence §§5.4, 5.6 (`lieDerivativeOneForm_eq_cartan`,
  `lieDerivativeOneForm_evaluate`), FormalLaurentPuiseux §§1.4, 1.6, SchemeAndStackFoundations
  §§0.6, 0.30, 3.4, 4.17, PurityForFlatCohomology §7.4, DynamicalDegreesOfRationalMaps §1.1,
  AlgebraicModuliForArithmeticGeometry §9.10, CrystallineCohomology §CR.5.1,
  AlgebraicModuliForArithmeticGeometryPartII §0.7, MultiplierIdealsOfPairsAndPointSeparation
  §9.10a, K3Surfaces §0.2, PCurvature §§0.2–0.3, VectorBundlesAndIsocrystals.
- Pinned declarations: 44 names of the README (15 Mathlib, 29 Tau Ceti) located at the pins; the
  definitions or statements of these were read and have the cited meaning:
  `Submodule.associatedPrimes` (radical of a colon), `Submodule.IsMinimalPrimaryDecomposition`,
  `LieRinehartSubalgebra A L`, `Polynomial.Splits` (one argument), `MvPowerSeries.pderiv`,
  `TauCeti.fittingIdeal` (minors of size `n − k`), `Derivation.liftQuotient`,
  `Derivation.continuous_adic` (no hypothesis on the base), `Derivation.apply_eq_zero_of_isAlgebraic`
  (`CharZero`), `TauCeti.IsRegularLocalRing.free_of_isReflexive` (dimension at most two).
- Ownership by object, on main and at the open heads that carry roadmap folders: no other roadmap
  states Saito's criterion, logarithmic vector fields along a divisor, the Poincaré–Dulac form, the
  formal Jordan decomposition of a derivation, Seidenberg's theorem, stable primary
  decompositions, the splitting theorem, stability of Fitting ideals, or foliations on schemes;
  the only saturation on main is the one on the curve of VectorBundlesAndIsocrystals, which the
  scope section cites. No name of `Suggested.lean` is declared by another roadmap.
- The pull request changes only the package folder.

## Not verifiable

- seidenberg1967, seidenberg1968, zariski1965, matsumura1986, bogomolovMcQuillan2016 (uncertified)
  and mcquillanPanazzolo2013 (waived): cited by locator, text not read.
- `Suggested.lean` was not elaborated in this pass; the comparison used the elaborated types
  recorded for this head.
- The duality item of 10.2 and its third item are cited to Saito (1.6)–(1.8) without a route; I
  checked the contraction step (`dh ∧ ι_∂ω = (∂h/h)·hω − ι_∂(dh ∧ ω)`) and not the rest.

Source independence: 11 passages compared with 8 sources (the route of 3.1 and its two Checks
against brownKuan1972 Theorem 6 and Examples 2, 3; the Checks of 2.2 and the route of 2.3 against
seidenberg1966 §§4–5; 9.5 (a) and (iii) against araujoDruel2013 Lemma 2.7 and cascSpicer2025 §2.2;
the definitions of 9.6 against rebeloReis §1 and matteiMoussu1980 p. 498; 11.2 against
cascSpicer2021 Definition 2.2; 10.1 against saito1980 (1.1); 6.1 against stacksDivisors 31.11),
none shared beyond formulas, standard names and the hypotheses of a lemma; largest share druel2021,
15 of 128 locators; contents compared with druel2021 (its §§2–5): independent, Layers 7–11 meet its
§§3–5 in five places and not in a run.

Research link: Layers 7–11 are the definitions and first lemmas of the minimal model programme of
foliated varieties (McQuillan 2008; Cascini–Spicer 2021 and 2025; Druel 2021); Layers 1–3 are
Seidenberg 1966 and Brown–Kuan 1972; Layers 4–5 the formal part of Martinet 1981; Layer 10 is
Saito 1980. Rests on the README's citations and the texts read.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e74490104dd2d2e46766b712f76c9bc6ec7fcde1", "job": "RT-AlgebraicFoliations~2b", "model": "fable", "worker": "chris-x29"} -->
