# Review of AbelianSchemesAndArithmeticModuli (pull request #9941 at 6c4f0aa)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e1bce95`, so I checked the pull request's title and description against this head, and the two added sections A1.10 and A2.11 against the supplier sections that did change (SchemeAndStackFoundations §§4.27 and 4.28). A1.10's route still closes against the revised §§4.27 and 4.28, the description says nothing false about this folder, and there are no findings: accepted. Four small corrections and two format notes remain, none blocking; one of the corrections is on the description, which is silent on the clash of the ids A1.10 and A2.11 with another open pull request. Nothing is left for a human beyond the final approval.

## C01 — The homomorphism case of A1.10(1), and the Lean target `eq_of_restrict_jacobson`, already follow from A1.9(3), for every ring

In A1.10(1), lines 872–873, the injectivity of `Hom_R(A, B) → Hom_(R/I)(A₀, B₀)` is presented as needing a Noetherian ring ("extends A1.2(4) from nilpotent ideals to ideals in the Jacobson radical of a Noetherian ring"), and the Lean target carries `[IsNoetherianRing R]`. The README's own A1.9(3) gives it without that hypothesis: base change of homomorphisms along `T → S` is injective when the image of `T` meets every connected component of `S`. For `T = Spec(R/I)` the image is `V(I)`, which contains every maximal ideal, and a connected component of `Spec R` is closed and nonempty, so it contains a closed point. An implementer is therefore sent through Krull's theorem for a statement that holds for every ring, for instance a non-discrete rank-one valuation ring and its maximal ideal. The general statement (1), where `P` and `Q` are groups only modulo `I`, is new and does use the Noetherian hypothesis.

Smallest repair: say in (1) that the homomorphism case is the instance `Spec(R/I) → Spec R` of A1.9(3) and holds for every ring; then either drop `[IsNoetherianRing R]` from `eq_of_restrict_jacobson` or say in its docstring that it is the Noetherian instance.

## C02 — The description does not say that the ids A1.10 and A2.11 are also added by #9810, which merges first

The description sets out, id by id, the clashes of this pull request's SchemeAndStackFoundations §§4.27, 4.28 and 5.14 with other open pull requests, and says "Four other open pull requests add sections with the same ids at the same layer ends of SchemeAndStackFoundations". It names no clash in AbelianSchemesAndArithmeticModuli, although #9810 (AbelianDualityAndLifting) adds its own A1.10 ("The isomorphism locus of a homomorphism") and A2.11 ("The duality locus"), and A2.12 as well, to this README, and the description's own order for this folder puts #9810 before this pull request. So the renumbering falls here: this pull request's A1.10 and A2.11 take the first free ids of Layers A1 and A2 after #9810, and the citations that follow them are `AbelianScheme.eq_of_restrict_jacobson`'s docstring ("README A1.10(1)") and, in AbelianDualityAndLiftingPartII, its 2.4 and 3.7 with their *Needs:* lines, and the later passages of that README that name §§A1.10 and A2.11 (down to the Stacks entry of its References). One sentence saying so, in the paragraph that treats the SchemeAndStackFoundations ids, would make the description complete.

## C03 — Three sentences still say that everything in Layer A1 holds over every base

The Summary says "The second proves the theorems valid over every base" (line 61), the guide says A1 "proves the structural theorems that hold over every base" (lines 71–72), and the layer opens with "Every statement is over an arbitrary base, nonreduced bases included" (line 365). A1.10 stands in that layer with a Noetherian ring `R` and an ideal in its Jacobson radical as standing hypotheses, and its part (2)(b) further needs an Artinian local ring or a henselian pair. A clause in the layer's opening, such as "except A1.10, which is over a Noetherian ring with an ideal in its Jacobson radical", would make the three sentences true again.

## C04 — The roadmap's lists do not record what the new sections use, nor the roadmap that uses them

Layer A1's Dependencies (lines 941–942) name neither JacobianChallenge Layer C nor EllipticSurfacesAndUniruledness, which A1.10 uses (§C.2 and §0.4); Layer A2's Dependencies (lines 1336–1337) name SchemeAndStackFoundations Layers 1 and 5 but not Layer 0, which A2.11 uses (§0.9). `## Exact supplier contracts` has no entry for EllipticSurfacesAndUniruledness §0.4, JacobianChallenge §C.2 or SchemeAndStackFoundations §§0.9, 4.27 and 4.28, and `## Downstream consumers` none for AbelianDualityAndLiftingPartII, which uses A1.10 in its 2.4 and A2.11 in its 3.7. A reader of the lists alone would not learn that this roadmap now depends on EllipticSurfacesAndUniruledness at all. One appended line in each list would be true and is what the rule on supplier additions allows.

## N01 — A1.10's *Needs:* line lists a declaration the route does not use and omits Mathlib inputs it does use

