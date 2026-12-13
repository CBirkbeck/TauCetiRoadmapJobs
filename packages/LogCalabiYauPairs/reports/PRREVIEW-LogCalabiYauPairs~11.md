# Review of LogCalabiYauPairs (pull request #5442 at 8d1b967)

**Verdict:** accepted

**Summary.** An incremental re-review of the 95 lines changed since `cccde23`, and a reading of the pull request's title and description against this head. Both small corrections of the previous review are repaired: the Lean statement of the lattice conclusions of §8.3 now stands, word for word, in a `Suggested.lean` that elaborates with `sorry` as its only warning, and the supplier lists name what item 4 of §5.3 uses. The description's sentences about this folder agree with the head. Accepted with no finding; one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The unimodularity hypothesis of `cycle_classes_independent_and_saturation_index_sq_dvd` is not needed for its two conclusions

An implementer may look for where `hL` enters and find nowhere. Independence: the Gram matrix of the `D_i` is minus the cyclic Laplacian, whose kernel is spanned by `(1, …, 1)`, so a relation is `cδ = 0`, and `δ ≠ 0` by `hprim`. Divisibility: the saturation of `M` lies in `δ^⊥`, its quotient by `ℤδ` is an integral lattice containing `M̄` (discriminant `n`) with index `s`, so `s² · disc = n`. Only integrality and `hprim` are used; on `L = M` with `n = 3`, a degenerate and so non-unimodular lattice, `s = 1` and the statement holds. The statement is true as it stands and matches §8.3, whose later bullets do need unimodularity. The docstring would say that `hL` is the standing hypothesis of §8.3 and is not used by these two conclusions; or the binder would be dropped. Either is fine, and so is leaving it.

## N01 — "The headline statements require interfaces beyond those in the pinned libraries" (README, Lean interfaces) now precedes a paragraph saying one is stated

The module docstring has "The other headline statements"; the README sentence would read the same way.

## Previous findings

- None: the review of `cccde23` raised no finding. Its small correction C01 (no `Suggested.lean`) is repaired: `TauCetiRoadmap/LogCalabiYauPairs/Suggested.lean` holds the theorem with the same binders and conclusion, and the README says "are stated in `Suggested.lean` using `TauCeti.IntegralLattice`".
- Its small correction C02 (four supplier lines describing an earlier route of §5.3, item 4) is repaired: the contracts read "§4.9 (Stein factorisation, §7.5; the theorem on formal functions, §9.4)", name `projectiveSpace_cohomology` and `projectiveLine_characterisation` for §5.3, and "§6.4 (Enriques' ruledness theorem, used in §5.3, item 4)"; Layer 5's Dependencies no longer list §4.9.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `cycle_classes_independent_and_saturation_index_sq_dvd`, hypothesis `hD` against §8.3 | `n = 1`, `2`, `3` in `ZMod n` | `n = 1`: `−2 + 1 + 1 = 0`, README `D_1² = 0`. `n = 2`: `i + 1 = i − 1`, off-diagonal `2`, diagonal `−2`. `n = 3`: `−2`, `1`, `1`. | agrees | none |
| Same, conclusion `LinearIndependent ℤ D ∧ s² ∣ n` | `n = 1`; `n = 2`; `n = 9` in `E_8 ⊕ U`; `n = 8` | `n = 1`: `D` primitive, `s = 1`. `n = 2`: `disc M̄ = 2`, `s = 1`. `n = 9`: `A_8 ⊂ E_8`, `s = 3`, `9 ∣ 9`. `n = 8`: `s ∈ {1, 2}`, `4 ∣ 8`. | true | none |
| Same, without `hprim` | `n = 1`, `D = 2y`, `y² = 0` | `δ·δ = 0` holds; torsion of `L/ℤD` has order `2`; `4 ∤ 1`. | `hprim` needed | none |
| Same, zero lattice and junk values | `V = 0`; `Nat.card` of an infinite type | `δ = 0 = 0 • 0` and `0` is no unit, so `hprim` fails: no false instance. Torsion of the finitely generated `L/M` is finite, so `s ≥ 1`. | no degenerate failure | none |
| Same, without `hL` | `L = M`, `n = 3` (radical `ℤδ`) | `s = 1`, `1 ∣ 3`; the general argument uses integrality only. | holds without it | C01 |
| Docstring: "`s` is the index of `M/ℤδ` in its saturation in `δ^⊥/ℤδ`" | general | `sat(M) ⊆ δ^⊥` since `M ⊆ δ^⊥`; `kx ∈ sat(M) + ℤδ = sat(M)` gives `x ∈ sat(M)`, so `sat(M)/ℤδ` is saturated; indices agree. | true | none |
| Contract "§4.9 (Stein factorisation, §7.5; the theorem on formal functions, §9.4)" | *Needs:* lines of Layers 5, 7, 9 | Layer 5: no §4.9 in the *Needs:* of §§5.1–5.3. §7.5's *Needs:* cites §4.9 for Stein factorisation; §9.4 cites it for formal functions. | agrees | none |
| Contract "§6.4 (Enriques' ruledness theorem, used in §5.3, item 4)" | `E × ℙ¹`; `ℙ²` | Supplier §6.4: `P_m = 0` for all `m > 0` gives birational to `C × ℙ¹`. `E × ℙ¹`: `K = −2(E × pt)`, `C = E`. `ℙ²`: `K = −3H`, `C = ℙ¹`. Item 4 uses no irregularity. | agrees | none |
| Description, fifth paragraph and §5.3 bullet, against the diff from `main` | the folder's diff: 63 lines in, 36 out | README: the *Needs:* clause of §5.3, Layer 5 Dependencies, the Lean-interfaces paragraph (code block out), two contract paragraphs; one new file with 1 theorem. Each is stated; nothing else changes. | agrees | none |

