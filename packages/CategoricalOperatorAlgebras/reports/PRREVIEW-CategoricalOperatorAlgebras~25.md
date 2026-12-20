# Review of CategoricalOperatorAlgebras (pull request #6785 at 3b600d7)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 167 changed lines since `a69dec2`. The two new sections CA2c and CA2d were checked statement by statement against their sources and their supplier sections, and the three findings of the previous review were checked for repair: two are repaired, one partly. Changes are needed on two points: the universal property of the crossed product in CA2c is still asked for without being stated, and the source cited for the construction does not state one; and the needs line of CA2c cites RepresentationTheory/CompactGroups in a mixed list whose last two sections the repository's tools would attribute to this roadmap if it ever had sections of those numbers. There are five small corrections and two format notes; one locator (Doplicher–Roberts §7) is still unread and is left as a question.

## R01 (P2) — CA2c asks for "the universal property" of the crossed product without stating it, and Müger's paper does not state one

An implementer cannot tell what is to be proved: "State and prove the universal property: which unitary tensor functors out of `C` factor through the enlargement, and uniquely up to what" (CA2c, third paragraph, lines 669–671) is a question, not a statement, and the consumer (AccessibleTensorTowersAndCompactReconstruction §6.3) relies on this section for the extension of functors. The paragraph's only source is Müger's paper, which constructs `C ⋊ S` (Definition 3.1, Lemma 3.10, Theorem 3.13) but states no universal property; its closing list of open questions begins with finding one for the modular closure (item 1 of the list at the end of §5; `Mueger2000` line 2025). So the target has neither a statement nor a locator.

The smallest repair is to write the sentence with its data, or to cut it. A statement of the expected shape: for a C*-tensor category `D` with finite sums and subobjects, a unitary tensor functor `Φ : C → D` together with a unitary monoidal isomorphism between `Φ|_S` and `F(−) ⊗ 1_D` extends to a unitary tensor functor `C ⋊ S → D`, and any two extensions compatible with that isomorphism are related by a unique unitary monoidal isomorphism. Whatever form is chosen, give it a locator in refereed literature, or say that it is derived here and from which of the stated facts (the Hom formula of Definition 3.1 and the fiber functor `F`). A Check that separates it from the wrong variant would be: for `C = S = Rep(G)` the enlargement is `Hilb_fd` and the extensions of `F` itself are a torsor under `G`, so "unique up to isomorphism" without the trivialization of `Φ|_S` is false for nontrivial `G`.

## R02 (P2) — The needs line of CA2c lists two sections of RepresentationTheory/CompactGroups in a form the repository's tools read as possibly this roadmap's own

"CompactGroups Layer 0, §§1.2, 2.2, 4.2;" (CA2c, line 676) opens with a layer and continues with sections under the same name. Reading the line with the repository's citation reader (`read_citations` of `.github/scripts/gen_umbrella.py`) gives `Layer 0` and `§1.2` as explicit citations of CompactGroups, but `2.2` and `4.2` as implicit continuations of a `Layer` opener; `drop_ambiguous` in the same file discards such an id whenever the citing README defines a section of that number. Today all four edges are read (this README's ids are `CA…`), but the edges to complete reducibility and to Schur orthogonality, the two the essential-surjectivity step rests on, would be lost silently if a section `2.2` or `4.2` were ever added here.

Write the roadmap's name before each kind: `CompactGroups Layer 0 and CompactGroups §§1.2, 2.2 and 4.2`. The supplier-contracts entry for the same sections (line 2825) is a link text and needs no change.

## C01 — CA2c both constructs the fiber functor and takes it from RelativisticQuantumFieldTheory §4.6

The second paragraph opens "construct a faithful unitary strong tensor fiber functor to `sHilb`" (line 635) and ends by taking "the existence of that fiber functor from RelativisticQuantumFieldTheory §4.6" (lines 640–642); the third paragraph then says "here the symmetric fiber functor is constructed" (line 653). §4.6 states a faithful unitary tensor functor to finite-dimensional Hilbert spaces whose symmetry is compared with the graded flip; what CA2c adds is its refinement to a symmetric functor to `sHilb`, graded by the action of `z`. Saying so in the first sentence ("refine the fiber functor of §4.6 to a symmetric functor to `sHilb` by grading each value by `z`") and in line 653 removes the double ownership in the wording. §4.6 states its theorem for the category of localized endomorphisms of a net, with purely categorical hypotheses (simple unit, subobjects, finite direct sums, standard conjugates, a unitary symmetry); one clause saying that CA2c applies it to an abstract category with those properties would make the use exact.

