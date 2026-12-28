# PKG-NeronModelsAndHeights

The accepted design (`design/README.md`, `design/plan.json`, accepted by REV-DESIGN-NeronModelsAndHeights~2 with
0 findings) is written out as `packages/NeronModelsAndHeights/README.md`, `Suggested.lean`, `metadata.toml`,
three supplier additions to NeronModelsAndSemistableAbelianVarieties under `additions/`, and
`additions.json`. `design/plan.json` and `sources.toml` are unchanged (no `gaps` entry turned out to be stated
already; no new source was cited).

## Headline theorems

| Headline | README | Status at the pins |
| --- | --- | --- |
| Covers étale over the torus: every nonempty open `U` of a base contains the preimage of `𝔾_m ⊂ ℙ¹_(𝔽_p)` under a finite flat `X → ℙ¹_(𝔽_p)` étale over the torus | §1.1(d)(i) | stated: `exists_cover_etale_over_torus` |
| Places of large degree on a base | §1.1(d)(ii) | stated: `exists_place_card_residueField_gt` |
| Closed points of large degree on a scheme of finite type over a finite field (the general form) | §1.1(d)(ii′) | stated: `exists_closedPoint_card_residueField_gt` |
| Néron models over a base, clause (1): existence | §2.2(b)(1) | not restated: it is NeronModelsAndSemistableAbelianVarieties §1.9 over every connected Dedekind scheme, whose acceptance test states it (`DedekindExistence`); the module docstring says so |
| clause (2): quasi-projective given (R₀)_k | §2.2(b)(2) | stated: `neronModel_isHQuasiProjective` (hypothesis `ResolutionByProjectiveModifications k`) |
| clause (3): an H-projective abelian scheme over an open set containing the generic point | §2.2(b)(3) | stated: `neronModel_exists_open_abelian` |
| clause (4): points over discrete valuation rings of ramification index one | §2.2(b)(4) | stated: `neronModel_existsUnique_extend_dvr` |
| Identity models: every clause of §2.3(b), quasi-projectivity whenever `N` is quasi-projective | §2.3(c) | stated: `exists_identityModel` |

Layer 3 (invariant differentials, Lie bundle, `χ`, volumes) has definitions and computations but no headline
theorem; the theorem it rests on (rank and base change of the Lie bundle of a smooth group scheme) is the
supplier section NeronModelsAndSemistableAbelianVarieties §1.13. Nothing is "not statable".

Definitions in `Suggested.lean`, each needed to state a headline: `genericSpec` (the generic point with source
`Spec K(X)`; needed because with Mathlib's `fromSpecStalk` the source `Spec (stalk)` does not unify at
instance transparency with `Spec (.of K(X))`, over which Tau Ceti's abelian varieties live, and the group
structure of the Néron model is not found); `IsHProjective`, `IsHQuasiProjective` (Stacks 01W8 (2), 01VW (2))
and `ResolutionByProjectiveModifications` ((R₀)_k), restated with the bodies ResolutionInPositiveCharacteristic's
acceptance test gives them, since a roadmap file cannot import another.

## Supplier additions

The three `gaps` entries of the plan are written as new sections of NeronModelsAndSemistableAbelianVarieties
(on main), each a `###` heading like the last unit of its layer, in that roadmap's notation (`M` for the Néron
model, own ids without `§`, inline `*Needs:*`, `**Checks.**`):

| slug | id | title | layer |
| --- | --- | --- | --- |
| neron-regular-base-change | §1.12 | Base change along regular maps of discrete valuation rings | Layer 1 (after §1.11) |
| lie-bundle-smooth-group | §1.13 | The Lie bundle of a smooth group scheme | Layer 1 (after §1.12) |
| neron-identity-finite-index | §2.10 | Finite index of the sections of the identity component | Layer 2 (after §2.9) |

