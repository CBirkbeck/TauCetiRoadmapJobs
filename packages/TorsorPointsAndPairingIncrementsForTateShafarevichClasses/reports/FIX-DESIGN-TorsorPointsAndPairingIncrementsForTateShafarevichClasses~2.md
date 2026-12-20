# Repair of the design review, round 2

Review settled: REV-DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses (two findings, six small corrections, one format note). Files changed: `packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied differently

The predicate is now cited from SatoTateGroups §8.3, with the endomorphism field from §8.2. The planned AbelianSchemesAndArithmeticModuli Layer A6 unit, which defined the predicate and cited AbelianVarietiesOverFiniteFields, is withdrawn. It is replaced by a planned SatoTateGroups Layer 8 unit that covers invariance under extension and isogeny, dimension one, and the splitting over the endomorphism field. That unit defines no predicate.

## Evidence for F01

- The claim is verified on main. SatoTateGroups §8.3 defines `IsGeomSimple A := IsSimple (A.baseChange k̄)` and proves `IsGeomSimple → IsSimple` and the test over the endomorphism field. Layer 8's standing hypothesis is "k a field of characteristic zero". AbelianVarietiesOverFiniteFields §5.3 defines the same formula over finite fields and needs AbelianSchemesAndArithmeticModuli §§A6.4 and A6.7, so the old draft cited upward for its supplier.
- Why "differently": the review offered two repairs. One states the remaining facts here as "2.0". The other keeps a predicate-free section in AbelianSchemesAndArithmeticModuli. These facts are general theory of the predicate that SatoTateGroups owns, and SatoTateGroups is an active roadmap on main. The brief's rule for such statements is a supplier addition, and the predicate's owner is the natural home. AbelianSchemesAndArithmeticModuli cannot name the predicate.
- The new route is (d): Poincaré reducibility over the endomorphism field K (AbelianSchemesAndArithmeticModuli §A6.5). By SatoTateGroups §8.2, `End⁰(A_K) = End⁰(A_{k̄})`. So the corner idempotent identifies `End⁰(B_j)` with `End⁰((B_j)_{k̄})`, which is a division algebra (§A6.4), so `(B_j)_{k̄}` is simple. No descent of schemes is needed, so the SchemeAndStackFoundations §0.9 contract is removed.
- The finite-field Check `(T² − 2)²` over 𝔽₂ left with the withdrawn unit, because it is outside characteristic zero. The Weil-restriction Check stays in 2.2 and in the new unit.
- Places repaired: Summary, Conventions, the Layer 2 opening, the Needs lines of 2.1, 2.2 and 3.1, the 2.2 route (three bullets and the closing paragraph), the 3.1 route, the Dependencies of Layers 2 and 3, Scope, and the supplier contracts. In plan.json: gap `geometric-simplicity` (supplier, section, title, needs, detail, neededBy now 2.2 and 3.1), the supplier list, and the prerequisites of 2.1, 2.2 and 3.1.
- Next free id, from the worker's `next_ids`: SatoTateGroups §8.9. No open pull request or board package claims it (`roadmaps grep`).
- Supplier edges (depgraph `supplier_edges`): AbelianVarietiesOverFiniteFields and SchemeAndStackFoundations are gone and SatoTateGroups is new. The gate count went from 179 to 178.

## F02 (P2) — applied

Section 1.2 now constructs f_* for every homomorphism and proves that it maps Ш(A/k) into Ш(B/k). The route uses Galois-equivariance of composition, Mathlib `ContinuousCohomology.map`, and `ContinuousCohomology.map_comp` with the restrictions along `Field.absoluteGaloisGroup.map`. Section 1.3 says that projections and inclusions use it. The §2.12a contract is narrowed. Scope and plan 1.2/1.3 are updated.

## Evidence for F02

- The claim is verified. SelmerIwasawaCohomology §2.12a on main states homomorphism compatibility only for points and torsion kernels ("with inclusion for n | m, base-change and homomorphism compatibility"), and says the local comparison is "compatible with Kummer maps and isogenies". The map on Ш is not stated for non-isogenies.
- `ContinuousCohomology.map_comp` is at `Mathlib/RepresentationTheory/Homological/ContCohomology/Functoriality.lean`. It is functoriality in the pair (group homomorphism, coefficient map). `ContinuousCohomology.tateShafarevich` is the infimum of the kernels of `map (Field.absoluteGaloisGroup.map …) (𝟙 _)` (`Sha.lean`), so naturality preserves it.
- The contract line for §2.12a changed from "functoriality in isogenies and homomorphisms" to "the compatibility of the points and the torsion kernels with homomorphisms; the local H¹ comparison, compatible with Kummer maps and isogenies".

## C01 (small correction) — applied

`TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv` became `TauCeti.GroupScheme.baseChangePointMulEquiv` in the 1.1 route, the 1.1 Needs line, the Tau Ceti contracts (as a new "Group schemes" bullet saying that it applies to the underlying group object) and the plan 1.1 prerequisites. It was verified at `TauCeti/AlgebraicGeometry/GroupScheme/BaseChange.lean`, `namespace TauCeti.GroupScheme`.

## C02 (small correction) — applied

The whole-layer citations are gone. 2.1 needs SatoTateGroups §8.3 and AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A6.4. Sections 2.2, 3.1 and 3.2 cite the sections they use (for example SelmerIwasawaCohomology §§2.11 and 2.12a) and name each planned addition by its title. Planned ids cannot be cited yet: a probe with §2.29 or §8.9 gave the gate UNRESOLVED "not in the README".

## C03 (small correction) — applied

Downstream consumers and the last "Not planned here" bullet no longer give ownership to "later parts". They say that no roadmap carries the last step and name the unowned objects. The Summary's two "later parts" sentences now speak of the manuscript's argument. `roadmaps grep` found no "mean flag", "pairing of flags", "pairing increment", "Gaussian flag" or OAI26TSF anywhere.

## C04 (small correction) — applied

The first Check of 3.1 now reads "its theorem is the conclusion of (b) for K = ℚ, asserted outright rather than from the period bound". The plan test was changed to match. No other Check has the same shape: the third Check of 2.1 asserts (i) itself.

## C05 (small correction) — applied

The OAI26RHE citation is now "Theorem 3.5 (p. 114), proved in §§3.2–3.3", in References and in the manifest locator. The theorem is at OAI26RHE line 5738, under the running head "114". Line 5791 says that Sections 3.2 and 3.3 prove it. §3.3.8 (line 8847) is a later normalisation.

## C06 (small correction) — not actionable in this package: the title is the roadmap's name, fixed by its folder, the board's target and plan.json's `roadmap`; renaming it is a decision outside these three files

The review offered the change and did not require it. The Summary already explains that the family carries the argument's name.

## N01 (format note) — applied

Section 3.1 now has a sentence on the two models. `WeierstrassCurve.sha` lives on `TauCeti.AbsoluteGaloisGroup K` (the separable closure), Ш(E_W/K) lives on `Field.absoluteGaloisGroup K`, and SelmerIwasawaCohomology §2.12a's elliptic comparison passes between them along `TauCeti.absoluteGaloisGroupRestrictEquiv`. Both names were verified at the pin. The Tau Ceti contracts and the plan 3.1 statement were updated to match.

## Question for the author (characteristic 2)

The answer is yes. The planned AbelianSchemesAndArithmeticModuli Layer A3 unit is meant for every field. Its route now says that §A3.11 is applied over the base Spec K, whose function field is K, and gives the data over a finite extension, inseparable ones allowed. That is how §A3.11 is worded ("the extension may be inseparable"). [2] is finite and surjective, so it is surjective on K̄-points in every characteristic.

## Checks run

- Dependency check (`gate --candidate … --only TorsorPointsAndPairingIncrementsForTateShafarevichClasses`). It shows no UPWARD and no CYCLE line:

```
candidate: TorsorPointsAndPairingIncrementsForTateShafarevichClasses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
```

- Section check (`gate --sections`):

```
sections: 0 finding(s) against ccf55c134da8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the README found no unresolved cross-roadmap citation and no unresolved Lean name. It did not check names outside TauCetiRoadmap, so I checked them by hand at the pins:
  - Mathlib: `ContinuousCohomology.map_comp`, `ContinuousCohomology.tateShafarevich` and `Field.absoluteGaloisGroup.map` (`FieldTheory/AbsoluteGaloisGroup.lean:89`).
  - Tau Ceti: `TauCeti.GroupScheme.baseChangePointMulEquiv`, `TauCeti.AbsoluteGaloisGroup` (`FieldTheory/Galois/AbsoluteGaloisGroup/Basic.lean:383`) and `TauCeti.absoluteGaloisGroupRestrictEquiv` (same file, line 396).
