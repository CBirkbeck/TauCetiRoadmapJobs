# Review of EulerSystemsAndKolyvaginSystems (pull request #4458 at c874316)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 131 changed lines since `1da5466`. The two new targets, 8.40 (Euler-to-Kolyvagin descent with a Greenberg condition) and 8.41 (the bound with the local `H²` correction), were read against Kings–Loeffler–Zerbes, arXiv:1503.02888v6, §12, statement by statement, and their Checks were recomputed; the sections of this README and of the suppliers that they cite were resolved. Accepted, with no finding: the statements agree with the source and with the rest of the roadmap. There are four small corrections (a page range, a prime hypothesis wider than the source's, a pointer to the wrong layer, suppliers cited without a section) and two format notes, none blocking; one licence point already on `main` is left for the human reviewers.

## C01 — The reference entry gives pp. 61–64, but Corollary 12.3.5, which it names, is on p. 65

In the entry under "klz17" in the References (line 6130), "Appendix 12, pp.61–64, especially Proposition 12.2.3, Lemma 12.3.3, Theorem 12.3.4 and Corollary 12.3.5". In v6 the section opens at the foot of the page printed 61 and Theorem 12.3.4 with its proof ends on the page printed 64; the Euler-characteristic identity that 8.41 states, the definition of `χ(T, Δ⁺)` and Corollary 12.3.5 are on the page printed 65 (klz17 lines 3859–3877). Write "pp. 61–65".

## C02 — 8.40 takes `p` odd, while the source's section fixes `p ≥ 5`

A reader who opens the locator finds a narrower hypothesis than the one stated, and cannot tell whether `p = 3` is claimed on the source's authority. Section 8.40 opens "Let p be odd" (line 5717) and 8.41 inherits it; §12.1 of the source begins by fixing a prime `p ≥ 5` (klz17 line 3702). I read the proofs of Proposition 12.2.3, Lemma 12.3.3, Theorem 12.3.4 and Corollary 12.3.5 and found no step that uses `p ≥ 5`: what they import from Mazur–Rubin is governed by `(H.4)`, whose alternative `(H.4a)` of §1.12 covers `p = 3`, and the duality and the Euler-characteristic count need only `p` odd. So the wider statement looks right and is in the spirit of the roadmap; it should say that it is wider. One sentence would do, for instance in 8.40: "The source fixes `p ≥ 5`; its arguments use only `p` odd together with `(H.4)` of §1.12, and the case `p = 3` is covered here through `(H.4a)`."

## C03 — The bound applied at height-one primes in 8.41 is §4.20(b), not a Layer 5 result

In 8.41, "Apply the DVR Kolyvagin bound of Layer 5 to the height-one comparisons" (line 5802), and its `*Needs:*` line has "Layer 5's DVR Kolyvagin bounds" (line 5829). The source's proof of Theorem 12.3.4 applies Mazur–Rubin's Theorem 5.2.2 to the saturated structure on `𝐓 ⊗ S_Q` (klz17 lines 3847–3850). In this README that theorem is §4.20(b) (line 3198, with its locator at line 3202), which is also what §8.30 cites for the same step. The bound over a discrete valuation ring that Layer 5 does contain, §5.10, is Howard's for self-dual triples and does not apply to a general `T` with a Greenberg submodule. An implementer sent to Layer 5 would not find the input. Name §4.20(b) in both places (and §5.6 as well if the structure theorem is also meant, as in §8.30). It may be worth saying that the saturated condition of 8.41 is what gives the torsion-free local quotients that §4.20(b) assumes.

## C04 — The two new `*Needs:*` lines cite four suppliers without a section

