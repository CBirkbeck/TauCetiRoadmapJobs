# Review of ModularIwasawaMainConjecturesPartII (pull request #4800 at 651443e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `77d86a9`. The change is one paragraph of §0.1 that hands the multivariate ℤ_p-extension structure and the rank-two statement for imaginary quadratic fields to IntegralIwasawaTheory §§0.2a–0.2b and 2.7a; the cited sections were read at this head, the rank computation was redone on the examples of §0.1, and the locators of §0.1 were checked against their sources. Accepted, with three small corrections and one format note, none blocking; nothing new is left for a human to decide.

## C01 — The new supplier is named in the paragraph but not in the dependency lines of §0.1, Layer 0 or the supplier contracts

An implementer who reads the `*Needs:*` line of §0.1 (line 26), the Dependencies of Layer 0 (line 63) or "From IntegralIwasawaTheory" (line 874) will not learn that the rank-two step of §0.1 now rests on IntegralIwasawaTheory: none of the three lists §§0.2a–0.2b or 2.7a, while line 33 says they supply "the rank-two description of the maximal ℤ_p-extension of an imaginary quadratic field". The contracts paragraph lists only §§2.6, 7.1, 7.2 and 10.0.

Add "IntegralIwasawaTheory §§0.2a–0.2b, 2.7a" to the `*Needs:*` line of §0.1 and to the Dependencies of Layer 0, and one clause to "From IntegralIwasawaTheory" (for example: §§0.2a–0.2b, the multivariate ℤ_p-extension structure and its uniform layers; §2.7a, rank two of the maximal multivariate ℤ_p-extension of an imaginary quadratic field).

## C02 — "The cyclotomic and anticyclotomic specializations … remain targets here" points at an anticyclotomic target the README does not have

The cyclotomic specialization is a target: the third bullet of §0.1 (restriction to `K(μ_{p^∞})`, with its image). The anticyclotomic one is not: the only place the tower occurs is §5.4 (line 480), "`K_∞` the anticyclotomic `ℤ_p`-extension", used there as given, for `p > 2` split, with no statement that defines it inside the `ℤ_p²`-extension or fixes its Galois group as a quotient of `Γ`. A reader sent "here" for that specialization finds nothing to implement.

Either name the places ("the cyclotomic specialization of §0.1 and the anticyclotomic tower used in §5.4"), or add to §0.1 the one bullet that makes it a target: the anticyclotomic `ℤ_p`-extension is the subfield of the `ℤ_p²`-extension on whose Galois group complex conjugation acts by inversion, a rank-one quotient of `Γ`, for every `p`.

## C03 — The description says the downstream references are not in this pull request, and the head adds them

"The corresponding references in downstream roadmaps can be added separately." At this head the pull request itself adds them: the paragraph at line 33 of this README and a sentence in EulerSystemsAndKolyvaginSystems §8.1. The text that would be right: "This pull request also adds the corresponding references in `ModularIwasawaMainConjecturesPartII` §0.1 and `EulerSystemsAndKolyvaginSystems` §8.1; no statement of either roadmap changes."

## N01 — "the maximal ℤ_p-extension" in line 33 is the supplier's "maximal multivariate ℤ_p-extension"

A maximal rank-one ℤ_p-extension does not exist for an imaginary quadratic field; the object of IntegralIwasawaTheory §2.7a is the compositum of all of them, which the Conventions here call the `ℤ_p²`-extension. Would "the maximal multivariate ℤ_p-extension (the `ℤ_p²`-extension of the Conventions)" serve?

## Previous findings

