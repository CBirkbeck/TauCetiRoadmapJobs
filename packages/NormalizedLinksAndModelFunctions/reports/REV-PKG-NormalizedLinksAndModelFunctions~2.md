<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27662#issuecomment-7515866023 -->
Review (claude) of 44443c8

Verdict: accepted

**Source independence:** 16 passages compared with 9 sources (Th, Fa, BBT, dF, BFJ08, JM, BdFFU, BFJ16, MN, with BJ for 1.5 and 3.1), none shared beyond formulas and definitions the mathematics forces; largest share BFJ16, 17 of 109 locator groups in the layers; contents compared with BFJ16 (models; analytification, centres, model functions; dual complexes): independent, its sections fall inside 2.4, 4.3–4.4 and 5.4–5.6 among seventeen others, in an order the dependency lines force (4.3 needs 2.4 and 3.2; 5.4 needs 4.3 and 5.3).

**Research link:** Layers 1–2 and 4–5 are the valuation spaces, model functions and retractions used by Jonsson–Mustaţă 2012 and Boucksom–de Fernex–Favre–Urbinati 2015 (valuative multiplier ideals), Mustaţă–Nicaise 2015 (Kontsevich–Soibelman skeleton), Boucksom–Jonsson 2022 and Boucksom–Favre–Jonsson 2016 (non-archimedean pluripotential theory); README "Downstream consumers" and these sources.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: all five remarks of the first round are repaired, no stated
result or sentence of commentary was found false, every sampled locator supports its statement, every
supplier citation resolves, and `Suggested.lean` elaborates with `sorry` as its only warning and no
padding. There are two small corrections (three docstring locators that point at passages which do
not state the property, and one ambiguous sentence in the route of 4.3) and one format note, none
blocking.

## C01 — Three docstrings of `Suggested.lean` cite passages that do not state compactness or Hausdorffness

A reader who opens the sources at the locators of these docstrings finds other statements, and
cannot tell what the sources prove from what the roadmap proves itself. In
`packages/NormalizedLinksAndModelFunctions/Suggested.lean`, the docstring of
`CentredSeminorm.compactSpace` (line 131) cites Thuillier, Proposition 1.6 and Fantini, (2.21); that of
`CentredSeminorm.t2Space` (line 137) cites Thuillier, Proposition 1.6; that of
`NormalizedLink.compactSpace` (line 175) cites Fantini, (3.6). I read the three passages: Th
Proposition 1.6 constructs the support morphism `ρ_X` by gluing the `ρ_U` (Th line 616), Fa (2.21)
defines the specialization map and its anticontinuity (Fa line 387), and Fa (3.6) defines `T_𝔛` with
its two topologies and its sheaf (Fa line 582); none of them says "compact" or "Hausdorff".

The properties are stated elsewhere in the same texts: compactness of the affine pieces in Th (1.1.5)
with the affine case of Proposition et Définition 1.3 (Th lines 258, 537), compactness of `X^ℶ` for `X`
separated of finite type in Fa (2.26) (Fa line 474), Hausdorffness of the normalized space in Fa Lemma
(3.11) (Fa line 634), and compactness of the link of a closed point in dF Lemmas 2.5 and 2.6 (dF lines
313, 339). The smallest change is to replace the three locators by these, or to say in the docstring
that the statement is proved in README 1.2, 1.6 and 2.3 and that the sources have it for `X` of finite
type over a field. No statement changes.

## C02 — The route of 4.3 does not say which of the two centres gives the separating ideal

In the Route of 4.3 (`packages/NormalizedLinksAndModelFunctions/README.md`, line 787) the separation
step reads "`log|𝔪_ξ|` if the centres differ", with `ξ` not introduced. Taken as the centre of either
point, the function need not separate: on `𝒳 = Spec R[x]` let `x₀` be the Gauss point, with centre the
generic point `ξ` of `𝒳_k`, and `y` the monomial point with `|x| = e^{−1/2}`, with centre the closed
point `ζ = (x, ϖ)`. The ideal of the closure of `ξ` is `(ϖ)`, and `log|(ϖ)| = −1` at both points. The
ideal of `ζ` separates them: `log|(x, ϖ)|(y) = max(−1/2, −1) = −1/2` and `log|(x, ϖ)|(x₀) = 0`, since
`ξ ∉ V(x, ϖ)`. Section 1.6 has the right wording ("exchange them so that `c(x) ∉ {c(y)}‾`"); the
smallest change is the same clause here: "`log|𝔪_ζ|` for a centre `ζ` whose closure does not contain
the other centre". The stated result (separation of points by `𝒟(X)`) is unaffected.

