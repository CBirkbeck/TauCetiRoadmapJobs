# Review of NonordinaryCMSpecialValues (pull request #5337 at 7659f44)

**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `1f9774c`. The finding of the previous review is repaired: §2.5 now applies LocalExplicitReciprocity §LER.2.2 only to the connected component at the tangent prime and disposes of the étale component at a split `p` by the vanishing of `Fil⁰ D_dR`, and both sides of the formula were recomputed there. The theta unit is now cited from KatoEulerSystems §0.0, which states it at this head. No finding remains; there are two format notes, neither blocking, and nothing is left for a human to decide.

## N01 — In §2.5 the étale component is written with the letter just fixed for the tangent prime

The changed sentence of §2.5 (README line 343) fixes `𝔭` as "the prime selected by the tangent action" and two sentences later writes, for the other component, "`(V_𝔭 E)^(⊗(−r))(1)` is an unramified twist of `ℚ_p(1)`". Read literally `V_𝔭 E` is the connected component's module, which is ramified; "For that component" rescues the meaning. Would `V_𝔭̄ E`, or "the Tate module `V′` of the étale component", read better?

## N02 — One supplier heading lost its prefix

`### From KatoEulerSystems and NoncommutativeAndEquivariantIwasawa` (line 910) is the only `### From …` heading of the supplier contracts without `TauCetiRoadmap.`; the heading it replaces had it.

## Previous findings

- R01 — repaired: "to the triples `(K′_v, G(v, 𝔭), O_𝔭)` for every place `v` of `K′` above `p`, taking `𝔭` to be the prime selected by the tangent action `O_K → O_v`"; the étale component is handled by `Fil⁰ = 0`.
- C01 — repaired: `### From TauCetiRoadmap.LocalExplicitReciprocity` is added to the supplier contracts and `LocalExplicitReciprocity §LER.2.2` to the Dependencies of Layer 2.
- N01 — repaired: "the height `h = 1` case of LocalExplicitReciprocity §LER.2.2 with `s_1 = r − 1`".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.5: §LER.2.2 at `h = 1`, `s_1 = r − 1` | general `r ≥ 1`; `r = 1`; `r = 3` | supplier: sign `(−1)^0 = +`, `p^(−m(1+r−1)) = p^(−mr)`, `1/(r−1)!`, order `s_1+1 = r`; §2.5: `+`, `p^{−mr}`, `(r−1)!⁻¹`, order `r`. `r=3`: both `1/2` | agree | none |
| §2.5: the tangent prime gives a connected one-dimensional component of relative height one | inert `p`; ramified `p`; split `p` (`y² = x³ − x`, `p = 5`) | inert, ramified: one prime, height `2` over `Z_p`, `[O_𝔭 : Z_p] = 2`, relative height `1`, dimension `1`. Split: tangent prime acts on `Lie` by a non-unit at `v`: connected, height 1, dimension 1 | admitted by §LER.2.1 | none |
| §2.5: étale component, both sides zero | split `p`, `r ≥ 1`; `r = 1` | left: `V′` unramified, `V′^{⊗(−r)}(1)` has Hodge–Tate weight of `Q_p(1)` only, `D_dR = Fil^{−1}`, `Fil⁰ = 0`, so `exp* = 0`. Right: the non-tangent factor of `O_K ⊗ Z_p` acts by `0` on `coLie(E)^{⊗r} ⊗ K′_v`: component `0` | `0 = 0` | N01 (notation) |
| §2.5: every place above `p` is covered | split `p`, places `v ∣ 𝔭` and `v̄ ∣ 𝔭̄` | at `v` tangent prime `𝔭`, étale prime `𝔭̄`; at `v̄` the roles exchange; each (place, prime) pair is either the connected or the étale case | covered | none |
| Supplier contract: "the connection condition of §LER.2.1 is the isomorphism between zero spaces" | `h = 1`, `K′_v` finite over `Q_p` | `D^♯` has dimension `h = 1`, `Lie(G)_K` dimension `1`, so `Fil⁰D^♯ = 0`; residue field perfect, `Ω̂¹ = 0`, target `0`; p-basis cardinal `h − 1 = 0` | `0 → 0`, true | none |
| §2.1: `_{(c)}θ_E` is the theta unit of KatoEulerSystems §0.0 | `c` prime to `6`; `c = 5` | §0.0: divisor `c²[0] − [c]⁎[0]`, at the origin order `c² − 1 = 24`; §2.1 with `a = (5)`: `N(a)(0) − E[a]`, `N(a) = 25`, order `24` at `0`, simple poles on the other 24 points | same divisor, same norm-invariance characterisation | none |
| §2.6 (seeded sample, depends on §2.5): the sign and the smoothing factor | `_az_f = _aθ_E(α)⁻¹` | Kummer class of the unit is minus that of the theta value; §2.5 is unchanged in formula, so `(N(a) − ψ(a)χ(a)⁻¹) L_{pf}(ψ̄, χ, r) γ` stands as before | unaffected by the change | none |

