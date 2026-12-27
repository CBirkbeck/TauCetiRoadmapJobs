# Review of EtaleHomotopyTypes (pull request #6898 at 3b35981)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed in the folder since `5bc8f57`. All of them come from the merge of `main`: the generated `STATUS.md` and `PROGRESS.md`, and the line `core = true` in `metadata.toml`, which is right for this roadmap. `README.md` and `Suggested.lean` are unchanged, the suppliers of §5.4 were resolved again on the new `main`, and the file still elaborates. No finding; two small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: 22 supplier gaps inherited from `main` remain declared, and `main` now states at least two of them

The README still declares 22 `gap:` tokens, all present on `main` and unchanged by this pull request: `pro-level-representations`, `kan-quillen-properness`, `simplicial-postnikov`, `simplicial-moore-postnikov`, `simplicial-local-whitehead`, `simplicial-covering-classification`, `local-coefficient-representability`, `surjective-nerve-fibration`, `reedy-homotopy-limits`, `nonabelian-lim1`, `bk-homotopy-limit-spectral-sequence`, `bk-tower-convergence`, `multisimplicial-diagonal`, `topological-hypercover-realization`, `connected-etale-components`, `elementary-fibration-carrier`, `nonabelian-proper-base-change`, `proper-surjective-torsor-descent`, `nonabelian-local-acyclicity`, `constructible-set-subsheaves`, `constructible-set-continuity`, `relative-homotopical-purity`.

Since the previous review `main` has gained sections that state some of them: GeneralizedCohomology §2.12 (G2.12) proves that the Kan–Quillen model of §G2.1 is left and right proper, which is the whole of `kan-quillen-properness` (§§0.2, 0.3, 6.x and the contract at line 1042), and AlgebraicTopology §8.20 constructs the Postnikov sections P_nK asked for by `simplicial-postnikov`. In a separate pull request, each gap whose statement a supplier now has becomes a citation of that section and its "must provide" line goes; each of the others is stated in its supplier as a new section at the end of the layer whose subject it is, or here if it is special to this roadmap. §5.4's statement and route depend on none of them.

## C02 — The description says the new SchemeAndStackFoundations §1.33 stands at the end of Layer 1, and at this head it does not

The description says of the two pull requests that add a §1.33: "Both are appended after §1.32 at the end of Layer 1", and of the supplier additions "new sections at the end of a layer". Since the merge of `main`, `TauCetiRoadmap/SchemeAndStackFoundations/README.md` has `### 1.33 Good moduli spaces` at line 4596 followed by `### 1.34 Galois gerbs with smooth kernel in positive characteristic` at line 4650, which `main` now carries. The description would be right as "§1.33 follows §1.32 and is followed by the §1.34 that `main` has gained since". Whether the section itself has to move is a matter for the review of that folder, not of this one; every sentence of the description about EtaleHomotopyTypes holds at this head.

## N01 — The fourth Check of §5.4 uses the topological hypercover realization of §5.3b, which the *Needs:* line of §5.4 does not list

The Check (line 804) derives the conclusion for the doubled line from "the topological hypercover realization used in §5.3b", that is EnhancedDerivedSheaves §E2.6, an inherited gap; the *Needs:* line (line 807) names neither. The line could add "§5.3b's topological hypercover realization (EnhancedDerivedSheaves §E2.6), used by the fourth Check only".

## N02 — The route of §5.4 uses Mathlib's paracompactness and partitions of unity without naming them

The scheme route (line 795) passes from "locally compact and second countable", with Hausdorff, to paracompact and to a subordinate locally finite partition of unity. Its *Needs:* line could name `paracompact_of_locallyCompact_sigmaCompact` (`Mathlib/Topology/Compactness/Paracompact.lean`) and `PartitionOfUnity.exists_isSubordinate` (`Mathlib/Topology/PartitionOfUnity.lean`).

## N03 — Untouched text: source locators written as lines of a text extraction, and line numbers after library file names

Locators such as "SS line 1573" (§2.2, line 258) stand beside the source's own number in 82 lines of the README, and the entries under "From Mathlib" and "From Tau Ceti" give line numbers of library files. A reader holding the published text cannot resolve the first kind, and the second drifts with the next library commit. In a separate pull request the line references could be dropped; the theorem numbers, pages and declaration names beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `5bc8f57`) had no finding (no R item). Its small corrections and format notes:

