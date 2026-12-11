# Review of LogConcaveFunctionalInequalities (pull request #5420 at 90c5486)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `d2ef351`. The change is one bullet in *Scope and ownership* that fixes the boundary between 2.3–2.4 here and the new MarkovDiffusionOperators 9.2; it was read against that section at this head, against the pinned Tau Ceti definitions that 9.2 is stated with, and against the Gozlan–Léonard locators of 2.3 and 2.4, and it changes no statement. Accepted: no finding; four small corrections (one on the new bullet, three on untouched text) and two format notes on untouched text, none blocking. The status of van Handel's lecture notes as a source remains for the human reviewers.

## C01 — The new bullet states the inequalities for `h · N(0, ρ⁻¹ I)` and for "the restriction" of a law without saying that the measure is normalised

In the bullet added to *Scope and ownership* (README lines 575–579), the inequalities with constant `1/ρ` are attributed to `h · N(0, ρ⁻¹ I)` "with `h` log-concave", with the example "the restriction of a strongly log-concave law to a convex set". Read literally neither is a probability measure, and then the statement fails: testing on `f = 1`, a finite measure that satisfies a Poincaré inequality is zero or has mass `1` (Tau Ceti `MeasureTheory.Measure.PoincareInequality.eq_zero_or_measure_univ_eq_one`, `TauCeti/Probability/Concentration/Poincare/LogSobolev.lean`), so `h = 2` or an unnormalised restriction to a half-space (mass `1/2`) satisfies none. MarkovDiffusionOperators 9.2 itself assumes that `μ = h · γ_ρ` is a probability measure.

The smallest change: "for a probability measure `h · N(0, ρ⁻¹ I)` with `h` log-concave, possibly vanishing or singular (for instance a strongly log-concave law conditioned on a convex set of positive measure)".

## C02 — Untouched text: README, *Prior formalization*, last paragraph (line 647): markov-semigroups does not prove the Holley–Stroock perturbation, and proves hypercontractivity only for the standard Gaussian law

Carried from the previous review; the sentence "markov-semigroups the Holley–Stroock perturbation and hypercontractivity" is unchanged. Reread at commit 0b5dd80 of that repository: `MarkovSemigroups/Abstract/HolleyStroock.lean` has 43 lines and no declaration, and in `MarkovSemigroups/Abstract/Hypercontractivity.lean` the passage from a logarithmic Sobolev inequality to hypercontractivity is the axiom `gross_lsi_implies_hypercontractive` (with `gross_hypercontractive_implies_lsi` and `stroock_varopoulos` also axioms).

The text that would be right: "and markov-semigroups proves hypercontractivity for the standard Gaussian law on `Fin n → ℝ` (the abstract statement is one of its axioms) and announces the Holley–Stroock perturbation without stating it". For a separate pull request.

## C03 — Untouched text: README, route of 3.1, first bullet (line 371): the logarithmic Sobolev inequality is applied to a measure on `E × E`, where the roadmap's definition does not exist

Carried, unchanged: the product `μ ⊗ N(0, C I)` "satisfies the inequality with constant `C`", while the inequality is defined in the Conventions and in `Suggested.lean` only for measures on `E = EuclideanSpace ℝ (Fin d)`; `E × E` with Mathlib's product norm is not an inner product space, so `gradient` is not available on it. One clause would do: the product is read on `EuclideanSpace ℝ (Fin (d + d))` through the evident linear isometry. For a separate pull request.

## C04 — Untouched text: README 1.2 (lines 111–116) and the Conventions do not relate the two predicates defined here to the ones the pinned Tau Ceti has, which MarkovDiffusionOperators 9.2 is stated with

The new bullet sets 2.3–2.4 beside MarkovDiffusionOperators 9.2 as "the Poincaré and logarithmic Sobolev inequalities" on both sides, but they are two different predicates of the same name. Here `LogSobolevInequality μ C` and `PoincareInequality μ C` quantify over `C¹` functions that are bounded with a bounded gradient. The pinned Tau Ceti has `MeasureTheory.Measure.PoincareInequality` and `MeasureTheory.Measure.LogSobolevInequality` (`TauCeti/Probability/Concentration/Poincare/LogSobolev.lean`), in the same normalisation `Var ≤ C ∫ ‖∇f‖²` and `Ent(f²) ≤ 2C ∫ ‖∇f‖²`, for `C^∞` functions under integrability conditions and with `‖fderiv ℝ f x‖` for the gradient norm; 9.2 concludes those. Section 1.2 says only that RandomMatrices has no Lean definition, so a reader cannot tell that a library definition exists or how the two classes compare.

