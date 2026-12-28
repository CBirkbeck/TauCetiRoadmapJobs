# Review of CrystalsAndSyntomicWindowsPartVII (pull request #9849 at 55cb24f)
**Verdict:** needs changes

**Summary.** Possibly out of scope: the headline 2.8(a), Lang's theorem on congruence levels, is carried neither by the OpenAI development nor by a refereed source the README cites. Changes are needed for two findings about suppliers and ownership, not about the mathematics: the AbelianDualityAndLiftingPartII ids on the needs lines of 3.4 and 3.7 carry no section sign, which hides a supplier that is neither on main nor in an open pull request, and the families over a window of 1.10 are also owned by FunctionFieldLeadingTerms §1.27. Every statement and Check I computed holds, and `level_lang` elaborates at the README's generality. There are three small corrections and one format note, and whether 2.8(a) is in scope is left to a human.

## R01 (P2) — The AbelianDualityAndLiftingPartII citations on the needs lines of 3.4 and 3.7 and in Layer 3's Dependencies carry no section sign, so the tools lose the supplier edge

The merge order and the needs checker are built from these lines. With the ids written as `AbelianDualityAndLiftingPartII 1.1` and `AbelianDualityAndLiftingPartII 3.5`, the content repository's tools take `1.1` and `3.5` for this roadmap's own sections, which exist here, and drop the edge. So nothing holds this pull request back for a supplier that is neither on main nor in any open roadmap pull request.

The unsigned ids stand on the needs line of 3.4 (lines 976–977), on that of 3.7 (line 1207) and in Layer 3's Dependencies (lines 1252–1254 and 1266). The Conventions (lines 133–137) state the exception: the ids of that roadmap "are written plainly after the name with no section sign". I reran the repository's needs checker on this head: it reports nothing, and AbelianDualityAndLiftingPartII is not among the roadmaps whose citations it resolved. The citation search finds no roadmap of that name on main or in an open pull request. The cited §§1.1(a), 1.2(c) and 3.5(e) exist only in that roadmap's accepted design on the board, where they do state weak completion relative to a subring, universal vector extensions and models.

The fix is to write `AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5` on 3.4's line and `AbelianDualityAndLiftingPartII §§1.2 and 3.5` on 3.7's, to sign the ids in the Dependencies the same way, and to delete the exception from the Conventions. The checker will then hold this pull request until AbelianDualityAndLiftingPartII opens as a pull request. That is where the dependency really stands.

## R02 (P2) — Families over a window, and the theorem of 1.10, are owned both here and by FunctionFieldLeadingTerms §1.27

Two owners of one notion means two statements to keep in step. Both roadmaps also offer it to the same consumer: this README's Downstream consumers and those of FunctionFieldLeadingTerms (its README lines 1610–1611) both say that FunctionFieldLeadingTermsPartII uses their section.

FunctionFieldLeadingTerms is at the head of pull request #9842. Its §1.27 (`TauCetiRoadmap/FunctionFieldLeadingTerms/README.md`, line 377) gives the same definition: a dual pair of projective abelian schemes over `U`, generic groups, Néron models, and Cartesian arrows along `j`. Its clause (b) states the same theorem: unique Cartesian arrows `a_η`, `d_η`, and duality of the generic triple by `P_η`. It cites OAI26lib DualAbelianFamily.lean, not this roadmap, and its Scope and ownership (line 1671) claims "families over windows with their abelian schemes and generic triples (1.27)". This README's Scope and ownership ends with "so the citation runs from it to 1.10" (line 1306), which is not true at that head.

This roadmap comes first in the merge order, so 1.10 should stay here. The fix belongs to the FunctionFieldLeadingTerms pull request: §1.27 there becomes a citation of CrystalsAndSyntomicWindowsPartVII §1.10. It can keep, as a remark, its extra clause that `A_f` is an abelian scheme over `U`. Its consumer entry then points here. No sentence of this README needs to change once that is done.

## C01 — The description omits AbelianDualityAndLiftingPartII as a prerequisite and overcounts the supplier addition

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". But 3.4 and 3.7 take weak completions, universal vector extensions and models from AbelianDualityAndLiftingPartII. That roadmap is not on main and is not in the description's merge order, so this pull request cannot merge before it. Suggested sentence: "AbelianDualityAndLiftingPartII (§§1.1, 1.2, 3.5) is a prerequisite that is not yet a pull request; it must reach main first." Separately, "new sections at the end of a layer" should read "one new section, §2.11, at the end of Layer 2".

