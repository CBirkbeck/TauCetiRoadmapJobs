# Review of MarkovDiffusionOperators (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `ea59dc2`. Accepted: the one change adds the theorem number to the citation of Caffarelli's contraction theorem in §9.2 (`[Caffarelli2000, Theorem 11]`), which is what the previous format note asked for, and the description now describes this head. There is no finding, no small correction and no format note. The article is paywalled, so the number "Theorem 11" was not checked against its text; that, and the unread [BGL], are left to the human reviewers.

## Previous findings

The previous review had no finding (no R item); its small correction and format note are accounted for here.

- C01 (description written for an earlier head) — repaired: the description no longer asks to review one commit only, and its line on this roadmap now names the three declarations of `Suggested.lean` that state §9.2.
- N01 (theorem number for [Caffarelli2000]) — repaired: §9.2 (line 234) now reads "Caffarelli's contraction theorem [Caffarelli2000, Theorem 11]"; the number itself could not be checked against the article (see Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.2, `logConcave_mul_gaussian_poincare` (the statement the changed sentence remarks on) | `d = 1`, `h ≡ 1`, `f = x`; `h = 2·1_{[0,∞)}`, `f = x` | `h ≡ 1`: `Var = 1/ρ`, right side `(1/ρ)·1`, equality. Half-Gaussian: `Var = (1 − 2/π)/ρ ≈ 0.3634/ρ ≤ 1/ρ` | true; constant sharp; singular `h` admitted by `h : E → ℝ≥0∞` | none |
| §9.2, `logConcave_mul_gaussian_logSobolev` | `d = 1`, `h ≡ 1`, `f = e^{ax/2}` | `Ent(f²) = (a²/2ρ)·e^{a²/2ρ}`; `2·(1/ρ)·∫f′² = (2/ρ)(a²/4)e^{a²/2ρ}`: equality | true; agrees with the library's normalisation `Ent(f²) ≤ 2C∫‖∇f‖²` | none |
| The changed sentence (contraction gives another proof) | `h ≡ 1`; a 1-Lipschitz map `T` with `T_#γ_ρ = μ` | `h ≡ 1`: `T = id`, Lipschitz constant 1. In general `Var_μ(f) = Var_γ(f∘T) ≤ (1/ρ)∫‖∇(f∘T)‖² dγ ≤ (1/ρ)∫‖∇f‖² dμ`: same constant `1/ρ` as stated | consistent with the two theorems of §9.2 | none |

The rows for the untouched statements stand as in the previous review, of `ea59dc2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.2 (changed paragraph) | LogConcaveFunctionalInequalities §§2.3–2.4 | on `main` and in this pull request | yes: Bakry–Émery for finite strongly convex potentials | unchanged by this diff; as in the previous review |
| §9.2 (route bullets under it) | OrnsteinUhlenbeckSemigroup §1.1, §1.3 | on `main` | yes: Mehler formula, reversibility | unchanged by this diff; as in the previous review |

- Source locators checked against the text: 0. The one locator the change adds, [Caffarelli2000, Theorem 11], is in a paywalled article; the seeded sample falls in changed text only at §9.2, whose other sources ([BGL]) are unread.
- Library declarations opened at the pin: `PoincareInequality` and `LogSobolevInequality` in `TauCeti/Probability/Concentration/Poincare/LogSobolev.lean` (`variance f μ ≤ C ∫‖∇f‖²`; `entropy μ f² ≤ 2C ∫‖∇f‖²`), the normalisations the rows above use.
- Cross-roadmap citations resolved: CoulombAndRieszGases §2.4 still cites §9.2 and `logConcave_mul_gaussian_poincare`, `logConcave_mul_gaussian_logSobolev`, both declared.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: fourteen `sorry` warnings, nothing else; no `set_option`. The file is unchanged since `ea59dc2`.
- Automatic checks at this head: all passed; the only note is the bare `import Mathlib`. No file outside the pull request's seven other roadmap folders differs from `main`. Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no upward or cyclic line.
- Record: against the merge base the eleven layers keep ids and titles; two headings added (9.1, 9.2), none removed; three declarations added, none removed.
- Other open pull requests changing this roadmap: one, which merges cleanly.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; shared with LogConcaveFunctionalInequalities are the Poincaré and logarithmic Sobolev inequalities of strongly log-concave laws: it owns finite strongly convex potentials (§§2.3–2.4), this roadmap owns the singular case (§9.2); the Ornstein–Uhlenbeck kernel semigroup stays with OrnsteinUhlenbeckSemigroup; the Gaussian isoperimetric profile stays with GaussianIsoperimetryAndClusters §1.1.

Source independence: changed passages only; 1 changed passage read (the citation in §9.2, three added words), 0 compared with a source, since [Caffarelli2000] is paywalled and the change adds a locator, no prose; largest share BGL (56 citations, none added by the change), unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §9.2 gives the Bakry–Émery Poincaré and logarithmic Sobolev inequalities (Bakry, Gentil and Ledoux, 2014) for log-concave perturbations of Gaussian measures, the setting of Caffarelli's contraction theorem (2000); CoulombAndRieszGases uses it for one-dimensional ordered gases. Rests on the README and the CoulombAndRieszGases README, no source read.

## Not verifiable

- [Caffarelli2000, Theorem 11] (that this is the number of the contraction theorem, and that it makes the Brenier map from `γ_ρ` to `μ` 1-Lipschitz for log-concave `h` that may vanish): the article resolves only to a paywalled page, unread. It is a remark, not on the route.
- [BGL]: recorded as uncertified; none of its locators lies in changed text.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (56) and remains unread; the change adds none, so wording and arrangement were not compared with it.
- **Not tested.** README §9.2 (line 234) now cites [Caffarelli2000, Theorem 11] for a 1-Lipschitz Brenier map, with log-concave `h` that may vanish or be singular; the article is paywalled, so neither the number nor that generality was checked.
