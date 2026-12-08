<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27662#issuecomment-7517913194 -->
Red team round 2 pass a (claude) of a173a72

Verdict: needs_changes

**Source independence:** 13 passages compared with 9 sources (the statements of 2.2, 2.5, 4.3, 5.3, 5.4, 5.5, 5.6 and 5.7 and the routes of 1.3, 2.6 and 4.3 beside Th, BBT, BFJ16, JM, MN, BFJ08, BdFFU, BJ and dF at their locators), none shared beyond what the mathematics forces (longest common run 4 words); largest share BFJ16, about 20 of 125 groups of locators; contents compared with BFJ16 (§§1–8): independent, its §§1–3 being spread over 2.4, 3.2, 4.3 and 5.4, and Layer 5 following JM §§3–4 only where the dependencies force it (5.1–5.3 before 5.4–5.7).

**Research link:** Layers 1–2 are the spaces of Thuillier 2007, Fantini 2018, Ben-Bassat–Temkin 2013 and de Felipe 2019; Layers 4–5 are the density and limit theorems used by Boucksom–Favre–Jonsson 2008 and 2016, Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–Jonsson 2022 for multiplier ideals, skeleta and pluripotential theory; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 5.5 obtains a projective log resolution above a proper one "through Chow's lemma", but a Chow modification need not be an isomorphism over `X ∖ Z`, so what the route builds is not a log resolution

   An implementer who follows the route of 5.5 for "the projective ones are cofinal" (first bullet,
   and through it the cofinality of BFJ16's projective SNC models in the third bullet and in 5.6)
   reaches a morphism that fails the definition given six lines above it. The sentence is in the
   Route of 5.5 (line 1156): "a proper log resolution is dominated by a projective one through Chow's
   lemma (SchemeAndStackFoundations §4.12) followed by these two steps". SchemeAndStackFoundations
   §4.12 states *chow_lemma* as: for `X → S` separated of finite type with `S` Noetherian there is a
   projective modification `X′ → X` with `X′ → S` quasi-projective; a modification (its §4.11) is an
   isomorphism over *some* dense open, not over a prescribed one. A log resolution must be an
   isomorphism over `X ∖ Z`. Witness: `X = 𝔸³_ℚ`, `Z = V(u)`, `𝔞 = (u)`, and the identity, which is a
   log resolution. The blow-up `X′` of a closed point off `Z` is a projective modification of `X` with
   `X′` quasi-projective over `X`, so it is an output of Chow's lemma; `X′` is regular, so §7.5 does
   nothing, and `(u)·𝒪_{X′}` is already monomial with strict normal crossings support, so §7.7 does
   nothing. The result `X′ → X` is not an isomorphism over `X ∖ Z`. The statement of the bullet is
   true; the route is not.

   Smallest repair, in the Route only. Replace the clause by: "a proper log resolution `Y → X` is
   dominated by a projective one: `Y` is regular, so it is the disjoint union of integral schemes
   `Y_α`, each a modification of an irreducible component `X_α` of `X` (reduced structure) that is an
   isomorphism over the open `X_α ∖ Z` (the components of the regular `X ∖ Z` are disjoint); each is
   dominated by an `(X_α ∖ Z)`-admissible blow-up of the Noetherian integral `X_α`
   (SchemeAndStackFoundations §4.12, *modification_domination*), projective over `X_α` and hence
   over `X`; then apply the two steps to the disjoint union." On the witness: the admissible
   blow-ups are centred in `Z`, so they are isomorphisms over `X ∖ Z`, and §§7.5, 7.7 keep that (the
   first is an isomorphism over the regular locus, the second off `V(𝔞·𝒪)`). The `*Needs:*` line of
   5.5 already lists §4.12; Chow's lemma is then no longer used in 5.5 (it is still used, correctly,
   in 3.1, where only birationality is needed).

One finding (S01, P2), two small corrections and one format note. The statements of
`Suggested.lean` and of the README were recomputed and stand; the finding is a step of a proof
route that does not deliver the property the definition asks for.

## Round 1: each earlier remark at this head

