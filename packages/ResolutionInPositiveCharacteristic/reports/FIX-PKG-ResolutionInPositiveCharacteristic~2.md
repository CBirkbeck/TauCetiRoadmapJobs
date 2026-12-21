# FIX-PKG-ResolutionInPositiveCharacteristic~2

Repair of the review REV-PKG-ResolutionInPositiveCharacteristic (six findings, one small correction, no format notes). Files changed: `packages/ResolutionInPositiveCharacteristic/README.md` and `packages/ResolutionInPositiveCharacteristic/Suggested.lean`. `sources.toml`, `metadata.toml`, `additions.json`, `additions/` and `design/plan.json` are unchanged.

## F01 (P1) — applied

Filed §4(e) is restored as 9.2(c), *Models over a curve*, with its filed hypotheses: B smooth, H-projective, geometrically connected, dimension 1; η a flat monomorphism; X smooth, H-projective, geometrically connected over K. Conclusion: Y integral, smooth, geometrically connected over k, p H-projective, flat, surjective, dim Y = 1 + dim X, cartesian square. New Lean theorem `exists_curve_model`. The Scope sentence that excluded models over a curve is deleted.

The route is written in full (9.2, steps 5–10), so every input has a supplier:
- flatness: SchemeAndStackFoundations §0.8 (`flat_over_dedekind`; main, and kept in all five open SSF revisions);
- p_*O_Y = O_B: an elementary argument. Γ(X, O_X) = K comes from Tau Ceti `AlgebraicGeometry.Scheme.appTop_bijective_of_geometricallyReduced_of_geometricallyConnected`. The local rings at closed points are valuation rings (Mathlib `IsDiscreteValuationRing.TFAE`), and p is surjective, so a section is in every localisation of A, hence in A (Mathlib `MaximalSpectrum.iInf_localization_eq_bot`);
- geometric connectedness: Zariski's connectedness theorem, SchemeAndStackFoundations §4.9, then Mathlib `GeometricallyConnected.iff_geometricallyConnected_fiber`, `UniversallyOpen.of_flat` and `GeometricallyConnected.comp`;
- dimension: Tau Ceti `topologicalKrullDim_closure_singleton_eq_toNat_trdeg_residueField` and `trdeg_residueField_eq_add_of_over`.

All names were checked with `#check` at the pins. Three Checks were added (a positive witness and two negative controls); see the table below.

