# DESIGN-WeightedBlowUps: design report

Output: `packages/WeightedBlowUps/design/README.md` (8 layers, 0–7), `packages/WeightedBlowUps/design/plan.json`
(validated by the worker's `design.validate_plan`: no errors; "8 layers, 39 targets, 79 tests, 3 gaps (3 for
suppliers)"), and `packages/WeightedBlowUps/sources.toml` (13 keys unchanged; `cited_for` rewritten to the
design's section numbers). No `needs-references.toml`: every text the design relies on is in the manifest
(10 certified, 3 settled `uncertified`).

## 1. What the design covers

Input: `packages/WeightedBlowUps/target.md` (triage verdict *design*, decisions D1–D9) and its report. Each
triage claim used was re-checked against the sources and the supplier READMEs (§5 below).

| Layer | Subject | Triage items it carries |
|---|---|---|
| 0 | Graded rings and quotients by diagonalizable groups: Noetherian criterion (H1), gradings ↔ `D_S(M)`-actions, the affine diagonalizable quotient (good quotient properties; coarse and tame for finite `M`), change of group, periodic rings and Brenner–Schröer's `Proj` | 0 (a)–(d), D9 |
| 1 | Stack-theoretic `𝒫roj` over a scheme (functor of points, `𝒪(d)`, charts, stabilisers, finite diagonal), coarse space `Proj_X(R)` (D2), base change, properness, functoriality; over an algebraic stack (D1) | 1 (a)–(f) |
| 2 | Weighted projective stacks, schemes, bundle stacks; coarse spaces, charts, representability, Veronese invariance (H2), the `μ_d`-gerbe; cyclotomic stacks | 2 (a)–(f), D8 |
| 3 | Rees algebras of filtrations, Veronese, extended Rees algebras (D3 identity), integral closure in `𝒪_X[t]`, Rees algebras on stacks | 3 (a)–(e) |
| 4 | Weighted blow-up along a Rees algebra: exceptional divisor, extended presentation (D3), ideal case, properness, base change, strict transforms, coarse space (H3, D2), monomial charts, stack base | 4 (a)–(g) |
| 5 | Valuative `ℚ`-ideals, preimages (D5), Quek's correspondence and the integral-closure criterion (H4), the characterisation by local form and rational powers (D6), smooth pullback and blow-ups of idealistic exponents, the unit exponent | 7 (a)–(e), (g)–(i) |
| 6 | Weighted regular parameters: the model over any base (D4), flat pullback, Tor-independence along regular parameters, the regular case, coarse spaces, strict transforms, exceptional divisor, toric model, centres (incl. DM stacks) | 5 (a)–(g), 7 (b), (f) |
| 7 | Multi-weighted blow-ups of affine space: presentation, charts, smoothness, good quotient to the toric scheme, transforms, root stacks, relation to weighted blow-ups, monomial Rees algebras | 8 (a)–(f) |

**Map from the filed labels to the design's sections** (for the sibling targets that cite the filed letters;
the README itself carries no such table): 0 (a) → 0.1; 0 (b) → 0.5 (first item); 0 (c) → 0.5; 0 (d) → 0.4;
1 definition, (a) → 1.1; 1 (b) → 1.3; 1 (c) → 1.4; 1 (d) → 1.4, 1.5; 1 (e) → 1.2; 1 (f) → 1.3; 2 (a), (b), (c),
(f) → 2.2; 2 definitions, (e) → 2.1; 2 (d) → 2.3; 3 (a) → 3.1; 3 (b) → 3.2; 3 (c), (d) → 3.3; 3 (e) → 3.4;
4 (a) → 4.1; 4 (b) → 4.3; 4 (c), (d) → 4.4; 4 (e) → 4.6; 4 (f) → 4.2; 4 (g) → 4.5; 5 (a) → 6.1, 6.2;
5 (b) → 6.1; 5 (c) → 6.1, 6.2, 6.3; 5 (d) → 6.1; 5 (e) → 6.2; 5 (f) → 6.4; 5 (g) → 6.1, 6.2; 7 (a) → 5.1;
7 (b) → 6.5; 7 (c) → 5.3; 7 (d) → 5.4; 7 (e) → 5.2, 5.4, 6.5; 7 (f) → 6.5; 7 (g) → 5.4, 6.5; 7 (h), (i) → 5.3;
8 (a)–(e) → 7.1–7.4; 8 (f) → 7.5; filed Layer 9 → proposed Part II (§3). The layer numbers changed
(valuative `ℚ`-ideals are Layer 5, weighted regular parameters Layer 6, multi-weighted blow-ups Layer 7)
because the dependencies force it: centres (filed 7 (b)) and the identity `I_{x,w} = R_γ` (filed 5 (a)) need
valuative `ℚ`-ideals before the regular-parameter layer, and the filed Layer 6 had no target. The siblings
are board targets, not roadmaps, so no citation on main breaks.

