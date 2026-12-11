# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at 1784841)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `fd8a500`, and of the pull request's title and description against this head. The mathematics the change touches is unchanged and was recomputed: the two Needs lines and the SporadicOrders contract cite SporadicOrders §1.3, which at this head states the stabilizer order 10200960 and the twelve fixed-letter numbers the contract quotes. There are no findings; four small corrections (one new, on the description; three on untouched text, carried) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The description's note on pull requests that rewrite the Layer 6 Dependencies paragraph leaves out #4396 and #4629

The note says "#4186, #4189 and #4349 do not build on #4172, but they carry the same text of this README as #4172, and each conflicts with this pull request there". A reader resolving the conflict would conclude that these three and the chain of #4172 are all there is. At their heads #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each have, in that paragraph, `AdicSpacesPartIII F0.6, … R2.1` and `gap:mathieu-permutation-model`, where this head has `F0.3`, `R2.10` and `SporadicOrders §1.3`; #2772 and #5417 leave the paragraph as on main. The description's merge-order block places #4172, #4355 and #4628; #4396 and #4629 are named nowhere. Add them to the note: "#4396 and #4629 carry the same paragraph and conflict in the same way; the same rule applies".

## C02 — Untouched text: the `Suggested.lean` module docstring calls two carriers missing that the pin has, so Mukai's bound is statable and absent

The docstring bullet for §§6.8a–6.11 says Mukai's bound and the tame M₂₃ containment lack the "Mathieu permutation model", and the bullet for §§5.3–5.4 says the pin lacks "the pullback action on canonical forms". The pinned Tau Ceti has `TauCeti.Sporadic.M24`, which the README's own SporadicOrders contract names, and `TauCeti.AlgebraicGeometry.symplecticAut k X` (`TauCeti/AlgebraicGeometry/K3Surface/Symplectic.lean`). A separate pull request would state §6.10 and the first sentence of §6.11, and correct the two bullets; the Artin-invariant branch of §6.11 stays among the statements that cannot be written.

## C03 — Untouched text: §§1.1, 1.2 and 5.1 are realised in the pinned Tau Ceti and the README names no declaration

At the pin, `TauCeti.AlgebraicGeometry.IsK3` (`K3Surface/Basic.lean`) has the conditions of §1.1, `TauCeti.AlgebraicGeometry.isK3_fieldExtension_iff` (`K3Surface/BaseChange.lean`) is proved with the statement that `Suggested.lean` still carries with `sorry`, and `symplecticAut` with its two membership lemmas gives the interface of §5.1. A separate pull request would add `*In Tau Ceti:*` lines to these three sections and drop the `sorry` restatement of the proved theorem; the sections stay.

## C04 — Untouched text: twenty supplier gaps inherited from `main` remain declared

The README still carries twenty distinct `gap:` tokens with "must provide" contracts (ten against SchemeAndStackFoundations, five against CrystallineCohomology, three against CFSGStatement, one each against EtaleCohomologyFoundations and AlgebraicVectorBundles). The repair for each is the one made here for the Mathieu model: state it in the supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap when it is special to it.

## N01 — The SporadicOrders contract (line 1427) cites lines of a text extraction beside the printed locators

"mukai (0.2), lines 59–63" and "mukai line 756" resolve only in one extraction of the scan. The printed locators suffice: (0.2), p. 183, and §3, p. 201.

## Previous findings

- none: the previous report (of `fd8a500`) had no findings. Its three small corrections and its format note are on text this head leaves unchanged and are carried above (C02–C04, N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| SporadicOrders §1.3, cited by the Needs lines of §§6.10, 6.11 and the Layer 6 Dependencies: stabilizer order | factorisation; index in `M24` | 2⁷·3²·5·7·11·23 = 10200960; 10200960·24 = 244823040 = 2¹⁰·3³·5·7·11·23; pin `card_M24 : Nat.card M24 = 244823040` | Agrees with the contract paragraph | none |
| Same section: fixed letters by element order, against the contract and the Mathieu character ε(n)=24/(n∏(1+1/q)) of the README | n = 1, 2, 3, 4, 5, 6, 7, 8, 11, 14, 15, 23 | ε: 24, 8, 6, 4, 4, 2, 3, 2, 2, 1, 1, 1; §1.3 table the same; `card_fixedBy_stabilizer_M24` pairs the same twelve; contract the same | Agrees on all four sides | none |
| Contract sentence on Tau Ceti: `M24`, transitivity, order | declarations at the pin | `def M24 := Subgroup.closure {M24.a, M24.b}` and `instance isPretransitive` in `…/Mathieu/TwentyFour/PermutationModel.lean`; `card_M24` in `Order.lean`; manifest rev `f98bd9c3…` as the README writes it | Names, files and revision as written | none |

The rows for untouched statements stand as in the previous review, of `fd8a500`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.10 Needs | SporadicOrders §1.3 | yes, at this head (added by this pull request; SporadicOrders is on main) | yes: letter stabilizer of `M24`, order 10200960, fixed letters by order | — |
| §6.11 Needs | SporadicOrders §1.3 | yes | yes: the 24-letter action with a stabilized letter | — |
| Layer 6 Dependencies | SporadicOrders §1.3 | yes | yes | — |
| From TauCetiRoadmap.SporadicOrders | SporadicOrders §§1.1–1.2 | yes (on main) | yes: `M24` in `Equiv.Perm (Fin 24)`, order 244823040 | realised in Tau Ceti, as the sentence says |
| From TauCetiRoadmap.SporadicOrders | SporadicOrders §1.3 | yes | yes | — |

- Change since `fd8a500`: none in the folder; SporadicOrders unchanged since `fd8a500` as well. Change against the base: 7 insertions, 5 deletions in the README, no layer, section or Lean declaration removed; the Mathieu token occurs nowhere in the folder; 20 distinct inherited tokens remain.
- Library declarations opened at the pin (Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`): 3, all as cited.
- Cross-roadmap citations resolved: 5 (table above). Source locators: none in changed text since `fd8a500`; no target of the seeded sample lies in a changed passage, so none was rechecked.
- Description against the head: 12 files changed (ten READMEs, the `Suggested.lean` of SporadicOrders and of BelyiMaps), as it says; the six new units §1.10, §K0.8, §8.5, §1.10, §1.3, §8.8 exist under those ids; 4 + 2 citations and 3 statements by the consumer give the 9 of the title; 9 + 3 + 1 = 13; SporadicOrders, CFSGStatement, PolynomialGaloisGroupsPartIII, SchemeAndStackFoundations, AdicCoefficientsAndComparisonsPartII are on main; no §S.2 in DerivedModuleAlgebra and no change to CohomologyOfGroups. One omission: C01.
- Changes outside the folder: none beyond the nine folders named as the pull request's own.
- Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; notes only on the bare `import Mathlib` (not raised) and the twenty inherited gaps (C04).
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness, EnriquesSurfaces (main); none states a permutation model of a Mathieu group or a point stabilizer; the stabilizer with its fixed-letter table is owned by SporadicOrders §1.3 and the M₂₄ model by Tau Ceti; nothing shared.

Source independence: changed passages only; no passage changed since `fd8a500`, so none was compared anew (the previous review compared the contract sentence with mukai, none shared); largest share huybrechts, as on main; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 state the bounds on finite symplectic groups of K3 surfaces of Mukai (1988) in characteristic zero and Dolgachev–Keum (2004) in positive characteristic, with Keum (2012) on orders of automorphisms; Layers 7–8 follow the polarized moduli of Rizov (2005). Rests on the README Summary and References and on mukai (0.3), dolgachev-keum Theorem 4.7.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
