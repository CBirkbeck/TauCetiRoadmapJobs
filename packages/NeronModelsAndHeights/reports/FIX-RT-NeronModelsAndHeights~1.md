# FIX-RT-NeronModelsAndHeights~1: repair of red-team round 1

Both passes (RT-NeronModelsAndHeights~1a and ~1b) accepted the package with no finding (no F item). They
list nine small corrections and five format notes; a/N01 and b/C05 are the same item. Every item was
checked against the cited roadmaps, the pinned libraries and the sources, and each has a section below.
Twelve items are applied, two applied differently, none disputed. The two questions for the author,
which are not findings, are answered after them.

## RT-NeronModelsAndHeights~1a/C01 (small correction) — applied

The Conventions and Scope bullets now name StableReduction §2.9 as the owner of H-projective and
H-quasi-projective morphisms. The route of §1.1(d)(i) cites its clauses (c) and (b) beside Stacks
29.44.7; the route of §2.2(b)(3) cites (c). The Layer 1 and 2 Dependencies and the StableReduction
contract list §2.9. It stays off the `*Needs:*` lines (probe 1 below).

## RT-NeronModelsAndHeights~1a/C02 (small correction) — applied differently

`exists_place_card_residueField_gt` stays: it is the form on a base that the formal library states, and
review b judged that it is not padding. I took this review's own alternative instead: the module
docstring and the declaration's docstring now say that it follows from
`exists_closedPoint_card_residueField_gt`, through the generic point, which is not closed.

## RT-NeronModelsAndHeights~1a/C03 (small correction) — applied

The route of §1.1(d)(ii′) and "From Tau Ceti" now name
`AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`. At the pin, in
`TauCeti/AlgebraicGeometry/ArithmeticZeta.lean`, it takes `X : Scheme.{0}`, quasi-compact and locally of
finite type over `Spec ℤ`, and `q ≠ 0`. The finite set of the route is the union of its sets over
`1 ≤ q ≤ pⁿ`.

## RT-NeronModelsAndHeights~1a/C04 (small correction) — applied

Where the word states something, "quasi-projective" is now "H-quasi-projective": the Summary (both
headlines), the Layer 2 opening, §2.2(b)(2), the route of (2), §2.3(b), §2.3(c) with its route, and two
docstrings of `Suggested.lean`. The Conventions cite Definitions 29.44.1 (2) and 29.41.1 (2) and set part
(1) aside. The manuscript's own word in §2.2(d) stays, since Stacks Lemma 29.41.5 covers it.

## RT-NeronModelsAndHeights~1a/N01, RT-NeronModelsAndHeights~1b/C05 (format note, small correction) — applied differently

The three `*Needs:*` lines now carry the ids, in the form "NeronModelsAndSemistableAbelianVarieties
Layer 1 (its section 1.12 on …, which this roadmap adds at the end of that layer)", and likewise for 1.13
and for Layer 2's 2.10. The plain `§1.12` form is UNRESOLVED in the section check, which applies no unit
(probe 2 below).

## RT-NeronModelsAndHeights~1a/N02 (format note) — applied

The `*Needs:*` line of §3.4 now adds DivisorClassesOnSurfacesOverFiniteFields §10.4 and
AbelianSchemesAndArithmeticModuli §A1.3. The Layer 3 Dependencies paragraph says that these two, with
§4.5, serve the comparisons only. Both sections exist: §10.4, the volume data, at the open head; §A1.3 on
main.

## RT-NeronModelsAndHeights~1a/N03 (format note) — applied

No edit, as the note asks. The note is right. At the generic point the stalk is a field, so `hφ` would
need the image of the zero ideal to generate `m_R ≠ 0`, which fails. Every other point of the integral,
one-dimensional `X` is closed. `hv` stays, matching the README's "every place `v`".

## RT-NeronModelsAndHeights~1b/C01 (small correction) — applied

