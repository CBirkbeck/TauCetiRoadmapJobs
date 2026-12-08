<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27662#issuecomment-7516735995 -->
Red team round 1 pass a (claude) of 44443c8

Verdict: accepted

**Source independence:** 16 passages compared with 10 sources (the definitions of models, vertical ideals, flag ideals, log-smooth pairs, good resolutions, `X^div`, the normalized link and the map from the Zariski–Riemann space; the statements of 1.7, 2.2 and 5.1; the proof routes of 4.1, 4.2, 4.4, 5.3 and 5.7), none shared beyond what the mathematics forces (longest common run 8 words, a list of hypotheses); largest share BFJ16, 21 of 132 locators; contents compared with BFJ16 (§§1–8): independent, its §§1–3 are spread over 2.4, 3.2, 4.3 and 5.4 and no layer maps onto a section.

**Research link:** Layers 1–2 are the spaces of Thuillier 2007, Fantini 2018 and Ben-Bassat–Temkin 2013; Layers 4–5 are the density and limit theorems that Boucksom–Favre–Jonsson 2008 and 2016, Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–Jonsson 2022 use for multiplier ideals, skeleta and non-archimedean pluripotential theory; README (Downstream consumers) and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and one format note, none blocking. The whole
`README.md` (1517 lines) and the whole `Suggested.lean` (296 lines) were read; no Lean was run in this
pass (it is read-only), so the Lean statements were checked against the worker's elaborated signatures
of the 23 declarations, read one by one.

## C01 — Three docstring locators point at paragraphs that do not contain the statement

A reader who opens the sources at the locators given in `Suggested.lean` does not find the result, and
cannot tell whether the theorem is the source's or the roadmap's. The docstring of
`CentredSeminorm.compactSpace` cites "Thuillier, Proposition 1.6; Fantini, (2.21)": Thuillier's
Proposition 1.6 is the existence and uniqueness of the morphism of locally ringed spaces from `X^ℶ` to
`X` glued from the affine pieces (Th line 616), and Fantini's (2.21) is the definition and
anticontinuity of the specialization map (Fa line 387); neither mentions compactness. Fantini states
compactness in (2.17), for formal schemes of finite type (Fa line 355), and in (2.26), for a separated
scheme of finite type over a trivially valued field (Fa line 474). The docstring of
`CentredSeminorm.t2Space` cites the same Proposition 1.6 "for `X` of finite type over a field"; it says
nothing about separation, and the README proves Hausdorffness itself (1.6), with no source. The
docstring of `NormalizedLink` cites "Fantini, (3.4)" for the normalized link: (3.4) is the remark that
the action is free (Fa line 573), and the quotient is defined in (3.6) (Fa line 582), which the README's
2.3 also cites.

Smallest change: in `compactSpace`, "(Fantini, (2.17), (2.26), for `X` of finite type over a trivially
valued field)"; in `t2Space`, drop the Thuillier locator (the statement for non-separated `X` is the
roadmap's own, proved in 1.6); in `NormalizedLink`, "(Fantini, (3.6); de Felipe, Definition 2.4)".

## C02 — In 2.6, "the height-one valuation of the residue field of the `(j − 1)`-th coarsening" does not name a valuation when `ν` has height larger than `j`

An implementer cannot define `π(ν)` from the sentence in 2.6 (line 517–520) when `r > j`. By
LocalFieldsRamificationPartII §5.2 the residue field of the coarsening `V_{j−1}` carries the induced
valuation of height `r − j + 1`, which has height one only when `j = r`; the valuation that de Felipe
uses (§2.3; dF line 501–502) is the one whose valuation ring is the image `V_j/𝔪_{V_{j−1}}` of the
`j`-th coarsening, so that `ν_j = ν_{j−1} ∘ ν̄_{j−1}`. Witness: on `𝔸³_k` at the origin, with coordinates
`u, w, z`, let `ν` be the composite of `ord_u`, then on `k(w, z)` the order `ord_E` at the origin of the
`(w, z)`-plane, then on `k(w/z)` the order at `w/z = 0`. Then `r = 3`; `V_1 = ord_u` is centred at the
generic point of `u = 0`; `V_2` is centred at the origin, so `j = 2 < 3`; the residue field `k(w, z)` of
`V_1` carries the height-two valuation `ord_E ∘ ord_{w/z = 0}`, and `π(ν)` is the semivaluation induced
by `ord_E`, its height-one coarsening. The README's own Check (height two, `j = 2 = r`) does not see the
difference.

