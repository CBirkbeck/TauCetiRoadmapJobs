# Review of EntropyMethodAndProductConcentration (pull request #3057 at 1711365)

**Verdict:** accepted

**Summary.** Accepted. The previous review had no findings; the 68 lines changed since restrict `T₁(C)` to laws of finite relative entropy, move Lévy's inequalities and the symmetric Hoffmann-Jørgensen form from normed groups to real normed spaces, and link SeriesOfIndependentRandomVariables, and each change is mathematically correct: the two new negative controls were recomputed and checked in Lean. There are no findings and no small corrections, one format note and one question for the author. For the humans, as before: Boucheron–Lugosi–Massart and four of the other five books could not be read legally, so most page locators remain unchecked.

## N01 — The `*Needs:*` line of 7.3 names 7.2 for all three forms

The new opening paragraph of 7.3 says that the tail and moment forms use only the triangle inequality and that only the symmetric tail form uses 7.2, but the line after the proof route (README line 893) still reads `*Needs:* 7.2` for the whole section. An implementer of the tail or moment form in a normed group is not blocked by 7.2; "*Needs:* 7.2 (symmetric tail form only)" would say so.

## Questions for the author

- In the definition of 5.1 (README line 586) the restricted inequality at `C = 0` is called "the reading `√(2 · 0 · ∞) = ∞` of the sources". Do van Handel Theorem 4.8 or Ledoux Proposition 6.1 treat `C = 0` or state a convention for `0 · ∞`? If they only consider `C > 0`, "the natural reading" would be more accurate than attributing it to them. Neither text could be opened in this round, so this is not a required change.

## Previous findings

- none: the previous review, of `67e3431`, accepted with no finding, no small correction and no format note; its R01 and R02 of the first round stay repaired (the routes of 4.4 and 6.3 and the boundary sentence of 7.2 are unchanged in this diff).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 `SatisfiesT1`, restricted to `D(ν‖μ) < ∞` | `C > 0`, `D = ∞`; `C = 0`, `μ = δ₀`, `ν = δ₁` | `2·C·∞ = ∞`: old and new agree; `klDiv δ₁ δ₀ = ∞`, `2·0·∞ = 0` in `ℝ≥0∞` (Lean probe), `W₁² = 1 > 0` | restriction changes only `C = 0` | none |
| 5.1 `satisfiesT1_iff` at `C = 0` | `μ = δ₀`; general `μ` with every `1`-Lipschitz `f` a.s. constant | `δ₀`: only `ν = δ₀` finite, `W₁ = 0`; mgf of `f − f(0)` is `1 ≤ e⁰`. General: `d(x,·)` a.s. constant forces `μ⊗μ`-a.e. `d = 0`; `ν ≪ μ` gives `W₁ = 0` | iff holds at `C = 0` | none |
| 5.1 new Check (negative control) | unrestricted `T₁(0)` at `ν = δ₁` against the sub-Gaussian side | left side false (`1 > 0`), right side true: unrestricted iff false at `C = 0` | Check true, tests the restriction | none |
| 7.2 `levy` in a real normed space | `AddCircle 1`, constant `X i = 1/2`, `N = 2`, `t = 1/4` | Lean probe: `‖1/2‖ = 1/2`, `−1/2 = 1/2`; `S₂ = 0`; left sides `1`, right sides `2·0 = 0` | normed-group form false; `NormedSpace ℝ` needed (`‖2x‖ = 2‖x‖`) | none |
| 7.2 new Check | instances on `AddCircle 1` | normed group, Borel, second countable all resolve (Lean probe), so the example met every former hypothesis | Check true | none |
| 7.3 `hoffmannJorgensen` in a normed group | proof with `τ` first `k`, `‖S_k‖ > t`; `AddCircle 1` example | `max > 3t+s`, `max‖X‖ ≤ s` ⇒ `max_{j>k}‖S_j − S_k‖ > 2t` ⇒ `max‖S_j‖ > t`; only triangle inequality. Example: `1/2 > 3t+s` ⇒ right side `≥ 1` | true without scalars | none |
| 7.3 moment form in a normed group | integrate tail form with `s = t` over `u > t₀`; `E max‖X i‖^p < ∞` | `E M^p ≤ (4t₀)^p + 4^p P(M>t₀) E M^p + 4^p E max‖X‖^p`, `P(M>t₀) ≤ (2·4^p)⁻¹`; then `M ≤ ∑‖X i‖ ∈ L_p` | true, triangle inequality only | none |
| 7.3 `hoffmannJorgensen_symmetric` | signature against README | `[NormedSpace ℝ E]` in the Lean binder; README "stated in a real normed space" | agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `67e3431`.

