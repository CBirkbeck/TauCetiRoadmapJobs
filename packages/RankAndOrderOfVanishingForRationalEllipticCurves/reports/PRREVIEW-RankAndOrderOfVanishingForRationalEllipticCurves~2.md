# Review of RankAndOrderOfVanishingForRationalEllipticCurves (pull request #7620 at 06b5cfb)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The head is the one the previous review read, so its two small corrections and its format note are not repaired and are raised again (C01, C02, N01); the previous review had no finding to repair. The whole roadmap was reviewed again: the bridge of Layer 1, the Euler product and the two rank statements, modularity in coefficient form, the prime count, the radial bound and the deduction of the rank equality recompute as stated against the pinned libraries, the supplier roadmaps on main and the cached sources. There are three small corrections (one new: two Tau Ceti file pointers) and one format note, none blocking. The scope rests on maintainers' decision 1, and a licence question and two questions of wording are left to the human reviewers.

## C01 — The description's Dependencies sentence promises a list of supplier roadmaps and gives none

Unchanged since the previous review. The sentence "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." is followed by no roadmap, so a reader of the description cannot tell what the roadmap rests on. All six suppliers are on main, and one line would do: "Dependencies, all on main: EllipticCurveModularity Layers R29.3, R29.4 and R29.6; EllipticCurvePeriodsAndModularParametrizations §§3.2–3.4 and 3.7; EllipticCurves Layers 3 and 6 and §7.3; RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9; GeneralizedRiemannHypothesisFromWindowBounds §5.2; ArithmeticStatisticsPartVI Layer 4 in Checks only."

## C02 — 4.1 (c) derives again a prime count that GeneralizedRiemannHypothesisFromWindowBounds §6.4 already states

Unchanged since the previous review. GeneralizedRiemannHypothesisFromWindowBounds §6.4 (on main) states `θ(x) − x = O(√x log² x)` with no hypothesis, by RiemannHypothesisStatementsAndConsequences §9.9 at `σ = 1/2` and its own §5.2. Item 4.1 (c) (line 599) reaches the same bound again through (b) and §5.2, and the Scope list (line 922) names only §5.2, so the unconditional count has two routes and no named owner. `P(1/2)` is that bound with one constant on `[1, ∞)`, obtained by the step on `[1, y₀]` already in the route of (a). Citing GeneralizedRiemannHypothesisFromWindowBounds §6.4 in (c), on its *Needs:* line and in the Scope list, with that step kept, would leave one owner of the bound.

## C03 — Two Tau Ceti files in the supplier contracts are named as if they lay in the `LFunction` folder

In "From Tau Ceti" (lines 988–992) the entry opens with the path `TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Basic.lean` and goes on with the bare names `HasseBound.lean` and `LocalPolynomial.lean`. Elsewhere in the README a bare file name after a path means the same folder (`Continuation.lean` and `EntireExtension.lean`, `Basic.lean` and `Beta.lean`), so a reader looks in `LFunction/`, which holds only `Basic.lean` and `Isogeny.lean` at the pin. `WeierstrassCurve.hasse_bound` is in `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`, and `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` and `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction` are in `TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean`. Writing these two paths in full settles it; the declarations themselves exist and say what 2.1 and 3.2 use.

## N01 — Three Checks use sections that their *Needs:* lines do not list

