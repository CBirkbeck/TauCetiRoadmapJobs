# Review of EulerSystemsAndKolyvaginSystems (pull request #4458 at 4cdc0a8)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `14ff4c5` (0 lines), so this round reads the pull request's title and description against the head. Every sentence of the description about this roadmap holds at the head (§§8.40–8.41, the `(H.4a)` requirement at `p=3`, no dyadic Selmer bound), with one omission carried from the previous review. Accepted, with no finding; one small correction and two format notes, none blocking. One licence point and one untested source are left for the human reviewers, as before.

## C01 — The description does not say that the pull request adds the Conventions paragraph and the §4.10 Hom-vanishing branch

The description's only words on §4.10 are still "EulerSystemsAndKolyvaginSystems §4.10 no longer adds unnecessary absolute irreducibility to its Hom-vanishing alternative", and it names §§8.40–8.41 as what this roadmap gains. A reader takes the alternative to be text already on `main`. It is not: against `main` this pull request adds the Conventions paragraph "Alternative proof hypotheses" (line 33) and, in §4.10 (lines 2875–2877), the whole Hom-vanishing branch with its Checks, a simultaneous-selection statement at every prime including `p=2`.

Text that would be right, added to the paragraph on §§8.40–8.41: "EulerSystemsAndKolyvaginSystems also gains a Conventions paragraph keeping the Rubin and Mazur–Rubin hypothesis branches apart, and in §4.10 a Hom-vanishing alternative to `p>2` for the simultaneous selection (under `Hyp(K,T)`, any prime); no dyadic Selmer bound follows from it."

## N01 — Two formulas of §8.41's Checks are outside code spans

In the Checks of §8.41 (line 5775), "χ=0" and "(X)" are bare beside `χ=1` and `Λ/(X)` in the same sentence.

## N02 — §1.12 (line 989) refers to a counterexample by a label that points nowhere

"the counterexample in arbitrary-subquotient counterexample" names nothing a reader can find; name the section that holds it.

## Previous findings

The previous review had no finding (R-numbered); its small correction and format notes are accounted for here.

- C01 — not repaired: the description still reads "§4.10 no longer adds unnecessary absolute irreducibility to its Hom-vanishing alternative" and does not say the branch and the Conventions paragraph are new; written again as C01.
- N01 — not repaired (folder unchanged): "`rank(T⁺)=2` gives χ=0 … its characteristic factor (X)", line 5775; written again as N01.
- N02 — not repaired (folder unchanged): "excluded by the counterexample in arbitrary-subquotient counterexample", line 989; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: §8.40 is KLZ Proposition 12.2.3's descent "without a residual quotient-invariant assumption" | klz17 line 3746 against README §8.40 | Source hypothesis: MR04 Appendix A only; README: "Require no hypothesis `H⁰(ℚ_p,T⁻/ϖT⁻)=0`"; map `ES(T,𝒦,P;Δ⁺) → KS‾(𝐓,Δ⁺_Λ,P)` on both sides | description true | none |
| Description: Theorem 12.3.4 / Corollary 12.3.5 "with the local H² correction" (§8.41) | klz17 lines 3795, 3837–3841, 3865–3872 | Both sides: `(H.0)–(H.5)`, `H⁰(ℚ_(p,∞),T⁻)=0`, `κ₁≠0`; divisor is `char ker(H̃² → H²(ℚ_p,𝐓⁺))`, not `char H̃²` | description true | none |
| §8.41 Euler characteristic `χ = rank T^(c=−1) − rank T⁻` | rank 4 with two `−1` eigenvectors; `T=ℤ_p(1)⊗ρ⁻¹`, `T⁺=T` | `rank T⁺=3`: `2−1=1`; `rank T⁺=2`: `2−2=0`; `ρ` even: `c=−1`, `1−0=1`; `ρ` odd: `0−0=0`; both as §1.18 | true; klz17 line 3862 | none |
| Description: "odd-prime Selmer targets require the actual Mazur–Rubin hypotheses, including (H.4a) at p=3" | §8.40 first paragraph against §1.12 (line 948) | `(H.4b)` is `p>4`: fails at `p=3`, so `(H.4)` at 3 is `(H.4a)`; klz17 §12.1 fixes `p≥5` (line 3702), README states the `p=3` case as a target to prove | description true | none |
| Description: "No dyadic Euler-system Selmer bound is asserted" | §4.17(a), §§8.40–8.41, Conventions line 33 | §4.17(a): "If `p > 2`"; §8.40: "Let p be odd"; line 33: does not "extend §§8.40–8.41 beyond their odd-prime domain" | description true | none |
| Description's dependency graph `EulerSystemsAndKolyvaginSystems 8.40–8.41 → BeilinsonFlach` | *Needs:* lines of §§8.40–8.41; BeilinsonFlach README lines 489, 496, 519 | §8.41: BeilinsonFlach "is a consumer, not a prerequisite"; BeilinsonFlach cites §§8.40–8.41 as supplier; no edge back | one direction | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `14ff4c5`.

