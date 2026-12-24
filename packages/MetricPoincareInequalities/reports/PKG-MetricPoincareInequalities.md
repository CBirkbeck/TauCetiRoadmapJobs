# Package report: MetricPoincareInequalities

Deliverables: `packages/MetricPoincareInequalities/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.MG"`, `core = true`: metric geometry, as CATZeroSpaces), `sources.toml`,
`additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty,
so there is no supplier addition and no record. Main moved from 5006ff2 (the local checkout) to
14af52f during the job; the six roadmaps the README cites (MarkovChainMixing,
ComparisonOfMarkovChains, ExpanderConstructions, ExpanderGraphs, CATZeroSpaces, OptimalTransport)
have the same README text at both commits (checked with `roadmaps show`, 0 differing lines).

## Headline theorems

| Headline | Section | Lean |
| --- | --- | --- |
| On at least two states, γ_2(Q, π; ℝ) = 1/spectral gap (1/0 = ∞) | 1.2(a) | stated: `poincareConst_real_eq_inv_spectralGap` (for the transition matrix of a Markov kernel and a probability measure charging every state; every (Q, π) is of this form by `Matrix.rowStochastic.toKernel`) |
| γ_2(Q, π; H) = γ_2(Q, π; ℝ) for every nonzero real inner product space H | 1.2(b) | stated: `poincareConst_innerProductSpace_eq_real` |
| γ⁺_2(A; H) = 1/(1 − λ(A)) for symmetric stochastic A (Mendel–Naor (6)); (d) is its case A = normAdj R | 1.2(d′), (d) | stated: `twoMapPoincareConst_eq_inv_one_sub` (with λ(A) = `zeroSumSpectralRadius` A, whose body is that of `TauCeti.secondEigenvalue` with `normAdj R` replaced by A) |
| Random midpoint rounds in a CN space contract Var and V* by 1 − 1/(2K) in expectation | 2.6(b) | stated: `expect_pairEnergy_run_le` |
| γ_2(Lⁿ; X) ≤ 16 for n ≥ 3K | 3.9(c)(i) | stated: `poincareConst_lazyKernel_pow_le_sixteen` |
| γ_2(S_k; X) ≤ 16 for k ≥ 8K | 3.9(c)(ii) | stated: `poincareConst_cesaro_lazyKernel_le_sixteen` |
| Nonlinear spectral calculus for complete CAT(0) spaces (MNB Corollary 1.9) | 3.10(b) | stated: `exists_twoMapPoincareConst_average_le_of_catZero` |
| γ⁺(R ⓩ S; K) ≤ γ⁺(R; K)·γ⁺(S; K)² | 4.11(b) | stated: `twoMapPoincareConstKernel_zigZag_le` |
| The iteration F_(j+1) = C_m(𝒜_t(F_j)) ⓩ G_0 keeps γ⁺ ≤ 2Cγ² (MN14 Lemma 4.1) | 4.12(a) | stated: `twoMapPoincareConstKernel_iterate_le` |

Every headline is statable at the pins; nothing is listed as not statable. The general barycentric
statements of 3.10(a)–(c) (metric Markov cotype, W_p- and p-barycentric spaces) are not in the Lean
file: they are T2 statements whose headline use is the CAT(0) corollary, which is stated. 3.10(b)
quantifies over `X : Type u` and `V : Type v`; the universal constant c₀ is therefore asserted for
each pair of universe levels, which is as close as Lean comes to "one c₀ for all metric spaces".

Definitions in `Suggested.lean`, each needed by a headline and each with a real body on native
carriers: `uniform`, `distPow`, `pairEnergy`, `kernelEnergy`, `poincareConstKernel`,
`twoMapPoincareConstKernel`, `poincareConst`, `twoMapPoincareConst`, `zeroSumSpectralRadius`,
`IsCNMidpoint`, `frechetVariance`, `permKernel`, `midpointRound`, `run`, `runExpect`,
`lazyKernel`, `cesaro`, `cesaroCount`, `completionCount`. No sorry'd data, no `set_option`, no
example (a proved `example` that `zeroSumSpectralRadius (normAdj R) = secondEigenvalue R` by `rfl`
was tried and dropped: the body of `TauCeti.secondEigenvalue` is not exposed to importing modules,
and the pin has no unfolding lemma for it; the README says the two agree by their definitions).

## Elaboration

`lake env lean packages/MetricPoincareInequalities/Suggested.lean` from the content checkout:
exactly 9 warnings `declaration uses 'sorry'` (one per theorem), no other message. The module
`TauCeti.Combinatorics.Expanders.RotationMap.ZigZag` had no object file and was built first with
`lake build TauCeti.Combinatorics.Expanders.RotationMap.ZigZag` (success).

Imports: obtained from `#min_imports` (which proposed the three Tau Ceti modules alone), then four
Mathlib modules the file visibly uses were added (`Mathlib.Analysis.InnerProductSpace.Basic`,
`Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.LinearAlgebra.Matrix.Permutation`,
`Mathlib.LinearAlgebra.Matrix.Stochastic`); the file elaborates with this header. No import of
another package or roadmap.

