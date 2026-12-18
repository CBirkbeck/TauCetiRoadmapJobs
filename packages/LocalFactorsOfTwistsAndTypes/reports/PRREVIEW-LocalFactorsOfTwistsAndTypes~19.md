# Review of LocalFactorsOfTwistsAndTypes (pull request #6707 at 5004c1e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d76762b`, so this round read the pull request's title and description against the folder's change and this head. They agree: the two bullets for this roadmap describe exactly the 20 changed lines (the locator of 4.1 (iii), the attribution in 6.4, the gloss of ThetaKernelsForUnitaryDualPairs §3.47), no section is added or renumbered, and the order against #3027 is stated. There is no finding and no small correction; the two format notes of the previous review are carried over, and nothing is left for a human to decide.

## N01 — Zelevinsky's paragraph 3.1 is cited without a section sign

In the route of 4.1 (line 448) and in the References (line 953, "Theorems 4.2, 6.1, 9.3 and 9.7, 3.1, Propositions …") the bare "3.1" reads as a Theorem 3.1, which the paper does not have: 3.1 is the paragraph that defines `⟨Δ⟩` and records its Jacquet module. "§3.1" in both places would avoid this.

## N02 — "proved by Lemme 3.5" in 6.4 (line 654) compresses Henniart's §3.5

§3.5 deduces the Remarque from Théorème 1.1 together with Lemme 3.5; the lemma alone only passes from supercuspidal twists of ranks `≤ n − 1` to generic twists of rank `n − 1`. "Deduced from Théorème 1.1 by Lemme 3.5" would say this exactly.

## Previous findings

- The previous review, of `d76762b`, had no finding and no small correction. Its two format notes are not taken up (the folder is unchanged) and stand as N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.4, as the description cites it: Théorème 1.1 is the rank-`n − 1` case, the ranks `1 ≤ r ≤ n − 1` the Remarque | `n = 2`; `n = 3` | `n = 2`: `n − 1 = 1` and the range `1 ≤ r ≤ 1` coincide. `n = 3`: Théorème has generic twists of rank 2 only; Remarque has supercuspidal twists of ranks 1, 2 | description, README lines 652–656 and the diff agree | none (N02) |
| 4.1 (iii), as the description cites it: Zelevinsky §3.1, not Proposition 3.4 | `GL₂`, `Δ = [ν^{−1/2}, ν^{1/2}]` | `⟨Δ⟩ = 1`; normalised Jacquet module along `B` is `δ_B^{−1/2} = ν^{−1/2} ⊗ ν^{1/2}`, the value of (iii); Proposition 3.4 with `l = 1` gives the same two-block value | description and README line 448 agree | none (N01) |
| Downstream gloss of ThetaKernelsForUnitaryDualPairs §3.47, as the description cites it | `ν` ramified; unramified `ν(ϖ) ≠ 1`; `ν = 1` | first two: irreducible products of two segment representations; `ν = 1` excluded by the gloss at this head | description and the consumers paragraph agree | none |

The rows for the other statements stand as in the previous review, of `d76762b`. No section changed since that head, so there is no row for the table `| section | cites | found | states what is used? | note |`.

- Source locators checked against the text: none new (no passage changed). Venues read for the `Scope:` line: Zelevinsky 1980 (Numdam title page: Ann. Sci. É.N.S. (4) 13, no. 2, pp. 165–210), Tadić 1986 (Numdam title page: Ann. Sci. É.N.S. (4) 19, no. 3, pp. 335–382), Henniart 1993 (GDZ record: Inventiones Mathematicae 113, Springer, 1993).
- Library declarations opened: none needed; `Suggested.lean` is as on `main` (four declarations).
- Cross-roadmap citations resolved: the gloss of §3.47 against this head; the folder's twelve added lines against the head of #3027, where eleven stand verbatim and the twelfth (the consumers paragraph) carries the same corrected clause.
- Base against head: 7 layers, none removed, retitled or added; 20 changed lines in `README.md` (12 insertions, 8 deletions); the pull request changes 16 files, all in the folders the description lists, three of them `Suggested.lean` files, as its "Checks run" paragraph says.
- Pull request's text: "#6696 (merged), #6701, #6704, #6706" agrees with their states (the first merged, the other three open); #3027 is open and its head conflicts in this README, which the shared-folders paragraph states with the rule that the second to merge is rebased.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 139 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 123.
- Seeded sample: no sampled target lies in a changed passage (there is none); 4.1 and 6.4 were checked through the description's two claims about them.

Overlap check: read SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors, BaseChangeAndGaloisRepresentationsForUnitaryGroups, ThetaKernelsForUnitaryDualPairs and FiniteReductiveGroups as the previous review did; nothing changed in the folder, so nothing new is shared (the Zelevinsky classification, 4.1, and the local converse theorem, 6.4, are this roadmap's). #3027 changes the same README; the description states that whichever merges second is rebased.

Source independence: changed passages only; none changed since `d76762b`, so 0 passages compared at this round (the previous review compared 5 passages with 3 sources, none shared); largest share in the change against `main` Henniart 1993, 4 of 9 locators; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 4 and 6 state the Zelevinsky classification (Zelevinsky 1980), the local converse theorem (Henniart 1993; Jacquet–Liu 2018; Chai 2019) and the characterisation of the local Langlands correspondence for `GL_n` by `ε`-factors of pairs (Henniart 1993, 2002); rests on the README and on the three sources read.

Scope: mainstream mathematics — a revision that adds no section, target or source, only corrected locators; the corrected targets are stated in Zelevinsky, Ann. Sci. É.N.S. 13 (1980), and Henniart, Invent. Math. 113 (Springer, 1993), venues read on the Numdam title page and the GDZ record; Tadić, Ann. Sci. É.N.S. 19 (1986), likewise.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
