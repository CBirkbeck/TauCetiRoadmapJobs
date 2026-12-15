# Review of ReductiveGroups (pull request #6303 at 98088af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `c5d46a6`. The only change is that Layer 7d's Mackey theorem and its Dependencies cite ArithmeticDynamics §§5.36a–5.36b, which this pull request adds, for bisets and their balanced product `X ×_H Y`. We recomputed the pieces of `U^F\G^F/V^F` with that product for `GL₂`, checked that the cited sections cover the three different groups the theorem needs, and compared the piece bijection with Dudas–Michel (9.8) and Lemma 9.11. The cited sections exist at this head, state what Layer 7d uses and need only Mathlib. The dependency check shows no upward or cyclic edge, and the elaboration is clean. There is no finding. Accepted, with four small corrections and no format notes, none blocking: one says the supplier contracts do not list the new supplier, and three are earlier remarks on untouched text. Nothing is left for a human to decide.

## C01 — The supplier contracts do not list ArithmeticDynamics, which Layer 7d now consumes

Every other roadmap the README takes sections from has a `### From TauCetiRoadmap.<X>` subsection under Exact supplier contracts (lines 1181–1240). A reader who looks there for what the roadmap consumes from other roadmaps, and what it assumes of them, does not find this edge. The change cites ArithmeticDynamics only in Layer 7d's *Needs:* line (line 3744) and in its Dependencies (line 3773).

The smallest change is a subsection `### From TauCetiRoadmap.ArithmeticDynamics` at the end of that list. It would say that §5.36a supplies `(G, H)`-bisets for two arbitrary groups, with no finiteness assumed, and their restriction along homomorphisms. It would say that §5.36b supplies the balanced product of a `(G, H)`-biset and an `(H, K)`-biset, written `X ×_H Y` in Layer 7d, with its `(G, K)`-biset structure and its unit and associativity isomorphisms. It would add that the linearization `Λ[X] ⊗_{ΛH} Λ[Y] ≃ Λ[X ×_H Y]` remains a target of Layer 7d.

## C02 — Untouched text: the supplier contracts (lines 398–405), the Layer 5 bullet on radical descent (lines 2516–2519) and 9D.9 (lines 5774–5779) understate two pinned theorems

An implementer would read two pinned theorems as results over algebraically closed fields only, and would treat as open a comparison the library already proves. The README describes `TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` as "equality over an algebraically closed field". It describes `TauCeti.FiniteTypeCommHopfAlgCat.reductive_coinvariants_unipotentRadical` as reductivity "over an algebraically closed field" ("Over k̄" at line 2516), and then asks to prove that reductivity, and the equality of the two notions, over a perfect field. Lines 404–405 add that the module "states that equality of the two notions over perfect fields is not proved there".

At the pinned Tau Ceti both theorems take `[PerfectField k]` (`Algebra/AlgebraicGroup/PseudoReductive/Basic.lean`). The repair is to write "over a perfect field" in these places, delete the sentence at lines 404–405, and name the two theorems in the perfect-field targets at line 2519 and in 9D.9.

## C03 — Untouched text: several targets of Layer 5 and 9D.9 are proved at the pinned Tau Ceti and name no declaration

An implementer reading these items would set out to prove statements the pinned library already has:

