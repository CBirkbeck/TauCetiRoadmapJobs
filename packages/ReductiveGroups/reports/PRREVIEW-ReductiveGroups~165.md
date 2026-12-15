# Review of ReductiveGroups (pull request #6303 at 6be1d50)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines added since `98088af`, and a check of the pull request's title and description against this head. The addition is the subsection `### From TauCetiRoadmap.ArithmeticDynamics` under Exact supplier contracts, which the previous review asked for. Each of its sentences agrees with ArithmeticDynamics §§5.36a–5.36b at this head and with Layer 7d: we recomputed that the piece map of Layer 7d is well defined on the balanced product with the actions the contract names, and the count for `GL₂`. There is no finding. Accepted, with four small corrections and no format notes, none blocking: one on the description, three carried over on untouched text. Nothing is left for a human to decide.

## C01 — The description does not say that ReductiveGroups gains a supplier contract for ArithmeticDynamics

The description's sentence on this roadmap reads "ReductiveGroups Layer 7d uses the product `X ×_H Y` of bisets without a definition and now needs ArithmeticDynamics §§5.36a and 5.36b". It is true, but this head also adds a subsection `### From TauCetiRoadmap.ArithmeticDynamics` to Exact supplier contracts (README lines 1242–1252), the only heading the pull request adds to the folder; the description's bullet on FactorRigidity, beside it, does name its added contract row. The text that would be right: "…and now needs ArithmeticDynamics §§5.36a and 5.36b, with a contract for them under Exact supplier contracts, which need only Mathlib…".

## C02 — Untouched text: the supplier contracts (lines 398–405), the Layer 5 item on radical descent (lines 2528–2531) and 9D.9 (lines 5786–5790) understate two pinned theorems

An implementer would read two pinned theorems as results over algebraically closed fields only, and would treat as open a comparison the library already proves. The README describes `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` as "equality over an algebraically closed field" and `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` as reductivity over an algebraically closed field ("Over k̄", line 2528), then asks to prove both over a perfect field; line 404 adds that the module "states that equality of the two notions over perfect fields is not proved there".

At the pinned Tau Ceti both theorems take `[PerfectField k]` (`Algebra/AlgebraicGroup/PseudoReductive/Basic.lean`). The repair is to write "over a perfect field" in these places, delete the sentence at lines 404–405, and name the two theorems in the perfect-field targets at line 2531 and in 9D.9.

## C03 — Untouched text: several targets of Layer 5 and 9D.9 are proved at the pinned Tau Ceti and name no declaration

An implementer reading these items would set out to prove statements the pinned library already has:

- the radical commutes with separable algebraic extensions (Layer 5, radical descent): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` (`Unipotent/Radical/Descent.lean`, under `[Algebra.IsSeparable k K]`);
- the derived-series comparison (lines 2503–2506): `TauCeti.geometricallySolvablePointsCommHopfAlgProperty.iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` (`Solvable/Derived/Series.lean`);
- `G_u` commutes with extension of `k` once `G/G_u` is a torus (line 2512): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal_of_torus` (`Unipotent/Radical/Torus/Quotient.lean`);
- `G = G_u ⋊ T` over `k̄` (line 2509): `isIso_productMapOfNormal_unipotentRadical_of_torus` (`Unipotent/Radical/Torus/Complement.lean`), which does not give the conjugacy clause of Milne 16.33(d);
- the separable base change of pseudo-reductivity in 9D.9 (lines 5792–5794): `TauCeti.pseudoReductiveCommHopfAlgProperty.baseChange_iff` (`PseudoReductive/BaseChange.lean`).

These items are the roadmap's own record, so each statement stays. The change is an `*In Tau Ceti:*` line naming the declaration on each, with the case that is pinned where it is narrower than the item.

## C04 — Untouched text: Layer 6 (line 2677) cites "Milne, §19.a, p. 400", but page 400 lies in §19.b

A reader who looks in §19.a (printed pp. 397–399) does not find the passage. §19.b, "Reductive groups", opens on p. 399, and p. 400 lies inside it. The smallest change: "Milne, §19.b, p. 400".

## Previous findings

The previous review, of `98088af`, had no finding. Its small corrections:

