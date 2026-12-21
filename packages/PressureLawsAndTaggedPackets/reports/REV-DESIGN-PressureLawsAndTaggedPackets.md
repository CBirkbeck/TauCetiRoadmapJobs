<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40871#issuecomment-7903968193 -->
Review (codex) of c36ddb6

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 source works, including the §5.6 route comparison; no copied prose passage or reused table/figure was found. Largest share OAI26lib: 44 of 57 source-key locator mentions inside the numbered layers. Its cited module organization and OAI26RHE's contents were compared: the five layers aggregate construction, interfaces, analytic inputs and consequences rather than reproducing a run of source chapters. Dependencies force setting before interfaces, zero analysis before kernels, and both inputs before shadows; the manuscript's constructions and calibration are not followed in their expository order.

**Research link:** The README and OpenAI (2026), OAI26RHE §§3.6.11–3.8 and OAI26lib `Analytic/DES/Response.lean`, connect the pressure interfaces and indicator-weight explicit formula to conditional calibration and critical-line theorems for Dedekind zeta functions, and ultimately to the preprint's elliptic and symmetric-power programme.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection's unrefereed publication, origin and fit here. OAI26lib carries the central interfaces and analytic/shadow targets; generalizations use the resolved library suppliers. The subject is number-theoretic analysis, and its lowest analytic carriers exist at the Mathlib and Tau Ceti pins.

1. **F01** (P2) The Hartley coordinate of i is −1 at the conjugate embedding.

   The Check in §1.10, line 326, gives the wrong signed coordinate, although its absolute-value conclusion is correct. By the convention `har_σ(y) = Re σ(y) + Im σ(y)`, the two embeddings of ℚ(i) give `har(i) = 1` and `har(i) = −1`, respectively. The same sentence subsequently computes these values correctly.

   Change its opening to “`abs(har_σ(i)) = 1` for both embeddings of ℚ(i)”. Then both values have absolute value 1, and the existing conclusion `Cube(w) ↔ e^w ≥ 2` remains correct. The corresponding test in `design/plan.json`, target 1.10, already uses the two signed values.

2. **F02** (P2) The squared-chord identity applies to the full double sum, not to the pair sum.

   The route in §5.6, lines 1164–1166, incorrectly identifies `pairs(t,f,ideal_K(A,c))` with a nonnegative spectral energy. This loses the diagonal term and the subtraction in the comparison between K and ℚ, both of which are needed in the proof. OAI26lib, `Analytic/DES/Power.lean`, `power` and `power_eq` (lines 47–48 and 84–85), identifies the full double sum with the squared-chord energy. Its `power_bound` (lines 113–117) instead bounds `2(down + pairs)` above by `power_ℚ(f) + power_K(c f) − power_ℚ(c f)` when `c(0)=1` and `f(0)=m`.

   For `t=∅`, `m=f(0)=c(0)=1`, `K=ℚ(i)` and `A=refBand`, the pair sum is 0; the full double sum is `kernel_K(A,A;0,0) ≈ 0.3953747082`, and `down ≈ 0.1976873541`. Thus the proposed identification fails even in the one-term case. Replace the sentence with: “Under these hypotheses the full double sum for each field is a squared-chord energy. With `c(0)=1` and `f(0)=m`, `2(down+pairs)` is at most the sum of the rational energy for `f` and the K-energy for `c f`, minus the rational energy for `c f`.” This is equality on the empty-time witness and preserves the source's route to the stated theorem.

3. **F03** (P2) Harmonic weights on a fixed lattice do not vanish at every nonzero frequency.

   The next assertion in §5.6, line 1167, omits the normalization and the varying spacing that prevent aliasing. With `a=1` and frequency `u=2π`, every exponential at time `a(k+1)` equals 1. The sum with weights `1/(k+1)` is the harmonic sum; after normalization it is identically 1, rather than tending to 0.

   OAI26lib, `Analytic/DES/Wash.lean`, `Harm.interval`, `Harm.weight_slot`, `Harm.avoids_alias` and `wash` (lines 56–57, 93–94, 202–203 and 232–255), supplies the precise replacement. For `L≥1`, take finite blocks starting at N whose harmonic mass `H_N` lies between `N+1` and `N+2`, normalize each weight to `1/((k+1)H_N)`, and use spacing `a_N=L+1/(N+1)`. State that these probability-weighted sums tend to 0 at each fixed nonzero frequency and have energy fee `a_N/H_N→0`. The source's estimate is eventually `abs(probe_N(u)) ≤ 4/(abs(u)H_N)` for `u≠0`; at `u=2π` its upper bound tends to 0, while at frequency 0 the normalized sum remains 1. This changes only the false sentence in the route.

4. **F04** (P2) The rational zeta product in the worked example needs a domain restriction.

   The rational worked example, line 1212, writes an unrestricted product and immediately assigns it value `1/2` at its cleared poles. At `s=0` the displayed raw product is 0 with the pinned total functions, whereas §3.4 gives `ξ_ℚ(0)=1/2`. In classical notation the individual gamma factor is singular there, so the raw expression still cannot be evaluated as written. Mathlib's `Complex.Gamma_zero`, `Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`, line 340, and Tau Ceti's normalized definition of `entireCompletion`, `TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.lean`, line 163, make the distinction explicit.

   Begin the example “For `Re s>1`, `ξ_ℚ(s)=s(s−1)π^(−s/2)Γ(s/2)ζ(s)/2`; its entire continuation has value `1/2` at `0` and `1` …”. This restores exactly the domain already present in §3.6(a), line 828, and keeps the endpoint values as statements about the continuation.