- `design.validate_plan` printed `[]`. The summary line is "3 layers, 8 targets, 25 tests, 5 gaps (5 for suppliers)". plan.json still round-trips as `indent=1` with no trailing newline.
- A script compared the README Needs lines with the plan `roadmap:` and `target:` prerequisites, section by section. They match for all eight targets.
- There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check` pass.
- Ownership against open pull requests was checked for the new citations and ids with `roadmaps grep`. No open head adds `### 2.29`, `### A3.14` or a SatoTateGroups §8.9.

## Adversarial pass on changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 f_* carries Ш into Ш for every homomorphism | f = 0; f = id; projection A × B → A; f = [n] | 0_* = 0; id_* = id; pr₁ on `A(k̄) × B(k̄)` is equivariant, so pr₁_* is defined with no inverse isogeny; [n]_* = n·, kernel Ш[n] | holds; the zero-map Check of 1.2 now has a supplied map | F02 |
| Addition (a): L/k algebraic, geometric simplicity of A ⇔ of A_L | L = k; L = k̄; L = ℚ(i) with A = R (Weil restriction) | trivial; `AlgebraicClosure k̄ ≅ k̄`, so it reduces to simplicity of A_{k̄}; R and R_{ℚ(i)} ~ E × E^σ are both not geometrically simple | holds; transcendental L is excluded by hypothesis | new |
| Addition (b): isogeny invariance | E and E/C; E × E′ and its quotient by a finite subgroup | both simple; both have the abelian subvariety E × 0, and g carries it to a 1-dimensional subvariety | holds | new |
| Addition (c): dimension one | elliptic E; zero variety | the subvarieties of E_{k̄} are 0 and E, so it is simple; dimension 0 is not simple, so (c) says nothing there | holds | new |
| Addition (d): splitting over K = endomorphism field | A = 0; A = E; E × E with E CM by ℚ(√−3) over ℚ; R | r = 0, empty product; r = 1; K = ℚ(√−3), A_K ~ E_K × E_K; ℚ(i) ⊆ K since the projector onto E is moved by conjugation (End⁰(R) is a division algebra), factors E, E^σ | holds; R shows that K = k fails | new Check |
| 2.2 (iii) ⇒ (ii) with K the endomorphism field | A = E × E′ over ℚ (Check uses K = ℚ) | route needs only some finite K with a decomposition; with K = ℚ and n = 1 the bound is lcm(e, e′) | Check consistent | none |
| A3 addition over an inseparable K′ | K of characteristic 2, E supersingular | §A3.11 allows inseparable K′; [2] is surjective on K̄-points; x = P + T with T ∈ E[2](K̄) = 0, so x = P | holds | route clause |
| 3.1 two Galois models | K = ℚ | Kˢ = ℚ̄ (characteristic 0), and `absoluteGaloisGroupRestrictEquiv` is an isomorphism | holds | N01 |
| C05 locator | printed page | running head "114" on the page that holds Theorem 3.5 | holds | C05 |