## C02 — The last Check of CA2c says the enlargement has "no braiding at all" where the lemma says that the braiding of `C` does not extend

"for `S` outside the Müger centre of `C`, Lemma 3.10 gives the enlargement no braiding at all" (lines 687–688) can be read as a claim that the enlargement is not braidable. Lemma 3.10 says only that the braiding of `C` lifts if and only if `S` is transparent. For the toric code `C = Z(Vec_(ℤ/2))` with simples `1, e, m, f` and `S = {1, e}` (even, symmetric, not transparent, since `e` and `m` have monodromy `−1`), the enlargement identifies `e` with `1` and `f` with `m`, so it is a pointed category on `ℤ/2`, which carries braidings; none of them extends that of `C`. Replace the clause by "the braiding of `C` does not extend to the enlargement", and the toric code would serve as the instance.

## C03 — CA2c does not say how its crossed product relates to the de-equivariantization that TensorGroupActionsAndEquivariantization states on main

TensorGroupActionsAndEquivariantization §2.1 defines `D_G` as the modules over the regular algebra of a central `Rep(G)` in a fusion category, for a finite group, and its §3.2 treats the braided case. For finite `G` and transparent `S` the enlargement of CA2c is the same category with a C*-structure. One clause in CA2c and in the scope section would tell a reader which to use: CA2c's construction is for a compact, possibly infinite, group, without assuming `S` central, and carries adjoints and positive norms; for finite `G` it agrees with §2.1 there.

## C04 — The lists that record CA2c's suppliers disagree with its needs line, and the Dependencies of CA2 do not mention the new sections

The supplier contracts cite "TannakianCategories §§1.2, 2.2, 4.4" (line 2829) while the needs line of CA2c cites §§2.2 and 4.4 only (line 675): add §1.2 to the needs line if the reconstruction of points is used, or drop it from the contracts. The `### Dependencies` paragraph of CA2 (lines 738–750) still lists only what CA2a and CA2b need; a sentence naming the suppliers of CA2c and CA2d there would complete the repair the previous review asked for.

## C05 — The description does not say that this revision gives CategoricalOperatorAlgebras six new suppliers

The description's paragraph on this roadmap says that CA2c and CA2d "belong in that roadmap, not here", but not that the README now imports from RelativisticQuantumFieldTheory §4.6, RepresentationTheory/CompactGroups, TannakianCategories, TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories and TensorGroupActionsAndEquivariantization, none of which the README on `main` names. A sentence listing them would be right. Its account of the fingerprint record ("only because the opening 'How to read the build' paragraph gains a clause") also leaves out the scope paragraph, the supplier contracts and the references, which changed as well.

## N01 — The needs line of CA2d carries a remark

"a forward reference that CA3 does not return" (line 723) is commentary inside a needs paragraph, where every sentence is read as a prerequisite. The citation of CA3 is read correctly; the remark would sit better in the sentence above the line.

