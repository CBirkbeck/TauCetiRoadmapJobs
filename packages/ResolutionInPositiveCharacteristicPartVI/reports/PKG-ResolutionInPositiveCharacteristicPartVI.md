# PKG-ResolutionInPositiveCharacteristicPartVI — package report

Package of the accepted design (REV-DESIGN~2: accepted, 0 findings; notes C01–C03 and N01 applied).
Files written: `packages/ResolutionInPositiveCharacteristicPartVI/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.AG"`, `core = true`, as LocalUniformization and the other parts of
this roadmap), `sources.toml` (two `cited_for` fields and a `version_note`), `additions.json` and
six units under `additions/`. `design/plan.json` is unchanged: no `gaps` entry turned out to be
stated already.

The README keeps every layer, section id (1.1–10.4), statement, Check and worked example of the
design. Changes: the review notes below; the six planned supplier sections written as units and
cited by their ids; the citations of ResolutionInPositiveCharacteristicPartIV moved off the
*Needs:* lines (below); a Conventions bullet on the companion Lean file; Lean names in 3.1, 4.2,
4.3 and 5.4; shorter supplier contracts for the six added sections (their full statements, routes
and Checks are now the units).

## Headline theorems

The five statements that ResolutionInPositiveCharacteristicPartVII uses, and the frame-ratio
theorem 4.2 behind two of them:

| headline | README | Lean |
|---|---|---|
| integral frame ratios over a relatively separably closed subfield | 4.2 | stated: `norm_frame_ratio_le_one` |
| a frame gap excludes strictly decreasing chains of subfields | 4.3 | stated: `not_strictAnti_of_frame_gap` |
| algebraic frames with integral ratio | 5.4(a) | stated: `exists_algebraic_frame` |
| algebraic frames over an algebraically closed field | 5.4(b) | stated: `exists_algebraic_frame_of_isAlgClosed` |
| the factorisation of a transported frame | 8.4 | not statable: needs motions `D → B(D)` with trivial reduction and coefficientwise reduction of bounded series (ResolutionInPositiveCharacteristicPartIV §§2.1, 2.2), and twisted maps of additive substitutions on bounded series with their polynomial rings (6.1, 6.2); none is at the pins, and the twisted map on `B(D)` is a construction whose boundedness is itself a README statement |
| wound reduction of the data of Cartier data | 10.3 | not statable: needs defect fields, complete coordinate bases, Cartier data and the Plücker frame action (ResolutionInPositiveCharacteristicPartIV §§7.1, 8.1, 8.3) |
| the frame ratio criterion | 10.4 | not statable: the carriers of 10.3 and of 8.4 |

To state 4.2, 4.3 and 5.4, the file restates PartIV's notions under names of this roadmap, as the
ResolutionInPositiveCharacteristicPartV package did for its suppliers ("a roadmap file cannot import
another"). These are `frameNorm` (PartIV §1.2), `pSum`, `IsPSpanning`, `IsPBasisOfDistortionLE`
and `IsOrthonormalPBasis` (PartIV §3.1 with DerivedDeRhamCohomology §0.23), `FrameAction` (§5.1),
and `FrameAction.WoundStabilizer` and `FrameAction.WoundReduction` (§5.2). It also defines
`HasSeparatedBranches` (README 3.1). Each has a real body on pinned carriers: Tau Ceti's
`TauCeti.upperUnitriangularGroup`, `TauCeti.UpperUnitriangularGroup.map`,
`Subring.unitClosedBall` and `TauCeti.unitBallIdeal`, plus Mathlib's `Polynomial`, `Subfield` and
`IsComplete`. Three choices made at the pins:

- p-sums run over exponents `κ → Fin p` of a finite family.
- p-spanning and distortion are taken relative to a `Subfield` of the ambient normed field, because
  `CharP` is not an instance on a subfield (probe: `failed to synthesize CharP (↥D) p`). For the
  same reason an orthonormal p-basis is "norm 1, p-spanning, distortion 1", which is equivalent to
  PartIV's "p-basis of norm-1 elements with distortion 1" by PartIV §3.1(b).
- `‖g′/g‖ ≤ 1` is `frameNorm (g' * g⁻¹) ≤ 1`.

## Elaboration

`lake env lean packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean`, run from the
content checkout, gives exactly 4 warnings, `declaration uses 'sorry'` at lines 172, 196, 223 and
244, and no other message. The imports are the five modules `#min_imports` proposed in normalised
form: `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.FieldTheory.IsAlgClosed.Basic`,
`TauCeti.Analysis.Normed.Ring.UnitBall`,
`TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperUnitriangular.Basic` and
`TauCeti.Topology.MetricSpace.SphericallyComplete`. There is no `set_option`, no sorry'd data and
no `lemma`.

`#check @name` pass: I put all 13 declarations in one scratch file, elaborated it once, and compared
each elaborated type with its README statement. Every hypothesis is in the declaration's own
signature: there are no section `variable`s apart from those of the `pSum` block, and each
`#check` shows them bound. The comparison led to two README edits:

- 4.2 now names the frame action `U`. This is the review's C03, which the Lean signature needs too.
- 4.3 now says that the Lean statement takes `H` and the `C_i` as subfields of `D`. This is
  equivalent to the README's "subfields of `Z` with `H ⊆ C_i ⊆ D`".

## Review notes applied

- **C01.** `sources.toml`, Stacks `cited_for`: "SchemeAndStackFoundations §0.32, the section this
  roadmap adds to Layer 0 …" in place of §0.35. OAI26lib `cited_for` now names README 1.1–10.4 and
  the five statements by README id, with a short `version_note`. `sources check`: 0 problems. The
  note's "five supplier additions" did not appear in the manifest (its second item counts the five
  owed statements, which is right); there is no addition count left in it.
