# Review of ColemanIntegration (pull request #7285 at c60d14a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `d021023`. Accepted: no finding. The change replaces seventeen citations of "LocallyAnalyticDistributions Layer 1" by sections §§1.1, 1.2, 1.4 and 1.5; each was opened at this head, exists, and states what the citing target uses, and the RJW locators of the changed passages were read at the source. There are three small corrections (the supplier summaries list fewer sections than the targets cite; "the Amice target" is §1.1's phrase, not §1.2's; in untouched text, a rotation formula is attributed to a layer that states only its root-of-unity case) and two format notes on untouched text, none blocking. Nothing new is left for a human to decide beyond the licence point carried from earlier rounds.

## C01 — The scope bullet, the supplier contract and the L0 Dependencies paragraph name fewer sections of LocallyAnalyticDistributions than the targets cite

A reader who takes the contract as the list of what this roadmap uses from LocallyAnalyticDistributions misses two sections. The scope bullet (line 3316) and the contract entry (line 3377) both read "§§1.1 and 1.4", but the *Needs* lines cite §1.2 in L0.7, L3.5, L3.25 and L3.32 (lines 191, 2847, 3123, 3216) and §1.5 in L0.9 (line 220). The Dependencies paragraph of Layer L0 (line 619) names "§1.2 (the Amice target `R⁺`)" only, although L0.9, in that layer, needs §1.5; at the merge base "Layer 1" covered all of these. The description's sentence "It updates the supplier summaries to match the individual targets" is therefore not yet true of this folder.

Smallest change: in the scope bullet and the contract entry write "§§1.1, 1.2, 1.4 and 1.5" and add to the gloss "open-disc series and their analytic evaluation (§1.2), local primitives modulo locally constant functions (§1.5)"; in the L0 Dependencies paragraph write "LocallyAnalyticDistributions §§1.2 and 1.5 (open-disc series; primitives modulo locally constant functions)".

## C02 — L0.7 calls `R⁺` "the Amice target of LocallyAnalyticDistributions §1.2", but §1.2 names neither `R⁺` nor the Amice transform

In L0.7 (lines 175 and 189) and in the L0 Dependencies paragraph (line 619) the ring is "the Amice target `R⁺` of LocallyAnalyticDistributions §1.2". At this head §1.2 ("Series on the open disc") states the open unit-disc algebra over any complete nontrivially normed ultrametric field, its evaluation and its comparison with Mathlib's analytic series; that is what `discAnalytic.equivRPlus` uses, and at L0.7's generality, so §1.2 is the right section for the *Needs* line. The symbol `R⁺` and its role as target of the Amice transform are in §1.1 ("a bijection of `D(ℤ_p, L)` onto `R⁺`"). A reader who opens §1.2 for "the Amice target" finds neither word.

Would read correctly as: "this is the open-disc algebra of LocallyAnalyticDistributions §1.2, the ring `R⁺` that its §1.1 makes the target of the Amice transform". No *Needs* line has to change.

## C03 — Untouched text: README, L3.23–L3.25, the rotation formula for a general `|w − 1| < 1` is attributed to PadicMeasuresIwasawaAlgebras Layer 2, which states it only for `p`-th roots of unity

An implementer who opens the cited layer for `A_{w^x μ}(T) = A_μ(w(1+T) − 1)` does not find it at the generality used. The proof sketch of L3.23 (line 3093) takes "the bounded rotation formula of PadicMeasuresIwasawaAlgebras Layer 2", and L3.24 (line 3101) and the Construction of L3.25 (line 3121) cite the same layer for it, with `w` anywhere in the residue disc of 1. On main that layer has multiplication of a measure by a continuous function (§2.1), the coefficient extension (§2.5) and, in §2.4, the translation `F ↦ F(ζ^i(1+T) − 1)` for `ζ^p = 1` only. The formula for every `z` with `|z − 1| < 1` is stated in LocallyAnalyticDistributions §1.1 (operations on distributions) and §1.4 (additive character twist under Amice), for a finite extension of `ℚ_p`. The pull request did not write these sentences and no stated result changes.

In a separate change, the three passages would cite LocallyAnalyticDistributions §1.4 for the rotation and keep PadicMeasuresIwasawaAlgebras Layer 2 for the coefficient extension, with the matching item on the *Needs* lines of L3.23 and L3.24.

## N01 — Untouched text: README, L0.9 and elsewhere, a few words are fused into code spans

For example "locally analytic `primitive F`" (L0.9, line 216), "`padicValNat` p" (L0.1). Not part of this change.

## N02 — Untouched text: README, the *Needs* line of L3.13 ends with "2.Fa"

Line 2939; the target is L2.Fa, as the item's proof sketch writes it. Not part of this change.

## Previous findings