## N02 — Untouched text: two citations of OperatorKTheory use a label no heading there carries

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` lines 1308 and 1384 cite "OperatorKTheory K2.3"; that roadmap has the layer `K2` and the section `2.3` (continuity, Morita invariance and cone sequences). `OperatorKTheory §2.3` is the form its headings carry. For a separate pull request.

## Questions for the author

- Is §7 of Doplicher–Roberts, *A new duality theory for compact groups*, where the statement with the central involution is made? The article is behind a paywall and was not read. Müger's summary (his §2, before Definition 2.8) gives Theorem 6.1 for the even case and describes the pair of a compact group and a central element of order two for the general case without a locator; citing that passage of Müger beside the Doplicher–Roberts reference would give a reader a place that can be opened.

## Verified sound

Previous findings at this head: R01 of the previous review (hypotheses of the crossed product) partly repaired: the ambient category, evenness, transparency, the Hom formula, the locators and the negative Check are there (lines 656–668, 683–688); the universal property is still unstated (R01 above). R02 (two owners of the embedding) repaired: "Take the compact graded gauge pair … from RelativisticQuantumFieldTheory §4.6, which owns the Doplicher–Roberts embedding", with the contrast to QuantumGroups §6.1 and the scope sentence (C01 above is wording only). R03 (compact-group input attributed to Mathlib) repaired: the needs line cites CompactGroups Layer 0, §§1.2, 2.2, 4.2 and keeps Mathlib for compact Hausdorff groups and Stone–Weierstrass (form: R02 above). Small corrections C01, C03, C04 and N01 of the previous review repaired; C02 repaired except the Dependencies paragraph (C04 above).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2c: equivalence with `Rep(G,z)` | `Hilb_fd`; `sHilb`; `Rep(U(1))` | G trivial, z=1; G=ℤ/2, z generator, Rep(G,z)=sHilb; simples indexed by ℤ, G=U(1), z=1 | sound; Checks true | C01 (wording) |
| CA2c: Hom spaces `⊕_k Hom_C(γ_k ρ,σ)⊗F(γ_k)` | S trivial; C=S=Rep(G); infinite G | S trivial: Hom unchanged; C=S: Hom(1,1)=Hom(γ_0,1)⊗ℂ=ℂ, Hom(ρ,σ)=Hom_ℂ(F ρ,F σ); sum finite since γ_k ≤ σ ρ̄ | agrees with Müger Def. 3.1 | none |
| CA2c: braiding extends iff S transparent | toric code, S={1,e}; C=S=sHilb | monodromy(e,m)=−1, enlargement pointed on ℤ/2, braidable but not by ε; sHilb: self-braiding −1 vs +1 | iff sound (Lemma 3.10); Check wording too strong | C02 |
| CA2c: universal property | C=S=Rep(G) | enlargement Hilb_fd; extensions of F form a G-torsor, so uniqueness needs the trivialization | not stated; no source | R01 |
| CA2c needs line, CompactGroups citation | the line read by the repository's reader | forms: `Layer 0` base, `1.2` list/explicit, `2.2` and `4.2` list/implicit/Layer | two edges droppable | R02 |
| CA2d: unitary model of a semisimple module category | C=`Hilb(ℤ/2)`, M=`Hilb_fd` | A=ℂ[ℤ/2], Hom(1,A)=ℂ (haploid); dual Rep(ℤ/2) | sound (CGGH Cor. 3.8; GHR Thm 5.3) | none |
| CA2d: `b=|G|⁻¹Σu_g u_g†`, `v_h=b⁻¹ᐟ²u_h T_h(b¹ᐟ²)` | G trivial; u unitary; general | b=1, v=u in both; general: `u_h T_h(b) u_h†=b` by unitary compositors, so `v_h v_h†=1` | sound | none |
| CA2d: Reutter Theorems 1, 2, 5 | statements at the locators | Thm 1: equivalences iso to unitary ones; Thm 2: monoidal isos between unitary equivalences unitary; Thm 5: braided case | attribution now exact | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2c | RelativisticQuantumFieldTheory §4.6 | yes, on main | yes | pair (G,z), faithful unitary tensor fiber functor compared with the graded flip; stated for a net's endomorphism category with categorical hypotheses (C01) |
| CA2c | TannakianCategories §2.2 | yes, on main | yes | Deligne's theorem |
| CA2c | TannakianCategories §4.4 | yes, on main | yes | super fiber functors, `Rep(G,ε)` |
| CA2c | CompactGroups Layer 0 | yes, on main (RepresentationTheory/CompactGroups) | yes | Haar probability measure, averaging |
| CA2c | CompactGroups §1.2 | yes | yes | unitarizability |
| CA2c | CompactGroups §2.2 | yes | yes | complete reducibility |
| CA2c | CompactGroups §4.2 | yes | yes | orthogonality of coefficients of inequivalent irreducibles |
| CA2d | TensorMoritaAndCentres §§0.1–0.2 | yes, on main | yes | relative tensor products; module functors as bimodules |
| CA2d | TensorMoritaAndCentres §1.1 | yes | yes | dual tensor category |
| CA2d | TensorMoritaAndCentres §2.2 | yes | yes | Morita witnesses |
| CA2d | FiniteTensorAndExactModuleCategories §§1.1–1.2 | yes, on main | yes | actions and equivalences; algebra-object modules |
| CA2d | FiniteTensorAndExactModuleCategories §3.1 | yes | yes | internal end |
| CA2d | TensorGroupActionsAndEquivariantization §0.1 | yes, on main | yes | action objects with compositors |
| CA2d | TensorGroupActionsAndEquivariantization §1.1 | yes | yes | the equivariantization category |

- Source locators checked against the text: Müger §3.1, Definition 3.1, Lemma 3.10, Theorem 3.13 and the list of open questions (`Mueger2000` lines 556–600, 1183, 1297, 2025; arXiv math/9812040v3); Reutter Theorems 1, 2, 5 (arXiv 1906.09710v2 lines 30, 50, 72); CGGH Corollary 3.8 (arXiv 2211.12790v3 line 664); Galindo–Hong–Rowell Theorem 5.3 (arXiv 1105.5048v1 line 674); Galindo Theorem 3.2 (arXiv 1209.2022v3). The seeded sample named no target.
- Cross-roadmap citations resolved: 14 of 14 (table above); all six suppliers are on main, none cites this roadmap, and none is later in the merge order.
- Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against a69dec289df2 (CYCLE, UNRESOLVED and HELD block)`.
- Record: the diff is 165 insertions and 2 deletions (the two deleted lines are the layer-guide and scope sentences, rewritten with their content kept); no layer, item or id of the README at the merge base is removed or renamed. The fingerprint record classifies the 15 changed sections of this roadmap as editorial; the repository's check at the merge base reports 0 unclassified and 0 problems, and the classification is right (no existing statement changes).
- Elaboration: `lake env lean` on `TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean`: exit 0, no output; the file is unchanged, declares nothing, and neither new section is statable at the pins (no dagger or C*-category), so there is no declaration to probe.
- Headlines: the README's headline theorems (CA2a–CA9) are untouched; the module docstring names each as not statable.
- The pull request's text: read against the head; C05.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups, and also RelativisticQuantumFieldTheory, TensorGroupActionsAndEquivariantization and RepresentationTheory/CompactGroups; the Doplicher–Roberts embedding is owned by RelativisticQuantumFieldTheory §4.6 and cited; reconstruction from a given fiber functor is QuantumGroups §6.1 and distinguished in the text; finite-group de-equivariantization is TensorGroupActionsAndEquivariantization §§2.1, 3.2 (C03); nothing shared with Subfactors or PivotalSpherical.

