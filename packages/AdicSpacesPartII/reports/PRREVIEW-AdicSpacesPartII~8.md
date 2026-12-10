# Review of AdicSpacesPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 275 changed lines since `88b1f7a`. The change adds four units to Layer R0 and two list lines. The units are R0.19.11 (monomorphisms of pro-groups), R0.19.12 (pro-objects indexed in a larger universe), R0.21 (integral stalks modulo `ϖⁿ`) and R0.22 (completed residue fields and valuation rings along finite morphisms). I checked every statement, proof route and Check against the pinned Tau Ceti and Mathlib, where all 39 cited names resolve, and against the consumers that cite them. I also ran the dependency check and the elaboration. Each statement and Check is true as stated, and nothing blocks. There are four small corrections, two of them about untouched text for a separate pull request, and three format notes. Nothing is left for a human to decide.

## C01 — R0.22's route for (ii) needs a topologically nilpotent unit near `y`, and its *Needs:* line cites nothing that supplies one

An implementer of (ii) has to find, unaided, the fact that every point of an analytic adic space has an open Tate affinoid neighbourhood. The sketch (README line 8156) makes the residue-field map continuous because both valuation topologies are "defined by the powers of a topologically nilpotent unit near `y` (R0.21 (iii))". R0.21, however, takes such a section as a hypothesis, and neither R0.11, R0.13, R0.14 nor the Tau Ceti names on the *Needs:* line (line 8167) produce one.

The pin has the fact: `TauCeti.AdicSpace.IsAnalytic` (every point lies in an open Tate affinoid) and `TauCeti.AdicSpace.isAnalytic_iff_analyticPoints_eq_univ`, both in `TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyTate.lean`; AdicSpaces §2.3 states it as a target. Add one of them to the *Needs:* line. In the sketch, say that `ϖ` is a topologically nilpotent unit of an open Tate affinoid neighbourhood of `y`, carried to `x` by R0.21 (v).

## C02 — The new consumer line omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

The paragraph added to `## Downstream consumers` (line 11020) says that EtaleHomotopyTypes' "§§0.1, 3.0a, 3.1 and 6.2 use R0.19.12". At this head the *Needs:* line of EtaleHomotopyTypes §6.3 cites AdicSpacesPartII §R0.19.12 as well. Read "§§0.1, 3.0a, 3.1, 6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` in this roadmap's namespace, though Tau Ceti now has them

R0.19.9 (README line 7505) says "Suggested names in this paragraph lie in `TauCetiRoadmap.AdicSpacesPartII`" and asks for `Pro`, `Pro.mk` and `Pro.homEquiv` to be defined. The new R0.19.11 and R0.19.12 rightly identify that carrier with Tau Ceti's `TauCeti.Pro`. At the pin, `TauCeti/CategoryTheory/Pro/Basic.lean` and `Hom.lean` have `TauCeti.Pro`, `TauCeti.Pro.mk`, `TauCeti.Pro.homStage`, `TauCeti.Pro.homEquiv`, `TauCeti.Pro.homEquiv_π_apply_eq_ι_iff` (the stage formula R0.19.9 calls `Pro.homEquiv_stage`) and `TauCeti.Pro.homEquiv_naturality`. A reader of R0.19.9 alone would plan to build them again.

Since this pull request only appends units, a separate one could add an *In Tau Ceti:* line naming these declarations in R0.19.9. The spectral-space equivalence of R0.19.9 is not at the pin and stays a target.

## C04 — Untouched text: `Suggested.lean` states 87 of its 96 `example`s with `sorry`

An admitted example tests nothing and asks an implementer for nothing beyond the README Check it mirrors. For instance, lines 112–118 are the locally-spectral Checks on `ℕ`, `ℝ` and the empty space, and their comments name the README Checks (README lines 306 and 322). A separate pull request could prove those that close quickly and leave the rest to the README Checks they mirror.

## N01 — The new units write proposed Lean names in code font, and R0.22's sketch cites R0.13's undeclared `IsFinite.quasiCompact` and `IsFinite.quasiFinite`

This affects lines 7860, 7930–7931, 8080, 8147 and 8150–8153. The "suggested name" label follows the README's practice. Still, a reader who searches for `IsFinite.quasiFinite` finds no declaration, and the sketch reads as if it existed. A prose phrase such as "finite morphisms are quasi-compact and quasi-finite (R0.13)" would say the same.

## N02 — Untouched text: the three links under "From the analytic suppliers" (lines 11277–11279) are pinned to commits

Link each README by its path on main, or name the roadmap.

## N03 — Untouched text: `Suggested.lean` defines `IsAdicRing.ideal` by `Classical.choose` (line 188) and puts a `letI` in the statement of `IsAdicRing.adicCompletion` (line 202)

