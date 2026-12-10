# Review of SchemeAndStackFoundations (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 258 changed lines since `1345a6e`. The change adds seven units (§§0.31, 1.31, 1.32, 2.25, 4.23, 4.24, 4.25) and four list lines. I checked every statement and Check by computation, and every source locator in the source (Stacks 0AH2/0AH3, Bouthier–Česnavičius, Česnavičius–Scholze v3, Bégueri, Raynaud). I also checked each cited section and library name at the pins, the dependency direction and the elaboration of `Suggested.lean`. No statement is false or unsupported, and no finding remains. There are three small corrections, all non-blocking: missing entries in the *Needs:* lines, §1.32 stating less than its source, and a consumer the new Downstream consumers paragraph leaves out. There is also one format note, and nothing is left for a human to decide.

## C01 — Five *Needs:* lines omit a section that their unit uses

The new units' *Needs:* lines leave out sections that the units themselves use, so an implementer who builds a unit from its *Needs:* line cannot evaluate its Checks or form its coefficients:

- The Check of §0.31 (line 2653) uses §0.13's *henselization_recognition*.
- The first Check of §1.31 (line 4374) uses §0.14's *henselian_smooth_lifting*.
- The Checks of §1.32 (line 4409), §4.24 (line 8826) and §4.25 (line 8853) use §2.11's `fppf_kummer_sequence`.

None of these sections is in the corresponding *Needs:* line (lines 2646, 4370, 4404, 8818, 8846).

The same applies to the statements of §2.25 (line 6503) and §4.25 (line 8840). Both take "the abelian sheaf of points" of a commutative group scheme as the input of §2.9a's *Scheme.fppfSheafLift*. Their *Needs:* lines (6515, 8846) cite nothing that provides that sheaf. §§1.32 and 4.24 cite §1.13's *GroupSpace.ofGroupScheme* and §1.15 for it; Mathlib's `yonedaGrpObj` and the subcanonical `fpqcTopology` also provide it.

Repair: add §0.13, §0.14 and §2.11 to the relevant *Needs:* lines, marked "(for the Checks)". Also add §1.13 (or the two Mathlib names) to the *Needs:* lines of §§2.25 and 4.25.

## C02 — §1.32 asserts bijectivity on `H¹` only for smooth affine `G`, while BC22, Theorem 2.1.6 gives it for smooth quasi-affine `G`

The sentence at line 4401 reads "In degree one, bijectivity is asserted for smooth affine `G` only (the `μ_p` Check below)". A reader takes it to mean that the affine hypothesis is needed, but `μ_p` is affine: that Check only shows that smoothness is needed. BC22, Theorem 2.1.6 (p. 8; BC22 line 315) concludes `H¹(A, G) ≅ H¹(A/I, G)` for every smooth quasi-affine `A`-group. It also gives injectivity for every smooth quasi-separated `G` (part (a), p. 7). The unit already states surjectivity for quasi-affine `G`, so stating *Torsor.henselian_bijective* for smooth quasi-affine `G` costs nothing. The consumer's smooth affine case (FlatCohomologyOfHenselianAndCompleteRings §1.2) is a special case. Repair: replace "smooth and affine" with "smooth and quasi-affine" in the first bullet and drop "affine" from the sentence at line 4401. If affine is kept deliberately, say instead that the source proves the quasi-affine case.

## C03 — The new Downstream consumers paragraph does not name PrismaticCohomologyPartIII §6.36, the section that cites §2.25

At line 9825 the paragraph credits the use of §2.25 to FlatCohomologyOfHenselianAndCompleteRings "through the Bégueri resolution that its §§1.2 and 1.5 import". It does not say where that resolution is stated. The section that cites §2.25 is PrismaticCohomologyPartIII §6.36: its *Needs:* line, its proof route (the local splitting of the extension `E_c`) and its supplier table all name §2.25. PrismaticCohomologyPartIII appears nowhere else in this README, so a reader cannot find the consumer. Suggested wording: "PrismaticCohomologyPartIII §6.36 uses the fppf-local splitting of §2.25 to make the coboundary of the Bégueri resolution locally surjective; FlatCohomologyOfHenselianAndCompleteRings §§1.2 and 1.5 import that resolution."

