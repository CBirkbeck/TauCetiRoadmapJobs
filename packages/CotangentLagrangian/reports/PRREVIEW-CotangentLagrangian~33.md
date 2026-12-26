# Review of CotangentLagrangian (pull request #6794 at bf06185)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** Accepted: the previous report had no finding, and its one small correction is repaired — the four pointers of §4.1 and of the supplier contracts now name `IsOpen.extDeriv_fiberwisePoincareHomotopy` and `IsOpen.exists_contDiffOn_relative_primitive`, which exist at the pin and state what the README says of them. The only other change, a second `public section` line in `Suggested.lean`, alters no statement. There are two small corrections, both about the pull request's description, and no format note; nothing is left for a human beyond final approval.

## C01 — The description says the cotangent signatures were private and are now public; they were public already

The description reads: "both the new modular-functor API and the analogous cotangent target signatures are now public". A reader takes from it that importing consumers could not see this folder's declarations before. In `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/Suggested.lean` the line `@[expose] public section` (line 66) is on `main` as well, so every declaration below it was exported there too; the `public section` this pull request adds at line 68 is nested inside it and changes nothing (the file elaborates identically, eight `sorry` warnings, and no declaration's type changes).

Either drop the added line, or keep it and say in the description that for CotangentLagrangian the export was already in place and the line is redundant.

## C02 — The description leaves three of this folder's changes unstated

For CotangentLagrangian the description names only the `IsOpen` pointers and the export. Against `main` the folder also changes: the formula describing the pinned fibre-scaling identity in §4.1, from `η − r*η` to `η − r*(i*η)` (README line 981); twelve occurrences of Mathlib's deprecated `contMDiff_subtype_val`, replaced by `contMDiff_subtypeVal` in six theorems of `Suggested.lean`; and the standalone anchor line `<a id="c4-relative-symplectic-germs"></a>` before the heading of Layer 4, removed (no roadmap on `main` or in this pull request links to it). One sentence listing the three, and saying that no statement changes, would make the description match the diff.

## Previous findings

- none: the previous report, of `bbe1e28`, had no finding.
- Its small correction C01 — repaired: "its differential is η − r*(i*η) for a closed C¹ form η (`IsOpen.extDeriv_fiberwisePoincareHomotopy`) … (`IsOpen.exists_contDiffOn_relative_primitive`)"; the *Needs:* line of §4.1 and the Layer 4 entry of the Tau Ceti supplier contracts carry the same names. No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, pinned identity `IsOpen.extDeriv_fiberwisePoincareHomotopy` as the README describes it | ℝ², Q the x-axis, η = dx + dy (closed, i*η = dx ≠ 0) | Kη = y; dKη = dy; η − r*(i*η) = (dx + dy) − dx = dy; old wording η − r*η with r into Q is the same object, less clearly | equal | pointer renamed only |
| §4.1, `IsOpen.exists_contDiffOn_relative_primitive` | η = dx ∧ dy on ℝ² (i*η = 0); s = ℝ², open, scale-stable | β = Kη = −y dx; dβ = dx ∧ dy; β(x, 0) = 0 as a full tensor | holds; README's "open convex, scale-stable" set is a case of the pin's "open, scale-stable" | pointer renamed only |
| Supplier contract, Layer 4 entry: dKω = ω − r*ω with r(q, p) = (q, 0) | ω = dx + dy, r a self-map of E × N | (r*ω)(v) = ω(q,0)(v₁, 0) = dx(v); ω − r*ω = dy = dKω | agrees with the pinned right-hand side `(ω (x.1, 0)).compContinuousLinearMap (id.prodMap 0)` | none |

The rows for untouched statements stand as in the previous review, of `bbe1e28`. The diff changes no Lean statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | DifferentialGeometry §5.4 | yes, main | yes | homotopy operator, its cochain-homotopy identity and regularity |
| §4.1 | GeometricTopology §1.5 | yes, main and this head (line 568, unchanged by the pull request) | yes | normal bundle and tubular neighbourhood of a smooth embedding |
| §4.1 | HeegaardFloer §4.1 | yes, main (line 2553) | yes | domain-local Moser lemma, time-dependent pullback identity, smooth-parameter primitive |

