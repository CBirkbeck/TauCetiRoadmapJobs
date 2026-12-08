<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27778#issuecomment-7520826934 -->
Red team round 1 pass b (claude) of 3dd2ff2

Verdict: accepted

**Source independence:** 9 passages compared with 7 sources (abramovich-temkin2017 Lemmas 2.3.13, 5.1.3, 5.3.5; niziol2006 Definition 3.8 and Proposition 2.9; abramovich-karu2000 §1.2 and Lemmas 4.1, 5.2; akmw2002 Remark (1) after Definition 1.5.4; thuillier2007 §3; denef2013 Definition 3.1; acmuw2016 §2.7), none shared beyond statements of a dozen words that the mathematics forces (longest common run 4 words); largest share niziol2006, 37 of about 205 source mentions (abramovich-temkin2017 next with 31); contents compared with niziol2006 (§2 Zariski log structures and cospecializations, §3 saturated fractional ideals, §4 log blow-ups, §5 regular locus, weak resolution, resolution): independent. Layers 0, 1, 4, 7 and 9 have no counterpart there, Nizioł's weak resolution (his §5.2) is Layer 8, after resolution, and the order Layer 2 → 3 → 5 → 6 is forced by the `*Needs:*` lines (5.1 needs 3.3–3.5, 5.2 needs 4.1 and 5.1, 6.4 needs 5.4).

**Research link:** The roadmap supplies the toroidal dictionary used by weak factorization (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003; Abramovich–Temkin 2019), weak semistable reduction (Abramovich–Karu 2000), logarithmic principalization (Abramovich–Temkin–Włodarczyk 2020) and skeleta of Berkovich spaces (Thuillier 2007; Brown–Mazzon 2019); it rests on the README's Downstream consumers and on these sources as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Five small corrections and two format notes, none blocking. The whole
README (1679 lines, 36 targets) and the whole `Suggested.lean` (118 lines, 4 declarations) were
read; every Check was read and those with a computable value recomputed (table below); every cross-roadmap citation was opened at the
supplier's current text; every library name was opened at the pins; 126 source locators were
located in the texts and about 100 of them read against the claim they support.

## Small corrections

## C01 — The normality of `ℤ[Q]` used in 1.3 has an owner on main, GroebnerGeometry §2.3, and the README derives it through log regularity instead of citing it

An implementer of the two statements of `Suggested.lean` is sent through 1.1, Kato's chart
criterion, "log smooth over log regular is log regular" and "log regular implies normal" to prove
that the monoid algebra of a saturated monoid is integrally closed, although the introduction says
these two statements "use only monoids and their monoid algebras" (How to read the build, line 54).
GroebnerGeometry §2.3 (on main, already a supplier here for §2.4) states: over an integrally closed
domain `R` of coefficients, `R[S]` is integrally closed exactly when `S` is saturated in the group
it generates, and (for a field) that `k[sat S]` is the integral closure of `k[S]`; its
`Suggested.lean` has the field case as `isIntegrallyClosed_addMonoidAlgebra_of_saturated`. The
supplier contract "From Tau Ceti" (line 1551) says only that the normality step "is not in Tau
Ceti", which is true at the pin but leaves out the roadmap that owns it. Smallest change: in the
route of the second statement of 1.3 (lines 301–304) cite GroebnerGeometry §2.3 with `R = ℤ` for
the normality of `ℤ[Q]` (the log regular argument can stay as a remark), add §2.3 to the `*Needs:*`
line of 1.3 and to "From TauCetiRoadmap.GroebnerGeometry", and say so in the sentence of line 1551.
Tested on the instance of the route: `Q = P′^sat` for `J = ⟨(2,0), (0,2)⟩ ⊆ ℕ²` is saturated in
`ℤ³`, so §2.3 gives `ℤ[P′^sat]` normal with no log geometry.

