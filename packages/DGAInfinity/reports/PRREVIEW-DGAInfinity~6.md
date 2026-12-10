# Review of DGAInfinity (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `32c9f79`. Accepted. The new §8.5 (gauge invariance of degree-one matric Massey products) is true as stated, over every commutative ring and with or without a unit. Every step of its route was recomputed by hand and checked in a free DG algebra for n = 2, 3 and 4, its three Checks hold, and neither the pinned libraries nor another roadmap already states it. The added consumer line is accurate. There are three small corrections and one format note, none blocking: the reduction of the DG-category case, the sign translation, and a Tau Ceti name in untouched §0.2 that the pin does not have. Nothing is left for a human to decide.

## C01 — The DG-category case does not follow from the algebra case applied to the matrix algebra; it follows from the route run there

An implementer who uses the algebra statement as a black box proves the invariance of a different set. In the matrix DG algebra `M` of all the objects, the algebra case lets each block `δ_{ij}` be any element of degree one of `M`. Its defining systems and values are therefore not confined to morphisms from `X_j` to `X_i`, or from `X_n` to `X_0`. Witness: one object `Y` with `End(Y) = k⟨x⟩/(x³)`, `|x| = 1`, `d = 0`, families `X_i = (Y)`, `n = 3`, `a_1 = x`, `a_2 = a_3 = 0`. Taking `δ_{02} = 0` and `δ_{13} = x` placed as a morphism from `X_0` to `X_1` gives an algebra-case value `x²` in the block from `X_0` to `X_0`. That value is not a category value: the category values are the multiples of `x²` in the block from `X_3` to `X_0`. What does hold is visible in the route: `G` and `dG` have their blocks among the morphisms from `X_i` to `X_{i−1}`, so `δ′` and `δ″` keep every block `δ_{ij}` among the morphisms from `X_j` to `X_i`.

The smallest change, in the second paragraph of §8.5 (line 1546): in place of "apply the algebra case to the unital DG algebra of matrices of morphisms between the objects of all the families", say "run the route in the DG algebra of matrices of morphisms between the objects of all the families, indexed by their disjoint union; it keeps each block `δ_{ij}` among the morphisms from `X_j` to `X_i`". That algebra is Tau Ceti's Keller-ordered endomorphism DG algebra (`TauCeti.DGEnd.isDGAlgebra`) of the sum of these objects in `TauCeti.DGAdditiveClosure`, and the *Needs:* line could name both.

## C02 — The translation to the sign `dα = α²` does not say which value it negates

In §8.5, line 1538, "apply the statements to `α = −δ`, which replaces `a` by `−a` and every value by its negative" is right only when the value of an `α`-system is the class of the corner of `dα − α²`. When it is the class of `Σ α_{0m} α_{mn}`, it is not negated. Witness for `n = 2`: `α` has adjacent blocks `−a_1`, `−a_2`; the corner of `dα − α²` is `−a_1a_2`, the negative of the value `[a_1a_2]` of `δ`, but `Σ α_{0m}α_{mn} = a_1a_2`. The two conventions are both in use. The consumer that this change serves, ProfiniteCohomologyPartII §0.3, keeps the equation of §8.5 and negates the value. One clause would fix it: "every value, taken as the class of the corner of `dα − α²`, by its negative". The invariance statement is unaffected.

## C03 — Untouched text: §0.2 (line 294), §4.1 (line 931) and the supplier contract From Tau Ceti (line 2025) name `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not have

A reader who looks up the bijection between coalgebra maps into the tensor coalgebra and their Taylor components finds nothing under that name. At the pin the bijection is `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`). Coalgebra maps `C → Tᶜ(N)`, for a conilpotent coassociative coproduct on `C`, correspond to linear maps `C → N`. A separate pull request could name it in the three places. As Convention 14 requires for a name that does not begin `TauCeti.`, it would also be listed under From Tau Ceti.

## N01 — The sign of §8.5's value beyond `n = 2` is pinned by no Check