- The previous review, of an earlier head, ended with no finding open (its R01, the L-value beside `N(a) − η(σ_a)` in §§4.2–4.3, was repaired there). The change touches neither section; nothing to recheck.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| Line 33: rank two of the maximal multivariate ℤ_p-extension of imaginary quadratic `K`, from IntegralIwasawaTheory §2.7a (`r₂ + 1 + δ`) | `K = ℚ`; `ℚ(i)` at `p = 2` and `p = 5`; general imaginary quadratic | Semilocal rank `[K:ℚ] = 2`, unit image rank `r₁ + r₂ − 1 − δ = 0`, so `δ = 0` and rank `2`; `ℚ`: `1 − 0 = 1` | §0.1 Checks: `ℤ_2[i]^×/μ_4 ≅ ℤ_2²`; `(μ_4 × ℤ_5)²/μ_4`, free rank 2, torsion `ℤ/4` | Agree, `p = 2` included; none |
| §0.1: `G/Δ ≅ ℤ_p²` is the Galois group of that extension (the statement line 33 now leans on the supplier for) | `f ≠ (1)`: `ℚ(i)`, `p = 2`, `f = (3)` | ℤ_p-extensions are unramified outside `p`, so lie in `K(p^∞) ⊂ K(p^∞f)`; `G` = finite × `ℤ_p²` | Supplier works with the maximal abelian pro-p extension unramified outside `p`; its torsion-free quotient is the same `ℤ_2²`, torsion here `ℤ/8` in `Δ` | Consistent; the ray-group comparison stays this roadmap's; none |
| Supplier §0.2b uniform layers against the tower of §0.1 | `ι` of two elements, `n = 0, 1` | `[K_n : K] = p^{2n}`: `1`, `p²` | JLK line 805–806: `K_n` with group `ℤ_p²/pⁿℤ_p²`, order `p^{2n}`; a rank-one reading gives `pⁿ` | Agree; none |
| Supplier §2.7a: two distinct ℤ_p-extensions of `K` have the maximal one as compositum | quotient of `ℤ_p²` embedded in `ℤ_p × ℤ_p` | Torsion-free quotient of rank 1 would be `ℤ_p`, forcing both fields equal; rank 2 torsion-free quotient of `ℤ_p²` has kernel `0` | Wrong model "direct product of the two": fails when they share a layer (supplier's own Check) | True as stated; none |
| Line 33: cyclotomic specialization "remains a target here" | `ℚ(i)`, `p = 5` and `p = 2` | §0.1 bullet 3: onto `G_∞ ≅ ℤ_5^×`; at `p = 2` image `1 + 4ℤ_2`, index 2 | Free part `ℤ_p` in both: a rank-one quotient of `Γ` | Present; anticyclotomic counterpart absent (C02) |

- Source locators checked against the text: 3, those of §0.1 (the sampled target in the changed section): BT line 136 (§2.1.1, printed p. 3), Kato lines 5167–5177 (15.1, p. 250, the next page printing 251), JLK lines 802–819 (§4.1, Definition 4.1). Each supports §0.1 as written.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §§0.2a, 0.2b, 2.7a, each present at this head of the same pull request (README lines 69, 84, 452); `MvZpExtension` is declared in that roadmap's `Suggested.lean` and nowhere else on main or at the open heads searched.
- Record: the README at the merge base and at the head have the same 9 layers and headings; 2 lines inserted, none removed.
- Dependency check output: `depcheck: 49 roadmaps, 203 edges, 0 problem(s)`; no UPWARD or CYCLE line. IntegralIwasawaTheory is on main and earlier in the merge order.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output; it has no declaration and the change does not touch it, so no signature comparison and no one-tactic probe applies.
- Pull request text: title and description read against the head; one sentence out of date (C03). The files changed outside the folder are the two other roadmap folders the pull request owns.
- Another open pull request (sectioning the large layers of this roadmap) merges cleanly with this head; no order is needed.

Overlap check: read InertAnticyclotomicCMMainConjecture, ModularIwasawaMainConjectures, NonordinaryCMSpecialValues, KatoEulerSystems, and IntegralIwasawaTheory at this head. Shared object: the multivariate ℤ_p-extension structure and rank two of the maximal one for imaginary quadratic fields, owner IntegralIwasawaTheory §§0.2b, 2.7a; the identification of `G/Δ` of the ray tower with its Galois group, owner this roadmap §0.1. Nothing has two owners.

Source independence: changed passages only; 1 passage compared with 3 sources (BT, Kato, JLK), none shared; largest share Kato, 33 of about 98 locators (count of the previous review; the change adds no locator); contents not compared: the change adds, removes or reorders no layer.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). Rests on the README's summary and sources, with BT §2.1 read.

## Not verifiable

- none in the changed or affected passages.

## Source issues

- none

## For the human reviewers

- none
