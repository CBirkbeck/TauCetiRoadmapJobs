# Review of HodgeClassesForJacquetLanglands (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `a7a9df2`: the five citations of PadicPeriodRings §§1.7–1.9 for Tate's calculation of `H¹(G_K, ℂ_p)` now read §1.9, as the previous review's format note offered. I read §1.9 at this head against §9.3, the only statement that uses it: it states the calculation for finite `K/ℚ_p`, the generality §9.3 needs, and its own *Needs:* line carries §§1.6 and 1.8, so nothing is lost by the narrowing. No finding, no small correction, no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

- The previous report (of `a7a9df2`) had no finding. Its format note N01 is applied: README lines 2227, 2237, 2289, 2702 and 3104 now cite "PadicPeriodRings §1.9"; no other citation of that roadmap remains in the README.
- Its question about an order against #4628 and #4629 is answered by the description at this head, which asks that this renumbering land first and the overlapping pull requests rebase onto main; the computed conflicts with those two lie in other roadmaps' files, not in this folder.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / source side | Result |
| --- | --- | --- | --- | --- |
| §9.3, `v ∣ ℓ`: the extension by `c` is de Rham iff `c` is unramified (cites PadicPeriodRings §1.9) | `K/ℚ_ℓ` of degree `n`; `n = 1`; `c = log χ`; `c` unramified | kernel of `Hom(G_K, ℚ_ℓ) → H¹(G_K, ℂ_ℓ)` is the unramified line | `dim Hom(K^×, ℚ_ℓ) = n + 1`; `dim_{ℚ_ℓ} K·log χ = n`; kernel `(n+1) − n = 1`; `n = 1`: `2 − 1 = 1`; `log χ(I_{ℚ_ℓ}) = ℓℤ_ℓ ≠ 0` (ℓ odd) | agrees |
| Citation "PadicPeriodRings §1.9 (`H¹(G_K, ℂ_p)` is spanned by `log χ`)" | `i = 0` and `i ≠ 0` in §1.9 at this head | one-dimensional over `K` on `log χ` | §1.9: `H¹(G_K, ℂ_p(i))` is `K·log χ` for `i = 0`, `0` for `i ≠ 0`, `K/ℚ_p` finite, norm topology, continuous cochains | agrees; same generality as §9.3 |
| §9.3, `v ∤ ℓ`: every continuous `c` is unramified | residue characteristic `p ≠ ℓ` | `𝒪_v^×` has no nonzero continuous map to `ℚ_ℓ` | `𝒪_v^×` = finite × pro-`p`; image in `ℚ_ℓ` is compact, torsion-free and pro-`p`, so `0` | agrees |

The rows of the previous review, of `a7a9df2`, stand for the untouched statements.

- Source locators checked against the text: 1, the passage carrying the changed citation: IP23, Remark 11.10 (IP23 lines 4133–4148), printed page 90 read from the running head (IP23 line 4114); it gives `H¹_g(k_v, ℚ_ℓ) = Hom(k_v^×/𝔬_v^×, ℚ_ℓ)` for `v ∣ ℓ` and `H¹_f = H¹` for `v ∤ ℓ`, as §9.3 says. None of the fifteen seeded-sample targets (§§0.5–10.4) lies in or depends on the changed lines; they were not reread.
- Library declarations opened: none; the diff changes no Lean and no library citation.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.9 (heading "Tate cohomology and the cyclotomic Banach calculation", in Layer 1; its *Needs:* lists §§0.1–0.2, 0.4, 0.6, 1.1–1.2, 1.6, 1.8). The changes to PadicPeriodRings and PadicHodgeTheory since `a7a9df2` touch their §§4.3, 5.1, 5.2 and 2.5, none of which this README cites for §9.3.
- Record: the diff changes no heading, layer or Lean declaration; the folder's whole change against the base is these 10 lines of one file.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 50 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 76, 87, 101) and nothing else; the file is unchanged from the base, so the one-tactic probe was not rerun.
- Pull request text: the title and description concern PadicPeriodRings; "narrowed dependencies to the sections actually consumed" covers this folder's change, and no sentence is contradicted by this folder at the head. Changes outside the folder all lie in roadmap folders the pull request owns.
- Unresolved-name leads (eight backticked names): unchanged from the previous review; `IsExteriorStar.map_similitude` is declared in `Suggested.lean`, the other seven are proposed names of ShimuraVarieties sections in untouched text.

Overlap check: read MetaplecticAutomorphicForms, ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII (the closest-roadmap lists are unchanged and the list by results is empty) and PadicPeriodRings at this head; nothing shared by the changed passages: Tate's calculation is owned by PadicPeriodRings §1.9 and cited, not restated.

Source independence: changed passages only; 1 passage compared with 1 source (§9.3 with IP23 lines 4133–4148), none shared; largest share IP23, about 120 of the README's locators; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem produces a Hodge class realising the correspondence on products of quaternionic Shimura varieties; §9.3 is the local step of its Remark 11.10. Rests on the README's summary and IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
