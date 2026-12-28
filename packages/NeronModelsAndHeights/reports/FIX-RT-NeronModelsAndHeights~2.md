# FIX-RT-NeronModelsAndHeights~2: repair of red-team round 2

Both passes (RT-NeronModelsAndHeights~2a and ~2b) accepted the package with no finding (no F item). Pass a
lists one small correction and two format notes, pass b three small corrections and two format notes;
none overlaps. Each item was checked against the cited roadmaps, the pinned libraries and the filed text,
and has its own section below: seven applied, one not actionable in this package, none disputed. The
evidence follows the item sections.

## RT-NeronModelsAndHeights~2a/C01 (small correction) — applied

Route of §1.1(d)(i): "projective over the field `k`, hence H-projective (StableReduction §2.9 (c))" →
"…, a finite-type module on `Spec k` being free of finite rank, so that its projective bundle is `ℙⁿ_k`
(Conventions, Projectivity; StableReduction §2.9 (a))". Likewise in the route of §2.2(b)(3); step (i)
of the route of (2) now checks §9.2 (c)'s hypotheses.

## RT-NeronModelsAndHeights~2a/N01 (format note) — applied

The `*Needs:*` line of §1.1(d) now names Tau Ceti
`AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`. Pattern: §2.2's line gains Mathlib
`Nat.card` (used by `c_v`). StableReduction §2.9 joins the lines once on main, as the note says; on a
`*Needs:*` line now it is UNRESOLVED (probe below). It stays in routes, Dependencies, Scope and contracts.

## RT-NeronModelsAndHeights~2a/N02 (format note) — applied

The Layer 2 Dependencies paragraph now reads "…SchemeAndStackFoundations §§0.8 and 0.9 (spreading out),
and SchemeAndStackFoundations §0.21 (regular ring maps) and DerivedDeRhamCohomology §0.23 (p-bases) for
the regularity in (4)". It also says StableReduction §2.9 serves "the routes of (2) and (3)", after
C01.

## RT-NeronModelsAndHeights~2b/C01 (small correction) — applied

Layer 1 Examples: "the window of `ℙ¹_(𝔽_q)` minus the places of degree one" → "the window of
`ℙ¹_(𝔽_q)` minus its `𝔽_q`-rational points (the places `v` with `κ(v) = 𝔽_q`)". The other uses of
"degree one" (§1.1(b) and its Checks, §3.4 Checks) are over `𝔽_p` or `𝔽_3`, where they are right.

## RT-NeronModelsAndHeights~2b/C02 (small correction) — applied

§3.4(c), third bullet: "For a finite set `E` of places, the *volume* is …" → "For `G` smooth and a
finite set `E` of places, the *volume* is …". This restores the filed hypothesis (filed §4(c), "a
smooth commutative group"). The local volume stays defined for every `G`, as filed.

## RT-NeronModelsAndHeights~2b/C03 (small correction) — applied

After §2.2(b): "a named input there that quantifies over the fields of universe `0`" → "a named input
there, which no statement here asserts. It quantifies over the perfect fields of positive
characteristic of universe `0`, and the finite constant field `k` is one of them." No other sentence
describes (R₀).

## RT-NeronModelsAndHeights~2b/N01 (format note) — not actionable in this package: the plain ids exist only after the port applies the units

The note asks for `NeronModelsAndSemistableAbelianVarieties §§1.12 and 1.13` and `§2.10` once the units
stand in the supplier. The section check applies no unit: the plain form is UNRESOLVED (probe below). The
worker applies the units at the port; the lines can then be sharpened.

## RT-NeronModelsAndHeights~2b/N02 (format note) — applied

§2.2's `*Needs:*` line now groups its items: the common ones first; then "for clause (2) and the formal
library's routes, ResolutionInPositiveCharacteristic §§8.1 and 9.2, AbelianSchemesAndArithmeticModuli
§§A1.5 and A3.2, DivisorClassesOnSurfacesOverFiniteFields §10.6 and SchemeAndStackFoundations §4.13; for
the comparisons (d), …§§4.5 and 10.4". §3.4's line likewise marks its comparisons.

## Evidence for the items above

