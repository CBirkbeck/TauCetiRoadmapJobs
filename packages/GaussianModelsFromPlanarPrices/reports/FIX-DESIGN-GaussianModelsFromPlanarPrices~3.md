# FIX-DESIGN-GaussianModelsFromPlanarPrices~3

This round repairs the design after review REV-DESIGN-GaussianModelsFromPlanarPrices~2: one finding (F01), small corrections C01–C02 and format note N01. Two files changed: `packages/GaussianModelsFromPlanarPrices/design/README.md` and `packages/GaussianModelsFromPlanarPrices/design/plan.json`. `sources.toml` is unchanged, because no locator or source changed. The design stage has no `Suggested.lean`, so there is no elaboration and no `#check` pass. The planned supplier unit ArithmeticTensorPrices §9.4, written in the README's supplier contracts, is untouched.

## F01 (P2) — applied

1.1, first API bullet: "matrices of a composite are the products …, degrees add" → restrictions compose by product matrices; a degeneration composed with a restriction on either side keeps its degree; two degenerations compose by A_v(X)·B_v(X^(e+1)) to degree (e + 1)·f + e; ⊗/⊠ add degrees. New negative Check, Examples clause, plan API and test.

## Evidence for F01

The finding is right. I recomputed the reviewer's example: B·U = X·e₀ + X²·e₁ (degree 1); A·T = X²·e₀ (degree 2); A·B·U = X³·e₀ + X²·e₁. The letter 0 forces degree 3, and the coefficient e₁ ≠ 0 at X² rules degree 3 out, so the product exhibits no degree.

A second failure, with B of degree 0: B = (1, X), T = e₀, A = diag(X², 1). Then A·B gives X²·e₀ + X·e₁, which fails at X¹. So "a degeneration composed with a restriction keeps its degree" holds only for constant matrices, and the bullet says "restriction by matrices B_v over K".

Proof of the substitution law. Write B·U = X^f·T + Σ_(g > f) X^g·R_g. Then B(X^(e+1))·U = X^((e+1)f)·T + X^((e+1)(f+1))·R′ for a polynomial tensor R′. Applying A gives X^((e+1)f)·(X^e·S + higher) + X^((e+1)f + e + 1)·A·R′, so the degree is (e + 1)·f + e with coefficient S. The substitution keeps entries in the image of ℤ[X].

Pattern sweep. "degrees add", "composite" and "transitive" occur nowhere else. Four sections use degenerations, and each is consistent with the new bullet:

- 7.3 step 1 composes a constant projection P_τ after A^⊗n of degree n·e, which is ⊗ plus a restriction on the left.
- 8.1 takes the transitive closure of local restrictions only, and local degenerations singly.
- 1.2(e) and 2.3(g) use single degenerations.

SpectralPointsOfPlacedTensors 3.4 (open head) states no composition law, so no supplier text carries the false form.

## C01 (small correction) — applied

Summary, fourth headline: "the exponential value of the pair contraction at height 1" → "the exponential value e_1, the exponential of the value itself, of the pair contraction at height 1". This matches 9.5 and the plan's 9.5 statement, which already say e_1. By 7.4(c), e_2 tends to exp(‖ξ − ζ‖²/4).

## C02 (small correction) — applied

Conventions, "Sources": leg valuation is removed from the list of terms that are the source's. A new sentence reads "Leg valuation is this roadmap's name for the structure that PV/GNonnegSSup.lean defines."

## Evidence for C02

I checked the claim: all 473 cached AAC26 files contain no "leg valuation" in any spelling (also checked `legVal`, `leg_val`). The structure is `GNonnegMonoGNonnegData` (AAC26 line 19 of PV/GNonnegSSup.lean). The other five terms do occur as names in the source: `TensorValuation`, `UniformDyadicSample`, `LiouvilleFlatCertificate` and the folder `PlanarTensorFamilies`.

## N01 (format note) — applied