Taking the ideal as an argument, and a named instance in place of the `letI`, would state both more cleanly.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| R0.19.11, monomorphism ⇒ level-injective presentation | Check 2: `F_n = ℤ/2`, zero transitions, `G = 1` | `π F n = π F (n+1) ≫ const(1)`, so `Pro.mk F ≅ 1`; `lim.map φ` iso; `φ_n` not injective; image `F′_n = 1 = G_n` | true; Check true and non-vacuous |
| R0.19.11, kernel step of the route | germ criterion `π_comp_const_map_eq_iff` at stage `k` | gives `a, b : k′ → k` with `N(a)≫ι_k = N(b)≫ε_k = 1`, so `F(a)(N_{k′}) = 1` | route valid as written |
| R0.19.11, inverse of `lim.map q` | stage `k` of both composites | `q_{k′}≫s_k = F(a_k)`; `s_k≫q_k = F′(a_k)` since `q_{k′}` surjective; both composites are identities | true |
| R0.19.11, Check 1 | `H ≤ G`, terminal index | `Y(a)≫g≫m = Y(b)≫h≫m` ⇒ `Y(a)≫g = Y(b)≫h`, so `const.map m` mono; `mkConstIso` gives representation | true |
| R0.19.11, ULift and cofinite clauses | `ULiftHom.{w} GrpCat.{u}`; `exists_cofinite_directed` | index in `Type (max u w)`; `α` in the same universe, `LocallyFiniteOrderBot`, directed, nonempty | matches the pinned signatures |
| R0.19.12 (i), fully faithful | Hom of presented objects | `lim_j colim_i ULift_w Hom(Y_i,Z_j)` → `lim_j colim_i ULift_{max w w′} Hom(Y_i,Z_j)`; `uliftFunctor` preserves limits and colimits of every size | bijective: true |
| R0.19.12, universes | `AsSmall.{max v w w′} I`, `ULiftHom.{max w w′} C` | index `Type (max v w w′)` equals the Hom universe that `TauCeti.Pro` requires | consistent |
| R0.19.12, Check 1 | discrete simplicial sets with 2 and 3 vertices | `3² = 9` maps in both universes, `ULift`ed | true |
| R0.21 (i) | `Spa(ℤ_p,ℤ_p)`, closed point `s` | `O = O⁺ = ℤ_p`, `𝔪 = (p)`, `O⁺/𝔪 = 𝔽_p = k(s)⁺` | true |
| R0.21 (ii)–(iv), Check 2 | Gauss point of `Spa(ℚ_p⟨T⟩,ℤ_p⟨T⟩)` | value group `|p|^ℤ`; `O⁺/p ≅ 𝔽_p(T)`; `T⁻¹` integral on `{|T| ≥ 1}`, inverts `T` | true |
| R0.21, negative control (Check 3) | `Spa(ℤ_p,ℤ_p) = {η, s}`, `ϖ = p` | only open around `s` is `X`; `ℤ/p²` against `𝔽_p`; `(p) ⊄ p²ℤ_p` | unit hypothesis needed: true |
| R0.21 (iii), trivial valuation | `v_x` trivial | `v(ϖ) = 1` is never `< 1`, so the hypothesis forces an analytic point | no gap |
| R0.21, the case `Spa(ℚ_p,ℤ_p)` (Check 1) | one point, `ϖ = p` | `ℚ_p → O_X(V)` continuous, so `p` is a topologically nilpotent unit; iso is the identity of `ℤ/pⁿ` | true |
| R0.22 (i) and (iii), Check 1 | `S ↦ T²`, `p = 2, 3` | `S = p`: one point, `ℚ_p(√p)`, degree 2, `ℤ_p[√p]` local (Eisenstein); `S = 1`: `T = ±1` distinct even for `p = 2` | true |
| R0.22 (iii), Check 2 | `S ↦ T² − T`, type-5 point over `S = 0` | places `T = 0, 1` (distinct in every characteristic); `[L:F] = 2` since `f = 2`; `B` has two maximal ideals | true; `B_𝔫 ≠ B` |
| R0.22 (ii) | rank-two `x₀ ↦ y` | composite ring at `T = 0` contracts to the one at `S = 0` | true |
| R0.22, degenerate | identity morphism; empty source | `B = k(y)⁺^∧`, local, `ι` bijective; empty source vacuous | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.21 | AdicSpaces §2.2 | `Completed/AdicSpaces/README.md` §2.2 | yes: rational subsets form a basis; a rational subset of a rational subset is rational | used for `R′` |
| R0.21 | AdicSpaces §3.1 | §3.1 | yes: `Spa(A_U,A_U⁺) ≅ U` with valuations | also `restrictSpaBasicOpenIso` |
| R0.21 | AdicSpaces §3.3 | §3.3 | yes: `O⁺` definition; stalks local; maximal ideal = support | |
| R0.21 | AdicSpaces §3.4 | §3.4 | yes: morphisms compatible with residue valuations | |
| R0.21 (remark) | PerfectoidSpaces P4.5 *stalk-of-plus-sheaf-modulo-pseudouniformizer* | P4.5 on main | yes: `O⁺_{X,x}/ϖ ≅ K(x)⁺/ϖ`, the case `n = 1` | comparison, not a need |
| consumer line | DiamondsAndVStacksPartII D7.1 | head | *Needs:* cites R0.22 | true |
| consumer line | DiamondsAndVStacksPartII D7.2 | head | *Needs:* cites R0.21 | true |
| consumer line | EtaleHomotopyTypes §1.2 | head | *Needs:* cites R0.19.11 | true |
| consumer line | EtaleHomotopyTypes §§0.1, 3.0a, 3.1, 6.2 | head | *Needs:* cite R0.19.12 | §6.3 also does (C02) |

