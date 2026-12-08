<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27662#issuecomment-7517956337 -->
Red team round 2 pass b (claude) of a173a72

Verdict: accepted

**Source independence:** 16 passages compared with 6 sources (BJ, BdFFU, Th, Fa, dF, JM), none shared beyond formulas, standard names and lists of hypotheses; largest share BFJ16, 17 of 110 citation groups in Layers 1–5 (Fa and JM 15 each); contents compared with BFJ16: independent (its §1 feeds only 2.4 and 3.2, its §2 only 4.3–4.4, its §3 only 5.4–5.6, its §§4–8 nothing; Layers 1 and 2, 3.3, 4.1–4.2, 5.1–5.3, 5.5 and 5.7 have no counterpart in its sections).

**Research link:** Layers 1–2 put the spaces of Thuillier 2007, Fantini 2018 and de Felipe 2019 on one carrier; Layer 4 holds the density theorems of Boucksom–Favre–Jonsson 2008 and 2016 and Boucksom–Jonsson 2022; Layer 5 the limit theorems of Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–de Fernex–Favre–Urbinati 2015. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and two format notes, none blocking. Every item of the
first round is repaired at this head; one of the repairs left two docstring lines over the line
limit (N01).

Source independence: 16 passages compared with 6 sources (BJ, BdFFU, Th, Fa, dF, JM), none shared beyond formulas, standard names and lists of hypotheses; largest share BFJ16, 17 of 110 citation groups in Layers 1–5 (Fa and JM 15 each); contents compared with BFJ16: independent (its §1 feeds only 2.4 and 3.2, its §2 only 4.3–4.4, its §3 only 5.4–5.6, its §§4–8 nothing; Layers 1 and 2, 3.3, 4.1–4.2, 5.1–5.3, 5.5 and 5.7 have no counterpart in its sections).

Research link: Layers 1–2 put the spaces of Thuillier 2007, Fantini 2018 and de Felipe 2019 on one carrier; Layer 4 holds the density theorems of Boucksom–Favre–Jonsson 2008 and 2016 and Boucksom–Jonsson 2022; Layer 5 the limit theorems of Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–de Fernex–Favre–Urbinati 2015. Rests on the README and on the sources read.

## Round 1, item by item

Round 1 had no finding; its four small corrections and two format notes stand as follows at this head.

- **Pass a C01 and pass b C01 (docstring locators that did not contain the statement): repaired.**
  `CentredSeminorm.compactSpace` now reads "for `X` of finite type over a trivially valued field:
  Fantini, (2.17), (2.26); Thuillier, proof of Proposition et Définition 1.3, where the affine pieces
  are affinoid spectra"; Fantini (2.17) does say that the space is compact for finite type (Fa line
  355) and (2.26) that it is a compact analytic domain (Fa line 474). `CentredSeminorm.t2Space`
  carries no source locator any more and points to README 1.6. `NormalizedLink` cites "Fantini, (3.6);
  de Felipe, Definition 2.4", which are the two definitions of the quotient (Fa line 582, dF line
  285). `NormalizedLink.compactSpace` cites "de Felipe, Lemmas 2.5, 2.6, Proposition 2.9" for a closed
  point (dF lines 313, 339, 392) and gives the closed-slice argument for the general case.
- **Pass a C02 (the valuation `ν̄_{j−1}` of 2.6 was not defined when `j < r`): repaired.** The text
  now says "the image of the `j`-th coarsening in the residue field of the `(j − 1)`-th is the
  valuation ring of a height-one valuation `ν̄_{j−1}` … and equals it only when `j = r`", which is de
  Felipe's quotient ring (dF line 501). I recomputed the new third Check: on `𝔸³` with `ord_u`, then
  `ord_E`, then `ord_{w/z = 0}`, the second coarsening has `u, w, z` in its maximal ideal
  (`ord_E(w) = ord_E(z) = 1`), so `j = 2 < 3 = r`, and `π(ν)` has values `∞, 1, 1` on `u, w, z`; the
  last step alone would give `∞` on all of `𝔪`. No new error.
