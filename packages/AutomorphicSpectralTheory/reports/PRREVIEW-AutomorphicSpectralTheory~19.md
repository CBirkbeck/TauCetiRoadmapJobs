# Review of AutomorphicSpectralTheory (pull request #4856 at 7213758)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is identical to the head the previous review read (`dcd4f41`, 0 changed lines), so this round reads the pull request's title and description against the head and re-runs the checks. What the title and description say of this roadmap (two new units §4.21 and §4.22 at the end of Layer 4, no statement moved or renumbered, PseudodifferentialOperators cited for the first time, README only) agrees with the head. Accepted with no finding; one small correction and two format notes are carried from the previous review, none blocking, and nothing is left for a human to decide.

## C01 — Once pull request #3027 also merges, the supplier table has two PseudodifferentialOperators rows

Pull request #3027 also changes this README: at its head it adds a supplier row "PseudodifferentialOperators | §6.1: properly supported parametrices …" for its §4.5a, placed before the AnalyticNumberTheoryPartII row, while this pull request adds its own PseudodifferentialOperators row after it (line 3757). An unchanged row separates the two edits, so both survive the second merge and a reader of the contracts finds one supplier split across two rows. The description's sentence "Roadmaps cited for the first time by a supplier: PseudodifferentialOperators (AutomorphicSpectralTheory)" is true against `main`, but the part of the description read in this review (up to the paragraph on #4629, where the quotation given to the review is cut) names #4811, #4352, #3403 and #4629 as other pull requests editing its READMEs and not #3027 for this one. The fix: one sentence in the description, unless the remainder already has it, and whichever of the two merges second folds the rows into one ("§5.2 …; §5.3 …; §6.1 …; §6.2 …; §7.1 …"), keeping both clauses that say which section applies them.

## N01 — The orbit step in the route of §4.22 is a pinned Mathlib theorem that the route could name

The route (line 2553) obtains the homeomorphism `Γ_H\H→[H]` "by the Baire category theorem". That step is Mathlib's `isOpenMap_smul_of_sigmaCompact` (`Mathlib.Topology.Algebra.Group.OpenMapping`), applied to `H` acting transitively on the compact orbit through `h·x=xh⁻¹`. Naming it on the *Needs:* line (line 2561) would tell an implementer the step is already in the library.

## N02 — The Layer 4 Dependencies paragraph does not mention the elliptic theory that §§4.21–4.22 use

Line 2570 says only "Compact quotient kernels use the measurable kernel and trace API". A clause such as "the smooth-kernel expansion and closed-orbit restriction of §§4.21–4.22 use the Sobolev and elliptic theory of PseudodifferentialOperators §§5.2, 5.3, 6.2 and 7.1" would keep the paragraph in step with the new sections.

## Previous findings

The previous review (at `dcd4f41`) had no finding (no R-numbered point). Its small correction C01 and its format notes N01 and N02 concern text this head leaves as it was (the folder is identical at both heads), so all three are not repaired and are carried above under the same numbers: the supplier row at line 3757, with #3027 unnamed in the part of the description read; "by the Baire category theorem" at line 2553; "Compact quotient kernels use the measurable kernel and trace API" at line 2570.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1, compact-picture topology equals smooth-vector Sobolev topology (newly cited by AutomorphicSpectralTheoryPartII line 931, changed since `dcd4f41`) | `K_∞=SO(2)` fibre, `φ=Σa_ne^{inθ}`, `C_K=n²` | `sup|φ^(j)|≤Σ|n|^j|a_n|≤(Σ(1+n²)^{−1})^{1/2}‖(1+C_K)^{(j+1)/2}φ‖`; `Σ_{n∈ℤ}(1+n²)^{−1}=π coth π≈3.153`; converse `‖·‖_{L²}≤sup` | §1.1 states it (line 786); citation resolves | none |
| §4.21 Check 3 (unit the description lists) | `f=dist(t,ℤ)` | `f̂(n)=2∫₀^{1/2}t cos(2πnt)dt=((−1)^n−1)/(2π²n²)`; odd `n`: `−1/(π²n²)`; `‖∂_xk_nn‖_∞=2π|n|/(π²n²)=2/(π|n|)`, sum diverges | true | none |
| §4.22 Check 1 (unit the description lists) | `ℝ²/ℤ²`, `H=ℝ(1,0)` | `‖f_B‖²=(2B+1)^{−1}(2B+1)=1`; restriction to `y=0`: `(2B+1)^{−1/2}(2B+1)=(2B+1)^{1/2}→∞` | true | none |
| Description: "55 new units in 12 supplier roadmaps" | the New units table | `3+3+13+10+1+2+8+7+2+4+1+1=55` over 12 rows; this roadmap's row: §4.21, §4.22, both headings present (lines 2524, 2547) | agrees | none |
| Description: "README files only (37); no Lean file changes" | diff against `main` | 37 files changed, every one a `README.md`; this folder 42 insertions, 1 deletion, `Suggested.lean` untouched | agrees | none |
| Description: new units "at the end of its layer", no statement moved or renumbered | Layer 4 headings | §4.20 (2519), §4.21 (2524), §4.22 (2547), Examples (2564), Dependencies (2568); 0 headings removed; 8 layers before and after | agrees | none |
| Description: PseudodifferentialOperators first cited by this roadmap | README on `main` and at head | 0 occurrences on `main`; 3 at head (route and *Needs:* of §4.21, supplier row); §§5.2, 5.3, 6.2, 7.1 are headings of that roadmap on `main` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `dcd4f41`.

- The folder's diff since `dcd4f41` is empty; no statement, Check, locator or Lean declaration changed. The 15 seeded sample targets lie in untouched text; the new sections cite no external source; the README flags no locator as unverified.
- Title and description read against the head for everything they say of this roadmap (the New units row, the first-citation note, the file count, placement of new units); no sentence contradicted. The description quoted to this review is cut inside the paragraph on #4629; what follows was not read.
- Cross-roadmap citations resolved at this head: QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §9.2 *Needs:* (line 1308) and Layer 9 dependencies (line 1358) cite §4.21 and §4.22; AutomorphicSpectralTheoryPartII line 931 and its *Needs:* cite §1.1, which states the topology agreement; PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 exist on `main`.
- Record: against the merge base the head removes no heading and adds two; no layer id removed, retitled or added.
- Dependency check: `depcheck: 36 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.
- Changes outside the folder: only READMEs of the 36 other folders that are this pull request's own. No id this README cites is dropped by an open pull request; this change drops none.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared: AutomorphicSpectralTheory owns §§4.21–4.22, and the only other open change to this README is #3027's §4.5a and its supplier row (C01).

Source independence: changed passages only; the folder has no changed passage since `dcd4f41`, so 0 passages compared with 0 sources this round; largest share Yu22, 67 of 421 bracketed source citations, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§4.21–4.22 feed Nelson–Venkatesh (2021) through the consumer's §9.2. Rests on the README's overview and the consumer's README.

## Not verifiable

- The description after the point where its quotation is cut (inside the paragraph on #4629): outside this check, so whether it names #3027 for this README is not known.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
