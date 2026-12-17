# Review of EtaleHomotopyTypes (pull request #6898 at 53b9c92)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `8643c41`. The change adds one section, §5.4 (Betti descent for smooth surjections onto separated schemes of finite type, with its topological step for maps that have local sections and a subordinate partition of unity). Its statement, both proof steps, its five Checks and its six citations were checked against Orbifolds §§4.3 and 4.9, CharacteristicClasses C1.2b, ComplexComparisonPartII §C-1.1 and GeneralizedCohomology §G2.1 as they stand on `main`. No finding was raised. There are five small corrections and two format notes, none blocking: three on the new section (the lists do not record its new supplier and consumer, one Check tests nothing, the description does not name the section) and four on untouched text carried over from the previous review. Nothing is left for a human to decide.

## C01 — The lists do not record the new section's supplier CharacteristicClasses or its consumer DonaldsonThomasTheoryDictionary

A reader of the supplier contracts or of Layer 5's Dependencies cannot tell that the roadmap now rests on CharacteristicClasses. Nor can a reader of the downstream consumers see that §5.4 is used outside the roadmap. The *Needs:* line of §5.4 (line 807) cites CharacteristicClasses C1.2b for Milnor's counit weak equivalence. That roadmap is named nowhere else in the README: there is no `### From TauCetiRoadmap.CharacteristicClasses` under `## Exact supplier contracts`, and it is not in the Dependencies paragraph of Layer 5 (line 815). The entry `### From TauCetiRoadmap.Orbifolds` (line 1054) still describes §4.3 only through its use in §5.3a. `## Downstream consumers` (line 962) does not name DonaldsonThomasTheoryDictionary, whose §4.5 cites §§5.2 and 5.4.

The smallest repair is to add three lines in those lists. Under the supplier contracts, a subsection naming C1.2b, the counit |Sing X|→X as a weak equivalence for every space. In the Dependencies of Layer 5, "CharacteristicClasses C1.2b". In the downstream consumers, a sentence saying that DonaldsonThomasTheoryDictionary §4.5 uses §5.2 and §5.4 with its topological step. Optionally, the Orbifolds entry could also get a clause saying that §5.4 carries the barycentric method of §4.3 over to arbitrary spaces.

## C02 — The Check of the affine line with doubled origin does not show that separatedness of V is needed: the conclusion holds there

The fourth Check of §5.4 (line 804) reads as the reason for the separatedness hypothesis. But for that V, Sing_an(U_•)→Sing_an(V) is still a weak equivalence, so the Check cannot tell the stated hypothesis from its absence. U = 𝔸¹ ⊔ 𝔸¹ consists of the two charts of V, so U_• is the Čech nerve of an open cover. Its diagonal realization is the homotopy pushout of ℂ ← ℂ* → ℂ, which is S². For an open cover this maps to V^an by a weak equivalence, and V^an is weakly equivalent to S². The same follows from the topological hypercover realization statement that §5.3b already uses, since open inclusions are their own local sections.

The hypothesis is used by the route of §5.4, not forced by the conclusion. V^an has no partition of unity subordinate to the two charts: every continuous function takes the same value at the two origins, so a function supported in one chart vanishes near both. One repair is to say exactly that in the Check: "V^an admits no partition of unity subordinate to the two charts, so the topological step does not apply; the conclusion itself still holds here, by the open-cover case."

## C03 — The description does not say which section the pull request adds to EtaleHomotopyTypes, or that it brings a new supplier

The description's sentence "Supplier additions: `TauCetiRoadmap/EtaleHomotopyTypes`, … (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" is true for this folder. However, it does not name the section. Nor does it say that the section makes CharacteristicClasses a supplier of this roadmap. A reader of the description should learn both. The following would be right: "EtaleHomotopyTypes gains §5.4, Betti descent for smooth surjections onto separated schemes of finite type, at the end of Layer 5; it cites CharacteristicClasses C1.2b, Orbifolds §§4.3 and 4.9, ComplexComparisonPartII §C-1.1 and GeneralizedCohomology §G2.1."

## C04 — Untouched text: 22 supplier gaps inherited from `main` remain declared

The README still declares 22 `gap:` tokens, all present on `main` and unchanged by this pull request:

- `pro-level-representations`
- `kan-quillen-properness`
- `simplicial-postnikov`, `simplicial-moore-postnikov`, `simplicial-local-whitehead`, `simplicial-covering-classification`
- `local-coefficient-representability`
- `surjective-nerve-fibration`
- `reedy-homotopy-limits`, `nonabelian-lim1`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `multisimplicial-diagonal`
- `topological-hypercover-realization`
- `connected-etale-components`, `elementary-fibration-carrier`
- `nonabelian-proper-base-change`, `proper-surjective-torsor-descent`, `nonabelian-local-acyclicity`, `constructible-set-subsheaves`, `constructible-set-continuity`
- `relative-homotopical-purity`

The repair for each, in a separate pull request, is the same as for a new gap: state it in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it here if it is special to this roadmap. The new §5.4 depends on none of them.