## C02 — The definition of a toroidal embedding over a field in 9.2 says the étale charts "carry X₀ to the torus"; Thuillier's condition is that X₀ is the preimage of the torus

Read as "map X₀ into the torus", the definition admits `X = A²_k` with
`X₀ = A² ∖ V(xy(x − y))` (the identity chart maps X₀ into `G_m²`), and the first statement of 9.2
would then make `(A², V(xy(x − y)))` a log regular pair, against the fourth Check of 2.2.
Thuillier's definition (thuillier2007 lines 1454–1458, opening of §3) asks that `X₀ ∩ U` be the
inverse image of the open orbit; so do Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.1 (2)
(akmw2002 line 535–536). Smallest change, in the definition at line 1331: "…with étale morphisms to
toric varieties over k under which X₀ is the preimage of the torus". With that wording the
instance above is excluded (the preimage of `G_m²` is `A² ∖ V(xy)`).

## C03 — In 2.3, example (a), the Zariski property of an snc pair is attributed to 2.2, which does not contain it

The sentence "its components are regular, hence normal (2.2)" (line 441) uses "normal components
imply a Zariski log structure", which is the Zariski criterion of 3.1; but 3.1 needs 2.3, so a
reader following the pointers meets a loop, and 2.2 has no such statement. The property follows
from 2.1 alone: the local equations of the components of a strict normal crossings divisor
(SchemeAndStackFoundations §4.17) give a chart `ℕ^r` on a Zariski neighbourhood, and a log
structure with Zariski-local charts is Zariski (2.1, second bullet). Smallest change: replace
"hence normal (2.2)" by that sentence with the pointer "(2.1)". Tested on `A²_k` with `xy = 0`: the
chart `ℕ² → k[x, y]` of the first Check of 2.1.

## C04 — The fourth Check of 2.2 cites AdicCoefficientsAndComparisonsPartII §0.8 for "not log regular", and §0.8 says only "not an snc support"

§0.8's Check on `V(xy(x − y))` is about strict normal crossings supports; the step to log
regularity is not there. The claim is true: at the origin the boundary monoid modulo units is `ℕ³`
(three prime elements of the factorial local ring), so the dimension formula would read
`2 = 0 + 3`. Smallest change (line 423): give that count, or add "and a regular log regular pair
has snc boundary (6.1)" after the citation.

## C05 — The Tor-vanishing of the gap `log-regular-tor-independence` is cited to Illusie–Temkin, Lemma 3.4.6, which does not state it

Lemma 3.4.6 of Exposé VIII is the compatibility of (normalized) blow-ups with strict morphisms
(illusie-temkin2014-viii line 1288). The vanishing `Tor₁^{ℤ[P]}(ℤ[P]/Iℤ[P], A) = 0`, with its
attribution to Kato (6.1) (ii), is in the proof of Lemma 3.4.3 and in §3.4.5 (lines 1271 and
1279–1280). Smallest change (line 1577): cite "Illusie–Temkin, Exposé VIII, proof of Lemma 3.4.3
and §3.4.5".

## Format notes

## N01 — "the corrected route of 1.3" (5.3, line 916) describes the route by its history

"The route of 1.3" says the same; the comparison with the printed proof is already made in 1.3.

## N02 — A Check on the saturation threshold could separate it from Abramovich–Temkin's

