# Review of EtaleHomotopyTypes (pull request #6898 at 5bc8f57)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `ff443dc`, and a check of the pull request's title and description against this head. The change repairs the three small corrections the previous review made on §5.4 and on the description: the lists now record CharacteristicClasses C1.2b as a supplier and DonaldsonThomasTheoryDictionary §4.5 as a consumer, and the fourth Check of §5.4 now says that separatedness of V is needed by the route and not by the conclusion. Each added sentence was recomputed or resolved against its supplier on `main`, and the description agrees with the head. No finding; two small corrections and three format notes remain, none blocking (all but one note on text this pull request does not touch). Nothing is left for a human to decide.

## C01 — Untouched text: 22 supplier gaps inherited from `main` remain declared

The README still declares 22 `gap:` tokens, all present on `main` and unchanged by this pull request: `pro-level-representations`, `kan-quillen-properness`, `simplicial-postnikov`, `simplicial-moore-postnikov`, `simplicial-local-whitehead`, `simplicial-covering-classification`, `local-coefficient-representability`, `surjective-nerve-fibration`, `reedy-homotopy-limits`, `nonabelian-lim1`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `multisimplicial-diagonal`, `topological-hypercover-realization`, `connected-etale-components`, `elementary-fibration-carrier`, `nonabelian-proper-base-change`, `proper-surjective-torsor-descent`, `nonabelian-local-acyclicity`, `constructible-set-subsheaves`, `constructible-set-continuity`, `relative-homotopical-purity`.

The repair for each, in a separate pull request, is the same as for a new gap: state it in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it here if it is special to this roadmap. The statement and route of §5.4 depend on none of them (its fourth Check alone uses one: N03).

## C02 — Untouched text: the proof route of §2.2 (line 260) uses invariance of derived limits under restriction along an initial functor, and no cited item states it

The route begins by passing to a cofinite directed presentation, and the statement (line 258) says the vanishing is invariant under pro-isomorphism. Both need the right-derived limits over I to agree with those of the restriction along an initial functor from the opposite of a cofinite directed poset; `TauCeti.Pro.isIso_reindex` and `TauCeti.Pro.isIso_reindexNatTrans` give only an isomorphism of pro-objects. In a separate pull request, add this invariance as a step of §2.2, or cite something that provides it.

## N01 — The fourth Check of §5.4 uses the topological hypercover realization of §5.3b, which the *Needs:* line of §5.4 does not list

The rewritten Check (line 804) derives the conclusion for the doubled line from "the topological hypercover realization used in §5.3b", that is EnhancedDerivedSheaves §E2.6, an inherited gap; the *Needs:* line (line 807) names neither. The line could add "§5.3b's topological hypercover realization (EnhancedDerivedSheaves §E2.6), used by the fourth Check only", so that a reader sees that the statement and its route do not rest on it.

## N02 — The route of §5.4 uses Mathlib's paracompactness and partitions of unity without naming them

The scheme route (line 795) passes from "locally compact, second countable, Hausdorff" to paracompact and then to a subordinate locally finite partition of unity. Its *Needs:* line could name `paracompact_of_locallyCompact_sigmaCompact` (`Mathlib/Topology/Compactness/Paracompact.lean`) and `PartitionOfUnity.exists_isSubordinate` (`Mathlib/Topology/PartitionOfUnity.lean`); the topological step could say "with closed support in W_i", which is what Mathlib's `PartitionOfUnity.IsSubordinate` asks and what the continuity of the barycentric section uses.

## N03 — Untouched text: source locators written as lines of a text extraction, and line numbers after library file names

Throughout the layers, locators such as "SS line 1573" (§2.2, line 258) stand beside the source's own number, and the entries under "From Mathlib" and "From Tau Ceti" give line numbers of library files. A reader holding the published text cannot resolve the first kind, and the second drifts with the next library commit. In a separate pull request the line references could be dropped; the theorem numbers, pages and declaration names beside them suffice.

## Previous findings

The previous report (of `ff443dc`) had no finding (no R item). Its small corrections and format notes:

- C01 (lists lack CharacteristicClasses and the consumer) — repaired: Layer 5 Dependencies (line 817), a `From TauCetiRoadmap.CharacteristicClasses` entry (line 1060), sentences in the Orbifolds and ComplexComparisonPartII entries, and DonaldsonThomasTheoryDictionary §4.5 in the downstream consumers (line 966).
- C02 (separatedness belongs to the route) — repaired: the fourth Check now says no partition of unity is subordinate to the two charts, that the conclusion still holds (S² on both sides), and "separatedness is needed by the route, not by the conclusion". New format note N01.
- C03 (description names no section) — repaired: the description now says "EtaleHomotopyTypes gains §5.4, Betti descent for smooth surjections onto separated schemes of finite type, at the end of Layer 5", with its citations and the list entries.
- C04 (inherited gaps) — not repaired, untouched text: written again as C01.
- C05 (§2.2 derived limits) — not repaired, untouched text: written again as C02.
- N01 (Mathlib names in §5.4) — not repaired: written again as N02.
- N02 (extraction line locators) — not repaired, untouched text: written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.4 Check 3, reworded | U doubled line over V = Spec ℂ | V a point: Hausdorff, one-point cover, φ = 1; rows have an extra degeneracy, diagonal contractible | true; only V's separatedness enters the route | none |
| §5.4 Check 4: no subordinate partition of unity | V^an doubled complex line, charts W₁, W₂ | real functions agree at 0₁, 0₂; supp φ₁ ⊂ W₁ gives φ₁(0₂)=0=φ₁(0₁), likewise φ₂; sum 0 ≠ 1 at the origins | true | none |
| §5.4 Check 4: conclusion holds | Čech nerve of the two charts | hocolim(ℂ ← ℂ* → ℂ) = ΣS¹ = S²; V^an weakly S² (open cover, Mayer–Vietoris H₂ = ℤ, simply connected); matching maps homeomorphisms in degrees ≥ 1 | true | N01 |
| §5.4 statement against Check 4 | hypothesis "V separated" | Check 4 lies outside the hypotheses; statement asserts nothing there | consistent | none |
| CharacteristicClasses entry | X = point; X non-Hausdorff | |Sing pt| = pt; C1.2b states the counit theorem for every space | as cited | none |
| ComplexComparisonPartII sentence | doubled line; 𝔸¹ | not separated, X^an non-Hausdorff (its own Check); separated gives Hausdorff X(ℂ) | as cited | none |
| Consumer sentence | DonaldsonThomasTheoryDictionary §4.5 at this head | cites §5.2 (affine Betti realizations), §5.4 (atlases with scheme Čech nerve), topological step for S → [S/G] | true | none |
| Headline `geometric_product_formula` (§3.8a) | — | not in the diff; elaborated signature unchanged | stands | none |