Source independence: changed passages only; 7 passages compared with 5 sources, none shared beyond the Hom formula of Müger's Definition 3.1 and the eight-word statement of Galindo's Theorem 3.2, which the mathematics forces; Müger has the largest share of the new locators, 4 of 10; the diff adds no layer, so the arrangement was not compared.

Research link: the README's headline results are those of Penneys (2018), Chen–Hernández Palomares–Jones–Penneys (2021), Hartglass–Penneys (2014) and Henriques–Penneys (2020); the new sections state Doplicher–Roberts duality (1989), Müger's crossed product (2000) and unitarizability results of Reutter (2022), Carpi–Gaudio–Giorgetti–Hillier (2023), Galindo–Hong–Rowell and Galindo. Rests on the README and the sources read.

Scope: mainstream mathematics — the added sections state results of Müger (Adv. Math. 150, 2000), Reutter (Commun. Math. Phys., 2022), Carpi–Gaudio–Giorgetti–Hillier (Commun. Math. Phys. 402, 2023) and Doplicher–Roberts (Invent. Math. 98, 1989); the first three venues verified from the arXiv records, the last as the README gives it; the pull request's author is an author of none.

## Not verifiable

- Doplicher–Roberts, *A new duality theory for compact groups*, §7: paywalled; the statement was checked only against Müger's summary of it.
- The journal venues of Galindo–Hong–Rowell and of Galindo: the arXiv records give no journal reference, and the README gives none.

Automatic checks set aside as false positives: the one file changed outside the pull request's roadmap folders is the record classifying the changed section fingerprints, which the repository's rule on changing a section requires in the same pull request.

## Source issues

- none

## For the human reviewers

- Not tested: Doplicher–Roberts (Invent. Math. 98, 1989), cited in the references for the reconstruction with a central involution at §7, could not be read (paywalled); the locator and the wording comparison against it were not done.
