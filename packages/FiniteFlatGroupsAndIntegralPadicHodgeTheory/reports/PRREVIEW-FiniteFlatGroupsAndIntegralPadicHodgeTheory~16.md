# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4687 at 35b48f9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `0a7d567`. The change points the fppf quotient of a finite locally free group by a closed finite locally free subgroup at ModularCurves §0.10, its new home. That is correct at this head: §0.10 now holds the quotient that ModularCurves §0.2 held on `main`, and the dyadic amalgam of §R07.G8 that relies on it checks out against Mazur 1977, II §17. Accepted with one small correction: three summaries fed by the changed lines, and five other citations of the same quotient, still omit §0.10. Nothing is left for a human to decide.

## C01 — The changed lines add ModularCurves §0.10, but the summaries built from them and five other citations of the same quotient still omit it

A reader who takes the ModularCurves sections from the layer Dependencies or from the supplier contracts will not find §0.10. At this head, §0.10 holds the quotient of a finite locally free group by a closed finite locally free subgroup, with its exact sequence and its form over a non-affine base. On `main`, §0.2 held it. The change adds §0.10 to the *Needs:* of §R07.1.10 and §R07.G8 and to the list under Scope and ownership. Three summaries of those lines are unchanged: the Dependencies of Layer R07.1 (line 2320, "Layers 0B, `0C, 0D, 0E`, `2B` and `7E`") and of Layer R07.G (line 2666, "Layers 0B–0E and `7E`"), and the ModularCurves entry of the supplier contracts (line 8915). That entry lists "Layers 0B, `0C, 0D, 0E` and `7E` as listed under *Scope and ownership*", but the scope list now includes 0.10.

Five passages cite Layer 0C alone for the same group quotient:

- §R07.1.5, lines 465 and 470. This one works over an arbitrary base `S`, where ModularCurves §0.3 gives quotients only for an affine scheme, or for a constant group with an invariant affine cover.
- §R07.1.20, lines 1353 and 1365.
- §R07.1.20a, lines 1395–1401.
- `admissible_subquotient` in §R07.G1, line 2368.
- §R07.6.7, line 8295.

The fix is to add 0.10 in each of these places; in the three summaries, "Layers 0B–0E, 0.10 and `7E`" would do. That also makes the description's sentence, that this roadmap's "citations of ModularCurves Layers 0B–0C add §0.10, where the fppf quotient now is", true of the whole README. At this head it is true only of the three places the diff touches.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §R07.1.10 `TruncatedBT.of_exact` (its *Needs:* changed) | split `μ_{p^n} × ℤ/p^n`; `μ_{p^n} → μ_{p^{2n}} → μ_{p^n}` over `𝔽_p`; `α_p → E[p] → α_p` supersingular | ranks `p^n·p^n = p^{2n}`, heights `1+1 = 2`; middle term killed by `p^{2n}`, not `p^n`; `α_p`: `ker F = α_p ≠ im V = 0`, not `BT₁` | statement and Checks hold; ranks multiply through the given torsor `G₂ → G₃` | none |
| ModularCurves §0.10 (cited by every changed line) | `𝔾_m/μ_p` over `𝔽_p`; commutative `G` | `𝔽_p[t^{±1}]` free over `𝔽_p[t^{±p}]` on `1,…,t^{p−1}`: degree `p = rk μ_p`, kernel `μ_p`; normality automatic for commutative `G` | supplies this roadmap's commutative uses | none |
| §R07.G8 `dyadic_amalgam` (sampled; Sources and *Needs:* changed) | `M = μ₂`; rank-4 `M`; `M = 0` | `rk G = rk M·4/2`: 4 with `G ≅ D`; 8, not 16; `G/M ≅ D/μ₂ ≅ ℤ/2`; `M = 0` has no `μ₂` | holds | none |
| §R07.G8 quotient via §0.10 over `U = Spec ℤ[1/P]` | `G = M × D`, subgroup antidiagonal `μ₂` | `G` finite over affine `U`, so affine; §0.3 item 3 with `R = G × μ₂` gives affine quotient, `G → G/μ₂` finite locally free of degree 2; flatness of `G/μ₂` descends | supplied by §§0.3, 0.10 as cited | none |
| §R07.G8 `dyadic_amalgam_connectedEtale` (sampled) | over `ℤ₂` and `𝔽₂`, `M` a multiplicative 2-group | `M_{𝔽₂}` infinitesimal, so `M` connected; `G/M = ℤ/2` étale; `G⁰ = M`; Mazur Lemma 17.3, p. 131 gives `G⁰` as the multiplicative part | holds; no μ-type hypothesis used | none |
| §R07.1.5 `BarsottiTate.exact_levels` (C01) | `G = μ_{p^∞}`, `v = t = 1`, any `S` | `μ_{p²}/μ_p ≅ μ_p` via `x ↦ x^p`, rank `p²/p = p = p^{ht}`; `p` on `G` of degree `p^h = p` | holds; Layer 0C alone does not reach non-affine `S` | C01 |
| §R07.1.20a `quotientFiniteFlatSubgroup` (C01) | `G = μ_{p^∞}/ℤ_p`, `H = μ_p`, `N = 1` | `P_n = μ_{p^{n+1}}`, `P_n/H ≅ μ_{p^n}` of rank `p^{nh}`, `h = 1`; `T_p(Q)/T_p(G) ≅ ℤ_p(1)/p ≅ μ_p(K̄)` | holds | C01 |

