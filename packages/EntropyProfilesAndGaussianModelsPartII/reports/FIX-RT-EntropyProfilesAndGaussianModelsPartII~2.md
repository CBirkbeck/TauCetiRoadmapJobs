# FIX-RT-EntropyProfilesAndGaussianModelsPartII~2

This repairs red-team round 2 (passes a and b). Both passes accepted the roadmap with no finding. Their two small corrections, raised by both passes, and their four format notes were all applied; none is disputed. Overlapping items share one section.

Only `README.md` changed. `Suggested.lean`, `sources.toml`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-EntropyProfilesAndGaussianModelsPartII~2a/C01, RT-EntropyProfilesAndGaussianModelsPartII~2b/C01 (small correction) — applied

Conventions, Formal statements:
- `upperBlockMatrix` and `columnScaled` moved from the base list ("restated … with the same bodies") to the sentence on base notions stated in prose only.
- `constFiltration` and `filtrationDilation` moved from the ContinuousRankLatticesAndFiltrations list to a new sentence: "From the companion file of ContinuousRankLatticesAndFiltrationsPartII: … the notions of ContinuousRankLatticesAndFiltrations 3.2 and 3.3".

Evidence:
- The base's `Suggested.lean` at its head 578e744 declares neither `upperBlockMatrix` nor `columnScaled`.
- `constFiltration` and `filtrationDilation` are in the `Suggested.lean` of ContinuousRankLatticesAndFiltrationsPartII at 6d5d3bc, with bodies identical to ours. They are absent from the ContinuousRankLatticesAndFiltrations file.
- The Lean docstrings of these four declarations cite the sections that define the notions (base 8.1; ContinuousRankLatticesAndFiltrations 3.2, 3.3). Those citations are correct and stay.

## RT-EntropyProfilesAndGaussianModelsPartII~2a/C02, RT-EntropyProfilesAndGaussianModelsPartII~2b/C02 (small correction) — applied

Section 6.5:
- Needs line: "4.1–4.3" → "4.1–4.4".
- Route (a) now cites 4.4(a), (b) for scale_t commuting with the operations, and 4.4(c) for rel in the rank–nullity step.
- Route (b) cites 4.4(a), (b) for applying scale_t.

Elsewhere:
- Layer 6 Dependencies: "6.5 uses 6.4 and the scaling flow of LatticeSystemsWithRealScalingAndPlaces 4.4".
- New contract line: "4.4: the scaling flow …; used in 6.5 and 7.2".

The same omission occurs in 7.2. Step 3 (S_b(s) = Σ_i s.v_i·S_(b−s.β_i)(s.x_i)) moves scale past sums and integer images, so the step now cites 4.4(a), (b) there, and the 7.2 needs line gains 4.4. The Layer 7 Dependencies already name Layers 4, 5 and 9 of that roadmap.

The other uses of scale_t need no change:
- 6.3(3) and the 6.4 formula V((x, β)) = scale_(−β)(U(x)) rest on (C3) of 4.1.
- The second Check of 6.5 uses the monotonicity in 4.4(a), now covered by the needs line.

Evidence: at head 2a3a659, LatticeSystemsWithRealScalingAndPlaces 4.4 states:
- (a) scale_(s+t) = scale_s∘scale_t, with inverse scale_(−t), and monotone in t;
- (b) scale_t commutes with +, ∩, S ↦ gS, S ∩ g⁻¹B and ⊕;
- (c) scale_t preserves rel.

## RT-EntropyProfilesAndGaussianModelsPartII~2a/N01 (format note) — applied

5.4, independent case: "ι_c(I) disjoint from I (base 4.7(e))" → "disjoint from I: by the formula ι_c(a, b) = (a, ⟨c, b⟩) of base 4.7, any c larger than every second coordinate of a point of I will do, since ⟨c, b⟩ ≥ c (Mathlib `Nat.left_le_pair`)". The 5.4 needs line and the Mathlib contract line name `Nat.left_le_pair`.

