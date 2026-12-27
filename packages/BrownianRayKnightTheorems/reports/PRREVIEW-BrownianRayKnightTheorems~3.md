# Review of BrownianRayKnightTheorems (pull request #8421 at 6f78c08)
**Verdict:** accepted

**Summary.** Accepted: the whole roadmap was reviewed again at this head and no stated result, Check, route step or supplier citation was found wrong; the previous review had left no finding open, and the 183 changed lines (the adapted versions of `B` and `L` behind the random times, the sharpened Checks, the completed `*Needs:*` lines, the comparison with StableHeightProcess §3.6 and the fuller account of the public formalisation) are correct as written. There are no small corrections and two format notes, neither blocking. One point is left for the human reviewers: whether the authors of the public formalisation that 1.3 restates were contacted.

## N01 — In 1.3, "This target is upstreamed" uses a word the project README keeps for sending work to Mathlib

In 1.3 (line 181) the sentence means that the content is already proved in a public Lean library outside the pins. The project README uses "upstreamed" only for work pushed to Mathlib, and rules that out for roadmap items, so a reader can take the sentence for the opposite of what it says. Would "This target restates results proved in PaperLib: …" do? The description's "(upstreamed, see Prior work)" would follow.

## N02 — The dimension-0 law is a continuous-state branching law, and an open roadmap classifies those

At `δ = 0` the transition of 1.1 is `E_x e^{−λZ_t} = exp(−x u_t(λ))` with `u_t(λ) = λ/(1 + 2λt)`, which solves `∂_t u = −2u²`: the Feller diffusion with branching mechanism `ψ(q) = 2q²`, the case of the driver `2B` in ContinuousStateBranchingProcesses (an open pull request; it excludes immigration, so `δ > 0` is outside it, and it works with càdlàg Markov families, not with this law-level predicate). Nothing is owned twice and nothing needs to change; a clause in the Scope beside the StableHeightProcess paragraph would place the two for a reader.

## Previous findings

The previous review (of `3590eb1`) was an acceptance with no finding, no small correction and no format note open. Its two points for the human reviewers: the coordination point stands (below); the licence point is settled, the repository's licence reads Apache-2.0 at the commit the description names.

## Verified sound

