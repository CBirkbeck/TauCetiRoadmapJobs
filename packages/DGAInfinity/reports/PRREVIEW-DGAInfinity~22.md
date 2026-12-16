# Review of DGAInfinity (pull request #6567 at c6cafab)

**Verdict:** accepted

**Summary.** An incremental re-review of the 90 lines changed since `311e255`. The change is a merge of `main` into the branch: it brings §8.5 (gauge invariance of degree-one matric Massey products), the ProfiniteCohomologyPartII entry of Downstream consumers and the renamed Tau Ceti declaration `LinearMap.IsConilpotent.coalgHomEquiv`; the pull request's own contribution to this folder is unchanged (§5.6 and its three list entries, 46 added lines against `main`). I recomputed §8.5's route and its three Checks and they are right; the earlier conflict with `main` is resolved with both entries kept. No finding: the folder is accepted, with one small correction (the description still announces that conflict) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The description still says the pull request conflicts with `main`; the branch has merged `main` and the conflict is gone

The description says "This pull request conflicts with `main` in one place only, in that folder: `main` has a ProfiniteCohomologyPartII entry (added by #5319) right after the McKaySkewGroup entry of Downstream consumers". At this head the branch contains `main`: a trial merge with `main` (`8cfa2e6`) is clean, and Downstream consumers has the ProfiniteCohomologyPartII entry (lines 1936–1937) followed by the TensorTriangularGeometryDictionary entry (lines 1938–1940). A reader is told to expect a conflict that no longer exists.

Replace the sentence by, for example: "The branch has merged `main`; Downstream consumers keeps `main`'s ProfiniteCohomologyPartII entry and this roadmap's entry after it." The rest of the description's account of this folder (§5.6, the Downstream consumers entry, the Neeman entry in References, the From Mathlib line, nothing else) agrees with the head: against `main` the folder differs by exactly those 46 added lines. The title needs no change.

## N01 — The *Needs:* line of §5.6 omits the two library facts its route uses

