# Review of MarkovDiffusionOperators (pull request #5420 at ea59dc2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `27a7651`. Accepted: the change is the merge of `main`, which brings in the revision that replaces the restated Gaussian isoperimetric profile by Tau Ceti's `TauCeti.Probability.gaussianIsoperimetricProfile` and names `prekopa_secondOrder` in Layer 11; the library definition has the formula the removed one had, the file elaborates, and the previous remark on the import header is thereby repaired. One small correction (a description written for an earlier head) and one format note remain; neither blocks. [BGL] and [Caffarelli2000] remain unread, which is left to the human reviewers.

## C01 — The description is written for an earlier head

"until that PR merges this one also contains its commit, so please review only the second commit": the branch now has five commits of its own and a merge of `main`, and the three after the second (the repairs after review) change this folder and the others, so a reader who follows the sentence misses them. "please review everything but the RieszPotentialTheory folder" would be right.

The line on this roadmap ("Layer 9 is split into §9.1 (the five models) and a new §9.2 …") is still true but leaves out that `Suggested.lean` states §9.2: three declarations, `logSobolevInequality_iff_forall_hasCompactSupport`, `logConcave_mul_gaussian_poincare` and `logConcave_mul_gaussian_logSobolev`, the last two cited by name from CoulombAndRieszGases §2.4. A clause saying so would complete it. (The use of Tau Ceti's profile and the name `prekopa_secondOrder` are on `main` already and are not this pull request's change, so the description need not mention them.)

## N01 — [Caffarelli2000] is still cited without a theorem number

The sentence on Caffarelli's contraction theorem in §9.2 (line 234) and the reference entry (line 385) give the article only; the number of the theorem in it would let a reader find the statement. Carried from the previous two reviews.

## Previous findings

The previous review had no finding (no R item); its small corrections and format note are accounted for here.

- C01 (import header edited by two open revisions, no stated order) — repaired: the other revision is on `main` and `main` is merged here; the header reads `…Morse.Linearization`, `…Convex.LogConcave`, `…Poincare.LogSobolev`, `…Gaussian.IsoperimetricProfile`, without `TauCeti.Probability.Quantile`.
- C02 (description written for an earlier head) — not repaired: the description is unchanged; written again as C01.
- N01 (theorem number for [Caffarelli2000]) — not repaired: the citation is unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Profile used by `Suggested.lean` (`TauCeti.Probability.gaussianIsoperimetricProfile`) against the removed local definition | `u = 1/2`; `u = Φ(1)`; `u = 0, 1`; `u = −1, 2` | Library body: `if 0 < u ∧ u < 1 then gaussianPDFReal 0 1 ((gaussianReal 0 1).quantile u) else 0`, the removed body verbatim. Values `0.39894`, `0.24197`, `0`, `0` | same function; README "(zero outside `(0, 1)`)" true | none |
| `DiffusionTriple.Bobkov`, `gibbs_bobkov` (now on the library profile) | `f ≡ 1/2`; `f ≡ 0`; `f ≡ 1`; `ρ ≤ 0` | `f ≡ 1/2`: left `0.39894 √ρ`, right `√(ρ · 0.15915) = 0.39894 √ρ`, equality. `f ≡ 0, 1`: `0 ≤ 0`. `ρ ≤ 0` excluded by `0 < ρ` in predicate and hypothesis | true | none |
| `gibbs_isoperimetric` | `A = ∅`; `A = univ`; `d = 1`, `V = x²/2`, `A = (−∞, 0]` | `∅`, `univ`: `I = 0`, `c < 0`, `c r ≤ 0`. Half-line: `Φ(r) − 1/2 = 0.39894 r + O(r³)`, holds eventually for each `c < 0.39894`, sharp | true | none |
| `Bobkov.logSobolevInequality` | one-tactic probe | `rfl`, `simp`, `infer_instance`, `simp` with both predicates unfolded: goal `T.LogSobolevInequality ρ⁻¹` stays open | not padding | none |
| `prekopa_secondOrder` (now named in Layer 11) | `m = d = 1`: `W = (x − t)²/2`; `W = x²/2 + t²` | First: `Λ ≡ −log √(2π)`, `Λ″ = 0`, integrand `1 − 1·1 = 0`: `0 ≥ 0 ≥ 0`. Second: `Λ″ = 2`, integrand `2 − 0 = 2` | README statement and Lean signature agree (smooth, jointly convex, `∇²ₓW > 0`, local domination) | none |