## C02 — The Conventions claim a library declaration for every statement of 1.1–3.7, but the uniqueness of `a_η`, `d_η` in 1.10 has none

The Conventions, under "Routes and statuses" (lines 118–121), list as exceptions only 2.8, 3.9, the uniqueness clause of 1.1(c) and §2.11. The locator of 1.10, DualAbelianFamily.lean at commit 25d68c0, defines `aη` and `dη` by choice from an existence statement. It has `aη_comp`, `dη_comp`, `Pη` and `isDual`, and no uniqueness declaration. The README's own T1 route does prove uniqueness, so no result is affected. Add "the uniqueness clause of 1.10" to the exceptions.

## C03 — The Lie-bundle section is cited as a whole layer of NeronModelsAndSemistableAbelianVarieties instead of by its id

The needs lines of 2.2 (line 674) and 2.8 (line 827) and Layer 2's Dependencies (lines 844 and 849) cite "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group scheme)". The tools read this as Layer 1 of that roadmap on main, which lacks the section. At the head of the NeronModelsAndHeights pull request, the section is §1.13, and that pull request is named in this description's merge order. CrystalsAndSyntomicWindows §2.3(g) already cites it as `NeronModelsAndSemistableAbelianVarieties §1.13`. Cite it the same way here.

## N01 — The §2.11 addition adds no line to the supplier's own lists

The addition adds no entry under NeronModelsAndSemistableAbelianVarieties' Downstream consumers naming this roadmap and §2.11. Layer 2's Dependencies there also do not name SchemeAndStackFoundations §3.8, which §2.11 needs. One line in each would complete the supplier's bookkeeping.

## Questions for the author