- Source locators checked against the text: 0 (the changed passages cite van Handel Theorem 4.8, Ledoux Proposition 6.1 and Ledoux–Talagrand Propositions 2.3, 6.7, 6.8; none readable this round).
- Library declarations opened at the pin by elaboration: `AddCircle`, `AddCircle.norm_eq`, `AddCircle.coe_eq_zero_iff`, `InformationTheory.klDiv_of_not_ac`, the `NormedAddCommGroup`, `BorelSpace` and `SecondCountableTopology` instances of `AddCircle (1 : ℝ)`.
- Cross-roadmap citations resolved: SeriesOfIndependentRandomVariables §2.2 is on main ("2.2 Lévy's inequalities for symmetric summands", `levy_symmetric`), so the new relative links resolve; the citation resolver reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (45 declarations), no `set_option`, no `lemma`. `levy` and `hoffmannJorgensen_symmetric` carry `[NormedSpace ℝ E]` in their own signatures; `hoffmannJorgensen` and the moment form do not, as the README says.
- Padding, decided by reading: the two restated theorems (`levy`, `hoffmannJorgensen_symmetric`) and `satisfiesT1_iff` do not hold by unfolding or one library lemma; the definition `SatisfiesT1` has a real body.
- Pull request text: the description says "real normed space" for Layer 7 and places SeriesOfIndependentRandomVariables on main, both true at this head; 45 theorems with `sorry` matches the elaboration.

Overlap check: read LogConcaveFunctionalInequalities, PACBayesBounds, StatisticalLearningTheory (as in the previous reviews) and SeriesOfIndependentRandomVariables on main; Lévy's inequalities for real symmetric summands: SeriesOfIndependentRandomVariables §2.2; the real-normed-space form and the bound for `max ‖X i‖`: this roadmap; `T₁` and Marton: this roadmap (LogConcaveFunctionalInequalities leaves them out); the other shared objects as in the previous review.

Source independence: changed passages only; 5 changed passages (the definition and the new Check of 5.1, the new Check of 7.2, the opening paragraph of 7.3, the scope sentence) are the roadmap's own computations and could be set beside 0 sources, none of the cited texts being readable; largest share Boucheron–Lugosi–Massart, about 60 of 100 page locators, unread; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3–6 state the entropy and transport methods (Ledoux 2001; Boucheron–Lugosi–Massart 2013; Marton's inequality) and reach Talagrand's convex distance inequality (Talagrand 1995) and Bousquet's inequality for suprema of empirical processes (Bousquet 2002), used in empirical-process and model-selection theory (Massart 2007); this rests on the README's references and on van Handel's notes.

## Not verifiable

- van Handel, *Probability in High Dimension*, Theorem 4.8 (5.1): the sources service did not accept the Princeton page as an author's page this round; no other legal copy was looked for.
- Ledoux–Talagrand 1991, Propositions 2.3, 6.7 and 6.8, pp. 47, 155–156 (the sampled 7.2 and 7.3): paywalled.
- Boucheron–Lugosi–Massart 2013, Ledoux 2001, Massart 2007, Bercu–Delyon–Rio 2015: no legal copy, as in the previous review; the sampled targets outside the changed passages were not rechecked.

Automatic checks set aside as false positives: the remark that a section comment in `Suggested.lean` has no declaration under it concerns the final block of `#check` lines that pin library declarations, which is what that heading is for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Boucheron–Lugosi–Massart 2013 carries about 60 of the README's 100 page locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Not tested.** Ledoux 2001, Ledoux–Talagrand 1991, Massart 2007 and Bercu–Delyon–Rio 2015 could not be read; the theorems cited to them were recomputed, their locators were not checked.
- **Licence.** van Handel's *Probability in High Dimension* (README References) is an unpublished set of lecture notes on the author's Princeton page; it is cited only beside published sources.