- Source locators checked against the text: 5 in klz17 (§12.1 setup, Proposition 12.2.3, Remark 12.2.4, Hypothesis 12.3.1, Theorem 12.3.4 and Corollary 12.3.5), all where the README and the description put them. The folder changed by 0 lines, so the seeded sample falls in no changed passage.
- Sections of this README resolved for the description's sentences: §1.12 (line 946), §4.10 (lines 2873–2885), §4.17 (line 3110), §4.20 (line 3202), §8.17 (line 4987), §8.19 (line 5091), §§8.40–8.41.
- Cross-roadmap citations: no citation of this README is found nowhere on `main` or at the open heads; no id it cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id.
- Record: against the merge base (`e13c39f`) no layer or item removed, retitled or renumbered; 76 lines changed (72 added, 4 removed); headings added: 8.40, 8.41, the `klz17` reference entry; no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Automatic checks at this head: all pass. Outside the folder, the only file changed since `14ff4c5` is `TauCetiRoadmap/PadicFamilies/README.md`, one of the pull request's own four folders; its change does not mention this roadmap. Against `main` nothing outside the four folders changes.
- Elaboration of `Suggested.lean` (unchanged): two warnings, both `declaration uses sorry` (102:8, 120:8).
- Title and description against the head: the title does not name this roadmap, the description does (§§8.40–8.41, §4.10, "four-directory scope"); no sentence about this folder is contradicted; one omission, C01.
- Nine other open pull requests change this roadmap; each merges cleanly with this one.

Overlap check: read HeegnerPointEulerSystems, SelmerIwasawaCohomology, EulerSystemsCyclotomicMainConjecture (and ModularIwasawaMainConjecturesPartII by search), as in the previous review; nothing shared.

Source independence: changed passages only; the folder has no changed passage, 0 passages compared. Rubin, Euler Systems, the source with the largest share of locators, is not legally readable here. Arrangement not compared (no layer added, removed or reordered).

Research link: Sections 8.40–8.41 are the Greenberg-condition refinement of Mazur–Rubin (2004) proved in Kings–Loeffler–Zerbes (2017), §12, which those authors use for their Rankin–Selberg Iwasawa divisibility and Bloch–Kato vanishing (their Theorems 11.4.3, 11.6.4). Rests on klz17, read, and the README's References.

## Not verifiable

- Rubin, Euler Systems, Chapter V, Lemmas 2.1 and 2.3: the sources service finds no legal copy (the host the README links is in no licence class). The §4.10 branch was checked by computation in the previous review, not against the text.
- Mazur–Rubin 2004 (the memoir), §3.5 and Proposition 3.6.1: paywalled, and the copy the README links is on a third party's page; `(H.4a)` was checked against §1.12 of this README only.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, §§1.12, 4.20, 8.5, 8.18, 8.19 (text already on `main`): the Mazur–Rubin "Kolyvagin systems" links point to a copy on a third party's institutional page, not an author's page or the publisher.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators and the one §4.10 cites, could not be read legally (its linked host is unclassified); the §4.10 branch was verified by computation, not against the text.
