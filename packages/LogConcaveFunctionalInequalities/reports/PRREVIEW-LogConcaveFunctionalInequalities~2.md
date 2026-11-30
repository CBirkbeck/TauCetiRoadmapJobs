# Review of LogConcaveFunctionalInequalities (pull request #2778 at a3f0968)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review is one added passage in the README, on two outside formalizations, and it alters no statement; the earlier acceptance of the mathematics stands. The passage was checked declaration by declaration against the two repositories at the commits it names, and one sentence of it is wrong: the Holley–Stroock perturbation is not proved in markov-semigroups, and hypercontractivity is proved there only for the standard Gaussian law. There are three small corrections (that sentence, the route of 3.1 from the previous review, and the description's silence on the new passage) and four format notes, none blocking. The status of van Handel's notes as a source remains for the human reviewers.

## C01 — markov-semigroups does not prove the Holley–Stroock perturbation, and proves hypercontractivity only for the standard Gaussian law

The last paragraph of *Prior formalization* (README line 642) says that markov-semigroups proves "the Holley–Stroock perturbation and hypercontractivity". A reader who goes there for either finds less than promised. At commit 0b5dd80, `MarkovSemigroups/Abstract/HolleyStroock.lean` is 43 lines of module comment that announce three results and declare none; no declaration of that name exists anywhere in the repository. Hypercontractivity from a logarithmic Sobolev inequality is, in the abstract setting, the axiom `gross_lsi_implies_hypercontractive` (`MarkovSemigroups/Abstract/Hypercontractivity.lean`, line 648, with its converse at line 658 and `stroock_varopoulos` at line 621); what is proved is the Gaussian case, `stdGaussianFin_isHypercontractive` (`Instances/WorkInProgress/EuclideanHypercontractive.lean`, line 482).

The smallest change: "and markov-semigroups proves hypercontractivity for the standard Gaussian law on `Fin n → ℝ` (the abstract statement is one of its axioms) and announces the Holley–Stroock perturbation without stating it".

## C02 — The route of 3.1 applies the logarithmic Sobolev inequality to a measure on `E × E`, where the roadmap's definition does not exist

Carried from the previous review; the text is unchanged. In the first bullet of the route of 3.1 (README line 371) the product `μ ⊗ N(0, C I)` "satisfies the inequality with constant `C`", while the inequality is defined, in the Conventions and in `Suggested.lean`, only for measures on `E = EuclideanSpace ℝ (Fin d)`; `E × E` with Mathlib's product norm is not an inner product space, so `gradient` is not available on it and the route stops at its first step.

One clause in that bullet would do: the product is read on `EuclideanSpace ℝ (Fin (d + d))` through the evident linear isometry, under which the map `(x, y) ↦ x + √(ε/C) y` and the tensorization of RandomMatrices 2.2 are transported. Alternatively the two definitions would be stated for every finite-dimensional real inner product space.

## C03 — The description does not mention the *Prior formalization* passage, and its sentence on outside formalizations no longer tells the whole story

The description's *Prior work* paragraph says "No outside formalization was used." The README now names two public repositories, says which of 1.2, 1.3, 2.3, 2.4 and 4.1 they prove in other settings, and tells an implementer that they "may reuse or adapt" them. The sentence is not contradicted (the README also says nothing was taken from them), but a reader of the description does not learn that the passage exists. The text that would be right: "No outside formalization was used; the README's Scope and ownership section records two (M. R. Douglas's markov-semigroups and M. Cipollina's SpinGlass, both Apache-2.0) that prove variants of 1.2, 1.3, 2.3, 2.4 and 4.1 in an abstract or Gaussian setting."

## N01 — The 4.1 bullet of *Prior formalization* gives one file for two declarations that live in different files

`hasDerivAt_entropy_ouSemigroup` is in `MarkovSemigroups/General/OUEntropyDecomposition.lean` (line 607); only `boltzmannEntropy_ouSemigroup_decay_le` is in `Instances/WorkInProgress/EuclideanEntropyDecay.lean` (line 181). The latter is also more than the integrated identity: it bounds `H(g) − H(Pₜg)` by `(1 − e^(−2t))/2 · I(g)`, using the decay of the Fisher information. In the same passage, "read through M. Cipollina's fork …, identical to it at commit 0b5dd80" tells how the text was read; "at commit 0b5dd80" says all a later reader needs.

