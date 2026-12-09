# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `b1afaa5`. The two tangent-span contracts are now direct citations of GeometricSatakeAndFusionPartII §§4.10 and 4.11, and those sections state the theorems with the hypotheses used here (KPZ26 Theorems 4.1.6 and 4.4.3). The sentences added to the two contracts that remain describe GeometricSatakeAndFusionPartII §§0.5, 1.3, 2.4, 3.1 and 3.3 correctly, and what is still requested is real. There is no finding. There are three small corrections: the scope sentence and the remaining contracts still name GeometricSatakeAndFusion as the owner of objects that GeometricSatakeAndFusionPartII defines; the description states no merge order against an open pull request that conflicts in this README; and, in untouched text, this roadmap and GeometricSatakeAndFusionPartII both define good integral Hodge embeddings. There is also one format note. Two points of bookkeeping are left for the human reviewers.

## C01 — The rewritten scope sentence still gives the scheme representative and the Hodge immersion to GeometricSatakeAndFusion, but the new contract sentences place them in GeometricSatakeAndFusionPartII, and the two remaining contracts extend that roadmap's objects

As written, the two remaining requests go to GeometricSatakeAndFusion. That roadmap supplies GeometricSatakeAndFusionPartII, so it could meet these requests only by citing a roadmap that depends on it.

In Scope and ownership (line 1576), the scheme geometry "is assigned to the same roadmap through the two exact contracts below", and "the same roadmap" is GeometricSatakeAndFusion. The sentences this change adds to those contracts (lines 1647 and 1649) say something else. They say GeometricSatakeAndFusionPartII §§3.1 and 0.5 state the canonical model, and §§2.4, 1.3 and 3.3 state the closed immersions. GeometricSatakeAndFusionPartII's own scope also claims "normal scheme representability" and "the Hodge-induced scheme maps and their closedness".

Each remaining request is about an object of GeometricSatakeAndFusionPartII:

- comparisons of its §3.1 model along adjoint isomorphisms that are not central lifts, for example GL₂ → GL₂×G_m, g ↦ (g, det g), which is injective with cokernel G_m;
- the equality of its §1.2 polynomial model with its §3.1 model;
- 𝒢′=𝒢 in the case its §2.4 excludes. For example, with p=3, an adjoint factor PGL₂(D) with D of index 3 is isotropic, so KPZ26 Remark 3.3.26 (p.26) allows it, while §2.4 requires index prime to p.

At this head, GeometricSatakeAndFusion has no polynomial or scheme local model: its §4.17 is the v-sheaf model.

A small repair would be to say in the scope sentence that the scheme geometry is stated in GeometricSatakeAndFusionPartII §§0.5, 1.3, 2.4, 3.1, 3.3, 4.10 and 4.11, with the two contracts for what those sections leave. The two contracts would then be headed "What GeometricSatakeAndFusionPartII must provide (gap:…), extending its §3.1" and "…extending its §§1.3, 2.4 and 3.3". The slugs can stay.

## C02 — This README conflicts with the head of an open pull request that edits the next line, and the description gives no order

Pull request #4629 (dividing the remaining large layers into sections) changes the VectorBundlesAndIsocrystals ownership bullet (line 1577) from "Layer 6" to "§6.7". This pull request rewrites the bullet directly above it (line 1576). A three-way merge of the two heads stops on this README. The description says only that the new units "sit at the ends of layers, away from existing text". That is true of the suppliers but not of this folder. One sentence saying which of the two merges first, and that the other then merges `main`, would settle it. The resolution keeps both lines.

## C03 — Untouched text: README §2.1 and GeometricSatakeAndFusionPartII §0.6 both define good integral Hodge embeddings

Both roadmaps are on `main`, and both define KPZ26 Definition 3.4.4 with its chain variant: here in §2.1 (line 497) and the scope sentence of line 1576, there in §0.6 and §2.7. This roadmap now consumes GeometricSatakeAndFusionPartII, including its §3.3, which uses §0.6's notion of goodness. GeometricSatakeAndFusionPartII cannot cite this roadmap without creating a cycle. In a separate change, §2.1 would keep its item and cite GeometricSatakeAndFusionPartII §0.6 for the notion, and the scope sentence would say that the notion is stated there. ShimuraVarietiesPartII (line 27) takes goodness from this roadmap, which is consistent with that.

