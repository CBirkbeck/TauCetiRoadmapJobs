<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27662#issuecomment-7516820798 -->
Red team round 1 pass b (claude) of 44443c8

Verdict: accepted

**Source independence:** 21 passages compared with 10 sources, none shared beyond formulas and lists of hypotheses; largest share JM, about 42 of 217 locators (BFJ16 about 41); contents compared with JM: independent (JM §§1–2 feed only 1.6 and 3.1, JM §§3–4 feed only 5.2–5.4 and 5.7, and Layers 1, 2 and 4 have no counterpart in its sections).

**Research link:** Layers 1–2 unify the spaces of Thuillier 2007, Fantini 2018 and de Felipe 2019; Layer 4 gives the density theorems of Boucksom–Favre–Jonsson 2008 and 2016 and Boucksom–Jonsson 2022; Layer 5 gives the limit theorems of Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–de Fernex–Favre–Urbinati 2015. Rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and one format note, none blocking.

## C01 — Four docstrings of `Suggested.lean` cite locators that do not contain the statement they are attached to

A reader who opens the cited place to see the source's version of the theorem finds something else,
and cannot tell which hypothesis of the source the roadmap drops. In
`TauCetiRoadmap/NormalizedLinksAndModelFunctions/Suggested.lean`:

- `CentredSeminorm.compactSpace` (line 131) cites Thuillier, Proposition 1.6 and Fantini, (2.21) for
  compactness. Thuillier's Proposition 1.6 is the existence and uniqueness of the morphism of locally
  ringed spaces from `X^ℶ` to `X` glued from the affine pieces (Th line 616); Fantini's (2.21)
  defines the specialization map and states its anticontinuity (Fa line 387). Neither mentions
  compactness. Compactness of the space is said in Fantini's (2.17) (Fa line 355) and (2.26) (Fa
  line 474); in Thuillier it follows from the affine pieces being spectra (Proposition et
  Définition 1.3 with Remarque 1.4), which is what README 1.1 already cites.
- `CentredSeminorm.t2Space` (line 137) cites Thuillier, Proposition 1.6 "for `X` of finite type over
  a field" for Hausdorffness; the same proposition says nothing about separation. Either drop the
  locator (the README proves the statement by its own route, 1.6) or cite the place where the
  source constructs the `k`-analytic space (Proposition et Définition 1.3).
- `NormalizedLink.compactSpace` (line 175) cites Fantini, (3.6), which only defines the quotient
  `T_𝔛` with its two topologies (Fa line 582); it asserts no compactness. De Felipe, Lemma 2.5
  (compactness of the space of centred semivaluations, dF line 313) with Lemma 2.6 (the slice, dF
  line 339) supports the closed-point case; for the general case the README's own route (a closed
  slice of the compact `X^ℶ`) is the proof, and the docstring can say so.

The README's own locator lists for 1.2, 1.3 and 2.3 are attached to groups of bullets and are
correct as they stand; only the docstrings need the change.

## C02 — `CentredSeminorm.compactSpace` carries `[IsLocallyNoetherian X]`, which neither the statement nor its route uses

The route of README 1.2 is "finitely many compact pieces, each the compact `M₁(𝒪(U))`". Each step
holds for every scheme: for an affine open `U` with ring `A`, every `q ∈ M₁(A)` has the prime centre
`𝔭 = {q < 1}` and extends to `A_𝔭` by `q(a/s) = q(a)` (README 1.1, last bullet, no Noetherian
hypothesis), so the piece `U^ℶ` maps onto the closed subset `M₁(A)` of `[0, 1]^A`, and with the
induced topology of the Lean instance it is compact; a quasi-compact `X` is a finite union of
such pieces. Instance: `X = Spec A` for any non-Noetherian `A` gives `X^ℶ = M₁(A)`, compact. The
hypothesis agrees with the README's standing generality (the space is defined there for locally
Noetherian `X`), so nothing is false; the author would either keep it for uniformity with
`t2Space`, where it is used (finite generation of ideals and coherent extension in 1.6), or drop
it from this one declaration and say in 1.2 that compactness needs only quasi-compactness.

## N01 — Three Checks point forward to later sections that their `*Needs:*` lines do not list

