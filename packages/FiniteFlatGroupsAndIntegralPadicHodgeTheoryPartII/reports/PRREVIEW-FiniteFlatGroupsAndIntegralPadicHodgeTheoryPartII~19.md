# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `b1afaa5`. Every changed passage was read against GeometricSatakeAndFusionPartII §§0.5, 1.3, 2.4, 3.1, 3.3, 4.10 and 4.11 at this head and against KPZ26 at its locators: the two tangent-span contracts are now citations of sections that state those theorems with the hypotheses used in §3.13, and the sentences added to the two remaining contracts describe the cited sections correctly and leave real residues. There is no finding. There are four small corrections (the two remaining contracts are still addressed to GeometricSatakeAndFusion although they extend objects of GeometricSatakeAndFusionPartII; no stated order against an open pull request that conflicts in this README; the description names one of the two residues of a contract; and, in untouched text, a notion defined in two roadmaps) and one format note. Two points of bookkeeping are left for the human reviewers.

## C01 — The two remaining contracts are addressed to GeometricSatakeAndFusion, but what they still ask for extends objects that GeometricSatakeAndFusionPartII defines

GeometricSatakeAndFusion supplies GeometricSatakeAndFusionPartII, so it could meet these requests only by citing a roadmap that depends on it; a reader looking for the owner is sent to the wrong roadmap.

In Scope and ownership (line 1576) the scheme geometry "is assigned to the same roadmap through the two exact contracts below", where "the same roadmap" is GeometricSatakeAndFusion, and both contracts are headed "What GeometricSatakeAndFusion must provide (…), extending its §4.17" (lines 1647 and 1649). The sentences this change appends to them say that GeometricSatakeAndFusionPartII §§3.1 and 0.5 state the canonical model and §§2.4, 1.3 and 3.3 the closed immersions, and that scope section of GeometricSatakeAndFusionPartII claims "normal scheme representability" and "the Hodge-induced scheme maps and their closedness". Each residue is about one of its objects: comparisons of its §3.1 model along adjoint isomorphisms that are not central lifts (for example GL₂ → GL₂×G_m, g ↦ (g, det g), injective with cokernel G_m); equality of its §1.2 polynomial closure with its §3.1 model; and 𝒢′=𝒢 in the case its §2.4 excludes (p=3 and an adjoint factor PGL₂(D) with D of index 3, which is isotropic and so allowed by KPZ26 Remark 3.3.26, p.26). GeometricSatakeAndFusion has no polynomial or scheme local model at this head; its §4.17 is the v-sheaf model.

The smallest repair: say in the scope sentence that the scheme geometry is stated in GeometricSatakeAndFusionPartII §§0.5, 1.3, 2.4, 3.1, 3.3, 4.10 and 4.11, with the two contracts for what those sections leave, and head the contracts "What GeometricSatakeAndFusionPartII must provide (gap:…), extending its §3.1" and "…extending its §§1.3, 2.4 and 3.3". The slugs can stay.

## C02 — This README conflicts with the head of an open pull request that edits the adjacent line, and the description gives no order for it

Pull request #4629 (dividing the remaining large layers into sections) changes the VectorBundlesAndIsocrystals ownership bullet (line 1577) from "Layer 6" to "§6.7"; this pull request rewrites the bullet directly above it (line 1576). A three-way merge of the two heads over the merge base stops with one conflict in this README. The description's paragraph on broad open pull requests gives an order only for AnticyclotomicLocalUnits and says the new units "sit at the ends of layers, away from existing text", which does not cover this folder. One sentence saying which merges first, and that the other then merges `main`, settles it; the resolution keeps both lines.

## C03 — The description gives one of the two things `gap:scheme-local-model-hodge-immersion` is still for

Under "Gaps that stay declared" the description says of this contract only that "GeometricSatakeAndFusionPartII states the equality of its canonical model with the local model only as a check". The README (line 1649) names a second residue: 𝒢′=𝒢 at a point generic in its facet when an adjoint factor Res_(L/K)PGL_m(D) with m≥2 has index divisible by p. Adding that clause makes the description match the head.

## C04 — Untouched text: README §2.1 and GeometricSatakeAndFusionPartII §0.6 both define good integral Hodge embeddings

