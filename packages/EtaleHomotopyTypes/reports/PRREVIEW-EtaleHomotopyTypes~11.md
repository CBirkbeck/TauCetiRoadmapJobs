# Review of EtaleHomotopyTypes (pull request #6898 at ff443dc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `8643c41`. The change adds one section, §5.4 (Betti descent for smooth surjections onto separated schemes of finite type, with its topological step for maps with local sections and a subordinate partition of unity). Its statement, both proof steps, its five Checks and its six citations were recomputed and resolved against Orbifolds §§4.3 and 4.9, CharacteristicClasses C1.2b, ComplexComparisonPartII §C-1.1 and GeneralizedCohomology §G2.1 on `main`, and the statement was compared with Dugger–Isaksen's theorem on locally split maps. No finding was raised. The folder is unchanged since the previous review, so its remarks stand: five small corrections and two format notes, none blocking (three corrections and one note on the new section, the rest on untouched text). Nothing is left for a human to decide.

## C01 — The lists do not record the new section's supplier CharacteristicClasses or its consumer DonaldsonThomasTheoryDictionary

A reader of the supplier contracts or of Layer 5's Dependencies cannot tell that the roadmap now rests on CharacteristicClasses, and a reader of the downstream consumers cannot see that §5.4 is used outside the roadmap. The *Needs:* line of §5.4 (line 807) cites CharacteristicClasses C1.2b for the counit weak equivalence. That roadmap is named nowhere else in the README: there is no `### From TauCetiRoadmap.CharacteristicClasses` under `## Exact supplier contracts`, and the Dependencies paragraph of Layer 5 (line 815) does not list it. The entry `### From TauCetiRoadmap.Orbifolds` (line 1052) describes §4.3 only through §5.3a. `## Downstream consumers` (line 960) does not name DonaldsonThomasTheoryDictionary, whose §4.5 cites §§5.2 and 5.4.

The smallest repair is three added lines: a supplier subsection naming C1.2b (the counit |Sing X|→X is a weak equivalence for every space); "CharacteristicClasses C1.2b" in the Dependencies of Layer 5; and a sentence in the downstream consumers that DonaldsonThomasTheoryDictionary §4.5 uses §5.2 and §5.4 with its topological step.

## C02 — Separatedness of V is a hypothesis of the route, not of the conclusion, and the fourth Check cannot tell the two apart

The fourth Check of §5.4 (line 804) reads as the reason for the hypothesis "V separated", but for that V (the affine line with doubled origin, U its two charts) the conclusion still holds: U_• is the Čech nerve of an open cover, its diagonal realization is the homotopy pushout of ℂ ← ℂ* → ℂ, which is S², and this maps to V^an by a weak equivalence. More generally, Dugger–Isaksen (*Topological hypercovers and A¹-realizations*, Math. Z. 246 (2004), Corollary 1.3 and Proposition 4.10) prove that the Čech complex of any map with local sections has homotopy colimit weakly equivalent to the base, with no partition of unity and no separation property; the smooth-chart comparison of §C-1.1 gives such sections for every smooth surjection. So the weak equivalence Sing_an(U_•)→Sing_an(V) holds without "V separated and of finite type".

What the hypothesis buys is the route's stronger topological step (a homotopy equivalence from the fat realization, by an explicit section). On the doubled line it fails for the reason that every continuous function takes the same value at the two origins, so no partition of unity is subordinate to the two charts. One repair is to say that in the Check: "V^an admits no partition of unity subordinate to the two charts, so the topological step does not apply; the conclusion itself still holds here, by the open-cover case." The statement could also say that separatedness and finite type are used only to obtain the partition of unity.

## C03 — The description does not say which section the pull request adds to EtaleHomotopyTypes, or that it brings a new supplier

The description's sentence "Supplier additions: `TauCetiRoadmap/EtaleHomotopyTypes`, … (new sections at the end of a layer, cited from this roadmap)" is true for this folder but names no section, while the same paragraph describes the two sections added to MixedHodgeModulesAndIrregularHodgeTheory. This would be right: "EtaleHomotopyTypes gains §5.4, Betti descent for smooth surjections onto separated schemes of finite type, at the end of Layer 5; it cites CharacteristicClasses C1.2b, Orbifolds §§4.3 and 4.9, ComplexComparisonPartII §C-1.1 and GeneralizedCohomology §G2.1, and none of its lists changes."

## C04 — Untouched text: 22 supplier gaps inherited from `main` remain declared

The README still declares 22 `gap:` tokens, all present on `main` and unchanged by this pull request: `pro-level-representations`, `kan-quillen-properness`, `simplicial-postnikov`, `simplicial-moore-postnikov`, `simplicial-local-whitehead`, `simplicial-covering-classification`, `local-coefficient-representability`, `surjective-nerve-fibration`, `reedy-homotopy-limits`, `nonabelian-lim1`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `multisimplicial-diagonal`, `topological-hypercover-realization`, `connected-etale-components`, `elementary-fibration-carrier`, `nonabelian-proper-base-change`, `proper-surjective-torsor-descent`, `nonabelian-local-acyclicity`, `constructible-set-subsheaves`, `constructible-set-continuity`, `relative-homotopical-purity`.

