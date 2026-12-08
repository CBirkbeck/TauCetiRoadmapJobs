<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27487#issuecomment-7507211063 -->
Review (claude) of 6be7f18

Verdict: needs_changes

**Source independence:** 11 passages compared with 9 sources (the Models convention with MN (2.2.1); 1.3 with Th 1.9; 1.6 with BJ (1.1)–(1.2); 2.3 with Fa (3.14); 2.5 with dF Lemma 2.6; 4.1 with BFJ08 1.15; 4.2 with BJ §2.1; 4.4 with BFJ16 2.4; 5.1 with Th 4.4; 5.3 with BdFFU §2.2; 5.4 with JM 3.2), none shared beyond what a definition forces; largest share BFJ16, 20 of about 124 locators; contents compared with BFJ16 (§1 preliminaries, §2 models and model functions, §3 dual complexes, then metrics): independent.

**Research link:** the layers state the valuation-space limit theorems of Jonsson–Mustaţă (2012), Boucksom–Favre–Jonsson (2008, 2016) and Boucksom–de Fernex–Favre–Urbinati (2015) and the skeleta of Mustaţă–Nicaise (2015) on Thuillier's (2007) and Fantini's (2018) spaces; these papers use them for multiplier ideals, weight functions and non-archimedean Monge–Ampère theory. Rests on the README's consumers section and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 1.7, "`i_X` is bijective exactly when `X` is proper over `k`" is false for a scheme locally of finite type that is not quasi-compact

   An implementer who states the valuative description as written proves a false converse, and a consumer could deduce properness from a bijection.

   Take `X` the disjoint union of countably many copies of `Spec k`. It is locally of finite type and separated over `k`, and not quasi-compact, so not proper. A point of `X^ℶ` is a point `ζ` with a seminorm bounded by one on the field `𝒪_{X,ζ} = k`, which is the trivial one; a point of `X^an` is a point `ξ` with an absolute value on `κ(ξ) = k` extending the trivial one, again the trivial one. So `i_X` is the identity of a countable set, a bijection (indeed a homeomorphism of discrete spaces). An infinite chain of projective lines gives a connected example. The valuative criterion of universal closedness needs a quasi-compact morphism, and the standing hypothesis of 1.7 (line 250) is only "locally of finite type". The source has the same slip (Th Proposition 1.10 (2), `Th` line 776, stated for every locally algebraic `k`-scheme; see Source issues); de Felipe states it for varieties (`dF` line 262).

   Smallest change, in the second bullet of 1.7 (line 257): "bijective when `X` is proper over `k`, and for `X` of finite type only then". On the instance above the corrected sentence asserts nothing false. The injectivity half is unaffected (a locally Noetherian scheme is quasi-separated, and the criterion of separatedness then applies).

2. **F02** (P2) In 3.3, the reduction to "finitely many points" given by Rees valuations needs `Z` quasi-compact

   Section 3.3 assumes only `X` locally Noetherian (line 583), and then says that it suffices to test the finitely many points of `T(X, Z)` given by the Rees valuations of the `I(U)` for `U` in a finite affine cover of a neighbourhood of `Z` (lines 586–588). Such a cover need not exist, and no finite set of points can do the job.

   Take `X` the disjoint union of planes `𝔸²_k` indexed by `ℕ`, `Z` the set of the origins (closed, nowhere dense), `I` the ideal of `Z`. A neighbourhood of `Z` meets every plane, so it is not quasi-compact and has no finite affine cover. For any finite set `F` of points of `T(X, Z)` choose a plane `m` containing no centre of a point of `F`, and let `J` be `𝒪` on that plane and `I` on the others: `v_x(J) = v_x(I)` at every `x ∈ F`, yet on the plane `m` the unit `1` is not in the integral closure of `𝔪`. The first two assertions of 3.3 are local and are not affected; I checked them on `I = (u², uw)`, `J = (u)` in `𝔸²` with `Z = V(u)` (at a point with `v(u), v(w) > 0`, `v(J) = v(u) < v(u) + min(v(u), v(w)) = v(I)`, and `u ∉ u·(u, w) = Ī`).

   Smallest change: begin the sentence with "If `Z` is quasi-compact (for instance `X` Noetherian), it suffices …". Then on the instance above the sentence makes no claim.