## N01 — "Th Propositions 1.5" in the locator list of 2.1

README line 338 has the plural with one number; "Th Proposition 1.5" is meant (the route of the same
section cites Proposition 1.5 (1)).

## Verified sound

**The first round's remarks, one by one.**

- F01 (P2), the route of 3.1: repaired. README lines 578–582 now read that a seminorm `p ≤ 1` on a
  discrete valuation ring with centre its maximal ideal "has support `0` or the maximal ideal; in the
  first case it is `e^{−λ·ord}` for one `λ ∈ (0, ∞)`, in the second the trivial point", and that
  `|ϖ| = e⁻¹` "excludes the trivial point and fixes `λ = 1/N_E`". Recomputed on `k[u]_{(u)}`: the point
  with `p(u) = 0` has support `(u)`, the second case; `e^{−2·ord}` has support `0` and `λ = 2`.
- C01, the Part II: repaired. Lines 1353–1356 read "a Part II roadmap built on this one, under the
  proposed name NormalizedLinksAndModelFunctionsPartII, which no roadmap states and on which nothing
  here depends; … toroidal embeddings, under the proposed roadmap name ToroidalEmbeddings". No roadmap
  of the first name is on main, in an open pull request, among the board's packages or in the merge
  order; `packages/ToroidalEmbeddings` holds a target without a README, so "proposed" is accurate.
- C02, the manifest: repaired. I compared every `cited_for` list with the sections of the README that
  cite the source (Fa, BBT, dF, BFJ08, JM, BdFFU, BJ, BFJ16, MN, Th, HS: all agree) and the recorded
  locators with those the README uses (Fa (2.17), (2.21)–(2.27), (3.1)–(3.6), (3.10)–(3.18), (4.6)–(4.8),
  (4.11); MN (2.4.8)–(2.4.10), (3.1.2)–(3.1.5); the rest likewise).
- N01: repaired; no line of `Suggested.lean` exceeds 100 characters.
- N02: repaired. Line 497 reads "nonnegative with centre `𝔪` and with `ν(𝔪)` finite"; `ord_w` on
  `𝒪/(u)` has `ν(u) = ∞`, `ν(𝔪) = min(∞, 1) = 1` and is in the slice.

The repaired pattern (a classification that forgets the trivial point) was looked for in the rest of
the README: 1.3 (the points with values in `{0, 1}` are exactly the `σ(ξ)`), 1.5 (fixed points), 1.7
Check 4 (a seminorm on a field bounded by `1` is trivial), 2.5 (`ν(𝔪) = 1` excludes `σ(ζ)`), 5.2 (the
zero cell goes to the trivial point) all treat it correctly.

**Principles.** No route-specific shortcut (statements are for locally Noetherian schemes; every
residue characteristic where the sources restrict it), no re-planned roadmap, no upward supply, no
algorithm, no `sorry` in a definition, no `set_option`, no machine path in the four files.

**Dependency check.** Output: `depcheck: 45 roadmaps, 163 edges, 0 problem(s)`. No UPWARD, CYCLE or
`moved:` line. The three suppliers that are open pull requests (IntegralClosureOfIdealsAndReductionsPartII,
LocalUniformization, ConeComplexesAndSubdivisions) are new roadmap folders and stand earlier in the
merge order; the others are on main. Declared supplier gaps: none, and none is missing.

**Elaboration.** `lake env lean` on `packages/NormalizedLinksAndModelFunctions/Suggested.lean` from the
content repository: nine `declaration uses sorry` warnings (the nine theorems), nothing else. The only
import is `import Mathlib`. The signatures of the 23 declarations were compared with the README: the
only section variables are `{X : Scheme}` and `{R} [CommRing R]`, every hypothesis is an explicit
binder, and the generality agrees (locally Noetherian for `CentredSeminorm.t2Space`,
`NormalizedLink.t2Space`, `exists_homeomorph_slice`, `exists_homeomorph_puncturedTube_of_isProper` and
the criterion; locally Noetherian and quasi-compact for `CentredSeminorm.compactSpace`; Noetherian for
`NormalizedLink.compactSpace`, `exists_approx_log_absIdeal`, `FlagIdeal.exists_approx_eval`; `IsClosed Z`
and `interior Z = ∅` in the criterion).