## N01 — BC22, Proposition 2.1.4 and its proof lie on p. 7 alone; §1.31 (line 4367) cites pp. 7–8.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.31 *IsGRing.regularAlgebraMap_adicCompletion_of_ideal* | Stacks Lemma 15.51.14 (0AH2); `J = 0`; `ℤ`, `J = (p)` | 0AH2: G-ring `A`, any ideal, `A → A^∧` regular (More on Algebra p. 130). `J = 0`: identity. `ℤ → ℤ_p`: generic fibre `ℚ_p/ℚ`, char 0 | holds | none |
| §0.31 *IsGRing.henselization* | 0AH3; `I = 0` | 0AH3: `A^h` of a G-ring is a G-ring (p. 131). `I = 0`: `R^h = R` | holds | none |
| §0.31 *IsGRing.henselization_adicCompletion* and Checks | `ℤ, (p)`; `ℤ[t], (t)` | fibres `ℚ_p` (generic) and `𝔽_p` (closed). `ℤ[t]^h/(t) ≅ ℤ`, not local; target `ℤ[[t]]`. `completionEquiv : AdicCompletion I R ≃ₐ[R] AdicCompletion (extended I) (algebra I)` at the pin | holds | C01 (§0.13) |
| §1.31 *Stacks.henselian_essSurj* | BC22 Prop. 2.1.4; `Spec ℤ[1/2][T]/(T²+1)` over `(ℤ,5ℤ)`; `B𝔾_m` over `ℤ_p` | Source: arbitrary henselian pair, smooth, quasi-affine diagonal (BC22 line 283). `T=2`: `4+1 ≡ 0 mod 5`, no `ℤ`-point (2 not a unit). Aut map `ℤ_p^× → 𝔽_p^×`, kernel `1+pℤ_p` | holds | N01 |
| §1.32 three bullets | BC22 Thm 2.1.6; `μ_p/ℤ_p`; `ℤ/2/ℤ_3`; `11 ∈ ℤ_(5)` | `ℤ_p^×/p ≅ ℤ/p` against `𝔽_p^×/p = 0`; `ℤ_3^×/□ = {±1} = 𝔽_3^×/□`; `11 ≡ 1 mod 5`, not a square in ℚ | holds; narrower than source | C02, C01 |
| §2.25 *extGm_locallySplit* | R70 Lemme 6.2.2 p. 51; BG80 Prop. 2.2.1 p. 25, proof p. 27 quoting it; cocycle `a^{ij}` | Raynaud: `Ext¹(M, 𝔾_m)` sheaf zero for finite flat lfp `M` (R70 line 978). Cocycle at `(1,1,1)`: `a·1 = 1·a`. `(c,1)² = (c²a, 0)`, so a splitting needs `c² = a⁻¹` | holds | C01 (sheaf of points) |
| §4.23 *completion_cauchyNet_quotient* | BC22 (2.1.15.1), p. 12 | Germs on `S_{≥s}` against nets on `Λ`: Cauchy and null are tail conditions, so the quotients agree. Product Cauchy via `c(J₁)M ⊆ J` | holds | none |
| §4.23 *henselian_algebraization* | BC22 Thm 2.1.15(b); `ℤ_(3)`, `B′ = 3ℤ_(3)`; coarse `(A, I)`; `R[t]^h[1/t]` | `T²−T−3`, disc 13: no root in ℚ, 2 roots in `ℤ_3` (lift 0, 1). 13 is a unit, so finite étale. Coarse case: `B̂ = A/I`. Root criterion `henselianRing_iff_…` read at the pin | holds | none |
| §4.24 *Torsor.adicCompleteEquiv*, *adicComplete_exact* | CS Lemma 5.6.4 proof, (5.6.4.3), pp. 72–73; `μ_p/ℤ_p`; `ℤ_(p)` | Step uses only a-adic completeness and finite locally free `G` (CS line 3062). `μ_p(ℤ/p^n) = 1+p^{n−1}ℤ/p^n`, transitions 0, `lim¹ = 0`. `H¹ = ℤ/p` throughout. `ℤ_(p)^×/p` infinite | holds | C01 (§2.11) |
| §4.24 monoid/group structure | Tau Ceti `NonabelianH1.mk_mul_mk`, `mulEquivSheafH` | `CommMonoid (NonabelianH1 G)` by contracted product; `mulEquivSheafH : NonabelianH1 (…F) ≃* Multiplicative (H F 1)` | holds | none |
| §4.25 *henselian_punctured_H2_injective* | BC22 Cor 2.3.5(c)(ii), pp. 30–31; CS Cor 5.6.13, p. 77; `ℤ_(3)→ℤ_3`, `U = Spec ℚ`, `μ_3`; `I = 0` | CS gives iso for `i ≥ 2`. Class with invariants `1/3` at 2 and `−1/3` at 5: sum 0, 3-torsion, invariant at 3 is 0. `I = 0`: `R ≅ R′` | holds | C01 (§2.11, sheaf) |
| Layer 1 Dependencies line | §2.9a's needs, transitively | §2.9a → §2.5, §2.9 → §2.1, §0.23a, §0.4: no Layer 1 section | true | none |
| Downstream consumers paragraph | FlatCohomology Needs lines | §1.2: 1.31, 1.32. §1.3: 4.24. §2.2: 0.31, 1.31, 1.32. §2.3: 4.23. §2.6: 4.25. §2.25 via PrismaticCohomologyPartIII §6.36 | true, one consumer unnamed | C03 |
| Sample §1.13 (affected) | *GroupSpace.ofGroupScheme* as §§1.32, 4.24 use it | `GrpObj (Over.mk f) → GroupSpace S` is defined there | holds | none |
| Headlines / `Suggested.lean` | unchanged by the change | 66 `sorry` warnings, no other message | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.31 | §0.12 (henselization), §0.21 (*IsGRing.of_finiteType*, `excellent_examples`) | yes | yes | |
| §0.31 (Check) | §0.13 *henselization_recognition* | yes | yes | not in *Needs:* (C01) |
| §1.31 | §0.2a *IsQuasiAffineHom*, §1.19, §1.20 `SmoothLocal` | yes | yes | |
| §1.31 (Check) | §0.14 *henselian_smooth_lifting* | yes | yes | not in *Needs:* (C01) |
| §1.32 | §1.13 *ofGroupScheme*, §1.15 `torsorClasses`/*Torsor.baseChange*, §2.9a *fppfSheafLift* | yes | yes | |
| §1.32, §4.24, §4.25 (Checks) | §2.11 `fppf_kummer_sequence` | yes | yes | not in *Needs:* (C01) |
| §2.25 | §2.9 `Gm`, §2.9a *fppfSheafLift* | yes | yes | sheaf of points not cited (C01) |
| §4.23 | §0.14 characterisations, finite étale equivalence | yes | yes | |
| §4.24 | §1.13, §1.15 `IsTorsor`, §1.16 `pushforwardTorsor`, §2.3 `equivSheafH` | yes | yes | |
| §4.25 | §2.9a | yes | yes | sheaf of points not cited (C01) |
| Downstream consumers | FlatCohomologyOfHenselianAndCompleteRings §§1.2, 1.3, 2.2, 2.3, 2.6 | yes | each names the unit | |
| Downstream consumers | PrismaticCohomologyPartIII §6.36 (implicit) | yes | cites §2.25 | unnamed (C03) |

- Source locators checked in the text:
  - all 12 in the changed passages: Stacks 0AH2, 0AH3, 09XI; BC22 Prop. 2.1.4, Thm 2.1.6, §§2.1.12–2.1.15, Cor. 2.3.5; CS Lemma 5.6.4 and Cor. 5.6.13; BG80 Prop. 2.2.1; R70 Lemme 6.2.2.
  - Printed pages agree with the stated pages, apart from N01.
  - Every locator is one that FlatCohomologyOfHenselianAndCompleteRings on main already gave.
- Library declarations opened at the pins:
  - Tau Ceti `Henselization.algebra`, `extended`, `completionEquiv`, `Excellence.IsGRing`, `Excellence.RegularAlgebraMap`, `henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add`, `Sheaf.NonabelianH1.mk_mul_mk`, `mulEquivSheafH`, `ModuleTower.limOne`.
  - Mathlib `Unitization.fstHom`, `NonUnitalSubring`, `PreservesFilteredColimits`, `CommAlgCat`, `IsCommMonObj`, `IsAdicComplete`, `Abelian.Ext`, `ShortComplex.ShortExact`, `AdicCompletion`, `HenselianRing`, `IsFinite`, `Flat`, `Smooth`, `LocallyOfFinitePresentation`, `yonedaGrpObj`, `fpqcTopology` subcanonical.
  - Proposed names do not clash with existing declarations: `IsGRing.regularAlgebraMap_adicCompletion` is a field of `IsGRing`, distinct from the proposed `…_of_ideal`.
- Cross-roadmap references resolved: PrismaticCohomologyPartIII §6.36 and FlatCohomologyOfHenselianAndCompleteRings §§1.2, 1.3, 1.5, 2.2, 2.3, 2.6 at this head. No new unit cites another roadmap.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`. The only change outside the folder is to this pull request's own folders.
- Elaboration of `Suggested.lean` (unchanged by the change): 66 `sorry` warnings, nothing else, exit 0.
- Ids:
  - #2450 and #4787 both use §§1.26–1.27, and this change uses neither.
  - 2.24, 4.21 and 4.22 occur in the base README as tokens.
  - No unit, layer or heading of the base README is removed or retitled (0 deletions).
- Overlap check: read StackPointsAndResidualGerbes and VirtualFundamentalClassPartII (open list), ModularCurves, FunctorOfPoints and PurityForFlatCohomology (main). The closest-by-results list is empty. Nothing is shared with the seven units.
  - §0.31's first two statements are what GeometryOfNumbersAndQuadraticArithmeticPartII on main declares as its gap `henselian-pair-completion-regular`. The owner is this roadmap's §0.31, which that roadmap can cite.
  - The board package SchemeAndStackFoundationsPartII is an earlier form of FlatCohomologyOfHenselianAndCompleteRings, not a second owner.
- Source independence: 17 passages compared (11 statements against their locators, 6 Checks) with 5 sources; longest shared run 3 words ("with quasi-affine diagonal", BC22 Prop. 2.1.4); largest share BC22, 4 of 12 locators; changed passages only, no layer added, removed or reordered, so the arrangement was not compared.
- Research link: The added units are the henselian-invariance, algebraization and adic-continuity inputs to flat cohomology. Bouthier–Česnavičius (BC22, §§2.1, 2.3) and Česnavičius–Scholze (2019, §5.6, purity for flat cohomology) use them, and FlatCohomologyOfHenselianAndCompleteRings states their results. This rests on the README's Downstream consumers paragraph and the sources read at their locators.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