The rows for every other statement stand as in the previous review, of `cccde23`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, on main | yes | common resolution by point blow-ups, `H¹(𝒪) = 0` for rational surfaces |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, on main | yes | ruledness from vanishing plurigenera, `k = k̄`, any characteristic |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | Castelnuovo–Zariski |
| §5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | proves `projectiveSpace_cohomology` |
| §5.3 | SchemeAndStackFoundations §3.2 | yes, on main | yes | proves `projectiveLine_characterisation` |
| §5.3 | SchemeAndStackFoundations §§2.2, 2.5, 2.20, 5.10 | yes, on main | yes | as in the review of `cccde23`; ids and subjects unchanged |
| §5.3 | JacobianChallenge §C.2; AlgebraicCurves §3.5, §12E | yes, on main | yes | as in the review of `cccde23` |
| Layer 5 Dependencies | SchemeAndStackFoundations §§4.11, 5.9 | yes, on main | yes | cited by §§5.1–5.2; unchanged |
| contracts (§7.5, §9.4) | SchemeAndStackFoundations §4.9 | yes, on main | yes | "The theorem on formal functions and Stein factorisation" |

- **Previous small corrections:** 2 of 2 repaired; the moved theorem agrees with the removed README block line for line.
- **Library declarations opened at the pin:** 3: `TauCeti.IntegralLattice` (`TauCeti/LinearAlgebra/IntegralLattice/Basic.lean`: a full lattice with a symmetric rational form, integral on the carrier; no nondegeneracy field), `IntegralLattice.IsUnimodular` (`TauCeti/LinearAlgebra/IntegralLattice/Unimodular.lean`: carrier equal to its dual), `RatFunc.Luroth.eq_adjoin_generator` (`Mathlib/FieldTheory/RatFunc/Luroth.lean`).
- **Cross-roadmap citations resolved on `main` (`23b8e77`):** 9 rows above.
- **Elaboration:** `lake env lean` on `Suggested.lean`: `sorry` at the one theorem is the only warning. `#check @` type compared with §8.3: `V`, the two instances, `L`, `hL`, `n`, `NeZero n`, `D`, `hD`, `hprim` all present; no section variable is used.
- **One-tactic probe:** `simp`, `simp_all`, `decide`, `aesop` and an `infer_instance`/`rfl` pair each fail on a copy of the file: not padding.
- **Headline theorems:** five groups named in the module docstring; one statable and stated (§8.3's lattice conclusions), four named as not statable with the missing carrier. No `def`, no `set_option`, no sorried data.
- **Dependency check:** `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Automatic checks:** all pass for this folder except the one set aside below. The pull request changes nine roadmap folders and no other file; this head merges cleanly with `main`, and the one other open pull request that changes this folder merges cleanly with it and is named in the description's shared-folder list.
- **Seeded sample:** none of the fifteen sampled targets lies in a changed passage; their locators stand as last verified.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness and ToroidalEmbeddings on main, and NormalizedLinksAndModelFunctions (open); nothing shared by the change. The new Lean theorem's name is declared by no other roadmap and no pinned library states it; Enriques' ruledness theorem has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4.

Source independence: changed passages only; 2 passages (the new module and theorem docstrings, the rewritten Lean-interfaces paragraph) compared with 1 source (Liedtke §4.5, Theorems 4.4 and 4.6, the only source the changed supplier lines bear on), none shared; largest share Hacking–Keel, 22 of about 113 locators, as counted in the earlier full review; the change adds, removes and reorders no layer, so contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and Friedman's anticanonical pairs (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); Layer 10 the families of Mérindol (1982). Rests on the README's statement of purpose and references.

## Not verifiable

- The description's counts of cycle groups on `main` and with this change (142 and 131) were not recomputed.
- The description's sentences about the eight other folders are left to their reviews.

Automatic checks set aside as false positives: the check for changes outside the roadmap's folder reports the eight other roadmap folders this pull request itself revises; they are the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- none