The rows for the untouched statements stand as in the previous review, of `1f9774c`, and in the full review before it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | KatoEulerSystems §0.0 | yes, at this head (added by this pull request; the roadmap is on main) | yes: the theta unit for `c` invertible and prime to `6`, divisor, uniqueness by multiplication norms, base change, isogeny norm, `q`-expansion | the supplier's API names the isogeny norm without the degree condition; the contract here adds "degree prime to `c`" |
| §2.1 | EllipticCurves Layers 1–2 | yes, on main | yes: isogenies and invariant differential; torsion and Tate module | unchanged citation |
| §2.1 | ComplexMultiplicationAndExplicitReciprocity §1.2 | yes, on main | yes: Serre tensor, Lie and period comparisons | unchanged citation |
| §2.5 | LocalExplicitReciprocity §LER.2.2 (and §LER.2.1 for its hypotheses) | yes, in this pull request's new folder | yes: one-dimensional `p`-divisible group, `Λ = O_𝔭`, rank `h = 1`; formula as computed above | R01 of the previous review, repaired |
| §2.5 | PadicHodgeRegulators §§1.4, 1.7, 1.11 | yes, on main | yes: dual exponential with target `Fil⁰ D_dR`, twists and corestriction, semilocal maps | §1.4 now also carries the vanishing on the étale component |
| §2.5 | SelmerIwasawaCohomology §0.11 | yes, on main | yes: cup products and Shapiro under Kummer | unchanged citation |
| §2.5 | NeronModelsAndSemistableAbelianVarieties §5.1 | yes, on main | yes: Néron–Ogg–Shafarevich | unchanged citation |
| §2.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.8, R07.1.9, R07.1.12–R07.1.14 | yes, on main | yes: Tate module, connected–étale sequence, formal groups, dimension | unchanged citation |
| §2.5 | LubinTateFormalModulesAndQuasiCanonicalLifts §§2.1–2.2 | yes, on main | yes: finite-height torsion, π-adic Tate module | unchanged citation |

- Source locators checked against the text: 2 (KATO04 (15.4.1)–(15.4.2), §15.4, KATO04 lines 5251–5254; KATO04 proof of Proposition 15.9, lines 5495–5503). Of the seeded sample only §2.6 touches a changed passage (it applies §2.5); its statement and locator are unchanged.
- Library declarations opened: 0; the change touches no Lean declaration and `Suggested.lean` is identical to the merge base.
- Cross-roadmap citations resolved: 9 (table above): 7 on main, 1 at this head of a roadmap on main, 1 in this pull request's new folder.
- Record: the head keeps all 7 layers of the README at the merge base; the only heading removed is a supplier-contract heading, replaced by its renamed successor, and no layer item is removed.
- Dependency check output: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Read by hand as well: KatoEulerSystems §0.0 needs ModularCurvesPartII, AlgebraicModularFormsAndSerreWeights, SelmerIwasawaCohomology, SchemeKTheoryOperations and K2SymbolsBrauer, none of which cites this roadmap; KatoEulerSystems names ModularIwasawaMainConjecturesPartII (a consumer of this roadmap) only under its downstream consumers and scope, in no `*Needs:*` line. The merge-order file lists KatoEulerSystems after this roadmap; both are on main.
- Automatic checks: all passed on this head, the targeted build of `Suggested.lean` included (run by the worker; not re-elaborated here, the file being unchanged).
- Pull request text: "`NonordinaryCMSpecialValues` uses the relative-height-one case on the connected component and proves that the dual exponential vanishes on the split étale component" and "the theta-unit reference in `NonordinaryCMSpecialValues` cite the KatoEulerSystems sections directly" both agree with the head; nothing about this folder is left unstated.
- Other open pull requests: the reported conflicts are in `TauCetiRoadmap/KatoEulerSystems/README.md` and `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, none in this folder, and the description states the order. No id cited here is dropped by an open pull request. Downstream use: not rerun (an incremental re-review).

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, AnticyclotomicLocalUnits; the objects the change touches are the theta unit `_cθ_E`, owner KatoEulerSystems §0.0 (PadicFamilies §4.0.1 keeps its id and points there), and Kato's generalised reciprocity law, owner LocalExplicitReciprocity §LER.2.2; each is cited here and has no second owner.

Source independence: changed passages only; 2 passages compared with 1 source (KATO04, §15.4 and the proof of Proposition 15.9), none shared: the changed sentences of §2.5 depart from the printed argument, which treats all pairs of a place and a prime uniformly. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004, Proposition 15.9); README summary and references.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and its standing hypotheses on the triple: recorded as uncertified, no legal copy read; the check of §2.5 rests on the hypotheses as LocalExplicitReciprocity §LER.2.1 states them. For the same reason it was not decided whether the printed proof of Kato 2004, Proposition 15.9, which applies the theorem to the étale component as well, has a gap.

## Source issues

- none

## For the human reviewers

- none
