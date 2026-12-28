# FIX-RT-FunctionFieldLeadingTermsPartIV~1 — report

Two red-team reviews of head 98edd33: pass a raised F01 (P2), pass b raised F01 and F02 (both P2). Pass a's
F01 and pass b's F02 are the same finding and are settled together. All three findings are right. Both
passes also listed small corrections and format notes. Those I applied are listed after the finding
sections. Those I applied differently or dispute have sections of their own.

## RT-FunctionFieldLeadingTermsPartIV~1a/F01, RT-FunctionFieldLeadingTermsPartIV~1b/F02 (P2) — applied differently

Change: on all 14 *Needs:* lines, `X (its section(s) §…)` became `X §…` for NeronModelsAndHeightsPartII,
AbelianDualityAndLifting and FunctionFieldLeadingTerms. Clause letters now follow in parentheses
(`AbelianDualityAndLifting §1.1 (clauses (a1), (a2) and (b))`). The Conventions bullet "Citations" is
deleted. The two added sections keep their layer form.

Evidence. Both reviews are right that the parenthesised form hides the edges. All three suppliers now have
open heads: NeronModelsAndHeightsPartII #9835, AbelianDualityAndLifting #9810, and also FunctionFieldLeadingTerms,
which gained content PR #9842 after pass a was written. So FunctionFieldLeadingTerms is signed too, and the
narrowed bullet that pass a proposed for it is not needed. With the signed form the section check reads
all three at their heads and reports 0 findings (output below). Before, it read none of them.

