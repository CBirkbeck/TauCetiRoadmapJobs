# Review of EtaleHomotopyTypes (pull request #6898 at 3b35981)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `3b35981`: the folder is as the previous review read it, and this round reads the pull request's title and description against the head. The description now places SchemeAndStackFoundations §1.33 correctly, and every sentence it has about EtaleHomotopyTypes holds; one sentence of its validation paragraph omits the fingerprint record the pull request adds. No finding; two small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: 22 supplier gaps inherited from `main` remain declared, and `main` states at least two of them

The README still declares 22 `gap:` tokens, all on `main` and none written by this pull request: `pro-level-representations`, `kan-quillen-properness`, `simplicial-postnikov`, `simplicial-moore-postnikov`, `simplicial-local-whitehead`, `simplicial-covering-classification`, `local-coefficient-representability`, `surjective-nerve-fibration`, `reedy-homotopy-limits`, `nonabelian-lim1`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `multisimplicial-diagonal`, `topological-hypercover-realization`, `connected-etale-components`, `elementary-fibration-carrier`, `nonabelian-proper-base-change`, `proper-surjective-torsor-descent`, `nonabelian-local-acyclicity`, `constructible-set-subsheaves`, `constructible-set-continuity`, `relative-homotopical-purity`.

`main` has GeneralizedCohomology §2.12 (G2.12), properness of the Kan–Quillen model of §G2.1, which is the whole of `kan-quillen-properness`, and AlgebraicTopology §8.20 for the Postnikov sections of `simplicial-postnikov`. In a separate pull request, each gap a supplier now states becomes a citation of that section and its "must provide" line goes; each of the others is stated in its supplier as a new section at the end of the layer whose subject it is, or here if it is special to this roadmap. §5.4 depends on none of them.

## C02 — The description's validation paragraph says no path changes outside the four roadmap folders, and the pull request also adds a fingerprint record

The sentence "no path changes outside this roadmap's folder and the three supplier folders above" is not what the head shows: the pull request adds `goals/fingerprint-changes/EtaleHomotopyTypes-0ea5f05d.toml` (87 lines, eleven entries: Layer 5 and §§5.1, 5.2, 5.3a, 5.3b of this roadmap, and Layer 1 and §§1.1–1.5 of MixedHodgeModulesAndIrregularHodgeTheory, all `editorial`). A reader of the description does not learn that the additions change the fingerprints of existing sections or how they are classified. The sentence would be right as "no path changes outside this roadmap's folder, the three supplier folders above and the fingerprint record `goals/fingerprint-changes/EtaleHomotopyTypes-0ea5f05d.toml`, which classifies as editorial the eleven existing units whose layer Dependencies paragraph gained a sentence".

## N01 — The fourth Check of §5.4 uses the topological hypercover realization of §5.3b, which the *Needs:* line of §5.4 does not list

The Check (line 804) derives the conclusion for the doubled line from "the topological hypercover realization used in §5.3b", that is EnhancedDerivedSheaves §E2.6; the *Needs:* line (line 807) names neither. It could add "EnhancedDerivedSheaves §E2.6, used by the fourth Check only".

## N02 — The route of §5.4 uses Mathlib's paracompactness and partitions of unity without naming them

The scheme route (line 795) passes from locally compact, second countable and Hausdorff to paracompact and to a subordinate locally finite partition of unity. Its *Needs:* line could name `paracompact_of_locallyCompact_sigmaCompact` (`Mathlib/Topology/Compactness/Paracompact.lean`) and `PartitionOfUnity.exists_isSubordinate` (`Mathlib/Topology/PartitionOfUnity.lean`).

## N03 — Untouched text: source locators written as lines of a text extraction, and line numbers after library file names

Locators such as "SS line 1573" (§2.2, line 258) stand beside the source's own number throughout the README, and the entries under "From Mathlib" and "From Tau Ceti" give line numbers of library files. A reader holding the published text cannot resolve the first kind, and the second drifts with the next library commit. In a separate pull request the line references could be dropped; the theorem numbers, pages and declaration names beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `3b35981`, the same head) had no finding (no R item). Its small corrections and format notes:

- C01 (inherited gaps) — not repaired, untouched text: written again as C01.
- C02 (description placed SchemeAndStackFoundations §1.33 at the end of Layer 1) — repaired: the description now reads "each at the end of a layer except SchemeAndStackFoundations §1.33" and "directly after §1.32 and before the §1.34 that main carries", as the head has it.
- N01 (§5.3b in the Needs of §5.4) — not repaired: written again as N01.
- N02 (Mathlib names in §5.4) — not repaired: written again as N02.
- N03 (extraction line locators) — not repaired, untouched text: written again as N03.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.4 topological step, fifth Check (cited by the description as the section the pull request adds) | p:[0,1)⊔[1,2]→[0,2], a continuous bijection | E×_B E = E, so the Čech nerve is constant at E; fat realization ≃ E, π₀ of size 2; B connected, π₀ of size 1; no section near 1 | Check true; local sections cannot be dropped | none |
| §5.4, fourth Check | V the doubled line, U its two charts | homotopy pushout of ℂ ← ℂ* → ℂ is the suspension of S¹, that is S²; no function separates the two origins, so no subordinate partition | outside the hypothesis, as the Check says | none |
| §5.4 statement against the description | description: "smooth surjections onto separated schemes of finite type" | README line 791: V separated and of finite type over ℂ, U locally of finite type | agree | none |
| Headline `geometric_product_formula` (§3.8a) | elaborated file | two `sorry` warnings only (lines 121, 141); signature unchanged since the previous review | unchanged | none |

