# FIX-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices~2

Repair of the design after the review REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices (two findings, three small corrections, three format notes). Files changed: `packages/GrowthBoundsAndRankEstimatesForDepthMatrices/design/README.md` and `packages/GrowthBoundsAndRankEstimatesForDepthMatrices/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old → new ("What the manuscripts state", third bullet): "double sums converge unconditionally in cost, by grouping by the larger index and keeping half of the stretched exponential decay" → "in the flatness step of that proof, a series over two indices converges in cost whatever the order of summation, because its terms can be collected by the maximum of the two indices at the price of half of their decay rate". The rest of the bullet is unchanged.

Verification: the source sentence is OAI26SAC2 lines 19641–19642, in the proof of Lemma 57.2 (statement at line 19618, under `=== page 400 ===` with running head "400", so p. 400 is right). The old README sentence shared 15 of the source's 19 words in order, as the review says. I compared the new sentence word by word with the source: the longest shared run is two words ("in cost"), and 8 of the source's 19 word tokens occur in it at all ("in", "cost", "by", "the", "half", "decay"). The content is the same: "unconditional" is "whatever the order of summation"; "grouping by the larger index" is "collected by the maximum of the two indices"; "retaining half the … decay" is "at the price of half of their decay rate".

Pattern: no other sentence of the README or the plan paraphrases a manuscript passage this closely. The other two bullets of that section were compared by the review as independent. The plan has no copy of this sentence.

## F02 (P2) — applied

Old → new. 1.6, first Check: "The system whose good families are exactly the empty ones is not lawful either, since (M2) makes every zero family good, also on nonempty index sets" → "On a category with at least one object X₀, the system whose good families are exactly the empty ones is not lawful either, since (M2) makes the zero family X₀ → X₀ on a one-point index set good. On a category with no object the only families are the empty ones, so that system is the system of all families, lawful by (a)." 2.12, second Check: "every sublevel set is ℝ" → "the sublevel sets {g ≤ r} with r ≥ 0 are ℝ, not compact (those with r < 0 are empty)".

Verification. 1.6: on the empty category (vacuously preadditive), a family indexed by a nonempty set I needs a map I → Ob C = ∅, so none exists. The only families are the empty ones, and "good exactly when empty" is "every family good". 1.6(a) proves that system lawful. With one object X₀ and I = {∗}, the zero morphism X₀ → X₀ is a nonempty family that (M2) makes good at every u. The first sentence of the Check (no good family; (O) needs the empty family) holds on every category, because the empty family exists for I = ∅. 2.12: for g = 0, {g ≤ r} = ∅ when r < 0, and ∅ is compact; it is ℝ when r ≥ 0. So the hypothesis of (b) fails at r = 0, and the conclusion drawn (Ball(0, 0) is all probability measures, not compact) stands.

Pattern: the plan's test `empty_system_not_lawful` of 1.6 made the same claim ("no good families, or only empty ones, is not lawful"). I restated it with the same case split. The plan's 2.12 test (`g = 0 on R: Ball(0,0) is all probability measures, not compact`) does not claim that every sublevel set is ℝ, so it is unchanged. I read the remaining Checks of Layers 1–3 for another "every …" claim that fails on an empty object and found none. The empty-index Checks of 1.1, 1.3, 1.4, 3.13 and 3.15 state their empty case explicitly.

## C01 (small correction) — applied

Old → new (last sentence of "Scope and ownership"): "… and the reconstruction of decaying rows belong to GrowthBoundsAndRankEstimatesForDepthMatricesPartII, …PartIII and …PartIV" → "… are outside this roadmap; planned as GrowthBoundsAndRankEstimatesForDepthMatricesPartII, …PartIII and …PartIV". I confirmed that none of the three is on content main (no folder under `TauCetiRoadmap/`), in the open-pull-request list, in the board packages index or in the merge order. The Summary and "Downstream consumers" name them as consumers, as the filed text does, and are unchanged.

## C02 (small correction) — applied

Old → new: the list of instances in the planned SmoothRepresentationsOfLocalGroups section, under "Exact supplier contracts", gains two clauses. One is Tau Ceti `MeasureTheory.AddContent.integralSimple` (TauCeti/MeasureTheory/Integral/AddContent.lean): real simple functions against a real content on a ring of sets that contains the measurable sets. The other is StochasticCalculus §0.0: algebra-simple functions against a finite nonnegative finitely additive content on a set algebra. Both are named as the case V = W = N = ℝ with β the multiplication. The plan's `gaps` entry `content-integration-ring-of-sets` (`detail`) gains the same two instances.

Verification: at the Tau Ceti pin, `integralSimple` is the linear map `SimpleFunc α ℝ →ₗ[ℝ] ℝ` with value `∑ c ∈ f.range, ν (f ⁻¹' {c}) * c`, for `ν : AddContent ℝ C`, `IsSetRing C` and every measurable set in C. Expanding f as Σ_c c·1_(f⁻¹{c}) gives the planned I the same value Σ_c β(c, ν(f⁻¹{c})). StochasticCalculus §0.0 on main (README, the paragraph beginning "For a finite nonnegative finitely additive content on a set algebra") constructs exactly that integral. A set algebra is a ring of sets. Neither states the planned section, which has monoid values, a general ring of sets and a biadditive pairing. So the entry stands.

## C03 (small correction) — applied

Old → new (first bullet after 1.1(a)): "Allowances are determined by their values; for every allowance P there is C ≥ 0 …" → "For every allowance P there is C ≥ 0 …". An allowance is defined as a function with three properties, so the clause asks for nothing. The filed §1 does not contain it. The plan never stated it, so the plan is unchanged.

## N01 (format note) — applied

"ℤ × ℤ (a ℤ-module, not a ring)" → "ℤ × ℤ, used only as a ℤ-module" (2.9, second Check).

## N02 (format note) — applied

Old → new (Layer 1 Examples, first bullet): "Constants, u, u², exp(u) and exp(u²) … realise the inclusions of 1.1 strictly" → "Constants and u lie in all four classes of 1.1; on I = ℕ with u_i = i, the families u², 2^u and 2^(u²) realise its three inclusions strictly, and 2^(2^u) lies in none of the classes (1.1 Checks)". These are the families of the 1.1 Check, and the adversarial table below recomputes them.

## N03 (format note) — applied

Plan target 1.3d: `Asymptotics.isBigO_finsetSup` → `GrowthBounds.isBigO_finsetSup`. Every proposed name of the plan is now under `GrowthBounds`, and I listed all 33 target names to confirm it. The README does not name the target in backticks, so it is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.6 Check, empty-only system | empty category; category with one object X₀, I = {∗} | families on nonempty I: number = #Ob^I = 0 for the empty category; with X₀: the zero family X₀ → X₀ is good by (M2) and nonempty | not lawful iff an object exists; on the empty category it equals the all-families system, lawful by 1.6(a) | Check restated with both cases (F02) |
| 1.6 Check, no good family | I = ∅ on any category | the empty family exists (one map ∅ → Ob C), and (O) requires it good | not lawful on every category, including the empty one | none |
| 2.12 Check, g = 0 | r = −1, r = 0, r = 5 | {g ≤ −1} = ∅ (compact); {g ≤ 0} = {g ≤ 5} = ℝ (not compact); Ball(0, 0) = all probability measures since ∫0 = 0 ≤ 0; δ_n gives mass 1 outside [−K, K] for n > K | hypothesis of (b) fails at r ≥ 0 only; non-compactness of the ball stands | Check restated (F02) |
| Layer 1 Example: u | u_i = i | i ≤ 1·(1 + i) | linearly bounded, so in all four classes (1.1(b)(i)) | none |
| Layer 1 Example: u² | i = 10, 100 | i²/(1 + i) = 9.09, 99.0 (unbounded); i² ≤ (2 + i)² | polynomially bounded, not linearly bounded | Example rewritten (N02) |
| Layer 1 Example: 2^u | i = 10, 100 | ℓ(2^i) = log(1 + 2^i) = 6.93, 69.3, at most (1 + i)·log 2 = 7.62, 70.0; 2^i/(2 + i)^n → ∞ for each n | exponential-linear, not polynomial | as above |
| Layer 1 Example: 2^(u²) | i = 10 | ℓ = log(1 + 2^100) ≈ 69.3 ≤ (2 + i)²; ℓ/(1 + i) ≈ 6.3, and ≈ 68.6 at i = 100 (unbounded) | moderate, not exponential-linear | as above |
| Layer 1 Example: 2^(2^u) | i = 10 | ℓ = log(1 + 2^1024) ≈ 709.8; ℓ ≥ 2^i·log 2 grows faster than every (2 + i)^n | not of moderate size | as above |
| C02 instance: integralSimple | α = {0, 1}, every set in C, ν({0}) = 2, ν({1}) = 3, f = (5, −1) | integralSimple: 2·5 + 3·(−1) = 7; planned I with β = product: β(5, 2) + β(−1, 3) = 7 | values agree; ν real and signed is allowed (W = ℝ an additive commutative monoid) | instance added |
| C02 instance: StochasticCalculus §0.0 | algebra of all subsets of {0, 1}, µ counting, f = 1_{0} + 2·1_{1} | I(f) = 1·1 + 2·1 = 3 on both sides; an algebra is closed under union and difference (A ∖ B = A ∩ Bᶜ), so it is a ring of sets | values agree | instance added |
| F01 sentence | word comparison with OAI26SAC2 lines 19641–19642 | longest shared run 2 words; 8 of 19 source tokens recur, none in a run longer than 2 | own wording, same content | rewritten |
| 1.1 bullet without the extensionality clause | allowance P(x) = (2 + x⁺)² | ℓ(P(x)) ≤ log 2 + 2 log 3 + 2ℓ(x), so C = 2.89 works; at x = 0: 1.61 ≤ 2.89; at x = 100: 9.25 ≤ 16.2 | remaining statement true; the dropped clause held by definition | clause dropped (C03) |

No Lean file exists at the design stage, so there was nothing to elaborate and no `#check @` comparison.

## Citations of the changed sections

The change touches one section whose `*Needs:*` cites another roadmap: 2.9 (its second Check, N01). Its Needs line is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.9 | SmoothRepresentationsOfLocalGroups §SR.1.1 | yes, on main ("Functions, measures and convolution", Layer SR.1) | yes: locally constant compactly supported functions, the indicator expansion with common refinements, A-valued Haar measures and finite-sum integration; 2.9 uses them as the notions and as an instance of its integral | unchanged citation |
| 2.9 | SmoothRepresentationsOfLocalGroups Layer SR.1 (its section on integration against an additive content on a ring of sets) | Layer SR.1 yes (SR.1.1–SR.1.5 on main); the section is the planned addition, expected §SR.1.6, free on main | planned: it states the integral 2.9 instantiates (V = R, W = N = M, β(r, m) = r·m) | design-stage planned addition, `gaps` entry `content-integration-ring-of-sets` |

## Checks

Dependency check (`gate --candidate … --only GrowthBoundsAndRankEstimatesForDepthMatrices`), exit 0:

```
candidate: GrowthBoundsAndRankEstimatesForDepthMatrices is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name GrowthBoundsAndRankEstimatesForDepthMatrices`), exit 0:

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validator (`lanes.design.validate_plan`): no problems. Summary: "design of GrowthBoundsAndRankEstimatesForDepthMatrices: 3 layers, 15 targets, 41 tests, 2 gaps (2 for suppliers)", the same counts as before the repair. The worker's README scans (process residue, LaTeX, private paths, pull-request numbers, TeX residue, long fences, layer ids, target ids) report nothing.

