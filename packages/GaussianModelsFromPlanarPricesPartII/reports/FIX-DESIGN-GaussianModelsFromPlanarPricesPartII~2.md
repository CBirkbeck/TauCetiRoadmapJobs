# FIX-DESIGN-GaussianModelsFromPlanarPricesPartII~2

Repair of the design (`packages/GaussianModelsFromPlanarPricesPartII/design/README.md`, `design/plan.json`, `sources.toml`) after the review REV-DESIGN-GaussianModelsFromPlanarPricesPartII of 5a50d99: three findings (F01–F03, all P2), six small corrections (C01–C06) and one format note (N01). F01 and F02 are applied; F03 is right about the mathematics, but its repair is refused by the direction check because of a sentence in another roadmap (see its section). Every small correction and the format note is applied.

## F01 (P2) — applied

Old → new (4.1, route step 1): "(col) and (row) … exactly, since they are local restrictions" → up to exp(π·ρ·log card(ι × ι′)/s), rows likewise: index by pairs (i, i′), copy them to the family legs (base 8.5(b), cost by base 3.4), restrict locally (base 8.1). Route detail names this the source's; *Needs:* gains base 3.4.

Evidence. The finding is right. A local restriction is a product of coefficient maps, one per place, and so it cannot raise the rank of the tensor flattened at a place. Take one old column, q = (1 1) and a family leg at p ≠ 0 carrying n letters. The old contraction has flattening rank at most n at p. The new one carries (z, blank) when the index leg shows 1 and (blank, z) when it shows 2, which gives up to 2n independent vectors. The source has these laws only with the error factor: AAC26, PT/ExpIdentity.lean, `adjoinIdentityBound_2` and `adjoinIdentityBound_6` (lines 164–167 and 174–177 of its extraction), and PT/RecLoc.lean, `mulLeExp_9` and `sumLeExp_2` (lines 133–136 and 144–147). There the copying step (`labBound_2`, line 77) carries the factor exp(π·R·log card P/G), with P the set of pairs (i, i′) where q is nonzero.

The value π·ρ comes from base 3.4. W(y) = (1/2)·∫₀^(2π) max_v ⟨y_v, e(θ)⟩ dθ. For points within ρ of the index leg's position p, the integrand is at most ⟨p, e(θ)⟩ + ρ, whose integral is 2πρ. A single leg has W = 0, so base 8.5(b) costs at most exp(π·ρ·log card P/s). The factor tends to 1 as ρ → 0 along 𝒰 (hypothesis (i)), so step 2 and the statement of 4.1 are unchanged. The trivial families of the first Check have ρ = 0, and there the law is exact.

Pattern. I searched the README for other claims that a law holds exactly by local restriction ("local restriction", "exactly").
- The dominations of 6.3 (step 3) compare the families of a single label. They split no column.
- The hull comparison of 4.4 maps each tuple of components at a position to the components read there, so it is local at each place. This also answers the reviewer's question on 4.4: at the position ξ_(j,r)·y·w_j, the path family's letter is the tuple of the components r′ with ξ_(j,r′) ≥ ξ_(j,r). The map projects it to component r, and the letters at the other positions are summed out. On the support the components agree at all legs, so the sum over samples is the product tensor. No change was needed.

Other places changed for consistency:
- the locator of 4.1 (C01);
- the Dependencies of Layer 4 (4.1 uses base 3.4);
- the base contract line for 3.1–3.4 (now also "used in 4.1");
- plan.json target 4.1: prerequisite base §3.4 added, and its locator updated.

## F02 (P2) — applied

Old → new (7.1, route): "f ≤ card ρ, and f vanishes for large β" → f is decreasing; f ≤ card ρ on (−∞, 0]; f(β) ≤ Σ_i tail(‖x_i‖, β − β_i) by modularity and rank–nullity (ContinuousRankLatticesAndFiltrations 10.2) and 5.1(b); tail(σ, t) ≤ exp(−t²/(2σ²)) (Chernoff) and tail(0, t) = 0 for t > 0 give integrability on (0, ∞).