The route uses the exactness of `Hom(−, W)` along distinguished triangles (the instance that `CategoryTheory.preadditiveYoneda.obj W` is homological, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`) and the five lemma for abelian groups (`Mathlib/Algebra/FiveLemma.lean`). Naming them would point an implementer straight at them. Unchanged since the previous two reviews.

## Previous findings

The previous report (at `311e255`, accepted) had no finding (no R-numbered point). Its small correction and format note, and the point it carried:

- C01 (description places the conflict with #5319, since merged) — partly repaired: the description now names `main`, and the branch has merged `main` keeping both entries; the sentence is out of date again, this report's C01.
- C03 of the review before it (untouched text: §0.2 named `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`) — repaired by the merge: "`LinearMap.IsConilpotent.coalgHomEquiv`" at lines 294, 931 and 2068, the name at the pinned Tau Ceti.
- N01 — not repaired; kept as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §8.5: the corner `κ(δ)_{0n}` is a cocycle | general `n ≥ 2`, `δ` strictly upper, `κ` supported at `(0,n)` | `dκ = κδ − δκ`; `(κδ)_{0j} = κ_{0n}δ_{nj} = 0` (row `n` zero), `(δκ)_{in} = δ_{i0}κ_{0n} = 0` (column `0` zero) | `dκ = 0` | none |
| §8.5: `κ(δ′) = G⁻¹κ(δ)G = κ(δ)` and adjacent blocks `a_i + du_i` | `G = 1 + U` | `κU`: `κ_{0n}U_{nj} = 0`; `Uκ`: `U_{i0}κ_{0n} = 0`; first superdiagonal of `G⁻¹δG` is `a_i`, of `G⁻¹dG` is `du_i` | holds | none |
| §8.5: clearing the corner, `κ(δ″) = κ(δ′) − (db)E_{0n}` | `b = δ′_{0n}` | cross terms `bE_{0n}δ′` (row `n` of `δ′`) and `δ′bE_{0n}` (column `0`) vanish; `(bE_{0n})² = 0`; adjacent blocks untouched since `n ≥ 2` | same class, `δ″_{0n} = 0` | none |
| §8.5 Check, `n = 2` | `3 × 3` blocks, `G⁻¹ = 1 − U + U²` | `δ′_{02} = a_1u_2 − u_1a_2 − u_1du_2`; `(a_1+du_1)(a_2+du_2) = a_1a_2 + a_1du_2 + du_1a_2 + du_1du_2 = a_1a_2 + d(u_1a_2 − a_1u_2 + u_1du_2)` | both sides agree | none |
| §8.5 Check, no division | `n = 2` | `(U²)_{02} = u_1u_2`, `U³ = 0`, so `exp(U)` has `U²/2`; `G⁻¹ = 1 − U + U²` has integer coefficients | as stated | none |
| §8.5 Check, `Λ(x)`, `|x| = 1`, `d = 0` | `n = 2`, `a = (x, x)` | only system has value `[x·x] = 0`; `du = 0` for every `u`, so `V(a) = V(a + du)` trivially | `V(x, x) = {0}` | none |
| §8.5 sign remark, `α = −δ` | — | `dα − α² = −dδ − δ² = −κ(δ)`; adjacent blocks `−a_i` | value negated, as stated; agrees with Convention 10 and §5.3's `dδ + δ∘δ = 0` | none |
| §§0.2, 4.1, From Tau Ceti: `LinearMap.IsConilpotent.coalgHomEquiv` | the declaration at the pin | `{F // deconcatenation ∘ F = (F ⊗ F) ∘ Δ} ≃ (C →ₗ[R] N)`, by projection on letters | "coalgebra maps correspond to their Taylor components": matches | none |

The rows of the previous reviews for the untouched statements (§5.6 and the From Mathlib bullet among them) stand as in the previous review, of `311e255`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (lines 1936–1937) | ProfiniteCohomologyPartII §0.4 | on `main`, "0.4 Independence of representatives" | yes: its route is §8.5's gauge for `1 × 1` blocks in continuous cochains, and its *Needs:* cites DGAInfinity §8.5 | a consumer entry, not a supplier; no edge upward |
| §8.5 *Needs:* | DGAInfinity §§1.1–1.2 (own) | lines 393, 424 | yes | no other roadmap cited |

- Source locators checked against the text: 0 this round; §8.5, the one seeded target in the changed passages, cites no source and proves its statement by the route given, which was recomputed (table).
- Library declarations opened at the pin: 4 Tau Ceti (`LinearMap.IsConilpotent.coalgHomEquiv` in `LinearAlgebra/TensorCoalgebra/Cofree.lean`; `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra` in `Algebra/Homology/DG/Algebra/Defs.lean`; `TauCeti.DGCategory` in `CategoryTheory/DG/Basic.lean`). The old name `coalgHomEquivTaylor` occurs nowhere at the pin or in the README.
- Cross-roadmap citations resolved: 1 (ProfiniteCohomologyPartII §0.4). Conventions 7 and 10, cited by §8.5, are at lines 115 and 175 and say what §8.5 uses.
- Record: against `main` the folder differs by 46 added lines and 0 deletions; 12 layers kept; §8.5 is `main`'s section under its id; no Lean declaration changed; outside the pull request's two folders the pull request changes nothing (the three-dot diff against `main` is empty there).
- Pull request text: title and description read against the head; one sentence out of date (C01).
- Trial merge with `main` (`8cfa2e6`): clean. The three other open pull requests that change this folder are reported as merging cleanly with this head.
- Automatic checks: all passed for this folder. Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`. The lead that `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` (README line 235) is declared nowhere is wrong: `Suggested.lean` declares it at line 81.
- Elaboration: `Suggested.lean` (unchanged) elaborates with three `sorry` warnings only (lines 101, 114, 125).

Overlap check: read ProfiniteCohomologyPartII (§0.4 and its DGAInfinity contract) for the merged passages; the scopes of LocalizationOfDGCategories, HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels and GrothendieckEulerForms were read for the earlier reviews and not read again, the change adding no object of this pull request's own; the generic gauge invariance is owned by DGAInfinity §8.5 and ProfiniteCohomologyPartII §0.4 cites it for continuous cochains; nothing else shared.

Source independence: changed passages only; 2 passages (§8.5's statement and its route) compared with 0 sources, since §8.5 cites none and its text is `main`'s own; no layer added, removed or reordered, contents not compared.

Research link: §5.6 is the thickness of compact objects that Neeman (1992) uses for the Thomason–Trobaugh–Yao localization theorem and that TensorTriangularGeometryDictionary builds compactly generated localization on; the roadmap's headlines are Kadeishvili's theorem, Keller's derived Morita theory (1994) and Koszul duality. Rests on the README and Neeman1992.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
