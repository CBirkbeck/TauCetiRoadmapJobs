# Repair of the design review, round 4

Review settled: REV-DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~3 (one finding, one small correction, one format note). Files changed: `packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Planned SelmerIwasawaCohomology section on p^∞, part (a): "natural in homomorphisms of abelian varieties over K" → "natural in isogenies of abelian varieties over K". Its route gains a clause: for an isogeny f, `[p^m]_B ∘ f = f ∘ [p^m]_A` is a composition of isogenies, so §2.12a gives the compatibility. The plan's gap detail matches.

## Evidence for F01

- The review's summary and its adversarial table call this finding R01.
- I verified it on main (`TauCetiRoadmap/SelmerIwasawaCohomology/README.md`, §2.12a, at 18206f1). There, the Kummer map is "natural in the field and in compositions of isogenies". The local H¹ comparison is "compatible with Kummer maps and isogenies". A map `Ш(A/K) → Ш(B/K)` occurs only in the descent sequence of an isogeny φ. For homomorphisms, §2.12a states only the compatibility of points and torsion kernels.
- A projection A × B → A with dim B > 0 would need a push-forward on Ш. This roadmap's §1.2 constructs that push-forward, so the supplier section would rest on its consumer. The review is right.
- The isogeny case is supported by §2.12a. A homomorphism f commutes with every [N]. For an isogeny f:
  - The square `[p^m]_B ∘ f = f ∘ [p^m]_A` is a composition of isogenies.
  - Applying §2.12a's naturality to both factorisations shows that `f_*(κ_A(P)) = κ_B(f(P))` in `H¹(K, B[p^m])`. The same holds locally, by the compatibility of the local comparison with isogenies. So f maps `Sel_{p^m}(A/K)` to `Sel_{p^m}(B/K)`.
  - The map on Ш is the one in §2.12a's descent sequence.
  - f carries `A[p^m]` into `B[p^m]` compatibly with the inclusions, so the maps pass to the direct limit.
- Pattern sweep for "natural" and "homomorphism" in the README and plan.json:
  - The route of 3.2 says "natural in the group A(K) and hence in A". That concerns only D, `T_p D` and `V_p D`, which are functors of the group A(K). HeightsRationalPointsAndObstructions §1.0a gives functoriality of A(K) under homomorphisms, so this is correct and stays.
  - The contract line for §2.12a already says "compatible with Kummer maps and isogenies".
  - The change-of-level section uses only [h] with h ≥ 1, which is an isogeny.
  - The automorphism section defines its own σ_*.
  - No other site was found.
- Nothing in this roadmap used naturality in non-isogenies: 3.2 uses the Mordell–Weil identification and the automorphism section.

## C01 (small correction) — applied

Conventions, "Points and the Galois module": "over K = ℚ(i), complex conjugation sends…" → "over K = ℚ, with ℚ̄ inside ℂ; complex conjugation is then an element of G_ℚ, and it sends the point `(i, 1 − i)`, which is not rational over ℚ, to…". The automorphism section's ℚ(i) Check is correct and stays.

## N01 (format note) — applied

The 1.1 route now cites `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv` for `A.baseChange K` and the test scheme Spec k̄. It adds `…_naturality_left`, which gives G_K-equivariance. Both were verified at the pin (`TauCeti/AlgebraicGeometry/AbelianVariety/Hom/BaseChange.lean`, lines 261 and 310). The Needs line, the Tau Ceti contract bullet and the plan's 1.1 prerequisites changed to match.

## Checks run

- Dependency check (`gate --candidate … --only TorsorPointsAndPairingIncrementsForTateShafarevichClasses`). There is no UPWARD and no CYCLE line, and the edge count is the same as before the edits:

```
candidate: TorsorPointsAndPairingIncrementsForTateShafarevichClasses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
```

- Section check (`gate --sections`):

```
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the README reported no cross-roadmap citation found nowhere and no Lean name found nowhere.
- `design.validate_plan` printed `[]`, and the design summary is "3 layers, 8 targets, 25 tests, 5 gaps (5 for suppliers)". plan.json still round-trips as `json.dumps(indent=1, ensure_ascii=False)` with no trailing newline.
- There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check` pass.
- The planned ids are still free:
  - On main, SelmerIwasawaCohomology Layer 2 ends at §2.28, AbelianSchemesAndArithmeticModuli Layer A3 at §A3.13, and SatoTateGroups Layer 8 at §8.8.
  - `roadmaps grep '^### (2\.29|2\.30|2\.31|A3\.14|8\.9) '` over the open heads finds none of these ids in the three suppliers.

## Adversarial pass on changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| p^∞ section (a), naturality in isogenies | f = [p] on an elliptic E; f an isomorphism; f a degree-d isogeny; A = B = 0 | [p]: D → D is multiplication by p, and so are the maps on Sel_{p^∞} and Ш[p^∞] (H¹ is additive in coefficients), so the square commutes; isomorphism: an isomorphism of sequences; degree d: f(A[p^m]) ⊂ B[p^m], `f ∘ [p^m] = [p^m] ∘ f`, and the upward inclusions commute; zero variety: every group is 0 | holds | F01 |
| (a) for a non-isogeny | projection A × B → A, dim B > 0 | not an isogeny (kernel B), so the section now claims nothing; the push-forward stays in §1.2 here | no claim | F01 |
| Conventions witness | `(i, 1 − i)` and `(−i, 1 + i)` on `y² = x³ − x` | `i³ − i = −2i = (1 − i)²`; `(−i)³ + i = 2i = (1 + i)²`; E(ℚ) = {O, (0,0), (±1,0)} does not contain `(i, 1 − i)`; conjugation restricted to ℚ̄ fixes ℚ, so it lies in G_ℚ and moves the point | holds over K = ℚ | C01 |
| left action with the witness | σ = τ = conjugation c | `(c·c)·P = P = c·(c·P)`; `P ∘ Spec(στ) = P ∘ Spec τ ∘ Spec σ = σ·(τ·P)` | holds | none |
| 1.1 identification, equivariance | σ ∈ G_K; K = k | Spec σ is a morphism of Spec k̄ over Spec K, so `…_naturality_left` with g = Spec σ gives `Φ(σ·P) = σ·Φ(P)`; for K = k the base change is along the identity, the index is 1 and the kernel is 0 (the Check is unchanged) | holds | N01 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| planned SelmerIwasawaCohomology section (p^∞), part (a) and route | SelmerIwasawaCohomology §2.12a | yes, main | yes | Kummer maps natural in compositions of isogenies; local comparison compatible with Kummer maps and isogenies; Ш maps of isogenies in the descent sequence; restriction under finite extension |
| 1.1 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §10.7 | yes, main | yes | unchanged; only the Tau Ceti point identification changed |
| Conventions (Points and the Galois module) | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | unchanged; only the witness changed |

## For the maintainers

- No Lean name or section id that another roadmap cites changed, and no roadmap cites this one.
- The planned additions keep their ids: SelmerIwasawaCohomology §§2.29–2.31, AbelianSchemesAndArithmeticModuli §A3.14 and SatoTateGroups §8.9. When the p^∞ unit (§2.30) is written at the package stage, part (a) must say "natural in isogenies", as the supplier contracts now do.
- Ownership against open pull requests was checked with `roadmaps grep` over the open heads, not by reading each one.
- The review's question for the human reviewers (the Apache-2.0 header of OAI26CC) needs no edit, and none was made.