Evidence. For s = Id(x, (0)) with ‖x‖ = 1, f(β) = tail(1, β), which is 0.1587 at β = 1 and 0.00135 at β = 3, and never 0. The new bound is proved from stated suppliers:
- *Sums.* ContinuousRankLatticesAndFiltrations 10.2 says that rank is modular, so rank(A + B) ≤ rank A + rank B.
- *Column images.* The same section gives rank–nullity, rank(A) = rank(tA) + rank(A ∩ ker t). Applied to the column v_i as a ρ × 1 matrix, it gives rank(v_i·U) ≤ rank(U).
- *Monotonicity.* RealisationOfMatrixRankFunctionals 1.3 says that column spans are monotone in U, and 1.1(b) here says that steps decrease in the level.
- *Gaussian tail.* The Chernoff bound is `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (Mathlib, Probability/Moments/Basic.lean, line 433 at the pin), used at λ = t/σ² with `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean, line 492).

EntropyProfilesAndGaussianModels 9.2 uses the same inequality on rank D_b in its own route. As the reviewer notes, the source has the integrability as a conclusion (AAC26, GM/TendstoGtCard.lean), so the statement of 7.1 stands.

Pattern. No other route claims that Gaussian steps vanish. The routes of 5.1 and 7.2 already say "tend to" and use bounded or L² integrability.

Other places changed for consistency:
- the *Needs:* of 7.1 (RealisationOfMatrixRankFunctionals 1.3, ContinuousRankLatticesAndFiltrations 10.2, and the two Mathlib names);
- the Dependencies of Layer 7;
- the supplier contracts: the Mathlib Gaussian bullet gains Probability/Moments/Basic.lean, RealisationOfMatrixRankFunctionals 1.3 adds 7.1, and ContinuousRankLatticesAndFiltrations 10.1–10.3 adds 7.1;
- plan.json target 7.1: four prerequisites added.

## F03 (P2) — not actionable in this package: the citation that would settle the ownership makes the direction check report a CYCLE through a Scope sentence of EntropyProfilesAndGaussianModelsPartII, which only that roadmap's pull request (or the maintainers) can change

The finding is right about the mathematics. EntropyProfilesAndGaussianModelsPartII 3.1 (at the head of its open pull request) defines seed models with the clauses (move), (normal), (add), (prod) and (prime defect), and binary models as seed models on the binary alphabet. These are, clause by clause, 5.2 and 11.2 here. That roadmap is earlier in the merge order and is the right owner.