The Check of 2.4 on `Spec R[x]` uses `x_E` of 3.1; the last Check of 3.1 uses `Mon(η, 1)` of 5.2; the
fourth bullet of 4.3 says its image is "described in 5.6". None creates a cycle (each is a Check or
a pointer, not an input of a proof). Marking them "(Check only)" in the three `*Needs:*` lines would
let a reader of the build order see that.

## The pass: Lean declarations (23)

Section and instance context: every declaration takes `{X : Scheme.{u}}` from a `variable` line;
every hypothesis (`[IsLocallyNoetherian X]`, `[IsNoetherian X]`, `[CompactSpace X]`, `[IsProper f]`,
`hZ`, `hZ'`, `hI`) is written in the declaration's own signature. I compared the elaborated type of
each of the 23 declarations with its README statement: no binder is lost and nothing changed.

| Declaration | Instances tried, values on each side | Result |
|---|---|---|
| `kerIdeal` (def, proved) | `A = 0`: no `MulRingSeminorm` (`p 1 = 1 ≠ 0 = p 0`), vacuous; `A = k[u]`, `x_r`: kernel `0`; `σ(0)`: kernel `(u)` | ideal as stated; not in Mathlib or Tau Ceti at the pins (grep of `MulRingSeminorm` with `ker`, `Ideal`, `supp`: none) |
| `kerIdeal.isPrime` (instance, proved) | `1 ∉ ker` since `p 1 = 1`; `p(ab) = 0 ⇒ p a = 0 ∨ p b = 0` in `ℝ` | needed by `support`; kept |
| `CentredSeminorm` | `Spec k`: one point (`p ≡ 1` on `k^×`); `Spec k[u]` at `ζ = (u)`: `r^{ord}` (`0 < r < 1`) and the trivial point; `ζ` generic: only the trivial absolute value (`{p < 1} = 0`) | matches README 1.2; the archimedean `|·|_∞` on `ℤ` excluded by `le_one` (`|2| = 2`) |
| `CentredSeminorm.support` | `x_r ↦` generic point; `σ(0) ↦ 0` | matches 1.3 |
| topology instance | supremum of coinduced topologies = final topology (open iff open in every piece); empty `X`: empty type | matches 1.2; pieces over all affine opens, so the closed-embedding claim of 1.2 was checked for non-separated `X` (`U ∩ V` a finite union of affine opens, each piece compact in a Hausdorff space) |
| `CentredSeminorm.map` (proved) | `u ↦ u²` on `𝔸¹`: `x_r ↦ x_{r²}` (`|u| = r²`); origin `↪ 𝔸¹`: `↦ σ(0)` | matches 1.4; defined for every morphism, as the README says |
| `CentredSeminorm.absIdeal` | set nonempty (`0`), bounded by `1`; `⊤ ↦ 1`; `⊥ ↦ 0`; `(u)` at `x_r ↦ r`; `(u², uw)` at `(1, 2) ↦ e⁻²` | matches 1.6; `sSup` is attained for locally Noetherian `X` (finitely many generators), which every theorem using it assumes |
| `CentredSeminorm.compactSpace` | `X = ∅`: empty; `Spec A`: `M₁(A)` closed in `[0,1]^A`; non-quasi-compact `⊔_ℕ Spec k`: infinite discrete, not compact, excluded by `[CompactSpace X]` | true; C02 |
| `CentredSeminorm.t2Space` | doubled origin: twins separated by the ideal of the other origin (`v = 0` against `v > 0`); line with infinitely many origins: same argument, the functions `|𝔟|` are continuous for the final topology | true |
| `puncturedTube` | `Z = ∅`, `Z = X`: empty; `𝔸¹`, `Z = {0}`: `{x_r}`; `𝔸²`, `0`: contains the point with support `w = 0` | matches 2.1 |
| `SameOrbit` | `t = 1` reflexive; `0^t = 0` for `t > 0` (junk value harmless); `x_r ~ x_{r^t}`; `σ(0)` alone in its class | the orbit relation of 1.5 (every germ is a germ of a section over an open) |
| `NormalizedLink` | `𝔸¹, 0`: one point; `Z = X`: empty | matches 2.3 |
| `slice` | `𝔞 = ⊤`: `absIdeal = 1 ≠ e⁻¹`, empty; `𝔞 = ⊥`: `0 ≠ e⁻¹`, empty; `(u)`: `{x_{1/e}}`; `(u²)`: `{x_{e^{-1/2}}}` | matches 2.3 |
| `NormalizedLink.compactSpace` | `Z = X`: empty, compact; non-Noetherian control `⊔_ℕ 𝔸¹` with `Z` the origins: infinite discrete link, not compact, excluded | true (slice by the radical ideal of `Z`, closed in the compact `X^ℶ`) |
| `NormalizedLink.t2Space` | as above; doubled origin with `Z` one origin: one point | true |
| `exists_homeomorph_slice` | `⊤`, `⊥`: both sides empty; `𝔸²`, `𝔪`: `(2,1) ↦` class of `(2,1)`; inclusion `slice ⊆ puncturedTube`: `e⁻¹ < 1` forces centre in `V(𝔞)` (uses finite generation), `e⁻¹ > 0` forces support outside | true |
| `exists_homeomorph_puncturedTube_of_isProper` | `Z = ∅`, `Z = X`: empty to empty; blow-up of `0 ∈ 𝔸²`: `(1, √2) ↦` chart point `(1, √2 − 1)`; open immersion `𝔸² ∖ {(1,0)}` (not proper): misses the points centred at `(1, 0)`, excluded by `[IsProper f]` | true; `X'` needs no hypothesis (proper over locally Noetherian) |
| `IsIntegralOverIdeal`, `idealIntegralClosure` | zero ring: `p = 1` has the root; `i > natDegree`: coefficient `0 ∈ I⁰`; `xy` over `(x², y²)`: `T² − x²y²`, `x²y² ∈ I²` | bodies identical to those in IntegralClosureOfIdealsAndReductionsPartII's `Suggested.lean` (lines 53–61 at its open head); different namespace, so no clash of fully qualified names |
| `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `𝔸²`, `Z = 0`, `I = (u², w²)`: `J = (uw)` both sides true, `J = (u)` both false (`1 < 2` at `(1,1)`); `Z = ∅`: `I = ⊤`, both true; `Spec k[u,w]/(uw)`, `Z = V(u)` (interior nonempty), `I = (u)`, `J = (w)`: right side true, left false, excluded by `hZ'`; `U = ⊥`: zero ring, trivial | true; both directions checked against §7.3 (c) of the supplier, including the field `κ(P)` (`P ∉ V(I)`) |
| `exists_approx_log_absIdeal` | `𝔞 = ⊤, ⊥`: empty slice; `𝔸¹`, `(u)`: one point, constants `q·log|𝔞| = −q` dense in `ℝ`; `𝔟 = (w)` at the point with support `w = 0`: `log 0` junk, excluded by `𝔟.support ≤ 𝔞.support` | true (`𝔟 + 𝔟′`, `𝔟𝔟′` keep the cosupport; separation by `𝔠 + 𝔞^N`) |
| `FlagIdeal`, `FlagIdeal.eval` | supremum over `ℤ` is over a set bounded above (`0` for `l ≥ m′`, `≤ e^m` for `l ≤ m`) and `≥ e^m > 0`; constant `1`: `⊤` for `l ≤ 1`; `𝔟 + (ϖ)`: `max(log|𝔟|, −1)` | matches 4.2 and BJ (2.3) |
| `FlagIdeal.exists_approx_eval` | `X = ∅`; `Spec k`: one point, integers and their `ℚ`-span; `𝔸¹`: `max(log r, −1)` separates `x_r` for `r > e⁻¹`, `max(·, −m)` the rest | true |