The dual-number clause of §3.4(b) drops "with `R` local": it holds for every ring. FunctorOfPoints §5.1
compares tangent vectors with the sheaf of differentials for every `x : Spec A → X`; apply it to
`G ×_S Spec R`, `Ω¹` commuting with base change (StableReduction §0.1). The route is updated; the
Comparisons leave only the naturality in `R` outside.

## RT-NeronModelsAndHeights~1b/C02 (small correction) — applied

The Scope "owns" bullet now says that §3.4 owns the invariant differentials and the Lie bundle with their
functoriality, affine charts and dual-number clause; that local freeness, rank and base change come from
NeronModelsAndSemistableAbelianVarieties §1.13; and that §3.4 owns `χ(G)` and the volumes.

## RT-NeronModelsAndHeights~1b/C03 (small correction) — applied

JacobianChallenge §E.2 is added to the `*Needs:*` line of §2.2 and to the Layer 2 Dependencies. The route
of §2.2(b)(3) now opens "`A` is projective over `K` (JacobianChallenge §E.2), hence H-projective
(StableReduction §2.9 (c))". The JacobianChallenge contract names that route.

## RT-NeronModelsAndHeights~1b/C04 (small correction) — applied

The bullet now names `TauCeti.AlgebraicGeometry.Neron.Model.extend`, the extension from any smooth test
object, with `TauCeti.AlgebraicGeometry.Neron.Model.hom_ext` for additivity. It says that
`NeronModel.extendHom` is the case of two Néron models (pin: `Neron/Model.lean`, lines 181, 161 and 405).
The `*Needs:*` line and "From Tau Ceti" are updated to match.

## RT-NeronModelsAndHeights~1b/N01 (format note) — applied

Step (i) of the route of §2.2(b)(2) now adds: "This is the only place where the route of (2) uses
(R₀)_k; steps (ii)–(v) use no further hypothesis." This was checked in OAI26lib: `Resolution.Available`
enters only through `initial_model` (Construction/Initial.lean), which Reduction.lean (`weak`) and
Existence.lean (`hasTarget`) call.

## RT-NeronModelsAndHeights~1b/N02 (format note) — applied

The Provenance paragraph said "machine-written and not refereed; read as text, nothing built". It now
says "machine-written and not refereed".

## The questions for the author (both reviews)

Both passes ask whether (R₀)_k is needed for the truth of §2.2(b)(2), recalling Bosch–Lütkebohmert–Raynaud
§6.4, Theorem 1. That book is recorded as `uncertified` in `sources.toml` (paywalled, cited by locator
only), and I could not read it. The rules forbid citing from memory. Both the filed text and the design
review's F01 make the clause conditional. So the clause, `neronModel_isHQuasiProjective` and the scope
sentence are unchanged. b/N01 now records where the route uses the hypothesis. If a human can supply the
theorem with its exact hypotheses, clause (2) could be restated without (R₀)_k, keeping the library's route
as a comparison.

## Checks

**Elaboration.** `lake env lean packages/NeronModelsAndHeights/Suggested.lean`, run from the content
checkout: exit 0 in 6.7 s, with seven `declaration uses 'sorry'` warnings (lines 109, 129, 140, 153, 166,
182 and 216) and no error. Only docstrings changed. A scratch copy with `#check @name` for all 11
declarations elaborated, and each elaborated type is the one listed before the round. No binder changed;
each type still matches its README statement.

**Dependency check** (after the edits):

```
depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
```

**Section check** on the edited README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The unedited README gave the same `0 finding(s)`.

**Probe 1** (a scratch copy with `StableReduction §2.9` added to the `*Needs:*` lines of §1.1 and §2.2):

```
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeights/README.md:316: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeights/README.md:577: StableReduction §2.9: not in the README
sections: 2 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So §2.9 is cited in the routes, the Dependencies paragraphs, Scope and the contracts only.

**Probe 2** (a scratch copy with the plain `NeronModelsAndSemistableAbelianVarieties §1.12` on the
`*Needs:*` line of §2.2):

```
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeights/README.md:579: NeronModelsAndSemistableAbelianVarieties §1.12: not in the README
sections: 1 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the layer form with the bare id, which gives 0 findings, stays on the three lines.

