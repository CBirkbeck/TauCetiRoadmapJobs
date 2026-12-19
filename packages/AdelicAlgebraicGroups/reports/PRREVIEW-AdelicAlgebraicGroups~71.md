# Review of AdelicAlgebraicGroups (pull request #7167 at 76264a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `7920d6c`. I checked the rewritten idele-measure item of §0.4 and its four Checks, Layer 0's Dependencies, the scope bullet for Layer 0 and the supplier contract against AnalyticNumberTheoryPartII §§5.3f, 5.3h and 5.3j and GlobalFields §4.3 at this head, the [Rosengarten] locator, the pinned Tau Ceti idele measure, the dependency order and the elaboration. Accepted: the previous finding is repaired, since §0.4 now takes `d^×x` from AnalyticNumberTheoryPartII §5.3j and cites it in its *Needs* line, in Layer 0's Dependencies and in the scope bullet, so the measure has one owner. There is one small correction, on untouched text, and one format note; neither blocks. Nothing is left for a human to decide.

## C01 — Untouched text: §0.4, item *Normalized Haar measure on the ideles*, line 476, says that nothing in Lean realises the item, but the pinned Tau Ceti does

The line reads "*Lean:* none; specified in the README only." The pinned Tau Ceti has the measure and every clause of the item, in `TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`: the measure `TauCeti.GlobalNumberFields.ideleHaar`, its restricted-product form `ideleHaar_eq_map_prod_restrictedHaar`, and the box formula `ideleHaar_preimage_mixedSpace_prod_integralUnits`; the archimedean density is `TauCeti.mixedMultHaar_eq_withDensity` in `TauCeti/NumberTheory/NumberField/CanonicalEmbedding/MultHaar.lean`. The pull request's description itself names `ideleHaar` as the normalization adopted. An `*In Tau Ceti:*` line naming these after the statement would record it; the additive item above it (`TauCeti.GlobalNumberFields.adeleHaar`) is in the same position. This is for a separate pull request.

## N01 — AnalyticNumberTheoryPartII's entry for this roadmap among its downstream consumers does not name §5.3j

The entry (AnalyticNumberTheoryPartII README, the bullet beginning "AdelicAlgebraicGroups builds its adelic Haar and Tamagawa measures") names §§5.3f, 5.3k, 5.3l and 5.3m. Since §0.4 now takes its idele measure from §5.3j, a clause naming §5.3j there would let a reader of the supplier see the use.

## Deferred findings

- D01 — resolved: GlobalFields' "From AdelicAlgebraicGroups" paragraph at this head lists under §0.4 only the two unit-mass measures and the volume `|d_K|^(1/2)`; the factor is gone.

## Verified sound

Previous review (of this pull request at 01b395a):

- R01 — repaired. §0.4 now opens "let `d^×x` be the Haar measure on the idele group `𝔸_K^×` of AnalyticNumberTheoryPartII §5.3j", says "The normalization `vol(𝒪_v^×) = 1` is that of AnalyticNumberTheoryPartII §5.3j", and its *Needs* line reads "AnalyticNumberTheoryPartII §§5.3f and 5.3j"; Layer 0's Dependencies name "§5.3j for the idele measure of §0.4"; the scope bullet owns only "the identification of the idele measure `d^×x` of AnalyticNumberTheoryPartII §5.3j with a restricted product on Mathlib's idele group".
- C01 — repaired in the GlobalFields folder of this pull request (D01, above).
- C02 — not repaired; untouched text, kept as C01 of this report.