Applied differently: pass b also asked for `DeligneWeightsAndPurity §§4.3 and 4.8` and
`SchemeAndStackFoundations §2.27` on the Needs lines of 3.8 and 5.12. Those ids belong to this package's
own additions. The board's section overlay applies no addition, so on a scratch copy with those two items
signed the check gave two blocking lines:

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:738: DeligneWeightsAndPurity §4.8: not in the README
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1183: SchemeAndStackFoundations §2.27: not in the README
sections: 2 finding(s) against ece7efb6978e (...)
```

So those two Needs items keep the form `DeligneWeightsAndPurity Layer DWP.4 (its section §4.8, on …)` and
`SchemeAndStackFoundations Layer 2 (… its section §2.27, …)`. That form gives the edge to the supplier
layer, and the id stays visible. The Dependencies paragraphs and the contracts already cite §4.8 and §2.27
by id, and the check does not refuse them there. The worker's port applies the units, and then these
citations can follow the ids.

Pattern: every parenthesised form in the README was rewritten: 27 occurrences on the Needs lines of 1.1,
2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 3.9, 4.16, 4.17, 4.10, 4.11, 5.12 and 5.15. Each changed Needs paragraph was
re-wrapped so that a roadmap name stays on one line with its ids.

## RT-FunctionFieldLeadingTermsPartIV~1b/F01 (P2) — applied

Change: `Suggested.lean` now states `sign_on_torus` (3.9 (c), per prime `p` given (R₀) over `𝔽_p`) and
`incomplete_euler_product` (2.3 (d)). It restates NeronModelsAndHeightsPartII's `pointOver` and
`IsFittedToCounts`, and ResolutionInPositiveCharacteristic's `IsHProjective` and
`ResolutionByProjectiveModifications`, and adds `torus`. The docstring no longer claims the Frobenius
polynomial is missing.

Evidence. The finding is right. NeronModelsAndHeightsPartII's Lean file, at the same pins, defines the
Frobenius polynomial by point counts with a real body (`IsFittedToCounts`, 5 lines) and states
`existsUnique_isFittedToCounts`. ResolutionInPositiveCharacteristic on main defines (R₀)_k as
`ResolutionByProjectiveModifications`, with a real body using `IsHProjective`. Tau Ceti has
`TauCeti.AlgebraicGeometry.AbelianScheme`; Mathlib has `GaloisField`, `LaurentPolynomial`, `finsum`,
`closedPoints`, `Scheme.residueField` and `Scheme.fromSpecResidueField`. Trace sums are a `finsum` over the
morphisms `Spec (GaloisField p n) ⟶ U` of `-(Q n x).nextCoeff`. That is the trace of NeronModelsAndHeightsPartII
§1.1 (a) and the trace sum of FunctionFieldLeadingTerms §1.26 (a), which also uses `GaloisField p n` and
`finsum`. So both headlines are statable. The rule on statable headlines asks for them, and pass b offered
2.3 (d) as the alternative to a truthful reason. No truthful reason exists, so 2.3 (d) is stated too.

Choices made, each checked by elaboration:

- The fitted Frobenius polynomials enter as hypotheses: a family `Q n x` with `IsFittedToCounts` at
  every point, and `P v` at the closed points. NeronModelsAndHeightsPartII §1.6 gives existence and
  uniqueness for good commutative groups, and the fibres of an abelian scheme are such groups. So the
  hypotheses can be met, and their polynomials are the Frobenius polynomials. The statements are neither
  vacuous nor weaker than the README's.
- `IsFittedToCounts` and `pointOver` take `[CommRing k]` where NeronModelsAndHeightsPartII takes
  `[Field k]`. The body is unchanged, so for a field the predicate is the same. With `[Field k]`, passing
  `U.residueField v` made Lean compare `CommRingCat.of ↑κ(v)` (ring structure through `Field.toCommRing`)
  with `κ(v)` itself. That comparison timed out at `isDefEq` under the default heartbeats, and no
  `set_option` is allowed. Over a non-field ring the predicate is vacuous or forces `P = 1`. For `k = ℤ`,
  `Nat.card ℤ = 0` forces every root to be `0`, against `P(0) ≠ 0`, so `P = 1`. That is harmless, since it
  is used only at fields.
- An abelian scheme is Tau Ceti's `AbelianScheme` with `IsHProjective` structure morphism, and
  `SmoothOfRelativeDimension d`. These are the README's notion: good and H-projective (Conventions, Groups).
- The window of 2.3 (d) is an open immersion `j : U ⟶ X` with `U` nonempty. That is the Conventions'
  definition, since `X` is irreducible. `deg v` is `Nat.log p (Nat.card κ(v))`.
- Universe `0`, where `GaloisField p n` lies. The README's Acceptance-test bullet and the docstring say so.

README in agreement: 2.3 (d) and 3.9 (c) name the Lean statements. 3.9 (c) gains the per-prime form it
already proves, since its route uses (R₀) only over `𝔽_p`. The Acceptance-test bullet lists the new
names. The Needs lines and Dependencies of 2.3 and 3.9 list the new library names. 3.9 also gains
NeronModelsAndHeightsPartII §1.1. The contracts gain the new names. The docstring's reason for leaving out
4.10, 4.11, 5.12 and 5.15 is now the one that holds: local polynomials need `ℓ`-adic cohomology with a
Galois action, and Mathlib's `AlgebraicGeometry.Scheme.EllAdicCohomology` is an additive group with no
pullback (Mathlib/AlgebraicGeometry/Sites/ElladicCohomology.lean, lines 74–82). This is also the reason
NeronModelsAndHeightsPartII gives.

## RT-FunctionFieldLeadingTermsPartIV~1a/C05, RT-FunctionFieldLeadingTermsPartIV~1b/C03 (small correction) — applied differently

Change: Downstream consumers: "TransferToTheTorus reduces …" → "TransferToTheTorus plans the reduction …".
5.14: "(TransferToTheTorus)" → "(which TransferToTheTorus plans)". FunctionFieldLeadingTermsPartIII §3.10 and
"twelve classes" are kept, now with "(its §3.10)" in the consumers entry.

Evidence for the part not applied. FunctionFieldLeadingTermsPartIII has a package on the board, with a
design accepted earlier: its package branch on the board, head 2301965. Its README
has `### 3.10 The input over the torus` (line 938), which states the torus class for every family over
`𝕋_p`, and "**Theorem.** Assume the following twelve classes" (line 974). So §3.10 and the count of twelve
can be found and checked, like the other board-only citations of 5.14 that both passes accepted.
TransferToTheTorus has only a filed target (a triage branch on the board) and is in no list of the
merge order, so present-tense wording about it is now "plans".

## RT-FunctionFieldLeadingTermsPartIV~1b/C01 (small correction) — applied differently

Change: Abelian schemes and Néron models are dropped from the lists of what the pins lack: the
Acceptance-test bullet and the docstring. The docstring now names `TauCeti.AlgebraicGeometry.AbelianScheme`
and `TauCeti.AlgebraicGeometry.Neron.NeronModel` as present. The listed lack is local polynomials only.

Evidence for "differently". The correction proposes listing heights and duals as missing. They are not:
NeronModelsAndHeightsPartII's Lean file states `IsHeight` and the duality predicate `Represents` at these
pins. I also found no component group of a general Néron model in the pinned Tau Ceti (only elliptic-curve
Tamagawa files). But local polynomials alone already make `Claim(A)` unstatable, so the docstring names
that one carrier, and only claims I checked.

## RT-FunctionFieldLeadingTermsPartIV~1b/C05 (small correction) — applied differently

