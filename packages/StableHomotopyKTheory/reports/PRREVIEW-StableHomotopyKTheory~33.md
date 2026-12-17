# Review of StableHomotopyKTheory (pull request #6704 at ffac6c4)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`ecc8e16`), so this round read the pull request's title and description against the folder's change and against this head. Accepted: no finding, no small correction and no format note. Every sentence of the title and description that concerns this roadmap agrees with the head; the integers of §4.24a were recomputed and agree with the text. The earlier ownership finding stays deferred to a change outside this folder. For the human reviewers: the merge order against BernoulliBoundsForClassGroupEigenspaces 9.8 (a), and Arlettaz's survey, which still could not be read.

## Previous findings

- R01 — not repaired: deferred (D01)
- N01 — repaired: the References still end with "H. Cartan, Détermination des algèbres H_*(Π,n;ℤ) … Séminaire Henri Cartan 7, no. 1 (1954–1955), exposé 11, pp. 1–24, §6, Théorème 2" (README line 2925).

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §4.24a, Lₖ (the section the description's bullet and paragraph cite) | k = 2,…,12, all primes p ≤ k+2, by enumeration of the sequences (aᵢ) | 2, 2, 6, 6, 2, 2, 30, 30, 2, 2, 42 | L₂…L₈ = 2, 2, 6, 6, 2, 2, 30, as the README states |
| §4.24a, Rⱼ and the prime criterion | j = 2,…,12 | 2, 4, 24, 144, 288, 576, 17280, 518400, 1036800, 2073600, 87091200; primes dividing Rⱼ are exactly those ≤ j/2+1 | R₂…R₈ as stated; criterion holds |
| Title: "19 sections in twelve roadmaps" | headings and labels the pull request adds against `main` | 5 + 3 + 2 + 9 single sections = 19, in 12 roadmaps; 18 new headings and the label V9.IntegrableDiscreteSeries | agrees |
| Description: bullet "StableHomotopyKTheory §4.24a … (Arlettaz)" | the folder's change against `main` | 27 changed lines, README only; one heading added, `### 4.24a The kernel of the Hurewicz map of K-theory has bounded exponent`; none removed; no Lean declaration changed | agrees |
| Description: "the References also list the exposé of the Séminaire Henri Cartan … that step (i) of §4.24a cites" | the folder at this head against #3027's head | they differ by one line, the Cartan entry of the References; step (i) cites exposé 11, Théorème 2 | agrees |
| Description: "except in thirteen roadmaps" | the 15 folders of the pull request, each against #3027's text merged with `main` | 13 folders differ, each with its "In …" sentence; ArithmeticGaloisDuality and KatoEulerSystems are identical to the merge | agrees |
| Description: paragraph on BernoulliBoundsForClassGroupEigenspaces 9.8 (a) | that README on `main`, at this head and at #3027's head | on `main` 9.8 (a) states "a positive integer `R_m`, depending only on `m`" and the ownership paragraph claims the torsion bounds for K-groups; 0 mentions of §4.24a on `main` and at this head; #3027 cites §4.24a in 9.8 (a), its route and its needs | agrees; D01 unchanged |
| Description: "It cites nothing outside main and itself" (this folder) | the five cross-roadmap sections of §4.24a | all five resolve on `main` (table below); no supplier roadmap is new: each was already cited by the README on `main` | agrees |
| Description: sources "range from 1954 to 2016" (this folder) | sources of §4.24a | Cartan 1954–1955, Arlettaz 1991 and 2000 | within the range; 1954 is the lower end |

The rows of the previous review for the statements of §4.24a stand as in that review, of `ecc8e16`: the folder's text is unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.24a | GeneralizedCohomology G2.8 | yes, `### 2.8 … (G2.8)` on `main` | yes | unchanged section; resolved again on today's `main` |
| §4.24a | AlgebraicTopology 8.3 | yes, `### 8.3 Absolute Hurewicz` | yes | as above |
| §4.24a | DGFloer Layer 1 items 2 and 4 | yes, `### 1.2` and `### 1.4` | yes | as above |
| §4.24a | AlgebraicKTheory 5.1 | yes, `### 5.1 Steinberg groups and the universal central extension` | yes | as above |

- Change since the previous review: 0 lines in the folder; the eleven commits since `ecc8e16` touch other folders of the pull request only.
- Source locators checked against the text this round: none new (no passage changed). The DOI of Arlettaz's survey resolves to the page of Publicacions Matemàtiques, which confirms the venue; the text itself was not read.
- Cross-roadmap citations resolved on `main`: the five of §4.24a.
- Record: against the merge base no layer or item is removed, renumbered or retitled; the only new id is 4.24a.
- Automatic checks: all passed for this folder. Dependency check output: `depcheck: 40 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StableHomotopyKTheory/Suggested.lean` gives 11 `sorry` warnings and nothing else; the pull request does not change the file.
- Pull request text: title and description read in full against this head; nothing they say of this roadmap is contradicted, and the change (a revision adding one section, no section removed or renumbered, no Lean declaration changed, no supplier roadmap added) is stated.
- Overlaps: #3027 conflicts with this head in this README, and the description states that no order is fixed between the two; #2772 and #5417 merge cleanly.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory and AlgebraicTopology, and BernoulliBoundsForClassGroupEigenspaces for the object of §4.24a. The Γ-space group completion is owned by GeneralizedCohomology G2.8 and the Hurewicz map by AlgebraicTopology 8.3; both are cited. GeneralAlgebraicKTheory states no Hurewicz bound. The Hurewicz-kernel bound is shared with BernoulliBoundsForClassGroupEigenspaces 9.8 (a) on `main` (D01, deferred).

Source independence: changed passages only; no passage changed since `ecc8e16`, so none was compared this round (the previous review compared 5 passages with WeibelKbookIV and CartanSHC7Exp11, none shared). Arlettaz 2000 could not be read. The largest share of the README's locators is W IV; contents not compared, since the diff adds, removes or reorders no layer.

Research link: §4.24a is Arlettaz's bound (1991; survey 2000) on the kernel of Kₘ(R) → Hₘ(GL(R);ℤ), which Soulé (1999) and Bayer-Fluckiger–Emery–Houriet (2014) use to bound torsion in K-groups of rings of integers, as an earlier review read in those texts; the README's own sources give Arlettaz.

Scope: mainstream mathematics — the one addition, §4.24a, is Arlettaz's theorem (J. Pure Appl. Algebra 71, 1991; Publ. Mat. 44, 2000, venue confirmed through its DOI), with Cartan's Séminaire exposé 11 (1954–1955, read on Numdam); no cited author is the pull request's author.

## Not verifiable

- D. Arlettaz, *Algebraic K-theory of rings from a topological viewpoint*, Publ. Mat. 44 (2000), the items of §7 that §4.24a cites, pp. 52–55: the DOI leads only to the journal's own page, which the sources service places in no licence class. Not read.
- D. Arlettaz, *The Hurewicz homomorphism in algebraic K-theory*, J. Pure Appl. Algebra 71 (1991): paywalled, not read.
- The seeded sample (1.1, 1.10, 1.13, 1.19, 1.27, 2.8, 2.25, 3.2, 4.1, 4.14, 4.30, 5.4, 5.17, 6.2, 7.31) lies in text the pull request does not touch; in an incremental re-review of an unchanged folder its locators were not checked.
- The description's sentence on `check_sections.py` and the reader's graph was not rerun; the dependency check and the elaboration were.

Automatic checks set aside as false positives: the elaborated-signature scan reports a section binder lost from four declarations of the unchanged `Suggested.lean`; an earlier review found the instances present in the elaborated types under renamed universe variables, and the file has not changed since. The check for changes outside the folder lists the other roadmap folders of this pull request, which are the pull request's own.

## Source issues

- none

## For the human reviewers

- Merge order: BernoulliBoundsForClassGroupEigenspaces 9.8 (a) on `main` states the Hurewicz-kernel bound that §4.24a now owns; only #3027 makes it cite §4.24a (D01). The description says so.
- Not tested: Arlettaz, Publ. Mat. 44 (2000), the source of §4.24a's statements and route, could not be read (the journal's host is in no licence class of the sources service). Its wording and item numbers were not compared.