Ids: Layer 1 ends at `### 1.11` (no bold labels; `1.12` occurs only inside `(4.1.12)`), Layer 2 at `### 2.9`
(the `§2.10` tokens of the supplier follow SchemeAndStackFoundations, SerreWeightAndLevelOptimisation and
LogicAndDefinabilityInNumberTheory, so no skip). The board packages DivisorClassesOnSurfacesOverFiniteFieldsPartII
(§3.15) and DivisorClassesOnSurfacesOverFiniteFieldsPartIII (§6.16) add other ids to the same supplier; no open
pull request adds §1.12, §1.13 or §2.10. The design of CrystalsAndSyntomicWindowsPartVII (board, not yet
packaged) plans a section at the end of the supplier's Layer 2 after this roadmap's (A2), so it takes the id
after §2.10; whichever of the two merges second renumbers its addition and its citations if they meet. The worker's `additions.package_problems` gives `[]` and
`apply_package` places the units at the ends of their layers; the section check of the supplier with the
units applied gives 0 findings, and its dependency check 0 problems.

Changes against the design's unit texts: (A3)'s comparison with ShimuraCompactifications §6.1 is dropped from
the unit (that roadmap is at merge-order line 198, after the supplier at line 86, and a citation of it in the
supplier would read as an upward edge); (A3) now states the rank and base change for `ω_G` as well as `Lie`, and
the vanishing above `dim S` instead of "above the dimension"; the Checks are in the supplier's notation, and
(A1)'s non-example states the component group `ℤ/2n` of NeronModelsAndSemistableAbelianVarieties §3.4. No
`.lean` declarations are added: the supplier's `Suggested.lean` states only its headline theorems
(§§1.7, 1.9, 5.2, 6.5), and the three new sections are not among its headlines.

*Needs:* lines of this README cite them as "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on
base change of Néron models along regular maps of discrete valuation rings)", "… Layer 2 (its section on the
finite index of the sections of the identity component)" and "… Layer 1 (its section on the Lie bundle of a
smooth group scheme)"; the exact ids stand in the Conventions, the routes, the Dependencies paragraphs, the
Downstream consumers, the Scope and the contracts. Evidence: a scratch copy with the exact ids on the three
*Needs:* lines gives three blocking lines against main,
`UNRESOLVED: … NeronModelsAndSemistableAbelianVarieties §1.12: not in the README`,
`UNRESOLVED: … §2.10: mentioned in the README, never defined`,
`UNRESOLVED: … §1.13: mentioned in the README, never defined`, while the README as written gives 0.

## Review notes applied

- C01: the route of §1.1(d)(ii′) ends "…AlgebraicCurves §5.6 for function fields over finite fields, and
  FunctionFieldArithmetic §5.1 takes it from there" (FunctionFieldArithmetic §5.1 on main: "The zeta series, its
  Euler product and point counts").
- C02: after §2.2(b): "For a base of universe `0`, (R₀)_k holds under the statement (R₀) of
  DivisorClassesOnSurfacesOverFiniteFields §10.6, a named input there that quantifies over the fields of
  universe `0` …; so for such a base the four clauses hold together given (R₀) …".
- N01: the two broken paragraphs are rewrapped, and every line over 106 characters (but the title) is
  reflowed.

## Other changes against the design

- The labels (A1)–(A3) are replaced by NeronModelsAndSemistableAbelianVarieties §§1.12, 2.10, 1.13 throughout;
  one Conventions sentence keeps the label map for the family's roadmaps that cite the labels.
- Conventions: the Lean form of a base (`SmoothOfRelativeDimension 1`, Tau Ceti `IsProjective`,
  `GeometricallyConnected`, `genericSpec`); the Lean names of H-(quasi-)projectivity with the remark that Tau
  Ceti's `IsProjective` agrees with H-projectivity over an affine base; a bullet on (R₀)_k as a named
  hypothesis.
- Each headline names its Lean statement, with one sentence on how the Lean form reads the README's
  (§§1.1(d), 2.2(b), 2.3(c)). Summary: clause (3) says "H-projective"; the extension clause of the identity
  models says "smooth separated commutative group of finite type", as §2.3(b) does.
- §1.1(a): the automorphism `T ↦ T⁻¹` is Mathlib's `LaurentPolynomial.invert`; the coefficientwise maps are
  `AddMonoidAlgebra.mapRingHom` and `HahnSeries.map` (duplication sweep, below).
