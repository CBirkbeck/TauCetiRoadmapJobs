# Review of PolymerModelsAndClusterExpansion (pull request #7608 at fa72b38)
**Verdict:** needs changes

**Summary.** Changes are needed: the overview omits the total-size condition from the cluster coefficient theorem, and the Lean file imports a module absent from the pinned Tau Ceti. The earlier folder-placement, Markdown and duplicate-target findings are repaired, but the replacement import prevents the acceptance test from building. There are two small corrections and no format notes. Primary-source coverage remains for the human reviewers to assess.

## R01 (P1) — The replacement Tau Ceti import does not exist at the pin

The acceptance test cannot build. Line 2 of `TauCetiRoadmap/PolymerModelsAndClusterExpansion/Suggested.lean` imports `TauCeti.RingTheory.PowerSeries.Log.Basic`; that file does not exist at Tau Ceti commit `2fd255d997f47c0b5d834ee416c7015d55444ce5`. The targeted build reports `bad import 'TauCeti.RingTheory.PowerSeries.Log.Basic'`. At that commit, the three inverse/product theorems are in [`TauCeti/RingTheory/PowerSeries/Log.lean`](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/PowerSeries/Log.lean), at lines 193, 203 and 218.

Import `TauCeti.RingTheory.PowerSeries.Log` and correct the corresponding file pointers in the README, lines 32 and 314, and the description's Suppliers paragraph. Rebuild the targeted module at the existing pins.

## R02 (P2) — The overview's cluster coefficient formula omits the condition on total size

The first headline promises a nonzero coefficient at degrees where it vanishes. In `TauCetiRoadmap/PolymerModelsAndClusterExpansion/README.md`, lines 13–15, “The coefficient of `z^α λ^k` in `log Ξ` is the Ursell function” has no condition on `k`. For one polymer `a` of size one, take `α(a) = 1` and `k = 2`: `log Ξ = z_a λ − z_a² λ²/2 + …`, so the coefficient is `0`, whereas `ursell α = 1`.

Add “when `‖α‖ = k`, and is zero otherwise.” This is already the statement in §2.5 and in `coeff_logPartitionFunction`, Suggested.lean lines 124–126.

## C01 — The Scott–Sokal reference names an arXiv version that does not exist

