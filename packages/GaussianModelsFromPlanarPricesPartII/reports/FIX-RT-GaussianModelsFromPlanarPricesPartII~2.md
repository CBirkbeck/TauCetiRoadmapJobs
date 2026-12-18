# FIX-RT-GaussianModelsFromPlanarPricesPartII~2

This round repairs the package after red-team round 2, passes a and b, both of 186f855. Both passes accepted the package and raised no finding.

- Pass a raised four small corrections (C01–C04) and one format note (N01).
- Pass b raised five small corrections (C01–C05) and two format notes (N01, N02), and asked one question about step 5 of 1.3.
- C01 of the two passes overlap in part (the needs lines of 5.1 and 5.2), and so do their C03. Each overlapping pair is settled once below.

Every item is right. All are applied, and one format note (pass a, N01) is applied partly in another form. None is disputed.

What changed:
- `packages/GaussianModelsFromPlanarPricesPartII/README.md`, in these places:
  - the Conventions (Fields and rings);
  - the needs lines of 1.1, 4.3, 5.1, 5.2, 6.3, 9.1, 9.3, 10.2 and 10.3;
  - the Dependencies paragraphs of Layers 1, 4, 5, 6, 7, 9 and 10;
  - step 5 of the route of 1.3;
  - the definition of (D) and steps 2–3 of the route of 4.4;
  - the statement, route and first Check of 9.3;
  - the route detail of 10.2, and steps 1 and 3 of the route of 10.3;
  - Checks of 4.1, 5.2 and 6.2;
  - the Downstream consumers and the Scope;
  - `## Exact supplier contracts`.
