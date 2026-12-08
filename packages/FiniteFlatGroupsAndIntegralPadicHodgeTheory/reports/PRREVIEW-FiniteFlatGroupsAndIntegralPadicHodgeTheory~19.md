# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4687 at 608f067)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `0a7d567`. Every changed line adds ModularCurves §0.10 beside Layer 0C where the quotient of a finite locally free group by a closed finite locally free subgroup is used; that is where the quotient is at this head, and the earlier review's correction (three summaries and five citations that omitted §0.10) is repaired in full. The two statements whose text the change touches and that carry a source, the admissible models of §R07.G1 and the dyadic amalgam of §R07.G8, were read against Mazur 1977 and hold. Accepted with two small corrections, neither blocking: two further places that use the same quotient still omit §0.10, and one *Needs:* line in untouched text names no ModularCurves section at all. Nothing is left for a human to decide.

## C01 — The Dependencies of Layer R07.6 and the *Needs:* of §R07.1.6 still omit ModularCurves §0.10

A reader who takes the ModularCurves sections of Layer R07.6 from its Dependencies paragraph will not find the section that holds the group quotient. §R07.6.7 now cites "ModularCurves Layers 0C and 0.10 for closure and finite flat quotients" (line 8295), but the layer's Dependencies still read "Layers 0B, 0C, 0E, 2A and 7E" (line 8539); the Dependencies of Layers R07.1 and R07.G were brought into line, this one was not. Adding 0.10 there ("Layers 0B, 0C, 0E, 0.10, 2A and 7E") settles it.

The same holds for the *Needs:* of §R07.1.6 (line 650, "Layers 0C and `7E`"): its proof sketch takes the ranks of `G^0_{v+1}/G^0_v` and `G^ét_{v+1}/G^ét_v` "by the Lagrange formula for quotients", and at this head the quotient of a finite locally free group by a closed finite locally free subgroup is ModularCurves §0.10's, while §0.3 (the former 0C) gives quotients of affine schemes by finite groups and by finite locally free equivalence relations. "Layers 0C, 0.10 and `7E`" would match the other fourteen places.

## C02 — Untouched text: `README.md`, §R07.6.7, the *Needs:* line names no ModularCurves section although its sources sentence relies on one

The sources sentence of the model-closure targets of §R07.6.7 (line 8295) cites ModularCurves for the finite flat quotients, but the *Needs:* line of the section (line 8314) lists only sections of this roadmap. The omission is on `main` already. Adding "ModularCurves Layers 0C and 0.10" to that line would make the two agree.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §R07.G1 admissible models and `admissible_subquotient` (sampled; *Needs:* changed) | `G = ℤ/ℓ` over `U`; `G = 0`; `G` with nontrivial `I_P`, e.g. order-`ℓ²` module with `I_P` fixing a line | `ℤ/ℓ`: `H = 0` gives fibre order 1, `H = G` gives order `ℓ`, finite flat; `G = 0`: one model; nontrivial `I_P`: `#H ≤ ℓ < ℓ²`, quasi-finite not finite | agrees with Mazur I (1.3): finite flat extension iff `I_P` trivial | none |
| §R07.G1 quotient over `U` via ModularCurves §0.10 | `G = ℤ/ℓ²`, subgroup `ℤ/ℓ`; `U = Spec ℤ[1/P]` affine | `G` finite over affine `U`, so affine; §0.3 item 3 on `G × C ⇉ G` gives affine quotient, projection of degree `ℓ`, quotient of rank `ℓ²/ℓ = ℓ`, namely `ℤ/ℓ` | supplied by §§0.3 and 0.10 as cited | none |
| §R07.G8 `dyadic_amalgam` (Sources and *Needs:* changed) | `M = μ₂`; `M` of rank 4; antidiagonal `μ₂ ⊂ M × D` | `rank G = rank M · 4 / 2`: 4 (`G ≅ D`) and 8; `G/M ≅ D/μ₂ ≅ ℤ/2`, so `rank G = 2 rank M` | holds; matches Mazur II §17 push-out | none |
| §R07.G8 `dyadic_amalgam_connectedEtale` | over `ℤ₂`, `M` multiplicative 2-group | `M` connected (special fibre infinitesimal), `G/M = ℤ/2` étale, so `G⁰ = M`; Mazur Lemma (17.3) gives the same | holds | none |
| ModularCurves §0.10 (cited by every changed line) | `𝔾_m/μ_p` over `𝔽_p`; commutative `G` | `𝔽_p[t^{±1}]` free of rank `p` over `𝔽_p[t^{±p}]`, kernel `μ_p`; normality automatic when `G` is commutative | covers this roadmap's commutative uses, including non-affine `S` | none |
| §R07.1.5 `BarsottiTate.exact_levels` (citation changed) | `G = μ_{p^∞}`, `v = t = 1` | `μ_{p²}/μ_p ≅ μ_p` by `x ↦ x^p`; rank `p²/p = p = p^{ht}` with `h = 1` | holds; §0.10 reaches the arbitrary base `S` it is stated over | none |
| §R07.1.20a `quotientFiniteFlatSubgroup` (citation changed) | `G = μ_{p^∞}`, `H = μ_p`, `N = 1` | `P_n = μ_{p^{n+1}}`, `P_n/H ≅ μ_{p^n}` of rank `p^{nh}`, `h = 1` | holds | none |
| §R07.1.6 connected–étale tower (C01) | `G = μ_{p^∞} × ℚ_p/ℤ_p` | `G^0_{v+1}/G^0_v = μ_p`, rank `p = p^{h^0}`; étale part likewise, `h^0 + h^ét = 2 = h` | statement holds; the quotient used is §0.10's | C01 |

