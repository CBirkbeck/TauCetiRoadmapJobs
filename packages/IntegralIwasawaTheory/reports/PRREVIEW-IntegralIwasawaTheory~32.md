# Review of IntegralIwasawaTheory (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `3d2f4bb` (0 lines), so this round read the pull request's title and description against the head. Every sentence of the description that bears on this folder agrees with it, and so do its counts for the whole pull request (45 declarations, 35 new units in 16 suppliers, 8 consumers, 24 README files and eight Lean files). `Suggested.lean` elaborates with `sorry` as its only warning. Accepted, with no small correction and one format note carried from the previous review, not blocking; one source (Brumer 1967) could not be read, which the human reviewers should note.

## N01 — The last Check of §12.7 tests oddness only outside the stated range of n

The fourth Check of §12.7 (line 1991) takes p = 2 and n = 2, which the bound `2≤n≤p−1` already excludes (the range is empty at p = 2). Oddness is used in the second display of `rational_specialValueEuler`; a Check that would test it there: at p = 2, `#H⁰(ℚ,ℚ₂/ℤ₂(n))=2^{2+v₂(n)}` for even n (8 at n = 2, as `w₂(ℚ)=24`), not `2^{1+v₂(n)}`.

## Previous findings

The previous review, of `3d2f4bb`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: the fourth Check of §12.7 still reads "p must be odd. By `dyadic_specialValueEuler` of §12.3, `H²_et(ℤ[1/2],ℤ₂(2))` has order 2"; written again as N01 above.

## Verified sound

The folder's diff since `3d2f4bb` is empty; the rows are for the statements the pull request's description names for this folder.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §12.7 `rational_specialValueEuler` (description: new unit §12.7, for ArithmeticKTheoryPartII) | p=691, n=12; p=5, n=4=p−1 | `ζ(−11)=691/32760`, v=1, `690∤12` so H⁰ trivial: order 691. `ζ(−3)=1/120`, v₅=−1, H⁰ of order 5: valuation −1+1=0, H²=0 | both sides agree; description's row is right | none |
| §4.6 `imagQuadAbelianLeopoldt` (description: new unit §4.6, for InertAnticyclotomicCMMainConjecture) | G trivial; `#G=2`; `G≅ℤ/3` | rank 0, empty matrix; `[[x,−x],[−x,x]]` rank 1 iff `2x≠0`; circulant with eigenvalues the three resolvents, trivial one 0, others nonzero: rank 2=`#G−1` | agrees with unit rank `#G−1`; Layer 4 Dependencies names both cases, as the description says | none |
| `layerSubgroup.isClosed'`, `layerOpenSubgroup.isOpen'` (description: two of four Layer 0 proofs given) | n=0; ι empty; ι finite, n=1 | n=0: range of the first power is the whole group, preimage ⊤, closed and open; ι empty: trivial group; n=1: `p·ℤ_p^ι` contains the product of closed balls of radius `p⁻¹`, open only for finite ι | proofs present at lines 91–94 and 105–125, no `sorry` | none |
| layer instances `IsAbelianGalois`, `FiniteDimensional` (description: the other two proofs; the second now follows `finrank_layer`) | n=0; ι empty | `finrank = p^(n·#ι)`: `p⁰=1` in both cases, positive, so `Module.finite_of_finrank_pos` applies | instance stands after `finrank_layer` (lines 167–176), as described | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.7 | ProfiniteCohomology Layer 6 | yes, on main ("Layer 6: change of groups") | yes: restriction and corestriction for an open subgroup | unchanged since `3d2f4bb`; the only cross-roadmap citation of the two units the description names |

- Source locators checked against the text: 0; the folder did not change, and no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: 0 new; the file is unchanged since `3d2f4bb`.
- Cross-roadmap citations resolved: 1 row above, and the two consumer lines of the README against the consumers at this head: ArithmeticKTheoryPartII cites §12.7 in its §3.5 (Check and `*Needs:*`) and §8.6 (`*Needs:*`), InertAnticyclotomicCMMainConjecture cites §4.6 in its §4.3.
- Elaboration: `Suggested.lean` elaborates with 16 warnings, all `declaration uses sorry`; no `set_option`.
- Automatic checks: all passed at this head; the bare `import Mathlib` is noted there as form only.
- Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: against its merge base the pull request changes 32 files (24 README files, 8 Lean files), all in the 24 folders it owns.
- Description against this head: title "Close 45" = 25 + 2 + 1 + 17; 35 new units = the sum of the table's 16 rows; 16 corrected sentences = 6 + 3 + 1 + 6; 17 stated in consumers = 3 + 1 + 2 + 1 + 10; "README files (24) and eight Lean files" matches the diff; the row "IntegralIwasawaTheory | §4.6, §12.7" matches the two headings added, none removed; the four Layer 0 proofs are as described; no Lean declaration of this folder is added, removed or restated. The pull requests it calls open (#4856, #5314) are open, and #4811 is merged.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger and SelmerIwasawaCohomology; nothing shared (as in the previous review; nothing changed in the folder). The three open pull requests that also change this folder merge cleanly with this one; no id cited here is dropped or defined only by an open revision.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §4.6 is Brumer's 1967 theorem, used through Billot 1986 in the inert anticyclotomic CM main conjecture (InertAnticyclotomicCMMainConjecture §4.3). §12.7 is the odd part of the cohomological Lichtenbaum formula for ℚ (Kolster 2009, Corollary 3.4), used for Feng–Galatius–Venkatesh, Theorem 8.1 (ArithmeticKTheoryPartII §8.6). Rests on the README's consumer lines, Sharifi p. 35 and Kolster p. 15.

## Not verifiable

- Brumer, Mathematika 14 (1967), 121–124: paywalled, no legal copy in the sources cache. What §4.6 takes from it was confirmed in an earlier review in Sharifi, Theorem 1.5.21 and its proof, which §4.6 cites beside it.
- The description's sentences on the other 23 folders were checked for their counts only; their mathematics belongs to those folders' reviews.

## Source issues

- none

## For the human reviewers

- **Not tested.** Brumer 1967, cited in README §4.6 (line 789), could not be read (paywalled). The statement and the wording of §4.6 were compared with Sharifi, Theorem 1.5.21 and proof (pp. 35–36), cited beside it.
- **Licence.** Kolster 2009, read to check §12.7, is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page; the README's reference list (line 2090) labels the link "Author notes".
