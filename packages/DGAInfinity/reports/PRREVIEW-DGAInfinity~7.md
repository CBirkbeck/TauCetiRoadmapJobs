# Review of DGAInfinity (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `32c9f79`. Accepted. The new §8.5 (gauge invariance of degree-one matric Massey products) was recomputed step by step: the cocycle property of the corner, the gauge identity, the adjacent blocks, the clearing of the corner, the nonunital case and the three Checks all hold over every commutative ring, and no roadmap or pinned library already states it. The added consumer line is accurate. The folder's text is the one the previous review read, so its three small corrections and one format note stand unrepaired; none blocks, and nothing is left for a human to decide.

## C01 — The DG-category case of §8.5 follows from the route run in the matrix algebra, not from the algebra statement applied to it

An implementer who applies the algebra statement as a black box proves the invariance of a larger set. In the DG algebra `M` of matrices of morphisms between all the objects, the algebra case lets a block `δ_{ij}` be any element of degree one of `M`, not only a morphism from `X_j` to `X_i`. Witness: one object `Y` with `End(Y) = k⟨x⟩/(x³)`, `|x| = 1`, `d = 0`; `n = 3`, every family `(Y)`, `a = (x, 0, 0)`. The category values are the classes `c·x²` in the block from `X_3` to `X_0` (`δ_{13} = cx`, value `δ_{01}δ_{13} = c·x²`). In `M`, taking `δ_{13}` to be `x` placed as a morphism from `X_0` to `X_1` gives the value `x²` in the block from `X_0` to `X_0`. So the two sets differ, and an equality of the larger sets says nothing about the smaller. Projecting to the blocks does not help: `e_i d(δ_{ij}) e_j = −Σ e_i δ_{im} δ_{mj} e_j` is not `−Σ (e_i δ_{im} e_m)(e_m δ_{mj} e_j)`. The category statement itself is true, because `G` and `dG` have their blocks among the morphisms from `X_i` to `X_{i−1}`, so `δ′` and `δ″` keep each block among the morphisms from `X_j` to `X_i`.

The smallest change, in the second paragraph of §8.5 (lines 1545–1547): for "apply the algebra case to the unital DG algebra of matrices of morphisms between the objects of all the families" write "run the route in the unital DG algebra of matrices of morphisms between the objects of all the families; it keeps each block `δ_{ij}` among the morphisms from `X_j` to `X_i`".

## C02 — The translation to the sign `dα = α²` in §8.5 does not say which value it negates

In the first paragraph of §8.5 (line 1538), "apply the statements to `α = −δ`, which replaces `a` by `−a` and every value by its negative" is right when the value of an `α`-system is the class of the corner of `dα − α²`, and wrong when it is the class of `Σ α_{0m} α_{mn}`. For `n = 2`: `α` has adjacent blocks `−a_1`, `−a_2`; the corner of `dα − α²` is `−a_1a_2`, while `Σ α_{0m}α_{mn} = a_1a_2`, the value of `δ` itself. Tau Ceti's triple product uses the second reading (`du = ab`, `dv = bc`, value from `ub` and `av`), so a reader of §8.3 will assume it. One clause settles it: "every value, taken as the class of the corner of `dα − α²`, by its negative". The invariance statement does not depend on it.

## C03 — Untouched text: `README.md` §0.2 (line 294), §4.1 (line 931) and From Tau Ceti (line 2025) name `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not have

A reader who looks for the bijection between coalgebra maps into the tensor coalgebra and their Taylor components finds nothing under that name. At the pin it is `LinearMap.IsConilpotent.coalgHomEquiv` in `TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`: for a coassociative conilpotent coproduct on `C`, coalgebra maps `C → Tᶜ(N)` correspond to linear maps `C → N`. This is for a separate pull request.

## N01 — No Check of §8.5 pins the sign of the value beyond `n = 2`