The rows of the previous review, of `3b35981`, for the untouched statements stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | Orbifolds §4.3 | yes, `### 4.3 The fat classifying model (O4-N)` on `main` | yes, as a method | none |
| §5.4 | Orbifolds §4.9 | yes, `### 4.9 Thin and diagonal models and the fat–thin comparison (O4-T)` | yes | none |
| §5.4 | CharacteristicClasses C1.2b | yes, `### 1.2b … (C1.2b)` | yes: the counit of `sSetTopAdj` | none |
| §5.4 | ComplexComparisonPartII §C-1.1 | yes, `### C-1.1 Analytic local models and scheme analytification` | yes | none |
| §5.4 | GeneralizedCohomology §G2.1 | yes, `### 2.1 … (G2.1)` | yes: Kan–Quillen weak equivalences | §2.12 there bears on C01 |

- Change since `3b35981`: none in the folder, none outside it. The pull request's own change to the folder is 31 insertions and 1 deletion in the README against merge base `1852cce`: §5.4, a Dependencies sentence, the CharacteristicClasses entry, one sentence each in the Orbifolds and ComplexComparisonPartII entries, and the consumer line for DonaldsonThomasTheoryDictionary §4.5.
- Description read against the head, sentence by sentence for EtaleHomotopyTypes: §5.4 at the end of Layer 5 (line 789, before Layer 6 at 819); Layer 5 Dependencies sentence (line 817); supplier entries (lines 1058, 1060–1062, 1098); consumer line (line 966); SchemeAndStackFoundations §1.33 at line 4596 between §1.32 and §1.34, §5.14 at line 10155 the last unit of Layer 5. One sentence wrong (C02).
- Record: 7 layers at the merge base and at the head; no heading removed or retitled; headings added: `5.4` and `From TauCetiRoadmap.CharacteristicClasses`.
- Fingerprint changes: five units of this folder (Layer 5, §§5.1, 5.2, 5.3a, 5.3b), all recorded `editorial` and read so; only the sentence added to the Layer 5 Dependencies paragraph reaches them, and no hypothesis, conclusion or supplier of those sections changes. The kind is right.
- Roadmap sections opened on `main` (`f1c0624`): the five of the table and GeneralizedCohomology §2.12; the consumer's citations of §§5.2 and 5.4 in DonaldsonThomasTheoryDictionary at this head.
- Dependency check: `depcheck: 180 roadmaps, 1080 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings and nothing else. Changes of the pull request outside its four folders and its fingerprint record: none. Seeded sample: none of the fifteen sampled targets lies in a changed passage.

Overlap check: read KanQuillen and StableHomotopyKTheory (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights and EtaleCohomologyFoundations (`main`) in the review of `ff443dc`, whose result stands: nothing shared. No change since adds an object, the lists of closest roadmaps are unchanged, and the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed since `3b35981`, so 0 passages compared; largest shares of the README's locators SS and SGA1, unchanged; contents not compared, no layer added, removed or reordered.

Research link: Layers 3–4 state the SGA 1 XIII product formula and the relative-mapping theorems of Schmidt–Stix (2016) on Isaksen's rigid pro-space; Layers 5–6 give the Betti descent and p-profinite comparison used by Feng–Galatius–Venkatesh (2022, Appendix A). §5.4 is the Čech case of Dugger–Isaksen (2004). Rests on the README's summary, SS, and the Dugger–Isaksen text read.

Scope: mainstream mathematics — headline sources Schmidt–Stix, Annals of Mathematics 184 (2016) (first page of the text) and Feng–Galatius–Venkatesh, Inventiones Mathematicae 230 (2022) (Crossref); the added §5.4 is the Čech case of Dugger–Isaksen, Mathematische Zeitschrift 246 (2004), Corollary 1.3 (Crossref, arXiv text). No cited author matches the pull request's author.

## Not verifiable

- FGV (§§5.1–5.3b, 6.1, 6.2, 6.9) is settled as uncertified and cited by locator only; no changed line takes anything from it.
- The description's statements that the heads of the two other pull requests adding SchemeAndStackFoundations §§1.33 and 5.14 conflict with this one were not tested by a merge; that both add those ids was confirmed from the open heads' index.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside this folder reports the SchemeAndStackFoundations folder, because its new §1.33 stands before the §1.34 that `main` has gained and not at the end of Layer 1. That folder is the pull request's own and has a review of its own, where the placement is judged; it is no change outside the folder for this review.

## Source issues

- none

## For the human reviewers

- none
