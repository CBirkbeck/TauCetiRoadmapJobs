# Review of DiamondsAndVStacks (pull request #6707 at d76762b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `2eed295`. The only change is that the *Needs:* line of D2.7 now cites PerfectoidSpaces §P2.5. That section is on `main`, it supplies the maps to the completed residue fields that the separatedness step of D2.7 uses, the supply is neither upward nor cyclic, and `Suggested.lean` (unchanged) still elaborates. Accepted with no finding. There are two small corrections: the corrected line still names no source for the injectivity that the same step uses, and one remark on untouched text. There is also one format note on untouched text. None of them blocks, and nothing is left for the human reviewers.

## C01 — The corrected *Needs:* line of D2.7 still names no supplier for the injectivity of `O(X)` into the product of the completed residue fields

The route of D2.7 (line 3492) says separatedness of `O` is "immediate because `O(X)` injects into the product of the completed residue fields". The new citation of PerfectoidSpaces §P2.5 provides the maps `(R, R⁺) → (k(x)^, k(x)^⁺)`, and its Check `residue_support` identifies the kernel of each map with the support of `x`. So injectivity is the statement that the supports of the points of `Spa(R, R⁺)` meet in `0`. No section that D2.7 cites says this: not D1.6, D1.8, D2.2 or D2.6, and not PerfectoidSpaces §§P0.5, P1.9, P2.5, P2.7 or P2.13. It needs two inputs. First, `R` is uniform. Second, Berkovich's maximum formula `|f|_sp = max_{α ∈ M(R)} α(f)`: a nonzero `f` then has some `α` with `α(f) > 0`, and that `α` is a rank-one point of `Spa(R, R⁺)` because it is at most `1` on `R° ⊇ R⁺`. Uniformity cannot be dropped. On `K[ε]/ε²` every point kills `ε`.

Both inputs are on `main`. PerfectoidSpaces §P1.1 says that perfectoid Tate rings are uniform, and hence reduced. PerfectoidSpaces §P1.12 states the maximum formula, taken there from AdicSpacesPartIII R3.9. The line would be complete with "PerfectoidSpaces §P1.1 (uniformity); PerfectoidSpaces §P1.12 (Berkovich's maximum formula)" added after the §P2.5 item, or with AdicSpacesPartIII R3.9 cited for the formula directly. The same argument would also fit the Check `s2_7_point_separatedness`, which gives only "reduced and the spectral seminorm is a norm".

## C02 — Untouched text: `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` still states with `sorry` theorems that the pinned Tau Ceti proves, and the README names none of them

A reader of `Suggested.lean` is told that these are open targets, but the Tau Ceti pin `f98bd9c` proves them:

- `openCoversSplit_iff`: the same statement word for word as `TauCeti.openCoversSplit_iff` in `TauCeti/Topology/Spectral/WLocal.lean`.
- `IsWLocalSpace.isHomeomorph_connectedComponentsMk`: in the same file.
- `isFlasque_constantSheaf`: proved in `TauCeti/Topology/Sheaves/Flasque/ConstantSheaf.lean`.
- `exists_isCutoffCardinal_gt`: proved as `Cardinal.exists_isCutoff_gt` in `TauCeti/SetTheory/Cardinal/Cutoff.lean`.
- `spectralSpace_quotient`, `spectralSpace_inverseTopology`, `isSpectralSubmersion_limMap` and `t2Space_quotient_of_isClosed`: declared under `TauCeti/Topology/Spectral/` and in `TauCeti/Topology/Separation/Quotient.lean`.

The README has no `*In Tau Ceti:*` line. A separate pull request could keep every README item with its statement, add an `*In Tau Ceti:*` line naming the declaration that realises it, and drop those statements from `Suggested.lean`.

## N01 — Untouched text: README, D2.6 and D2.7 (lines 3448–3480 and 3537–3559): backticked names of this roadmap's own, such as `Geometry.O_isSheaf_v` and `Geometry.ORing`, are declared nowhere

A reader who searches `Suggested.lean` for these names finds nothing. They could be written in prose, as proposed names.

<details><summary>What was checked</summary>

