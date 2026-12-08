<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27662#issuecomment-7514303402 -->
Review (claude) of c5ba467

Verdict: needs_changes

**Source independence:** 17 passages compared with 10 sources, none shared beyond formulas and hypothesis lists the mathematics forces (longest common run 7 words); largest share BFJ16, 22 of about 134 locators; contents compared with BFJ16 (models, model functions, dual complexes): independent, its three sections fall inside 2.4, 4.3–4.4 and 5.4–5.6 among fifteen others, in an order the dependency lines force (4.3 needs 2.4, 5.4 needs 4.3).

**Research link:** Layers 1–2 and 4–5 are the valuation spaces, model functions and retractions used by Jonsson–Mustaţă 2012 and Boucksom–de Fernex–Favre–Urbinati 2015 (valuative multiplier ideals), Mustaţă–Nicaise 2015 (Kontsevich–Soibelman skeleton), Boucksom–Jonsson 2022 and Boucksom–Favre–Jonsson 2016 (non-archimedean pluripotential theory); README "Downstream consumers" and these sources.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 3.1 says every seminorm on a discrete valuation ring with centre the maximal ideal is `e^{−λ·ord}`, which the trivial point refutes

   An implementer who formalises the uniqueness of `x_E` from this sentence will try to prove a
   classification that is false, and the same sentence is what a reader would reuse for `Mon(η, 1)` in
   5.2. In the Route of 3.1 (`packages/NormalizedLinksAndModelFunctions/README.md`, line 578) the text
   reads that a seminorm on a discrete valuation ring with centre its maximal ideal is `e^{−λ·ord}`.
   Take `𝒪 = k[u]_{(u)}` and `p` the seminorm equal to `1` on units and `0` on `(u)`: it is
   multiplicative, bounded by `1`, and `{p < 1} = (u)`, so its centre is the maximal ideal; but
   `p(u) = 0`, while `e^{−λ·ord(u)} = e^{−λ} > 0` for every real `λ`. This is the point `σ(0)` of the
   README's own Conventions and of the first Check of 1.1 ("the point with support `(u)` and centre
   `(u)`"), so the sentence contradicts that Check.

   The stated result (uniqueness of `x_E` in `𝒳̂_η`) is unaffected, because `|ϖ| = e⁻¹ ≠ 0` excludes the
   trivial point. The smallest change: "a seminorm on a discrete valuation ring with centre its maximal
   ideal and support `0` is `e^{−λ·ord}` for one `λ ∈ (0, ∞)`; the only other one is the trivial point,
   which has `|ϖ| = 0`; and `|ϖ| = e⁻¹` fixes `λ = 1/N_E`". On the instance above the repaired sentence
   gives: support `(u) ≠ 0`, so `p` is the trivial point, as it is.

**Summary.** The package is in very good shape: every sampled locator supports its statement, every
supplier citation resolves, `Suggested.lean` elaborates with `sorry` as its only warning, none of its
nine theorems closes under the one-tactic probe, and I found no false stated result. One sentence of
a proof route (3.1) asserts a general fact about seminorms on a discrete valuation ring that fails
for the trivial point, so by the rubric changes are needed; the repair is a few words. There are two
small corrections and two format notes, none blocking.

## C01 — The scope section assigns material to a Part II that exists nowhere

Under "Outside this roadmap" (README lines 1346–1358) two bullets end with "the Part II,
NormalizedLinksAndModelFunctionsPartII, which consumes this roadmap together with an owner of toroidal
embeddings" and "the same Part II". No roadmap of that name is on main, in an open pull request or
among the board's packages, so a reader looking for the owner of the toroidal skeleton, the homotopy
types and the general-pair comparisons finds nothing. Say that these are outside this roadmap and
planned for a Part II that does not exist yet, and keep the clause on what it still needs (an owner
of toroidal embeddings).

## C02 — The source manifest's `cited_for` lists and locators have drifted from the README

