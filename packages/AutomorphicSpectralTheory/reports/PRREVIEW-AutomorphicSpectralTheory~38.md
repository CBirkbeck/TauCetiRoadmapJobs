# Review of AutomorphicSpectralTheory (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of 44 changed lines since `94f6fb5`, with the title and description read against this head: no finding. The folder's only change is the merge of `main`, which brings `main`'s generated `STATUS.md` and `PROGRESS.md`; `README.md` and `Suggested.lean` are identical to the head the previous review read, and the pins are unchanged. The three results the new status text quotes agree with the README's §§0.38, 1.23 and 6.4. No small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `94f6fb5` had no finding.

The other remarks of that review:

- N01, N02 — not repaired; written again above (`README.md` is unchanged since `94f6fb5`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `STATUS.md`, residue of the level-`N` Eisenstein series, against §1.23 and `green_kernel_continuation` | `N=1`; `N=p` | Status: `3/(π·index)`. §1.23: `−4πE_N` has residue `−12/index`, so `E_N` has `3/(π·index)`. `N=1`: `3/π`; `N=p`: `3/(π(p+1))`. Lean limit: `−12/index` | agree | none |
| `STATUS.md` and `PROGRESS.md`, constant term of `Q_ν` at `t=1`, against §0.38 | `ν=s−1`; `ν=0` | Status: `−(ψ(ν+1)−ψ(1))`; §0.38: `−(Γ′/Γ(s)−Γ′/Γ(1))`, equal at `ν=s−1`. `ν=0`: `Q₀(t)=½log((t+1)/(t−1))`, constant 0 on both sides | agree | none |
| `PROGRESS.md`, automorphic kernel, against §6.4 | the formula; `Γ=G` finite | Both: `K_f(x,y)=Σ_γ f(x⁻¹γy)`. `Γ=G` finite: `K_f=Σ_g f(g)`, constant, the convolution operator on a one-point quotient. Parabolic kernels `K_{P,f}` said missing: §6.4 item `constant_term` | agree | none |
| Description: the Layer 4 dependencies are the only conflict with #3027 in this README; the two PseudodifferentialOperators rows merge | trial merge with #3027 at `bc61eb1` | 1 conflicting hunk, under the Layer 4 `### Dependencies` heading; rows §6.1 and §§5.2, 5.3, 6.2, 7.1 both present | true | none |
| Description: "`main` is merged in and the paragraph keeps these edits"; unit list §§0.52, 2.26, 2.27, 4.21, 4.22 | diff against `main` at `7051bb1` | `README.md` only, 116 insertions and 10 deletions; 5 headings added, 0 removed, 8 layers kept; trial merge with `main`: 0 conflicts | true | none |
| Description: §§1.10a and 6.24 and the contracts cite AL.0.6.1; one contract sentence cites AnalyticNumberTheoryPartI §2.3a | occurrences at head | `§AL.0.6.1` on lines 987, 999, 3369, 3398, 3899; AL.3.10.1 on none; §2.3a of AnalyticNumberTheoryPartI on line 3899 | true | none |

The rows for the untouched statements stand as in the previous review, of `94f6fb5`.

No changed section cites another roadmap (the change touches no section of the README), so there is no table of supplier citations this round.

- Change since `94f6fb5`: `STATUS.md` (37 lines) and `PROGRESS.md` (7 lines), both generated and identical to `main`'s; `README.md` and `Suggested.lean` identical to `94f6fb5`; `lake-manifest.json` unchanged (Tau Ceti `f98bd9c`, Mathlib `9a422c5`).
- Seeded sample: no target lies in a changed passage; no source locator was re-read this round.
- Library at the pin: the automorphic kernel the status text reports is not in the pinned Tau Ceti (no declaration `automorphicKernel` there), so §6.4 has no declaration to name yet.
- Description read from the live text: every sentence naming this roadmap (the AL.0.6.1 sentence, the unit list, the paragraphs on #3027 and #4628, the merge-order and shared-folder lines, the consumer sentences). None contradicted. The description has no summary block. The title's count is the pull request's as a whole and was not recounted.
- Trial merges of this README: `main` (`7051bb1`) 0 conflicts; #5417 at `0cf3975` 0 conflicts; #3027 at `bc61eb1` 1 conflict.
- Changes outside the roadmap folders of the pull request, against `main`: none.
- Dependency check: `depcheck: 24 roadmaps, 114 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. The two ids that two open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are cited nowhere in this README.

Source independence: changed passages only; 0 passages compared with 0 sources (the change is generated status text that cites no source and no README or Lean line changed); largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request and its counts (149, 106, 27, 28, 51 README files): each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.
- The declarations the new status text links to (the automorphic kernel, the Eisenstein residue, periodization) are in a Tau Ceti newer than the pin; the status text is `main`'s generated file and was compared with the README only.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces. Run by hand, the check for changes outside the folder lists the pull request's own other roadmap folders; they are its own and each has its review.

## Source issues

- none

## For the human reviewers

- none