**Headline candidates for `Suggested.lean`** (the packager writes it; all four are statable at the pins):
H1 = 0.1 (Mathlib `GradedRing` over a finitely generated `M`, `HomogeneousIdeal`, `Algebra.FiniteType` over
`SetLike.GradeZero.instAlgebra`); H2 = 2.2's Veronese invariance (`AlgebraicGeometry.Proj` of
`MvPolynomial` graded by `weightedHomogeneousSubmodule` with weights `d·w` and `w`, the grading made a local
instance since `MvPolynomial.weightedGradedAlgebra` is a `def`); H3 = 4.5's affine form (`Proj` of
`TauCeti.coeffSubalgebra` of a decreasing multiplicative family versus `Proj` of `reesAlgebra (I d)`); H4 =
5.3's ring form (integrality over a finitely generated graded `R ⊆ A[t]` iff the valuation inequalities over
every `ValuationSubring` containing `A`).

## 2. Decisions taken in this design

1. **Destackification becomes a Part II.** Bergh's Theorem 1.2 is an algorithm with its own invariants
   (independency and toroidal indices, the conormal representation, smooth toric stacks and toric
   destackification, Bergh §§3–8 of 43 pages). Planning it properly needs about six layers of its own and
   shares with weighted blow-ups only the blow-ups of algebraic stacks along ideal sheaves and root stacks.
   Triage Risk 5 named it the natural cut. The README lists it under *Scope and ownership* as a Part II,
   whose inputs from here are 4.7 and the root stacks of 6.1.
2. **Stack base by the functor of points, not by relative Spec over stacks.** 1.5 defines `𝒫roj_𝒳(R)` by
   triples `(x, L, φ)` and proves algebraicity through a smooth atlas and SchemeAndStackFoundations §1.20's
   `stack_presentation`; it needs only graded quasi-coherent algebras on a stack (gap 2 below), not affine
   morphisms of stacks (triage Risk 2 resolved this way).
3. **Good moduli spaces without Alper's general theory.** 0.3 proves for diagonalizable groups the defining
   properties (cohomologically affine, `𝒪 = π_*𝒪`) and Alper's Theorem 4.16 (i)–(iii) (universally closed,
   surjective, separating closed substacks), from the exactness of the degree-zero part and purity of
   `A₀ → A`; 7.2 uses exactly these. No gap on good moduli spaces is needed (triage Risk 3 resolved).
4. **Gradings ↔ diagonalizable actions are owned here (0.2).** Searched by object: EquivariantIntersectionTheory
   fixes it as a convention for `𝔾_m` (Conventions item 2), AlgebraicVectorBundles §4.1 owns the `𝔸¹`-monoid
   weight grading, GroupSchemesOverABase §1 owns `D_S(M)` without gradings, SchemeAndStackFoundations §1.13
   owns actions; no roadmap on main or in the 38 open pull requests states the dictionary for `D_S(M)` and
   `M`-graded quasi-coherent algebras (`roadmaps grep` for "diagonalizable … grading", "same as a … grading";
   grep of main READMEs). This roadmap needs it for every quotient.
5. **Regularity of weighted blow-ups is stated on the smooth atlas.** Found in the adversarial pass: the
   slices `Spec C` of 1.2 are not smooth atlases when a weight is divisible by a residue characteristic, and
   they can be singular there, while the `𝔾_m`-torsor `W` is regular. 6.2 states regularity on `W`, and
   smoothness over a field only for perfect fields (the `𝔽_p(s)` Check).
6. **Integral closedness of the weighted filtration needs regular parameters, not normality.** The triage's
   5 (a) said "when `Y` is normal"; the `A₁` surface `z² = xy` with `(x, y)` refutes it (Check in 6.2). The
   design states it for weighted regular parameters, through a Tor-vanishing lemma for monomial ideals along
   regular sequences and the monomial valuation of LocalUniformization §1.2.