In `packages/NormalizedLinksAndModelFunctions/sources.toml`, the entry `Fa` omits sections 1.3, 1.4
and 3.2 from `cited_for` although the README cites Fa (2.21) in 1.3, Fa (2.22), (2.26) in 1.4 and Fa
Remark (3.10) in 3.2; the entry `dF` omits 1.1 (dF Lemma 2.8 is cited there). Conversely some recorded
locators are cited nowhere in the README: for `Fa`, Proposition 4.21, Proposition 5.7, the proof of
Theorem 6.4 and (2.28); for `HS`, Proposition 6.8.10; for `Th`, Définition 4.1; for `dF`, Lemma 2.7.
Add the missing sections and drop or use the unused locators, so the manifest says where each source
is used.

## N01 — Three lines of `Suggested.lean` are 101 characters long

Lines 37, 163 and 277 of `packages/NormalizedLinksAndModelFunctions/Suggested.lean` exceed 100
characters by one; rewrap them.

## N02 — "finite on `𝔪`" in the route of 2.5 reads as a statement about elements

In the Route of 2.5 (README line 497) "nonnegative with centre `𝔪` and finite on `𝔪`" means that the
value `ν(𝔪)` of the ideal is finite; elements of `𝔪` in the support have value `∞`. "With `ν(𝔪)`
finite" would say it.

## Questions for the author

- ConeComplexesAndSubdivisions, at its open head, lists this roadmap as a consumer of its "Layers 0
  and 1"; this README also consumes its §3.3 and §5.1 (Layers 3 and 5). Nothing to change here; the
  author may wish to tell that roadmap.

## Verified sound

**Principles.** No route-specific shortcut (statements are for locally Noetherian schemes, every
residue characteristic where the sources restrict it), no re-planned roadmap, no upward supply, no
algorithm, no `sorry` in a definition, no `set_option`, no machine path in the four files.

**Dependency check.** Output: `depcheck: 45 roadmaps, 163 edges, 0 problem(s)`. No UPWARD or CYCLE
line. Declared supplier gaps: none, and I found no dependency that should have been one.

**Elaboration.** `lake env lean` on `packages/NormalizedLinksAndModelFunctions/Suggested.lean` from
the content repository: nine `declaration uses sorry` warnings, nothing else. Every elaborated type
was compared with its README statement (24 declarations); no section binder is lost, and the
generality of each Lean statement equals the README's (locally Noetherian for `t2Space`,
`exists_homeomorph_slice`, the invariance and the criterion; Noetherian for the two compactness and
two density statements; `Z` closed where the README has it).

**One-tactic probe, all nine sorried theorems.** On a scratch copy each `sorry` was replaced by
`first | rfl | infer_instance | trivial | simp | simp [the file's definitions] | sorry`: all nine
still used `sorry`. No padding. The two proved items (`kerIdeal`, `kerIdeal.isPrime`) are needed to
state `CentredSeminorm.support`.

**Headline theorems** (README summary) against `Suggested.lean`: Hausdorffness and compactness of
`NL(X, Z)` (`NormalizedLink.t2Space`, `NormalizedLink.compactSpace`), the slice homeomorphism
(`exists_homeomorph_slice`), invariance under proper modifications
(`exists_homeomorph_puncturedTube_of_isProper`), the integral-closure criterion
(`le_idealIntegralClosure_iff_forall_mem_puncturedTube`), density on a slice
(`exists_approx_log_absIdeal`), density of flag-ideal functions (`FlagIdeal.exists_approx_eval`): all
stated. Density of model functions (4.3) and the limit theorem (5.6): named in the module docstring
as not statable, with reasons I checked at the pins (no Berkovich analytification of a scheme, no
strict normal crossings divisor, log resolution or monomial valuation in Mathlib or Tau Ceti; Tau
Ceti has `CartierDivisor`, as the docstring says).