- the radical commutes with separable algebraic extensions (line 2511): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal` (`Unipotent/Radical/Descent.lean`, under `[Algebra.IsSeparable k K]`);
- the derived-series comparison (lines 2491–2494): `TauCeti.geometricallySolvablePointsCommHopfAlgProperty.iff_exists_derivedSeriesDefiningIdeal_eq_augmentation` (`Solvable/Derived/Series.lean`);
- `G_u` commutes with extension of `k` once `G/G_u` is a torus (line 2500): `TauCeti.FiniteTypeCommHopfAlgCat.baseChangeHopfIdeal_unipotentRadicalDefiningIdeal_of_torus` (`Unipotent/Radical/Torus/Quotient.lean`);
- `G = G_u ⋊ T` over `k̄` (line 2497): `isIso_productMapOfNormal_unipotentRadical_of_torus` (`Unipotent/Radical/Torus/Complement.lean`), which does not give the conjugacy clause of Milne 16.33(d);
- the separable base change of pseudo-reductivity in 9D.9 (lines 5780–5782): `TauCeti.pseudoReductiveCommHopfAlgProperty.baseChange_iff` (`PseudoReductive/BaseChange.lean`).

These items are the roadmap's own record, so each statement stays. The change is an `*In Tau Ceti:*` line naming the declaration on each, with the case that is pinned where it is narrower than the item.

## C04 — Untouched text: Layer 6 (line 2665) cites "Milne, §19.a, p. 400", but page 400 lies in §19.b

A reader who looks in §19.a (printed pp. 397–399) does not find the passage. §19.b, "Reductive groups", opens on p. 399, and p. 400 begins under "Reductive algebraic groups" inside it. The smallest change: "Milne, §19.b, p. 400".

## Previous findings

The previous review, of `ca3a4ca`, had no finding; the folder is unchanged since. Its small corrections:

- C01 (supplier contracts do not list ArithmeticDynamics): not repaired; no `### From TauCetiRoadmap.ArithmeticDynamics` subsection exists. Written again as C01.
- C02 (perfect-field statements, untouched text): not repaired; lines 398, 402 and 404–405 read as before. Written again as C02.
- C03 (pinned declarations not named, untouched text): not repaired; none of the five names occurs in the README. Written again as C03.
- C04 (Milne §19.a, p. 400, untouched text): not repaired, at line 2665. Written again as C04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7d piece bijection, read with §5.36b's product | `GL₂(𝔽_q)`, `L = M = T`, `P = Q = B`; `x = 1`, `x = w`; `q = 2` | Each piece `T^F ⊗_{T^F} T^F ≅ T^F`, `(q−1)²` elements; `U^F`-orbits on `G^F/U^F`: `(q−1)²` over the fixed point, `(q−1)²` over the other `q`; total `2(q−1)²` both sides; `q = 2`: 2 = 2 | holds | none |
| 7d needs three different groups in §5.36b | `X = L^F/(L∩xVx⁻¹)^F`, `Y = (U∩xMx⁻¹)^F\(xMx⁻¹)^F`, `H = (L∩xMx⁻¹)^F`; `L = G`, `x = 1` | `(G, H, K) = (L^F, H, (xMx⁻¹)^F)`; `H` normalizes `L∩xVx⁻¹`, so the right action exists; `L = G`: `G^F/V^F ⊗_{M^F} M^F ≅ G^F/V^F` by the unit isomorphism | §5.36b has `(G,H)`, `(H,K)` general; matches Dudas–Michel (9.8) | none |
| §5.36b: the relation is an orbit relation | `h⋆(b,c) = (b·h⁻¹, h·c)`; regular `S₃` | `h⋆(h′⋆(b,c)) = (b·(hh′)⁻¹, hh′·c)`; `S₃ ⊗_{S₃} S₃`: 1 right orbit, against 6 for `S₃ × S₃` | holds | none |
| 7d linearization (stays a 7d target) | `S₃` as `(S₃, C₂)`-biset with a point; a point with regular `C₂` | `Λ[S₃] ⊗_{ΛC₂} Λ`: rank 3 = `|S₃/C₂|`; `Λ ⊗_{ΛC₂} Λ[C₂] = Λ`: rank 1 = `|pt ×_{C₂} C₂|` | holds | none |
| Contracts, Layer 5 and 9D.9 on the two pinned theorems (untouched) | signatures at the pin | README: algebraically closed; pin: `[PerfectField k]` on both (`PseudoReductive/Basic.lean`) | understated | C02 |
| Layer 6 locator Milne p. 400 (untouched) | Milne printed pp. 399–400 | §19.b heading at milne line 16369; printed p. 400 begins at line 16389 | wrong subsection | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7d, Mackey theorem (*Needs:*, line 3744) | ArithmeticDynamics §5.36a | yes, at this head (`TauCetiRoadmap/ArithmeticDynamics/README.md` line 7243) | yes: `(G, H)`-bisets for two arbitrary groups, no finiteness; restriction along homomorphisms | its *Needs:* is Mathlib only |
| Layer 7d, Mackey theorem (*Needs:*, line 3744) | ArithmeticDynamics §5.36b | yes (line 7265) | yes: `B ⊗_H C` for an `(H, K)`-biset `C`, its `(G, K)` structure, units, associativity | written `⊗_H` there, `×_H` in 7d; the *Needs:* clause makes the identification |
| Layer 7d Dependencies (line 3773) | ArithmeticDynamics §§5.36a, 5.36b | yes | as above | — |

- Dependency check: `depcheck: 27 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. ArithmeticDynamics is on main and its README does not name ReductiveGroups.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroups/Suggested.lean` gives 13 `sorry` warnings and nothing else; no `set_option`; the pull request does not change the file, so no signature was compared again. Automatic checks: all passed.
- Record: the diff removes no heading, layer or item; 25 layers at the merge base, all kept.
- Sources: Dudas–Michel Theorem 9.6, (9.8) and Lemma 9.11 read (dudas-michel lines 1665–1760); Milne pp. 399–400 read for C04. 3 locators checked.
- Library declarations opened at the pin: 7 (`PseudoReductive/Basic.lean` two, `PseudoReductive/BaseChange.lean`, `Unipotent/Radical/Descent.lean`, `Unipotent/Radical/Torus/Quotient.lean`, `Unipotent/Radical/Torus/Complement.lean`, `Solvable/Derived/Series.lean`).
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras, FlagVarieties; nothing shared with the changed text (none owns bisets or Layer 7d's Mackey theorem). The five other open pull requests that change ReductiveGroups merge cleanly with this one.
- Seeded sample: none of the fifteen sampled sections lies in the changed text or cites Layer 7d; the README flags no locator as unverified.
- Description: the sentence on ReductiveGroups ("Layer 7d uses the product `X ×_H Y` of bisets without a definition and now needs ArithmeticDynamics §§5.36a and 5.36b, which need only Mathlib") agrees with the head.

Source independence: changed passages only; 1 passage (Layer 7d's new *Needs:* clause) compared with 1 source (Dudas–Michel (9.8)): nothing shared beyond notation; largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 7c–7d are Harish-Chandra induction and restriction for finite reductive groups with their Mackey formula (Dudas–Michel 2015, Theorem 9.6), the basis of Harish-Chandra and Deligne–Lusztig theory; rests on the README and the Dudas–Michel text read.

## Not verifiable

- none: the changed text cites Dudas–Michel §9 and ArithmeticDynamics §§5.36a–5.36b, both read.

## Source issues

- none

## For the human reviewers

- none
