# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #10930 at 5dd7dc3)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `17c6c1f`. Possibly out of scope: the previous review flagged the unpublished source of §3.20, but a maintainer has decided this correction is in scope. Accepted with no findings after checking the character against the formal source, both choices of split place in §2.13 and all 53 fingerprint classifications. Only final human approval remains, and the three small corrections and three format notes concern untouched text for a separate PR.

## C01 — Untouched text: README §2.11 omits the pinned proofs of the abstract lift laws

Readers of lines 924–933 cannot tell which parts already have proofs. In `TauCeti/NumberTheory/ThetaLift/UpOperator.lean` the character argument is an arbitrary function, so the proofs work with the corrected character. An `*In Tau Ceti:*` line could name, in `TauCeti.ThetaLift`, `LiftLaw.isRamified_apply` (428), `LiftLaw.mirrorDatum_eq_upOperator_directDatum` (544), `LiftLaw.upOperator_directDatum` (571), `LiftLaw.gluedLift_apply_eq_smul` (626) and `gluedChain_eq_smul_directChain` (900).

## C02 — Untouched text: README §2.11 needs a unit determinant for the matrices in Up

The instruction to take “an integral matrix” at line 912 allows `diag(0,1)` for `y = (0,1)`, where `π(g_y)` is undefined. Even `diag(N,1)` is invertible over the field but lies outside the integral group in the lift law at line 919. This issue is independent of the character. Specify `g_y ∈ GL_{n⊔{last}}(𝒪_P)`, as in [ShortProof], `LiftLawsModuloN.lean`, `lastRowColGL` (line 174).

## C03 — Untouched text: Suggested.lean lines 14–28 understate the pinned library

“Neither library has the Weil representation of a unitary dual pair or its theta kernel” sends implementers back to constructions already available. Under `TauCeti/NumberTheory/NumberField/CMField/UnitaryGroup/`, see `TauCeti.WeilData.pairWeilRep` in `Weil/Pair/Basic.lean` line 154, `pairThetaKernel` in `ThetaKernel/Pair/Rational/Basic.lean` line 110 and `IsChainDatum` in `Vacuum/ChainDatum.lean` line 215. There is also `TauCeti.FramedHermitianSpace.besselPoincareMap` in `TauCeti/NumberTheory/ModularForms/ThetaLift/BesselPoincare.lean` line 181. Narrow the explanation to the missing assembled maps `Θ_ϑ` and `comp_ϑ` of §§2.15 and 2.12.

## N01 — Untouched text: README Layer 4 introduction, lines 1822–1826

The comparison list could also mention WeilRepresentationsOnBanachSpacesOfData §10.6 and MetaplecticAutomorphicForms §§5.1 and 5.6, used at lines 1850–1856.

## N02 — Untouched text: README References, lines 2188–2194

The usage lists could add §4.1 for Wang (line 1950) and Conventions, §§2.4 and 2.15 for Li (lines 219, 690 and 1066).

## N03 — Untouched text: README §2.19, lines 1227–1229

GanGrossPrasadUnitaryGroups §1.2 embeds `H` in a product. “The image of H in U(Y_0) under the first projection” and “with r = ϱ there” would distinguish the ambient groups and the two uses of `r`.

## Previous findings