Source: OAI26lib FFR/Curve.lean `curve_model` (worker's extraction, lines 22–32), fetched with the existing key in add-only mode.

## F02 (P1) — applied

Filed §4(g) is restored as 9.4(c), given (R₀)_k: every integral X that is smooth and H-quasi-projective over k has a dense open immersion over k into an integral Y that is smooth and projective over k. It sits beside the SNC theorem 9.4(a), which needs (R)_k and stays. The route is route step 8: projective closure (step 1), then 9.1(b) for the open immersion; the lift is a base change of an open immersion, and it is dense.

- Lean: new theorem `exists_smooth_compactification`.
- Needs of 9.4 gain 9.1, and the Layer 9 opening sentence now says which statements are made given (R₀)_k.
- A Check was added (the line).
- The comparison bullet now reads "9.4(a) carries the boundary condition …; 9.4(c) is the source's form".

Source: OAI26lib FFR/Compactify.lean `smooth_compactify` (extraction lines 27–35).

## F03 (P2) — applied

Old → new: `IsBlowupPoint` had no nonzero clause. It now begins with `Submodule.span A M ≠ ⊥`, and its docstring says that the zero module has no blow-up points.

- README 3.3 now says the blow-up points of M exist only when A·M ≠ 0. This is the definition of LocalUniformization §2.6, which already requires a nonzero module.
- New 3.3 Check: for the zero subspace, R = A satisfies every other clause, but the blow-up of 0 is empty.
- Verified: `example … : ¬ IsBlowupPoint A (∅ : Set K) A` now elaborates (`rintro ⟨h, -⟩; simp at h`), so the reviewer's counterexample is excluded. The span condition also excludes `{0}`.
- The consumers `Resolves` and `GAR` are unaffected: GAR asks I ≠ ⊥.

## F04 (P2) — applied

Old → new: 5.4's definition said "for some n and every S, S·ε(I_i) = S·ε(D_i)ⁿ⁺¹·H". It now says "every S … has S·ε(I_i) = S·ε(D_i)ⁿ·H for some n ≥ 0, which may depend on S". This is the filed §7(c) wording and the source's `CoxCenter.extension_eq` (OAI26lib RES/Atlas/CoxSystem.lean, extraction lines 75–78, opened).

- 5.4 Prove keeps the construction's uniform exponent n + 1 ≥ 1 as an extra property of the centre it constructs. Route step 4 states that exponent explicitly.
- Same pattern: route step 4 of 5.5 used "ε(I_i) = ε(D_i)ⁿ⁺¹·H". It now uses the exponent of S. The support argument is unchanged, because ε(D_i) is a unit for the lift.
- New Check, the reviewer's separating example:
  - one chart, A = k[x], a = (x), H = x·B;
  - I′ = (x) is a centre with exponent 0;
  - in the lift at the origin, S·x ≠ S·x^(m+1) for m ≥ 1.

## F05 (P2) — applied

The filed addition to StableReduction §2.5 (twists L ⊗ g*M^m are ample for m ≫ 0) is already in Tau Ceti as `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow` (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`, theorem at line 293, namespace at line 101). It is carried as that citation.

- 8.1 gains a paragraph after its route. It states the filed theorem and cites the declaration, noting that relative ampleness and ampleness force g and X to be quasi-compact (`IsRelativelyAmple.quasiCompact`, `IsAmple.compactSpace`). It also says how the source uses it.
- The theorem is listed under From Tau Ceti and in Scope.
- The route of 8.1 is unchanged.

The module's `.olean` is not built at the pin, so the name was checked by reading the source, not elaborated. `Suggested.lean` does not import it.

## F06 (P2) — applied

Downstream consumers gains an entry for DivisorClassesOnSurfacesOverFiniteFields. Following filed §13, it compares that roadmap's (R) with 2.3 clause by clause:
- prescribed support V(I) = V(a);
- blow-up in Rees-chart form, 2.2;
- marked log resolution LR with SNC, J ↦ f⁻¹J, 2.3;
- integrally closed powers, 2.1/2.3;
- no dimension bound.

It also matches that roadmap's (R₀) and its implication with 8.1, and the consequences with Layer 9. That roadmap has no README yet: it exists on the board only as a target, whose triage holds (R) and (R) ⇒ (R₀) as records (item R). So the entry calls it a planned roadmap and cites none of its sections. It is a downstream entry, not a supplier edge; depcheck shows no new edge.

## Checks

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristic/Suggested.lean`, run from the pinned content checkout, exited 0 with 12 warnings, all `declaration uses sorry`: the 10 earlier theorems and the 2 new ones. No targeted build was needed. The new import is `Mathlib.AlgebraicGeometry.Geometrically.Connected`, for `GeometricallyConnected`.

**`#check @name` pass.** A scratch file put `#check @name` after the file body for all 35 declarations (12 theorems, 23 definitions). It elaborated with exit 0. I compared each type with its README statement:
- the two new theorems carry every binder in their own signatures;
- `IsBlowupPoint` keeps exactly `k K [Field k] [Field K] [Algebra k K]`;
- no section binder was lost, and nothing else changed.

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

**Section check** (`gate --sections`):

```text
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`): the same four leads as before. These are this package's own additions, SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. No Lean name was found missing. The new citations SchemeAndStackFoundations §§0.8 and 4.9 resolve on main (c1c913c), and both headings stand unchanged at the heads of #2450, #4629, #5447, #6898 and #7182.

No gate failures were listed for this round.

## Adversarial pass (changed and added statements)

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| `IsBlowupPoint` (3.3) | M = ∅ and M = {0} over local A, R = A; M = {x, y} ⊂ k(x, y), A = k[x, y], R = k[x, y/x]_(x, y/x) | span = 0, so the predicate is false (Lean example refutes it); span ≠ 0, R·M = R·x, minimal, so true | zero excluded, nonzero chart point kept | F03 |
| `Resolves` with I = 0 | A local, a = A | 0 has no blow-up points; support: a = A is a unit for A_𝔪, 0 is not, so `Resolves` is false | consistent; GAR asks I ≠ ⊥ anyway | none |
| 5.4 centre definition | one chart A = k[x], a = D = (x), H = x·B; I = x², I′ = x | I: S·x² = S·x¹·xB (n = 1). I′: S·x = S·x⁰·xB (n = 0). Old definition at I′: S·x vs S·x^(n+2), unequal at the lift where x ∉ S^× | filed definition admits I′, old one did not | F04 |
| 5.4 Prove (uniform n + 1) | H = B; H = x·B | I = D, exponent 1; I = x², exponent 1 | holds as an extra property | wording |
| 5.5(c) support, exponent of S | lift at the origin, n = 0 and n = 1 | D unit for S, so S·ε(D)ⁿ·H = S·H = S for every n | route valid for every n | F04 pattern |
| 8.1 twist citation | g = id_ℙ¹, L = M = O(1); L = O(−1), M = O(1) | O(1 + m) ample for m ≥ 0; O(m − 1) ample only for m ≥ 2 ("large m") | matches the Tau Ceti statement | F05 |
| 9.2(c) curve model | B = ℙ¹_k, K = k(t), X = ℙ¹_K | Y = ℙ¹×ℙ¹, p flat surjective, dim 2 = 1 + 1 | holds | F01 |
| 9.2(c) | X = Spec K; B = E elliptic, X = Spec k(E) | Y = B, dim 1 = 1 + 0 | holds | none |
| 9.2(c), dim B = 1 needed | B = Spec k | flat mono Spec K → Spec k is an iso, so Y ≅ X and dim Y = dim X ≠ 1 + dim X | hypothesis essential; Check added | Check |
| 9.2(c), X geometrically connected needed | k = 𝔽_p, B = ℙ¹, X = Spec 𝔽_(p²)(t) | 𝔽_(p²) ⊆ Γ(Y, O), so Γ(Y_(𝔽_(p²))) ⊇ 𝔽_(p²) × 𝔽_(p²) with a nontrivial idempotent; Y not geometrically connected | hypothesis essential; Check added | Check |
| 9.2(c), B geometrically connected needed | B = ℙ¹ over 𝔽_(p²), viewed over 𝔽_p | B_(k̄) has 2 components, and p is surjective, so Y_(k̄) is disconnected | hypothesis essential | none |
| 9.2(c) step 8, p_*O_Y = O_B | B = ℙ¹, V = 𝔸¹, A = k[t], h = 1/t on Y = ℙ¹×ℙ¹ | 1/t ∉ O_B,0, t ∈ m_0, so t ∈ m_y for y over 0, while h = 1/t ∉ O_Y,y; Γ(p⁻¹V) = k[t] | argument consistent | none |
| 9.2(c) step 10, dimension | Y = ℙ¹×ℙ¹ | trdeg_k k(s, t) = 2 = trdeg_k k(t) + trdeg_(k(t)) k(t)(s) = 1 + 1 | matches | none |
| 9.4(c) compactification under (R₀) | X = 𝔸¹, 𝔾_m, ℙ¹, Spec k | Y = ℙ¹, ℙ¹, ℙ¹, Spec k; open dense in each | holds; Check added (𝔸¹) | F02 |
| 9.4(c), integrality needed | X = Spec k ⊔ Spec k | a dense open of an integral Y is irreducible, X is not | hypothesis essential | none |
| DC comparison (Downstream) | clauses of filed §13 against 2.1–2.3, 8.1 | support ↔ V(I) = V(a); blow-up ↔ 2.2; LR/SNC ↔ 2.3; integrally closed Iⁿ ↔ 2.1, 2.3; (R₀) ↔ 8.1 | each clause has its section | F06 |

## Beyond the filed text

- The Check in 3.3 on the zero subspace, the Check in 5.4 on the exponent, three Checks in 9.2 (product over the line, base must be a curve, X must be geometrically connected) and the Check in 9.4 (the line).
- The written route of 9.2(c), through SchemeAndStackFoundations §§0.8 and 4.9 and the Tau Ceti and Mathlib declarations named above. The filed text gives only an outline.
- Supplier-contract bullets for those inputs and for the Tau Ceti twist theorem.
- 5.4 Prove keeps the uniform exponent n + 1 as an extra property of the constructed centre.

## Ownership

Models over a curve and the compactification under (R₀)_k are consequences of (R₀)_k, which this roadmap owns (filed §4). Their inputs are cited, not planned:
- flatness over Dedekind bases and Zariski's connectedness theorem are SchemeAndStackFoundations §§0.8 and 4.9 on main;
- the rest is in Mathlib and Tau Ceti at the pins.

I searched by object with `roadmaps grep -i --readme-only`, over main and the open heads:
- "smooth (projective) compactification", "model(s) over a curve", `curve_model` and `smooth_compactif`: 146 matching lines. The general hits belong to characteristic-zero roadmaps that take ResolutionOfSingularitiesCharacteristicZero §6.2 (AlgebraicModuliForArithmeticGeometry §9.5, InverseGaloisAndArithmeticFundamentalGroups, ColemanIntegrationPartII and others). DeligneWeightsAndPurity takes the compactification of a curve over a perfect field from AlgebraicCurves Layer 12, which is dimension one and unconditional. The rest use a compactification without stating one. None states a compactification or a model over a curve given a resolution hypothesis in positive characteristic.
- Section headings naming Stein factorisation, the connectedness theorem or flatness over Dedekind bases: only SchemeAndStackFoundations §§0.8 and 4.9 (on main and at the revision heads), and RealSurfacePeriodIndex §3.3, which is about its own incidence model.

No declaration of `Suggested.lean` takes another roadmap's qualified name. No notion moved down, and no citation depends on an open revision.

## Anything the maintainer should know

- **C01** (§0.32 also added by SchemeAndStackFoundations revision #4629) is correct and needs no edit here. The id follows main, and the second to merge renumbers its addition and its citations.
- **New supplier edges** inside SchemeAndStackFoundations, which is on main: §§0.8 and 4.9, from 9.2.
- **New Lean names other roadmaps may cite:** `exists_curve_model` (9.2(c)) and `exists_smooth_compactification` (9.4(c)). No existing name changed. `IsBlowupPoint` gained a conjunct at its front.
- **Source fetches.** Three OAI26lib modules (FFR/Curve.lean, FFR/Compactify.lean, RES/Atlas/CoxSystem.lean) were fetched through the sources service with the existing key in add-only mode. The manifest is unchanged.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3 (the addition to StableReduction §2.5 on ampleness of twists) | 8.1, paragraph after the route; From Tau Ceti; Scope | cited: Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow`. Its hypotheses (relatively ample class, ample class on the base) imply the filed quasi-compactness assumptions; the conclusion is the same eventual ampleness |
| §4(e) | 9.2(c), `exists_curve_model` | reworded (restored; "projective" read as H-projective, as filed §2(a) defines it; dimensions as Krull dimensions of the underlying spaces; like 9.1–9.4 it is stated given (R₀)_k over any perfect k, because, as filed §12(a) says and *Where the characteristic enters* records, the characteristic is assumed there and never used) |
| §4(g) | 9.4(c), `exists_smooth_compactification` | reworded (restored beside 9.4(a); "dominant" written as dense image; any perfect k, as for §4(e)) |
| §5(b) (the nonzero condition of blow-up points) | 3.3, `IsBlowupPoint`, LocalUniformization §2.6 | same |
| §7(c) (total-coordinate centre) | 5.4 | same (the filed quantifier order and exponent restored) |
| §13 | Downstream consumers | moved; the consumer has no README, and its triage places (R) and (R) ⇒ (R₀) among its records (item R), so its filed section numbers are not cited |