Headline theorems of the README and where they stand: Hausdorffness, compactness, slices and
invariance of `NL(X, Z)` (stated: four theorems); the integral-closure criterion (stated); density on
slices and density of flag-ideal functions (stated); density of model functions in `C(X^an, ℝ)`
(not statable: no analytification of a scheme at the pins, named in the docstring); the limit
theorem for a pair and for `Val_X` (not statable: no strict normal crossings divisors, log
resolutions or monomial valuations at the pins, named in the docstring). I confirmed the absences by
grep: Tau Ceti has no `StrictNormalCrossings`/`SNCData` and no monomial valuation; its only
"Berkovich" material is the rank-one part of the adic disc; `CartierDivisor` exists as the docstring
says (`TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean`). Nothing is padding: the two proved
declarations and `map` are needed to state `support`, `puncturedTube` and the invariance theorem;
no declaration is one tactic from the library; none mirrors a Check.

## The pass: README targets (27)

| Target | Instances and values | Result |
|---|---|---|
| 1.1 | `A = 0`: empty; `ℤ`: `|·|₂` in, `|·|_∞` out (`2 > 1`); localisation: `p(s) = 1` for `s ∉ 𝔭`, image closed | sound |
| 1.2 | `Spec k[u]`; doubled origin (glued along `{|u| = 1}`, Hausdorff); infinitely many origins: every neighbourhood of `σ(η)` meets every `Uₙ^ℶ ∖ {|u| = 1}` and an affine open contains at most one origin | sound |
| 1.3 | `c⁻¹(0) = {x_r} ∪ {σ(0)}` open; values in `{0,1}` iff `{p<1} = {p=0}` iff `c = s` | sound; supplier §7.1 (c) gives the DVR for `ζ ≠ ξ` |
| 1.4 | closed immersion: `M₁(A/I) = {p|_I = 0}`; open immersion onto `c⁻¹(U)`, closed by anticontinuity | sound |
| 1.5 | `|1+1|² = 4 > 2`; `p^t = p`, `t ≠ 1` forces values `0, 1` | sound; the comparison with the power homeomorphism of ArakelovGeometryAndAbelianHeightsPartII §7.6 (1) matches that section (`ℚ₂`, `a = 2`, `1/2 → 1/4` is its own Check) |
| 1.6 | `(u², uw)` at `(1, 2)`: `min(2, 3) = 2`, times `(u)`: `3`; separation at one centre: `max(|f|(x), |𝔪|^N(x)) < |f|(y)` for `N` large | sound |
| 1.7 | `𝔸¹` (image the unit disc), `ℙ¹` (bijective), doubled origin (not injective), `⊔_ℕ Spec k` (bijective, not proper); injective ⇒ separated by a DVR of `κ(ξ)` with two centres (`X` locally Noetherian, so quasi-separated) | sound; the correction of Th Proposition 1.10 (2) is right (Source issues) |
| 2.1 | `Z = ∅`, `X`; completion: `q ≤ (max q(fᵢ))ⁿ` on `IⁿÂ`, so every point of the tube of `V(IÂ)` is continuous and determined on `A`; `k[[u]]` | sound |
| 2.2 | chart `(u, w/u)`: `(1, √2 − 1)`; non-proper control; `u ↦ u²` double count | sound |
| 2.3 | `(2,1) ↦ (1, 1/2)`: values `2` on `(u, w²)` and `1/2` on `𝔪`; `Spec k[u,w]/(uw)`, `Z = V(u)`: image of the specialization is the origin; functoriality: `f⁻¹(Z′) = Z` gives `c ∈ Z′`, `s ∉ Z′` | sound |
| 2.4 | disc, annulus (`e⁻¹ ≤ |x| ≤ 1`, interior reduces to the node), empty special fibre; flatness gives `Z ∩ (X∖Z)‾ = 𝒳_k` | sound; the edge length `v(ϖ) = 1` is the supplier's convention (TropicalAndBerkovichArithmetic, Conventions) |
| 2.5 | `ℙ¹`, `∞`: `e^{t·deg}`, `|1/u| = e^{−t} < 1`; with the other sign `|1/u| = e^t > 1`; `ν(𝔪) = 1` forces `ν ≥ 0`, units to `0`, support `≠ 𝔪` | sound; BFJ08 Definition 1.3 has the fixed point `ν₀` as the README's Check says |
| 2.6 | lexicographic `ν`: `j = 2`, image `ord_w` on `𝒪/(u)`; surjectivity: a rank-one extension of `ν̄` to the residue field of a valuation ring dominating `𝒪_𝔮` | sound |
| 3.1 | blown-up node: `ord_E(x) = ord_E(y) = 1`, `N_E = 2`, `v = (1/2, 1/2)`; non-Japanese example: `A[t]/(πt − 1) = F`, `𝒪_{Y,η} = F[t]_{(t − 1/π)}`, global sections of a normal `Y′` would be `Ā[t]`; transcendence degrees `(dim X − 1) − (dim X − dim 𝒪_{X,ζ})` | sound |
| 3.2 | `(x, ϖ)`: `max(log|x|, −1)`, `−1` at `x_E`; `log|ϖ⁻¹𝒪| = 1`; blow-up of an integral model is integral and dominant, so flat | sound |
| 3.3 | as in the Lean row; quasi-compactness control on `⊔_ℕ 𝔸²`; Rees valuations: `I(U)` in no minimal prime because `Z` is nowhere dense, which is the hypothesis of the supplier's §12.2 (a) | sound |
| 4.1 | `max(log|𝔟|−log|𝔠|, log|𝔟′|−log|𝔠′|) = log|𝔟𝔠′+𝔟′𝔠| − log|𝔠𝔠′|` checked termwise; `−a` on `min(a,b) = 1` | sound |
| 4.2 | `t·φ` for `t = p/q`: `(1/q)·φ` of `(𝔞_λ^q)` at weight `pλ`; `max(log|𝔟|, −t)` | sound; hypotheses of BJ Theorem 2.2 not used, as claimed |
| 4.3 | `φ_{𝒳_k}(x_E) = 0 + 0 + 2·(1/2) = 1`; `div(x) = E₁ + E`, value `1/2`; `ℙ¹_R`: `−1` at `x_E`, `0` at the Gauss point; effectivity on a normal model is read on the `ord_E` | sound |
| 4.4 | `|f − φ_D| < ε` and `f(x_E) = 0` give `ε𝒳_k ± D ≥ 0`, `|f| ≤ 2ε`; `Spec K`; `ℙ¹_k` | sound; the supplier (ArakelovGeometryAndAbelianHeightsPartII §2.4) states density for "nontrivial discrete divisorial valuations of `k(S)/k`", which is what the route uses |
| 5.1 | chain of three curves: orders `1<2<3` and `2<1<3`, vertex `2` is a `d₀` and a `d₁` in the first only; two curves meeting twice: circle; disconnected `D_i`: its components stay distinct vertices in the colimit (specialization chains stay in one connected component) | sound; the correction of Th 4.4 (2) is right (Source issues) |
| 5.2 | `Mon(1, 2)`: two blow-ups, `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`; `Mon(1,0)(u + w) = 0`; properness of `Mon` onto its image (bounded coordinates) | sound |
| 5.3 | `(u, w − u)` weights `(1, 2)`: `ρ = Mon(1,1)`, `1 < 2`; two axes with `D = V(u − 1)`: `Sk` is the ray from `σ(η₁)` and the isolated `σ(η₂)`, `W` contains a connected set through both, so no continuous retraction at all; third bullet: `i ∈ J(h(c(x′)))` gives `h^*z_i` a non-unit, hence `h(η′) ∈ D_i` | sound; the correction of BdFFU Proposition 2.4 (b) is right (Source issues) |
| 5.4 | `ℙ¹_R` blown up: `⟨e_j, E_i⟩ = δ_ij/b_j`; `y = (u + w′, w′)`: `v(u) = 1`, `v(w′) = √2`, `E = {y₁ = y₂}`; blow-up of `p` separates the three lines | sound; the objection to JM Remark 3.4 is right (Source issues) |
| 5.5 | `𝔪` on `𝔸²`: `a_{E′} = min(1, 2) = 1`; `xy·(x, y)`: `w₁ + w₂ + min`; `Z = X`, `𝔞 = 0`: no resolution; supplier §7.7 needs a reduced scheme and an ideal nonzero at generic points, both supplied (closure of `X ∖ Z` is reduced, `Z` nowhere dense) | sound |
| 5.6 | cone version from the slice version by equivariance; points with non-generic support lift (support outside `π⁻¹(Z)`); `ord_E(w) = 1 ≤ √2`; dimension one: an isolated point over `Z` is excluded because `𝔞·𝒪 = 0` there | sound |
| 5.7 | `Spec ℚ`; `Spec ℚ[u]`; trivial `v`: `𝔪 = 0`, `𝔞_j + 𝔪ⁿ = 𝔞_j`, `Z` nowhere dense; arc valuation `1 + 0 < 2` | sound; both corrections of JM are right (Source issues) |

