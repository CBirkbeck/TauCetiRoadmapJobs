# Review of BrownianRayKnightTheorems (pull request #8421 at 778edbf)
**Verdict:** needs changes

**Summary.** Changes are needed for one sentence only: the Conventions say that the squared Bessel predicate holds or fails for all versions of a process together, which is false because the predicate also asks for almost surely continuous paths (R01, P2). Every target, Check and route step was recomputed and no stated result is affected; the three Ray–Knight statements, Ray's theorem and the Layer 1 and 2 targets agree with the sources and with `Suggested.lean`, which elaborates with `sorry` as its only warning. There is one small correction (the source of 2.1 covers levels `x ≤ 0` only) and two format notes. Two points are left for the human reviewers (coordination with, and the licence of, the public formalisation that 1.3 restates).

## R01 (P2) — The squared Bessel predicate is not invariant under versions: it contains almost sure path continuity, which a modification can lose

In the Conventions, under "Squared Bessel law" (README lines 61–64), the text says that, because the conditioning is through measurable functionals and lower integrals, "the predicate holds or fails for all versions of `Z` together (a measurable functional of a path depends on countably many coordinates)". The countable-coordinates argument is the argument for modifications, and for modifications the sentence is false: an implementer who takes it at its word would set out to prove a congruence lemma for `IsBESQLaw` under level-wise almost sure equality, which does not hold.

Instance: on `[0,1]` with Lebesgue measure let `Z ≡ 0` and `Z′_h(ω) = 1{h = ω}`. Then `Z′_h = Z_h` almost surely for each `h`, and `IsBESQLaw P 0 0 1 Z` holds (first Check of 1.1), but every path of `Z′` is discontinuous at `h = ω ∈ [0, 1]`, so the second clause of `IsBESQLaw` (`Suggested.lean` line 46) fails for `Z′`. What the countable-coordinates argument does give is that the measurability, nonnegativity, initial-value and Laplace clauses are the same for two modifications; the whole predicate is the same only for indistinguishable processes (which is all that the route of 1.2 uses, line 136–138).

Smallest change: replace "the predicate holds or fails for all versions of `Z` together" by "the Laplace identity holds or fails for all modifications of `Z` together; the predicate as a whole, which also asks for almost surely continuous paths, is shared by indistinguishable processes".

## C01 — The source cited for 2.1 proves the independence of the two glued paths for levels `x ≤ 0` only, while 2.1 states it for every real level

In 2.1 (README lines 246–250) the statement is for "a level `x ∈ ℝ`" and is attributed to "Aïdékon–Hu–Shi, Proposition 2.3 and Corollary 2.4 at `μ = 1`". Both results are stated there with the hypothesis `x ≤ 0` (AidekonHuShi lines 189 and 247), and their proofs use it (the term `(X_0 − x)⁺`, and the restart at the hitting time of `x`). The statement of 2.1 is still true for `x > 0`: I checked the two Skorokhod forms of the API at `x > 0` (they give `X^{+,x} = x + γ⁺ + sup(−γ⁺)⁺` and `X^{−,x} = γ⁻ − sup(γ⁻ − x)⁺`, with `X_0^{+,x} = x`, `X_0^{−,x} = 0`), and it also follows from the case `−x < 0` applied to `−B`. So only the locator overstates what the source gives. Would you add "for `x ≤ 0`; the route below covers every level" to the citation? The citation in 3.4 (level `0`) needs no change.

## N01 — The `*Needs:*` lines of 1.1 and 1.4 end with a semicolon and nothing after it, and 1.4's line names Mathlib's Gaussian law but not Tau Ceti's `TauCeti.Probability.IsBrownianVector`, from which the route takes the independence of coordinates and of increments.

## N02 — Two sentences narrate the making of the text rather than state a fact: "The survey found no public Lean library with Brownian local time or a Brownian Ray–Knight theorem" (Scope, line 548) and "is marked as upstreamed" (Summary, line 25). A timeless wording would be "No public Lean library known to us has …" and "restates results proved there".

## Verified sound