## C05 — Untouched text: the proof route of §2.2 (line 260) uses invariance of derived limits under restriction along an initial functor, and no cited item states it

The route begins by passing to a cofinite directed presentation. The statement (line 258) says the vanishing is invariant under pro-isomorphism. Both need the native right-derived limits over I to agree with those of the restriction along an initial functor from the opposite of a cofinite directed poset. `TauCeti.Pro.isIso_reindex` and `TauCeti.Pro.isIso_reindexNatTrans` give only an isomorphism of pro-objects. In a separate pull request, add this invariance as a step of §2.2, or cite something that provides it.

## N01 — The route of §5.4 uses Mathlib's paracompactness and partitions of unity without naming them

The scheme route (line 795) passes from "locally compact, second countable, Hausdorff" to paracompact, and from there to a subordinate locally finite partition of unity. Its *Needs:* line could name `paracompact_of_locallyCompact_sigmaCompact` (`Mathlib/Topology/Compactness/Paracompact.lean`) and `PartitionOfUnity.exists_isSubordinate` (`Mathlib/Topology/PartitionOfUnity.lean`). Mathlib's `PartitionOfUnity.IsSubordinate` asks for closed support inside each W_i. That is the condition the continuity argument for the barycentric section uses, and the topological step could say "with closed support in W_i".

## N02 — Untouched text: source locators written as lines of a text extraction, and line numbers after library file names

Throughout the layers, locators such as "SS line 1573" (§2.2, line 258) stand beside the source's own number. The entries under "From Mathlib" and "From Tau Ceti" give line numbers of library files. A reader holding the published text cannot resolve the first kind, and the second drifts with the next library commit. In a separate pull request the line references could be dropped; the theorem numbers, pages and declaration names already beside them suffice.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.4 topological step | B = point, E = {a,b}; E = B × F, F ≠ ∅; E = B = ∅ | 2^(n+1) points per degree, realization contractible = B; B × ‖F^(•+1)‖ ≃ B; both empty | holds | none |
| §5.4 topological step, continuity of the section | supports closed versus open in W_i | near b only i with b ∈ supp φ_i matter, all have b ∈ W_i; Mathlib `IsSubordinate` is `tsupport ⊆ U i` | holds with closed supports | N01 |
| §5.4 scheme statement | U = V ⊔ V → V; z ↦ z² on 𝔾ₘ; ∅ → V | V × ‖{a,b}^(•+1)‖ ≃ V; C₂ bar construction on 𝔾ₘ ≃ S¹ = 𝔾ₘ^an; ∅: not surjective, empty versus V | holds | none |
| §5.4 route: Hausdorff, paracompact V^an | V affine of finite type; V = doubled line | closed analytic subset of ℂ^N: locally compact, second countable, T2; doubled line: functions agree at both origins, no subordinate partition | separatedness used by the route | C02 |
| §5.4 route: fat versus thin | U = doubled line over Spec ℂ | diagonal U → U×U is an open, non-closed immersion, so latching of U_• not a closed cofibration; fat version uses clopen summands; Sing latching = subcomplex | holds | none |
| Check 1 (node) | V: xy = 0, U = V × 𝔸¹ | U_n = V × 𝔸^(n+1); V^an = two lines meeting at 0, contractible | true | none |
| Check 2 (dual numbers) | V = Spec ℂ[ε]/ε², U = 𝔸¹_V | underlying spaces ℂ^(n+1) and a point | true | none |
| Check 3 (non-separated U) | U = doubled line over Spec ℂ | each row a Čech nerve of a nonempty set Sing_b(U^an), contractible by extra degeneracy; diagonal contractible | true | none |
| Check 4 (non-separated V) | two charts of the doubled line | hocolim(ℂ ← ℂ* → ℂ) ≃ S² ≃_w V^an: conclusion holds | true, tests nothing | C02 |
| Check 5 (bijection) | p: [0,1) ⊔ [1,2] → [0,2] | E ×_B E = diagonal ≅ E; ‖const E‖ ≃ E, 2 components versus 1; no section near 1 | true | none |
| Sample §5.3a (cited by §5.4) | smooth quasi-projective U → V | separated, finite type: §5.4 applies and specializes to it; FGV Example A.10 not readable | consistent | none |
| Headline `geometric_product_formula` (§3.8a) | 𝔾ₘ × 𝔾ₘ over ℂ | ℤ̂(1) × ℤ̂(1) | unchanged by the diff | none |
| Headline `finiteEtale_product_formula` (§3.9a) | Y₁ = Y₂ = Spec ℝ | C₂ ×_{C₂} C₂, order 2 | unchanged by the diff | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | §5.2 | yes, line 742 | yes: Sing_an of simplicial locally finite-type complex schemes | internal |
| §5.4 | Orbifolds §4.3 | yes, Orbifolds README line 810 (O4-N) | yes, as a method: barycentric descent for numerable surjective submersions; §5.4 states the general step itself | special case of §5.4's step |
| §5.4 | Orbifolds §4.9 | yes, line 995 | yes: proper-simplicial-space lemma in compactly generated spaces, fat–thin comparison, diagonal = iterated realization | AlgebraicTopology §4.8's spaces admit non-Hausdorff ones |
| §5.4 | CharacteristicClasses C1.2b | yes, line 715 | yes: Milnor's weak equivalence for the counit of `sSetTopAdj` | absent from supplier contracts: C01 |
| §5.4 | ComplexComparisonPartII §C-1.1 | yes, line 191 | yes: fibre products, smooth product charts over singular or nonreduced bases, separated ⇒ Hausdorff | none |
| §5.4 | GeneralizedCohomology §G2.1 | yes, line 420 | yes: Kan–Quillen weak equivalences | none |