The third Check (`V(x, x) = {0}` in `Λ(x)`) also holds with the opposite sign of the value. A Check that would fail under it uses the Heisenberg algebra of the Layer 8 Examples: `V(a, a, b) = {−[ac]}` in the sign of §8.5, while the triple Massey product there is `{[ac]}`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.5 corner is a degree-2 cocycle | general `δ`, `κ` supported at `(0,n)` | `dκ = d(δ²) = κδ − δκ`; `(κδ)_{0j} = κ_{0n}δ_{nj} = 0`, `(δκ)_{in} = δ_{i0}κ_{0n} = 0` | true |
| §8.5 gauge identity `κ(δ′) = G⁻¹κ(δ)G` | free DG algebra on `δ_{ij}`, `u_i` (and their `d`), n = 2, 3, 4 | both sides equal as noncommutative polynomials; `GG⁻¹ = G⁻¹G = 1` | true |
| §8.5 adjacent blocks of `δ′`, strict upper triangularity | same probe | `δ′_{i−1,i} = a_i + du_i`; all entries on/below diagonal zero | true |
| §8.5 clearing the corner | same probe | `κ(δ″) = κ(δ′) − (db)E_{0n}`; value `[κ_{0n} − db] = [κ_{0n}]` | true |
| §8.5 nonunital case | `G` over `k ⊕ A` | each entry of `G⁻¹δG`, `G⁻¹dG` has a factor in `A`; `d(1) = 0` | entries in `A`; true |
| §8.5 integrality | n = 2 | `G⁻¹ = 1 − U + U²`; `exp(U)` would need `U²/2`, `U²_{02} = u_1u_2` | holds over `𝔽₂`, `ℤ/8` |
| Check 1 (n = 2) | probe, by hand | `δ′_{02} = a_1u_2 − u_1a_2 − u_1du_2`; `(a_1+du_1)(a_2+du_2) − a_1a_2 = d(u_1a_2 − a_1u_2 + u_1du_2)` | true |
| Check 3 | `Λ(x)`, `d = 0` | `du = 0` so trivial; value `[x²] = 0` | true; sign-blind (N01) |
| §8.5 category case | `k⟨x⟩/(x³)`, n = 3, `a = (x, 0, 0)` | algebra case: `x²` in block `X_0 → X_0`; category: `k·x²` in `X_3 → X_0`; route keeps supports | statement true; reduction C01 |
| §8.5 sign translation | n = 2, `α = −δ` | corner of `dα − α²`: `−a_1a_2`; `Σ α_{0m}α_{mn}`: `a_1a_2` | ambiguous (C02) |
| Sign against Layer 8 Examples | Heisenberg `Λ(a,b,c)`, `dc = ab`, n = 3 | §8.5: `δ_{13} = −c + z`, value `−[ac]`; Tau Ceti triple: `ub + ac`, `[ac]` | opposite signs (N01) |
| Consumer use (ProfiniteCohomologyPartII §0.4) | n = 1, 2; `C•_cts(Γ,R)` | consumer value `−Σ a_{0m}a_{mn}` = −(§8.5 value), same equation; n = 1: empty sum | invariance transfers; true |
| Duplication by object | Tau Ceti `masseyProduct`, triple `exists_a_eq` (private), `ContCohomology.DefiningSystem` | scalar, union over representatives / n = 3 only / no gauge | no matric gauge statement at pin |
| Headline theorems (unchanged) | `Suggested.lean` | three `sorry` theorems, lines 101, 114, 125 | elaborate; no change |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | Tau Ceti `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra` | yes, `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean` | yes: `d(ab) = da·b + (−1)^p a·db` | |
| §8.5 | Tau Ceti `TauCeti.DGCategory` | yes, `TauCeti/CategoryTheory/DG/Basic.lean` | yes | matrix algebra not named (C01) |
| §8.5 | §§1.1–1.2 (own) | yes | yes: DG algebras, DG categories | |
| Downstream consumers (line 1899) | ProfiniteCohomologyPartII §0.4 | yes, at this head | yes: §0.4 calls itself the specialization of DGAInfinity §8.5 | consumer's value has the opposite sign |