## Verified sound

- Declarations read: 23 of 23, every line of `Suggested.lean`. Targets read: 27 of 27, every line of
  the README.
- Dependency check, run on the README against the merge order:
  `depcheck: 46 roadmaps, 172 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Sibling citations checked at the cited roadmap's current text, 50 section citations in 12
  roadmaps, all present and saying what is attributed to them:
  TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7, 0.8, 0.9, 0.15, 0.19, 0.22 (any complete
  non-archimedean field, the general valued-field setting; Hausdorff compact for proper `X`), 0.23,
  0.28, 0.31, 6.1, 6.4 and its Conventions; IntegralClosureOfIdealsAndReductionsPartII (open head)
  §§5.1, 5.2, 7.1 (c), 7.3 (c), 7.4, 8.1, 11.2 (d), 12.1 (a), 12.2 (a), 12.7 (a); LocalUniformization
  (open head) §§1.1, 1.2, 2.2, 2.5, 6.3; ConeComplexesAndSubdivisions (open head) §§1.1, 1.2, 1.3,
  3.3, 5.1; SchemeAndStackFoundations (main) §§0.20, 0.21, 0.22, 4.11, 4.12
  (*modification_domination*, *chow_lemma*), 4.17 (`SNCData`, `IsTransverse`);
  ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; ArakelovGeometryAndAbelianHeightsPartII
  §§2.4, 7.6 (1); AdicCoefficientsAndComparisonsPartII §§PA.1.3, PA.1.7 (ids used inside its
  sections 1.1 and 1.5); LocalFieldsRamificationPartII §§5.1, 5.2 (5.2 is a bold label inside 5.1);
  EtaleCohomologyFoundations §G.2; AdicSpacesPartIII §R2.8; StableReduction §1.4. The two comparisons
  with roadmaps that are open and not in the merge order (LogCalabiYauPairs §§3.1–3.3,
  MultiplierIdealsOfPairsAndPointSeparation §9.10a) were read at their heads; both are comparisons,
  not `*Needs:*` edges.
- Library declarations checked at the pins, 22: `MulRingSeminorm`, `MulRingSeminorm.ext`,
  `ContinuousMap.sublattice_closure_eq_top`, `Set.SeparatesPointsStrongly`,
  `Scheme.IdealSheafData.support` (a `Closeds X`), `Scheme.fromSpecStalk`,
  `Scheme.Hom.normalization`, `Scheme.Hom.stalkMap`, the three valuative criteria,
  `LocalSubring.exists_le_valuationSubring`, `IsLocallyNoetherian`, `IsNoetherian`;
  `Valuation.centerIdeal`, `mem_centerIdeal`, `isPrime_centerIdeal` (stated for a ring `K` with an
  `R`-algebra structure, so `R = K = A` is admissible), `blowup`, `isProper_blowupToBase` (needs
  finitely generated ideals on affine opens, as the contract says),
  `isEffectiveCartier_comap_blowupToBase`, `IsNormalScheme`,
  `isFinite_fromNormalization_of_isJapanese`.
- Ownership by object: no roadmap on main or open states the space of centred seminorms of a
  scheme, punctured tubes in this sense, normalized links or flag ideals (the only other mentions
  are the consumer lines of LocalUniformization and ConeComplexesAndSubdivisions). Dual complexes and
  skeleta: TropicalAndBerkovichArithmetic Layer 2 has skeleta of curves from semistable vertex sets
  over an algebraically closed field, a different carrier; LogCalabiYauPairs overlaps as the README's
  scope section says (For the human reviewers). No declaration of `Suggested.lean` has the fully
  qualified name of a declaration of another roadmap.
- Locators: about 45 opened and read against the text (Th Propositions 1.6, 1.10, Définition et
  Proposition 4.4; Fa (2.17), (2.21), (2.26), (3.4)–(3.6), (3.11), (3.13); dF Definition 2.4, Lemmas
  2.5, 2.6, 2.8, Propositions 2.9, 2.12; BFJ08 Definition 1.3, Propositions 1.14, 1.15; JM
  Definitions 3.2, 3.5, Remarks 3.3, 3.4, 4.11, Corollaries 4.8, 4.10, Lemma 4.1, Theorem 4.9;
  BdFFU Proposition 2.4; BJ (1.1)–(1.3), (2.1)–(2.6), Definition 2.1, Theorem 2.2, Lemma 2.3,
  Example 2.5, Theorem 2.14; BFJ16 Propositions 2.2, 3.12, Corollaries 2.3, 2.4, 3.2; MN (1.9.1),
  (2.2.1), (2.4.1), Proposition 2.4.12; BBT Proposition 4.5.1; HS Definitions 1.1.1, 10.1.1,
  Theorem 6.8.3); about 100 more confirmed to exist under the cited number.
- Checks tested: all 88 Check bullets read; every computational one recomputed (values in the tables
  above), none false, none vacuous. The six bullets that compare with another roadmap (1.5, 2.4 twice,
  5.1 twice, 5.2) were checked for the cited section and its convention, not re-derived.
- Policy: the pull request changes only the package folder; no process words, pull-request numbers,
  `lemma`, `set_option`, `#eval`, machine paths or line-number locators in the README, the Lean file
  or the manifest; no gaps declared, none needed.

