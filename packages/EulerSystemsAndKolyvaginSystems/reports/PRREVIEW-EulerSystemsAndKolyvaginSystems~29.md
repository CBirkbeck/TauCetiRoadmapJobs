# Review of EulerSystemsAndKolyvaginSystems (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. The one change takes the last sentence of §8.41's *Needs:* paragraph, which says that BeilinsonFlach Layer 6 is a consumer and not a prerequisite, and sets it as a paragraph of its own, word for word. I checked that sentence against BeilinsonFlach on `main` (its §§6.1–6.2 need §§8.40–8.41 here, and §8.41 needs nothing from it), re-read §8.41 against KLZ17 §12.3, and resolved its six supplier sections. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review read this same head and had no finding, small correction or format note, so there was nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.41 Euler characteristic `χ(T,Δ⁺) = rank T^(c=−1) − rank T⁻` and its Check (KLZ17 §12.3, printed p. 65) | rank 4 with `rank T^(c=−1) = 2`; `rank T⁺ = 3, 2, 4` | `rank T⁻ = 1, 2, 0`, so `χ = 2−1 = 1`, `2−2 = 0`, `2−0 = 2` | Check's 1 and 0 agree with the formula at `klz17` line 3862 and with BeilinsonFlach §6.1 (`T^(∅)` → 1, `T^(f)` → 0) | none |
| §8.41 divisibility `char ker(H̃² → H²(ℚ_p,𝐓⁺)) ∣ Ind(κ)` (KLZ17 Theorem 12.3.4) | `T⁺ = T`; local image `Λ/(X)` and `Λ/(ϖ,X)` | `T⁺=T`: `T⁻=0`, the local condition is `F_can` (`klz17` line 3804); `Λ/(X)` has divisor `(X)`; `Λ/(ϖ,X)` has height two, divisor 0 | hypotheses (H.0)–(H.5), `κ₁ ≠ 0` and the kernel match `klz17` lines 3837–3841 | none |
| §8.41 Corollary 12.3.5 clause | `χ = 1`, `κ₁ ≠ 0`; `χ = 0` | `χ=1`: H̃¹ torsion-free of rank 1, right side `char(H̃¹/Λκ₁)`; `χ=0`: corollary not applicable, README states it only for `χ=1` | matches `klz17` lines 3865–3872 | none |
| Moved sentence: BeilinsonFlach Layer 6 is a consumer, not a prerequisite | BeilinsonFlach on `main`, *Needs:* of §6.1 and §6.2; §8.41's *Needs:* | both cite EulerSystemsAndKolyvaginSystems §§8.40–8.41; §8.41 names no BeilinsonFlach section; Downstream consumers lists BeilinsonFlach | true; dependency check 0 problems | none |
| Description: "no statement, hypothesis, source locator or Check changes" (this folder) | word-level diff of the folder, `eb02585` against head; heading and layer counts | 0 words added or removed; 224 headings and 9 layers on both sides; `Suggested.lean` unchanged | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.41 | SelmerIwasawaCohomology §2.22a | yes, on `main` | yes: simple local conditions and classical Selmer structures | citation unchanged by the diff |
| 8.41 | SelmerIwasawaCohomology §2.23a | yes | yes: `H²` of Selmer complexes of simple structures, change of conditions | unchanged |
| 8.41 | SelmerIwasawaCohomology §2A.8 | yes | yes: base change of simple conditions | unchanged |
| 8.41 | SelmerIwasawaCohomology §3.12 | yes | yes: Iwasawa duality with the involution and local errors | unchanged |
| 8.41 | ArithmeticGaloisDuality §R02.4.4 | yes | yes: Tate's global Euler characteristic formula is stated in that section | unchanged |
| 8.41 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: characteristic ideals over a noetherian normal UFD | unchanged |

- Source locators checked against the text: 1, the source line of the changed paragraph (KLZ17 §§12.3.1–12.3.5: Hypothesis 12.3.1, Definition 12.3.2, Lemma 12.3.3, Theorem 12.3.4, Corollary 12.3.5, printed pp. 63–65; `klz17` lines 3795–3877). None of the fifteen seeded targets lies in the changed or an affected passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved on `main`: the 6 supplier sections of the table, and BeilinsonFlach §§6.1–6.2.
- Record: 9 layers and 224 headings at the merge base and at this head; none removed, retitled or added; 0 Lean declarations changed. The pull request's other changes all lie in the eight folders it names as its own.
- Overlaps: the 8 other open pull requests that change this roadmap merge cleanly with this one; no cited id is dropped by an open pull request, and this one drops none.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all pass. `Suggested.lean` elaborates with two warnings, both `declaration uses sorry` (lines 102 and 120). The elaborated types of its two theorems were read; the file is unchanged, so no binder comparison changed.
- Title and description against this head: the §8.41 bullet ("BeilinsonFlach §6.1 needs §8.41, not the reverse") is confirmed; the generated merge-order block was not reviewed.
- Downstream use: not run (a review of a change; the headline statements are untouched).

Overlap check: read SelmerIwasawaCohomology (on `main`), HeegnerPointEulerSystems, EulerSystemsCyclotomicMainConjecture and ModularIwasawaMainConjecturesPartII; nothing shared that the change touches. The Greenberg-condition Kolyvagin bound of KLZ17 §12.3 is owned by §8.41 here and consumed by BeilinsonFlach Layer 6.

Source independence: changed passages only; 1 passage (the moved sentence, the roadmap's own and unchanged in wording) compared with 1 source (KLZ17 §12.3), none shared; largest share Rubin, *Euler Systems* (not re-counted this round; the diff adds no locator); contents not compared, since no layer is added, removed or reordered.

Research link: §8.41 is the Kolyvagin-system bound for Greenberg local conditions of Kings–Loeffler–Zerbes (2017, §12.3), built on Mazur–Rubin (2004, §5.3); BeilinsonFlach Layer 6 applies it to the Rankin–Selberg Iwasawa divisibilities of KLZ17 §11. Rests on the README's §8.41 and Downstream consumers and on the KLZ17 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