- The set of flats of a certificate is now 𝒦 in 6.2 (i)–(v), 6.3 (statement, route, Check), 6.4 route step 2 and the plan's 6.2 and 6.3.
- The leg set in the route of 4.3 is now V′, with points p_v, p′_v (v ∈ V′) and label Δ_(V′)(2).
- K now means only the field.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpectralPointsOfPlacedTensors 1.4 | yes (open head, "The restriction calculus") | yes | restriction is a preorder compatible with ⊗; the new composition sentences are proved here |
| 1.1 | SpectralPointsOfPlacedTensors 3.4 | yes (open head, "Degenerations, border rank and W") | yes | the same coefficient condition for a degeneration of degree h; it states no composition law, so the substitution law is proved here |
| 4.3 route | SpectralPointsOfPlacedTensors 8.1, 8.3 | yes (open head) | yes | only the letter of the leg set changed |
| 6.4 | ArithmeticTensorPrices 8.5, 11.1 | yes (main, "Geometric prices", "The predicates") | yes | only the letter of the set of flats changed in the route |
| Summary (C01) | none | n/a | n/a | the headline cites 7.4 and 9.5 of this roadmap only |

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1: restrictions compose by product matrices | one leg, U = (1), B = (1, 2)ᵀ, A = (1 1) | A·(B·U) = 1 + 2 = 3 = (A·B)·U | holds | none |
| 1.1: degeneration then restriction on the left | B = (X, X²)ᵀ (degree 1, T = e₀); C = (0 1) and C = (1 1) | C·B·U = X²: coefficient 0 = C·e₀ at X¹; X + X²: coefficient 1 = C·e₀ | degree 1 kept | none |
| 1.1: restriction then degeneration on the right | B = (1, 0)ᵀ constant, A = diag(X², 1) | A·B·U = X²·e₀, degree 2 | degree kept | none |
| 1.1: product matrices of two degenerations | reviewer's leg; B = (1, X) of degree 0 | X³·e₀ + X²·e₁: no degree; X²·e₀ + X·e₁: fails at X¹ < 2 | false in general | new Check |
| 1.1: substitution law | reviewer's leg (e = 2, f = 1); e = 0 with A = (1 + X), B = (X); f = 0 with B = (1, X) | X⁵·e₀ + X⁶·e₁, degree 5 = 3·1 + 2; X + X², degree 1 = 1·1 + 0; (X², X³), degree 2 = 3·0 + 2 | holds | none |
| 1.1: ⊗ and ⊠ | (X·e₀ + X²·e₁) ⊗ (X²); juxtaposition of the same | lowest term X³·e₀ ⊗ 1; coefficients below X³ are products with one factor below its degree, so 0 | degrees add | none |
| New Check of 1.1 | as in the Check | A·B = (X³, X²); A·B(X³) = diag(X², 1)·(X³, X⁶) = (X⁵, X⁶) | true; separates product from substitution | added |
| Summary headline (C01) | e_1 against e_2; ξ = ζ; q = 1, ξ − ζ = 1 | e_2 = e_1^(1/2) → exp(‖ξ − ζ‖²/4); e_1 = 1; 1.6487 = exp(1/2) at j = 14 (9.5 Checks) | matches 9.5 | wording |
| Conventions, source terms (C02) | 473 cached AAC26 files | 0 hits for leg valuation; 98, 22 and 160 hits for `UniformDyadicSample`, `LiouvilleFlatCertificate` and `TensorValuation` | claim now true | wording |
| 6.2–6.4 with 𝒦 (N01) | 𝒦 = {F}; homogeneity at norm 2 | N(L, δ) = {F}; G(l) = 2·G(l/2) ≤ 2·F(l/2) = F(l) | unchanged mathematics | letter |
| 4.3 route with V′ (N01) | V′ of one leg; equilateral triangle | δ of a point is 0 on both sides; δ = 3/2 = W | unchanged mathematics | letter |

## Checks run

- Plan validator (`design.validate_plan` with the worker's interpreter): `[]`. Summary: `design of GaussianModelsFromPlanarPrices: 9 layers, 36 targets, 82 tests, 2 gaps (2 for suppliers)`. There is one test more than before, the new 1.1 non-example. plan.json round-trips as `indent=1` with no trailing newline.
- Dependency check, output:
  - `candidate: GaussianModelsFromPlanarPrices is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)`
  - `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`

  There is no UPWARD or CYCLE line, and the edge count is unchanged.
- Citation resolver: the only lead is the one the worker listed, `ArithmeticTensorPrices §9.4`. That is the planned supplier addition (gap `price-systems-are-local-prices`), which is not on main yet. It is expected and unchanged.
- No source was fetched, and `needs-references.toml` was not written.

## For the maintainer

- No name that another roadmap cites changed. The only roadmap-visible changes are the letters K → 𝒦 in 6.2–6.4 and the 1.1 composition law.
- The review's "For the human reviewers" section (licence: field order of AAC26 structures) lists no finding, and nothing was changed for it.
- A further notational overlap that the review did not raise: in 9.5, e_r (r < q) are the limit constants, while e_1 is the exponential value at G = 1. When q ≥ 2, "e_1" can be read either way. It is left as written, because no finding asked for it. A later round may rename the constants.
- Ownership against open pull requests: no new object was introduced, so nothing needed checking. The composition law of degenerations is this roadmap's own API, and SpectralPointsOfPlacedTensors 3.4 states none.