- Contracts: the NeronModelsAndSemistableAbelianVarieties subsection lists each section used, the three new
  ones with what is assumed; SchemeAndStackFoundations §0.15 (Néron–Popescu) left this README with (A1), and
  §0.21 is now listed for the regularity in §2.2(c); the Mathlib list names the carriers of `Suggested.lean`.

## What the README could not support

Nothing of the design was dropped. Quasi-projectivity of Néron models over a general Dedekind base stays
untreated (Scope), as in the design.

## Notions moved down from later roadmaps

Groups over a base, good groups, cartesian arrows of groups (the filed "ADL §1(a)") and the dual-number points
over local rings (the filed "ADL §1(g)") stay stated here as in the design: AbelianDualityAndLifting is a board
package with only its filed text and target (no design, not in the merge order). No new move.

## Duplication sweep

By object, against main, the open roadmap pull requests (`roadmaps grep` for "identity model", "Lie bundle",
"over-cover", "étale over the torus", "places of large degree"), the board packages and the pins:

- Removed from the README: nothing as a target. The design's full texts of (A1)–(A3) left the contracts: they
  are now the supplier's sections (units under `additions/`), cited by id.
- Cited instead of described: Mathlib `LaurentPolynomial.invert` (the automorphism `T ↦ T⁻¹` in the API of
  §1.1(a)), `AddMonoidAlgebra.mapRingHom` and `HahnSeries.map` (the coefficientwise maps). The end maps `ι_e`
  themselves have no Mathlib counterpart (no map from Laurent polynomials to Laurent series at the pin).
- Kept as this roadmap's own after the search: over-covers and the tools of §1.1(d) (no other roadmap; AdicSpacesPartII
  and PartIII use "étale over the torus" for rigid tori); Néron models over a base with `c_v` (DivisorClassesOnSurfacesOverFiniteFields
  §10.4 is compared, as in the design); identity models (NeronModelsAndSemistableAbelianVarieties §2.1 has the
  open identity model, cited; ArakelovGeometryAndAbelianHeights and ClassicalAdicEtaleCohomologyPartII use the
  words for other objects); the Lie bundle of a smooth group scheme (AbelianSchemesAndArithmeticModuli §A1.3
  has abelian schemes, cited in §1.13; HilbertModularVarietiesAndShimuraCurves and SpringerResolutionAndCharacteristicCycles
  use the words for their own bundles); volumes.
- Tau Ceti at the pin has no Lie bundle of a non-affine group scheme, no identity component of a non-affine
  group, and no class of quasi-projective morphisms (searched by object: `IsProjective` is projective
  bundles of modules only).

Ownership against open pull requests was checked with the tools above (the 181 open roadmap pull requests of
`open-pull-requests.md` at their heads): no second owner.

## Elaboration

`lake env lean packages/NeronModelsAndHeights/Suggested.lean` (run from the content checkout, after
`lake build TauCeti.AlgebraicGeometry.Neron.GroupLaw TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.Scaling`,
whose object files were missing): exit 0, exactly 7 warnings `declaration uses 'sorry'` (one per theorem), no
other message. The header was taken from `#min_imports` (it printed `Mathlib.Combinatorics.Quiver.ReflQuiver`
and the five Tau Ceti modules); `Mathlib.Combinatorics.Quiver.ReflQuiver` was replaced by
`Mathlib.AlgebraicGeometry.Geometrically.Connected` and `Mathlib.AlgebraicGeometry.Morphisms.Immersion`, which
the statements use, and the file elaborates with that header. No `set_option`; one
`attribute [local instance] MvPolynomial.gradedAlgebra` for `Proj ℤ[x₀, …, xₙ]`, as ResolutionInPositiveCharacteristic
does.

