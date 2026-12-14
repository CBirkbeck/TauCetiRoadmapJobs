# Review of AdelicImagesAndModularCurves (pull request #4629 at 721f407)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 71 lines changed since `279a23c`, all in the README (the route of 7.4, two sentences of 6.4, Layer 7's Dependencies and the supplier contracts). The one finding of the previous review is repaired: the route of 7.4 now fixes the set `S` of bad places and an abelian scheme over the `S`-integers, and cites sections of roadmaps on `main` that give both the finite flat model above `ℓ` and the ramification set independent of `ℓ`. The three small corrections are repaired as well. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "The route fixes a finite set `S` of finite places of `K` and an abelian scheme over the ring of `S`-integers … (NeronModelsAndSemistableAbelianVarieties §1.9)"; §A3.2 and §5.0a give the finite flat model and "unramified outside `S`"; all three are in the *Needs:* line, Layer 7's Dependencies and the contracts.
- C01 — repaired: "the digit bound excludes one with ratio other than `1`, and the multiplier `χ̄_ℓ` of 7.2 excludes four equal eigenvalues `χ`"; class 6 now names the Weil-pairing pairs `χ`, `χ̄_ℓ χ⁻¹`.
- C02 — repaired: "given the two rank data `rank J(ℚ) ≤ 0` that those sections take as hypotheses" in step 3 of 6.4, and "proves the classification, given the two rank data of ED §§3.30–3.31" after it.
- C03 — repaired: "7.3 alone does not place `H` … The step uses, as a target of this section, Mitchell's theorem for `PGSp₄(𝔽_ℓ)`", with Dieulefait 2002, §2.1, p. 4 cited as stating it without proof.

The repairs introduce no new problem. The pull request's description, read against this head, names AbelianSchemesAndArithmeticModuli (§A3.2) and NeronModelsAndSemistableAbelianVarieties (§§1.9, 5.0a) as new suppliers for §7.4 beside the two named before; no sentence of it about this folder is contradicted.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.4: `G ⊉ Sp₄(𝔽_ℓ)` ⇒ image `H` in `PGSp₄` does not contain `PSp₄` | contrapositive, `ℓ ≥ 5` | `H ⊇ PSp₄` gives `G·𝔽_ℓˣ ⊇ Sp₄`; `[G·Z, G·Z] = [G, G] ⊇ [Sp₄, Sp₄] = Sp₄` (perfect) | holds | none |
| 7.4: Mitchell's form for `PGSp₄`, any subgroup `H` | `H ≤ PSp₄`; `H ⊄ PSp₄`; `H` of order 2 | first case placed by 7.3; else a maximal `M ⊇ H` has `M ≠ PSp₄`, multiplier onto `𝔽_ℓˣ/𝔽_ℓˣ²` (index 2) | reduces to the maximal subgroups Dieulefait §2.1 lists; stated as a target | none |
| 7.4: classes 2–4, finitely many fields | FF R28.1.4 hypothesis: one finite `S`, fixed degree | extension inside `K(A[ℓ])`: unramified outside `S ∪ {v ∣ ℓ}`, and above `ℓ` (degree 2, `ℓ` odd, wild inertia trivial; tame by digits) ⇒ outside `S` | hypothesis now supplied, `S` independent of `ℓ` | repairs R01 |
| 7.4: finite flat model above `ℓ` | place `v ∣ ℓ`, `v ∉ S`, `ℓ` unramified in `K` | §A3.2: `𝒜[ℓ]` finite locally free of rank `ℓ⁴`, base change to `O_v`; `e = 1` for §R07.1.32 | hypothesis supplied | repairs R01 |
| 7.4: class 5, ratio 1 (`χ² = χ̄_ℓ`) | `ℓ = 5`, `r = 1, 2`; general `ℓ ≥ 3` | `r=1`: `2m ∈ {0, 2}`, `e = 1` mod 4: none. `r=2`: `2m ∈ {0, 2, 10, 12}`, `e = 6` mod 24: none. General: `2m − e = Σ ±ℓ^i ≠ 0`, absolute value `< ℓ^r − 1` | no solution | none |
| 7.4: class 6, order of `χ̄_ℓ χ⁻²` | `ℓ = 5`, `r = 1` | exponent `1 − 2m = ±1` mod 4: order `4 = ℓ − 1` | at least `ℓ − 1`; bounded groups excluded for large `ℓ` | none |
| 6.4 step 3, rank data | ED §3.30, §3.31 opening sentences | both begin "Under the explicit arithmetic-data hypotheses below" and conclude `J(ℚ)` finite, six points | README now states the hypothesis where it sums up | none |
| Serre 1986, Théorème 3 (sample 7.4) | hypotheses (i), (ii); page | `End = ℤ`; `n` odd, 2 or 6; `G_{K,ℓ} = GSp(T_ℓ, e_ℓ)` for large `ℓ`; page head prints 97 | supports 7.4 by reduction mod `ℓ` | none |
| Dieulefait 2002, §2.1 (locator added in 7.4) | page, content | foot prints 4; list for `PSp₄`, then maximal subgroups of `PGSp₄` "with exhaustive determinant", no proof | as the README describes it | none |

