# Review of LogConcaveFunctionalInequalities (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `27a7651`, so this round read the pull request's title and description against the head, and they describe this folder's change correctly (one bullet of six lines in *Scope and ownership*, on the boundary with MarkovDiffusionOperators 9.2). Accepted: no finding; three small corrections and two format notes, all carried from the previous review and all on text this pull request does not touch, none blocking. The status of van Handel's lecture notes as a source remains for the human reviewers.

## C01 — Untouched text: README, *Prior formalization*, last paragraph (line 648): markov-semigroups does not prove the Holley–Stroock perturbation, and proves hypercontractivity only for the standard Gaussian law

Carried; the sentence "markov-semigroups the Holley–Stroock perturbation and hypercontractivity" is unchanged. As read in an earlier review at commit 0b5dd80 of that repository, `MarkovSemigroups/Abstract/HolleyStroock.lean` has no declaration, and in `MarkovSemigroups/Abstract/Hypercontractivity.lean` the passage from a logarithmic Sobolev inequality to hypercontractivity is the axiom `gross_lsi_implies_hypercontractive`.

The text that would be right: "and markov-semigroups proves hypercontractivity for the standard Gaussian law on `Fin n → ℝ` (the abstract statement is one of its axioms) and announces the Holley–Stroock perturbation without stating it". For a separate pull request.

## C02 — Untouched text: README, route of 3.1, first bullet (line 371): the logarithmic Sobolev inequality is applied to a measure on `E × E`, where the roadmap's definition does not exist

Carried, unchanged: the product `μ ⊗ N(0, C I)` "satisfies the inequality with constant `C`", while the inequality is defined in the Conventions and in `Suggested.lean` only for measures on `E = EuclideanSpace ℝ (Fin d)`; `E × E` with Mathlib's product norm is not an inner product space, so `gradient` is not available on it. One clause would do: the product is read on `EuclideanSpace ℝ (Fin (d + d))` through the evident linear isometry. For a separate pull request.

## C03 — Untouched text: README 1.2 (lines 111–116) does not relate the two predicates defined here to the ones the pinned Tau Ceti has, which MarkovDiffusionOperators 9.2 is stated with

Carried, unchanged. The bullet on 9.2 sets "the Poincaré and logarithmic Sobolev inequalities" of 2.3–2.4 beside those of 9.2, but they are two predicates of the same name: here `LogSobolevInequality μ C` and `PoincareInequality μ C` quantify over `C¹` functions that are bounded with a bounded gradient; 9.2 concludes Tau Ceti's `MeasureTheory.Measure.PoincareInequality` and `MeasureTheory.Measure.LogSobolevInequality` (`TauCeti/Probability/Concentration/Poincare/LogSobolev.lean`), in the same normalisation, for `C^∞` functions under integrability conditions.

A sentence in 1.2 would settle it: name the two Tau Ceti predicates, say that the normalisation is the same and the class of test functions differs, and either state the equivalence for probability measures as a target or say that it is not claimed. For a separate pull request.

## N01 — Untouched text: README, second Check of 1.1 (line 102)

Carried: "`V(x) = ‖x‖` is not strongly convex" needs "for `d ≥ 1`"; the third Check of the same list says that for `d = 0` every `V` is `κ`-strongly convex for every `κ`.

## N02 — Untouched text: README, Summary, fourth item (lines 26–29)

Carried: 4.1, 4.2 and both Lean statements assume `V` continuously differentiable; the summary's Fokker–Planck item does not say so.

## Previous findings

The previous review (of `27a7651`) had no finding (P1 or P2). Its remarks, at this head (the folder is unchanged):