Downstream use: ProfiniteCohomologyPartII §0.4 (independence of representatives on continuous cochains), 5 clauses: the DG algebra `C•_cts(Γ, R)` → ProfiniteCohomologyPartII §0.1, a unital DG algebra over `ℤ` as §8.5 requires; degree-one cocycles `a_{i,i+1}` → §8.5 with `p_i = 1`; degree-zero `u_i` → §8.5; defining equation `da = −Σ a a` → §8.5's `κ = 0` off the corner; value up to a global sign, `n ≥ 2` → §8.5 (`n = 1` is the empty sum).

- Source locators checked: the change cites none. Harpaz–Wittenberg, *The Massey vanishing conjecture for number fields*, §7 p. 26 (the consumer's locator for the same fact), read for the wording comparison: HW lines 1092–1098.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra` (`DG/Algebra/Defs.lean`); `TauCeti.DGCategory` (`CategoryTheory/DG/Basic.lean`); `TauCeti.DGEnd`, product in Keller's order (`CategoryTheory/DG/EndAlgebra.lean`); `TauCeti.DGAdditiveClosure` (`CategoryTheory/DG/AdditiveClosure/Basic.lean`); `TauCeti.AInfinityAlgebra.MasseyDefiningSystem`, `masseyProduct` (`AInfinity/Algebra/Massey/Higher.lean`); triple-product representative changes (`AInfinity/Algebra/Massey.lean`); `TauCeti.ContCohomology.DefiningSystem`; `LinearMap.IsConilpotent.coalgHomEquiv` (`LinearAlgebra/TensorCoalgebra/Cofree.lean`). That is 9.
- Cross-roadmap citations resolved: 1 (ProfiniteCohomologyPartII §0.4 at this head). §8.5's *Needs:* names no other roadmap.
- Record against the merge base: 12 layers before and after; 51 lines inserted and 0 deleted; no layer or item removed or retitled; §8.5 is the next free id after §8.4, before Layer 8's Examples.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass; nothing changed outside the pull request's own ten folders. `Suggested.lean` is unchanged, and `lake env lean` gives only the three `sorry` warnings.
- Free DG algebra probe: four identities, each verified for n = 2, 3 and 4.
- Pull-request text against the head: the DGAInfinity row of the table, the note "A sign to be aware of", "README files only" and the shared-folder order with the other open revision of this roadmap all agree with the diff.

Earlier review: the previous AI review of this folder was of another open revision of this roadmap (the Layer 11 extension), whose text this head does not contain. It had no findings, and its corrections concern that text, so nothing here repairs or carries them.

Overlap check: read LocalizationOfDGCategories, RealizationAndSimpleMindedCollections (open), HochschildHomologyAndHKR, ZigzagPreprojective, StablePeriodicCurved (main), and searched every roadmap on main and every open head for Massey products together with gauges or representatives. Nothing shared: the only other statement of the invariance is ProfiniteCohomologyPartII §0.4, which names DGAInfinity §8.5 as its owner. The "gauge" of ZigzagPreprojective concerns scalar parameters of quiver relations.

Source independence: changed passages only: 4 passages of §8.5 (the definition, the statement, the route, the Checks) compared with 1 source (Harpaz–Wittenberg §7, p. 26) and with the docstrings of Tau Ceti's Massey files; none shared beyond formulas. The change cites no source locator, so there is no largest share. It adds no layer, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's theorem, the `A∞` Whitehead theorem, Keller's derived Morita theorem (Keller 1994) and relative Koszul duality. The added §8.5 supplies the integral independence of representatives that ProfiniteCohomologyPartII uses with Dwyer's criteria for the Massey vanishing conjecture (Harpaz–Wittenberg 2023). Rests on the README (overview, Layer 8) and HW §7.

## Not verifiable

- May, *Matric Massey products* (J. Algebra, 1969) was not read. Its sign convention was not compared with §8.3 or §8.5, so C02 is stated without reference to it.
- The seeded-sample targets other than §8.5 lie in untouched text that the change does not affect, and were not re-read against their sources this round.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere. `Suggested.lean` does declare it, as `def InternalGrading.IsHomogeneous` inside `namespace TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none
