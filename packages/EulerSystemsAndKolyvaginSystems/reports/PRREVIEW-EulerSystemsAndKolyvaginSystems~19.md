# Review of EulerSystemsAndKolyvaginSystems (pull request #4458 at b1a7249)

**Verdict:** accepted

**Summary.** An incremental re-review of the 107 lines changed since `c874316`, all in §§8.40–8.41 and the reference entry of `README.md`. The four small corrections of the previous review are repaired, and the repairs are mathematically right: the new paragraph on `p = 3` agrees with §1.12 and with the source's §12.1, and the bound applied at height-one primes is now §4.20(b), whose torsion-free hypothesis the saturated condition does supply. Accepted, with no finding and no small correction; two format notes carried from the previous review, neither blocking, and one licence point already on `main` left for the human reviewers.

## N01 — Sections 8.40 and 8.41 still set most of their mathematics outside code spans

The lines are now unwrapped and a dozen formulas are in code spans (`T⁺⊂T`, `Q_n=(X^n+ϖ)`, `Λ/(ϖ,X)`), but the same sections still write "H⁰(ℚ_p,T⁻/ϖT⁻)", "H²(ℚ_p,𝐓⁺)[I]", "κ∈KS‾(𝐓,Δ⁺_Λ,P)" and, in the new opening paragraph of 8.40, "(H.4a)", "(H.4b)" and "p≥5" as bare text, where §1.12 and the rest of the README use backticks.

## N02 — Untouched text: `README.md`, §1.12 (line 987), a reference by label

"the counterexample in arbitrary-subquotient counterexample" still points at nothing a reader can find. The change does not touch it; it is for a separate pull request.

## Previous findings

The previous review had no finding (R-numbered); its small corrections and format notes are accounted for here.

- C01 — repaired: the reference entry reads "Appendix 12, pp.61–65"; Corollary 12.3.5 is on the page printed 65 (klz17 lines 3859–3877).
- C02 — repaired: 8.40 opens "KLZ17 §12 fixes p≥5. This target includes p=3: prove that the descent argument uses only p odd and the applicable Mazur–Rubin hypotheses of §1.12, verifying (H.4a) at p=3".
- C03 — repaired: "Apply the DVR Kolyvagin bound of §4.20(b) to the height-one comparisons", and the `*Needs:*` line has "§4.20(b)'s DVR Kolyvagin bound".
- C04 — repaired: the two `*Needs:*` lines name ArithmeticGaloisDuality §§D7.3, R02.1.2, R02.4.4, SelmerIwasawaCohomology §§2.22a, 2.23a, 2A.8, 3.12 and PadicMeasuresIwasawaAlgebras §4.6; each exists on `main` with that subject.
- N01 — partly repaired: lines unwrapped, some formulas in code spans; written again as N01.
- N02 — not repaired (untouched text); written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 8.40, new paragraph: "KLZ17 §12 fixes p≥5" | source §12.1 (klz17 line 3702) | source fixes a prime `p ≥ 5` at the start of the section | agrees | none |
| 8.40, new paragraph: "(H.4b) means p>4 and gives no small-prime extension" | §1.12 (line 946); `p = 3`, `p = 5` | §1.12: `(H.4)` is `(H.4a)` or `(H.4b) p > 4`; `p=3`: `3 > 4` false, so only `(H.4a)`; `p=5`: `(H.4b)` holds | true | none |
| 8.40 at `p = 3`: hypotheses of the descent | §8.17 (line 4983) | §8.17 carries only cyclic `T/(Fr_ℓ−1)T`, injective `Fr_ℓ^{p^k}−1`, tower in `𝒦`; no `(H.4)`; "whenever (H.4) is invoked" is then conditional, not vacuous in 8.41 | consistent | none |
| 8.41 at `p = 3`: "(H.0)–(H.5) of §1.12" | `p = 3`, `T̄ ≅ T̄^*` | `(H.4)` reduces to `(H.4a)`; self-dual residual `T̄` at `p=3` fails it, as §1.13's Check (line 1065) says; statement then makes no claim | consistent | none |
| 8.40, new paragraph: `p = 2` not inferred | §8.12 Check (line 4862) | `O=W(𝔽₄)`, cubic `ρ`: `(H.4a)` fails over `𝔽₂`; README asserts nothing dyadic here | true (a non-claim) | none |
| 8.41: "DVR Kolyvagin bound of §4.20(b)" | §4.20 (line 3198), source proof of Thm 12.3.4 (klz17 3847–3850) | §4.20(b) is Mazur–Rubin Thm 5.2.2 (DVR, `(H.0)`–`(H.5)`, torsion-free local quotients); the source applies that theorem to `𝐓⊗S_Q` | agrees | none |
| 8.41: "saturated local condition supplies the torsion-free local quotients" | `v = p`; `v ≠ p` | `v=p`: `H¹/ker` embeds in `H¹(ℚ_p,𝐓⁻⊗Frac S_Q)`, a `Frac(S_Q)`-vector space, so torsion-free; `v≠p`: quotient embeds in `H¹(I_v, ·⊗Frac)`, torsion-free | true | none |
| 8.41: `S_Q` a DVR for §4.20(b) | `Q ≠ ϖΛ` normal; `Q_n=(X^n+ϖ)` | `Λ/Q` normal, one-dimensional local ⇒ DVR; `X^n+ϖ` Eisenstein ⇒ `Λ/Q_n = O[ϖ^{1/n}]`-type DVR | true | none |
| 8.40 `*Needs:*`: ArithmeticGaloisDuality §§D7.3, R02.1.2 | supplier on `main` | D7.3 (line 4762) contains "Compact Shapiro and projection formulas" (line 4998); R02.1.2 "Continuous cochains into inverse limits" (line 164) | resolve | none |
| 8.41 `*Needs:*`: SIC §§2.22a, 2.23a, 2A.8, 3.12; AGD §R02.4.4; PMIA §4.6 | suppliers on `main` | headings at SIC lines 812, 895, 1606, 1985; AGD line 3087 (Euler characteristic); PMIA line 2488 (Characteristic ideals) | resolve | none |
| klz17 reference: pp. 61–65 | page markers and printed foot numbers | §12 opens on printed p. 61 (klz17 3698–3700); Cor. 12.3.5 on printed p. 65 (3859–3877) | agrees | none |

