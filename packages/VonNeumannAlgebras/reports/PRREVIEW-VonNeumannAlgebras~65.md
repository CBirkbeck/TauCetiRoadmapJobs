# Review of VonNeumannAlgebras (pull request #4396 at ff1fe6b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `e24b4c3` (0 lines), so this round read the pull request's title and description against the head and against the two open pull requests the description compares it with. Every sentence of the title, the opening paragraph and the VonNeumannAlgebras entry holds at this head, including the new comparison with #4628 and #4629 (fourteen differing passages, the same ids and subjects). Accepted, with no finding; two small corrections carried from the previous review, both on text this pull request does not touch, and no format note. Nothing is left for the human reviewers to decide.

## C01 — Untouched text: README, §§11.2 and 11.12 name no source

§11.12 states Fourier inversion, Plancherel and Pontryagin duality (lines 3844–3866), and neither its text nor its *Needs:* gives a locator. The References cite Rudin, *Fourier Analysis on Groups*, §§1.5–1.7 (line 5632), for exactly these theorems, so that locator could be cited in the section. §11.2, on tensor products of weights (lines 3394–3407), names no source either. Both sections read this way on `main`, so this is for a separate pull request.

## C02 — Untouched text: README, V8 (line 2347) and Exact supplier contracts, "From Tau Ceti" (line 5316), name a lemma the pinned Tau Ceti does not have

Both places name `ContinuousOn.aestronglyMeasurable_of_measure_ne_top` in `TauCeti/MeasureTheory/Function/StronglyMeasurable/InnerRegular.lean`. At the pin that file declares `ContinuousOn.aestronglyMeasurable_of_sigmaFinite` (a.e. strong measurability on a measurable set whose restricted measure is σ-finite, which covers sets of finite measure), and the cited name occurs nowhere in the pinned Tau Ceti or Mathlib; a reader who searches for it finds nothing. Replace the name in both places. For a separate pull request.

## Previous findings

The previous review, of `e24b4c3`, had no finding (no R-numbered remark); its three small corrections stand as follows.

