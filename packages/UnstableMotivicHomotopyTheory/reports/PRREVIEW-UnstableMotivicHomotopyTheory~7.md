# Review of UnstableMotivicHomotopyTheory (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `ef89d56`, which left no finding, and nothing at this head makes its text wrong. The pull request's title and description were read against the head: one sentence of the description is out of date, because the two ModelCategoryTheory Parts this roadmap cites are now on main and no longer wait on another pull request. That is the one small correction; there are no format notes, the missing `core = true` stays deferred, and nothing is left for a human to decide.

## C01 — The description says the two ModelCategoryTheory Parts are still to be added by another open pull request; they are on main

A reader of the description would hold this pull request back for a supplier that has already landed. The paragraph on this roadmap says of Part BousfieldLocalization and Part KanQuillen: "both Parts are added by another open pull request, which therefore merges first". Main now has `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/README.md` and `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/README.md`, and the eight sections this roadmap cites are there under the cited ids with the statements it uses (table below).

The sentence that would be right: "both Parts are on main". The branch's merge base predates them, so the branch's own tree does not contain the two Parts; merging main into the branch would bring them in and let the cited ids be read from the branch itself.

## Deferred findings

- D01 — stands

## Previous findings

- C02 — not repaired: deferred (D01)

The review of `ef89d56` raised no finding, small correction or format note of its own; R01, C01 and N01 of the review before it were repaired at `ef89d56`, and the folder has not changed since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.5 target 1 (existence of `L_Σ M`) against BousfieldLocalization §2.1.1 on main | hypotheses on each side; `Σ = ∅` | here: `M` left proper, combinatorial, simplicial, `Σ` a set replaced by cofibrations via §1.1.1; there: left proper combinatorial simplicial, small set of cofibrations. `Σ = ∅`: local = fibrant, `L_Σ M = M` | agree | none |
| §0.5 target 2 (universal property) against BousfieldLocalization §2.2.1 on main | target category `N` | here: any model category with small colimits; there: "any model category `B` with small colimits"; criterion on both sides: left derived functor inverts the set | agree | none |
| §0.5 target 3 (horns) against BousfieldLocalization §1.1.3 on main | `Σ = ∅`; fibrancy | there: fibrant `Z` local iff RLP against pushout-products with `∂Δ[n] ⊆ Δ[n]`; here: RLP against `J ∪ Λ(Σ)`, `J` supplying fibrancy. `Σ = ∅`: `Λ = ∅`, RLP against `J` = fibrant | agree | none |
| §0.2 target 4 and §0.4 target 1 against KanQuillen §1.4.3 on main | statement on each side | there: levelwise weak equivalence of bisimplicial sets gives a weak equivalence of diagonals; here: the same lemma, quoted in the contract in the same form | agree | none |
| Description, paragraph on this roadmap | each clause against the head | localization sections §§1.1.1–1.1.3, 2.1.1, 2.1.3, 2.2.1, 2.2.3 and KanQuillen §1.4.3: as the *Needs:* lines of §§0.2, 0.4, 0.5 have them; ∞-categorical spaces left to MotivicHomotopyAndCobordismDictionary: scope bullet; "added by another open pull request": false, both on main | one clause out of date | C01 |
| Description, paragraph on NormResidueIsomorphism, clause on this roadmap | its *Needs:* line at this head | description: §§0.2, 0.3, 1.1, 5.1, 5.2; README of NormResidueIsomorphism §5.1: "UnstableMotivicHomotopyTheory §§0.2, 0.3, 1.1, 5.1, 5.2" | agree | none |
| Description, paragraph on SchemeKTheoryOperations, "takes nothing from UnstableMotivicHomotopyTheory" | occurrences of the name | 0 in the README of SchemeKTheoryOperations; 1 occurrence of SchemeKTheoryOperations here, in the scope bullet | agree | none |