**Citations.** `roadmaps resolve` on the edited README lists only `NeronModelsAndSemistableAbelianVarieties
§1.12`, which is the unit this package adds, as before. It reports no Lean name. I checked the Tau Ceti
names this round adds (`Model.extend`, `Model.hom_ext`, `finite_setOf_natCard_residueField_eq`) at the pin
by hand.

## Gate failures

The brief lists none.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | JacobianChallenge §E.2 | yes (main) | yes | every proper geometrically integral group scheme over a field is projective |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.12) | the unit `additions/neron-regular-base-change.md` | yes | id unchanged |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 2 (its section 2.10) | the unit `additions/neron-identity-finite-index.md` | yes | id unchanged |
| 3.4 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.13) | the unit `additions/lie-bundle-smooth-group.md` | yes | id unchanged |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (head of its open pull request) | yes | volume data: a Zariski sheaf of `U[ε]`-points reducing to zero, with `#Hⁱ = q^(d_i)` |
| 3.4 | AbelianSchemesAndArithmeticModuli §A1.3 | yes (main) | yes | invariant differentials and `Lie = ω^∨` for abelian schemes |
| 3.4 | FunctorOfPoints §5.1 | yes (main) | yes | the comparison with the sheaf of differentials holds for every `x : Spec A → X` over `R`, with no locality |
| 1.1 (route), 2.2 (route) | StableReduction §2.9 (prose only) | yes (head 02752b8 of the pull request adding ResolutionInPositiveCharacteristic) | yes | (b) composites, (c) H-projective over `Spec R` = projective over `R` |

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.4(b) dual numbers, every ring `R` | `G = 𝔾_m`, `R = 𝔽_q`; `G = 𝔾_a` over `ℤ`, `R = ℤ` (not local); `G = 𝔾_m`, `R = k × k`; vector group of a line bundle `L` over `Spec R`, `R` a Dedekind domain with `L` not free; `R = ℤ/4` | kernels `{1 + bε} ≅ 𝔽_q`; `{bε} ≅ ℤ = Hom(ℤ·dx, ℤ)`; `≅ k × k = R`; `Γ(L) = Hom_R(L^∨, R)`, projective and not free; `{1 + bε} ≅ ℤ/4` | holds in every case; locality never used | none |
| H-quasi-projective in §2.2(b)(2) and §2.3 | constant `E₀ × X`; `Y = ℙ¹_X` with smooth locus `𝔸¹_X` | a closed immersion is a quasi-compact immersion; `𝔸¹_X → ℙ¹_X` is open and quasi-compact, `ℙ¹_X` being Noetherian | Checks still hold; route of (2) gives H-quasi-projective | none |
| Route of (ii′) through `finite_setOf_natCard_residueField_eq` | `n = 0`; `Y = 𝔸¹_(𝔽_2)`, `n = 1` | `pⁿ = 1`: no residue field has one element, so the union is empty; `q = 2` gives the two rational points and `q = 1` none: 2 points; non-closed points have `Nat.card = 0`, so `q ≥ 1` excludes them | holds | none |
| Route of (i) through StableReduction §2.9 (b), (c) | `k = 𝔽_4`, `X = ℙ¹_(𝔽_4)` over `𝔽_2` | `X → Spec 𝔽_4` is H-projective by (c); `Spec 𝔽_4` is a closed point of degree 2 of `ℙ¹_(𝔽_2)`; the composite lies in `ℙ¹ × ℙ¹ ⊂ ℙ³` (Segre) | holds | none |
| Route of (3) through JacobianChallenge §E.2 | `A = Spec K`; an elliptic curve | `Spec K = ℙ⁰_K`; a Weierstrass cubic in `ℙ²_K` | holds | none |
| Extension through `Model.extend` | `H = 𝔾_(a,X)`, `C = 𝔾_(a,K)` to an abelian variety; `H` a Néron model | `Hom(𝔾_a, A) = 0`, so the extension is `0`; `extendHom` is `N.extend M.model M.smooth (M.genericIso.hom ≫ φ)` at the pin | holds | none |
| (R₀)_k only through `X₀` | the library's uses of `Resolution.Available` | Initial.lean `initial_model`; Reduction.lean `weak` calls `initial_model`; Existence.lean `hasTarget` calls `initial_model` | holds | none |
| Scope bullet against unit 1.13 and route of §3.4 | the unit's statement | `ω_G` and `Lie(G/S)` finite locally free, of the relative dimension, with base change, in 1.13; §3.4 keeps the definitions, functoriality, charts, the dual-number clause, `χ` and the volumes | consistent | none |