- **Round 1, pass a, C01 and pass b, C01 (docstring locators): repaired.** The
  docstring of `CentredSeminorm.compactSpace` now reads "for `X` of finite type over a trivially
  valued field: Fantini, (2.17), (2.26); Thuillier, proof of Proposition et Définition 1.3, where the
  affine pieces are affinoid spectra"; `CentredSeminorm.t2Space` cites "README 1.6" and no source;
  `NormalizedLink` cites "Fantini, (3.6); de Felipe, Definition 2.4"; `NormalizedLink.compactSpace`
  cites "de Felipe, Lemmas 2.5, 2.6, Proposition 2.9". The repair lengthened two docstring lines
  past 100 characters (N01 below); nothing else changed.
- **Pass a, C02 (2.6, the valuation `ν̄_{j−1}`): repaired.** The text now says "the image of the `j`-th
  coarsening in the residue field of the `(j − 1)`-th is the valuation ring of a height-one valuation
  `ν̄_{j−1}` … and equals it only when `j = r`", and the Check on `𝔸³` (`j = 2 < 3 = r`) is there. I
  recomputed it: the second coarsening is centred at the origin, `π(ν) = ord_E(f(0, w, z))`, value
  `1` on `w`, `z`, `𝔪`, `∞` on `u`; the last step alone would give `∞` on all of `𝔪`. Correct.
- **Pass a, C03 (1.5, joint continuity): repaired.** The route now says "the map `⊔_U U^ℶ → X^ℶ` is a
  quotient map, its product with the locally compact Hausdorff `ℝ_{>0}` is again one", and names
  `Topology.IsQuotientMap.continuous_lift_prod_right` and `Real.continuousAt_rpow_of_pos`; both are
  in the pinned Mathlib (`Mathlib/Topology/CompactOpen.lean`,
  `Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean`, the second inside `namespace Real`).
- **Pass a, N01 (`SameOrbit` docstring): repaired.** It reads "the scaling action of `ℝ_{>0}` of README
  1.5 (README 2.3)".
- **Pass b, C02 (`compactSpace` and `[IsLocallyNoetherian X]`): repaired.** The signature is
  `∀ {X : Scheme} [CompactSpace ↥X], CompactSpace (CentredSeminorm X)`, and 1.2 says "compact when
  `X` is quasi-compact, with no Noetherian hypothesis". Recomputed: a piece is `M₁(𝒪(U))`, closed in
  `[0, 1]^{𝒪(U)}` for every ring, and a quasi-compact `X` is a finite union of pieces. No new error:
  Hausdorffness is still claimed only with `[IsLocallyNoetherian X]`.
- **Pass b, N01 (forward pointers): repaired as the repair report says** ("below" at 1.2, 1.3, 1.5, 2.4,
  3.1, 4.3); no `*Needs:*` line gained a forward edge.

## C01 — 1.7 attributes the analytification over a trivially valued field to BFJ16 §2.1, which works over a discretely valued field

In the third bullet of 1.7 (line 293), "this is the space `X^an` of BJ §1.1 and of BFJ16 §2.1 over
a trivially valued field" sends a reader to BFJ16 §2.1 for a trivially valued base. BFJ16 §2.1
(BFJ16 line 332) describes the analytification of a proper scheme over the fraction field `K` of
its complete discrete valuation ring (its §1.1), by seminorms extending the absolute value of `K`;
the paper has no trivially valued case. No stated result depends on the attribution. Either cite
BJ §1.1 alone there, or say "and the description of BFJ16 §2.1, read for the trivial absolute
value". (2.4 cites BFJ16 §2.1 for the discretely valued case, correctly.)

## C02 — In 4.2 the letter `ϖ` is the coordinate of `𝔸¹`, while the Conventions fix it as the uniformizer of `R`

