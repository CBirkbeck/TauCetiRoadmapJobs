# FIX-DESIGN-RestrictionSpacesOfStationsPartIV~2

Repair of the design after the review REV-DESIGN-RestrictionSpacesOfStationsPartIV (one finding F01, one small correction C01, three format notes N01–N03). Files changed: `packages/RestrictionSpacesOfStationsPartIV/design/README.md`, `packages/RestrictionSpacesOfStationsPartIV/design/plan.json`, `packages/RestrictionSpacesOfStationsPartIV/sources.toml`.

## F01 (P2) — applied

Verified. RestrictionSpacesOfStationsPartII is a board target with a triage only (`packages/RestrictionSpacesOfStationsPartII/target.md`): no README, not on main, no open roadmap pull request, not in `merge-order/ORDER.txt`, so it cannot be a supplier. On a scratch copy of the old README with the five citations signed, the section check gives `UNRESOLVED: … README.md:569: RestrictionSpacesOfStationsPartII §1.6: no roadmap has that name`, and the same at lines 727 and 759 (`§4.18`): 3 findings, as the review says.

Old → new: Needs and Dependencies of 4.16, 5.20, 5.21 cited "RestrictionSpacesOfStationsPartII 1.6 / 4.18" → they cite §0.23, a new section (Layer 0) stating lattice modes, tensor lifts and units, and universal orders, saying it belongs in RestrictionSpacesOfStationsPartII. Plan: `gaps` entry `lattice-modes-tensor-units-universal-orders` (supplier this roadmap), target 0.23, matching prerequisites; Part II supplier row removed.

The same pattern elsewhere in the roadmap, all repaired: the definition sentences of 4.16, 5.20(d), 5.20(e) and 5.21(c) now cite 0.23; the Summary's sentence "RestrictionSpacesOfStationsPartII supplies …" now says Layer 0 states these definitions; the Scope bullet "It cites and does not restate … RestrictionSpacesOfStationsPartII" became an owned bullet; the subsection `### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII` of the supplier contracts is removed (it named a supplier the roadmap no longer uses; its definitions are now 0.23), and the Mathlib contract lists the names 0.23 uses.

What 0.23 states (checked against the library, `OAI26lib` at commit 25d68c0): a lattice mode is a pair (shape, shift) ∈ {0, 1, 2} × ℤ (RR/Mode.lean, structure `Gauge`, fields `shape : Fin 3`, `shift : ℤ`); a tensor lift at p is a map Gal(K/ℚ) → K in every subring containing the constants a and σ ↦ σ^(−1)(a) for a integral at every ring map K → ℂ_p (RR/TensorLift.lean `TensorLift`, with `FinEmb K p = K →+* Cp p` in RankCircuits/Place.lean); a tensor unit is a tensor lift with all values of absolute value 1 at every embedding (RR/Gauges.lean `TensorUnit`); a universal order is `UniversalOrder` of RR/Gauges.lean (every commutative ring S, ideal I, units ξ ≡ 1 mod I; entries of A·diag(ξ^k)·B in I^h). Clauses: (a) tensor lifts = `Subring.closure` of the generators (`Subring.mem_closure` is the definition), with the library's `TensorLift.one/.mul/.prod`; (b) |w(τ(f(σ)))| = 1 for a tensor unit, used in the route of 5.21(b); (c) exponent 0 always and monotonicity, used by the existing Check of 5.21. Three Checks, computed below.

## Small corrections and format notes

All applied; none disputed.

- C01: Provenance item 9 no longer ends with the manuscript's clause; it now says that the components are named by branches depending on the shift and that passing to another shift composes the naming with a power of Frobenius (OAI26TSF line 21952–21955 read: the earlier wording shared the source's seven-word closing clause).
- N01: every "filed there as §6(a)/§18(a)" (old lines 549, 711, 715, 749, 800, 838, 839) is gone with the repair of F01.
- N02: "Words with other meanings" now says that a cabin (4.16) is not a cabin of ActivationOfProjectedProductsPartIV (its §4.16 "Cabins, shields and the radar statement", used in ActivationOfProjectedProductsPartV) or of PressureLawsAndTaggedPacketsPartV (its §3.7 "Barriers, cabins and consoles"); both headings read with `roadmaps grep`.
- N03: in 1.1 the submodules of the last clause of (a), of (b) and of (c) are V, V′ (A stays the ring); in 5.21 the spring is "of order n" (h stays the exponent of the universal order); in 5.19(c) "let k ∈ ℕ, and let X, Y be cabins …", matching the library's `common` (RR/Lens/Common.lean), where `{k : ℕ}` is an argument fixed before the disjunction `X.m = 0 ∧ Y.m = 0 ∨ X.j ≠ Y.j ∧ Y.j = X.j + k`. plan.json follows (5.19, 5.21 statements; `Prism.spring`).