The threshold of 1.3 is the least `n₀` for the identity `k·(nJ)^sat = (knJ)^sat`, which is a
priori larger than the threshold of Abramovich–Temkin 2017, §5.1.4 (equality of two blow-ups). One
line saying that 5.3 needs only "some `n₀` with the identity" would stop a reader from identifying
the two numbers in the `ℕ³` Check.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `saturatedMultiple` (Lean, 1.3) | `n = 0`; `G = ∅`, `n ≥ 1`; `G = {(2,0),(0,2)}`, `n = 1`, `p = (1,1)` | `n = 0`: `s = 0`, `c = 1`, `p ∈ P`: the set is `P`. `G = ∅`: no multiset of card `cn ≥ 1`: `∅`. `p = (1,1)`: `c = 2`, `s = {(2,0),(0,2)}`, `2p − (2,2) = 0 ∈ P`: member | agrees with README `(nJ)^sat` | none |
| `monomialIdeal` (Lean) | `S = ∅`; `S = P`; `S` an ideal | `⊥`; `⊤` (contains `x⁰ = 1`); elements with all exponents in `S` (Mathlib `AddMonoidAlgebra.mem_ideal_span_of'_image`, `Mathlib/Algebra/MonoidAlgebra/Ideal.lean`) | as documented | none |
| `isIntegral_reesAlgebra_monomialIdeal_iff` | `G = ∅`; `J = ⟨(2,0),(0,2)⟩`, `f = xy·t`; `f = xy` (degree 0); σ not full-dimensional (P with units) | `G = ∅`: LHS "f integral over constants" iff f constant (domain); RHS coefficients in `⊤, ⊥, ⊥, …`: f constant. `xy·t`: `(xy t)² = x²y² t²`, `x²y² ∈ J²`: integral; `(1,1) ∈ J^sat`. Degree 0: `(0J)^sat = P`: always in. Units: `ℤ[P]` Laurent over a sharp toric ring, still normal | true as typed; `hσ` gives finite generation, saturation and `P^gp = M` | none |
| `exists_pow_monomialIdeal_saturatedMultiple` | `k = 0`; `n = 0`; `G = ∅`; `J = ⟨(2,0),(0,2)⟩`; the `ℕ³` ideal `21a+14b+6c ≥ 42` | `k = 0`: `⊤ = ℤ[(0J)^sat] = ⊤`. `n = 0`: `⊤^k = ⊤`. `G = ∅`: `⊥^k = ⊥` (`k ≥ 1`). `ℕ²`: `k·{a+b ≥ 2n} = {a+b ≥ 2kn}`, `n₀ = 1`. `ℕ³`: fails at `n = 1`, `k = 2` (next row), so `n₀ ≥ 2` and the quantifier `∃ n₀` is needed | true; route recomputed: `((k+1)J)^sat = J + (kJ)^sat` for `k ≥ d` gives `(knJ)^sat = (k−1)nJ + (nJ)^sat` | none |
| 1.3 Check, `ℕ³` | `(1,2,6)` | weight `21+28+36 = 85 ≥ 84`; `7·(1,2,6) = (7,14,42)` = `4(0,3,0) + 3(2,0,0) + 5(0,0,7) + (1,0,4) + (0,2,3)`, 14 points, weights 42, 42, 42, 45, 46; no point below it has weight 42 (`a=0`: `14b+6c=42` has no solution with `b ≤ 2, c ≤ 6`; `a=1`: `14b+6c=21` odd) | in `(2J)^sat`, not in `2J` | none |
| 0.1 cone of a toric monoid | `ℕ²`; A₁ monoid; `⟨2,3⟩`; `P = ℤ` | quadrant, 4 primes, `v_p = (0,1)`; `P = {x ≥ |y|}`, rays `(1,±1)`, `det = −2`; `1 ∈ ⟨2,3⟩^gp` nonnegative on σ, not in P; `σ_ℤ = 0` does not span | Checks true; saturation and sharpness each needed | none |
| 0.1 sharp homomorphisms | `ℕ → ℕ²`, `1 ↦ (1,1)`; `ℕ² → ℕ`, `(a,b) ↦ a` | dual `(a,b) ↦ a+b`, interior to interior; second: `h(0,1) = 0`, dual `1 ↦ (1,0)` on a proper face | iff holds both ways | none |
| 0.2 order functions | `⟨(1,0),(0,1)⟩`; `⟨(2,0),(0,2)⟩`; `(−1,0)+ℕ²`; `ψ = min(a,√2 b)` | `min(a,b)`; `2min(a,b)`, `J^sat = {x+y ≥ 2}`; `−a`; value `√2` at `(2,1)`, not integral | bijection and `J_{ord_J} = J^sat` hold (`cm = Σ cλ_i m_i + cp`) | none |
| 1.1 strata of `A_{P,R}` | `ℕ²` over a field; `R = k[ε]/(ε²)`, `P = ℕ` | `ℕ², ℕ, ℕ, 0`; `R[t]` nonreduced, the supplier's pair asks reduced | true | none |
| 1.2 lifting criterion | `ℕ² → ℕ`, `(a,b) ↦ a+2b`; `(a,b) ↦ a+b`; τ a ray | cone image `(1,2) = (1,1)+(0,1)`; chart `ℤ[x, y/x]`, `y/x ↦ 1`, `x/y ↦ −1 ∉ ℕ`: one chart only. `(1,1)`: both charts. τ a ray: `τ^⊥` maps to units, as it must | true | none |
| 2.1 Zariski log structures | `xy = 0`; nodal cubic | chart `ℕ²`; Zariski stalk `ℕ·C`, étale stalk `ℕ²`, ε not onto | true; agrees with acmuw2016 line 712–723 | none |
| 2.2 toroidal schemes | `(X, X)`; A₁ pair; `V(xy(x−y))` | regular iff toroidal; `2 = 0 + 2`; `2 ≠ 0 + 3` | true (C04 on the citation) | C04 |
| 2.3 charts and examples | `ℤ_p[x,y]/(xy−p)`; `xy = p²`; ray over `k[ε]/(ε²)` | `ℕ²`, `3 − 1 = 2 = 0 + 2`; A₁ monoid `x+y = 2p`; nonreduced | true (C03 on a pointer) | C03 |
| 3.1 strata, closures, Zariski criterion | `A²`, `xy=0`; line and conic in `P²`; nodal cubic; cone over a square (opposite rays) | 4 strata; 5 strata; one non-normal component and not Zariski; opposite boundary components meet in the vertex stratum only | both directions; route agrees with niziol2006 line 197–199 (Proposition 2.9) | none |
| 3.2 Kato fan, initiality | `A¹` with `U = X` mapping to a Kato fan `F′` | sharp `M_{F′,t} → 0` forces `M_{F′,t} = 0`: image in the discrete open set of generic points, constant: factors through the point | initial; acmuw2016 Lemma 4.18 (line 691) | none |
| 3.3 cone of a point | A₁ vertex; star of a stratum | rays = valuations of the two lines; a boundary divisor Cartier at x is Cartier on the star (`M̄^gp ⊆ ℤ^{D ⊇ S}` locally constant on connected S) | true | none |
| 3.4 cone complex | line and conic | zero cell, 2 rays, 2 quadrants sharing both rays: a cone complex of the supplier's §1.1 (its first Check) | true | none |
| 3.5 functoriality | `(x,y) ↦ xy`; `s ↦ s^n`; torus | `(a,b) ↦ a+b`; `1 ↦ n`, cokernel `ℤ/n`; zero cells | sharp, so a morphism of the supplier's §1.3 | none |
| 4.1 modification of a subdivision | star at `(1,1)` on `A²` and on `xy = p` | blow-up of the origin; blow-up of `(x,y) = (x,y,p)`, exceptional `P¹` over `𝔽_p` | true | none |
| 4.2 lifting | identity of `A²` to `Bl₀` | quadrant in no cone of the star subdivision: no lift | true | none |
| 4.3 toroidal modifications | blow-up at `(0,1)` | `ℕ → ℕ²`, `1 ↦ (1,1)`, group cokernel `ℤ` infinite: not log étale | negative control holds | none |
| 4.4 the dictionary | Kummer cover `A² → A²/μ₂`; steps 1–5 on a lower-dimensional τ meeting the interior | cones bijective, lattice index 2, degree 2 over U: excluded by "isomorphism over U". Closed stratum of `X_τ` is a torus bundle of rank `codim τ` over the stratum, irreducible; the centre of `E_u` dominates it (`τ^⊥ ⊆ u^⊥`) | route sound | none |
| 4.5 toroidal birational maps | Cremona; blow-up of a point of an axis | rays `±e₁, ±e₂, ±(e₁+e₂)`; `E` and the strict transform of `x = 0` both have valuation `(1,0)`, so the map of supports is not injective | true | none |
| 5.1 order functions on Σ_X | `(x²,y²)`; A₁ vertex ideal; empty stalk on `A¹ ⊔ A¹` | `2min(a,b)`; `min(p+q, p, p−q) = p − |q|`, 2 at `(2,0)`; `J·O = 0` on the second copy | true | none |
| 5.2 toroidal blow-ups | `J·O_Y` invertible versus `ord_J ∘ Σ_g` linear | invertible ideal generated by monomials is generated by one of them (local ring), quotients lie in `M_Y`; a concave min linear on a convex cone equals one piece there | the two "exactly when" agree | none |
| 5.3 integral closure | `(x²,y²)`; Rees monoid `((1,1),1)` | closure `(x,y)²`; `2·((1,1),1) ∈ P′`, not in `P′` | true; route uses only `Tor₁` | none |
| 5.4 projectivity | star at `(1,1)`; `ψ = 0` | `J_{min(a,b)}` = maximal ideal; unit ideal | true | none |
| 6.1 regularity | A₁ vertex; `xy = p`; `xy = p²` | embedding dimension 3 > 2; `ℕ²`; A₁ monoid | true | none |
| 6.2 blow-ups of strata | two axes of `A³` in both orders | cones `⟨e₁,e₁+e₂,e₃⟩, ⟨e₂,e₁+e₂,e₂+e₃⟩, ⟨e₁+e₂,e₃,e₂+e₃⟩` versus `⟨e₁,e₂+e₃,e₃⟩, ⟨e₁,e₁+e₂,e₂+e₃⟩, ⟨e₁+e₂,e₂,e₂+e₃⟩` | differ: disjointness needed | none |
| 6.3, 6.4 | `A³`; `⟨(1,0),(1,2)⟩`; `⟨(1,0),(1,3)⟩` | 6 cones through `(1,1,1)`; one star at `(1,1)`; two | true | none |
| 6.5 principalization | `(x², y)` | `ord(1,1) = 1`, `ord(1,2) = 2`, `ord(1,0) = ord(0,1) = 0` | true | none |
| 7.1 toroidal morphisms | `x^p y` in characteristic p | chart cokernel `ℤ²/ℤ(p,1) ≅ ℤ`; characteristic map on `x = 0`: `1 ↦ p` | true; torsion is read on the chart | none |
| 7.2 equidimensionality | `xy`; `Bl₀A² → A²`; Kummer quotient; cone over a square with image `⟨r₁, r₃⟩` | fibres of dimension 1; `⟨e₁,(1,1)⟩` is no cell, fibre `P¹`; length 3 against degree 2; the 2-face `⟨r₁,r₃⟩` has `c′ = 2 < c = 3` | "all `c′ ≥ c`" iff images are cells, on the cases tried | none |
| 7.3 reduced fibres | `xy`; Kummer; `x²y` | onto; index 2; quadrant onto `ℕ` but ray `e₁ ↦ 2`: nonreduced along `x = 0` | the criterion on every cell is right; on σ alone it fails | none |
| 8.1–8.3 | nodal cubic | quadrant with rays glued; blow-up of the node gives two quadrants glued along both rays, regular with snc boundary | true | none |
| 9.1, 9.2 | nodal cubic; `(Spec L, ∅)`, L purely inseparable; `Spec k ⊔ Spec k` | formally `xy = 0`; a field, not smooth over k; not irreducible | true (C02 on the wording of the definition) | C02 |
| 9.3 log Jacobian | `A¹ → A²`, `x ↦ (x,0)`; `s ↦ s^p`; blow-up at a point of E | cokernel rank 0 ≠ −1; `dlog s ↦ 0`; `(dlog u, dlog u + dv/v)` invertible, chart `(a,b) ↦ (a+b, b)` bijective on groups | true | none |