In 4.2 (line 751, and the Checks at lines 771 and 869) "the weight decomposition `Σ_λ 𝔞_λ ϖ^{−λ}`
of a `𝔾_m`-invariant coherent fractional ideal of `X × 𝔸¹`" and "`𝔞 = 𝔟 + (ϖ)`" use `ϖ` for the
coordinate on `𝔸¹`, as BJ does; the section has no discrete valuation ring, and the Conventions
define `ϖ` only as the uniformizer of `R`. A reader of the flag ideal `𝔟 + (ϖ)` beside the
vertical ideal `(x, ϖ)` of 3.2 cannot tell that the two letters mean different things. One clause
suffices: "with `ϖ` the coordinate of `𝔸¹`". (I checked the decomposition: `𝔟 + (ϖ)` has
`𝔞_λ = 𝒪` for `λ ≤ −1`, `𝔞₀ = 𝔟`, `𝔞_λ = 0` for `λ > 0`, and `φ = max(log|𝔟|, −1)`, as the Check
says.)

## N01 — Two docstring lines of `Suggested.lean` are 103 characters long (the `SameOrbit` docstring, line 161, and the `NormalizedLink.compactSpace` docstring, line 179); both were lengthened by the last repair. Rewrap to 100.

## The pass: `Suggested.lean` (23 declarations and the topology instance)

Section context: every declaration takes `{X : Scheme.{u}}` (or `{A : Type*} [CommRing A]`,
`{R : Type*} [CommRing R]`) and nothing else from a `variable` line; each theorem carries its own
instance and hypothesis binders. I compared the elaborated types the worker recorded with the
source and with the README statement, one by one: no binder is lost and none differs from the
README's generality.