`#check @name` for all 11 declarations in one scratch file: every binder is in the declaration's own
signature (the base hypotheses `[SmoothOfRelativeDimension 1 π] [IsProjective π] [GeometricallyConnected π]
[IsIntegral X]`, `[Finite k]`, `[CharP k p]`, the DVR and fraction-field binders of clause (4), the group-object
binders of the identity-model clauses). Each elaborated type was compared with its README statement; no change
was needed.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `exists_cover_etale_over_torus` (§1.1(d)(i)) | `X = ℙ¹_(𝔽_p)`, `U` the torus; `X = ℙ¹_(𝔽_(p²))`, `U = X`; `X` over `𝔽_ℓ`, `ℓ ≠ p` | `f = id`: preimage = torus ⊆ `U`, generic point in it, second projection `id`, étale; `f` the projection `ℙ¹_(𝔽_(p²)) → ℙ¹_(𝔽_p)`: finite flat of degree 2, étale (`𝔽_(p²)/𝔽_p` separable); no morphism `X → ℙ¹_(𝔽_p)` exists | holds; `[CharP k p]` is needed | none |
| same, generic point | `f` constant | a constant map is not finite (fibre one-dimensional), so excluded; for finite `f` the image is closed of dimension one, all of `ℙ¹`, and the generic point maps to the generic point of the torus | the clause `genericPoint X ∈ range` holds for every finite `f` | none |
| `exists_place_card_residueField_gt` (§1.1(d)(ii)) | `ℙ¹_(𝔽_2)`, torus, `n = 1`; `k = 𝔽_4`, `n = 2` | `T² + T + 1` has `q_v = 4 > 2`; on `ℙ¹_(𝔽_4)` all `q_v` are powers of `4`, a place of degree 3 over `k` has `q_v = 64 > 4` | holds | none |
| `exists_closedPoint_card_residueField_gt` (§1.1(d)(ii′)) | `Y = Spec 𝔽_q`; `n = 0`; `Y = 𝔸¹_(𝔽_p)`, `V = Y` | one point, closed, hypothesis fails (no non-closed point), and the conclusion fails for `pⁿ ≥ q`; `n = 0`: any closed point has `#κ ≥ p > 1`; `𝔸¹`: points of degree `d` exist for every `d` | non-closed point needed; holds | none |
| `neronModel_isHQuasiProjective` (§2.2(b)(2)) | `A = Spec K`; `A = E₀ ×_(𝔽_q) K` over `ℙ¹_(𝔽_q)` | `N = X`, `ℙ⁰_X = X`, identity a quasi-compact immersion; `N = E₀ × X ⊂ ℙ²_X` closed | holds (T2 route; true by the classical theorem too) | none |
| `neronModel_exists_open_abelian` (§2.2(b)(3)) | `A = Spec K`; a curve with bad reduction at one place `v` | `U = X`; `U = X ∖ {v}`, `N_U` abelian, `N` itself not proper at `v` (a statement with `U = X` would be false) | holds; existential `U` is needed | none |
| `neronModel_existsUnique_extend_dvr` (§2.2(b)(4)) | `R = O_v`, `φ = id`; `R = Ô_v`; `R ⊂ K_v(√ϖ)` | `K`-points of `A` extend uniquely over `O_v`; `φ(m_v)Ô_v = m`; `φ(m_v)R = m_R²`, excluded by the hypothesis, and there the class of `√ϖ` in `F^×/q^ℤ` lies off the identity component (the design's Check) | index one needed; holds | none |
| `exists_identityModel` (§2.3(c)) | constant `A`; split `I_n` at one place; `A = Spec K`; `H = 𝔾_(m,X)`; `T = ∅` | `G = N`, `s = {0}`; `G = N⁰`, `#s ≤ n`; `G = N = X`; homomorphisms `𝔾_(m,K) → A` are `0`, so `h = 0`, unique; empty `H`, `e' = e` | all clauses hold; commutativity, separatedness and quasi-compactness of `H` carried as in §2.3(b) | none |
| identity model, quasi-projectivity clause | `N → ℙⁿ_X` a quasi-compact immersion | `G ⊂ N` open, `N` Noetherian, so `G → N` quasi-compact; composite a quasi-compact immersion | holds | none |
| `genericSpec` | `X = Spec ℤ`; `X = ℙ¹_k` | `Spec ℚ → Spec ℤ`; `Spec k(T) → ℙ¹_k`, image the generic point | correct object | none |
| `IsHProjective`, `IsHQuasiProjective` | `id_Y`; `𝔸¹ ⊂ ℙ¹` over `Spec k` | `n = 0`, `ℙ⁰_Y = Y`, both hold; the open immersion is H-quasi-projective, not H-projective (not proper) | distinguish the two | none |
| `ResolutionByProjectiveModifications` | `Y` already smooth; `U = ∅` | `Z = Y`, `f = id`: H-projective, dominant, iso over `U`; `U = ∅` excluded by nonemptiness | matches ResolutionInPositiveCharacteristic §8.1's body | none |
| Conventions: Tau Ceti `IsProjective` = H-projective over an affine base | `S = Spec A`, `E = M~`, `M` generated by `n + 1` elements | `A^(n+1) ↠ M` gives `P(M) ⊂ P(A^(n+1)) = ℙⁿ_A` closed; conversely H-projective is projective (Stacks 01W9) | holds, so clause (3) with H-projective equals the form with `IsProjective` after shrinking `U` | none |
| C02 sentence | base of universe `0`; of universe `1` | `k : Type`: (R₀) of §10.6 specialises; `k : Type 1`: §10.6 does not quantify over it | sentence now limited to universe `0` | C02 applied |
| §1.12 (A1) | `R = O_(S,s)`; ramification index 2; `S = Spec` of a field | localisation, regular; `R/m_R²` not reduced, component group `ℤ/2n` vs `ℤ/n`; no closed point, vacuous | holds; regularity needed | unit text |
| §1.13 (A3) | `𝔾_m`; finite étale; vector group of `O(1)` on `ℙ¹_k`; `μ_p` over `𝔽_p` | rank 1; `0`; `χ(O(1)) = 2` against `χ(O(−1)) = 0`; `e^*Ω¹` rank 1, relative dimension 0 | smoothness and the dual both needed | unit text; ShimuraCompactifications comparison dropped |
| §2.10 (A2) | good reduction everywhere; split Tate curve over a complete DVR `R`, `ord q = n`; `S` a field | `T = ∅`; `M⁰(R) = R^×`, `K^×/(R^× q^ℤ) ≅ ℤ/n = Φ(κ)`; `T = ∅` | holds; embedding onto in the Tate case | unit text |
| §1.1(a) citations | `LaurentPolynomial.invert` on `T + T⁻²` | `T⁻¹ + T²`, then `ι_0` gives `ι_∞(T + T⁻²) = T⁻¹ + T²`, the design's Check | consistent | citations added |

## Dependency check

```
depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
```

No UPWARD or CYCLE line; the roadmap is in the merge order (line 552, after its last supplier).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against fe69d2831ce4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Simulated full gate (a scratch clone of the content repository at its head with this folder added, `--supplier-gaps add`):
all counters 0, `OK`. `roadmaps resolve` on the README lists one lead, `NeronModelsAndSemistableAbelianVarieties §1.12`,
which is the addition of this package.

## Supplier citations of the sections written here

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (#8864) | yes: (a) integral, Jacobson, dimension one, finite closed sets off the generic point; (c) proper surjective maps of base curves are covers; finitely many points with values in a finite local ring | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes (main) | yes: abelian scheme over a nonempty open `U` with finite complement; global existence | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §1.12 (Dependencies; Needs by layer and title) | added here | yes, by construction | addition |
| 2.3 | GroupSchemesOverABase §0.2 | yes (main) | yes: open subgroup `G⁰`, smooth, quasi-compact, connected fibres, base change | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.10 | §2.1 yes; §2.10 added here | yes | addition |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §§1.11, 1.13 | §1.11 yes; §1.13 added here | yes | addition |
| 1.12 (unit) | SchemeAndStackFoundations §§0.9, 0.15, 0.21 | yes (main) | yes: limits of schemes, Néron–Popescu, regular maps | |
| 1.13 (unit) | SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8; StableReduction §0.1 | yes (main) | yes | |
| 2.10 (unit) | own 1.1, 1.4, 1.8, 1.9, 1.10, 2.1, 2.2 | yes | yes | |

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement, "Scope" paragraph | Summary, layer guide, Scope and ownership | reworded |
| "What the statuses mean" | Conventions, "Statuses" | reworded |
| "Conventions and notation" | Conventions | reworded (as the design: DIV-III §1 → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, DIV-II §1(a) → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, ADL §1(a) carried in prose) |
| "Owned elsewhere" | Scope and ownership; contracts | reworded; "the top §3(e)" → DivisorClassesOnSurfacesOverFiniteFields §10.4, "§5" → §10.6, "RPC §3" → ResolutionInPositiveCharacteristic §8.1, "RPC §4(d)" → §9.2 (c), names those texts have now |
| §1 (a) | §1.1(a) | reworded; Mathlib names of `T ↦ T⁻¹` and the coefficientwise maps added |
| §1 (b) | §1.1(b) | reworded |
| §1 (c) | §1.1(c) | same |
| §1 (d), routes, lemma | §1.1(d) | reworded; (ii) carried, (ii′) beside it; the filed remark on FunctionFieldArithmetic §5.1 restored (C01) |
| §1 Needs | §1.1 Needs | same |
| §1 addition (A1) | NeronModelsAndSemistableAbelianVarieties §1.12 (unit `additions/neron-regular-base-change.md`) | moved: end of supplier Layer 1 instead of "after §1.10"; statement as filed |
| §1 addition (A2) | NeronModelsAndSemistableAbelianVarieties §2.10 (unit `additions/neron-identity-finite-index.md`) | moved: end of supplier Layer 2 instead of "after §2.2"; statement as filed |
| §1 addition (A3) | NeronModelsAndSemistableAbelianVarieties §1.13 (unit `additions/lie-bundle-smooth-group.md`) | moved: §1.13, since §1.12 is (A1); statement as filed, with the rank and base change also of `ω_G`; the filed comparison with dual numbers in §3.4(b) and its Comparisons |
| §2 (a) | §2.2(a) | reworded |
| §2 (b) | §2.2(b) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights); filed "the class holds given the class of the dual and (R₀)", now (1), (3), (4) unconditional and (2) given (R₀)_k, the filed form said to follow (for a base of universe `0`, C02) |
| §2 (c) | §2.2(c) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights); statuses T1/T2 and "proved in the formal library" as filed |
| §2 (d) | §2.2(d) | reworded |
| §3 (a)–(b) | §2.3(a)–(b) | reworded |
| §3 (c) | §2.3(c) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights); filed "holds given the class of §2(b)", now every clause but quasi-projectivity unconditional, quasi-projective whenever `N` is |
| §3 comparisons | §2.3 Comparisons | reworded |
| §4 (a)–(c), route, comparisons | §3.4 | reworded; statuses as filed |
| "Not in this entry" | Scope; Downstream consumers | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; `sources.toml` | same keys |