- **Pass a C03 (joint continuity of scaling was not justified for a cover that is not locally
  finite): repaired.** The route of 1.5 now says "the map `⊔_U U^ℶ → X^ℶ` is a quotient map, its
  product with the locally compact Hausdorff `ℝ_{>0}` is again one". Both library names exist at the
  pin with the hypotheses used: `Topology.IsQuotientMap.continuous_lift_prod_right` in
  `Mathlib/Topology/CompactOpen.lean` (under `[LocallyCompactSpace Y]`) and
  `Real.continuousAt_rpow_of_pos` in `Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean`
  (continuity of `(s, t) ↦ s^t` at every point with `t > 0`, the point `s = 0` included).
- **Pass a N01 (`SameOrbit` cited the wrong README section): repaired.** The docstring reads "the
  scaling action of `ℝ_{>0}` of README 1.5 (README 2.3)". The rewritten line is 103 characters long
  (N01 below).
- **Pass b C02 (`compactSpace` carried an unused `[IsLocallyNoetherian X]`): repaired.** The Lean
  signature is `theorem compactSpace [CompactSpace X] : CompactSpace (CentredSeminorm X)` and 1.2 says
  "compact when `X` is quasi-compact, with no Noetherian hypothesis". I rechecked the statement
  without the hypothesis: for any ring `A` and `q ∈ M₁(A)` with centre `𝔭`, `q(s) = 1` off `𝔭` and
  `q(a/s) = q(a)` is well defined on `A_𝔭`, so each piece is in bijection with the closed subset
  `M₁(A)` of `[0, 1]^A` and is compact for the induced topology; the supremum of the coinduced
  topologies is coarser than each of them, so a finite union of pieces is compact. Closedness of the
  pieces, which does need finiteness of intersections, is not used.
- **Pass b N01 (forward pointers in Checks): repaired, differently.** The pointers now say "below"
  (1.2 fourth bullet and first Check, 1.3, 1.5, 2.4, 3.1, 4.3); the `*Needs:*` lines are unchanged,
  which avoids a false cycle between 2.4 and 3.1.

## C01 — The barycentric blow-up of 5.5 is simple only for the family of irreducible components

In 5.5 a log resolution is called simple "when every nonempty `D_J` is irreducible", and the third
bullet says that blowing up the closures of all stratum points "gives a simple log resolution". A
family `(D_i)` in the sense of the Conventions may have a reducible member (its connected components
are then irreducible), and the blow-ups do not change that: for `X = 𝔸²_ℚ`, `𝔞 = (u(u − 1))` and
the identity with the one-member family `D₁ = V(u(u − 1))`, the stratum points are the generic points
of the two lines, blowing up their closures (Cartier divisors) is the identity, and `D_{{1}} = D₁`
is still reducible, so the result is not simple for this family; it is simple for the family
`(V(u), V(u − 1))`. The statement is true because the family is the reader's to choose, and the dual
complex of 5.1 does not see the indexing, but an implementer who keeps the strict transforms of the
given `D_i` as the family gets a false statement. Say in the definition, or in the bullet, that the
family is that of the irreducible components of `π⁻¹(Z)` (equivalently: `Δ(D_π)` is a simplicial
complex, two stratum points on the same set of irreducible components being equal).

## N01 — Two docstring lines of `Suggested.lean` are 103 characters long

The second line of the `SameOrbit` docstring and the third line of the `NormalizedLink.compactSpace`
docstring, both rewritten in the last round, exceed the 100-character limit of the Mathlib style.

## N02 — "A value group of rank at least two" in the route of 5.2 means rational rank

The value group `Σ ℤα_i ⊆ ℝ` has height one; the README uses "height" for the other notion (2.6) and
LocalUniformization §1.2 writes `rr`. "Rational rank at least two" removes the ambiguity.

## The pass: Lean declarations (23, and the unnamed topology instance)

Every declaration takes `{X : Scheme.{u}}` from a `variable` line of its section and writes each
hypothesis in its own signature. I compared the elaborated type of each declaration (as recorded for
this head) with its README statement: no binder is lost; the only change since round 1 is the
dropped instance of `compactSpace`.