The previous review at the same head had no blocking findings. Its C01 and N01–N03 remain unchanged at the passages cited above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Symbol table, line 243 | One split coordinate, `ζ = exp(2πi/N)`, `u = ȷαᾱ mod w = 2`, `c = 1` | Table and §2.11 give `ζ⁻²`. The old formula gives `ζ⁻¹`. | Distinct | Corrected |
| §2.11, line 909 | Multiply α by an idele equal to 2 at w and 1 elsewhere, starting with u = 1 | Valuation change 0 at every place. At w the new scale is 2, so both source and README give `ζ⁻²`. | Unit matters | Corrected |
| §2.11, lines 910–911 | Lift 1 as 1 or 1 + N, and take 0 | Difference of arguments `−e_w ∈ Ô` gives ratio 1. Both lifts give `ζ⁻²`, zero gives 1. | Well defined | None |
| §2.11 additivity and size | Add N − 1 and 2 at w | `ζ²·ζ⁻⁴ = ζ⁻² = ψ_N(1)`. Both old and new values have Nth power 1 and absolute value 1. | Holds | None |
| §2.11 matrix choice | `y = (0,1)`, matrices `diag(a,1)` for a = 0, N, 1 | Last row and column agree in all three cases. Determinants reduce to 0, 0, 1. | Only third admissible | C02 |
| §2.11(a) | Rank one, quadratic unit character χ at each place, χ(N) = 1 locally, `L(f) = Σ_units χ(s)f(s)`, φ = 1 | Direct lift 1, γ = 1. Mirror and both Up expressions give `G = Σ_units χ(s)ψ_N(s)`. | Each nonsquare gives `1 = ½ − (−½)` | C01 |
| §2.11(b–c) | Same lifts, `h = (N−1)^{#P}`, all d = 1 | Unit y contributes `χ(y)χ(y)⁻¹G = G`, others 0. Both chains give 1, hG, h²G² for p = 0, 1, 2. | Same factors | C01 |
| §2.13 commutator | `y*x = z`, `x*y = z̄` | `ψ₀(z/2)/ψ₀(z̄/2) = ψ₀(z/2)² = ψ₀(z)`. Each pole has self-pairing 0, hence scalar 1. | No multiplier | None |
| §2.13, w in P ∩ S | Last entries `T = 1/N, R = 1` at w | Only y = 1 survives. Row modulation gives `ζ⁻²`. Scaled product `R′T′ = 1` gives `ζ⁻²`. | Equal | None |
| §2.13, w in P ∖ S | `T = 1, R = 1/N` at w | Only y = 1 at the conjugate survives. Column modulation gives `ζ⁻²`. Scaled product 1 gives `ζ⁻²`. | Equal | None |
| §2.13 support | `T = R = 1/N` at w | One unscaled entry has valuation −1 in either orientation. Zero surviving translates and glued value 0. | Equal | None |
| §3.20 chain identity | `φ = 0`, trivial twist, any permitted c | `𝒫(0) = 0`, so `Θ₁(0) = 0 = c·comp₁(Ψ)(0)`. | Zero allowed | C03 concerns documentation |
| §2.19 Bessel notation | `m = 4` in rank formula | `ϱ = 4/2 − 1 = 1`. Flag length 1, ambient parameter `r = k + 3`. | Distinct indices | N03 |
| §4.1(b) conjugation | Test scalar `f = i`, kernel value 1 | Kernel times `conj(conj i) = i`. Using f directly gives −i. | Matches §5.6 | N01 |
| References | Wang and Li section pointers | Wang lists 1 of 2 uses. Li lists 2 of 5 including Conventions. | Partial lists | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.11 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes | Via Conventions, lines 89–92. Supplier lines 509–512 give the inverse different and ψ₀. Taking u = 1 in §3.2(a) gives triviality. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §2.1 | yes | yes | Real Fock model for finite sign sets. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes | The finite coordinates are αz. Substitution gives §3.2's finite pairing on the positive spaces. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §3.4 | yes | yes | Finite translates and vacuum projection over the union with the conjugate set. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §3.6 | yes | yes | Rational translation invariance and mean square 1. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §5.6 | yes | yes | Part (c) gives rational unitary invariance. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §6.1 | yes | yes | Pair action on Hom, using §5.4(a) for the operator and §5.3(b) for translation and modulation. |
| 2.13 | WeilRepresentationsOnBanachSpacesOfData §6.2 | yes | yes | In (d) take the generator N on P and 1 elsewhere and evaluate the character at −c. |

