# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `b9c2d6d`, and a check of the title and description against this head. The one changed line is the *Needs:* line of §RD.5.116 (Zarhin's trick), which now names AbelianSchemesAndArithmeticModuli before each of its five section citations; the five sections exist on `main` under those ids and titles and state what the unit uses, and the line now reads as it does on `main`. The description now records the leftover wording in the supplier's table of consumers, which settles the carried correction. No finding; no small correction and one format note, not blocking. Nothing is left for a human to decide.

## N01 — Step 3 of the proof sketch of §RD.7.23 is not a step of the proof

Carried over (line 14016). It records what Katz–Messing's Theorem 2 does not give; it would read better as a remark after the sketch, so that the route has two steps.

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (behind a paywall; no cached text quotes it). Does it assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does? Unchanged since the previous four reviews.

## Previous findings

The previous review (of `b9c2d6d`) had no finding; its other remarks, one by one:

- C01 — repaired: the description now says the row of NoncommutativeAndEquivariantIwasawa §F.6.3, "a folder this pull request does not change, still lists 'the monodromy theorems for general Frobenius lifts and imperfect residue fields'", and gives the wording that would agree.
- N01 — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.5.116 Zarhin's trick, whose *Needs:* line changed (statement, API bullet and Checks untouched) | `dim A = 0, 1, g`; `λ = [2]` on an elliptic curve, `m = 2`; `c = 3` and `c = 2` | `dim (A × A^∨)^4 = 4·2g = 8g`: 0, 8. `c = 3 = 1+1+1+0`, `3 ≡ −1` mod `m² = 4`, `1 + c = 4 ≡ 0`. `c = 2`: `1 + c = 3 ≢ 0` mod 4, pairing nontrivial | Agree with the API bullet and the Checks; none |
| The same line: each citation names the roadmap | the line at `b9c2d6d`, at this head, and on `main` | `b9c2d6d`: roadmap named once, four bare `§A…` ids after it; head: named five times; `main`: identical to the head | Same five sections cited; none |

The rows for untouched statements stand as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.5.116 | AbelianSchemesAndArithmeticModuli §A1.1 *Products, base change and relative dimension* | yes, on main | yes: products and base change of abelian schemes, `g_{A×B} = g_A + g_B`, `g_{A_T} = g_A ∘ (T → S)` | gives `8·dim A` and its base change |
| §RD.5.116 | AbelianSchemesAndArithmeticModuli §A2.2 *The dual abelian scheme and the Poincaré bundle* | yes | yes: `A^∨` over any base, with base change of the dual | none |
| §RD.5.116 | AbelianSchemesAndArithmeticModuli §A3.3 *Quotients by finite locally free subgroups* | yes | yes: the quotient by a finite locally free closed subgroup is an abelian scheme, compatible with base change; no reducedness assumed | covers inseparable kernels |
| §RD.5.116 | AbelianSchemesAndArithmeticModuli §A3.6 *Theta groups and polarized descent* | yes | yes: theta group of a rigidified line bundle, commutator pairing on `K(L)` as a morphism of group schemes, descent | none |
| §RD.5.116 | AbelianSchemesAndArithmeticModuli §A3.11 *Principally polarized quotients and spreading* | yes | yes, for the use named (field quotient input): over an algebraically closed field, an isogeny to a principally polarised quotient of degree `h⁰(L)` | the relative case is the unit's own graph construction |

- Source locators checked against a text: none; the changed line cites no source. The seeded sample names only kinds of statement and none falls in the changed line.
- Library declarations opened at the pin: 1, `Nat.sum_four_squares` (`Mathlib/NumberTheory/SumFourSquares.lean`), named on the changed line.
- Cross-roadmap citations resolved: 5 (table), against AbelianSchemesAndArithmeticModuli on main, which this pull request does not change and which is earlier in the merge order.
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added; this change adds or removes no heading.
- Title and description against the head: 29 files changed under `TauCetiRoadmap/`, the 24 README files and 5 `Suggested.lean` files the description names; its sentences on this folder (the overview, §§RD.2.31–RD.2.33, the scope paragraph, the six new units, the consumer row of NoncommutativeAndEquivariantIwasawa §F.6.3) are true of the head; the changed line agrees with `main`, so it is no change of the pull request that the description must state.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 35 roadmaps, 167 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Files changed outside the folder against the base: only the roadmap folders the pull request names as its own. Another open pull request conflicts with this one in AutomorphicCongruences, not in this folder; two other open pull requests also add AlgebraicModuliForArithmeticGeometry §7.10.3, and the second to merge renumbers its addition and its citations.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); nothing shared.

Source independence: changed passages only; 1 passage (the *Needs:* line of §RD.5.116) compared with 0 sources, since it consists of section ids, the supplier's own headings and a library name; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2005); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and de Jong (1998) to the Bessel-isocrystal, potential-automorphy and pro-étale roadmaps that cite them. Rests on the README and the three sources read.

## Not verifiable

- Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7 (step 1 of §RD.7.23): behind the publisher's paywall; unchanged since the previous review.
- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (§RD.5.118): behind the publisher's paywall, cited by locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
