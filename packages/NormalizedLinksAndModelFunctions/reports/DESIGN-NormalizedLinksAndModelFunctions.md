# Design report: DESIGN-NormalizedLinksAndModelFunctions

Files: `packages/NormalizedLinksAndModelFunctions/design/README.md` (5 layers, 27 sections),
`packages/NormalizedLinksAndModelFunctions/design/plan.json` (27 targets, 64 tests, 0 gaps;
`design.validate_plan`: no problems), `packages/NormalizedLinksAndModelFunctions/sources.toml`
(14 sources, `sources check`: 0 problems). No `needs-references.toml`: every cited text was read.

## What the design covers

Inputs read: `target.md` (D1–D9), the full filing (board issue #26497, read-only), the TARGET report,
and the supplier sections listed under "Citations" below. Every section of the filing's Layers 1–5 is
planned here or moved, as recorded in the label table.

| Layer | Sections | Content |
|---|---|---|
| 1 | 1.1–1.7 | seminorms bounded by one; `X^ℶ` for locally Noetherian `X` with its final topology; centre and support; functoriality; scaling; values of ideals; comparison with the analytification over a trivially valued field |
| 2 | 2.1–2.6 | tubes and punctured tubes (with the completion form); invariance under modifications outside `Z`; normalized links and slices; generic fibres of models over a complete DVR as slices; links at infinity and at closed points; de Felipe's map from `RZ(X, x)` |
| 3 | 3.1–3.3 | divisorial points in the three senses; functions of ideals and vertical fractional ideals, vertical blow-ups; integral closure on the punctured tube |
| 4 | 4.1–4.4 | density of functions of ideals on slices; flag ideals and `PL(X)`; model functions `𝒟(X)`; density of divisorial points |
| 5 | 5.1–5.7 | dual complexes and cone complexes of SNC divisors; monomial points and the skeleton of a pair; the retraction; the skeleta of JM, MN, BFJ16 as instances; log resolutions of a pair; the limit theorem for a pair; JM's limit theorem on `Val_X` |

### Decisions taken against the target, with reasons

1. **Carrier generality: locally Noetherian schemes, no base field.** target.md D9 already fixes the
   carrier as pairs `(ζ, p)`; every Layer-1 proof (gluing, compactness, Hausdorffness, centre and
   support, functoriality, scaling, values of ideals) is affine-local and uses only Noetherianity, so the
   definition is made at that generality (the brief's "general library" principle). Effects: the DVR
   setting of filed 2 (f) becomes the slice `|ϖ| = e⁻¹` of `T(𝒳, 𝒳_k)` (2.4), so `𝒳̂_η = NL(𝒳, 𝒳_k)`
   and filed 2 (g) (Fantini's equal-characteristic comparison) becomes a Check of the partial slices of
   2.3; the trivially valued setting is 1.7. Of the filing's "General pairs" (moved to the Part II by
   target.md D2), items (1) (spaces, topology, compactness, completion, invariance), (2) (slices of models
   in mixed characteristic), the density half of (6) (4.1) and (7) for Noetherian quasi-excellent
   `ℚ`-schemes (5.5–5.6) are now covered here; items (3)–(5), the divisor description in (6) beyond BFJ08's
   setting, (7) outside `ℚ`-schemes and (8) stay in the proposed Part II.
2. **Hausdorffness without separatedness; generation of the topology for Noetherian `X`.** target.md
   1 (b) says Hausdorff for separated `X`, and D8 asks to prove BJ's generation statement for proper `X`.
   The separation argument of 1.6 (ideal of `{c(y)}‾`, or a coherent extension of `(f) + 𝔪^N`) works for
   every locally Noetherian `X`, so `X^ℶ` is always Hausdorff (Check: the line with doubled origin, where
   `i_X` is not injective but `X^ℶ` is Hausdorff); with compactness, the `v(𝔟)` generate the topology for
   every Noetherian `X`. BJ's Lemma 2.3 and Theorem 2.2 then hold for every Noetherian `X` (4.2).
3. **Thuillier's analytic structure only for finite type.** For `X` locally of finite type the pieces
   `U^ℶ` need not form a quasinet: on the line with infinitely many origins the trivial point of the
   generic point lies in the closure of `⋃_{n>N}(Uₙ^ℶ ∖ {|u| = 1})` for every `N` (each `Uₙ^ℶ` carries its
   own topology, in which that point is a limit of `|u| = r → 1`), so no finite union of pieces is a
   neighbourhood. The README states the identification with Thuillier's `k`-analytic space for `X` of
   finite type and keeps the topological carrier for locally finite type (1.2, Check).
4. **One skeleton and one retraction.** JM's `QM(Y, D)`/`r_{Y,D}`, MN's `Sk(𝒳)`/`ρ_𝒳`, BFJ16's
   `emb_𝒳`/`p_𝒳`, BFJ08's `|Δ(π)|`/`r_π` and BdFFU's `Δ^N_π`/`r^N_π` are the same construction for an SNC
   divisor on a scheme regular along it (5.2–5.3), restricted to different domains and slices; the design
   states it once and identifies the sources' objects in 5.4 and 5.6. The filing's 5 (d)(ii) (BFJ08, "to
   be read from the source") and (iii) (BdFFU) are stated as instances of one limit theorem for log
   resolutions of a pair `(X, 𝔞)` over a Noetherian quasi-excellent `ℚ`-scheme with `X ∖ Z` regular (5.6),
   whose proof is BFJ16's (compactness and density) with ResolutionOfSingularitiesCharacteristicZero
   §§7.5, 7.7 for directedness. JM's theorem on all of `Val_X` stays separate (5.7).
5. **BFJ16 §2 in every residue characteristic, and for proper `X`.** D8 asked whether §2 uses residue
   characteristic zero: it does not (Proposition 2.2 uses normality and Lemma 1.4; Corollaries 2.3–2.5 use
   only Proposition 2.2 and compactness; BFJ16 line 229 is the only use, for the existence of SNC models
   in §1.1). Density of model functions and of divisorial points is stated for normal integral proper
   `X` (proper models suffice: max-stability, separation and constants need no projectivity); the
   generation of `𝒟(X)_ℤ` by vertical ideals keeps BFJ16's projectivity (Lemma 1.4). MN Proposition
   2.4.12 (normal separated `X` of finite type) follows by Nagata compactification
   (EtaleCohomologyFoundations §G.2) and MN's removal argument.
6. **Order on models: morphisms of models, not vertical blow-ups.** BFJ16 orders models by vertical
   blow-ups. Making "every model is dominated by an SNC model" hold in that order would need the
   principalization of ResolutionOfSingularitiesCharacteristicZero §7.7 to be a composite of blow-ups with
   centres in the special fibre, which §7.7 does not assert (the gap LocalUniformization records as
   *principalization-by-blowups*). With MN's order (2.2.1) no such statement is needed; for Proposition
   2.2, a model dominating `𝒳` is dominated by a vertical blow-up of `𝒳` by SchemeAndStackFoundations §4.12
   (*modification_domination*), which is all Lemma 1.4 needs. No gap is recorded.
7. **Normalized blow-ups (D3) confirmed.** The vertical blow-up is Mathlib's relative normalization along
   the generic point of Tau Ceti's blow-up; invertibility of `𝔞·𝒪` is
   `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase` pulled back.
8. **Closed points (filed 2 (d), last item) without dF's and BFJ08's hypotheses.** The slice by `𝔪` and the
   completion form of 2.1 give `NL(X, ζ) ≅` normalized semivaluations of `𝒪` and of `𝒪̂` for every closed
   point of every locally Noetherian `X` (2.5).
9. **de Felipe Proposition 5.1 moved.** Filed 2 (h) has two statements. Proposition 2.12 (the map from
   `RZ(X, x)`, continuous and surjective) stays (2.6) in de Felipe's setting. Proposition 5.1 (largest
   Hausdorff quotient at a normal surface point) is proved in dF §5 through the surface theory that the
   target already leaves to a later roadmap (dF Theorem B, Fa §§7–10); it moves to the Part II with it.
10. **Comparison of algebraic and formal model functions (D5).** The design states the inclusion
    (completion of a projective model is an admissible formal model, and `φ_D` is TropicalAndBerkovichArithmetic
    §6.1's function of the completed divisor) and not the converse, which needs Raynaud's theorem on
    admissible blow-ups (MN, proof of Proposition 2.3.2); neither density theorem is restated by the other.
11. **Corrections kept, each with a computed witness in the README:** Th Définition et Proposition 4.4 (2)
    (5.1, Check), BdFFU Proposition 2.4 (b) (5.3, Check), JM Remark 4.11 (5.7). A slip in BdFFU's proof of
    Proposition 2.4 (it says "convex" where the statement (a), correctly, says "concave" for `ν(𝔞)`) does not
    affect any statement; the README states concavity (5.2, 5.6).
12. **Suppliers named in the filing but not used:** MultiplierIdealsOfPairsAndPointSeparation §9.10a
    (not on main, not in the merge order, found only inside a multi-roadmap revision pull request);
    LogCalabiYauPairs §3.1 (open pull request, not in the merge order). The README does not name them; see
    "Ownership" below. DiamondsAndVStacks §D5.13 and AdicSpacesPartIII §R2.3 are named only in the
    scope line for the Part II.

### The filed labels

Sibling targets cite this roadmap by the filing's labels; they map to the README as follows (the filing
has no item 2 (e)).

| Filed | README |
|---|---|
| 1 (a)–(g) | 1.1–1.7 |
| 2 (a), (b) | 2.1, 2.2 |
| 2 (c) | 2.5 (link at infinity) |
| 2 (d) | 2.3; 2.5 (closed points) |
| 2 (f), (g) | 2.4 |
| 2 (h) | 2.6 (dF Proposition 2.12); dF Proposition 5.1 → Part II |
| 3 (a), (b), (c) | 3.1, 3.2, 3.3 |
| 4 (a)(i), (b)(i), (d) | 4.3 |
| 4 (a)(ii), (b)(ii) | 4.2 |
| 4 (a)(iii), (b)(iii) | 2.5, 4.1 |
| 4 (c) | 4.4 |
| 5 (a) | 5.1 |
| 5 (b), (c) | 5.2, 5.3, 5.4 |
| 5 (d)(i) | 5.7 |
| 5 (d)(ii)–(iv) | 5.5, 5.6 |
| 5 (e) | Part II |

ToroidalSemistableReduction's filing cites "Layer 5": that is 5.1–5.6 here.

## Adversarial pass

One row per statement; values computed by hand.

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1 `M₁(A)` empty iff `A = 0` | `A = 0`; `A = k` | `p(1) = p(0)` impossible; `k`: trivial point | holds | Check |
| 1.1 non-archimedean | `ℤ` with `|·|₂`, `|·|_∞` | `|2|_∞ = 2 > 1` excluded; `|1+1|₂ = 1/2 ≤ 1` | `p ≤ 1` forces ultrametric | Check |
| 1.1 support ⊆ centre, centre = `centerIdeal` | `x_r` on `k[u]` | support `0`, centre `(u)`; `σ(0)`: both `(u)` | holds; signature `centerIdeal (w : Valuation K Γ₀) (hR : ∀ r, w r ≤ 1)` with `R = K = A` read at the pin | none |
| 1.1 localization | `A = k[u]`, `𝔭 = (u)` | `p(s) = 1` for `s ∉ (u)`; set `{p(s) = 1 ∀ s ∉ 𝔭}` closed | homeomorphism onto a closed set (not "centre exactly 𝔭": all points with centre ⊆ 𝔭) | wording fixed |
| 1.2 Hausdorff for all `X` | doubled origin | twins `y₁, y₂` with `|u| = r`: ideal of origin 2 has `v = −log r` at `y₂`, `0` at `y₁` | Hausdorff; `i_X` not injective | target's "separated" dropped |
| 1.2 quasinet | infinitely many origins | `σ(η)` in closure of `⋃_{n>N}(Uₙ^ℶ ∖ {|u|=1})` | not a quasinet | analytic structure only for finite type |
| 1.2 compactness | `X = ⊔_{n∈ℕ} Spec k` | `X^ℶ` infinite discrete | not compact; hypothesis quasi-compact needed | stated with it |
| 1.3 anticontinuity | `𝔸¹`, `c⁻¹(0)`, `c⁻¹(𝔾_m)` | `{|u|<1}` open; `{|u|=1}` closed | holds | Check |
| 1.3 `σ(ξ)` characterization | `p` with values in `{0,1}` | kernel = centre ⇒ `σ` | holds | none |
| 1.4 functoriality | `u ↦ u²`; `Spec k → 𝔸¹` | `x_r ↦ x_{r²}`; point ↦ `σ(0)` | holds | Checks |
| 1.5 scaling | `x_r^t`; `|·|_∞^2` on `ℤ` | `x_{r^t}`; `4 > 2` | ultrametric needed for `t > 1` | Check |
| 1.6 laws | `(u², uw)` at `(1, 2)` | `min(2,3) = 2`; product with `(u)`: `3 = 2+1` | holds | Check |
| 1.6 generation of topology | `X` Noetherian vs `X = ⊔ₙ Spec k` | compact Hausdorff needed for "separating ⇒ generating" | stated for Noetherian | none |
| 1.7 injective iff separated, bijective iff proper | `𝔸¹`, `ℙ¹`, doubled origin | `e^{deg}` uncentred on `𝔸¹`, centred at `∞` on `ℙ¹`; twins identified | holds | Checks |
| 2.1 local description, emptiness | `Z = ∅`; `Z = X` | `T = ∅` both | holds | none |
| 2.1 completion | `k[u]`, `(u)` | `x_r ↦ r^{ord}` on `k[[u]]`; `σ(0)` ↦ kills `u k[[u]]`; `σ(η)` (`|u| = 1`) outside tube | holds | Check |
| 2.2 invariance | blow-up of origin of `𝔸²`; `𝔸² ∖ {(1,0)} → 𝔸²` | `(1, √2) ↦ (1, √2 − 1)`; non-proper map misses centred points | properness needed | Check (first draft used a non-open set; replaced) |
| 2.3 slices | `𝔸¹`: `(u)`, `(u²)`; `𝔸²`: `𝔪`, `(u, w²)` | `x_{1/e}`, `x_{e^{-1/2}}`; `(2,1) ↦ (1, 1/2)` | homeomorphic, different sets | first draft's Check sent `(1,1)` wrongly; fixed |
| 2.3 specialization image | `Spec k[u,w]/(uw)`, `Z = V(u)` | image = origin | `Z ∩ (X∖Z)‾` | Check |
| 2.4 generic fibre | `Spec R[x]`; `xy = ϖ`; `X` as its own model | disc; annulus `e⁻¹ ≤ |x| ≤ 1`; `∅` | holds | Checks |
| 2.4 normalization `|ϖ| = e⁻¹` | `v(ϖ) = 2` alternative | `x_E` at `N_E = 2` would not lie on the slice | witness | Check in 3.1 |
| 2.5 link at infinity | `ℙ¹`, `Z = ∞` | `T = {e^{t·deg}}`; `e^{−t·deg}` has `|1/u| = e^t > 1` | sign fixed | Check (first draft had the wrong sign) |
| 2.5 closed points | dF hypotheses dropped | slice by `𝔪` + 2.1 | holds for every locally Noetherian `X` | decision 8 |
| 2.6 de Felipe's map | lexicographic `(1,0),(0,1)` on `𝔸²` | `ν₁ = ord_u` not centred at `x`, `j = 2`, `π(ν) = ord_w` mod `u`, value `1` on `𝔪` | holds | Check |
| 3.1 divisorial points | `ord₀` on `𝔸²`; `(1, √2)`; transcendental arc; trivial point | trdeg `1 = 2−1`; rank 2; trdeg `0`; not divisorial but in `X^div` | holds | Checks |
| 3.1 `x_E` | blown-up node | `N_E = 2`, `v(x) = v(y) = 1/2` | midpoint | Check |
| 3.2 vertical ideals | `(x, ϖ)` on disc; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; `+1` | holds; opposite sign would make effective divisors negative | Checks |
| 3.3 integral closure | `(u², w²)` vs `uw`, `u`; `Spec k[u,w]/(uw)`, `Z = V(u)` | `v(uw) ≥ 2 min`; `1 < 2`; `v(w) = ∞` on `T` but `w ∉ (u)‾` | nowhere density needed | negative Check added |
| 4.1 lattice | `max(log|𝔟| − log|𝔠|, …)` | `= log|𝔟𝔠′ + 𝔟′𝔠| − log|𝔠𝔠′|` | ℚ-span max-stable | route |
| 4.1 cosupport | `𝔟 = (w)` on the `𝔪`-slice | `−∞` at support `w = 0` | `V(𝔟) ⊆ Z` needed | Check |
| 4.2 flag ideals | `𝔟 + (ϖ)`; constant `1`; scaling | `max(log|𝔟|, −1)`; `1`; `max(log|𝔟|, −t)` | holds; never-zero family gives `+∞` | Checks |
| 4.3 model functions | blown-up node; `ℙ¹_R` with `(x, ϖ)` | `0 + 0 + 2·½ = 1`; `−1` at `x_E`, `0` at Gauss point, `0` off the disc | holds | Checks (first draft used the non-proper `Spec R[x]` and a function that is `max(log|x|,−1)` only on the disc; fixed) |
| 4.4 divisorial density | `Spec K`; `ℙ¹` over a trivially valued field | single `x_E`; `t·ord_p` dense, `σ(p) = lim_{t→∞}` | holds; dim 0: `X^div = X^an` | Checks |
| 5.1 order dependence | chain of three curves | vertex `2` is `d₀` and `d₁` for `1<2<3`, not for `2<1<3` | correction confirmed | Check |
| 5.1 cone complex | two curves meeting twice | two quadrants sharing both rays | admissible (ConeComplexes §1.1) | Check |
| 5.2 monomial points | `(1, √2)`, `(1, 0)`, `(1, 2)` | `v(u+w) = 1`; `0`; `ord_{E′}` after two blow-ups | holds; "min over positive weights" variant gives `1` at `(1,0)` | Checks |
| 5.3 inequality and sign | `(1,2)` in `(u, w−u)` | `ρ = ord₀`, `v(w−u)`: `1 < 2` | `≤`; BdFFU printed `≥` gives `1 ≥ 2` | correction Check |
| 5.3 off-`D` centres | centres `(1,1)` and `(1,0)` | trivial point; `2·ord_{w=0}` | holds | Check |
| 5.4 identifications | annulus SNC model; two components meeting twice | `p(|x| = e^{-a}) = (a, 1−a)`, `0 < a < 1`; `ev` merges two edges | uniqueness of `emb` via rationally independent points | route corrected (pointwise uniqueness fails at `(1,1)`, continuity gives uniqueness) |
| 5.5 log resolutions | blow-up of origin then a non-stratum point; circle | skeleton grows to a segment; barycentric subdivision 4+4 | holds; stratum blow-ups keep the skeleton | Checks |
| 5.5 density of `X∖Z` | `Z = X`, `𝔞 = 0` | not invertible | hypothesis needed | Check |
| 5.6 limit | `𝔸²_ℚ`, `𝔪`; regular curve | vertex, then segment `ord_E – ord_{E′}`; one point | holds | Checks |
| 5.6 retraction decreases | `(1, √2)` | `ord_E(w) = 1 ≤ √2` | holds | Check |
| 5.7 JM density | `Spec ℚ`; `𝔸¹_ℚ` | `{trivial}`, no divisorial; star of rays | dimension hypothesis needed | correction Check |

Context and generality checks: every statement carries its hypotheses in the sentence (locally Noetherian
for the carrier, Noetherian for compactness, quasi-excellent `ℚ`-scheme with `X ∖ Z` regular and dense for
5.5–5.6, the source settings for 2.6, 4.3 and the instances). Library claims were read at the pins: Mathlib
`1b1ccf4` (`MulRingSeminorm`, `MulRingSeminorm.ext`, `ContinuousMap.sublattice_closure_eq_top` with
`Set.SeparatesPointsStrongly`, `AlgebraicGeometry.Scheme.Hom.normalization` (relative normalization of a
qcqs morphism), the three valuative criteria, `AdicCompletion`, `SSet`, `SimplexCategory`,
`LocalSubring.exists_le_valuationSubring`, `Real.rpow`, `Topology.IsInducing`); Tau Ceti `2fd255d`
(`Valuation.centerIdeal` on a ring `K` with `[Ring K]`, `isPrime_centerIdeal`, `mem_centerIdeal`;
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `isProper_blowupToBase`,
`isEffectiveCartier_comap_blowupToBase` in namespace `AlgebraicGeometry.Scheme.IdealSheafData`;
`TauCeti.AlgebraicGeometry.IsNormalScheme`). The pins have no Berkovich space, analytification, formal
completion of a scheme along a closed subscheme or strict normal crossings divisor (Tau Ceti: no
`NormalCrossing` file); these come from the roadmaps cited.

## Ownership against open work

- Searches (`roadmaps grep -i`, no `-E`, main and all open pull requests): `Thuillier`, `semivaluation`,
  `normali[sz]ed link`, `punctured tube`, `dual complex`, `quasi-monomial`, `flag ideal`, `skeleton`,
  `centred seminorm|centered seminorm`, `Berkovich space of`, `reduction map`. Results: no owner of the
  objects owned here; hits are Chambert-Loir–Thuillier heights, rigid tubes, simplicial skeleta, the
  revisions in the multi-roadmap pull requests (#3027, #4172 and others; revisions are never suppliers),
  TropicalAndBerkovichArithmetic §0.23 (compared) and ICP2's exclusion line for quasi-monomial
  valuations. The triage's broader table (TARGET report §2) was not contradicted.
- The 38 open new-roadmap pull requests listed in the brief: IntegralClosureOfIdealsAndReductionsPartII
  (#4686) and ConeComplexesAndSubdivisions (#4702) are suppliers, read at their heads; SchemeAndStackFoundations
  has an open revision and is cited as on main (§§0.21, 4.11, 4.12, 4.17, unchanged at the triage's check);
  DefectOfValuedFields, AlgebraicFoliations and the others do not touch these objects. The board's index of
  packages under review is empty. LocalUniformization is a board design in the merge order (position 431),
  cited at its design README (§§1.1, 1.2, 2.2, 2.5, 6.3); its Scope lists "spaces of real valuations and model
  functions" as outside it and names this subject among its consumers.
- LogCalabiYauPairs (open pull request, not in the merge order) defines dual complexes of normal crossing
  pairs on smooth varieties. The strict case on Noetherian schemes is owned here (5.1); when that roadmap is
  ordered after this one, its strict case should cite 5.1. The README does not name it.
- No declaration name of `Suggested.lean` is fixed at this stage; the plan's proposed names avoid the
  namespaces of the roadmaps read (no `ConeComplex.*`, no `IsReesValuationSet`, no `SNCData` redefinition:
  5.1 builds on SchemeAndStackFoundations' `SNCData`).

## Notions moved down from later roadmaps

None.

## Proposed Part II

`NormalizedLinksAndModelFunctionsPartII` (toroidal skeleta, homotopy types and general pairs):
Thuillier §§2–3 (skeleta of toric varieties and simple toroidal embeddings, Théorème 3.26, Corollaire
3.27), Th Définition et Proposition 4.6 and ACP's complexes for normal crossings divisors that are not
strict, Th Proposition 4.7, Théorèmes 4.8, 4.10 and Fa Remark (3.18) (filed 5 (e)), dF Proposition 5.1 with
the surface theory (Fa §§7–10, dF Theorem B), and the remaining "General pairs" items (comparisons with
DiamondsAndVStacks §D5.13, TropicalAndBerkovichArithmetic §§0.28, 0.31 and AdicSpacesPartIII §R2.3; the
asymptotic Samuel function on the punctured tube; the description by divisors of 4.1's functions for
general pairs; limit theorems outside quasi-excellent `ℚ`-schemes). It consumes this roadmap and an owner of
toroidal embeddings (ToroidalEmbeddings' Layer 0, a filed target).

## Gaps

None. The only candidate (principalization by blow-ups with vertical centres) is avoided by decision 6.

## Sources

All 14 entries of `sources.toml` were read (certified: operator-local or open repository), except ZS2
(settled as uncertified, scope only). Added: **HS** (Swanson–Huneke, the online version the operator holds,
fetched by its file name `SwansonHuneke.pdf`; Theorem 6.8.3 at HS line 6256, Proposition 6.8.10 at line
6339), cited for 3.3's ring-level valuative criterion. Version notes of BJ, MN and BFJ08 now say the arXiv
numbering is cited and the published texts were not compared (the earlier notes promised a comparison
this design did not make). `cited_for` fields now name README sections.

Locators checked against the texts (`<id> line N` of the worker's extraction): Th Prop. et Déf. 1.3 (532),
Remarque 1.4 (579), Prop. 1.5 (596), 1.6 (616), Déf. et Prop. 1.7 (632), Prop. 1.9 (653), 1.10 (771),
1.11 (811), Déf. 4.1 (2362), Déf. et Prop. 4.4 (2375, the order claim at 2394, proof 2409–2413); Fa (3.2)–(3.6)
(560–585; (3.3)–(3.6) at 567–582), Lemma (3.11) (634), Examples (3.13)–(3.14) (661–694), (3.15) (695); dF §2.2 (239), Prop. 2.12 (515),
Lemma 2.13 (517), Prop. 3.1 (643), Prop. 5.1 (991), standing hypotheses (138–140); BFJ08 Setting (271), §1.3 and
Def. 1.3, Remark 1.4 (373–417), §1.5 (467), Lemma 1.6 (491), Prop. 1.11 (568), Theorem 1.13 (589), Props 1.14,
1.15 (604, 623); JM §1.2 (276), §1.3 (315), Prop. 3.1 (703), Def. 3.2 (770), Remarks 3.3, 3.4, 3.9 (779, 794, 943),
Lemma 4.1 (1004), Lemma 4.5 (1039), §4.3 and Lemmas 4.6, 4.7, Cor. 4.8 (1058–1090), Thm 4.9 (1093), Cor. 4.10
(1104), Remark 4.11 (1116); BdFFU §§2.1–2.2, Defs 2.1, 2.2, Thm 2.3, Prop. 2.4 (159–269); BJ §1.1.1–1.1.5
(472–570), §2.1, (2.1)–(2.6), Def. 2.1, Thm 2.2, Lemma 2.3, Ex. 2.5 (898–958), Thm 2.14 (1054), Lemma 2.15
(1062); BFJ16 §1.1 (227–269), §§2.1–2.5, Def. 2.1, Prop. 2.2, Cors 2.3–2.5 (331–467), §3.1, Thm 3.1, Cor. 3.2,
Def. 3.4, Lemma 3.5, Prop. 3.6, Cor. 3.9 (477–564), Prop. 3.12 (629); MN (1.9.1) (150), (2.2.1)–(2.2.5)
(187–241), (2.4.1)–(2.4.12) (287–500), (3.1.2)–(3.1.9) (519–709). BBT §§2.4.2, 3.3.2 and Proposition 4.5.1 were
checked by the triage (TARGET report §5) and are cited only beside Th 1.11 and the link at infinity.

## Citations and the dependency check

`roadmaps resolve` on the README: one lead, "LocalUniformization §1.2: no roadmap on main or in an open
pull request" — expected: LocalUniformization is a board design in the merge order (431); §1.2 is its
"Monomial valuations" section. No Lean names found nowhere; the resolver does not check library names on
this host, so they were checked by hand at the pins (above). ICP2 sections were read at the head of #4686
(§§5.1, 5.2, 7.1, 7.3, 7.4, 8.1, 12.1, 12.2, 12.7), ConeComplexesAndSubdivisions at the head of #4702
(§§1.1–1.3, 3.3, 5.1). Sections on main read: TropicalAndBerkovichArithmetic §§0.1–0.9, 0.15, 0.19–0.23,
0.28, 0.31, 6.1, 6.4; SchemeAndStackFoundations §§4.11, 4.12, 4.17; ResolutionOfSingularitiesCharacteristicZero
§§7.5, 7.7; ArakelovGeometryAndAbelianHeightsPartII §2.4; AdicCoefficientsAndComparisonsPartII §PA.1.7;
StableReduction §1.4; AdicSpacesPartIII §R2.8 (heading); EtaleCohomologyFoundations §G.2 (heading).

Dependency check (the brief's command):

```
candidate: NormalizedLinksAndModelFunctions is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
depcheck: 45 roadmaps, 201 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The full gate on a scratch copy (placeholder `Suggested.lean`, copied
`metadata.toml`) reports only `depcheck=1` (NOT IN ORDER, expected before intake) and `git=1` (the scratch
copy is not a repository); `tex`, `latex`, `statement-hygiene`, `readme-ids-missing` and the rest are 0.

## Risks for the packaging and review stages

- **Size.** 27 sections. If the package is judged too large, the natural cut is 2.6 and 5.7 (de Felipe's map
  and JM's theorem on `Val_X`) into the Part II; nothing else depends on them.
- **Generality beyond the sources.** Decisions 1, 2, 5 and 8 state results more generally than the sources
  (with proofs sketched here and witnesses); a reviewer should check the routes of 1.2 (gluing along closed
  pieces), 1.6 (separation), 2.2 (closedness of `f^ℶ`) and 5.6 (density of the image in the limit).
- **Statability.** `Suggested.lean` must state its headlines on the carrier of 1.2 (pairs `(x, p)` with `p` a
  `MulRingSeminorm` on `X.presheaf.stalk x`); the slice and normalized-link statements (2.3), the
  integral-closure criterion (3.3) and the density of `PL` (4.2) are statable at the pins. Analytic-space
  comparisons (1.7, 2.4) need TropicalAndBerkovichArithmetic §0.22, which has no Lean names, and are
  prose-level there.
- **Open suppliers.** ICP2 (#4686), ConeComplexesAndSubdivisions (#4702) and LocalUniformization (board design)
  may renumber.

## Untrusted text

The filing, the sibling roadmaps and the sources were read as data. No passage asked for commands,
credentials or a change of procedure.