- **C02.** Ids taken from main as it is now. I confirmed that main at the resolve index (c9a65af)
  has the same six supplier READMEs as the checkout (ef64191). ProfiniteCohomologyPartII Layer 1
  ends at §1.6, AdicSpacesPartII Layer R0 at §R0.22, TropicalAndBerkovichArithmetic Layer 0 at
  §0.32, SchemeAndStackFoundations Layer 0 at §0.31, DefectOfValuedFields Layer 4 at §4.1 and
  DerivedDeRhamCohomology Layer 0 at §0.26. The new ids are §1.7, §R0.23, §0.33, §0.32, §4.2 and
  §0.27, none of them mentioned in its supplier. In DefectOfValuedFields, "Proposition 4.2",
  "K10a, opening of §4.2" and "CKR §§4.3–4.4" follow source keys, so §4.2 is not skipped. Open pull
  requests add other sections under §R0.23 (#4629), §0.32 (five revisions) and §0.27 (the pull
  request of ResolutionInPositiveCharacteristicPartV, #7897): the second to merge renumbers.
  ResolutionInPositiveCharacteristicPartV is earlier in the merge order, so this package's
  DerivedDeRhamCohomology section will likely become §0.28 at the port. ResolutionInPositiveCharacteristicPartII's unaccepted design also plans a §0.28 there.
- **C03.** 4.2 now has "`U` a frame action of `U_n` on `ι`-tuples with `ι` finite; `y ∈ H^ι`; …
  of wound reduction for `U`".
- **N01.** Every "read in full", "(read)", "taken by statement", "the top level read in full" and
  "the inductions read" is gone. Status lines now say which steps are complete and which are
  outlines: 4.3 "the steps that repeat 4.1 and 4.2 rest on those sections (T2), and the other steps
  are complete"; 6.2(c) "the coefficientwise lift being an outline"; 7.4 "the semilinear projection
  of step 1 is an outline"; 8.4 "the top-level steps are complete given 5.4 and 8.3"; 9.1(a) "the
  inductions complete, the tube lemmas outlined"; 10.1 "complete given 9.2 and
  ResolutionInPositiveCharacteristicPartIV §7.3"; 10.2 "complete given 10.1". The
  T1/T2/source-form statuses are those filed. The Conventions sentence "it is read as text, and
  nothing in it was built" became "it is cited as a text".

## ResolutionInPositiveCharacteristicPartIV on the Needs lines (departure from the sign rule)

PartIV is in the merge order (line 520, just above this roadmap) as an accepted board design, with
no package, no content pull request and no folder on main. With its citations signed on the *Needs:*
lines, the section check gives 60 `UNRESOLVED … no roadmap has that name`. I re-ran it on the design
README this round: `sections: 60 finding(s)`. Following the form that cleared this for
SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartIII:

- The PartIV items were dropped from the 23 *Needs:* lines that had them; every such line keeps
  other prerequisites.
- Each layer's `### Dependencies` paragraph names, per section and signed, the PartIV sections that
  section uses. I compared them mechanically with the design's *Needs:* lines, and added the one
  missing item, 3.2 → PartIV §1.2.
- A Conventions bullet ("Needs lines and Dependencies") says where these citations stand.

Result: 0 section findings. `depgraph.supplier_edges` gives the same 13 suppliers for the design and
the package, PartIV among them (11 Dependencies lines), with no consumer edge, and `sign_problems` is
`[]`. The signs should go back on the *Needs:* lines once PartIV has a content pull request or is on
main. The six added sections are cited on *Needs:* lines by their supplier's layer and title (the
section check applies no addition), and by id everywhere else.