5. **F05** (P2) The named Parts II and III are prospective extensions, not existing owners of the instances.

   The downstream list, lines 1217–1221, says that PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII prove specified constructions; the ownership list, lines 1252–1254, hands those constructions to them. Neither named roadmap is present on main, at the available open roadmap heads, or among the indexed board packages. Searches by both full names and by the base name found no such owner. The `consumers` entries of `packages/PressureLawsAndTaggedPackets/design/plan.json` name the same two prospective roadmaps without qualifying their status.

   Call them planned Parts II and III, and say that the listed instances are outside this roadmap and presently have no roadmap contract. Retain the useful list of what those extensions would need: WAPI and the setup laws, harvest, rebates and Gaussian coupons for Part II; engines, the coarse input and packet estimates for Part III. Apply that qualification also to the family-route sentence at lines 1259–1261 and the plan's consumer descriptions. No instance need be added here, and the explicitly conditional destruction theorem remains conditional.

**Summary.** Changes are needed for four false sentences: the Hartley sign, the identification of an off-diagonal pair sum with a squared-chord energy, the claimed decay of harmonic sums on a fixed lattice, and the unrestricted rational zeta product. The ownership paragraphs also assign work to two roadmaps that do not yet exist. There are five blocking findings, two small corrections and no format notes; the general analytic statements and their supplier interfaces survive the checks below.

All README line numbers below refer to `packages/PressureLawsAndTaggedPackets/design/README.md` unless another file is named. The design and its sources manifest were left unchanged.

## C01 — The locator for the zero strip and the absence of real rational zeros points to the wrong module.

In §3.6, lines 840–841, `Analytic/Zeta/Formula.lean` is said to contain clauses (b)–(e). That file contains the closed product formula; `zeros_strip` and `no_real_zero` are in OAI26lib, `Analytic/Zeta/Edge.lean`, lines 97 and 135. Attribute clauses (c) and (e) to that module and those declarations. Keep the references to `Formula.lean` for the closed formula and `Peel.lean` for the zero-set analysis. This is a locator correction: the roadmap independently supplies the general zero-strip argument through ZerosOfLFunctions and the rational sign argument through the pinned `TauCeti.riemannZeta_lt_zero`.

## C02 — The non-supplier citation of the abelian-field consequence will move with PR #3027.