## N02 — The second Check of 1.1 needs "for `d ≥ 1`" on its last sentence

Carried, unchanged: "`V(x) = ‖x‖` is not strongly convex" (README line 102) fails for `d = 0`, where every `V` is `κ`-strongly convex for every `κ`.

## N03 — The summary's Fokker–Planck item omits that `V` is continuously differentiable

Carried, unchanged: 4.1, 4.2 and both Lean statements assume `ContDiff ℝ 1 V`; the fourth item of the summary (README lines 26–29) does not say so.

## N04 — The two locators into Bakry–Émery carry no page

Carried, unchanged: in 2.3 (README lines 293–295), Corollaire 2 is on printed p. 199 and Proposition 4 on pp. 194–195 of the Numdam text.

## Previous findings

The previous review had no finding (P1 or P2); its small correction and format notes are accounted for here.

- C01 — not repaired: line 371 still reads that the product measure "satisfies the inequality with constant `C`" on `E × E`. Written again as C02.
- N01 — not repaired: line 102 unchanged. Written again as N02.
- N02 — not repaired: summary lines 26–29 unchanged. Written again as N03.
- N03 — not repaired: lines 293–295 unchanged. Written again as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2, as cited by the new passage ("constant `ρ > 0` where this roadmap has `C = 1/ρ`") | markov-semigroups `SatisfiesLogSobolev ρ`, `SatisfiesPoincare ρ` (DirichletForm.lean 114, 119); standard Gaussian, `f = x` | there `Ent(f²) ≤ (2/ρ)E`, `Var ≤ (1/ρ)E`; here `2C`, `C`; so `C = 1/ρ`. Gaussian: `Var = 1 = (1/1)·1` | dictionary correct | none |
| 1.2 "gives 1.2 for `C > 0`" | `logSobolev_implies_poincare_bounded` (DirichletForm.lean 971); test functions of the Conventions as core | needs `0 < ρ`, core `f`, `|f − ∫f| ≤ B`; bounded `C¹` functions with bounded gradient form a vector space containing constants, energy of constants 0 | claim true; `C ≤ 0` rightly excluded | none |
| 1.3 "case `d = 1`, `μ = γ`" | `Gaussian1D.fisherInfo` (OUEntropyDecomposition.lean 67) | `∫ (g′)²/g dγ`, real-valued; here `∫ ‖∇h‖²/h dμ` in `[0, ∞]` | same integrand | none |
| 2.3 "standard Gaussian on `Fin n → ℝ`, constant `1`" | `BakryEmerySpace.satisfiesLogSobolev` (CarreDuChamp.lean 227); `stdGaussianFin_satisfiesLogSobolev` (EuclideanHypercontractive.lean 471); `IsCoreFin` | `ρ = 1` gives `C = 1 = 1/κ` at `κ = 1`; core: `C^∞`, bounded, first and second partials bounded | as described | none |
| 2.4 Gaussian and Brascamp–Lieb | SpinGlass theorem (Gaussian_Poincare.lean 936); `brascampLieb_poincare` (BrascampLieb.lean 351); `LogConcaveMeasure` (line 70) | covariance `κ⁻¹I`: `Var ≤ (1/κ)∫‖∇f‖²`, bounded derivative only; `ρ‖v‖² ≤ Hess` gives `1/ρ`; resolvent and both identities are structure fields | as described | none |
| 4.1 Ornstein–Uhlenbeck case | `hasDerivAt_entropy_ouSemigroup` (OUEntropyDecomposition.lean 607); `boltzmannEntropy_ouSemigroup_decay_le` (EuclideanEntropyDecay.lean 181) | derivative `−fisherInfo(Pₜg)` at `t > 0`, `g` `C¹`, `ε ≤ g ≤ M`, `|g′| ≤ M`; second: `H(g) − H(Pₜg) ≤ (1 − e^(−2t))/2 · I(g)` | statement as described; file pointer N01 | N01 |
| "Not there … neither repository has the Wasserstein distance"; Holley–Stroock and hypercontractivity | all 64 and 218 Lean files at the named commits | Wasserstein: two comment lines, no declaration; HolleyStroock.lean: no declaration; Gross: axioms at lines 648, 658 | first claim true; last sentence false | C01 |