- `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged. No Lean statement corresponds to a changed README statement: 9.3 is not in the Lean file.

## RT-GaussianModelsFromPlanarPricesPartII~2a/C01, RT-GaussianModelsFromPlanarPricesPartII~2b/C01 (small correction) — applied

Old → new. The following were added to needs lines and Dependencies:
- 4.4 in 5.1 and 5.2;
- 6.2 in 6.3;
- GaussianModelsFromPlanarPrices §2.3 in 9.1;
- RealisationOfMatrixRankFunctionals §7.6 in 1.1;
- ContinuousRankLatticesAndFiltrations §7.1 in 5.2.

4.4 now defines (D) over every commutative ring R. The Conventions say so.

**Evidence.** Each omission is real:
- Layer 5 is stated for a functional "with the exponential shift law and (D) (4.4)". The route of 5.1 opens with (chain), and the routes of 5.2 use (chain), (add) and (move).
- 6.3 concludes that r "has a product enlargement", which is defined in 6.2.
- The route of 9.1(b) uses val(T^⊗n; y) = n·val(T; y). This is base 2.3(a) (GaussianModelsFromPlanarPrices design, §2.3(a)).
- 1.1 is stated for a tag functional, and tags are RealisationOfMatrixRankFunctionals §7.6 ("Tags and the exponential shift law", at its head).
- (add) of 5.2 is written with ∗, the convolution of ContinuousRankLatticesAndFiltrations §7.1 ("The sup-convolution and its measure", at its head).

No cycle arises: 4.4 needs 1.4, 4.2 and 4.3, and 6.2 needs 6.1.

The Layer 4 preamble puts tag functionals over K, while Layer 5 uses (D) over R. So the definition in 4.4 now opens "Define, over every commutative ring R". The Gaussian charts of (chain) and (add) are those of 1.4, which Layer 1 states over R. The Conventions sentence "Layer 5 … involves no flat" stays true: only the definition of (D) is used, and the Dependencies paragraph says "the definition of (D) in 4.4".

**Pattern.** Two audit scripts compared every supplier or own section that a section's text cites with its needs line. One looks for "base k.l" and "<Supplier> k.l"; the other for bare own ids. They found five more omissions, each repaired:
- 5.1's route uses the first Check of 1.3, so 1.3 is added to its needs line.
- 9.3's new route uses the shared bit, (mono) and the API of base 2.1. GaussianModelsFromPlanarPrices §2.1 is added.
- 10.2's statement says "9.2 and 9.3 apply", and its route detail now uses 10.1 (see 2a/C04). So 9.2, 9.3 and 10.1 are added.
- 10.3's step 3 now uses (mul) of base 2.1, so GaussianModelsFromPlanarPrices §2.1 is added.
- 4.3's definition uses contractions (base 8.3), so GaussianModelsFromPlanarPrices §8.3 is added (see 2a/N01).

The remaining hits are Checks or remarks that the Dependencies paragraphs mark as such: 1.2's sentence on existence, 4.4, 5.2, 6.1, 7.1, 7.2, 9.1 and 10.2. The forward mentions are the Lean notes of 1.1 and 5.2, the existence sentence of 1.2, step 1 of 4.3 (settled in round 1: 4.4 needs 4.3) and Checks. None is a dependency.

## RT-GaussianModelsFromPlanarPricesPartII~2a/C02 (small correction) — applied

Old → new (9.3). Old: "assume δ(y) ≤ G and val(Z; y) ≤ reg_ℓ(Z) …". New: "assume val(Z; y) ≤ reg_ℓ(Z) … Then δ(y) ≤ G, and …". The route now derives δ(y) ≤ G at Z = Δ_V(2). The first Check says that the hypothesis implies it and fails at G = 1/2.

**Evidence.** The reviewer's derivation holds; I checked it against the base design:
- The shared bit is δ(y) = val(Δ_V(2); y)/ln 2 (base 2.1). So val(Δ_V(2); y) = δ(y)·log 2.
- For V nonempty, Δ_V(2) is the sum of e₀^⊗V and e₁^⊗V. Each is the restriction of the tensor 1 (one-letter alphabets) by the column matrices e_0 or e_1 at each leg. So each has value ≤ val(1; y) = 0 by (mono) and the API of base 2.1, and value ≥ 0, hence value 0.
- Their values are 0 and 1, of ℓ-adic absolute value ≤ ℓ⁰, so exponents m_j = 0 are allowed. Then soft_ℓ(Δ_V(2)) ≤ G·log(e⁰ + e⁰) = G·log 2, and reg_ℓ ≤ soft_ℓ (n = 1).
- So the hypothesis at Z = Δ_V(2) gives δ(y)·log 2 ≤ G·log 2.
- For V empty, δ(y) = 0 < G (base 2.3(b)).

The source carries both hypotheses as section variables (AAC26, PV/VleftIdentityLeRfl2.lean). Dropping the redundant one does not narrow the statement. Making δ(y) ≤ G a conclusion keeps the fact that w_S ≤ w rests on.

**Pattern.** 9.3 is used in 10.2 ("9.2 and 9.3 apply … the shared bit of F being W") and in step 1 of 11.1. Both supply the equality-product hypothesis and so are unaffected. 9.3 is not in `Suggested.lean`. No other statement carries a hypothesis implied by another one of the same statement in this way. (10.2 has W(y) ≤ G as a genuine hypothesis, as the reviewer notes.)

## RT-GaussianModelsFromPlanarPricesPartII~2a/C03, RT-GaussianModelsFromPlanarPricesPartII~2b/C03 (small correction) — applied

Old → new. Downstream consumers. Old: "ArithmeticGaussianGeometriesPartII, a planned roadmap, takes … for the existence of an arithmetic Gaussian geometry". New: "takes the existence of a binary model (11.3), a binary seed model in its terms, as the hypothesis of its 6.2(c), which gives an arithmetic Gaussian geometry". Scope: "the planned ArithmeticGaussianGeometries" becomes "ArithmeticGaussianGeometries".

**Evidence.**
- ArithmeticGaussianGeometriesPartII is an open roadmap pull request (`roadmaps list`).
  - At its head, 6.2(c) passes from "a binary seed model" to an arithmetic Gaussian geometry: "an arithmetic Gaussian geometry exists as soon as a binary seed model does".
  - Its scope names this roadmap as the constructor of the binary seed model.
- ArithmeticGaussianGeometries is a package on the board and in the merge order, so "planned" misdescribes it as well.
- The other two consumers, RankDimensionComparisonAndPrimeVanishingPartIII and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry, are on neither main, the open pull requests, the board nor the merge order. "Planned" is kept for them.
- The new sentence is in the consumers section, not on a needs line, so it adds no supplier edge. The dependency check is unchanged.

**Pattern.** No other "planned" occurs in the README.

## RT-GaussianModelsFromPlanarPricesPartII~2a/C04 (small correction) — applied

Old → new. Route detail of 10.2. Old: "it is the case of the one-letter tensor and S = {ℓ} of the argument of 10.3". New: it is the key lemma of step 3 of 10.3 at T = 1, h = j = 0, S = {ℓ}; that lemma uses neither 10.2 nor finiteness. Step 3 of 10.3 is now stated for given Z_ℓ.

**Evidence.** The source has the same order (AAC26, PV/VleftIdentityLeRfl.lean):
- `logLeAdd_22`, extraction lines 18–36, is the key lemma. It bounds Σ_ℓ log ℓ·(F(T ⊗ Z_ℓ) − reg_ℓ(T ⊗ Z_ℓ)) by h + j for any family of equality products, with no finiteness hypothesis.
- `powDvdIdeal`, lines 38–51, is 10.2. It applies the lemma at the tensor 1 with one-letter alphabets, S = {ℓ}, h = 0, j = 0 and A the one letter. The spreading hypothesis comes from `logCard_6`, which is spreading at rate log 1 − 0 = 0 (this roadmap's 10.1).
- `logLeAdd_5`, lines 53–74, is 10.3. It chooses near-optimal products, which needs the infimum to be finite, and calls the lemma.

I checked the specialisation myself:
- T = 1 is nonzero and integral, and its slice at the one letter has ℓ¹ norm 1 = e⁰.
- 10.1 gives spreading at rate 0 for every flat.
- 1 ⊗ Z and Z are integer restrictions of each other (relabel the letters). So F and reg_ℓ agree on them, by (mono) and 9.1(c).
- The lemma therefore gives log ℓ·(F(Z; y) − reg_ℓ(Z)) ≤ 0, which is 10.2.

Step 3 of 10.3 had been phrased through smoothed values, so "the bound of step 3 for given equality products" had nothing to point at. It now states the bound for any Z_ℓ, merged into one. The merging has moved from step 1 to step 3, where the source does it (AAC26, PV/VleftIdentityLeRfl.lean, extraction line 26). Step 3 then passes to smoothed values: at the near-optimal Z_ℓ of step 1, F(T ⊗ Z_ℓ) − reg_ℓ(T ⊗ Z_ℓ) is within ε of F(T) − smoothed_ℓ(T), by (mul) of base 2.1. The needs lines follow: 10.2 gains 10.1, and 10.3 gains base §2.1.

**Pattern.** The only other route that cites a later section's route is 4.3 → 4.4. Its text already says "That comparison does not use 4.3".

## RT-GaussianModelsFromPlanarPricesPartII~2a/N01 (format note) — applied differently

Old → new:
- Layer 10 Dependencies gains "The first Check of 10.2 uses GaussianModelsFromPlanarPrices §2.1, which the statement of 10.2 does not need".
- RealisationOfMatrixRankFunctionals §7.6 is on 1.1's needs line instead (2b/C01).
- GaussianModelsFromPlanarPrices §8.3 is on 4.3's needs line, since its definition uses contractions.

**Evidence.**
- The Check of 1.1 uses RealisationOfMatrixRankFunctionals 7.6 (Checks). 1.1's statement also uses tags, which are 7.6 (pass b, C01). So the section belongs on the needs line, not in a sentence about Checks only.
- The first Check of 4.3 uses the first Check of base 8.3. 4.3's definition of a limit functional is also a limit of "e_1 of the contraction at height 1": contractions are base 8.3 (design §8.3, "Contractions"). So 8.3 belongs on the needs line of 4.3.
- The first Check of 10.2 uses (const) of base 2.1. 10.2's statement does not use it, but 10.3's step 3 now uses base 2.1. So the sentence says "the statement of 10.2".

**Pattern.** The audit of 2a/C01 found three more uses of this kind outside the statements, now named in their Dependencies paragraphs:
- 1.2's sentence on existence uses base 3.5 and 6.5 (Layer 1).
- The first Check of 4.4 uses EntropyProfilesAndGaussianModels §4.2, the one-step path (Layer 4).
- A Check of 7.1 uses the empty-index law of RealisationOfMatrixRankFunctionals §7.1 (Layer 7).

The Checks-only sentences of Layers 5, 6, 7 and 9 already existed. Layer 9's now names only base §4.3, since §2.3 is on 9.1's needs line.

## RT-GaussianModelsFromPlanarPricesPartII~2b/C02 (small correction) — applied

Old → new (4.4). The path index of (chain) and of steps 2–3 of its route is now i (x_i, Γ_ii′, ξ_(i,r), ξ_i). Step 2 says "the letter j is the stage throughout" and "the family at stage j of x_i". The letters P_j, w_j, n_r(j) and λ_j keep the stage j.

**Evidence.** In "P_j(y·ξ_j) of base 9.5 with ξ_j = (ξ_(j,r)·e_r^(1/2))_r", the first j was the stage and the others the path. I recomputed with ξ = y·ξ_i and ρ_r = e_r:
- The legs of P_j(y·ξ_i) sit at w_j·y·ξ_(i,r)·e_r^(1/2)/e_r^(1/2) = y·ξ_(i,r)·w_j (4.2's route), as step 3 says.
- ⟨ξ_i, ξ_i′⟩ = Σ_r ξ_(i,r)·ξ_(i′,r)·e_r = ⟨x_i, x_i′⟩_I by the Gram formula (EntropyProfilesAndGaussianModels 5.6).

**Pattern.** The definition (chain) wrote x_j and Γ_jj′ too. It is renamed with the route, so that the Gram matrix of step 3 is the Γ of the definition. No other place writes x_j: 5.1 and the Checks of 4.4 write x₀ = x₁ = x. 1.4 keeps j ∈ J, which is its own chart index and is never mixed with a stage.

## RT-GaussianModelsFromPlanarPricesPartII~2b/C04 (small correction) — applied

Old → new (`## Exact supplier contracts`):
- RealisationOfMatrixRankFunctionals gains 1.1.
- ContinuousRankLatticesAndFiltrations gains 3.2, 7.1 and 9.1.
- EntropyProfilesAndGaussianModels gains 1.2, 3.1, 5.1, 7.1 and 9.3.
- GaussianModelsFromPlanarPrices gains 3.5 and 6.4.
- A new subsection `From TauCetiRoadmap.GaussianTailsAndOrthantProbabilities` lists 2.4.