Change: 5.12 (d): "the section NeronModelsAndHeightsPartII adds to HeightsRationalPointsAndObstructions Layer 1
(its addition (5))" → "the section of HeightsRationalPointsAndObstructions Layer 1 on the Néron–Tate pairing
over a global function field by Néron models". The adding roadmap is not named on the 5.12 Needs line.

Evidence. Pass a (N02) calls the naming of the adding roadmap process wording; pass b (C05) asks for it until
the ids reach main. Both agree that the citation should be by id once the section is on main. The title
form satisfies both: it carries no process wording and points to text that exists. At the head of #9835
the section is `### 1.20 The Néron–Tate pairing over a global function field by Néron models`. At the head
of #7685 the Godement section is SchemeAndStackFoundations §2.28. Neither id is on main, and §2.27/§2.28
are contested (N01), so the ids are not written.

## RT-FunctionFieldLeadingTermsPartIV~1b/N02 (format note) — disputed

Neither change is made. A board package writes the unit alone (`additions/<slug>.md`), so it can write no
line in the supplier's Downstream consumers list; such a line belongs to the port. The layer's link form
(`[4.3](#43-…)`) needs exact heading anchors in DeligneWeightsAndPurity. A mistyped anchor would make the
needs line worse, not clearer. The unit's content is unchanged, and the worker's check accepted it.

## Small corrections and format notes applied

- 1a/C01: 5.15 route label "Route (T1)" → "Route (T1 given 5.12; T2 through its clauses (c), (d) and (h))".
- 1a/C02: 1.1 (d): `H^i(X, M)` is Mathlib's `Sheaf.H` of the underlying abelian sheaf, with `k` acting
  through the endomorphisms of `M` by functoriality.
- 1a/C03: `[Countable V]` dropped from `continuation_of_germ` and `leading_of_germ`, "countable" dropped from
  2.5 (d), and in the Conventions (Analysis) "over a countable index set" became "over an index set".
- 1a/C04, 1b/C04: "with its Addition 8" dropped in 5.12 (h) and in the AbelianDualityAndLifting contract.
- 1b/C02: 3.8 status: "TwistedBundlesAndHermitianPencils §5 takes as an input, whose statement is
  DeligneWeightsAndPurity §4.3" → "the weight statement that TwistedBundlesAndHermitianPencils §5.1 uses
  (DeligneWeightsAndPurity §§0.12 and 1.7, …; §4.3 is the statement for every smooth projective variety)".
- 1a/N02: "which RankGapsOnThickCrosses adds to it" dropped from the SchemeAndStackFoundations contract; 5.12
  (d) as in the C05 section.
- 1a/N03: the long Conventions line re-wrapped, together with the bullet around it, and also the 160- and
  167-character lines of 1.1's Needs and 5.12 (h) and the 130-character line of Layer 1's Dependencies.
- 1b/N03: the two unrelated imports are gone; the header is the `#min_imports` list.
- 1a/N01, 1b/N01: noted. Whichever adder of SchemeAndStackFoundations §2.27 merges second renumbers its unit.
  Nothing to change here.

## Checks

- `lake env lean packages/FunctionFieldLeadingTermsPartIV/Suggested.lean`, from the content checkout: exit
  0. The output is `declaration uses 'sorry'` at lines 181, 205, 219, 229, 252 and 270, for the six
  theorems. No Tau Ceti module needed a build.
- `#check @name` for all 19 declarations, in one scratch file. I compared each elaborated type with its
  README statement. Every binder is in the signature, and none was lost to a section variable.
  `continuation_of_germ` and `leading_of_germ` lost only `[Countable V]`, as intended. `#min_imports` gave
  the header: Mathlib.Analysis.SpecialFunctions.Log.Basic, Mathlib.FieldTheory.Finite.GaloisField,
  Mathlib.RingTheory.PowerSeries.Derivative, TauCeti.AlgebraicGeometry.AbelianScheme.Basic,
  TauCeti.AlgebraicGeometry.Morphisms.Projective, TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic.
  The file elaborates with it. No `set_option`; the one `attribute [local instance]
  MvPolynomial.gradedAlgebra` is inside a section, as in ResolutionInPositiveCharacteristic's file.
- README ↔ Lean: every declaration name occurs backticked in the README, and every backticked own name is
  declared.
- Dependency check:

