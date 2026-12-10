# Review of AutomorphicSpectralTheory (pull request #4856 at 3ada124)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is identical to the head the previous review read (`7213758`, 0 changed lines), so this round reads the pull request's title and description, which changed since, against the head and re-runs the checks. Everything they say of this roadmap agrees with the head, and the description now names #3027 as the other pull request editing this README, which settles the previous small correction. Accepted with no finding; two format notes are carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — The orbit step in the route of §4.22 is a pinned Mathlib theorem that the route could name

The route (line 2553) obtains the homeomorphism `Γ_H\H→[H]` "by the Baire category theorem". That step is Mathlib's `isOpenMap_smul_of_sigmaCompact` (`Mathlib.Topology.Algebra.Group.OpenMapping`), applied to `H` acting transitively on the compact orbit through `h·x=xh⁻¹`. Naming it on the *Needs:* line (line 2561) would tell an implementer the step is already in the library.

## N02 — The Layer 4 Dependencies paragraph does not mention the elliptic theory that §§4.21–4.22 use

Line 2570 says only "Compact quotient kernels use the measurable kernel and trace API". A clause such as "the smooth-kernel expansion and closed-orbit restriction of §§4.21–4.22 use the Sobolev and elliptic theory of PseudodifferentialOperators §§5.2, 5.3, 6.2 and 7.1" would keep the paragraph in step with the new sections.

## Previous findings

The previous review (at `7213758`) had no finding (no R-numbered point). Its other remarks:

- C01 — repaired: the description now has a bullet "AutomorphicSpectralTheory is also edited by #3027, which adds a PseudodifferentialOperators row (§6.1 … for the §4.5a it adds)", with the fold into one row by whichever merges second.
- N01 — not repaired (text untouched): "by the Baire category theorem" at line 2553; carried above.
- N02 — not repaired (text untouched): "Compact quotient kernels use the measurable kernel and trace API" at line 2570; carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.21 `sobolev_sup` and `eigenvalue_count` (units the description lists) | `X=ℝ/ℤ`, `d_X=1`, `m=0`, `N=1` | `Σ_n(1+4π²n²)^(−2)=1.001325…<∞`; `sup|f|≤Σ|a_n|≤1.00066·‖Δf‖`; `N=0` excluded by `2N≥1` (`Σ1=∞`) | true | none |
| §4.22 Check 3 (`H=1`, cited by the description's units row) | circle, `N=1` versus `L²` | evaluation bounded by `1.00066·‖Δf‖`; on `L²`: `f_B` of Check 1 has norm `1`, value `(2B+1)^(1/2)→∞` | true | none |
| Description: "README files (37) and four Lean files" | diff against `main` | 41 files: 37 `README.md`, 4 `Suggested.lean` (ArithmeticLocallySymmetricSpaces, HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII, ShimuraVarietiesPartII); none in this folder | agrees | none |
| Description: "55 new units in 12 supplier roadmaps"; "54 … 49 … and 5" | New units table | `3+3+13+10+1+2+8+7+2+4+1+1=55`, 12 rows; `49+5=54`; this roadmap's row §4.21, §4.22 = headings at lines 2524, 2547 | agrees | none |
| Description: no statement moved or renumbered; changes to suppliers' own lists | this folder's diff against `main` | 42 insertions, 1 deletion; the deletion is the downstream-consumers line, reinserted with one sentence appended (the consumer of §§4.21–4.22); 0 headings removed, 8 layers both sides | agrees | none |
| Description: PseudodifferentialOperators first cited; the #3027 bullet | README on `main`, at head, at #3027's head | 0 occurrences on `main`, 3 at head; #3027's head: row "§6.1 … Section 4.5a" directly before the AnalyticNumberTheoryPartII row; ours directly after (line 3757) | agrees | none |
| Description: pins Mathlib `9a422c5`, Tau Ceti `f98bd9c` | `lake-manifest.json` | mathlib `9a422c5`, TauCeti `f98bd9c` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `7213758`.

- The folder's diff since `7213758` is empty; no statement, Check, locator or Lean declaration changed. The 15 seeded sample targets lie in untouched text; the README flags no locator as unverified; 0 source locators newly checked.
- Title and description read in full at the live head (the description beyond the quoted cut included) for everything they say of this roadmap: the New units row, the first-citation note, the file counts, the placement of new units, the #3027 bullet, the CongruenceSpectralGap bullet naming §7.0b, the loop note. No sentence contradicted.
- Cross-roadmap citations resolved: CongruenceSpectralGap §2.0 *Needs:* (line 348) cites §7.0b, a heading here (line 3560); SmoothRepresentationsOfLocalGroupsPartII on `main` cites §7.0b (line 1108), as the loop note says; PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 as in the previous review.
- Record: against the merge base the head removes no heading and adds two; no layer id removed, retitled or added.
- Dependency check: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.
- Changes outside the folder against `main`: only files of the 36 other folders that are this pull request's own. No id this README cites is dropped by an open pull request; this change drops none.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared: AutomorphicSpectralTheory owns §§4.21–4.22, and the only other open change to this README is #3027's §4.5a and its supplier row, which the description now states.

Source independence: changed passages only; the folder has no changed passage since `7213758`, so 0 passages compared with 0 sources this round; largest share Yu22, 67 of 421 bracketed source citations, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§4.21–4.22 feed Nelson–Venkatesh (2021) through the consumer's §9.2. Rests on the README's overview and the consumer's README.

## Not verifiable

- The description's count "Citations in 26 consumer roadmaps" and its statements about the other 36 folders: each has a review of its own; not recounted here.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