- The previous review read this same head and raised no finding, so there was none to repair. Its two small corrections and its format note were checked again against the text and the pins and still hold; they appear above as C01, C02 and N01.
- The worker's automatic checks all passed on this head. The only note was that the header uses the whole of `import Mathlib`, which is a matter of form.
- `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else. The dependency check reports no upward citation and no cycle.
- Every PerfectoidSpaces section cited on the changed line resolves on `main` and states what D2.7 uses.
- The pull request changes no file outside folders it owns. Its description matches the change to this folder.
- No locator was added or changed. The seeded sample lies outside the changed passage, so no sample target was reopened.
- Nothing was set aside as unverifiable.

</details>

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PerfectoidSpaces §P2.5, as D2.7 now cites it: the residue map `(R, R⁺) → (k(x)^, k(x)^⁺)` for each `x` | `R = K⟨T^{1/p^∞}⟩`, `f = T`; `R = 0` | Gauss point: `\|T\| = 1`, `f ↦` unit. Point `T^{1/p^n} ↦ 0`: `f ↦ 0`, kernel = support. `R = 0`: `Spa = ∅`, `0 → 0` (empty product) | ✓ the maps exist for every perfectoid Tate pair, with no base field | — |
| D2.7 separatedness step: `R → ∏_x k(x)^` injective (C01) | `R = K × K`, `f = (1, 0)`; `R = K[ε]/ε²`, norm `max(\|a\|,\|b\|)` | `K × K`: `\|f\|_sp = 1`, a point of factor 1 gives `1 ≠ 0`. `K[ε]/ε²`: `\|ε\|_sp = 0`, every point kills `ε`, not injective | ✓ for uniform `R`; uses §P1.1 and §P1.12, not cited | C01 |
| D2.7 v-sheaf condition on the finite Galois Check (context of the changed line) | `K = ℚ_p(p^{1/p^∞})^`, `p ≡ 3 mod 4`, `L = K(i)`, `G = ℤ/2` | `O`: `L^G = K`; `O⁺`: `(L°)^G = L° ∩ K = K°` | ✓ | — |
| D2.7 non-example `{∅ → X}` | `X = Spa(K, K°)` | equalizer of `O(∅) ⇉ O(∅)` is `0`, `O(X) = K ≠ 0` | ✓ excluded by the image condition | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D2.7 | PerfectoidSpaces §P2.5 | yes, on `main` (“P2.5 completed residue fields”) | yes: the canonical morphism to the completed residue affinoid field of each point of a perfectoid Tate pair, with no base field | the only item the change adds; the injectivity is C01 |
| D2.7 | PerfectoidSpaces §P0.5 | yes, on `main` (“P0.5 almost modules”) | yes: almost modules over a basic setup | unchanged item of the changed line |
| D2.7 | PerfectoidSpaces §P1.9 | yes, on `main` | yes: the almost setup `(R°, R°°)` and `(R⁺, R°°)` of a perfectoid Tate ring | unchanged item |
| D2.7 | PerfectoidSpaces §P2.7 (*almost-exactness-from-reduction-mod-pseudouniformizer*) | yes, on `main`: the tag stands inside P2.7 | yes: almost exactness from exactness mod `ϖ` | unchanged item |
| D2.7 | PerfectoidSpaces §P2.13 | yes, on `main` | yes: the completed-tensor plus ring is almost the closed image of the tensor of plus rings (`tensorPlusModel_almost`) | unchanged item |

- Change: one line of the D2.7 *Needs:* line replaced by two. No heading, layer, item or Lean declaration was removed, renumbered or retitled. The record is kept, with all seven layers of `2eed295` present.
- Supplier citations resolved on `main` (91df085): 5 PerfectoidSpaces sections. Also opened for C01: PerfectoidSpaces §P1.1, §P1.12 and AdicSpacesPartIII R3.9.
- Tau Ceti declarations opened at `f98bd9c` for C02: `openCoversSplit_iff` (`Topology/Spectral/WLocal.lean`), `IsWLocalSpace.isHomeomorph_connectedComponentsMk` (same file), `isFlasque_constantSheaf` (`Topology/Sheaves/Flasque/ConstantSheaf.lean`), `exists_isCutoff_gt` (`SetTheory/Cardinal/Cutoff.lean`), `spectralSpace_quotient` (`Topology/Spectral/Quotient.lean`), `spectralSpace_inverseTopology` (`Topology/Spectral/InverseTopology.lean`), `isSpectralSubmersion_limMap` (`Topology/Spectral/Limits/Submersion.lean`) and `t2Space_quotient_of_isClosed` (`Topology/Separation/Quotient.lean`).
- Elaboration: `lake env lean` on `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` exits 0 with 21 `declaration uses sorry` warnings and nothing else. There is no `set_option`. The file is unchanged from `main`, so there was no one-tactic probe and no `#check` comparison beyond the worker's signature report (0 lost binders).
- Dependency check: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: all passed. The only note is the bare `import Mathlib`, which is form.
- Pull request text: "*Needs:* lines that omitted a section their route uses: DiamondsAndVStacks D2.7 (PerfectoidSpaces §P2.5)" and "No section is added, renumbered or relabelled" match the folder's change. The diff of files outside the owned folders and the family index is empty.
- Other open pull requests that change this roadmap: the source pull request of this split carries the identical D2.7 line, and its conflicts lie in other folders. The core-roadmap marking merges cleanly. Ids dropped or added in common: none. The head merges into `main` (91df085) without conflict.

Overlap check: read PerfectoidSpaces, PerfectoidTowers, DiamondsAndVStacksPartII and DiamondEtaleCohomology (main) and AdicSpacesPartII (open revision). The perfectoid completed residue field is owned by PerfectoidSpaces §P2.5 and cited here. AdicSpacesPartII owns completed residue fields of general affinoids, which §P2.5 itself builds on. v-descent of functions and v-subcanonicity are owned only by D2.7. Nothing else is shared by the changed passage.

Source independence: changed passages only. The added words "(completed residue fields)" gloss a section title of another roadmap and contain no source wording, so 0 passages were compared with 0 sources. The largest share is [ECD], with 429 of 555 bracketed source citations. Contents were not compared, because no layer was added, removed or reordered.

Research link: D2.7 is the v-descent theorem of Scholze, Étale cohomology of diamonds (2017, Thm 1.2 and Thm 8.7), on which the diamond formalism of Scholze–Weinstein's Berkeley lectures (2020) and DiamondEtaleCohomology build. This rests on the README's summary and reference list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