The rows for the untouched statements stand as in the previous review, of `27a7651`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 10 (opening), supplier contracts | GaussianIsoperimetryAndClusters §1.1 | on `main`, "1.1 The Gaussian isoperimetric function" | yes: `I = φ ∘ Φ⁻¹`, `I′ = −Φ⁻¹`, `I″ = −1/I`, strict concavity | implemented at the pin in `Probability/Distributions/Gaussian/IsoperimetricProfile.lean` |

- Source locators checked against the text: 0. The change adds no locator; none of the seeded sample (1.1, 1.2, 2.1–2.3, 4.1, 4.2, 9.1, 9.2) lies in changed text, and their sources, [BGL] and [Caffarelli2000], are unread.
- Library declarations opened at the pin: `TauCeti.Probability.gaussianIsoperimetricProfile` and the seven API lemmas the contracts list (`_cdf`, `_zero`, `_one`, `_one_sub`, `continuous_…`, `strictConcaveOn_…`, `hasDerivAt_deriv_…`), all in `Probability/Distributions/Gaussian/IsoperimetricProfile.lean`.
- Cross-roadmap citations resolved: 1 in changed text (table above); CoulombAndRieszGases §2.4 still cites §9.2 and its two declared names.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: fourteen `sorry` warnings, nothing else; no `set_option`, no sorried data; no declaration of this file is named `gaussianIsoperimetricProfile` any more, so no fully qualified name is shared with another roadmap. `#check` on the profile and on `DiffusionTriple.Bobkov`: the profile resolves to the library constant; nothing lost.
- Automatic checks at this head: all passed; the only note is the bare `import Mathlib`. No file outside the pull request's eight roadmap folders differs from `main`. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no upward or cyclic line.
- Record: against the merge base the eleven layers keep ids and titles; two headings added (9.1, 9.2), none removed; three declarations added, none removed.
- Other open pull requests changing this roadmap: one, which merges cleanly.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; shared with LogConcaveFunctionalInequalities are the Poincaré and logarithmic Sobolev inequalities of strongly log-concave laws: it owns finite strongly convex potentials (§§2.3–2.4), this roadmap owns the singular case (§9.2), and both texts say so; the Ornstein–Uhlenbeck kernel semigroup stays with OrnsteinUhlenbeckSemigroup; the Gaussian isoperimetric profile stays with GaussianIsoperimetryAndClusters §1.1, and this roadmap no longer restates it.

Source independence: changed passages only; 6 changed passages read (four README sentences, the Lean header, one docstring), 0 compared with a source, since they cite no source text beyond locators already present ([BGL, (8.5.7)], [BrascampLieb, Theorem 4.2]); largest share BGL (56 citations, none added by the change), unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §9.2 gives the Bakry–Émery Poincaré and logarithmic Sobolev inequalities (Bakry, Gentil and Ledoux, 2014) for log-concave perturbations of Gaussian measures, the setting of Caffarelli's contraction theorem (2000); CoulombAndRieszGases uses it for one-dimensional ordered gases. Rests on the README and the CoulombAndRieszGases README, no source read.

## Not verifiable

- [Caffarelli2000] (that the Brenier map from `γ_ρ` to `μ` is 1-Lipschitz, and that this gives another proof): paywalled, unread. It is a remark, not on the route.
- [BGL]: recorded as uncertified; none of its locators lies in changed text.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (56) and remains unread; the change adds none, so wording and arrangement were not compared with it.
- **Not tested.** README §9.2 (line 234) attributes a 1-Lipschitz Brenier map to [Caffarelli2000] for log-concave `h` that may vanish or be singular; the article was not read, and the citation has no theorem number.
