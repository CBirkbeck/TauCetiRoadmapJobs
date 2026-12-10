# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `32c9f79`. The change replaces the declared Mathieu permutation-model gap with a citation of SporadicOrders §1.3 in §6.10, §6.11 and the Layer 6 Dependencies, and moves the old contract into a new `From TauCetiRoadmap.SporadicOrders` subsection. SporadicOrders §1.3 at this head states everything §§6.10–6.11 use: the letter stabilizer in `M24`, its order 10200960, and the fixed-letter count as a function of element order, which agrees with Mukai's ε(n) for all twelve orders. There are no findings. The review makes five small corrections and one format note, none blocking. Two of the corrections concern untouched text and are for a separate pull request. One of these is that the pinned Tau Ceti already makes Mukai's bound (§6.10) statable. Nothing is left for a human to decide.

## C01 — The new SporadicOrders contract treats the M₂₄ model as a roadmap target, but the pinned Tau Ceti already has it

A reader of the new subsection (Exact supplier contracts, `From TauCetiRoadmap.SporadicOrders`, line 1427) would take "the carrier `M24`" of SporadicOrders §§1.1–1.2 to be planned work. At the pin, however, Tau Ceti defines it and proves its order and transitivity. The relevant declarations are `TauCeti.Sporadic.M24`, defined as the closure of the two ATLAS generators inside `Equiv.Perm (Fin 24)`, and `TauCeti.Sporadic.M24.isPretransitive`, both in `TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean`. The order is `TauCeti.Sporadic.card_M24 : Nat.card M24 = 244823040`, in `.../TwentyFour/Order.lean`. SporadicOrders §1.3 itself already relies on `TauCeti.Sporadic.M24.isPretransitive`. The fix would be to name these three declarations in the sentence, for example "the carrier `M24`, in Tau Ceti `TauCeti.Sporadic.M24`, of order 244823040 (`TauCeti.Sporadic.card_M24`)", or to list them under `From Tau Ceti`. SporadicOrders §1.3 would remain the citation for the stabilizer and its fixed-letter table.

## C02 — Eight open pull requests rewrite the same Layer 6 Dependencies line, and the description says nothing about merge order

The Layer 6 Dependencies paragraph (line 945) is rewritten by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629. Each of them renumbers the AdicSpacesPartIII ids (F0.3 to F0.6, R2.10 to R2.1) and keeps `gap:mathieu-permutation-model` in that line. This pull request removes that token from the same line. Their patches to this README all carry a hunk at line 942. Whichever pull request merges second must keep both edits, or the gap token comes back (or the renumbering is lost). The description could say which pull request merges first, with one sentence noting that the second takes both edits to that line.

## C03 — Untouched text: the `Suggested.lean` docstring lists carriers as missing that the pin has, so Mukai's bound is statable but absent

The module docstring's bullet for §§6.8a–6.11 says these headlines lack the "Mathieu permutation model". The bullet for §§5.3–5.4 says the pin lacks "the pullback action on canonical forms". The pinned Tau Ceti has both:

- `TauCeti.Sporadic.M24` (see C01);
- `TauCeti.AlgebraicGeometry.symplecticAut k X`, the kernel of the inverse-pullback representation on global two-forms, in `TauCeti/AlgebraicGeometry/K3Surface/Symplectic.lean`.

On the pinned carriers the §6.10 headline can be written as follows. Its hypotheses are a K3 surface over a field of characteristic zero and a finite subgroup `G` contained in `symplecticAut k X`. Its conclusion is that `G` is isomorphic to a subgroup `H` of `(MulAction.stabilizer TauCeti.Sporadic.M24 0).map M24.subtype` with `5 ≤ Nat.card (MulAction.orbitRel.Quotient H (Fin 24))`, and that `Nat.card G ≤ 960`. A second statement gives the M₂₃ containment in the first sentence of §6.11, over an algebraically closed field under the hypothesis `¬ ringChar k ∣ Nat.card G`. Both elaborate against the pinned libraries with only `sorry` warnings.

A separate pull request would state these two headlines in `Suggested.lean`, keep the Artin-invariant branch of §6.11 among the statements that cannot be stated yet, and correct both docstring bullets.

## C04 — Untouched text: §§1.1, 1.2 and 5.1 are realised in the pinned Tau Ceti, but the README names none of the declarations

The pinned Tau Ceti has the following:

- `TauCeti.AlgebraicGeometry.IsK3`, with the same five conditions as §1.1, in `K3Surface/Basic.lean`;
- `TauCeti.AlgebraicGeometry.isK3_fieldExtension_iff`, with the statement of `Suggested.lean`'s own `isK3_fieldExtension_iff`, in `K3Surface/BaseChange.lean`;
- for the interface laws of §5.1, `symplecticAut`, `mem_symplecticAut_iff_of_ne_zero` and `IsK3.mapAut_pullback_mem_symplecticAut_iff`, in `K3Surface/Symplectic.lean`.

`Suggested.lean` still restates the field-extension theorem with `sorry`. A separate pull request would add `*In Tau Ceti:*` lines to §§1.1, 1.2 and 5.1 naming these declarations, and drop the `sorry` restatement of the proved theorem.

## C05 — Untouched text: twenty supplier gaps inherited from `main` remain declared

The README still declares twenty `gap:` tokens with "must provide" contracts. They fall on five suppliers:

- SchemeAndStackFoundations: ten;
- CrystallineCohomology: five;
- CFSGStatement: three;
- EtaleCohomologyFoundations: one;
- AlgebraicVectorBundles: one.

For each, the fix is the one this pull request applies to the Mathieu model: state the result in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap.