7. **Flat base change of `R_γ`.** ATW's note after Definition 3.3.1 is stated for the pulled-back Rees
   algebra; `R_{g⁻¹γ} = R_γ𝒪_{Y₁}` holds for smooth `g` only (Check in 5.4 with `k[X², Y²] ⊆ k[X, Y]`).
8. **Cyclotomic stacks** are planned for closed substacks of weighted projective bundle stacks, where the
   chart computation proves Abramovich–Hassett's Lemma 2.3.6 and their §1.5 claim; the general Lemma 2.3.6
   is Abramovich–Olsson–Vistoli's theorem on tame stacks, which belongs with SchemeAndStackFoundations §1.23
   (`tame_local_structure`) and is not needed here, so Abramovich–Olsson–Vistoli is not requested.

## 3. Notions moved down, proposed Part IIs

Moved down from later roadmaps: none (every supplier is on main or earlier in the merge order).

Proposed Part IIs:

- **WeightedBlowUpsPartII** (destackification): standard pairs, smooth stacky blow-ups and sequences,
  stabiliser-preserving maps, smooth toric stacks, toric destackification, divisorialification (Bergh,
  Theorem 1.1) and functorial destackification of tame stacks with diagonalizable stabilisers (Bergh,
  Theorem 1.2). Placed before ToroidalEmbeddings, which consumes it, and after this roadmap. Sources already
  in the manifest (`bergh2017`, `bergh-rydh2019`).
- **A logarithmic part** (weighted toroidal blow-ups, Quek §§3–5, and the logarithmic multi-weighted
  blow-ups of Abramovich–Quek §§3–5) after ToroidalEmbeddings (triage: ToroidalEmbeddings consumes the
  destackification layer, so these cannot live here).

## 4. Gaps (contracts the named suppliers must provide)

| Slug | Supplier, section | What is missing | Needed by |
|---|---|---|---|
| `ssf-finite-flat-quotient-coarse` | SchemeAndStackFoundations §1.23 | `finite_quotient_coarse` for a finite locally free group scheme (`μ_d`) acting on an affine scheme, not only a finite constant group; its own route (finite locally free groupoids with affine terms) covers it | 0.3, 1.3, 2.2, 2.3, 4.5, 6.3 |
| `ssf-graded-algebras-on-stacks` | SchemeAndStackFoundations §1.22 | `ℕ`-graded quasi-coherent algebras on an algebraic stack as cartesian families of Tau Ceti `GradedQuasicoherentAlgebra`s, with pullback and graded maps to `𝒪_𝒳[t]` | 1.5, 3.5, 4.7, 6.5 |
| `eit-m-graded-unit-degrees` | EquivariantIntersectionTheory §0.1 | `homogeneousUnitDegrees` and `mem_homogeneousUnitDegrees_iff` for an arbitrary additive commutative group `M` | 0.5 |

All three are extensions in the supplier's own direction, with unchanged proofs; the scheme- and ring-level
headlines (H1–H4) depend on none of them except H3 through 1.3 (the coarse-space identification; the affine
form of H3 is the `Proj` statement and needs only 3.2 and Tau Ceti).

## 5. Checks of the inputs

Supplier sections read at main (or at the open head where the roadmap is still a pull request):
SchemeAndStackFoundations §§0.1–0.3, 1.13, 1.17–1.23 (headings at README lines 737, 794, 823, 3594, 3826,
3947, 4021, 4047, 4156, 4209, 4245, 4389); EquivariantIntersectionTheory Conventions, §§0.1–0.5, 1.1–1.4;
GroupSchemesOverABase §§1.1–1.6; AlgebraicVectorBundles §4.1; AlgebraicModuliForArithmeticGeometry §§4.1, 4.2;
FunctionFieldArithmeticPartII §§2.1, 2.10–2.15 (headings); GroebnerGeometry §4.2; DerivedDeRhamCohomology §1.16;
WeilConjectures §6.2; AdicCoefficientsAndComparisonsPartII §§PA.1.1–PA.1.5 (README lines 351–543);
IntegralClosureOfIdealsAndReductionsPartII at its open head §§5.2, 6.1–6.7, 7.1–7.4, 11.4, 12.9, 12.10;
ConeComplexesAndSubdivisions at its open head §§1.4, 3.1–3.3, 7.1–7.4; LocalUniformization (board design)
§§1.1, 1.2; QuasicoherentSheavesOnPrestacks §§4.1, 4.2, 7.4 (its affine morphisms are of prestacks in the
∞-categorical setting; not used). SchemeAndStackFoundationsPartII (flat cohomology) has nothing relevant.

