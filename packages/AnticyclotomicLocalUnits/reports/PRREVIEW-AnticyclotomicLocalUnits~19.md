# Review of AnticyclotomicLocalUnits (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `4d3c1d3`. All of them arrive with the merge of `main` into the branch: the two declared supplier gaps and the misplaced LocalFieldsRamification citation, which the previous report carried as small corrections on untouched text, are now ordinary citations, and each cited section was opened and states what is used. Against `main` the folder still changes only by §4.6. Accepted with no finding; one small correction (to the pull request's description) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The description's paragraph on other open pull requests is out of date for this folder

The paragraph says “#4811 edits Polylogarithms, AnticyclotomicLocalUnits and PadicMeasuresIwasawaAlgebras” and “none of these pull requests conflicts with this one in AnticyclotomicLocalUnits or PadicMeasuresIwasawaAlgebras”. #4811 has merged, and this head contains it. Since that merge, the heads of #4628 and #4629 no longer merge cleanly with this one in `TauCetiRoadmap/AnticyclotomicLocalUnits/README.md` (a trial merge of each head reports a conflict in that file). The conflict is with `main` itself, not with §4.6: a trial merge of each of the two with `main` alone conflicts in the same file. Text that would be right: “#4811 has merged and is contained in this head; #4628 and #4629 conflict with `main` in AnticyclotomicLocalUnits and are rebased on it, after which this pull request's §4.6, at the end of Layer 4, is away from their changes.” The sentences elsewhere in the description that speak of #4811 as open (“are edited by #4811 and #4856”, “suppliers that #4811 also edits”) are stale in the same way.

## N01 — README, throughout: locators into a text extraction

58 lines carry a locator of the form “BKO21 line 339” beside the theorem and printed-page locators; a reader holding the published article cannot resolve them. Untouched text; none of the changed passages adds one.

## Previous findings

The previous review had no finding (R); its other remarks are accounted for here.

- C01 (§0.2 cited “LocalFieldsRamification Layer 1”) — repaired: the *Needs:* line now reads “LocalFieldsRamification §0.2; `TauCeti.unitFiltration_one_isProP`”, and the Scope bullet and contract paragraph cite §0.2 and the supplier's contracts; “Layers 0–3” is gone.
- C02 (two inherited supplier gaps) — repaired: no gap token or “must provide” contract remains; §4.1 cites ImaginaryQuadraticClassNumber §2.3, §5.1 AbelianVarietiesOverFiniteFields §4.6, §5.4 EllipticCurves Layers 3 and 5 by unit title.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 contract: norm maps P_(n+1) into P_n via LocalFieldsRamification §0.2 | Φ_(n+1)/Φ_n totally ramified, degree p², i=1 | G_0=G_1=G, so φ(u)=u on [0,1]; ⌊φ(1)⌋=1; N(U(L,1))⊆U(K,1) | holds | none |
| §4.1 route: h(d)<p for p≥53 from ImaginaryQuadraticClassNumber §2.3 | p=53, \|d\|=424; d≡1 mod 8 so d≠−3,−4 | supplier: h≤√\|d\|(1+log\|d\|)/π; weaker 2+log form: 20.591·8.0497/π≈52.76<53; bound/p decreasing in p | holds; the cited bound implies the one used | none |
| §5.1 route: trace-zero curve over 𝔽_p from Waterhouse's list | q=p, a₀=1, a=0 | supplier's fifth case: “a₀ odd …, a=0” admitted for every p; \|0\|≤2√p | holds for every prime | none |
| §5.4 and contract: N(±2p), N(±p), N(0) from EllipticCurves Layer 5 | p=5, 7, 47 | p=5: (5+6+4−3)/12=1, 2, 0; p=7: (7+6−4+3)/12=1, 0, 2; p=47: (47+6+4+3)/12=5, 2, 2 | agree with the Check of §5.4 and with the supplier's formulas | none |
| §5.4: mass identity against s_p | p=47, (m,d,e)=(3,1,1) | 12·3+4+6=46=p−1; s_p=m+d+e=5=N(±94) | consistent between Layer 3(iii), Layer 5 and §5.4 | none |
| `exists_auxiliaryQuadraticField` (§4.1, cited by the changed text) | p=3; p=2 | d=−7: −7≡2 mod 3 nonsquare, 2 splits (−7≡1 mod 8), h=1, 3∤1; p=2 excluded by `p ≠ 2` | elaborated type matches the README statement | none |