- Is there a refereed statement of 2.8(a) that could be cited? One candidate is Lang's theorem for connected pro-algebraic groups over a finite field, applied to the congruence levels through Greenberg's realisation. The README cites none, and I did not open such a text, so I could not settle the scope test for this headline.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1(a) end maps | `v = ∞`; `ι_0` in place of `ι_∞` | `X ↦ T⁻¹ ↦ T^((−1)(−1)) = T`, renamed `X`; `ι_0(T⁻¹)` has coefficient 1 in degree −1 | holds; wrong end map excluded | none |
| 1.1(b) criterion | `t ↦ X²` on `k[[t]]`; `𝔞 = 0` | image is series in `X²`, `X` not a value; `lim R/0ⁿ = R`, `g = f` | hypothesis needed; degenerate case holds | none |
| 1.1(c) `e_v` | `v = ∞` | `e_∞(T⁻¹) = X`, so `T ↦ X⁻¹ = ι_∞(T)` after renaming | holds | none |
| 1.1(d), (e) | `ℤ/4`, `w = 2`; `𝔾_a`; `w = 0`; `w` a unit | `2ω`: start 0, stop `4 = 0`; `x − wt ∈ w²R`; `w = 0` forces `x = 0`; unit: every pair matches | holds | none |
| 1.1(f) grid `e = u⁻¹` | `γ = 0, 1`; `j = 1, 2, 3` | `γ = 0` fails at `t = 1`; `cell_1(j) = u^(j+1) + u^(2j−2)`: `k[[u]]`, `u²`, `u⁴` | holds | none |
| 1.10 families | zero family; `a_U = 0` | `a_η = η_w`, `a_U∘a_η = j∘η_w = η`; zero composite is not the Cartesian arrow | holds; locator lacks uniqueness | C02 |
| 1.10 ownership | FunctionFieldLeadingTerms §1.27 at its head | same definition and theorem; cites OAI26lib, not 1.10 | two owners | R02 |
| 2.2(a) filtrations | `3ⁿℤ`, `ℤ_3`; `×3` on `ℤ_3`; non-additive bijection | `2a+1 ∈ ⋂3ⁿℤ` impossible, `a = −1/2` in `ℤ_3`; graded map 0, `1 ≠ 3x`; `tⁿℝ[t]` incomplete | Checks true | none |
| 2.2(b), (c) | `k[s,t]_(s,t)/(st)`, `w = a = s`; `x² = 1+t` over `𝔽_p[t]_(t)` | `0 − st = 0 ∈ s²R`, `t ≢ 0` mod `s`; `1+t` not a square in `𝔽_p(t)` | both hypotheses needed | none |
| 2.2(f) headline | `𝔾_m` char `p`; `(n:k) = 0` on `𝔾_a`; grid `u⁻¹`, `j ≥ 4` | `(1+u^l y)^p ∈ level(pl) ⊂ level(2l)`; `n·x = 0`; `cell_1(j) = u^(j+1) = level(j+1)` | holds; sandwich lower end attained | none |
| 2.3(a), (d), (e) headline | `p = 2`, `α ∈ 𝔽_4∖𝔽_2`; arithmetic path, `I ≠ ∅`; zero family | `φ(α) = α+1 ≠ α`; `z − φ^d z = 0` on `𝔽_p^I`; `0 → 0` onto | holds for `geo_v`; Check true | none |
| 2.8(a) headline | `𝔾_m`; `ℤ/2`, `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1`; `p = 2`, `d = 1` | `x/φ^d x ≡ 1+u^j(z−φ^d z)`; image 0 in `ℤ/2`; `u` missed; `φ(α) = α²`; `y²−y = c` solvable | each hypothesis needed | none |
| `level_lang` (Lean) | existence of `τ`; `e = 0`; one-tactic probe | `τ(f)_n = f_n^(1/p^d)`, linear as `a^(p^d) = a` on `K`; `Nat.card K = 1` impossible; `rfl`, `simp`, `infer_instance` fail | not vacuous, not padding | none |
| 3.4(d) tube | `ω² = wω`; `δ(ω²)` | `(w^(p−1)ω)² = w^(2p−1)ω = σ(w)σ(ω)`; `2λwω` on both sides | holds | none |
| 3.4, 3.7 supplier ids | needs lines 976–977, 1207 | needs checker sees no AbelianDualityAndLiftingPartII citation; supplier not on main nor open | edge lost | R01 |
| 3.5(b) estimates | `p = 3`, `n = 1`; `j = 16, 17, 19`; `σ(u^j)` | `3r = 0` in `W/9` gives `r ↦ 0` in `W/3`; `24, 24, 28 ≥ 21, 22, 24`; `pj ≥ 2j` for `j ≥ 0` | holds | none |
| 3.6(a) key | digit on `I₁`; `E` in place of `D` | digit 0 iff `z_i ∈ pW_n`, so `z_i = p·y_i`; `I₂` free | holds | none |
| 3.7(d) Extension | `ℤ²`, `f(x,y) = (x, x+y)`, `g = pr₁` | `f^d(1,0) = (1,d)`; other hypotheses hold; no `N` kills `0 ⊕ ℤ` | `N` needed | none |
| 3.7(e) headline | zero family; library `TailSide`, `Tail` | `Idx = ∅`, `Q̄ = 0`, `B = 0`, any `C`; fields match README order; `Tail` reads `d.geo` only | holds | R01 (ids) |
| 3.9 headline | arithmetic against geometric gap | `Λ_k̄ = Λ ⊗ k̄[[u]]`, `Λk̄[[u]]^I ∩ 𝔽_p((u))^I = Λ`; library uses the slack only via `gap`, `3r < j` | holds | none |
| §2.11 (iii), (iv) | `𝔾_m/ℤ_2`, `j = 1`, `i = 2`; `p` odd; `−1 ∈ G_1`; `ℤ/2` | `(ℤ/8)^× ≅ (ℤ/2)²` against `ℤ/4`; both `ℤ/p²`; `(−1)² = 1`; `G_j` trivial | `i ≤ j`, invertibility needed | N01 (lists) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head f01f9a3 | yes | (a) bases, (b) `Ô_v` complete DVR |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | main | yes | `ω_M` finite projective |
| 1.1 | NeronModelsAndHeights §1.1 | open head 5ba7b08 | yes | (a) end maps, (b) `Line_p`, torus window |
| 1.1 | AbelianDualityAndLifting §1.1 | open head f3fbafb | yes | (a) groups, (g) tangent modules |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | open head 6a693d6 | yes | (a) returning series `ℓ` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 | open head 6a693d6 | yes | (g) tangent bases over any ring |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head bf1adea | yes | (g) conditions |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | (c) windows |
| 1.10 | AbelianDualityAndLifting §1.1 | open head | yes | (a3), (b) dual pairs |
| 1.10 | NeronModelsAndHeights §1.1 | open head | yes | (b) torus window |
| 1.10 | NeronModelsAndHeights §2.2 | open head | yes | (a) Néron models over a base |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §2.11 | this pull request | yes | (ii) completeness |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 | §1.13 at NeronModelsAndHeights head | yes | cited by layer (C03) |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2 | open head a0af173 | yes | (c) congruence subgroups, comparison |
| 2.2 | AbelianDualityAndLifting §1.1 | open head | yes | (g) |
| 2.3 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (a), (f)(ii) Lang property |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §2.11 | this pull request | yes | (ii), (iii), (v) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 | §1.13 at NeronModelsAndHeights head | yes | C03 |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (f)(ii) |
| 3.4 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (c), (h), (j), (l) |
| 3.4 | CrystalsAndSyntomicWindows §1.2 | open head | yes | (a) finite projective algebras |
| 3.4 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head 50f0c0d | yes | (e) packages, (L4), (L5), (N) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.2 | open head | yes | (a) probes, (f) local probes |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | (a) lift torsor |
| 3.4 | AbelianDualityAndLiftingPartII 1.1 | board design only | yes | (a) weak completion; unsigned (R01) |
| 3.4 | AbelianDualityAndLiftingPartII 1.2 | board design only | yes | (c); R01 |
| 3.4 | AbelianDualityAndLiftingPartII 3.5 | board design only | yes | (e) models; R01 |
| 3.5 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (f), (h), (j) |
| 3.5 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | (c) `bot̄` |
| 3.6 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (h) |
| 3.6 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head | yes | (e) |
| 3.6 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | `Q̄` and maps |
| 3.7 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (i), (k) tails of order `j` |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head | yes | (e) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | (g) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.2 | open head | yes | (f) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | `Q̄`, `liftP`, `d̄`, `θ̄` |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.6 | open head | yes | `tail(n, j)` at its opening |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.7 | open head | yes | tail vectors; (a) tail sides, `Tail` |
| 3.7 | AbelianDualityAndLiftingPartII 1.2, 3.5 | board design only | yes | R01 |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | (g) |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §3.7 | open head | yes | (a), geometric half only |

