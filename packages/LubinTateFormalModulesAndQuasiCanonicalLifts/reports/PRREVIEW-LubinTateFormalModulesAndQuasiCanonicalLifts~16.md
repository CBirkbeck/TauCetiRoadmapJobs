# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #4687 at 35b48f9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `0a7d567`. The change repoints two citations, §2.1's *Needs* line and the ModularCurves supplier contract, to the new ModularCurves §0.10, where the same pull request moves the fppf quotient by a closed finite locally free subgroup and its exact sequence. Both citations are correct: the exactness of `0 → G[π^m] → G[π^(m+n)] → G[π^n] → 0` that §2.1 states is covered by §0.10 and by the Tau Ceti affine declarations it names, the dependency check is clean, and `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning. There are no findings and one small correction: Layer 2's Dependencies and the Scope and ownership bullet were not updated to name §0.10. Nothing is left for a human to decide.

## C01 — Layer 2's Dependencies and the Scope and ownership bullet still name only ModularCurves §0B for the short exact sequences, which now come from §0.10

A reader who follows Layer 2's Dependencies (line 933, "ModularCurves §0B") or the Scope and ownership bullet on finite locally free group schemes (lines 2342–2347: "Exactness for short sequences of finite locally free group schemes, finite quotients, …: ModularCurves §§0B, 0C, 2B, 7C, 7D, 7E, 7F") lands on ModularCurves §0.2 (label 0B). At this head that section only says that the quotient by a closed finite locally free subgroup belongs to §0.10 (ModularCurves README, Layer 0.2). The exact sequence `0 → C → G → G/C → 0` that §2.1 uses is stated in §0.10, not in §0.2. The change updated §2.1's *Needs* line and the supplier contract but not these two summaries of what this roadmap takes from ModularCurves.

The fix is to add 0.10 in both places: "ModularCurves §§0B, 0.10" in Layer 2's Dependencies, and "ModularCurves §§0B, 0C, 0.10, 2B, 7C, 7D, 7E, 7F" in the scope bullet. With this change, the description's sentence that citations of ModularCurves 0B–0C add §0.10 holds for every place in this roadmap that means the quotient. Layer 5's citations of §§0B and 0C need nothing: §5.2 builds its quotient from the Serre product, and §5.5 takes `E/H` from ModularCurves §2B, whose own construction does not use §0.10.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.1: `0 → G[π^m] → G[π^(m+n)] → G[π^n] → 0` exact (now citing ModularCurves §§0B, 0.10) | `𝔾̂_m` over `ℤ_3`, `m = n = 1` | `A_2 = ℤ_3[T]/(T⁹−1)` free of rank 3 over `A_1 = ℤ_3[U]/(U³−1)`, `U = T³`; kernel `A_2 ⊗_{A_1} ℤ_3 = ℤ_3[T]/(T³−1) = μ_3`; ranks 3·3 = 9 | holds |
| ModularCurves §0.10 as consumed: fppf quotient by a closed finite locally free subgroup, exact sequence | `μ_9/μ_3` over `ℤ_3`, affine base | coinvariants of `T ↦ T⊗S`: `ℤ_3[T³]/(T⁹−1) ≅ ℤ_3[U]/(U³−1)`, i.e. `μ_3`, with projection `[3]`; covered by §0.3 item 3 (affine, finite locally free relation) | holds |
| Same, degenerate levels | `m = 0`; `n = 0` | `G[π⁰] = Spec R`, so `0 → Spec R → G[π^n] → G[π^n] → 0` (identity); `G[π^m] → G[π^m] → Spec R` | holds |
| Same, equal characteristic | `R = 𝔽_q[[t]]`, `f = tX + X^q`, `m = n = 1` | `A_2 = R[[X]]/(f∘f)` rank `q²`, free over `A_1` (rank `q`) with basis `1,…,X^(q−1)`; Tau Ceti `fppfQuotientSheaf` takes any `CommRing` | holds |
| Contract wording "closed finite locally free subgroups" (no "normal") | commutative `G[π^k]` | Hopf algebra `A_k` cocommutative, so every Hopf ideal is normal; §0.10 says so for commutative `G` | holds; no change |
| §5.5 (sampled; cites altered §0B) | `H = G[p]`, `L = p⁻¹T`; supersingular, `O₀ = W(𝔽_(p²))` | both sides `[p]` up to target coordinate; `#G[p](K̄) = #(O₀/p) = p² = #E[p](K̄)`; order-`p` `H` gives an `𝔽_p`-line, not `O₀`-stable | holds; `E/H` is ModularCurves §2.2's own construction (its *Needs*: §§0.1–0.3, 0.5, …) |
| §5.5 locator BKO21 §5, pp.957–959 | BKO21 lines 712–728 (p.958) | source forms `A′ = A/C`, `C = T′/T`, `End(Â′) ≅ ℤ_p + p^s O` via Gross: the transport cited | supported |
| §2.1 locators VZ07 Def. 2.2, pp.60–61; Y95 §3, p.295 | VZ07 lines 2795–2845; Y95 lines 99–120 | Def. 2.2 height of `[π]_F` on printed p.60, with Remark 2.3 and Lemma 2.4 continuing onto p.61; Y95 p.295 `T(G)` as a limit over `G[π₀^m]`, free of rank `n` | supported |
| Headline `finrank_adjoin_primitive_lubinTate_root` (unchanged) | `ℚ_3`, `f = (1+X)³ − 1`, `m = 1, 2` | `[ℚ_3(ζ_3):ℚ_3] = 2 = (3−1)·3⁰`; `[ℚ_3(ζ_9):ℚ_3] = 6 = 2·3` | holds |
| Headline `artinMap_apply_lubinTate_root` (unchanged) | `ℚ_3`, `u = 2`, `m = 1` | `[2⁻¹](t) = (1+t)^(2⁻¹) − 1`, so `ζ_3 ↦ ζ_3²`: arithmetic `χ(Art(u)) = u⁻¹` | holds |

