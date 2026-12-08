# DESIGN-WeakFactorizationOfBirationalMaps: design report

**Result.** `packages/WeakFactorizationOfBirationalMaps/design/README.md` (9 layers 0–8, 35 sections) and
`design/plan.json` (`design.validate_plan`: no problems; summary "9 layers, 35 targets, 69 tests, 3 gaps (3 for
suppliers)"); `sources.toml` updated (locators and `cited_for` per key; `sources check`: 0 problems). No new
source was needed and none was requested: no `needs-references.toml` was written.

## 1. What the design covers

Headline theorems and where they sit (target.md numbering → README):

| target.md | README | statement |
|---|---|---|
| T1 (proper birational maps of regular qe ℚ-schemes) | 8.5 | weak factorization respecting U with projectivity index |
| T2 (functorial factorization of blowings up) | 8.4 | section of `Fact_rs → Bl_rs` over ℚ |
| T4 (a) toroidal weak factorization | 7.2 | no characteristic hypothesis |
| T4 (b) functorial toroidal factorization | 7.3 | section of `TorFact_rs → TorBl_rs` |
| T3, T5 | proposed Part II (Scope) | D12 cut, see §4 |

Supporting areas: A (vocabulary) → Layer 0; B (diagonalizable groups, Luna) → Layers 1, 2; C (quotients of
`ℙ(E)`) → Layer 5; D (cobordisms) → Layer 6; E (locally toric/toroidal actions of AKMW) → Checks of 2.3 and 3.5
(D5: comparisons, no second proof); F (torification) → Layers 3, 4; G → Layer 7; H → Layer 8.

Route (D5, one proof): the Abramovich–Temkin 2019 route, read in full (abramovich-temkin2019 lines 1–1293 and
Appendix A, lines 1578–1751): cobordism by deformation to the normal cone (6.3) resolved functorially (6.4);
chambers (6.5); torification of chambers (8.1, AT2017 Theorem 5.4.2); resolution of chambers with toroidal charts
(8.2); principalization of torific ideals and toroidal resolution of the top diamonds (8.3); functorial toroidal
factorization (7.3, through ToricWeakFactorization §7.4); assembly (8.4). T1 by the route of target.md D4 (8.5),
re-checked: Γ → X₂ is an isomorphism over φ(U) because X₁ is separated; two applications of
`modification_domination`, Lemma 2.1.9 and LocalUniformization §3.2 make a U-admissible blow-up `Z₁` of X₁ that is
a φ(U)-admissible blow-up of X₂; ResolutionOfSingularitiesCharacteristicZero §7.5 resolves `Z₁` by blow-ups
disjoint from the preimage of its regular locus (which contains the preimage of U), so R is a blow-up of both
ends; 8.4 with `D₂ = ∅` twice.

## 2. Decisions taken in this design (beyond target.md)

1. **D7 dropped as a gap.** Normalized blow-ups enter only through torific and toroidal ideals. Their
   functoriality is AT2017's own (Corollary 4.4.7, Theorem 5.4.2 (iii), here 4.2/4.4) and ToroidalEmbeddings §5.2
   (base change along strict morphisms) with AdicCoefficientsAndComparisonsPartII §4.2; regular morphisms with
   `U′ = g⁻¹(U)` are strict (7.1). So `normalized-blowup-regular-base-change` is not needed; the definition (relative
   normalization of the Tau Ceti blow-up) is in the Conventions.