| declaration | instances tried | values on each side | result |
|---|---|---|---|
| `kerIdeal`, `kerIdeal.isPrime` (proved) | zero ring; `k[u]` with `x_r`, `σ(0)` | no seminorm on `0` (`p(1) = 1 ≠ 0 = p(0)`); kernels `0` and `(u)`, prime | sound; needed by `support` |
| `CentredSeminorm` | `Spec k`; DVR; `𝔸¹` | one point; `e^{−λ ord}` (`λ > 0`) and the trivial point; `x_r`, `σ(p)`, `σ(η)`, no point with `|u| > 1` | is `X^ℶ` |
| `CentredSeminorm.support` | `x_r`; `σ(0)` | kernel `0` ↦ generic point; kernel `(u)` ↦ origin | README 1.3 |
| topology instance | `⨆` of coinduced topologies: open iff open on every piece | final topology of the pieces; piece topology induced from `ℝ^{Γ(X,U)}` | README 1.2 |
| `CentredSeminorm.map` (proved) | `u ↦ u²` on `𝔸¹` | `x_r ↦ x_{r²}` (`|u| ↦ r²`) | README 1.4 |
| `CentredSeminorm.absIdeal` | `𝔟 = ⊥`; `⊤`; `(u)` at `x_r`, `σ(0)`, `σ(η)` | `sSup{0} = 0`; `1`; `r`, `0`, `1` | `exp(−v)`, junk-free (set nonempty, bounded by `1`) |
| `compactSpace` | `X = ∅`; `Spec k[x₁, x₂, …]`; `⊔_ℕ Spec k` | empty; closed in a cube; excluded by `[CompactSpace X]` | true |
| `t2Space` | doubled origin; infinitely many origins | twins separated by the ideal of one origin: values `r < 1` and `1` | true |
| `puncturedTube` | `Z = ∅`, `Z = X`; `({0} ⊆ 𝔸¹)` | `∅`, `∅`; `{x_r}` | README 2.1 |
| `SameOrbit` | `t = 1`; `t ↦ 1/t`; `0^t` | reflexive; symmetric; `0` for `t > 0` | the orbit relation; both membership proofs needed since the centres are only propositionally equal |
| `NormalizedLink`, `slice` | `(𝔸¹, 0)`; `𝔞 = (u)`, `(u²)` | one orbit; `{x_{1/e}}`, `{x_{e^{−1/2}}}` | README 2.3 |
| `NormalizedLink.compactSpace`, `.t2Space` | `Z = X`; `Z = ∅`; `(𝔸², 0)` | empty quotient; empty; slice `min(a, b) = 1` closed in a compact space | true |
| `exists_homeomorph_slice` | `𝔞 = ⊥`; `⊤`; `(u, w)`, `(u, w²)` on `𝔸²` | slice `∅`, tube `∅` (support `X`); slice `∅`, support `∅`; `(2, 1) ↦ (1, 1/2)` | true; second conjunct not vacuous (the first supplies `hx`) |
| `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0 ∈ 𝔸²`; open immersion `𝔸² ∖ {(1,0)} → 𝔸²` | `(1, √2) ↦ (1, √2 − 1)` in the chart; not proper, misses points centred at `(1,0)` | true; `X′` is locally Noetherian by properness |
| `IsIntegralOverIdeal`, `idealIntegralClosure` | degree `0` monic; `i > natDegree`; `i = natDegree` | root only in the zero ring; coefficient `0 ∈ I⁰`; `1 ∈ I⁰ = ⊤` | bodies identical to those in IntegralClosureOfIdealsAndReductionsPartII's `Suggested.lean`; absent from both pinned libraries |
| `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `(u², w²)` with `J = (uw)`, `(u)`; `k[u,w]/(uw)`, `Z = V(u)`; `Z = ∅`; nilpotent `J` | `2 ≥ 2` true, `1 ≥ 2` false; excluded by `interior Z = ∅`; `I = ⊤`, both sides true; `v(J) = ∞`, `J` in every closure | true in both directions |
| `exists_approx_log_absIdeal` | `𝔞 = ⊤` or `⊥`; `(𝔸¹, (u))`; `𝔟 = (w)` on `𝔸²` | empty slice; one point, constants from `log|𝔞| = −1`; excluded by `𝔟.support ≤ 𝔞.support` (`Real.log 0` never evaluated) | true |
| `FlagIdeal`, `FlagIdeal.eval` | `𝔟 + (ϖ)`; never-zero family; `X = ∅` | `log max(|𝔟|, e^{−1})`; excluded by `eventually_bot` (else the `⨆` is unbounded and junk); vacuous | supremum bounded and positive: some `l` has ideal `⊤`, all large `l` give `0` |
| `FlagIdeal.exists_approx_eval` | `Spec k`; `𝔸¹` | one point, constant `1` from `𝔞_λ = 𝒪 (λ ≤ 1)`; `max(log r, −m)` separates `x_r` | true |

Headline theorems of the README (Summary): Hausdorffness and compactness of `NL(X, Z)`, the slice
homeomorphism, invariance under proper modifications, the integral-closure criterion, density on
slices, density of flag-ideal functions: all stated. Density of model functions in `C(X^an, ℝ)`
and the limit theorems: named in the module docstring as not statable, with the missing carrier
(analytification; strict normal crossings divisors, monomial valuations), which I confirmed absent
from both pinned libraries; `Scheme.CartierDivisor` is in Tau Ceti as the docstring says. No
padding: the only proved declarations are the two that `support` and the structure need.

## The pass: README targets (27)

| target | instances tried | values computed | result |
|---|---|---|---|
| 1.1 | `A = 0`; `ℤ`; `k[u]`; localisation at `𝔭` | empty; `|2|_∞ = 2 > 1` excluded; centre `(u)` ≠ support `0`; `p(s) = 1` off `𝔭` | sound |
| 1.2 | doubled origin; infinitely many origins | Hausdorff; `σ(η)` is the limit of `x_r^{(n)}` (`r → 1`) in every piece, so no finite union of pieces is a neighbourhood | sound |
| 1.3 | `𝔸¹` | `c⁻¹(0) = {x_r} ∪ {σ(0)}` open; `c⁻¹(𝔾_m) = {|u| = 1}` closed; a point with `c = s` induces a bounded absolute value on `κ`, trivial | sound |
| 1.4, 1.5 | `u ↦ u²`; `p^t = p`, `t ≠ 1` | `r ↦ r²`; values in `{0, 1}` | sound |
| 1.6 | same centre, `|f|(x) < |f|(y)`, also `|f|(x) = 0` | `(f) + 𝔪^N`: `max(|f|(x), |𝔪|(x)^N) < |f|(y)` for `N` large | separation holds |
| 1.7 | non-separated `X`; `⊔_ℕ Spec k`; `𝔸¹`, `ℙ¹` | a DVR with two centres gives two points over one of `X^an`; bijective though not proper; `e^{deg}` uncentred on `𝔸¹`, centred at `∞` | "injective iff separated" and the corrected converse hold |
| 2.1 | `k[u] → k[[u]]` | `p ≤ qⁿ` on `Iⁿ`, unique continuous extension; `σ(η)` outside the tube | sound |
| 2.2 | blow-up; non-proper; `u ↦ u²` on `Spec V` | as in the Lean table; the weaker condition counts `x_{r²}` twice | sound |
| 2.3 | `k[u,w]/(uw)`, `Z = V(u)`; partial slice | image of the specialization: the origin; `|t| = r` forces `s ∉ V(t) ⊇ Z` | sound |
| 2.4 | `R[x]`; `R[x,y]/(xy − ϖ)`; empty special fibre | disc; annulus `e⁻¹ ≤ |x| ≤ 1`; `∅` | sound |
| 2.5 | `(ℙ¹, ∞)` | `|u| = e^t > 1`, `|1/u| < 1`; the opposite sign is unbounded at `∞` | sound |
| 2.6 | heights 1, 2, 3; surjectivity when the dominating ring has height > 1 | `j = 1`; `ord_w` on `𝒪/(u)`; `ord_E`; the coarsenings of that ring are centred at generizations of `𝔮 ≠ 𝔪`, so `j` is the composite | sound |
| 3.1 | blown-up node; `A[t]`, `η = V(πt − 1)` | `N_E = 2`, `v(x) = v(y) = 1/2`; `A[t]/(πt − 1) = F`, `𝒪_{Y,η} = F[t]_{(t − 1/π)}`, no normal proper birational `Y′` | sound |
| 3.2 | `(x, ϖ)` on `R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; `1` | sound |
| 3.3 | the four Checks; Rees test with `I(U) = 𝒪(U)` | as in the Lean table; empty set of Rees valuations, both sides true | sound; §12.2 (a) applies since `I(U)` is in no minimal prime |
| 4.1 | max of two rational combinations | `log|𝔟𝔠′ + 𝔟′𝔠| − log|𝔠𝔠′|` after a common denominator | sound |
| 4.2 | product; scaling `t = a/b` | `(𝔞𝔞′)_λ` decreasing, `𝒪` and `0` at the ends; `(1/b)·φ` of the flag ideal with `𝔞_λ^b` at weight `aλ` | sound |
| 4.3 | blown-up node; `ℙ¹_R` | `0 + 0 + 2·(1/2) = 1`; `φ_{−E}`: `−1` at `x_E`, `0` at the Gauss point | sound |
| 4.4 | `X = Spec K`; function vanishing at all `x_E` | one point; `|φ_D(x_E)| ≤ ε` gives `ε𝒳_k ± D ≥ 0`, so `|f| ≤ 2ε` | sound |
| 5.1 | chain of three curves in two orders | vertex 2 is a `d₀` and a `d₁` for `1 < 2 < 3`, never both for `2 < 1 < 3` | sound |
| 5.2 | `V(uw) ⊆ 𝔸²`, weights `(1, √2)`, `(1, 0)`, `(1, 2)` | `v(u + w) = 1`, `0`, `1`; two blow-ups reach `ord_{E′}`, `(1, 2)` | sound |
| 5.3 | coordinates `(u, w − u)`, weights `(1, 2)`; two axes; functoriality when `D_i ∌ h(η′)` | `1 < 2`; two limits at `σ(O)`; then `h^*D_i` is trivial near `c(x′)`, contradiction, so `J(h(η′)) = J(h(c(x′)))` | sound |
| 5.4 | `y = (u + w′, w′)`, weights `(1, √2)` | `v(u) = 1`, `v(w′) = √2`, `v = val_{(u,w′),(1,√2)}`; after blowing up `p`, `Mon(1, √2 − 1)` | sound |
| 5.5 | blow-up of a point of `E`; `xy·(x, y)`; the Chow step | `a_{E′} = 1`; `w₁ + w₂ + min(w₁, w₂)`; blow-up of a point off `Z` | statements sound; route: S01 |
| 5.6 | curve; `(1, √2)` after one blow-up | identity is the only log resolution (finite birational onto a normal curve); `ord_E(w) = 1 ≤ √2` | sound |
| 5.7 | `Spec ℚ`; `Spec ℚ[u]`; arc valuation | one trivial point, no divisorial one; star of rays; `1 + 0 < 2`, in no `QM(Y, D)` | sound |

