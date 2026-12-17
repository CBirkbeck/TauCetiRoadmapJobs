# FIX-RT-ExplicitConsequencesOfAbc~2

Both passes of red-team round 2 accepted the roadmap with no finding. They raise four small corrections (a/C01, a/C02, b/C01, b/C02) and three format notes (a/N01, a/N02, b/N01). Each was checked and applied below. None overlaps another. `Suggested.lean` is unchanged.

## RT-ExplicitConsequencesOfAbc~2a/C01 (small correction) — applied

3.1, third Check: adds that for n ≥ 1, (n/(n+1))·k·log 2 ≤ log 2 + C fails for large k, and that the left side is 0 at n = 0. 3.3, second Check: "for n ≥ 1 … exponent 1 + 1/n; at n = 0 it reads 0 ≤ rad_F(x) + d_F + C". No other `1/n` occurs.

## RT-ExplicitConsequencesOfAbc~2a/C02 (small correction) — applied

10.2 route, new opening sentence: ℤ_p there is the valuation ring of Mathlib `IsDedekindDomain.HeightOneSpectrum.adicCompletion` at (p), over which `WeierstrassCurve.tamagawaNumberAt` is defined (TauCeti/…/Tamagawa/Product.lean, line 51); it is not `PadicInt`, and 9.1 is used only over ℤ_(p). The Mathlib contract list now names `adicCompletion` (AdicValuation/Completion.lean).

## RT-ExplicitConsequencesOfAbc~2a/N01 (format note) — applied

`additions/covolume-area-integral.lean`: the line `import Mathlib` and the blank line after it are removed. The supplier's `Suggested.lean` already imports Mathlib. The worker's `_with_declarations` gives byte-identical merged supplier files with and without that line (checked).

## RT-ExplicitConsequencesOfAbc~2a/N02 (format note) — applied

Conventions, "Routes": the separate indented paragraph "Where a route is not the source's, the section says so." is joined to the end of the bullet. The wording is unchanged.

## RT-ExplicitConsequencesOfAbc~2b/C01 (small correction) — applied

New "Not here" bullet after the TameSzpiro bullet. It says that ArakelovGeometryAndAbelianHeights §5.9 bounds h_st by h(j)/12 + 3. 7.2 bounds h_Fal(E/F) by (δ + h_∞(j) + log 1729)/12. In the semistable case 7.2 gives §5.9's inequality with constant (log 1729)/12 < 0.63. The two do not replace each other. Values are in the table below.

## RT-ExplicitConsequencesOfAbc~2b/C02 (small correction) — applied

Dependencies lines. Layer 7 adds EllipticCurvePeriodsAndModularParametrizations §1.1. Layer 10 adds Layer 2, EllipticCurves §4.4, EllipticCurvePeriodsAndModularParametrizations §§1.7, 2.6, 5.1, and Tau Ceti Tamagawa numbers. In Layer 4, "divisibility of minimal models" → "local minimal discriminants and the algorithmic Ogg exponent". The same scan found that Layer 6 omitted Layer 4 (6.3 needs 4.1), so Layer 4 is added there.

## RT-ExplicitConsequencesOfAbc~2b/N01 (format note) — applied

3.3 descent, "simple root of g⁺, so g⁺∘p = p′·G" → at a root z of p′ of multiplicity k, p − p(z) vanishes to order k + 1, so p′ divides g⁺∘p. Simplicity of the roots of g⁺ now gives only that G has simple roots, exactly at those of g⁺∘p.

## Checks run

Elaboration, `lake env lean packages/ExplicitConsequencesOfAbc/Suggested.lean` from the content checkout: exit 0. The output is four `declaration uses 'sorry'` warnings, at lines 122, 139, 158 and 170. These are the four headline theorems; there are no errors. The file is unchanged this round (`git diff` is empty). The 13 elaborated signatures of the worker's `signatures.md` were compared again with their README sections. Nothing changed: no README statement that a declaration mirrors was edited.

Dependency check (the command of the brief):

    depcheck: 40 roadmaps, 133 edges, 0 problem(s)

There is no UPWARD or CYCLE line. Both reviews reported 39 roadmaps and 127 edges. The same command on a scratch copy of the README before this round also gives 40 and 133. The difference is drift on main, not this repair.

Package gate (scratch repository, `gate . ExplicitConsequencesOfAbc --base HEAD~1`): every counter is 0, `OK`.

`roadmaps resolve packages/ExplicitConsequencesOfAbc/README.md`: there are no cross-roadmap citations found nowhere and no Lean names found nowhere. This includes the new `IsDedekindDomain.HeightOneSpectrum.adicCompletion`, which is also confirmed at the pin: it is a structure in `Mathlib/RingTheory/DedekindDomain/AdicValuation/Completion.lean`, namespace `IsDedekindDomain.HeightOneSpectrum`.

