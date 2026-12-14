# Review of DeformationAndDerivedPatchingAlgebra (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `9b33c79`. Accepted: the change is the merge of `main`, which brings the generated `PROGRESS.md` and `STATUS.md` of this folder to `main`'s state; `README.md` and `Suggested.lean` are as the previous review read them, the pins are the same, and every citation still resolves. There is no finding; one small correction (a Tau Ceti declaration the supplier contracts name under a name the pinned library no longer has) and two carried format notes, none blocking. Nothing is left for a human to decide.

## C01 — The contracts name a finite-length theorem under a name the pinned Tau Ceti no longer has

In "From Tau Ceti" (line 1959) the README says that `TauCeti.RingTheory.Length` supplies `Ideal.isFiniteLength_quotient_of_radical_eq_maximalIdeal` for a Noetherian local ring. A reader who searches the pinned library for that name finds nothing. The name exists at Tau Ceti `2fd255d`, the commit that paragraph quotes, but the pull request pins `f98bd9c`, where the theorem is `Ideal.isFiniteLength_quotient_of_isMaximal_radical` in the same file: for an ideal `I` of a Noetherian commutative ring whose radical is maximal, `A ⧸ I` has finite length (no local hypothesis). Writing the pinned name, and the pinned commit in the paragraph's opening, makes the line true. The line is the same on `main`.

## N01 — §2.5's `*Needs:*` line points at supplier contracts "above" that the contracts section does not list

Line 420 still reads "the exact SchemeAndStackFoundations §§4.3–4.4 contracts above (hulls, smooth morphisms of deformation functors)". "Exact supplier contracts" stands after the layers, and what §2.5 consumes is in the paragraph before the line. It would read true as "the SchemeAndStackFoundations §§4.3–4.4 comparisons of the preceding paragraph". The line is the same on `main`.

## N02 — The same supplier sections carry two labels in this README

"PadicMeasuresIwasawaAlgebras Layer 1" (Dependencies of Layer 5) beside "PadicMeasuresIwasawaAlgebras L1" (§3.10, the contracts); "GroebnerGeometry Layer 4" beside "GroebnerGeometry G4"; "`ModularCurves` §7.4" and "§0.9" beside "§§4D and 7D"; "SchemeAndStackFoundations Layer 5" beside "SF.2" and "SF.5". One spelling per supplier would spare a reader the comparison. These lines are the same on `main`.

## Previous findings

- The previous review (of `9b33c79`) had no finding and no small correction.
- N01 (previous) — not repaired: line 420 unchanged; carried as N01 above.
- N02 (previous) — not repaired: the mixed labels stand; carried as N02 above.

## Verified sound

The diff changes no statement of the roadmap (`README.md` and `Suggested.lean` are byte-identical to `9b33c79`); the rows are for the README statements the changed status and progress text cites, and for the statement C01 touches.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.1 target: `x∈m` regular on `A` and on finite `M` gives `pd_(A/x)(M/xM)=pd_A M` | `A=k[[x,y]]`: `M=A/(y)`, `M=A`; control `M=k` (`x` kills `M`); DVR, `M=k`, `x=π` | `pd_(A/x)(M/xM)`: `k` over `k[[y]]` = 1; 0; control: `k` over `k[[y]]` = 1; DVR: `pd_k k=0` | `pd_A M`: 1; 0; control: 2; DVR: 1 | equal when `x` is `M`-regular; both controls differ, so the hypothesis is used. Agrees with the Check of §3.1 (line 518) |
| §3.1 associated-prime bound: `depth M≤dim A/p` for `p∈Ass M` | `A=M=k[[x,y]]/(x²,xy)`, `Ass={(x),(x,y)}`; `A=M=k[[x,y]]`, `p=0`; `M=A/(x)` over `k[[x,y]]` | `depth M` = 0; 2; 1 | `dim A/p` = 1 and 0; 2; 1 | holds; sharp at the embedded prime, and for CM modules it is an equality, as `IsCohenMacaulay.unmixed` gives |
| §7.3 uniqueness: a homotopy equivalence of minimal complexes of finite modules over a local ring is an isomorphism | `A=k` a field (minimal = zero differentials); control `k→k` by the identity, not minimal | minimal: the map is its own map on cohomology, an isomorphism | control: homotopy equivalent to `0`, `k≠0` in degree 0 | holds; the control shows minimality is needed |
| Contracts, line 1959: `A/I` has finite length when `A` is Noetherian and `rad I` is maximal | `A=k[[x,y]]`, `I=(x²,y)`; `I=(x)`; `A=ℤ`, `I=(4)` | length 2; infinite (`rad I=(x)` not maximal); 2 | pinned `Ideal.isFiniteLength_quotient_of_isMaximal_radical`: finite; hypothesis fails; finite | statement true at the pin under the pinned name; the README's name is the one of `2fd255d` (C01) |