```text
depcheck: 165 roadmaps, 1121 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeights (#9780 at 5ba7b08); NeronModelsAndHeightsPartII (#9835 at ec8eeec); FunctionFieldLeadingTerms (#9842 at 6edec2e); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- The worker's full gate, run on a scratch clone of content main with this package and both supplier
  units applied (`additions.apply_package`; no problems), base ece7efb, no build:

```text
gate FunctionFieldLeadingTermsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `IsFittedToCounts` (restated) | `E/𝔽₂` with `a = 1`, `P = X² − X/2 + 1/2`; arithmetic `X² − X + 2`; `k = ℤ` | `abs(α)² = 1/2 = 1/q`; `n = 1`: `P(1) = 1 = #E(𝔽₂)/2 = 2/2`; `n = 2`: `Σα² = 1/4 − 1 = −3/4`, `Πα² = 1/4`, `Π(1 − α²) = 1 + 3/4 + 1/4 = 2 = #E(𝔽₄)/4 = 8/4`; arithmetic roots `abs(α)² = 2 > 1/2`, excluded; `ℤ`: bound `0⁻¹ = 0` forces no roots, so `P = 1`, and the count clause is vacuous | right object; wrong convention excluded; non-fields harmless | restated with `[CommRing k]` |
| trace `-(P.nextCoeff)` | `E`: `P = X² − (a/q)X + 1/q`; `d = 0`: `P = 1` | `a/q` (NeronModelsAndHeightsPartII §1.1 Check); `nextCoeff 1 = 0`, trace `0` | agrees with §1.1 (a) | none |
| `torus p` | `p = 2`, points over `𝔽₂` and `𝔽₄` | `Hom(𝔽₂[T, T⁻¹], 𝔽_(2^n)) = 𝔽_(2^n)^×`: `1`, `3` | `#𝕋_p(𝔽_(p^n)) = p^n − 1`, as 3.6 (b) uses | none |
| `IsHProjective`, `ResolutionByProjectiveModifications` | `X = Spec k`, `U = X`; `𝔸¹ → Spec k` | `n = 0`: `ℙ⁰_X ≅ X`, `f = id` H-projective, dominant, iso over `U`; `𝔸¹` is not proper, so not H-projective | bodies as on main | restated |
| `incomplete_euler_product` | `A = U`, `d = 0`; `E × 𝕋_p ⊂ ℙ¹`; `P_v` in place of its reverse; a residue field `𝔽_(p^e)` | `P = 1`, factors `1`, `gh_n = 0`, so `num = den`, product `1 = L`; `deg v = Nat.log p (p^e) = e`, factor `(1 − (z/α)^e)(1 − (z/β)^e)`, product `(1 − (a/p)z + z²/p)/(1 − az + pz²) = L(z)` (using `αβ = p`, `α + β = a`); unreversed `P_v(0) = p^(−e) ≠ 1`, so the product cannot converge near `0` | true as typed; the reverse is needed | stated |
| `sign_on_torus` | `E × 𝕋_p`, `#E = p + 1 − t`; `A = 𝕋_p`, `d = 0`; `p = 2`, `t = 1` | `L = (1 − (t/p)X + X²/p, 1 − tX + pX²)`, `L(1) = ((p + 1 − t)/p)/(p + 1 − t) = 1/p`, lead `(0, 1/p)`, positive; `L = 1`, lead `(0, 1)`; `p = 2`: `(1 − 1/2 + 1/2)/(1 − 1 + 2) = 1/2` | true as typed; existence of `Q` by NeronModelsAndHeightsPartII §1.6 | stated |
| 3.9 (c), per-prime clause | route of (b) | (a) uses 9.4 (c) given (R₀)_(𝔽_p) only (`𝔽_p` perfect); 3.6 (b), 3.8 (c) take no class | holds per `p` | clause added |
| `continuation_of_germ`, `leading_of_germ` without `Countable` | `V` uncountable, every `P_v = 1` | `Germ(P, 1, 1)`: product of `1`s is `1`; conclusion `(1, 1)`: every factor `1 ≠ 0`, `L = 1 ≠ 0`, product `1` | true; the route uses only uniqueness of limits and `z(s) = p^(1−s)` | `[Countable V]` dropped |
| 1.1 (d) wording | `M = O_X` on `ℙ¹_k` | `H⁰ = k` as `Sheaf.H` of the abelian sheaf, `k` acting by multiplication on `O_X` | consistent | reworded |
| 3.8 status (TBHP) | TwistedBundlesAndHermitianPencils §5.1 on main | its route cites DeligneWeightsAndPurity §§0.12 and 1.7, and Conventions (iv) say weights are a cited theorem | corrected sentence true | reworded |

## Supplier citations of the changed sections