Unchanged since the previous review. The third Check of 1.2 (line 218) uses the entire extension of 2.2 and the nonzero central value of EllipticCurvePeriodsAndModularParametrizations §3.4; the first Check of 5.1 (line 669) and the first Check of 5.4 (line 759) use the order `1` of 37a1 from that §3.4. Elsewhere the README marks such uses "for a Check only"; the same marking would complete these three *Needs:* lines, and none of the added items creates a cycle.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 independence, finite order, divergence | `a(n)=n!`; `a=δ₀`; `a≡1`; continuation from `σ<σ_a` | `σ_a=+∞`, series `≡0`, order ⊤; `σ_a=−∞`, series `≡0`; ζ orders −1, 0, 1 at 1, 0, −2; strip forces `L≡0`, no continuation | holds | none |
| 1.2 (a): (M) ⇒ (C), (V_τ) all τ | `a≡1`, `z₀=0`; τ below and above `σ_a` | (M) n=0; (C) on ℂ∖{1}; convex `U∋0` contains pole 1, (V_τ) vacuous; τ<σ_a forces `F≡0` | holds | none |
| 1.2 (b) first clause | prime indicator at `z₀=2`; `a=0`; `U∩Ω` inside strip `σ_a<Re≤σ` | (C) n=0, `P(2)>0`, (M) fails (log singularity); `a=0`: (C) false, ord ⊤; strip: `L−F` order ∞ on `U` | holds; hypothesis needed | none |
| 1.2 (b) second clause | 11a1, τ=0 and τ=3/2, `z₀=1`; `a=0`; `σ_a=+∞` | τ=0: no pair, every n; τ=3/2: pair (ℂ,L), `L(1)≈0.2538`, n=0 only; `a=0`: all three false; `σ_a=⊤`: hypothesis empty | holds; τ ≥ σ_a needed | none |
| Lean (M), (C), (V_τ) vs README | binders against Tau Ceti `LSeries.IsContinuationOn`, `LSeries.HasEntireExtension` | continuation: open, preconnected, meets `Re>σ_a`, agrees there; entire extension: `σ_a<⊤`, agreement on `Re>σ_a` | match | none |
| 2.1 coefficients, Euler product | 11a1 at 2 and 11, `s=2` | 4 affine points +∞ =5, `a₂=−2`; inverse of `1+2T+2T²`: 1,−2,2,0,−4; `a₁₂₁=1` vs −10; factors 8/13, 121/120 | holds | none |
| 2.1 junk value | 11a1, primes `p≡1 (mod 5)` | `a_p≡p+1≡2 (mod 5)`, so `abs(a_p)≥1`, `Σ abs(a_n)/n ≥ Σ 1/p` diverges; `E.LSeries 1=0` vs 0.2538 | holds | none |
| 2.2 L-functions | `E.LSeries`; truncated function; quotient by gamma factor | series 0 on `Re<1`, nonzero at 2: not entire; truncation not entire; `1/Γ` entire, quotient entire | holds | none |
| 2.3 HM, RI, Upper, Lower | `rk=ℵ₀`; 389a1 points | `frk=0`; Lower true, Upper and RI false; (−1,1): 2=2; (0,0): 0=0 | holds | none |
| 2.4 (a)–(d) and its Lean form | Tau Ceti weak predicate fields; §3.7 assertion with `toNat` | fields = (C) at `z₀=1`, `n=finrank`; `toNat(ord)=frk` with `ord` finite gives `ord=frk`; `3/2 ≥ σ_a` | holds | none |
| 3.1 coefficient form | 11a1; 32a2 at 2; 37a1 at 37 | `c(4)=(−2)(−2)−2=2`, `c(121)=1`; `t₂=0`, `v₂(32)=5`; `t₃₇=−1`, `v₃₇=1` | consistent with (ii) | none |
| 3.1 Fricke normalisation | Mathlib slash, `W_N`, det `N` | `N·(Nz)^(−2)=N^(−1)z^(−2)`; `W_N²=−N·I` acts by `N²·N^(−2)=1`; variant gives `f=N²f` | holds; variant excluded | none |
| 3.2 route | trivial character, weight 2; bad-prime branches | Tau Ceti: coefficient ≠0 ⇔ `v_p(N)=max(1,0)=1`; normaliser at weight 2 is 1; bad branch `1−tT`, `t∈{1,−1,0}`; `t²≤1≤4q` | holds | none |
| 4.1 prime count | `y=1, 2`; `σ=1/2, 1`; library form `x=log y` | `y=1`: 1 vs `C`; `y=2`: 1.3069 vs 4.054·`C`; `log²` form 0 at 1; `P(1)`, `C=log 4`; `θ(e^x)` = library's `W(x)` | holds | none |
| 4.1 Lean hypothesis | `TauCeti.ZeroFreeRightOf` | body: order ≤ 0 for `Re s>σ`; pole of ζ at 1 has order −1, allowed | match | none |
| 5.1 Rad ⇒ RB, ZF; (b) | 37a1; `−L′/L`; simple pole; `rk` infinite | limit 1, clause for r ≤ 1; −1 fails `r=1, c=1/2`; pole: −1 fails `r=0, c=−1/2`; every `r ≤ r₀` bounds `rk` | holds | none |
| 5.2 completed function | `L(−k)`; `Γ(0)`; 11a1 | `Λ(−k)=wΛ(2+k)≠0`, `1/Γ(−k)=0`; `Γ(0)=0` would force `Λ(0)=0`; 0.52786·0.25384=0.13399 | holds | none |
| 5.3 vs library `Arithmetic` | definitions side by side | library: ∀E, RankBound ∧ EllipticRH ∧ Radial, no hypothesis; here `P(1/2) →` …, ZF equivalent by 5.2 | weaker, as README says | none |
| 5.4 short model | 37a1 | `Y²=64(x³−x)+16=X³−16X+16`; `4(−16)³+27·16²=−16384+6912=−9472`; (0,0)↦(0,4) | holds | none |
| 6.1 upper bound | 11a1 at `s=2` | factors 8/13 and 121/120 positive; existence and uniqueness from 2.2 without a joint statement | holds | none |
| 6.2 lower bound, scaling | `y²=x³+x/16+1/64`, `D=2` | `u=1/2`: `16·(1/16)=1`, `64·(1/64)=1`; `u=2`: `a₄=1/256`; Tau Ceti `smul_shortCurve`: `u⁻⁴A`, `u⁻⁶B` | holds | none |
| 6.3 (c) and its Lean form | hypotheses `hA`, `hS`, `hP`; chain 3.2, 6.1, 6.2, 2.4 | `hA hP` gives RB, ZF, Rad; `hS` with 3.2 gives points; consumer probe extracts the weak predicate by projection | holds | none |
| Description, Dependencies sentence | text against README | sentence lists 0 roadmaps; README cites 6, all on main | incomplete | C01 |
| 4.1 (c) against supplier | GeneralizedRiemannHypothesisFromWindowBounds §6.4 | §6.4: `θ(x)−x=O(√x log² x)` unconditional; 4.1 (c): same bound, one constant | second route | C02 |
| Tau Ceti file pointers | folder listing at the pin | `EllipticCurve/LFunction/`: `Basic.lean`, `Isogeny.lean`; the two files are in `EllipticCurve/` | pointer off by a folder | C03 |
| Needs of 1.2, 5.1, 5.4 | Checks at lines 218, 669, 759 | use §2.2 and the §3.4 values; *Needs:* lines omit them | unlisted | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 3.2 | EllipticCurveModularity Layer R29.4, *The bad factors and all Dirichlet coefficients* | yes | yes: local polynomial at every prime, integer `A_ℓ(F)`, transport from completions to `ℚ_ℓ` | |
| 2.1 | EllipticCurveModularity Layer R29.6, *Elliptic coefficient summability* | yes | yes: summable for `Re s > 3/2`, every number field | |
| 2.2, 2.4, 5.2 | EllipticCurveModularity Layer R29.6, *Continuation and the functional equation* | yes | yes: entire Λ, `Λ(s)=wΛ(2−s)`, `w=±1`, conductor level | |
| 3.2 | EllipticCurveModularity Layer R29.3, *The newform of an elliptic curve* | yes | yes: attached newform, integer coefficients, trivial character | |
| 3.2 | EllipticCurveModularity Layer R29.6, *The three equivalent modularity formulations* | yes | yes: `A_n(F)=a_n(E)` for all `n`, unconditional | |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes: product over primes of `𝓞_K`, nonvanishing, positivity for real `s` | |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes: convex continuations containing 1 and `Re s>3/2`; entire one over ℚ | |
| 2.1, 2.2, 2.4, 5.2, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes: analytic rank as `toNat` of the order, finite order; the values 0.2538419 and orders 0, 1 that the Checks read | 2.4 uses it in its statement; 2.1, 2.2, 5.2 and 6.3 in Checks only |
| 2.4, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes | yes: weak assertion, every convex continuation, over `K` | |
| 2.3, 6.3 | EllipticCurvePeriodsAndModularParametrizations, worked examples `389.a1`, `5077.a1` | yes | yes: ranks 2 and 3 | Checks only |
| 3.2 | EllipticCurves Layer 3 | yes | yes: Hasse bound | |
| 2.4 | EllipticCurves Layer 6 | yes | yes: Mordell–Weil | |
| 2.4 | EllipticCurves §7.3 | yes | yes: statement of BSD over ℚ | realised by `WeierstrassCurve.WeakBirchSwinnertonDyer` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes: `ZeroFreeRightOf`, Tau Ceti's body | |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes: at ℚ, `θ(x)−x=O(x^σ log² x)`, absolute constant; `O(√x log² x)` under `RiemannHypothesis` | |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes: `RiemannHypothesis` stated as a theorem | §6.4 also states the count (C02) |
| 2.4, 5.3, 5.4 | ArithmeticStatisticsPartVI Layer 4, *Heegner logarithm and low rank* | yes | yes: low analytic rank over ℚ gives the same algebraic rank | Checks only |

