# FIX-DESIGN-RealisationOfMatrixRankFunctionalsPartII~2

Repair of the review REV-DESIGN-RealisationOfMatrixRankFunctionalsPartII (2 findings, 4 small corrections, 2 format
notes). Files changed: `packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md`, `design/plan.json`,
`sources.toml`. This is a design: there is no `Suggested.lean`, so nothing was elaborated and there was no `#check` step.

## F01 (P2) — applied

6.1 "The pair bound": "f(P) ≤ J(P) = β + E max(‖x‖Z, −φ − β)" → "f(P) = β + f(T(x, zero, −φ − β)) ≤ β + J(T(x, zero,
−φ − β)) = …", with raise applied to f. Same pattern: the 6.2 Check "tag datum of J" now assumes "CA(Q, J) and pair" (plan
test too).

## F02 (P2) — applied

Summary, third headline: "So are two closed realisations of a column functional f for a predicate Q." → "…for a predicate
Q, by a unique isomorphism matching the realising maps at the paths that satisfy Q." This now agrees with 6.3 and 7.2(c).
The plan's summary and its 7.2 statement claim nothing off Q and needed no change.

## C01 (small correction) — applied

Summary, comparison headline: "the index set is closed under the scaling flows" → "for every index a and real t one index
carries scale_t(V(a)) and scale′_t(V′(a))", and "every right-invertible matrix v" → "… and every labelling α". These are
(c3) and (c1) of 4.1. The source has one joint field (AAC26, SRI/DirectSumSubmodules3.lean, extraction line 74).

## C02 (small correction) — applied

4.2 converse → "there are an index set, a densely generating family and maps ψ_g satisfying (a1) and (c1)–(c3) whose
homomorphism is g ↦ Φ_g". New route bullet *Enlargement*: V⁺ on A⁺ = (A ⊔ {∗}) × ℝ. The converse uses A⁺ × Γ. Needs,
Dependencies and plan gain LatticeSystemsWithRealScalingAndPlaces 4.1 and 4.4.

## C03 (small correction) — applied

4.1 source line: "one complete system over ℤ" → "over a commutative ring …; SRI/DirectSumSubmodules3.lean, over ℤ". The
source has `[CommRing R]` (AAC26, TFR/Isomorphic.lean, extraction line 20). The same sentence was fixed in plan 4.1
`locator.where` and in the `sources.toml` version note (984 characters).

## C04 (small correction) — applied

First Check of 7.2: "With labels zero, zero and t = 1" → "With labels zero, zero, shifts 0, 0 and t = 1". Recomputed:
U[P] = o (log index 0), U[P′] = shift_1(o) (log index 1). The plan test `no_prime_law` was updated to match.

## N01 (format note) — applied

Layer 6 Dependencies: 6.2 now lists EntropyProfilesAndGaussianModels 8.1 and 8.3, and 6.4 lists
LatticeSystemsWithRealScalingAndPlaces 8.2. 5.2's Needs line, the Layer 5 Dependencies and the plan add
EntropyProfilesAndGaussianModelsPartII 6.3. A script scan found one more mismatch, the unused `target:1.1` among plan
1.2's prerequisites, which I removed.

## N02 (format note) — applied

