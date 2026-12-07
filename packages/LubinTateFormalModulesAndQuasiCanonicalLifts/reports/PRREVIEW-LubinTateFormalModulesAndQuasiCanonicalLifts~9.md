# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. The change cites ModularCurves §0.10 in §2.1's *Needs:* and in the supplier contract; §0.10 exists at this head and, with §2.1's faithfully flat `[π^m]`, supplies the exactness of `0 → G[π^m] → G[π^(m+n)] → G[π^n] → 0`, and the untouched passages citing ModularCurves §§0B–0C, the locators of §§2.1, 5.1 and 5.5, the dependency check and the elaboration of `Suggested.lean` were checked with it. Accepted with no finding: one small correction (two lists of ModularCurves sections still omit §0.10) and no format note. Nothing is left for a human to decide.

## C01 — The Dependencies of Layer 2 and the scope still send the exactness of short sequences to ModularCurves §0B, which no longer states it

A reader who looks up the owner of the exact sequences in the scope, or in Layer 2's Dependencies, lands on ModularCurves §0.2 (label 0B). At this head that section only says that the quotient by a closed finite locally free subgroup is §0.10's. The change adds §0.10 to §2.1's *Needs:* (line 684) and to the supplier contract (line 2585), but two untouched lists that the move affects keep the old target:

- the Dependencies of Layer 2 (line 933) read "ModularCurves §0B;";
- the scope bullet (lines 2343–2347) gives "Exactness for short sequences of finite locally free group schemes, finite quotients, …" to "ModularCurves §§0B, 0C, 2B, 7C, 7D, 7E, 7F".

The repair is to write "ModularCurves §§0B, 0.10;" at line 933 and "ModularCurves §§0B, 0C, 0.10, 2B, 7C, 7D, 7E, 7F" at line 2347.

## Previous findings