- Downstream use: 2.4, `internalRankStatement_iff_meromorphicRankStatement`, 7 clauses: E elliptic → Mathlib; RI → 2.3 (L-functions 2.2, Euler product Conventions); HM → 2.3; weak predicate → Tau Ceti `WeierstrassCurve.WeakBirchSwinnertonDyer`; existence of the L-function → 2.2 from EllipticCurveModularity Layer R29.6; Mordell–Weil → Tau Ceti `WeierstrassCurve.Affine.fg_point_of_numberField`; comparison of orders → 1.2.
- Downstream use: 6.3 (c), 9 clauses: arithmetic joint statement → 5.3 (5.1); short-model joint statement → 5.4 (3.1, Tau Ceti `WeierstrassCurve.shortCurve`, Mathlib `WeierstrassCurve.VariableChange`); `P(1/2)` → 4.1; RI, HM → 2.3; weak predicate → Tau Ceti; modularity → 3.2; Upper → 6.1; Lower → 6.2; passage to HM and the weak predicate → 2.4.
- Downstream use: a consumer of RI (rank zero exactly when `L(1) ≠ 0`, for an L-function of `E` under `InternalRankStatement E`), 3 clauses: RI → 2.3; L-function → 2.2; rank → Mathlib `Module.rank`. Written against the module together with a projection of 6.3 (c) to the weak predicate: both elaborate, no further instance or hypothesis needed.
- Source locators checked against the cached texts: OAI26BSD 17 (Theorem 1.1 and Section 1, p. 1; Theorems 1.2, 1.3, Section 1.1 and the sentence on independent proofs, p. 2; the use of [36, Corollary 1.4], p. 4; *Organization of the proof*, p. 11; Theorems 12.1, 13.6, 14.3, 15.1 at pp. 756, 796, 828, 873; Corollaries 16.1, 16.3, 16.5, 16.7, 16.9 at pp. 889–892; the running head gives the printed page); OAI26RHE 2 (Theorem 1.1, p. 1; Corollary 1.4, p. 3); OAI26lib 40 declaration names found in the 21 cited files, with the bodies of `IsLFunction`, `Upper`, `MainStatement`, `Lower`, `HW.RankBound`, `HW.EllipticRH`, `HW.Radial`, `Arithmetic`, `PNT.W`, `PNT.Effective`, `HasOrder`, `LowerShort`, `Modularity` read against the README; OAI26CC 4 (`BSD.lean` three declarations, `BSD.json` naming `WeierstrassCurve.Affine.Rat.weakBSD`).
- Library declarations opened at the pins: 60 names of the supplier contracts located in their files, among them Tau Ceti `LSeries.IsContinuationOn` and `LSeries.HasEntireExtension` (`NumberTheory/LSeries/Continuation.lean`, `EntireExtension.lean`), `WeierstrassCurve.WeakBirchSwinnertonDyer` (`BirchSwinnertonDyer/Statement.lean`), `TauCeti.ZeroFreeRightOf` (`Analysis/Meromorphic/ZeroFree.lean`), `HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff` (`Newforms/BadPrime/Classification.lean`), `WeierstrassCurve.smul_shortCurve` (`ShortWeierstrass.lean`); Mathlib `WeierstrassCurve.localPolynomial` and `WeierstrassCurve.LFunction` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`).
- Cross-roadmap citations resolved on main: 17 rows above; none is to an open revision and no open pull request drops any of them.
- Dependency check: `depcheck: 54 roadmaps, 186 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`. Every automatic check passed. `Suggested.lean` elaborates with `sorry` as its only warning (7 theorems); the elaborated types of all 24 declarations match the README's generality and no binder is lost. No change outside the folder.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `decide` in place of each `sorry`): closes none of the 7 theorems. No `set_option`, no sorry'd data, no hidden characters; `metadata.toml` has `core = true` for `math.NT`.

Overlap check: read TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (open, later in the merge order), EllipticCurveModularity, RiemannHypothesisStatementsAndConsequences, CMRankZeroConverse and EffectiveClassNumbers, with GeneralizedRiemannHypothesisFromWindowBounds; shared: the L-functions of `E` and the equivalence of the zero-free statement with the zeros of the completed function (owner this roadmap, 2.2 and 5.2; the later open roadmap names both sections and says how its variant for completions of every level differs), the attached newform (owner EllipticCurveModularity, cited), prime counts under a zero-free half-plane (owner RiemannHypothesisStatementsAndConsequences §9.9, cited), the unconditional count (owner GeneralizedRiemannHypothesisFromWindowBounds §6.4, see C02); nothing else shared.

Source independence: 10 passages compared with 4 sources (Conventions on local polynomials and 2.2 against the docstrings of OAI26lib `EllipticRank/Statement.lean`; 2.1 against OAI26BSD Section 1.1; 2.3 against OAI26BSD Theorems 1.1–1.3 and OAI26lib `BSD/Statement.lean`; 5.2 against OAI26RHE p. 1; 5.3 against OAI26BSD p. 4; 6.2 and Scope against OAI26BSD pp. 2 and 11; the docstrings of `RadialBound` and `MeromorphicRankStatement` against OAI26lib `RankCircuits/Arithmetic.lean` and OAI26CC `BSD.lean`), none shared beyond formulas and a five-word phrase; largest share OAI26lib, 18 of 35 source mentions; contents compared with OAI26lib's folders and with OAI26BSD's Parts I–II and Chapter 16: independent, the layer order being forced by the *Needs:* lines of 2.x, 5.x and 6.x.

Research link: Layers 5–6 deduce the rank part of the Birch–Swinnerton-Dyer conjecture (Birch and Swinnerton-Dyer 1965) from joint statements carried by OAI26BSD Theorems 1.2–1.3 and OAI26RHE Theorem 1.1 (2026). Layer 3 is the modularity theorem (Wiles 1995; Breuil–Conrad–Diamond–Taylor 2001), and Layer 4 von Koch's prime count. Rests on OAI26BSD p. 1 and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the joint statements, the radial bound and both rank-statement forms, carried only by github.com/openai/math (OAI26BSD, OAI26RHE, OAI26lib, OAI26CC; unrefereed; built on its arithmetic tensor geometry, OAI26BSD p. 11). Field: number theory. Author OpenAI, not CBirkbeck. Lowest rung: pinned Mathlib and Tau Ceti.

## Not verifiable

- The venues of Wiles 1995 and Breuil–Conrad–Diamond–Taylor 2001 were read from OAI26BSD's citations on p. 1, not opened; they bear only on the Research link line.
- The search of the pinned libraries by docstring was unavailable this round; duplication was checked by object, with a text search of the pinned Mathlib and Tau Ceti and of the roadmaps on main and in open pull requests.

## Source issues

- none

## For the human reviewers

- Scope: the joint statements, the radial bound and both rank-statement forms have no refereed source; they rest on maintainers' decision 1 for github.com/openai/math, and the README's References mark the manuscripts "not refereed".
- Licence: in `Suggested.lean`, `MeromorphicRankStatement`, `InternalRankStatement`, `IsLFunction`, `RankBound` and `RadialBound` have the bodies of OAI26CC `WeakBSD` (Apache-2.0 header, "modified") and OAI26lib `MainStatement`, `IsLFunction`, `HW.RankBound`, `HW.Radial`. The OAI26lib files read carry no licence header.
- 4.1 (c), 6.3 (b) and the Summary take `RiemannHypothesis` as a theorem from GeneralizedRiemannHypothesisFromWindowBounds §5.2 (on main), which rests on a formal proof and no refereed source. The Lean headline 6.3 (c) keeps `P(1/2)` as a hypothesis.
- Wording: the README says the manuscript "proves" the rank bound and the short-model statement (Scope, line 926) and calls it "the only proof known" (Summary, line 42; Conventions, line 95), of an unrefereed text. Whether to say "asserts" is yours.