The lines of 8.40 and 8.41 (5763–5767, 5829–5834) cite "ArithmeticGaloisDuality's compact Shapiro and inverse-limit comparison", "SelmerIwasawaCohomology's simple local conditions, Selmer duality and derived base change", "ArithmeticGaloisDuality's Euler characteristic" and "characteristic ideals from PadicMeasuresIwasawaAlgebras". Every other `*Needs:*` line of the roadmap names the section, and a supplier that later renumbers has nothing to match these against. The sections exist on `main`: ArithmeticGaloisDuality §D7.3 (Compact Shapiro and projection formulas), §R02.1.2 (continuous cochains into inverse limits) and §R02.4.4 (finiteness, cohomological dimension and the Euler characteristic); SelmerIwasawaCohomology §§2.22a and 2.23a (simple conditions and their Selmer complexes), §2A.8 (base change of simple conditions) and §3.12 (Iwasawa duality with the involution); PadicMeasuresIwasawaAlgebras §4.6 (characteristic ideals). Would the author confirm these are the ones meant and name them?

## N01 — The two new sections set their mathematics outside code spans

Sections 8.40 and 8.41 write formulas as bare Unicode in the prose ("T⁺⊂T", "H⁰(ℚ_p,T⁻/ϖT⁻)=0", "Q_n=(X^n+ϖ)") and wrap lines at 80 columns, where the rest of the README uses backticked spans on unwrapped lines.

## N02 — Untouched text: `README.md`, §1.12 (line 987), a reference by label

"the counterexample in arbitrary-subquotient counterexample" points at nothing a reader can find. It was noted in the previous review, the change does not touch it, and it is for a separate pull request.

## Previous findings