| statement | instances tried | values computed | result |
|---|---|---|---|
| §0.4 idele item: §5.3j's `d^×x` is carried to the restricted product with `vol(𝒪_v^×)=1`, `dx/|x|`, `2dxdy/(x²+y²)` | unramified `v`; `ℚ(i)` above 2; `ℝ`; `ℂ` | §5.3j: `(1−q⁻¹)⁻¹(1−q⁻¹)=1`; `2·(1/2)=1`; `dx/|x|`; `2dxdy/|z|_ℂ` with `|z|_ℂ=x²+y²` | same local factors; true by uniqueness in §5.3f |
| §0.4 Check, `ℚ`, `∏ℤ_p^× × [1,e]` | `ℚ` | `1 · ∫_1^e dx/x = 1` | true |
| §0.4 Check, `x_2 ∈ 1+4ℤ_2` | `ℚ` | `(1−1/2)⁻¹ · 1/4 = 1/2`; without factor `1/4` | true, discriminating |
| §0.4 Check, complex annulus `1≤|z|≤e` | imaginary quadratic | `∫ 2 r dr dθ / r² = 2·2π·1 = 4π`; unnormalised `2π` | true |
| §0.4 archimedean equation | real, complex place | `dx·|x|⁻¹`; `2dxdy·(x²+y²)⁻¹`; matches Tau Ceti `mixedMultHaar_eq_withDensity` | true |
| Removed comparison and removed `ℚ(i)` Check | `ℚ(i)`, `|d|=4` | under §5.3j at this head both measures give `4π`; ratio `1`, not `2` | removal required; ratio to self-dual-based measure (`|d_F|^(−1/2)=1/2`) now in §5.3j |
| Contract and Dependencies: §5.3h comparison (adeles) | `ℚ`; `ℚ(i)` | `vol(𝔸/K) = |d_K|^{1/2}`: `1`, `2`; §5.3h: `1`, `1` | true; differ iff `|d_K|>1` |
| Sample 0.4: [Rosengarten], §1, p. 2 | arXiv v3, §1.1 (rosengarten lines 44–63) | restricted product (1.1) of local Haar measures on `G(𝔸)`; convergence factors, lines 64–68 | locator right |
| GlobalFields §4.3 against §0.4 | its lines 1464, 1475, 130–138 | `μ_K^×` = §0.4's = §5.3j's, unit mass `1`; consistent now that §0.4 cites §5.3j | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 *Normalized Haar measure on the ideles* | AnalyticNumberTheoryPartII §5.3f | yes | yes: unique Haar measure with the box formula, "the same for additive and multiplicative groups" | |
| §0.4 *Normalized Haar measure on the ideles* | AnalyticNumberTheoryPartII §5.3j | yes | yes: `d^×x` on `𝔸_F^×` as restricted product, `O_v^×` mass 1, `dx/|x|`, `2dxdy/|z|_ℂ` | needs only §§5.3f, 5.3g there: no cycle |
| §0.4 *Normalized Haar measure on the ideles* | GlobalNumberFields, layer 6 | yes (Completed) | yes: ideles | unchanged citation |
| Layer 0 Dependencies | AnalyticNumberTheoryPartII §§5.3f, 5.3j, 5.3h | yes | yes | |
| Scope bullet, Layer 0 | AnalyticNumberTheoryPartII §§5.3f, 5.3j | yes | yes | |
| Supplier contracts | AnalyticNumberTheoryPartII §§5.3h, 5.3j | yes | yes: volume one of `𝔸_F/F`; the multiplicative measure | |

Downstream use: §0.4 idele measure, 6 clauses: number field `K` → Mathlib `NumberField`; `𝔸_K^×` → `NumberField.IdeleGroup`; units isomorphism → `RestrictedProduct.unitsEquiv`; the measure and its local factors → AnalyticNumberTheoryPartII §§5.3f, 5.3j; Haar property and box formula → this item (Tau Ceti `ideleHaar`, `ideleHaar_preimage_mixedSpace_prod_integralUnits`); archimedean density → `NumberField.mixedEmbedding.norm`, Tau Ceti `mixedMultHaar_eq_withDensity`.

- Source locators checked against the text: 1 ([Rosengarten] §1.1, p. 2). The seeded sample meets the change only in §0.4; the README flags no locator as unverified.
- Library declarations opened at the pin: Tau Ceti `ideleHaar`, `ideleHaar_eq_map_prod_restrictedHaar`, `ideleHaar_preimage_mixedSpace_prod_integralUnits`, `mixedMultHaar_eq_withDensity`, `unitsHaar`, `adeleHaar` (files named in C01).
- Cross-roadmap citations resolved: 7 (AnalyticNumberTheoryPartII §§5.3f, 5.3h, 5.3j and its consumer entry; GlobalNumberFields layer 6; GlobalFields §4.3 and its "From AdelicAlgebraicGroups" paragraph). Other roadmaps' citations of §0.4 at this head (GlobalFields, AutomorphicLFunctionsAndLocalFactors and its Part II, MetaplecticAutomorphicForms) use the measures and the volume `|d_K|^(1/2)`, none the removed comparison.
- Record: no heading, layer or item removed or retitled; the idele item keeps its statement and four of its five Checks, the fifth being false under §5.3j at this head.
- Dependency check: `depcheck: 47 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` gives 19 `declaration uses sorry` warnings and nothing else; the file is unchanged from `main`, so no `#check` comparison was needed.
- Outside the folder: only the six roadmap folders the pull request names as its own; the generated GRH lists are no longer in the change.
- The pull request's text: its sentence on this folder ("AdelicAlgebraicGroups §0.4 … state one multiplicative measure and carry no conversion between two") holds at this head. Another open pull request (the RiemannHypothesisForDirichletLFunctions revision) conflicts in this README; the description's shared-folders paragraph states the rebase rule.

Overlap check: read GlobalFields, AnalyticNumberTheoryPartII (§§5.3f–5.3j), ReductiveGroupsPartII and HilbertModularForms scope; the idele measure `d^×x` is shared with AnalyticNumberTheoryPartII §5.3j, which owns it, and §0.4 and GlobalFields §4.3 cite it; nothing else shared.

Source independence: 4 changed passages compared with 1 source (changed passages only), none shared; largest share [Rosengarten], 1 of 1 locator in the change; contents not compared, as no layer is added, removed or reordered.

Research link: §0.4's idele measure is the convergence-factor normalization behind Tamagawa measure (Rosengarten 2020 preprint, §1.1, after Oesterlé 1984); the roadmap's finite-volume and Tamagawa targets after Borel (1963) rest on it. From the README's Layers 0 and 2 and [Rosengarten] §1.1, which I read.

Scope: mainstream mathematics — the change adds no target and no source: it removes from §0.4 a comparison that the supplier's change makes false. The roadmap's headline targets rest on Borel, Publications mathématiques de l'IHÉS 16 (1963), whose venue I verified on the Numdam copy. No cited work is by the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
