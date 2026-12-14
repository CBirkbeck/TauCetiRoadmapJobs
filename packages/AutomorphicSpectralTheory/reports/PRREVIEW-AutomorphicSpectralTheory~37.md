# Review of AutomorphicSpectralTheory (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `7ca2867`, with the title and description read against this head: no finding. The change takes the repair offered for the previous small correction: three lines now write `§AL.0.6.1`, and one contract sentence cites AnalyticNumberTheoryPartI §2.3a for the comparison with LFunctions Layers 5–6. Both citations resolve and state what is used, and the description's sentence on the single conflict with #3027 is true again. No small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `7ca2867` had no finding.

The other remarks of that review:

- C01 — repaired: lines 987, 3369 and 3899 write "AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (Curve additive analysis)", and line 3899 "AnalyticNumberTheoryPartI §2.3a supplies the algebraic Hecke comparison with LFunctions Layers 5–6"; a trial merge with #3027's head gives one conflict, the Layer 4 dependencies.
- N01, N02 — not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract sentence, line 3899: AnalyticNumberTheoryPartI §2.3a supplies the comparison with LFunctions Layers 5–6 | `K=ℚ`, `ω=1`; `ω=χ₄` (odd, conductor 4) | `ω=1`: `A=1`, `Λ_H=Γ_ℝ(s)ζ(s)`, `W=1`, poles 0 and 1. `χ₄`: `A=4`, factor `Γ_ℝ(s+1)`, `W=τ(χ₄)/(i√4)=2i/2i=1`, entire; equals the Check of §1.15c | agree | none |
| §1.10a, line 987: adeles, residue characters and discrete cocompact quotient from §AL.0.6.1; `vol(F\𝔸_F)=q^(g−1)` | `X=ℙ¹`, `g=0`, `ω=dt` | §AL.0.6.1: quotient volume `q^(g−1)=q^(−1)`; conductor-degree sum `2g−2=−2`, divisor of `dt` is `−2∞`; §1.10a: `q^(g−1)=q^(−1)` | agree | none |
| §6.24, line 3369: a degree-one line bundle from the degree-surjectivity and Picard comparison of §AL.0.6.1; `m_{r,d+r}=m_{r,d}` | `r=1`; uniformizer idele at a point of degree `d` | §AL.0.6.1: `C_K/∏O_v^×≅Pic(X)` respecting degree, uniformizer idele ↦ `[v]` of degree `d`, degree map surjective; `r=1`: twist shifts degree by 1, `m_{1,d+1}=m_{1,d}=|Pic⁰|/(q−1)` | agree | none |
| Description: "§§1.10a and 6.24 and the supplier contracts cite … AL.0.6.1 … in place of AL.3.10.1 …; it maps AL.1.5.3 to AnalyticNumberTheoryPartI §2.3a, which one contract sentence cites in its place" | occurrences at head; the supplier's list of identifiers | head: `§AL.0.6.1` on lines 987, 999, 3369, 3398, 3899; AL.3.10.1 on none; §2.3a in the contract paragraph once; supplier lists "AL.3.10.1 → AL.0.6.1" and "AL.1.5.3 …: AnalyticNumberTheoryPartI §2.3a" | true | none |
| Description: the Layer 4 dependencies are the only conflict with #3027 in this README; two PseudodifferentialOperators rows merge | trial merge with #3027 at `a51df65`, base `66d1f26` | 1 conflicting hunk, in the Layer 4 dependencies; rows §6.1 and §§5.2, 5.3, 6.2, 7.1 both present, no conflict there | true | none |
| Description: unit list §0.52, §2.26, §2.27, §4.21, §4.22; no heading or declaration removed | headings and diffstat against `main` | 5 headings added, 0 removed; 8 layers kept; `README.md` only, 116 insertions and 10 deletions; `Suggested.lean` unchanged | true | none |

The rows for the untouched statements stand as in the previous review, of `7ca2867`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.10a | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes, heading "AL.0.6.1 Curve additive analysis" at this head and on `main` | yes: completion-valued adeles, residue characters, discrete cocompact diagonal, volume `q^(g−1)` | section sign added only |
| §6.24 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: degree-surjectivity and `Pic(X)` comparison respecting degree | section sign added only |
| Exact supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: annihilator, conductor and Poisson statements are in its API paragraph | section sign added only |
| Exact supplier contracts | AnalyticNumberTheoryPartI §2.3a | yes, on `main` | yes: its fifth bullet identifies `Λ_H` with the Layer 5 primitive completion and the Layer 6 balanced completion, same root number | AnalyticNumberTheoryPartI is on `main` and already a supplier (§§1.25–1.26) |

- Change since `7ca2867`: 6 lines of `README.md` (3 replaced); `Suggested.lean` identical.
- Seeded sample: no target lies in a changed passage; no source locator was re-read this round.
- Cross-roadmap citations resolved: 4 (table above), each opened at this head and on `main`.
- Description read from the live text: every sentence naming this roadmap (the AL.0.6.1 sentence, the unit list, the first-time-supplier line, the paragraphs on #3027 and #4628, the merge-order line, the consumer sentences). None contradicted. The description has no summary block. The title's count is the pull request's as a whole and was not recounted.
- Trial merges of this README: `main` (`72435ad`) 0 conflicts; #5417 at `0cf3975` 0 conflicts; #3027 at `a51df65` 1 conflict.
- Changes outside the roadmap folders of the pull request, against `main`: none.
- Dependency check: `depcheck: 24 roadmaps, 114 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids.

Source independence: changed passages only; 3 changed lines compared with 0 sources (they change a section sign and one supplier clause and cite no source); largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request and its counts (149, 106, 27, 28): each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces. Run by hand, the check for changes outside the folder lists the pull request's own other roadmap folders; they are its own and each has its review.

## Source issues

- none

## For the human reviewers

- none
