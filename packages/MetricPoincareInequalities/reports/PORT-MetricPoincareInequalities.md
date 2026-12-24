# PORT-MetricPoincareInequalities

- Branch: `roadmap/metric-poincare-inequalities`, from main at `61c175f`.
- Head commit: `5a4b1f1` ("MetricPoincareInequalities: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/MetricPoincareInequalities/README.md`, `Suggested.lean`, `metadata.toml`.
  Nothing outside the folder changed. `additions.json` is `{"additions": []}`, and no supplier
  folder was touched.

## Build

`lake build TauCetiRoadmap.MetricPoincareInequalities.Suggested`:

    Build completed successfully (8352 jobs).

There are 9 warnings, all `declaration uses `sorry``, at lines 99, 111, 120, 164, 188, 199, 213,
228 and 257 (the nine theorems). There are no errors and no other warnings.

## Gate

    gate MetricPoincareInequalities: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 112 roadmaps, 506 edges, 0 problem(s)

It shows no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against 61c175fedf8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README: "Cross-roadmap citations found nowhere: None. Lean names
found nowhere: None."

## Draft pull request body

This roadmap was written for three end goals that its consumers state from named inputs. The
first is that every zero of the completed L-function of an elliptic curve over ℚ lies on the line
Re s = 1 (ZerosOfEllipticLFunctions). The second is that the rank of such a curve equals the order
of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing). The third is that
Tate–Shafarevich groups of abelian varieties over number fields are finite
(TateShafarevichFiniteness). It reaches them through SamplingFromExpandingNets and its Part II,
which treat gossip, consensus and expanding nets on flags.

What it builds is general metric geometry: Poincaré inequalities for maps from the states of a
finite Markov chain into a metric space, the nonlinear spectral gaps of Mendel and Naor. It defines
the Poincaré constant γ_p(Q, π; X) and the two-map constant γ⁺ of a stochastic matrix with respect
to a pseudometric target, or a kernel on a set. For real and Hilbert targets the constant is the
reciprocal spectral gap; on a symmetric stochastic matrix, γ⁺ is 1/(1 − λ). The roadmap also
gives the calculus of the constants under maps of targets, completion, ℓ^p products, domination,
laziness and edge completion.

For CN spaces (pseudometric spaces with a midpoint map satisfying the Bruhat–Tits inequality, with
no completeness or geodesics assumed) it proves the following. Under a Poincaré inequality with
constant K, random rounds of midpoint averaging along permutations contract the pairwise energy
and the Fréchet variance by 1 − 1/(2K) per round. Jensen's inequality holds along the lazy walk,
with a bound for the cost of consensus. The lazy walk has γ_2 ≤ 16 when run n ≥ 3K steps, or when
stopped at a uniform time below k ≥ 8K.

It extends comparison through flows to metric targets, treats products of chains, and states the
nonlinear spectral calculus of Mendel and Naor for barycentric targets. It shows that γ⁺ is
sub-multiplicative under tensor, zig-zag, replacement and derandomized products, and iterates
Cesàro averaging, edge completion and the zig-zag product for a class of targets.

The scalar theory it extends is cited, not restated: Dirichlet forms and spectral gaps
(MarkovChainMixing), comparison by flows (ComparisonOfMarkovChains), rotation maps and the zig-zag
and replacement products (ExpanderConstructions), and the CN inequality, barycentres and L²
products of CAT(0) spaces (CATZeroSpaces). Before this roadmap, the tree stated no Poincaré
inequality for maps into a metric space.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main: MarkovChainMixing, ComparisonOfMarkovChains,
ExpanderConstructions and CATZeroSpaces. OptimalTransport and ExpanderGraphs are named for
comparison and are also on main. Three other roadmaps are named but are not suppliers:

- HarmonicMapsDictionary (an open pull request) is named in "Scope and ownership" only, as another
  setting that is not compared. Its Layer 1 and §2.3 exist at that head.
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull requests) are named only as end
  goals in the Summary.
- TateShafarevichFiniteness, the third end goal, is on main.