**Evidence.** Each section is cited and exists at the supplier's head with the subject named:
- ContinuousRankLatticesAndFiltrations:
  - 3.2: const_c, in the Conventions;
  - 7.1: ∗, in the Conventions and (add) of 5.2, and `supConv`;
  - 9.1: submodule systems, in the Conventions and in the docstring of `IsSubmoduleSystem`.
- EntropyProfilesAndGaussianModels:
  - 1.2: the docstrings of `Alphabet.agreeOn` and `Alphabet.agreeOff`;
  - 3.1: `Alphabet.fullEntropy` and `Alphabet.traceEntropy`;
  - 5.1: `Alphabet.profileQuantile`;
  - 7.1: `rectangleProduct` and `AreIndependentClasses`, used by (prod) in `SatisfiesModelClauses`;
  - 9.3: Checks of 7.2.
- RealisationOfMatrixRankFunctionals 1.1: label-increasing matrices in 4.1, and `IsLabelIncreasing`.

**Pattern.** The same comparison over GaussianModelsFromPlanarPrices found base 3.5 and 6.4 missing: 1.2's sentence on existence, and the Examples of Layers 8 and 11. They are added. GaussianTailsAndOrthantProbabilities is added for 2b/C05.

## RT-GaussianModelsFromPlanarPricesPartII~2b/C05 (small correction) — applied

