# Review of ReductiveGroups (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `c5d46a6`. The only change is that Layer 7d's Mackey theorem and its Dependencies now cite ArithmeticDynamics §§5.36a–5.36b, which this pull request adds, for bisets and their balanced product `X ×_H Y`. We recomputed the pieces of `U^F\G^F/V^F` with that product for `GL₂`, checked the shape with three different groups that the theorem needs, and compared it with Dudas–Michel (9.8) and Lemma 9.11. The cited sections exist, state what Layer 7d uses, and depend only on Mathlib. The dependency check reports no upward or cyclic edge, and the elaboration is clean. There is no finding. Accepted, with four small corrections and no format notes, none of them blocking: one says the supplier contracts do not list the new supplier, and three carry earlier remarks on untouched text. Nothing is left for a human to decide.

## C01 — The supplier contracts do not list ArithmeticDynamics, which Layer 7d now consumes

Every other roadmap the README cites has a `### From TauCetiRoadmap.<X>` subsection under Exact supplier contracts (lines 1181–1240). A reader who looks there for what the roadmap takes from other roadmaps, and what it assumes of it, will not find this edge. The change cites ArithmeticDynamics only in Layer 7d's *Needs:* line (line 3744) and its Dependencies (line 3773).

The smallest change is a subsection `### From TauCetiRoadmap.ArithmeticDynamics` after the OrthogonalSpinGroups one. It would say that §5.36a supplies `(G, H)`-bisets for two arbitrary groups, with no finiteness assumed, and their restriction along homomorphisms. It would say that §5.36b supplies the balanced product of a `(G, H)`-biset and an `(H, K)`-biset, written `X ×_H Y` in Layer 7d, with its `(G, K)`-biset structure and its unit and associativity isomorphisms. Finally, it would say that Layer 7d proves the linearization `Λ[X] ⊗_{ΛH} Λ[Y] ≃ Λ[X ×_H Y]` itself.

## C02 — Untouched text: the supplier contracts (lines 398–405), the Layer 5 bullet *Radical descent and quotient comparison* (lines 2516–2519) and 9D.9 (line 5775) understate two pinned theorems

An implementer would read two pinned theorems as results over algebraically closed fields only, and would treat as open a comparison that the library already proves. The README describes `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` as "equality over an algebraically closed field". It describes `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` as reductivity "over an algebraically closed field" (and "over k̄" at line 2516), and then asks to prove that reductivity over a perfect field. Lines 404–405 add that the module "states that equality of the two notions over perfect fields is not proved there".

At the pinned Tau Ceti both theorems take `[PerfectField k]` (`Algebra/AlgebraicGroup/PseudoReductive/Basic.lean`), and the module docstring says that the two notions coincide over a perfect field. The repair is to write "over a perfect field" in these places, delete the sentence at lines 404–405, and replace the perfect-field reductivity target at line 2519 with the theorem's name.

## C03 — Untouched text: several targets of Layer 5 and 9D.9 are proved at the pinned Tau Ceti and name no declaration

An implementer reading these items would set out to prove statements that the pinned library already has:

- the radical commutes with separable algebraic extensions (line 2511): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` (`Unipotent/Radical/Descent.lean`, `[Algebra.IsSeparable k K]`);
- the derived-series comparison (lines 2491–2494), over `k̄` for reduced finite-type groups: `TauCeti.geometricallySolvablePointsCommHopfAlgProperty.iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` (`Solvable/Derived/Series.lean`);
- `G_u` commutes with extension of `k` once `G/G_u` is a torus (line 2500): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal_of_torus` (`Unipotent/Radical/Torus/Quotient.lean`);
- `G = G_u ⋊ T` over `k̄` (line 2497): `TauCeti.FiniteTypeCommHopfAlgCat.isIso_productMapOfNormal_unipotentRadical_of_torus` (`Unipotent/Radical/Torus/Complement.lean`); it does not give the conjugacy clause of Milne 16.33(d);
- the separable base change of pseudo-reductivity in 9D.9 (lines 5779–5782): `TauCeti.pseudoReductiveCommHopfAlgProperty.baseChange_iff` (`PseudoReductive/BaseChange.lean`).

These items are the roadmap's own record, so each statement stays. The change is an `*In Tau Ceti:*` line that names the declaration, adding "over `k̄`" where only that case is pinned.

## C04 — Untouched text: Layer 6 cites "Milne, §19.a, p. 400", but page 400 lies in §19.b

A reader who looks in §19.a ("Semisimple groups", printed pp. 397–399) does not find the passage. Page 400 begins under "Reductive algebraic groups" inside §19.b, which opens on p. 399, and that is where Milne says that the formation of `R(G)` of a reductive group commutes with every base extension. The smallest change, at line 2665: "Milne, §19.b, p. 400".

## Previous findings

The previous review, of `58b76c7`, had no finding. Its small corrections:

- C01 (perfect-field statements): not repaired. Lines 398 and 402 still say "over an algebraically closed field", and lines 404–405 still say "is not proved there". Written again as C02.
- C02 (pinned declarations not named): partly repaired. Line 2518 now names `reductive_coinvariants_unipotentRadical`, though as a result over `k̄`. None of the other names occurs in the README. Written again as C03.
- C03 (Milne §19.a, p. 400): not repaired. It now stands at line 2665. Written again as C04.
- C04 and N01 concerned §3.6, which another open pull request adds. This head has no §3.6, so there is nothing to repair here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7d piece bijection read with §5.36b's product | `GL₂(𝔽_q)`, `L = M = T`, `P = Q = B`; `x = 1` and `x = w` | Each piece is `T^F ⊗_{T^F} T^F ≅ T^F`, with `(q−1)²` elements; `U\B/U ≅ T` and `U\BwB/U ≅ wT`, `(q−1)²` each; total `2(q−1)²` = number of `U^F`-orbits on `G^F/U^F` (`(q−1)²` over `∞`, `(q−1)²` over the other `q` points) | holds | none |
| 7d needs three groups in §5.36b | `X = L^F/(L∩xVx⁻¹)^F`, `Y = (U∩xMx⁻¹)^F\(xMx⁻¹)^F`, `H = (L∩xMx⁻¹)^F`; `L = G` | `(G, H, K) = (L^F, H, (xMx⁻¹)^F)`; the right `M^F` action through `m ↦ xmx⁻¹` is restriction (§5.36a); when `L = G`, `G^F/V^F ⊗_{M^F} M^F ≅ G^F/V^F` | §5.36b covers this generality; agrees with Dudas–Michel (9.8) | none |
| §5.36b: the relation is the orbit relation | `h⋆(b,c) = (b·h⁻¹, h·c)`; `S₃ ⊗_{S₃} S₃` | `h⋆(h′⋆(b,c)) = (b·(hh′)⁻¹, hh′·c)`; `(b,c) ∼ (b·h⁻¹, h·c)`; 1 right orbit, against 6 for `S₃ × S₃` | holds | none |
| 7d linearization (stays a 7d target) | `S₃` as an `(S₃, C₂)`-biset with a point; a point with the regular `C₂` | `Λ[S₃] ⊗_{ΛC₂} Λ` has rank 3 = `|S₃/C₂|`; `Λ ⊗_{ΛC₂} Λ[C₂] = Λ`, rank 1 = `|pt ×_{C₂} C₂|` | holds | none |
| Contracts and 9D.9 on the two pinned theorems (untouched) | signatures at the pin | README: algebraically closed; pin: `[PerfectField k]` on both | understated | C02 |
| Layer 6 locator Milne p. 400 (untouched) | Milne printed pp. 397–400 | §19.b opens on p. 399 (milne line 16369); p. 400 begins at line 16389 | wrong subsection | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7d, Mackey theorem (*Needs:*, line 3744) | ArithmeticDynamics §5.36a | yes, at this head (ArithmeticDynamics README line 7237) | yes: `(G, H)`-bisets for two arbitrary groups, no finiteness; restriction along homomorphisms | *Needs:* Mathlib only |
| Layer 7d, Mackey theorem (*Needs:*, line 3744) | ArithmeticDynamics §5.36b | yes (line 7257) | yes: `B ⊗_H C` for an `(H, K)`-biset `C`, its `(G, K)` structure, units, associativity | written `⊗_H` there and `×_H` in 7d; the *Needs:* clause makes the identification |
| Layer 7d Dependencies (line 3773) | ArithmeticDynamics §§5.36a, 5.36b | yes | as above | — |

- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`. On main's README it reports 106 edges, so the one new edge (to ArithmeticDynamics, which is on main) is not upward. ArithmeticDynamics cites nothing of ReductiveGroups.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. There is no `set_option`, and this pull request does not change the file. Automatic checks: all passed. The `import Mathlib` note is about form and is not a remark.
- Ownership: no roadmap on main or at any open head besides ArithmeticDynamics (this pull request) defines bisets or their balanced product. Pinned Mathlib has none. Tau Ceti uses the word only in its bordered-grading files. InductionRestriction Layer 3 has Mackey for ordinary induction by double cosets, not bisets.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras and FlagVarieties. None of them owns bisets or Layer 7d's Mackey theorem, and all cite ReductiveGroups as a supplier. The four other open pull requests that change ReductiveGroups leave Layer 7d unchanged and merge cleanly with this one.
- Sources: Dudas–Michel Theorem 9.6 (p. 37), (9.8) and Lemma 9.11 (pp. 38–39) were read (dudas-michel lines 1665–1760). Milne pp. 397–400 were read for C04.
- Library declarations opened at the pin: the seven in C02 and C03 (`PseudoReductive/Basic.lean`, `BaseChange.lean`, `Separable.lean`, `Unipotent/Radical/Descent.lean`, `Torus/Quotient.lean`, `Torus/Complement.lean`, `Solvable/Derived/Series.lean`).
- Seeded sample: none of the fifteen sampled sections falls in the changed text or cites Layer 7d. The README flags no locator as unverified.
- Description: the sentence on ReductiveGroups ("Layer 7d uses the product `X ×_H Y` of bisets without a definition and now needs ArithmeticDynamics §§5.36a and 5.36b, which need only Mathlib") matches the head. For that folder's review: ArithmeticDynamics' Downstream consumers does not name ReductiveGroups, and the three new units carry lettered ids inside Layer 5. If they are renumbered, the citation in Layer 7d must follow.

Source independence: changed passages only; 1 passage (Layer 7d's new *Needs:* clause) compared with 1 source (Dudas–Michel (9.8)): nothing shared beyond notation. Largest share: milne, about 95 of the 145 locators matched by pattern. Contents not compared, since no layer is added, removed or reordered.

Research link: Layers 7c–7d are Harish-Chandra induction and restriction for finite reductive groups and their Mackey formula (Dudas–Michel 2015, Theorem 9.6). They underlie Harish-Chandra and Deligne–Lusztig theory, which RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups consumes (its *Needs:* lines cite ReductiveGroups 7d). This rests on the README and the Dudas–Michel text read.

## Not verifiable

- none: the changed text cites Dudas–Michel §9 and ArithmeticDynamics §§5.36a–5.36b, both read.

## Source issues

- none

## For the human reviewers

- none