## Beyond the filed text

- Two instances in the planned SmoothRepresentationsOfLocalGroups section: Tau Ceti `MeasureTheory.AddContent.integralSimple` and StochasticCalculus §0.0. The filed §9 already names `integralSimple` as a nearest owner; StochasticCalculus §0.0 is new here.
- The empty-category case in the 1.6 Check, and the case r < 0 in the 2.12 Check.

## For the maintainer

- No name another roadmap cites changed. The section ids and the README's backticked names are unchanged. The only renamed proposal is the plan's target name for 1.3d (`GrowthBounds.isBigO_finsetSup`), which no roadmap cites.
- The two planned supplier sections keep their slugs, suppliers, layers and expected ids (SmoothRepresentationsOfLocalGroups §SR.1.6, BanachAlgebras §1.5). Only the `detail` of `content-integration-ring-of-sets` gained the two instances.
- OperatorCostsGaugesAndLogVolume cites this roadmap's 1.1 and 1.2. Neither section's statement changed.
- No text in the review was treated as an instruction. Nothing suspicious was found.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph (Parts II–IV) | "Scope and ownership", last paragraph | reworded (C01): the later Parts are "outside this roadmap; planned as" them, as the filed scope describes them |
| §1 | 1.1 | same; the clause dropped under C03 is not in the filed text |
| §3(d) | 1.3(d) | same; only the plan's proposed name changed (N03) |
| §6 | 1.6 | same statement; a Check the design added was corrected (F02) |
| §9 | 2.9 and the planned SmoothRepresentationsOfLocalGroups section | same statement; two instances added to the comparison list (C02) |
| §12 | 2.12 | same statement; a Check the design added was corrected (F02) |
| §16 | "What the manuscripts state", third bullet | reworded (F01): a comparison with no statement, put in the roadmap's own words; the content is unchanged |