- Library declarations opened at the pin: Tau Ceti `Analysis/Calculus/DifferentialForm/Relative/Basic.lean`, `fiberwisePoincareHomotopy` (89), `fiberwisePoincareHomotopy_zeroSection` (124), `IsOpen.extDeriv_fiberwisePoincareHomotopy` (334), `IsOpen.exists_contDiffOn_relative_primitive` (373): hypotheses are openness, scale-stability, closedness, C¹ resp. C^r with 1 ≤ r, tangential vanishing for the primitive; no convexity required. `homotopyOperator` and `exists_diffeomorph_normalBundle_subset` exist. Mathlib `Geometry/Manifold/ContMDiff/Basic.lean`: `contMDiff_subtypeVal` (367), deprecated alias (371). No `Convex.` form of either name remains in any roadmap file of the head.
- Elaboration: `lake env lean` on `Suggested.lean` at this head succeeds; the eight `sorry` warnings are the only output. The worker's elaborated signatures show no lost binder; no signature changed since `bbe1e28`.
- Automatic checks: all of the worker's checks pass at this head. Dependency check rerun: `depcheck: 160 roadmaps, 837 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base: 0 headings, 0 layers and 0 Lean declarations removed or added; the removed anchor line is not a section tag glued to a unit and nothing links to it. Family `metadata.toml` has `core = true`. No change outside the folders the pull request owns.
- Fingerprint record: 13 units of this folder, all recorded and read as editorial; each change is a renamed library pointer, the clearer formula for the pinned identity (the target `dβ = η − r*(i*η)` at line 974 is unchanged), a deprecated-alias replacement, the anchor line, or the redundant section line. None requires more or changes a hypothesis or conclusion.
- Seeded sample: none of the sampled targets lies in the changed passages; §4.2, §4.3 and §4.8 rest on §4.1, whose target is unchanged.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.
- Filed text: none found.

Overlap check: read ContactGeometry, HamiltonianReduction and IntegrableSystems on main, and the open IntegrableSystems, HamiltonianSystems, SymplecticGeometry and WrappedFukayaCategoriesDictionary heads as in the previous review; the change adds no object, so nothing new is shared: relative symplectic germs stay CotangentLagrangian's, ordinary Moser HeegaardFloer's, the coordinate relative Poincaré lemma Tau Ceti's.

Source independence: changed passages only: 2 changed prose passages (four renamed library pointers) and 1 Lean line compared with CannasDaSilvaLSG Prop. 6.8 and the pinned docstrings; nothing shared beyond declaration names. CannasDaSilvaLSG keeps the largest share of the locators (15 of 17 author-name references). No layer added, removed or reordered, so the earlier contents comparison stands.

Research link: Layer 4 is Weinstein's Lagrangian neighbourhood theorem (1971) and Gotay's coisotropic embedding theorem (1982), consumed by FukayaTheory and HeegaardFloer. This rests on the README's sources and downstream consumers. The Maslov addition discussed in the previous review has been withdrawn from this folder.

Scope: mainstream mathematics — the pull request adds §2.5 to a roadmap on `main`; its statement is in Gilmer–Masbaum, Forum Math. 25 (2013) 1067–1106 (journal reference read on the arXiv record of 0912.4706) and Kashiwara–Schapira, Sheaves on Manifolds, Springer 1990, §A.3 (as cited on `main`, not opened). No cited author matches the pull request's author.

The Scope line is written again from the previous report, as the diff adds no section, target or source; the §2.5 it names was withdrawn from this folder at an earlier head.

## Filed text

Filed text: none found.

## Not verifiable

- That the declarations were visible to importing modules on `main` (C01) was read from the `@[expose] public section` line there and not tested by building `main`'s module.

## Source issues

- none

## For the human reviewers

- none