## Not verifiable

- ZS2 (cited once, in the scope section, for models of a function field): recorded as
  uncertified; not opened.
- The remaining locators of BFJ16 §3 (Theorem 3.1, Definition 3.4, Lemma 3.5, Proposition 3.6,
  Corollary 3.9, Theorem 3.15), MN §3.1 and JM §4.2–4.3 were confirmed to exist under the cited
  numbers but their texts were not compared line by line with the README's restatements in 5.3–5.4.
- No Lean was run in this pass; the comparison of signatures is against the elaborated types as
  given, not a fresh elaboration.

Source independence: 21 passages compared with 10 sources, none shared beyond formulas and lists of hypotheses; largest share JM, about 42 of 217 locators (BFJ16 about 41); contents compared with JM: independent (JM §§1–2 feed only 1.6 and 3.1, JM §§3–4 feed only 5.2–5.4 and 5.7, and Layers 1, 2 and 4 have no counterpart in its sections).

Research link: Layers 1–2 unify the spaces of Thuillier 2007, Fantini 2018 and de Felipe 2019; Layer 4 gives the density theorems of Boucksom–Favre–Jonsson 2008 and 2016 and Boucksom–Jonsson 2022; Layer 5 gives the limit theorems of Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–de Fernex–Favre–Urbinati 2015. Rests on the README and the sources read.

