# Repair of REV-PKG-LatticeSystemsAtAPlaceAndIntegralStructures (package, round 2)

The review lists one finding (F01, P2), one small correction (C01) and one format note (N01). F01 is applied. C01 is partly wrong: its premise is false, and its correct part is applied, so it has a section. N01 is disputed with gate evidence.

## F01 (P2) — applied

The finding is right. DimensionModulesAndDefinableSubspaces §6.1, in its Checks, states that the normalised field calculi of K^n are dimension modules. Its Conventions define these calculi with the same objects, the same matrix action, the same operations and the value dim_K/n. Its board design, at line 634 of `packages/DimensionModulesAndDefinableSubspaces/design/README.md`, has the claim. So does the package README on the branch `chris-x23/PKG-DimensionModulesAndDefinableSubspaces`, at its red-team head. The supplier comes before this roadmap in the merge order. This roadmap already cites the supplier's Checks elsewhere: §2.1, Checks and §2.4, Checks in 1.1.

Changes in `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md`, §6.5:

- In the set-up sentence, "Let M be the normalised field calculus of K^d over K (…)" now continues "a dimension module over K (DimensionModulesAndDefinableSubspaces §6.1, Checks)".
- (a): "M is a dimension module over K (… §6.1), and L(S) … is an integral structure …" → "L(S) = (lat(S, n))_n = Ψ(F·S) (6.1) is an integral structure of M in P over O."
- Route (a): the proof of (P0)–(P6), strictness and (R1)–(R4) for M is deleted. The route now begins "Each L(S) is a ray by 6.1(a)." The argument for (I1) and the ranks is kept word for word.

Same pattern elsewhere. The cited sections DimensionModulesAndDefinableSubspaces 1.1, 1.2 and 2.1 were used only by the deleted proof of M's axioms, so I updated four more places:

- the *Needs:* line of 6.5 drops those three citations;
- the 6.5 sentence of Layer 6's Dependencies drops them too;
- in `## Exact supplier contracts`, "6.5" leaves the §1.2 and §2.1 entries, and the §6.1 entry becomes "…used in 4.1, 5.1 and 5.2; its Check that the normalised field calculi … are dimension modules, used in 6.5";
- in `## Scope and ownership`, "dimension modules (§6.1)" → "dimension modules, the normalised field calculi among them (§6.1 and its Checks)".

No other section of the README proves or claims that M is a dimension module. 6.2 and 6.4 read the field calculus of V or V̂ over O through Ψ and Φ, and they cite 4.1 for its axioms, not the supplier.

`Suggested.lean`: in `exists_isIntegralStructure_saturatedLattice`, the first conjunct `(normalisedFieldCalculus K (Fin d → K)).IsDimensionModule ∧` is removed. Its docstring now cites DimensionModulesAndDefinableSubspaces 6.1, Checks for M being a dimension module. The binders and the other three conjuncts are unchanged. `normalisedFieldCalculus` stays, because the statement needs it. The supplier's companion Lean file has no such definition: it is not in `Suggested.lean` on the branch `chris-x23/PKG-DimensionModulesAndDefinableSubspaces`.

## C01 (small correction) — applied differently

The premise is false. The review says the two suppliers have no companion Lean files and that "identical bodies" cannot be checked. Accepted board packages keep their `Suggested.lean` on the branch `chris-x23/PKG-<Name>`. Board main has only `design/` for them.

- I read `packages/DimensionModulesAndDefinableSubspaces/Suggested.lean` on `chris-x23/PKG-DimensionModulesAndDefinableSubspaces` (f006b90). The red-team head `chris-x23/FIX-RT-DimensionModulesAndDefinableSubspaces_r1` (524a24a) has the same file; the diff is empty.
- I diffed each declaration body against this package's file. The ten names `matrixAct`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject`, `CalculusData.IsDimensionModule` and `CalculusData.IsBox` are token for token identical.

So the claim of identical bodies stays.