- C01 (§§11.2 and 11.12 name no source) — not repaired: untouched text, unchanged at this head; written again as C01, not asked of this pull request.
- C02 (a Tau Ceti lemma name the pin lacks) — not repaired: lines 2347 and 5316 unchanged; written again as C02, not asked of this pull request.
- C03 (the description did not name #4628 and #4629 for this folder) — repaired: the entry now says they "make no change of their own in this folder" and "differ from this head in fourteen passages", which the comparison below confirms.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Description: "fourteen passages of §§11.2–11.4, 11.9, 11.14–11.17 and 13.2 and of the References" | README at this head against the heads of #4628 (`f5fdcf5`) and #4629 (`1a9bcd5`) | 14 hunks each: §11.2 1, §11.3 1, §11.4 1, §11.9 1, §11.14 2, §11.15 2, §11.16 2, §11.17 1, §13.2 1, References 2; total 14. The two heads agree with each other in this file | holds | none |
| Description: #4628 and #4629 "make no change of their own in this folder"; second to merge keeps this head's text | folder at each head against its merge base with this head (`9a9ee1c`); trial merges | 0 changed lines in the folder for both; trial merge of each takes this head's README with no conflict in the folder | holds | none |
| Description: "Layer 1 → §§1.1–1.3, Layer 11 → §§11.1–11.17, with the `V11.*` labels kept inside §11.11"; 102 sections, 18 layers | heading count; label lines; the entries' arithmetic | 3 + 17 = 20 headings added, 0 removed; three `V11.` labels at lines 3764, 3790, 3811, inside §11.11 (3745–3843). 21+23+5+29+20+4 = 102; 3+5+7+2+1 = 18 | holds | none |
| §11.9, "`0∈S(M)` iff type III", with the need of §11.7 the description names | B(H) with Tr; R_λ at λ=½ | Tr: Δ=1, S(B(H))={1}, 0∉S, semifinite. R_½: S={0}∪2^ℤ∋0, type III. §11.7 needs §§11.6, 11.4, 11.1: no return to §11.9 | holds; no cycle | none |
| §11.16, periodic weight with "`σ_(T₀)=id`, `T₀=−2π/logλ`" and a properly infinite factor as centralizer | λ=½; Powers state as the wrong model | T₀=2π/log 2≈9.065>0; λ^(iT₀)=exp(iT₀ log λ)=exp(−2πi)=1; generator of T(R_λ)=(2π/log λ)ℤ up to sign. Powers state: period T₀ but centralizer II₁, excluded | holds | none |
| §11.14, dual operator-valued weight, placed after §§11.4 and 11.13 as the description says | G=ℤ/2 acting trivially on M=ℂ | dual group ℤ/2 with mass ½ per point: T(a+bλ)=½[(a+bλ)+(a−bλ)]=a, T(1)=1, values in M | holds | none |
| §11.17, `ψ⊗Tr`, with the need of §11.2 the description names | ψ on P, Tr on B(ℓ²) | σ^(ψ⊗Tr)=σ^ψ⊗id, so the centralizer contains 1⊗B(ℓ²): properly infinite. §11.2 needs §11.1, Layers 2 and 6 only | holds; no cycle | none |

The rows for the statements this round did not touch stand as in the previous review, of `e24b4c3`.

No section of the folder changed since `e24b4c3`, so there is no changed section citing another roadmap and the table of supplier citations has no row; the eight citations resolved in the previous review are unchanged, and no id this README cites is dropped by an open pull request.

- The pull request's text: the title, the opening and closing paragraphs as far as they concern this folder, and all ten sentences of the VonNeumannAlgebras entry read against the head; none contradicted, no change of the folder left unstated (0 Lean declarations changed, no layer removed or retitled, §13.2 identical to `main`).
- Source locators checked against the text: 0 new this round (no changed passage); the 19 of the previous review stand.
- Library declarations opened at the pin (1): Tau Ceti `ContinuousOn.aestronglyMeasurable_of_sigmaFinite` (`TauCeti/MeasureTheory/Function/StronglyMeasurable/InnerRegular.lean`), for C02.
- Other open pull requests changing this folder: #3027, #4186 and #5417; trial merges with this head leave `TauCetiRoadmap/VonNeumannAlgebras/README.md` without conflict in all three (the conflicts of #3027 and #4186 lie in other files).
- Changes outside the pull request's five folders: none.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. The file is unchanged by this pull request, so the one-tactic probe and the `#check` comparison were not repeated.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and OperatorAlgebraDynamics (on `main`; the open list names AmenableTracesOnCStarAlgebras as carried by other pull requests, and the results list is empty); nothing shared with the change. OperatorAlgebraDynamics D4 consumes the harmonic analysis of §§11.11–11.12, which is owned here.

Source independence: changed passages only; the folder has no changed passage since `e24b4c3`, so 0 passages were compared this round, and the previous comparison stands (28 passages with 3 sources, hiai-lectures, rieffel-van-daele-1977 and connes-feldman-weiss, none shared; largest share of the README's locators anantharaman-popa, about 48 mentions by a pattern count). No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 11 states the weight theory, Connes's invariants S and T (Connes 1973) and the flow of weights (Connes–Takesaki 1977), on which Layer 13's classification of injective factors (Connes; Haagerup 1987, 2016) rests. This rests on the README's Summary and References and on Hiai's lectures, §§9–10.

## Not verifiable

- The seeded sample (§§1.1–1.3, 11.1, 11.3, 11.5, 11.7–11.9, 11.12–11.14, 11.16, 11.17, 13.1) falls in no changed passage, so its source locators were not read again this round.
- Takesaki, *Theory of Operator Algebras II*, Haagerup 1979, Connes–Takesaki 1977, Connes 1973, Araki–Woods 1968 and Sakai: no legal copy read, as in the previous review; cited by locator.
- The description's sentences on the other four folders and its counts of goal items (3,595 and 1,080) belong to the reviews of those folders and to the goal files, and were not checked here beyond the arithmetic of the 102 sections and 18 layers.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's own four other roadmap folders (EllipticCurves, QuadraticFormInvariants, ReductiveGroups, ZerosOfLFunctions) as changes outside this folder that are not supplier additions; they are this pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