**Backticked names.** All 23 names the README presents as this roadmap's own are declared in
`Suggested.lean`. Library names opened at the pins: Mathlib `MulRingSeminorm.ext`
(`Analysis/Normed/Unbundled/RingSeminorm.lean`), `ContinuousMap.sublattice_closure_eq_top`
(`Topology/ContinuousMap/StoneWeierstrass.lean`), `Set.SeparatesPointsStrongly`,
`AlgebraicGeometry.Scheme.IdealSheafData.support` (`AlgebraicGeometry/IdealSheaf/Basic.lean`, a
`Closeds X`), `Scheme.fromSpecStalk`, `Scheme.Hom.stalkMap`, `Scheme.Hom.normalization`
(`AlgebraicGeometry/Normalization.lean`, for quasi-compact quasi-separated morphisms), the three
`eq_valuativeCriterion` statements (`AlgebraicGeometry/ValuativeCriterion.lean`), `AdicCompletion`,
`IsDiscreteValuationRing`, `ValuationSubring`, `LocalSubring.exists_le_valuationSubring`, `Real.rpow`,
`Topology.IsInducing`, `SSet`, `SimplexCategory`, `IsClosedImmersion`, `IsOpenImmersion`,
`IsAffineOpen`, `IsLocallyNoetherian`; Tau Ceti `Valuation.centerIdeal`, `mem_centerIdeal`,
`isPrime_centerIdeal` (`TauCeti/RingTheory/Valuation/Center.lean`; a valuation `w` of `K` with
`w ≤ 1` on the image of `R`, value group any linearly ordered group with zero, so `ℝ_{≥0}` with
`R = K = A` is admitted), `IdealSheafData.blowup`, `isProper_blowupToBase`
(`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`, with finite generation on affine opens),
`isEffectiveCartier_comap_blowupToBase` (`.../Blowup/ExceptionalDivisor.lean`),
`TauCeti.AlgebraicGeometry.IsNormalScheme`, `isFinite_fromNormalization_of_isJapanese`. All exist
with the stated content. Neither library has an integral closure of ideals or a kernel ideal of a
`MulRingSeminorm`, so the four definitions are not duplicates of the libraries.

**Sources: the sample.** All fifteen sampled targets were read against the texts.

- 1.1: Th Remarque 1.4 (1) (seminorms bounded by one extend the trivial absolute value), Proposition
  1.9 (1)–(2); dF Lemma 2.8 (`X^ℶ ≅ V(A)` for affine `X`). Supported.
- 1.3: Th Proposition 1.6, 1.9 (1), (3), anticontinuity in the proof of 1.12 (Th line 886); dF §2.2;
  BJ §1.1.3. Supported.
- 1.6: BJ (1.1), (1.2) with the two equivalences for `Z`; JM §1.2 (1.1), Lemma 4.1; Fa (3.14).
  Supported.
- 1.7: Th Proposition 1.10 (1)–(3); dF §2.2. Supported, and the README's correction of 1.10 (2) is
  right (Source issues).
- 2.3: Fa (3.4), (3.6), (3.10), (3.11), (3.13), (3.14), (3.15); dF Definition 2.4, Lemma 2.6.
  Supported.
- 2.4: MN (1.9.1), (2.2.1), (2.2.2); BFJ16 §1.1 (`log|ϖ|⁻¹ = 1`), §§2.1, 2.3. Supported.
- 2.5: Th proof of Théorème 4.10 (`X^an − X^ℶ`); BBT §3.3.2; dF Lemmas 2.5, 2.6, Propositions 2.9,
  3.1; BFJ08 §1.3, Definition 1.3, Remark 1.4. Supported; the README's reading of `V̂` as the tube
  with the trivial valuation `ν₀` is BFJ08's.
- 3.2: BJ (2.1); BFJ16 §1.1 (vertical ideals, vertical blow-ups), (2.1); Fa (3.10). Supported.
- 3.3: HS Definition 1.1.1, Theorem 6.8.3, Definition 10.1.1. Supported.
- 4.2: BJ (2.2)–(2.6), Definition 2.1, Theorem 2.2, Lemma 2.3, Example 2.5, (1.3). Supported; BJ
  works over an algebraically closed field with `X` projective (BJ line 430), as the README says.
- 4.3: BFJ16 §2.5, Definition 2.1, Proposition 2.2, Corollaries 2.3, 2.5, Lemma 1.4 (i). Supported.
- 4.4: MN Proposition 2.4.12; BFJ16 Corollary 2.4; BJ Theorem 2.14. Supported.
- 5.3: JM §4.3, Lemmas 4.6, 4.7, Corollary 4.8; MN (3.1.5), Propositions 3.1.6, 3.1.7; BFJ16 Lemma
  3.5, Propositions 3.6, 3.12; BFJ08 §1.6, Proposition 1.11; BdFFU Proposition 2.4. Supported, with
  the README's corrected direction for BdFFU 2.4 (b).