**a/C01.** StableReduction §2.9, read at the head that adds ResolutionInPositiveCharacteristic
(`roadmaps grep '### 2.9 H-projective'` finds it there only): (a) H-projective ⇒ Tau Ceti's
`IsProjective`, with the route "the projective bundle of `𝒪_S^{n+1}` … is `ℙⁿ_S`"; (c) H-projective over
`Spec R` ⇔ `AlgebraicGeometry.Scheme.IsProjectiveOver R`. At the pin, `TauCeti.AlgebraicGeometry.IsProjective`
(`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`, line 37) asks a closed immersion into
`projectiveBundle S F` for a finite-type quasi-coherent `F`, and `IsProjectiveOver`
(`ProjectiveSpectrum/ProjectiveOver/Basic.lean`, line 76) a closed immersion into `Proj (Sym_R M)` for a
finite `R`-module `M`; no pinned declaration passes from the first to the second, so (c) alone does not
give the step, as the note says. Over a field `F ≅ 𝒪^{n+1}`, so the bundle is `ℙⁿ_k` by (a)'s
identification, and the Conventions sentence ("the two agree over an affine base") is the argument.
JacobianChallenge §E.2 says only "prove every such group scheme projective", so the route of (3) now
covers both readings: Tau Ceti's projectivity through (a)'s identification, projectivity over the ring
`K` through (c). ResolutionInPositiveCharacteristic §9.2 (c), read at the same head, asks the base curve
"smooth, H-projective and geometrically connected over k, of dimension 1" and the fibre "smooth,
H-projective and geometrically connected over K"; step (i) of the route of (2) now says that `X` and
`A` are, by the same argument. The StableReduction contract names (a) and the routes of §2.2(b)(2)–(3).

**a/N01, pattern.** A scan of each numbered section compared the backticked dotted names of its text
with those of its `*Needs:*` lines: §1.1 lacked only the Tau Ceti finiteness theorem, §2.2 only
`Nat.card`; §§2.3 and 3.4 lacked none. The roadmap citations in the routes are all on the lines except
StableReduction §2.9 (UNRESOLVED there) and the remark "also AlgebraicCurves §5.6 … FunctionFieldArithmetic
§5.1", which names an alternative and is no need.

**b/C01.** The Conventions put `deg v = log_p q_v`, and DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.1(a) gives `log_p q ∣ deg v`. For `q = 4` every place of `ℙ¹_(𝔽_4)` has degree at least `2`, so the
old example removed nothing; the new one removes the five points with `κ(v) = 𝔽_4` (degree `2`). For
`q = p = 2` it removes `0`, `1`, `∞`, the places of degree one, as before.

**b/C02.** Filed §4(c) opens "For a base B and a smooth commutative group G over X" and gives the volume
in that frame; only the local volume is marked "G need not be smooth". Every Check of §3.4 that computes
a volume uses a smooth group (`𝔾_m`, the vector group of `O(1)`, `E₀ × ℙ¹`, `(ℤ/2)_X`, the trivial
group); the `μ_p` Check computes the local volume only, `1/q_v`, which stays defined.

**b/C03.** DivisorClassesOnSurfacesOverFiniteFields §10.6, read at its open head: "(R₀) the statement
that (R₀)_k of ResolutionInPositiveCharacteristic §8.1 holds for every such `k` in `Type`", such `k`
being the perfect fields of positive characteristic. A finite field is perfect of characteristic `p`,
so the conclusion drawn for a base of universe `0` is unchanged.

**b/N01 and a/N01: probe.** A scratch copy of the edited README with `StableReduction §2.9` added to the
`*Needs:*` line of §1.1(d) and `NeronModelsAndSemistableAbelianVarieties §1.12` in place of the layer form
on that of §2.2:

