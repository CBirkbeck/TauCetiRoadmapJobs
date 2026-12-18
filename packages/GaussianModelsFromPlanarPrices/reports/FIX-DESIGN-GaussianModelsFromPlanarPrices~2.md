# FIX-DESIGN-GaussianModelsFromPlanarPrices~2

Repair of the design review REV-DESIGN-GaussianModelsFromPlanarPrices: one finding (F01), small corrections C01–C05 and format notes N01–N02. Files changed: `packages/GaussianModelsFromPlanarPrices/design/README.md` and `packages/GaussianModelsFromPlanarPrices/design/plan.json`. `sources.toml` is unchanged: the one newly named file, TV/DyadicCycleApproximation/DyadicCycleLowerBound.lean, comes from AAC26 at the same commit 91ea0fd and was already read through the service. Its manifest entry already lists the DyadicCycleApproximation folder and cites the source for 6.5. The design stage has no `Suggested.lean`, so there is no elaboration and no `#check` pass.

## F01 (P2) — applied

Changed: Conventions "Layers 6–9 are over ℚ …, and the consumers use ℚ" → "Layers 1–5 and 7–9 hold over every field. Layer 6 is over ℚ". In Layers 7–9 and the fourth headline: tensors, matrices and coefficients over ℚ / ℚ[X] → over K / K[X], and "flat" → "flat over K". The 2-adic Check of 7.1 and its Example are now marked over ℚ.

Verification. I followed every route of 7.1–9.5 and listed what it uses: (mono), (mul), (group), 2.3(b), (c), (d), (f), (g), 4.2, 4.3, 1.1 and 1.2, all stated over K, plus multinomial counting, LargeDeviations 6.1 and real analysis. Points that could depend on the field:

- 7.3 step 2: the incompatible type classes are annihilated because a product in K[X] vanishes only when a factor does, and K[X] is a domain for every K.
- 8.5(a): the expansion of (Σ_i T_i)^⊗m has words as separate summands. No multinomial coefficient multiplies a tensor in K, so characteristic p merges nothing.
- 9.4: the tensors are 0/1 indicators.

Over 𝔽₂ I computed: 7.1 for log rank at distance 1 gives val(I₂ + e₀ ⊗ e₀) = val(e₁ ⊗ e₁) = 0 ≤ 2·log 2, and val(I₂ ⊗ Δ_V(3)) = log 6 = log 2 + log 3. The 8.3 Check at s = 1, A = {0, 1} gives log 2 − log 2 = 0. The unit square in 9.4 gives c + c′ + log 2. All agree with the statements.

Places: Summary headline 4; Conventions "Fields" and "Sources" (the "over every field" claim now covers Layers 1–5 and 7–9); Layer 7 preamble; 7.1 (statement, first Check); 7.2 second Check; 7.3; 7.4; Layer 7 Examples; Layer 8 preamble; 8.1 (coefficients, degenerations, route); 8.2; 8.3 (the matrices k and m, which the review did not list, and the first Check); Layer 9 preamble; 9.4; 9.5. plan.json: the statements and hypotheses of 7.1, 7.3, 7.4, 8.1–8.6, 9.4 and 9.5, plus the 7.1 and 7.2 tests.

Kept: the convention of 3.1 that a flat with no field named is over ℚ. Layer 6, whose preamble says so anyway, and the third headline still use it. A few Checks in Layers 3–5 also read through it ("For a flat …"); they hold over every field, so they stay true. Layer 6 stays over ℚ.

## C01 (small correction) — applied differently

Changed: the 6.5 locator "states existence through another route" → "derives existence through another route …, from the dyadic-cycle lower bound, a hypothesis of the theorem there, which TV/DyadicCycleApproximation/DyadicCycleLowerBound.lean proves". The plan's 6.5 locator follows.