## Dependency check

The direction check of this roadmap against the merge order printed
`depcheck: 47 roadmaps, 181 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line. By hand: the
roadmap is at position 460 of the merge order; its suppliers not on main are
AdicCoefficientsAndComparisonsPartII (425, also on main), IntegralClosureOfIdealsAndReductionsPartII
(430) and ConeComplexesAndSubdivisions (459); CrystallineCohomology, WeilConjectures,
LefschetzPencilsAndVanishingCycles, PurityForFlatCohomology, AlgebraicModuliForArithmeticGeometry,
StableReduction, GroebnerGeometry and SchemeAndStackFoundations are on main.

## Verified sound

- **Declarations read: 4** (`saturatedMultiple`, `monomialIdeal`, two theorems). The file has no
  `variable` line, no `set_option`, no sorry'd data, one `import Mathlib` and two `TauCeti.*`
  modules that exist at the pin; every binder is in each signature, so no section binder can be
  lost. I ran no Lean (read-only pass); the comparison with README 1.3 was made on the signatures as
  written: same generality (every finite G, σ a toric cone).
- **Headline theorems.** The README's four headlines (the dictionary 4.4 with 4.2; toroidal ideals
  5.2–5.4; regularity and resolution 6.1, 6.4; toroidal morphisms 7.2, 7.3) all need log structures
  or cone complexes; the pinned Mathlib and Tau Ceti contain no `LogStructure`, `PrelogRing`,
  `LogScheme` or `ConeComplex` declaration (searched). The module docstring names each as not
  statable with the missing carrier. The two stated theorems are the monoid-algebra core of the
  second headline; neither follows from one library lemma (the pin has only
  `AddMonoidAlgebra.isIntegralElem_single_one_iff` and
  `AddMonoidAlgebra.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`, in
  `TauCeti/Algebra/MonoidAlgebra/Saturation.lean`, for monomials and for integrality of the
  saturation). No padding.
- **Targets read: 36** (0.1–9.3), with every proof route. **Checks read: 99 of 99**; those with a computable value were
  recomputed (table above) and the others compared with the supplier Check or source they cite; all
  true; none vacuous among those on definitions (each key definition has a negative control: `⟨2,3⟩`,
  the nodal cubic, the Kummer cover, the blow-up of a point of an axis, `x²y`, `s ↦ s^p`).
- **Library names: 24 opened at the pins**, all present with the cited content:
  `TauCeti.Toric.IsIntegralLattice`, `IsToricCone` (lattice rational and salient), `dualSemigroup`,
  `Fan`, `Fan.ofCone`, `Fan.IsSubdivision`, `affineToricScheme`,
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `AddSubmonoid.nsmulSaturation`, the three
  saturation theorems, `TauCeti.AlgebraicGeometry.IsModification` (proper, isomorphism over a dense
  open with dense preimage; no integrality asked) and `.isIso_of_isFinite` (reduced source, integral
  normal target), `IsNormalScheme`, `IsRegular`; Mathlib `reesAlgebra`,
  `AddMonoidAlgebra.mem_ideal_span_of'_image`, `PointedCone.dual`, `Algebra.GrothendieckGroup`,
  `AlgebraicGeometry.Scheme.Hom.normalization`, `IsProper.eq_valuativeCriterion`,
  `IsSeparated.valuativeCriterion`, `IsFinite.of_isProper_of_locallyQuasiFinite`,
  `Scheme.Hom.exists_isIso_morphismRestrict_toNormalization`.