| Declaration | Instances tried and values | Result |
|---|---|---|
| `kerIdeal`, `kerIdeal.isPrime` (proved) | zero ring: no seminorm (`p 1 = 1 ≠ 0 = p 0`); `k[u]`, `r^{ord₀}`: kernel `0`; trivial point of the origin: kernel `(u)` | needed to state `support`; not in the pinned libraries (`Valuation.supp` is for valuations) |
| `CentredSeminorm` | `Spec k`: one point; `Spec k[u]` at `(u)`: `r^{ord}` for `0 < r < 1` and the trivial point; at the generic point only the trivial absolute value; `|·|_∞` on `ℤ` excluded (`|2| = 2`) | README 1.2 |
| `support` | `x_r ↦` generic point, `σ(0) ↦ 0` | README 1.3 |
| topology instance | `⨆` of coinduced topologies: a set is open iff its trace on every piece is; finest topology making the inclusions continuous | the final topology of 1.2 |
| `map` (proved) | `u ↦ u²`: `x_r ↦ x_{r²}`; origin of `𝔸¹`: `↦ σ(0)` | README 1.4 |
| `absIdeal` | set nonempty (contains `0`), bounded by `1`; `⊤ ↦ 1`, `⊥ ↦ 0`; `(u)` at `x_r ↦ r`; `(u², uw)` at weights `(1, 2)`: `max(e⁻², e⁻³) = e⁻²` | README 1.6 |
| `compactSpace` | `∅`; `Spec A` non-Noetherian: `M₁(A)` closed in `[0,1]^A`; `⊔_ℕ Spec k`: infinite discrete, excluded by `[CompactSpace X]` | true |
| `t2Space` | doubled origin: twins separated by the ideal of the other origin (`0` against a positive value); same centre, `|f|(x) < |f|(y)`: `(f) + 𝔪^N` has values `max(|f|(x), |𝔪|(x)^N) < |f|(y)` for `N` large; the coherent extension exists because open immersions into a locally Noetherian scheme are quasi-compact | true |
| `puncturedTube` | `Z = ∅`, `Z = X`: empty; `𝔸¹`, `{0}`: `{x_r}` | README 2.1 |
| `SameOrbit`, `NormalizedLink` | `t = 1`, `1/t`, `st`: an equivalence; `0^t = 0`; `𝔸¹`, `{0}`: one class | README 2.3 |
| `slice` | `⊤`: `1 ≠ e⁻¹`, empty; `⊥`: `0 ≠ e⁻¹`, empty; `(u)`: `{x_{1/e}}`; `(u²)`: `{x_{e^{−1/2}}}` | README 2.3 |
| `NormalizedLink.compactSpace`, `.t2Space` | `Z = X`: empty; `⊔_ℕ 𝔸¹`, origins: infinite discrete link, excluded by `[IsNoetherian X]`; Hausdorffness through the slice of the radical ideal of `Z` | true |
| `exists_homeomorph_slice` | injectivity: `y = x^t` in the slice gives `e⁻¹ = e^{−t}`, `t = 1`; `𝔸²`, `𝔪`: `(2, 1)` is its own representative; `⊤`, `⊥`: both sides empty | true |
| `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0 ∈ 𝔸²`: weights `(1, √2) ↦ (1, √2 − 1)` in the chart `(u, w/u)`; `𝔸² ∖ {(1,0)} → 𝔸²` misses the points centred at `(1, 0)`, excluded by `[IsProper f]`; `Z = ∅`: empty to empty | true; `X′` is locally Noetherian because `f` is of finite type |
| `IsIntegralOverIdeal`, `idealIntegralClosure` | `uw` over `(u², w²)`: `T² − u²w²` with `u²w² ∈ I²`; coefficient of index above the degree is `0 ∈ I⁰` | bodies as in IntegralClosureOfIdealsAndReductionsPartII; another namespace, so no clash |
| `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `𝔸²`, `I = (u², w²)`: `J = (uw)` true on both sides, `J = (u)` false on both (`1 < 2` at weights `(1,1)`); `Spec k[u,w]/(uw)`, `Z = V(u)`, `I = (u)`, `J = (w)`: right side true (`∞ ≥ v(u)`), left false, excluded by `hZ'`; `Z = ∅`: `I = ⊤` | true; (⇒) by the integral equation and the ultrametric inequality, (⇐) by the supplier's §7.3 (c) with the field `κ(P)` covered by `P ∉ V(I)` |
| `exists_approx_log_absIdeal` | span is `{(log|𝔟| − log|𝔠|)/N}`; `log|𝔞| = −1` gives the constants; centres differ: `𝔠 + 𝔞^N` has values `min(0, N) = 0` and `min(v_y(𝔠), N) > 0`; `𝔸¹`: one point; empty slice: `n = 0` | true |
| `FlagIdeal`, `FlagIdeal.eval` | supremum over a bounded set: terms `e^l ≤ e^m` for `l ≤ m`, `0` for `l ≥ m′`, at most `e^{m′}` between; value at least `e^m > 0`; `𝔟` at weight `0`, `⊤` below `−1`: `max(log|𝔟|, −1)`; `⊤` for `l ≤ 1`: constant `1` | BJ (2.3) |
| `FlagIdeal.exists_approx_eval` | product family: zero from `M + M′ − 1` on, antitone; `max(log|𝔟|, −m)` separates once `m` exceeds the smaller value | true |