Evidence (this also answers the review's question for the author):

- `DyadicCycleLowerBound.nonempty_liouvilleFlatCertificate` takes `h : DyadicCycleLowerBound` (AAC26 line 17 of NonemptyLiouvilleFlatCertificate.lean).
- `ArithmeticProofFramework.DyadicCycleBound.dyadicCycleLowerBound : DyadicCycleLowerBound` proves that proposition (AAC26 line 14 of DyadicCycleLowerBound.lean). It is the proposition defined in namespace `ArithmeticProofFramework` (AAC26 line 32 of DyadicFourCycleTable.lean).

So the source's existence statement is unconditional. 6.5 does not rest on it.

## C02 (small correction) — applied

Changed: the first Check of 1.1 now opens "Over ℚ, or any field of characteristic 0, …" and adds "Over 𝔽₃, by contrast, (1) is an integer restriction of (2), by the matrix (2), since 2·2 = 1 there". The plan test follows.

Same pattern: I swept every Check and Example of the general-field Layers 1–5 and 7–9. The only other field-dependent one is the 2-adic Check of 7.1, now marked over ℚ under F01. The W₃ Check of 1.1 holds over every field: the slice pencil has A⁻¹B = [[0, 0], [1, 0]], nilpotent and nonzero, so the tensor rank is 3 in every characteristic.

## C03 (small correction) — applied

Changed: step 4 of the 5.1 route now says that the permutation matrices are trivial outside y(V). So the second statement of SpectralPointsOfPlacedTensors 1.5 bounds the C(n, k) words by S^⊗k ⊗ T^⊗(n−k) ⊗ Δ(C(n, k)), with the label on y(V). Since C(n, k) ≤ 2^n, the constant is G₀·log φ′(Δ(2) on y(V)) = G(Δ_V(2); y) (1.2(c)). V empty is (const).

Evidence: SpectralPointsOfPlacedTensors 1.5 (open head) states the second form for matrices that agree outside a nonempty S. Witness for the wrong reading: put the legs at (a, a) with d(a, b) = 1. The label on y(V) = {a} is ≈ ⟨1⟩, of constant 0, as (const) requires. A label on all of P ⊔ Z would have constant at least ln 2 = 0.693.

## C04 (small correction) — applied

Changed: Conventions "with one exception, named in 5.1" → "with two exceptions, both in Layer 5 and named there". The 5.1 exception is kept, and a sentence on 5.2 is added (it repeats steps 1–2 of the outlined route of ArithmeticTensorPricesPartII 6.2). The closing sentence now reads "rests on 5.1 or 5.2". 5.2's route gains "Route detail: the route is an outline, that of steps 1–2 of ArithmeticTensorPricesPartII 6.2".

Evidence: ArithmeticTensorPricesPartII 6.2 (open head) says "Route detail: the outline is written here; steps 1–3 are theorems of WireGeometry/Comparison.lean". Its statement has only (a) and (b), not the CN inequality.

## C05 (small correction) — applied

Changed: in Scope and ownership, "…: GaussianModelsFromPlanarPricesPartII" → "…: the planned GaussianModelsFromPlanarPricesPartII". The same pattern in Downstream consumers ("Through the binary Gaussian model of GaussianModelsFromPlanarPricesPartII") now says "of the planned …".

Evidence: the roadmap exists nowhere. It is not on main, not in the merge order and not a board package, and `roadmaps grep` finds it only as a planned name in EntropyProfilesAndGaussianModelsPartII.

## N01 (format note) — applied

Changed: the 4.1 *Needs:* line no longer has "; a section the package adds, see Exact supplier contracts". The contract entry now opens "§9.4 *Price systems as local prices*, at the end of Layer 9 (…)" in place of "§9.4, a section the package adds …". The plan supplier summary drops "the package adds".

## N02 (format note) — applied differently

Changed: the §9.4 contract entry now has the unit's title, "used in 4.1 and 4.2", and a *Needs:* line placed before its route, as in the units of ArithmeticTensorPrices Layer 9: "8.1–8.4, 9.3; SpectralPointsOfPlacedTensors Conventions (spectral points), 1.3, 4.1–4.4, 5.1". The plan gap record names the `### 9.4` unit with this *Needs:* line.

What differs from the note: I added SpectralPointsOfPlacedTensors Conventions, because additivity of spectral points under ⊕ is used in the route and is stated there. The note's second half is not actionable from this package: it asks for a line in ArithmeticTensorPrices' own list "From TauCetiRoadmap.SpectralPointsOfPlacedTensors" naming 4.3 and 4.4. A board package's addition carries the unit alone; `additions.json` has no field for list lines. That line is for the maintainer at the port (below).

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 step 4 | SpectralPointsOfPlacedTensors 1.5 | yes (open head) | yes | second statement: agreeing matrices outside a nonempty S give the label Δ_S(m) |
| 5.2 route detail, Conventions | ArithmeticTensorPricesPartII 6.2 | yes (open head) | yes | steps 1–2 of its route; "Route detail: the outline is written here" |
| §9.4 *Needs:* | ArithmeticTensorPrices 8.1, 8.2, 8.3, 8.4, 9.3 | yes (main) | yes | soft maxima, block families, flexible prices, width functions and local prices, the converse 9.3(b) |
| §9.4 *Needs:* | SpectralPointsOfPlacedTensors Conventions, 1.3, 4.1–4.4, 5.1 | yes (open head) | yes | spectral points additive under ⊕; placed tensors; prices, normalisation, laws, subsets; price systems |
| 6.5 locator | AAC26 DyadicCycleLowerBound.lean | yes (cache, commit 91ea0fd) | yes | proves the hypothesis of the existence theorem |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 7.1 over K | 𝔽₂, P = {a, b} at distance 1, val = log rank at (a, b) | (sum): I₂ + e₀⊗e₀ = e₁⊗e₁, 0 ≤ 2·0.693; (eq): log 6 = 1.792 = 0.693 + 1.099; (deg): leading coefficient rank ≤ rank | holds | F01 |
| 7.1 Check | ℚ: (1/2) from (1); 𝔽₃, ℂ | log 2 = 0.693 > 0; no 2-adic absolute value on 𝔽₃ | needs ℚ, now says so | F01 |
| 7.3 over K | 𝔽₂: T = (1, 1), wt = (0, 1), S = (1, 0), ws = 0, val = 0 | Ψ(S, 0) = 0 ≤ 1 = Ψ(T, wt); incompatible classes vanish since K[X] is a domain | holds | F01 |
| 8.1 over K | 𝔽₂: e₀⊗e₀ ≼₁ I₂ at distance 1 | 1 ≤ 2^(1/G) | holds | F01 |
| 8.3 Check over K | 𝔽₂, A = {0, 1}, s = 1 | identity of rank 2: 1·log 2 − 1·log 2 = 0 | holds | F01 |
| 8.5(a) over K | 𝔽₂: T₁ = T₂ = I₂ | sum 0, e_G = 0 ≤ 2·2^(1/G) | holds (cancellation allowed) | F01 |
| 9.4 over K | 𝔽₂ or ℂ, unit square, q = 1, n₁ = 2 | Φ_F = c + c′ + (2 − 1)·log 2 = c + c′ + 0.693 (0/1 tensors) | holds | F01 |
| 9.5 over K | q = 1, ξ − ζ = 1, n₀(j) = 2^(2^j) | e_1 = 1.6149, 1.6397, 1.6481, 1.6487 at j = 4, 6, 10, 14 → e^(1/2) = 1.6487; no field enters 9.4's formula | holds | F01 |
| 1.1 first Check | ℚ, 𝔽₃, 𝔽₂ | 2a = 1 has no a ∈ ℤ; 2·2 = 4 ≡ 1 (mod 3); (2) = 0 in 𝔽₂ | char 0 needed, now says so | C02 |
| 1.1 W₃ Check | every field | A⁻¹B = [[0, 1], [1, 0]]·[[1, 0], [0, 0]] = [[0, 0], [1, 0]], nilpotent ≠ 0 | rank 3 everywhere | none |
| 5.1 step 4 | V empty; legs at (a, a); legs at (a, b), d = 1; n = 4 | (const) gives 0 ≤ 0; label on {a} ≈ ⟨1⟩, constant 0; constant ln 2 = 0.693 = G(Δ_V(2); y); C(4, 2) = 6 ≤ 16 | holds with the label on y(V) | C03 |
| Conventions "Routes" | 5.1, 5.2, and users of Layer 5 | 5.3 uses 5.1, 5.2 inside Layer 5; no Needs line outside Layer 5 names 5.x; the Part II consumer uses no Layer 5 section | holds | C04 |
| §9.4 unit | two points at distance g; one point; zero members | g·log₂ 2 = g = soft_g(0, 0); 0 = max; −∞ contributes 2^(−∞) = 0 | holds | N02 |

## Checks run

Dependency check (`gate --candidate … --only GaussianModelsFromPlanarPrices`):

    candidate: GaussianModelsFromPlanarPrices is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
    depcheck: 41 roadmaps, 137 edges, 0 problem(s)

There is no UPWARD or CYCLE line, and the edge count is the review's.

Citation resolver: one lead, line 271, "ArithmeticTensorPrices §9.4". That is the planned addition: Layer 9 of ArithmeticTensorPrices ends at 9.3 on main and at both open heads (#5447, #7134), so 9.4 is free. No board package adds a unit to ArithmeticTensorPrices. No Lean name is unresolved.

Plan: `validate_plan` returns `[]`. `design_summary` gives "design of GaussianModelsFromPlanarPrices: 9 layers, 36 targets, 81 tests, 2 gaps (2 for suppliers)". plan.json keeps its format (`json.dumps(indent=1)`, no trailing newline).

Ownership: the repair adds no construction. I checked ownership against the open roadmap pull requests with `roadmaps show` for SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, and with `roadmaps grep`.

## For the maintainer

- At the port of the §9.4 addition, ArithmeticTensorPrices' list "From TauCetiRoadmap.SpectralPointsOfPlacedTensors" should gain 4.3 and 4.4, used in 9.4, and its Layer 9 Dependencies a sentence for 9.4. A board package cannot carry these lines (N02).
- No section id, heading or name that another roadmap cites changed. The fourth headline now holds over every field; the planned consumers use its ℚ case.
- Question for the author, answered under C01: the source proves the dyadic-cycle lower bound, so its certificate existence is unconditional.
