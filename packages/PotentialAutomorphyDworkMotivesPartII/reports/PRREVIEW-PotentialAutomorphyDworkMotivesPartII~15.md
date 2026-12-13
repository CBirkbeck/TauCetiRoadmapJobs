# Review of PotentialAutomorphyDworkMotivesPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three changed lines replace "EllipticCurves Layer 3" by "EllipticCurves §3.3" in the proof sketches of §9.11 and §9.12 (the ordinary or supersingular type of a reduction) and in the statement paragraph of §9.13 (supersingular exactly when `p` divides the trace). §3.3 exists at this head and states both facts, the folder is unchanged since the head the previous review read, and that review had no finding to repair; the change is accepted with no finding. There is one small correction about untouched text (the four "must provide" contracts inherited from `main`) and one format note; nothing is left for a human to decide.

## C01 — Untouched text: the four supplier contracts in "must provide" form, inherited from `main`, can be replaced by citations, and only one still needs a new supplier section

The supplier contracts (README lines 1683, 1705, 1719 and 1721, used at lines 388, 1233 and 1266) ask ComplexComparisonPartII, LefschetzPencilsAndVanishingCycles and PadicDifferentialEquationsAndRigidCohomology for four statements. This pull request did not write them and they do not block. On `main`, LefschetzPencilsAndVanishingCycles §1.13 (specialization of tame local monodromy at a point) and ComplexComparisonPartII §C5.8 (Griffiths's residue description of the Hodge filtration of a hypersurface) now state the first two; §C5.8 does not state the clause that an automorphism `g` with `F ∘ g = F` acts by `P ↦ det(g)·(P ∘ g)`, which follows from `g*Ω₀ = det(g)·Ω₀` and can be said here.

The open pull request #5289 already rewrites three of the four in this folder: it cites §1.13, §C5.8 and a new PadicDifferentialEquationsAndRigidCohomology §RD.3.55 for the Drinfeld–Kedlaya slope bound. It leaves the crystalline-companion contract (Abe's companions on a smooth curve over a finite field). A separate pull request would state that one as a new section at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.3 and cite it from §7.8; nothing is asked of this pull request.

## N01 — §3.3 gives the invariance of the type under field extension, not the step "equal `j`, hence isomorphic over an algebraic closure" that §§9.11–9.12 also use

In the proof sketches of §9.11 (line 1515) and §9.12 (line 1539), "its reduction has the `j`-invariant of that of `D_v`, hence the same ordinary or supersingular type (EllipticCurves §3.3)" uses two facts. §3.3 supplies the geometric definition and its invariance under arbitrary field extension. The other fact, that two curves with equal `j` over a separably closed field differ by a change of variables, is Mathlib's `WeierstrassCurve.exists_variableChange_of_j_eq`, and Tau Ceti's `WeierstrassCurve.isSupersingular_variableChange_iff` carries the type across it. Naming them beside §3.3 would let a reader find the whole step.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §9.13 sentence: trace 1 ⇒ ordinary, trace 0 ⇒ supersingular, by §3.3 | `y² = x³ + 3x + 2`, `y² = x³ + 1` over 𝔽₅; `y² + y = x³ + x` over 𝔽₂ | 5 points, trace 1, `5 ∤ 1`: ordinary; 6 points, trace 0: supersingular; 5 points, trace −2, `2 ∣ −2`: supersingular with nonzero trace | holds; the cited criterion is `p ∣ a`, not `a = 0` |
| EllipticCurves §3.3 Checks (cited supplier) | `y² = x³ − x` over 𝔽₃; `y² = x³ + x` over 𝔽₅ | 4 points, trace 0, `3 ∣ 0`; 4 points, trace 2, `5 ∤ 2` | agree with §3.3 and with `isSupersingular_iff_dvd_frobeniusTrace` |
| §§9.11–9.12: equal reduced `j` ⇒ same type | `y² = x³ + 1`, `y² = x³ + 2` over 𝔽₅ (both `j = 0`) | 6 and 6 points, traces 0 and 0: both supersingular | holds; type depends on `j` only (N01 for the citation) |
| headline `exists_ellipticCurve_frobeniusTrace` (§9.13) | `p = 2`, `β ∈ {0, 1, −2, 3}` | `y²+y=x³`: 3 points, β = 0; `y²+xy=x³+x²+1`: 2 points, β = 1; `y²+y=x³+x`: 5 points, β = −2; β = 3: `9 > 8`, excluded | README and Lean agree (`β² ≤ 4p`) |
| Waterhouse Theorem 4.1 at `q = p` (§9.13 parenthesis) | `p = 2, 3, 5, 7, 11` | multiples of `p` with `β² ≤ 4p`: {0, ±2}, {0, ±3}, {0}, {0}, {0}; cases (4), (5) admit 0 and ±p for `p ≤ 3` | union with `(β, p) = 1` is every `β² ≤ 4p`, as stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.11 sketch | EllipticCurves §3.3 | yes, at this head (line 889) | yes: geometric supersingularity, invariance under arbitrary field extension | new citation; this pull request creates §3.3; N01 |
| 9.12 sketch | EllipticCurves §3.3 | yes | yes, same use | new citation |
| 9.13 | EllipticCurves §3.3 | yes | yes: over a finite field, supersingular ⇔ characteristic divides the trace | new citation |
| 9.11, 9.12 sketches | EllipticCurves Layer 4 | yes, §4.3 Néron–Ogg–Shafarevich | yes | unchanged |
| 9.11, 9.12 sketches | ModularCurvesPartII §6.8 | yes, `main` | yes: twisted curve, irreducibility, mod-`p` monodromy | unchanged |
| 9.11 sketch | PotentialModularityAndCompatibleSystems §2.20 | yes, `main` and head | yes: surjective specialization with local opens | unchanged |
| 9.11 | ModularCurves §5.3 | yes, `main` (the folder is not in this pull request) | yes: `Y(ρ)` as the moduli of pairs `(E, ι)` with `ι` pairing-preserving, level `≥ 3`; stated over `ℚ` | unchanged; the use over `F₄` goes through ModularCurvesPartII §6.8, stated over any field of characteristic zero |
| 9.12 | ModularCurves §5.3 | yes, `main` | yes, same use at level `pq ≥ 3` | unchanged |
| 9.11 | LocalGaloisDeformationRings §§6.8, 6.19 | yes, `main`: §6.8 the relation "connects", §6.19 the models `ρ_{n,m,0}` | yes: connection of potentially crystalline lifts, and `ρ_{2,1,0}` for `p > 2` | unchanged |
| 9.12 | LocalGaloisDeformationRings §§6.8, 6.19 | yes, `main` | yes: §6.19 gives `Sym^{n−1}ρ_{2,m,0} = ρ_{n,m,0}` and `ρ_{n,m,0} ⊗ ρ_{m,1,0} = ρ_{nm,1,0}`, under `p > nm` | unchanged |
| 9.12 | PotentialModularityAndCompatibleSystems §§1.7, 2.20 | yes, `main` and head (this pull request changes neither section) | yes: §1.7 restriction, symmetric powers and semisimplified tensor products of families; §2.20 surjective specialization, used without a finite quotient | unchanged |
| 9.13 | EndoscopicTransferAndUnitaryTraceComparison §8.3 | yes, `main` | yes: simple isogeny classes ↔ `q`-Weil integers, the local invariants and `2 dim A = e[K:ℚ]`; here `[K:ℚ] = 2`, `e = 1` | unchanged |
| 9.13 | FaltingsFinitenessAndIsogenyTheorems §R28.6.1 | yes, `main` | yes: clause (iv), isomorphism classes of elliptic curves are those of principally polarized abelian varieties of dimension one | unchanged |

- Source locators checked against the text: 1 in the changed passages (WATERHOUSE69 Theorem 4.1, printed p. 536, WATERHOUSE69 line 619; conditions (1)–(5) read at `a = 1`).
- Library declarations opened at the pins: Mathlib `WeierstrassCurve.exists_variableChange_of_j_eq` (AlgebraicGeometry/EllipticCurve/IsomOfJ.lean); Tau Ceti `WeierstrassCurve.IsSupersingular`, `isSupersingular_baseChange_iff`, `isSupersingular_variableChange_iff` (AlgebraicGeometry/EllipticCurve/Supersingular.lean), `isSupersingular_iff_dvd_frobeniusTrace` (AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean), `frobeniusTrace`, `frobeniusTrace_eq_card_point` (AlgebraicGeometry/EllipticCurve/PointCount.lean).
- Cross-roadmap citations resolved: 13 (the table), plus LefschetzPencilsAndVanishingCycles §1.13 and ComplexComparisonPartII §C5.8 on `main` for C01; the *Needs:* lines of §§9.11–9.13 keep "EllipticCurves Layers 3–4" and "Layers 1 and 3", which reach §3.3.
- Previous review: accepted with no finding, so nothing to repair; the folder and EllipticCurves §3.3 are unchanged since the head it read (EllipticCurves changed only *Needs:* lines of §§3.4, 3.5, 4.5a, 4.5b and Layer 8). Its small correction and format note are carried as C01 and N01.
- Record: README at the merge base against the head: 146 headings each, 10 layers, none removed or retitled; `Suggested.lean` unchanged since `66d1f26`; `main` has changed only generated status files of this folder since.
- Automatic checks: all passed; the four inherited supplier gaps are C01. Dependency check: `depcheck: 29 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, nine `declaration uses 'sorry'` warnings and nothing else.
- Pull request text: 87 files changed against `main`, all READMEs under folders the pull request names, matching "against `main` it changes 87 READMEs"; the sentence that citations naming a single section's object now name that section covers the three changed lines.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII; the self-dual Dwork switch and its pencil data (§§1.1, 6.8, 7.8, 7.10, 9.4) are owned here and consumed by PotentialAutomorphyInfrastructurePartII; nothing else shared. The open pull requests #5289 and #5417 change this folder at other lines, keep "EllipticCurves Layer 3" in the three lines changed here (a layer citation that stays valid), drop no id cited here, and are covered by the description's shared-folder paragraph.

Source independence: changed passages only; 3 passages compared with 1 source (WATERHOUSE69 Theorem 4.1 and its proof), none shared beyond formulas; largest share Qian (QIAN23/QIAN21); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 9 builds the auxiliary compatible systems for the `p`–`r` switch of Boxer–Calegari–Gee–Newton–Thorne (2023) toward Ramanujan and Sato–Tate for Bianchi modular forms, on the Dwork motives of Qian (2021) and Barnet-Lamb–Geraghty–Harris–Taylor (2011); §9.13 is Deuring–Waterhouse (1969, Theorem 4.1). Rests on the README overview and its sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