The rows of the previous review, of `ff443dc`, for the untouched statements stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | §5.2 | yes | yes: Sing_an of simplicial locally finite-type complex schemes | internal |
| §5.4 | Orbifolds §4.3 | yes, `### 4.3 The fat classifying model (O4-N)` on `main` | yes, as a method: realization descent from local sections and a partition of unity | the Orbifolds entry now says so |
| §5.4 | Orbifolds §4.9 | yes, `### 4.9 Thin and diagonal models and the fat–thin comparison (O4-T)` | yes: proper simplicial spaces, fat–thin comparison, diagonal | none |
| §5.4 | CharacteristicClasses C1.2b | yes, `### 1.2b … (C1.2b)` on `main` | yes: Milnor's weak equivalence for the counit of `sSetTopAdj`, any space | now in the lists |
| §5.4 | ComplexComparisonPartII §C-1.1 | yes, on `main` | yes: fibre products, smooth product charts, "Separated X has Hausdorff X^an" | none |
| §5.4 | GeneralizedCohomology §G2.1 | yes, on `main` | yes: Kan–Quillen weak equivalences | none |
| §5.4, Check 4 | §5.3b / EnhancedDerivedSheaves §E2.6 | §5.3b yes; §E2.6 exists, the realization statement is an inherited gap | Check only | N01 |

- Changed passages read in full: two Checks of §5.4, the Layer 5 Dependencies paragraph, the consumer paragraph, the Orbifolds sentence, the CharacteristicClasses entry, the ComplexComparisonPartII paragraph (13 lines added, 3 removed, README only).
- Roadmap sections opened on `main` (f08197e): CharacteristicClasses C1.2b; ComplexComparisonPartII §C-1.1; Orbifolds §§4.3 and 4.9 (and its statement that O4-N is §4.3); EnhancedDerivedSheaves §E2.6; and DonaldsonThomasTheoryDictionary §4.5 with its supplier entry at this head.
- Pull request text: title and description read against the head and the folder's change (31 insertions, 1 deletion against the base; headings `5.4` and `From TauCetiRoadmap.CharacteristicClasses` added; no Lean declaration changed): each sentence about this folder holds; no change left unstated.
- Other changes of the pull request outside the four named folders: none.
- Dependency check: `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings (lines 121 and 141) and nothing else; the file is not in the diff. The worker's automatic checks all passed.
- Record: 7 layers at the merge base and at the head; no heading removed or retitled.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage.

Overlap check: read KanQuillen and StableHomotopyKTheory (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights and EtaleCohomologyFoundations (`main`) in the previous review, of `ff443dc`, whose result stands: nothing shared. This round's diff adds no object, so the scopes were not read again; the overlap list is unchanged, and the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 5 passages (two Checks, three list entries) compared with 4 texts (CharacteristicClasses C1.2b, ComplexComparisonPartII §C-1.1, Orbifolds §§4.3 and 4.9, DonaldsonThomasTheoryDictionary §4.5), none shared; largest shares of the README's locators SS and SGA1, unchanged by the diff; contents not compared, no layer added, removed or reordered.

Research link: Layers 3–4 state the SGA 1 XIII product formula and the relative-mapping theorems of Schmidt–Stix (2016) on Isaksen's rigid pro-space; Layers 5–6 give the Betti descent and p-profinite comparison used by Feng–Galatius–Venkatesh (2022, Appendix A). §5.4 is the Čech case of Dugger–Isaksen (2004). Rests on the README's summary, SS, and the Dugger–Isaksen text read.

Scope: mainstream mathematics — headline sources Schmidt–Stix, Annals of Mathematics 184 (2016) (first page of the text) and Feng–Galatius–Venkatesh, Inventiones Mathematicae 230 (2022) (Crossref); the added §5.4 is the Čech case of Dugger–Isaksen, Mathematische Zeitschrift 246 (2004), Corollary 1.3 (Crossref, arXiv text). No cited author matches the pull request's author.

## Not verifiable

- FGV (§§5.1–5.3b, 6.1, 6.2, 6.9) is settled as uncertified and cited by locator only; the changed passages take nothing from it.

Automatic checks set aside as false positives: when the checks are run with this folder as the roadmap, the three files of the DonaldsonThomasTheoryDictionary folder are reported as changes outside the folder; that folder is the pull request's own new roadmap, of which this folder is a supplier addition.

## Source issues

- none

## For the human reviewers

- none