- C01 (inherited gaps) — not repaired, untouched text: written again as C01, with the two sections `main` has gained.
- C02 (§2.2 derived limits under an initial functor) — not repaired: deferred (D01).
- N01 (§5.3b in the Needs of §5.4) — not repaired: the *Needs:* line of §5.4 (line 807) still names neither §5.3b nor EnhancedDerivedSheaves §E2.6. Written again as N01.
- N02 (Mathlib names in §5.4) — not repaired: written again as N02.
- N03 (extraction line locators) — not repaired, untouched text: written again as N03.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 Check, the shift tower (the status text reports it formalised) | levels N(ℕ), transition n ↦ n+1 | N(ℕ) has initial object 0, so contractible; compatible (n_i) needs n_i = n_{i+1}+1, so n_0 = n_i + i ≥ i for all i: none | true; agrees with the status text | none |
| §5.4 against its suppliers on the new `main` | X = point in C1.2b; V the doubled line | |Sing pt| = pt, counit an equivalence; doubled line not separated, outside the hypothesis, as Check 4 says | citations still hold | none |
| `metadata.toml`, `core = true` | what the roadmap builds | pro-spaces, étale homotopy types of schemes, π₁ product formula: algebraic geometry and topology, topic `math.AG` | core; key right | none |
| Headline `geometric_product_formula` (§3.8a) | elaborated signature | K algebraically closed of characteristic 0, p quasi-compact quasi-separated, X, Y connected; conclusion connected product and π₁ ≅ product through both projections: as before | unchanged | none |

The rows of the previous review, of `5bc8f57`, for the untouched statements stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | Orbifolds §4.3 | yes, `### 4.3 The fat classifying model (O4-N)` on `main` | yes, as a method | Orbifolds README unchanged since the previous review |
| §5.4 | Orbifolds §4.9 | yes, `### 4.9 Thin and diagonal models and the fat–thin comparison (O4-T)` | yes | none |
| §5.4 | CharacteristicClasses C1.2b | yes, `### 1.2b … (C1.2b)` | yes: |Sing X|→X as the counit of `sSetTopAdj` | none |
| §5.4 | ComplexComparisonPartII §C-1.1 | yes, `### C-1.1 Analytic local models and scheme analytification` | yes | none |
| §5.4 | GeneralizedCohomology §G2.1 | yes, `### 2.1 … (G2.1)`; its README changed on `main`, §G2.1 kept | yes: Kan–Quillen weak equivalences | §2.12 is new there (C01) |

- Change since `5bc8f57`: `PROGRESS.md` (+9), `STATUS.md` (16 lines replaced), `metadata.toml` (+1); the three files are identical to those of `main` (`308e3da`). `README.md` and `Suggested.lean` have no change; the pull request's own change to the folder is still 31 insertions and 1 deletion in the README, against merge base `1852cce`.
- Record: 7 layers at the merge base and at the head; no heading removed or retitled; headings added: `5.4` and `From TauCetiRoadmap.CharacteristicClasses`.
- Fingerprint changes: five units of this folder (Layer 5, §§5.1, 5.2, 5.3a, 5.3b), all recorded `editorial`; the only change that reaches them is the sentence added to the Layer 5 Dependencies paragraph for §5.4; no hypothesis, conclusion or supplier of those sections changes. The kind is right.
- Roadmap sections opened on `main` (`308e3da`): the five of the table, GeneralizedCohomology §2.12, AlgebraicTopology §8.20, SchemeAndStackFoundations §§1.32–1.34 (head and `main`); the consumer's citations of §§5.2 and 5.4 in DonaldsonThomasTheoryDictionary §4.5 at this head.
- Dependency check: `depcheck: 180 roadmaps, 1080 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleHomotopyTypes/Suggested.lean` gives two `declaration uses sorry` warnings (lines 121 and 141) and nothing else.
- Changes of the pull request outside its four folders and its fingerprint record: none. Seeded sample: none of the fifteen sampled targets lies in a changed passage. Pull request text: read against the head (C02).

Overlap check: read KanQuillen and StableHomotopyKTheory (open), StableHomotopyKTheory, EllAdicHomotopyTypesAndWeights and EtaleCohomologyFoundations (`main`) in the review of `ff443dc`, whose result stands: nothing shared. This round's diff adds no object, the lists of closest roadmaps are unchanged, and the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed, so 0 passages compared (the changed lines are two generated files and one metadata key, identical to `main`); largest shares of the README's locators SS and SGA1, unchanged; contents not compared, no layer added, removed or reordered.

Research link: Layers 3–4 state the SGA 1 XIII product formula and the relative-mapping theorems of Schmidt–Stix (2016) on Isaksen's rigid pro-space; Layers 5–6 give the Betti descent and p-profinite comparison used by Feng–Galatius–Venkatesh (2022, Appendix A). §5.4 is the Čech case of Dugger–Isaksen (2004). Rests on the README's summary, SS, and the Dugger–Isaksen text read.

Scope: mainstream mathematics — headline sources Schmidt–Stix, Annals of Mathematics 184 (2016) (first page of the text) and Feng–Galatius–Venkatesh, Inventiones Mathematicae 230 (2022) (Crossref); the added §5.4 is the Čech case of Dugger–Isaksen, Mathematische Zeitschrift 246 (2004), Corollary 1.3 (Crossref, arXiv text). No cited author matches the pull request's author.

## Not verifiable

- FGV (§§5.1–5.3b, 6.1, 6.2, 6.9) is settled as uncertified and cited by locator only; the changed lines take nothing from it.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside this folder reports the SchemeAndStackFoundations folder, because its new §1.33 no longer stands at the end of Layer 1 (C02). That folder is the pull request's own and has a review of its own, where the placement is judged; it is no change outside the folder for this review.

## Source issues

- none

## For the human reviewers

- none
