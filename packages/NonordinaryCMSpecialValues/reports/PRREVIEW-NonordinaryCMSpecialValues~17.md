# Review of NonordinaryCMSpecialValues (pull request #5337 at 7c3a59e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `7659f44`. Both format notes of the previous review are repaired: §2.5 now writes the étale component at a split prime with the conjugate prime `𝔭̄`, and the supplier heading carries its `TauCetiRoadmap.` prefix again. The changed sentence was recomputed, and §2.5 was read again against LocalExplicitReciprocity §LER.2.2, which this pull request changed since the last review; the two still agree. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review had no finding and no small correction; its two format notes are accounted for here.

- N01 — repaired: "For the other prime `𝔭̄`, the representation `(V_𝔭̄ E)^(⊗(−r))(1)` is an unramified twist of `ℚ_p(1)`, so its de Rham `Fil⁰` vanishes".
- N02 — repaired: "### From TauCetiRoadmap.KatoEulerSystems and NoncommutativeAndEquivariantIwasawa".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.5 (changed sentence): at split `p`, `(V_𝔭̄ E)^(⊗(−r))(1)` has `Fil⁰ D_dR = 0`, so `exp* = 0` | split `p`, `v ∣ 𝔭`, `r ≥ 1`; `r = 1` | `V_𝔭̄ E` one-dimensional over `K_𝔭̄ = ℚ_p`, unramified at `v`; its `(−r)`-th power unramified; twist by `(1)`: `D_dR = Fil^{−1}`, `Fil⁰ = 0`. Right side: `𝔭̄`-part of `coLie(E)^{⊗r}` is `0` | `0 = 0` | none |
| §2.5: the letter `𝔭̄` at the conjugate place | split `p`, place `v̄ ∣ 𝔭̄` | tangent prime at `v̄` is `𝔭̄`, called `𝔭` by the text's convention ("the prime selected by the tangent action"); its "other prime" is then the conjugate, as written | consistent | none |
| §2.5 against LocalExplicitReciprocity §LER.2.2 as changed in this pull request (sign `ε`, `ε = +1` in relative height one) | `h = 1`, `s_1 = r − 1`; `r = 1`; `r = 3` | supplier: `ε = +1`, printed `(−1)^{h−1} = +1`, `p^{−m(1+(r−1))} = p^{−mr}`, `1/(r−1)!`, derivative order `s_1 + 1 = r`; §2.5: `+`, `p^{−mr}`, `(r−1)!⁻¹`, order `r`. `r = 1`: `p^{−m}`, one log-derivative, both; `r = 3`: `1/2` both | agree | none |
| Supplier contract: connection condition of §LER.2.1 is a map between zero spaces | `h = 1`, `K′_v` finite over `ℚ_p` | `D^♯` of dimension `1 = dim Lie`, so `Fil⁰D^♯ = 0`; perfect residue field, `Ω̂¹ = 0`; p-basis cardinal `h − 1 = 0` | `0 → 0`, an isomorphism | none |

The rows for the untouched statements stand as in the previous review, of `7659f44`, and in the reviews before it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | LocalExplicitReciprocity §LER.2.2 (hypotheses in §LER.2.1) | yes, in this pull request's new folder | yes: one-dimensional `p`-divisible group, order `Λ`, rank `h`; formula with sign `+1` at relative height one | the supplier changed since `7659f44` (the sign is now derived, fixed as `+1` at `h = 1`); the use here is unaffected |
| §2.5 | PadicHodgeRegulators §§1.4, 1.7, 1.11 | yes, on main | yes: dual exponential into `Fil⁰ D_dR`, twists and corestriction, semilocal maps | §1.4 carries the vanishing on the étale component |
| §2.5 | SelmerIwasawaCohomology §0.11 | yes, on main | yes: cup products and Shapiro under Kummer | unchanged |
| §2.5 | NeronModelsAndSemistableAbelianVarieties §5.1 | yes, on main | yes: Néron–Ogg–Shafarevich | unchanged |
| §2.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.8, R07.1.9, R07.1.12–R07.1.14 | yes, on main | yes: Tate module, connected–étale sequence, formal groups | unchanged |
| §2.5 | LubinTateFormalModulesAndQuasiCanonicalLifts §§2.1–2.2 | yes, on main | yes: finite-height torsion, π-adic Tate module | unchanged |
| supplier contracts (renamed heading) | KatoEulerSystems §0.0 | yes, at this head | yes: theta unit for `c` invertible and prime to `6`, divisor `c²[0] − [c]⁎[0]`, uniqueness, Tate normalisation | §0.0 is not touched by the change since `7659f44` |

- Source locators checked against the text: 0 new; the changed sentence carries no locator, and of the seeded sample only §2.5 falls in the change, with its statement, formula and locator unchanged.
- Library declarations opened: 0; `Suggested.lean` is unchanged and identical to the merge base.
- Cross-roadmap citations resolved: 7 (table above), each opened at main or at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NonordinaryCMSpecialValues/Suggested.lean` gives only `declaration uses sorry` warnings.
- Automatic checks: all passed on this head, the targeted build included.
- Dependency check output: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Record: all 7 layers of the README at the merge base are kept; the change since `7659f44` touches one sentence of §2.5 and one supplier-contract heading.
- Pull request text: "`NonordinaryCMSpecialValues` uses the relative-height-one case on the connected component and proves that the dual exponential vanishes on the split étale component" and "the theta-unit reference in `NonordinaryCMSpecialValues` cite the KatoEulerSystems sections directly" agree with the head; the description names the overlapping tree-wide pull requests and the order. The conflicts with other open pull requests lie in `TauCetiRoadmap/KatoEulerSystems/README.md` and `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, not in this folder; no id cited here is dropped by an open pull request.

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, AnticyclotomicLocalUnits (as in the previous review; the change touches no owned object); the theta unit is owned by KatoEulerSystems §0.0 and the local reciprocity law by LocalExplicitReciprocity §LER.2.2, both cited here, nothing shared.

Source independence: changed passages only; 1 passage compared with 1 source (KATO04, proof of Proposition 15.9), none shared: the changed sentence concerns the étale component, which the printed proof does not treat separately. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004, Proposition 15.9); README summary and references.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and its standing hypotheses: recorded as uncertified, no legal copy read; the check of §2.5 rests on the hypotheses as LocalExplicitReciprocity §LER.2.1 states them.

## Source issues

- none

## For the human reviewers

- none