Old → new (first Check of 5.2): "…which is positive; Sheppard's formula (GaussianTailsAndOrthantProbabilities §2.4) gives the rank 1/4 + arcsin(ρ)/(2π) with ρ = ⟨x, x′⟩_I/(‖x‖·‖x′‖), above 1/4 exactly when ρ > 0". Layer 5 Dependencies names §2.4 among the Checks-only sections. The contracts gain its subsection.

**Evidence.**
- GaussianTailsAndOrthantProbabilities is on main. Its §2.4 states that for abs(ρ) ≤ 1 the law `multivariateGaussian 0 (corrMatrix2 ρ)` gives {x₀ > 0, x₁ > 0} the probability 1/4 + arcsin(ρ)/(2π).
- The chain law gives the rank γ_(p,q,r)(Q(0, 0)). Rescaling the coordinates by positive factors does not change the quadrant, so its correlation is pq/(‖x‖·‖x′‖) = ρ. Closed and open quadrants agree because the marginals have no atoms (‖x‖, ‖x′‖ > 0).
- EntropyProfilesAndGaussianModels cites the same section for the same Check (its 10.3, "used by a Check only").
- The dependency check stays 0 problems: a roadmap on main is earlier than every open one.

**Pattern.** The other quadrant values (1.3, Checks; 6.4, Checks) are 1/4 for orthogonal directions, from independence, and 0 and 1/2 for opposite and equal rays, computed directly. None needs Sheppard's formula.