Both roadmaps are on `main` and both define KPZ26 Definition 3.4.4 with its chain variant: here in §2.1 (line 497, with the scope sentence of line 1576 saying the notion "is stated here in §2.1"), there in §0.6. This roadmap now consumes GeometricSatakeAndFusionPartII, whose §3.3 uses its own §0.6; GeometricSatakeAndFusionPartII cannot cite this roadmap without a cycle. In a separate change §2.1 would keep its item and cite GeometricSatakeAndFusionPartII §0.6 for the notion. ShimuraVarietiesPartII (line 27) takes goodness from this roadmap's §2.1, which stays consistent with that.

## N01 — Line references to source extractions remain, including in the changed contract paragraphs

For example "KPZ26 lines 1325, 1338–1349 and 1363–1365" in the §4.10 paragraph (line 1651); 62 such references to KPZ26 alone. A reader holding the published paper cannot resolve them, and the printed locators beside them suffice. This repeats the previous review's format note.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §3.13 route and *Needs:* (lines 868, 872): tangent inputs are GSF Part II §§4.10, 4.11 | (NE) datum, p=3; ambient Res_(O_K̃/O_F)(H₀⊗O_K̃); a Dᴴ factor | §4.11 needs 𝒢≅Res 𝓗 reductive: ambient qualifies; (NE) excludes Dᴴ, so every point; with Dᴴ only minimal strata | supplied as used | none |
| §4.10 paragraph (line 1651) | PGL₂, μ=α∨, p=3; GL₂, μ=(1,0) | π₁=ℤ/2, 3∤2; S_μ = cone xy=z², tangent dim 3 at vertex; rulings (1,0,0),(0,1,0),(1,1,1) span 3; P¹: 1=1 | agrees with GSF Part II §4.10 and KPZ26 Defs 4.1.2, 4.1.4, Thm 4.1.6 (p.31) | none |
| §4.11 paragraph (line 1653) | Res_(K/F)GL₂, K/F ramified quadratic, μ_θ=(1,0) twice | μ̄=(2,0); S_(2,0) of dim 2, singular at t^(1,1) (minimal stratum); type A, so all points | agrees with GSF Part II §4.11 and KPZ26 Lemma 4.4.2 (p.46), Thm 4.4.3 (p.47) | none |
| Added sentence, gap:scheme-local-model-representative (line 1647) | GL₂ hyperspecial μ=(1,0); g↦(g,det g) | M^can=P¹ over O_F; map induces PGL₂≅PGL₂ on adjoints, cokernel G_m, not a central surjection: outside GSF Part II §§0.4, 3.1 | §§3.1, 0.5 say what is claimed; residue real | C01 |
| Added sentence, gap:scheme-local-model-hodge-immersion (line 1649) | p=3: PGL₂(D), ind 3; PGL₁(D), ind 3 | first isotropic: KPZ26 Rmk 3.3.26 allows 𝒢′=𝒢, GSF Part II §2.4 excludes (residue); second excluded by both | matches §§1.3, 2.4, 3.3; KPZ26 Thm 3.3.25, Rmk 3.3.26, p.26 | C01, C03 |
| Scope sentence (line 1576) | GeometricSatakeAndFusion README at this head | no polynomial or scheme local model; §4.17 v-sheaf only; §§0.29, 4.17, 4.18 exist; GSF Part II scope owns both | conflicts with the appended contract sentences | C01 |
| "the hypotheses of those four statements" (line 1655) | count | 2 contracts + GSF Part II §§4.10, 4.11 = 4 | true | none |
| §3.8 endomorphism criterion (sampled; used by §3.13's route) | no endomorphisms and 𝒢=𝒢′; diagonal torus in GL₂ = centralizer of diag(1,0), μ=(1,0) | first: conclusion equals hypothesis; second: local model a point, very good | KPZ26 Cor. 5.3.3–5.3.4, p.55 support both sentences | none |
| §2.1 good embedding (cites the narrowed contract) | identity GL_h; two-lattice chain, d=1 | identity is good; tot rank 2h, target Gr(2,·) | KPZ26 Def 3.4.4, p.28; same notion in GSF Part II §0.6 | C04 |
| Description: two gaps stay, "only as a check", "central lifts only" | GSF Part II §3.1 | Check "agrees with its polynomial closure"; property "Central lifts and common reflex extensions" | true but one residue unnamed | C03 |

- Record: 7 layers at the merge base and at this head; no layer, item or Lean declaration removed or renamed; one supplier-contract heading retitled, and no other roadmap in the tree cites its anchor. The previous review read this same head and had no finding; its three small corrections and its format note are unrepaired and are C01, C02, C04 and N01 here.
- Cross-roadmap citations resolved at this head: GeometricSatakeAndFusionPartII §§0.4, 0.5, 0.6, 1.2, 1.3, 1.4, 1.5, 2.4, 3.1, 3.3, 4.10, 4.11 and its scope (this pull request changes only its §§2.5, 7.5 and contract lines, not these); GeometricSatakeAndFusion §§0.29, 4.17, 4.18. Neither cites this roadmap. GeometricSatakeAndFusionPartII is on `main`; this README did not cite it at the merge base (0 mentions).
- Source locators checked against the text: 11 (KPZ26 §3.2.12 with (3.2.13), Remark 3.2.14, Theorem 3.2.15, p.20; Theorem 3.3.25, Remark 3.3.26, p.26; Definition 3.4.4, p.28; Definitions 4.1.2, 4.1.4, Theorem 4.1.6, p.31; Lemma 4.4.2, p.46; Theorem 4.4.3, p.47; Corollaries 5.3.3–5.3.4, p.55), pages read from the running heads.
- Seeded sample: §3.8 falls in text the changed route relies on and was checked. The other fourteen targets (§§0.4, 0.6, 3.1, 4.1, 4.6, 4.10, 4.12, 4.13, 4.14, 5.1, 5.8, 5.11, 6.2, 6.5) lie in untouched text the change does not affect. The README flags no locator as unverified.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so no `#check` comparison and no one-tactic probe applies; no library declaration was opened. No file outside the pull request's own roadmap folders is changed.
- Open pull requests changing this roadmap: #4629 conflicts in this README (C02, merge tested); #4186, #4189, #4349, #4355, #4396, #4628 conflict only in other folders; #4880 merges cleanly. No cited id is dropped by an open pull request and this pull request drops none.
- Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, BunGAndNewtonStrata; the shared object is the good integral Hodge embedding (KPZ26 Definition 3.4.4), defined here (§2.1) and in GeometricSatakeAndFusionPartII §0.6, whose owner should be GeometricSatakeAndFusionPartII (C04); ShimuraVarietiesPartII consumes this roadmap's §§2.1 and 2.10; nothing shared with BunGAndNewtonStrata.
- Downstream use: §3.13, very-good chains in the nonexceptional cases, 9 clauses: standard assumptions and (NE) → GSF Part II §0.3; generic-facet fixer and R-smoothness → ReductiveGroupsPartII §§RG2.3.3, RG2.3.5; scheme local model → GSF Part II §3.1 plus gap:scheme-local-model-representative; goodness → §2.1; descent immersions → GSF Part II §§2.4, 3.3 plus gap:scheme-local-model-hodge-immersion; curve-spanned tangents → GSF Part II §§4.10, 4.11; very-good criterion → §3.7; endomorphism cut-out → §3.8; summand and unramified descent, segment independence → §§3.6, 2.12, 3.12.
- Source independence: changed passages only; 6 passages compared with 1 source (KPZ26 at Definitions 4.1.2, 4.1.4, Theorems 4.1.6, 4.4.3, 3.3.25, Remark 3.3.26) and the two appended sentences with GeometricSatakeAndFusionPartII's text, none shared beyond forced hypothesis lists; largest share KPZ26, 137 of 430 source-key mentions; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the roadmap states the tensor-adapted deformation theory of p-divisible groups and the very-good embedding theorems behind integral models of Shimura varieties of Hodge and abelian type (Kisin 2017; Kisin–Pappas 2018; Kisin–Pappas–Zhou 2026, §§5–6), with ordinary lifts as in Kisin–Zhou 2025; rests on the README's summary and the KPZ26 text read here.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- `packages/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/design/plan.json` still lists the gaps `schubert-curve-spanned-tangents` and `local-model-curve-spanned-tangents`, which the README no longer declares, and names GeometricSatakeAndFusion §4.17 as supplier of the two that remain (see C01). The plan is outside the pull request.
- The merge order lists GeometricSatakeAndFusionPartII (line 222) after this roadmap (line 142), which now cites it. Both are on `main`, GeometricSatakeAndFusionPartII cites neither this roadmap nor its consumers, and the dependency check reports no problem.