3. **F03** (P2) In 5.3, the retraction `ρ_{Y,D}` is not defined, and cannot be continuous, when two irreducible components of `Y` meet away from `Supp D`

   The standing hypothesis of Layer 5 (lines 764–765) asks `Y` to be regular only at the points of `Supp D`, and 5.1 deliberately allows several components of `Y` (one zero cell each). The definition of `ρ` (lines 860–861) sends a point whose centre lies off `Supp D` to the zero cell of "the component of `Y`", which is not unique at a point on two components.

   Take `Y = Spec k[u, w]/(uw)`, the two axes meeting at the origin `O`, and `D = V(u − 1)`, the reduced point `(1, 0)`; `Y` is regular there and `D` is a strict normal crossings divisor. Let `x_t` be the point with support the generic point `η₁` of the axis `w = 0`, centre `O` and `v(u) = t`, and `y_t` its twin on the axis `u = 0` with `v(w) = t`. Both lie in `W(Y, D)`, both have `v(D) = 0`, and both tend to the trivial point `σ(O) ∈ W(Y, D)` as `t → ∞` (the limit seminorm has `|u| = |w| = 0`). The stated inequality `v_{ρ(x)}(f) ≤ v_x(f)` forces `ρ(x_t) = σ(η₁)` (at `σ(η₂)` the value of `u` is `∞ > t`) and `ρ(y_t) = σ(η₂)`. So `ρ` has two different limits at `σ(O)`: no map with the properties of the first two bullets is continuous on `W(Y, D)`.

   Every use of 5.3 in 5.4–5.7 has `Y` regular, where distinct components are disjoint and the problem does not arise. Smallest change: in 5.3 add the hypothesis that distinct irreducible components of `Y` are disjoint (for instance `Y` normal), and add the instance above as a negative-control Check. Under that hypothesis the zero cell of a point is locally constant and the route of 5.3 goes through.