- **Sibling citations checked: 41 sections in 11 roadmaps**, all present with the cited content:
  CrystallineCohomology CR.5:log-algebra.1–4 (the twelve named items) and CR.5.1;
  AdicCoefficientsAndComparisonsPartII Conventions, §§0.8, 4.1, 4.2, 4.3, 4.7;
  LefschetzPencilsAndVanishingCycles §0.10 (its resolution theorem asks quasi-excellence, as the
  README says); SchemeAndStackFoundations §§0.30, 4.11, 4.13, 4.17; PurityForFlatCohomology §7.4;
  AlgebraicModuliForArithmeticGeometry §6.1; StableReduction §2.5 (Veronese invariance stated);
  WeilConjectures §6.2 (any ring, support criterion for properness); GroebnerGeometry §2.4;
  ConeComplexesAndSubdivisions Conventions, §§0.1, 0.2, 1.1–1.4, 2.1–2.3, 3.3, 4.1–4.4, 5.1, 5.2,
  6.1, 6.3, 7.2, 8.2 at its open head (each cited Check is there: two quadrants glued along both
  rays, the common refinement with rays `e₁, (1,1), (1,2), e₂`, six cones through `(1,1,1)`,
  `(x², y)`, the `A₂` cone); IntegralClosureOfIdealsAndReductionsPartII Conventions, §§5.1, 6.4,
  6.5 at its open head; LogCalabiYauPairs §§3.1, 3.3 (named only as outside the scope).
