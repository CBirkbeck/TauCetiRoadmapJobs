# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `32c9f79`. The change replaces the declared Mathieu permutation-model gap by a citation of SporadicOrders §1.3 in the Needs lines of §6.10 and §6.11 and in the Layer 6 Dependencies, and turns the old contract into a `From TauCetiRoadmap.SporadicOrders` subsection. I checked that SporadicOrders §1.3 at this head states what §§6.10–6.11 use (the stabilizer of a letter in `M24`, its order 10200960, and the number of fixed letters as a function of the element order), recomputed the table against Mukai's ε(n) and against Burnside's count, and read Mukai and Dolgachev–Keum at the cited places. There are no findings. There are five small corrections and one format note, none blocking; three of the corrections concern untouched text and are for a separate pull request. Nothing is left for a human to decide.

## C01 — The new SporadicOrders contract presents the M₂₄ model as a roadmap section only, although the pinned Tau Ceti already has the carrier and its order

A reader of the new subsection (Exact supplier contracts, `From TauCetiRoadmap.SporadicOrders`, line 1427) takes "the carrier `M24`" of SporadicOrders §§1.1–1.2 for planned work. At the pin it is in the library: `TauCeti.Sporadic.M24`, the closure of two generators in `Equiv.Perm (Fin 24)`, and the instance `TauCeti.Sporadic.M24.isPretransitive`, both in `TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean`; and `TauCeti.Sporadic.card_M24 : Nat.card M24 = 244823040` in `.../TwentyFour/Order.lean`. SporadicOrders §1.3 itself rests on the transitivity instance. Naming these in the sentence, or under `From Tau Ceti`, would tell an implementer that only the stabilizer and its fixed-letter table (§1.3) remain to be proved.

## C02 — The merge-order block gives no order against three open pull requests that rewrite the same Layer 6 Dependencies line

The generated merge-order block of the description orders this folder as "**this pull request** → #4172 → #4628 → #2772 (chore)". #4355, #4396 and #4629 descend from #4172 and are covered by it. #4186, #4189 and #4349 do not descend from #4172, each conflicts with this head in this README, and each rewrites the Layer 6 Dependencies paragraph (line 945) keeping `gap:mathieu-permutation-model` in it, the token this pull request removes there. Whichever side merges second must keep both edits, or the token returns to a README that no longer has its contract. The block (or a sentence of the prose) would name these three, either in the chain or under "Also changed by".

## C03 — Untouched text: the `Suggested.lean` module docstring calls two carriers missing that the pin has, so Mukai's bound is statable and absent

The docstring bullet for §§6.8a–6.11 says Mukai's bound and the tame M₂₃ containment lack the "Mathieu permutation model", and the bullet for §§5.3–5.4 says the pin lacks "the pullback action on canonical forms". The pinned Tau Ceti has `TauCeti.Sporadic.M24` (C01) and `TauCeti.AlgebraicGeometry.symplecticAut k X`, the kernel of the representation of the automorphism group on global two-forms (`TauCeti/AlgebraicGeometry/K3Surface/Symplectic.lean`). The headline of §6.10 elaborates on them with `sorry` as its only warning: for a K3 surface over a field with `[CharZero k]` and a finite `G ≤ symplecticAut k X`, there is `H ≤ (MulAction.stabilizer TauCeti.Sporadic.M24 0).map M24.subtype` with `Nonempty (G ≃* H)` and `5 ≤ Nat.card (MulAction.orbitRel.Quotient H (Fin 24))`, and `Nat.card G ≤ 960`. The statement needs an `X.Over (Spec (.of k))` instance, which the file's explicit structure morphism `f` does not give by itself: the statement takes the instance as a binder.

A separate pull request would state §6.10 (and the first sentence of §6.11, with `¬ ringChar k ∣ Nat.card G` over an algebraically closed field), and correct the two bullets; the Artin-invariant branch of §6.11 stays among the statements that cannot be written.

## C04 — Untouched text: §§1.1, 1.2 and 5.1 are realised in the pinned Tau Ceti and the README names no declaration

At the pin, `TauCeti.AlgebraicGeometry.IsK3` (`K3Surface/Basic.lean`) has the five conditions of §1.1; `TauCeti.AlgebraicGeometry.isK3_fieldExtension_iff` (`K3Surface/BaseChange.lean`) is proved, with the statement that `Suggested.lean` still carries with `sorry` under the same name; and `symplecticAut`, `IsK3.mem_symplecticAut_iff_of_ne_zero` and `IsK3.mapAut_pullback_mem_symplecticAut_iff` (`K3Surface/Symplectic.lean`) give the interface of §5.1. A separate pull request would add `*In Tau Ceti:*` lines to these three sections and drop the `sorry` restatement of the proved theorem; the sections themselves stay.

## C05 — Untouched text: twenty supplier gaps inherited from `main` remain declared

After this change the README still carries twenty `gap:` tokens with "must provide" contracts (ten against SchemeAndStackFoundations, five against CrystallineCohomology, three against CFSGStatement, one each against EtaleCohomologyFoundations and AlgebraicVectorBundles). The repair for each is the one made here for the Mathieu model: state it in the supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap when it is special to it.

## N01 — The moved paragraph (line 1427) cites lines of a text extraction beside the printed locators