Supplier-addition check (the worker's `additions.package_problems`, run locally against the content checkout): 0 problems.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies | EllipticCurvePeriodsAndModularParametrizations §1.1 | yes, main | yes | 7.1 already cites it in its needs line |
| Layer 10 Dependencies | EllipticCurvePeriodsAndModularParametrizations §§1.7, 2.6, 5.1 | §§2.6, 5.1 on main; §1.7 is this package's addition | yes | the needs line of 10.1 lists them |
| Layer 10 Dependencies | EllipticCurves §4.4 | yes, main | yes | the needs line of 10.2 lists it |
| Scope, new bullet | ArakelovGeometryAndAbelianHeights §5.9 | yes, main (README line 1554) | yes | h_st(E) ≤ h(j)/12 + 3, the semistable identity, and U bounded below on the fundamental domain; prose comparison only, no edge |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.1 Check, f = X² | n = 0, 1; x = 2^k over ℚ | N_f = log 2 (only v = 2), h = k·log 2, d_ℚ = 0. At n = 0: 0 ≤ log 2 + C. At n = 1, k = 10: 3.47 against 0.69 + C, which fails once k > 2(1 + C/log 2) | holds as worded | "for n ≥ 1" |
| 3.3 Check, f = X(X − 1) | n = 0, 1 | n = 1: (1/2)·h ≤ rad + d_F + C, exponent 2 = 1 + 1/1. n = 0: 0 ≤ rad_F + d_F + C, true since each term is ≥ 0 | holds | "for n ≥ 1" |
| 3.3 descent, p′ ∣ g⁺∘p, G squarefree | p = X³ − 2; p = X² + 1 | X³ − 2: z = 0, k = 2, ord₀(X³) = 3 = k + 1. G = X(X³ − 2)/3 has simple roots 0 and ∛2·ζ, and g⁺∘p = X³(X³ − 2) divides 27G³. X² + 1: g⁺ = X(X − 1) and G = X(X² + 1)/2, whose roots 0 and ±i are simple; deg G = 3 = 2·1 + 1 | holds | reason rewritten |
| 10.2, ring ℤ_p | pin | `tamagawaNumberAt E v := (E.baseChange (v.adicCompletion K)).tamagawaNumber …` (Product.lean 51–53). `IsGlobalMinimal.isMinimal_adicCompletion` concludes over `𝒪[v.adicCompletion K]` (AdicCompletion.lean 256–258). Only the bound componentCount(s) ≤ ord_p Δ − 1 of 9.1 is used, at ℤ_(p) | holds | clause added |
| Scope bullet, §5.9 against 7.2 | semistable E; τ = i; 11a1 | (log 1729)/12 = 7.4553/12 = 0.6213 < 0.63. The bound (2π)⁻¹²/1729 = e^(−29.51) ≤ U_min ≈ 0.00202 = e^(−6.20). At τ = i: log((2π)¹²·Δ(i)) ≈ 22.05 − 6.33 = 15.73, and with log 1728 = 7.45 the product of 7.1 is e^23.2 ≥ 1. For 11a1, δ = h_fin(j) = 5·log 11 and h_Fal ≈ −0.308 ≤ 18.62/12 + 0.62 = 2.17. §5.9's envelope −1.321 ≤ 0.62 is consistent | holds | new bullet |
| δ(W) = h_fin(j) for semistable W | good and multiplicative v | good: m_v = 0, ord_v j ≥ 0. Multiplicative: α_v = 0, ord_v j = −m_v. So max(0, −ord_v j) = m_v at every v | holds | none (used in the bullet) |
| abs(Δ_W)·covol⁶ = (2π)¹²·abs(Δ(τ))·(Im τ)⁶ | Λ = ω(ℤ + τℤ) | Δ_W = g₂³ − 27g₃² = (c₄³ − c₆²)/1728. Δ(ωΛ_τ) = ω⁻¹²·(2π)¹²·Δ(τ), and covol = abs(ω)²·Im τ | holds | none (used in the bullet) |
| Dependencies lines, Layers 4, 6, 7 and 10 | a script over every needs line against its layer's Dependencies | every roadmap section and earlier layer named in a needs line now appears; Layers 1–3, 5, 8 and 9 were already complete | holds | four lines |

## Ownership

No construction, target or supplier section was added. The new Scope bullet compares 7.2 with ArakelovGeometryAndAbelianHeights §5.9 (on main) and assigns no ownership. 7.2 stays this roadmap's: it bounds h_Fal(E/F) for every equation by δ(W), and §5.9 does not state that bound. Ownership against the open pull requests was not re-checked this round, because no ownership claim changed.

## For the maintainer

- No Lean name, layer id or section id changed, and no name that other roadmaps cite changed.
- The addition `additions/covolume-area-integral.lean` no longer has an import line. Its merge into EllipticCurvePeriodsAndModularParametrizations `Suggested.lean` is byte-identical to the previous round's.
- The reviews' "For the human reviewers" items (licence of three definition bodies and of the 3.2 constants; 9.1 at p = 2, 3 resting on Saito through NeronModelsAndSemistableAbelianVarieties §5.3e; TameSzpiro still an open pull request) are unchanged. They were not acted on, as the brief requires.