3.1(a): "fixes 0 … and fixes every scale_t(o^ι)" → "maps 0 to 0 … and maps every scale_t(o^ι) to scale′_t(o′^ι)". The same
wording was fixed in the route of 3.2 (scale_u(o^ι) ↦ scale′_u(o′^ι)) and in the plan 3.1 statement. "Fixes" for self-maps
elsewhere was left as it is.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.1 pair bound (new chain) | Q = {zero}, x = zero, β = 1, φ = 0, J = f + 100 off test systems; general x | f(P) = 1 + f(T(zero, zero, −1)) = 1 + ind(o + shift_(−1) o) = 1 + 0 = 1; J(T) = −1 + G(0, −1) = −1 + 1 = 0 = E max(0, −1); bound 1 + G(0, 1) = 1 + 0 = 1; E max(dZ, −ϑ) = E[dZ] + E max(−dZ − ϑ, 0) = G(d, ϑ) | holds, with equality | F01 |
| 6.2 Check, tag datum of J | J with CA(Q, J) and pair; J with pair only (the F01 J) | raise: J(Id((zero),(β))^φ) = β + (−φ − β) + max(φ + β, 0) = max(β, −φ), + φ = max(β + φ, 0) = ∫ from −β to φ of 1 dt; pair only, β = 1: value + 100 | true only with CA(Q, J) | CA(Q, J) added |
| other uses of J (6.1 Check, 7.2(c)) | 6.1 Check with CA(Q, J); 7.2(c) through EntropyProfilesAndGaussianModelsPartII 6.4 | the 6.1 Check gives J(Id((zero),(β))^φ) = max(β, −φ) via raise for J; EntropyProfilesAndGaussianModelsPartII 6.4 (r8) applies raise to f and pair only at T(x, zero, ϑ) | already correct | none |
| Summary, uniqueness for column functionals | U(x) = 0, U′(x) = W off Q = {zero} | matching on Q asks only Φ(o) = o′; matching off Q would need Φ(0) = W | true as reworded | F02 |
| Summary, comparison | ℚ / 𝔽_2 systems, V(c) = shift_c o | joint index a′ = c − t carries scale_t on both sides; (1 2) with α = (0, 1): ind 1 vs 0 | matches 4.1 | C01 |
| 4.2 converse with enlargement | Γ = {1}; Γ = ℤ/2 acting by an automorphism h of E in a finite-length system; A with no index carrying o | V⁺(∗, 0) = scale_0 o = o; V′((∗, 0), g) = Φ_g(o) = o; V′(ψ_g(b, h)) = Φ_(gh) V⁺(b) = Φ_g V′(b, h); (c3): Φ_h scale_(s+t) V(a) = scale_t Φ_h scale_s V(a); V′(b, 1) = V⁺(b) since Φ_1 = id; without the enlargement (c2) fails when no V(a) equals o | holds; the old route needed a₀ | C02 |
| 3.1(a) wording | ℚ → ℚ identity; t ≠ 0 | Φ(scale_t o^ι) = scale′_t Φ(o^ι) = scale′_t o′^ι; Φ(0) = Φ(0·S) = 0·Φ(S) = 0 | holds | N02 |
| 3.2 route wording | λ = identity; λ commuting with shift and o ↦ o′ | λ(shift_(−u) o^ι) = shift′_(−u) λ(o^ι) = shift′_(−u) o′^ι = scale′_u o′^ι | holds | N02 |
| 7.2 Check | ℚ system, shifts (0, 0); shifts (β, β′) = (1, 0) | U[P] = o, ind 0; U[P′] = o + ℓ·shift_1 o = shift_1 o, ind 1; with (1, 0): U[P] = shift_1 o, ind 1, so the stated values need shifts 0, 0 | holds as reworded | C04 |
| 5.2 "in particular" clause | EntropyProfilesAndGaussianModelsPartII 6.3 existence, R = ℤ | its (1)–(5) are 5.1's (1)–(5) at R = ℤ, so 5.2 applies | holds; citation now in Needs | N01 |

## New or changed supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces 4.1 | yes (board package design README, accepted design) | yes | (C2): scale_t(A) = shift_(−t)(A) on lattices, scale_t(C(ι)) ⊆ C(ι) |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces 4.4 | yes | yes | (a): scale_(s+t) = scale_s∘scale_t, scale_0 = id on C(ι) |
| 5.2 | EntropyProfilesAndGaussianModelsPartII 6.3 | yes (board package design README and its open head) | yes | closed-system realisation over ℤ with (1)–(5) |
| 6.2 (Dependencies) | EntropyProfilesAndGaussianModels 8.1, 8.3 | yes (open head) | yes | column systems, Q-admissibility; CA with raise, mono, triangular |
| 6.4 (Dependencies) | LatticeSystemsWithRealScalingAndPlaces 8.2 | yes | yes | action on X by isometries fixing o (already in the 6.4 Needs line) |
| 6.1 (route) | EntropyProfilesAndGaussianModels 8.3 (raise), 8.4 (pair) | yes | yes | pair only on T(x, x′, ϑ); raise is used for f, which satisfies CA |