- The previous review (of another pull request, since merged) had no finding. Its format note about two references by label is not repaired; the one in §1.12 is written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 8.40: the map of §8.17 restricts to `ES(T,𝒦,P;Δ⁺) → KS‾(𝐓,Δ⁺_Λ,P)`, no hypothesis on `H⁰(ℚ_p,T⁻/ϖT⁻)` | source Prop. 12.2.3 and proof (klz17 lines 3746–3785) | source: restriction holds under Mazur–Rubin Appendix A only; residual hypothesis used only for the shortcut it avoids | agrees | none |
| 8.40: local condition `Δ⁺_Λ` on `𝐓/I𝐓` | Def. 12.1.3 (klz17 3716–3720); §8.5 instance (b) | `v≠p`: image of `H¹(ℚ_v,𝐓)`; `p`: image of `H¹(ℚ_p,𝐓⁺)`; equals §8.5(b) with `Fil = T⁺` | agrees | none |
| 8.40: inverse limit of Selmer `H¹` embeds in that of `H¹` | kernel at level `n` is a quotient of `⊕_{v∣p} H⁰(F_{n,v},T⁻)` | these stabilise in the tower; corestriction is then multiplication by `p`; limit `0` | injective, as Remark 12.2.2 | none |
| 8.40 Check: `T⁺ = T`, `T⁺ = 0` | both | `T⁺=T`: image of `H¹(ℚ_p,𝐓)`, the canonical condition of §8.17; `T⁺=0`: image of `H¹(ℚ_p,0) = 0` | true | none |
| 8.40 Check: full quotient image adds classes from `H²(ℚ_p,𝐓⁺)[I]` | `I=(f)`, `f≠0` | `0 → H¹(𝐓⁺)/f → H¹(𝐓⁺/f) → H²(𝐓⁺)[f] → 0` exact; same shape as §8.5's formula | true ("can add") | none |
| 8.40: "the saturated quotient `T⁻` is free" | `O` a DVR | saturated ⇒ `T/T⁺` torsion-free, finitely generated ⇒ free | true | none |
| 8.41: hypotheses `(H.0)`–`(H.5)`, `H⁰(ℚ_{p,∞},T⁻)=0` | Hyp. 12.3.1, Thm 12.3.4 (klz17 3795, 3837); §1.12 | source asks `(H.0)`–`(H.5)` of MR04 §3.5; §1.12's `(H.5)` is the prime-set condition, `(H.6)` cartesian, not needed | agrees | none |
| 8.41: exceptional set, "finite" | Def. 12.3.2 (klz17 3806–3812) | three clauses: global `H²[Q]` infinite, `H²(ℚ_p,𝐓⁺)[Q]` infinite, `Q=ϖΛ`; finite since both `H²` are finitely generated over `Λ` | agrees | none |
| 8.41: cokernel bounds, `Q_n=(X^n+ϖ)` | Lemma 12.3.3 (klz17 3813–3834) | bound depends on `T` and `rank_O S_Q`; for `Q_k` uniform in `k`; `X^n+ϖ` Eisenstein so `Λ/Q_n` is a DVR | agrees | none |
| 8.41: `char_Λ ker(H̃² → H²(ℚ_p,𝐓⁺)) ∣ Ind(κ)`, `H̃²` torsion | Thm 12.3.4; §8.19 | source: same kernel, same index (of `κ₁` in `H¹(ℤ[1/S],𝐓)`); `H²(ℚ_p,𝐓⁺)` is `Λ`-torsion, so torsion kernel ⇒ torsion `H̃²` | agrees | none |
| 8.41: Euler-characteristic identity | global `χ = −rank T^{c=−1}`, local `χ(ℚ_p,T⁻) = −rank T⁻`; `H̃⁰`, `H̃³` of rank 0 | `rank H̃¹ − rank H̃² = rank T^{c=−1} − rank T⁻` | agrees with klz17 3862 | none |
| 8.41 Check: rank 4, two negative eigenvectors | `rank T⁺ = 3`, `2` | `2 − 1 = 1`; `2 − 2 = 0` | true | none |
| 8.41 Check: `Λ/(X)` against `Λ/(ϖ,X)` | both | `char Λ/(X) = (X)`; `Λ/(ϖ,X)` is the residue field, finite, pseudo-null, `char = Λ` | true | none |
| 8.41: Corollary 12.3.5 | `χ=1`, `κ₁≠0` (klz17 3865–3877) | `H̃¹ → H¹` injective as `H⁰(ℚ_p,𝐓⁻)=0`; quotient embeds in `H¹(ℚ_p,𝐓⁻)` with pseudo-null torsion; `char(H̃¹/Λκ₁) = Ind(κ)` | agrees | none |
| 8.41: degenerate `T⁺ = 0` | `χ = −rank T^{c=+1}` | `κ₁≠0` forces torsion `H̃²`, hence `rank H̃¹ ≤ 0` unless `T^{c=+1}=0`; hypothesis unsatisfiable, statement not false | consistent | none |
| 8.41: "DVR Kolyvagin bound of Layer 5" (C03) | §4.20(b), §5.10, `*Needs:*` of §8.30 | MR04 Thm 5.2.2 is §4.20(b); §5.10 is self-dual only; §8.30 cites §4.20 | wrong pointer | C03 |
| 8.40: "Let p be odd" (C02) | `p = 3` | source fixes `p ≥ 5`; no proof step uses it; `(H.4a)` covers `p=3` | wider than source, apparently true | C02 |
| §1.12 (sampled; cited by 8.41) | `(H.0)`–`(H.6)` list | six-plus-one conditions as cited by the source's "(H.0)–(H.5) of §3.5"; text of the memoir not read | consistent with klz17 only | none |
| §2.2 (sampled; cited by 8.40) | module `ES(T,𝒦,N)` | 8.40 uses it through §8.17, which carries the dictionary between Rubin's and Mazur–Rubin's Euler factors | consistent | none |