- The previous report in the record is of another revision of this folder (pull request #2864 at `cc29686`) and has no finding. Its C01 concerns that revision's description and does not apply here. Its N01 and N02 lie in text this change does not touch; they are N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (README side / supplier or source side) | Result | Change |
|---|---|---|---|---|
| L0.7 `R⁺` = open-disc algebra of LocallyAnalyticDistributions §1.2 | `ΣTⁿ`; `Σ3⁻ⁿTⁿ` over `ℚ₃`, ρ=1/2; `log(1+T)` | `ρⁿ→0` in / `(3/2)ⁿ↛0` out / `‖1/n‖ρⁿ ≤ nρⁿ→0` in; §1.2 Checks give the same three verdicts | agree | C02 (wording) |
| L0.9(c) primitives modulo locally constant, §1.5 | indicator of `pℤ_p` on `ℤ_p` | derivative 0, not constant; §1.5: kernel of `d/dx` on `LA(ℤ_p,K)` is `LC` | agree | none |
| L3.5 `x·μ̃^(k) = μ̃^(k−1)` via `A_{xλ} = ∂A_λ` (§§1.1, 1.4) | `λ = δ_a`; Check at `k = 1` | `∂(1+T)^a = a(1+T)^a = A_{aδ_a}`; `∂F̃_w^(1) = (1+T)(w/(1−w))/(1 − wT/(1−w)) = w(1+T)/(1−w(1+T))` | agree with §1.4 and RJW Lem. 3.29 | none |
| L3.6 `λ(1_{ℤ_p^×}) = F̃(0) − p⁻¹Σ_ξ F̃(ξ−1)` (§§1.1, 1.4) | `λ = δ_1`, `δ_0`, `δ_p`, `k = 0` | `1 − p⁻¹Σξ = 1`; `1 − 1 = 0`; `1 − p⁻¹Σξ^p = 0`; supports: unit, nonunit, nonunit | agree with §1.1 (`Res = 1 − φψ`), §1.4 (Fourier formula, `b = 0`, `n = 1`) | none |
| L3.6 independence of the primitive | `log(1+T)^j`, `j ≥ 1` | `log(1)^j − p⁻¹Σ log(ξ)^j = 0 − 0`; §1.1 division lemma: ambiguity a polynomial in `log(1+T)` | agree | none |
| L3.25 `Φ_b^(k)(w(1+T)) ∈ R⁺` (§1.2) | `k = 0`, `w = 1` | value at `T = 0` is `(b−1)/2`, pole cancelled; membership is the open-disc condition of §1.2 | cited section states the carrier | none |
| L3.32, `D = 1`: `F_θ ∉ R⁺` (§§1.1–1.2, 1.4) | pole at `T = ε⁻ᶜ − 1` | `|ε − 1| < 1`, so radius `< 1`; §1.1 bijection onto `R⁺` excludes it as a transform | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| L0.7 | LocallyAnalyticDistributions §1.2 | yes, at this head | yes: open-disc algebra, evaluation, native analytic comparison, general `K` | `R⁺` is named in §1.1 (C02) |
| L0.9 | LocallyAnalyticDistributions §1.5 | yes | yes: local primitives, kernel of `d/dx` is locally constant | finite `K/ℚ_p` there; used as a comparison only |
| Layer L0 Dependencies | LocallyAnalyticDistributions §1.2 | yes | yes | omits §1.5 (C01) |
| L3.5 | LocallyAnalyticDistributions §§1.1, 1.2 and 1.4 | yes | yes: Amice bijection onto `R⁺` (§1.1), open-disc evaluation (§1.2), `A(xμ) = (1+T)dA(μ)/dT` (§1.4) | finite `K/ℚ_p` on both sides |
| L3.6 | LocallyAnalyticDistributions §§1.1 and 1.4 | yes | yes: bijection, multiplication by a locally analytic function, `Res_{ℤ_p^×} = 1 − φψ` (§1.1); coordinate multiplication, Fourier formula, ψ (§1.4) | evaluation of `F̃` comes from RestrictedPowerSeries §§7.1, 2.1, cited in the item |
| L3.6 | PadicMeasuresIwasawaAlgebras Layer 2 | yes, on main, unchanged by this pull request | yes: `weight` and integration of continuous tests (§2.1), restriction to `pℤ_p` and to the units with `φψ` (§2.2, §2.6), bounded field-valued measures and their Amice transform (§2.5) | untouched item of the *Needs* line; a whole layer is cited where §§2.1, 2.2, 2.5 and 2.6 are used |
| L3.25 | LocallyAnalyticDistributions §1.2 | yes | yes: open-disc series | |
| L3.25 | PadicMeasuresIwasawaAlgebras Layer 2 | yes, on main | partly: bounded coefficient extension to complete ultrametric `R` is §2.5; the rotation `A_{w^x μ}(T) = A_μ(w(1+T) − 1)` is stated there only for `ζ^p = 1` (§2.4), not for every `|w − 1| < 1` | untouched text; the general formula is LocallyAnalyticDistributions §§1.1 and 1.4 (C03) |
| L3.25 | DirichletPadicLFunctions Layer 1 | yes, on main, unchanged by this pull request | yes: §1.2 gives `μ_b` for `p ∤ b` as the integral measure with Amice transform `F_b`, mass `(b−1)/2`, compatible with every bounded coefficient extension | untouched item; `b > 1` prime to `p` in L3.25 is inside §1.2's `p ∤ a` |
| L3.32 | LocallyAnalyticDistributions §§1.1–1.2 and 1.4 | yes | yes | |
| L3.32 | DirichletPadicLFunctions Layer 3 | yes, on main | yes: the branches `Lp_ν(s)` and their cleared quotient (§§3.1–3.2), negative moments (§3.3), and for conductor `p^n` the twist of the smoothed principal distribution (§3.6) | untouched item; the `D = 1` case L3.32 discusses is the one §3.6 starts from the smoothed measure |
| Layer L3 Dependencies | LocallyAnalyticDistributions §§1.1, 1.2 and 1.4 | yes | yes | matches the L3 targets |
| Scope bullet, contract entry | LocallyAnalyticDistributions §§1.1 and 1.4 | yes | yes for what they gloss | omit §§1.2, 1.5 (C01) |

- Source locators checked against the text: 10, all in RJW (arXiv v2): Lem. 3.29 p. 19; (3.8), (3.9) p. 21; Rem. 3.39 p. 24 (defines `R⁺` with `|a_n|rⁿ → 0` for all `r < 1`); Thm. 3.43, Rem. 3.44, Rem. 3.45 p. 25; §6.2 and Lem. 6.4 pp. 37–38; Lem. 6.5 and (6.5) p. 38. Each supports the sentence that cites it (RJW lines 1063, 1205–1208, 1375–1388, 1453–1482, 2208, 2231–2256).
- Cross-roadmap citations resolved: 17 changed citations, 4 distinct sections (LocallyAnalyticDistributions §§1.1, 1.2, 1.4, 1.5), and 4 untouched layer citations of the changed sections L3.6, L3.25 and L3.32 (PadicMeasuresIwasawaAlgebras Layer 2, DirichletPadicLFunctions Layers 1 and 3, read on main); the first group read at this head, where the same pull request leaves Layer 1's units as on main and changes only its Dependencies line.
- Record against the merge base: 4 layers on both sides, no heading, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ColemanIntegration/Suggested.lean`: five `declaration uses sorry` warnings (lines 52, 68, 76, 97, 118), nothing else. The file is unchanged; headline and padding results of earlier rounds stand. `IsLaurentOn` shows no instance beyond `NontriviallyNormedField K` because its body uses none; not a lost hypothesis.
- Changes outside the folder: seven READMEs, each in a folder the pull request revises as its own. `metadata.toml` has `core = true`.
- Description against the head: title and the sentence on Amice citations in ColemanIntegration hold; the sentence on supplier summaries is C01. The prerequisite counts concern other folders and were not recomputed here.
- Downstream use: not repeated (a review of a change; no statement added or altered).

Overlap check: read ColemanIntegrationPartII, PolylogarithmFunctions and PadicHodgeRegulators (main; the last also open); the change adds no object; the first two do not mention the Amice transform or `R⁺`, and PadicHodgeRegulators cites LocallyAnalyticDistributions §§1.4–1.5 for them, so LocallyAnalyticDistributions is the single owner; nothing shared. No open pull request changes this roadmap, drops an id it cites, or cites an id it drops.

Source independence: changed passages only; 10 locators compared with 1 source (RJW), none shared: the changed words are section numbers. Arrangement not compared (no layer added, removed or reordered). Largest share of locators, as earlier rounds counted: RJW, 107 of about 535.

Research link: L3.28 is Coleman's 1982 formula for Kubota–Leopoldt values at positive integers (RJW Thm. 6.7). L3.15 is Besser–de Jeu 2003, Thm. 1.12. L1 underlies Chabauty–Coleman computations (Balakrishnan–Bradshaw–Kedlaya 2010). Rests on the README's Summary and references, and on RJW as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README gives them: Rodrigues Jacinto–Williams, Essential Number Theory 4 (2025); Besser–de Jeu, Ann. Sci. École Norm. Sup. 36 (2003); Besser, Math. Ann. 322 (2002). Only RJW's arXiv v2 was opened this round; the pull request's author is an author of none.

## Not verifiable

- BH §1.3.1 (L0.7) and BH §1.2 (L0.9): author copy, not opened this round.
- BT §5, p. 18 (L0.7), F §3.1 (L0.9), BF §1 (L3.5), BDJ-preprint Prop. 2.6 (L3.25): on arXiv, not opened this round; the change does not touch what they are cited for.
- RJW page numbers marked "published": the version of record was not opened.

Automatic checks set aside as false positives: on a rerun, the check for changes outside the folder lists the seven other roadmap READMEs this pull request revises; they are the pull request's own folders, each with a review of its own.

## Source issues

- **Error** in RJW at Theorem 6.7(ii), p. 39 (arXiv v2): the source gives the left side as the p-adic L-value of `θ` itself at `k`; it should be that of `θω^(1−k)`, since for `p = 5`, `θ = χ₋₃`, `k = 2` the right side is a 5-adic unit while the untwisted value vanishes by parity; affects a stated result.

## For the human reviewers

- **Licence.** BH (lecture notes, cited in L0.7 and L0.9 among others) is cited from a copy on its author's page (README References); it was not fetched this round, so its host class was not confirmed.
