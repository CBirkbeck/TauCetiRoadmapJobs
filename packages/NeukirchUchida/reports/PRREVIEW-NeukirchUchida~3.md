# Review of NeukirchUchida (pull request #6839 at 9e4db37)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review; the folder has not changed since `92d87a8`, so the round checked the pull request's title and description against this head, and the roadmap's citations against the supplier `DecompositionGroupsOfNumberFields`, which did change. The title and description agree with the head, and every cited supplier section still states what is used. One small correction (Uchida 1979 can be cited directly) and one format note are carried over; neither blocks. The questions left for a human are unchanged.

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
- Question on Hoshi–Nishio 2022, Lemma 2.4 — open: the Check of §3.3 is unchanged.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 uniqueness, through the supplier's §0.6 as rewritten at this head | `E = ℚ(i)`, `ρ` complex conjugation; `ρ = 1` | `E₀ = ℚ`, `N₁/N₀ = ℚ(i)/ℚ`; 5 splits as `(2+i)(2−i)`, `ρ(2+i) = 2−i`, not associate (`i(2−i) = 1+2i`); so `ρ` moves a prime | §0.6 still states: equal bijections of primes give equal isomorphisms; consistent | none |
| 3.4 `G(Ω/ℚ) ≅ Aut(G(Ω/ℚ))`, injectivity through the supplier's §1.3 as reworded | `Ω = ℚ^ab` (not solvably closed); `k = ℚ` in §1.3 | centre of `G(ℚ^ab/ℚ)` is the whole group, map to `Aut` trivial, inversion on `Ẑ^×` nontrivial (`Ẑ^×` not of exponent 2) | §1.3 still states `Z(G(Ω/k)) = 1` for solvably closed `Ω`; covers `k = ℚ` | none |
| 3.3 absolute form, `IsSolvablyClosed` from the supplier's Lean file | supplier definition at this head | body unchanged: every separable polynomial with solvable Galois group splits; only neighbouring theorems changed (a universe, one proof) | `existsUnique_ringEquiv_of_isSepClosure` and the others elaborate | none |

Statements the change does not touch stand as in the previous review, of `92d87a8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | DecompositionGroupsOfNumberFields §4.3 | yes, this pull request | yes | unchanged since `92d87a8` |
| 2.1, 2.2 (Checks) | DecompositionGroupsOfNumberFields §§0.1, 0.6 | yes | yes | §0.6: proof rewritten, statement the same |
| 3.1 | DecompositionGroupsOfNumberFields §§0.1, 4.3 | yes | yes | §0.1: only the wording of the solvable closure changed |
| 3.2 | DecompositionGroupsOfNumberFields §§0.6, 4.1 | yes | yes | §4.1 unchanged |
| 3.3 | DecompositionGroupsOfNumberFields §0.1 | yes | yes | |
| 3.4 | DecompositionGroupsOfNumberFields §1.3 | yes | yes | still `Z(G(Ω/k)) = 1`; the added sentence concerns `Ω = k̄` only |
| 0.2 | FiniteGroupInvariants §7.4 | yes, on main | yes | not re-read beyond its heading |
| 1.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.4.3 | yes, on main | yes | *Induced abelian proper solutions* is there under that title |

- Source locators checked against the text: none this round (no passage changed).
- Library declarations opened: none new; the supplier's `IsSolvablyClosed` read at this head.
- Cross-roadmap citations resolved: 8 rows above, all found.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration of `TauCetiRoadmap/NeukirchUchida/Suggested.lean`: succeeded, `sorry` the only warning (9 theorems; the 2 definitions have real bodies). `lake build TauCetiRoadmap.NeukirchUchida.Suggested`: build completed successfully.
- Files outside the folder: against the base the pull request changes only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`, its own supplier.
- Pull request text against this head: title and every sentence of the description checked (layers, attributions, the three suppliers and their sections §§0.1, 0.6, 1.3, 4.1, 4.3, §7.4, §IG.4.3, the import, boundaries, provenance). The two repository scripts it names were run: topics valid; sections check 0 errors. Nothing to correct.

Overlap check: read DecompositionGroupsOfNumberFields, FiniteGroupInvariants, PolynomialGaloisGroupsPartIII, FilteredLocalGaloisGroups; nothing shared (as in the previous review; no object was added).

Source independence: changed passages only: 0 passages compared, since the folder did not change; largest share NSW, 11 of about 45 locators (the previous count); NSW's text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976, 1979). Layer 2 is the step that Saïdi–Tamagawa 2022 and Corato–Saïdi 2023 use for the m-step solvable forms; rests on the README and on the texts read.

Scope: mainstream mathematics — Uchida, Tôhoku Math. J. 31 (1979) and J. Math. Soc. Japan 28 (1976), Neukirch, Astérisque 41–42 (1977) and Invent. Math. 6 (1969), read on the papers; Saïdi–Tamagawa, J. reine angew. Math. 789 (2022), by Crossref; NSW (Springer) not read; the diff adds repairs and sources, no target.

## Not verifiable

- Uchida 1981, p. 595; Hoshi–Nishio 2022, Lemma 2.4; NSW (7.5.14), VII §5 p. 422 and XII §2: as in the previous review, no legal copy was read; not attempted again this round.
- The description's statement that the author of `adamtopaz/NeukirchUchida` agreed to its use: not something a review can check.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder flags the three files of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`; that folder is this pull request's own second roadmap (the branch is stacked on it), not a stray edit. The note that the roadmap is absent from the merge order is expected for a new roadmap.

## Source issues

- none

## For the human reviewers

- Provenance (README, last section before References): it says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) agreed to its use and that no code is taken; the absolute form in `Suggested.lean` is said to be the lean-eval statement `neukirch_uchida`. Neither repository was read.
- Corato–Saïdi, which carries Layer 2's relative form, is arXiv:2307.07834v1; Crossref lists no journal version. Uchida 1979 and Saïdi–Tamagawa 2022 (both refereed) use the same step.
- Not tested: NSW has the largest share of the locators (11 of about 45) and could not be read, so wording and arrangement were not compared with it.
- The Check of §3.3 says a construction in NSW VII §5, p. 422 "contains a mistake", on the authority of a two-page note on its author's web page (Ishii, cited as 2026), not refereed. It carries no target.