The consumers in "Downstream consumers" are board packages: SamplingFromExpandingNets, its Part II,
ExtractionOfGaussianFlags and its Part III. They come later in the merge order, and their filed
texts cite this roadmap.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form: nine headline statements,
and nineteen definitions with real bodies that the statements need. It has no sorry'd data, no
padding and no `set_option`, and it imports individual modules, all of which exist at the pins.
The module docstring says that every headline is statable at the pins, and that is so: the four
headlines of the Summary are stated, and so are 1.2(d′), 3.10(b) and 4.12(a). One signature
changed (the review's C02, below).

## Changes made in the port

- **Review C02 (small correction), applied.** `poincareConst_innerProductSpace_eq_real` carried
  three hypotheses that neither its truth nor its route uses: Q row-stochastic, π positive, and π
  summing to 1. I dropped them, together with the `[DecidableEq V]` that only `rowStochastic`
  needed. The docstring now says that the identity holds for every real square matrix and every
  real vector.
  - README 1.2(b) keeps the filed statement as its first sentence. A second sentence says that
    the route uses neither stochasticity nor positivity, so the identity holds for every real Q
    and π, and that the Lean theorem states it in that generality. README and Lean now have the
    same generality.
  - I checked the statement myself. The isometry t ↦ t·e and the coordinate decomposition in an
    orthonormal basis of the span of f(V) are linear identities in the coefficients π(x)π(y) and
    π(x)Q(x, y), whatever their signs. Taking Q = 0 with π arbitrary, both sides are the same
    infimum.
- **Review N03 (format note), applied.** The balanced replacement product is now cited as MN14
  §8.3, pp. 66–67 (it was p. 67), in 4.11(c), and the MN14 entry of the References now lists it.
- **Review C01** had already been applied by the package's repair round (the Conventions identify
  L_μ with the transition matrix of Tau Ceti's `ProbabilityTheory.Kernel.lazyKernel`). I left it
  unchanged.
- **Review N01 and N02** concern `sources.toml` only, which is not part of the roadmap folder. I
  made no change for them.
- **Format.** In "Scope and ownership", the sentence on Tau Ceti's
  `MeasureTheory.Measure.poincareConstant` hung as a continuation line of the HarmonicMapsDictionary
  bullet. It is now a bullet of its own, and its wording is unchanged.
- **Shape.** The package README was already in the required order (Summary, Conventions,
  Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References), and
  its Summary is a supplier opening: end goals and chain in its first two sentences. I made no
  reordering.
- `metadata.toml`: `topic = "math.MG"`, `core = true` (metric geometry is a core area; CATZeroSpaces
  on main has the same two lines).

## `#check` pass

I appended `#check @…` for all 28 declarations to the file, built it once, compared each
elaborated type with its README statement, and then removed the lines and rebuilt.

- The file has no `variable` block, so no declaration can lose a binder.
- The changed theorem elaborates as
  `∀ {V} [Fintype V] (Q : Matrix V V ℝ) (π : V → ℝ) (H) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [Nontrivial H], poincareConst Q π H 2 = poincareConst Q π ℝ 2`,
  which is README 1.2(b) as revised.
- The other 27 types are unchanged from the worker's `signatures.md` and agree with the README.
  Examples:
  - `[Nontrivial V]` on 1.2(a);
  - `[Nonempty P] [Nonempty Q]` on 4.11(b), matching d_1, d_2 ≥ 1;
  - `3 * K ≤ ↑n` and `8 * K ≤ ↑k` on 3.9(c)(i)–(ii);
  - `[MetricSpace X] [CompleteSpace X] [TauCeti.IsCATZeroSpace X]` under the existential c₀ of
    3.10(b).

## Supplier replacements and duplication removals

None was needed. The sweep was by object, after the edits:

- **Main and all 482 open heads** (`roadmaps grep`). Searched for: "nonlinear spectral gap",
  "Markov cotype", "barycentric", "derandomized square", "edge completion", "Fréchet variance",
  "Poincaré modulus", "super-expander", "midpoint averaging" or "gossip", and "Mendel".
  - The only hits are barycentric subdivisions in PlanarTopology and SurfaceTopology (another
    object).
  - ArithmeticTensorProductFormulaPartV has one sentence saying that roadmaps on nonlinear
    spectral gaps could use its Layers 4–6. It owns nothing of ours.
- **Open pull requests that add to a supplier.** ArithmeticTensorProductFormulaPartV and Part X add
  CATZeroSpaces §§1.4, 5.3, 6.4 and 6.5 (the averaged quadrilateral inequality, flat strips, wedges
  of rays, finite-support ℓ² products). None is a statement of this roadmap, and they drop no id we
  cite (§§1.1, 1.3, 3.2, 3.4, 6.1).
- **Open roadmaps nearby.** CATZeroSpacesPartII, CATZeroCubeComplexes, ExpanderWalksAndCodes and
  HarmonicMapsDictionary state no Poincaré inequality for metric targets, no CN midpoint map and no
  Fréchet variance of a finite family.
- **Main.** CATZeroSpaces §1.1 states the CN condition existentially inside `isCATZeroSpace_tfae`.
  It has no predicate on a midpoint map, so `IsCNMidpoint` duplicates nothing.
- **Board packages** (352 READMEs and the filed texts). No other package owns these objects;
  SamplingFromExpandingNets cites this roadmap.
- **Pinned Tau Ceti `f98bd9c`.** No Poincaré constant for metric targets, CN midpoint map,
  Cesàro matrix, pair energy or Fréchet variance. `MeasureTheory.Measure.poincareConstant` is the
  Poincaré constant of a measure on a normed space (another object, named in the Scope).
  `TauCeti.secondEigenvalue` has the body of `zeroSumSpectralRadius` specialised to `normAdj R`.
  The general form is needed to state 1.2(d′) for a symmetric stochastic matrix that is no
  `normAdj`, and the README says how the two agree.
- **Pinned Mathlib `9a422c5`.** Loogle has no hits for any of our objects (`library-matches.md`).

Ownership: this roadmap is the owner of the metric Poincaré constants and their calculus, CN spaces
with the Fréchet variance of finite families, midpoint rounds, the constants of lazy walks and
Cesàro averages, and the nonlinear bounds for graph products and their iteration. No roadmap on
main, at an open head or on the board states them. Ownership against open pull requests was
checked with `roadmaps grep` over all 482 heads and in the checkouts listed for the 102.

## Citations and declarations checked at the pins

- **Supplier sections**, all present on main with the subjects the README uses:
  - MarkovChainMixing §§2.1, 2.4;
  - ComparisonOfMarkovChains §§1.1–1.4;
  - ExpanderConstructions §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 4.1;
  - ExpanderGraphs §§1.2, 2.2;
  - CATZeroSpaces §§1.1, 1.3, 3.2, 3.4, 6.1;
  - OptimalTransport §§0.1, 3.1.
- **Open pull request #5447** (a pin bump that adapts MarkovChainMixing, ComparisonOfMarkovChains,
  ExpanderConstructions and others) drops no id this README cites, per the overlap report.