Headline theorems and their state: Hausdorffness and compactness of `X^ℶ` and of `NL(X, Z)`, the
slice homeomorphism, invariance under modifications, the integral-closure criterion, density on a
slice and density of flag-ideal functions are stated (nine theorems). Density of model functions in
`C(X^an, ℝ)` and the two limit theorems are named in the module docstring as not statable; I
confirmed at the pins that neither library has an analytification of schemes over a non-archimedean
field, strict normal crossings divisors, monomial valuations or integral closure of ideals. No
stand-in is used: the density theorem on the slice of `(ϖ)` is the general 4.1, not a substitute for
4.3. Nothing is padding: the proved declarations are needed to state `support`, `puncturedTube` and
the invariance theorem, and no theorem follows by one tactic or one library lemma.

## The pass: README targets (27)

| Target | Instances and values | Result |
|---|---|---|
| 1.1 | zero ring: empty; `ℤ`: `|·|₂` in, `|2|_∞ = 2` out; trivial norm is submultiplicative and subadditive (if `a + b ≠ 0` one summand is nonzero); image of `M₁(A_𝔭)` is `{p(s) = 1 for s ∉ 𝔭}`, closed | sound |
| 1.2 | `V = ⋃ D(f_i)`: centre in `V` iff some `p(f_i) = 1`; infinitely many origins: `σ(η)` is the limit of `x_r^{(n)}`, `r → 1`, in every piece, and an affine open holds at most one origin | sound |
| 1.3 | `c ∈ V(f)` is `p(f_i) < 1`, `s ∈ D(f)` is `p(f) > 0`; `c⁻¹(0) = {x_r} ∪ {σ(0)}` | sound |
| 1.4 | closed immersion: `M₁(A/I) = {p = 0 on I}`; non-affine images handled by finite closed covers of pieces | sound |
| 1.5 | `|1+1|_∞² = 4 > 2`; `p^t = p`, `t ≠ 1`: values in `{0, 1}` | sound |
| 1.6 | `(u², uw)` at `(1, 2)`: `min(2, 3) = 2`, times `(u)`: `3`; `v = ∞` iff all generators vanish at the support | sound |
| 1.7 | `𝔸¹`: image `{|u| ≤ 1}`; `ℙ¹`: `e^{deg}` centred at `∞`; injective ⇒ separated: two lifts of a discrete valuation ring have distinct centres (same centre forces equal local maps), and a trivial restriction would force both centres to be the support; `⊔_ℕ Spec k`: bijective, not proper | sound |
| 2.1 | `q ≤ (max q(f_i))ⁿ` on `IⁿÂ`; `k[[u]]`: `r^{ord}`; `p̂(f_i) = p(f_i)`, so supports correspond | sound |
| 2.2 | lift has centre over `Z` and support off `f⁻¹Z`; kernel of `𝒪_{X′,ζ′} → V` is the prime of `ξ′`; closedness over each piece | sound |
| 2.3 | `(2,1)`: value `min(2, 2) = 2` on `(u, w²)`, rescaled `(1, 1/2)`, value `1/2` on `𝔪`; image of the specialization: `ζ` has a generization off `Z` iff it lies on a component whose generic point is off `Z`; partial slice: `|t| = r > 0` forces `s ∉ V(t) ⊇ Z` | sound |
| 2.4 | units of `R` have value `1`; annulus `e⁻¹ ≤ |x| ≤ 1`; empty special fibre: empty | sound |
| 2.5 | `ℙ¹`, `∞`: `|1/u| = e^{−t} < 1`, with the other sign `e^t > 1`; `i_X(T) = U^an ∖ {centre in U}` | sound |
| 2.6 | the three Checks recomputed (above); surjectivity: a discrete valuation ring centred at `𝔮 ≠ 𝔪` composed with a real extension of `ν̄` has `j = 2` | sound |
| 3.1 | blown-up node: `N_E = 2`, `(1/2, 1/2)`; `A[t]/(πt − 1) = A[1/π] = F`, `π ∉ (πt − 1)`, local ring `F[t]_{(t − 1/π)}`; sections of a normal proper birational `Y′` are the integral closure `Ā[t]`, a submodule of a finite module; transcendence degrees `(d − 1) − (d − dim 𝒪_{X,ζ})` | sound |
| 3.2 | `log|𝔞| = log|ϖ^m𝔞| + m` (`|ϖ^m| = e^{−m}`); `(x, ϖ)`: `−1` at `x_E` (`v(x) = v(ϖ) = 1`) | sound |
| 3.3 | as in the Lean row; Rees valuations are centred in `V(I)` with minimal support, which is off `Z`; `⊔_ℕ 𝔸²` control | sound |
| 4.1 | max identity checked term by term; `−a` on `min(a, b) = 1` | sound |
| 4.2 | `𝔟 + (ϖ)`: weight `0` is `𝔟`, weight `−1` is `𝒪`, so `max(log|𝔟|, −1)`, as BJ Example 2.5 | sound |
| 4.3 | `φ_{𝒳_k}(x_E) = 0 + 0 + 2·(1/2) = 1`; `div(x) = E₁ + E`, value `1/2`; `ℙ¹_R`: `−1` at `x_E`, `0` at the Gauss point; separation by the ideal of `{c(y)}‾`, vertical because the centre lies in `𝒳_k`; `π_*𝒪(D + mA)` is a vertical fractional ideal | sound |
| 4.4 | `|f − φ_D| < ε`, `f(x_E) = 0`: `ε𝒳_k ± D ≥ 0`, `|f| ≤ 2ε`; closure of `X̄ ∖ X` has special fibre of dimension below `dim E`; the supplier's §2.4 states density for nontrivial discrete divisorial valuations in positive dimension | sound |
| 5.1 | `J(η) = J` by codimension; chain of three: `[1<2]` has `d₀ = 2`, `[2<3]` has `d₁ = 2`; with `2<1<3` vertex `2` is `d₁` of both | sound; Thuillier's independence claim is wrong (Source issues) |
| 5.2 | `Mon(1, 2)`: weights `(1, 1)` in the chart `(u, w/u)`, then `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`; `Mon(1, 0)(u + w) = 0` | sound; N02 |
| 5.3 | `(u, w − u)` with weights `(1, 2)`: `ρ = Mon(1, 1)`, `1 < 2`; centre off `Supp D` with a non-reduced generic local ring: `f` in the prime of `η` lies in the prime of `s(x)`, so `∞ ≤ ∞`; `D = V(u)`, `D′ = V(uw)`: both sides `a·ord_u`; `D′ = ∅`: fails, excluded by `h⁻¹(Supp D) ⊆ Supp D′`; inclusion of skeleta rederived from minimality and separatedness | sound |
| 5.4 | `Σ b_i v(E_i) = v(ϖ) = 1`; `e_j = δ_ij/b_j`; `y = (u + w′, w′)`: `v(u) = 1`, `v(w′) = √2`; `μ^*y_i` divides the monomial generator, hence is a unit times a monomial | sound |
| 5.5 | `a_{E′} = ord_{E′}(u) = 1`; `xy·(x, y)`: `w₁ + w₂ + min`; non-reduced `X` along `Z`: the closure of `X ∖ Z` is reduced, as the supplier's §7.7 asks; reducible member of the family | sound; C01 |
| 5.6 | `a_i ≥ 1` because `Supp D_π = V(𝔞·𝒪_Y)`; a product ideal invertible on a regular scheme has invertible factors; a component of `Y` inside `π⁻¹(Z)` would make `𝔞·𝒪_Y` zero there | sound |
| 5.7 | trivial `v`: `𝔪 = 0`, `𝔞_j + 𝔪ⁿ = 𝔞_j`; `Spec ℚ`: no divisorial valuation; arc valuation `1 + 0 < 2` | sound |