- Earlier correction (three summaries and five citations omitting §0.10): repaired. Lines 465, 470, 1353, 1365, 1395–1401, 2320, 2368, 2666, 8295 and 8915 now read "0C and 0.10" or list 0.10.
- Source locators checked against the text: 2. Mazur 1977, I §1(a)–(c), (f), pp. 43–47 with Proposition (1.3) on p. 45 (Mazur1977 lines 652–730 and 794–806; pages read from the running heads); Mazur 1977, II §17, pp. 130–131 (lines 3962–3979). Of the 15 sampled targets only `admissible-global-models` lies in changed text; the other fourteen are untouched and unaffected and were not re-read.
- Merge base against head: 0 layers removed or retitled, 0 headings changed, 0 Lean declarations changed; `Suggested.lean` is identical to `main`'s.
- Cross-roadmap citations resolved at this head: ModularCurves §0.10 (its heading, statement, *Needs:* and Check), §0.2, §0.3 and the table of former labels (0B = §0.2, 0C = §0.3); ModularCurves' own consumer list names this roadmap with "0.10". The overlap report lists no dropped id and no id only an open revision defines.
- Library at the pin: `TauCeti.CommHopfAlgCat.fppfQuotientSheaf` and `isPullback_fppfQuotientTorsor`, which §0.10 names, exist (used in `TauCeti/Algebra/AlgebraicGroup/Center/Quotient.lean`).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 7 warnings, each `declaration uses sorry`.
- Dependency check: `depcheck: 45 roadmaps, 204 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No file outside the six roadmap folders of the pull request is changed.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. It adds no owned object; the quotient it cites is owned by ModularCurves §0.10.

Downstream use: not run (a review of a change; no statement changed).

Source independence: changed passages only; 3 passages compared with 1 source (Mazur 1977, I §1 and II §17), none shared beyond the forced notation of the push-out; largest share Kisin 2006 (uncertified, not read); contents not compared, since no layer is added, removed or reordered.

Research link: README summary and sources. The headline targets are Raynaud's finite flat models for `e < p − 1` (Raynaud 1974), Kisin's classification by Breuil–Kisin modules (Kisin 2006) and Fontaine's ramification bound (Fontaine 1985); Layer R07.G develops Mazur's admissible groups over `ℤ[1/P]` (Mazur 1977).

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- none