- Source checks covered 3 [ShortProof] files at `72fead10`, with no unverified markers and 0 of 15 seeded sections changed or affected. `LiftLawsModuloN.lean` lines 54–67, 149–151, 174–206, 226–312, 718, 770, 812 and 899 cover §2.11.
- `FiniteMultiplier.lean` lines 151–152, 182–183, 213–214 and 270–271 give the scale, conductor and pairing. `Columns.lean` lines 460–515 and 526–547 give both gluing equalities.
- At the Tau Ceti pin, 6 checks under `NumberTheory/NumberField/CMField/UnitaryGroup/` cover the scale and character in `Weil/Data.lean` lines 244, 303, 308, 403, 408 and `finiteDatum_apply` in `FiniteVacuum.lean` line 104. The 5 lift results are in C01.
- All 49 Needs clauses retain their text. The table resolves 8 supplier references. No id or layer changed, and the only other file is the fingerprint record. ShortGRH has `core = true`.
- The PR description matches both edits. Of 53 transitions, §§2.11 and 2.13 are strengthened. The other 51 inherit only the table edit. §2.12 defines gluing by translates independently of its evaluation.
- `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)` and `sections: 0 finding(s) against 17c6c1f0dce6 (CYCLE, UNRESOLVED and HELD block)`.
- All automatic checks passed, including the targeted build and supplier-gap check. Standalone `lake env lean` exited 0 without warnings. No declarations required a `#check` or a one-tactic probe.
- Filed text: none found.

Downstream use: §3.20, 6 clauses. Data and twists → OneSidedPrimeSumBoundsAndAdmissibleData §§3.2, 3.4. Ramified forms → §2.8. Poincaré map → §2.19. Lower chain → §2.15. Datum and composite → §2.12. Constant independent of twist → §§3.19–3.20.

Downstream use: CompositeThetaLiftsAndShortForms §§4.4(c–d), 4.6(a), 3 clauses. Operator at Σ_N → §2.11. Vacuum projections at the chosen places → §§2.12–2.13. Power m/2 → §2.11(c). The consumer takes the character by reference.

Overlap check: read ShortGRH (#6810, #7725, family index), AdelicUnitaryGroupsAndAlgebraicModularForms (#6810, adelic groups and forms), SiegelWeilAndRallisFormulasOnUnitaryGroups (#7725, theta integrals), DeterminantsOfThetaLiftChains (main and #7725, determinant bounds), NormsOfThetaLiftsAndExchangeIdentities (single-lift norms), DivisibilityOfThetaDerivatives (integral jets), WeilRepresentationsOnBanachSpacesOfData (ψ₀ and the Schrödinger action) and CompositeThetaLiftsAndShortForms (gauge bounds). ThetaLiftChainsAndTheSeesawIdentity owns the signed specialization at P and its use in Up. No competing definition or dropped id.

Source independence: changed passages only. Compared 2 passages with 1 source, [ShortProof]. Only the formula and standard names coincide. Largest share [ShortProof], 46 of 66 citation occurrences counting formal pointer paragraphs and author-year references before the bibliography. No layer changed order or scope, so no arrangement comparison applied.

Research link: The README opening and §§3.19–3.20 place the chain identity in the upper covolume bound in Levent Alpöge's argument for Dirichlet L-functions ([ShortProof], 2026, repository README lines 9–14). Section 3.13 connects its unfolding to Wang (2025), Theorem 4.5.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: headline 3.20 rests only on [ShortProof], the Lean repository lsernau/grh-lean (proof credited to Levent Alpöge, 2026), which is not refereed. A web search found preprints and announcements but no journal publication. Maintainers' decision 1 names other repositories (openai/math, AndrewVSutherland/alpoge-anon-claude), so it does not cover this one. Field: number theory. Personal mathematics: no cited author or owner matches the pull request's author. The change itself is a correction that adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The PR mentions a newer library declaration without naming it. The pin has `TauCeti.residueOverN` and `TauCeti.WeilData.selfDualAddChar`. I could not date a combined declaration from the pinned sources.

## Source issues

- none

## For the human reviewers

- The previous scope warning concerns [ShortProof], an unpublished Lean repository credited to Alpöge. The maintainer has already placed this correction in scope. It adds no target or source.