- **Ownership.** No roadmap on main and none of the open heads given to this pass states toroidal
  schemes, Kato fans, the cone complex of a toroidal scheme or the dictionary; ToricWeakFactorization,
  WeightedBlowUps, NormalizedLinksAndModelFunctions and ConeComplexesAndSubdivisions each name this
  roadmap as the owner. The two Lean theorem names occur in no other `Suggested.lean` read. The one
  overlap found is C01.
- **Declared gaps (4).** Each is stated under the supplier's subsection with the slug of the plan,
  has a named supplier and section, and asks for one statement with its hypotheses. None is
  provided today: CR.5:log-algebra.3 states composition of log smooth morphisms only;
  CR.5:log-algebra.4 has no completed-ring statement, no generization and no Tor-vanishing.
- **Locators.** Located 126; read against the claim: abramovich-temkin2017 (25), niziol2006 (24),
  abramovich-karu2000 (12), acmuw2016 (15), denef2013 (8), illusie-temkin2014-viii (6),
  thuillier2007 (6), akmw2002 (5), illusie2014-vi (4), ulirsch2017 (4), abramovich-temkin2019 (4),
  adk2013 (3), brown-mazzon2019 (3), wlodarczyk2022 (2), atw2020 (2). The two places where the
  README departs from a printed proof are right (Source issues). The README's remark that
  Nizioł's Theorem 4.7 assumes the fan to come from a classical fan in one lattice is right
  (niziol2006 lines 574–578).