Supplier citations of the `*Needs:*` lines (StochasticCalculus as it is on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | StochasticCalculus §0.3 | yes | yes | `ambientNullAugmentation` |
| 1.2 | StochasticCalculus §2.2 | yes | yes | Doob `L^p` maximal inequality |
| 1.2 | StochasticCalculus §2.4 | yes | yes | bounded local martingale is a martingale; continuous versions |
| 1.2 | StochasticCalculus §4.1 | yes | yes | `IsQuadraticVariation`, existence and uniqueness |
| 1.2 | StochasticCalculus §5.1 | yes | yes | `C²/C¹` formula with time as finite-variation coordinate |
| 1.3 | StochasticCalculus §2.2 | yes | yes | Doob `L²` |
| 1.3 | StochasticCalculus §3.2 | yes | yes | `itoIntegral_isometry`, `itoIntegral_localMartingale` |
| 1.3 | StochasticCalculus §3.4 | yes | yes | localization, stopping of integrands |
| 1.3 | StochasticCalculus §4.1 | yes | yes | bracket |
| 1.3 | StochasticCalculus §5.1 | yes | yes | Itô formula |
| 2.1 | StochasticCalculus §2.4 | yes | yes | bounded local martingale |
| 2.1 | StochasticCalculus §3.2 | yes | yes | integrals of bounded integrands |
| 2.1 | StochasticCalculus §4.1 | yes | yes | brackets |
| 2.1 | StochasticCalculus §4.3 | yes | yes | product rule and `[∫H dM, ∫K dN] = ∫HK d[M,N]`, stated there as the `ℝ≥0` case of SemimartingaleIntegration §§8.2, 8.5 |
| 2.1 | StochasticCalculus §5.1 | yes | yes | complex real/imaginary formulation |
| 2.1 | StochasticCalculus §6.1 | yes | yes | `brownian_strongMarkov` |
| 2.1 | StochasticCalculus §6.2 | yes | yes | `brownian_hitting_laplace`, a.s. finiteness |
| 2.1 | StochasticCalculus §6.6 | yes | yes | Tanaka with `sgn 0 = 0`, positive part with `½L`, one-sided Skorokhod map |
| 2.1 | StochasticCalculus §7.2 | yes | yes | `dambisDubinsSchwarz`, bracket tending to infinity |
| 2.2 | StochasticCalculus §2.2 | yes | yes | Doob `L²` |
| 2.2 | StochasticCalculus §2.4 | yes | yes | dominated local martingale (Tau Ceti `TauCeti.Probability.Martingale.Local.Dominated`, file present at the pin) |
| 2.2 | StochasticCalculus §3.2 | yes | yes | isometry |
| 2.2 | StochasticCalculus §3.4 | yes | yes | stopping |
| 2.2 | StochasticCalculus §4.1 | yes | yes | `N² − [N]` local martingale |
| 2.2 | StochasticCalculus §4.3 | yes | yes | covariation, product rule |
| 2.2 | StochasticCalculus §5.1 | yes | yes | Itô formula |
| 3.1 | StochasticCalculus §0.3 | yes | yes | augmentation |
| 3.1 | StochasticCalculus §3.2 | yes | yes | isometry |
| 3.1 | StochasticCalculus §3.4 | yes | yes | stopping |
| 3.1 | StochasticCalculus §6.2 | yes | yes | `T < ∞` a.s. |
| 3.1 | StochasticCalculus §6.6 | yes | yes | Tanaka, occupation formula |
| 3.2 | StochasticCalculus §1.2 | yes | yes | `exists_wienerMeasure` |
| 3.2 | StochasticCalculus §6.4 | yes | yes | `brownian_point_polar`, `d ≥ 2`, includes `a = x` |
| 3.3 | StochasticCalculus §0.3 | yes | yes | augmentation |
| 3.3 | StochasticCalculus §3.2 | yes | yes | isometry |
| 3.3 | StochasticCalculus §3.4 | yes | yes | stopping |
| 3.3 | StochasticCalculus §6.1 | yes | yes | `brownian_natural_augmentation_isRightContinuous` |
| 3.3 | StochasticCalculus §6.6 | yes | yes | Tanaka, occupation formula |
| 3.4 | StochasticCalculus §6.6 | yes | yes | occupation density, continuity in the level |

Adversarial table:

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `IsBESQLaw` | `Z ≡ 0`, `δ = 0` and `δ > 0`; `G = ⊤`; `P = 0`; wrong factor `1 + λh` | `δ=0`: both sides `E[G]`; `δ>0, G=1, a=0`: `1` vs `(1+2λb)^{−δ/2} < 1`; `W²`: `(1+2λh)^{−1/2}` ≠ `(1+λh)^{−1/2}` | definition pins its object | none |
| 1.1 version sentence | `Z ≡ 0` vs `Z′_h = 1{h = ω}` on `[0,1]` | `Z` satisfies `IsBESQLaw P 0 0 1`; `Z′` is a modification with no continuous path | sentence false | R01 |
| 1.1 moments Check | log-transform derivatives at `λ = 0` | mean `x + δh`; second cumulant `2δh² + 4xh = 2h(δh + 2x)` | true | none |
| 1.1 `IsBESQLaw.map_eq` | `n = 0`; `n = 1`, `a = 0`; non-measurable map | both maps probability on a point; `m(k) = (1+2kt)^{−δ/2} e^{−kx/(1+2kt)}`; each `Z (t i)` a.e. measurable by the predicate, so `map` is not the junk `0` | true | none |
| 1.2 martingale problem | Itô drift; `∫_a^b φ`; `x < 0`; `Z = x + δh` | `−φ′Z + 2φ²Z = 0` with `φ′ = 2φ²`; `½ log(1+2λ(b−a))`; `x < 0` contradicts `Z_0 ≥ 0`; second identity gives `−4(xb + δb²/2) ≠ 0` | true; integrands integrable so no junk integral | none |
| 1.3 SDE | `δ<0, x=0, Z = δt`; `δ=0, x<0, Z ≡ x`; `f = (z⁻)³` | both solve the equation with integrand `0` and are negative; `f′√(z⁺) = 0`, `f″ z⁺ = 0`, `f(Z_t) = −3δ∫(Z⁻)² ≤ 0` | true; hypotheses `δ, x ≥ 0` needed | none |
| 1.4 squared norms | `d = 0, 1, 2`; completed square | `Z ≡ 0`; `(1+2λh)^{−1/2}`; `(1+2λh)^{−1}`, exponential mean `2h`; `E e^{−λ(y+√kξ)²} = (1+2λk)^{−1/2} e^{−λy²/(1+2λk)}` | true | none |
| 1.5 additivity | `Z = Z′ = W²` | `(1+4λh)^{−1/2}` vs `(1+2λh)^{−1}`: `0.447` vs `0.333` at `λh = 1` | true; independence needed | none |
| 2.1 independence | `x = 0`, `x < 0`, `x > 0`, `u = 0` | `x>0`: `X_0⁺ = x`, `X_0⁻ = 0`; `x<0`: `X_0⁺ = 0`, `X_0⁻ = x`; Tanaka forms recomputed from `|B−a| = |a| + ∫sgn dB + L` | true for every `x`; source has `x ≤ 0` | C01 |
| 2.1 Check | `P(B_s>0, B_t>0)` | `¼ + (2π)⁻¹ arcsin √(s/t) > ¼` | true | none |
| 2.2 orthogonality | `G = 1`; `S = τ_r`, `x′ < x ≤ 0`; `S` depending on the future of `γ⁺` | `E N_S = 0`, `E N_S² = E∫_0^S 1`; `r(x − x′)`; `d(N^S·E) ` has no bracket term since `1{B>x}1{x′<B≤x} = 0` | true | none |
| 3.1 first Ray–Knight | `a ≤ 0`; `h = 0`; `h = a`; mean; variance | horizon `0`, `L_T^{−a} = 0`; `0`; exponential mean `2a`; `E L_T^z = 2(z+a)`, `∫_{−a}^{x_h} 2(z+a) dz = h²`; `2·2h·2h − 4h² = 4h²` | true; agrees with Mörters–Peres 6.28 and AHS 1.1(ii) | none |
| 3.2 Ray | `a ≤ 0`; `x = a` | empty statement; `L^a_{T_a} = 0` so `x < a` is sharp | true; Mörters–Peres 6.38 | none |
| 3.3 second Ray–Knight | `r = 0`; `r < 0`; mean, variance; `λ → ∞` | `τ = 0`, zero process; `τ = 0`, start `0 ≠ r`; `r`, `4rh`; `e^{−r/(2h)}` | true; AHS 1.1(i) at `μ = 1` gives dimension `2 − 2μ = 0` from `r` | none |
| 3.4 independence | `r = 0`; covariance | trivial; `Var(sum) = 8rh = 4(2r)h` | true | none |
| `IsBrownianLocalTime` | negative `L`; two candidates | monotone with `L_0 = 0` forces `L ≥ 0`, so `ofReal` loses nothing; continuous density is unique | determines `L` up to indistinguishability; same clause as `exists_brownian_localTime` of StochasticCalculus | none |
| `gluedAbove`, random times | empty set | `sInf ∅ = 0` in `ℝ≥0`, value `B 0`, as the Conventions say | agrees | none |

- Downstream use: first Ray–Knight theorem, 5 clauses: Brownian motion → Mathlib `ProbabilityTheory.IsBrownianReal`; local time → `IsBrownianLocalTime`, existence StochasticCalculus §6.6; hitting time → `sInf` in the statement; level process → the statement; squared Bessel law of dimension 2 from 0 → §1.1, identified by §§1.1 and 1.4.
- Downstream use: second Ray–Knight theorem with independence, 5 clauses: Brownian motion and local time → as above; inverse local time → `sInf` in the statement; law of dimension 0 from `r` → §1.1; independence of the sides → §3.4 through §2.1. No consumer is recorded in the README, and the roadmap's own headlines are its result.
- Source locators checked against the text: 12 (Mörters–Peres Theorems 6.1, 6.19, 6.28, 6.38, Lemmas 6.35, 12.16, Chapter 6 notes on the second theorem; Aïdékon–Hu–Shi Theorem 1.1(i),(ii), Proposition 2.3, Corollary 2.4, §§3 and 4; Zeitouni Lemmas 4.1, 4.2).
- Library declarations opened at the pin: 10 (`ProbabilityTheory.IsBrownianReal`, `.neg`, `.smul` in `Mathlib/Probability/BrownianMotion/Basic.lean`; `MeasureTheory.Measure.ext_of_charFun`; `ProbabilityTheory.gaussianReal`; `MeasureTheory.lintegral_congr_ae`; `TauCeti.Probability.timeMeasure`, `IsFilteredPreBrownianReal`, `IsItoIntegral`, `IsBrownianVector`, `identDistrib_iff_forall_lintegral_exp_sum_eq`). `IsItoIntegral` is defined by convergence in probability with a.s. continuous paths, so `N_S` in 2.2 and the integral in 1.3 are well determined.
- Cross-roadmap citations resolved: 39 rows above, all to StochasticCalculus on main; StableHeightProcess §3.6 opened (stable index `1 < α < 2`, `α = 2` in Checks only).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 157 roadmaps, 812 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 11 warnings, all `declaration uses sorry`. No declaration closes in one tactic (decided by reading: each needs the stochastic calculus of its route); no `set_option`, no sorried data; the four definitions flagged as losing `[MeasurableSpace Ω]` do not use it.
- Duplication: no squared Bessel law, Brownian local time or Ray–Knight statement in the pinned Mathlib or Tau Ceti; the one same-name lead for `IsBESQLaw.add` is unrelated (`StronglyAdapted.add`).
- Overlap check: read LocalTimesOfSemimartingales (open), StochasticCalculus, StochasticDifferentialEquationsWithJumps, DimensionOfBrownianPaths and StableHeightProcess (main); nothing shared. Brownian local time is owned by StochasticCalculus §6.6 and cited; LocalTimesOfSemimartingales lists Ray–Knight theorems as not treated.
- Pull request text: title and description agree with the head (11 theorems, 6 definitions, the supplier sections listed, no consumer); `metadata.toml` has `math.PR` and `core = true`, which fits.
- Filed text: none found.

Source independence: 9 passages compared with 3 sources, none shared (longest common run is the forced statement of Ray's theorem); largest share MortersPeres, about 7 of 15 locators; contents compared with MortersPeres (§§6.1–6.4) and AidekonHuShi (§§2–4): independent, Layer 1 has no counterpart, 2.2 replaces the source's §3, and the order Layer 1 → 2 → 3 is forced by the needs of 3.1 and 3.3 (§§1.2, 2.1, 2.2).

Research link: The targets are the classical theorems of Ray (1963) and Knight (1963) as stated in Mörters–Peres (2010), Theorems 6.28 and 6.38, and in Aïdékon–Hu–Shi (2020), Theorem 1.1, whose excursion-filtration route Layer 2 follows; both rest on sources read. The README records no consumer.

Scope: mainstream mathematics — Ray–Knight theorems and Ray's theorem: Mörters–Peres, Brownian Motion, Cambridge University Press 2010 (author copy read; publisher as the README gives it, the copy's title page names only the authors); Aïdékon–Hu–Shi, arXiv:2012.01761v1 (read; journal not verified). Field probability; no cited author is the pull request's author; lowest rung (1.1, 1.4, 1.5) sits on pinned declarations.

## Filed text

Filed text: none found.

## Not verifiable

- Shiga–Watanabe (1973): not opened; the README cites it through Zeitouni for additivity, and Zeitouni's Lemma 4.1 was read.
- The PaperLib declarations named in the Scope (`ProbabilityTheory.exists_isFellerBranchingSDE` and four others): the directory exists in the public repository at the cited commit, but the statements were not opened, so the description "1.3 restates their content at `a = 2`, `b = 0`, `c = δ`" is not checked.
- The journal publication of Aïdékon–Hu–Shi: only the arXiv version was read.

## Source issues

- **Misprint** in Zeitouni at Lemma 4.2, p. 5: the source says the sum `X + Y` is a squared Bessel process of dimension `δ′` from `y + y′`; it should be dimension `δ + δ′`; affects nothing.
- **Misprint** in Zeitouni at Theorem 4.4 and its proof, p. 5: the source says the local-time process and `(W_x + √u)²` start from `√u`; it should be from `u`, since `(W_0 + √u)² = u`; affects nothing.

## For the human reviewers

- Coordination: target 1.3 restates results of google-deepmind/formal-papers (`PaperLib/Probability/Diffusion/SquaredBesselCIR/`); the project README asks for coordination with the authors of existing work. The description does not say whether they were contacted.
- Licence: the description gives that repository as Apache-2.0; the page I could read showed no licence, and I did not compare its code with `isBESQLaw_of_sde`, whose shape (a law-level predicate) is the roadmap's own.