**Binders checked mechanically.** A scratch copy of the file with `#check @name` for all 28
declarations was elaborated once; every elaborated type carries the binders of its README
statement (for instance `[Nontrivial V]` in 1.2(a) only, `[Nontrivial H]` in 1.2(b) and (d′),
`[Nonempty P] [Nonempty Q]` and the symmetry and nonnegativity of K in 4.11(b), all twelve
hypotheses of 4.12(a)). Nothing had to change.

## Review notes applied (design review, accepted with 0 findings)

- **C01** (W_p undefined in 3.10(b)): 3.10 now defines finitely supported probabilities, couplings
  and W_p by finite sums (MNB §1.2, p. 4) and says that, when points are measurable, every coupling
  in the sense of measures is such a coupling, so W_p is the distance of OptimalTransport §3.1
  (Tau Ceti `TauCeti.wassersteinEDist`, read at the pin: infimum over `IsCoupling` of the `eLpNorm`
  of `edist`). OptimalTransport is named in Scope and ownership; it is a comparison, not a need.
  The coupling is called θ, since π is the uniform probability in that section.
- **C02** (random experiments): 1.1's transpositions Check now gives the one-line identity and the
  value at n = 3; 3.9's sampling Check is replaced by the named instance of a rotation of ℤ/3
  (K = 2/3, γ_2(L²; ℝ) = 8/9, γ_2(S_6; ℝ) = 128/107, exact); 4.11's sampling Check is replaced by
  the instance of N04, recomputed (values below).
- **C03**: 1.2 now says that the two-state hypothesis serves (a) only, the other items holding for
  every nonempty V; the Lean statements of (b) and (d′) carry no `Nontrivial V`, as the README.
- **N01**: the numbering table is replaced by one convention sentence (continuous numbering,
  items cited as §2.6(b)).
- **N02**: the Summary names the collection at first use.
- **N03**: the `*Needs:*` lines and Dependencies of 3.9 (now §§1.1, 1.3, 2.4–2.7) and 4.12 (now
  §§1.1, 1.3, 3.10, 4.11) list the sections their statements use.
- **N04**: added as the 4.11 Check (the constant 6 fails for the constants).
- **N05**: the README states 4.11(c) for a metric space, as before; the plan's hypothesis list
  for 4.11.c still reads "(pseudo)metric". The plan is an input that this lane may change only in
  its `gaps`, so it is left; with a pseudometric the hypothesis "at least two points" would have to
  read "two points at positive distance".