Evidence:
- At the pin, `Nat.left_le_pair (a b : ℕ) : a ≤ pair a b` is in `Mathlib/Data/Nat/Pairing.lean`.
- If (a, ⟨c, b⟩) lay in I, then ⟨c, b⟩ would be a second coordinate of a point of I, hence < c. That contradicts ⟨c, b⟩ ≥ c.
- The other two citations of base 4.7(e), in the routes of 10.2 and 10.3, use the pairwise disjointness of copies, which (e) does state. They are unchanged.

## RT-EntropyProfilesAndGaussianModelsPartII~2a/N02, RT-EntropyProfilesAndGaussianModelsPartII~2b/N02 (format note) — applied

Six needs lines now mark the sections that only Checks cite, in the style of 6.3 ("and …, used by a Check only"):
- 3.1: base 9.3;
- 5.1: ContinuousRankLatticesAndFiltrations 13.3;
- 6.4: LatticeSystemsWithRealScalingAndPlaces 3.2;
- 8.3: base 9.3 and 9.4;
- 8.4: base 5.5, beside 9.4;
- 8.5: base 4.4.

The reviews named four of these. The cases of 5.1 and 8.3 were found by a script that compares each section's route and Checks with its needs line.

## RT-EntropyProfilesAndGaussianModelsPartII~2b/N01 (format note) — applied

10.2(a): "… for ℓ prime, exist." → "… exist; put Δ_ℓ = 0 for ℓ not prime.", as 9.2(c) already writes. 4.3(b) had the same gap: "to Δ∞_ℓ(s)." → "…; put Δ∞_ℓ = 0 for ℓ not prime."

PD and GF constrain Δ_ℓ at primes only (base 8.4), and `Alphabet.SatisfiesPrimeDefect` and `isPowerInvariant_defect` quantify over `ℓ.Prime`. So this choice changes no statement and no Lean declaration.

## Checks run

- **Elaboration.** `lake env lean` on `packages/EntropyProfilesAndGaussianModelsPartII/Suggested.lean`, run from the content checkout, exits 0. It prints nine warnings "declaration uses `sorry`", at lines 689, 764, 826, 844, 874, 893, 938, 980 and 998, and no error. The object file of `TauCeti.InformationTheory.LabelEntropy` was already built.
- **Signatures.** I put `#check @name` for all 85 declarations in one scratch file and elaborated it once. All 85 elaborated types are identical, whitespace-normalised, to the recorded signatures. `Suggested.lean` did not change, and no README statement of a declaration changed, so binders and hypotheses agree as before.
- **Dependency check.**

      depcheck: 39 roadmaps, 130 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line, and the counts are the same before and after the repair.