4. **F04** (P2) The dual complex and cone complex of a strict normal crossings divisor, its monomial valuations and the subdivision by stratum blow-ups have a second owner, LogCalabiYauPairs, and the Scope says there is none

   "No other roadmap owns these objects" (line 1109) is not true at the heads I read. The open pull request that adds LogCalabiYauPairs (#4246) states, in `TauCetiRoadmap/LogCalabiYauPairs/README.md`: §3.1 (line 546) the dual complex `𝒟(D)` and the cone complex `Σ(D)` of a normal crossing divisor on a smooth variety over a field, with the remark that for a strict divisor it is the regular cell complex with one simplex per stratum component; §3.2 (line 589) the monomial valuations `v_{c,w}` attached to the integral points of `Σ(D)`; §3.3 (line 640) that the blow-up of a smooth stratum closure is the star subdivision at the ray `(1, …, 1)`. Its scope paragraph (line 3536) claims these. For a strict normal crossings divisor on a smooth variety over a field these are the objects of 5.1 (`|Δ(D)|`, `Σ(Y, D)`), the integral points of 5.2, and the second bullet of 5.5. Neither roadmap cites the other, so on the common range each object has two owners.

   The two are not copies: this design works on any Noetherian scheme (needed for models over a discrete valuation ring) and only for strict divisors; LogCalabiYauPairs allows self-crossings and works over a field. The smallest change here is in the Scope: delete "No other roadmap owns these objects", and add LogCalabiYauPairs §§3.1–3.3 under "Compared, not imported" with the comparison stated as a target of 5.1 or 5.2 (for `D` strict on a smooth variety over a field, `|Δ(D)|` is its `𝒟(D)`, the support of `Σ(Y, D)` is its `Σ(D)`, and `Mon` at integral weights is its `v_{c,w}`), saying in one clause why the statement on Noetherian schemes is kept here. If the author prefers a single owner on the common range, the other option is to import §§3.1–3.3 for varieties over a field and keep 5.1–5.2 only as the extension; either settles it.

**Summary.** The design is carefully built and almost all of it survives a computed check, but four statements need a change before it can be accepted. Three are missing hypotheses that make a stated result false on an explicit instance (the properness criterion of 1.7 for schemes that are not quasi-compact, the finite Rees test of 3.3 when `Z` is not quasi-compact, and the retraction of 5.3 when `Y` is reducible away from `D`); the fourth is that the dual complex, cone complex, monomial valuations and stratum blow-ups of Layer 5 are also owned, for pairs over a field, by the open roadmap LogCalabiYauPairs, against the sentence "No other roadmap owns these objects". There are also six small corrections and two format notes, none blocking.

## C01 — In 2.2 the valuative description fixes too little: the morphism `Spec V → X` must extend `Spec κ(ξ) → X`

The sentence (lines 338–341) asks for "a morphism `Spec V → X` sending the generic point to `ξ`". On `X = 𝔸¹_k` with `ξ` the generic point and `V = k[u]_{(u)}`, the morphism given by `u ↦ u²` sends the generic point to `ξ` and is a second triple with the same `ξ` and the same valuation, so the triples are more numerous than the points. The supplier's wording has the condition (AdicCoefficientsAndComparisonsPartII §PA.1.3: pairs `(O, g)` "extending ε"). Say "extending the canonical `Spec κ(ξ) → X`".

## C02 — 4.3 uses, and does not name, the existence of a proper model of a proper `X` that is not projective

`𝒟(X)` is defined through proper models (line 678), and "contains `ℚ`" and the density statement need at least one; the route (line 696) gives directedness only. For `X` projective the normalized closure in `ℙⁿ_R` does it; for `X` proper, a Nagata compactification of `X → Spec R` followed by closure and normalization does, exactly as 4.4 does for the generic fibre. Add the sentence and EtaleCohomologyFoundations §G.2 to the *Needs* line of 4.3.

## C03 — The route of 4.4 over a trivially valued field does not say why the points supplied by ArakelovGeometryAndAbelianHeightsPartII §2.4 lie in `X^div`

That section gives density of "nontrivial discrete divisorial valuations of `k(S)/k`", without a model; `X^div` of 3.1 is defined by prime divisors on normal projective birational models, and 3.1 proves only the passage from a model to the transcendence-degree condition. The converse is IntegralClosureOfIdealsAndReductionsPartII §12.7 (a) (a divisorial valuation ring is essentially of finite type) with Chow's lemma and normalization. Name it in the route and the *Needs* line of 4.4.

## C04 — The power homeomorphism of ArakelovGeometryAndAbelianHeightsPartII §7.6 (1) is the scaling action only over a trivially valued field

The Check of 1.5 (lines 217–218) and the Scope (lines 1135–1137) say that §7.6 (1) "is the action restricted to those analytifications". As stated there it is a homeomorphism from `C^an` over `(K, |·|)` to `C^an` over `(K, |·|^a)`, and includes archimedean `K`; it is a self-map, and the action of 1.5, only when the absolute value is trivial (over a discretely valued `K` it is the passage between the partial slices of 2.4, last Check but one). Add "over a trivially valued field".

## C05 — The first two bullets of 1.1 are TropicalAndBerkovichArithmetic §§0.7–0.9 for the trivial norm, yet the *Needs* line cites those sections "for the comparison"

Every commutative ring `A` with `‖a‖ = 1` for `a ≠ 0` is a normed ring in the sense of §0.1 there, and `M₁(A)` is its spectrum, as the route itself says (lines 112–114). So compactness, Hausdorffness and pull-back are that roadmap's statements, not new ones. Say that the two bullets are obtained from §§0.7–0.9 and that the separate carrier exists because a bare ring carries no norm; what is new in 1.1 is the rest (emptiness, non-archimedean, centre, localization).

## C06 — The contract for TropicalAndBerkovichArithmetic §0.22 attributes "Hausdorff for separated `X`" to it

§0.22 states Hausdorff and compact for separated proper `X`, and for locally finite type schemes that "separation is tested on chart overlaps". The design uses Hausdorffness only for proper `X` (1.7, 2.4), so nothing breaks; reword the contract (lines 1212–1214) to what the section says.

## N01 — Eight lines exceed 110 characters (the longest, in the route of 1.6, has 153); rewrap them.

## N02 — In `sources.toml` the venue of `dF` reads "volume not confirmed from an opened copy"; give the volume or drop the parenthesis, since the arXiv numbering is the one cited.

## Questions for the author

- 5.4, last clause of the first bullet. The route extends coordinates at the centre to a log-smooth pair by ResolutionOfSingularitiesCharacteristicZero §7.7, "preserving the points where the divisor of the coordinates is already strictly monomial". §7.7 defines that locus with "no self-intersection of its global irreducible components". Is the centre preserved when the closure of a coordinate divisor crosses itself elsewhere, and where does the support of the new divisor come to contain the exceptional locus of `Y₀ → X` (JM Remark 3.3 uses a compactification and a second resolution)? I could not decide this from the two texts.
- 5.1 says `Δ(D)` is empty exactly when `D` is. Is a family of components with some `D_i = ∅` excluded by the supplier's `SNCData`? I did not find it excluded.

## Verified sound

**Dependency check.** Output of the direction check:

    candidate: NormalizedLinksAndModelFunctions is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 201 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap is declared, and none is needed.

**Supplier citations resolved (all found where cited).** TropicalAndBerkovichArithmetic on main: §§0.1, 0.3, 0.7, 0.8, 0.9, 0.15, 0.19, 0.22, 0.23, 0.28, 0.31, 6.1, 6.4, and the Conventions' node length `v(a)` (so `uv = ϖ` has length 1 with `|ϖ| = e⁻¹`). IntegralClosureOfIdealsAndReductionsPartII at its open head: §§5.1, 5.2, 7.1 (c), 7.3 (c), 7.4, 8.1, 12.1 (a), 12.2 (a) (existence for ideals in no minimal prime with field quotient, implied by the hypothesis used), 12.7. LocalUniformization (a design on the board, in the merge order before this roadmap): §1.1 (expansion lemma with a subring `B`), §1.2 (weights in `ℝ_{≥0}^d`, zero weights and centre, every residue characteristic), §§2.2, 2.5, 6.3. ConeComplexesAndSubdivisions at its open head: §1.1 (finite poset of cells, each face from exactly one cell, the two-quadrant Check), §1.2, §1.3 (integral slicing functions, positive off zero; `ℓ = Σ w_i` qualifies), §3.3, §5.1 (largest cells first, which is largest codimension first). SchemeAndStackFoundations on main: §0.21, §4.11, §4.12 (`modification_domination`, `chow_lemma`), §4.17 (`SNCData`, `IsTransverse`, `IsStrictNormalCrossings`, regular along `D`, nodal Check). ResolutionOfSingularitiesCharacteristicZero on main: §7.5 (generically reduced, isomorphism over the whole regular locus), §7.7. ArakelovGeometryAndAbelianHeightsPartII on main: §2.4, §7.6 (1). AdicCoefficientsAndComparisonsPartII on main: §PA.1.3, §PA.1.7 (`Val_K(X)′`). LocalFieldsRamificationPartII on main: §5.1 and the paragraph 5.2 inside it. EtaleCohomologyFoundations §G.2; AdicSpacesPartIII §R2.8 (*good-reduction-locus*); StableReduction §1.4; DiamondsAndVStacks §D5.13; ClassicalAdicEtaleCohomology §2.4; AlgebraicModuliForArithmeticGeometry §7.10.2. 16 roadmaps, about 60 section citations.

**Library declarations opened at the pins.** Mathlib: `MulRingSeminorm` and `MulRingSeminorm.ext` (`Analysis/Normed/Unbundled/RingSeminorm.lean`; the structure needs `0 ≠ 1`, so it is empty on the zero ring, and has no ultrametric axiom, as the contract says); `ContinuousMap.sublattice_closure_eq_top` (`Topology/ContinuousMap/StoneWeierstrass.lean`: a nonempty set closed under `⊓`, `⊔` with `SeparatesPointsStrongly`); `Set.SeparatesPointsStrongly`; `AlgebraicGeometry.Scheme.IdealSheafData`; `AlgebraicGeometry.Scheme.Hom.normalization` (`AlgebraicGeometry/Normalization.lean`); `Scheme.Hom.stalkMap`; the three `eq_valuativeCriterion` statements (`AlgebraicGeometry/ValuativeCriterion.lean`); `IsLocallyNoetherian`, `IsAffineOpen`, `IsClosedImmersion`, `IsOpenImmersion`; `AdicCompletion`, `IsDiscreteValuationRing`, `ValuationSubring`, `LocalSubring.exists_le_valuationSubring`, `Real.rpow`, `Topology.IsInducing`, `SSet`, `SimplexCategory`. Tau Ceti: `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal` (`RingTheory/Valuation/Center.lean`; any value group, so `ℝ_{≥0}` with `R = K = A` is admitted); `IdealSheafData.blowup`, `isProper_blowupToBase` (`AlgebraicGeometry/Blowup/IdealSheaf.lean`); `isEffectiveCartier_comap_blowupToBase` (`Blowup/ExceptionalDivisor.lean`); `TauCeti.AlgebraicGeometry.IsNormalScheme`. 30 names, all present. Neither library has a Berkovich spectrum of a scheme, a dual complex of a divisor, or a skeleton; nothing in the design restates a pinned declaration.

**Sources, the seeded sample (1.2, 1.3, 1.4, 1.6, 2.1, 2.3, 3.2, 4.2, 4.4, 5.1–5.6).** Read at their locators and found to support the statements: Th Proposition et Définition 1.3, Remarque 1.4 (1), Propositions 1.5, 1.6, 1.9 (1)–(3), 1.10 (1), (3), 1.11, Définition et Proposition 1.7, Remarque 1.8, Définition et Proposition 4.4 (1), (3); Fa (2.21), (2.22), (2.23), (2.26), (2.27), (3.1)–(3.6), (3.10), (3.11), (3.13), (3.14), (3.15); dF §2.2, Lemmas 2.5, 2.6, 2.8, Proposition 2.9; BBT §2.4.2, Proposition 4.5.1; BJ §§1.1.1, 1.1.3, (1.1)–(1.3), §2.1, (2.1)–(2.6), Definition 2.1, Theorem 2.2, Lemma 2.3, Example 2.5, Theorem 2.14, proof of Lemma 2.15 (and its standing hypotheses, algebraically closed `k` and projective `X`, which the design says it drops); JM §1.2, Proposition 3.1, Definition 3.2, Remarks 3.3, 3.4, 3.8, 3.9, Lemmas 4.1, 4.5, 4.6, 4.7, Corollaries 4.8, 4.10, Theorem 4.9, Remark 4.11; MN (1.9.1), (2.2.1), (2.2.2), (2.2.5), (2.4.1), Lemma 2.4.4, Proposition 2.4.6, (2.4.8)–(2.4.10), Propositions 2.4.11, 2.4.12 with its proof, (3.1.2), (3.1.3), (3.1.5), Propositions 3.1.4, 3.1.6, 3.1.7, 3.1.9; BFJ16 §1.1, Definition 1.1, Lemma 1.4 (i), §§2.3–2.5, (2.1), Definition 2.1, Proposition 2.2, Corollaries 2.3–2.5, §3.1, Theorem 3.1, Corollary 3.2, Remark 3.3, Definition 3.4, Lemma 3.5, Proposition 3.12; BFJ08 §1.3, Definition 1.3, Remark 1.4, §§1.5, 1.6, Proposition 1.11, Theorem 1.13, Propositions 1.14, 1.15; BdFFU §2.2, Definitions 2.1, 2.2, (2.2), Theorem 2.3, Proposition 2.4. The three corrections of sources that the design announces are right: Th 4.4 (2), BdFFU 2.4 (b), JM Remark 4.11 (Source issues). The author flagged no locator as unverified.

**Adversarial table** (sampled targets, headlines, and every target a finding touches).

| Statement | Instance | Computed | Result |
|---|---|---|---|
| 1.1 `M₁(A)` empty iff `A = 0` | `A = 0`; `A = k` | `p(1) = 1 ≠ 0 = p(0)` impossible; trivial seminorm exists | holds |
| 1.1 localization bullet | `A = k[u]`, `𝔭 = (u)` | image is `{p(s) = 1, s ∉ (u)}` = `{x_r} ∪ {σ(0), σ(η)}`, closed | holds |
| 1.2 Hausdorff | doubled origin, twins at `0₁`, `0₂` | `c⁻¹(0₁)`, `c⁻¹(0₂)` open (closed points, `c` anticontinuous), disjoint | holds |
| 1.2 quasinet Check | infinitely many origins | every neighbourhood of `σ(η)` contains `x_r` centred at `0ₙ`, `r` near 1, for all `n` | holds |
| 1.3 anticontinuity | `𝔸¹` | `c⁻¹(0) = {|u| < 1}` open; `c⁻¹(𝔾_m) = {|u| = 1}` closed | holds |
| 1.4 | `u ↦ u²` | `x_r ↦ x_{r²}` | holds |
| 1.5 Check | `|·|_∞²` on `ℤ` | `|1 + 1|² = 4 > 2` | holds |
| 1.6 product, sum | `(u², uw)`, weights `(1, 2)` | `min(2, 3) = 2`; times `(u)`: `min(3, 4) = 3 = 2 + 1` | holds |
| 1.6 separation at one centre | `(f) + 𝔪^N` | `N·v(𝔪) > v_y(f)` at both gives `v_y = v_y(f) < v_x` | holds; the coherent extension exists since an affine open immersion into a locally Noetherian scheme is quasi-compact |
| 1.7 proper iff bijective | countable disjoint union of `Spec k` | `X^ℶ = X^an = ℕ`, not proper | **fails**, R01 |
| 2.1 completion | `k[u]`, `(u)` | `x_r` extends by `r^{ord}`; `σ(η)` has `|u| = 1`, outside the tube | holds |
| 2.2 blow-up | weights `(1, √2)` | chart `(u, w/u)`: `(1, √2 − 1)` | holds |
| 2.3 two slices | `𝔪` and `(u, w²)` at `(2, 1)` | `min(2, 1) = 1`; `min(2, 2) = 2`; rescaled `(1, 1/2)`: `min(1, 1) = 1`, value `1/2` on `𝔪` | holds |
| 2.3 image of specialization | `uw = 0`, `Z = V(u)` | `Z ∩ (X ∖ Z)‾ = {O}` | holds |
| 2.4 | `xy = ϖ` | `|x||y| = e⁻¹`, `|x|, |y| ≤ 1`: annulus `e⁻¹ ≤ |x| ≤ 1` | holds |
| 2.5 sign | `ℙ¹`, `∞` | `|1/u| = e^{−t} < 1` for `e^{t·deg}`; `e^{−t·deg}` gives `|1/u| = e^t > 1` | holds |
| 3.2 | `(x, ϖ)` on `Spec R[x]` | `max(log|x|, −1)`; blow-up charts `x = ϖx′` and `ϖ = xs` give `N_E = 1`; value `−1` at `x_E` | holds |
| 3.2 sign of `φ_D` | `D = div(z)` | `𝒪(D) = z⁻¹𝒪`, `log|z⁻¹𝒪| = v(z)`; `𝔞·𝒪 = 𝒪(D)` with `D = −E` | consistent with 4.3 (`φ_{−E}`) |
| 3.3 criterion | `(u², w²)`; `J = (uw)`, `(u)` | `a + b ≥ 2 min(a, b)`; at `(1, 1)`: `1 < 2` | holds |
| 3.3 nowhere dense needed | `uw = 0`, `Z = V(u)`, `I = (u)`, `J = (w)` | on `T`: `v(w) = ∞`; modulo `(u)`: `w ∉ 0̄` | holds |
| 3.3 finite Rees test | planes indexed by `ℕ` | no finite cover; `J = 𝒪` on an untested plane | **fails**, R02 |
| 4.1 lattice | max of differences | `log|𝔟𝔠′ + 𝔟′𝔠| − log|𝔠𝔠′|`; `log|𝔞| = −1` on `S_𝔞` | holds |
| 4.2 `φ_𝔞` | `𝔟 + (ϖ)`; constant | `𝔞₀ = 𝔟`, `𝔞₋₁ = 𝒪`: `max(log|𝔟|, −1)`; `𝔞_λ = 𝒪` for `λ ≤ 1`: `1` | holds |
| 4.2 scaling | `t = p/q` | `t·φ_𝔞 = (1/q)·φ_𝔟`, `𝔟_μ = 𝔞_{⌈μ/p⌉}^q`; `t = 2`: `max(log|𝔟|, −2)` | holds |
| 4.3 Check | blown-up node, `E₁ + E₂ + 2E` | `φ_E(x_E) = 1/2`, sum `0 + 0 + 2·(1/2) = 1`; `div(x) = E₁ + E`, value `1/2` | holds |
| 4.4 over `R` | `f = 0` on all `x_E`, `|f − φ_D| ≤ ε` | `ε𝒳_k ± D` effective, `|φ_D| ≤ ε`, `|f| ≤ 2ε` | holds |
| 4.4 non-proper step | closure of `X̄ ∖ X` in `𝒳̄` | special fibre of dimension `≤ d − 1 < d = dim E` | holds |
| 5.1 order dependence | chain of three, `1<2<3` and `2<1<3` | edges `1→2, 2→3` (vertex 2 is a `d₀` and a `d₁`); `2→1, 2→3` (no such vertex) | not isomorphic; realizations a segment |
| 5.1 faces | face of `η` on `J′` | a generic point of `D_{J′}` lies on no further `D_i` (codimension), so `J(η′) = J′` | holds |
| 5.2 | `V(uw)`, `(1, 2)` | after one blow-up `(1, 1)`, after two a single weight; `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2` | holds |
| 5.2 divisorial iff | `(1, √2)` | value group `ℤ + ℤ√2`, rank 2 | holds |
| 5.3 inequality | coordinates `(u, w − u)`, weights `(1, 2)` | `v(w) = min(2, 1) = 1`; `ρ = Mon(1, 1)`; `1 < 2` on `w − u` | holds, direction `≤` |
| 5.3 continuity | two axes, `D = (1, 0)` | `ρ(x_t) = σ(η₁)`, `ρ(y_t) = σ(η₂)`, both `→ σ(O)` | **fails**, R03 |
| 5.3 compatibility | `h⁻¹(Supp D) ⊆ Supp D′` | `h^*D_i = Σ b_{ij} D′_j`, same values, same stratum component | holds |
| 5.4 | SNC model | `e_j = (δ_{ij}/b_j)`, `Σ b_i v(E_i) = v(ϖ) = 1` | holds |
| 5.5 | `𝔸²_ℚ`, `𝔪`, second blow-up | `a_{E′} = min(1, 2) = 1 = ord_{E′}(E)·a_E` | holds |
| 5.5 barycentric | two curves meeting twice | circle with 2 vertices, 2 edges becomes a 4-cycle | holds |
| 5.6 slices | `ρ_π` and `𝔞` | `𝔞·𝒪_Y` is a divisor on `D`: `v_{ρ(x)}(𝔞) = v_x(𝔞)` | holds |
| 5.7 correction | `Spec ℚ` | `Val = {trivial}`, no divisorial valuation | correction is right |
| Headline 1 | `Z = X`; `𝔸¹`, `0` | `T = ∅`; one orbit, slice `{x_{1/e}}` | holds |
| Headline 3 | regular curve, closed point | every log resolution the identity, slice a point | holds |

**Downstream use.**

- Downstream use: compactness and invariance of the normalized link (first headline; the plan's consumer on toroidal reduction), 7 clauses: Noetherian scheme → Mathlib; closed `Z` → Mathlib; `X^ℶ` with `c`, `s` → 1.2, 1.3; scaling → 1.5; `T(X, Z)` and quotient → 2.1, 2.3; `v(𝔞)` for a coherent ideal → 1.6 on Mathlib's ideal sheaves; proper morphism, isomorphism over `X ∖ Z` → 2.2 with Mathlib's valuative criteria.
- Downstream use: the limit theorem for a pair (third headline), 7 clauses: quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; `X ∖ Z` regular and dense → hypothesis; log resolutions and their order → 5.5 on ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; dual complex → 5.1; monomial points → 5.2 on LocalUniformization §1.2; retractions and transition maps → 5.3 (after R03) and 5.6; the homeomorphism → 5.6.
- Downstream use: skeleton and retraction of an sncd-model in any residue characteristic (the plan's first consumer), 5 clauses: model → Conventions and 2.4; `Sk(𝒳)` → 5.2, 5.4; `|Δ(𝒳_k)|` → 5.1; `ρ_𝒳` and its inequality → 5.3 (models are regular, so R03 does not touch it); behaviour under morphisms of models → 5.3 third bullet.

There is no Lean file at the design stage; this lane does not elaborate.

**Duplication audit.** By object: seminorms bounded by one against TropicalAndBerkovichArithmetic §0.1 (C05); analytification and model functions against its §§0.22, 6.1, 6.4 (cited, and the algebraic density of 4.3 is not implied by the formal one); dual graphs against StableReduction §1.4 (compared); hybrid dual complexes against TropicalAndBerkovichArithmetic §0.23 (compared); valuation spaces of fields against AdicCoefficientsAndComparisonsPartII Layer PA.1 (imported); dual complexes against LogCalabiYauPairs (R04). No id this roadmap cites is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read LogCalabiYauPairs, TropicalAndBerkovichArithmetic, AdicCoefficientsAndComparisonsPartII, AdicSpacesPartV; shared: dual complex and cone complex of a strict normal crossings divisor, its monomial valuations and stratum blow-ups, owned both here and by LogCalabiYauPairs §§3.1–3.3 (R04, no single owner yet); the spectrum of a trivially normed ring, owner TropicalAndBerkovichArithmetic (C05); nothing shared with the other two.

**Completeness and organisation.** Every target has its hypotheses, a locator and a *Needs* line; every layer ends with Examples and Dependencies; the Checks I evaluated are true and discriminating (each row above that quotes a Check). The layers are named by their mathematics and are not a source's contents list.

Source independence: 11 passages compared with 9 sources (the Models convention with MN (2.2.1); 1.3 with Th 1.9; 1.6 with BJ (1.1)–(1.2); 2.3 with Fa (3.14); 2.5 with dF Lemma 2.6; 4.1 with BFJ08 1.15; 4.2 with BJ §2.1; 4.4 with BFJ16 2.4; 5.1 with Th 4.4; 5.3 with BdFFU §2.2; 5.4 with JM 3.2), none shared beyond what a definition forces; largest share BFJ16, 20 of about 124 locators; contents compared with BFJ16 (§1 preliminaries, §2 models and model functions, §3 dual complexes, then metrics): independent.

Research link: the layers state the valuation-space limit theorems of Jonsson–Mustaţă (2012), Boucksom–Favre–Jonsson (2008, 2016) and Boucksom–de Fernex–Favre–Urbinati (2015) and the skeleta of Mustaţă–Nicaise (2015) on Thuillier's (2007) and Fantini's (2018) spaces; these papers use them for multiplier ideals, weight functions and non-archimedean Monge–Ampère theory. Rests on the README's consumers section and the sources read.

## Not verifiable

- Locators outside the seeded sample were not opened: Th proof of Proposition 1.12 and of Théorème 4.10; BBT §3.3.2; dF Propositions 2.12, 3.1, Lemma 2.13; Fa (2.17), (4.6)–(4.8), (4.11); BFJ16 Propositions 3.6, Corollary 3.9; BFJ08 Lemmas 1.6, 1.10; HS Theorem 6.8.3 and Definition 10.1.1; ACP, EGA1 (scope only). ZS2 is recorded as uncertified and is cited for scope only.
- The printed versions of Fa, dF, BdFFU and the others were not compared with the arXiv numbering that the design cites; the design says which version it read.
- No elaboration: there is no Lean file at this stage.
- Ownership against open pull requests was checked through the roadmap search for the objects named in the duplication audit, not by reading every open roadmap.

Automatic checks set aside as false positives: the lead that the citation "LocalUniformization §1.2" resolves nowhere. LocalUniformization is a design on the board with an accepted review, placed in the merge order before this roadmap, and its §1.2 exists and says what is cited.

## Source issues

- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says `i_X` is an isomorphism onto `X^an` exactly when a locally algebraic `X` is proper; it should be restricted to `X` of finite type, since an infinite disjoint union of points gives an isomorphism; affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), printed page 444: the source says the incidence simplicial set is independent, up to canonical isomorphism, of the total order on the components; it should be claimed for the geometric realization only, a chain of three components being a counterexample; affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b), printed page 6 of the arXiv version: the source says the retraction satisfies `r(ν)(𝔞) ≥ ν(𝔞)`; it should be `≤`, as its own proof shows (`ν(f) ≥ ν_w(f)`); affects a stated result.
- **Error** in JM at Remark 4.11, printed page 27 of the arXiv version: the source says divisorial valuations are dense in `Val_X` and in every `QM(Y, D)`; it should assume `dim X ≥ 1` and `D ≠ ∅`, since for a field `Val_X` is the trivial valuation; affects a stated result.

## For the human reviewers

- **Licence.** Ten of the fourteen sources are recorded as `operator-local` copies of arXiv or journal texts (`sources.toml`); the arXiv numbering is cited and the printed versions were not opened (version notes of `Fa`, `dF`, `BdFFU`).
- **Scope.** LogCalabiYauPairs (open pull request #4246) and this design both plan dual complexes of normal crossings divisors; which roadmap owns the common range is a decision about ownership (R04 offers two ways).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6be7f18b730cf85e3156804027082ace1949398b", "job": "REV-DESIGN-NormalizedLinksAndModelFunctions", "model": "fable", "worker": "chris-x29"} -->