The repair for each, in a separate pull request, is the same as for a new gap: state it in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it here if it is special to this roadmap. The new §5.4 depends on none of them.

## C05 — Untouched text: the proof route of §2.2 (line 260) uses invariance of derived limits under restriction along an initial functor, and no cited item states it

The route begins by passing to a cofinite directed presentation, and the statement (line 258) says the vanishing is invariant under pro-isomorphism. Both need the right-derived limits over I to agree with those of the restriction along an initial functor from the opposite of a cofinite directed poset; `TauCeti.Pro.isIso_reindex` and `TauCeti.Pro.isIso_reindexNatTrans` give only an isomorphism of pro-objects. In a separate pull request, add this invariance as a step of §2.2, or cite something that provides it.

## N01 — The route of §5.4 uses Mathlib's paracompactness and partitions of unity without naming them

The scheme route (line 795) passes from "locally compact, second countable, Hausdorff" to paracompact and then to a subordinate locally finite partition of unity. Its *Needs:* line could name `paracompact_of_locallyCompact_sigmaCompact` (`Mathlib/Topology/Compactness/Paracompact.lean`) and `PartitionOfUnity.exists_isSubordinate` (`Mathlib/Topology/PartitionOfUnity.lean`). Mathlib's `PartitionOfUnity.IsSubordinate` asks for closed support inside each W_i, which is what the continuity of the barycentric section uses; the topological step could say "with closed support in W_i".

## N02 — Untouched text: source locators written as lines of a text extraction, and line numbers after library file names

Throughout the layers, locators such as "SS line 1573" (§2.2, line 258) stand beside the source's own number, and the entries under "From Mathlib" and "From Tau Ceti" give line numbers of library files. A reader holding the published text cannot resolve the first kind, and the second drifts with the next library commit. In a separate pull request the line references could be dropped; the theorem numbers, pages and declaration names beside them suffice.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.4 topological step | B = point, E = {a,b}; E = B × F, F ≠ ∅; E = B = ∅ | 2^(n+1) points in degree n, fat realization contractible; B × ‖F^(•+1)‖ ≃ B; both empty | holds | none |
| §5.4 step: section and homotopy | closed versus open supports; homotopy at u = 0, 1 | b ∉ supp φ_j can be shrunk away only for closed supports; [(e,s),(t,0)] = [e,t], [(e,s),(0,φ)] = [s,φ] by face identifications alone | holds with closed supports | N01 |
| §5.4 scheme statement | U = V ⊔ V; z ↦ z² on 𝔾ₘ; ∅ → V | V × contractible ≃ V; C₂ bar construction on ℂ* ≃ S¹; ∅ not surjective, empty versus V | holds | none |
| §5.4 hypothesis "V separated" | doubled line with its two charts; Dugger–Isaksen Cor. 1.3 | hocolim(ℂ ← ℂ* → ℂ) ≃ S² ≃_w V^an; locally split ⇒ weak equivalence, no separation | conclusion holds without it | C02 |
| §5.4 route: paracompact V^an | V affine of finite type; doubled line | closed analytic subset of ℂ^N: locally compact, second countable, T2; doubled line: functions agree at both origins | separatedness used by the route only | C02 |
| §5.4 route: fat versus thin | U = doubled line over Spec ℂ | diagonal U → U × U open, not closed: latching of U_• no closed cofibration; free degeneracies give clopen summands | holds | none |
| Check 1 (node) | V: xy = 0, U = V × 𝔸¹ | U_n = V × 𝔸^(n+1); V^an two lines through 0, contractible; V singular | true | none |
| Check 2 (dual numbers) | V = Spec ℂ[ε]/ε², U = 𝔸¹_V | underlying spaces ℂ^(n+1) and a point | true | none |
| Check 3 (non-separated U) | doubled line over Spec ℂ | row b ↦ Sing_b(U^an)^(n+1), nonempty set, extra degeneracy; diagonal contractible | true | none |
| Check 4 (non-separated V) | two charts of the doubled line | S² on both sides | true, tests nothing | C02 |
| Check 5 (bijection) | [0,1) ⊔ [1,2] → [0,2] | E ×_B E = E; ‖const E‖ ≃ E, 2 components versus 1; no section near 1 | true | none |
| §5.3a (cited by §5.4) | smooth quasi-projective U → V | quasi-projective ⇒ separated, finite type: §5.4 specializes to it | consistent | none |
| Headline `geometric_product_formula` (§3.8a) | 𝔾ₘ × 𝔾ₘ over ℂ | ℤ̂(1) × ℤ̂(1) | unchanged by the diff | none |
| Headline `finiteEtale_product_formula` (§3.9a) | Y₁ = Y₂ = Spec ℝ | C₂ ×_{C₂} C₂, order 2 | unchanged by the diff | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | §5.2 | yes, line 742 | yes: Sing_an of simplicial locally finite-type complex schemes | internal |
| §5.4 | Orbifolds §4.3 | yes, Orbifolds README line 810 | yes, as a method: realization descent for numerable surjective submersions from local sections and a partition of unity | §5.4 states the general step itself |
| §5.4 | Orbifolds §4.9 | yes, line 995 | yes: lemma on proper simplicial spaces (closed cofibrations, compactly generated), fat–thin comparison, diagonal = iterated realization | none |
| §5.4 | CharacteristicClasses C1.2b | yes, line 715 | yes: Milnor's weak equivalence for the counit of `sSetTopAdj` | absent from the lists: C01 |
| §5.4 | ComplexComparisonPartII §C-1.1 | yes, line 212 on `main` | yes: fibre products, product charts for smooth morphisms over singular or nonreduced bases, separated ⇒ Hausdorff | none |
| §5.4 | GeneralizedCohomology §G2.1 | yes, line 421 on `main` | yes: Kan–Quillen weak equivalences | none |