- Source locators checked: OAI26TCD §13.2.2, proof of Lemma 13.7, printed p. 67, reference [45] = Lang, Amer. J. Math. 78 (1956), as cited. OAI26lib at 25d68c0: every declaration name of the 40 locators found in its 36 files. Statements read for 1.1(g)–(h), 1.10, 2.2(f), 2.3, 3.6(a), 3.7(e), and the closed term `Depth.TailPackage.functionBSD`.
- Library declarations opened at the pins. Mathlib: `PowerSeries.algebraPowerSeries` (coefficientwise map), `surjective_of_mk_map_comp_surjective`, `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`, `IsAdicComplete.liftRingHom`, and 9 further names. Tau Ceti: `TauCeti.IsCompleteFiltration` with `comp_add_right` and `surjOn`, `isCompleteFiltration_pow_smul_top`, the projective-line charts and torus, `tangentSpace`, `isInfinitesimallyLinear_yoneda` (the only instance), the congruence-subgroup files, `kerReduction`.
- Cross-roadmap citations resolved: 42 rows above. The comparison citations AlgebraicCurves §5.7, ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7, HeightsRationalPointsAndObstructions §§1.15a and 1.15b, NeronModelsAndSemistableAbelianVarietiesPartII §1.1 and SchemeAndStackFoundations §3.8 all exist on main.
- Automatic checks: all passed at this head. I reran the dependency check (0 problems) and the needs checker (0 findings; it does not see the unsigned ids of R01).
- Elaboration: `Suggested.lean` gives only the `sorry` warning. `#check` of all four declarations shows every binder present and matches README 2.8(a). The one-tactic probe on `level_lang` fails.
- Supplier addition §2.11: placed after §2.9 and before Layer 2's Examples, as a `###` unit. Its route derives (i)–(v), its Checks hold, and it carries no record line. It is not stated elsewhere: Tau Ceti has the affine ideal form, HeightsRationalPointsAndObstructions §1.15b the commutative complete-DVR chart.
- Filed text: 7 sections compared (board issue 45407); departures: none.