The rest of C01 is right. `CalculusData.IsExactMap` is not declared in the base supplier's file; its body is the one in `DimensionModulesAndDefinableSubspacesPartII`'s file (also identical, `chris-x23/PKG-DimensionModulesAndDefinableSubspacesPartII`). That roadmap comes after this one in the merge order, so the text should not attribute anything to it. Changes:

- README Conventions, Formal statements: "restated with identical bodies: … ; its exact maps are the predicate `CalculusData.IsExactMap`" → "restated with the bodies its companion Lean file gives them: … . The predicate `CalculusData.IsExactMap` states the two conditions of the exact maps of DimensionModulesAndDefinableSubspaces §7.3: equal differences of values and commuting with every relative preimage."
- README contracts, under the DimensionModulesAndDefinableSubspaces heading: "… with identical bodies, and exact maps (§7.3) as the predicate of DimensionModulesAndDefinableSubspacesPartII" → "… with the bodies of the companion Lean file of DimensionModulesAndDefinableSubspaces, and states exact maps by the two conditions of §7.3."
- `Suggested.lean`: the module docstring changes in the same way, and the docstring of `CalculusData.IsExactMap` loses "Restated with the body of DimensionModulesAndDefinableSubspacesPartII."

`DimensionModulesAndDefinableSubspacesPartII` is no longer named anywhere in the package.

## N01 (format note) — disputed

The bare form `DimensionModulesAndDefinableSubspaces 1.2` on the *Needs:* lines and in the Dependencies paragraphs is deliberate. The section gate checks against content main, where DimensionModulesAndDefinableSubspaces does not exist yet: it is a board package before this roadmap in the merge order. Main also lacks ContinuousRankLatticesAndFiltrationsPartIII and LatticeSystemsWithRealScalingAndPlaces, which are open pull requests. A signed citation of such a supplier is reported `UNRESOLVED … no roadmap has that name`, and the package is refused.

Test: I copied the repaired README to scratch and signed only the two DimensionModulesAndDefinableSubspaces citations on the 6.5 *Needs:* line and in the 6.5 Dependencies sentence. Then I ran `gate --sections` on the copy:

```text
UNRESOLVED: …/README.md:616: DimensionModulesAndDefinableSubspaces §6.1: no roadmap has that name
UNRESOLVED: …/README.md:616: DimensionModulesAndDefinableSubspaces §7.3: no roadmap has that name
… (51 further UNRESOLVED lines: every bare citation of the supplier, on the Needs lines and in the Dependencies paragraphs)
sections: 53 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The bare form gives 0 findings (below). The worker's `depgraph.supplier_edges` keeps every supplier edge for the bare form, and `depgraph.sign_problems` is `[]`. The review agrees the bare form is unambiguous, because every item repeats the full supplier name. The signs can be restored once the suppliers reach main.

## Checks

**Elaboration.** `lake env lean packages/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean`, run from the content checkout, exited 0. It printed exactly 10 warnings, all `declaration uses 'sorry'`, and no other message. No Tau Ceti module had to be built.

**Signatures.** I put `#check @name` for all 36 declarations in one scratch file and elaborated it once (exit 0, 36 types printed). I then compared each elaborated type with the one recorded before the repair. Only `exists_isIntegralStructure_saturatedLattice` changed, and only by losing its first conjunct. Its binders are all still present: the DVR, fraction-ring, scalar-tower and full-lattice instances, `NeZero d`, `ho` and `hϖ`. Its type matches README 6.5(a), (b).

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections`):

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Worker file checks** (the package job's check script, run against the README before and after):

- the suppliers are the same four;
- supplier edges are equal;
- `sign_problems` is `[]`;
- `file_problems` is `[]` for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json;
- `package_problems` is `[]`;
- `manifest_text_problems` is `[]`.

`additions.json` stays `{"additions": []}`, and `design/plan.json` has no gaps.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | DimensionModulesAndDefinableSubspaces §6.1 (Checks) | yes | yes | "The normalised field calculi of K^n … are dimension modules"; Conventions define them with val = dim_K/n, n ≥ 1, the M of 6.5 with n = d. |
| 6.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps, used for S ↦ g·S in (d); unchanged. |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| M = normalised field calculus of K^d is a dimension module (now cited, DimensionModulesAndDefinableSubspaces §6.1, Checks) | K = 𝔽₂, d = 2, arity one; arity of size 2; empty arity; unnormalised val = dim | arity one: 0, 1/2 for each of the 3 lines, 1; arity two: val ⊤ = 4/2 = 2 = #ι; empty arity: (K^d)^∅ = 0 has value 0 = #∅; unnormalised: ⊤ in arity one has value 2 ≠ 1, so (R4) fails | the cited fact holds for every d ≥ 1 and is exactly the M of 6.5; `NeZero d` keeps the denominator finrank K (Fin d → K) = d nonzero | cite instead of prove |
| 6.5(a), (I1) | O = ℤ, K = ℚ, R = ℤ₂, d = 1, S = T = ℚ(1,1), t = [[1,1],[1,1]]; O = ℤ[x] with x ↦ 0, t = (x) | tS = ℚ(2,2) ⊆ T; t·ℤ₂(1,1) = ℤ₂(2,2) ⊆ ℤ₂(1,1); t·2ⁿℤ₂² = 2ⁿℤ₂(1,1) ⊆ 2ⁿℤ₂²; for (x): its image is 0 in K and in R (R → F is injective, and the composites agree), and 0 maps lat(S, n) into lat(0, n) = B_n | holds | none |
| 6.5(a), (I2) and rays | d = 1, ι of size 2, S = ℚ(1,1) and S′ = 0; d = 2, F = ℚ₂, arity one, S = ℚ(1,0); empty arity | val lat(S,1) = −length(ℤ₂²/(ℤ₂(1,1)+2ℤ₂²)) = −1 = 1 − 2; val lat(0,1) = −2; difference 1 = dim S − dim 0; d = 2: lat(S,1) = ℤ₂ ⊕ 2ℤ₂, val −1/2 = 1/2 − 1; empty arity: lat = 0 = B_n(∅), val 0 | holds; each L(S) = Ψ(F·S) is a ray by 6.1(a) | route says so explicitly |
| `exists_isIntegralStructure_saturatedLattice`, eventual index | O = ℤ, K = F = ℚ, R = ℤ_(2), d = 1, S = ℚ, t = (2) | lat(tS, n) = ℤ_(2), val 0; t·lat(S, n) + B_n = 2^min(1,n)·ℤ_(2), val −min(1, n); i_n = min(1, n); `lengthIndex`(ℤ_(2), 2ℤ_(2))/1 = 1 = i_n for n ≥ 1; i_0 = 0 ≠ 1 | "∃ N, ∀ n ≥ N" is needed and true with N = 1 | none |
| `CalculusData.IsExactMap` read as DimensionModulesAndDefinableSubspaces §7.3 | identity; A ↦ ϖA on the lattice calculus; reduction modulo ϖ from that §7.2's Checks | identity: both conditions hold; ϖ·: values drop by #ι on both sides, difference kept, and it commutes with preimages; reduction: for A = K, t = (ϖ), B = 0, r(A ∩ t⁻¹B) = 0 but rA ∩ σ(t)⁻¹rB = k | the predicate separates exact maps from reductions | wording only |
| Context of the changed Lean declaration | `#check @` comparison | all binders present after the edit (listed above) | holds | none |

## Notes for the maintainer

- This roadmap no longer claims that normalised field calculi are dimension modules. DimensionModulesAndDefinableSubspaces §6.1 (Checks) owns that fact. No other package cites `exists_isIntegralStructure_saturatedLattice` or §6.5 (searched in `packages/` and on every `chris-x23/PKG-*` branch). No declaration name changed.
- `CalculusData.IsExactMap` has the same body here and in `DimensionModulesAndDefinableSubspacesPartII`'s companion file. When the Lean files are realised, the earlier roadmap's declaration should serve both.
- No source was fetched or needed. `needs-references.toml` was not written. No supplier addition was made.
- Ownership against the open roadmap pull requests is unchanged by this repair: it moves one claim to its existing owner and adds no new construction.