The rows for every other statement stand as in the previous review, of `9b33c79`.

No changed section cites another roadmap (the changed files are the generated status and progress pages). For the README statements they refer to:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PurityOfBranchLocus §0.3 | yes: the §0.3 row of its table of former sections and the declaration table after it, on `main` | yes | `auslander_buchsbaum` (090V) resolves there to `ModuleCat.projectiveDimension_add_depth_eq_depth` |
| 3.1 | SchemeAndStackFoundations §0.17 | yes | yes | depth and the CM case of the associated-prime statement; unchanged |

- Folder change since `9b33c79`: `PROGRESS.md` (+5) and `STATUS.md` (+26 −18) only, both identical to `main`'s; `README.md`, `Suggested.lean` and `metadata.toml` unchanged. Against `main` the folder still differs in the README alone (33 insertions, 6 deletions: §3.12a and its contract lines, the two reworded sentences of §3.2 and the PurityOfBranchLocus entry).
- Pins: `lake-manifest.json` unchanged since `9b33c79` (Tau Ceti `f98bd9c`). Library declarations opened at the pin: 5 (`HomologicalComplex.IsMinimal.isIso_hom_of_homotopyEquiv`, `TauCeti.isRegularRing_of_isRegularLocalRing`, `TauCeti.Algebra.flat_of_isCohenMacaulay`, `Ideal.isFiniteLength_quotient_of_isMaximal_radical`, `Matrix.length_quotient_range_mulVecLin_eq_ord_det`). The two declarations the status page newly links for §3.1 (regular-element reduction, associated-prime bound) are in a Tau Ceti later than the pin, so §3.1 owes no `*In Tau Ceti:*` line yet.
- Cross-roadmap citations: the resolver finds none missing on `main` or at the open heads; `HeckeImage.derived_hom_finite` and `HeckeImage.ghost_nilpotence` (line 1978) are declared in IntegralHeckeAndGaloisDeterminants `Suggested.lean` and its README, as the line says. ReducibilityIdealsAndUltrafilterPatching 3.17 still cites §3.12a.
- Seeded sample: none of the fifteen targets lies in a changed line or cites one.
- Against the other open pull requests: three-way merges of this README with the heads of #5277 (`5a55bde`), #5289 (`39804a1`) and #5417 (`0cf3975`), each from its merge base, are clean. The two shared new ids the overlap list names (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this README.
- Changes outside the folder: every path the pull request changes against its merge base lies in a roadmap folder or family index it owns.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; no declaration changed, so the one-tactic probe has nothing new to test. Pull request text: its sentence on this folder (§3.12a derived from a Tau Ceti determinant formula) agrees with the head; the merge of `main` adds nothing a reader must be told.

Overlap check: read DirectSummandsAndBigCohenMacaulay, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebraPartII (as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only: the diff adds no roadmap text (two generated pages, identical to `main`'s), so 0 passages were compared with 0 sources; no locator is added. Arrangement not compared: no layer is added, removed or reordered.

Research link: The roadmap is the commutative algebra of Taylor–Wiles–Kisin and derived patching (Kisin; Khare–Wintenberger 2009; Calegari–Geraghty 2018), used in modularity lifting (Boxer–Calegari–Gee–Pilloni 2021; Allen et al. 2023); §3.12a is the order function of Stacks §10.121, consumed by ReducibilityIdealsAndUltrafilterPatching 3.17. Rests on the README's summary and References.

## Not verifiable

- Conflicts of this pull request with other open pull requests outside this folder (#5289 in the AlgebraicModuliForArithmeticGeometry README) belong to those folders' reviews and were not examined here.

## Source issues

- none

## For the human reviewers

- none
