# Repair of the design review, round 3

Review settled: REV-DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2 (one finding, two small corrections, three format notes). Files changed: `packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied

The planned SelmerIwasawaCohomology section on p^∞ now works with `D = A(K) ⊗ ℚ_p/ℤ_p`. Its r is the corank of D, and it states `T_p D` and `V_p D`. The citation of HeightsRationalPointsAndObstructions §1.7 is gone. The automorphism section's last clause now reads `V_p Sel ≅ V_p D`. The 3.2 route gains the Mordell–Weil step. Plan updated.

## Evidence for F01

- The review's summary and tables call this finding R01. I verified it on main. The merge order has SelmerIwasawaCohomology (line 101) before HeightsRationalPointsAndObstructions (line 167). Heights §1.0a needs "SelmerIwasawaCohomology §2.12a", and §1.7's needs reach §1.6. SelmerIwasawaCohomology §2.12a says "No Mordell–Weil theorem is needed for these adapters".
- The draft's (c)–(e) needed finite generation. For M = ℚ, `M ⊗ ℚ_p/ℤ_p = 0` while M has rank one.
- New route, from SelmerIwasawaCohomology §2.12a alone:
  - D is divisible.
  - Tensor `0 → ℤ/p → ℚ_p/ℤ_p → ℚ_p/ℤ_p → 0` with A(K). Then D[p] is a quotient of A(K)/p, which embeds in the finite Sel_p(A/K).
  - `finiteCotype_primaryDecomposition` then gives `D ≅ (ℚ_p/ℤ_p)^r`. The finite summand vanishes because D is divisible.
  - T_p is additive on the split sequence.
- In 3.2, HeightsRationalPointsAndObstructions §1.7 gives A(K) ≅ ℤ^ρ ⊕ T, where §1.7 states "ℤ^r⊕torsion". The system `(P ⊗ p^{−m})_m` then gives `(A(K)/A(K)_tors) ⊗ ℤ_p ≅ T_p D` and `A(K) ⊗ ℚ_p ≅ V_p D`. These maps are natural in the group A(K), so they are equivariant. The statements of 3.2(a)–(d) are unchanged. 3.2 already needed §1.7.
- Other places checked for the pattern:
  - The change-of-level section cites no roadmap.
  - The A3 and Layer 8 sections cite only their own or downward sections.
  - Summary line 14, Conventions "Ranks" and Scope attribute Mordell–Weil to this roadmap's own use, so they are correct.
- plan.json changes:
  - the gap details `abelian-selmer-p-infinity` and `selmer-field-automorphisms`;
  - a new API entry on 3.2, "Mordell–Weil identification".

## C01 (small correction) — applied

The planned SatoTateGroups section loses its closing source line, "(OAI26TSF, Lemma 1.3 and its proof, p. 3, with the correction of 2.2.)". It derives (a)–(d) from the sections its route cites. The remark on the correction stays in 2.2. In `sources.toml`, "addition to SatoTateGroups Layer 8" left OAI26TSF's `cited_for`.

## C02 (small correction) — applied

Section 2.1 now proves "(i) ⇔ (ii) by 1.4, since every Ш(A/k)[n] is finite". With the three arrows of the 2.2 route, all five propositions are now connected. plan.json changed to match: the 2.1 statement now says "(i) ⇔ (ii) by 1.4", and so does its API entry.

## N01 (format note) — applied

The 1.1 route now cites `TauCeti.isOpen_range_absoluteGaloisGroupExtend` and `TauCeti.index_range_absoluteGaloisGroupExtend`. Both were verified at the pin, in `TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/FiniteExtension.lean` at lines 329 and 338, with `[FiniteDimensional K L]` and an embedding into the separable closure. The 1.1 Needs line, the Tau Ceti contracts and the plan 1.1 prerequisites changed to match.

## N02 (format note) — applied

Conventions, "Tate–Shafarevich groups": added "SelmerIwasawaCohomology §2.12a writes A(Kˢ), the points over a separable closure; K has characteristic zero, so Kˢ = K̄ and the two notations name one Galois module."

## N03 (format note) — applied

- References: "Corollary 1.8 (p. 14)" became "Corollaries 1.8 and 1.10 (p. 14)". The source has Corollary 1.10 at OAI26TSF line 689, under the running head "14".
- Manifest: "Theorem 7.2 (p. 128)" is dropped, and both "(record D2)" labels are removed.
- I applied the same pattern to OAI26lib. Its locator is pruned to the three files whose declarations the README cites.

## Checks run

- Dependency check (`gate --candidate … --only TorsorPointsAndPairingIncrementsForTateShafarevichClasses`). It shows no UPWARD and no CYCLE line:

```
candidate: TorsorPointsAndPairingIncrementsForTateShafarevichClasses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
```

- Section check (`gate --sections`):

```
sections: 0 finding(s) against 02b0655ecc92 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` found no unresolved cross-roadmap citation and no unresolved Lean name. I checked the new Tau Ceti names at the pin by hand (N01). `finiteCotype_primaryDecomposition` is in `TauCetiRoadmap/SelmerIwasawaCohomology/Suggested.lean` at line 122.
- `design.validate_plan` printed `[]`. The summary is "3 layers, 8 targets, 25 tests, 5 gaps (5 for suppliers)". plan.json still round-trips as `indent=1`.
- There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check` pass.
- The planned ids are still free on main:
  - SelmerIwasawaCohomology Layer 2 ends at §2.28 (Layer 2A is separate);
  - AbelianSchemesAndArithmeticModuli Layer A3 ends at §A3.13;
  - SatoTateGroups Layer 8 ends at §8.8.

  `roadmaps grep` found no open head that adds §§2.29–2.31, §A3.14 or §8.9 to these three roadmaps.