A sentence in 1.2 would settle it: name the two Tau Ceti predicates, say that the normalisation is the same and the class of test functions differs, and either state the equivalence for probability measures as a target or say that it is not claimed. For a separate pull request; the new bullet needs no change for it.

## N01 — Untouched text: README, second Check of 1.1 (line 102)

Carried: "`V(x) = ‖x‖` is not strongly convex" needs "for `d ≥ 1`"; the third Check of the same list says that for `d = 0` every `V` is `κ`-strongly convex for every `κ`.

## N02 — Untouched text: README, Summary, fourth item (lines 26–29)

Carried: 4.1, 4.2 and both Lean statements assume `V` continuously differentiable; the summary's Fokker–Planck item does not say so.

## Previous findings

The previous review (of this folder before it merged) had no finding (P1 or P2). Its remarks, at this head:

- C01 (Holley–Stroock and hypercontractivity) — not repaired; untouched text the change does not affect. C02 above.
- C02 (route of 3.1 on `E × E`) — not repaired; untouched. C03 above.
- C03 (description of the earlier pull request) — no longer applies: this pull request has its own description, which says of this folder "Scope bullet fixing the boundary with that new §9.2", and that is what the head shows.
- N01 (one file given for two declarations in the 4.1 bullet of *Prior formalization*) — not repaired; untouched; not reread against the outside repository this round, so not raised again.
- N02, N03 — not repaired; untouched. N01 and N02 above.
- N04 (pages for the two Bakry–Émery locators in 2.3) — not repaired; untouched; the source was not reread this round, so not raised again.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New bullet: 9.2 gives constant `1/ρ` for `h · N(0, ρ⁻¹ I)`, `h` log-concave | `h = 1`, `f = x`, `d = 1`; `h = 2·1_{x ≥ 0}`, `f = x`; `h = 2` | `Var = 1/ρ = (1/ρ)·1`; `Var = (1 − 2/π)/ρ ≈ 0.363/ρ < 1/ρ`; mass `2`, `f = 1` fails | true for probability measures; normalisation unsaid | C01 |
| New bullet: "restriction of a strongly log-concave law to a convex set" is of that form | `e^{−V} 1_D` with `V` `κ`-strongly convex; `V = x²/2 + x⁴/4`, `D = [0, ∞)` | `h ∝ 1_D exp(−(V − κ‖x‖²/2))`, exponent convex by Mathlib `strongConvexOn_iff_convex`; here `h ∝ 1_D e^{−x⁴/4}`, `ρ = 1` | instance correct with `ρ = κ`, once normalised and `D` of positive measure | C01 |
| New bullet: "2.3 and 2.4 here keep the finite-valued strongly convex potentials … no smoothness assumed" | `logSobolevInequality_gibbsMeasure` signature; `V = ‖x‖²/2 + |x₁|` | hypotheses `0 < κ`, `StrongConvexOn univ κ V`, `V : E → ℝ`; no `ContDiff`; the example is `1`-strongly convex, not `C¹` | as described | none |
| Constants of 2.3 and 9.2 agree on the common case `h = e^{−W}`, `W` convex finite | `V = W + ρ‖x‖²/2` | here `1/κ` with `κ = ρ`, `Ent(f²) ≤ 2C∫‖∇f‖²`; Tau Ceti's predicate `2 * C *` as well | same normalisation; test classes differ | C04 |
| 2.3, Gozlan–Léonard Corollary 7.3, p. 32 | `f = g²` in their `LS(2/κ)` | `H(fμ‖μ) ≤ (2/κ)∫‖∇√f‖²` becomes `Ent(g²) ≤ (2/κ)∫‖∇g‖²`, constant `1/κ` here; `V` of class `C²`, `κ > 0` | locator and hypotheses as cited | none |
| 2.4, Gozlan–Léonard Proposition 8.11, p. 41 | `C = 2/κ` | `T₂(C)` gives `P(C/2) = P(1/κ)`; probability measure on `ℝ^k` | locator and constant as cited | none |
| *Prior formalization*, Holley–Stroock sentence | the two files at commit 0b5dd80 | 43 lines, 0 declarations; three `axiom` lines in the hypercontractivity file | sentence overstates | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, new bullet | MarkovDiffusionOperators 9.2 | yes, at this head (added by this pull request; the roadmap is on `main`) | yes: both inequalities with constant `1/ρ`, `h` measurable and log-concave, by Ornstein–Uhlenbeck regularisation and the Gibbs item of 9.1 | a boundary sentence; no `*Needs:*` line cites it and nothing here consumes it |