The rows for the other statements stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | KanQuillen §1.4.3 | yes, on main | yes: the diagonal lemma for bisimplicial sets | unchanged citation; now on main, not at an open head |
| §0.4 | KanQuillen §1.4.3 | yes, on main | yes | as above |
| §0.5 | BousfieldLocalization §§1.1.1, 1.1.2, 1.1.3, 2.1.1, 2.1.3, 2.2.1, 2.2.3 | yes, on main, each under its id | yes: local objects and equivalences; the criterion for cofibrations; the lifting criterion; the localized structure; the identity left Quillen; the universal property; the homotopy category | unchanged citation; now on main |

- Incremental re-review of 0 changed lines since `ef89d56`: `README.md`, `Suggested.lean` and `metadata.toml` are identical; no section, target or source is added. The seeded sample falls in no changed passage.
- Cross-roadmap citations resolved this round: 9 (KanQuillen §1.4.3; seven sections of BousfieldLocalization; NormResidueIsomorphism's citation of this roadmap), all read in the files at this head or on main.
- Dependency check: `depcheck: 138 roadmaps, 678 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: nine UNRESOLVED lines, for KanQuillen §1.4.3 (README lines 196 and 344) and the seven sections of BousfieldLocalization (lines 434–435), each "no roadmap has that name"; set aside below.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 55, 68, 87) and nothing else; the file is unchanged, so the signature comparison and the one-tactic probes of the earlier reviews stand.
- Pull request text against this head: title and the three passages that speak of this roadmap read clause by clause (rows above); one clause out of date (C01). Changes outside the pull request's seventeen roadmap folders and its fingerprint record: none. No unit of this folder changes fingerprint.
- `metadata.toml` still has only `topic = "math.AG"` (D01).
- Filed text: none found.

Overlap check: read BousfieldLocalization and KanQuillen (main), MotivicHomotopyAndCobordismDictionary (open) and SchemeKTheoryOperations (this pull request); left Bousfield localization and the diagonal lemma: owned by BousfieldLocalization and KanQuillen, cited here; ∞-categorical `H(S)`: MotivicHomotopyAndCobordismDictionary; `H•(S)` over a regular base: SchemeKTheoryOperations §6.9 owns its construction there; nothing else shared.

Source independence: changed passages only: 0 passages compared, since the folder did not change; the arrangement is unchanged and was not compared again (previous result: largest share HW19 and MV99, 49 locators each of about 125; independent).

Research link: Layers 0–2 and 5 are the model-categorical foundations that Haesemeyer–Weibel (2019, Chapters 12–13) set up for the proof of the norm residue theorem; Layers 3–4 are Morel–Voevodsky's (1999) purity and classifying-space theorems, which Voevodsky (2003) uses to construct reduced power operations. Rests on the README Summary and on the sources read.

Scope: mainstream mathematics — headline targets in Morel–Voevodsky, Publ. Math. IHÉS 90 (1999); Haesemeyer–Weibel, Princeton University Press (2019); Voevodsky, Publ. Math. IHÉS 98 (2003) and J. K-Theory 5 (2010); venues verified by Crossref DOI records and the Numdam and arXiv texts at the previous head; no source author matches kim-em.

## Filed text

Filed text: none found.

## Not verifiable

- Blander, *Local projective model structures on simplicial presheaves* (K-Theory 24, 2001): paywalled, not read; §1.2 target 6 cites it without a theorem number (untouched text).
- Quillen, *Homotopical Algebra*, Chapter II §4 (Springer LNM 43), cited in §0.3 target 7: not read (untouched text).
- The numbering of the printed Haesemeyer–Weibel book: only the authors' version of 27 June 2018 was read at the earlier heads, whose numbers the README says it uses.

Automatic checks set aside as false positives: the section check — its nine lines say that no roadmap is named KanQuillen or BousfieldLocalization, but both are Parts of ModelCategoryTheory on main, with KanQuillen §1.4.3 and BousfieldLocalization §§1.1.1, 1.1.2, 1.1.3, 2.1.1, 2.1.3, 2.2.1 and 2.2.3 under those ids stating what §§0.2, 0.4 and 0.5 use; the check read the branch's merge base, which predates them, and the pull request that added them has merged, so it is no longer read as an open head.

## Source issues

- none

## For the human reviewers

- none