## Adversarial pass (new and changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.23 lattice modes | a = (0, 0), (1, 1), (2, −1) in 4.16 | P_X(1, 1) = p·sep(j, m) ⊆ sep(j, m), a positive shift shrinking, as the library's field comment says; P_X(i, 0) = r_X(i) | consistent with 4.16(a) | none |
| 0.23(a) tensor lifts | K = ℚ; K = ℚ(i) at p = 5 and p = 2 | ℚ: T_p = ℤ_(p), already a ring; ℚ(i), p = 5: (i, i)·(i, −i) = (−1, 1), (1/2, 1/2)·((1, 1) − (−1, 1)) = (1, 0); p = 2: lifts are (g(i), g(−i)), g ∈ ℤ_(2)[i][x], since a = α + βi gives (a, c(a)) = (g(i), g(−i)) for g = α + βx; g(i) − g(−i) ∈ 2ℤ_(2)[i] as i^n − (−i)^n ∈ {0, 2i^n}; 1 − 0 = 1 ∉ 2ℤ_(2)[i] | (1, 0) a lift at 5, not at 2; Check added | Check "Generated, not merely integral" |
| 0.23 integral elements | ℚ(i) at 2 (one prime, ramified) and at 5 (two primes) | x/y with y prime to the primes above p equals x·ȳ/N(y) with N(y) prime to p, so the integral elements are ℤ_(p)[i] in both cases | the O of the Check is right | none |
| 0.23 tensor units | ℚ at 3 and 2; ℚ(i) at 5 | \|2\|_3 = 1, \|2\|_2 = 1/2, \|1/3\|_3 = 3; i a unit at both embeddings; 2 + i has absolute value 1/5 at the embedding through (2 + i) | 2 a unit at 3 only; 1/3 not a lift at 3 | Check "The rationals" |
| 0.23(b) | ℚ(i), f constant i, τ = c | w(c(i)) = w(−i), absolute value 1; w∘c is the other embedding | holds | none |
| 0.23 universal orders, (c) | row (1, −2, 1), k = (2, 1, 0); row (1, −1, 0), k = (1, 0, 0); h = 0 | entry 1·ξ² − 2·ξ + 1 = (ξ − 1)² ∈ I²; S = ℤ/27, I = 3S, ξ = 4 (a unit): 9 ≠ 0 = I³; entry ξ − 1, S = ℤ/9, ξ = 4: 3 ≠ 0 = I²; I^0 = S | exponents exactly 2 and 1; exponent 0 always | Check "First and second differences" |
| 5.21(c) first clause against 0.23 | S = F, I = ρF; h = 0 | I^h = ρ^h·F; ρ^0 = 1 divides every entry | follows from 0.23 | none |
| 5.21 spring renamed | n = 0, m_X = 0 | spring of order 0 = I(X_(j_X)^(min(m, 1))); m_X = 0 gives I(1) = F; route inequality at (m, h, n) = (2, 3, 0): 2 ≤ 3 | unchanged mathematics | letter only |
| 5.19(c) with k fixed | m_X = m_Y = 0, any k; j_Y = j_X + 1 | all options F at order 0, every map realises; j_X ≠ j_Y excludes k = 0 in the second case | as the library's `common` | quantifier moved |
| 1.1 renamed letters | X = 2ℤ ≤ V = ℤ, V′ = 2ℤ ≤ Y = ℤ | ind(2ℤ, ℤ) = 2 ≠ 0; ind(ℤ, 2ℤ) = 1 ≤ 2 | holds | letters only |

## Checks run

Dependency check:

```
candidate: RestrictionSpacesOfStationsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The pre-repair README gives the same counts against today's main (138, 678), so the change from the review's 137/668 comes from main, not from this repair.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also: `validate_plan` of the worker on the new plan.json returns `[]` (design summary: 6 layers, 22 targets, 42 tests, 1 gap, supplier this roadmap); `sources check` on sources.toml: 0 problems; `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Ownership by object (`roadmaps grep` for tensor lifts or units at p, universal orders, lattice modes, on main and at the open heads): only homonyms (DegreeTheory's universal order of a computability ordering; a monoidal tensor unit in EndoscopicTransferAndUnitaryTraceComparisonPartII), so no other owner. The RestrictionSpacesOfStations family's other designs are board packages, outside that index.

Sources: Rectangle/Mode.lean, Rectangle/TensorLift.lean, Rectangle/Gauges.lean and RankCircuits/Place.lean (and Rectangle/Lens/Common.lean for N03) were read at commit 25d68c0 through the sources service into a scratch manifest; the OAI26lib entry of sources.toml now names Mode, TensorLift and Gauges in its locator, counts 39 further files in its note, and has 0.23 in `cited_for`. No new key; nothing missing.

## For the maintainer

- The board's other designs of the family cite RestrictionSpacesOfStationsPartII in the same bare form: RestrictionSpacesOfStationsPartV cites "RestrictionSpacesOfStationsPartII 1.6" and "4.18" (the same lattice modes, tensor units and universal orders) and RestrictionSpacesOfStationsPartIII many Part II ids. Once this design is accepted, those could cite RestrictionSpacesOfStationsPartIV §0.23 for these three definitions. When RestrictionSpacesOfStationsPartII is designed, its sections on lattice modes and on tensor units and universal orders should cite §0.23 here or take it over, so that the definitions keep one owner.
- No name that other roadmaps cite changed: the ids 1.1–5.21 and their clause letters stand. The new id 0.23 takes the first number after the family's §22 (Provenance), as the Conventions now say.
- The review's question to the author on 1.3(g) is not a finding. 1.3(g) has a complete route (T1) through 1.2(b), the freeness of T and Mathlib `IsGalois.of_card_aut_eq_finrank`. It stays a headline: it is the one statement of the roadmap that removes the Galois hypothesis from 1.3(e), 3.13(e), 4.16(d) and 5.18(c). Nothing was changed for it or for the scope flag in "For the human reviewers".

## Beyond the filed text

- Section 0.23 (Layer 0): the filed citations of Part II §§6(a) and 18(a) are stated here as definitions. Beyond Part II's filed §18(a), it adds clause (a) in its subring form (the Part II triage's G1), clause (b) (values under the other embeddings), clause (c) (exponent 0 and monotonicity), and three Checks.
- The cabin homonym clause in Conventions.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, "Owned elsewhere and not restated": Part II §6(a) (lattice modes) and Part II §18(a) (tensor lifts, tensor units, universal orders) | 0.23 (Layer 0); Scope and ownership | recorded as the brief records a supplier gap: the section check refuses the citation (`RestrictionSpacesOfStationsPartII §1.6`, `§4.18`: no roadmap has that name), so the plan has the `gaps` entry `lattice-modes-tensor-units-universal-orders` with this roadmap as supplier, and 0.23 states the definitions as filed there and says they belong in RestrictionSpacesOfStationsPartII |
| §1 | 1.1 | reworded: the letters A, B of the filed "X ≤ A and B ≤ Y" and "X ≤ A ≤ Y, X ≤ B ≤ Y" are V, V′ |
| §16 (Needs: Part II §6(a)) | 4.16 | reworded: the lattice mode is that of 0.23, and the Needs line cites §0.23 (row above) |
| §19 | 5.19(c) | reworded: "(k ∈ ℕ)" moved before the alternative, as in the library's statement |
| §20 (Needs: Part II §18(a)) | 5.20(d), (e) | reworded: tensor lifts and units cite 0.23 (row above) |
| §21 (Needs: Part II §18(a)) | 5.21 | reworded: the universal order cites 0.23 (row above); the spring's own order is written n, as in the filed clause "spring of order n … n + h", h staying the exponent |
| §22 (the manuscripts) | Provenance, item 9 | reworded in the roadmap's own words (C01) |

## Doubts about the filed text

None.