The scope comparison at line 1259 cites GeneralizedRiemannHypothesisFromWindowBounds §5.5. On main this is indeed the abelian-field theorem (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/GeneralizedRiemannHypothesisFromWindowBounds/README.md`, line 908). At PR #3027's head, Layer 5 ends after §5.3 (the Examples heading at line 1171), and the downstream paragraph at line 1181 sends this consequence to `ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §0.2`. The latter README at the same head states it at line 265, with the theorem at line 273. There is no old-number mapping retaining §5.5.

Keep the comparison, but give its head location as well as the main location, and record the dependence on that revision when adopting its citation. This is a small correction because the sentence compares scope; no target here consumes the abelian-field theorem.

## Verified sound

The review covered all 43 numbered units, their API clauses, routes and Checks, the opening claims, worked examples, all supplier contracts, and the corresponding statements and dependencies in `design/plan.json`. Both source works are recorded once in `sources.toml`; no new source or manifest entry was needed. No author-flagged unverified locator was found. There is no prior review to reconcile, no supplier addition, no declared gap, no second copy on main, and no executable algorithm, `set_option`, or admitted data definition in this design.

The interfaces in Layer 2 are predicates on arbitrary setups; their definition does not assert an instance. Galois and totally-complex hypotheses are retained where the colour argument and calibration use them. The unramified-prime restriction in the rebate interface does not restrict the final prime-count statement to selected primes. The analytic targets in Layers 3 and 4 are genuinely for all number fields; the roadmap supplies the extra route where OAI26lib states only a Galois version.

The following are source checks, not claims that the external Lean development was rebuilt. Paths in the table are relative to OAI26lib's `lean/OAI/NumberTheory/RankCircuits`.

| sampled target | source opened at its locator | result of checking statement and hypotheses |
| --- | --- | --- |
| 1.1 Scenes, frames and cells | `Scene.lean`, Scene; `Spectrum/Cell.lean`, IsCell | Nonnegative homogeneity, restriction along isometries, line coverage, and the origin-sensitive cut restriction agree. |
| 1.7 Flows, contexts, dominance and rebates | `Flow/Raw.lean`, contexts, ent, Dom and rebate | Spectator quantification and range inclusion are both present; request depths are nonnegative. |
| 2.2 Probing | `DeskTheory/API.lean`, Sound, Probing; OAI26RHE §3.4, printed p.173 | The source interface supplies the quantitative soundness clauses, scaling and quietness. The manuscript describes its constructed system, as the design distinguishes. |
| 2.3 Grading | `DeskTheory/API.lean`, Grading | Merge, image, kernel and block clauses agree, including spectators, `r≥0`, and the block loss `r+ε`. |
| 2.4 Angular | `DeskTheory/API.lean`, Angular; `Config/Cost.lean` | The factor `√(2π)`, normal directions and exclusions of zero agree. |
| 2.6 Harvest | `DeskTheory/Harvest.lean`, Harvest; OAI26RHE §3.4.24, printed p.209 | Same-colour separation, field weights, the Galois pullback clause and the low-height estimate agree; the paper is a constructed-instance counterpart. |
| 2.9 Upgrades, free reads and seed gates | `Sharp/Encoder.lean`, Upgrade, Free, Scale, Fit, rate, SeedGate | Universal carrying/free-read clauses, dyadic scale, inner/outer bands, `ε>0`, loss and cube bounds agree. In particular the free rate uses c, while the output tag uses `L·b`. |
| 2.11 Caps, coarse input, calibration and destruction | `Analytic/Calibration.lean`, Caps, Coarse, Calibrated, Destruction; OAI26RHE Lemma 3.130, printed p.264 | Quantifier order agrees with the code. The text correctly distinguishes the code's exponential dyadic threshold and cube from the paper's polynomial threshold and basis box. |
| 3.4 Reflection and entire completion | `Analytic/Zeta/Point.lean`, `Charge.lean`, reflect and haar_eq; `Xi.lean`, ray, xi and entire_ray; OAI26RHE §3.7, printed p.286 | The measure reflection and entire-ray steps do not need Galois. The finite-moment input is §3.3. The library comparison, beyond the source's measure construction, is explicitly supplied by LFunctions and ZerosOfLFunctions. |
| 3.5 Spectrum and completed zeros | `Analytic/Zeta/Modulus.lean`, RH | RH is the spectrum-line predicate. The source does not supply the comparison to other RH predicates; the design correctly uses the pinned records and named roadmap sections for that bridge. |
| 3.6 Zeros of ξ | `Analytic/Zeta/Formula.lean`, formula; `Peel.lean`, spectrum_finite; `Edge.lean`, zeros_strip and no_real_zero | The Galois closed form is correct. The general-number-field extension uses the named suppliers. The module attribution needs C01. |
| 3.7 Explicit formula | `Analytic/Zeta/Explicit.lean`, explicit and ramps; `Arch.lean`, arch | The Galois formula agrees. The mixed-signature version follows from the pinned all-number-field Riesz identity, with the finite part and gamma constants spelled out. |
| 4.3 Short-band kernels | `Analytic/DES/Trace.lean`, diagonal | The source assumes Galois and totally complex. The displayed derivation uses the general formula of §4.2 and removes only Galois; both remaining hypotheses have computed negative controls. |
| 5.3 Shadows | `Analytic/DES/Shadow.lean`, down, Shadow | `m>0`, shelf, `∀M≥0,∀η>0,∃C≥0,∃L≥1`, and the universal tests agree. |
| 5.4 Shadows place zeros on the line | `Analytic/DES/Line.lean`, Shadow.listen and Shadow.line | The singleton argument and endpoint hues agree. The source theorem is Galois; the design's general version instead uses its general §4.4. |

Five additional wording comparisons were made in §§1.2, 1.3, 1.4, 3.1 and 4.1, and the §5.6 proof route was compared separately with Power, Wash and Response. The discrepancies in §5.6 are the two findings above, not errors found in those source modules.

The adversarial computations below use exact values where possible. Decimal evaluations are consistency checks of the displayed formulas, not certified evaluations of an infinite zero sum. In particular the numerical explicit-formula row evaluates its elementary side; the equality to the zero side is supported by the resolved Riesz theorem. Each row records a test instance, not a purported proof of the whole quantified theorem.

| statement | instances tried | computed values on the two sides or competing models | result | change |
| --- | --- | --- | --- | --- |
| 1.1 cells | Zero-dimensional apartment, hence momentum ℝ; cuts at −1, 2 and 0 | Slab `(1,2)` has distance 1 from 0; `{q>0}` has infimum distance 0. The forbidden zero cut admits the latter. | Distinguishes the cell convention. | None. |
| 1.2 Λ | E=0; momentum ℝ and slab `(1,2)` | Λ on E=0 is 0 after restriction; on the slab, `∫₁²q⁻²dq=1/2`, `∫₁²q⁻¹dq=log2`. Omitting `√(2π)` gives mass `0.1994711402`, not `0.5`. | Scaling and normalization agree. | None. |
| 1.3 projection laws | Point model; admissible and zero cuts | For a nonzero cut constant, its two values at 1 are `(1,0)` or `(0,1)`, summing to 1. At constant 0 they are `(0,0)`, summing to 0. | The cut restriction is necessary. | None. |
| 1.4 ghost convention | p=2,3; j=0,1; depth k=0 | ξ has ghost values `(0,−2)` at p=2 and `(0,−24)` at p=3. Choosing ghost₀(ϖ)=1 instead gives 1 and 2 at index 0. `m<0` has no natural solutions, so Deep₀ is vacuous as stated. | Definitions and Checks agree. | None. |
| 1.5 tags and carrying | Order 0; identity carrying; point model | `branch⁰` is the whole ring; every projection on a positive cell in the point model is 0, hence belongs to every ideal power. Identity carrying preserves 0 and every divisibility relation. | Boundary values agree; no positive order is inferred merely from order 0. | None. |
| 1.6 recoverability | Two-letter set; identity read at depth 1 | At requested depth 0 the read separates 0 and 1; an empty test has identical read values on both but identity outputs 0 and 1. | Depth inequality has the right direction. | None. |
| 1.7 dominance and rebate | Singleton zero-cost contexts; empty request | Both entropies and the rebate are 0. Singleton maps with respective ranges `{0}` and `{1}` still fail Dom because `{0}⊄{1}`. | Entropy inequalities alone do not define Dom. | None. |
| 1.8 flow laws | Zero costs and heights | Product cost `0=0+0`, reveal increment `0=(s′−s)·0`, rebate `Σ weight·(d·0−0)=0`; a negative cost would violate comparison with the empty test's 0. | Nonnegativity route agrees. | None. |
| 1.9 power tags | m=0 and point world | Order-zero tag is membership in the whole ring; positive-cell projections are 0. Thus the point world's Vanish holds, which Probing would force to have entropy 0. | No nontrivial desk is asserted from this example. | None. |
| 1.10 Hartley cube | i in ℚ(i) | Coordinates `1,−1`; absolute values `1,1`; cube threshold `e^w/2≥1`. | Opening equality is false. | R01. |
| 1.11 edge | refBand and twice refBand | `μ=1/3`; edge `≈0.3182570841`; twice the band has edge `≈0.1591285421`, equal to half the original. | Positive rescaling agrees. | None. |
| 2.1 world rules | Zero positive-cell projections; k=0 | Norm on either side is 0, bounded by every positive exponential; the depth quantifier `n<0` is empty. | Confirms boundary interpretation of the interface. | None. |
| 2.2 soundness fee | U=(1,2), a=1,b=0 | For k=m the fee is 0; for k−m=1 it is `mass(U)=1/2`. At k=0, reduction modulo p⁰ has one value. | Natural subtraction and digit boundary agree. | None. |
| 2.3 grading | Singleton alphabet; constant and injective maps | Singleton entropy target `log1=0`. Constant-map kernel has `e_k=e_x−0`; injective-map kernel has `e_k=e_x−e_x=0`. | Correct entropy subtraction and endpoints. | None. |
| 2.4 angular | N empty, `{e₁}`, `{−e₁}` | Weights `1,0,1`; flank fees `1,0`; missing normalization gives empty-chamber-weight factor `1/√(2π)≈0.3989422804`. | Both signs and normalization agree. | None. |
| 2.5 sensors | a=2; one uniform p=2 digit and band (1,2) | `E₂(1)=1`, `E₂(x)=1/2`; entropy cap `log2−log2=0`. | Rate and logarithmic loss agree. | None. |
| 2.6 harvest | Empty family; empty coordinate set under Laws | `μ=ℓ=breadth=0`, so first lower bound is `0≤ht`; empty-coordinate map has entropy 0 and second right side is `#∅·(...) =0`. | Empty cases agree. | None. |
| 2.7 rebates | refBand with itself; disjoint bands | Overlap is `1−2/3=1/3`; for `(1,1.5)` and `(2,3)` it is `max(0,1/2−2/3)=0`. | Correct reciprocal ordering. | None. |
| 2.8 coupons | g=0,1; zero forecast | Spans `2⌈1/4⌉=2`, `2⌈e²/4⌉=4`; with c=c′=0 both forecast left sides are 0. | Parity and forecast boundary agree. | None. |
| 2.9 seed gate | m=L=a=1; b=(1,1.5), c=(.95,1.55), ε=.05 | Both Fit conditions hold: `1.55≤1.7·.95=1.615`; margins `.95+.05=1`, `1.5+.05=1.55`. `rate(c)=240/589≈.4074702886`, free depth `≈9.5425297114`; loss `.05·#N`. | Inner/outer bands and rate are distinct in the required places. | None. |
| 2.10 engine carriers | Degree 1 versus degree 2 | Two-element owner fibres force `n=2#J`; 1 cannot equal `2#J`, while 2 permits `#J=1`. | Consistent with the totally-complex engine domain. | None. |
| 2.11 coarse input and caps | m=0 in Caps; t=10 and dyadic m=64 in Coarse | Cap's tag loss is `0·ℓ=0`. Coarse bounds are `e⁴≈54.598≤64≤2e⁵≈296.826`; m=0 cannot satisfy them. | Different order domains and quantifier scopes agree. | None. |
| 2.12 packet factors | m=1,8,3 | Factors `1,1,4`; each has positive m. The theorem excludes m=0. | Check agrees. | None. |
| 3.1 point degree | K=ℚ, J=(1/2)ℤ, x=2 | Original degree `−log2+y`; moved degree `−log4+(y+log2)=−log2+y`. Stabilizer at the point has the two units ±1. | Norm and translation signs agree. | None. |
| 3.2 ξ definition | s=0,1,1/2 | ξ(0)=ξ(1)=pole; ξ(1/2)=pole−ray(1/2)/2. | Cleared poles are nonzero and the central sign is negative. | None. |
| 3.3 Mellin normalization | ℚ, real s=2 | `2⁻¹π⁻¹Γ(1)ζ(2)=π/12≈.2617993878`; without 2⁻¹ it is `π/6≈.5235987756`. | Normalization separates the alternatives. | None. |
| 3.4 completion | ℚ, ℚ(i), ℚ(√−3), ℚ(√2) | Poles respectively `1/2,1/8,1/12,log(1+√2)/2≈.4406867935`; ℚ's unscaled entire completion has endpoint value 1. | `2⁻ⁿ` and complex-place factor agree. | None. |
| 3.5 spectrum bridge | Cleared poles 0 and 1 | Completed meromorphic order `−1`; entire-completion order `0`; positive-order zero predicates are false in both cases. Away from the poles the scalar `2⁻ⁿ/pole` has order 0. | Correct use of orders rather than totalized values. | None. |
| 3.6 gamma/zero denominators | ℚ(i), s=2; ρ=.5+14.1347i | Both gamma prefactors are `1/(2π²)≈.0506605918`; `absρ·abs(1−ρ)=.25+14.1347²≈200.0397441`. | Formula and denominator agree; locator needs C01. | C01. |
| 3.7 explicit formula | x=1; ℚ at x=.5; arch₁ at .37 | At 1, both sides are 0 termwise. At .5 the elementary side is `−.3465735903+.4304863877−.1308120359=−.0468992385`; wrong log constant gives `.1263875566`. Both arch₁ forms at .37 give `−.6589556807`. | Normalizations agree. | None. |
| 3.7 reciprocal-zero normalization | ℚ, x→0 | `S=2+γ−log4π≈.04619141793`, `−S/2≈−.02309570897`; doubling the real reciprocal-zero sum gives S. | Factor two agrees with the cited supplier. | None. |
| 3.8 prime bound | x=0, hence y=1 | `abs(θ(1)−1)=1`; right side is C, so C≥1. Replacing `(1+x)²` by x² would give 0. | Uniform lower endpoint is retained. | None. |
| 4.1 four-corner sign | x=y; common time shift u | Diagonal numerator `x−(x+x)/2=0`; common shift contributes factors `e^u` and `e^(−u)`, product 1. | Sign cancellation and invariance agree. | None. |
| 4.2 glass formula | ℚ, (x,y)=(1,1),(2,1) | First value 0; second is `2L(.5)≈−.09379847707` on substituting the explicit formula. | Homogeneity and orientation agree. | None. |
| 4.3 short bands | ℚ(i), refBand; ℚ, refBand; ℚ(i),(1,3) | First: kernel and `4target` both `.3953747082`. Second: `.06823414068≠.10179332993`. Third: `.2108682603≠.4419173205`, difference `−log2/3≈−.2310490602`. | Both hypotheses have separating negative controls. | None. |
| 4.4 zero criterion | Real exponential; imaginary exponential | `g(t)=e^(t/4)≥0` but transform `1/(s−1/4)` has pole .25, residue 1. For `e^(it)` the modulus is 1 and transform pole is i. | One-sided argument requires exclusion of real spectral points. | None. |
| 5.1 shelf and amplitude | D=10, refBand; band (1,3); τ=10,m=1,f(τ)=1 | Shelf inequalities `.1≤1`, `1.5≤10`, `.5≥.1`, `1.5≤2`; (1,3) fails `3≤2`. Singleton mass 2 and lower bound `2/e≈.7357588823≤1`. | Shelf and singleton route agree. | None. |
| 5.2 fading/colour law | Empty times; group of order 2, c=−1/2 | Pair sum and time energy are 0. Colour probabilities at identity/other are `.25,.75`, nonnegative and summing to 1 despite c<0. | No assumption c≥0 is needed; baseline inequality remains substantive. | None. |
| 5.3 shadow quantifiers | Empty times, m=1; ℚ(i),refBand | `down≈.1976873541`, pair sum=energy=0, so empty test gives only `H≥−.1976873541` as η→0. H=−.1 passes that test, not the full shadow condition. | Universal nonempty tests are essential; m=0 is excluded. | None. |
| 5.4 line argument | Hues 0,1,−1/n | Blends are respectively `G_ℚ`, `G_K`, and `−G_K/n+(1+1/n)G_ℚ`; the last lower bound gives `G_K≤nBτ+(n+1)E`. | Both bounds have the stated signs and degree factor. | None. |
| 5.5 compactness input | dev and the shelf bounds | `dev=1+abs(e−nw)≥1`; V=0 admits no batch. Shelf endpoints stay ≥1/D and widths ≥1/D, excluding zero denominators in a limit. | Uniform boundedness is not vacuous when the frequent-existence hypothesis holds. | None. |
| 5.6 power comparison | t empty, m=1, c₀=1, ℚ(i),refBand | pairs=0; full power `.3953747082`; `2down=.3953747082`. | Pair-energy identification fails. | R02. |
| 5.6 wash | a=1, u=2π; corrected spacing a_N | Fixed-lattice phases all 1: normalized sum 1. Corrected construction gives eventual bound `4/(2πH_N)→0`; at u=0 both normalized constructions give 1. | Fixed-lattice decay assertion fails. | R03. |
| 5.7 calibration | n=2, ε=.1 | Failed calibration supplies height `H=−nε=−.2`, while §5.6 requires H≥0; on short bands `down/n=m²target`. | Contradiction has the right strict sign and factor. | None. |
| 5.8 destruction | Caps at m=0; coarse branch with x=0 in P(1/2) | Caps subtracts 0; the prime-count branch requires C≥1, as its separately supplied uniform bound does. The branch is `Coarse⇒Calibrated∧P(1/2)`, not an existence assertion for Coarse. | Conditional conclusion matches the interface. | None. |
| Worked rational product | s=0 | Raw totalized product 0; entire continuation 1/2. | Unrestricted equality fails. | R04. |
| Scope ownership | Named Parts II and III | Two asserted owners; zero matching roadmaps at the available main/open/board locations. | Prospective ownership needs qualification. | R05. |

Supplier resolution used main commit `a47988c64e2e`, Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. RankAndOrderOfVanishing is the permitted new roadmap at PR #7620, head `8f1df4a`. Existing roadmaps were used from main for prerequisites, even where PR #3027 revises them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.11 | RankAndOrderOfVanishing §4.1 | Yes, PR #7620, README line 585 | Yes | Uniform P(σ), including the y=1 endpoint. |
| 3.4 | LFunctions §1.2 | Yes, main README line 295 | Yes | Theta inversion with one parameter per infinite place. |
| 3.4 | LFunctions §3.5 | Yes, main README line 675 | Yes | Completion, residue and functional equation for every number field. |
| 3.4 | ZerosOfLFunctions §0.2 | Yes, main README line 145 | Yes | Entire completion and nonvanishing at cleared poles. |
| 3.5 | ZerosOfLFunctions §0.2 | Yes, main README line 145 | Yes | Orders away from poles and the pole exclusions. |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | Yes, main README line 594 | Yes | Record RH is a positive-meromorphic-order condition. |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | Yes, main README line 806 | Yes | Records bullet compares the Dedekind record and field predicate. |
| 3.6 | ZerosOfLFunctions §5.6a | Yes, main README line 1178 | Yes | Closed strip and ordinate summability, with multiplicity. |
| 3.6 | ZerosOfLFunctions §6.5 | Yes, main README line 1627 | Yes | Both strip edges are excluded. |
| 3.7 | ZerosOfLFunctions §1.4 | Yes, main README line 338 | Yes | Gamma logarithmic derivatives. |
| 3.8 | RankAndOrderOfVanishing §4.1 | Yes, PR #7620, README line 585 | Yes | Clause (b) gives RH⇒P(1/2); no use of unconditional clause (c). |
| 3.4 Check | ZerosOfLFunctions §0.2 | Yes, main README line 145 | Yes | Rational entire completion is normalized to 1 at the endpoints. |
| 3.7 Check | ZerosOfLFunctions §5.6 | Yes, main README line 1129 | Yes | The real reciprocal-zero sum has the stated half-factor. |
| Scope | RiemannHypothesisStatementsAndConsequences §8.4a | Yes, main README line 177 | Yes | General first Riesz formula remains owned there. |
| Scope | ClassicalArithmeticCompletion §5.0 | Yes, main README line 10264 | Yes | Class-character formula for admissible weights. At x=1/2,z=1/2 its stated transform is `.2426406871`, equal to `−x⁻¹ᐟ²` times the individual indicator term `−.1715728753`. |
| Scope | PositivityOfDirichletSeriesWithKernels §6.3 | Yes, main README line 149 | Yes | Laplace Landau input is imported, not owned again. |
| Scope | PositivityOfDirichletSeriesWithKernels §6.4 | Yes, main README line 175 | Yes | Meromorphic, one-sided alternative used in §4.4. |
| Scope | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | Yes on main and PR #3027 | Yes | Scope comparison only. |
| Scope | GeneralizedRiemannHypothesisFromWindowBounds §5.5 | Yes on main, absent at PR #3027 head | Yes on main; moved at the head | C02 resolves the non-supplier citation to the consequence roadmap's §0.2. |

For the main README paths in this table, LFunctions, ZerosOfLFunctions and ClassicalArithmeticCompletion are directly under `TauCetiRoadmap/`; RiemannHypothesisStatementsAndConsequences, PositivityOfDirichletSeriesWithKernels and GeneralizedRiemannHypothesisFromWindowBounds are under `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`. The RankAndOrderOfVanishing path is `TauCetiRoadmap/RankAndOrderOfVanishing/README.md` at its named head. Repeated scope and supplier-list citations were checked against the same passages.

The library audit opened the following declarations at the pins. These also identify the existing owners of the general objects, rather than treating a new proposed name as evidence that an object is new.

| pinned file and line | declaration or definition inspected | use and limit |
| --- | --- | --- |
| `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`, 64 | `ProbabilityTheory.stdGaussian` | Product standard Gaussian mapped by an orthonormal basis; the probability instance at line 70 requires BorelSpace. Use the Borel measure on the roadmap's Euclidean spaces. |
| `Mathlib/Probability/Moments/ComplexMGF.lean`, 72 | `ProbabilityTheory.complexMGF` | Integral of `exp(zX)`; existence and analyticity of the needed moments are new obligations, not part of the definition. |
| `Mathlib/Analysis/InnerProductSpace/Defs.lean`, 113; `Mathlib/LinearAlgebra/FiniteDimensional/Defs.lean`, 74 | `InnerProductSpace`; `FiniteDimensional` | Native Euclidean carriers; finite dimensionality is Module.Finite, not an extra choice of coordinates. |
| `Mathlib/NumberTheory/Padics/Complex.lean`, 141; `Mathlib/Topology/MetricSpace/Ultra/Basic.lean`, 50 | `PadicComplex`; `IsUltrametricDist` | Completed algebraic closure carrier and ultrametric predicate, not a source for the new signal-model projections. |
| `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`, 62; `Mathlib/LinearAlgebra/TensorProduct/Defs.lean`, 72 | `IsAlgClosed`; `TensorProduct` | Algebraic carriers used for roots and scalar extension. |
| `Mathlib/NumberTheory/NumberField/Basic.lean`, 106; `Mathlib/RingTheory/FractionalIdeal/Norm.lean`, 62 | `NumberField.RingOfIntegers`; `FractionalIdeal.absNorm` | Integral closure and ideal norm; no competing pressure setup. |
| `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean`, 371; `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`, 40 | `InfinitePlace.prod_eq_abs_norm`; `NumberField.discr` | Multiplicities in the product formula and discriminant convention. |
| `Mathlib/Analysis/SpecialFunctions/Gamma/Deligne.lean`, 46 and 54; `Gamma/Digamma.lean`, 59 and 62 | `Complex.Gammaℝ`, `Complex.Gammaℂ`, `Complex.digamma_one`, `Complex.digamma_one_half` | Real/complex factors and constants used in §3.7. |
| `Mathlib/Analysis/Analytic/Order.lean`, 63; `Mathlib/Analysis/Meromorphic/Basic.lean`, 494 | `analyticOrderNatAt`; `MeromorphicOn` | Natural truncation of analytic order; pointwise meromorphicity. Neither definition itself supplies nonzero entire functions or summable zeros. |
| `TauCeti/NumberTheory/NumberField/CanonicalEmbedding/TraceDual.lean`, 255 | `mixedDual_idealLattice` | The Euclidean dual is the image of the trace-dual lattice; the design preserves this distinction. |
| `TauCeti/NumberTheory/LFunctions/DedekindZeta/Completed.lean`, 236, 288 and 435 | `completedDedekindZeta_eq_mul_dedekindZeta`, `tendsto_sub_one_mul_completedDedekindZeta`, `completedDedekindZeta_one_sub` | Product on Re s>1, residue and reflection for all number fields. |
| `TauCeti/NumberTheory/LFunctions/Data/DedekindZeta.lean`, 38; `TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.lean`, 163 | `dedekindZetaData`; `entireCompletion` | Native record; completion uses meromorphic normalization, not pointwise multiplication at a pole. |
| `TauCeti/NumberTheory/LFunctions/Zeros/Completion/GeneralizedRiemannHypothesis.lean`, 43 | `AnalyticLFunctionData.GeneralizedRiemannHypothesis` | Positive meromorphic order implies real part 1/2. |
| `TauCeti/NumberTheory/LFunctions/Zeros/RiemannHypotheses/HalfPlane.lean`, 32 and 54 | `NumberField.ExtendedRiemannHypothesis`; `extendedRiemannHypothesis_rat_iff` | Zero-free half-plane formulation and the rational bridge. |
| `TauCeti/NumberTheory/LSeries/RiemannZeta/Basic.lean`, 286 | `TauCeti.riemannZeta_lt_zero` | Negativity on the real interval (0,1), sufficient for §3.6(e). |
| `TauCeti/NumberTheory/LFunctions/DedekindZeta/Riesz/ExplicitFormula.lean`, 164 and 244 | `dedekindZetaRieszZeroSide`; `rieszRemainder_one_eq_dedekindZetaRieszZeroSide` | Zero sum, gamma terms and finite part for every number field and y≥1; the needed generality exists at the pin. |
| `TauCeti/NumberTheory/LFunctions/DedekindZeta/EulerKronecker.lean`, 163 and 212 | `NumberField.eulerKroneckerConstant`; `logDerivFinitePart_dedekindZetaC_one` | Finite part at 1, which cancels in the indicator identity. |
| `TauCeti/Analysis/LaplaceTransform/Meromorphic.lean`, 191 | `hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp` | Eventual almost-everywhere upper bound; alternative real rightmost pole has negative real leading coefficient. Applying it to both signs gives §4.4's contradiction. |
| `Mathlib/RingTheory/Frobenius.lean`, 168 and 225; `TauCeti/NumberTheory/NumberField/Frobenius/DecompositionGroup.lean`, 265 | `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, `IsArithFrobAt.exists_of_isInvariant`, `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` | Unramifiedness and Galois hypotheses cover the use in §5.2; the order is the inertia degree. |
| `Mathlib/NumberTheory/Chebyshev.lean`, 76; `Mathlib/NumberTheory/LSeries/WeakPNT.lean`, 98 | `Chebyshev.theta`; `Chebyshev.tendsto_theta_div_atTop` | Rational theta and qualitative PNT are existing library objects. |

Object searches in the pinned libraries and available roadmaps found no competing owner for scenes with these cuts, Λ with this scaling, signal models, two-sided ghost rings with these projections, seed gates, the four-corner kernel or shadows. Generic Gaussian measures, completed zeta records, Riesz formulas, Landau theory and Frobenius theory are imported. The closest open elliptic roadmap owns elliptic tent sums and their L-function consequences, not the Dedekind indicator-weight and pressure interfaces here. The existing RH roadmaps own the general predicates and their unconditional targets; this roadmap's distinct results are bridges from its measure construction and conditional kernel/shadow criteria.

Overlap check: read ZerosOfEllipticLFunctions (#7622), RankAndOrderOfVanishing (#7620), RiemannHypothesisStatementsAndConsequences, GeneralizedRiemannHypothesisFromWindowBounds and ZerosOfLFunctions (main and #3027), and LFunctions (main). Owners: elliptic tent sums—ZerosOfEllipticLFunctions; uniform P(σ)—RankAndOrderOfVanishing; RH predicates and general Riesz formulas—RiemannHypothesisStatementsAndConsequences; zero theory and entire completion—ZerosOfLFunctions; completed Dedekind zeta and theta inversion—LFunctions; unconditional Dirichlet RH—GeneralizedRiemannHypothesisFromWindowBounds, with its abelian consequence moved as C02 records. The new pressure, measure-comparison, four-corner and shadow objects belong here. The results/headings closest-roadmap list supplied no additional candidates.

The dependency check returned:

```text
candidate: PressureLawsAndTaggedPackets is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
note: supplier RankAndOrderOfVanishing of PressureLawsAndTaggedPackets is not in the merge order; it must be inserted before PressureLawsAndTaggedPackets
depcheck: 56 roadmaps, 193 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE result. The insertion note is scheduling information, not a defect. Every numbered section has a Needs line; the local dependency graph separates the setting/interfaces from the analytic inputs and combines them in Layer 5. No forbidden supplier or supplier addition is used.

The headline inventory from the opening summary and the plan is: the measure completion and its identification with the native entire completion (§3.4); the indicator explicit formula and its short-band consequence (§§3.7, 4.3); the kernel zero criterion and the shadow implications (§§4.4, 5.4, 5.6); and destruction (§5.8). Gaussian coupons, engines and packets in Layer 2 are defined interfaces, not asserted instances. There is no `Suggested.lean` in this design, so package-stage one-tactic padding probes, declaration binder checks and absent-headline comparisons do not apply to a file in this review. The native analytic carriers needed for the completion, zeros and explicit formula exist at the pins; package signatures must preserve the measure/kernel definitions and the precise generality. The substantial setup and shadow carriers are construction targets here, not pinned APIs to be represented by free predicates.

Downstream use: measure completion and indicator formula, 7 clauses: arbitrary number field → §3.1 and native NumberField; theta measure → §§3.1–3.2; finite moments → §3.3; entire ξ and normalization → §3.4 plus LFunctions §§1.2, 3.5 and ZerosOfLFunctions §0.2; zero multiplicities/symmetries → §§3.5–3.6; cutoff 0<x≤1 and prime-ideal ramps → §3.7; mixed-signature gamma constants → §3.7 and the pinned Riesz formula. No clause requires Galois.

Downstream use: a shadow forces critical-line zeros and nonnegative height, 7 clauses: K a number field → §3.1; shelf and positive m → §§5.1, 5.3; all amplitudes/hues with uniform C,L → §5.3; singleton extraction → §5.4; rational absence of real zeros → §3.6(e); two-sided kernel criterion → §4.4; H≥0 for Galois K → §5.6 with Power and Wash. The last proof route needs R02 and R03; the theorem's Galois hypothesis is retained.

Downstream use: destruction, 8 clauses: arbitrary setup over F → §1.9; WAPI → §2.1; Laws → §§2.2–2.5; Harvest and Rebates → §§2.6–2.7; caps for every Galois K, embedding and m → §2.11 and §5.8's Caps route; coarse input for a Galois totally-complex K → §2.11; calibration → §§5.2–5.7 using §4.3; uniform rational prime count → §§5.4, 3.5, 3.8 and RankAndOrderOfVanishing §4.1(b). The statement does not assert the missing future instances; R05 corrects where the scope assigns their ownership.

Source independence: 21 passages compared with 2 source works, including the §5.6 route comparison; no copied prose passage or reused table/figure was found. Largest share OAI26lib: 44 of 57 source-key locator mentions inside the numbered layers. Its cited module organization and OAI26RHE's contents were compared: the five layers aggregate construction, interfaces, analytic inputs and consequences rather than reproducing a run of source chapters. Dependencies force setting before interfaces, zero analysis before kernels, and both inputs before shadows; the manuscript's constructions and calibration are not followed in their expository order.

Research link: The README and OpenAI (2026), OAI26RHE §§3.6.11–3.8 and OAI26lib `Analytic/DES/Response.lean`, connect the pressure interfaces and indicator-weight explicit formula to conditional calibration and critical-line theorems for Dedekind zeta functions, and ultimately to the preprint's elliptic and symmetric-power programme.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection's unrefereed publication, origin and fit here. OAI26lib carries the central interfaces and analytic/shadow targets; generalizations use the resolved library suppliers. The subject is number-theoretic analysis, and its lowest analytic carriers exist at the Mathlib and Tau Ceti pins.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No Lean command, binder expansion or one-tactic probe was run; there is no design-stage `Suggested.lean`. Consequently there is no measured warning list to report.
- OAI26lib was read as source text at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, not rebuilt or independently proof-checked. The source agreement above is a declaration/hypothesis check, not certification of that external build.
- The brief supplies no pull-request author's identity for this design, so identity matching against the source author “OpenAI” could not be performed. The source and scope decision are explicit; no personal-authorship inference was made.
- No requested source text was inaccessible. No missing-reference request is needed. No future Part II or III contract could be reviewed because neither exists at the available locations; this is R05, not a conditional acceptance.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c36ddb6767f57f6252689f8ebeea70f8848a222c", "job": "REV-DESIGN-PressureLawsAndTaggedPackets", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