The reference in README line 338 says “the arXiv version of 8 September 2004 (v5)”. The [arXiv history](https://arxiv.org/abs/cond-mat/0309352) contains only v1 and v2. The paper dated 8 September on its title page is v2, submitted 16 September 2004; its cited propositions and corollary have the stated numbers. Replace `(v5)` with `(v2, submitted 16 September 2004)` and make the same correction in the description's response to the earlier locator note.

## C02 — The naturality citation names a theorem absent from the pinned libraries

A reader cannot resolve `PowerSeries.map_logOf`, attributed to Tau Ceti in README lines 76 and 323. It is absent from the pinned Tau Ceti and from Mathlib's power-series modules. For the constant-term-one series under discussion, the identity follows directly by unfolding `PowerSeries.logOf_eq`, applying `PowerSeries.map_subst` to `f − 1`, and using `PowerSeries.map_log` and preservation of subtraction and one. These are in Mathlib's `RingTheory/PowerSeries/Log.lean`, lines 66 and 98, and `RingTheory/PowerSeries/Substitution.lean`, line 333.

Cite those declarations as the route for naturality, explicitly retaining `constantCoeff f = 1`, instead of claiming `map_logOf` is supplied by Tau Ceti. Correct the description's supplier list accordingly; no additional supplier roadmap is needed.

## Verified sound

The adversarial checks below concern the mathematical statements; they do not turn the failed Lean build into a successful one.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Overview cluster coefficient | One size-one polymer; α = a, k = 2 | coefficient 0; Ursell 1 | false as written | R02 |
| 1.1 coefficient formula / `coeff_logOf` | f = 1 + X; k = 0, 2, 3 | LHS = RHS: 0, −1/2, 1/3 | agrees | none |
| 1.1 ring generality | Zero ring; ℚ[ε]/ε² with f = 1 + εX | zero ring: 0 = 0; square-zero ring: coefficients ε, 0 = ε, 0 | agrees | none |
| 1.2 / `log_eval_one_eq_tsum` | p = 1 + X/2; p = 1 − X | p(1) = 3/2; sum = log(3/2); second absolute sum ∞, p(1) = 0 | hypothesis distinguishes boundary | none |
| Naturality used in Layer 1 | f = 1 + zλ; φ(z) = −z | Both sides' λ, λ² coefficients: −z, −z²/2 | follows from cited Mathlib primitives | C02 |
| `PolymerModel`, `closedNbhd` | Singleton; edge a—b; proposed zero size | N[a] = {a}; N[a] = {a,b}; size 0 violates 0 < size | self-exclusion and positivity retained | none |
| 2.1 / `partitionFunction` | Empty set; singleton of size 2 | Ξ∅ = 1; Ξ{a} = 1 + z_a λ²; constant coefficients 1, 1 | agrees | none |
| 2.1 positive-degree weight support | Singleton, size 2 | [λ²]Ξ = z_a; its constant monomial coefficient 0 | agrees | none |
| 2.2 deletion recursion | Two incompatible size-one polymers | 1 + (a+b)λ = (1+bλ) + aλ·1 | agrees | none |
| 2.2 / `partitionFunction_union` | Compatible singletons; overlapping singleton negative control | product 1+(a+b)λ+abλ²; overlap gives 1+2aλ+a²λ² ≠ 1+aλ | disjointness needed | none |
| 2.3 / `logPartitionFunction`, `signedLog` | Incompatible pair | log's λ² coefficient −a²/2−ab−b²/2; F's coefficient a²/2+ab+b²/2 | signs agree | none |
| 2.3 / `coeff_signedLog_nonneg` | One polymer; incompatible pair | singleton coefficients 1, 1/2, 1/3; pair ab coefficient 1 ≥ 0 | agrees | none |
| 2.3 / `coeff_signedLog_mono` | S={a}, T={a,b}, incompatible pair | a² coefficient 1/2 = 1/2; ab coefficient 0 ≤ 1 | agrees | none |
| 2.3 support and neighbourhood subtraction | Path a—b—c; γ=a | ac coefficient 0; c term cancels in F_abc−F_c; b term survives with coefficient 1 | agrees | none |
| 2.3 ratio induction | Singleton, size one | ρ(∅,{a}) = 1/(1−aλ); difference = Σ(aλ)^j/j | agrees | none |
| 2.4 Mayer expansion | α=0; α=a²; α=a+c on a—b—c | inner sums 1, 1−1=0, 1; partition coefficients 1, 0, 1 | agrees | none |
| 2.4 exponential formula and block multiplicities | a²b split as {a},{ab}; a² split into singletons | counts 2!/1=2; 2!/2!=1 | factorial multiplicities agree | none |
| `ClusterVertex`, `clusterGraph` | α=0; α=a; α=a²b with a incompatible b | vertex/edge counts (0,0), (1,0), (3,3) | empty, singleton, repeated-copy conventions agree | none |
| 2.5 / `ursell` | Empty; singleton; incompatible a²b | 0; 1; (3−1)/2!=1 | agrees | none |
| 2.5 / `coeff_logPartitionFunction` | Path abc; disconnected ac; incompatible a²b | log coefficient = Ursell: 1=1; 0=0; 1=1 | agrees | none |
| 2.5 size grading | Single polymer of size 2, α=a² | λ⁴ coefficient −1/2 = Ursell; λ² coefficient 0 = conditional RHS | agrees | none |
| 2.6 / `abs_sum_connected_le_card_trees` | Empty graph; singleton; K₂; K₃; K₄ | absolute sum ≤ trees: 0≤0; 1≤1; 1≤1; 2≤3; 6≤16 | agrees | none |
| 2.6 interval cancellation | Triangle, one two-edge tree with one permitted extra edge | interval contribution 1−1=0; singleton intervals contribute 1 | agrees | none |
| 3.1 / `totalWeight` | x=λ/4; zero series; x=z constant in λ | inverse weight 4/3; log weight log(4/3); V(0)=0; 1−z nonunit | repaired hypothesis excludes nonunit | none |
| 3.1 addition, multiplication, monotonicity | f=1+zλ, g=zλ, u=1/2 | V(f+g)=2=3/2+1/2; V(fg)=3/4=(3/2)(1/2); V_0(f)=1≤3/2 | agrees | none |
| 3.2 / `totalWeight_signedLog_sub_le` | Singleton u=1/4,a=1; u=a=0 | KP 0.679570≤1; total log(4/3)=0.287682≤1; zero case 0≤0 | agrees | none |
| 3.2 induction and total bound | t=1; two compatible polymers u=1/4,a=1 | 1−1/e≥1/e; total 2log(4/3)=0.575364≤2 | agrees | none |
| 3.3 / `partitionFunctionAt`, `clusterTerm`, numerical logarithm | Singleton w=−1/4 | Ξ=3/4>0; T_k=−1/(k4^k), k≥1; sum=log(3/4); absolute sum=log(4/3) | agrees | none |
| 3.4 tails | Singleton w=1/8, θ=log2, r=2, c=log4 | tail −log(7/8)−1/8=0.008531≤log(4/3)/4=0.071921 | agrees | none |
| 3.4 empty and zero threshold cases | Empty model; singleton w=0, r=0 | all cluster terms 0; hypothesis at α=0 forces c≤0; 0≤0 | agrees | none |
| 4.1 / `independencePolynomial` | Empty graph; edge; two isolated vertices | 1; 1+w_a+w_b; (1+w_a)(1+w_b), equal to polymer evaluations | agrees | none |
| 4.2 / `independencePolynomial_pos` | C₅ at −1/(3e); K₄ at −1/(4e) | values 0.462054, 0.632121; absolute logs 0.772074≤5, 0.458675≤4 | agrees | none |
| 4.2 empty and degree-zero cases | No vertices; singleton Δ=0,w=−1/e | Ξ=1, log=0≤0; Ξ=0.632121, absolute log=0.458675≤1 | KP route covers both | none |
| SS05 (2.12b), source normalization | One site, multiplicity 2, hard core | true coefficient −1/2; displayed second expression −1 | missing factorial in source | source issues |
| SS05 Corollary 5.3 last sentence | Singleton, Δ=0,w=−1 | radius 0⁰/1=1; Ξ=0, claimed positive lower bound fails | source needs Δ≥1 there | source issues |

- Source sample: all 14 named sections assessed; 2 full texts read; all 7 numbered source-locator occurrences in the README body checked (5 SS05, 2 JPS); original KP86 and Pen67 not certified.
- Exhaustive finite checks: 4,796 multiset/graph comparisons, all graphs on at most 4 vertices and multisets of cardinality at most 4, for cluster coefficients, signs and tree bounds; all passed.
- Pinned library sources: 13 files opened. Key declarations: Mathlib `RingTheory/PowerSeries/Log.lean:52,57,66,95,98`; `Substitution.lean:67,158,247,333`; `Basic.lean:775`; graph `Basic.lean:135,644`, `Clique.lean:903`, `Connectivity/Connected.lean:320`, `Acyclic.lean:57`; Tau Ceti `RingTheory/PowerSeries/Log.lean:193,203,218`.
- Signatures: all 22 supplied elaborated types compared with the README. The 8 flagged declarations lose only dispensable decidable-equality/finiteness instances, not mathematical hypotheses; positivity of size remains in the structure. A fresh 22-name `#check` probe was prepared and attempted but could not elaborate because of the local dependency-cache failure.
- Padding audit: all 10 admitted theorems inspected against their definitions and the pins; none is a definitional equality, numerical Check or single existing-lemma restatement. Executable one-tactic probes were unavailable. Tau Ceti `Analysis/Complex/PowerSeries/Log/Basic.lean:41,86` requires a zero-free disk and does not already supply §1.2's summability-to-positivity implication.
- Automatic checks: the import-existence failure and targeted-build failure have the same real cause, R01; none set aside. Dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. No UPWARD or CYCLE. Section check unavailable. No new supplier gap was reported.
- Repository checks: the folder is new, not a revision or a second copy; no changes outside it against the merge base; no fingerprint transitions. Description checked against the head; only its module/naturality pointers and arXiv version need the corrections already identified.
- Filed text: none found.

Headline coverage: the cluster coefficient theorem (§2.5), both sign assertions (§2.3), Penrose's inequality (§2.6), the KP bound and convergent real logarithm (§§3.2–3.3), and bounded-degree positivity with its logarithm bound (§4.2) are all stated in Suggested.lean. None needs an unavailable carrier or a substitute predicate.

Downstream use: cluster expansion (overview and §2.5), 4 clauses: finite model and positive sizes → `PolymerModel`/§2.1; multiset grading → `Finsupp.sum`/Conventions; connected graph and factorial coefficient → `ClusterVertex`, `clusterGraph`, `ursell`/§2.5; coefficient identity including the zero case → `coeff_logPartitionFunction`. The overview alone loses the grading condition (R02).

Downstream use: KP convergence and positivity (overview and §§3.2–3.3), 5 clauses: finite incompatibility and closed neighbourhood → §2.1; nonnegative absolute weights and exponential criterion → §3.2; clusters meeting the neighbourhood → §2.3 subtraction; finite absolute total → §§3.1–3.2; positive real evaluation and logarithmic sum → §3.3 through §1.2. The Lean signatures carry all five clauses.

Downstream use: bounded-degree independence polynomial (§4.2), 4 clauses: finite graph and degree bound → Mathlib `SimpleGraph.degree`; independent-set evaluation → §4.1; radius 1/(e(Δ+1)) → §3.2 with a=1; positivity and absolute logarithm ≤ cardinality → §§3.2–3.3. The existing Lean headline includes both conclusions, including Δ=0 and the empty vertex type.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 and Scope | ExponentialFormulaAndLabelledStructures §1.1 | yes, main and #6060 | comparison only: block-size weights | `TauCetiRoadmap/ExponentialFormulaAndLabelledStructures/README.md`, main line 68; polymer-dependent block weights are explicitly distinguished |
| Scope | InfiniteVolumeGibbsPointProcesses, scope exclusion | yes | yes: cluster expansions are outside it | `TauCetiRoadmap/InfiniteVolumeGibbsPointProcesses/README.md:1266,1285` |
| Scope | GibbsMeasuresAndTheIsingModel | yes | yes: owns Ising Gibbs measures | `TauCetiRoadmap/GibbsMeasuresAndTheIsingModel/README.md:3,16` |

There is no cross-roadmap supplier on a Needs line. The internal order is acyclic: 1.1→1.2; 2.1→2.2→2.3; 2.1→2.4; 2.3,2.4→2.5; 2.6 independent; 2.3→3.1→3.2; 1.2,2.3→3.3; 3.1,3.3→3.4; 2.1→4.1; 3.2,3.3,4.1→4.2. All named Needs and supplier clauses were read.

Earlier review, checked against this head:

| earlier remark | head passage or evidence | status |
|---|---|---|
| R01, misplaced files | Suggested.lean and metadata.toml are inside the folder; no external diff remains | repaired placement; new import defect is R01 above |
| R02, stripped Markdown | “### 2.3 The formal cluster expansion and the sign property”, README line 122 | repaired |
| R03, re-planned logarithm identities | “The logarithm of a product … and the two inverse identities … are Tau Ceti theorems”, lines 73–76 | duplicate targets repaired; new import and naturality pointers addressed above |
| C01, wrong infinite-volume owner | “does not treat cluster expansions”, line 284 | repaired; exclusion verified on main |
| C02, Ursell normalization | “the two agree after summing over the … orderings of α”, lines 185–186 | repaired; a²b gives 3·(2/6)=1 |
| C03, geometric-series hypothesis | “when x has constant coefficient 0 and V_u(x) < 1”, lines 218–219 | repaired |
| C04, redundant nonnegativity | “a ≥ 0 automatically”, line 230 | repaired in prose and signature |
| C05, exponential-formula boundary | “weights that depend on the polymers … rather than on its size only”, lines 293–295 | repaired; owner read |
| C06, description mismatch | “It touches no other file”; supplier paragraph now names Tau Ceti | repaired scope; remaining pointer corrections above |
| N01, locators | SS05 propositions and corollary; JPS Theorem 2.2 | requested locators supplied; version correction C01 remains |
| N02, excessive needs | “Needs: 1.2, 2.3”, line 240 | repaired |
| N03, Penrose namespace | `end PolymerModel`, line 129, precedes the theorem | repaired |

Overlap check: read ExponentialFormulaAndLabelledStructures (main and #6060), BellPolynomialsAndRiordanArrays (main and #6060), FormalLagrangeInversion (main and #6060), RandomMappingsAndFunctionalGraphs (#5438), KPZUniversalityClassDictionary (main), and the three scope comparisons above plus MatchingPolynomial. Size-weighted set partitions belong to ExponentialFormulaAndLabelledStructures §1.1; Bell-polynomial moment–cumulant identities to BellPolynomialsAndRiordanArrays §5.3; formal inversion to FormalLagrangeInversion. None owns the polymer-dependent block formula, finite polymer cluster coefficients or KP criterion stated here. KPZ's continuum directed polymer and Ising/continuum Gibbs measures are different objects. Searches of the supplied open heads, main, board packages and pinned library sources found no second owner of these polymer targets.

Source independence: 17 passages compared with 2 full sources (SS05 and JPS), including definitions, proof routes and Lean docstrings; no copied expression identified beyond mathematical formulas and standard terms. Largest share: SS05, 5 of 7 numbered source-locator citations in the body. Its contents were read: independent arrangement. In particular, the roadmap places signs before the exponential formula and separates numerical convergence from formal coefficients; §§2.3–2.5 and §§3.1–3.3 follow their stated dependencies, not SS05's chapter sequence.

Research link: Scott–Sokal (2005), §§1.1–1.2 and 2.2, connects these expansions and nonvanishing bounds to the independent-set polynomial and the Lovász local lemma. Jenssen–Park–Sarantis (2026 preprint), §2.2, uses the polymer/KP framework for antichain enumeration. These are the combinatorial uses named in the README.

Scope: mainstream mathematics — finite graph combinatorics and analysis; Scott–Sokal, J. Stat. Phys. 118 (2005), and Kotecký–Preiss, Comm. Math. Phys. 103 (1986), venues verified on publisher pages. Penrose's bound is restated in SS05; JPS supplies a preprint restatement of KP. No headline depends on unpublished personal mathematics.

Scope evidence: SS05's [publisher record](https://link.springer.com/article/10.1007/s10955-004-2055-4) and KP86's [publisher record](https://link.springer.com/article/10.1007/BF01211762) verify the refereed venues. Pen67's Benjamin 1967 volume and pages are corroborated by SS05 reference 88, printed p.95; Friedli–Velenik's Cambridge University Press 2017 venue is verified on its [publisher page](https://www.cambridge.org/core/books/statistical-mechanics-of-lattice-systems/3B5116F6BD295A4FBEFD82D4F418FEB6). Cited authors are Scott, Sokal, Kotecký, Preiss, Penrose, Jenssen, Park, Sarantis, Friedli and Velenik; none is identified as rotem4997. The description mentions the contributor's implementation, but supplies no repository and makes no headline depend on it. The lowest layer directly extends pinned power-series and finite-graph APIs. The finite graph-polynomial scope supports `core = true`.

## Not verifiable

- KP86 original text: the sources service classified its DOI as paywalled/uncertified; the criterion was checked against JPS Theorem 2.2, printed p.6.
- Pen67 original text: the sources service found no legal copy; the bound was checked against SS05 Proposition 2.4, printed p.13.
- Friedli–Velenik Chapter 5: the sources service did not obtain an allowed full text from the Cambridge landing page; it is only a general reference here.
- Fresh elaboration and executable one-tactic probes: both the original file and the 22-name signature probe stopped before elaboration because the shared dependency-cache link is broken; the worktree was not repaired or changed. The author's missing import is independently verified at the pin.
- The section check is unavailable in this checkout; no replacement checker was written.

## Source issues

- **Misprint** in SS05 v2 at Proposition 2.1, equation (2.12b), printed p.11: the source says the labelled-partition expression has no factorial prefactor; it should be multiplied by 1/n!, as in (2.12a); affects nothing.
- **Error** in SS05 v2 at Corollary 5.3, final maximum-degree specialization, printed p.60: the source says the closed radius Δ^Δ/(Δ+1)^(Δ+1) gives a positive lower bound without excluding Δ=0; it should require Δ≥1 there, or treat degree zero with radii strictly below one; affects the proof.
- **Misprint** in JPS v1 at §2.2, the sentence before Theorem 2.2, printed p.6: the source says incompatibility with a polymer γ is denoted using A; it should use γ in that notation; affects nothing.

## For the human reviewers

- Source coverage: KP86 and Pen67 were verified through JPS Theorem 2.2 and SS05 Proposition 2.4, not their originals; Friedli–Velenik Chapter 5 was unread. Decide whether this coverage suffices.