## Dependency check

    depcheck: 46 roadmaps, 172 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Verified sound

- Read: every line of the README and of `Suggested.lean`; 23 declarations and the topology
  instance; 27 targets; all Check bullets, the computational ones recomputed (tables above), none
  false and none vacuous.
- Sibling citations resolved again at the current texts, with the hypotheses used: 45 sections.
  At the open heads: IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1 (c), 7.3 (c), 7.4,
  8.1, 11.2 (d), 12.1, 12.2 (a), 12.7; LocalUniformization §§1.1 (expansion lemma, applied with
  `B = 𝒪_{Y,c(x)} ⊆ A = 𝒪_{Y,η}`, where the `z_i` generate `B ∩ 𝔪_A`), 1.2, 2.2, 2.5, 6.3;
  ConeComplexesAndSubdivisions §§1.1, 1.3, 3.3, 5.1. On main: SchemeAndStackFoundations §§0.20,
  0.21, 0.22, 4.11, 4.12, 4.17; ResolutionOfSingularitiesCharacteristicZero §§7.5 (generically
  reduced, isomorphism over the whole regular locus), 7.7 (reduced `X`; applied here only on regular
  schemes, where it is an isomorphism off the zero locus); ArakelovGeometryAndAbelianHeightsPartII
  §§2.4, 7.6 (1); TropicalAndBerkovichArithmetic Conventions, §§0.1, 0.7, 0.22 (Hausdorff and compact
  asserted for proper `X` only, as the contract says), 6.1, 6.4 (uniform density of model
  functions); AdicCoefficientsAndComparisonsPartII §§PA.1.3, PA.1.7; LocalFieldsRamificationPartII
  §§5.1, 5.2; EtaleCohomologyFoundations §G.2; AdicSpacesPartIII §§R2.3, R2.8; StableReduction §1.4;
  DiamondsAndVStacks §D5.13; ClassicalAdicEtaleCohomology §2.4. Each exists and says what is used
  (the last five, cited for comparison or scope only, were confirmed by their headings), except the
  use of *chow_lemma* in 5.5 (S01).