The Needs lines changed in form only; the same sections are cited. The table lists the citations that
are new or reworded in content.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | NeronModelsAndHeightsPartII §1.1 | yes, head of #9835 | yes | (a) fitted polynomials, trace `= −nextCoeff`; the Lean form of (c) |
| 2.3, 3.9 | NeronModelsAndHeightsPartII §1.6 (in the Lean wording of 2.3 (d)) | yes, head of #9835 | yes | existence and uniqueness of the fitted polynomial |
| 3.9 | ResolutionInPositiveCharacteristic §8.1 | yes, main | yes | `ResolutionByProjectiveModifications`, `IsHProjective` (Lean file lines 251–272) |
| every changed Needs line | FunctionFieldLeadingTerms §§1.1, 1.2, 1.3, 1.5, 1.26, 1.27 | yes, head of #9842 | yes | headings at lines 143, 213, 245, 420, 331, 377; 1.26 uses `GaloisField p n` and `finsum` |
| every changed Needs line | AbelianDualityAndLifting §§1.1, 2.4 | yes, head of #9810 | yes | §1.1 clauses (a1), (a2), (b), (g) |
| 3.8 (status) | TwistedBundlesAndHermitianPencils §5.1 | yes, main | yes | uses DeligneWeightsAndPurity §§0.12 and 1.7 |
| 3.8 (status) | DeligneWeightsAndPurity §§0.12, 1.7 | yes, main | yes | purity of `H¹` of a curve |
| 5.12 (d) | HeightsRationalPointsAndObstructions Layer 1, section on the Néron–Tate pairing over a global function field | at the head of #9835 as `### 1.20`; not on main | yes | prose comparison, not a need |
| 5.12 (h) | AbelianDualityAndLifting §1.1, clause (g) | yes, head of #9810 | yes | tangent modules as dual-number points |
| Downstream consumers | FunctionFieldLeadingTermsPartIII §3.10 | board package, head 2301965 | yes | the torus class from twelve classes |

## Maintainer notes

- FunctionFieldLeadingTerms now has content PR #9842, so it is signed on the Needs lines. The section
  check reads it at 6edec2e.
- The Needs lines of 3.8 and 5.12 cite DeligneWeightsAndPurity §4.8 and SchemeAndStackFoundations §2.27 by their layer.
  Once the units are on main, the port can turn them into `DeligneWeightsAndPurity §4.8` and
  `SchemeAndStackFoundations §2.27`. If another adder takes 2.27 first, the unit and these citations
  follow the new id.
- New Lean names others might cite: `incomplete_euler_product`, `sign_on_torus`, `torus`, `pointOver`,
  `IsFittedToCounts`, `IsHProjective`, `ResolutionByProjectiveModifications`. The last four restate
  sibling definitions under this roadmap's namespace. No fully qualified name collides with a roadmap I
  could read.
- No name cited by another roadmap changed. `continuation_of_germ` and `leading_of_germ` keep their names
  and lost only `[Countable V]`.
- Ownership: the restated definitions belong to NeronModelsAndHeightsPartII (§1.1 (a)) and to
  ResolutionInPositiveCharacteristic (Layer 8, §8.1). They are restated only because a Lean file imports
  no other roadmap's; the README cites both owners.

## Beyond the filed text

- `Suggested.lean`: `incomplete_euler_product`, `sign_on_torus`, `torus`, and the restated `pointOver`,
  `IsFittedToCounts`, `IsHProjective` and `ResolutionByProjectiveModifications`.
- 3.9 (c): the per-prime form of the sign given (R₀)_(𝔽_p).
- 2.5 (d) for any index set, no longer only countable ones.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5 (Germ) | 2.5 | same; the general form 2.5 (d), not filed, no longer asks `V` countable |
| §8, status sentence ("TwistedBundlesAndHermitianPencils §5 takes as an input") | 3.8, Status of (b) | reworded: the filed "§5" is the filer's numbering. The citation follows to the section that exists, TwistedBundlesAndHermitianPencils §5.1, which uses DeligneWeightsAndPurity §§0.12 and 1.7 as theorems |
| §9 (b) | 3.9 (b), (c) | same; 3.9 (c), not filed, gains the per-prime clause and the Lean statement |
| §12 (d), (h) | 5.12 (d), (h) | reworded: "ADL §1, Addition 8" follows to the text that now carries it, AbelianDualityAndLifting §1.1, clause (g); the HeightsRationalPointsAndObstructions section is named by its title |
| §14 | 5.14 | reworded: VolumeTransfer is "(which TransferToTheTorus plans)" |
| §3 (c) | 2.3 (c), (d) | same; 2.3 (d), not filed, gains the Lean statement |