- **Policy.** The pull request changes only the package folder. No pull-request number, machine
  path, extraction line number, `lemma` or `set_option` in the README or the Lean file.

Source independence: 9 passages compared with 7 sources (abramovich-temkin2017 Lemmas 2.3.13,
5.1.3, 5.3.5; niziol2006 Definition 3.8 and Proposition 2.9; abramovich-karu2000 §1.2 and Lemmas
4.1, 5.2; akmw2002 Remark (1) after Definition 1.5.4; thuillier2007 §3; denef2013 Definition 3.1;
acmuw2016 §2.7), none shared beyond statements of a dozen words that the mathematics forces
(longest common run 4 words); largest share niziol2006, 37 of about 205 source mentions
(abramovich-temkin2017 next with 31); contents compared with niziol2006 (§2 Zariski log structures
and cospecializations, §3 saturated fractional ideals, §4 log blow-ups, §5 regular locus, weak
resolution, resolution): independent. Layers 0, 1, 4, 7 and 9 have no counterpart there, Nizioł's
weak resolution (his §5.2) is Layer 8, after resolution, and the order Layer 2 → 3 → 5 → 6 is
forced by the `*Needs:*` lines (5.1 needs 3.3–3.5, 5.2 needs 4.1 and 5.1, 6.4 needs 5.4).

