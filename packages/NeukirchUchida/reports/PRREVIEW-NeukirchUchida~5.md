# Review of NeukirchUchida (pull request #6839 at 8062793)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of one changed line: `metadata.toml` now carries `core = true`, which is right for a number-theory roadmap whose headline is the Neukirch–Uchida theorem. No section, statement, source or Lean declaration of the folder changed. Two small corrections (Uchida 1979 can be cited directly; the description's sentence on what the supplier branch changes is out of date) and one format note, none blocking. The questions left for a human are unchanged.

## C01 — Uchida 1979 is cited through Uchida 1981 and without pages, and §§1.2 and 2.1 do not cite it although it contains their construction and count

Carried from the previous review; the text is unchanged. A reader sent to "Uchida 1979, Theorem, as stated in Uchida 1981, p. 595" (Summary, line 10, and §3.1) takes a detour: the 1979 paper is openly readable at the journal's archive, and its Theorem (Tôhoku Math. J. 31 (1979), p. 359) is the statement of §3.1. The References entry gives no pages; they are 359–362. The same paper, pp. 360–361, has the construction and the coefficient comparison of §§1.2 and 2.1 with `p ≡ 1 mod #H` and no further size condition, which is what the opening of Layer 1 says.

It would be enough to cite "Uchida 1979, Theorem, p. 359" directly in the Summary and §3.1, add "359–362" to the reference, and add "Uchida 1979, pp. 360–361" to the locators of §1.2 and §2.1. The description's line for Layer 3 ("Uchida 1979, as stated in Uchida 1981") would follow.

## C02 — The description says the supplier branch changes only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`; at this head it also changes LocalAnabelianGeometry

The description reads "until #6684 merges the diff also shows its commits, which change only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`". Since the last merge of that branch, the diff against main also shows `TauCetiRoadmap/LocalAnabelianGeometry/README.md` and `Suggested.lean` (the Frobenius-lift criterion of its §2.2, 32 and 26 lines) and the record `goals/fingerprint-changes/LocalAnabelianGeometry-505b9344.toml`. A reader of the description would not expect a roadmap on main to change here.

The sentence would be right as: "…its commits, which change `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`, add the Frobenius-lift criterion to LocalAnabelianGeometry §2.2, and add its fingerprint record." The line "`metadata.toml` (`math.NT`)" could say `core = true` as well. NeukirchUchida itself cites nothing of LocalAnabelianGeometry, so "No other roadmap is edited" stays true of this pull request's own commits.

## N01 — `Suggested.lean` imports another roadmap's module

Carried: the header imports `TauCetiRoadmap.DecompositionGroupsOfNumberFields.Suggested` for `IsSolvablyClosed`, where imports are meant to be Mathlib and `TauCeti.*` modules only. The file elaborates as it stands and the description says so openly. The alternative is a second copy of the definition, with its real body, here.

## Questions for the author

- Carried: the Check of §3.3 rests on Hoshi–Nishio 2022, Lemma 2.4. Is the lemma stated for every quadratic `k/ℚ_p` (ramified and unramified), and does it give "no nonzero power of `α`", or only that `α` itself is not field-theoretic? The article is behind the publisher's paywall, so I could not compare.

## Previous findings

The previous report had no finding; its remarks are accounted for here.

- C01 — not repaired: Summary and §3.1 still read "Uchida 1979, Theorem, as stated in Uchida 1981, p. 595"; the reference has no pages; §§1.2 and 2.1 do not cite it (C01 above).
- N01 — not repaired: the import of the other roadmap's module stands (N01 above).
- Question on Hoshi–Nishio 2022, Lemma 2.4 — open: the Check of §3.3 is unchanged.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` under `topic = "math.NT"` | what the roadmap builds: its headline (§§3.1–3.3) | isomorphisms of Galois groups of solvably closed extensions of number fields come from field isomorphisms: number theory, a core area | key correct and placed after the topic | none |
| 3.4 `Aut(G(Ω/ℚ)) = Inn ≅ G(Ω/ℚ)` against 3.3 outer form and supplier §1.3 (cited by the unchanged text) | `k = ℚ`; `k = ℚ(i)` | `Aut(ℚ) = 1`, so `Out(G_ℚ) = 1` and `Aut = Inn`; centre trivial gives `Inn ≅ G`; `Aut(ℚ(i))` has order 2, `Out` of order 2 | consistent | none |

Statements the change does not touch stand as in the previous review, of `ae39318`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3, 2.1, 3.1, 3.3 | DecompositionGroupsOfNumberFields §§0.1, 4.3 | yes, this pull request | yes | both sections untouched since `ae39318` |
| 2.2, 3.2 | DecompositionGroupsOfNumberFields §§0.6, 4.1 | yes, this pull request | yes | untouched since `ae39318` |
| 3.4 | DecompositionGroupsOfNumberFields §1.3 | yes, this pull request | yes | untouched since `ae39318` |

No section of this folder changed; the rows record that the supplier's changes since `ae39318` (the Check of its §1.4, the wording of §2.2, a citation in §3.2, the Frobenius-lift bullet of §4.2, its supplier lists and `core = true`) fall in none of the cited sections.

- Source locators checked against the text: none new (the diff adds no source and changes no locator).
- Library declarations opened: none new (no Lean statement changed).
- Cross-roadmap citations resolved: 5 cited supplier sections, each present at this head and unchanged since `ae39318`.
- Dependency check: `depcheck: 68 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Signs of the needs lines: 0 problems.
- Elaboration of `TauCetiRoadmap/NeukirchUchida/Suggested.lean`: succeeded, `sorry` the only warning (9 theorems).
- Files outside the folder: against the base the pull request changes `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`, `TauCetiRoadmap/LocalAnabelianGeometry/` and the fingerprint record of the latter, all its own; nothing else.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read DecompositionGroupsOfNumberFields, FiniteGroupInvariants, LocalAnabelianGeometry, FilteredLocalGaloisGroups; nothing shared (as in the previous review; no object was added).

Source independence: changed passages only: the change is one line of `metadata.toml`, with no prose and no source, so 0 passages compared with 0 sources; largest share NSW, 11 of about 46 locators; NSW's text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976, 1979). Layer 2 is the step that Saïdi–Tamagawa 2022 and Corato–Saïdi 2023 use for the m-step solvable forms; rests on the README and on the texts read.

Scope: mainstream mathematics — Uchida, Tôhoku Math. J. 31 (1979) and J. Math. Soc. Japan 28 (1976), Neukirch, Astérisque 41–42 (1977) and Invent. Math. 6 (1969), read on the papers; Saïdi–Tamagawa, J. reine angew. Math. 789 (2022), by Crossref; NSW (Springer) not read; the diff adds repairs and sources, no target.

## Filed text

Filed text: none found.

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
- The Check of §3.3 says a construction in NSW VII §5 "contains a mistake". The errata kept by A. Schmidt say so at pp. 422–423; Ishii's note (author's web page, not refereed) was not read. The sentence carries no target.
