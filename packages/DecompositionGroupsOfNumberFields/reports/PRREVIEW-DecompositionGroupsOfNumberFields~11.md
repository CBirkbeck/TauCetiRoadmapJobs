# Review of DecompositionGroupsOfNumberFields (pull request #6839 at ae39318)
**Verdict:** accepted

**Summary.** Accepted: the seven changed lines are correct. The Check of §4.2 now gives the pages of NSW as 422–423 and cites the official errata, whose entry for those pages reads as the README says; the new reference entry names that entry exactly. No finding. One small correction (the uniqueness clause of the Lean form of Neukirch's theorem) and one format note are carried from the previous review; neither blocks. The questions for the humans are those of the previous review.

## C01 — In `existsUnique_le_stabilizer` the uniqueness is only among primes over `p` in whose decomposition group `H` has finite index; §3.2 states it among all primes `P` with `H ≤ G_P`

Unchanged at this head. The statement is `∃! P, H ≤ stabilizer P ∧ P over p ∧ finite index`, so its uniqueness half says only that a prime `Q` satisfying all three conjuncts equals `P`. §3.2 says "there is a unique `P ∈ Primes Ω` with `H ≤ G_P(Ω/k)`", and §§3.3 and 4.1 use that form. Nothing false is stated, and the stronger form follows from `stabilizer_inf_stabilizer_eq_bot`, but a reader matching the Lean to §3.2 does not get the sentence of §3.2.

A form that says it (elaborated on a copy of the file at an earlier head; the declaration has not changed since): `∃ P, (H ≤ stabilizer P ∧ P over p ∧ finite index) ∧ ∀ Q, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) Q.1 → Q = P`.

## N01 — The sentence of the Check of §4.2 on NSW uses `ψ`, `W` and `V` without saying what they are

In "its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`" (lines 599–600) the three letters are the notation of Ishii's note (`V` the wild inertia subgroup of `G_{ℚ_p}`, `W` the free pro-`p` operator group of rank two of NSW 7.5.14 mapping onto it, `ψ` the automorphism built from a central unit `ε ≠ 1`). A clause naming `V` and `W` would let the sentence be read without the note. The errata now cited state the same defect in NSW's own letters (the homomorphism `ψ` of the free group, p. 422, does not induce the automorphisms claimed below it), which would also do.

## Questions for the author

- Saïdi–Tamagawa, Lemma 1.8, was read in arXiv v2. Is the lemma numbered 1.8 in the journal version as well? (The journal text is not readable here.)

## Previous findings

The previous review, of `54e744d`, had no finding. Its two other remarks:

- C01 — not repaired: `∃! P …, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 ∧ P.1.val.under ℚ = Rat.AbsoluteValue.padic p ∧ (H.subgroupOf …).FiniteIndex`, as before; written again as C01 above.
- N01 — not repaired: "its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`; the official errata record this [NSW errata]"; the letters are still unexplained; written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 second Check, sentence on NSW and the errata | the errata file at the URL given (3 pages; lists for Online Edition 2.3 and for the Corrected Second Printing 2013) | both lists carry an entry "p. 422–423 (noticed by S. Ishii)": the construction of a nontrivial outer automorphism of `G_{ℚ_p}` contains a mistake; `ψ` of p. 422, line −10, does not induce the claimed automorphisms (NSWErrata lines 20–22, 92–94) | the README's pages, the entry's label and "the official errata record this" agree with the file; the kernel formulation is Ishii's (Theorem 1.3, read in the previous review) | N01 |
| References, [NSW errata] | title, maintainer, URL, entry label | file headed "Errata for: Cohomology of Number Fields"; corrections go to A. Schmidt's address; URL fetched; label verbatim in both lists | entry correct | none |
| Lean `existsUnique_le_stabilizer` | uniqueness clause unfolded | unique among `Q` with all three conjuncts; §3.2: among all `Q` with `H ≤ G_Q` | weaker than README, not false | C01 |

The diff changes no statement. The rows for the untouched statements stand as in the previous review, of `54e744d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, on main | yes | unchanged by the diff |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, on main | yes | unchanged by the diff |
| 4.2 | LocalGaloisGroups Layer 0 | yes, on main under `Completed/` | yes | unchanged by the diff |
| 4.2 | LocalFieldsRamification | yes, on main under `Completed/` | yes | unchanged by the diff |

- Folder diff since `54e744d`: 7 lines, README only: one Check sentence of §4.2 (page range, errata clause) and one new reference entry. No section, layer, target or Lean declaration added or removed. Outside the folder, the same two changes in `TauCetiRoadmap/NeukirchUchida/README.md`, the pull request's own; nothing outside its two roadmap folders.
- Source locators checked against the text: 1 (the errata entry for pp. 422–423, in both of its lists).
- Library declarations: none touched by the diff.
- Cross-roadmap citations resolved: the 4 rows above (the *Needs:* line of §4.2 is unchanged).
- Dependency check: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems); the file is unchanged, so the elaborated signatures are those of the previous review.
- The pull request's title and description read against this head: nothing contradicted; the change adds no section, target or supplier and lies in the folder the description names as the stacked supplier's.
- The branch merges with main without conflict; no README line exceeds 100 characters.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, AnabelianGeometryAndNonabelianChabauty, NeukirchUchida; the trivial centre of `G_k` for a number field is shared with AnabelianGeometryAndNonabelianChabauty §3.9, owner that roadmap, as §1.3 and the scope section say; nothing else shared. The other open pull request that changes this folder is the one this branch is stacked on; the heads merge cleanly.

Source independence: changed passages only: 2 passages compared with 1 source (the Check sentence of §4.2 and the reference entry with the NSW errata), none shared beyond the entry's label, quoted as a locator; largest share NSW, as in the previous review; its text and contents not readable. No layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), used by NeukirchUchida in this pull request and, per the README, by the m-step solvable forms of Saïdi–Tamagawa 2022; rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4 (Res. Number Theory 8): behind a paywall, no legal copy found; the existence of outer automorphisms for `p` odd and `κ/ℚ_p` quadratic, in the Check of §4.2, was not checked against it.
- NSW (all locators, VII §5 and its pages 422–423 among them): no legal copy could be read; the page range was checked against the errata's entry and Ishii's citation of it, not against the book.
- Saïdi–Tamagawa 2022, journal version; Jarden–Ritter 1979; Uchida 1977; the repository `adamtopaz/NeukirchUchida`: as in the previous reviews, not read.

## Source issues

- **Error** in NSW at VII §5, pp. 422–423: the source says a certain homomorphism of a free operator group induces automorphisms giving a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that it induces no such automorphisms, so the construction fails; affects a stated result; corrected in print at the authors' errata, entry "p. 422–423 (noticed by S. Ishii)".

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- `Suggested.lean` of NeukirchUchida, in the same pull request, imports this folder's `Suggested` module for `IsSolvablyClosed`; whether a roadmap's Lean file may be imported by another is a project decision.
- The Check of §4.2 reports that a construction in NSW VII §5, pp. 422–423, does not work, citing [Ishii 2026], a two-page unrefereed note on its author's page, and now the book's errata on A. Schmidt's page (read; the entry confirms it). No target rests on it.