- **Tau Ceti**, all present at `f98bd9c` in the files named under "From Tau Ceti":
  - `ProbabilityTheory.Kernel.dirichletForm`, `spectralGap`, `Invariant.spectralGap_le_two`,
    `IsReversible.isGreatest_spectrum_diff_one`;
  - `transitionMatrix`, `transitionMatrix_mem_rowStochastic`, `lazyKernel`,
    `transitionMatrix_lazyKernel`;
  - `Matrix.rowStochastic.toKernel`, `toMatrix_toKernel`;
  - `TauCeti.adjCount`, `normAdj`, `isSymm_normAdj`, `normAdj_mem_doublyStochastic`,
    `exists_involutive_adjCount_eq`;
  - `secondEigenvalue`, `norm_toLp_normAdj_mulVec_le`, `isGreatest_secondEigenvalue`;
  - `zigZag`, `zigZagBound`, `Equiv.Perm.normAdj_zigZag`;
  - `IsCATZeroSpace`, `IsGeodesicSpace`, the two `IsGeodesicSegment.dist_apply_…midpoint…` lemmas;
  - `frechetPower`, `IsFrechetBarycenter`, `MeasureTheory.Measure.poincareConstant`,
    `wassersteinEDist`.
- **Mathlib**, all present at `9a422c5` in the files named under "From Mathlib":
  - `Equiv.sum_comp` (the additive form of `Equiv.prod_comp`), `Finset.sum_mul_sq_le_sq_mul_sq`;
  - both power-mean inequalities;
  - `Matrix.rowStochastic`, `doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`,
    `Equiv.Perm.permMatrix` (an `abbrev`), `Matrix.kronecker`;
  - the completion lemmas, `PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`, `stdOrthonormalBasis`,
    `OrthonormalBasis.sum_sq_inner_right`, `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`;
  - `ProbabilityTheory.variance`, `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`,
    `Real.exp_one_gt_d9`.