- Source locators checked against the text: 11, all in klz17 v6 (Hyp. 12.1.1, Defs 12.1.2–12.1.3, Def. 12.2.1, Remarks 12.2.2 and 12.2.4, Prop. 12.2.3, Hyp. 12.3.1, Def. 12.3.2, Lemma 12.3.3, Thm 12.3.4, Cor. 12.3.5); one page range wrong (C01).
- Seeded sample: of the fifteen targets, two lie in text the change affects (§1.12 and §2.2, rows above); the other thirteen contain no changed sentence and are not cited by one.
- Sections of this README resolved for the new `*Needs:*` lines: §§2.2, 3.9a, 3.15–3.17, 8.5, 8.12, 8.17, 8.18, 8.19, 8.23, 8.30, 1.12, all present with the subjects the new text assumes.
- Cross-roadmap citations resolved on `main`: SelmerIwasawaCohomology §§2.5, 2.8, 2.22a, 2.23a, 3.1, 3.2 (all present); the four citations without a section resolved as in C04. BeilinsonFlach (this pull request) is named as a consumer only; its §§6.1–6.2 cite §§8.40–8.41 with `p ≥ 5`, inside the range stated here.
- Record: no layer or item removed, retitled or renumbered against the merge base; three headings added (8.40, 8.41, the reference entry).
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Automatic checks at this head: all pass. No file changed outside the three folders of the pull request.
- Elaboration of `Suggested.lean` (unchanged by the pull request): two warnings, both `declaration uses sorry` (102:8, 120:8). No Lean statement is added; the two new targets are not statable at the pins (no Selmer-complex or Kolyvagin-system carrier) and the pull request states nothing in their place.
- Title and description against the head: the description's paragraph on §§8.40–8.41 (descent without a residual quotient-invariant assumption, the height-one and coefficient-prime comparison, Theorem 12.3.4 and Corollary 12.3.5 with the local `H²` correction, "the generic roadmap does not consume its classes", existing Lean files unchanged) agrees with the head; no correction.

Overlap check: read HeegnerPointEulerSystems, SelmerIwasawaCohomology, EulerSystemsCyclotomicMainConjecture (and ModularIwasawaMainConjecturesPartII by search); nothing shared. Greenberg's local condition and simple Selmer structures stay with SelmerIwasawaCohomology §§2.8, 2.22a–2.23a and are cited; no roadmap on `main` or open head other than this pull request's own BeilinsonFlach and AutomorphicCongruences cites the source's §12, and neither states its results. Four open pull requests change this roadmap (citation ids and section division); each merges cleanly with this head.

Source independence: changed passages only; 9 passages compared with 1 source (klz17 §12), none shared (the proof plan of 8.40 names the same steps as the source's proof in the order the argument forces, in different words; no sentence or clause sequence of the source reproduced, formulas and standard names apart); largest share Rubin, Euler Systems, cited by no changed sentence and not opened; arrangement not compared (no layer added, removed or reordered).

Research link: Sections 8.40–8.41 are the Greenberg-condition refinement of Mazur–Rubin (2004) proved in Kings–Loeffler–Zerbes (2017), §12, which those authors use for their Rankin–Selberg Iwasawa divisibility and Bloch–Kato vanishing (their Theorems 11.4.3, 11.6.4). Rests on klz17, read, and the README's References.

## Not verifiable

- Mazur–Rubin 2004 (the memoir): §3.5, Theorems 5.2.2, 5.3.3, 5.3.10 and Appendix A, which 8.40–8.41 rely on through §§1.12, 4.20, 8.17 and 8.30, were not read: the memoir is paywalled and the copy the README links is on a third party's page. They were checked only as far as klz17 quotes them.
- Rubin, Euler Systems, Chapter 4 (Theorem 4.5.1, Proposition 6.4.8), used inside the source's proof of Proposition 12.2.3: not opened; the README cites it only through §§3.9a and 3.15.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, §§1.12, 4.20, 8.5, 8.18, 8.19 (text already on `main`, cited by the new sections): the Mazur–Rubin "Kolyvagin systems" links point to a copy on a third party's institutional page, not an author's page or the publisher.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators, is cited by no changed sentence and was not opened; Mazur–Rubin 2004 could not be read legally, so the imported steps of 8.40–8.41 rest on klz17's account of them.