## Source issues

- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says that for every locally algebraic scheme the comparison map is an isomorphism onto the analytification exactly when the scheme is proper; it should be: if proper then onto, with the converse only for schemes of finite type (an infinite disjoint union of points is a counterexample); affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), printed pages 443–444: the source says the incidence complex, as a simplicial set, is independent of the total order up to canonical isomorphism; it should be that only its geometric realization is (a chain of three curves gives non-isomorphic simplicial sets for two orders); affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b): the source says the retraction does not decrease the value of an ideal; it should be the opposite inequality, as its own proof and its equality case show; affects a stated result.
- **Gap** in JM at Remark 3.4: the source extends the coordinate divisor to a log-smooth pair through Remark 3.3; it should also treat the case where the exceptional locus meets the neighbourhood outside that divisor, where Remark 3.3 does not apply; affects the proof.
- **Error** in JM at Corollary 4.10: the source says the pair can be chosen adapted to an arbitrary valuation; it should omit "adapted", which Definition 3.5 defines only for quasi-monomial valuations and the proof does not use; affects a stated result.
- **Gap** in JM at Remark 4.11: the source says divisorial valuations are dense in the valuation space with no hypothesis on dimension; it should assume positive dimension (in dimension zero the only valuation is trivial); affects a stated result.

## For the human reviewers

- Scope overlap: LogCalabiYauPairs (open, not in the merge order) §§3.1–3.3 plans dual complexes, cone complexes, monomial valuations and blow-ups of strata over a field; README 5.1, 5.2, 5.5 state them on Noetherian schemes and say why (README, Scope and ownership). Which roadmap owns the common case is a human decision.
- Licence: eleven of the fourteen sources are recorded in `packages/NormalizedLinksAndModelFunctions/sources.toml` with licence class `operator-local`; the README cites their arXiv versions. No reuse of tables, figures or lists was found.
- Not tested: ZS2 is uncertified and was not read; it supports no target, only a sentence of the scope section.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "44443c856d1aac4b67ddb033a089bff81224a650", "job": "RT-NormalizedLinksAndModelFunctions~1b", "model": "fable", "worker": "chris-x26"} -->