Downstream use: 3.7(e) deep tails, 9 clauses: `p` prime → hypothesis; family over the torus window → 1.10, 1.1(g), NeronModelsAndHeights §1.1(b); `U` → AbelianDualityAndLiftingPartII §1.2(c) (design only, R01); model over `GW` → AbelianDualityAndLiftingPartII §3.5(e) (design only, R01), CrystalsAndSyntomicWindows §1.1(c); package `c` → CrystalsAndSyntomicWindowsPartIV §3.4(e); tangent basis `b` → CrystalsAndSyntomicWindowsPartIV §3.4(e), CrystalsAndSyntomicWindows §2.3(g); `deep_b(j)` → 1.1(h); `Tail` → CrystalsAndSyntomicWindowsPartVI §3.7(a); `∃C ∀n>0 ∀j≥Cn` → explicit.
Downstream use: 2.3(e) Lang on disks (FunctionFieldLeadingTermsPartII), 6 clauses: `geo_v` → 1.1(g); gap of `grid(geo_v)` → 1.1(f), 2.3(c); `3γ < j` → explicit; disk → 1.1(g); `φ_v` → 2.3(b); onto → 2.2(a) (onto), CrystalsAndSyntomicWindows §1.1(f)(ii).
Downstream use: 2.8(a) as `level_lang`, 7 clauses: `K` finite, `k` algebraically closed → Mathlib `Finite`, `IsAlgClosed`; smooth separated finite-type commutative group → `GrpObj`, `IsCommMonObj`, `Smooth`, `IsSeparated`, `QuasiCompact` on `Over`; points → `pointOver`; `φ^d` → `τ` with `hτ`; `level_j` → `congruenceLevel`; graded pieces → NeronModelsAndSemistableAbelianVarieties §2.11(ii), (iii), (v) and §1.13; Artin–Schreier → CrystalsAndSyntomicWindows §1.1(f)(ii).

Overlap check: read CrystalsAndSyntomicWindowsPartVI, FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindows and NeronModelsAndHeights (no roadmap on main is in the other two lists). Families over a window are owned both here and by FunctionFieldLeadingTerms §1.27 (R02; this roadmap is the earlier owner). Congruence subgroups over `Spec K`: CrystalsAndSyntomicWindowsPartIII owns, and 2.2(b) is the general-base form and cites it. Conditions, probes and `Tail`: CrystalsAndSyntomicWindowsPartVI owns, cited. The line, its ends and Néron models: NeronModelsAndHeights owns, cited. `ℓ`, the Lang property, `L_f` and tails of order `j`: CrystalsAndSyntomicWindows owns, cited.

Source independence: 11 passages compared with 2 sources: the OAI26lib docstrings of `Pair`, `Matches`, `Grid`, `At`, `Family`, `deep`, `Tube` and `tray`, the module text of Tail.lean, and OAI26TCD §13.2.2 p. 67 against 1.1(e), 1.1(f), 1.10, 1.1(h), 3.4(d), 3.7(a), 3.7(e) and 2.3. Nothing is shared beyond formulas. Largest share: OAI26lib, 40 of 44 locators. Contents compared with OAI26lib's folder tree: Layers 1–2 mix four of its folders, and Layer 3 is one folder whose files 3.4–3.7 group in the order their Needs lines force. Independent.

Research link: 3.7(e) is the tail hypothesis of the syntomic window comparison. The OpenAI collection's formal proof of the function-field BSD input uses it through the closed term `Depth.TailPackage.functionBSD` (OAI26lib, Assembly/BirchSwinnertonDyer.lean; README Summary). 2.3(e) and 2.8(a) are forms of Lang's theorem (Lang, Amer. J. Math. 78 (1956), as OAI26TCD §13.2.2 cites it).

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the headline 2.8(a) only (Lang's theorem on congruence levels, the statement of `level_lang`). The deep tails, cells and disks are carried by the OpenAI development OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), which decision 1 covers. The README itself says no declaration there carries 2.8(a), and it cites no refereed source that states it. Lang, Amer. J. Math. 78 (1956), cited through OAI26TCD (an unrefereed OpenAI preprint), treats algebraic groups over a finite field, not congruence levels. Field: arithmetic algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- Whether OAI26lib's `exists_factor` for Cartesian arrows, which lies outside the cached files, states uniqueness. DualAbelianFamily.lean itself has no uniqueness declaration.
- The T2 side conditions of 3.4–3.7, which are the library's arithmetic: I read the statements, not the proofs.
- AbelianDualityAndLiftingPartII exists only as a board design, so its numbering may change before it opens as a pull request.

## Source issues

- none

## For the human reviewers

- Scope: 2.8(a), Lang's theorem on congruence levels and the one headline stated in `Suggested.lean`, is not carried by OAI26lib (README Conventions, line 119). The README cites no refereed source stating it.
