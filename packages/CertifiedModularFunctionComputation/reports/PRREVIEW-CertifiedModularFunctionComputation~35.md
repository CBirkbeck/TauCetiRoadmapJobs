# Review of CertifiedModularFunctionComputation (pull request #6929 at b018e2a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `df213dd`. The change rewrites three source paragraphs of §4.7 and the two matching bibliography entries; it changes no hypothesis, no conclusion, no heading and no Lean declaration, and I found no finding. I read both sources the new text calls unverified, at the cited arXiv versions: the locators the README on `main` gave are correct, so the main remark is a small correction asking for them back. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The change removes source locators that are correct and calls the sources unverified; both sources, at the cited versions, say what the README on `main` said they say

A reader of §4.7 now learns only that Manschot–Moore and Whalen are "proposed" sources, and for Whalen is given no theorem, definition or appendix at all (the paragraph before "Set `R₁(x)=…`" in the zeta-split branch, and the Whalen entry of "Sources and provenance"). An implementer who wants the origin of the coefficient formula, or of the `O(n)` bound on the zeta limit, has to find it again, and loses the caution that the first source itself declines to prove the Kloosterman bound this branch assumes.

I read both texts at the versions the README names.

- Manschot–Moore, arXiv:0712.0573v2, Appendix A.1. Equation (A.1) is the transformation law with a matrix `M(γ)` and the standing assumption `w ≤ 0`; (A.3) is the coefficient series `F_μ(m) = 2π ∑_{n−Δ_ν<0} F_ν(n) ∑_{c≥1} (1/c) K_c(m−Δ_μ, n−Δ_ν) (|n−Δ_ν|/(m−Δ_μ))^((1−w)/2) I_{1−w}((4π/c) sqrt((m−Δ_μ)|n−Δ_ν|))`; (A.4) is the Bessel series; (A.5) defines the generalized Kloosterman sum. These are on the page printed 41. At `w = 0`, with `p_j = F_ν(n)`, `u_j = |n−Δ_ν|` and `t = m−Δ_μ`, (A.3) is exactly the identity displayed in the Bessel branch of §4.7. On the page printed 42 the authors bound the sum by `φ(c) ≤ c` for unitary `M`, say that weight zero needs `c^(1−ε)`, and say they do not attempt a nontrivial bound at weight zero for a nontrivial multiplier system. So the sentence on `main` ("Appendix (A.3)–(A.5), printed pp. 41–42, uses this coefficient normalization and explicitly does not establish the required nontrivial-multiplier Kloosterman bound at weight zero") is accurate.
- Whalen, arXiv:1406.0571v2. Definition 1 (§2) defines a normal multiplier system: a map to `U(d)` with finite image, the consistency condition, and diagonal values on the translations in Γ. Corollary 2, at the end of Appendix A, states the `O(n)` bound for `Kl_{m,n}(1)` at fixed `m`. Theorem 8 of Appendix B gives locally uniform convergence of the Rademacher sum for `Re(w) ≤ 0`. So the locators on `main` ("Definition 1 and Appendix A Corollary 2", "Appendix B") are accurate, and so is its remark that no explicit constant `Z₀,j` comes from that source (the bound is an `O`).

The smallest repair is to restore the three paragraphs and the two bibliography entries as they stand on `main`: they already say that the identity, the Kloosterman bound, the ordinary-limit and the effective-constant suppliers are independent hypotheses that the citations do not discharge, which is the point the new text wants to make. If you prefer the new wording, keep it and put the locators back: "Appendix A.1, (A.1)–(A.5), printed pp. 41–42" for Manschot–Moore and "Definition 1; Appendix A, Corollary 2; Appendix B, Theorem 8" for Whalen.

## C02 — The fingerprint record classifies the change to §4.7 as `strengthened`, but the change is a rewording of source attributions

The record's entry for this roadmap says `strengthened`. At the merge base and at this head §4.7 has the same target, the same hypotheses in each branch (the displayed coefficient identity, the bounds on `K_j`, the limits `Z_j` with their linear bound, the grouped main term) and the same cutoffs; only the sentences about what the two papers state differ. `strengthened` asks for the unit's completion to be redone for a statement that did not change. The kind that fits is `editorial`; the record is regenerated with `tauceti-roadmap fingerprints --pr 6929 --kinds FILE`. If C01 is applied by restoring `main`'s text, the unit's fingerprint returns to its old value and the entry is no longer needed.

## N01 — The new source paragraphs describe the state of a reading, not the mathematics