- Source locators checked against the text: 2 (GozlanLeonard2010, Corollary 7.3 at line 1713 on printed p. 32; Proposition 8.11 at line 2191 on printed p. 41). The other sampled targets lie in text the change neither touches nor affects.
- Library declarations opened at the pins: Tau Ceti `MeasureTheory.Measure.PoincareInequality`, `MeasureTheory.Measure.LogSobolevInequality`, `MeasureTheory.Measure.PoincareInequality.eq_zero_or_measure_univ_eq_one` (`TauCeti/Probability/Concentration/Poincare/LogSobolev.lean`), `MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport` (`TauCeti/Probability/Concentration/Poincare/CompactSupport.lean`); Mathlib `strongConvexOn_iff_convex` (`Mathlib/Analysis/Convex/Strong.lean`).
- Cross-roadmap citations resolved: 1 added (the table above). MarkovDiffusionOperators names this roadmap as owner of 2.3–2.4 in its 9.1, 9.2, Downstream consumers and Scope; CoulombAndRieszGases 2.4 consumes MarkovDiffusionOperators 9.2 and cites nothing of this roadmap.
- README at the merge base against the head: 0 layers or items removed, 0 ids changed; 5 lines inserted in one list, 0 deleted. `Suggested.lean` unchanged.
- Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean`: eight `sorry` warnings and nothing else.
- Pull-request text against the head: the description's line for this folder agrees with the diff; it names the other folders it changes. The open pull request that also changes this roadmap merges cleanly with this one.
- The downstream-use check and the one-tactic probes belong to a full review; `Suggested.lean` is unchanged since the text was accepted.

Overlap check: read MarkovDiffusionOperators (main, and as this pull request changes it), DiffusionReverseStepKLBound, OrnsteinUhlenbeckSemigroup and EntropyMethodAndProductConcentration (main). The Bakry–Émery inequalities for finite-valued strongly convex potentials on the whole space: owner this roadmap (2.3–2.4), which MarkovDiffusionOperators names as owner in 9.1 and 9.2. The same inequalities for log-concave perturbations of a Gaussian law that vanish or are singular: owner MarkovDiffusionOperators 9.2, as the new bullet says; 9.2 contains the finite case as a special case and says that case is this roadmap's theorem. DiffusionReverseStepKLBound consumes 1.1–1.3 and 2.3 and owns nothing here; EntropyMethodAndProductConcentration names this roadmap as owner of the transport inequalities. Nothing has two owners.

Source independence: changed passages only; the 5 added lines and the statements of 2.3 and 2.4 they refer to (3 passages) compared with 1 source (GozlanLeonard2010 at Corollary 7.3 and Proposition 8.11), none shared; largest share of the locators GozlanLeonard2010, 10 of 14 as counted in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 2 and 3 state the Bakry–Émery criterion (Bakry–Émery 1985), Talagrand's transport inequality, the HWI inequality and the Otto–Villani theorem in the forms of Gozlan–Léonard 2010, Corollaries 7.2–7.4 and Theorem 8.12; the new bullet places them beside the singular log-concave case used for one-dimensional Coulomb and Riesz gases. Rests on the README and the source read.

## Not verifiable

- 4.1 and 4.2, van Handel, Theorem 3.20: not read (not in changed or affected text; the previous review could not obtain the text either).
- Bakry–Émery, Corollaire 2 and Proposition 4 (2.3): not reread this round; the Gozlan–Léonard locator of the same statement was.
- That the two classes of test functions (C04) give equivalent inequalities for every probability measure was not proved here; it is raised as a request to state the relation, not as a claim.

## Source issues

- none

## For the human reviewers

- **Licence.** van Handel's *Probability in High Dimension* (cited for 4.1 and 4.2) is an unpublished set of lecture notes on a university page; its text was not read in this or the previous review. Untouched by this pull request.