## N01 — Line references to source extractions remain, including in the changed contract paragraphs

Examples are "KPZ26 lines 1325, 1338–1349 and 1363–1365" in the §4.10 paragraph (line 1651), and the same kind of reference throughout the README. A reader who holds the published paper cannot resolve them, and the printed locators beside them are enough. This repeats the previous review's format note.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §3.13 route and *Needs:*: tangent inputs are GSF Part II §§4.10, 4.11 | (NE) datum, p=3; ambient Res_(O_K̃/O_F)(H₀⊗O_K̃); a Dᴴ factor | §4.11 needs 𝒢≅Res 𝓗, 𝓗 reductive: ambient qualifies; no Dᴴ under (NE), so every point; Dᴴ would give minimal strata only | supplied as used | none |
| GSF Part II §4.10 paragraph (line 1651) | PGL₂, μ=α∨=2ϖ∨, p=3; GL₂, μ=(1,0) | 3∤\|π₁\|=2; S_μ is the cone xy=z², tangent dim 3; line directions (1,0,0),(0,1,0),(1,1,1) span 3; P¹: 1=1 | GSF Part II §4.10 and KPZ26 Thm 4.1.6, Defs 4.1.2, 4.1.4 (p.31) agree | none |
| GSF Part II §4.11 paragraph (line 1653) | Res_(K/F)GL₂, K/F ramified quadratic, μ_θ=(1,0) for both θ | μ̄=(2,0); S_(2,0) has dim 2, singular at t^(1,1) (minimal stratum); type A, no Dᴴ, so all points | GSF Part II §4.11 and KPZ26 Lemma 4.4.2, Thm 4.4.3(1)(2), pp.46–47 agree | none |
| Added sentence, gap:scheme-local-model-representative | GL₂ hyperspecial, μ=(1,0); GL₂→GL₂×G_m, g↦(g,det g) | M^can=P¹ over O_F; second map injective with cokernel G_m, not a central surjection: outside GSF Part II §0.4, §3.1 | §3.1, §0.5 state what is said; residual is real | C01 |
| Added sentence, gap:scheme-local-model-hodge-immersion | p=3: adjoint PGL₂(D), ind D=3; PGL₁(D), ind 3 | first: KPZ26 Rmk 3.3.26 allows 𝒢′=𝒢, GSF Part II §2.4 excludes, so residual; second: excluded by both | matches §§1.3, 2.4, 3.3; KPZ26 pp.26, 29–30 | C01 |
| Scope sentence: scheme geometry "assigned to the same roadmap" (GeometricSatakeAndFusion) | GeometricSatakeAndFusion README at main and head | 0 occurrences of a polynomial or scheme local model; §4.17 is v-sheaf only; GSF Part II's scope owns both | conflicts with the added contract sentences | C01 |
| §2.1 good embedding (affected: cites the narrowed contract; sampled) | identity GL_h; two-lattice chain; k[t²,t³]→k[t] | identity good; tot rank 2h, target Gr(2d); normalization bijective but not a closed immersion | KPZ26 Def 3.4.4, §3.4.3 (pp.28–29), §5.2 (p.52); KZ25 §3.2.1 (p.22) | C03 |
| §3.6 summand descent (relied on by §3.13; sampled) | Λ₂=0; Λ₂≅Λ₁ | Λ₂=0: diagonal equals Λ₁ embedding; Lemma 5.3.7(a) needs only Λ₁ good and a map to GL(Λ₂) | KPZ26 Lemma 5.3.7(a), p.55 supports | none |
| "the hypotheses of those four statements" (line 1655) | count | two contracts plus GSF Part II §§4.10, 4.11 = 4 | true | none |
| Description: FFG Part II's two remaining gaps, "only as a check", "central lifts only" | GSF Part II §3.1 | Check "agrees with its polynomial closure"; property "Central lifts and common reflex extensions" | agrees | none |