- **N06**: the KT reference now says that its arXiv record announces publication in Graphs and
  Combinatorics (arXiv abstract page of 1308.4493 read: comment "to appear in Graphs and
  Combinatorics", no journal reference); the manifest's `version_note` says the same.

## What the README could not support

Nothing. No statement of the design was weakened or dropped.

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

Searched by object (`roadmaps grep` over main and the heads of the open roadmap pull requests, and
grep over the board's packages and the pinned Mathlib and Tau Ceti): nonlinear spectral gap,
two-map constant, Poincaré modulus, CN space, Fréchet variance, midpoint averaging/rounds,
derandomized square, balanced replacement, Markov cotype, barycentric metric space, edge
completion, super-expander, metric Poincaré. The only hit for the roadmap's objects is a sentence
of ArithmeticTensorProductFormulaPartV (open pull request and board package) naming roadmaps on
nonlinear spectral gaps as possible readers; "two-map" hits elsewhere are homonyms (unique
continuation, composition of maps). In the pinned libraries: no Poincaré constant for maps into a
metric space, no CN midpoint predicate, no replacement, balanced or derandomized product (Tau Ceti
has `TauCeti.zigZag`, cited), no Cesàro averages of matrices. **Removals: none.** The scalar
objects (Dirichlet form, spectral gap, flows, rotation maps, zig-zag and replacement products, the
CN inequality, barycentres, Wasserstein distances of measures) were already cited from their
owners in the design and stay cited.

Ownership against open work: the 111 open roadmap pull requests of the brief's list were searched
through `roadmaps grep`; the overlap report lists no pull request that changes this roadmap, no
id it cites that an open pull request drops, and no id defined only by an open revision. No
declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap
(namespace `TauCetiRoadmap.MetricPoincareInequalities`).

## Supplier gaps and additions

The plan declares no gap; none was found at this stage. `additions.json` is `{"additions": []}`.

## Adversarial pass

Values computed by hand unless marked "script" (exact rational arithmetic, or Jacobi eigenvalues
to six places where marked "float"). One row per statement written or changed in this lane; the
design's other statements were recomputed by the design and its review and are unchanged.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `uniform` | V = Fin 3; wrong model `card` for `card⁻¹` | 1/3 each, sum 1; wrong model sums to 9 | definition fixes u | none |
| `distPow` | ℝ, p = 2, points 0 and 3 | 3^2 = 9 (rpow at a natural exponent) | holds | none |
| `pairEnergy` | two states, u, f = (0, 1), K = d² | (1/4)·(1 + 1) = 1/2 = Var(f) of the Conventions' witness | agrees with Var | none |
| `kernelEnergy` | swap S, u, f = (0, 1) | (1/2)·1 + (1/2)·1 = 1 = E(S; f) | agrees | none |
| `poincareConst`, `twoMapPoincareConst` | swap; identity; Π on two states; X empty | 1/2 and ⊤; ⊤ (E ≡ 0 < Var); 1 and 1; no map, inf over all γ = 0 | as 1.1 | none |
| `zeroSumSpectralRadius` | two-state A, off-diagonal a; one state | x = (1, −1)/√2 gives 1 − 2a, so λ = abs(1 − 2a); only x = 0, λ = 0 | as 1.2(d′) | none |
| 1.2(a) Lean | swap κ, π uniform; one state | dirichletForm(0,1) = ((1·½·1) + (1·½·1))/2 = 1/2, Var = 1/4, gap 2 ⇒ 1/2 = γ_2; one state: γ_2 = 0 ≠ (ofReal 0)⁻¹ = ⊤ | holds with `Nontrivial V`, fails without | `Nontrivial V` kept |
| 1.2(b) Lean | H = ℝ², f = ((0,0), (1,0)); one state | same energies as the real map (0, 1); both constants 0 | holds on every nonempty V | C03 clause |
| 1.2(d′) Lean | A = J/2 (a = 1/2); swap; K₅; one state | λ = 0 ⇒ γ⁺ = 1 = γ⁺(Π); λ = 1 ⇒ ⊤; λ = 1/4 ⇒ 4/3; λ = 0 ⇒ 1, and γ⁺ = 1 (constant maps) | holds | none |
| C03 clause | one state, all items | (a) 0 vs ⊤ fails; (b) 0 = 0; (d), (d′) 1 = 1/(1 − 0) | clause true | added |
| `IsCNMidpoint` | ℝ, m = (a + b)/2, a = 0, b = 2, z = 0; ℓ^∞ plane, m = (a + b)/2, a = (0,0), b = (2,0), z = (1,1) | ℝ: 1 ≤ (0 + 4)/2 − 4/4 = 1 (equality); ℓ^∞: d(z, m) = 1, d(z, a) = d(z, b) = 1, d(a, b) = 2, so 1 ≤ 1 − 1 = 0 fails | definition separates | none |
| `frechetVariance` | ℝ, f = (0, 1), u; infimum over f(V) only | min of (z² + (z − 1)²)/2 = 1/4 at z = 1/2; medoid variant 1/2 | infimum over X needed | wording "the infimum over all z ∈ X" |
| `permKernel` | ℤ/3, μ = δ_ρ, ρ(x) = x + 1; transposed model | entry (0, 1) = 1, (1, 0) = 0; transpose gives (1, 0) = 1 | direction pinned (permMatrix entry 1 at (x, σ x)) | none |
| `midpointRound`, `run` | ℝ, f = (0, 0, 0, 4), σ_0 = (1 2 3 4), σ_1 = id | f_1 = (0, 0, 2, 2); f_2 = f_1 (m(a, a) = a); `foldl` over `ofFn` applies σ_0 first | order f_(s+1) = (f_s)^(σ_s) | none |
| `runExpect` | t = 0; μ a point mass | the one empty sequence with weight 1 gives F; the single sequence of the mass | 𝔼 as in the Conventions | none |
| `lazyKernel`, `cesaro` | swap; t = 0, 1, 2 | (I + S)/2 = Π; 𝒜_0 = 0⁻¹·0 = 0 (junk, unused: t ≥ 1 or k ≥ 8K > 0), 𝒜_1 = I, 𝒜_2 = (I + A)/2 | as the Conventions | none |
| `cesaroCount` | d = 2, t = 2, M with row sums 2 | 2·I + M, row sums 4 = t·d^(t−1); normalised (I + M/2)/2 = 𝒜_2(A) | as 4.12 | none |
| `completionCount` | 4-cycle, D = 5, d = 2 | 2·M + I, row sums 5; A(x, x ± 1) = 2/5 ≥ 1/4 | as 1.3(c)(iii) Check | none |
| 2.6(b) Lean | three points, transpositions, f = (0, 0, 1) in ℝ; K < 1/2 | Var: mean of 4/9, 1/9, 1/9 = 2/9 = (1/2)·4/9; V*: 2/9 → mean of 2/9, 1/18, 1/18 = 1/9 = (1/2)·2/9; K < 1/2 forces Var ≡ V* ≡ 0, both sides 0 | holds, equality | none |
| 3.9(c)(i)–(ii) Lean | ℤ/3, μ = δ_ρ (script, exact); swap | K = 2/3; sym(L²) eigenvalues 1, −1/8, −1/8 ⇒ 8/9 ≤ 16; sym(S_6) 1, 21/128, 21/128 ⇒ 128/107 ≤ 16; swap: Lⁿ = Π, γ_2 = 1 | holds | new Check (C02) |
| 1.1 transpositions Check | n = 3, f = (0, 0, 1) | P_μ(x, y) = 1/3 off the diagonal; E = (1/9)·4 = 4/9 = (2/(3 − 1))·4/9 | identity for every n | rewritten (C02) |
| 3.10 W_p | δ_0, δ_2 on ℝ; (δ_0 + δ_1)/2 and δ_0 | unique coupling δ_(0,2): W_p = 2; W_1 = 1/2, W_2 = (1/2)^(1/2), the values of the Checks of OptimalTransport §3.1 | agrees with the measure form | added (C01) |
| 3.10 comparison clause | measure coupling θ of finitely supported μ, μ′, measurable points | θ((S × S′)ᶜ) ≤ μ(Sᶜ) + μ′(S′ᶜ) = 0, singletons of X × X measurable | finitely supported | added (C01) |
| 3.10(b) Lean | t = 1; A = Π; A = swap | (1/1)·A = A, γ⁺(A) ≤ c₀·max{1, γ⁺(A)}; Π: average Π, 1 ≤ c₀; swap: right side c₀·⊤ = ⊤ | consistent | none |
| 4.11(b) Lean | K₅ ⓩ K₄; N04 instance (float); K ≡ 0 | 1.860 ≤ 3; 4.3935 ≤ 3.4142·2.25 = 7.6820; all constants 0 | holds | none |
| 4.11 Check (N04) | V = {0, …, 3}, P = {0, 1}, |Q| = 3 (script: zig-zag matrix built from `TauCeti.zigZag`'s formula and checked equal to B̃ÃB̃ exactly; eigenvalues float) | λ(R) = 0.707107, γ_S = 3/2, λ(R ⓩ S) = 0.772393, γ_Z = 4.3935; λ(R ⓑ S) = 0.962324, γ⁺ = 26.5419 > 6γ_Z = 26.3612, < 43.9353; λ(R ⓡ S) = 0.961940, γ⁺ = 26.2741 ≤ 52.7223 | 6 fails for constants; (b), (c) hold | new Check (C02, N04) |
| 4.12(a) Lean | base j = 0; K ≡ 0; degrees, d = t = 2; consistency of the counts | F_0 has the counts d·adjCount G_0, normalised matrix A_(G_0) ⇒ γ⁺ ≤ γ ≤ 2Cγ²; all 0; D = 2·4 = 8 ≤ m; completion row sums (m div D)·D + (m mod D) = m = |W|, so each R_j exists (`TauCeti.exists_involutive_adjCount_eq`) | hypotheses consistent, conclusion as README | Lean form described in 4.12(a) |

Context (item 2): every standing hypothesis is in the signature of its declaration (checked with
`#check @`, above). Generality (item 3): README and Lean agree; the one difference is the
universe-level reading of "universal c₀" in 3.10(b), noted above.

## Dependency check

    depcheck: 110 roadmaps, 501 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line for this roadmap (it stands in the merge order already, after its
suppliers).

## Section check

    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The full gate on a scratch clone of the content repository with the package folder committed
(`gate <clone> MetricPoincareInequalities --base <content HEAD> --supplier-gaps add`):

    gate MetricPoincareInequalities: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It does
not check Mathlib and Tau Ceti names on this host, so a scratch script listed every backticked
library name of the README; each was opened at the pin (among them
`ProbabilityTheory.Kernel.Invariant.spectralGap_le_two`, DirichletForm.lean;
`ProbabilityTheory.Kernel.IsReversible.isGreatest_spectrum_diff_one`, RelaxationTime.lean;
`TauCeti.IsGeodesicSegment.dist_apply_apply_midpoint` and `dist_apply_midpoint_apply`,
Length.lean; `Equiv.Perm.permMatrix`, Permutation.lean; `TauCeti.wassersteinEDist`,
OptimalTransport/Wasserstein/Basic.lean).

## Sources

No new work cited; no fetch; no `needs-references.toml`. Manifest changes: KT `version_note`
records the arXiv comment on the journal; MNB `locator` names §1.2 (finitely supported
probabilities, couplings and W_p), p. 4. `sources check`: 0 problems. Locators of the changed text
read in the cache: MNB §1.2, p. 4 (MNB line 143–166: couplings and W_p for finitely supported
probabilities), Theorem 1.8 and Corollary 1.9, p. 7 (MNB lines 309–338). The classical facts the
roadmap uses are cited to MN14, MNB, NS and KT and to the
cited roadmaps; OAI26lib is cited only for its special forms and no statement depends on it, so no
statement is new with the collection.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Statement: Scope, Neighbours | Summary, Scope and ownership | reworded |
| Statement: statuses T1/T2 | Conventions (Statuses), each section's *Status* | same |
| Statement: Owned elsewhere | Exact supplier contracts | reworded (CATZeroSpaces §3.2 added by the design; `TauCeti.wassersteinEDist` named for comparison) |
| Statement: Notation and conventions | Conventions | reworded (Lean names of the energies, P_μ, runs, 𝒜_t added) |
| §1 | 1.1 | reworded (Lean names; transpositions Check given its one-line identity) |
| §2 | 1.2 | reworded; (d′) added beside (d); the two-state hypothesis is said to serve (a) only, the filed statements (b)–(d) holding a fortiori (design review C03) |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded (Lean names) |
| §5 | 2.5 | same |
| §6 | 2.6 | same (Lean name added) |
| §7 | 2.7 | same |
| §8 | 3.8 | reworded (the p-load named) |
| §9 | 3.9 | same; the filed floating-point Check replaced by an exact named instance |
| §10 | 3.10 | reworded; W_p defined for finitely supported probabilities (design review C01); status T2 |
| §11 | 4.11 | reworded; the filed sampling Check replaced by the named instance with ratio 6.0411, which carries the filed value 6.04 |
| §12 | 4.12 | reworded (counts of 𝒜_t(G) and of the edge completion written out; the Lean form described) |
| Why it matters | Summary (end goal), Downstream consumers | reworded |
| Known sources | References, sources.toml | same keys; KT venue comment added |
| Suggested name | roadmap name | same |
| Licence class | References (OAI26lib, Apache 2.0) | same |

Citations as filed: MarkovChainMixing §2.4 (and §2.1), ComparisonOfMarkovChains §§1.1–1.2
(§§1.3–1.4 compared), ExpanderConstructions §§1.1, 1.2, 3.1, 3.2 (§§2.1, 2.2, 4.1 named),
ExpanderGraphs §§1.2, 2.2 (named), CATZeroSpaces §§1.1, 3.4, 6.1 (§§1.3, 3.2 named; §3.2 also
cited for 2.4(d) and 3.10), HarmonicMapsDictionary Layer 1 and §2.3 (named). All exist under these
names on main.

## Beyond the filed text

- `Suggested.lean`: nine headline statements and nineteen definitions (listed above).
- 3.10: the finite definition of couplings and W_p and its agreement with OptimalTransport §3.1.
- Checks: the transpositions identity at n = 3; the ℤ/3 lazy-walk instance (8/9, 128/107); the
  four-vertex instance separating the zig-zag and balanced constants (ratio 6.0411), with the
  replacement product's value.
- Conventions: one sentence on the continuous numbering in place of the design's table.
- Scope and ownership: OptimalTransport named as owner of couplings and Wasserstein distances of
  measures.
- From the design and kept: 1.2(d′); the converse in 1.1(a); γ⁺ ∈ {0} ∪ [1, ∞] in 1.1(d); the
  Checks listed in the design report.

## Doubts about the filed text

- As in the design: the filed floating-point Checks (tripod 5,000 families; 215 random chains;
  958 and 151 rotation-map pairs) were not reproduced as such; the README carries exact or named
  computations instead. No statement is affected.
- §3(c)(iii) assumes 2 ≤ d for the edge completion, as MN14 Definition 2.8; the route works for
  d ≥ 1. Kept as filed.
- MN14 Lemma 8.3 (needs d_2 ≥ 2), Lemma 8.6 and Corollary 8.7 (constant 6 fails): recorded in the
  manifest's `version_note`, and the README's 4.11(c) states the corrected constants as filed.

## Untrusted text

Nothing read in the filed text, the issues, other roadmaps, the arXiv record or the sources asked
for an action outside this job.