## Beyond the filed text

- `Suggested.lean` with seven headline statements and four definitions (`genericSpec`; the restated
  `IsHProjective`, `IsHQuasiProjective`, `ResolutionByProjectiveModifications`).
- The Lean readings of §§1.1(d), 2.2(b) and 2.3(c); the Conventions bullets on the Lean base, on
  H-projectivity against Tau Ceti's `IsProjective`, and on (R₀)_k.
- The design's additions beyond the filed text (§1.1(d)(ii′), the complete routes of §2.2(b)(1), (3), (4),
  the Checks, the API bullets, the comparisons and the provenance section), unchanged.
- Mathlib citations `LaurentPolynomial.invert`, `AddMonoidAlgebra.mapRingHom`, `HahnSeries.map`.
- In the supplier units: (A3) states the rank and base change of `ω_G` too, and Checks in the supplier's style.

## Doubts about the filed text

- §2(b)(2) has no complete route through the tree: the formal library's construction of `Y` (steps (ii)–(iv)) is an
  outline; the status T2 stays as filed (also in the design report).
- The filed (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6 quantifies over fields of universe `0`; the
  passage from (R₀) to (R₀)_k is stated for bases of universe `0` only (C02).
- The filed homes "after §1.10" and "after §2.2" of (A1) and (A2) are not the end of their layers; the units stand
  at §1.12 and §2.10.

## Sources

No source was fetched or added; `sources.toml` keeps OAI26lib, OAI26TCD, Stacks and BLR90 (uncertified, cited by
its locator). The Stacks definitions cited in `Suggested.lean` (29.44.1, 29.41.1) are in its locator.
