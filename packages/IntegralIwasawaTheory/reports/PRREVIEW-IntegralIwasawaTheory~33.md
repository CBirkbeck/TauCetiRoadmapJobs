# Review of IntegralIwasawaTheory (pull request #5277 at 3c1951c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `6dc83a9`: all of them are in the two generated files `PROGRESS.md` and `STATUS.md`, which the merge of `main` brought in and which are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and so are the pins. No statement changed, the description's sentences on this folder agree with the head, and `Suggested.lean` elaborates with `sorry` as its only warning. Accepted, with no small correction and one format note carried from the previous review, not blocking; one source (Brumer 1967) could not be read, which the human reviewers should note.

## N01 — The last Check of §12.7 tests oddness only outside the stated range of n

The fourth Check of §12.7 (line 1991) takes p = 2 and n = 2, which the bound `2≤n≤p−1` already excludes (the range is empty at p = 2). Oddness is used in the second display of `rational_specialValueEuler`; a Check that would test it there: at p = 2, `#H⁰(ℚ,ℚ₂/ℤ₂(n))=2^{2+v₂(n)}` for even n (8 at n = 2, as `w₂(ℚ)=24`), not `2^{1+v₂(n)}`.

## Previous findings

The previous review, of `6dc83a9`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: the fourth Check of §12.7 still reads "p must be odd. By `dyadic_specialValueEuler` of §12.3, `H²_et(ℤ[1/2],ℤ₂(2))` has order 2"; written again as N01 above.

## Verified sound

The diff since `6dc83a9` changes no statement; the rows are for the two statements of §0.2 that the changed status text cites (the layers of a ℤ_p-extension and their norms).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 `layer n` as the fixed field of `pⁿℤ_p`, `finrank_layer` (status text: every proper intermediate field is a layer, the n-th the one of degree pⁿ) | closed subgroups of ℤ_p; n=0; p=5, n=1 | closed subgroups are 0 and `pⁿℤ_p`, of index pⁿ; 0 fixes L itself, the excluded top; n=0 gives K, degree 1; p=5: degree 5, inside `ℚ(ζ₂₅)` of degree 20 | agrees with §0.2 and its first and fourth Checks | none |
| §0.2 `norm_extend = p^{m−n}`, `extend_norm = ν_{m,n}` (status text: the frontier item on layer norms) | m=n; m=n+1 with p=2; a class B of order 3 with σB=−B | m=n: `p⁰=1` and `ν_{n,n}=1`; ideal `(a)`: norm of the extension is `(a²)`; `(1+σ)B=0` while `2B≠0` | the two identities differ on the upper class group, as the third Check says; the status text states them in the same direction | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | no section of the README changed since `6dc83a9`; the row of the previous review for §12.7 (ProfiniteCohomology Layer 6) stands |

- Source locators checked against the text: 0; no target of the seeded sample falls in a changed passage, and the README did not change.
- Library declarations opened at the pin: 2 that the new status text names and the pin has, `TauCeti.exp_add_of_norm_lt` (`TauCeti/NumberTheory/Padics/Exp/Disc.lean`) and `TauCeti.Baker.exists_auxiliaryCoefficients` (`TauCeti/NumberTheory/Transcendental/Baker/Padic/Arithmetic.lean`); the three `ZpExtension` classification theorems it names are in a Tau Ceti newer than the pin, which a generated status file may report and no README sentence claims.
- Cross-roadmap citations resolved: none new; the overlap facts were read again: #3027, #5417 and #5447 also change this folder and merge cleanly with this head; no id cited here is dropped or defined only by an open revision; this pull request drops no id.
- Elaboration: `Suggested.lean` elaborates with 16 warnings, all `declaration uses sorry`; no `set_option`; `lake-manifest.json` and `lean-toolchain` are unchanged since `6dc83a9`.
- Automatic checks: all passed at this head for this folder; the bare `import Mathlib` is noted there as form only.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: against its merge base (`72435ad`) the pull request changes 31 files (24 README files, 7 Lean files), all in the 24 folders it owns. The two generated files of this folder are identical to those of `main`.
- Description against this head: title "Close 45" = 25 + 2 + 1 + 17; 35 new units = the sum of the table's 16 rows; fourteen corrected sentences = 6 + 1 + 1 + 6; the row "IntegralIwasawaTheory | §4.6, §12.7" matches the two headings added, none removed; the Layer 4 Dependencies sentence names both Leopoldt cases; the four Layer 0 proofs are as described; no Lean declaration of this folder is added, removed or restated; the merge-order line for this folder (#5447, then #3027; also #5417) names the three pull requests that change it. #4856, #5314 and #3403 are open, #4811 and #5304 merged, as it says. Its count "eight Lean files" and its sentence on `AnticyclotomicLocalUnits/Suggested.lean` describe the commit pushed after this head (`e68a414`, which changes only that folder); at this head the count is seven. Nothing of this folder is affected.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger and SelmerIwasawaCohomology; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only; 0 passages compared with 0 sources, since the only changed passages are generated status and progress text that cites no source; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §4.6 is Brumer's 1967 theorem, used through Billot 1986 in the inert anticyclotomic CM main conjecture (InertAnticyclotomicCMMainConjecture §4.3). §12.7 is the odd part of the cohomological Lichtenbaum formula for ℚ (Kolster 2009, Corollary 3.4), used for Feng–Galatius–Venkatesh, Theorem 8.1 (ArithmeticKTheoryPartII §8.6). Rests on the README's consumer lines, Sharifi p. 35 and Kolster p. 15.

## Not verifiable

- Brumer, Mathematika 14 (1967), 121–124: paywalled, no legal copy in the sources cache. What §4.6 takes from it was confirmed in an earlier review in Sharifi, Theorem 1.5.21 and its proof, which §4.6 cites beside it.
- The description's sentences on the other 23 folders were checked for their counts only; their mathematics belongs to those folders' reviews.

Automatic checks set aside as false positives: run without the list of the folders this pull request owns, the check that a pull request changes nothing outside its roadmap's folder reports 21 files; each is in one of the 23 other roadmap folders the pull request revises as its own, so none is a change outside its scope.

## Source issues

- none

## For the human reviewers

- **Not tested.** Brumer 1967, cited in README §4.6 (line 789), could not be read (paywalled). The statement and the wording of §4.6 were compared with Sharifi, Theorem 1.5.21 and proof (pp. 35–36), cited beside it.
- **Licence.** Kolster 2009, read to check §12.7, is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page; the README's reference list (line 2090) labels the link "Author notes".