The rows for the untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes: an abelian scheme over a nonempty open of a connected Dedekind scheme with generic fibre `A`; applied there to rings of `S`-integers | complement of the open is the finite set `S` |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes: `A[n]` finite locally free of rank `n^{2g}`, finite étale where `n` is invertible, compatible with base change | any base |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §5.0a | yes | yes: over a henselian discrete valuation ring, inertia acts trivially on `A[n]`, `n` invertible | used after base change to the henselisation at `v ∉ S`, `v ∤ ℓ` (§A3.2 commutes with it) |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4 | yes | yes: finitely many extensions of fixed degree unramified outside a finite `S` | `S` now fixed |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.6.7 | yes | yes | unchanged |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes, for a finite flat group scheme, `e = 1` | model now supplied |
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes, under their arithmetic-data hypotheses | hypothesis now repeated in 6.4 |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | unchanged |
| 6.4 | EllipticCurveModularityPartII §§5.0b, 6.0d | yes | yes: §5.0b states Kenku's list of rational cyclic isogeny degrees for every `E/ℚ`; §6.0d defines the winding class in `H₁(J_new(ℂ), ℚ)` of a congruence modular Jacobian | citation untouched by the change; §6.0d is used at `X_{{±1,±7}}(25)`, a congruence curve |
| 6.4 | ModularCurvesPartII §§5.17, 8.2, 9.3 | yes | yes: §5.17 identifies `Y_{K₁(N)}[1/N]` with ModularCurves' `Y_μ(N)` for `N ≥ 4`; §8.2 gives `K(X₀(N)) = K(j(q), j(q^N))` for `N` invertible in `K`; §9.3 the Fricke involution of `X₀(N)_K` | citation untouched by the change; §8.2 is used at `K = ℚ, ℂ`, §9.3 at `N = 21` |

- Source locators checked: 2 (Serre 1986 Théorème 3, `serre1986` line 61, printed p. 97; Dieulefait 2002 §2.1, `dieulefait2002` lines 72–95, printed p. 4). Of the sampled targets only 7.4 lies in the changed text; the README flags no locator as unverified.
- Cross-roadmap citations resolved: 10 (table above), all on `main`; EllipticCurveModularityPartII is also revised by this pull request, outside §§5.0b and 6.0d.
- Record: no layer or heading added, removed or renumbered since `279a23c`; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 25 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two new suppliers are on `main`.
- Automatic checks: every check passed; the bare `import Mathlib` note is about form.
- `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses sorry` warnings, no other warning, no error.
- Files this pull request changed outside the folder since `279a23c` (AdicCoefficientsAndComparisons, ArithmeticStatisticsPartII, ReductiveGroups, SurfaceGroupCharacterVarieties) are roadmap folders of the pull request's own, each with its own review.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations, BianchiModularForms; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4). The change shares no new object: spreading out and torsion of abelian schemes are cited, not restated. The one other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only. 4 passages of 7.4 compared with 2 sources (`dieulefait2002` §§2.1–2.2; `serre1986` §2.3), none shared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

## Not verifiable

- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, so the `PGSp₄` form of Mitchell's list, a target of 7.4, was read in Dieulefait 2002, §2.1 only, which states it without proof.

Automatic checks set aside as false positives: the listing of names found nowhere reports nineteen dotted names such as `ec.q.serre_invariants` and `modcurve.point_degree` as Lean names; they are identifiers of LMFDB knowls quoted in code font, not declarations. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