## Adversarial pass on changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| p^∞ section (c): `D ≅ (ℚ_p/ℤ_p)^r`, r = corank D | A(K) = ℤ; A(K) = (ℤ/2)², p = 2; A = 0; abstract M = ℚ | ℤ: D = ℚ_p/ℤ_p, D[p] = ℤ/p = image of ℤ/p, r = 1; (ℤ/2)²: A(K)/2 = (ℤ/2)², D = 0, r = 0; zero: r = 0; ℚ: D = 0 although its rank is 1 | holds; r is the rank only under finite generation | F01 |
| (c) splitting and structure | r = 1, Ш[p^∞] = ℤ/p (s = 0) | Sel ≅ ℚ_p/ℤ_p ⊕ ℤ/p, corank 1 = r + s | holds | none |
| (d) Tate modules | r = 1, s = 1 | `0 → ℤ_p → ℤ_p² → ℤ_p → 0`; T_p of a finite F is 0 | holds | F01 |
| (e) the three equivalent conditions | s = 0; s = 1 | the maximal divisible subgroup is `D ⊕ (ℚ_p/ℤ_p)^s`: equal to D iff s = 0 iff corank r + s = r iff Ш[p^∞] is finite | holds | none |
| 3.2 route, the Mordell–Weil step | A(K) = ℤ ⊕ ℤ/2, p = 2 | D = ℚ₂/ℤ₂ (as ℤ/2 ⊗ ℚ₂/ℤ₂ = 0); T₂D = ℤ₂ = (A/tors) ⊗ ℤ₂, whereas A ⊗ ℤ₂ = ℤ₂ ⊕ ℤ/2; the generator maps to (2^{−m})_m, a generator; t ↦ t ⊗ 2^{−m} = 2t ⊗ 2^{−m−1} = 0 | holds | F01 |
| compatible system `(P ⊗ p^{−m})_m` | general P | `p^m(P ⊗ p^{−m}) = P ⊗ 1 = 0`; `p(P ⊗ p^{−m−1}) = P ⊗ p^{−m}` | lies in T_p D | F01 |
| automorphism section, last clause | K = k; K/k quadratic | trivial action; the Kummer map D → Sel is equivariant (equivariant descent sequences), so V_p of it is too; eigenspaces A(k) ⊗ ℚ_p and A^χ(k) ⊗ ℚ_p via 3.2's natural iso | holds | F01 |
| 2.1 together with the 2.2 route | the arrow sets | (i)⇔(ii), (ii)⇒(iii)⇒(iv), (i)⇒(v), (iii)⇒(ii), (iv)⇒(iii), (v)⇒(i): one class {(i)–(v)} | closed | C02 |
| (ii) ⇒ (i) | ⊕_ℕ ℤ/2 (not a Ш); Ш with exponent N | finite exponent but infinite, because G[2] is infinite, so the hypothesis of 1.4 fails; Ш = Ш[N], which is finite by §2.12a | holds | C02 |
| N01 index | K = k; ℚ(√2)/ℚ | index 1 = finrank; index 2 | holds | N01 |
| N02 Kˢ = K̄ | K = ℚ | perfect field, so ℚˢ = ℚ̄ | holds | N02 |
| SatoTateGroups section with no source line | its route citations | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5, A6.31; own §§8.2, 8.3; no consumer cited | holds | C01 |

## Supplier citations touched

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | restriction; finite Ш[n] |
| 1.1 | ProfiniteCohomology §10.7 | yes, main | yes | annihilation by the index |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | finite Ш[n], used for (ii) ⇒ (i) |
| 2.1 | HeightsRationalPointsAndObstructions §6.5; SatoTateGroups §8.3; AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A6.4 | yes, main | yes | unchanged |
| 3.2 | SelmerIwasawaCohomology §§2.11, 2.12a | yes, main | yes | coranks; structure of Ш[p^∞] |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes, main | yes | A(K) is finitely generated, ℤ^r ⊕ torsion |
| Conventions | SelmerIwasawaCohomology §2.12a | yes, main | yes | writes A(Kˢ) |
| planned SelmerIwasawaCohomology section (p^∞) | SelmerIwasawaCohomology §§2.11, 2.12a | yes, main | yes | finite Sel_φ and `finiteCotype_primaryDecomposition`; it no longer cites HeightsRationalPointsAndObstructions |
| planned SelmerIwasawaCohomology section (automorphisms) | ProfiniteCohomology §2.4; SelmerIwasawaCohomology §2.28(iii) | yes, main | yes | ProfiniteCohomology never names SelmerIwasawaCohomology |
| planned SatoTateGroups section | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5, A6.31 | yes, main | yes | cites downward |

## For the maintainers

- No Lean name or section id that another roadmap cites changed. No roadmap cites this one.
- The planned additions keep their ids: SelmerIwasawaCohomology §§2.29–2.31, AbelianSchemesAndArithmeticModuli §A3.14 and SatoTateGroups §8.9.
  - The p^∞ section (§2.30) now needs only SelmerIwasawaCohomology's own §§2.11 and 2.12a and Tau Ceti.
  - When writing the units at the package stage, use the wording now in the supplier contracts.
- Ownership against open pull requests was checked with `roadmaps grep` over the open heads and the board packages, not by reading each one.
- On the review's question for the author: the open revision of SelmerIwasawaCohomology that adds RationalTwoTorsionTwoConverse uses `Sel_{p^∞}(A/K)` in its §2.12b without defining it. Its uses (Shapiro's lemma, finite 2-torsion kernels, coranks) hold for the planned direct-limit definition. Part (b) of the planned section identifies that definition with the Galois-kernel one, so either reading fits.