2. **D8 gaps restated.** (a) and (b) of target.md become two gaps on ResolutionOfSingularitiesCharacteristicZero:
   `functorial-resolution-of-pairs` (§7.6) and `functorial-principalization-of-monoidal-triples` (§7.7). Both
   include the toroidal-chart compatibility (AT2019 Hypothetical Statements 2.2.13 (3), 2.3.6 (3), which AT2019
   §5.3.6 derives in characteristic 0 from functoriality) and the principalization gap the `𝔾_a^k`/torus
   equivariance used in Lemma 5.4.2. The principalization gap asks for *locally monoidal* triples (AT2019 §2.3.5),
   which is what §5.4.1 uses; AT2019 obtains them through Proposition 2.3.9 (ℚ-absolute triples). That the
   triples of 8.3 are ℚ-absolute needs the charts `W_x → A_{M,ℚ}` to be regular morphisms; for neat charts this is
   flatness (Kato's Tor-independence) plus a regular closed fibre plus André's theorem (formally smooth over a
   quasi-excellent base implies regular), none of which AT2019 spells out — hence the gap is stated for locally
   monoidal triples, the supplier's choice of route. (c) (functorial Hironaka–Chow) moves with T3 to the Part II.
3. **Third gap** `kato-completed-local-structure` on CrystallineCohomology CR.5:log-algebra.4, the same statement
   ToroidalEmbeddings requests (AT2017 Lemma 2.3.9), needed for the equivariant formal-local description
   (AT2017 Theorem 3.2.14) behind strongly equivariant charts (3.2).
4. **Sign of `X±`.** With the sign rule of EquivariantIntersectionTheory (Conventions item 2), and AT2018's own
   coaction convention (aa9b7ac line 496: `µ#(a) = Σ a_n n`), a point has a limit at ∞ exactly when it lies in
   `V(A_{>0})`. AT2018 §5.1.17 (aa9b7ac lines 1234–1238) defines `X+` as "remove orbits with a limit at +∞" and
   writes `X+ = X ∖ V(A−)`; for 𝔾_m on `𝔸¹` with x of weight 1 this gives `X+ = ∅`, while no orbit but the origin has
   a limit at ∞. The roadmap defines `X₋`, `X₊` by limits (AKMW Definition 2.1.1 (2)), proves
   `X₋ = X ∖ V(A_{<0})`, `X₊ = X ∖ V(A_{>0})`, and records AT2018's opposite naming (1.4, with the witness). With this
   reading `(B^ss_{a_i})_± = B^ss_{a_i±}` (5.2), matching AT2019's labels in Theorem 5.2.2.
5. **AKMW Example 2.2.1** (target.md D11). Rendering printed p. 547 (akmw2002 PDF page 17) confirms the
   sentence "B₋/K* and B₊/K* are toric varieties defined by fans π(∂₊σ) and π(∂₋σ)". For `a = (1, 1, −1)` on `𝔸³`,
   `B₋ = {z₃ ≠ 0}` is the open of `∂₋σ = ⟨v₁, v₂⟩` and `B₋/K* ≅ 𝔸²` (coordinates `z₁z₃, z₂z₃`) is the toric variety of
   `π(∂₋σ)`, the quadrant, not of the star subdivision `π(∂₊σ)`. The following paragraph of the same example (B a
   cobordism between `π(∂₋Σ)` and `π(∂₊Σ)`) has the correct pairing. Matched with ToricWeakFactorization §2.2: with
   𝔾_m acting through `v₀`, `a = −v₀` in AKMW's notation, so `(X_Θ)₋` is the open of the *upper* boundary and
   TWF's base fan (lower boundary, its 5.2) is `X₊/𝔾_m`; computed on TWF's own witness cone in 6.1, Checks.
6. **AT2017 version.** AT2019 cites "[AT15b, Lemma 4.2.12]" for the relative affineness of the action on a torific
   blow-up; in arXiv v4 (the version read) §4.2.12 is "Signature" and the statement is Lemma 4.3.7; the README
   cites v4 numbering. AT2019's "[AKMW02, Proposition 4.2.2]" is Lemma 4.2.2 in the published AKMW
   (akmw2002 line 1575); the README cites Lemma 4.2.2.
7. **AT2017 Theorem 5.4.2** is stated in the form of Theorem 1.1.2 (free on a dense strongly equivariant open,
   ideal locally generated by invariants), as target.md D11 requires; the hypothesis holds for the interior
   chambers in 8.1 (free over the dense preimage of U).
8. **Lemma 4.2.1 of AT2019 for B.** The converse ("only if") of the inclusion criterion (3) is false for a
   general B and is not stated (5.2, Checks, an explicit B); (1) is stated under Assumption 4.2.3 (two fixed points
   in `P(E_0)`, `P(E_2)` give `B^ss_1 = ∅`). Only the "if" directions are used downstream.
9. **Remark 4.2.4 proved** (geometric quotients off walls): for a non-wall a every orbit of `B^ss_a` is closed in
   it, since its limits lie in `P(E_{b_min})`, `P(E_{b_max})` outside `B^ss_a`; then 1.3.
10. **Geometric quotient comparison** (target.md D11 item): AT2018's "every fibre one orbit" implies
    `IsGeometricQuotient` (SchemeAndStackFoundations §1.17); periodicity (WeightedBlowUps §0.5) is sufficient but
    not necessary (trivial action on `Spec k`). The first route draft used universal closedness of the scheme map,
    which is false (𝔾_m acting on `𝔾_m × 𝔸¹` by translation: the closed set `ts = 1` maps onto `𝔸¹ ∖ 0`); the README uses
    universal submersiveness from AT2018 Theorem 5.1.2 (i) instead.

## 3. Notions moved down from later roadmaps

None. Every supplier is on main or earlier in the merge order (the candidate is placed after
ToricWeakFactorization, position 464).

## 4. Proposed Part II

**WeakFactorizationOfBirationalMapsPartII** (D12 cut, as target.md allows): T3 (AKMW Theorem 0.3.1 case (1),
clauses (1)–(6), Remarks (1), (2); Włodarczyk 2009 Theorem 0.0.1 (2), (4), (5); Włodarczyk 2003 statement 0.0.1),
T5 (algebraic spaces), stacks and other categories (AT2019 Theorems 6.1.3, 6.4.5). Its inputs: 8.4; a functorial
Hironaka–Chow lemma (target.md D8 (c), AKMW §1.2.4, Lemma 1.3.1), owned by whichever roadmap that Part II
designates; blow-ups and regularity of algebraic spaces. Reason for the cut: the main roadmap already has 35
sections with three external gaps; T3/T5 add a fourth gap and a second category of objects. The equivariant
Bittner presentation (consumer MotivesAndAlgebraicCycles) needs the Part II; the non-equivariant one needs only
8.5.

## 5. Gaps (what the named suppliers must provide)

| slug | supplier, section | needed by |
|---|---|---|
| `functorial-resolution-of-pairs` | ResolutionOfSingularitiesCharacteristicZero §7.6 | 6.4, 8.2, 8.4 |
| `functorial-principalization-of-monoidal-triples` | ResolutionOfSingularitiesCharacteristicZero §7.7 | 8.3, 8.4 |
| `kato-completed-local-structure` | CrystallineCohomology CR.5:log-algebra.4 | 3.2 |

Statements in the README, "Exact supplier contracts".

## 6. Ownership and duplication

- By object, on main and at the open heads (`roadmaps grep`, `roadmaps show`): no roadmap states weak
  factorization of birational maps, birational cobordisms with a 𝔾_m-action, torification, toroidal actions or
  Luna's lemma for diagonalizable groups (as triaged; re-checked for the relative quotient `X ⫽ G` over a non-affine
  base: WeightedBlowUps §0.3 has only the affine quotient and §0.5 periodic rings; cited, not restated).