## Supplier citations touched

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | Tau Ceti `TauCeti.GroupScheme.baseChangePointMulEquiv` | yes, pin | yes | applied to the group object of A |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | functoriality under homomorphisms and in L |
| 2.1 | SatoTateGroups §8.3 | yes, main | yes | predicate, characteristic zero |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes, main | yes | simplicity |
| 2.2 | SatoTateGroups §§8.2, 8.3 | yes, main | yes | endomorphism field finite Galois |
| 2.2, 3.1 | SatoTateGroups Layer 8 addition | planned (§8.9) | recomputed above | new unit |
| 3.2 | SelmerIwasawaCohomology §§2.11, 2.12a | yes, main | yes | coranks; Ш[p^∞] structure |

## For the maintainers

- The planned AbelianSchemesAndArithmeticModuli Layer A6 addition (id A6.44) is withdrawn. A new planned addition to SatoTateGroups Layer 8 (§8.9) replaces it. At the package stage the worker must write that unit, gap `geometric-simplicity`, into SatoTateGroups, in the generality of its Layer 8 (characteristic zero), with no predicate defined.
- SatoTateGroups is now a supplier, and SchemeAndStackFoundations is no longer one.
- No name that other roadmaps cite was changed. This roadmap is not yet cited by any other roadmap.
- The other planned ids are AbelianSchemesAndArithmeticModuli §A3.14 and SelmerIwasawaCohomology §§2.29–2.31. Until the units exist, the Needs lines name these additions by title, because the section gate refuses ids that are not yet on main.
