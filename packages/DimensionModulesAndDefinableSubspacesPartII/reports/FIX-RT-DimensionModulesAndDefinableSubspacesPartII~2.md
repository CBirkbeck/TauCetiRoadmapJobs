# FIX-RT-DimensionModulesAndDefinableSubspacesPartII~2

Pass a accepts the roadmap with no finding, one small correction and one format note. Pass b raises one finding (F01, which its summary calls S01, P2), two small corrections and one format note. Its C02 is the same remark as pass a's C01, and one section below settles both. I verified each item against the suppliers at their open heads, the pinned Tau Ceti and the section reader itself. I applied every item except pass b's C01, which asks for nothing that can be done before the base roadmap reaches the roadmap repository. Both reviews' "Possibly out of scope" notes and their "For the human reviewers" sections are for the maintainers and changed nothing. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-DimensionModulesAndDefinableSubspacesPartII~2b/F01 (P2) — applied

Probe: a bare `ContinuousRankLatticesAndFiltrations 99.8` on the Needs line of 10.6 passes the section check; `§99.8` is reported UNRESOLVED. Every citation of ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces now has the sign (20 ids, `Name x.y` → `Name §x.y`): Needs of 10.6, 13.1, 13.2; Dependencies of Layers 10, 12, 13.

## RT-DimensionModulesAndDefinableSubspacesPartII~2a/C01, RT-DimensionModulesAndDefinableSubspacesPartII~2b/C02 (small correction) — applied

Scope, entry RealisationOfMatrixRankFunctionals: "realised here in calculi without least or greatest subspaces" → "realised here in strict complete calculi, which need not have least or greatest subspaces". Witnesses: for columns labelled 1 over 𝔽₂, Ĉ has ⊥ = 0; for the largest label sum (13.5), val U(a) = a is unbounded both ways, so neither exists.

## RT-DimensionModulesAndDefinableSubspacesPartII~2a/N01 (format note) — applied

Under From Tau Ceti, "its subquotients are those of homological algebra" → "its subquotients are quotients of submodules". At the pin, `Submodule.subquotientEquivOfEqTop` and `LinearMap.mapSubquotientEquivOfInjective` (`TauCeti/Algebra/Module/Submodule/Quotient.lean`, lines 94 and 190) are subquotients ↥P ⧸ Q of modules. Neither is a family of subspaces over the arities, so "Nothing" stands.

## RT-DimensionModulesAndDefinableSubspacesPartII~2b/C01 (small correction) — not actionable in this package: the base roadmap is neither on main nor in an open pull request of the roadmap repository, so a signed citation of it blocks the section check

I probed it. Signing one citation (`DimensionModulesAndDefinableSubspaces §3.1`, Needs of 9.1) makes the reader take the name, and it then reports 56 blocking lines `UNRESOLVED: … no roadmap has that name`. So the bare form stays. Every base id cited here exists in the base README. Sign these citations once the base reaches the roadmap repository.

## RT-DimensionModulesAndDefinableSubspacesPartII~2b/N01 (format note) — applied

Check of 12.3: "For the lattices between …" → "For n ≥ 1 and the lattices between …". Last Check of 12.4: "… in 12.1, Checks, have" → "…, the latter for n ≥ 1, have". Same pattern, Layer 12 Examples: "which become" → "which for n ≥ 1 become". At n = 0, m = 0, outside 12.3.

## Checks

**Elaboration.** `lake env lean packages/DimensionModulesAndDefinableSubspacesPartII/Suggested.lean`, run from the content checkout: exit 0. The output is seven `declaration uses 'sorry'` warnings, at lines 271, 321, 334, 367, 437, 457 and 520 (the seven theorems), and no errors. The file is unchanged in this round.

**Binders.** I put `#check @name` for all 26 declarations in a scratch copy of the file and elaborated it once: exit 0, 26 elaborated types, the same seven warnings. Nothing in the Lean file changed and no README statement of a declaration changed, so each type still matches its README statement as in the worker's listing. No binder was lost.

**Dependency check.**

```
depcheck: 56 roadmaps, 194 edges, 0 problem(s)
```

The README before this round gives the same line. The reviews saw 55 roadmaps and 190 edges; the difference comes from main and the merge order moving, not from this edit.