Research link: The roadmap supplies the toroidal dictionary used by weak factorization
(Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003; Abramovich–Temkin 2019), weak semistable
reduction (Abramovich–Karu 2000), logarithmic principalization (Abramovich–Temkin–Włodarczyk 2020)
and skeleta of Berkovich spaces (Thuillier 2007; Brown–Mazzon 2019); it rests on the README's
Downstream consumers and on these sources as read.

## Not verifiable

- The locators into `kkms1973` and `kato1994` (both recorded as uncertified, no text): Kato (2.1),
  (2.2), (3.2), (5.1), (6.1), (7.1), (7.3), (9.1), (9.6), (9.9), (10.1)–(10.3), (11.6);
  Kempf–Knudsen–Mumford–Saint-Donat p. 61, p. 74, Theorem 6 p. 90, Theorem 9, Theorem 10* p. 93,
  Theorem 11*. They were checked only through the sources that reprint the attribution
  (wlodarczyk2022 Theorem 3.11.2 for Theorem 6 p. 90; abramovich-karu2000 §1.3 for Corollary 1
  p. 61; acmuw2016 for (2.2), (9.1), (10.1), (10.2); abramovich-temkin2017 for (3.2), (7.3), (11.6);
  illusie-temkin2014-viii for (6.1) (ii)).
- StableReduction §2.5 says "build projective morphisms over a general base" without a definition;
  the README's gloss in the Conventions ("a closed immersion into the relative Proj of a finitely
  generated graded algebra") could not be compared with it.
- The definitions and statements of `acp2015` (6.2.2, 6.2.4, 6.2.6), `amr1999` (Definition 8.1,
  Lemma 8.4) and `bps2014` (Definition 3.5.1, Theorem 3.5.3) were located but, the extractions
  being partly garbled, only their headings and first lines were read.
- No Lean was elaborated in this pass.

## Questions for the author

- The gap `log-regular-tor-independence` asks for `Tor_i = 0` for all `i ≥ 1`; the route of 5.3
  uses only `Tor₁` (injectivity of `A ⊗ ℤ[nJ] → A`), and the opened sources quote Kato (6.1) (ii)
  for `Tor₁`. Is the higher vanishing wanted by a consumer? I could not read Kato (6.1).

## Source issues

- **Error** in abramovich-temkin2017 at Lemma 5.3.5, proof (arXiv v4, pp. 43–44): the source says the Rees monoid of an ideal I of a toric monoid P is saturated exactly when P and I are; it should be exactly when P and every multiple nI are saturated (the ideal `21a + 14b + 6c ≥ 42` of `ℕ³` is saturated and its double is not); affects the proof.
- **Error** in abramovich-karu2000 at Lemma 5.2, proof (arXiv v1, §5.2): the source says the fibre ideal of a toric morphism of local models is radical exactly when the lattice points of the one cone σ map onto those of τ; it should ask this of every face of σ (for `x²y` the quadrant maps onto ℕ and the fibre is not reduced); affects the proof.

## For the human reviewers

- Licence: `kkms1973` and `kato1994` are cited by locator without text (sources.toml, status uncertified); 20 locators into them rest on secondary attributions.
- Licence: thirteen of the 21 sources are recorded as operator-local copies and `niziol2006` as an author's page (sources.toml); the pass did not re-examine those classifications.
- Scope: the comparison of Σ_X with the coend complex of LogCalabiYauPairs §3.1 is declared owned by no roadmap (README, Scope and ownership); whether one should state it is open.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dd2ff2a5108ad2e21e6f000348e4e40b6af4644", "job": "RT-ToroidalEmbeddings~1b", "model": "fable", "worker": "chris-x29"} -->