- C01 — repaired: "### From TauCetiRoadmap.ArithmeticDynamics … Section 5.36a supplies `(G, H)`-bisets for any two groups … Section 5.36b supplies the balanced product … The linearization … is a target of Layer 7d." (lines 1242–1252); no new problem.
- C02 — not repaired: lines 398, 402 and 404–405 read as before. Written again as C02.
- C03 — not repaired: none of the five declaration names occurs in the README. Written again as C03.
- C04 — not repaired: "Milne, §19.a, p. 400" at line 2677. Written again as C04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract: each piece of Layer 7d's Mackey biset is a product over `(L∩xMx⁻¹)^F` in the sense of §5.36b | `X = L^F/(L∩xVx⁻¹)^F`, `Y = (U∩xMx⁻¹)^F\(xMx⁻¹)^F`, `h ∈ H`; map `(l, m′) ↦ U^F·l·m′·x·V^F` | `(l·h, m′)` and `(l, h·m′)` both give `U^F·lhm′x·V^F`; `l·v′·m′x = l·m′x·(x⁻¹m′⁻¹v′m′x)`, last factor in `V`; `l·u′·m′ = (lu′l⁻¹)·lm′`, first factor in `U` | well defined on the quotient of §5.36b | none |
| Contract: `M^F` acts on the right through `m ↦ xmx⁻¹` | restriction of §5.36a along `M^F → (xMx⁻¹)^F`, `x` an `F`-fixed point | `(l, m′·xmx⁻¹) ↦ U^F·l·m′·x·m·V^F`, and `m` normalizes `V`: the map is right `M^F`-equivariant; Layer 7d has `m′ ↦ m′·xmx⁻¹` | agrees | none |
| Contract and Layer 7d, count | `GL₂(𝔽_q)`, `L = M = T`, `P = Q = B`, `x = 1, w`; `q = 2, 3` | each piece `T^F ⊗_{T^F} T^F ≅ T^F`, `(q−1)²` points; `U^F\G^F/U^F = T^F ⊔ T^F·w`, `2(q−1)²`; `q = 2`: 2 = 2; `q = 3`: 8 = 8 | holds | none |
| Contract: §5.36b's relation and structure | `(b·h, c) ∼ (b, h·c)`; regular `S₃` | `S₃ ⊗_{S₃} S₃`: 1 right orbit, against 6 for `S₃ × S₃`; unit map `[g, b] ↦ g·b` sends `(gh, b)`, `(g, h·b)` to `ghb` | as the contract says | none |
| Contracts, Layer 5 and 9D.9 on two pinned theorems (untouched) | signatures at the pin | README: algebraically closed; pin: `[PerfectField k]` on both (`PseudoReductive/Basic.lean`) | understated | C02 |
| Layer 6 locator Milne p. 400 (untouched) | Milne printed pp. 399–400 | §19.b opens on p. 399 (milne line 16369); p. 400 begins at line 16389 | wrong subsection | C04 |

The rows for statements the change does not touch stand as in the previous review, of `98088af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From TauCetiRoadmap.ArithmeticDynamics (lines 1242–1252) | ArithmeticDynamics §5.36a | yes, at this head (`TauCetiRoadmap/ArithmeticDynamics/README.md` line 7243) | yes: bisets for two arbitrary groups, "No finiteness, freeness or faithfulness is assumed", morphisms, restriction along `G′ → G`, `H′ → H` (last API bullet) | needs Mathlib only |
| the same subsection | ArithmeticDynamics §5.36b | yes (line 7265) | yes: `B ⊗_H C` as the quotient by `(b·h, c) ∼ (b, h·c)`, `(G, K)`-biset, functorial in each factor, unit and associativity isomorphisms | needs §5.36a and Mathlib |
| Layer 7d, Mackey theorem (*Needs:*, line 3756) and Dependencies (line 3785) | ArithmeticDynamics §§5.36a, 5.36b | yes | as above | unchanged since `98088af` |

- Dependency check: `depcheck: 31 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. ArithmeticDynamics is on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroups/Suggested.lean` gives 13 `sorry` warnings and nothing else; no `set_option`; the pull request does not change the file. Automatic checks: all passed.
- Record: against the merge base the folder changes by 15 insertions and 2 deletions; no heading, layer or item is removed; 25 layers, all kept.
- Changes outside the folder: the diff against `main` outside the twelve folders the pull request owns and the SymplecticGeometry index is empty.
- Title and description: the table's sections add to 61 in eight roadmaps (6 + 10 + 14 + 10 + 2 + 7 + 1 + 11); the 17 sections that gain a need add up (4 + 1 + 6 + 2 + 1 + 2 + 1), Layer 7d among them; "which need only Mathlib" holds for §5.36a, and §5.36b adds only §5.36a; the roadmaps under RiemannHypothesisForDirichletLFunctions on main cite ReductiveGroups, as the clause on the GRH umbrella supposes. One omission, C01.
- Other open pull requests: #3027's head (`bc61eb1`) now conflicts with this one in the README, both appending a supplier subsection after the DeformationAndDerivedPatchingAlgebra contract (ArithmeticDynamics here; EtaleCohomologyFoundations and two RepresentationTheory contracts there). The description's generated block on shared folders lists #3027 for ReductiveGroups with the rule that whichever merges second is rebased onto the first, so the order is stated and no remark is made. The resolution keeps both sides.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras, FlagVarieties; nothing shared with the changed text (bisets and their balanced product are owned by ArithmeticDynamics §§5.36a–5.36b, cited here; the linearization and the Mackey theorem by Layer 7d).
- Seeded sample: none of the fifteen sampled sections lies in the changed text or cites it; the README flags no locator as unverified. Library declarations opened at the pin: 2 (`PseudoReductive/Basic.lean`, for C02). Cross-roadmap citations resolved: 2.

Source independence: changed passages only; 1 passage (the new contract paragraph) compared with 2 texts (ArithmeticDynamics §§5.36a–5.36b, Dudas–Michel (9.8)): nothing shared beyond notation; largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 7c–7d are Harish-Chandra induction and restriction for finite reductive groups with their Mackey formula (Dudas–Michel 2015, Theorem 9.6), the basis of Harish-Chandra and Deligne–Lusztig theory; rests on the README and the Dudas–Michel text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
