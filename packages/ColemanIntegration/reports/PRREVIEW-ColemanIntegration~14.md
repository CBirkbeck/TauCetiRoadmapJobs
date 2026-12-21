# Review of ColemanIntegration (pull request #7285 at de2081b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `c60d14a`. Accepted: no finding. The change repairs both points it addresses: the scope bullet, the supplier contract and the Dependencies paragraph of Layer L0 now name every section of LocallyAnalyticDistributions that the targets cite (§§1.1, 1.2, 1.4, 1.5), and L0.7 now attributes the open-disc algebra to §1.2 and its role as Amice target to §1.1; each was read against the supplier at this head. One small correction (untouched text, carried over) and three format notes remain, none blocking. Nothing new is left for a human beyond the licence point carried from earlier rounds.

## C01 — Untouched text: in L3.23–L3.25 the rotation formula for a general `|w − 1| < 1` is attributed to PadicMeasuresIwasawaAlgebras Layer 2, which states it only for `p`-th roots of unity

An implementer who opens the cited layer for `A_{z^x μ}(T) = A_μ((1+T)z − 1)` does not find it at the generality used. The proof sketch of L3.23 (line 3093) says "continuous rotation come[s] from PadicMeasuresIwasawaAlgebras Layer 2", L3.24 (line 3101) cites the same layer for the formula with `|z − 1| < 1`, and so does the Construction of L3.25 (line 3121). On main that layer has the translation by `ζ^i(1+T) − 1` in §2.4 (root-of-unity averaging) only. The formula for every `z` with `|z − 1| < 1` is in LocallyAnalyticDistributions §1.1 (Operations on distributions) and §1.4 (Additive character twist under Amice), for a finite extension of `ℚ_p`. This pull request did not write these sentences and no stated result changes.

In a separate change, the three passages would cite LocallyAnalyticDistributions §1.4 for the rotation and keep PadicMeasuresIwasawaAlgebras Layer 2 for the coefficient extension, with the matching item on the *Needs* lines of L3.23 and L3.24.

## N01 — In the new sentence of L0.7 (line 175), "the Amice transform in §1.1" has no roadmap name

It means LocallyAnalyticDistributions §1.1; this roadmap's own sections are `L0.x`, so nothing is misread, but "its §1.1" or the full name would remove the doubt.

## N02 — Untouched text: a few words are fused into code spans

For example "locally analytic `primitive F`" (L0.9, line 216). Not part of this change.

## N03 — Untouched text: the *Needs* line of L3.13 ends with "2.Fa"

Line 2939; the target is L2.Fa, as the item's proof sketch writes it. Not part of this change.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 (supplier summaries name fewer sections than the targets cite) — repaired: scope bullet and contract entry read "§§1.1, 1.2, 1.4 and 1.5"; the L0 Dependencies paragraph reads "LocallyAnalyticDistributions §§1.2 and 1.5 (open-disc series and primitives modulo locally constant functions)".
- C02 (`R⁺` called "the Amice target of … §1.2") — repaired: "the open-disc algebra of LocallyAnalyticDistributions §1.2, which is the target of the Amice transform in §1.1"; the Construction says "the open-disc algebra `R⁺` of … §1.2".
- C03 (rotation formula attributed to PadicMeasuresIwasawaAlgebras Layer 2) — not repaired: untouched; C01 above.
- N01 (words fused into code spans) — not repaired: untouched; N02 above.
- N02 ("2.Fa" on the *Needs* line of L3.13) — not repaired: untouched; N03 above.

## Verified sound

| Statement | Instances tried | Values computed (README side / supplier side) | Result | Change |
|---|---|---|---|---|
| L0.7 at `a = 0`, `r = 1`: `R⁺` is the open-disc algebra of LocallyAnalyticDistributions §1.2 | `ΣTⁿ`; `Σ3⁻ⁿTⁿ` over `ℚ₃` at `ρ = 1/2`; `T²` | `ρⁿ → 0`: in / `(3/2)ⁿ ↛ 0`: out / in; §1.2 Checks give the same three verdicts | agree | none |
| L0.7: that algebra is the target of the Amice transform of §1.1 | `δ_{−1}`; derivative at 0; `exp(T)` | `(1+T)⁻¹`, coefficients `±1`: in; `log(1+T)`, `‖1/n‖ρⁿ ≤ nρⁿ → 0`: in; `exp(T)` radius `p^(−1/(p−1)) < 1`: out; §1.1 Checks: same | agree; §1.1 names `R⁺` and the bijection | none |
| L0 Dependencies: §1.5 gives primitives modulo locally constant functions (used by L0.9) | indicator of `pℤ_p` | derivative 0, not constant / §1.5: kernel of `d/dx` on `LA(ℤ_p, K)` is the locally constant functions | agree | none |
| Scope bullet and contract: "multiplication by `x`", "restriction to `ℤ_p^×`" | `λ = δ_a`; `δ_0`, `δ_1` | `∂(1+T)^a = a(1+T)^a = A_{aδ_a}`; `(1 − φψ)δ_0 = 0`, `(1 − φψ)δ_1 = δ_1` / §1.1 `A_{xμ} = ∂A_μ`, `Res_{ℤ_p^×} = 1 − φψ`; §1.4 same | agree | none |