- Source locators checked: 1 of the 15 sampled targets falls in the changed passages: §R07.G8, Mazur 1977, II §17, pp. 130–131. The amalgam definition is at Mazur1977 lines 3962–3973 (printed p. 130) and Lemma 17.3 at line 3979 (printed p. 131); the pages were read from the running heads. The other fourteen lie outside the changed and affected text and were not re-checked.
- Merge base against head: 0 layers removed or retitled, 0 headings and 0 Lean declarations changed. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved at this head: ModularCurves §0.10 (heading at line 1149), §0.2 and §0.3, and its table of former labels (0B = §0.2, 0C = §0.3); §0.2's former quotient paragraph was read at the merge base. AbelianSchemesAndArithmeticModuli §A3.3 on `main` covers only quotients of abelian schemes. The open pull requests that change ModularCurves carry only this §0.10, with the same subject. The overlap report shows no dropped id and no id defined only by an open revision.
- Library at the pin: `WittVector.frobenius` (`Mathlib/RingTheory/WittVector/Frobenius.lean`) needs only `CommRing` and `Fact p.Prime`. So `BreuilKisin.frob` losing `[CharP k p] [PerfectRing k p]` from its elaborated type changes nothing.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 7 warnings, all `declaration uses 'sorry'`.
- Dependency check: `depcheck: 50 roadmaps, 231 edges, 0 problem(s)`. There are no UPWARD or CYCLE lines; ModularCurves is on `main`, and §0.10 arrives in this same pull request.
- Automatic checks: all passed on the worker's run. Rerun here, they all pass except the one flagged below.

Overlap check: read PadicHodgeTheory, PadicDifferentialEquationsAndRigidCohomology, PadicPeriodRings; nothing shared. The change adds no owned object. The quotient it cites is owned by ModularCurves (§0.10), and none of the three plans it.

Downstream use: not run, since this is a review of a change.

Source independence: changed passages only. 4 passages were compared with 1 source (Mazur 1977, II §17), and none shares wording; only the forced notation `M ⊕_{μ₂} D` is common. Largest share is Kisin 2006, about 74 of 549 author–year citations. Contents were not compared, since no layer was added, removed or reordered.

Research link: README summary and sources. The headline targets are Raynaud's uniqueness of finite flat models for `e < p − 1` (Raynaud 1974), Kisin's classification by torsion Kisin modules (Kisin 2006, 2009), and Fontaine's ramification bound (Fontaine 1985). The R07.G layer develops Mazur's finite flat groups over `ℤ[1/P]` (Mazur 1977), and LocalGaloisDeformationRings and modularity roadmaps consume the results.

## Not verifiable

- none: the one sampled locator in the changed passages was read in the open-access text on Numdam.

Automatic checks set aside as false positives: rerun here, the check for edits outside the roadmap folder flagged seven files in the five other roadmap folders this pull request revises. Each folder is the pull request's own, so none is an edit outside it.

## Source issues

- none

## For the human reviewers

- none
