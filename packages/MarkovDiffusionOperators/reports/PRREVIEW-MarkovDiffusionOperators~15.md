# Review of MarkovDiffusionOperators (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `90c5486`. Accepted: the three §9.2 statements now declared in `Suggested.lean` (the reduction of Tau Ceti's `LogSobolevInequality` to compactly supported smooth functions, and the Poincaré and logarithmic Sobolev inequalities with constant `1/ρ` for `h · N(0, ρ⁻¹ I)`) elaborate, say what the README says, and were recomputed on degenerate cases; the previous small correction and three of the four format notes are repaired. Two small corrections remain (an unstated merge order with the other open revision of this roadmap's `Suggested.lean`, and a description written for an earlier head) and one format note; none blocks. [BGL] and [Caffarelli2000] remain unread, which is left to the human reviewers.

## C01 — This head and the open revision of the Gaussian profile both edit the import header of `Suggested.lean`, and neither says which merges first

The pull request "MarkovDiffusionOperators: use Tau Ceti's Gaussian profile, name prekopa_secondOrder" (#5444, same author) replaces the line `import TauCeti.Probability.Quantile` of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean` by `import TauCeti.Probability.Distributions.Gaussian.IsoperimetricProfile`; this head inserts `import TauCeti.Analysis.Convex.LogConcave` and `import TauCeti.Probability.Concentration.Poincare.LogSobolev` directly above that same line (lines 5–6). The two hunks are adjacent, so the second of the two to merge conflicts, and neither description names the other.

A sentence in the description saying which goes first would do; the resolution is the union of the import lines (the three new ones, without `TauCeti.Probability.Quantile` once the profile is no longer restated). The other hunks of that revision (the profile's definition, Layer 10, Layer 11, the supplier paragraphs) do not touch §9.2 or its three declarations.

## C02 — The description is written for an earlier head

"until that PR merges this one also contains its commit, so please review only the second commit": the branch now has four commits, and the last two (the repairs after review) change this folder and the others, so a reader who follows the sentence misses them. "please review everything but the RieszPotentialTheory folder" would be right.

The line on this roadmap ("Layer 9 is split into §9.1 (the five models) and a new §9.2 …") is still true but leaves out that `Suggested.lean` now states §9.2: three declarations, `logSobolevInequality_iff_forall_hasCompactSupport`, `logConcave_mul_gaussian_poincare` and `logConcave_mul_gaussian_logSobolev`, the last two cited by name from CoulombAndRieszGases §2.4. A clause saying so would complete it.

## N01 — [Caffarelli2000] is still cited without a theorem number

The sentence on Caffarelli's contraction theorem in §9.2 (line 234) and the reference entry (line 385) give the article only; the number of the theorem in it would let a reader find the statement. Carried from the previous review.

## Previous findings

The previous review had no finding (no R item); its small correction and format notes are accounted for here.

- C01 (three undeclared names) — repaired: `Suggested.lean` declares `logSobolevInequality_iff_forall_hasCompactSupport`, `logConcave_mul_gaussian_poincare`, `logConcave_mul_gaussian_logSobolev` (lines 241–267), and its module docstring lists §9.2.
- N01 (OrnsteinUhlenbeckSemigroup §1.2 missing from *Needs:*) — repaired: "OrnsteinUhlenbeckSemigroup §§1.1–1.3 (§1.2 for the smoothness of `Q_t h`)".
- N02 (Gaussian Prékopa–Leindler property) — repaired: the route, the *Needs:* line and the Tau Ceti contracts name `TauCeti.Probability.hasPrekopaLeindler_stdGaussian` with its file.
- N03 (last Check needs `W` smooth) — repaired: "For `h = e^{−W}` with `W` convex and smooth".
- N04 (theorem number for [Caffarelli2000]) — not repaired: the citation is unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `logSobolevInequality_iff_forall_hasCompactSupport` | `C < 0`; `C = 0`; `μ = δ₀`; `d = 0`; general `C > 0` | `C < 0`: both sides false (cutoff of `x₁` on a ball of positive mass). `C = 0`: both hold iff `μ` is a Dirac mass (`Ent = 0`). `d = 0`: both true | iff holds for every real `C` | none |
| same, direction `→` | `f ∈ C_c^∞` | `f²`, `f² log f²` bounded (value `0` at `f = 0`), `‖∇f‖` bounded: the three integrability hypotheses of the definition at the pin hold on a probability measure | true | none |
| same, direction `←` | smooth `f`, `∇f ∈ L²`, `f², f² log f² ∈ L¹`; `χ_R f` | `‖f∇χ_R‖₂ ≤ ‖f‖₂/R → 0`; `|χ²f² log(χ²f²)| ≤ |f² log f²| + f²/e`: dominated convergence on both sides | true, measure-agnostic as the README says | none |
| `logConcave_mul_gaussian_poincare`, `…_logSobolev` | `d = 0`; `h ≡ 1`; `ρ = 4`, `d = 1`; half-line; `h(x₀) = ∞` | map `x ↦ (√ρ)⁻¹x` of `N(0, I)` has covariance `ρ⁻¹I` (`ρ = 4`: variance `1/4`). `h ≡ 1`: `f = x`, `Var = 1/ρ`, sharp. Half-line: `(1 − 2/π)/ρ < 1/ρ`. `h = ∞` at a point is excluded by mass 1 | true; same hypotheses as README §9.2 (`0 < ρ`, measurable, log-concave, probability) | none |
| Route step: Prékopa with the Gaussian property | `Q_t h(x) = ∫ h(e^{−t}x + sρ^{−1/2}z) d stdGaussian(z)` | integrand log-concave in `(x, z)` (log-concave after a linear map); `LogConcave.lintegral_prod_right` takes any `ν` with `HasPrekopaLeindler θ` for `0 ≤ θ ≤ 1`, which `hasPrekopaLeindler_stdGaussian E` gives | true | none |
| Check: `h = e^{−W}`, `W` convex and smooth | `W = 0`; `W = x⁴` | `V = W + ρ|x|²/2` smooth, `∇²V ≥ ρ`: `ρ` and `12x² + ρ`; Gibbs item gives `1/ρ` | true | none |

The rows for the untouched statements stand as in the previous review, of `90c5486`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.2 | OrnsteinUhlenbeckSemigroup §1.1 | on `main`, "1.1 The kernels and the semigroup on functions" | yes: the Mehler form of the semigroup | used rescaled to `γ_ρ` |
| §9.2 | OrnsteinUhlenbeckSemigroup §1.2 | on `main`, "1.2 Mehler's kernel and Mehler's formula" | yes: the kernel has density `mehlerKernel t x ·` with respect to `γ`, smooth in `x` and bounded in `y` locally uniformly in `x` for `t > 0` | gives smoothness of `Q_t h` for measurable `h ∈ L¹(γ_ρ)` |
| §9.2 | OrnsteinUhlenbeckSemigroup §1.3 | on `main`, "1.3 Reversibility and invariance" | yes: symmetry on `L²(γ)` | none |
| §9.2 | LogConcaveFunctionalInequalities §§2.3–2.4 | at this head; its scope bullet gives §9.2 the singular case | yes | comparison, not a supplier |

- Source locators checked against the text: 0. The change adds no locator; of the seeded sample only 9.2 lies in changed text (9.1 is untouched since `90c5486`), and its one source, [Caffarelli2000], is unread.
- Library declarations opened at the pin: `MeasureTheory.Measure.PoincareInequality`, `LogSobolevInequality` (`Probability/Concentration/Poincare/LogSobolev.lean`), `poincareInequality_iff_forall_hasCompactSupport` (`Probability/Concentration/Poincare/CompactSupport.lean`), `MeasureTheory.Measure.entropy` (`MeasureTheory/Integral/Entropy/Basic.lean`), `TauCeti.LogConcave` (`Analysis/Convex/LogConcave.lean`), `TauCeti.LogConcave.lintegral_prod_right` (`MeasureTheory/Integral/PrekopaLeindler/Basic.lean`), `TauCeti.Probability.hasPrekopaLeindler_stdGaussian` (`Probability/Distributions/Gaussian/PrekopaLeindler.lean`). No log-Sobolev analogue of the compact-support reduction exists at the pin, so the new iff duplicates nothing.
- Cross-roadmap citations resolved: 4 (table above); CoulombAndRieszGases §2.4 cites the two inequality names, now declared.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: fourteen `sorry` warnings (eleven as before, three new), nothing else; no `set_option`, no sorried data. `#check @name` on the three new declarations: each carries `d`, `ρ`, `h` and all four hypotheses; nothing lost. One-tactic probe (`simp`, `rfl`, `infer_instance`/`tauto`, `simp` with the two definitions unfolded) closes none of the three.
- Automatic checks at this head: all passed; the only note is the bare `import Mathlib`. A rerun lists changes in the seven other roadmap folders, which are the pull request's own. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no upward or cyclic line.
- Record: no layer or heading changed since `90c5486`; against the merge base the eleven layers keep ids and titles, two headings added (9.1, 9.2), none removed.
- Other open pull requests changing this roadmap: one merges cleanly; the other conflicts in the import header (C01).

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; shared with LogConcaveFunctionalInequalities are the Poincaré and logarithmic Sobolev inequalities of strongly log-concave laws: it owns finite strongly convex potentials (§§2.3–2.4), this roadmap owns the singular case (§9.2), and both texts say so; the Ornstein–Uhlenbeck kernel semigroup stays with OrnsteinUhlenbeckSemigroup; the Gaussian isoperimetric profile stays with GaussianIsoperimetryAndClusters §1.1.

Source independence: changed passages only; 7 changed passages read (four README lines, the docstring paragraph, three Lean docstrings), 0 compared with a source, since they cite no source text ([Caffarelli2000] is cited for a remark and could not be read); largest share BGL (56 citations, none in the change), unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §9.2 gives the Bakry–Émery Poincaré and logarithmic Sobolev inequalities (Bakry, Gentil and Ledoux, 2014) for log-concave perturbations of Gaussian measures, the setting of Caffarelli's contraction theorem (2000); CoulombAndRieszGases uses it for one-dimensional ordered gases. Rests on the README and the CoulombAndRieszGases README, no source read.

## Not verifiable

- [Caffarelli2000] (that the Brenier map from `γ_ρ` to `μ` is 1-Lipschitz, and that this gives another proof): paywalled, unread. It is a remark, not on the route.
- [BGL]: recorded as uncertified; none of its locators lies in changed text.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (56) and remains unread; the change adds none, so wording and arrangement were not compared with it.
- **Not tested.** README §9.2 (line 234) attributes a 1-Lipschitz Brenier map to [Caffarelli2000] for log-concave `h` that may vanish or be singular; the article was not read, and the citation has no theorem number.