- Source locators checked against the text: 5 (VZ07 Def. 2.2 and pp.60–61; Y95 §3 p.295; BKO21 §5 pp.957–959, p.958 construction).
- Library declarations opened at the pinned Tau Ceti: `TauCeti.CommHopfAlgCat.fppfQuotientSheaf` and `fppfQuotientProjection` (Algebra/AlgebraicGroup/Fppf/Quotient/Basic.lean), `isLimitFppfQuotientKernel` (…/Quotient/Exact.lean), `isLocallySurjective_fppfQuotientProjection` (…/Quotient/Projection.lean), `isPullback_fppfQuotientTorsor` (…/Quotient/Torsor.lean). All exist, over any commutative ring, for a normal Hopf ideal, with no representability claim.
- Cross-roadmap citations resolved: ModularCurves §0.10 (new at this head), §§0.2, 0.3, 2.2 and the former-label table (0B is 0.2, 0C is 0.3, 2B is 2.2) at this head. FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.12–R07.1.13 at this head.
- Record: the merge-base README has 10 layers; the head keeps all ids and titles, and no heading or Lean declaration is removed or added.
- Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory and BordismFormalGroups. The only object the change touches, the fppf quotient by a closed finite locally free subgroup, is owned by ModularCurves §0.10 (its affine sheaf by Tau Ceti), and FiniteFlatGroupsAndIntegralPadicHodgeTheory also cites it there. The universal deformation ring is owned by BordismFormalGroups §F5 and cited here. AnticyclotomicLocalUnits consumes this roadmap and owns nothing it does. The open revisions #4172, #4355, #4396, #4628 and #4629 of this roadmap contain this change and merge cleanly with it; the description says the ordering pull request is stacked on this one.
- Dependency check: `depcheck: 50 roadmaps, 230 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. ModularCurves is on main.
- Automatic checks: every check passes except the outside-folder check set aside below. Elaboration of `Suggested.lean`: 8 warnings, each `declaration uses 'sorry'`, and nothing else.
- Downstream use: not required in a review of a change. The 2.1 → ModularCurves §0.10 interface was checked clause by clause in the first four rows: `G` finite locally free commutative over affine `Spec R` comes from §0.2 / Tau Ceti; `C` closed, finite locally free and normal comes from the cocommutative Hopf ideal; the quotient comes from §0.10 (via §0.3 item 3); exactness comes from §0.10 with `isLimitFppfQuotientKernel`.

Source independence: changed passages only: the 2 changed lines are cross-roadmap citations, and 3 cited passages around them (§§2.1, 5.5) were compared with 3 sources (VZ07, Y95, BKO21), none shared; largest share Y95, 25 of 108 locators; contents not compared (the diff adds, removes or reorders no layer).

Research link: Layers 5–7 build the quasi-canonical lifts of Gross (1986) and Yu (1995), and Layers 8–9 build the towers and formal traces that Burungale, Kobayashi and Ota (2021) use for Rubin's conjecture on local units; rests on the README's summary and BKO21 §5.

## Not verifiable

- none: every locator in the changed and affected passages was read. LT65, recorded as uncertified, is cited in §2.2 only and was not needed.

Automatic checks set aside as false positives: the check for edits outside the folder, run by hand against `main`, flagged seven files in the five other roadmap folders that this pull request revises, which are the pull request's own.

## Source issues

- none

## For the human reviewers

- none