"remain unverified against the original pages here", "have not been independently verified here", "check them against the actual original before using it" (§4.7, Bessel and zeta-split branches; both bibliography entries) tell a reader a year from now about a past audit and instruct the implementer. The README states what a source says, with its locator, or does not cite it. Restoring the text of C01 removes all of these.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.7 Bessel branch, coefficient identity (cited by the changed paragraph) | Manschot–Moore (A.3) at `w=0` | exponent `(1−w)/2 = 1/2`, Bessel index `1−w = 1`, argument `(4π/c)sqrt(t u)`: both sides `2π ∑ p_j sqrt(u_j/t) ∑_c K/c · I₁(4π sqrt(t u_j)/c)` | agrees | C01 |
| §4.7 Bessel branch, `c≥2` remainder | `I₁(y) ≤ (y/2)e^y`, `y = x/c ≤ x/2`; `∑_{c≥2} c^(−1−ε) ≤ ∫₁^∞ s^(−1−ε) ds = 1/ε` | sum `≤ C x e^(x/2)/(2ε)`; times `2π|p|sqrt(u/t)` with `x = 4π sqrt(tu)`: `4π²|p|C u/ε · exp(2π sqrt(u) sqrt(t))` | agrees with the README | none |
| §4.7 zeta split, linear term | first Bessel term `I₁(y) ≈ y/2`, `y = 4π sqrt(tu)/c` | `2π p sqrt(u/t) · K/c · 2π sqrt(tu)/c = 4π² p u K/c²`; summed over `c≥2`: `4π² p u (Z − K(1,n))` | agrees | none |
| §4.7 zeta split, `R₁(x) ≤ x³e^x/16` | `(x/π) · (x² e^x/2) · ∫ s² sqrt(1−s²) = (x/π)(x² e^x/2)(π/8)` | `x³ e^x/16`; degenerate `x→0`: `R₁ ~ x³/16`, bound `x³/16` | agrees, sharp at 0 | none |
| §4.7 zeta split, hypothesis `|Z_j(n)| ≤ Z₀,j(1+t)` against Whalen Cor. 2 | source gives `O(n)` at fixed `m`, no constant | README asks for an explicit constant as an independent input; source supplies the shape only | consistent with `main`'s remark | C01 |
| §4.7 linear Kloosterman bound, full modular group, unitary multiplier | `c = 1, 2, 6`: `φ(c) = 1, 1, 2 ≤ c`; unitary entries have norm ≤ 1 | `|K(c,n)| ≤ φ(c) ≤ c`; Manschot–Moore make the same remark after (A.5) | agrees | none |
| Whalen Definition 1 against "normal finite-image unitary multiplier, diagonal translations" | the three bullets of the definition | finite image in `U(d)`; consistency condition; `ρ` diagonal on translations | agrees | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | CertifiedFourierApproximation §§1.1–1.3 | yes, on `main` (§1.1 coefficient bounds, §1.2 geometric truncation, §1.3 shift and finite principal part) | yes: cited as absolute upper bounds only, which is what they are | untouched by the change |
| 4.7 | FiniteLinearConstraintCertificates (candidate inclusion, named in prose) | yes, on `main` | yes: a one-way inclusion | untouched by the change |

- Source locators checked against the text: 7 (Manschot–Moore (A.1), (A.3), (A.4), (A.5), the bound discussion on the page printed 42; Whalen Definition 1, Corollary 2, Theorem 8), all holding. `MM07 lines 1668–1750`; `Wha14 lines 100–108, 443–451, 510–524`.
- Library declarations opened at the pin: `Real.besselI`, `Real.hasSum_besselI_natCast`, `Real.besselI_pos` in `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`, as the affected `*Needs:*` lines name them.
- Cross-roadmap citations resolved: 2 (above); the one roadmap that cites §4.7, ModularDataClassificationCertificates, cites the section by its id, which stands.
- Record of the README on `main`: 4 layers, no heading and no item removed, retitled or renumbered; the diff touches three paragraphs of §4.7 and two bibliography entries.
- Dependency check: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against df213dda2089`.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; the file is unchanged from `main`, with its 3 declarations.
- Nothing changes outside this folder other than the pull request's other roadmap folder and its two fingerprint records.
- Pull request text: its sentences about this roadmap ("repairs … §4.7 and bibliography", "Exact Whalen and Manschot–Moore formula/version and supplier hypotheses remain unverified") describe the head; C01 answers the second.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, FiniteLinearConstraintCertificates, CertifiedFourierApproximation (on `main`) and the ownership paragraph on VertexOperatorAlgebrasAndTensorCategories; nothing shared in the changed passages. The Rademacher comparison with an actual function stays with PrincipalPartsOfVectorValuedModularForms §4.6a, and §4.7 here takes the actual-function identification as a hypothesis. The other open pull request that changes this roadmap, the pin bump, merges cleanly with this head.

Source independence: 5 passages compared with 2 sources (changed passages only), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the README's sources: Hejhal's method as formulated by Berghaus–Monien–Radchenko (2022) for the collocation layers, with Magnusson–Raum (2022) as the algebraic alternative; the coefficient branches of §4.7 use the Rademacher expansions of Manschot–Moore (2007) and Whalen (2014). Rests on the README and on the two texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Sources: Magnusson–Raum, Math. Comp. 92 (2023), 2861–2891 (journal page); Manschot–Moore, Commun. Number Theory Phys. 4 (2010), 103–159 (arXiv journal reference); Berghaus–Monien–Radchenko and Whalen read as arXiv preprints. No cited author is the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for process words flags "catalogue" twice in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem"); both are the ordinary mathematical word for a complete list, in text the change does not touch.

## Source issues

- none

## For the human reviewers

- none