- Pinned declarations opened: Mathlib `ContinuousMap.sublattice_closure_eq_top`,
  `Topology.IsQuotientMap.continuous_lift_prod_right`, `Real.continuousAt_rpow_of_pos`,
  `AlgebraicGeometry.Scheme.IdealSheafData` and its `support` (a `Closeds X`, so `≤` in the Lean
  file is inclusion), `AlgebraicGeometry.Scheme.fromSpecStalk`,
  `AlgebraicGeometry.Scheme.Hom.normalization`, the valuative criteria,
  `LocalSubring.exists_le_valuationSubring`, `AlgebraicGeometry.IsNoetherian`,
  `AlgebraicGeometry.IsLocallyNoetherian`; Tau Ceti `Valuation.centerIdeal`,
  `Valuation.mem_centerIdeal`, `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`,
  `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`,
  `TauCeti.AlgebraicGeometry.IsNormalScheme`,
  `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`: 17, all present in the files
  named.
- Source locators read against the text this round: 33 in 10 sources, chosen among those the first
  round left unread (MN Propositions 2.4.12, 3.1.6, 3.1.7, 3.1.9; BFJ16 §2.1, Proposition 2.2 and
  its proof, Theorem 3.1, Lemma 3.5, Propositions 3.6, 3.12, Corollaries 3.2, 3.9; JM Lemmas 4.6,
  4.7, Corollary 4.8, Theorem 4.9; BJ §§1.1.1, 1.1.3, 1.1.4, 1.1.5, Theorem 2.14, Lemma 2.15; BFJ08
  Lemma 1.10, Theorem 1.13; BdFFU Theorem 2.3; Th Proposition 1.11; dF Proposition 2.12, Lemma 2.13;
  Fa (4.6), (4.8), (4.11); BBT §§2.4.2, 3.3.2). All contain what is cited, with the signs the README
  gives (`|f|(x) ≤ |f|(ρ(x))`, `w(f) ≤ v(f)`, `φ ≤ φ ∘ p_𝒳`, `p_𝒳 ∘ p_𝒴 = p_𝒴`), except the setting
  of BFJ16 §2.1 in 1.7 (C01).