- Earlier review: it was of pull request #5304 at head 840ca8d, an acceptance with no finding. Its C02 (the EnhancedDerivedSheaves adapter sentence) now reads correctly on `main` ("in the ordinary pro-category `TauCeti.Pro`"). Its C01, C03 and N01 lie in untouched text and are carried over as C04, C05 and N02 here.
- Source locators checked against the text: none new, since §5.4 cites no source. The sample targets §§5.3a and 5.3b rest on FGV, settled as uncertified. The other thirteen sample targets lie in untouched text that the change does not affect, and were not re-read.
- Roadmap sections opened at this head (identical to `main`): Orbifolds §§4.3, 4.9, 4.9c, 4.10 and its O4 letter table (line 64); CharacteristicClasses C1.2b; ComplexComparisonPartII §C-1.1; AlgebraicTopology §4.8; GeneralizedCohomology §G2.1; EnhancedDerivedSheaves (no topological hypercover statement); DonaldsonThomasTheoryDictionary §4.5 and its supplier entry.
- Library declarations opened at the pins: Mathlib `PartitionOfUnity.IsSubordinate` and `PartitionOfUnity.exists_isSubordinate` (`Mathlib/Topology/PartitionOfUnity.lean`), `paracompact_of_locallyCompact_sigmaCompact` (`Mathlib/Topology/Compactness/Paracompact.lean`). Tau Ceti `TauCeti.fatRealization` (`TauCeti/AlgebraicTopology/FatRealization.lean`), `CategoryTheory.Arrow.AugmentedCechNerveMapsFrom.extraDegeneracy` (`TauCeti/AlgebraicTopology/CechNerve.lean`), `Ideal.toComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.lean`). Neither library states §5.4. Tau Ceti has affine analytic models only and no analytification functor on schemes, so the docstring's Layer 5 entry stands.
- Dependency check: `depcheck: 40 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. CharacteristicClasses, Orbifolds, ComplexComparisonPartII and GeneralizedCohomology are on `main`.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings (lines 121 and 141) and nothing else. The file is not in the diff, and its three elaborated signatures still match §§3.0b, 3.8a and 3.9a.
- Record: 7 layers at the merge base and at the head; no heading removed or retitled; 20 lines added, none removed. The id 5.4 is free: no earlier text of this README cites a §5.4, and ArithmeticKTheoryPartII cites §§5.2 and 5.3a only.
- Downstream use: DonaldsonThomasTheoryDictionary §4.5, the atlas description, 4 clauses: Betti realization → §5.2; smooth surjection U ×_𝔛 Spec A′_n → Spec A′_n with affine target → §5.4 (separated, finite type); topological step for (S^an × EG^an) → (S^an × EG^an)/G^an → §5.4's topological step; fat–thin passage → Orbifolds §4.9.

Overlap check: read KanQuillen (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights and EtaleCohomologyFoundations, and, for §5.4's objects, Orbifolds and EnhancedDerivedSheaves. None of the first four owns realization descent along maps with local sections. Orbifolds §4.3 owns the case of numerable surjective submersions of manifolds; it is cited, and §5.4's topological step is the general form, not a second copy. EnhancedDerivedSheaves §E2.6 is only the requested owner of topological hypercover realization (an inherited gap), which §5.4 does not use. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 4 passages of §5.4 (the statement, the topological route, the scheme route, the fat–thin paragraph) compared with the texts they rest on (Orbifolds §§4.3 and 4.9, ComplexComparisonPartII §C-1.1, CharacteristicClasses C1.2b); §5.4 cites no external source; no shared wording beyond standard terms. The largest shares of the README's locators are SS and SGA1, roughly 70 each by a rough count; the change does not alter them. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layers 3–4 state, on Isaksen's rigid pro-space, the SGA 1 XIII product formula and the arithmetic relative-mapping theorems of Schmidt–Stix (2016). Layers 5–6 give the Betti descent and p-profinite comparison used by Feng–Galatius–Venkatesh (2022, Appendix A) for symplectic K-theory. This rests on the README's summary and its sources SS and FGV.

## Not verifiable

- FGV (§§5.1–5.3b, 6.1, 6.2, 6.9) is settled as uncertified and cited by locator only; §5.4 takes nothing from it.
- Ownership against open pull requests was checked through the index of open heads of 2026-12-17T06:00:32Z.

## Source issues

- none

## For the human reviewers

- none