Smallest change: "induced by the height-one valuation `ν̄_{j−1}` of the residue field of the
`(j − 1)`-th coarsening whose valuation ring is the image of the `j`-th coarsening (so that the `j`-th
coarsening is the composite of the `(j − 1)`-th with `ν̄_{j−1}`)". The example above would serve as a
third Check.

## C03 — The route of 1.5 glues the continuity of the action over the pieces, which for an infinite affine cover needs the local compactness of `ℝ_{>0}`

The route (line 228) says "continuity is coordinatewise on each `U^ℶ`, glued by 1.2". 1.2 gives the final
topology of the inclusions `U^ℶ → X^ℶ`, and a product with a fixed space does not commute with final
topologies in general; the family of pieces is not locally finite in the README's own third Check of 1.2
(the line with infinitely many origins), so the gluing is not a formality. It holds because `ℝ_{>0}` is
locally compact Hausdorff: the product of `ℝ_{>0}` with the quotient map `⊔_U U^ℶ → X^ℶ` is again a
quotient map, so a map out of `ℝ_{>0} × X^ℶ` is continuous when it is so on each `ℝ_{>0} × U^ℶ`. The same
step carries the retraction `x ↦ x^{1/v_x(𝔞)}` of 2.3 and so `exists_homeomorph_slice` and
`NormalizedLink.t2Space` for a locally Noetherian `X` that is not quasi-compact. The statements are
true; the route omits its one non-formal input. Smallest change: add that sentence to the route of 1.5.

## N01 — The docstring of `SameOrbit` refers to README 1.5; the README introduces the relation and the name in 2.3 (1.5 defines the action). One section number.

## Adversarial pass: `Suggested.lean`

Context of every declaration: `namespace TauCetiRoadmap.NormalizedLinksAndModelFunctions`, `universe u`,
`variable {X : Scheme.{u}}` in each section; no standing instance. Each theorem carries its hypotheses in
its own signature (compared with the elaborated types: none lost).