- Downstream use: DiamondsAndVStacksPartII D7.2, 3 clauses: pre-adic space over `Spa(ℚ_p,ℤ_p)` → R0.21 "in particular" (`ϖ = p`); `O⁺_{X,x}/pⁿ ≅ K(x)⁺/pⁿ` → R0.21 (iv); naturality in `X` → R0.21 (v).
- Downstream use: DiamondsAndVStacksPartII D7.1, 3 clauses: finite morphism → R0.13 *finite-morphism*; `K(x)/K(x′)` finite → R0.22 (i); `K(x)⁺` the localization of the integral closure, the closure itself in degree one → R0.22 (iii).
- Downstream use: EtaleHomotopyTypes §1.2, 2 clauses: monomorphism of pro-groups indexed in a larger universe → R0.19.11 (`ULiftHom` clause); levelwise injective over a cofinite directed index → R0.19.11 "moreover".
- Source locators: the new units carry none. Nine Zavyalov-Q locators read at the text, behind the R0.13–R0.14 units that R0.22 rests on, all agree: Def. B.2.6, Rem. B.2.7 and Lem. B.2.8 p. 45, Lem. B.2.9 pp. 45–46, Lem. B.2.11 and Def. B.2.12 p. 46, Thm. B.2.18 and Rem. B.2.19 p. 47, proof of Prop. 5.3.1 p. 36. None of the worker's seeded targets lies in the changed passages.
- Library declarations: 39 cited names `#check`ed at the pins (all resolve). Files read: `TauCeti/CategoryTheory/Pro/{Basic,Hom,Reindex,LevelRepresentation}.lean`, `TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/{Basic,Plus,Hom,LocallyAffinoid,Affinoid/Basic,Adic,RationalOpen,LocallyTate}.lean`, `TauCeti/RingTheory/Valuation/Integral/Prufer.lean`, Mathlib `CategoryTheory/Category/ULift.lean`, `Limits/Preserves/Ulift.lean`, `Limits/Indization/Category.lean`.
- Cross-roadmap citations resolved: 13 (table above, plus EtaleHomotopyTypes §6.3).
- The record: merge base against head has 0 layers or items removed, 0 retitled and 0 deleted lines. The new ids R0.19.11, R0.19.12, R0.21 and R0.22 occur nowhere in the README at the merge base, nor in any roadmap on main.
- Automatic checks: the dependency check prints `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`. `Suggested.lean`, which this pull request leaves unchanged, elaborates with exit 0 and 158 `sorry` warnings and no other message. No gap token, HTML comment or hidden character is in the added lines.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces and DiamondsAndVStacks. Shared: the perfectoid case `n = 1` of R0.21 is PerfectoidSpaces P4.5. That is a special case in a later roadmap, which R0.21 names; AdicSpacesPartII, being earlier, owns the general statement. Nothing else is shared. No open pull request conflicts in this folder or drops an id it cites.
- Source independence: changed passages only. 6 passages were compared with 3 sources (Berkeley Lecture 10, proof of Lem. 10.2.2, p. 77; Zavyalov-Q Appendix B.2; the Tau Ceti and Mathlib docstrings of the cited declarations), and none is shared. Largest share of the README's locators: Huber96 (about 248 mentions, none in the new units). The arrangement was not compared, since no layer is added, removed or reordered.
- Research link: R0.21 and R0.22 supply Scholze–Weinstein's universal-homeomorphism argument (Berkeley Lectures 2020, Prop. 10.2.1, Lem. 10.2.2) through DiamondsAndVStacksPartII D7.1–D7.2. R0.19.11–12 serve Artin–Mazur étale homotopy through EtaleHomotopyTypes. This rests on the README summary and the Berkeley text, read.

## Not verifiable

- Huber96 (Vieweg 1996, no open copy): (1.4.2), (1.4.4) p. 61, Def. 1.5.1 and Lem. 1.5.2 p. 66, behind R0.13–R0.14 on which R0.22 (i) rests. The README's reference list records the book as not freely available, and no other host was tried.

## Source issues

- none

## For the human reviewers

- none