- **Imports.** The seven modules imported by `Suggested.lean` (four Mathlib, three Tau Ceti) exist
  at the pins.

## Adversarial pass (the read as an upstream reviewer)

The package review carries the full table, one row per statement. This table records the values I
recomputed during the port's read, and the changed statement.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2(b), general Q and π (changed) | Q = 0, any π; H = ℝ²; π with a negative entry | Q = 0: both constants are 0 if Σπ(x)π(y)‖f x − f y‖² ≤ 0 for all f, else ∞, for H and ℝ alike. ℝ²: ‖f x − f y‖² = (f₁x − f₁y)² + (f₂x − f₂y)², so Var_H = Var₁ + Var₂ and E_H = E₁ + E₂ for any signs of the coefficients | true | Lean hypotheses dropped; README sentence added |
| 1.1 Check, transpositions | n = 3, f = (0, 0, 1) | P_μ(x, y) = 1/3 off the diagonal and 1/3 on it; Var = 4·(1/9) = 4/9; E = (2/(n − 1))·Var = 4/9; γ_2 = 1 = (n − 1)/2 | true | none |
| 1.1(d), γ⁺ ∈ {0} ∪ [1, ∞] | f ≡ a, g ≡ b, K(a, b) > 0; X empty and V nonempty | constants: both sides K(a, b), so γ ≥ 1. X empty: no maps, γ⁺ = 0, K vanishes vacuously | true | none |
| 1.2 Check, two states | off-diagonal a = 1/4, 1/2, 1 | Var = d²/2, E = a·d²: γ_2 = 2, 1, 1/2; λ = 1/2, 0, 1: γ⁺ = 2, 1, ∞ | true | none |
| 1.2 Check, K₅ | eigenvalues 1, −1/4 (×4) | λ = 1/4, γ⁺ = 4/3; gap 5/4, γ_2 = 4/5 | true | none |
| 1.2(c), adjoint | swap the summation variables | E_p(Q*) = Σ π(y)Q(y, x)d(fx, fy)^p = E_p(Q) by the symmetry of d; stationarity is used only for the row sums of Q* | true | none |
| 1.3 Check, Q = S and Q′ = Π | c = 1/2 off the diagonal | γ: 1/2 ≤ (1/2)·1 holds; γ⁺: ∞ ≤ 1/2 fails | true, as the Check says | none |
| 2.4(d), V* ≤ Var ≤ 4V* | star with k legs, f at the k unit points | G(r) = (1/k)[(1 − r)² + (k − 1)(1 + r)²] = 1 + 2(k − 2)r/k + r²; V* = 1; Var = 4(k − 1)/k (8/3 at k = 3) | true | none |
| 2.5(b), V* part | ℝ, V = {1, …, 4}, f = (0, 0, 0, 4), σ the 4-cycle | Var: 6 → 2 = 6 − 8/2; V*: 3 → 1 = 3 − 8/4 | true | none |
| 2.6(a), K ≥ 1/2 | E(P; g) ≤ 2Var(g) ≤ 2K·E(P; g) | Var > 0 forces 2K ≥ 1 | true | none |
| 2.7 Checks | swap with f = (0, 1); ℤ/3 rotation with f = (0, 0, 1), φ = y² | swap: φ(f₁x) = 1/4 ≤ 1/2 (lazy), non-lazy side 0 at the second state. ℤ/3: f₁(1) = 1/2, φ = 1/4 ≤ 1/2; transposed kernel gives 0 | true | none |
| 2.7(d), route | each realisation | (1/V)Σ_x S_x(f_t x) ≤ b + ℓ·(1/V²)Σ d(f_t x, f_t y) ≤ b + ℓ·Var(f_t)^(1/2); 𝔼√ ≤ √𝔼 ≤ (1 − 1/(2K))^(t/2)·Var(f)^(1/2) | true | none |
| 3.8(b) | reindex x ↦ τx | first term averages to E(P_τ; f), the second to E(P_σ; f) | true | none |
| 3.8(c) | split each squared distance through f(v₁′, v₂) | Var ≤ 2Σπ₂Var₁ + 2Σπ₁Var₂ ≤ 2·max γ·(ΣE₁ + ΣE₂) = 4·max γ·E(Q) | true | none |
| 3.9(a), stationarity Check | rows (0,1,0), (0,0,1), (0,0,1); π = (1/2, 1/10, 2/5); f = (0, 0, 1) | E(Q) = 1/10; E(Q²) = 1/2 + 1/10 = 3/5 > 2²·(1/10) | true (fails without stationarity, which is assumed) | none |
| 3.9(c)(i)–(ii), Lean | n = 1 with K ≤ 1/3; k = 1 with K ≤ 1/8 | K < 1/2 forces Var ≡ 0 (2.6(a)), so γ = 0 ≤ 16, although S₁ = I | true | none |
| 3.9 Check, ℤ/3 | eigenvalues of the symmetrised matrices | P: −1/2, K = 2/3 (Var 4/9, E 2/3). L²: Re(e^(2πi/3)/4) = −1/8, γ = 8/9. S₆: (1/6)(1 + 1/4 − 1/8 − 1/8 − 1/32 + 1/64) = 21/128, γ = 128/107 | true | none |
| 3.9(c)(i), route | n/(2K) ≥ 3/2 | exp(−3/2) = 0.2231 < 1/4, so Var ≤ Var/2 + 8E(Lⁿ) | true | none |
| 4.11(b), Lean | V empty; X empty; K ≡ 0 | `uniform V` = 0 when V is empty and every sum vanishes: 0 ≤ 0; X empty with P nonempty: γ⁺(S) = 0 and no maps on V × P exist unless V is empty: 0 ≤ 0 | true, never 0·∞ deciding | none |
| 4.12(a) | t·d^(2(t−1)) at d = t = 2; (2Cγ²)^(1/ε) with C, γ ≥ 1, ε ≤ 1 | degree 8 ≤ m; the bound is ≥ 2, so t ≥ 2; row sums of `cesaroCount (d²) M t` are t·d^(2(t−1)) | true | none |