## Supplier additions

| slug | supplier, layer | id | Lean |
|---|---|---|---|
| pcii-superdiagonal-quotients | ProfiniteCohomologyPartII, Layer 1 | §1.7 | none: its Suggested.lean signs only §1.6 in Layer 1 |
| asii-product-seminorm-any-field | AdicSpacesPartII, Layer R0 | §R0.23 | none: §§R0.5, R0.21, R0.22 (the tensor and late sections) are unsigned, and R0.22 says "README target" |
| tba-nonarchimedean-pushouts | TropicalAndBerkovichArithmetic, Layer 0 | §0.33 | none: its Suggested.lean states five headlines only |
| ssf-idempotents-tensor-products | SchemeAndStackFoundations, Layer 0 | §0.32 | none: Layer 0 signs 9 of its 35 sections, not §§0.11–0.19, 0.22, 0.24–0.31 |
| dvf-separably-closed-subfields | DefectOfValuedFields, Layer 4 | §4.2 | none: no Layer 4 declaration in its file |
| ddr-pbasis-lifting-prank | DerivedDeRhamCohomology, Layer 0 | §0.27 | none: its file signs only §0.23 in Layer 0 (the "Lean:" names of §§0.24, 0.26 are not in it) |

Each unit takes the form of its layer's last unit:

- ProfiniteCohomologyPartII: a `###` heading with *Needs:* directly under the paragraph.
- AdicSpacesPartII: a lower-case heading, a bold label with a kebab slug, *Proof sketch.* and
  *Needs:*.
- TropicalAndBerkovichArithmetic: "Prove *…*", "For the proof", a link-style *Needs:*.
- SchemeAndStackFoundations: "Prove *…*" with italic proposed names, `**Checks.**` followed directly
  by the list.
- DefectOfValuedFields: a "Route:" paragraph.
- DerivedDeRhamCohomology: a statement list and a "Route:" paragraph.