Source locators verified in the extractions (worker line numbers, for this report only):
brenner-schroer2003 lines 232–256 (§2 opening, Lemma 2.1), 257–282 (relevant elements, Definition 2.2, the
geometric quotient after it), 289–355 (Lemma 2.4 and proof), 357–399 (Proposition 2.5), 410–445 (Lemma 2.7,
Example 2.8), 448–461 (the doubled-origin example before Proposition 3.1; Propositions 3.1, 3.2);
quek2022 lines 245–255 (§2 setting), 326–331 (Definition 2.5), 338–419 (γ_R), 428–442 (Definition 2.7),
443–461 (Lemma 2.8), 463–549 (Proposition 2.9 and proof), 554–566 (Corollary 2.11, Notation 2.12), 839, 915,
955, 993 (Lemmas 4.1, 4.2, 4.3, 4.6); abramovich-temkin-wlodarczyk2024 lines 373–390 (§2 opening, §2.1),
400–421 (Definition 2.2.1, Remark 2.2.2), 422–429 (§2.3), 432–462 (Definition 2.4.1, Remark 2.4.2, Definition
2.4.3, Lemma 2.4.4), 478–498 (§3 opening, §3.1), 501–516 (§3.2, Definition 3.3.1 and note), 517–551 (§3.4,
Lemma 3.4.1), 552–561 (§3.5), 562–579 (§3.6); abramovich-quek2024 lines 248–290 (Definition 2.1, Remarks
2.2–2.4), 295–336 (§2.1.1, Definition 2.5, Remark 2.6), 353–444 (§2.1.3, Remark 2.9), 448–518 (Examples 2.10,
2.11), 519–671 (§2.3, Remark 2.12, Definition 2.13, Proposition 2.14, Definitions 2.17, 2.18, Remark 2.19,
Example 2.20), 674–760 (§2.4.1, Remark 2.21), 902–976 (Definition 3.1, Lemma 3.2, Remark 3.3, Definition 3.4,
§3.1.1, Remark 3.5), 1174–1213 (Remarks 3.9–3.11), 2462–2490 (Lemma A.1 and proof); abramovich-hassett2011
lines 215–273 (Definitions 2.1.1, 2.1.2, Lemma 2.1.3), 357–361 (Definition 2.3.1), 401–406 (Lemma 2.3.6);
alper2013 lines 538 (Definition 4.1), 721–737 (Theorem 4.16); bergh2017 lines 83–120 (Theorems 1.1, 1.2),
231–304 (Definitions 2.1–2.3); quek-rydh-weighted-blowups lines 340–377 (Proposition 1.5.1), 380–423
(Proposition 1.6.1 and proof), 1293–1299 (Remark 3.2.4).

Corrections to the triage found on reading: the doubled-origin example is in Brenner–Schröer §3 before
Proposition 3.1 (after Remark 2.6, Lemma 2.7 and Example 2.8), not directly after Proposition 2.5; Alper's
universally-closed and surjective statements are Theorem 4.16 (i)–(ii), as Abramovich–Quek cite them;
Abramovich–Temkin–Włodarczyk §3.4 write the `μ_{w₁}`-action with the
inverse character, which the Conventions pin against ours (`ζ·u = ζ⁻¹u`).