"mukai (0.2), lines 59–63" and "mukai line 756" resolve only in one extraction of the scan. The printed locators suffice: (0.2) is on p. 183 and the order of M₂₃ on p. 201, after Theorem (3.22). The same habit runs through the untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.10 Mukai's bound (Needs now cites SporadicOrders §1.3) | G=1; one involution; C₂₃; M₂₀ | G=1: 24 orbits ≥5, 1≤960; involution 1⁸2⁸: 16 orbits; C₂₃: 2 orbits <5 and order 23>8, excluded by Mukai (0.1); M₂₀: 960 | Holds; supplier states the model used | C01, C03 |
| §6.11 tame M₂₃ containment | char 2 tame; exceptional branch; order bound | tame in char 2 ⇒ odd order; exceptional: dim V^G=4 (EG2), no five-orbit claim; 2⁷·3²·5·7·11·23=10200960 | Holds as stated | none |
| Contract: fixed-letter table | n=1,2,3,4,5,6,7,8,11,14,15,23 | table 24,8,6,4,4,2,3,2,2,1,1,1; ε(n)=24/(n∏(1+1/q)) gives the same 12 values | Agrees with Mukai (0.2) and README line 896 | none |
| Contract: orders | index 24 | 10200960·24=244823040=2¹⁰·3³·5·7·11·23 | Agrees with `card_M24` | none |
| SporadicOrders §1.3 against Burnside | class sizes of its Checks | Σ sizes=10200960; Σ size·fixed=20401920=2·10200960 (two orbits: the letter, the other 23) | Consistent with the 24-letter convention of line 941 | none |
| SporadicOrders §1.3 step 4 | pairs {2,3}, {2,5} | {2,3}: m₁≤6, ≡2 mod 3, even ⇒ 2 = f(6); {2,5}: m₁≤4, ≡3 mod 5, even ⇒ none | Table values and exclusions follow | none |
| Layer 6 Dependencies and Needs of §§6.10–6.11 | token count | `gap:mathieu-permutation-model`: 0 occurrences at head; distinct gap tokens 20 | Consistent with the removed contract | C02 |
| Docstring bullet §§6.8a–6.11 (affected: names the Mathieu model) | probe on pinned carriers | §6.10 statement elaborates, one `sorry` warning, no error | Carrier claim out of date | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.10 | SporadicOrders §1.3 | yes, at this head (added by this pull request; roadmap on main) | yes: letter stabilizer in `M24`, order 10200960, fixed letters by order | the stabilizer is not compared with the 23-point carrier, and §6.10 does not use that |
| §6.10 | SchemeAndStackFoundations §0.9 | yes, main | yes | unchanged item |
| §6.10 | McKaySkewGroup Layer 0 | yes, main | yes | unchanged item |
| §6.11 | SporadicOrders §1.3 | yes, at this head | yes, as above | — |
| Layer 6 Dependencies | SporadicOrders §1.3 | yes, at this head | yes | — |
| From TauCetiRoadmap.SporadicOrders | SporadicOrders §§1.1–1.2 | yes, main | yes: `M24` in `Equiv.Perm (Fin 24)`, order 244823040 | realised in Tau Ceti (C01) |

- Previous review: accepted at this same head with no findings, so there is nothing to check for repair; its five small corrections and one format note are open. Its merge-order correction is narrowed here to three pull requests, since the description's block now orders the others.
- Source locators checked: 9. Mukai (0.1), (0.2) p. 183, (0.3), (0.4), (0.5), (0.6) pp. 184–185, (3.22) and the order of M₂₃ p. 201 (mukai lines 53–63, 70–108, 752–757); Dolgachev–Keum Theorem 4.7 and proof pp. 19–20, EG1–EG4 and Theorem 5.2 p. 21, Proposition 5.14 (dolgachev-keum lines 785–808, 833–840, 862, 1566). All as cited. Of the seeded sample no target lies in changed or affected text; the fifteen were not rechecked.
- Library declarations opened at the pin: `TauCeti.Sporadic.M24`, `M24.isPretransitive`, `card_M24`, `TauCeti.AlgebraicGeometry.symplecticAut`, `IsK3`, `isK3_fieldExtension_iff`.
- Cross-roadmap citations resolved: 6, all found and stating what is used. SporadicOrders names this roadmap only in its §1.3 consumer sentence and its downstream-consumer list, not in a Needs or Dependencies line.
- Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; notes only on the bare `import Mathlib` (not raised) and the twenty inherited gaps (C05).
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. The change touches no declaration; the elaborated signatures were not affected and no binder comparison changed.
- Description read against the head: its sentences about this folder (the gap was declared against CFSGStatement, the statement is SporadicOrders §1.3, every cited roadmap is on main) hold; only the merge-order block is incomplete (C02).

Downstream use: not repeated; this is a review of a change, and the change alters no statement.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness, EnriquesSurfaces (main); none states a permutation model of a Mathieu group or a point stabilizer; the stabilizer with its fixed-letter table is owned by SporadicOrders §1.3 and the M₂₄ model by Tau Ceti; nothing shared.

Source independence: changed passages only; 3 passages (the two Needs lines, the new contract paragraph, the Dependencies line) compared with 2 sources (mukai, dolgachev-keum), none shared beyond the numbers of the table, which the mathematics forces; largest share huybrechts, as on main; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 state the bounds on finite symplectic groups of K3 surfaces of Mukai (1988) in characteristic zero and Dolgachev–Keum (2004) in positive characteristic, with Keum (2012) on orders of automorphisms; Layers 7–8 follow the polarized moduli of Rizov (2005). Rests on the README Summary and References and on mukai (0.3), dolgachev-keum Theorem 4.7.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