- Previous review (the same folder text, at head 53b9c92): accepted with no finding; its C01–C05, N01 and N02 are not repaired, the folder and the description's sentence being unchanged, and are written again above. C02 now carries the published statement that settles it.
- Source locators checked against the text: §5.4 cites no source. Dugger–Isaksen, arXiv:math/0111287v1, Corollary 1.3 (p. 2) and Proposition 4.10 read for the scope test and C02. The fifteen sampled targets lie in untouched text the change does not affect; §§5.3a–5.3b rest on FGV, settled as uncertified.
- Roadmap sections opened on `main` (50e96f1): Orbifolds §§4.3, 4.9, 4.9c; CharacteristicClasses C1.2b; ComplexComparisonPartII §C-1.1; GeneralizedCohomology §G2.1; DonaldsonThomasTheoryDictionary §4.5 and its supplier entry at this head.
- Library at the pins: Tau Ceti has `TauCeti.fatRealization` and the topological nerve (`TauCeti/Topology/CategoryTheory/`), no descent theorem for Čech nerves of maps with local sections and no scheme analytification functor; neither library states §5.4.
- Dependency check: `depcheck: 43 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings (lines 121 and 141) and nothing else; the file is not in the diff and its three elaborated signatures match §§3.0b, 3.8a and 3.9a. All automatic checks passed.
- Record: 7 layers at the merge base and at the head; no heading removed or retitled; 20 lines added, none removed; id 5.4 was free and follows 5.3b at the end of Layer 5, before its Examples.
- Downstream use: DonaldsonThomasTheoryDictionary §4.5 (atlas description of the Betti realization of a stack), 4 clauses: Betti realization → §5.2; smooth surjection onto an affine finite-type scheme → §5.4; continuous surjection with local sections and partition of unity → §5.4's topological step; fat–thin passage → Orbifolds §4.9.

Overlap check: read KanQuillen and UnstableMotivicHomotopyTheory (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights and EtaleCohomologyFoundations (`main`), and for §5.4's objects Orbifolds and EnhancedDerivedSheaves. None of the first five owns realization descent along maps with local sections. Orbifolds §4.3 owns the case of numerable surjective submersions and §4.9c uses the general numerable theorem inside a route without stating it as a unit; §5.4 cites §4.3 and states the general step. EnhancedDerivedSheaves §E2.6 is only the requested owner of topological hypercover realization (an inherited gap), which §5.4 does not use. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 4 passages of §5.4 (statement, topological route, scheme route, fat–thin paragraph) compared with 5 texts (Orbifolds §§4.3 and 4.9, ComplexComparisonPartII §C-1.1, CharacteristicClasses C1.2b, Dugger–Isaksen §§1 and 4), none shared; largest shares of the README's locators SS and SGA1, unchanged by the diff; contents not compared, no layer added, removed or reordered.

Research link: Layers 3–4 state the SGA 1 XIII product formula and the relative-mapping theorems of Schmidt–Stix (2016) on Isaksen's rigid pro-space; Layers 5–6 give the Betti descent and p-profinite comparison used by Feng–Galatius–Venkatesh (2022, Appendix A). §5.4 is the Čech case of Dugger–Isaksen (2004). Rests on the README's summary, SS, and the Dugger–Isaksen text read.

Scope: mainstream mathematics — headline sources Schmidt–Stix, Annals of Mathematics 184 (2016) (first page of the text) and Feng–Galatius–Venkatesh, Inventiones Mathematicae 230 (2022) (Crossref); the added §5.4 is the Čech case of Dugger–Isaksen, Mathematische Zeitschrift 246 (2004), Corollary 1.3 (Crossref, arXiv text). No cited author matches the pull request's author.

## Not verifiable

- FGV (§§5.1–5.3b, 6.1, 6.2, 6.9) is settled as uncertified and cited by locator only; §5.4 takes nothing from it.

## Source issues

- none

## For the human reviewers

- none