## Verified sound

- Declarations read: 23 of 23 and the topology instance, every line of `Suggested.lean`. Targets
  read: 27 of 27, every line of the README.
- Dependency check on the README against the merge order:

  ```
  depcheck: 46 roadmaps, 172 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. Every roadmap named in a `*Needs:*` line is on main or earlier in
  the merge order (IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization and
  ConeComplexesAndSubdivisions are open and earlier).
- Sibling citations resolved again at the cited roadmap's current text, 54 section citations in 15
  roadmaps (the three pointers of the scope section to DiamondsAndVStacks §D5.13,
  ClassicalAdicEtaleCohomology §2.4 and AlgebraicModuliForArithmeticGeometry §7.10.2 included): all
  headings exist. Statements reread against their use: TropicalAndBerkovichArithmetic
  §0.22 (any complete non-archimedean field; Hausdorff compact for proper `X`);
  ResolutionOfSingularitiesCharacteristicZero §7.5 (generically reduced, isomorphism over the whole
  regular locus) and §7.7 (reduced scheme, ideal nonzero at generic points, preserves `X ∖ V(J)` on
  a regular scheme); LocalUniformization §§1.1, 1.2 (weights in `ℝ_{≥0}^d`, minimality, centre the
  prime of the positive weights), 6.3; ConeComplexesAndSubdivisions §§1.1 (the two-quadrant Check),
  1.3; SchemeAndStackFoundations §4.17 (`SNCData`, `IsTransverse`, regular along `D`);
  ArakelovGeometryAndAbelianHeightsPartII §2.4; IntegralClosureOfIdealsAndReductionsPartII §§7.1 (c),
  7.3 (c), 12.7; AdicCoefficientsAndComparisonsPartII §§PA.1.3, PA.1.7;
  LocalFieldsRamificationPartII §§5.1, 5.2; EtaleCohomologyFoundations §G.2. The remaining sections
  were checked for existence and subject only.
- Library declarations at the pins, 17 opened: `Topology.IsQuotientMap.continuous_lift_prod_right`,
  `Real.continuousAt_rpow_of_pos`, `ContinuousMap.sublattice_closure_eq_top`, the three
  `eq_valuativeCriterion` statements, `LocalSubring.exists_le_valuationSubring`,
  `Scheme.Hom.normalization`, `Scheme.IdealSheafData.support` (a `Closeds X`),
  `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal`,
  `Scheme.IdealSheafData.isProper_blowupToBase`,
  `Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`,
  `TauCeti.AlgebraicGeometry.IsNormalScheme`,
  `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`.
- Source locators opened this round, 33: Fa (2.17), (2.26), (3.4), (3.6); dF Definition 2.4, Lemmas
  2.5, 2.6, Proposition 2.9, §2.3, Proposition 2.12, Lemma 2.13; Th Proposition 1.10, Définition et
  Proposition 4.4; BJ §2.1 with (2.1)–(2.6), Definition 2.1, Theorem 2.2, Lemma 2.3, Example 2.5,
  Theorem 2.14; BdFFU Definition 2.2, Proposition 2.4; JM Remark 3.4, Definition 3.5, Corollary
  4.10, Remark 4.11; BFJ16 Proposition 2.2, Corollaries 2.3, 2.4 and its table of contents; BFJ08
  Propositions 1.14, 1.15; MN Propositions 2.4.11, 2.4.12. Each contains what it is cited for.
- Checks tested: the README has 89 Check bullets; all were read against the statements of their
  sections and about 40 recomputed (the values are in the two tables); none false, vacuous or a
  restatement of the definition.
- Ownership: no other roadmap on main or among the open heads provided declares `CentredSeminorm`,
  `puncturedTube`, `NormalizedLink`, `FlagIdeal` or `kerIdeal`; the Berkovich spectrum, valuative
  points, monomial valuations, cone complexes and strict normal crossings divisors are cited to
  their owners and not restated.
- Policy: the pull request changes only the package folder; no pull-request number, process word or
  machine path in the README or the Lean file; no `lemma`, no `set_option`; one `import Mathlib`;
  the plan declares no gap and the README states none.

## Not verifiable

- LogCalabiYauPairs §§3.1–3.3 and MultiplierIdealsOfPairsAndPointSeparation §9.10a are cited for
  comparison only; neither is on main nor among the open heads provided for this pass, so the two
  comparisons (last Checks of 5.1 and 5.2, and the scope paragraph) were not reread this round.
- ZS2 is cited once, in the scope section, by its locator alone; its text was not read.
- No Lean was elaborated in this pass; the signatures were compared from the recorded elaborated
  types and by reading the source.

## Source issues

- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says that for every locally algebraic scheme the comparison map is onto the analytification exactly when the scheme is proper; it should be restricted to schemes of finite type, since an infinite disjoint union of points gives a bijection; affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), printed page 444: the source says the incidence complex, as a simplicial set, does not depend on the total order up to canonical isomorphism; it should be that only its geometric realization is independent (a chain of three components gives two non-isomorphic simplicial sets); affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b): the source says the retraction does not decrease the value of an ideal; it should be that it does not increase it, as the last paragraph of its own proof shows; affects a stated result.
- **Misprint** in BdFFU at the proof of Proposition 2.4: the source says the value of an ideal is convex on a face after showing each generator's value concave; it should be concave, as part (a) states; affects nothing.
- **Gap** in JM at Remark 3.4: the source says the coordinate divisors near the point extend to a log-smooth pair over the base by Remark 3.3; it should also deal with the exceptional locus, which need not lie in those divisors; affects the proof.
- **Gap** in JM at Corollary 4.10: the source says the pair can be taken adapted to an arbitrary valuation, a notion its Definition 3.5 gives only for quasi-monomial ones; it should drop that clause, which its proof does not use; affects a stated result.
- **Error** in JM at Remark 4.11: the source says divisorial valuations are dense in the valuation space without restriction; it should assume positive dimension, since in dimension zero the only valuation is the trivial one; affects a stated result.

## For the human reviewers

- Scope: Layer 5 states dual complexes, monomial points and blow-ups of strata that the open roadmap LogCalabiYauPairs §§3.1–3.3 also plans, for smooth varieties over a field; the README's scope section says so and compares them. Whether two statements may coexist is yours to decide.
- Scope: the README names two roadmaps that do not exist, NormalizedLinksAndModelFunctionsPartII and ToroidalEmbeddings, as proposed names for material outside it (scope section, first bullet of "Outside this roadmap").
- Licence: eleven of the fourteen sources are recorded in `sources.toml` as texts the operator holds locally, and ZS2 is uncertified; the README cites the arXiv numbering of the versions read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a173a72065a6cad07ef819e72443c2d6b39d0505", "job": "RT-NormalizedLinksAndModelFunctions~2b", "model": "fable", "worker": "chris-x26"} -->