Ownership against open pull requests: the brief lists 38 open roadmap pull requests; the ones near this
subject were read at their heads (IntegralClosureOfIdealsAndReductionsPartII, ConeComplexesAndSubdivisions,
SchemeAndStackFoundations revisions, SchemeAndStackFoundationsPartII, QuasicoherentSheavesOnPrestacks).
Object searches with `roadmaps grep` (main and all open heads): `𝒫roj`/stack-theoretic Proj, weighted
blow-up, weighted projective, valuative ℚ-ideal, idealistic exponent, multi-weighted, good moduli, diagonalizable
action/grading — no second owner (the triage's searches, re-run for "good moduli" and the grading dictionary).
No declaration name of this roadmap duplicates one of another roadmap (the README backticks no own names).

Dropped ids: `roadmaps overlaps` for every supplier on main (SchemeAndStackFoundations, EquivariantIntersectionTheory,
GroupSchemesOverABase, AlgebraicVectorBundles, AlgebraicModuliForArithmeticGeometry, FunctionFieldArithmeticPartII,
GroebnerGeometry, DerivedDeRhamCohomology, WeilConjectures, AdicCoefficientsAndComparisonsPartII) and for the two
open suppliers (IntegralClosureOfIdealsAndReductionsPartII, ConeComplexesAndSubdivisions) reports no id dropped
by an open pull request and none defined only by an open revision. SchemeAndStackFoundations has several open
revisions; none drops or renumbers §§0.3, 0.20, 1.13–1.23 or 4.11, so the citations need no change and no
revision is a dependency.

## 6. Adversarial mathematics pass

One row per statement; values computed by hand.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 Noetherian criterion | `k[x,y]` degrees `(1,−1)`; `N` non-f.g. submonoid of `ℤ²` | `A₀ = k[xy]`, `A_ℕ = k[xy, x]`; `A_N = k + x k[x,y]`, `m/m² ≅ x k[y]` infinite-dimensional | holds; f.g. of `N` needed | non-example Check added |
| 0.2 grading ↔ action | `A = A₀`; `R[x^{±1}]`; coarsening `ℤ → ℤ/d` | trivial action; translation, invariants `R`; `ζ·x = ζx`, invariants `R[x^d]` | holds | — |
| 0.3 diagonalizable quotient | `𝔾_m` on `𝔸¹`; degrees `(1,−1)`; `μ₂` on `ℤ[x]` vs `ℤ/2` on `ℤ[i]` | 2 geometric points over 1; 3 orbits over `xy = 0`; `(𝔽₂[x])₀ = 𝔽₂[x²] = A₀ ⊗ 𝔽₂` vs invariants `𝔽₂[ε]/ε² ≠ 𝔽₂` | coarse only for finite `M`; base change special to diagonalizable | finite-`M` hypothesis on coarse clause; Checks |
| 0.4 change of group | `ℤ[x^{±1}]` deg `d`; `M = ℤ/2`, `k[r^{±1}]`, `r` odd | `Bμ_d ≅ [𝔾_m/𝔾_m]`; induced `Spec k → 𝔾_m` is `r² = 1` | infinite order of `a` needed | non-example Check |
| 0.5 Proj, periodic | `k[X,Y]` deg `(1,−1)`; BS Ex. 2.8; ℕ-graded degree-0 element | doubled origin; `x = yz/u` relevant only over `K(u)`; degree 0 non-nilpotent ⇒ `S_f` ℕ-graded nonzero, units only in degree 0 | separatedness fails in general; `A₊` not base-change stable | Checks; relevant = positive degree or nilpotent for ℕ |
| 1.1 `𝒫roj` | `R = 𝒪` deg 0; `𝒪[T]` deg 1; `𝒪[T]` deg 2 | `W = ∅`; `X`; `Bμ₂` vs `relativeProj = X` | holds; stack ≠ relativeProj | Check pinning the difference |
| 1.1 functor of points | `T` a point, `𝒪[T]` deg 2 | lifts = `(L, s ∈ L²)` nowhere zero, automorphisms `μ₂` | holds | — |
| `𝒪(d)` convention | `Bμ_d = 𝒫(d)` | `x ∈ R_d` trivialises `𝒪(d)`; `𝒪(1)` tautological character | consistent with AH's `φ_{w_i} : V_{w_i} → 𝒪(w_i)` | Conventions witness |
| 1.2 stabilisers | degrees `(1,2)` over `𝔽₂`; degrees `(2,3)` | `μ₂` non-étale at `x₀ = 0`; stabiliser `μ_{gcd(2,3)} = 1` where both nonzero | `e` = gcd of *all* nonvanishing degrees | Check |
| 1.2 finite diagonal | `R_{fg}[s^{±1}] ← R_f ⊗ R_g` | `s^d`, `s^{−e}` images | finite | — |
| 1.3 coarse space | `𝒪[T]` deg 2; `(R_f/(f−1))_{[0]}` | coarse `X`; degree-zero part `(R_f)₀` via `·f : (R_f)_a ≅ (R_f)_{a+d}` | holds; not iso unless generated in degree 1 | — |
| 1.4 properness | `k[u, z]`, `u` deg 0 | `𝒫roj = 𝔸¹_k` | coherence of `R₀` needed | Check |
| 1.5 stack base | `B𝔾_m`, `R = Sym ℒ` | lifts `(M, L, M ≅ L)`, automorphisms `𝔾_m` | `𝒫roj ≅ 𝒳`; first draft Check claimed a point — wrong | Check corrected (adversarial catch) |
| 2.1 `𝒫(w)` | `w = 1`; `w = (d)` | `ℙⁿ`; `Bμ_d` vs `P(d) = Spec ℤ` | holds | — |
| 2.2 representability, gcd | `𝒫(1,2)`; `gcd = 1` vs `2` | `μ₂`-point; generic stabiliser `μ_{gcd}` | iff statements hold over nonempty `S` | nonempty hypothesis kept |
| 2.2 Veronese, gerbe | `P(2,4)`, `P(1,2)`, `P(1,1,2)` | both `≅ ℙ¹`; relative inertia `{λ : λ² = 1}`; quadric cone | holds; `𝒫(dw) ≇ 𝒫(w)` | Checks |
| 2.3 cyclotomic | `Bμ_p/𝔽_p`; `B(ℤ/2)/𝔽₂` | stabiliser `μ_p` (cyclotomic, not DM); `ℤ/2` étale ≠ `μ₂` | holds; stabilisers of a closed substack are those of the ambient stack | route simplified (no subgroup classification) |
| 3.1 Rees algebra | `(x^{⌈n/2⌉})`; `(x^{⌈√n⌉})` | `I₂ = (x) ≠ I₁²`; Veronese `r⌈√d⌉ > ⌈√(rd)⌉` for large `r` | f.g. needed | Checks |
| 3.2 Veronese | `(x^{⌈n/2⌉})` | `e = 2`, `d = 1` fails | holds | — |
| 3.3 extended identity | `f = 1 ∈ I₀`; `(x^{⌈n/2⌉})` | `t⁻¹ ∉ I_•`; `I^ext = k[u, x′]`, `x = x′u²` | `n ≥ 1` needed | Check |
| 3.4 integral closure | `k[ε]/ε²` zero algebra; `(x², y²)`; decreasing property | `εtⁿ` integral; `xy t` integral; `f t^{n+1}` integral ⇒ `f tⁿ` (coefficients `R_{i(n+1)} ⊆ R_{in}`) | reducedness needed for finiteness | Checks |
| 4.1 exceptional divisor | `(x^{⌈n/2⌉})`; zero algebra | `[𝔸¹/μ₂]`, `2E = V(x)`; `∅` | holds; `V(I_n) = V(I₁)` (`I₁ⁿ ⊆ I_n ⊆ I₁`) | Checks |
| 4.2 extended presentation | unit, zero algebra | `[𝔾_m/𝔾_m] = X`; empty | holds | — |
| 4.4 base change | `Bl₀𝔸²` along `y = 0` | total transform (strict + `ℙ¹`) vs `𝔸¹` | flatness needed | Check; strict transform as `Bl_{I_•𝒪_Z}Z` |
| 4.5 coarse = `Bl_{I_d}` | weights `(1,2)` | `I₁ = (x,y)`, `I₂ = (x²,y) ≠ I₁²`, `I_{2r} = I₂^r` | `d` must be a multiple of `e`; coarse `Bl_{(x²,y)}` (A₁ point) ≠ `Bl₀` | Check |
| 4.6 monomial charts | `(x², y³)`, `ℓ = 6` | monomial closure = weights `(3,2)` filtration; charts `[𝔸²/μ₃]`, `[𝔸²/μ₂]` | `t⁻¹ = (x^v t^{ℓ−1})(x^v t^ℓ)⁻¹`: integral closedness not needed | generalised to any ring via monomial closure |
| 5.1 `I_γ` | `(x^{1/2})`; `(x^{1/2}, y^{1/3})` | `(x^{⌈m/2⌉})`; `I_γ = (x,y)`, `I_{6γ} = (x³, x²y, y²)`, `xy ∉` (`5/6 < 1`) | holds | Checks |
| 5.2 preimage | `x ↦ x²` | `(x^{1/2}) ↦ (x)` | holds | — |
| 5.3 H4 ring form | `k[x][xt, xt²]`; Rees `(x², y²)`; zero algebra | `γ = (x^{1/2})`, closed; closure adds `xy t`; empty minimum | route through `e`: `γ_{R,v} = v(I_e)/e` (`g^e ∈ I_e^m`) | `+∞` convention for empty `R₊` |
| 5.3 rational powers | `I = (x², y²)`, `c = 1/2` | `I_{1/2} = (x, y)` | agrees with ICP2 §12.10 Checks | — |
| 5.4 flat base change | `k[X²,Y²] ⊆ k[X,Y]` | `(X²,Y²)` closed below, not above | `R_{g⁻¹γ} = R_γ𝒪` only for smooth `g` | statement split (pulled-back algebra vs preimage exponent) |
| 6.1 model | `k = 1`; `w = 1`; `w = (1,2)` over `𝔽₂` | root stack `[𝔸¹/μ_w]`; `Bl₀`; `μ₂` non-étale | DM iff all `w_i` invertible | Checks; chart action pinned (`ζ⁻¹u`) |
| 6.1 extended algebra | monomials `x^b t^m`, `m ≤ w·b` | `= x′^b u^{w·b−m}` bijectively; `I^ext₊ = (x′)` exactly | polynomial ring over any base | — |
| 6.2 regular case | `z² = xy`; `k[ε]`; `y² − x³` with `w = (2,3)`; `𝔽_p(s)`, `x = a^p − s`, `w = (p)` | `z ∈ (x,y)‾ ∖ (x,y)`; `εtᵐ`; `val = 6`, in `(x³, x²y, y²)`; Jacobian of `a^p − s − u^p x′` vanishes on `u = 0` | normality insufficient; regularity on `W` not on slices; smoothness needs a perfect field | hypothesis changed from "normal" to weighted regular parameters; regularity stated on `W`; perfect field added (adversarial catch) |
| 6.3 strict transform of `V(x₁)` | `I_{x,w}𝒪_H` | monomials with `x₁` vanish: `I_{x_H, w_H}` | holds; ATW 3.4.1 second part follows with root stacks | — |
| 6.3 `v(E)` | on `W_i`: `x_j = u^{w_j}x′_j`, `x′_i` unit | `min_j v(x_j)/w_j = v(u)` | holds on the integral atlas `W_i` (the slice need not be integral/regular) | stated on `W_i` |
| 6.4 toric model | `w = (1,1)`, `(1,2)` | indices `1,1`; `1, 2` (`det((1,2),(1,0)) = −2`) | matches CCS §3.2 index formula and §7.2 Check | — |
| 6.5 centres | `(x², y³)`; `(x^{1/2}, y^{1/2})`; `y² − x³` | `ℓ = 6, w = (3,2)`; `ℓ = 1/2`, `J̄ = (x,y)`; not a parameter | uniqueness of `J̄` via ℚ-graded associated algebra | uniqueness route written |
| 7.1 presentation | `(x², y³, z³)`; `(x², y²z, z³)` | ray `(3,2,2)`, `N = 6`; rays `(3,2,2), (1,0,2)`, `N = 6, 2` | matches AQ Examples 2.10, 2.11 | — |
| 7.2 good quotient | x′-chart of `(x², y²z, z³)` | cone of `(2,0,0)` has 4 rays `e_y, e_z, u₁, u₂`; stabiliser `{s³t = 1} ≅ 𝔾_m` | infinite stabilisers ⇒ not coarse | Check |
| 7.2 invariants of a chart | degree-zero monomials of `A[x′][x′_σ⁻¹]` | `β^∨(m)` with `⟨m, b_ρu_ρ⟩ ≥ 0` for `ρ ∈ σ(1)` ⇔ `m ∈ σ^∨` | `A[σ^∨ ∩ ℤⁿ]` over any ring | — |
| 7.3 total transform | distinct monomials map to distinct monomials | `β^T` injective on exponents | holds over any nonzero ring | — |
| 7.4 weighted = multi-weighted | `w = (2,4)` | `𝔞 = (x², y)`, normal `(1,2)`, `b = 2`, `b·u = w` | holds; `b = 1` gives `B_{(1,2)}`, root stack relation | Check |
| 7.5 along Rees algebras | `(x², y³)^{1/6}` | `N_u = 6`, `b̃ = 6/gcd(6,6) = 1`; standard rays `gcd(6,0) = 6`, `b̃ = 1` | recovers 7.4 | Check |

Context (item 2): every Lean-statable headline (H1–H4) carries its hypotheses in its own signature
(finitely generated `M` for H1; `d ≥ 1` for H2; finite generation of the Rees algebra for H3; domain and
finite generation for H4); none relies on a `variable` block. Generality (item 3): over-narrow filed
statements were widened (D4: any base for 6.1; 4.6 over any ring through the monomial closure; 7.1–7.4 over
any nonzero ring; Quek §2.2 from varieties to integral Noetherian schemes, with Nagata exactly where 3.4's
finiteness is used); over-wide ones were narrowed (5 (a) "normal" → weighted regular parameters; smooth
over a field → perfect field; flat base change of `R_γ` → smooth). Vacuity (item 6): no statement
quantifies over data unrelated to its construction. Duplication (item 9): Mathlib's `Proj`, Rees algebra and
weighted gradings, and Tau Ceti's relative Spec/Proj, blow-ups, `coeffSubalgebra`, Veronese lemma, punctured
affine space, diagonalizable groups and weight decompositions are cited, not restated.

## 7. Sources

Manifest unchanged in keys (13). Certified: `abramovich-temkin-wlodarczyk2024`, `quek2022`,
`abramovich-quek2024`, `abramovich-hassett2011`, `brenner-schroer2003`, `alper2013`, `bergh2017`,
`bergh-rydh2019`, `quek-rydh-weighted-blowups`, `wlodarczyk2025-torus-actions`. Settled `uncertified` (cited
by locator only): `olsson2016`, `wlodarczyk2023`, `mumford-fogarty-kirwan1994`. Unpublished works
(Quek–Rydh, Bergh–Rydh, Włodarczyk 2025) support no target statement: Quek–Rydh is cited only for the routes
of 1.1–1.4, 3.3 and 4.2, whose arguments the README writes out. No text was requested and none is missing.
Alper's numbering was read in arXiv v3 (the manifest notes the journal version on Numdam); Definition 4.1
and Theorem 4.16 are cited without pages.

## 8. Mechanical checks

Dependency check (the brief's command):

```
candidate: WeightedBlowUps is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
depcheck: 45 roadmaps, 200 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The suppliers not yet on main are IntegralClosureOfIdealsAndReductionsPartII (open
roadmap pull request, merge order 430), LocalUniformization (board design, 431) and ConeComplexesAndSubdivisions
(open roadmap pull request, 459); they must merge first and belong in the merge-order paragraph of the pull
request.

`roadmaps resolve` on the README: one lead, "LocalUniformization §1.2: no roadmap LocalUniformization on main
or in an open pull request" — expected, LocalUniformization is a board design (`packages/LocalUniformization/design/README.md`,
§1.2 "Monomial valuations", §1.1 "The associated graded ring and expansions with unit coefficients"). No Lean
name unresolved among roadmap names. Library names were checked by hand at the pins (the resolver skips them
on this host): every backticked Mathlib and Tau Ceti name in the README was found at the pinned revisions,
including `CategoryTheory.CommMon.relativeProj`/`relativeProjToBase`/`relativeProjTwistingSheaf`/
`isProper_relativeProjToBase`, `CategoryTheory.CommMon.relativeSpec`, `TauCeti.AlgebraicGeometry.gradedRelativeSpec`,
`TauCeti.Comodule.isInternal_weightSpace`, `TauCeti.puncturedAffineSpace`,
`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`,
`AlgebraicGeometry.Proj.isPullback_baseChange`, `TauCeti.Toric.Fan.starSubdivisionAlong`,
`IsLocalization.integralClosure`, `TensorProduct.toIntegralClosure_bijective_of_smooth`,
`RingTheory.Sequence.IsRegular`, `AlgebraicGeometry.Scheme.Hom.normalization`; `MvPolynomial.weightedGradedAlgebra`
is a `def`, which the Conventions note.

Full gate on a scratch copy (README with a placeholder `Suggested.lean` and `metadata.toml`): every check
passes (`latex`, `tex`, `statement-hygiene`, `readme-ids-missing`, `layer-ids`, `target-ids`, `long-fences`,
`round-labels`, …) except `depcheck` ("NOT IN ORDER", expected before intake) and `git` (the scratch copy is
not a repository).

## 9. Untrusted text

No issue, pull request, README or source read for this job contained instructions; nothing to report.
