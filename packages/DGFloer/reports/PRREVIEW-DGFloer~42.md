# Review of DGFloer (pull request #4332 at 1019a0f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `5dd5f38`. The changed passage of 1.1 (the cubical form of the degree-one Hurewicz isomorphism and its first two Checks) was recomputed from the pinned Tau Ceti's boundary conventions and comparison maps: a loop does go to minus the class of its `1`-cube, so the change replaces a false sentence of `main` by a true one, and no finding remains. There is one small correction (the four declarations the new text cites are on Tau Ceti's main branch but not at the commit this repository pins), two format notes on untouched text, and one question on the description; nothing new is left for a human to decide.

## C01 — The four declarations the new text cites do not exist at the pinned Tau Ceti

A reader who looks up the witnesses of the sign in the library this repository builds against finds none of them. `TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` and `GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz` (1.1, `README.md` lines 298 and 301), `TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop` (line 309) and `HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv` (line 315) occur nowhere at the pin of `lake-manifest.json` (Tau Ceti `2fd255d`, the same pin as `main`). They do exist on Tau Ceti's main branch (read at `361a4da`: `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Cubical.lean` and `TauCeti/AlgebraicTopology/Singular/Cubical/Comparison/Circle.lean`), with exactly the namespaces and statements the README gives them, and the description says "Tau Ceti main proves", so nothing asserted is false; the item's `*Needs:*` line names only declarations that are at the pin.

The names resolve once the pin moves past the commit that added them. Either merge after the pin is advanced, or say in the description that the four names are of Tau Ceti's main branch, later than the pin.

## N01 — Untouched text: source locators that are line numbers of a private text extraction

For example "`hatcher-at` lines 7250–7255" in the third Check of 1.1 (`README.md` line 318), directly after the changed Checks; 46 lines of the README carry such a locator. A reader holding the book cannot resolve them; here "items (iii) and (iv) of the proof of Theorem 2A.1" would. For a separate pull request.

## N02 — Untouched text: five layer headings lack a preceding blank line

`## Layer 0`, `## Layer 4`, `## Layer 7`, `## Layer 9` and `## Layer 10` (`README.md` lines 234, 911, 1759, 3164, 3328). For a separate pull request.

## Questions for the author

- The description attributes `∂c = c(0) − c(1)` to Massey. The pinned Tau Ceti has that boundary (`TauCeti.CubicalChain.boundary`, `Σᵢ (−1)^i (face i 0 − face i 1)` with `i` from 0), and the README attributes it to no one, so the text is right. Massey numbers the coordinates from 1, which with the same formula would give `c(1) − c(0)` on a `1`-cube: is the convention Massey's, or Tau Ceti's variant of it? Massey's text could not be read, so this is not a correction.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1: the cubical Hurewicz isomorphism sends a loop `γ` to minus the class of its `1`-cube | model interval `I`; a loop `γ` in `X` | Image `g` of the identity simplex: `∂g = [1] − [0]`; identity cube `c`: `∂c = [0] − [1]`; `g + c` a cycle, `H₁(I) = 0`, so `g ≡ −c`; push forward: `[σ_γ] ↦ −[c_γ]` | true; `main`'s "no sign" was false | none |
| 1.1: the comparison carries the class of the cube to Stage 8.3's class, the negative of Tau Ceti's | pinned `hurewiczHom_hom_one_eq_neg_hurewicz₁`; the row above | 8.3 class `= −[σ_γ]` (pinned theorem); inverse comparison of `[c_γ]` `= −[σ_γ]` (row above); equal | true | none |
| Orientation of the simplex of a path | pinned `One/Basic.lean`: source and target of the `1`-simplex of a path | `∂σ_γ = [γ(1)] − [γ(0)]`: the identification `Δ¹ ≅ I` keeps the order of the endpoints, so the row-one computation applies | consistent | none |
| Check, `S¹` | standard loop `ℓ`, cube `c_ℓ`, fundamental class `[S¹]` | inverse comparison of `[c_ℓ]` `= 8.3 class = −[S¹]`; Tau Ceti's class of `ℓ` is `[S¹]`; cubical isomorphism: `ℓ ↦ −[c_ℓ]`; transport of 8.3: `ℓ ↦ +[c_ℓ]` | true, and it separates the two signs | none |
| Check, model `1`-cube: cubical Hurewicz homomorphism `= −` cubical Hurewicz isomorphism on `π₁` | a loop `γ` | homomorphism: `γ ↦ [c_γ]` (pinned definition, the class of the cycle `γ`); isomorphism: `γ ↦ −[c_γ]` | true | none |
| Untouched consumers: `H₁(Ω²Q) ≅ π₃(Q)` (Proposition 5.11), `H₁(Ω²S³) ≅ ℤ` (Layer 5), the scope list | sign `±1` on an isomorphism | `−e` is an isomorphism iff `e` is; the pinned `doubleFirstCubicalHomologyAddEquiv` composes with the same comparison and states no sign | unaffected | none |

