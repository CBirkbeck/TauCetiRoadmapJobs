# Review of NeukirchUchida (pull request #6839 at ae39318)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of 7 changed lines: the Check of §3.3 now gives the page range `pp. 422–423` for the faulty construction in NSW VII §5 and cites the official errata, with a new reference entry. The errata were read at the address given and say what the Check says, at those pages, in both of their lists (online edition and printed second edition). One small correction (Uchida 1979 can be cited directly) and one format note are carried over; neither blocks. The questions left for a human are unchanged except that the errata now back the claim about NSW VII §5.

## C01 — Uchida 1979 is cited through Uchida 1981 and without pages, and §§1.2 and 2.1 do not cite it although it contains their construction and count

Carried from the previous review; the text is unchanged. A reader sent to "Uchida 1979, Theorem, as stated in Uchida 1981, p. 595" (Summary, line 10, and §3.1) takes a detour: the 1979 paper is openly readable at the journal's archive, and its Theorem (Tôhoku Math. J. 31 (1979), p. 359) is the statement of §3.1. The References entry gives no pages; they are 359–362. The same paper, pp. 360–361, has the construction and the coefficient comparison of §§1.2 and 2.1 with `p ≡ 1 mod #H` and no further size condition, which is what the opening of Layer 1 says.

It would be enough to cite "Uchida 1979, Theorem, p. 359" directly in the Summary and §3.1, add "359–362" to the reference, and add "Uchida 1979, pp. 360–361" to the locators of §1.2 and §2.1. The description's line for Layer 3 ("Uchida 1979, as stated in Uchida 1981") would follow.

## N01 — `Suggested.lean` imports another roadmap's module

Carried: the header imports `TauCetiRoadmap.DecompositionGroupsOfNumberFields.Suggested` for `IsSolvablyClosed`, where imports are meant to be Mathlib and `TauCeti.*` modules only. The file elaborates as it stands and the description says so openly. The alternative is a second copy of the definition, with its real body, here.

## Questions for the author

- Carried: the Check of §3.3 rests on Hoshi–Nishio 2022, Lemma 2.4. Is the lemma stated for every quadratic `k/ℚ_p` (ramified and unramified), and does it give "no nonzero power of `α`", or only that `α` itself is not field-theoretic? The article is behind the publisher's paywall, so I could not compare.

## Previous findings

The previous report had no finding; its remarks are accounted for here.

- C01 — not repaired: Summary and §3.1 still read "Uchida 1979, Theorem, as stated in Uchida 1981, p. 595"; the reference has no pages; §§1.2 and 2.1 do not cite it (C01 above).
- N01 — not repaired: the import of the other roadmap's module stands (N01 above).
- Question on Hoshi–Nishio 2022, Lemma 2.4 — open: that sentence of the Check of §3.3 is unchanged.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.3 Check, last sentence: the construction in NSW VII §5, pp. 422–423, is mistaken, "as the official errata record" | the errata at the cited address, both lists | entry "p. 422–423 (noticed by S. Ishii)" present in the online-edition list (NSWerrata line 20) and the printed-edition list (line 92); it names `ψ : F → F` of p. 422 | the page range, the attribution and the claim agree with the errata | none |
| 3.3 Check: `Out(G_{ℚ(i)}) ≅ ℤ/2` against the outer form `Aut(k) ≅ Out(G_k)` | `k = ℚ(i)` | `Aut(ℚ(i)) = {1, conjugation}`, order 2; outer form gives `Out` of order 2 | consistent | none |
| 3.3 absolute form through the supplier's §0.1 | `Ω = K'` separably closed | every separable polynomial splits, so every one with solvable group does; §0.1 states the solvable closure in a separably closed field is solvably closed | consistent | none |

Statements the change does not touch stand as in the previous review, of `9e4db37`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | DecompositionGroupsOfNumberFields §0.1 | yes, this pull request | yes | §0.1 unchanged since `9e4db37`; a separably closed field is solvably closed |

- Source locators checked against the text: 1 (the errata entry for pp. 422–423, read in both lists).
- Library declarations opened: none new (no Lean statement changed).
- Cross-roadmap citations resolved: 1 row above; the supplier's change since `9e4db37` is the matching errata citation in its §4.2 Check and a docstring line break, neither in a section this roadmap cites.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/NeukirchUchida/Suggested.lean`: succeeded, `sorry` the only warning. `lake build TauCetiRoadmap.NeukirchUchida.Suggested`: build completed successfully.
- Files outside the folder: against the base the pull request changes only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`, its own supplier.
- Pull request text against this head: the change adds a source to one Check and no section, target, declaration or supplier; no sentence of the title or description is contradicted. Nothing to correct.

Overlap check: read DecompositionGroupsOfNumberFields, FiniteGroupInvariants, PolynomialGaloisGroupsPartIII, FilteredLocalGaloisGroups; nothing shared (as in the previous review; no object was added).

Source independence: changed passages only: 1 passage compared with 1 source (the NSW errata), 3 consecutive words shared ("contains a mistake"), none copied; largest share NSW, 11 of about 46 locators; NSW's text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976, 1979). Layer 2 is the step that Saïdi–Tamagawa 2022 and Corato–Saïdi 2023 use for the m-step solvable forms; rests on the README and on the texts read.

Scope: mainstream mathematics — Uchida, Tôhoku Math. J. 31 (1979) and J. Math. Soc. Japan 28 (1976), Neukirch, Astérisque 41–42 (1977) and Invent. Math. 6 (1969), read on the papers; Saïdi–Tamagawa, J. reine angew. Math. 789 (2022), by Crossref; NSW (Springer) not read; the diff adds repairs and sources, no target.

## Not verifiable

- Uchida 1981, p. 595; Hoshi–Nishio 2022, Lemma 2.4; NSW (7.5.14), VII §5 pp. 422–423 and XII §2: no legal copy of these texts was read; the pages of VII §5 are confirmed only through the errata.
- That the closing remark of NSW XII §2 rests on the construction of VII §5: the errata do not mention XII §2, and NSW was not read.
- The description's statement that the author of `adamtopaz/NeukirchUchida` agreed to its use: not something a review can check.

Automatic checks set aside as false positives: none. The import of another roadmap's module that the import check reports is real and is N01.

## Source issues

- **Error** in NSW at Ch. VII §5, pp. 422–423: the source says a homomorphism `ψ` of a free profinite group (p. 422) induces automorphisms yielding a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that `ψ` does not induce them, so the construction fails; affects a stated result; corrected in print at NSW errata, entry "p. 422–423 (noticed by S. Ishii)".

## For the human reviewers

- Provenance (README, last section before References): it says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) agreed to its use and that no code is taken; the absolute form in `Suggested.lean` is said to be the lean-eval statement `neukirch_uchida`. Neither repository was read.
- Corato–Saïdi, which carries Layer 2's relative form, is arXiv:2307.07834v1; Crossref lists no journal version. Uchida 1979 and Saïdi–Tamagawa 2022 (both refereed) use the same step.
- Not tested: NSW has the largest share of the locators (11 of about 46) and could not be read, so wording and arrangement were not compared with it.
- The Check of §3.3 says a construction in NSW VII §5 "contains a mistake". The errata kept by A. Schmidt, read at this head, say so at pp. 422–423; Ishii's note (author's web page, not refereed) was not read. The sentence carries no target.