The third Check (`V(x, x) = {0}` in `Λ(x)`) holds for either sign. One that would fail under the other sign: in the Heisenberg algebra of the Layer 8 Examples, `V(a, a, b) = {−[ac]}` (`δ_{13} = −c + z`, value `a(−c + z) + z′b`, and `az`, `z′b` are exact or zero), while the triple Massey product there contains `[ac]`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.5 corner is a cocycle | general `δ` with `κ` supported at `(0,n)` | `dκ = κδ − δκ`; `(κδ)_{0n} = κ_{0n}δ_{nn} = 0`, `(δκ)_{0n} = δ_{00}κ_{0n} = 0` | true |
| §8.5 `κ(δ′) = G⁻¹κ(δ)G` | `G` of degree 0, `d(G⁻¹) = −G⁻¹dG·G⁻¹` | `dδ′ + δ′²`: the terms `G⁻¹δ·dG`, `G⁻¹dG·G⁻¹δG`, `(G⁻¹dG)²` cancel; left `G⁻¹(dδ + δ²)G` | true |
| §8.5 `G⁻¹κG = κ` | `κ = κ_{0n}E_{0n}` | `(G⁻¹)_{i0} = 0` for `i > 0`, `G_{nj} = 0` for `j < n`, diagonal 1 | true |
| §8.5 adjacent blocks of `δ′` | first superdiagonal | `G⁻¹δG` contributes `a_i` (commutators sit two or more off the diagonal); `G⁻¹dG` contributes `du_i` | `a_i + du_i` |
| §8.5 clearing the corner | `δ″ = δ′ − bE_{0n}`, `n ≥ 2` | cross terms `δ′_{i0}b = 0`, `bδ′_{nj} = 0`, `E_{0n}² = 0`; value `[κ_{0n} − db] = [κ_{0n}]` | true; needs `n ≥ 2` as stated |
| §8.5 nonunital case | `G ∈ k ⊕ A` | `G⁻¹δG ∈ A` (ideal), `dG = dU ∈ A`, `d(1) = 0` | entries in `A` |
| Check 1 (`n = 2`) | by hand | `δ′_{02} = a_1u_2 − u_1a_2 − u_1du_2`; `d(u_1a_2 − a_1u_2 + u_1du_2) = du_1a_2 + a_1du_2 + du_1du_2` | true |
| Check 2 | `n = 2` | `U²_{02} = u_1u_2`, `exp(U) = 1 + U + U²/2`, `G⁻¹ = 1 − U + U²` | true |
| Check 3 | `Λ(x)`, `d = 0`, `n = 2` | `du = 0`; value `[x²] = 0` | true; sign-blind (N01) |
| §8.5 category case | `k⟨x⟩/(x³)`, `n = 3`, `a = (x,0,0)` | category: `k·x²` in block `X_3 → X_0`; matrix algebra: also `x²` in block `X_0 → X_0` | statement true; reduction C01 |
| §8.5 sign translation | `n = 2`, `α = −δ` | corner of `dα − α²`: `−a_1a_2`; `Σ α_{0m}α_{mn}`: `a_1a_2` | depends on reading (C02) |
| Sign against Layer 8 Examples | Heisenberg `Λ(a,b,c)`, `dc = ab`, `n = 3` | §8.5: `−[ac]`; Examples: `[ac]` | opposite (N01) |
| Consumer line (line 1899) | ProfiniteCohomologyPartII §0.3–0.4 at this head | same equation `da_ij = −Σ a_im a_mj`; consumer value `−Σ a_0m a_mn`, §8.5 value `+Σ`; `n = 1` empty sum | invariance transfers; line true |
| Headline theorems (unchanged) | `Suggested.lean` | three `sorry` theorems, lines 101, 114, 125 | elaborate; no change |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | §§1.1–1.2 (own) | yes | yes: DG algebras, DG categories, Convention 7 Leibniz sign | |
| §8.5 | Tau Ceti `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra` | yes, `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean` | yes | |
| §8.5 | Tau Ceti `TauCeti.DGCategory` | yes, `TauCeti/CategoryTheory/DG/Basic.lean` | yes | the matrix algebra is not named (C01) |
| Downstream consumers (line 1899) | ProfiniteCohomologyPartII §0.4 | yes, at this head | yes: §0.4 calls itself the specialization of DGAInfinity §8.5 | consumer's value has the opposite sign |

