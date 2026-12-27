# Review of BrownianRayKnightTheorems (pull request #8421 at 3590eb1)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the sentence claiming that the squared Bessel predicate is invariant under versions) is repaired, the repair is correct, and it introduced no new problem. The 36 changed lines also repair the earlier small correction (the source of 2.1 covers levels `x ≤ 0` only) and both format notes; no statement and no line of `Suggested.lean` changed. There are no small corrections and no format notes. The two points left for the human reviewers (coordination with, and the licence of, the public formalisation that 1.3 restates) stand as before.

## Previous findings

- R01 — repaired: Conventions now say "the Laplace identity holds or fails for all modifications of `Z` together … the predicate as a whole, which also asks for almost surely continuous paths, is shared by indistinguishable processes"; the route of 1.2 follows.
- C01 (small correction) — repaired: 2.1 now cites "Proposition 2.3 and Corollary 2.4 at `μ = 1`, for `x ≤ 0` … the route below covers every level".
- N01 (format note) — repaired: the `*Needs:*` lines of 1.1 and 1.4 end with a full stop, and 1.4 names `TauCeti.Probability.IsBrownianVector`; the Layer 1 Dependencies paragraph follows.
- N02 (format note) — repaired: "No public Lean library known to us has Brownian local time or a Brownian Ray–Knight theorem"; the Summary no longer says "is marked as upstreamed".

## Verified sound