## Checks run

- Plan validator (`design.validate_plan`): `[]`; `design of RealisationOfMatrixRankFunctionalsPartII: 7 layers, 17 targets,
  48 tests, 0 gaps`. plan.json still round-trips as `indent=1` with a trailing newline.
- Citation resolver (`roadmaps resolve` on the design README): no citation and no Lean name found nowhere.
- Needs / Dependencies / plan-prerequisite scan: clean apart from the 2.1 parsing artefact and the 5.1 Check-only use
  explained under N01.
- Dependency check (the command of the brief), output:

  ```
  CYCLE: RealisationOfMatrixRankFunctionalsPartII consumes EntropyProfilesAndGaussianModelsPartII (#501) and is consumed by EntropyProfilesAndGaussianModelsPartII (#501), which comes first: a supplier after a consumer, a cycle through RealisationOfMatrixRankFunctionalsPartII
  depcheck: 40 roadmaps, 1 problem(s)
  ```

  **I believe this CYCLE line is a false positive, and nothing in this package caused it.**
  - The pre-round README (scratch copy) gives the same line. The review's run showed 39 roadmaps and 0 problems; the
    count is now 40, because EntropyProfilesAndGaussianModelsPartII has an open roadmap pull request and is at ORDER
    line 501.
  - The reverse edge has one source: a bullet in the Scope section of EntropyProfilesAndGaussianModelsPartII, line 1205
    of its README at the open head (line 1207 of its board package's design README). It reads: "*Layer 6* belongs with
    RealisationOfMatrixRankFunctionalsPartII, a planned second part of RealisationOfMatrixRankFunctionals: … They are
    stated here in a layer of their own, which uses only the base and the suppliers."
  - The gate's unit reader counts that line as a supplier statement because it contains the word "suppliers". I ran
    `depgraph.supplier_edges` on the two READMEs: the edge EntropyProfilesAndGaussianModelsPartII → this roadmap has
    exactly that line, [1205]. With "the suppliers" replaced by "the roadmaps it cites", the edge disappears.
  - Mathematically there is no cycle. EntropyProfilesAndGaussianModelsPartII uses nothing of this roadmap (its Layer 6
    says it uses nothing but the base). This roadmap cites only its 6.3–6.5, as an earlier supplier.
  - This roadmap's suppliers, as the gate reads them, are ContinuousRankLatticesAndFiltrations (ORDER 6),
    LatticeSystemsWithRealScalingAndPlaces (7), RealisationOfMatrixRankFunctionals (8), EntropyProfilesAndGaussianModels
    (500) and EntropyProfilesAndGaussianModelsPartII (501). They are all earlier, and the set is the same as before this
    round.
  - No edit of this package can remove the line: the only way would be to drop every citation of
    EntropyProfilesAndGaussianModelsPartII 6.3–6.5 and restate them here, which would duplicate an earlier owner.

## For the maintainer

- **To clear the CYCLE line**, change one of these in EntropyProfilesAndGaussianModelsPartII (not editable from this
  package):
  - reword "which uses only the base and the suppliers" in its Scope bullet on Layer 6;
  - or list RealisationOfMatrixRankFunctionalsPartII in its Downstream consumers. A declared consumer is not read as a
    supplier from a prose line, and the entry would be true: this roadmap consumes its 6.3–6.5.
- No name or section id that other roadmaps cite changed. Layers, section numbers and headings are unchanged.
- No addition to a supplier and no new source. Every locator checked is in the cached AAC26 files; `needs-references.toml`
  was not written.
- Ownership: the only new content is the enlargement step inside the route of 4.2, so no new construction needed an
  owner search.
- The review's "Possibly out of scope" note and its "For the human reviewers" section are for the maintainers; nothing was
  changed because of them.