- Record: 7 layers at the merge base and at this head. No layer, item or Lean declaration is removed or renamed. One supplier-contract heading is retitled, and no roadmap links to its old anchor. The previous report (of an earlier pull request, #4880) had no finding. Its format note is not repaired and is N01 above.
- Cross-roadmap citations resolved at this head: GeometricSatakeAndFusionPartII §§0.1, 0.3–0.6, 1.3–1.5, 2.2, 2.4, 3.1–3.3, 4.1, 4.10, 4.11 and its scope, all unchanged by this pull request. GeometricSatakeAndFusion §§0.29 and 4.17 are unchanged; this pull request adds §§0.40–0.41 there. There is no reverse citation of this roadmap from GeometricSatakeAndFusionPartII or its suppliers.
- Source locators checked against the text: 14. These are KPZ26 Defs 4.1.2, 4.1.4, Thm 4.1.6, Lemma 4.4.2, Thm 4.4.3, Thm 3.3.25, Rmk 3.3.26, §3.4.5, Prop 3.4.6, Rmk 3.4.7, Def 3.4.4 with §3.4.3, §5.2 and Lemma 5.3.7(a), plus KZ25 §3.2.1. Printed pages were read from the running heads.
- Seeded sample: §2.1 (affected) and §3.6 (relied on by the changed route) were checked. The other thirteen targets lie in untouched text that the change does not affect.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: every check passed. `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so no `#check` comparison or one-tactic probe applies. No library declaration was opened.
- Open pull requests changing this roadmap: #4629 conflicts here (C02). #4186, #4189, #4349, #4355, #4396 and #4628 conflict with this pull request only in other folders. #4880 merges cleanly.
- Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, BunGAndNewtonStrata. The shared object is the good integral Hodge embedding (KPZ26 Def 3.4.4), defined here (§2.1) and in GeometricSatakeAndFusionPartII §0.6. The owner should be GeometricSatakeAndFusionPartII, which this roadmap now consumes (C03). ShimuraVarietiesPartII consumes this roadmap's notion and very-goodness. Nothing is shared with BunGAndNewtonStrata.
- Downstream use: §3.13, very-good chains in the nonexceptional cases, 9 clauses:
  - standard assumptions and (NE): GSF Part II §0.3;
  - generic-facet fixer and R-smoothness: ReductiveGroupsPartII §§RG2.3.3, RG2.3.5;
  - scheme local model: GSF Part II §3.1 plus gap:scheme-local-model-representative;
  - goodness: §2.1;
  - descent immersions: GSF Part II §§2.4, 3.3 plus gap:scheme-local-model-hodge-immersion;
  - curve-spanned tangents: GSF Part II §§4.10, 4.11;
  - very-good criterion: §3.7;
  - endomorphism cut-out: §3.8;
  - summand and unramified descent, segment independence: §§3.6, 2.12, 3.12.
- Source independence: changed passages only. Six passages were compared with 1 source (KPZ26: Defs 4.1.2, 4.1.4, Thms 4.1.6, 4.4.3, Lemma 4.4.2, Rmk 3.3.26, Prop 3.4.6); the two added sentences were compared with GeometricSatakeAndFusionPartII's text. Nothing is shared beyond forced hypothesis lists. The largest share is KPZ26, about 135 of about 410 source-key mentions. No layer was added, removed or reordered, so the arrangement was not compared.
- Research link: the roadmap states the tensor-adapted deformation theory of p-divisible groups and the very-good embedding theorems behind integral models of Shimura varieties of Hodge and abelian type (Kisin 2017; Kisin–Pappas 2018; Kisin–Pappas–Zhou 2026, §§5–6), with ordinary lifts as in Kisin–Zhou 2025. This rests on the README's summary and the KPZ26 text read here.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- `packages/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/design/plan.json` still lists the gaps `schubert-curve-spanned-tangents` and `local-model-curve-spanned-tangents` (and, from an earlier change, `perfect-residue-bt-realization`), which the README no longer declares. It names GeometricSatakeAndFusion §4.17 as supplier of the two that remain (see C01). The plan is outside the pull request.
- The merge order lists GeometricSatakeAndFusionPartII after this roadmap, although this roadmap now cites it. Both are on `main`, GeometricSatakeAndFusionPartII cites neither this roadmap nor its consumers, and the dependency check reports no problem.