| declaration (section) | instances tried | values computed | result |
|---|---|---|---|
| `kerIdeal` (Layer 1; `A` commutative ring) | zero ring; `p` trivial on a field | no `MulRingSeminorm` on `0` (`p(1) = 1 = p(0) = 0`); kernel `0` | real body, an ideal |
| `kerIdeal.isPrime` | `A = k[u]`, `p = x_r`; `p = σ(0)` | kernel `0`; kernel `(u)`; `1 ∉` kernel since `p(1) = 1` | needed by `support`; not padding |
| `CentredSeminorm` | `Spec k[u]`: `x_r`, `σ(0)`, the point with `p(u) = 2` | `{p < 1} = (u) = 𝔪` for the first two; third excluded by `le_one` | the README's 1.2 |
| `CentredSeminorm.support` | `x_r`; `σ(0)` | generic point; origin | 1.3 |
| topology instance | `X = ∅`; two affine pieces; infinitely many origins | `⨆` of coinduced topologies: open iff open in every piece (Mathlib's order: `⨆` is the intersection of the topologies) | the final topology of 1.2 |
| `CentredSeminorm.map` | `u ↦ u²` on `𝔸¹` | `x_r ↦ x_{r²}`; centre condition by localness of the stalk map | 1.4 |
| `CentredSeminorm.absIdeal` | `𝔟 = ⊥`, `⊤`, `(u)` at `x_r` | `sSup {0} = 0`; `1`; `r`; set nonempty (every point lies in an affine open, `a = 0`) and bounded by `1` | 1.6, no junk value |
| `compactSpace` | `X = ∅`; doubled origin; `⊔_ℕ Spec k` | compact; two compact pieces; excluded by `CompactSpace X` (discrete infinite) | true |
| `t2Space` | doubled origin; infinitely many origins | twins separated by the ideal of one origin: values `1` and `r`; same argument | true, separated or not |
| `puncturedTube` | `Z = ∅`, `Z = X`, `Z = {0} ⊂ 𝔸¹` | `∅`; `∅`; `{x_r}` | 2.1 |
| `SameOrbit` | `x_r`, `x_{r²}`; `σ(0)` with itself; `0^t` | `t = 2`; any `t` (`0^t = 0`, `1^t = 1` for `t > 0`); `Real.rpow 0 t = 0` for `t ≠ 0` | an equivalence relation; orbits of 1.5 |
| `NormalizedLink` | `(𝔸¹, 0)`; `Z = X` | one point; empty | `Quot` with the quotient topology |
| `slice` | `(u)`, `(u²)` on `𝔸¹`; `⊥`; `⊤` | `{x_{1/e}}`; `{x_{e^{−1/2}}}`; `∅` (`0 ≠ e⁻¹`); `∅` (`1 ≠ e⁻¹`) | 2.3 |
| `NormalizedLink.compactSpace` | `Z = X`; `Z = ∅`; `X` Noetherian | empty; empty; image of the closed slice of the reduced ideal of `Z` | true |
| `NormalizedLink.t2Space` | `X` locally Noetherian, not quasi-compact | homeomorphic to a slice inside the Hausdorff `X^ℶ` (C03 for the continuity used) | true |
| `exists_homeomorph_slice` | `𝔞 = ⊥`; `𝔞 = ⊤`; `(u, w)` and `(u, w²)` on `𝔸²` | both sides empty (`support = X`, `T = ∅`); both empty; `(2, 1) ↦ (1, 1/2)` | true; `e` pinned by `e x = [x]` |
| `exists_homeomorph_puncturedTube_of_isProper` | blow-up of the origin of `𝔸²`; open immersion `𝔸² ∖ {(1,0)}` | `(1, √2) ↦ (1, √2 − 1)`; excluded by `IsProper` | true; `e` pinned by `e x = map f x` |
| `IsIntegralOverIdeal` | `p = 1`; `x ∈ I` | root only in the zero ring; `X − x` | same body as IntegralClosureOfIdealsAndReductionsPartII's (compared at its head) |
| `idealIntegralClosure` | `I = (u², w²)` | contains `uw`, not `u` | same body |
| `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `Z = ∅`; `I = ⊥`; `k[u,w]/(uw)`, `Z = V(u)`; non-reduced `X`; `U = ⊥` | `I = ⊤`, both sides true; forces `X = ∅`; excluded by `interior Z = ∅`; nilpotents lie in every closure and have `|·| = 0`; zero ring | true in both directions |
| `exists_approx_log_absIdeal` | slice empty; `𝔸¹`, `(u)`; `𝔟 = (w)` on `𝔸²`, `𝔞 = 𝔪` | `n = 0`; constants `q·log|𝔞| = −q`; excluded (`V(w) ⊄ {0}`), where `log 0` would be junk | true; the support hypothesis is what keeps `log` finite |
| `FlagIdeal` | constant `1`; `𝔟 + (ϖ)` | `⊤` for `λ ≤ 1`, `⊥` after; `⊤` (`λ ≤ −1`), `𝔟` (`λ = 0`), `⊥` | BJ's flag ideals |
| `FlagIdeal.eval` | the two above at `x_r` | `log e = 1`; `max(log r, −1)`; the `⨆` over `ℤ` is bounded (terms `0` for `λ ≫ 0`, `e^λ` for `λ ≪ 0`) and positive | no junk supremum |
| `FlagIdeal.exists_approx_eval` | `X = ∅`; `X = Spec k` | trivial; `X^ℶ` one point, constants | true |

Padding: none (no declaration follows by one tactic or restates a definition; the two proved
declarations are `kerIdeal.isPrime`, which `support` needs, and the fields of `map`). Headline theorems
of the Summary: Hausdorffness, compactness, slices and invariance of normalized links (stated), the
integral-closure criterion (stated), density on slices and of flag-ideal functions (stated), density of
model functions (not statable: no analytification at the pins, checked by grep of both libraries), the
limit theorem (not statable: no strict normal crossings divisors, log resolutions or monomial valuations
at the pins, checked by grep). The module docstring names each of the absent ones with its missing
carrier.

## Adversarial pass: README targets

| target | instances tried | values computed | result |
|---|---|---|---|
| 1.1 | `A = 0`, `ℤ`, `k[u]`, localization at `(u)` | empty; `|2|_∞ = 2 > 1`; centre `(u)` ≠ support `0`; `p(s) = 1` off `𝔭` | sound |
| 1.2 | doubled origin; infinitely many origins; `V ⊂ U` | glued along `{|u| = 1}`; `σ(η)` in the closure of every tail; `{max p(f_i) = 1}` | sound; uses quasi-compactness of `U ∩ U′` (locally Noetherian) |
| 1.3 | `𝔸¹`; pair `ζ ∈ {ξ}‾` | `c⁻¹(0) = {|u| < 1}` open; a discrete valuation ring dominating by the supplier's §7.1 (c) | sound |
| 1.4 | origin of `𝔸¹`; `u ↦ u²` | `σ(0)`; `r²` | sound |
| 1.5 | `x_r^t`; `|·|_∞²` | `x_{r^t}`; `4 > 2` | sound (C03) |
| 1.6 | `(u², uw)` at `(1, 2)`; twins; same centre | `2`, `3 = 2 + 1`; `1` against `r`; `(f) + 𝔪^N` | sound |
| 1.7 | `𝔸¹`, `ℙ¹`, doubled origin, `⊔_ℕ Spec k` | disc; all centred; twins identified; bijection without properness | sound; the correction of Thuillier checked in the source |
| 2.1 | `𝔸¹`, `𝔸²`, `k[u] → k[[u]]` | interval; monomial points; unique continuous extension | sound |
| 2.2 | blow-up; non-proper open immersion; non-canonical `Spec V → 𝔸¹` | `(1, √2 − 1)`; misses the points centred at `(1, 0)`; double count of `x_{r²}` | sound |
| 2.3 | `𝔸¹`; `𝔸²` two slices; `uw = 0` | one point; `(2,1) ↔ (1,1/2)`; image the origin | sound |
| 2.4 | `R[x]`; `xy = ϖ`; model `𝔸¹_K` of itself | disc; annulus `e⁻¹ ≤ |x| ≤ 1`; `K = R[t]/(ϖt − 1)` is of finite type, fibre empty | sound |
| 2.5 | `(ℙ¹, ∞)` | `e^{t·deg}`, `|1/u| = e^{−t} < 1` | sound |
| 2.6 | lexicographic height two; height three with `j = 2` | `ord_w` on `𝒪/(u)`; see C02 | sound after C02 |
| 3.1 | blown-up node; trivial point of a discrete valuation ring; non-Japanese `A₀[f]` | `N_E = 2`, `v(x) = 1/2`; excluded by `|ϖ| = e⁻¹`; `A[t]/(πt − 1) = F`, `𝒪_{Y,η} = F[t]_{(t − 1/π)}`, `Ā[t]` not finite | sound |
| 3.2 | `(x, ϖ)` on `R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; `1` | sound |
| 3.3 | `(u², w²)`, `(uw)`, `(u)`; `uw = 0`; `⊔_ℕ 𝔸²` | `v(uw) ≥ 2 min`; `1 < 2`; fails without nowhere density; no finite test | sound; minimal primes lie outside `Z` because the components are locally finite |
| 4.1 | `𝔸¹`; `𝔸²`, `𝔪` | `PL = ℚ`; `max(−a, −b) = −1` | sound |
| 4.2 | `𝔟 + (ϖ)`; constant `1`; scaling `t = 2` | `max(log|𝔟|, −1)`; `1`; `max(log|𝔟|, −2)` | sound; agrees with BJ (2.2)–(2.6) |
| 4.3 | blown-up node; `ℙ¹_R` | `0 + 0 + 2·(1/2) = 1`; `φ_{−E}(x_E) = −1`, Gauss point `0` | sound |
| 4.4 | `Spec K`; `ℙ¹_k` | one point `x_E`; `t·ord_p → σ(p)` | sound; the supplier's §2.4 states what the route uses |
| 5.1 | chain of three with two orders; two curves meeting twice | `d₀`/`d₁` pattern differs; circle | sound; the correction of Thuillier checked in the source |
| 5.2 | `(1, √2)`, `(1, 0)`, `(1, 2)` on `V(uw)` | `v(u + w) = 1`; `0`; `ord_{E′}(u, w) = (1, 2)` | sound |
| 5.3 | coordinates `(u, w − u)`, weights `(1, 2)`; two axes | `ρ = Mon(1, 1)`, `1 < 2`; `σ(η₁)`, `σ(η₂)` both forced at `σ(O)` | sound; the pull-back `h^*D_i` is a divisor because `h⁻¹(Supp D) ⊆ Supp D′` |
| 5.4 | `y = (u + w′, w′)`, weights `(1, √2)` | `v(u) = 1`, `v(w′) = √2`, `Mon(1, √2 − 1)` after one blow-up | sound; the gap in JM Remark 3.4 checked in the source |
| 5.5 | `𝔸²`, `𝔪`; `xy·(x, y)`; `Z = X` | `a_E = 1`, `a_{E′} = 1`; `w₁ + w₂ + min`; no log resolution | sound; the supplier's §§7.5, 7.7 have the hypotheses used (generically reduced; reduced, ideal nonzero at generic points) |
| 5.6 | `𝔸²`, `𝔪`; regular curve | `ord_E(w) = 1 ≤ √2`; identity only | sound |
| 5.7 | `Spec ℚ`; `Spec ℚ[u]`; arc valuation | no divisorial valuation; star of rays; `1 + 0 < 2` | sound; the three corrections of JM checked in the source |

## Dependency check

```
depcheck: 46 roadmaps, 172 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. NormalizedLinksAndModelFunctions is at line 460 of the merge order;
its suppliers that are in the order are at lines 21, 48, 252, 374, 424, 425, 430, 431 and 459, and
SchemeAndStackFoundations is on main.

## Verified sound

- Declarations read: 23 of 23 (and the unnamed topology instance). README targets read: 27 of 27
  (1.1–1.7, 2.1–2.6, 3.1–3.3, 4.1–4.4, 5.1–5.7), with all 88 Check bullets: 82 recomputed, and the 6
  that compare with another roadmap read against that roadmap's text; none false or vacuous.
- Sibling citations checked at the current heads, by section heading and by the statement used: 58
  sections of 17 roadmaps. On main: TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7–0.9, 0.15, 0.19, 0.22,
  0.23, 0.28, 0.31, 6.1, 6.4 and Conventions (edge length of `uv = a`); SchemeAndStackFoundations §§0.20,
  0.21, 0.22, 4.11, 4.12, 4.17; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7;
  ArakelovGeometryAndAbelianHeightsPartII §§2.4, 7.6 (1); AdicCoefficientsAndComparisonsPartII §§PA.1.3,
  PA.1.7 (bold items of Layer PA.1); LocalFieldsRamificationPartII §§5.1, 5.2; EtaleCohomologyFoundations
  §G.2; StableReduction §1.4; AdicSpacesPartIII §§R2.3, R2.8; DiamondsAndVStacks §D5.13;
  ClassicalAdicEtaleCohomology §2.4; AlgebraicModuliForArithmeticGeometry §7.10.2. At open heads:
  IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1, 7.3, 7.4, 8.1, 11.2, 12.1, 12.2, 12.7;
  LocalUniformization §§1.1, 1.2, 2.2, 2.5, 6.3; ConeComplexesAndSubdivisions §§1.1–1.3, 3.3, 5.1;
  LogCalabiYauPairs §§3.1–3.3; MultiplierIdealsOfPairsAndPointSeparation §9.10a. Every one exists and
  states what is used, with the hypotheses the README repeats (for instance §12.2 (a) asks for an ideal
  in no minimal prime that is also maximal, and 3.3 gives "in no minimal prime").
- Pinned declarations opened (file and statement): Mathlib `MulRingSeminorm`, `MulRingSeminorm.ext`,
  `ContinuousMap.sublattice_closure_eq_top`, `AlgebraicGeometry.Scheme.IdealSheafData` and `.support`,
  `AlgebraicGeometry.Scheme.fromSpecStalk`, `AlgebraicGeometry.Scheme.Hom.stalkMap`,
  `AlgebraicGeometry.Scheme.Hom.normalization`, the three `eq_valuativeCriterion` statements,
  `LocalSubring.exists_le_valuationSubring`; Tau Ceti `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`,
  `Valuation.isPrime_centerIdeal`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
  `.isProper_blowupToBase`, `.isEffectiveCartier_comap_blowupToBase`,
  `TauCeti.AlgebraicGeometry.IsNormalScheme`,
  `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`: 19, all present in the files the
  README names. Neither library has integral closure of ideals, an analytification of schemes, or strict
  normal crossings divisors (grep), as the module docstring says; Tau Ceti has `CartierDivisor`, as it
  says.
- Source locators read in the texts and compared with the claim: 56, in 10 sources (Th 6, Fa 6, BBT 1,
  dF 4, BFJ08 2, JM 7, BdFFU 5, BJ 9, BFJ16 8, MN 8); the others are under Not verifiable. The seven corrections of
  sources that the README makes ("as corrected here" and the remarks on BdFFU's good resolutions and JM
  Remark 3.4) were each read in the source and are right; they are listed under Source issues.
- Ownership against open work: the objects were searched by object in the roadmaps on main, the board's
  packages and the open pull requests. The only overlap is LogCalabiYauPairs §§3.1–3.3 (dual complex, cone
  complex, monomial valuations and blow-ups of strata for normal crossing pairs on smooth varieties over
  a field); the README states the comparison and why 5.1–5.5 are needed on Noetherian schemes regular
  along the divisor. LogCalabiYauPairs is not in the merge order; nothing here imports it. No declaration
  of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (the two repeated
  definitions live in this roadmap's namespace, with bodies equal to those at the head of
  IntegralClosureOfIdealsAndReductionsPartII).
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  machine path, `lemma`, `set_option` or extraction line number in the README or the Lean file; single
  `import Mathlib`; no line over 100 characters.

Source independence: 16 passages compared with 10 sources (the definitions of models, vertical ideals, flag ideals, log-smooth pairs, good resolutions, `X^div`, the normalized link and the map from the Zariski–Riemann space; the statements of 1.7, 2.2 and 5.1; the proof routes of 4.1, 4.2, 4.4, 5.3 and 5.7), none shared beyond what the mathematics forces (longest common run 8 words, a list of hypotheses); largest share BFJ16, 21 of 132 locators; contents compared with BFJ16 (§§1–8): independent, its §§1–3 are spread over 2.4, 3.2, 4.3 and 5.4 and no layer maps onto a section.

Research link: Layers 1–2 are the spaces of Thuillier 2007, Fantini 2018 and Ben-Bassat–Temkin 2013; Layers 4–5 are the density and limit theorems that Boucksom–Favre–Jonsson 2008 and 2016, Jonsson–Mustaţă 2012, Mustaţă–Nicaise 2015 and Boucksom–Jonsson 2022 use for multiplier ideals, skeleta and non-archimedean pluripotential theory; README (Downstream consumers) and the sources read.

## Not verifiable

- Elaboration of `Suggested.lean`: not run in this pass. The types compared are the worker's elaborated
  signatures; the `#check` comparison was done on those, and nothing changed since no file was edited.
- ZS2 (uncertified) and the scope-only locators of ACP, EGA1, Th §§3–4, Fa §§4–10, BJ §§3–4: cited only
  under "Outside this roadmap"; not opened.
- Fa (2.22), (2.23), (2.27), (3.1), (3.5), (3.13)–(3.15), (4.6)–(4.11), BBT §§2.4.2, 3.3.2, dF Lemmas 2.5,
  2.6, Propositions 2.9, 3.1, BFJ08 §§1.3–1.6, Theorem 1.13, MN Propositions 3.1.4–3.1.9, HS Definition
  10.1.1, and HS Definition 1.1.1 and Theorem 6.8.3: the paragraph exists at the locator and its subject is the one cited; the statements were not
  compared clause by clause.
- The comparison Checks with LogCalabiYauPairs §§3.1–3.2 (orbits of ordered branches): the definitions
  were read at the open head and agree with the description; the identification itself was not
  recomputed beyond the example `V(uw) ⊆ 𝔸²` with weights `(2, 1)`.
- The sentence of the scope that the theory of normalized blow-ups "has no owner": a search of the open
  roadmaps for the object returned too many unrelated lines to settle it.

## Source issues

- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says the comparison map is an isomorphism onto the analytification exactly when the locally algebraic scheme is proper; it should be: only for schemes of finite type (an infinite disjoint union of points is a counterexample); affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), printed page 444: the source says the incidence simplicial set is independent of the chosen total order up to canonical isomorphism; it should be: only its geometric realization is (a chain of three components gives non-isomorphic simplicial sets); affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b), page 6: the source says the retraction does not decrease the value on an ideal; it should be the opposite inequality, the retracted valuation being the smaller one, as its proof shows; affects a stated result.
- **Misprint** in BdFFU at the proof of Proposition 2.4, page 6: the source says the function of an ideal is convex on a face; it should be concave, as part (a) states; affects nothing.
- **Gap** in BdFFU at Definition 2.2 and the sentence after (2.2), page 5: the source says a monomial valuation is normalized when a linear form in the weights equals one; it should assume that the ideal of the subscheme becomes invertible on the resolution, which the definition does not ask; affects a stated result.
- **Gap** in JM at Remarks 3.3 and 3.4, page 20: the source says a divisor on an open subset extends to a log-smooth pair whose divisor contains the exceptional locus; it should treat the case where the exceptional locus meets the open subset outside the divisor; affects the proof.
- **Error** in JM at Corollary 4.10, page 27: the source says the approximating pair can be taken adapted to an arbitrary valuation; it should drop this, adapted pairs being defined (Definition 3.5) only for quasi-monomial valuations; affects a stated result.
- **Error** in JM at Remark 4.11, page 27: the source says divisorial valuations are dense in the valuation space and in every set of quasi-monomial valuations of a pair; it should exclude dimension zero and the empty divisor; affects a stated result.

## For the human reviewers

- **Ownership.** LogCalabiYauPairs (open, another author, not in the merge order) plans dual complexes, cone complexes and monomial valuations for normal crossing pairs over a field; README 5.1–5.5 state them for Noetherian schemes and compare (Scope, "Compared, not imported").
- **Scope.** The roadmap proposes two roadmap names that no roadmap states (NormalizedLinksAndModelFunctionsPartII, ToroidalEmbeddings; README, "Outside this roadmap"); the second is a triaged target on the board.
- **Licence.** Ten of the fourteen sources are recorded as operator-local copies of arXiv versions (`sources.toml`); ZS2 is uncertified and cited only for scope.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "44443c856d1aac4b67ddb033a089bff81224a650", "job": "RT-NormalizedLinksAndModelFunctions~1a", "model": "fable", "worker": "chris-x29"} -->
