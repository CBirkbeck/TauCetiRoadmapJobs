# Review of AdicSpacesPartII (pull request #5304 at 1afd819)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 275 changed lines since `88b1f7a`. The change appends four units to Layer R0 (R0.19.11 monomorphisms of pro-groups, R0.19.12 pro-objects indexed in a larger universe, R0.21 integral stalks modulo `ϖⁿ`, R0.22 completed residue fields and valuation rings along finite morphisms) and two list paragraphs; the folder is unchanged since the previous review, which had no finding. I recomputed every statement, proof route and Check, resolved the cited library names at the pins and the cited sections on main and at this head, and reran the dependency check and the elaboration: every statement and Check is true as written and nothing blocks. Accepted; four small corrections (two about untouched text, for a separate pull request) and three format notes, and nothing is left for a human to decide.

## C01 — R0.22's route for (ii) uses a topologically nilpotent unit near `y`, and its *Needs:* line names nothing that gives one

The sketch (line 8156) makes the residue-field map continuous because both valuation topologies are "defined by the powers of a topologically nilpotent unit near `y` (R0.21 (iii))". R0.21 takes such a section as a hypothesis, and R0.11 defines an analytic adic space pointwise ("every point analytic"), so an implementer has to find the passage from analytic points to an open Tate affinoid neighbourhood unaided. At the pin this is the definition `TauCeti.AdicSpace.IsAnalytic` (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyTate.lean`: every point has an open Tate affinoid neighbourhood), whose docstring names the equivalence with the pointwise condition. Add it to the *Needs:* line (line 8167) and say in the sketch that `ϖ` is a topologically nilpotent unit of an open Tate affinoid neighbourhood of `y`, carried to `x` by R0.21 (v).

## C02 — The new consumer paragraph omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

The paragraph added to `## Downstream consumers` (line 11020) says of EtaleHomotopyTypes that "its §§0.1, 3.0a, 3.1 and 6.2 use R0.19.12". At this head the *Needs:* line of EtaleHomotopyTypes §6.3 (model for homotopy-coherent p-profinite types) cites AdicSpacesPartII §R0.19.12 as well. Read "§§0.1, 3.0a, 3.1, 6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` as names of this roadmap, though the pinned Tau Ceti has them

R0.19.9 (README line 7505) says "Suggested names in this paragraph lie in `TauCetiRoadmap.AdicSpacesPartII`", while the new R0.19.11 and R0.19.12 rightly identify the carrier with `TauCeti.Pro`. At the pin `TauCeti/CategoryTheory/Pro/Basic.lean` has `TauCeti.Pro`, `TauCeti.Pro.mk`, `TauCeti.Pro.const`, `TauCeti.Pro.π`, `TauCeti.Pro.lift`, and `TauCeti/CategoryTheory/Pro/Hom.lean` has `TauCeti.Pro.homEquiv`. A reader of R0.19.9 alone would plan to build them again. A separate pull request could add an *In Tau Ceti:* line naming them in R0.19.9; the statements stay.

## C04 — Untouched text: most `example`s of `Suggested.lean` are admitted

87 of the 96 `example`s are stated with `sorry` (the first are at lines 112–118: the locally spectral Checks on `ℕ`, `ℝ` and the empty type). An admitted example tests nothing and asks an implementer for nothing beyond the README Check it mirrors. A separate pull request could prove those that close quickly and leave the others to the README Checks.

## N01 — The new units write proposed Lean names in code font

R0.22 labels `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` as suggested names, and its sketch (lines 8150–8153) cites `IsFinite.quasiCompact` and `IsFinite.quasiFinite` as if declared; none is declared in `Suggested.lean`, so a reader who searches for them finds nothing. The label follows the README's practice; in the sketch, "finite morphisms are quasi-compact and, when locally of weakly finite type, quasi-finite (R0.13)" would say the same in prose. The same holds for the suggested names of R0.19.11, R0.19.12 and R0.21.

## N02 — Untouched text: three links under "From the analytic suppliers" (lines 11277–11279) are pinned to commits

Link each README by its path on main, or name the roadmap.

## N03 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` by `Classical.choose` (line 189) and has a `letI` in the statement of `IsAdicRing.adicCompletion` (line 202)

Taking the ideal as an argument, and a named instance in place of the `letI`, would state both more cleanly.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| R0.19.11 kernel step | germ criterion at stage `k` for `ι, ε : N → F` | `π N k ≫ const(ι_k) = π N k ≫ const(1)` gives `a : k′ → k` with `F(a)(N_{k′}) = 1` | route valid; matches the pinned `π_comp_const_map_eq_iff` |
| R0.19.11 cone identity | `t : k₁ → k₂`, `e₁, e₂` from `k₃` | `F(t)s_{k₁}F′(e₁)q_{k₃} = F(t·a_{k₁}·e₁) = F(a_{k₂}·e₂) = s_{k₂}F′(e₂)q_{k₃}`; `q_{k₃}` onto | cone; true |
| R0.19.11 inverse of `lim.map q` | both composites at stage `k` | `π F′ k′ ≫ const(q_k s_k) = π F′ k′ ≫ const F′(a_k) = π F′ k`; `π F k′ ≫ const(s_k q_{k′}) = π F k` | identities; true |
| R0.19.11 Check 2 | `F_n = ℤ/2`, zero transitions, `G_n = 1` | identity germ at `n` equals trivial germ after one transition; `Pro.mk F ≅ 1`; `φ_n` has kernel `ℤ/2`; image `F′ = G` | true, non-vacuous |
| R0.19.11 Check 1 | `H ≤ G`, constant | `const` is fully faithful and `H → G` mono; one-object index represents it | true |
| R0.19.11 universes, cofinite index | `ULiftHom.{w} GrpCat.{u}`; pinned `IsCofiltered.exists_cofinite_directed` | Homs in `Type (max u w)`, index `Type (max u w)`; `α : Type w`, `LocallyFiniteOrderBot`, directed, nonempty, `αᵒᵖ ⥤ I` initial | agrees with the pin |
| R0.19.12 (i) | Hom of presented objects | `lim_j colim_i ULift_w Hom` against `lim_j colim_i ULift_{max w w′} Hom`; `uliftFunctor` fully faithful, preserves colimits | bijection; true |
| R0.19.12 universes | `I : Type (max v w)`, `AsSmall.{max v w w′} I` | objects and Homs both in `Type (max v w w′)`, the Hom universe of `ULiftHom.{max w w′} C` | small index as `TauCeti.Pro` requires |
| R0.19.12 Check 1 | discrete simplicial sets, 2 and 3 vertices | maps from 2 to 3 vertices: `3² = 9` (the reverse direction has `2³ = 8`), same in both universes | true for the direction two → three |
| R0.19.12, `SSet.{u}` clause | `v = u`, `w = u + 1` | `max v w = u + 1`: index categories small in `u + 1` | true |
| R0.21 (i)–(ii) | `g ∈ 𝔪_x`, `ϖ` unit | `v_x(g/ϖⁿ) = 0 ≤ 1`, so `g = ϖⁿ·(g/ϖⁿ) ∈ ϖⁿO⁺` | true |
| R0.21 (iii) | `γ` in the value group; trivial `v_x` | continuity gives `v(ϖ^m) < γ`; `{v ≤ v(ϖ)ⁿ} = ϖⁿk(x)⁺ ⊇ {v < v(ϖ)ⁿ}`; trivial `v_x` would need `1 < 1` | basis of `0`; hypothesis forces an analytic point |
| R0.21 Check 1 | `Spa(ℚ_p, ℤ_p)` | one point, `O⁺ = ℤ_p = k(x)⁺^∧`, both quotients `ℤ/pⁿ` | true |
| R0.21 Check 2 | Gauss point of `Spa(ℚ_p⟨T⟩, ℤ_p⟨T⟩)` | value group `|p|^ℤ`; `k(x)⁺^∧/p = 𝔽_p(T)`; `|T⁻¹| = 1` on `{|T| ≥ 1}` | true |
| R0.21 Check 3 (negative control) | `Spa(ℤ_p, ℤ_p) = {η, s}`, `ϖ = p` | trivial valuation with support `0` is not continuous, so two points; `O⁺_s/p² = ℤ/p²` (order `p²`) against `𝔽_p` (order `p`); `(p) ⊄ (p²)` | unit hypothesis needed; true |
| R0.21 (v) and the `ℚ_p` clause | `V′ ⊆ f⁻¹(V)` affinoid | `O_X(V) → O_Y(V′)` continuous ring map sends a topologically nilpotent unit to one; `V = Spa(ℚ_p, ℤ_p)` covers all of `X` | true |
| R0.22 (i) | route through R0.13, R0.14 | finite ⇒ quasi-compact and locally of finite type ⇒ quasi-finite ⇒ condition (d) of R0.14, stated there for weakly finite type between analytic spaces | hypotheses cover the use |
| R0.22 (iii) | pinned `extensionEquivMaximalSpectrum` | needs only `Algebra.IsAlgebraic K L`; `W ↦` centre on `integralClosure O L`, inverse `𝔪 ↦ B_𝔪` | finite extension suffices; true |
| R0.22 Check 1 | `S ↦ T²`, `p = 2, 3` | `T² − p` Eisenstein: one point, degree 2, `ℤ_p[√p]` local; `S = 1`: `1 ≠ −1` in `ℚ_2` too | true |
| R0.22 Check 2 | `S ↦ T² − T`, direction `S = 0` | `T(T − 1) = 0`: places `T = 0, 1`, distinct in every characteristic; `f = 2 = [K(T):K(S)]`, so `[L:F] = 2`; `B` has 2 maximal ideals | true; `B_𝔫 ≠ B` |
| R0.22 degenerate | identity morphism | `ι` bijective, `B = k(y)⁺^∧` local | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.21 | AdicSpaces §2.2 | `Completed/AdicSpaces/README.md` §2.2 | yes: rational subsets form a basis; rational in rational is rational | used for `R′` |
| R0.21 | AdicSpaces §3.1 | §3.1 | yes: `A_U = A⟨T/s⟩` for rational `U` | |
| R0.21 | AdicSpaces §3.3 | §3.3 | yes: `O⁺(U)` pointwise; stalks local, maximal ideal the support | |
| R0.21 | AdicSpaces §3.4 | §3.4 | yes: morphisms compatible with residue-field valuations | |
| R0.21 (remark) | PerfectoidSpaces P4.5 | P4.5 on main | yes: `O⁺_{X,x}/ϖ ≅ K(x)⁺/ϖ` | comparison, not a need |
| consumer paragraph | DiamondsAndVStacksPartII D7.1, D7.2 | this head | D7.1 *Needs:* cites R0.22; D7.2 cites R0.21 | true |
| consumer paragraph | EtaleHomotopyTypes §1.2 | this head | *Needs:* cites R0.19.11 | true |
| consumer paragraph | EtaleHomotopyTypes §§0.1, 3.0a, 3.1, 6.2 | this head | each *Needs:* cites R0.19.12 | §6.3 also does (C02) |

- Earlier review: it had no finding; its four small corrections and three format notes still apply to the unchanged text and are restated above.
- Source locators: the new units cite no published source; none of the seeded sample targets lies in the changed or affected passages.
- Library declarations opened at the pins: the 35 names on the four *Needs:* lines resolved, with the statements read of `TauCeti.Pro.π_comp_const_map_eq_iff`, `TauCeti.Pro.exists_nonempty_arrow_mk_iso_lim_map`, `TauCeti.Pro.levelArrowIso`, `TauCeti.IsCofiltered.exists_cofinite_directed`, `TauCeti.PreAdicSpace.Hom.valuationSubring_comap_residueFieldMap`, `ValuationSubring.extensionEquivMaximalSpectrum` and its two companions, `TauCeti.AdicSpace.IsAnalytic`; Mathlib `ULiftHom.equiv`, `AsSmall`, `Ind.equivalence`, `uliftFunctor`.
- Cross-roadmap citations resolved: 13 (tables above and EtaleHomotopyTypes §6.3).
- The record: 275 insertions, 0 deletions; no layer or item removed or retitled. R0.19.11–12 follow R0.19.10 at the end of the R0.19 group and R0.21–22 follow R0.20.2 at the end of the layer; the four ids occur nowhere in the README at the merge base nor in any README on main.
- Automatic checks: the dependency check prints `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. `Suggested.lean`, unchanged by this pull request, elaborates with exit 0, 158 `sorry` warnings and no other message. No gap wording, HTML comment or hidden character in the added lines.
- The pull request's text: its row for this roadmap (units §R0.19.11, §R0.19.12, §R0.21, §R0.22 for EtaleHomotopyTypes and DiamondsAndVStacksPartII) agrees with the head.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks; shared: the stalk of `O⁺` modulo `ϖ`, of which PerfectoidSpaces P4.5 (a consumer of this roadmap) states the case `n = 1` for perfectoid spaces and R0.21, which names it, owns the general statement; nothing else shared. No open pull request conflicts inside this folder or drops an id it cites.
- Source independence: changed passages only; 6 passages compared with 2 sources (the docstrings of the cited Tau Ceti declarations; PerfectoidSpaces P4.5 on main), none shared beyond a forced mathematical phrase; no published source is cited in the changed passages and none was reread this round; largest share Huber96, 268 mentions, the most of any source, none in the new units; contents not compared (no layer added, removed or reordered).
- Research link: R0.21 and R0.22 supply the stalk and residue-field steps of the universal-homeomorphism argument of Scholze–Weinstein (Berkeley Lectures, 2020, §10.2) through DiamondsAndVStacksPartII D7.1–D7.2; R0.19.11–12 serve étale homotopy types through EtaleHomotopyTypes. Rests on the README's consumer paragraph and those roadmaps' locators.

## Not verifiable

- Huber96 (no open copy): (1.4.4) p. 61 and Lem. 1.5.2 p. 66, behind the untouched R0.13 and R0.14 on which R0.22 (i) rests; the README's reference list records the book as not freely available, and no other host was tried.

## Source issues

- none

## For the human reviewers

- none