Supplier citations of the `*Needs:*` lines of the sections the change touches (StochasticCalculus as it is on main; 1.1 and 1.4 cite no roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | StochasticCalculus §0.3 | yes | yes | `ambientNullAugmentation` |
| 1.2 | StochasticCalculus §2.2 | yes | yes | Doob theory |
| 1.2 | StochasticCalculus §2.4 | yes | yes | bounded local martingale is a martingale |
| 1.2 | StochasticCalculus §4.1 | yes | yes | `IsQuadraticVariation`, `isQuadraticVariation_unique` |
| 1.2 | StochasticCalculus §5.1 | yes | yes | Itô formula |
| 2.1 | StochasticCalculus §2.4 | yes | yes | bounded local martingale |
| 2.1 | StochasticCalculus §3.2 | yes | yes | Itô integrals of bounded integrands |
| 2.1 | StochasticCalculus §4.1 | yes | yes | brackets |
| 2.1 | StochasticCalculus §4.3 | yes | yes | product decomposition and `[∫H dM, ∫K dN] = ∫HK d[M,N]` |
| 2.1 | StochasticCalculus §5.1 | yes | yes | Itô formula |
| 2.1 | StochasticCalculus §6.1 | yes | yes | `brownian_strongMarkov` |
| 2.1 | StochasticCalculus §6.2 | yes | yes | `brownian_hitting_laplace` |
| 2.1 | StochasticCalculus §6.6 | yes | yes | Tanaka with `sgn 0 = 0`, positive part with `½L`, one-sided Skorokhod map |
| 2.1 | StochasticCalculus §7.2 | yes | yes | `dambisDubinsSchwarz` |

Adversarial table (statements the change touches or cites):

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, version sentence (1.1 `IsBESQLaw`) | `Z ≡ 0` vs `Z′_h = 1{h = ω}` on `[0,1]`, `δ = x = 0` | Laplace clause: `G` depends on countably many levels, so `G(Z′) = G(Z)` a.s., both sides `E[G]` for both; continuity clause: holds for `Z`, fails for `Z′` | new sentence true on the instance that refuted the old one | none |
| same, second half | `Z′` indistinguishable from `Z` | all five clauses of `IsBESQLaw` are a.e. statements or lower integrals of a.e. equal functions (`lintegral_congr_ae` needs no measurability) | true | none |
| 1.2 route, first step | `Z ≡ 0` altered on a null set `N` to a discontinuous path | replacement `0` on all of `Ω`: continuous for every `ω`, measurable, equal to `Z` at all levels off `N`; a mere modification (`1{h = ω}`) would not keep `hcont` | "indistinguishable" is the right word; hypotheses unchanged | none |
| 2.1 citation and route at `x > 0` | `x > 0`, `x = 0`, `x < 0`, `u = 0` | Tanaka at `α_u^{+,x}`: `X⁺ − x = (−x)⁺ + γ⁺ + ½L`; `x>0`: `X_0⁺ = x`, `X_0⁻ = 0`; `x<0`: `X_0⁺ = 0`, `X_0⁻ = x`; source has `x ≤ 0` in both results | citation now says what the source gives; route uses no sign of `x` | none |
| 1.4 Needs | `d = 1`, `x = 0` | `E e^{−λW_h²} = (1+2λh)^{−1/2}` needs the Gaussian law (Mathlib) and, for `d ≥ 2`, independent coordinates (`IsBrownianVector`, present at the pin) | Needs line complete | none |
| References, note on Zeitouni Lemma 4.2 | `X = Y = W²`, `δ = δ′ = 1` | sum has transform `(1+2λh)^{−1}`, dimension `2 = δ + δ′`, not `δ′ = 1`; the lemma's own proof uses `ψ_{δ+δ′}` | note true | none |

The rows for the statements the change does not touch stand as in the previous review, of `778edbf`.

- Source locators checked against the text: 3 (AidekonHuShi line 189, Proposition 2.3, and line 247, Corollary 2.4, both with `x ≤ 0`; Zeitouni lines 231–242, Lemma 4.2 and its proof).
- Library declarations opened at the pin: 1 (`TauCeti.Probability.IsBrownianVector`, `TauCeti/Probability/BrownianMotion/Vector/Basic.lean`), plus the definition `IsBESQLaw` of `Suggested.lean` read clause by clause against the new Conventions sentence.
- Cross-roadmap citations resolved: 14 rows above, all to StochasticCalculus on main.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 169 roadmaps, 952 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean` (unchanged since `778edbf`): 11 warnings, all `declaration uses sorry`.
- Changes outside the folder: none. Fingerprints: no unit of the folder changes fingerprint (the roadmap is new).
- Pull request text: title and description agree with the head. "1.3 … is marked as upstreamed" still holds (1.3 says "This target is upstreamed"); the description does not mention the passages the repair changed.
- Overlap check: read LocalTimesOfSemimartingales (open), StochasticCalculus, StochasticDifferentialEquationsWithJumps and DimensionOfBrownianPaths (main); nothing shared. The change adds no object; Brownian local time stays owned by StochasticCalculus §6.6 and cited.
- Filed text: none found.

Source independence: changed passages only; 4 passages compared with 2 sources (AidekonHuShi, Zeitouni), none shared; largest share MortersPeres, about 7 of 15 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the classical theorems of Ray (1963) and Knight (1963) as stated in Mörters–Peres (2010), Theorems 6.28 and 6.38, and in Aïdékon–Hu–Shi (2020), Theorem 1.1, whose excursion-filtration route Layer 2 follows; both rest on sources read. The README records no consumer.

Scope: mainstream mathematics — Ray–Knight theorems and Ray's theorem: Mörters–Peres, Brownian Motion, Cambridge University Press 2010 (author copy read; publisher as the README gives it, the copy's title page names only the authors); Aïdékon–Hu–Shi, arXiv:2012.01761v1 (read; journal not verified). Field probability; no cited author is the pull request's author; lowest rung (1.1, 1.4, 1.5) sits on pinned declarations.

## Filed text

Filed text: none found.

## Not verifiable

- Shiga–Watanabe (1973): not opened; the README cites it through Zeitouni for additivity, and Zeitouni's Lemma 4.1 was read in the previous review.
- The PaperLib declarations named in the Scope (`ProbabilityTheory.exists_isFellerBranchingSDE` and four others): not opened, so the description "1.3 restates their content at `a = 2`, `b = 0`, `c = δ`" is not checked. They are names of another library, not of the pinned ones.
- The journal publication of Aïdékon–Hu–Shi: only the arXiv version was read.

## Source issues

- **Misprint** in Zeitouni at Lemma 4.2, p. 5: the source says the sum `X + Y` is a squared Bessel process of dimension `δ′` from `y + y′`; it should be dimension `δ + δ′`; affects nothing.
- **Misprint** in Zeitouni at Theorem 4.4 and its proof, p. 5: the source says the local-time process and `(W_x + √u)²` start from `√u`; it should be from `u`, since `(W_0 + √u)² = u`; affects nothing.

## For the human reviewers

- Coordination: target 1.3 restates results of google-deepmind/formal-papers (`PaperLib/Probability/Diffusion/SquaredBesselCIR/`); the project README asks for coordination with the authors of existing work. The description does not say whether they were contacted.
- Licence: the description gives that repository as Apache-2.0; the page read in the previous review showed no licence, and its code was not compared with `isBESQLaw_of_sde`, whose shape (a law-level predicate) is the roadmap's own.