Lines 920–923 list `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, which the text mentions only to say why it does not apply. They omit what remark (I) and route (a) rest on: the openness of the quasi-finite locus and "proper and locally quasi-finite implies finite" (Mathlib's `AlgebraicGeometry/ZariskisMainTheorem.lean`), and the effective-epimorphism instance for a flat, quasi-compact, surjective morphism, which the route names by its file only.

## N02 — The [Stacks] entry of the References does not list the ten tags that A2.11 adds

Tags 01ZM, 055F, 055I, 05F4, 0D2S, 01Z6, 07RP, 07RR, 0B8W and 09MT are cited in A2.11 and absent from the entry.

## Previous findings

- none: the previous report, of `e1bce95`, had no finding (P1 or P2). Of its small corrections, the one on the order against #9836 is settled (the description now gives the order of this folder as #9810, this pull request, #9836, #9835, #9838); the others stand, the folder being unchanged, and are C01–C04, N01 and N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.10(2)(b), Artinian step, against §4.27 as revised | `R = k[ε]/(ε²) → k`, `X` lifting an elliptic curve `E`; kernel `(ε)` | §4.27 needs a kernel killed by the maximal ideal: `(ε)` is. `N = pr^*T_E ≅ O`, `H¹(E × E, O) ⊗ J = k²`, axis restrictions `(a, b) ↦ a`, `↦ b`: both `0`, so `ob = 0`. | Uses (a) and the first half of (c) only; revised (b) not used | None |
| A1.10(2)(b), henselian step, against §4.28 as revised | condition of §4.28(a): every surjection with kernel killed by the maximal ideal; A1.10 lifts along principal kernels | Kernel of dimension `n` filtered in `n` principal steps; each step lifts the given graph (a graph by (I), a group law by (a), `ob = 0`). §4.28(a)'s new clause (an open `V ⊆ Y` flat over `S`) is not what A1.10 invokes. | Condition of §4.28(b) met | None |
| A1.10(1), homomorphisms; `eq_of_restrict_jacobson` | `R = ℤ_(5)`, `I = (5)`; `R = ℤ`, `I = (5)` | `ℤ_(5)`: `V(I) = {(5)}` meets the one component. `ℤ`: `(5) ⊄ Jac(ℤ) = 0`, yet `Spec ℤ` is connected and A1.9(3) still gives injectivity. | Holds; Noetherian hypothesis not needed for this case | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `e1bce95`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.10 | SchemeAndStackFoundations §3.8 | yes, on main | yes | invariant differentials |
| A1.10 | SchemeAndStackFoundations §4.1 | yes, on main | yes | torsors of lifts |
| A1.10 | SchemeAndStackFoundations §4.27 | yes, added by this pull request | yes | (a) and (c), reread at this head after its revision |
| A1.10 | SchemeAndStackFoundations §4.28 | yes, added by this pull request | yes | (b), reread at this head after its revision |
| A1.10 | JacobianChallenge §C.2 | yes, on main | yes | semicontinuity |
| A1.10 | EllipticSurfacesAndUniruledness §0.4 | yes, on main | yes | Künneth |
| A2.11 | SchemeAndStackFoundations §0.9 | yes, on main | yes | limits of schemes |

- Change since `e1bce95`: 0 lines in the folder; outside it, the supplier sections §§4.27 and 4.28 of SchemeAndStackFoundations changed and were reread against A1.10's uses.
- Pull request text: the title and every sentence of the description that bears on this folder checked against the head (two sections at the ends of Layers A1 and A2, one declaration appended, six files in four supplier folders, one record file): all true; one omission (C02).
- Other open heads read: #9810 adds A1.10, A2.11 and A2.12 to this README; #9836 adds A2.12.
- Dependency check: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and no error; no `set_option`; `core = true`.
- Record: 144 lines added against the merge base, none removed; no layer, item or declaration removed; no unit of the folder changes fingerprint.
- Seeded sample: none of the sampled targets lies in changed or affected text.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory as in the previous review, and the additions of #9810 and #9836 to this README at their heads; nothing shared.

Source independence: changed passages only; no passage of the folder changed since `e1bce95`, so none was compared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: A1.10 extends the rigidity theorems of A1.2 (Kass; Milne 2022; Katz, as the README cites them) to ideals in the Jacobson radical, and A2.11 is limit descent (Stacks, Chapter 32). The README of AbelianDualityAndLiftingPartII uses both to lift polarised abelian schemes along henselian pairs toward function-field Birch–Swinnerton-Dyer. This rests on the two READMEs and the Stacks lemmas read.

Scope: mainstream mathematics — field: algebraic geometry (abelian schemes). The Artinian case of A1.10(2) is Oort, Compositio Math. 23 (1971), 265–296, Proposition 2.2.6, venue read on Numdam. The rest of A1.10 derives from A1.2, A1.9 and supplier sections, and A2.11 from the Stacks project's limit lemmas. No cited author matches CBirkbeck.

## Not verifiable

- Oort, Compositio Math. 23 (1971), §2.2, which the `Scope:` line (carried from the previous review, as the rule for a re-review requires) names for A1.10(2)(b): not opened in this review; the README does not cite it for A1.10.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its folders flagged a `#check` command added to AdicSpacesPartIV's `Suggested.lean`; that folder is the pull request's own, has a review of its own, and nothing in AbelianSchemesAndArithmeticModuli depends on the line.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