The rows for the statements the change does not touch stand as in the previous review, of `32900dd`.

- Outside repositories read at the commits the README names: mrdouglasny/markov-semigroups and its fork at 0b5dd80 (same commit hash, toolchain v4.30.0, Apache-2.0), or4nge19/SpinGlass at dc1d382 (toolchain v4.34.0-rc2, Apache-2.0). 12 declarations and 3 structures named in the passage opened; all exist with the stated hypotheses, with the one file pointer of N01.
- "No `sorry`", "no axiom in the files cited", "thirteen axioms elsewhere": no `sorry` term in either repository's Lean files (the word occurs in comments only); markov-semigroups has 13 `axiom` declarations, among them `poincare_of_lsi` (Abstract/Concentration.lean 351), none in the other files the passage cites; SpinGlass has none.
- Cross-roadmap citations in the changed passage: none added. Library declarations: none added.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration: `Suggested.lean` (unchanged) elaborates with eight `sorry` warnings and nothing else.
- Reuse: the 13 declaration names of `Suggested.lean` compared with the names in the two repositories (`SatisfiesLogSobolev`, `SatisfiesPoincare`, `fisherInfo`, `LogConcaveMeasure`, `BakryEmerySpace`): none coincides, and the statements are on different carriers.
- Pull-request text read against the head: title agrees; description agrees except C03. No change outside the folder.

Overlap check: read MarkovDiffusionOperators (open), DiffusionReverseStepKLBound and EntropyMethodAndProductConcentration (main) this round; OrnsteinUhlenbeckSemigroup, DifferentialEntropyAndEntropyPower, LogSobolevForMarkovChains and OptimalTransport stand as read in the previous review. The Bakry–Émery inequalities of strongly log-concave Gibbs laws: owner this roadmap (2.3–2.4), which MarkovDiffusionOperators names as owner and recovers by `Γ₂` as a second proof. The definitions of the two inequalities and Herbst's argument: owner RandomMatrices 2.2, as EntropyMethodAndProductConcentration also says. DiffusionReverseStepKLBound consumes 1.2, 1.3 and 2.3 of this roadmap and owns nothing here. Nothing has two owners.

Source independence: changed passages only; 6 passages of the added text compared with 2 sources (the module and declaration docstrings of markov-semigroups and SpinGlass), none shared; largest share of the locators unchanged, GozlanLeonard2010, 10 of 14; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 2 and 3 state the Bakry–Émery criterion (Bakry–Émery 1985), Talagrand's transport inequality, the HWI inequality and the Otto–Villani theorem in the forms of Gozlan–Léonard 2010, Corollaries 7.2–7.4 and Theorem 8.12, which attribute them to Talagrand, Otto–Villani, Cordero-Erausquin and Bobkov–Gentil–Ledoux; rests on the sources read.

## Not verifiable

- 4.1 and 4.2, van Handel, Theorem 3.20, pp. 63–64: not read in the previous review (the sources service declined the address) and not part of the change; the statements were checked there by computation.
- That the test functions of the Conventions, with the energy `∫ ⟪∇f, ∇g⟫ dμ`, form a `DirichletSpace` was checked by reading the class's fields, not by elaborating an instance.

## Source issues

- none

## For the human reviewers

- **Licence.** van Handel's *Probability in High Dimension* (cited for 4.1 and 4.2, README lines 445 and 481) is an unpublished set of lecture notes on a university page; the sources service could not classify the host, and its text was not read.
- **Licence.** README lines 589–643 name two Apache-2.0 repositories (mrdouglasny/markov-semigroups, or4nge19/SpinGlass) as reusable and say nothing was taken from them; no declaration name of `Suggested.lean` coincides with one of theirs.