The repair cannot be made from this folder.
- *As is.* The README without the citation gives `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`.
- *With the citation.* I added `EntropyProfilesAndGaussianModelsPartII 3.1` to the *Needs:* of 11.2 on a scratch copy of this round's README. The brief's direction check then prints:

      CYCLE: GaussianModelsFromPlanarPricesPartII consumes EntropyProfilesAndGaussianModelsPartII (#503) and is consumed by EntropyProfilesAndGaussianModelsPartII (#503), which comes first: a supplier after a consumer, a cycle through GaussianModelsFromPlanarPricesPartII
      depcheck: 42 roadmaps, 1 problem(s)

- *Where the back edge comes from.* It is built from that roadmap's README alone (line 1210 at its head), the Scope bullet "the existence of a binary model, which neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII". The check reads any line holding the word "suppliers" as a supplier statement. Its Downstream-consumers line ("GaussianModelsFromPlanarPricesPartII is planned to use the definition of a binary model (3.1)") is a paragraph, not a bullet, so it does not declare this roadmap as a consumer.
- *The full simulation.* The gate's dependency check, run on the copy with the citation, with that README patched in memory, gives:

| EntropyProfilesAndGaussianModelsPartII README | problems |
| --- | --- |
| as at its head | 3: NOT IN ORDER, CYCLE among the two, CYCLE through open pull requests |
| "nor its suppliers" dropped from the Scope bullet | 1: NOT IN ORDER (expected for a design) |
| the "planned to use" consumer paragraph made a bullet | 1: NOT IN ORDER (expected for a design) |

The worker refuses a CYCLE even when it is false. That happened at the design stage of this roadmap: a report-only answer was refused. So the citation would make this round unsubmittable. The gate's own rule for a cycle through open pull requests is to withdraw the citation and state the item here, and that is the current text. The Scope paragraph "Placed here, with a second statement elsewhere" already records the duplication and the owner, and I left it unchanged.

What settles it is a one-line change in EntropyProfilesAndGaussianModelsPartII: either drop "nor its suppliers" from its Scope bullet, or make its consumer paragraph a bullet. After that, 5.2 and 11.2 here become citations of its 3.1, exactly as the review proposes. That edit is outside this package. The reviewer reached the same conclusion ("that is for the maintainers to settle").

## C01 (small correction) — applied

Old → new (4.1 locator): "PT/UltrafilterRec.lean and PT/RecLoc.lean (the limit and its laws), PT/ComapSubmodule.lean, PT/ScalarColumnImage2.lean and PT/ExpIdentity.lean (the finite-stage inequalities)" → "PT/ComapSubmodule.lean and PT/ScalarColumnImage2.lean (the limit and its laws), PT/RecLoc.lean and PT/ExpIdentity.lean (the finite-stage inequalities)".

Checked in AAC26:
- `existsDataAtToNNReal` (an ultrafilter and s > 0) is in PT/ComapSubmodule.lean, line 194 of its extraction, and `existsTagMatrix` is in PT/ScalarColumnImage2.lean, line 139.
- PT/UltrafilterRec.lean holds only definitions.

The route detail of 4.1 now names PT/RecLoc.lean, PT/ExpIdentity.lean and PT/ComapSubmodule.lean (`sumBound_51`, line 186) for the finite-stage inequalities. plan.json 4.1 is updated to match.

## C02 (small correction) — applied

Old → new (Conventions, Sources): "None of the source's identifiers is a name of this roadmap." → "Apart from the one-word clause labels, such as (move), (chain) and (agree), which are the source's, none of the source's identifiers is a name of this roadmap." The version note in `sources.toml` now names the ten labels.

Checked:
- (move), (normal), (add) and (prod) are fields in GM/BinaryGaussianModel.lean (lines 58–65 of its extraction).
- (link) is a field in FE/Local.lean (line 64).
- (chain), (agree), (source), (target) and (mul) are fields in GM/AevalIff.lean (lines 28–72).

## C03 (small correction) — applied

Old → new (3.2, route): step 2 now defines D_ℓ(ξ), for ξ in the Grothendieck group G, as the infimum of the c with a ≤_(q̃_ℓ, c) b over the pairs with ξ = [a] − [b]. Step 3 reads "Δ_ℓ(a) − Δ_ℓ(b) ≤ D_ℓ([a] − [b]) ≤ c …, since then a ≤_(q̃_ℓ, c) b (step 1)".

This is the source's majorant: `grothendieckAddGroupBound` in UL/GrothendieckAddGroupAddSubmonoid.lean (lines 66–105 of its extraction) takes the infimum over the representatives of ξ.

## C04 (small correction) — applied

Old → new (Summary): *Realisation* "Every positively homogeneous flat has" → "… flat over ℚ has". *Product-formula inequality*: now with the hypotheses of 10.3 (a leg t; A containing the letters t carries on the support; j ≥ 0; G ≥ W(y), G > 0; spreading for flats within ε₀ > 0 of F(T; y); smoothed values at G).

The other three headlines carry the hypotheses of 1.3, 3.2 and 11.1–11.3; I checked each against its layer.

## C05 (small correction) — applied

Old → new (11.1, first Check): "For a system with one column, multiplying the column by ℓ multiplies the encoded tensor by ℓ" → (prime) is asked for admissible pairs such as ((1 1), …) and ((ℓ 1), …) of 11.2; the bookkeeping (−1 by 9.2(c), +1 by base 7.2(c)) concerns the modified column's part of the encoded tensor.

EntropyProfilesAndGaussianModels 8.4 says "in (prime) and (unit) so is the modified system". With one column and one row, (1) becomes (ℓ), which has no unit column. The plan.json test `primeConvention` is restated the same way.

## C06 (small correction) — applied

Old → new (5.2, first Check): "≥ 1/4 when both norms are positive, with 1/4 exactly for orthogonal profiles" → "≥ 1/4", and above 1/4 for positive norms, since by the Gram formula the pairing is at least the last times' product times the last gap; 1/4 occurs on disjoint coordinates (6.4, Checks).

EntropyProfilesAndGaussianModels 5.6 gives ξ_0 ≤ ⋯ ≤ ξ_(r−1), e_i > 0, and "x is nonnegative iff ξ_0 ≥ 0".

Pattern. The second Check of 6.4 said "1/4, as for orthogonal profiles in the chain law". It now says that 1/4 is the quadrant rank of orthogonal directions in 1.3(b), which steps of two nonnegative filtrations of positive norm on a common chain never reach. The plan.json test `nonnegativePairs` is restated.

## N01 (format note) — applied

Old → new (Dependencies of Layer 6): appended "The first Check of 6.1 uses EntropyProfilesAndGaussianModels 4.3, which the statements do not need."

Pattern. The Checks of 5.2 cite EntropyProfilesAndGaussianModels 5.6 and ContinuousRankLatticesAndFiltrations 7.2(a), which 5.2's *Needs:* does not list. The Dependencies of Layer 5 now say so in the same words, and the contract line for EntropyProfilesAndGaussianModels 5.3–5.6 adds "the Checks of 5.2".

## Supplier citations in the changed text

"base" is GaussianModelsFromPlanarPrices, read as its accepted design on the board. The other roadmaps were read at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | base 3.4 | yes | yes | W(y) = (1/2)·∫ max_v ⟨y_v, e(θ)⟩ dθ, which gives W ≤ π·ρ in a disc of radius ρ |
| 4.1 | base 8.5(b) | yes | yes | copying a letter readable at a set S of legs to new positions costs exp((W(S ∪ q) − W(S))·log card C/G) |
| 4.1 | base 8.1 | yes | yes | local restriction with the weight condition; monotonicity of e_G |
| 4.1 | base 7.4, 8.2–8.6; RealisationOfMatrixRankFunctionals 7.1, 7.2, 7.4, 7.6 | yes | yes | unchanged citations |
| 7.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | "v[U] is monotone in U" |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | modularity, rank–nullity, rank(W^ι) = card(ι)·mass |
| 7.1 | RealisationOfMatrixRankFunctionals 4.2, 8.3; EntropyProfilesAndGaussianModels 8.1, 9.1, 9.2 | yes | yes | unchanged citations |
| 5.2 (Checks) | EntropyProfilesAndGaussianModels 5.6 | yes | yes | ξ nondecreasing along the chain, e_i > 0 |
| 11.1 (Check) | EntropyProfilesAndGaussianModels 8.4 | yes | yes | (prime) asks admissibility of the modified system |
| 11.1 (Check) | base 7.2(c) | yes | yes | adding c to every weight of one leg adds c to Ψ_φ |
| 6.1 (Check, N01) | EntropyProfilesAndGaussianModels 4.3 | yes | yes | Dependencies note only |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1 step 1, (col) | one old column, q = (1 1), family leg at p ≠ 0 with n letters | old flattening rank at p ≤ n; new up to 2n, so no local restriction | exact law false; factor needed | applied (F01) |
| 4.1 step 1, factor | ρ = 0.1, s = 1, card(ι × ι′) = 2; ρ = 0 | exp(π·0.1·log 2) = 1.2433; factor 1 at ρ = 0 (trivial families, first Check) | factor → 1 as ρ → 0; statement unchanged | none |
| 4.1, W bound | points within ρ of p; the segment of length 2ρ; the disc | (1/2)·∫ (⟨p, e(θ)⟩ + ρ) dθ = π·ρ = 0.3142 at ρ = 0.1; segment W = 0.2 ≤ 0.3142 | holds | none |
| 7.1, integrability | Id(x, (0)) with ‖x‖ = 1, a = 1 | f = tail(1, β); ∫ e^β·tail(1, β) dβ = 1.648721 (numerical) = e^(1/2) = r(s; 1) by 1.4(a) | identity and bound consistent | none |
| 7.1, Chernoff | σ = 1 at t = 1, 3; σ = 0 | 0.1587 ≤ e^(−1/2) = 0.6065; 0.00135 ≤ e^(−4.5) = 0.0111; tail(0, t) = 0 for t > 0 | holds | none |
| 7.1, subadditivity | T(x, x, 0) = ((1 1), (x, x), (0, 0)); κ empty | f = tail(‖x‖, β) ≤ 2·tail(‖x‖, β); f = 0 (v[U] = 0) | holds | none |
| 3.2, D_ℓ | M = ℕ, q(n) = c₁·n; ℕ² with q = max | D(ξ) = c₁·ξ, which forces Δ = q; D((1, 1)) = 1, D((1, −1)) = 1, and Δ = (a₁ + a₂)/2 gives 1 ≤ 1 and 0 ≤ 1 | consistent with both Checks of 3.2 | applied (C03) |
| Summary, product formula | T = (12), one leg and one letter, j = 0, S = {2, 3}, G > 0 = W(y) | 2·log 2 + log 3 = log 12 = h | equality, as in the first Check of 10.3 | applied (C04) |
| 11.1 Check | ((1 1), zero, zero, (0, 0)) → ((ℓ 1), …, (1, 0)); one column, one row | both admissible; −1 + 1 = 0 on the modified column's part; (ℓ) has no unit column, so (prime) asks nothing | holds | applied (C05) |
| 5.2 Check | x = x′ = F(π_({0})); x = zero; correlation c > 0 | rank 1/2; tail(‖x′‖, 0) = 1/2 ≥ 1/4; 1/4 + arcsin(c)/(2π) > 1/4 (0.3333 at c = 1/2) | above 1/4 for positive norms | applied (C06) |
| 6.4 Check | x on I, x′ on I′ disjoint, positive norms | (1/2)·(1/2) = 1/4 = the orthonormal value of 1.3(b) | holds; no common chain (nontrivial levels on disjoint coordinates are incomparable) | reworded |
| 11.2 against EntropyProfilesAndGaussianModelsPartII 3.1 | the five clauses and the data | identical | two owners | not actionable here (F03) |

## Checks run

- Direction check (the brief's command) on the edited README:

      candidate: GaussianModelsFromPlanarPricesPartII is not in the merge order yet; checked as if placed after GaussianModelsFromPlanarPrices (the intake inserts it when its design is accepted)
      depcheck: 42 roadmaps, 141 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line.
- Plan validator (`lanes.design.validate_plan`): no problems. `design_summary`: "design of GaussianModelsFromPlanarPricesPartII: 11 layers, 31 targets, 65 tests, 0 gaps".
- Worker file checks (`board.file_problems` on the three deliverables, `gates.manifest_text_problems` on `sources.toml`): no problems. The version note is 855 characters.
- Full gate on a scratch copy (design README, placeholder `Suggested.lean`, metadata of another roadmap renamed): every check is 0 except `depcheck: NOT IN ORDER` (expected at the design stage) and `git` (the scratch copy is not a repository).
- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere. I checked the two new Mathlib names by hand at the pin (paths and lines above).
- `Suggested.lean`: a design has none, so nothing was elaborated and no `#check` pass applies.
- Sources: no new fetch. Every locator I changed or relied on was read in the worker's cached extractions of AAC26 at commit 91ea0fd: PT/ComapSubmodule.lean, PT/ScalarColumnImage2.lean, PT/RecLoc.lean, PT/ExpIdentity.lean, PT/UltrafilterRec.lean, UL/GrothendieckAddGroupAddSubmonoid.lean, GM/BinaryGaussianModel.lean, FE/Local.lean and GM/AevalIff.lean. Nothing is missing, so no `needs-references.toml` was written.
- Gate failures listed in the brief: none.

## Ownership against open pull requests

No construction was added. The new inputs are a supplier section of the base (3.4), two sections that were already cited (RealisationOfMatrixRankFunctionals 1.3, ContinuousRankLatticesAndFiltrations 10.2) and two Mathlib declarations. The only shared object is the binary model with its clauses, owned by EntropyProfilesAndGaussianModelsPartII 3.1 (F03). That is unchanged by this round and was checked against the 44 open pull requests the brief lists.

## For the maintainer

- F03 needs one line in EntropyProfilesAndGaussianModelsPartII, README line 1210 at the head of its pull request: drop "nor its suppliers" from the Scope bullet, or turn its "GaussianModelsFromPlanarPricesPartII is planned to use …" paragraph under Downstream consumers into a bullet. Either one alone clears the cycle (simulated above). Then 5.2 and 11.2 here should cite its 3.1, and the "Placed here, with a second statement elsewhere" paragraph should be replaced by that citation. Under the brief's rules, a re-raise of F03 goes to a human.
- No id or name that another roadmap cites changed. Section numbers, target ids and proposed names are as before. The downstream consumers (the planned ArithmeticGaussianGeometriesPartII, RankDimensionComparisonAndPrimeVanishingPartIII and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry) cite 11.1–11.3, which are unchanged in substance.
- The opening overview is now 841 words (763 before), because C04 asks for the full hypotheses of the product-formula headline.