- Seeded sample: only "1.1 Hurewicz in degree one" lies in the change. Its locators were read: Hatcher Theorem 2A.1 and items (iii), (iv) of its proof (`hatcher-at` lines 7230–7258); the Hurewicz step `H₁ ≃ π₃(Q)` in the proof of Proposition 5.11 (`bdho-cotangent` lines 4154, 4189). The other fourteen targets are untouched and unaffected.
- Library declarations opened at the pin: `TauCeti.CubicalChain.boundary` (`Singular/Cubical/Chains.lean`), `TauCeti.singularCubicalHomologyIso` and its `hom`/`inv` lemmas (`Singular/Cubical/Comparison/Basic.lean`), `GenLoop.cubicalHurewicz`, `HomotopyGroup.cubicalHurewiczHom` (`Homotopy/Hurewicz/Cubical.lean`), `HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁` (`Homotopy/Hurewicz/One/Comparison.lean`), `TauCeti.MooreLoopSpace.doubleFirstCubicalHomologyAddEquiv` (`Homotopy/LoopSpace/FirstHomology.lean`). Seven, all present; the four new names are absent at the pin and present on Tau Ceti main at `361a4da` (C01), where their statements were read and agree with the README.
- Affected untouched passages read: the overview (line 72), the Layer 5 example (line 830), the scope list (line 3980), the supplier contract for the double loop space (line 4334), the consumers StableHomotopyKTheory and MorseNovikov (lines 3774–3777). All use the isomorphism only; none states a sign.
- The record: no layer, item, heading or Lean declaration removed, retitled or added; the cubical form keeps its place in 1.1 with its statement.
- Elaboration of `TauCetiRoadmap/DGFloer/Suggested.lean`: seven `sorry` warnings (lines 83, 109, 142, 165, 195, 218, 244), nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The change adds no supplier and no `*Needs:*` entry. The automatic checks all pass.
- Nothing changes outside `TauCetiRoadmap/DGFloer/`. The ten other open pull requests that touch this roadmap merge cleanly with this head; no cited id is dropped, and none is defined only by an open revision.
- The description read against the head: the three named declarations, the two boundary formulas, "README only" and "no statement changes in scope or ownership" all hold; the one open point is the attribution to Massey (question above).

Previous review (of another pull request on this roadmap): it had no finding. Its small correction concerned text that is not on this branch. Its two format notes are not repaired and lie in untouched text (N01, N02).

Overlap check: read DGFloerPartII, HeegaardFloer, FukayaTheory, HamiltonianFloerOperations; nothing shared. The change adds no owned object; the cubical form of the degree-one Hurewicz isomorphism stays this roadmap's item 1.1.

Source independence: changed passages only: 3 passages (the item and two Checks) compared with 2 sources (`hatcher-at` Theorem 2A.1, `bdho-cotangent` Proposition 5.11) and with the docstrings of the cited Tau Ceti declarations; none shared beyond the two boundary formulas, which the mathematics forces; largest share `bdho-cotangent`, as before; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: The headline targets are Theorems A, C, J, K, L and M of Barraud–Damian–Humilière–Oancea (2024), built on their DG Morse homology (2023), Barraud–Cornea and Abouzaid's Viterbo theorem; the changed item is the Hurewicz input of their Proposition 5.11. Rests on the README's references and the source read.

## Not verifiable

- Massey, *Singular Homology Theory*, Chapter II: the text is not readable legally here; the boundary convention was checked in the pinned Tau Ceti instead.

## Source issues

- none

## For the human reviewers

- none