- Ownership: nothing new is stated since the first round; the two definitions repeated from
  IntegralClosureOfIdealsAndReductionsPartII live in this roadmap's namespace with identical bodies,
  and no declaration has the fully qualified name of another roadmap's.
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  machine path, `lemma`, `set_option`, `#eval` or extraction line number in the README, the Lean
  file or the manifest; single `import Mathlib`; no gap declared and none needed.

Source independence: 13 passages compared with 9 sources (the statements of 2.2, 2.5, 4.3, 5.3, 5.4, 5.5, 5.6 and 5.7 and the routes of 1.3, 2.6 and 4.3 beside Th, BBT, BFJ16, JM, MN, BFJ08, BdFFU, BJ and dF at their locators), none shared beyond what the mathematics forces (longest common run 4 words); largest share BFJ16, about 20 of 125 groups of locators; contents compared with BFJ16 (§§1–8): independent, its §§1–3 being spread over 2.4, 3.2, 4.3 and 5.4, and Layer 5 following JM §§3–4 only where the dependencies force it (5.1–5.3 before 5.4–5.7).

Research link: Layers 1–2 are the spaces of Thuillier 2007, Fantini 2018, Ben-Bassat–Temkin 2013 and de Felipe 2019; Layers 4–5 are the density and limit theorems used by Boucksom–Favre–Jonsson 2008 and 2016, Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–Jonsson 2022 for multiplier ideals, skeleta and pluripotential theory; rests on the README and the sources read.

## Not verifiable

- No Lean was run in this pass; the signatures compared are the elaborated types recorded for this
  head.
- The comparison Checks with LogCalabiYauPairs §§3.1–3.2 and the sentence on
  MultiplierIdealsOfPairsAndPointSeparation §9.10a: the sections exist at the open heads; the
  identifications were not recomputed this round.
- The corrections of sources that the README makes (Th Proposition 1.10 (2) and Définition et
  Proposition 4.4 (2), BdFFU Proposition 2.4 (b), JM Remarks 3.4, 4.11 and Corollary 4.10) were
  recomputed as mathematics (the counterexamples hold) but the source passages were not reopened;
  the first round read them.
- ZS2 (uncertified) and the scope-only locators of ACP, EGA1, Th §§3–4, Fa §§5–10, BJ §§3–4: not
  opened.

## Source issues

- none

## For the human reviewers

- **Ownership.** LogCalabiYauPairs (open, not in the merge order) §§3.1–3.3 plans dual complexes, cone complexes and monomial valuations over a field; README 5.1, 5.2, 5.5 state them on Noetherian schemes and compare (README, "Compared, not imported").
- **Scope.** The README proposes two roadmap names that no roadmap states: NormalizedLinksAndModelFunctionsPartII and ToroidalEmbeddings (README, "Outside this roadmap").
- **Licence.** Eleven of the fourteen sources are recorded in `packages/NormalizedLinksAndModelFunctions/sources.toml` with licence class `operator-local`; ZS2 is `uncertified` and supports only a sentence of the scope section.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a173a72065a6cad07ef819e72443c2d6b39d0505", "job": "RT-NormalizedLinksAndModelFunctions~2a", "model": "fable", "worker": "chris-x29"} -->