## Unresolved

- **Licence.** The package review's question for human reviewers stands: its reviewer did not read
  the LICENSE file of the openai/math repository. The filed licence paragraph says it is Apache
  2.0, and the README copies no code from it.
- **Downstream consumers.** SamplingFromExpandingNets, its Part II, ExtractionOfGaussianFlags and
  its Part III exist only as board packages with filed texts, which cite this roadmap. The README's
  sentences about which sections they compare could be checked against those filed texts only, not
  against READMEs.
- **Source errors** recorded by the package review in MN14: Lemma 8.3 needs d₂ ≥ 2, and Lemma 8.6
  with Corollary 8.7 has too small a constant. The README states the corrected constants (4.11(c)
  and its Checks), and this port changes nothing there.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement: Scope, Neighbours | Summary; Scope and ownership | reworded |
| Statement: what the statuses mean (T1/T2) | Conventions (Statuses); each section's *Status* line | same |
| Statement: owned elsewhere and not restated | Exact supplier contracts | reworded; CATZeroSpaces §3.2 and MarkovChainMixing §2.1 added by the design; Tau Ceti names added |
| Statement: notation and conventions | Conventions | reworded; Lean names added; L_μ identified with the lazy kernel of MarkovChainMixing §2.4 |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded. The two-state hypothesis is scoped to (a) and the last sentence of (c), the items that fail on one state. (d′) is added beside (d). (b) keeps the filed statement and adds that it holds for every real Q and π (the review's C02, applied in this port) |
| §3 | 1.3 | reworded; the last Check is a forward remark scoped to two states |
| §4 | 2.4 | reworded; "a barycentre" stated precisely (a minimiser; a Fréchet barycentre when the open sets are measurable) |
| §5 | 2.5 | same |
| §6 | 2.6 | same |
| §7 | 2.7 | same |
| §8 | 3.8 | reworded; the p-load is written out |
| §9 | 3.9 | same; the filed floating-point Check is carried as exact named instances |
| §10 | 3.10 | reworded; W_p defined for finitely supported probabilities; status T2 as filed; a remark on CN targets through their completion added after the filed relation paragraph |
| §11 | 4.11 | reworded; the balanced replacement product cited at MN14 pp. 66–67 (this port); the filed sampling Check carried as a named instance |
| §12 | 4.12 | reworded; counts of 𝒜_t(G) and of the edge completion written out; status "T1, relative to 3.10" as filed; one sentence in (b) for classes of CN spaces |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded: the three end goals by roadmap name, and the chain through SamplingFromExpandingNets and its Part II |
| Known sources | References | same keys |
| Suggested name | roadmap name | same |
| Licence class | References (OAI26lib) | same |

Citations as filed:

- MarkovChainMixing §2.4;
- ComparisonOfMarkovChains §§1.1–1.2, with §1.3 compared;
- ExpanderConstructions §§1.1, 1.2, 3.1, 3.2, with §§2.1, 2.2, 4.1 named;
- ExpanderGraphs §§1.2, 2.2, named;
- CATZeroSpaces §§1.1, 3.4, 6.1, with §§1.3, 3.2 named;
- HarmonicMapsDictionary Layer 1 and §2.3, named.

All exist under these names, on main or at the open head of HarmonicMapsDictionary. No cited name
had to be followed to another name. There is no `corrected:` row (no repair corrected a filed
statement after a finding) and no `NOT CARRIED` row.

## Beyond the filed text

Added in this port:

- 1.2(b) and `poincareConst_innerProductSpace_eq_real`: the identity for every real Q and π, which
  follows from the filed route.
- The locator "pp. 66–67" for the balanced replacement product.

Carried from the package and its repairs, and so also beyond the filed text:

- the nine statements and nineteen definitions of `Suggested.lean`;
- 1.2(d′), with `zeroSumSpectralRadius`;
- the converse in 1.1(a), and γ⁺ ∈ {0} ∪ [1, ∞] in 1.1(d);
- the finite couplings and W_p of 3.10, with their agreement with OptimalTransport §3.1;
- the paragraph of 3.10 on CN targets through their completion, and its consequence in 4.12(b);
- the identification of L_μ with Tau Ceti's lazy kernel;
- §1.2 on the *Needs:* lines of 3.8 and 3.9, for their Checks;
- the exact Checks: the transpositions identity at n = 3, ℤ/3 (8/9, 128/107), the four-vertex
  instance with ratio 6.0411, the star, the ℓ^∞ plane, and the stationarity counterexample;
- OptimalTransport named in the Scope.

## Doubts about the filed text

- The filed definition of T1 says that the route is complete from "earlier sections". The filed §2
  needs §3(a) (the isometry rule), a later section, as README 1.2 needs 1.3. There is no cycle,
  since 1.3 needs only 1.1. I carried the filed wording of the statuses unchanged and record the
  mismatch here.
- §3(c)(iii) assumes 2 ≤ d for the edge completion, as MN14 Definition 2.8 does, although the route
  works for d ≥ 1. Kept as filed.
- The filed floating-point Checks (5,000 tripod families; 215 random chains; 958 and 151 pairs of
  rotation maps) are carried as exact or named computations, as the package did. No statement is
  affected.
- The filed text cites the collection's Lean files as formal sources of special forms, not as
  statuses of these statements, and I did not open them in this port. The package review read them
  at commit 25d68c0, and the statuses T1/T2 do not rest on them.

## Untrusted text

Nothing I read asked for an action outside this job: the filed text, the reports, other roadmaps,
the open heads and the board packages.


Pull request: #8467 (roadmap/metric-poincare-inequalities at 5a4b1f1)