## RT-GaussianModelsFromPlanarPricesPartII~2b/N01 (format note) — applied

Old → new (first Check of 4.1). Old: "every contraction with matrix m sits at the origin and at (0, 1) with one letter per index leg". New: "every contraction sits at the origin and at (0, 1), with one letter per index leg when m is 1 × 1".

**Evidence.** In base 8.2, the assembly of families a_i (i ∈ ι) has a new leg recording i, so the index leg of the column assembly has card ι letters. The value e^(h − h′) is for the 1 × 1 case and is unchanged.

## RT-GaussianModelsFromPlanarPricesPartII~2b/N02 (format note) — applied

Old → new (first Check of 6.2). Old: "𝔅 is then an enlargement over ∅, whose only label of norm 0 is zero". New: "𝔅 is then an enlargement over ∅, the only filtration on ∅ being zero (6.1, Checks)". The citation is the first Check of 6.1, which cites EntropyProfilesAndGaussianModels 4.3. So no new supplier citation enters 6.2.

## Checks

- **Elaboration.** `lake env lean packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean`, run from the content checkout, gives four warnings "declaration uses `sorry`" (lines 619, 638, 672 and 739), no error, exit 0, 1.4 s. The file is unchanged.
- **Signatures.** I ran the `#check @` file for all 60 declarations (the worker's signature file) and compared the output with the recorded signatures. The 299 lines are identical (same md5). No binder changed.
- **Dependency check.** The command of the brief prints `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The README at HEAD gives the same line.
- **Full gate** on a scratch copy of the three files:
  `gate GaussianModelsFromPlanarPricesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL`.
  The only failure, `git=1` ("not a git repository"), is an artefact of the scratch copy.
- **Reader of needs lines.** I ran the content repository's reader (`gen_umbrella`, `Tree.refs`) on a scratch tree. The tree held this README, the base's accepted design, the five suppliers at their heads and GaussianTailsAndOrthantProbabilities from main.
  - On all 24 needs lines, the own ids read are exactly the ids written before the first semicolon.
  - No reference is unresolved (0 before, 0 after), and there is no forward or self edge.
  - The new references are those listed above, all resolved there.
- **Citations.** `roadmaps resolve` on the edited README lists only GaussianModelsFromPlanarPrices (§§3.5), which is board-only and expected. GaussianTailsAndOrthantProbabilities §2.4 resolves on main.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.3, δ(y) ≤ G as a conclusion | V empty; one leg; two points at distance 1 (flat), G = 1 and G = 1/2 | δ = 0 < G; δ = 0, val(Δ_V(2)) = 0 ≤ reg; δ·log 2 = 0.693 ≤ G·log 2 = 0.693 at G = 1, while at G = 1/2 reg ≤ 0.347 < 0.693 = val, so the hypothesis fails, as in the third Check of 9.1 | holds; the hypothesis implies it | 2a/C02 |
| 9.3 route, the decomposition | Δ_V(2) on two legs, ℓ = 2 | terms e₀⊗e₀, e₁⊗e₁, values 0, entries {0, 1} of 2-adic absolute value ≤ 1, m = (0, 0): soft ≤ G·log 2 | holds | 2a/C02 |
| 10.2 as the key lemma at T = 1 | V one leg; S = {ℓ}; h = j = 0; A the one letter | slice ℓ¹ norm 1 = e⁰; spreading rate log 1 − 0 = 0 (10.1); conclusion log ℓ·(F(Z) − reg_ℓ(Z)) ≤ 0 | gives 10.2 | 2a/C04 |
| 10.3 step 3, the bound for given Z_ℓ | T = (n), one letter, Z_ℓ = 1; S empty | Σ v_ℓ(n)·log ℓ ≤ log abs(n) + j; 0 ≤ h + j with h ≥ 0 | holds; it is implied by 10.3, since F(T ⊗ Z) − reg_ℓ(T ⊗ Z) ≤ F(T) − smoothed_ℓ(T) for every Z | 2a/C04 |
| 10.3 step 3, passage to smoothed values | near-optimal Z_ℓ with reg_ℓ(T ⊗ Z_ℓ) − F(Z_ℓ) < smoothed_ℓ(T) + ε | F(T ⊗ Z_ℓ) − reg_ℓ(T ⊗ Z_ℓ) = F(T) − (reg_ℓ(T ⊗ Z_ℓ) − F(Z_ℓ)) > F(T) − smoothed_ℓ(T) − ε | holds | 2a/C04 |
| 4.4, (D) over every commutative ring | zero ring; R = K | no Euclidean Gaussian functional over the zero ring (1.2), so no r has (D) there and Layer 5 is vacuous; over K the definition is the old one | consistent | 2a/C01 |
| 4.4 steps 2–3 after renaming | x₀ = x₁ = F(π_({0})) on I = {0}; ρ_r = e_r | one time ξ_(i,0) = 1, e₀ = log 2; leg at y·1·w_j; Gram 1·1·log 2 = log 2 = ‖x‖², value 2^(1/2) ≈ 1.414 as in the 4.4 Check | holds | 2b/C02 |
| 5.2 Check with Sheppard | ρ = 0, 1/2, 1 | 1/4, 1/3, 1/2; ρ > 0 iff the rank exceeds 1/4 | holds | 2b/C05 |
| 4.1 first Check | m = (1); m a 2 × 3 matrix | index legs with 1 letter each; with 2 and 3 letters | wording now exact | 2b/N01 |
| 6.2 first Check | I′ = ∅ | the only filtration on ∅ is zero; (agree) at x + zero = x returns r | holds | 2b/N02 |
| 1.3 step 5, the inputs | the source's two inclusions | column condition: U at the midpoint tag ≤ sum of the two U and the base; row condition: meet of the two K cut by columns ≤ K at the midpoint; the meet-of-steps limit uses both through K(0, −R), R → ∞ | the inputs are (i) and (ii) | question of pass b |

## Supplier citations of the changed sections

Each citation was checked at the open head of the supplier's pull request, or on main for GaussianTailsAndOrthantProbabilities. GaussianModelsFromPlanarPrices was checked in its accepted design on the board, which is its only text.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealisationOfMatrixRankFunctionals §§7.6 and 8.3 | yes | yes | 7.6: tags (c, h) with the order on heights, and the shift law |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3 | yes | yes | unchanged |
| 1.2 (sentence on existence) | GaussianModelsFromPlanarPrices §§3.5 and 6.5 | yes (design) | yes | Checks-only sentence added to the Layer 1 Dependencies paragraph |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.3, 8.5(b) and 9.1–9.4 | yes (design) | yes | 8.3: contraction at height s of rows and columns, constant lowered by s·log card A |
| 4.4 (first Check) | EntropyProfilesAndGaussianModels §4.2 | yes | yes | one-step path F(Y) |
| 5.1 | RealisationOfMatrixRankFunctionals §§4.1 and 4.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3 and 12.3; EntropyProfilesAndGaussianModels §§4.3, 5.4 and 5.5 | yes | yes | unchanged; own 1.3 and 4.4 added |
| 5.2 | ContinuousRankLatticesAndFiltrations §§4.2, 7.1, 10.1 and 13.3 | yes | yes | 7.1: (x ∗ y)_c = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b)), an L² filtration |
| 5.2 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2 and 8.3; ContinuousRankLatticesAndFiltrationsPartII §§4.2(f) and 7.2; EntropyProfilesAndGaussianModels §§10.1 and 10.2 | yes | yes | unchanged |
| 5.2 (first Check) | GaussianTailsAndOrthantProbabilities §2.4 | yes (main) | yes | 1/4 + arcsin(ρ)/(2π) for abs(ρ) ≤ 1 |
| 6.3 | GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6 and 9.2–9.5 | yes (design) | yes | unchanged; own 6.2 added |
| 7.1 (Check) | RealisationOfMatrixRankFunctionals §7.1 | yes | yes | API: N vanishes when ι or κ is empty |
| 9.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1 and 2.3 | yes (design) | yes | 2.3(a): val(T^⊗n; y) = n·val(T; y) |
| 9.3 | GaussianModelsFromPlanarPrices §§2.1, 2.3 and 7.1 | yes (design) | yes | 2.1: δ(y) = val(Δ_V(2); y)/ln 2, (mono), API val(1; y) = 0 and val ≥ 0; 2.3(b): δ = 0 on the empty set |
| 10.2 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4(b) | yes (design) | yes | unchanged; own 9.2, 9.3 and 10.1 added |
| 10.2 (first Check) | GaussianModelsFromPlanarPrices §2.1 | yes (design) | yes | (const) |
| 10.3 | GaussianModelsFromPlanarPrices §§2.1, 2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4(b) | yes (design) | yes | 2.1 (mul): val(S ⊗ T) = val(S) + val(T) for S, T ≠ 0 |

## Ownership against open pull requests

The repair adds no construction and no target. The new citations are of existing sections (one roadmap on main, the others already suppliers), so no ownership question arises. `additions.json` stays empty and no gap is declared.

## For the maintainer

- **No name changed.** No Lean name and no section id changed, so nothing that another roadmap cites moves. The statement of 9.3 changed: one hypothesis has become a conclusion. 9.3 is cited only inside this roadmap (10.2, 11.1).
- **New supplier.** GaussianTailsAndOrthantProbabilities (on main) is now cited, by a Check of 5.2 only. EntropyProfilesAndGaussianModels cites it the same way.
- **Question of pass b (step 5 of 1.3).** Pass b asked which log-convexity gives the inclusion. The source answers it (AAC26, TF/TagMatrixIccData.lean):
  - `addLeLow` (extraction lines 62–73) is from the column condition, and `addBound_219` (lines 75–87) from the row condition.
  - Both feed the structure from which `tendstoGtRel_7` (lines 136–140) takes the inclusion, as a limit over base-row tags K(0, −R).
  - Step 5 now reads "The log-convexity of N in a column and in a row ((i) and (ii) of 1.2), through a limit in the height of the base row". It stays marked as the source's and outlined.
- **Human-reviewer sections.** Both passes have a section for the human reviewers: the licence, and the double statement of binary models with EntropyProfilesAndGaussianModelsPartII 3.1. Neither section changes any file here.
- **Base citations.** The citations of GaussianModelsFromPlanarPrices were checked against its accepted design. When its package README exists, they need resolving again.