- C01 (Holley–Stroock and hypercontractivity) — not repaired; untouched: "markov-semigroups the Holley–Stroock perturbation and hypercontractivity". C01 above.
- C02 (route of 3.1 on `E × E`) — not repaired; untouched: "The product satisfies the inequality with constant `C`". C02 above.
- C03 (the two pairs of predicates) — not repaired; untouched. C03 above.
- N01, N02 — not repaired; untouched. N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope bullet (cited by the description): MarkovDiffusionOperators 9.2 gives constant `1/ρ` for a probability measure `h · N(0, ρ⁻¹ I)`, `h` log-concave | `d = 1`, `f = x`: `h = 1`; `h = 2·1_{x ≥ 0}`; `h = 2` | `Var = 1/ρ = (1/ρ)·∫|f′|²`; `Var = (1 − 2/π)/ρ ≈ 0.363/ρ ≤ 1/ρ`; total mass `2`, excluded by "probability measure" | true as written | none |
| Same bullet against 9.2 at this head | hypotheses, conclusion, route of 9.2 | 9.2: `μ = h · γ_ρ` probability, `h` measurable and `TauCeti.LogConcave`; both inequalities with `1/ρ`; Ornstein–Uhlenbeck regularisation, then the Gibbs item of 9.1 | agrees clause by clause | none |

The rows for untouched statements stand as in the previous review, of `27a7651`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, bullet on log-concave perturbations | MarkovDiffusionOperators 9.2 | yes, at this head (added by this pull request; the roadmap is on `main`) | yes: both inequalities with constant `1/ρ` for a probability measure `h · γ_ρ`, `h` log-concave | a boundary sentence; no `*Needs:*` line cites it and nothing here consumes it |

- Source locators checked against the text: 0 this round; the folder is unchanged and the sample's targets 1.1–4.2 are untouched text that earlier reviews read.
- Library declarations opened at the pin: 0 new; the two Tau Ceti predicates of C03 stand as read before.
- Cross-roadmap citations resolved: 1 (the table above). Since `27a7651`, MarkovDiffusionOperators 9.2 changed only by a locator ("[Caffarelli2000, Theorem 11]"); its statement, its route and its sentence naming 2.3–2.4 here as the finite case are unchanged. The three declarations the description names for 9.2 are in `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`.
- README at the merge base against the head: 0 layers or items removed, 0 ids changed; 6 lines inserted in one list. `Suggested.lean` unchanged.
- Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed for this folder. Elaboration of `Suggested.lean`: eight `sorry` warnings and nothing else.
- Pull-request text against the head: the title and the description's line for this folder ("Scope bullet fixing the boundary with that new §9.2") agree with the diff: the roadmap is revised by one scope bullet, no section, headline theorem, Lean declaration or supplier is added or removed. The description's account of 9.2 (Layer 9 split into 9.1 and 9.2, three declarations) agrees with the head. The other open pull request that changes this roadmap merges cleanly with this one, and this head merges cleanly with `main`.
- No change outside the seven folders the pull request owns.

Overlap check: read MarkovDiffusionOperators (main, and as this pull request changes it), DiffusionReverseStepKLBound and OrnsteinUhlenbeckSemigroup (main). The Bakry–Émery inequalities for finite-valued strongly convex potentials on the whole space: owner this roadmap (2.3–2.4), named as owner in MarkovDiffusionOperators 9.2. The same inequalities for log-concave perturbations of a Gaussian law that vanish or are singular: owner MarkovDiffusionOperators 9.2, as the bullet says. Nothing has two owners.

Source independence: changed passages only; no passage changed since `27a7651`, so 0 passages compared this round (the bullet was compared with GozlanLeonard2010 at Corollary 7.3 and Proposition 8.11 in the previous review, none shared); largest share of the locators GozlanLeonard2010, 10 of 14 as counted earlier; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2 and 3 state the Bakry–Émery criterion (Bakry–Émery 1985), Talagrand's transport inequality, the HWI inequality and the Otto–Villani theorem in the forms of Gozlan–Léonard 2010, Corollaries 7.2–7.4 and Theorem 8.12; the scope bullet places them beside the singular log-concave case used for one-dimensional Coulomb and Riesz gases. Rests on the README and the source read.

## Not verifiable

- 4.1 and 4.2, van Handel, Theorem 3.20: not read (untouched text; earlier reviews could not obtain the text either).
- Bakry–Émery, Corollaire 2 and Proposition 4 (2.3): not reread this round.
- The outside repository behind C01 was not reread this round; the remark rests on the reading of an earlier review.

## Source issues

- none

## For the human reviewers

- **Licence.** van Handel's *Probability in High Dimension* (cited for 4.1 and 4.2) is an unpublished set of lecture notes on a university page; its text was not read in this or the earlier reviews. Untouched by this pull request.