- The previous review read the head of another pull request (#3027, at `dd70a50`). That pull request adds §§4.2a, 4.2b and 4.3a, which are absent here. Both of its findings were already repaired there. Its only remaining remark (C01) concerns `HodgeTateLatticesAndLubinTateLogarithms/README.md`, a file this pull request does not contain. Nothing from it applies to this head.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.1 exactness, via ModularCurves §0.10 | `Ĝ_m` over `ℤ₃`, `m = n = 1` | `A_1 = ℤ₃[T]/(T³−1)`, `A_2 = ℤ₃[T]/(T⁹−1)`; `T ↦ T³` makes `A_2` free of rank 3 over `A_1`; kernel `A_2/(T³−1) = A_1`; `9 = 3·3` | holds | none |
| §2.1 kernel of `[π^m]` on `G[π^(m+n)]` | general `m, n`, height `h` | `[π^(m+n)] = [π^n]∘[π^m]`, `[π^n](Y) = Y·u(Y)`, so ideal `= ([π^m])`; kernel `A_m`; `q^(h(m+n)) = q^(hm)·q^(hn)` | holds | none |
| §2.1 degenerate levels | `m = 0`; `n = 0` | `A_0 = R`, `[π^0] = id`: `0→0→G[π^n]→G[π^n]→0`; `0→G[π^m]→G[π^m]→0→0` | holds | none |
| §2.1 equal characteristic | `𝔽_q[[t]]`, `f = tX + X^q`, `m = n = 1` | `A_1` rank `q`; `f∘f` reduces to `X^(q²)`, `A_2` rank `q²`, free of rank `q` over `A_1`; §0.10 has no characteristic hypothesis | holds | none |
| ModularCurves §0.10 hypotheses against §2.1 data | `G = Spec A_(m+n)`, `C = Spec A_m` | `G` affine over `Spec R`; `A_(m+n) ↠ A_m` closed; `G×C → G` free of rank `q^(hm)`: ModularCurves §0.3 item 3 applies | met | none |
| §2.1 negative control | additive module over `𝔽_p` | `[π] = 0`; `R[[X]]/(0)` not finite, so `C` is not finite locally free and §0.10 does not apply; the finite-height hypothesis excludes it | consistent | none |
| §2.1 locators | VZ07 Def. 2.2, pp.60–61; Y95 §3, p.295 | VZ07 line 2833 (p.60): height of `[π]`; Lemmas 2.4–2.5 p.61 (line 2839–2855); Y95 line 116–122 (p.295): `G[π^m]` with `[π]` transitions, `L ↔ C_L` | agree | none |
| §5.1 (seeded; cites ModularCurves §§0B, 0C) | Y95 §3 pp.295–296; G86 §5 p.324 | Y95 line 121–135; G86 line 180–189 (p.324): `T′/T` finite gives `G′`, Serre's formula; §0B used for finite flat subgroups, not the quotient | agree; unaffected | none |
| §5.5 (seeded; cites ModularCurves §§0B, 2B) | BKO21 §5, pp.957–959 | §5 opens p.955 (line 551); `A′ = A/C`, `End ≅ ℤ_p + p^sO` on p.958 (line 712–728); `E/H` built by ModularCurves §2.2's own route | agree; unaffected | none |
| `exists_formalModule_of_isLubinTateSeries` | `f = (1+X)^p − 1`, `p = 2` | `f = 2X + X²`, `F = X+Y+XY`; `f(F) = (1+X)²(1+Y)² − 1 = F(f(X), f(Y))` | holds | none |
| `exists_lubinTate_interpolation` | `n = 0`; `n = 1, a = 1, f = g` | `n = 0`: `H = 0`, the only series with zero constant term; `n = 1`: `H = X` | holds | none |
| `finrank_adjoin_primitive_lubinTate_root` | `ℚ_p`, `f = (1+X)^p − 1`, `m = 1, 2` | degrees `p − 1`, `(p − 1)p`; formula `(q−1)q^(m−1)` gives the same | holds | none |
| `artinMap_apply_lubinTate_root` | `ℚ_p`, `π = p`, `u ∈ ℤ_p^×` | `[u⁻¹]_f = (1+X)^(u⁻¹) − 1`; `Art(p^r u)(ζ−1) = ζ^(u⁻¹) − 1`, matching `χ_cyc(Art(u)) = u⁻¹` | holds | none |
| `artinMap_fixes_lubinTate_roots_iff` | `m = 0`; `ℚ_p`, `m = 1` | `m = 0`: root `0` fixed by all, right side `p^ℤ·O^× = Kˣ`; `m = 1`: `p^ℤ(1 + pℤ_p)` both ways | holds | none |
| Honda type and model (§4.3) | `ℓ_s = Σ (sp)^(−j) X^(p^(2j))` | at `X^(p^(2j))`, `j ≥ 1`: `p(sp)^(−j) − s(sp)^(−(j−1)) = s^(−j)p^(1−j)(1 − s²) = 0`; so `pℓ − sℓ(X^(p²)) = pX` | holds | none |
| `isLubinTateSeries_zsmulSeries_formalGroup` | `#E(𝔽_(p²)) = p² + 1 − 2sp` | Frobenius polynomial `(T − sp)²`; `End` a domain, so Frobenius `= sp`; `[sp]` reduces to `X^(p²)` | holds | none |

- Source locators checked against the text: 6 (VZ07 Definition 2.2, p.60, and Lemmas 2.4–2.5, p.61; Y95 §3, pp.295–296; G86 §5, pp.324–325; BKO21 §5, pp.955–959).
- Library declarations opened at the pin: Mathlib `PowerSeries.exists_isWeierstrassFactorization`, `PowerSeries.IsWeierstrassFactorizationAt.algEquivQuotient` (`Mathlib/RingTheory/PowerSeries/WeierstrassPreparation.lean`); Tau Ceti `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat`, `TauCeti.finiteLocallyFreeBicommutativeHopfAlgCatOpEquivFiniteLocallyFreeCommAffineGroupSchemeCat` (`TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/FiniteLocallyFree.lean`).
- Cross-roadmap citations resolved at this head: ModularCurves §0.10 ("Quotients by finite locally free subgroups"), §0.2 (label 0B, which now sends the quotient to §0.10), §0.3 (label 0C), and the label table rows 0B → 0.2 and 0C → 0.3. This pull request's edits to FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups, EndoscopicTransferAndUnitaryTraceComparison and ClassFieldTheory touch none of the sections cited here (R07.1.x, §F5, §§10.2 and 12.3, Layers 6–8).
- Record: comparing the README at the merge base with the head, 0 layers or items were removed, 0 ids retitled and 0 added. `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed in the worker's run. A rerun by hand flags the 41 files this pull request changes in its other folders, which are the pull request's own, so they are not a defect. Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean` gives 8 warnings, all `declaration uses sorry`. No Lean declaration changed, so the one-tactic probe and the signature comparison had nothing new to test.
- Other open pull requests changing this roadmap: #3027 adds §§4.2a, 4.2b and 4.3a and touches neither changed line. Its conflicts with this pull request lie in other folders.
- Downstream use: the §2.1 exact sequence `0 → G[π^m] → G[π^(m+n)] → G[π^n] → 0`, 4 clauses. The torsion schemes come from §2.1 (`A_m`); the inclusion and `[π^m]` from §2.1's API; faithful flatness of `[π^m]` from §2.1's API (`A_(m+n)` free over `A_n`); fppf quotient and exactness from ModularCurves §0.10 on §0.3 item 3.

Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory and BordismFormalGroups, and also GroupSchemesOverABase §4.1. The object of the change is the fppf quotient of a finite locally free group scheme by a closed finite locally free subgroup, with its exact sequence. Its owner is ModularCurves §0.10, to which this pull request moves it from §0.2. FiniteFlatGroupsAndIntegralPadicHodgeTheory cites §0.10 at this head. GroupSchemesOverABase §4.1 states quotients over a field only. AnticyclotomicLocalUnits consumes this roadmap (LT.2, LT.8), and BordismFormalGroups shares nothing with the change.

Source independence: changed passages only. The two changed lines are lists of citations and contain no source wording. 4 passages of the affected sections (§2.1 against VZ07 and Y95, §5.1 against G86, §5.5 against BKO21) were compared with 4 sources, and none is shared beyond formulas. Largest share: Y95, 24 of 99 locators. Contents were not compared, since the change adds, removes or reorders no layer.

Research link: Layers 1–2 are Lubin and Tate's (1965) explicit local class field theory. Layers 5–7 build the quasi-canonical lifts of Gross (1986) and Yu (1995). Layers 8–9 build the towers that Burungale, Kobayashi and Ota (2021) use for Rubin's conjecture on local units. Rests on the README's summary and references, and on G86, Y95 and BKO21 as read.

## Not verifiable

- none within the passages reviewed (LT65 is cited by its locator as a paywalled text, outside the change).

## Source issues

- none

## For the human reviewers

- none