**Needs of the sections.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); RealisationOfMatrixRankFunctionals (#7014 at dda98bc)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edit the second line was the same and the first was absent: with bare citations the reader read none of these suppliers. The check reads `*Needs:*` lines only. A fake `LatticeSystemsWithRealScalingAndPlaces §99.9` in the Dependencies of Layer 12 went unreported, so the signed LatticeSystemsWithRealScalingAndPlaces ids there were checked by hand (table below).

**Sign rule.** `depgraph.sign_problems` returns `[]` for the README alone and also against the README before the edit. `depgraph.sign_notes` returns `[]`.

**Citations** (`roadmaps resolve`): one lead, as before. It is line 31, `DimensionModulesAndDefinableSubspaces §8.1`, in the Conventions prose. The base roadmap is a board package, and §8.1 (labelled formulas) exists in its README.

**Gate failures listed in the brief:** none.

## Supplier citations of the changed lines

Read at the open heads: ContinuousRankLatticesAndFiltrations at 6bd1b31, RealisationOfMatrixRankFunctionals at dda98bc, LatticeSystemsWithRealScalingAndPlaces at 48696c9.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.6 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms: bounded-lattice homomorphisms commuting with tA and t⁻¹B, no module map |
| 10.6 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | measured systems, strictness, completeness; δ complete in a strict complete system |
| 10.6 | ContinuousRankLatticesAndFiltrations §11.6 | yes | yes | completion φ with dense image; universal property with constant c ≥ 0 (c = 1 here) |
| 12.4 (Checks, Layer 12 Dependencies) | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | sub-quotients A/B |
| 12.4 (Checks) | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | log index and shift lattices |
| 12.4 (Checks) | LatticeSystemsWithRealScalingAndPlaces §4.1 | yes | yes | closed systems |
| 12.4 (Checks) | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | scalar conditions: at a prime and trivial |
| 12.4 (Checks) | LatticeSystemsWithRealScalingAndPlaces §9.1 | yes | yes | the reduction to mass 1 |
| 12.4 (Checks) | LatticeSystemsWithRealScalingAndPlaces §9.3 | yes | yes | changes of coefficient ring, (a) 𝔽_P |
| 13.1 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | label-increasing; identity from a′ to a when a′ ≤ a |
| 13.2 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | zero matrix and products are label-increasing |
| 13.1 (Checks, Layer 13 Dependencies) | RealisationOfMatrixRankFunctionals §6.1 | yes | yes | one-sided functionals: (zero), (row), (col), (diag), (tri) |
| 13.1 (Checks) | RealisationOfMatrixRankFunctionals §6.2 | yes | yes | N ≥ 0 and equality in (diag) |

Only the sign changed: every row cites the section it cited before.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Scope: realised in strict complete calculi that need not have ⊥, ⊤ | columns labelled 1 over 𝔽₂; largest label sum over K with T = ℤ; vol = C·#κ | Ĉ = field calculus of 𝔽₂, ⊥₁ = 0 (val 0), ⊤₁ = 𝔽₂ (val 1); val U(a) = a for every a ∈ ℤ, so a ⊥₁ would have val ⊥₁ ≤ a for all a, and dually for ⊤₁; one subspace per arity, both ⊥ and ⊤ | old "without" false on the first and third; new "need not" true, with the second as witness; strict and complete by 13.4(a) | reworded |
| From Tau Ceti: subquotients are quotients of submodules | `Submodule.subquotientEquivOfEqTop` (line 94), `LinearMap.mapSubquotientEquivOfInjective` (line 190) | types `↥P ⧸ comap P.subtype Q ≃ₗ M ⧸ Q` and `↥(B.map f) ⧸ … ≃ₗ ↥B ⧸ …`: module subquotients, no arity family, no value | old clause too narrow; new one exact; "Nothing" kept | reworded |
| Check 12.3: lattices to O/π^n·O, n ≥ 1 | n = 0, 1, 2 | n = 0: one member O^ι, m = 0, outside 12.3 (m > 0), length/n = 0/0; n = 1: m = 1, 𝔞 = π·O, 𝒲_ℓ = subspaces of k^ι, val_ℓ = dim; n = 2: val A − val ⊥ = 2·#ι − length(O^ι/A) = length(A/(π²O)^ι), divided by 2 | n ≥ 1 needed | added |
| Check 12.4: ℤ/4 and lattice subquotients are dimension modules | ℤ/4 above 2·(ℤ/4)^ι (m = 1/2), all subgroups (m = 1), lattices n = 0 and n = 1 | finitely many members; integer distances, so Cauchy sequences are eventually constant; n = 0 gives m = 0, no 𝒲_ℓ | true for n ≥ 1 | added |
| Layer 12 Examples: lattices become submodules of (O/π^n·O)^ι | n = 0, n = 1 | n = 0: (O/O)^ι = 0, but no 𝒲_ℓ since m = 0; n = 1: k^ι | true for n ≥ 1 | added |
| Signed citations (F01) | probes on copies: bare fake id; signed fake id; signed real ids | 0 findings / 1 UNRESOLVED / 0 findings with CRLF and RMRF read at their heads | signed form is checked and resolves | 20 ids signed |
| Signed base citation (~2b/C01) | one base id signed on a copy | 56 UNRESOLVED "no roadmap has that name" | blocks until the base is in the roadmap repository | none |

## For the maintainer

- No declaration name or section id changed, and no citation was retargeted. LogVolumesOfLabelledMatricesAndTheirModels cites §§10.2 and 13.1–13.5 here, and nothing there changes.
- The supplier citations of ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces are now signed. The section check reads the first two at their open heads; a renumbering there will now show as UNRESOLVED. The about 56 citations of DimensionModulesAndDefinableSubspaces stay bare until that roadmap is in the roadmap repository. They should be signed then (see ~2b/C01).
- The round adds no object and no target, so no ownership search against open pull requests was needed beyond confirming the cited sections. No supplier addition was made, and no source was fetched or added.