The rows of the previous reports for untouched statements stand as in the previous review, of `4d3c1d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | LocalFieldsRamification §0.2 | yes, on main (“0.2 The unshifted norm inclusion”, under `Completed/`) | yes: N(U(L,i))⊆U(K,⌊φ(i)⌋) for finite Galois L/K | used at i=1 |
| §0.2 | `TauCeti.unitFiltration_one_isProP` | yes, at the pin, `TauCeti/NumberTheory/LocalField/UnitFiltration/ProP.lean` | yes: `IsProP p (unitFiltration K 1)` with p the residue characteristic | also named in LocalFieldsRamification's contracts |
| §0.2 | PadicMeasuresIwasawaAlgebras §§4.2–4.5, 5.2, 5.3 | yes, on main and at this head (“4.2 Structure of finitely generated Λ-modules” … “4.5 The Iwasawa coordinate and the initial Fitting ideal”, “5.2 Compact inverse systems and topological Nakayama”, “5.3 Finite free coefficient extension of inverse limits”) | yes: the Λ-module structure theory and coordinate, exact compact inverse limits with Nakayama, and W⊗ commuting with inverse limits for W finite free | unchanged items of the changed *Needs:* line |
| §0.2 | ProfiniteArithmetic §1.3 | yes, on main under `Completed/` (“1.3 The ℤ_ℓ-power on a pro-ℓ group”) | yes: the continuous ℤ_ℓ-power on a pro-ℓ group (`TauCeti.IsProP.padicPow`) with its additive and multiplicative laws | hypothesis `IsProP` is what `unitFiltration_one_isProP` gives; unchanged item |
| §4.1 | ImaginaryQuadraticClassNumber H1.3, H2.1–H2.3 | yes, on main; the former labels resolve by its “Former numbering” convention to §§1.3, 2.1–2.3 | yes: §2.3 states h(D)≤√\|D\|(1+log\|D\|)/π for negative fundamental D≠−3,−4, “in particular” D≡1 mod 8 | supplier's consumer list names this use |
| §4.1 | NonordinaryCMSpecialValues NCM.0, NCM.2 | yes, on main; its former-numbering table sends NCM.0 to §§0.4–0.6, 1.1 and the dictionary of §2.4, NCM.2 to §§3.1–3.6 | yes: the period Ω (§0.4), the auxiliary split prime for p≥5 inert (§0.5), W(φ)=+1 when 2 splits (§1.1), φ((p))=−p (§3.4) | unchanged item of the changed *Needs:* line |
| §5.1 | AbelianVarietiesOverFiniteFields §4.6 | yes, on main (“4.6 Elliptic curves: Waterhouse's list”) | yes: a=0 occurs when a₀ is odd | q=p |
| §5.1 | EllipticCurveModularity R29.5, R29.6 | yes, on main (“Layer R29.5: Quotient isogenies and modular parametrisations”, “Layer R29.6: The converse, modularity, and analytic continuation”) | yes: the parametrisation X₀(N)→E with the optimal curve, and unconditional modularity of every E/ℚ | unchanged items of the changed *Needs:* line |
| §5.1 | LubinTateFormalModulesAndQuasiCanonicalLifts LT.4 | yes, on main; LT.4 is Layer 4 by its identifier table (§4.3, §4.4) | yes: for W over W(𝔽_(p²)) with #W̄(𝔽_(p²))=p²+1−2sp the formal group is the Lubin–Tate module for sp | a_p=0 gives trace −2p over 𝔽_(p²), so s=−1 and π=−p, as §5.1 states |
| §5.1, §5.4 | EllipticCurves Layer 3 (Supersingular invariants and the Frobenius over 𝔽_(p²)) | yes, on main, a titled unit of Layer 3 | yes: j∈𝔽_(p²), π=[p]∘u, scalar Frobenius, d, e and the count s_p | — |
| §5.4 | EllipticCurves Layer 5 (Supersingular twist classes over 𝔽_(p²)) | yes, on main, a titled unit of Layer 5 | yes: for p≥5 the three counts, one class with [p] and one with [−p] above each invariant | supplies the scalar-Frobenius representatives |
| §5.4 | ModularCurvesPartII §12.1 | unchanged item of a changed line | as in earlier reviews | — |

- Source locators checked: none new; the diff adds no locator, and no seeded target's statement or locator is changed (§4.1 and §5.4 change only in their routes and *Needs:* lines).
- Library declarations opened at the pin: 1 (`TauCeti.unitFiltration_one_isProP`).
- Cross-roadmap citations resolved: 6 new or changed and 5 unchanged items of the changed *Needs:* lines, all opened on main.
- Record: against the merge base the folder changes by 17 lines, one heading added (§4.6), no layer or item removed or retitled; `Suggested.lean` unchanged (one declaration).
- Dependency check, run as prescribed: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.
- Pull request text against this head: the table row for this folder (§4.6, for InertAnticyclotomicCMMainConjecture) holds; the table sums to 31 units in 15 suppliers; 23 READMEs and three Lean files are changed, as stated; the paragraph on other open pull requests is C01.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; the Lubin–Tate dual-exponential law for local units is owned here and consumed by InertAnticyclotomicCMMainConjecture; the supersingular trace classes and the class-number bound are now owned by EllipticCurves and ImaginaryQuadraticClassNumber and cited here. No cited id is dropped by an open pull request; #4628 and #4629 conflict with main in this README (C01).

Source independence: changed passages only; 4 passages (the routes of §4.1 and §5.1, the opening of §5.4, the EllipticCurves contract paragraph) compared with 1 source (BKO21 §§3.0.1, 5.0.1 and the proof of Lemma 5.2), none shared beyond forced formulas; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