The rows for untouched statements stand as in the previous review, of `c60d14a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| L0.7 | LocallyAnalyticDistributions §1.2 | yes, at this head ("Series on the open disc") | yes: open unit-disc algebra over any complete nontrivially normed ultrametric `K`, evaluation, comparison with native analytic series | generality matches L0.7 |
| L0.7 (prose) | LocallyAnalyticDistributions §1.1 | yes ("The Amice transform of distributions") | yes: bijection of `D(ℤ_p, L)` onto `R⁺` | written without the roadmap's name (N01); not a need of the target |
| Layer L0 Dependencies | LocallyAnalyticDistributions §§1.2 and 1.5 | yes | yes: §1.2 as above; §1.5 "Local primitives with a radius loss" | matches the *Needs* lines of L0.7 and L0.9, the only L0 targets citing this supplier |
| Scope bullet | LocallyAnalyticDistributions §§1.1, 1.2, 1.4 and 1.5 | yes | yes, each gloss: distributions and Amice (§1.1), open-disc series and evaluation (§1.2), unit restriction (§§1.1, 1.4), primitives (§1.5) | equals the union of the *Needs* citations (L0.7, L0.9, L3.5, L3.6, L3.25, L3.32) |
| Contract entry | LocallyAnalyticDistributions §§1.1, 1.2, 1.4 and 1.5 | yes | yes, as above; multiplication by `x` is §1.1 and §1.4 | |

- Source locators checked against the text: none this round; the change touches no locator.
- Library declarations opened: none; the change names none. `Suggested.lean` is unchanged since `c60d14a`.
- Cross-roadmap citations resolved: 5 changed passages, 4 distinct sections of LocallyAnalyticDistributions (§§1.1, 1.2, 1.4, 1.5) read at this head, where the pull request changes only that roadmap's Dependencies lines and consumer list, not Layer 1's units; PadicMeasuresIwasawaAlgebras §2.4 read on main for C01.
- Dependency check: `depcheck: 55 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ColemanIntegration/Suggested.lean`: five `declaration uses sorry` warnings (lines 52, 68, 76, 97, 118), nothing else.
- Fingerprint changes: 87 units of this folder, all recorded and read as editorial. The edits are section-level citations in place of "Layer 1", the wording of L0.7 and the layer's Dependencies paragraph; no hypothesis or conclusion changes and each cited section states what the unit rested on. Editorial is right.
- Record against the merge base: 4 layers on both sides; no heading, item or Lean declaration removed, added or retitled. `metadata.toml` has `core = true`. No change outside the pull request's own folders and its fingerprint record.
- Description against the head: "It updates the supplier summaries to match the individual targets" now holds for this folder; title and the sentence on Amice citations hold. The prerequisite counts concern other folders and were not recomputed.

Overlap check: read ColemanIntegrationPartII, PolylogarithmFunctions and PadicHodgeRegulators (main; the last also open); the change adds no object and LocallyAnalyticDistributions remains the single owner of `R⁺` and the Amice transform; nothing shared. No open pull request changes this roadmap, drops an id it cites, or cites an id it drops.

Source independence: changed passages only; the 5 changed passages are descriptions of supplier sections and carry no new source wording; no source text was compared this round and none is shared. Arrangement not compared (no layer added, removed or reordered). Largest share of locators, as earlier rounds counted: RJW, 107 of about 535.

Research link: L3.28 is Coleman's 1982 formula for Kubota–Leopoldt values at positive integers (RJW Thm. 6.7). L3.15 is Besser–de Jeu 2003, Thm. 1.12. L1 underlies Chabauty–Coleman computations (Balakrishnan–Bradshaw–Kedlaya 2010). Rests on the README's Summary and references, and on RJW as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README gives them: Rodrigues Jacinto–Williams, Essential Number Theory 4 (2025); Besser–de Jeu, Ann. Sci. École Norm. Sup. 36 (2003); Besser, Math. Ann. 322 (2002). Only RJW's arXiv v2 was opened this round; the pull request's author is an author of none.

## Not verifiable

- RJW Rem. 3.39, BH §1.3.1 and BT §5 (the locators of L0.7): not reopened this round; the change does not touch what they are cited for.

Automatic checks set aside as false positives: on a rerun, the check for changes outside the folder lists seven other roadmap READMEs this pull request revises; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- **Licence.** BH (lecture notes, cited in L0.7 and L0.9 among others) is cited from a copy on its author's page (README References); it was not fetched, so its host class was not confirmed.