```
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeights/README.md:319: StableReduction §2.9: not in the README
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeights/README.md:587: NeronModelsAndSemistableAbelianVarieties §1.12: not in the README
sections: 2 finding(s) against 6dfec392cdd8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists `NeronModelsAndSemistableAbelianVarieties §1.12` as found nowhere (main and four
open heads), which is the id the unit takes: 1.12 is still free in the supplier.

**b/N02.** The routes were read clause by clause. (1): DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.1 and NeronModelsAndSemistableAbelianVarieties §§1.5 and 1.9. (3): JacobianChallenge §E.2,
StableReduction §2.9, SchemeAndStackFoundations §§0.8 and 0.9, NeronModelsAndSemistableAbelianVarieties
§§1.4, 1.5, 1.8 and 1.10. (4): SchemeAndStackFoundations §0.21, DerivedDeRhamCohomology §0.23 and the
unit 1.12. ResolutionInPositiveCharacteristic §8.1 is in the statement of (2), §10.6 in the remark on
(R₀) and the status of (c), SchemeAndStackFoundations §4.13 in the library's route of the surjectivity
in (4), and §§4.5 and 10.4 in (a) and (d) as comparisons. No item left the line.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| projective over a field ⇒ H-projective (routes of §1.1(d)(i), (2), (3)) | `X = ℙ¹_(𝔽_4)` over `k = 𝔽_4`; `F = 𝒪^0`; StableReduction §2.9's Check (a disjoint union of `ℙⁿ` over infinitely many points) | `F = 𝒪²`, bundle `ℙ¹_k`, `X → ℙ¹_k` the identity; `F = 0` gives the empty bundle, so only `X = ∅`, which is H-projective; the non-affine Check is projective and not H-projective, so the field (affine) base is needed and present | holds | the citation of (a) and the Conventions |
| step (i) of the route of (2) | base `ℙ¹_(𝔽_p)`, `A = E` an elliptic curve; `A = Spec K` | `ℙ¹` smooth, H-projective, geometrically connected, dimension `1`; `E` smooth, closed in `ℙ²_K`, geometrically connected; `dim Y = 2 = 1 + 1`; for `Spec K`, `Y = X`, `dim = 1 + 0` (§9.2's own Check) | holds | sentence added |
| Layer 1 Example | `q = 4`; `q = 2` | old: degree-one places of `ℙ¹_(𝔽_4)`: none, window = `ℙ¹` with no ends; new: `5` ends of degree `2`; `q = 2`: ends `0, 1, ∞`, degree `1` | new text holds | reworded |
| `volume(G, E)` for `G` smooth | `μ_p`; `(ℤ/2)_X`, `E` of two places; trivial group, `E = ∅` | `μ_p` not smooth: volume not defined, `vol_v = 1/q_v` still; `q^0 · 2 · 2 = 4`; `q^0 · 1 = 1` | holds | hypothesis added |
| (R₀) quantifies over perfect fields of characteristic `p > 0` in `Type` | `k = 𝔽_q`; `k = 𝔽_p(t)` | finite, so perfect of characteristic `p`: covered; `𝔽_p(t)` imperfect, not covered, and never the constant field of a base | holds | reworded |

## Checks

**Elaboration.** `lake env lean packages/NeronModelsAndHeights/Suggested.lean`, run from the content
checkout: exit 0 in 14.7 s, seven `declaration uses 'sorry'` warnings (lines 109, 129, 140, 153, 166, 182,
216), no error. The file was not changed this round. A scratch copy with `#check @name` for all 11
declarations elaborated; every elaborated type equals the one in the worker's signature list, and each
still matches its README statement.

**Dependency check** (after the edits):

```
depcheck: 178 roadmaps, 1065 edges, 0 problem(s)
```

The README as it stood before this round, run back to back from a scratch copy, gave the same
`178 roadmaps, 1065 edges, 0 problem(s)`; the reviews' 1074 edges is drift of the board state.

**Section check** (after the edits):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); ResolutionInPositiveCharacteristic (#7690 at 02752b8); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 6dfec392cdd8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` on the edited README lists only
`NeronModelsAndSemistableAbelianVarieties §1.12`, the unit this package adds; no Lean name.

## Ids only an open revision defines

- StableReduction §2.9 (H-projective and H-quasi-projective morphisms), defined at the head of the pull
  request that adds ResolutionInPositiveCharacteristic; cited, as before, in the Conventions, the routes of
  §1.1(d)(i) and §2.2(b)(2)–(3), the Dependencies paragraphs, Scope and the StableReduction contract. That
  pull request merges first.

## For the maintainer

- No name that other roadmaps cite changed: no section id, no Lean name, no Check moved. `Suggested.lean`,
  the units, `additions.json`, `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged.
- After the port, the three layer-form `*Needs:*` citations can read `NeronModelsAndSemistableAbelianVarieties
  §§1.12 and 1.13` and `§2.10` (b/N01), and StableReduction §2.9 can join the lines of §§1.1 and 2.2 once
  it is on main (a/N01).
- Ownership against open pull requests: no new construction is stated this round; the owner of the
  H-projective notions was re-located at its open head.

## Beyond the filed text

The routes now say why projectivity over a field gives H-projectivity, and that the base and `A` meet the
hypotheses of ResolutionInPositiveCharacteristic §9.2 (c); the `*Needs:*` lines of §§2.2 and 3.4 say which
items serve clause (2) and the comparisons. No target, Check or source was added.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1 (d), route of (i) | §1.1(d), route of (i) | reworded: the step "projective over `k`, hence H-projective" cites the Conventions and StableReduction §2.9 (a); the statement is unchanged |
| §2 (b) | §2.2(b) and the remark after it | corrected: F01 (REV-DESIGN-NeronModelsAndHeights), as before; the description of (R₀) narrowed to the perfect fields of positive characteristic (b/C03) |
| §2 (c) | §2.2(c), routes of (2) and (3); `*Needs:*` line | corrected: F01 (REV-DESIGN-NeronModelsAndHeights), as before; route citations and the grouping of the needs line reworded |
| §4 (c) | §3.4(c) | same: "for `G` smooth" restored on the volume, as filed (b/C02) |
