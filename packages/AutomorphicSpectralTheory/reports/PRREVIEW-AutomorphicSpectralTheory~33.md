# Review of AutomorphicSpectralTheory (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of 60 changed lines since `6844336`: the branch merged `main`, which brought five citation rewrites into `README.md` (the *Needs:* lines of §§1.25, 1.26, 3.6c and 4.14a, and one semicolon in the Layer 4 dependencies) and the generated `PROGRESS.md` and `STATUS.md`; each rewritten citation resolves to a section that states what is used, and the description already records the merge. No finding and no small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `6844336` had no finding.

The other remarks of that review: N01 and N02 not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §§1.25–1.26 (*Needs:* changed): canonical rank-one comparison, now cited as AnalyticNumberTheoryPartI §2.3a | `K=ℚ`, `ω=1`; odd character of conductor 4; balanced against unbalanced completion | `A=1`, `Λ_H`= completed zeta, `W=1`; `A=4`, `W=1`; `A^(s/2)Λ(s)=W·A^((1−s)/2)Λ(1−s)` gives `Λ(s)=W·A^(1/2−s)Λ(1−s)`, as §2.3a and AL.2.4.1 at `n=1` both state | agree | none |
| §3.6c (*Needs:* changed): real coefficients, cited as AutomorphicLFunctionsAndLocalFactors §AL.2.1.7 | `GL₁`: quadratic character; unitary non-self-dual `α=i` | self-dual `{α}={α⁻¹}`, unitary `{α}={ᾱ⁻¹}`, so `{α}={ᾱ}`: `1∓T` real; `1−iT` not real, so both hypotheses are needed, as AL.2.1.7 says | agree | none |
| §4.14a (*Needs:* changed): pole criterion, cited as §AL.3.6.1; residual block `τ⊠ν` | `ν=1`; `d=1`, `ν=2` | exponents `(ν−1)/2,…`: `0`; `±1/2`, difference `1` = the pole of `Λ(s,τ×τ∨)` at `s=1` in AL.3.6.1; central character `τ²=ω_τ^ν`; [MW89] exponents `((m−1)/2,…,(1−m)/2)` at `m=2` | agree | none |
| Layer 4 dependencies (changed: "§2.1b; and §4.18") | which roadmap §4.18 belongs to | AnalyticNumberTheoryPartI has no §4.18 heading; this README has "4.18 Cusp decay for the Stokes input"; the semicolon separates the two | reads as intended | none |
| Description: "§§1.10a and 6.24 and the supplier contracts cite … AL.0.6.1 … in place of AL.3.10.1" | occurrences at this head and on `main` | head: 5 of AL.0.6.1 (lines 987, 999, 3369, 3398, 3899), 0 of AL.3.10.1; `main`: 3 lines with AL.3.10.1 | true | none |
| Description: one conflict with #3027 in this README, in the Layer 4 dependencies; two PseudodifferentialOperators rows after the merge | trial merge of this head with #3027's head `9b33c79` | 1 conflicting hunk, the Layer 4 dependencies paragraph; rows §6.1 and §§5.2, 5.3, 6.2, 7.1 both present, no conflict there | true | none |
| Folder's change against `main` | diffstat, headings, layers | 116 insertions, 10 deletions, `README.md` only; 5 headings added (§§0.52, 2.26, 2.27, 4.21, 4.22), 0 removed; 8 layers, none removed or retitled | no layer or item removed | none |

The rows for the untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.25, §1.26 | AnalyticNumberTheoryPartI §2.3a, Canonical rank-one comparison | yes: "### 2.3a Hecke continuation and functional equation" | yes: its bullet on finite-order and algebraic characters compares `Λ_H` with LFunctions Layers 5 and 6, same root number | replaces AL.1.5.3, which the supplier maps to §2.3a |
| §1.25, §1.26 | AutomorphicLFunctionsAndLocalFactors Layer AL.1 | yes: "## Layer AL.1: Local eigendistributions and Hecke L-functions" | yes: local factor interfaces over number fields | roadmap name added before the id |
| §1.25, §1.26 (unchanged part) | AutomorphicLFunctionsAndLocalFactors AL.0, AL.1.3.2, AL.2.4.1 at `n=1`; ArithmeticGaloisRepresentations §2.7 | yes, all; §2.7 has both named units | yes: rank-one local zeta integral; AL.2.4.1 states its `n=1` case as §2.3a's completion | unchanged part of the lines |
| §3.6c | AutomorphicLFunctionsAndLocalFactors §AL.2.1.7 | yes: "#### AL.2.1.7 Real coefficients of unitary self-dual factors" | yes: real Euler polynomial, real or conjugate-paired gamma shifts | roadmap name added |
| §3.6c | AutomorphicLFunctionsAndLocalFactors AL.2 (centered entire functions, paired Hadamard); Layer AL.3 (unramified pure realization) | yes: AL.2.5.1–AL.2.5.2 through the supplier's map to AnalyticNumberTheoryPartI §§0.29–0.29c; AL.3.10.14 | yes | "its AL.3" now names the roadmap |
| §4.14a | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1; AL.R.4 | yes: "#### AL.3.6.1 Continuation and the Rankin–Selberg pole criterion"; "### AL.R.4 `GLₙ` isobaric sums" | yes: number field, unitary cuspidal pairs, simple poles at 0 and 1 | roadmap name added |
| §4.14a (unchanged part) | SmoothRepresentationsOfLocalGroups SR.2–SR.3; AutomorphicFormsOnReductiveGroups §§2.1–2.4 | yes | yes: induction and Jacquet functors, admissible representations; real foundations through Langlands quotients | unchanged part of the line |
| Layer 4 dependencies | AnalyticNumberTheoryPartI §2.1b; PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 | yes, all five headings | yes: §2.1b has the critical-line cusp decay; the elliptic sections as in the review of the head that added §§4.21–4.22 | only the semicolon is new |

- Change since `6844336`: `README.md` 5 insertions, 5 deletions, all five lines identical to `main`'s (the diff of this README against `main` has no hunk on them); `PROGRESS.md` and `STATUS.md` are `main`'s generated files; `Suggested.lean` unchanged.
- Source locators checked against the text, for §4.14a, whose *Needs:* line changed: 2. [MW89], introduction and Théorème, pp. 605–606 (MW89 lines 23–63; exponents at line 52, the number-field irreducibility at line 62); [Cog04], Lecture 9, pp. 75–76 (Cog04 lines 3434–3473, printed heads 74 and 76 on the neighbouring pages). No other seeded target lies in a changed passage.
- Cross-roadmap citations resolved on the changed lines: 8 rows above, each supplier read at this head.
- Description read against the head, from the live text in full: the AL.0.6.1 sentence, the table row "§0.52, §2.26, §2.27, §4.21, §4.22", the paragraphs on #3027 and on #4628 for this README; none contradicted. #5417 merges with this head without conflict. The description has no summary block. The title's count is the pull request's as a whole and was not recounted here.
- Changes outside roadmap folders of the pull request, against `main`: none (51 folders, all the pull request's own).
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids.

Source independence: changed passages only; 5 changed lines compared, each a supplier citation with no source wording, and §4.14a's statement read beside [MW89] and [Cog04] at its two locators, none shared; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request and its counts (139, 106, 27, 28): each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