No unit has a record line or an OAI26lib citation (the suppliers' References lack it). The units
cite only supplier sections, Mathlib, Tau Ceti, and Stacks at the tags this README and
SchemeAndStackFoundations already give.

`additions.package_problems`, `apply_package` and `supplier_addition` (one call per supplier) all
return `[]`.

Changes from the design's planned texts:

- AdicSpacesPartII §R0.23(b): ultrametricity of the product seminorm is cited to Tau Ceti
  (`TauCeti.Huber.BanachModule.isNonarchimedean_productSeminorm`, which holds over every commutative
  ring), so (b) asks only the cross norm. Its `≤` half is
  `TauCeti.Huber.BanachModule.productSeminorm_tmul_le`, and the case `‖v‖ = 0` is handled.
- ProfiniteCohomologyPartII §1.7: `d = 2` is now named in the first Check, which also shows `G₃(½ℤ)`
  is not closed under products, and a third Check covers `S = R` and `S = 0`.
- TropicalAndBerkovichArithmetic §0.33: the design's Check "`A = B = C` gives the separated
  completion of `A`" holds only for ultrametric `A`. It is restricted to that case, and the case
  `A = ℤ` with the usual absolute value is added, where `|n|_π = 1` for `n ≠ 0` and `P` is `ℤ`
  trivially normed, unlike the ℓ¹ pushout of §0.16.
- DefectOfValuedFields §4.2: the Check "`√(1 + p) ∈ ℚ_p ∖ ℚ` for `p` odd" is false at `p = 3`
  (`√4 = 2`). It is replaced by `1 + p²`, a square in `ℚ_p` by Hensel's lemma and not in `ℚ`, since
  `p² < 1 + p² < (p + 1)²`. The third Check's title "Henselian, not complete" now reads "Complete,
  not henselian".
- SchemeAndStackFoundations §0.32: the factors `S′_i` are said to be nonzero, which applying (c) to
  them needs.

## Duplication sweep and removals

Searched by object at the pins and with `roadmaps grep` (main and the open heads):

- Idempotents of `S ⊗_K T` inside `S_s ⊗ T`, and geometric connectedness from separable closedness:
  no match. Mathlib has `AlgebraicGeometry.GeometricallyConnected` (the notion only); Tau Ceti has
  only the algebraically closed case, `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one`.
- Nonarchimedean contractive pushouts; relatively separably closed subfields of henselian fields;
  multiplicatively closed subgroups in unitriangular quotients; lifting along a p-basis; a cross
  norm over an arbitrary nonarchimedean field: no match. The "projection lemma" hits
  (DiamondSixOperations, DiophantineApproximationAndTranscendence,
  LowRankRandomizedAndTensorApproximation, Modality) are other statements.
- DerivedDeRhamCohomology §0.27 at the head of #7897 (from ResolutionInPositiveCharacteristicPartV)
  states formal smoothness over a perfect ring: existence of square-zero lifts for rings. It does
  not give uniqueness with prescribed values on the p-basis, kernels killed by Frobenius, nilpotent
  or complete kernels, or the p-rank in extensions, so it is not a duplicate.
- Tau Ceti `ProductSeminorm.lean`: `isNonarchimedean_productSeminorm` (any commutative ring),
  `productSeminorm_tmul_le`, and `productSeminorm_tmul` / `productSeminorm_eq_zero_iff` (section
  `CompleteField`: `NontriviallyNormedField L`, `CompleteSpace L`).

Removals:

1. In the AdicSpacesPartII addition, the ultrametricity half of (b), which Tau Ceti states, is now
   cited.
2. The full statements, routes and Checks of the six additions no longer stand in `## Exact
   supplier contracts`: they are the units. The contracts describe what is used, by id.
3. The Downstream-consumers bullet "ResolutionInPositiveCharacteristicPartIV names this roadmap in
   prose" is gone: PartIV is a supplier, not a consumer. So is the clause on
   ResolutionInPositiveCharacteristicPartVII's comparison of its DefectOfValuedFields section, which
   I could not check.

No `gaps` entry was dropped, and no section of this roadmap was deleted.

Ownership against open pull requests was checked through `roadmaps grep` / `roadmaps show` (index
of 2026-12-25T20:00:13Z): MetricUltraproductsOfNormedRings (#7675), DerivedDeRhamCohomology at
#7897, and the six additions' objects above. The overlaps file lists no pull request that changes
this roadmap or drops a cited id. No Lean declaration here has the qualified name of a declaration
in a roadmap I can read: the namespace is `TauCetiRoadmap.ResolutionInPositiveCharacteristicPartVI`.

## Notions moved down from later roadmaps

None. The PartIV notions in `Suggested.lean` are restatements of an earlier supplier's definitions,
made only so the headlines can be stated; the README cites them to PartIV and does not plan them.

## What the README could not support

- 8.4, 10.3 and 10.4 in Lean (above).
- The PartIV citations on the *Needs:* lines (above).
- The exact ids of the six added sections on the *Needs:* lines: the section check applies no
  addition, so they are cited there by layer and title.

## Adversarial pass

Statements written or changed in this package:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `frameNorm` | `n = 0, 1`; `U_3(ℚ_p)` with `g₀₁ = p⁻¹`, `g₁₂ = 1`, `g₀₂ = p⁻³`; `e₀₁(p⁻¹)e₁₂(p⁻¹)` | empty supremum `0`, `max 1 0 = 1`; `max(1, p, 1, (p³)^(1/2)) = p^(3/2)`; corner `p⁻²`: `max(p, p, p) = p`, while the largest entry norm (wrong model) is `p²` | matches PartIV §1.2 and its Checks | none |
| `pSum`, `IsPSpanning` | `(t)` in `𝔽_p(t)`; `(t^p)` | `a = Σ_e c_e^p t^e` for every `a`; with `t^p` every p-sum lies in `K^p ≠ K` | spans; does not | none |
| `IsPBasisOfDistortionLE` | `(t)` and `(1 + t)` in `𝔽_p((t))`, `‖t‖ = 1/2`; the family `(0)` | `(t)`: term norms in distinct cosets `2^(−e)·2^(pℤ)`, `a = 1`; `(1 + t)`: `c₀ = 1`, `c₁ = −1` gives `‖−t‖ = 1/2` against a term of norm `1`, so `a ≥ 2`; `(0)`: excluded by `x_i ≠ 0` | holds, fails for `a < 2`, excluded (PartIV §3.1 Checks) | nonzero members put in the definition |
| `IsOrthonormalPBasis` | `(s)` in `𝔽_p(s)((t^ℝ))`; `(t)` in `𝔽_p((t))`; empty family | `‖s‖ = 1`, distortion `1`; `‖t‖ = 1/2 ≠ 1`; empty family: one exponent, p-sums are `c^p`, so orthonormal exactly when the field is perfect | holds; fails; matches 9.1's Check | none |
| `FrameAction` | standard action of `U_n` on `Rⁿ`, rank `n − 1 − i`; rank `i`; trivial action | `(g·x)_i − x_i = Σ_(j>i) g_ij x_j`, lower ranks only; with rank `i`, `(g·x)₀ − x₀ = g₀₁x₁` uses a higher rank; trivial action: difference `0` | action; not triangular; action | none |
| `FrameAction.WoundStabilizer` | standard `U_2` on a field, `x = (x₀, x₁)`; trivial action, `n = 2` | `e₀₁(a)·x = (x₀ + a x₁, x₁)` with `a(0) = 0`: fixed only for `a = 0` when `x₁ ≠ 0`; `e₀₁(X)` fixes `(x₀, 0)` and everything under the trivial action | wound exactly when `x₁ ≠ 0`; never for trivial `n ≥ 2` | none |
| `FrameAction.WoundReduction` | `ℚ_p`, standard `U_2`: `(0, p)`, `(0, 1)`, `(0, p⁻¹)` | residues `(0, 0)` (not wound), `(0, 1)` (wound); `‖p⁻¹‖ = p > 1` not integral | fails, holds, fails (PartIV §5.2 Checks) | none |
| `HasSeparatedBranches` | `ℚ_p(√p)/ℚ_p`, `p` odd: `e₀₁(1/√p)`, `e₀₁(√p)`; `C = D` | `‖e₀₁(2/√p)‖ = p^(1/2)`: separated iff `Δ ≤ p^(1/2)`; `‖e₀₁(2√p)‖ = max(1, p^(−1/2)) = 1 < Δ`: not separated for `Δ > 1`; `C = D` forces `σ = τ` | matches 3.1's Checks | none |
| `norm_frame_ratio_le_one` (4.2) | `H = M`; `n ≤ 1`; context | `f = f′`, ratio `1`, `frameNorm 1 = 1 ≤ 1`; `U_0`, `U_1` trivial; `#check` shows every hypothesis bound | holds; README and Lean agree after C03 | README names `U` |
| `not_strictAnti_of_frame_gap` (4.3) | `n ≤ 1` | every ratio is `1 < Δ`, so separation over `C_i` forces `[D : C_i]` embeddings to agree, `C_i = D`, a constant chain | consistent with the README Check | README says `H`, `C_i` ⊆ `D` |
| `exists_algebraic_frame` (5.4(a)) | entries of `g` algebraic over `H` | `g′ = g`, `frameNorm (g g⁻¹) = 1` | holds | none |
| `exists_algebraic_frame_of_isAlgClosed` (5.4(b)) | the same; `H = M` | `g′ = g`; every element algebraic over `M` | holds | none |
| ProfiniteCohomologyPartII §1.7 | `S = ½ℤ`, `d = 2`, `g = h = e₀₁(½)e₁₂(½)`; `S = 2ℤ`; `S = R`; `S = 0`, `d = 1` | `g₀₂ = ¼`, `(gh)₀₂ = ¾`, `(gh)₀₂ − g₀₂ − h₀₂ = ¼ ∉ ½ℤ`; `12 − 8 = 4 ∈ 2ℤ`; quotients `0`; adjacent map with kernel `U¹` | closure needed; holds; trivial; = 1.3 | Checks completed |
| AdicSpacesPartII §R0.23 | the map `u ↦ u − λ(u)λ(v_j)⁻¹v_j`; `ℚ ⊆ ℚ_p`, `z = a⊗1 − 1⊗a`; `𝔽_p` trivially valued, `‖x‖ = 2` | `‖Tv_i‖ ≤ max(‖v_i‖, abs(λ(v_i))·‖v_j‖/abs(λ(v_j))) ≤ ‖v_i‖` by minimality; `z = (a − a_m)⊗1 − 1⊗(a − a_m)`, `|z|_π ≤ |a − a_m|_p → 0`, `z ≠ 0`; `|1⊗1|_π = 4 = 2·2` | (a), (b) hold; completeness needed in (d) | ultrametricity cited to Tau Ceti |
| TropicalAndBerkovichArithmetic §0.33 | `A = B = C` ultrametric; `A = B = C = ℤ` usual; diagonal `K → K × K` | `|a|_π ≤ |a|·|1| ≤ |a| ≤ max |b_i|·|c_i|`, so equal; `n = Σ ±1⊗1`, `|n|_π = 1` for `n ≠ 0`; the projections agree on the diagonal and differ | first Check needed "ultrametric" | Check corrected and extended |
| SchemeAndStackFoundations §0.32 | `ℚ(i) ⊗_ℚ ℚ(i)`; `K(t^(1/p))`; `S = 0` | `e² = (1⊗1 − 2i⊗i + 1⊗1)/4 = e`, `e ≠ 1⊗t`; `S ⊗ S ≅ S[X]/((X − t^(1/p))^p)` local; `Spec 0 = ∅` not connected (Stacks Definition 10.48.3, Stacks line 5440) | holds | `S′_i ≠ 0` named |
| DefectOfValuedFields §4.2 | `ℚ_p ∩ ℚ̄`; `ℚ ⊆ ℚ_p` with `√(1 + p)` at `p = 3`; `1 + p²`; `ℚ((t))` composite | henselization `ℚ^h`, closure `ℚ_p`; `√4 = 2 ∈ ℚ`, so the design's witness fails; `p² < 1 + p² < (p+1)²`, residue `1` a square, `p` odd | statement holds; a Check was false | Check replaced |
| DerivedDeRhamCohomology §0.27 | `𝔽_p(t)`, `S = K[ε]/(ε²)`, `y = t + ε`; `S = K × K`; `L = K(t^(1/p))`; nilpotent tower | `c ↦ c + c′ε`, `t^p ↦ t^p = (t + ε)^p`; no `g` (second component kills `t`); `[L : L^p] = p`, `t ∈ L^p`; `(J^(p^k))^p ⊆ J^(p^(k+1))` | holds | none |
| 4.2 statement (C03) | the Lean signature | `U.WoundReduction (U.act g y)` needs `U` | README matched to Lean | done |

## Checks run

Dependency check:

```text
depcheck: 138 roadmaps, 685 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch clone of the content repository, with the package folder and the six units
applied to their suppliers:

```text
gate ResolutionInPositiveCharacteristicPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The content checkout was left clean (`git status --short` empty). `roadmaps resolve` gives three
leads, all expected: ResolutionInPositiveCharacteristicPartIV §1.1 (a board design only), and
ProfiniteCohomologyPartII §1.7 and TropicalAndBerkovichArithmetic §0.33 (this package's additions).
No Lean name is unresolved.

Supplier citations checked against what each supplier now says:

- PartIV: the 18 ids (§§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4–5.6, 7.1, 7.3, 8.1,
  8.3) and the clauses used (§1.2(c), §2.1(a),(b), §3.2(a), §3.5(b)–(d), §5.1(a), §5.2(c),
  §5.5(b), §5.6(a),(b), §7.1(b), §8.3(ii)) at the accepted design on board main. §§5.5 and 5.6
  were re-read in full.
- MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 at #7675.
- On main: TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.11–0.16, 0.15a, 0.25;
  PadicDifferentialEquationsAndRigidCohomology §RD.0.33; RestrictedPowerSeries §§0.1, 1.1;
  AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5, 1.6; ClassicalArithmeticCompletion §2.10;
  PadicFunctionalAnalysis §§1.3, 2.2, 2.4; DerivedDeRhamCohomology §0.23; DefectOfValuedFields
  §§2.3, 4.1; AdicSpacesPartII §§R0.5, R0.18; ProfiniteCohomologyPartII §§1.1–1.3;
  LocalFieldsRamificationPartII §4.1 and GroupSchemesOverABase §4.7 (comparisons).

## Sources

No new key and no `needs-references.toml`. References: OAI26lib and Stacks. The statements new with
OAI26lib (no refereed source states them) are those of Layers 3–10 and the successive approximation
of 1.2. The rest are cited to Mathlib, Tau Ceti or supplier sections:

- the classical facts the routes use: Lucas, Artin–Rees, the uniqueness of spectral norms,
  Krasner's lemma, completed algebraic closures;
- 1.1 and the six added sections, which are general forms of supplier material.

## Filed text

| filed section | where | carried |
|---|---|---|
| Scope, statuses, conventions, notation | Summary; Conventions | reworded; statuses T1/T2/source form as filed, wording of "read" annotations changed (N01) |
| Owned elsewhere | Scope and ownership; supplier contracts | moved; MUNR's filed §§3, 4, 8 → §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5; PartIV's filed ids → its design ids (design report table) |
| §1 (definitions, (i)) | 1.1 | reworded |
| §1(ii) | 1.2 | same |
| §1 Needs: addition to PCII §1.3 | ProfiniteCohomologyPartII §1.7 (unit) | moved: new section at the end of Layer 1 |
| §2(i) | cited: AdicSpacesPartII §§R0.5, R0.18, R0.23 and Tau Ceti `TauCeti.Huber.BanachModule.isNonarchimedean_productSeminorm` | cited; ultrametricity is Tau Ceti's over every ring, the cross norm and the isometry over every nonarchimedean field are §R0.23 |
| §2(ii) | cited: TropicalAndBerkovichArithmetic §§0.16, 0.33 | cited |
| §2(iii) | 2.1; cited: TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.25 | reworded, seminormed as filed |
| §2(iv), first clause | 2.2, with SchemeAndStackFoundations §0.32 (unit) | reworded |
| §2(iv), second clause | 2.3 | same |
| §2 Needs: additions to ASII §R0.18, TBA §0.16, SSF §0.7 | AdicSpacesPartII §R0.23, TropicalAndBerkovichArithmetic §0.33, SchemeAndStackFoundations §0.32 (units) | moved: new sections at the ends of those layers |
| §3 | 3.1, 3.2, 3.3 | reworded |
| §4 | 4.1, 4.2 | reworded; "Part II's addition to DerivedDeRhamCohomology §0.23 (d)" carried as DerivedDeRhamCohomology §0.27(a) (unit), as a supplier gap is recorded: ResolutionInPositiveCharacteristicPartII is not consumable |
| §5 | 4.3 | same |
| §6 | 5.1, 5.2 | reworded |
| §7(i) | 5.3 | same |
| §7(ii), (iii) | 5.4(a), (b) | same; "Part II's addition (f)" carried as DerivedDeRhamCohomology §0.27(c), step 1 of the route kept |
| §7 Needs: DVF §4.1 and an addition there | DefectOfValuedFields §4.1 and §4.2 (unit) | moved |
| §8 | 6.1, 6.2 | reworded |
| §9 | 7.1, 7.2, 7.3 | reworded |
| §10 | 7.4, 7.5 | same |
| §11 | 8.1, 8.2, 8.3 | reworded |
| §12 | 8.4 | same |
| §13 | 9.1(a), 9.1(b), 9.2, 9.3 | reworded; "Part II's addition (d)" carried as DerivedDeRhamCohomology §0.27(a) |
| §14 | 10.1, 10.2 | reworded; filed "Cartier frame" is Cartier data |
| §15 | 10.3 | same |
| §16 | 10.4 | same |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded; DivisorClassesOnSurfacesOverFiniteFields named, now an open pull request, later in the merge order (no supplier edge: checked with `supplier_edges`) |

## Beyond the filed text

- The companion Lean file, with the 13 declarations above.
- The six supplier sections written as units, with routes and Checks, including the corrected and
  added Checks listed under Supplier additions.
- The Conventions bullets on the Needs lines and on the formal statements.
- Everything the design added (ten layers, 9.1(b), the DerivedDeRhamCohomology section in field
  generality, the Checks), unchanged.

## Doubts about the filed text

- None new on the truth of a filed statement.
- The false Check found here was the design's witness for the DefectOfValuedFields addition, not a
  filed statement. The filed text of that addition has no example.

## Untrusted text

No passage of the files, reviews or pages read asked for any action outside this job.