**One-tactic probe, all nine sorried theorems.** On a copy, each `sorry` was replaced by
`first | rfl | infer_instance | trivial | simp | simp [the file's definitions] | exact? | sorry`: all
nine still use `sorry`, with no error. No padding. `kerIdeal` and `kerIdeal.isPrime` are proved and
needed to state `CentredSeminorm.support`.

**Headline theorems** (README summary) against `Suggested.lean`: Hausdorffness and compactness of
`NL(X, Z)`, the slice homeomorphism, invariance under proper modifications, the integral-closure
criterion, density on a slice, density of flag-ideal functions: all seven stated. Density of model
functions (4.3) and the limit theorem (5.6): named in the module docstring as not statable. The
reasons hold at the pins: neither library has an analytification of a scheme over a non-archimedean
field (the only hits for "Berkovich" in Tau Ceti are comments on the adic disc in
`TauCeti/AlgebraicGeometry/AdicSpace/Spa/RankLeOne.lean`), a strict normal crossings divisor, a log
resolution or a monomial valuation; Tau Ceti has `CartierDivisor`
(`TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean`), as the docstring says.

**Names.** All 23 names the README presents as its own are declared in `Suggested.lean`. The 22
Mathlib names of the README elaborate at the pin (`MulRingSeminorm.ext`,
`ContinuousMap.sublattice_closure_eq_top`, `Set.SeparatesPointsStrongly`,
`AlgebraicGeometry.Scheme.IdealSheafData.support` in `AlgebraicGeometry/IdealSheaf/Basic.lean`, a
`Closeds X`, `Scheme.fromSpecStalk`, `Scheme.Hom.normalization`, `Scheme.Hom.stalkMap`, the three
`eq_valuativeCriterion`, `AdicCompletion`, `IsDiscreteValuationRing`, `ValuationSubring`,
`LocalSubring.exists_le_valuationSubring`, `Real.rpow`, `Topology.IsInducing`, `SSet`,
`SimplexCategory`, `IsClosedImmersion`, `IsOpenImmersion`, `IsAffineOpen`, `IsLocallyNoetherian`). Tau
Ceti, read in the source at the pin: `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`,
`Valuation.isPrime_centerIdeal` (`TauCeti/RingTheory/Valuation/Center.lean`, namespace `Valuation`, with
the hypothesis `w ≤ 1` on the image of `R`); `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`isProper_blowupToBase` with finite generation on affine opens
(`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`); `isEffectiveCartier_comap_blowupToBase`
(`.../Blowup/ExceptionalDivisor.lean`); `TauCeti.AlgebraicGeometry.IsNormalScheme`
(`.../Scheme/Normal.lean`); `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`
(`.../Normalization/Finite.lean`). Neither library declares an integral closure of ideals, a kernel
ideal of a `MulRingSeminorm`, or any of this roadmap's carriers.

**Sources: the sample.** All fifteen sampled targets were read against the texts; no locator was
flagged by the author as unverified.

- 1.3: Th Proposition 1.9 (1) (centre specializes support, and every pair occurs; Th line 653); Fa
  (2.21) (anticontinuity with the formula `|f_i| < 1`; Fa line 387); BJ §1.1.3 (`s` continuous, `c`
  anticontinuous; BJ line 504). Supported.
- 1.5: Fa (3.1)–(3.5) (the action, its extension by gluing, freeness off the trivial points,
  functoriality; Fa lines 539–581); BJ §§1.1.4–1.1.5 (continuous scaling action, fixed points the
  trivial semivaluations; BJ lines 542–566). Supported.
- 2.1: Th Proposition 1.5 (1), (2), Définition et Proposition 1.7, Remarque 1.8 (Th lines 596–647);
  Fa (2.22), (2.23) (Fa lines 402–420); BBT §2.4.2 (BBT line 441). Supported.
- 2.2: Th Proposition 1.11 (Th line 811, with the valuative argument of its proof); BBT Proposition
  4.5.1 (BBT line 807); Fa (2.27) (Fa line 494). Supported.
- 2.5: BBT §3.3.2 (`W = U^an − U_η` for proper `X`; BBT line 620); dF Definition 2.4, Lemmas 2.5, 2.6
  (dF lines 285–345). Supported.
- 2.6: dF §2.3 (the definition of `π` through the least `j` with `ν_j` centred at `x`), Proposition
  2.12, Lemma 2.13 (dF lines 492–535). Supported; Lemma 2.13 is an input of the proof, as the README
  uses it.
- 3.1: JM §1.3 (JM line 315), Remark 3.9 (line 943); BdFFU §2.1 (BdFFU line 159: real multiples);
  BJ §1.1.1 (rational multiples and the trivial valuation; BJ line 483); MN (2.4.1) (unique point of
  `red⁻¹(ξ)`, multiplicity as index; MN line 287), (2.4.10); BFJ16 §2.4 (BFJ16 line 365). Supported.
- 3.3: HS Definition 1.1.1, Theorem 6.8.3, Definition 10.1.1, through the supplier's §§7.3, 12.1, read
  at its head (it records the correction of Theorem 6.8.3 (3) for fields). Supported.
- 4.4: MN Proposition 2.4.12 (MN line 476); BFJ16 Corollary 2.4 with its proof (BFJ16 line 451); BJ
  Theorem 2.14 (BJ line 1054). Supported.
- 5.2: JM Proposition 3.1 with (i) (JM line 703), Lemma 4.5 (line 1039), Remarks 3.8, 3.9; MN Lemma
  2.4.4, Proposition 2.4.6, (2.4.8), (2.4.9), Proposition 2.4.11, (3.1.3), Proposition 3.1.4 (MN lines
  328–552); BFJ08 §1.4, Lemma 1.6 (BFJ08 lines 418, 491); BdFFU (2.2) (BdFFU line 209). Supported.
- 5.3: JM §4.3, Lemmas 4.6, 4.7, Corollary 4.8 (JM lines 1058–1090); MN (3.1.5), Propositions 3.1.6,
  3.1.7 (MN lines 569–628); BFJ16 Lemma 3.5, Proposition 3.6, Proposition 3.12 (BFJ16 lines 522–632);
  BFJ08 §1.6, Proposition 1.11; BdFFU Proposition 2.4. Supported, with the direction of BdFFU 2.4 (b)
  corrected as the README says.
- 5.4: JM Definition 3.2 with the order (JM line 770), Remarks 3.3, 3.4; MN (2.2.5), (3.1.2);
  BFJ16 Definition 1.1 (BFJ16 line 254), §3.1, Theorem 3.1, Definition 3.4. Supported.
- 5.5: BdFFU Definition 2.2 (BdFFU line 197); BFJ08 §1.5 (line 467); MN Proposition 3.1.9 (MN line
  703: the skeleton is unchanged and a vertex is added at the barycentre). Supported.
- 5.6: BdFFU Theorem 2.3 (BdFFU line 236); BFJ08 Theorem 1.13, Definition 1.12, Proposition 1.14 with its
  proof (BFJ08 lines 573–622); BFJ16 Corollaries 3.2, 3.9, Remark 3.3 (BFJ16 lines 503–563). Supported.
- 5.7: JM Theorem 4.9, Corollary 4.10, Remark 4.11 (JM lines 1093–1117). Supported as corrected.

All fourteen cited works are in the manifest.

**Adversarial pass** (computed values; the sampled targets, the headlines and the targets of the
corrections).

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 1.3 centre and support | `𝔸¹`: `x_r`, `σ(0)`; a seminorm with values in `{0, 1}` | `c⁻¹(0) = {p(u) < 1}` open, `c⁻¹(𝔾_m) = {p(u) = 1}` closed; `{p < 1} = {p = 0}`, so `c = s` | true |
| 1.5 scaling | `x_r` on `k[u]`; `|·|_∞` on `ℤ`, `t = 2`; `p^t = p`, `t ≠ 1` | `x_r^t = x_{r^t}`, `(x_r^s)^t = x_r^{st}`; `|1 + 1|² = 4 > 2`; values forced into `{0, 1}` | true; fixed points are the `σ(ξ)` |
| 1.6 separation (used for `t2Space`) | same centre, `|f|(x) < |f|(y)`; doubled origin | `min(v_y(f), N·v_y(𝔪)) = v_y(f)` and `min(v_x(f), N·v_x(𝔪)) > v_y(f)` for `N` large; ideal of the second origin: `−log r > 0` against `0` | true for every locally Noetherian `X` |
| 2.1 tubes, completion | `A = k[u]`, `I = (u)`; `Z = ∅`, `Z = X` | `x_r` extends as `r^{min{i : aᵢ ≠ 0}}`, `p ≤ qⁿ` on `Iⁿ` gives uniqueness; `σ(η)` has `|u| = 1`, outside the tube; `T = ∅` twice | true |
| 2.2 / `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0 ∈ 𝔸²`, weights `(1, √2)`; `𝔸² ∖ {(1, 0)} → 𝔸²`; `Z = ∅` | chart values `(1, √2 − 1)`; points centred at `(1, 0)` missed; both tubes empty and `f` an isomorphism | true; properness needed |
| 2.2 valuative description | `u ↦ u²` on `k[u]_{(u)}`, `|u| = r` | seminorm with `|u| = r²`, also given by the canonical morphism with `|u| = r²` | the Check is right |
| 2.3 / `exists_homeomorph_slice` | `𝔸²`: `𝔪`, `(u, w²)`; `𝔞 = ⊤`; `𝔞 = ⊥` | `(2, 1) ↦ (1, 1/2)`: `min(1, 1) = 1`; supremum `1 ≠ e⁻¹`, slice and link empty; supremum `0`, slice empty, `T(X, X) = ∅` | true |
| `SameOrbit`, `absIdeal` (Lean) | `x_r`, `x_{r^t}`; `0^t`; `𝔟 = ⊥`, `⊤` | `(r^{ord})^t`; `0` for `t > 0`, symmetric by `1/t`; set `{0}`, sup `0`; contains `1`, sup `1` | intended objects |
| 2.3 compactness / `NormalizedLink.compactSpace` | `Z = X`; `X` Noetherian | empty; slice of the reduced ideal closed in the compact `X^ℶ` | true |
| 2.5 links | `ℙ¹`, `Z = ∞`; closed point | `|u| = e^t > 1`, `|1/u| = e^{−t} < 1`; `ν(𝔪) = 1` gives `ν ≥ 1` on `𝔪`, centre `𝔪`; `σ(ζ)` has `ν(𝔪) = ∞` | true |
| 2.6 the map `π` | lexicographic `ν(u) = (1, 0)`, `ν(w) = (0, 1)`; monomial `(1, √2)` | `ν₁ = ord_u` centred at the generic point of `u = 0`, `j = 2`, `π(ν) = ord_w` on `𝒪/(u)`, value `min(∞, 1) = 1` on `𝔪`; `j = 1` | true |
| 3.1 divisorial points | blown-up node; `A[t]`, `η = V(πt − 1)`; dimension zero | `ord_E(ϖ) = 2`, `v(x) = 1/2`; `A[t]/(πt − 1) = A[1/π] = F`, local ring `F[t]_{(t − 1/π)}`, global sections of a normal `Y′` would be `Ā[t]`, not finite; no divisorial point, `X^div = X^an` | true |
| 3.1 route (repaired) | `k[u]_{(u)}`: trivial point; `e^{−2·ord}` | support `(u)`, `p(u) = 0`; support `0`, `λ = 2` | both cases covered |
| 3.3 / the criterion (Lean) | `I = (u², w²)`, `J = (uw)`, `(u)`; `uw = 0`, `Z = V(u)`, `I = (u)`, `J = (w)`; `Z = ∅`; `⊔_ℕ 𝔸²` | `a + b ≥ 2 min(a, b)`, `1 < 2` at `(1, 1)`; every point of `T` has `v(w) = ∞`, yet `w ∉ Ī` modulo `(u)`; `I = ⊤`, both sides true; a finite set misses a plane where `1 ∉ 𝔪` | true in both directions; density and quasi-compactness needed where stated |
| 4.1 / `exists_approx_log_absIdeal` | `𝔸¹`; `𝔸²`, `𝔪`; empty slice | slice a point, `log|𝔞| = −1`, span `ℚ` dense in `ℝ`; `max(−a, −b) = −1`; `n = 0` | true |
| 4.2 / `FlagIdeal.eval`, density | `𝔟 + (ϖ)`; constant `1`; `t = 1/2`; product | `max(log|𝔟|, −1)`; `log e¹`; `½·max(log|𝔟²|, −1)`; `(𝔞𝔞′)_λ = 0` once `λ ≥ m′ + m″`; supremum over `ℤ` bounded by `e^m`, positive | true |
| 4.3 route (C02) | `Spec R[x]`: Gauss point, `|x| = e^{−1/2}` | `log|(ϖ)| = −1` at both; `log|(x, ϖ)| = 0` and `−1/2` | sentence ambiguous; C02 |
| 4.4 density of divisorial points | `Spec K`; `ℙ¹_k`; `|f − φ_D| < ε` | one point `x_E` for `Spec R`; `σ(p) = lim_{t → ∞} t·ord_p`; `ord_E(ε𝒳_k ± D) ≥ 0`, so `|φ_D| ≤ ε`, `|f| ≤ 2ε` | true |
| 5.2 monomial points | `V(uw) ⊆ 𝔸²`: `(1, √2)`, `(1, 0)`, `(1, 2)`; annulus | `v(u + w) = 1`; `v(u + w) = 0`; weights `(1, 1)` then `1`, `ord_{E′}(u, w) = (1, 2)`; `α₁ + α₂ = 1`, `v(ϖ) = 1` | true |
| 5.3 retraction | coordinates `(u, w − u)`, weights `(1, 2)`; two axes, `D = V(u − 1)`; a germ vanishing at the generic point | `v(w) = min(1, 2) = 1`, `ρ(x) = Mon(1, 1)`, `1 < 2` on `w − u`; `ρ(x_t) = σ(η₁)`, `ρ(y_t) = σ(η₂)`, common limit `σ(O)`; nilpotent, `∞ ≤ ∞` | true; `≤` is the right direction, disjoint components needed |
| 5.3 inclusion of skeleta | `m = Mon(η, α)`, `y = h^ℶ(ρ′(x′))` | `v_y ≤ v_m` on `𝒪_{Y,η}` and `v_m ≤ v_y` at `c(y)`, so `y = m` | true |
| 5.4 skeleta of the sources | `ℙ¹_R` blown up at a rational point; `y = (u + w′, w′)`, weights `(1, √2)` | `b = (1, 1)`, `p_𝒳`: `v(x) = a`, `v(y) = 1 − a`; `v(u) = v(y₁ − y₂) = 1`, `v(w′) = √2`, `E = {y₁ = y₂} ⊄ V(y₁y₂)` | true |
| 5.5 log resolutions | `𝔸²`, `𝔪`; `I_N = xy(x, y)`; `𝔞 = 0` | `a_{E′} = min(1, 2) = 1`; `w₁ + w₂ + min(w₁, w₂)`, `3/2 ≠ 1` at `(1/2, 1/2)`; invertible nowhere | true |
| 5.6 limit theorem | `Z = ∅`; a regular curve; `𝔸²`, `(1, √2)`; BFJ08 instance | both sides empty; one point; `ord_E(w) = 1 ≤ √2`; `g_D(E) = ord_E(D)/ord_E(𝔪)` and `v(𝔟_k) ∘ ρ_π = −log|𝔟_k|` for `𝒪(−D_k) = 𝔟_k·𝒪` | true |
| 5.7 valuation space | `Spec ℚ`; `Spec ℚ[u]`; arc valuation; `v` trivial | one point, no divisorial valuation; star of rays; `1 + 0 < 2`; `𝔪 = 0`, `v(𝔞_j + 𝔪ⁿ) = v(𝔞_j) = 0` | true as corrected |

**Supplier citations resolved** (as the suppliers are now). At open heads: LocalUniformization §1.1
(the expansion lemma over a subring `B`, the form 5.3 uses with `B = 𝒪_{Y,c(x)}`), §1.2 (weights in
`ℝ_{≥0}^d`, minimality, centre, independence of parameters up to units, every residue characteristic),
§§2.2, 2.5, 6.3; IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1 (c), 7.3 (c), 7.4, 8.1,
11.2 (d), 12.1, 12.2 (a), 12.7 (a), and its two definitions `IsIntegralOverIdeal` and
`idealIntegralClosure`, whose bodies are those repeated here under this roadmap's namespace;
ConeComplexesAndSubdivisions §§1.1–1.3, 3.3, 5.1; LogCalabiYauPairs §§3.1–3.3 (comparison only). On
main: SchemeAndStackFoundations §0.22 (the non-Japanese discrete valuation ring and the element `f`),
§4.12 (`modification_domination`, `chow_lemma`), §4.17 (`SNCData`, transversality asked of the nonempty
`D_J` only); ArakelovGeometryAndAbelianHeightsPartII §2.4 (nontrivial discrete divisorial valuations
dense in positive dimension, the trivial point in dimension zero); AdicCoefficientsAndComparisonsPartII
§§PA.1.3, PA.1.7 (`Val_K(X)′`); TropicalAndBerkovichArithmetic §§0.22, 0.23, 6.1, 6.4. The remaining
citations (§§0.1–0.31 of TropicalAndBerkovichArithmetic, ResolutionOfSingularitiesCharacteristicZero
§§7.5, 7.7, LocalFieldsRamificationPartII §§5.1–5.2, EtaleCohomologyFoundations §G.2, StableReduction
§1.4, AdicSpacesPartIII, DiamondsAndVStacks, ClassicalAdicEtaleCohomology,
AlgebraicModuliForArithmeticGeometry) were resolved by the citation search, which finds every one, and
by the first round's reading.

**Duplication audit.** By object, in the roadmaps on main and at the open heads: centred seminorms,
punctured tubes, normalized links and flag ideals occur in no other roadmap. The Berkovich spectrum,
analytification and formal model functions are TropicalAndBerkovichArithmetic's and are cited; integral
closure, the valuative criterion and Rees valuations are IntegralClosureOfIdealsAndReductionsPartII's
and are cited; monomial valuations of a regular local ring are LocalUniformization's and are cited. The
dual complex, cone complex and monomial valuations of a normal crossing divisor on a smooth variety
over a field are planned by LogCalabiYauPairs (open, not in the merge order); 5.1–5.2 state the strict
case on Noetherian schemes regular along the divisor, which that roadmap does not reach, and say in
"Scope and ownership" how the two differ, with the comparison as Checks. No open pull request changes
this roadmap, drops an id it cites, or defines an id it cites through a revision.

Overlap check: read LocalUniformization, LogCalabiYauPairs, IntegralClosureOfIdealsAndReductionsPartII, AdicCoefficientsAndComparisonsPartII, TropicalAndBerkovichArithmetic, AdicSpacesPartV; monomial valuations of a regular local ring: LocalUniformization (cited); integral closure and Rees valuations: IntegralClosureOfIdealsAndReductionsPartII (cited); valuative points and `Val_K`: AdicCoefficientsAndComparisonsPartII (cited); spectrum, analytification, formal model functions: TropicalAndBerkovichArithmetic (cited); dual and cone complexes of normal crossing pairs over a field: LogCalabiYauPairs, a variant at another generality, compared in 5.1–5.2; nothing shared with AdicSpacesPartV.

Downstream use: skeleta of sncd-models with their retraction (5.4, from "Downstream consumers", first bullet), 6 clauses: complete discrete valuation ring → Conventions and Mathlib `IsDiscreteValuationRing`; regular model → Conventions; strict normal crossings special fibre → SchemeAndStackFoundations §4.17; `𝒳̂_η` → 2.4; `|Δ(𝒳_k)|` and `Sk(𝒳)` → 5.1, 5.2 with LocalUniformization §1.2; `ρ_𝒳` and `|f|(x) ≤ |f|(ρ_𝒳(x))` → 5.3, 5.4. Not statable at the pins, as the docstring says.

Downstream use: the limit theorem for a pair (5.6, third bullet of "Downstream consumers"), 7 clauses: Noetherian quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; `X ∖ Z` regular and dense, `V(𝔞) = Z` → Mathlib `IdealSheafData.support`; slice → `slice`, 2.3; log resolutions and their directedness → 5.5 with ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; dual complexes → 5.1; transition maps → 5.3 and 5.6, first bullet; the homeomorphism → 5.6. Not statable at the pins, as the docstring says.

Downstream use: the integral-closure criterion (3.3, same bullet), 5 clauses: locally Noetherian `X` → Mathlib `IsLocallyNoetherian`; `Z` closed and nowhere dense → `IsClosed`, `interior Z = ∅`; `V(I) ⊆ Z` → `IdealSheafData.support`; integral closure on affine opens → `idealIntegralClosure`; values on `T(X, Z)` → `puncturedTube`, `absIdeal`. Stated in `Suggested.lean`; it elaborates with exactly these binders and needs no further hypothesis.

Source independence: 16 passages compared with 9 sources (Th, Fa, BBT, dF, BFJ08, JM, BdFFU, BFJ16, MN, with BJ for 1.5 and 3.1), none shared beyond formulas and definitions the mathematics forces; largest share BFJ16, 17 of 109 locator groups in the layers; contents compared with BFJ16 (models; analytification, centres, model functions; dual complexes): independent, its sections fall inside 2.4, 4.3–4.4 and 5.4–5.6 among seventeen others, in an order the dependency lines force (4.3 needs 2.4 and 3.2; 5.4 needs 4.3 and 5.3).

Research link: Layers 1–2 and 4–5 are the valuation spaces, model functions and retractions used by Jonsson–Mustaţă 2012 and Boucksom–de Fernex–Favre–Urbinati 2015 (valuative multiplier ideals), Mustaţă–Nicaise 2015 (Kontsevich–Soibelman skeleton), Boucksom–Jonsson 2022 and Boucksom–Favre–Jonsson 2016 (non-archimedean pluripotential theory); README "Downstream consumers" and these sources.

## Not verifiable

- ZS2 (Zariski–Samuel, volume II, Chapter VI §17): no text; cited for scope only and recorded as
  uncertified.
- The journal versions of Fa, dF, BBT, BFJ08, JM, BdFFU, BJ, BFJ16, MN: the arXiv versions were read,
  and theirs is the numbering the README cites, as it says.
- The statements the module docstring lists as not statable (1.7, 2.4, 2.5, 4.3, 5.1–5.7) were checked
  on paper only.
- The Tau Ceti names were read in the source files at the pin, not elaborated: the object files of
  those modules are not built on this machine, and `Suggested.lean` imports none of them.
- Ownership against open pull requests was checked by searching every open head for seven of this
  roadmap's objects and by reading the suppliers and the closest roadmaps above; the other open
  roadmaps were not read in full.

Automatic checks set aside as false positives: two leads that the names `CentredSeminorm.absIdeal` and `FlagIdeal.exists_approx_eval` occur nowhere (both are declared in `Suggested.lean`).

## Source issues

- **Gap** in BFJ16 at the proof of Proposition 2.2, pages 10–11 of arXiv v2: the source says the ideal of the centre of the first point separates two points with distinct centres; it should take a centre whose closure omits the other centre (Gauss point and a point of the open disc); affects the proof.
- **Misprint** in BdFFU at Proposition 2.4 (b), page 6 of arXiv v1: the source says the retraction does not decrease the value of an ideal; it should be that it does not increase it, as its proof shows; affects a stated result.
- **Gap** in BdFFU at §2.2, the sentence after (2.2), page 5 of arXiv v1: the source says normalized monomial valuations are those with a linear condition on the weights; it should assume the ideal of N becomes invertible on the resolution (`xy·(x, y)` on the plane); affects a stated result.
- **Gap** in JM at Remark 3.3, page 20 of arXiv v3: the source says a divisor extending the given one and containing the exceptional locus can be chosen; it should allow for the exceptional locus meeting the open set outside the given divisor; affects the proof.
- **Error** in JM at Remark 4.11, page 27 of arXiv v3: the source says divisorial valuations are dense in the valuation space; it should assume positive dimension (the spectrum of a field has only the trivial valuation); affects a stated result.
- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says the comparison map is an isomorphism onto the analytification exactly when the locally algebraic scheme is proper; it should assume finite type for the "only if" (an infinite disjoint union of points); affects a stated result.

## For the human reviewers

- Ownership: LogCalabiYauPairs (open pull request, not in the merge order) §§3.1–3.3 and this README 5.1–5.2, 5.5 both state dual complexes, cone complexes, monomial valuations and blow-ups of strata, at different generalities; README lines 1326–1332 say so.
- Scope: README lines 1353–1362 name a proposed Part II and a proposed roadmap ToroidalEmbeddings for the toroidal and homotopy-type material; the first exists nowhere, the second is a board target without a README.
- Licence: `sources.toml` records eleven texts (Fa, BBT, dF, BFJ08, JM, BdFFU, BJ, BFJ16, MN, Th, HS) as `operator-local`; ZS2 is `uncertified` and cited for scope only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "44443c856d1aac4b67ddb033a089bff81224a650", "job": "REV-PKG-NormalizedLinksAndModelFunctions~2", "model": "fable", "worker": "chris-x26"} -->