Downstream use: ProfiniteCohomologyPartII §0.4 (independence of representatives on continuous cochains), 5 clauses: the DG algebra `C•_cts(Γ, R)` → ProfiniteCohomologyPartII §0.1 (unital, over `ℤ`); degree-one cocycles → §8.5 with all `p_i = 1`; degree-zero `u_i` → §8.5; equation `da = −Σ aa` → §8.5's `κ = 0` off the corner; value up to a global sign, `n ≥ 2` → §8.5 (`n = 1` is the empty sum).

- Source locators checked: the change cites none; §8.5 is derived in its own route, which was recomputed.
- Library declarations opened at the pins: `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra`, `TauCeti.DGCategory`, `TauCeti.DGCategoryData`, `TauCeti.DGEnd.isDGAlgebra`, `TauCeti.DGAdditiveClosure`, `TauCeti.AInfinityAlgebra.MasseyDefiningSystem` and `masseyProduct` (`Massey/Higher.lean`), `TripleMasseyDefiningSystem` (`Massey.lean`), `LinearMap.IsConilpotent.coalgHomEquiv`: 10. None states a matric or gauge invariance.
- Cross-roadmap citations resolved: 1 (ProfiniteCohomologyPartII §0.4 at this head). Every roadmap on main and every open head was searched for matric Massey products with gauges or representatives: only the consumer.
- Record against the merge base: 12 layers before and after; 51 lines inserted, 0 deleted; §8.5 is the next free id after §8.4, placed before Layer 8's Examples; the README at the merge base mentions no `8.5`.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass; nothing changed outside the pull request's own ten folders. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings.
- Hidden text: the added lines hold no link title, HTML comment, zero-width or bidirectional character.
- Pull-request text against the head: the DGAInfinity row of the table, "7 new units in 6 supplier roadmaps", the note "A sign to be aware of", "README files only (10)" and the shared-folder line for the other open revision of this roadmap agree with the diff.

Earlier review: the previous AI review of this folder had no findings. Its small corrections C01, C02, C03 and its format note N01 are not repaired (the folder's text is unchanged since the head it read); they are carried above under the same numbers after being checked again.

Overlap check: read LocalizationOfDGCategories, RealizationAndSimpleMindedCollections (open), HochschildHomologyAndHKR, ZigzagPreprojective, StablePeriodicCurved (main); nothing shared. The only other statement of the invariance is ProfiniteCohomologyPartII §0.4, which names DGAInfinity §8.5 as its owner. The other open revision of this roadmap (the Layer 11 extension) merges cleanly with this head, and the description names it.

Source independence: changed passages only: 4 passages of §8.5 (the definition, the statement, the route, the Checks) compared with the consumer's §0.4 and with the docstrings of Tau Ceti's two Massey files; none shared beyond formulas. The change cites no source locator, so there is no largest share; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem, Keller's derived Morita theory (Keller 1994) and relative Koszul duality. The added §8.5 gives the integral independence of representatives that ProfiniteCohomologyPartII uses towards the Massey vanishing conjecture (Harpaz–Wittenberg). Rests on the README (overview, Layer 8) and the consumer's §0.4.

## Not verifiable

- May, *Matric Massey products* (J. Algebra 12, 1969) was not read; its sign convention was not compared with §8.5, so C02 is stated without reference to it.
- The targets of the seeded sample all lie in untouched text that the change does not affect; they were not read against their sources in this review of the change.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere, while `Suggested.lean` declares it (`def InternalGrading.IsHomogeneous` inside the roadmap's namespace).

## Source issues

- none

## For the human reviewers

- none