The rows of the previous review for the untouched statements of §§8.40–8.41 (the local condition, the embedding of inverse limits, the exceptional set, the cokernel bounds, the divisibility, the Euler-characteristic identity, Corollary 12.3.5, the Checks) stand as in the previous review, of `c874316`: the diff only rejoins their lines and adds code spans.

- Source locators checked against the text: 3 in klz17 v6 (§12.1 setup, proof of Theorem 12.3.4, the page of Corollary 12.3.5), all correct.
- Seeded sample: none of the fifteen targets lies in a changed passage or is cited by one (the change cites §§1.12, 4.20(b), 8.17, which were read: rows above).
- Sections of this README resolved for the changed sentences: §§1.12, 1.13, 4.20(b), 8.12, 8.17, 8.19, present with the subjects assumed.
- Cross-roadmap citations resolved on `main` (`da3881e`): 9 (ArithmeticGaloisDuality D7.3, R02.1.2, R02.4.4; SelmerIwasawaCohomology 2.22a, 2.23a, 2A.8, 3.12, and 2.5, 2.8, 3.1–3.2 unchanged; PadicMeasuresIwasawaAlgebras 4.6). BeilinsonFlach §§6.1–6.2 (this pull request) cite §§8.40–8.41 as a consumer; its hypotheses lie inside the range stated here.
- Record: no layer or item removed, retitled or renumbered against the merge base; headings added: 8.40, 8.41 and the reference entry, as before.
- Dependency check: `depcheck: 48 roadmaps, 212 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Automatic checks at this head: all pass. No file changed outside the four folders the pull request owns.
- Elaboration of `Suggested.lean` (unchanged since `c874316`): two warnings, both `declaration uses sorry` (102:8, 120:8). No Lean statement is changed; §§8.40–8.41 are not statable at the pins (no Selmer-complex or Kolyvagin-system carrier) and nothing is stated in their place.
- Title and description against the head: the paragraph on §§8.40–8.41 and the sentence "the odd-prime Selmer targets require the actual Mazur–Rubin hypotheses, including (H.4a) at p=3" agree with the head; "No dyadic Euler-system Selmer bound is asserted" agrees with 8.40's new paragraph; no correction.

Overlap check: read HeegnerPointEulerSystems, SelmerIwasawaCohomology, EulerSystemsCyclotomicMainConjecture (and ModularIwasawaMainConjecturesPartII by search); nothing shared. Greenberg's local condition and simple Selmer structures stay with SelmerIwasawaCohomology §§2.8, 2.22a–2.23a and are cited. No id this README cites is dropped by an open pull request and none is defined only by an open revision. Four open pull requests conflict with this one, in `TauCetiRoadmap/PadicFamilies/README.md` only, not in this folder.

Source independence: changed passages only; 3 passages compared with 1 source (klz17 §12.1 and the proof of Theorem 12.3.4), none shared; largest share Rubin, Euler Systems, cited by no changed sentence and not opened; arrangement not compared (no layer added, removed or reordered).

Research link: Sections 8.40–8.41 are the Greenberg-condition refinement of Mazur–Rubin (2004) proved in Kings–Loeffler–Zerbes (2017), §12, which those authors use for their Rankin–Selberg Iwasawa divisibility and Bloch–Kato vanishing (their Theorems 11.4.3, 11.6.4). Rests on klz17, read, and the README's References.

## Not verifiable

- Mazur–Rubin 2004 (the memoir): §3.5, Theorems 5.2.2, 5.3.3, 5.3.10 and Appendix A, which 8.40–8.41 rely on through §§1.12, 4.20, 8.17 and 8.30, were not read: the memoir is paywalled and the copy the README links is on a third party's page. In particular the claim that the descent uses `(H.4)` nowhere that `(H.4a)` cannot replace at `p = 3` is a target to prove in 8.40, and was checked only against klz17's account and §8.17's statement.
- Rubin, Euler Systems, Chapter 4, used inside the source's proof of Proposition 12.2.3: not opened; the README cites it only through §§3.9a and 3.15.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, §§1.12, 4.20, 8.5, 8.18, 8.19 (text already on `main`, cited by the new sections): the Mazur–Rubin "Kolyvagin systems" links point to a copy on a third party's institutional page, not an author's page or the publisher.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators, is cited by no changed sentence and was not opened; Mazur–Rubin 2004 could not be read legally, so the imported steps of 8.40–8.41 rest on klz17's account of them.