## N01 — The moved paragraph (line 1427) cites lines of the text extraction next to the printed locators

"Mukai (0.2), lines 59–63" and "mukai line 756" can be found only in the worker's extraction. The paragraph could cite printed locators instead: Mukai (0.2) is on p. 183, and the order of M₂₃ is stated on p. 201, right after Theorem (3.22). The same convention runs through the untouched text of the README.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.10, Mukai's bound (Needs now SporadicOrders §1.3) | G=1; involution 1⁸2⁸; C₂₃; M₂₀ | 24 orbits ≥5, 1≤960; 8+8=16 orbits; C₂₃: 2 orbits <5, order 23>8 excluded (Mukai 4.1); M₂₀=2⁴:A₅ order 960 = max of Huybrechts (15.3.1) | Holds; supplier states the model used | C01, C03 |
| §6.11, tame M₂₃ containment | char 2; exceptional branch; the bound | tame ⇒ odd order; μ(G)=4 orbits (EG2, D–K p.21); 2⁷·3²·5·7·11·23=10200960 | Holds as stated | None |
| From SporadicOrders: fixed-letter table | n=1,2,3,4,5,6,7,8,11,14,15,23 | table 24,8,6,4,4,2,3,2,2,1,1,1 = ε(n)=24/(n∏(1+1/q)) at all 12 orders | Agrees | None |
| From SporadicOrders: orders | index 24 | 10200960·24=244823040=2¹⁰·3³·5·7·11·23 | Agrees with `card_M24` | None |
| SporadicOrders §1.3 table against Burnside | class sizes of its Checks | Σ=10200960; Σ fixed·size=20401920=2·10200960 (orbits {x} and the 23 others) | Consistent with retained-letter convention (Conventions, line 37) | None |
| Layer 6 Dependencies and Needs of §§6.10–6.11 | gap token removal | `gap:mathieu-permutation-model` occurrences: 3 to 0; distinct gap tokens 21 to 20 | Consistent | C02 (merge order) |
| Conventions, Mathieu character (affected) | identity, order 2 | 24 and 8 = §1.3 table at 1, 2 | Agrees | None |
| Docstring §§6.8a–6.11 (affected) | probe on pinned carriers | 2 statements elaborate, exit 0, 2 `sorry` warnings | Carrier claim out of date | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.10 | SporadicOrders §1.3 | yes, at this head | yes: letter stabilizer in `M24`, order 10200960, fixed letters by order | — |
| §6.10 | SchemeAndStackFoundations §0.9 | yes, main | yes: limits, Noetherian approximation, spreading out | unchanged item |
| §6.10 | McKaySkewGroup Layer 0 | yes, main | yes: finite subgroups of SL₂(ℂ) | unchanged item |
| §6.11 | SporadicOrders §1.3 | yes, at this head | yes, as above | — |
| Layer 6 Dependencies | SporadicOrders §1.3 | yes, at this head | yes | — |
| From SporadicOrders | SporadicOrders §§1.1–1.2 | yes, main | yes: `M24 : Subgroup (Equiv.Perm (Fin 24))`, `card_M24` | Tau Ceti has both (C01) |

- Previous review (pull request #1375): accepted with no findings, so nothing to check for repair.
- Source locators checked: 11. Mukai (0.2), (0.3), (0.4), (0.6), pp. 183–185, and p. 201 after (3.22): mukai lines 59–63, 70, 76, 102, 756. Huybrechts Theorem 15.3.1: lines 12268–12283. Dolgachev–Keum Theorem 4.7 (pp. 19–20), EG1–EG4 (p. 21), Theorem 5.2 (p. 21) and Proposition 5.14 (p. 37): lines 785, 833–840, 862, 1566. All as cited. Of the seeded sample, only 6.10 and 6.11 fall in changed or affected text; the other thirteen targets were not rechecked.
- Library declarations opened at the pin: `TauCeti.Sporadic.M24`, `M24.isPretransitive`, `card_M24`, `TauCeti.AlgebraicGeometry.symplecticAut`, `IsK3`, `isK3_fieldExtension_iff`.
- Cross-roadmap citations resolved: 6, all found and stating what is used. SporadicOrders is on `main` and names this roadmap only in its downstream-consumer list.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. The only notes were the bare `import Mathlib` and the 20 inherited gaps (C05).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 13 `sorry` warnings and nothing else. The change adds and removes no declaration, so the signatures stand as checked before.
- Open pull requests touching this README: eight, all rewriting the Layer 6 Dependencies line (patches read for all eight). No id this README cites is dropped by any of them.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness and EnriquesSurfaces (main; the open list names K3Surfaces at the heads of tree-wide revisions); none mentions the Mathieu groups, Mukai's theorem or a point stabilizer of M₂₄; the changed object (the letter stabilizer with its fixed-letter table) is owned by SporadicOrders §1.3, the M₂₄ model by Tau Ceti; nothing shared.

Source independence: changed passages only; 4 passages (the §6.10 and §6.11 statements and Needs lines, the new contract paragraph, the Layer 6 Dependencies) compared with 3 sources (mukai, huybrechts, dolgachev-keum); no run longer than six words in common beyond forced phrases and numbers; largest share huybrechts, about 58 of roughly 300 source mentions; no layer added, removed or reordered, arrangement not reassessed.

Research link: Layers 5–6 are the finite-symplectic-group bounds of Mukai (1988) and Dolgachev–Keum (2004) in every characteristic, with Keum (2012) on automorphism orders; Layers 7–8 are Rizov's (2005) polarized moduli. Rests on the README Summary and References, mukai (0.3) and dolgachev-keum Theorem 4.7.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