- 5.5: JM Definition 3.2, Remark 3.3; BFJ08 §1.5; BdFFU Definition 2.2; MN Proposition 3.1.9.
  Supported.
- 5.7: JM Definition 3.2, Theorem 4.9, Corollary 4.10, Remarks 3.9, 4.11, Definition 3.5. Supported
  as corrected.

No locator was flagged by the author as unverified. All fourteen cited works are in the manifest.

**Adversarial pass** (computed values).

| Statement | Instance | Left / right computed | Result |
|---|---|---|---|
| 1.1 `M₁(A)`, centre and support | `A = ℤ`; `A = k[u]`, `x_r`; `A = 0` | `|2|₂ = 1/2 ≤ 1`, `|2|_∞ = 2 > 1`; support `0`, centre `(u)`; `p(1) = p(0)` impossible, empty | true |
| 1.1 localization bullet | `p ∈ M₁(A)`, `s ∉ 𝔭`, centre in `𝔭` | `p(s)·p(1/s) = 1`, both `≤ 1`, so `p(s) = 1` | true |
| 1.2 topology (`CentredSeminorm X`) | affine `U, V`; doubled origin; infinitely many origins | on `{p(f) = 1}`, `p(a/fⁿ) = p(a)`: both piece topologies agree on a finite closed cover of `(U ∩ V)^ℶ`; twins separated by the ideal of the second origin (`v = 0` against `v > 0`) | true; needs `U ∩ V` quasi-compact, given |
| 1.3 centre and support | `𝔸¹`: `x_r`, `σ(0)` | `c⁻¹(0) = {p(u) < 1}` open, `c⁻¹(𝔾_m) = {p(u) = 1}` closed; a seminorm with values in `{0, 1}` has `{p < 1} = {p = 0}` | true |
| 1.6 values of ideals | `𝔟 = (u², uw)`, weights `(1, 2)`; `x ≠ y`, same centre | `min(2, 3) = 2`, `v(𝔟·(u)) = 3`; `min(v(f), N·v(𝔪))` equals `v_y(f)` at `y` and exceeds it at `x` for `N` large | true |
| `absIdeal` (Lean) | `𝔟 = ⊥`; `𝔟 = ⊤` | set `{0}`, sup `0`; contains `p(1) = 1`, sup `1` | intended object |
| 1.7 comparison | `𝔸¹`, `ℙ¹`, doubled origin, `⊔_ℕ Spec k` | `|u| > 1` has no centre; `e^{deg}` centred at `∞`; twins identified; bijection of discrete spaces with `X` not proper | true as corrected |
| 2.2 / `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0 ∈ 𝔸²`, weights `(1, √2)`; `Z = ∅`; `Z = X`; open immersion | chart values `(1, √2 − 1)`; both tubes empty in the two degenerate cases; non-proper map misses points centred at `(1, 0)` | true |
| 2.3 / `exists_homeomorph_slice` | `𝔸²`, `𝔪` and `(u, w²)`; `𝔞 = ⊤`; `𝔞 = ⊥` | `(2, 1) ↦ (1, 1/2)`: `min(1, 1) = 1`, value `1/2` on `𝔪`; slice `∅`, link of `∅` is `∅`; slice `∅`, `T(X, X) = ∅` | true |
| `SameOrbit` | `x_r`, `x_{r^t}`; symmetry | `(r^{ord})^t`; `1/t` | equivalence relation |
| 2.3 specialization | `Spec k[u, w]/(uw)`, `Z = V(u)` | `Z ∩ closure(u ≠ 0) = {0}` | true |
| 2.4 generic fibre | `Spec R[x]`; `xy = ϖ`; `𝔸¹_K` as its own model | Gauss point reduces to the generic point; `e⁻¹ ≤ |x| ≤ 1`, interior reduces to the node; empty | true |
| 2.5 links | `ℙ¹`, `Z = ∞`; closed point | `|u| = e^t > 1`, `|1/u| = e^{−t} < 1`; `ν(𝔪) = 1` forces centre `𝔪` | true |
| 3.1 route (R01) | `k[u]_{(u)}`, trivial point | `p(u) = 0 ≠ e^{−λ}` | sentence false; R01 |
| 3.1 Checks | blown-up node; `A[t]`, `η = V(πt − 1)` | `ord_E(ϖ) = 2`, `v(x) = 1/2`; `A[t]/(πt − 1) = F`, local ring `F[t]_{(t − 1/π)}` | true |
| 3.2 functions of ideals | `(x, ϖ)` on `Spec R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; `log|ϖ^m 𝔞| + m` gives `1` | true |
| 3.3 / the criterion (Lean) | `I = (u², w²)`, `J = (uw)`, `(u)`; `uw = 0` with `Z = V(u)`; `Z = ∅`; `Spec ℤ`, `I = (p²)`, `J = (p)`; `k[u, w]/(w², uw)`, `I = (u)`, `J = (w)` | `a + b ≥ 2 min(a, b)`; `1 < 2` at `(1, 1)`; right side holds, left fails (`Z` has interior); `I = ⊤`, both sides true; `p^{−t} > p^{−2t}`, both false; nilpotent `w ∈ Ī`, `|w| = 0`, both true | true, both directions |
| `IsIntegralOverIdeal` | degree `0`; index above the degree | `p = 1`, `eval = 1 ≠ 0`; coefficient `0 ∈ I⁰` | no junk-value effect |
| 4.1 / `exists_approx_log_absIdeal` | `𝔸¹`; `𝔸²`, `𝔪`; `𝔟 = (w)` | slice a point, span `ℚ`; `max(−a, −b) = −1`; `−∞` without `V(𝔟) ⊆ Z` | true |
| 4.2 / `FlagIdeal.eval`, density | `𝔟 + (ϖ)`; constant `1`; `t = 2`; `t = 1/2` | `max(log|𝔟|, −1)`; `log e¹`; `max(log|𝔟|, −2)`; `½·max(log|𝔟²|, −1)`; the supremum over `ℤ` is over a set bounded by `e^m` with a positive member | true |
| 4.3 model functions | blown-up node; `ℙ¹_R` | `0 + 0 + 2·½ = 1`; `(0 + 1)/2 = v_{x_E}(x)`; `φ_{−E}(x_E) = −1` | true |
| 4.4 density of divisorial points | `Spec K`; `ℙ¹_k` | one point `= x_E` for `Spec R`; `σ(p) = lim t·ord_p` | true |
| 5.1 order dependence | chain `D₁, D₂, D₃` | `1<2<3`: vertex 2 is a `d₀` and a `d₁`; `2<1<3`: vertex 2 is a `d₁` twice | not isomorphic; correction right |
| 5.3 retraction | coordinates `(u, w − u)`, weights `(1, 2)`; two axes | `v(w) = min(2, 1) = 1`, `ρ(x) = Mon(1, 1)`, `1 < 2` on `w − u`; `ρ(x_t) = σ(η₁)`, `ρ(y_t) = σ(η₂)`, common limit `σ(O)` | true; `≤` is the right direction |
| 5.5 log resolutions | `𝔸²`, `𝔪`; `I_N = xy(x, y)`; `𝔞 = 0` | `a_{E′} = min(1, 2) = 1`; `w₁ + w₂ + min(w₁, w₂)` not linear; `0` invertible nowhere | true |
| 5.6 limit theorem | `Z = ∅`; curve; `𝔸²` | both sides empty; one point; `ord_E(w) = 1 ≤ √2` | true |
| 5.7 valuation space | `Spec ℚ`; `Spec ℚ[u]`; arc valuation | no divisorial valuation; star of rays; `1 + 0 < 2` | true as corrected |

**Supplier citations resolved** (as the suppliers are now). On main:
TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7–0.9, 0.15, 0.19, 0.22 (trivially valued fields
included), 0.23, 0.28, 0.31, 6.1, 6.4 (uniform density of rational model functions) and its
Conventions (node `uv = a` of length `v(a)`); SchemeAndStackFoundations §§0.20, 0.21, 0.22, 4.11,
4.12, 4.17; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7;
ArakelovGeometryAndAbelianHeightsPartII §2.4 (nontrivial discrete divisorial valuations dense), §7.6
(1); AdicCoefficientsAndComparisonsPartII §§PA.1.3, PA.1.7; LocalFieldsRamificationPartII §§5.1, 5.2;
EtaleCohomologyFoundations §G.2; StableReduction §1.4; AdicSpacesPartIII §§R2.3, R2.8;
DiamondsAndVStacks §D5.13; ClassicalAdicEtaleCohomology §2.4; AlgebraicModuliForArithmeticGeometry
§7.10.2. At open heads: IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1 (c), 7.3 (c), 7.4,
8.1, 11.2, 12.1, 12.2 (a), 12.7 (a) (its `IsIntegralOverIdeal` and `idealIntegralClosure` have the
bodies repeated here, under another namespace); LocalUniformization §§1.1, 1.2 (weights in
`ℝ_{≥0}^d`), 2.2, 2.5, 6.3; ConeComplexesAndSubdivisions §§1.1 (several zero cells allowed, the
two-quadrant Check is there), 1.2, 1.3, 3.3, 5.1; LogCalabiYauPairs §§3.1–3.3 and
MultiplierIdealsOfPairsAndPointSeparation §9.10a (comparison only). All suppliers used as suppliers
are on main or earlier in the merge order.

**Duplication audit.** Mathlib and Tau Ceti have none of this roadmap's objects (checked by object:
seminorms with a centre on a scheme, punctured tubes, flag ideals, integral closure of ideals).
TropicalAndBerkovichArithmetic owns the spectrum, analytification and formal model functions with
their density over every complete nontrivially valued field; 4.3 owns the smaller class of functions
of vertical divisors on algebraic models over a complete discrete valuation ring and states the
inclusion, so neither statement implies the other as written. LogCalabiYauPairs (open, not in the
merge order) owns the dual complex, cone complex and monomial valuations of normal crossing pairs on
smooth varieties over a field; 5.1–5.2 state the strict case on Noetherian schemes and compare the
two on their common range in Checks (see the human reviewers' section).

Overlap check: read LocalUniformization, LogCalabiYauPairs, IntegralClosureOfIdealsAndReductionsPartII, AdicCoefficientsAndComparisonsPartII, TropicalAndBerkovichArithmetic, AdicSpacesPartV; monomial valuations of a regular local ring: LocalUniformization (cited); integral closure and Rees valuations: IntegralClosureOfIdealsAndReductionsPartII (cited); valuative points and `Val_K`: AdicCoefficientsAndComparisonsPartII (cited); spectrum, analytification, formal model functions: TropicalAndBerkovichArithmetic (cited); dual and cone complexes of normal crossing pairs over a field: LogCalabiYauPairs, compared with 5.1–5.2, which own the strict case on Noetherian schemes; nothing shared with AdicSpacesPartV.

Downstream use: skeleta of sncd-models with their retraction (5.4, for the planned ToroidalSemistableReduction), 6 clauses: complete discrete valuation ring → Conventions and Mathlib `IsDiscreteValuationRing`; model → Conventions; strict normal crossings special fibre → SchemeAndStackFoundations §4.17; `𝒳̂_η` → 2.4; `|Δ(𝒳_k)|` and `Sk(𝒳)` → 5.1, 5.2 with LocalUniformization §1.2; `ρ_𝒳` and `|f|(x) ≤ |f|(ρ_𝒳(x))` → 5.3, 5.4. Not statable at the pins, as the docstring says.

Downstream use: the limit theorem for a pair (5.6), 7 clauses: Noetherian quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; `X ∖ Z` regular and dense, `V(𝔞) = Z` → Mathlib `IdealSheafData.support`; slice → `slice`, 2.3; log resolutions and their directedness → 5.5 with ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; dual complexes → 5.1; transition maps → 5.3 and 5.6, first bullet; the homeomorphism → 5.6. Not statable at the pins, as the docstring says.

Downstream use: the integral-closure criterion (3.3), 5 clauses: locally Noetherian `X` → Mathlib; `Z` closed and nowhere dense → `IsClosed`, `interior Z = ∅`; `V(I) ⊆ Z` → `IdealSheafData.support`; integral closure on affine opens → `idealIntegralClosure`; values on `T(X, Z)` → `puncturedTube`, `absIdeal`. Stated in `Suggested.lean`; it elaborates with exactly these binders.

Source independence: 17 passages compared with 10 sources, none shared beyond formulas and hypothesis lists the mathematics forces (longest common run 7 words); largest share BFJ16, 22 of about 134 locators; contents compared with BFJ16 (models, model functions, dual complexes): independent, its three sections fall inside 2.4, 4.3–4.4 and 5.4–5.6 among fifteen others, in an order the dependency lines force (4.3 needs 2.4, 5.4 needs 4.3).

Research link: Layers 1–2 and 4–5 are the valuation spaces, model functions and retractions used by Jonsson–Mustaţă 2012 and Boucksom–de Fernex–Favre–Urbinati 2015 (valuative multiplier ideals), Mustaţă–Nicaise 2015 (Kontsevich–Soibelman skeleton), Boucksom–Jonsson 2022 and Boucksom–Favre–Jonsson 2016 (non-archimedean pluripotential theory); README "Downstream consumers" and these sources.

## Not verifiable

- ZS2 (Zariski–Samuel, volume II, Chapter VI §17): no text; cited for scope only and recorded as
  uncertified.
- The journal versions of Fa, dF, BBT, BFJ08, JM, BdFFU, BJ, BFJ16, MN: the arXiv versions were read
  and their numbering is what the README cites, as it says; agreement with the printed numbering was
  not checked.
- The statements the module docstring lists as not statable (1.7, 2.4, 2.5, 4.3, 5.1–5.7) were
  checked on paper only.
- Ownership against open pull requests was checked for the roadmaps whose text I could print (the
  suppliers and the closest roadmaps above), not for all open pull requests.

Automatic checks set aside as false positives: two leads that the names `CentredSeminorm.absIdeal` and `FlagIdeal.exists_approx_eval` occur nowhere (both are declared in `Suggested.lean`); a reported unknown identifier `of` at a line past the end of the file (the file elaborates with `sorry` warnings only).

## Source issues

- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says the comparison map is an isomorphism onto the analytification exactly when the locally algebraic scheme is proper; it should assume finite type for the "only if" (an infinite disjoint union of points); affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), printed pages 443–444: the source says the incidence simplicial set is independent of the total order up to canonical isomorphism; it should say this of the geometric realization only (a chain of three components); affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b), page 6 of arXiv v1: the source says the retraction does not decrease the value of an ideal; it should be that it does not increase it, as its proof shows; affects a stated result.
- **Gap** in BdFFU at §2.2, the sentence after (2.2), page 5 of arXiv v1: the source says normalized monomial valuations are those with a linear condition on the weights; it should assume the ideal of N becomes invertible on the resolution (`xy·(x, y)` on the plane); affects a stated result.
- **Gap** in JM at Remark 3.3, page 20 of arXiv v3: the source says a divisor extending the given one and containing the exceptional locus can be chosen; it should allow for the exceptional locus meeting the open set outside the given divisor; affects the proof.
- **Error** in JM at Corollary 4.10, page 27 of arXiv v3: the source says the approximating pair is adapted to an arbitrary valuation; it should omit adaptedness, which Definition 3.5 defines only for quasi-monomial valuations; affects a stated result.
- **Error** in JM at Remark 4.11 (with the last sentence of Remark 3.9), page 27 of arXiv v3: the source says divisorial valuations are dense in the valuation space and in every skeleton; it should assume positive dimension, respectively a nonempty divisor; affects a stated result.

## For the human reviewers

- Ownership: LogCalabiYauPairs (open pull request, not in the merge order) §§3.1–3.3 and this README 5.1–5.2, 5.5 both state dual complexes, cone complexes, monomial valuations and blow-ups of strata, at different generalities; README lines 1323–1329 say so.
- Scope: `NormalizedLinksAndModelFunctionsPartII` is named at README lines 1350–1358 as holding the toroidal and homotopy-type material; no such roadmap, pull request or package exists.
- Licence: `sources.toml` records eleven texts (Fa, BBT, dF, BFJ08, JM, BdFFU, BJ, BFJ16, MN, Th, HS) as `operator-local`; ZS2 is `uncertified` and cited for scope only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5ba4679a69d33e6ba2ea30ae87ca796537a6619", "job": "REV-PKG-NormalizedLinksAndModelFunctions", "model": "fable", "worker": "chris-x29"} -->