- Composites of blow-ups: LocalUniformization §3.2 (open, merge order 431) owns them (Stacks 080B there); cited in
  0.2 and 8.5 instead of a Stacks tag.
- Functorial saturated monoidal desingularization (IT14 Theorem 3.4.9, AT2019 Lemma 5.4.3): owned by
  AdicCoefficientsAndComparisonsPartII §4.3 (main), functorial for monoidally smooth, in particular strict,
  morphisms; cited in 8.3.
- ToroidalEmbeddings is a board design (accepted), not a pull request: `roadmaps resolve` reports "ToroidalEmbeddings
  §§2.2: no roadmap ToroidalEmbeddings on main or in an open pull request" — expected; its sections were read in
  `packages/ToroidalEmbeddings/design/README.md`. Its Scope sends toroidal weak factorization, torification and
  toroidal group actions here; its Downstream consumers lists the sections cited.
- Open-PR suppliers read at their heads (`roadmaps show`): ToricWeakFactorization (#4746; section ids identical
  to the board package), WeightedBlowUps (#4787), LocalUniformization (#4741), IntegralClosureOfIdealsAndReductionsPartII
  (#4686, §6.5), ConeComplexesAndSubdivisions (#4702). No `Suggested.lean` exists at this stage, so no declaration
  name of another roadmap is reused.
- Ids cited on main against open revisions: the open SchemeAndStackFoundations revision keeps §§0.3, 0.21, 1.13,
  1.17, 4.12, 4.13, 4.17 with the same headings at its head; the open pull request touching
  ResolutionOfSingularitiesCharacteristicZero changes references only. `roadmaps overlaps
  WeakFactorizationOfBirationalMaps` has nothing to report (the roadmap is in no pull request yet). Nothing here
  depends on an id that only an open revision defines.

## 7. Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 proper birational maps | dim ≤ 1 regular; `𝔸¹ → ℙ¹`; Cremona | dim 1: Γ → X_i quasi-finite (fibres over closed points are proper closed subsets of a curve), proper ⇒ finite, finite birational onto normal ⇒ iso; `𝔸¹ ⊆ ℙ¹`: graph proper over `𝔸¹`, not over `ℙ¹`; Cremona undefined exactly at 3 points | holds | composite: graph closure only *closed in* the image of `Γ₁ ×_{X₂} Γ₂` (draft said "is the image") |
| 0.2 blow-ups as steps | `(x², xy)` on `𝔸²`; Hironaka; cusp | `(x², xy) = (x)(x, y)`, ideal attached = `(x, y)`; the cusp normalization *is* a blow-up (of the maximal ideal) | draft Check on the cusp was false | Check replaced by the invertible-factor Check; Y integral added |
| 0.3 normal crossings | `V(y − x²)` vs `V(xy)`; `V(x, y)` in `V(x)` ⊆ `𝔸³` | parabola tangent to `y = 0`; line inside the component cut out by parameters x, y | holds | — |
| 0.4 weak factorizations | `I = O`, `D₂ = ∅`; `V(I) ⊆ D₂` | `U = X₂ ∖ V(I)`; `U = X₂ ∖ D₂` | holds | condition (2) attributed to the blowing-up version only |
| 1.1 relative quotient | weights `(1, −1)` on `𝔸²`; `𝔾_m ⊆ 𝔸¹`; `ℙ¹` | `A₀ = k[xy]`, 3 orbits over 0; quotients of `𝔾_m` and `𝔸¹` both `Spec k`; `ℙ¹` not affine | holds | — |
| 1.2 stabilizers, fixed schemes | weights (1, 2); `μ₂` on `ℤ[x]` | stabilizer of (0, 1) is `μ₂`; coinvariant ideal `(x)`, fixed scheme `V(x)` regular; pointwise locus `V(2x)` singular at (2, x) | holds (draft Check was wrong: confused the two loci) | Check rewritten |
| 1.3 geometric quotients | `𝔸² ∖ 0` weights (1, 1); trivial action; `𝔾_m × 𝔸¹` translation | ℙ¹ geometric; `Spec k` geometric, not periodic; `ts = 1` ↦ `𝔸¹ ∖ 0` not closed | route corrected | universal closedness replaced by universal submersiveness |
| 1.4 `X±`, sign | weight 1 on `𝔸¹`; (1, 1, −1) on `𝔸³` | `X₋ = ∅`, `X₊ = 𝔸¹ ∖ 0`; `X₋/𝔾_m = 𝔸²` (`z₁z₃, z₂z₃`), `X₊/𝔾_m = Bl₀𝔸²`; AT2018's formula gives `X+ = ∅` | AT2018 naming opposite | recorded as Check |
| 2.1 strong equivariance | `𝔾_m ⊆ 𝔸¹`; translation | `𝔸¹ ×_k k = 𝔸¹ ≠ 𝔾_m`; `𝔾_m × S ≅` itself | holds | — |
| 2.2 inertness | `x ↦ x²`, weights 1 → 2 | stabilizers trivial upstairs vs `μ₂` at `u ≠ 0` | not pointwise inert, as claimed | — |
| 2.3 Luna's lemma | `𝔾_m ⊆ 𝔸¹` (étale) | special orbit `𝔾_m` ↦ non-special orbit | hypothesis of (ii) fails, consistent | AKMW 1.7.1 comparison rewritten exactly |
| 3.1 simple/toroidal | weights (1, −1) with `V(xy)`; (1, 1) with ∅; swap | chart `(a, b) ↦ a − b`; stabilizer 𝔾_m acts on the stratum `𝔸²`; swap permutes `ℕ²` | holds | — |
| 3.2 strongly equivariant charts | (route) | invariant completion `C_x⟦M₀⟧⟦t⟧/(θ)`, dim `rk M₀ + r` | needs Kato | gap announced |
| 3.3 toroidal quotients | (1, −1) with `V(xy)`; (1, 1, −1, −1) with ∅; `μ₂` char 2 | `M̄₀ = ℕ(1, 1)`, `t = xy`; quotient `uv = st` singular; `x ↦ x²` not log smooth (torsion 2) | holds; draft Check (weights (1,1) on `(𝔸², V(x))`) tested nothing | replaced by the quadric-cone Check |
| 3.4 enlarging boundary | (1, 1) with ∅ | `d = 2`, σ = {1, 1}, `U′ = 𝔸² ∖ V(xy)` | holds | "can be taken" |
| 3.5 `X±⫽𝔾_m` | (1, −1) with `V(xy)`; (1, 1, −1) with `V(xyz)` | identity of `Spec k[xy]`; `M₀ = ⟨(1,0,1), (0,1,1)⟩`, `X₊⫽ → X⫽` = `Bl₀𝔸² → 𝔸²` | holds | — |
| 4.1 torific ideals | (1, −1); (1, 1, −1); `I_{−1}` on `𝔸¹` vs `𝔾_m` | `(xy)`; σ⁰ = {1,1,−1,−1}, `(x,y)²(z)²`; `I_{−1} = 0` on `𝔸¹`, unit on `𝔾_m` | draft Check used `I_1`, which restricts correctly (tested nothing) | Check uses `I_{−1}` |
| 4.2 torific blow-ups | (route) | toric charts `A_{M′_i}`, `M′_i` saturation of `M[m_j − m_i]` | holds | — |
| 4.3 torification | free; normal cone; (1, 1) with ∅ | `I_S = 1`; σ = {1}, ideal `(x)`; `I_{σ⁰} = (x,y)²·0 = 0`, `I_σ = (x,y)²` | holds (not full ⇒ empty balanced torification) | — |
| 4.4 by blowings up | (1, −1) with `V(xy)` | σ⁰ = ∅ (conormal of O in C is 0), `I_X = O` | holds | hypothesis of Theorem 1.1.2 added (D11) |
| 5.1 `P(E)` quotients | E weights 0, 1 | `un₀ = V(T₀)`, `ss₁ = {T₁ ≠ 0}`, `ss₂ = ∅` | holds | — |
| 5.2 walls | Veronese of `ℙ¹`; orbit + fixed point; two fixed points | walls 0, 2; `(B^ss_0)₊ = {T₀T₁ ≠ 0}`; `B^ss_1 = B^ss_3`; `B^ss_1 = ∅` | (3) converse and (1) fail without 4.2.3 | stated only as true |
| 6.1 cobordisms, toric model | TWF cone `⟨(e₁,0),(e₂,0),((1,1),1)⟩`; AKMW `a = (1,1,−1)` | weights −1, −1, 1; `(X_Θ)₋ = {z₁ or z₂ ≠ 0}`, quotient `Bl₀𝔸²`; AKMW printed pairing swapped | holds with the stated pairing | Check of the printed swap |
| 6.2 cobordism of blowings up | `I = O`, `D₂ = ∅` | `B° = 𝔾_{m,X₂}`, `B°₋ = B^ss_{a₀+}` (b_min = a₀ and x ∉ `P(E_{a₀})`) | holds | — |
| 6.3 deformation to normal cone | `I = O`; `I = (x, y)` on `𝔸²` | `B_I = ℙ¹_{X₂}`; `ss₀` total space of `O(−E)`; `un₂ = X₁ ∪ 𝔸²` | holds | — |
| 6.4 functorial cobordism | `D₂ = ∅`, X₂ regular | `X_i′ = X_i` | holds | extreme walls stated before Veronese |
| 6.5 chambers | `I = O` | one interior chamber, identity chain | holds | — |
| 7.1 regular morphisms strict | smooth projection; identity with mismatched boundary | `Σ_g` identity; `0 → ℕ` not strict | holds; `dim O_{x′} = dim O_{x′}/I_xO_{x′} + rk` by flatness | — |
| 7.2 toroidal factorization | Cremona with toric boundary | rays `e₁, e₂, −e₁−e₂` subdivided at `e₁+e₂, −e₁, −e₂`; rays `−e₁, −e₂, e₁+e₂` at `−e₁−e₂, e₁, e₂`; each family no two in a cone (maximal cones) | `l = 2, i₀ = 1` | — |
| 7.3 functorial toroidal | origin of `(𝔸², V(xy))` | `f = −min(a, b)` | the theorem does not single out the one-step chain | Check reworded ("may serve as") |
| 8.1 torification of chambers | over U | interior chambers `𝔾_{m,U}`, free ⇒ toroidal ⇒ `J_i = O` | holds | freeness hypothesis of 4.4 checked |
| 8.2 resolution, charts | (route) | `P = M_O ⊕ K_O ⊕ ℕ^{σ_O}`, `K_O = 0` or `nℤ` (torsion free ⇒ chart on X, 3.2) | holds given the gap | — |
| 8.3 principalization | (route) | AKMW Lemma (not Proposition) 4.2.2 | locator corrected | — |
| 8.4 T2 | `S₃` on `ℙ²` with three points | every centre `S₃`-stable; a single point is not | holds | "in `V_l = ℙ²`" made explicit |
| 8.5 T1 | Cremona; dim ≤ 1; AKMW 0.1.1 | `l = 2, i₀ = 1` (or 6, 3); `l = 0`; components of a regular centre disjoint and irreducible | holds | — |
| Conventions: sign witness | 𝔾_m on `𝔸¹_ℤ`, x weight 1 | `x(t·p) = t·x(p)`; limit at 0 always, at ∞ only the origin | recomputed in 1.4, 5.2, 6.1 | — |

Context/generality: every statement's hypotheses are in its sentence (no `Suggested.lean` at this stage). Generality
matches the sources: diagonalizable groups `D_L` throughout Layers 1–4 (AT2019 needs only 𝔾_m; the general group
is kept, as the sources state it); toroidal factorization over any toroidal schemes (no characteristic); T1, T2 over
ℚ only, as the resolution inputs are.

## 8. Sources

All texts were in the cache; none unreadable. Extractions read: abramovich-temkin2019 (in full, §§1–5 and
Appendix A), abramovich-temkin2017 (§§1, 3.1–3.6, 4.2–4.7, 5.3–5.5), abramovich-temkin2018 (§§1.3, 3.1–3.2, 5.1,
5.3–5.6), akmw2002 (§§1.7, 2.1–2.6, rendered p. 547), wlodarczyk2009 (Theorem 0.0.1), stacks (0C5R, 0C5S). The
manifest's `stacks` locator now lists only the tags the README cites (0C5R, 0C5S); its version note keeps the
triage's record of 080A, 080L. Nothing suspicious was found in any fetched text.

## 9. Dependency check

```
candidate: WeakFactorizationOfBirationalMaps is not in the merge order yet; checked as if placed after ToricWeakFactorization (the intake inserts it when its design is accepted)
depcheck: 46 roadmaps, 174 edges, 0 problem(s)
```

Full gate on a scratch copy (README with a placeholder `Suggested.lean` and a copied `metadata.toml`): every check 0
except `depcheck: NOT IN ORDER` (design stage) and `git` (scratch copy is no repository), as expected.