- **Scratch gate** (README, `Suggested.lean` and `metadata.toml` in a scratch repository). It reports OK with every counter 0, both for the README before the repair and for the final README.
- **Resolver.** On the final README, no cross-roadmap citation and no Lean name is found nowhere. I checked `Nat.left_le_pair` by hand at the pin.
- **Needs-line scan.** After the repair, every section of base, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, RealisationOfMatrixRankFunctionals or LatticeSystemsWithRealScalingAndPlaces that a route or Check of a `### k.n` section cites appears on that section's needs line.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 4.4 | yes (2a3a659) | yes | (a) group law, inverse, monotonicity; (b) commutation with +, ∩, gS, S ∩ g⁻¹B, ⊕; (c) rel preserved |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.4 | yes (2a3a659) | yes | (a), (b): scale past sums and integer images in step 3 |
| 5.4 | base 4.7 (the formula of ι_c) | yes (578e744) | yes | ι_c(a, b) = (a, ⟨c, b⟩) with Mathlib's pairing |
| 3.1 (Check) | base 9.3 | yes | yes | icr(1, y, β) = Σ_j (m(y_j) + β_j); marked "used by a Check only" |
| 5.1 (Check) | ContinuousRankLatticesAndFiltrations 13.3 | yes (6bd1b31) | yes | 13.3(a): two independent families force W = 0 or mass 1 |
| 6.4 (Check) | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | its Checks: ind(scale_t o) = −t |
| 8.3 (Checks) | base 9.3, 9.4 | yes | yes | one-row formula; Lipschitz bound |
| 8.4 (Check) | base 5.5 | yes | yes | ‖g·x‖ = ‖x‖ for g ∈ 𝒢 |
| 8.5 (Check) | base 4.4 | yes | yes | a renaming on I fixes every filtration on a set disjoint from I |
| Conventions | ContinuousRankLatticesAndFiltrationsPartII, companion file | yes (6d5d3bc) | yes | `constFiltration`, `filtrationDilation` with identical bodies |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.4: c above every second coordinate gives ι_c(I) ∩ I = ∅ | I = {(0, 0), (0, 1)}, c = 2; c = 0 | ⟨2, 0⟩ = 6, ⟨2, 1⟩ = 7, so ι_2(I) = {(0, 6), (0, 7)}, disjoint from I. At c = 0, ⟨0, 0⟩ = 0, so ι_0(0, 0) = (0, 0) ∈ I: the bound on c is needed | true | the citation now uses the formula |
| 6.5(a): rank–nullity step with 4.4(c) | S scaled, Y = S + scale_φ(o^ι), D = scale_φ(o^ι) | q·Y = scale_t(S) + scale_(φ+t)(o^ι) = scale_t(Y) by (C3); q·D = scale_t(D); rel(qY, qD) = rel(Y, D) by 4.4(c), so the kernel term is 0 for every φ | true | locators |
| 6.5(b): applying scale_t | q·scale_(−t)(U x) = U(x) | scale_t(q·scale_(−t) U x) = q·scale_t(scale_(−t) U x) = q·U(x) by 4.4(b), (a) | true | locators |
| 6.5, second Check | 0·o = scale_t(o) | scale_φ(o) ⊆ scale_t(o) for φ ≥ t (4.4(a)); ind(scale_φ o) = −φ are distinct, so scale_t(o) ≠ 0 = 0·o | true | 4.4 now in needs |
| 7.2 step 3 | x = zero, s = Id((zero), (β)) | S_b(s) = S_(b−β)(zero), which is o for b ≤ β and 0 for b > β; the sum formula with one column and v = (1) agrees | consistent | locator |
| 10.2(a): Δ_ℓ = 0 off primes | ℓ = 1, ℓ = 4 | GF and PD ask nothing at 1 or 4, so 0 is admissible; at ℓ = 2 the ultralimit exists by the bound of (a) (CA, Δ_2 ≤ J_P) | true | definition completed |
| 4.3(b): Δ∞_ℓ = 0 off primes | ℓ = 6 | the seed model (c) requires PD only at primes; Lean `isPowerInvariant_defect` and `SatisfiesPrimeDefect` read `ℓ.Prime` | true | definition completed |
| Conventions: the provenance of the four names | grep of the three companion files | base 578e744: 0 hits for `upperBlockMatrix`/`columnScaled`; CRLF II 6d5d3bc lines 340, 345 have the same bodies as ours | true | moved |

## Notes for the maintainer

- **Ownership.** No new construction was added. The ownership of everything cited was rechecked against the open roadmap pull requests that the brief lists: the base, the four sibling roadmaps of this family, and the three roadmaps on main. Nothing moved between roadmaps, and no direction of supply changed.
- **Names.** No declaration name changed, so nothing that other roadmaps cite is affected. The only new name in the README is the Mathlib lemma `Nat.left_le_pair`.
- **Planned supplier statement.** The record for `closed-system-realisation` in `additions.json` (this roadmap, 6.4) is unchanged.
- **Out of scope.** Both reviews' "possibly out of scope" warnings and their "For the human reviewers" sections are for the maintainers, and nothing was changed because of them.