Supplier citations of every `*Needs:*` line (StochasticCalculus as it is on main; 1.1, 1.4 and 1.5 cite no roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | StochasticCalculus §0.3 | yes | yes | `ambientNullAugmentation`; ambient-measurable null sets enter at time 0 |
| 1.2 | StochasticCalculus §2.2 | yes | yes | Doob maximal inequalities at time `ℝ≥0` |
| 1.2 | StochasticCalculus §2.4 | yes | yes | bounded local martingale is a martingale; continuous versions |
| 1.2 | StochasticCalculus §4.1 | yes | yes | `IsQuadraticVariation`, `isQuadraticVariation_unique` |
| 1.2 | StochasticCalculus §5.1 | yes | yes | Itô formula, semimartingale form with a finite-variation coordinate |
| 1.3 | StochasticCalculus §2.2 | yes | yes | Doob `L²` |
| 1.3 | StochasticCalculus §3.2 | yes | yes | `itoIntegral_isometry`, `itoIntegral_localMartingale` |
| 1.3 | StochasticCalculus §3.4 | yes | yes | localization, stopped integrals |
| 1.3 | StochasticCalculus §4.1 | yes | yes | bracket of an Itô integral |
| 1.3 | StochasticCalculus §5.1 | yes | yes | Itô formula for `C²` functions |
| 2.1 | StochasticCalculus §2.4 | yes | yes | bounded local martingale |
| 2.1 | StochasticCalculus §3.2 | yes | yes | integrals of bounded integrands |
| 2.1 | StochasticCalculus §4.1 | yes | yes | brackets |
| 2.1 | StochasticCalculus §4.3 | yes | yes | product decomposition; `[∫H dM, ∫K dN] = ∫HK d[M,N]` |
| 2.1 | StochasticCalculus §5.1 | yes | yes | Itô formula, real and imaginary parts |
| 2.1 | StochasticCalculus §6.1 | yes | yes | `brownian_strongMarkov` |
| 2.1 | StochasticCalculus §6.2 | yes | yes | `brownian_hitting_laplace`, levels hit a.s. |
| 2.1 | StochasticCalculus §6.6 | yes | yes | Tanaka with `sgn 0 = 0`, positive part with `½L`, one-sided Skorokhod map |
| 2.1 | StochasticCalculus §7.2 | yes | yes | `dambisDubinsSchwarz`, bracket tending to infinity |
| 2.2 | StochasticCalculus §2.2 | yes | yes | Doob `L²` |
| 2.2 | StochasticCalculus §2.4 | yes | yes | dominated local martingale (`TauCeti.Probability.Martingale.Local.Dominated`, present at the pin) |
| 2.2 | StochasticCalculus §3.2 | yes | yes | isometry |
| 2.2 | StochasticCalculus §3.4 | yes | yes | stopping |
| 2.2 | StochasticCalculus §4.1 | yes | yes | `N² − [N]` local martingale |
| 2.2 | StochasticCalculus §4.3 | yes | yes | covariation, product rule |
| 2.2 | StochasticCalculus §5.1 | yes | yes | Itô formula |
| 3.1 | StochasticCalculus §0.3 | yes | yes | augmentation |
| 3.1 | StochasticCalculus §0.4 | yes | yes | closed-set hitting by everywhere-continuous adapted paths, no right continuity needed |
| 3.1 | StochasticCalculus §1.3 | yes | yes | natural-filtration and usual-augmentation adapters |
| 3.1 | StochasticCalculus §3.2 | yes | yes | isometry |
| 3.1 | StochasticCalculus §3.4 | yes | yes | stopping |
| 3.1 | StochasticCalculus §6.2 | yes | yes | `T < ∞` a.s. |
| 3.1 | StochasticCalculus §6.6 | yes | yes | Tanaka, occupation formula |
| 3.2 | StochasticCalculus §1.2 | yes | yes | `exists_wienerMeasure` |
| 3.2 | StochasticCalculus §6.4 | yes | yes | `brownian_point_polar`, `d ≥ 2`, target equal to the start included, times `t > 0` |
| 3.3 | StochasticCalculus §0.3 | yes | yes | augmentation |
| 3.3 | StochasticCalculus §0.4 | yes | yes | entry into open sets under a right-continuous filtration (through `t + 1/k`) |
| 3.3 | StochasticCalculus §1.3 | yes | yes | adapters |
| 3.3 | StochasticCalculus §3.2 | yes | yes | isometry |
| 3.3 | StochasticCalculus §3.4 | yes | yes | stopping |
| 3.3 | StochasticCalculus §6.1 | yes | yes | `brownian_natural_augmentation_isRightContinuous`, for `ambientNullAugmentation` of the natural filtration |
| 3.3 | StochasticCalculus §6.6 | yes | yes | Tanaka, occupation formula |
| 3.4 | StochasticCalculus §6.6 | yes | yes | occupation density, continuity in the level |

Adversarial table:

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `IsBESQLaw` | `Z ≡ 0` at `δ = 0`, `δ > 0`; `δ < 0`, `T > 0`; `x < 0` | `δ=0`: both sides `E[G]`; `δ>0`, `G=1`, `a=0`: `1` vs `(1+2λb)^{−δ/2} < 1`; `δ<0`: `λ→∞` gives `E e^{−λZ_b} → ∞`, unsatisfiable; `x<0` contradicts `Z_0 ≥ 0` | predicate pins its object | none |
| 1.1 moments Check | cumulants of `−(δ/2)log(1+2λh) − λx/(1+2λh)` | mean `x + δh`; variance `2δh² + 4xh` | true | none |
| 1.1 `IsBESQLaw.map_eq` | `n = 0`; `n = 1`; a.e. measurability of the vector | point masses; `(1+2kt)^{−δ/2}e^{−kx/(1+2kt)}`; finite product of a.e. measurable coordinates, so `map` is not the junk `0` | true | none |
| 1.2 martingale problem | drift; `∫_a^b φ`; bound on `F`; `Z = x + δh`; `T = 0` | `−φ′Z + 2φ²Z = 0`; `½log(1+2λ(b−a))`; `F ≤ e^{δ∫φ}` (`δ ≥ 0`), `≤ 1` (`δ < 0`); second identity `−4(xb + δb²/2) ≠ 0`; at `T = 0` both hold | true; Check as rewritten true | none |
| 1.3 SDE | `δ<0, x=0, Z=δt`; `δ=0, x<0`; `f=(z⁻)³`; Feller case `a=2, c=δ` | both solve with integrand `0`, negative; `f′√(z⁺) = f″z⁺ = 0`, `f(Z_t) = −3δ∫(Z⁻)² ≤ 0`; `√(2·2·X⁺) = 2√X⁺`, factor `(1+2λk)^{−δ/2}` | true | N01 (wording) |
| 1.4 squared norms | `d = 0, 1, 2`; `h = 0`; completed square | `Z ≡ 0`; `(1+2λh)^{−1/2}`; `(1+2λh)^{−1}`, exponential mean `2h`; point mass at `0`; `(1+2λk)^{−1/2}e^{−λy²/(1+2λk)}` | true | none |
| 1.5 additivity | `Z = Z′ = W²` | `(1+4λh)^{−1/2} = 0.447` vs `(1+2λh)^{−1} = 0.333` at `λh = 1` | true; independence needed | none |
| 2.1 glued paths, Skorokhod forms | `x<0`, `x=0`, `x>0` at `u=0` | above: `x + (−x)⁺ = 0, 0, x`; below: `x − (−x)⁻ = x, 0, 0`; both from Tanaka with `(−x)⁻ = x⁺` | true for every level | none |
| 2.1 independence route | indicator identity; bound on `E` | `1{c<A≤d}` and `1_{(ρ_c,ρ_d]}` differ only where `A` is flat; `|E| ≤ exp(½Σλ_j²Δt_j + ½Σμ_k²Δs_k)`; covariation `∫fg·1{B>x}1{B≤x} = 0` | true | none |
| 2.1 Check | `P(B_s>0,B_t>0)` | `¼ + (2π)⁻¹arcsin√(s/t) > ¼` | true | none |
| 2.2 orthogonality | `G = 1`; `S` read from `γ⁺`; `S = τ_r`, `x′<x≤0`; non-measurable `G(X⁺)` | `E N_S = 0`, isometry; `E[N_S E_∞] = E[N_S E_S] = 0` since `E` is an `F`-martingale; `r(x − x′)`; Bochner junk value `0` agrees with the claim | true | none |
| 3.1 first Ray–Knight | `a < 0`, `a = 0`; `h = 0`, `h = a`; mean; energy; variance | horizon `0`, `L_T^{−a} = 0`; `0`; exponential mean `2a`; `E L_T^z = 2(z+a)`; `∫_{−a}^{x_h} 2(z+a)dz = h²`; `2·2h·2h − (2h)² = 4h²` | true; Mörters–Peres 6.28, Aïdékon–Hu–Shi 1.1(ii) | none |
| 3.1 Tanaka at `T` | `B_T = −a`, level `x_h = h − a` | `(−a − x_h)⁻ = h`, `(−x_h)⁻ = 0`, so `Z_h = 2h + 2∫_0^T 1{B ≤ x_h} dB` | true | none |
| 3.2 Ray | `a ≤ 0`; `x = a`; `x = 0`; rational windows | empty; `L^a_{T_a} = 0`; `Z_a = L^0_{T_a}`, `y = a ∈ (0,a]`; zero on `[1/k,a]` iff rational infimum `0` for continuous paths | true; Mörters–Peres 6.38 | none |
| 3.3 second Ray–Knight | `r = 0`; `r < 0`; mean bound; scaling; `λ→∞` | `τ = 0`, zero process; `τ = 0`, start `0 ≠ r`; `E|B−z| − |z| ≤ E|B| = E L^0 ≤ r`; `L^0_c ~ √c L^0_1`; `e^{−r/(2h)}` | true; Aïdékon–Hu–Shi 1.1(i), dimension `2 − 2μ = 0` | none |
| 3.4 independence, corollary | `r = 0`; `r < 0`; covariance | trivial; both processes `0`, identity `G(0)G′(0)`; `Var = 2·4rh = 4(2r)h` | true | none |
| Conventions, adapted versions | `L̃` on `N`; window limit | `L̃ = 0` on `N ∈ 𝒢_0`; `(n/2)∫_{z−1/n}^{z+1/n} L_t^a da → L_t^z`; off `N` a limit of `σ(B̃_s, s ≤ t)`-measurable functionals | `L̃_t^z` is `𝒢_t`-measurable, indistinguishable from `L` | none |
| Scope, StableHeightProcess §3.6 at `α = 2` | `X = √2B`, `H = √2|β|` | `Z_a = 2^{−1/2}S_{a/√2}`, `Z_0 = r`; `S` from `√2r`; `exp(−(λ/√2)S/(1 + 2(λ/√2)(b−a)/√2)) = exp(−λZ_a/(1+λ(b−a)))` | agrees with `u_b(λ) = λ/(1+bλ)` there | none |
| `IsBrownianLocalTime` | negative `L`; two candidates | monotone with `L_0 = 0` gives `L ≥ 0`; a continuous density is unique | determines `L` up to indistinguishability | none |
| dimension 0 vs branching (N02) | `u_t(λ) = λ/(1+2λt)` | `∂_t u = −2u²`, `ψ(q) = 2q² = log E e^{−q·2B_1}` | Feller diffusion; different carrier, no shared owner | N02 |

- Downstream use: first Ray–Knight theorem, 5 clauses: Brownian motion → Mathlib `ProbabilityTheory.IsBrownianReal`; local time → `IsBrownianLocalTime`, existence StochasticCalculus §6.6; hitting time → `sInf` in the statement; level process → the statement; squared Bessel law of dimension 2 from 0 → §1.1, identified by §§1.1 and 1.4.
- Downstream use: second Ray–Knight theorem with independence, 5 clauses: Brownian motion and local time → as above; inverse local time → `sInf` in the statement; law of dimension 0 from `r` → §1.1; independence of the sides → §3.4 through §2.1. The README records no consumer; its own headlines are its result.
- Source locators checked against the text: 12 (Mörters–Peres Theorems 6.1, 6.19, 6.28, 6.38, Lemmas 6.35, 12.16, the Chapter 6 notes on the second theorem; Aïdékon–Hu–Shi Theorem 1.1(i),(ii), Proposition 2.3, Corollary 2.4; Zeitouni Lemma 4.1).
- Library declarations opened at the pin: 11 (`IsBrownianReal`, `.neg`, `.smul`, `Measure.ext_of_charFun`, `gaussianReal`, `lintegral_congr_ae`; `timeMeasure`, `IsFilteredPreBrownianReal`, `IsItoIntegral`, `IsBrownianVector`, `identDistrib_iff_forall_lintegral_exp_sum_eq`), each in the file the README names. Outside the pins, the six PaperLib names of the Scope were found in `FellerBranching.lean`, `FellerBranchingMartingale.lean` and `FellerLaplace.lean` at the commit the description gives, with the hypotheses the Scope states (`a, c ≥ 0`, `X₀ ≥ 0`, square-integrable Itô solutions, start `0` for the path-law uniqueness).
- Cross-roadmap citations resolved: 43 rows above, all to StochasticCalculus on main; StableHeightProcess §§3.2 and 3.6 opened for the Scope paragraph.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 180 roadmaps, 1074 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 11 warnings, all `declaration uses sorry`; no `set_option`, no sorried data. One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`, `trivial`): none of the 11 theorems closes. Elaborated types compared with the README statements: the four definitions that take no measure do not carry `[MeasurableSpace Ω]`, and none uses it; nothing else differs.
- Duplication: no squared Bessel law, Brownian local time or Ray–Knight statement in the pinned Mathlib or Tau Ceti; no other roadmap's `Suggested.lean` declares any of the 17 names. No change outside the folder; `metadata.toml` has `math.PR` and `core = true`.
- Overlap check: read LocalTimesOfSemimartingales and ContinuousStateBranchingProcesses (open), StochasticCalculus, StochasticDifferentialEquationsWithJumps, DimensionOfBrownianPaths and StableHeightProcess (main); nothing shared. Brownian local time: owner StochasticCalculus §6.6, cited here. The dimension-0 law meets ContinuousStateBranchingProcesses in one case only (N02).
- Pull request text: title and description agree with the head (11 theorems, 6 definitions, the supplier sections §§0.3–7.2 as listed, the StableHeightProcess sentence, no consumer).

Source independence: 7 passages compared with 3 sources, none shared (the longest common run is the forced statement of Ray's theorem); largest share MortersPeres, about 7 of 15 locators; contents compared with MortersPeres (§§6.1–6.4) and AidekonHuShi (§§2–4): independent. Layer 1 has no counterpart in either, 2.2 replaces the second source's §3, and the order Layer 1 → 2 → 3 is forced by the needs of 3.1 and 3.3 (§§1.2, 2.1, 2.2).

Research link: The targets are the classical theorems of Ray (1963) and Knight (1963) as stated in Mörters–Peres (2010), Theorems 6.28 and 6.38, and in Aïdékon–Hu–Shi (2020), Theorem 1.1, whose excursion-filtration route Layer 2 follows; both rest on sources read. The README records no consumer.

Scope: mainstream mathematics — Ray–Knight theorems and Ray's theorem: Mörters–Peres, Brownian Motion, Cambridge University Press 2010 (author copy read; publisher as the README gives it, the copy's title page names only the authors); Aïdékon–Hu–Shi, arXiv:2012.01761v1 (read; journal not verified). Field probability; no cited author is the pull request's author; lowest rung (1.1, 1.4, 1.5) sits on pinned declarations.

## Filed text

Filed text: none found.

## Not verifiable

- Shiga–Watanabe (1973): not opened; the README cites it through Zeitouni for additivity, and Zeitouni's Lemma 4.1 was read.
- The journal publication of Aïdékon–Hu–Shi: only the arXiv version was read.
- "No public Lean library known to us has Brownian local time or a Brownian Ray–Knight theorem": a negative over all public repositories; only the pinned libraries, the roadmaps and the named PaperLib directory were searched.

## Source issues

- **Misprint** in Zeitouni at Lemma 4.2, p. 5: the source says the sum `X + Y` is a squared Bessel process of dimension `δ′` from `y + y′`; it should be dimension `δ + δ′`; affects nothing.
- **Misprint** in Zeitouni at Theorem 4.4 and its proof, p. 5: the source says the local-time process and `(W_x + √u)²` start from `√u`; it should be from `u`, since `(W_0 + √u)² = u`; affects nothing.

## For the human reviewers

- Coordination: target 1.3 restates results of google-deepmind/formal-papers (`PaperLib/Probability/Diffusion/SquaredBesselCIR/`, Apache-2.0); the project README asks for coordination with the authors of existing work, and the description does not say whether they were contacted.