No Check uses an object whose definition changed. The Checks of §§2.2–2.3 (constant abelian variety,
degenerate `A = Spec K`) were recomputed for "H-quasi-projective": H-projective implies it.

## Ids only an open revision defines

- StableReduction §2.9 (H-projective and H-quasi-projective morphisms) is defined at head 02752b8 of the
  pull request that adds ResolutionInPositiveCharacteristic, which is already a supplier here. Main's
  StableReduction stops at §2.8. The id is cited in prose only (Conventions, the routes of §1.1(d)(i) and
  §2.2(b)(3), the Layer 1 and 2 Dependencies, Scope, the StableReduction contract), never on a
  `*Needs:*` line.

## Ownership against open work

H-projective morphisms: StableReduction §2.9 at the head named above, cited rather than restated. The
dual-number clause for every ring follows from FunctorOfPoints §5.1 on main. Its naturality stays with the
family's AbelianDualityAndLifting, a board package, as before. Nothing else this round adds is a
construction another roadmap could own.

## Maintainer notes

- Once the units reach the supplier, the three `*Needs:*` lines can read
  `NeronModelsAndSemistableAbelianVarieties §§1.12, 1.13` and `§2.10`. Once StableReduction §2.9 reaches
  main, it can join the `*Needs:*` lines of §§1.1 and 2.2.
- No name that other roadmaps cite changed. The Lean names of `Suggested.lean` are unchanged.

## Beyond the filed text

- StableReduction §2.9 as the owner of H-projectivity (Conventions, routes, Scope, contract).
- The Tau Ceti declarations `AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`,
  `TauCeti.AlgebraicGeometry.Neron.Model.extend` and `TauCeti.AlgebraicGeometry.Neron.Model.hom_ext`.
- The dual-number clause of §3.4(b) for every ring, which the filed §4 does not state.
- The sentence on where the route of §2.2(b)(2) uses (R₀)_k.

## Doubts about the filed text

- None new. The question both passes raise (Bosch–Lütkebohmert–Raynaud §6.4, Theorem 1) cannot be
  settled from a legal copy. The filed and corrected conditional form of §2(b)(2) stays.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| "Conventions and notation", "Owned elsewhere" | Conventions ("Projectivity"); Scope and ownership | reworded: the owner StableReduction §2.9 is named; the Lie-bundle ownership is split as the routes have it |
| §1 (d), routes of (i) and (ii) | §1.1(d) | reworded: StableReduction §2.9 (b), (c) and a Tau Ceti declaration cited in the routes |
| §2 (b) | §2.2(b) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights), as before; filed "quasi-projective" is written "H-quasi-projective", the notion it denotes in the formal library (a/C04) |
| §2 (c) | §2.2(c) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights), as before; one sentence on where the route uses (R₀)_k; JacobianChallenge §E.2 and StableReduction §2.9 in the route of (3) |
| §3 (b)–(c) | §2.3(b)–(c) | corrected: F01 (REV-DESIGN-NeronModelsAndHeights) for (c), as before; "quasi-projective" written "H-quasi-projective" |
| §4 (b), comparisons | §3.4(b), Comparisons | reworded: the dual-number clause for every ring; the naturality in `R` stays outside, as filed |
| Known sources | Provenance | reworded: the remark on how the library was consulted is not carried into the README |
