# Review of CrystalsAndSyntomicWindowsPartII (pull request #9836 at 719b22f)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the four lines changed since `914256a` and of the pull request's title and description. The elliptic-curve Check of 2.8 now names the ring and is true as written, and the description's sentence on CrystalsAndSyntomicWindows is corrected. There are two small corrections (one phrase of the supplier contract for AbelianSchemesAndArithmeticModuli §A4.15 no longer matches that section; the description's sentence on fingerprints leaves one change out) and two format notes, none blocking. One licence fact is left for the human reviewers, as before.

## C01 — The supplier contract still describes §A4.15(b) as about an "adjoint pair"

In `## Exact supplier contracts`, under AbelianSchemesAndArithmeticModuli (line 1297): "a morphism of biextensions over an adjoint pair `(f, g)` induces a homomorphism `G_B → G_C` over `f`". At this head §A4.15(b) of that roadmap reads "over a pair of homomorphisms `(f : X → X′, g : Y′ → Y)`": no adjointness is asked beyond the morphism `(1 × g)^*B → (f × 1)^*C` itself, and "adjoint pair" is defined nowhere in either text. A reader of the contract looks for a hypothesis the supplier does not have. Writing "over a pair of homomorphisms `(f : X → X′, g : Y′ → Y)`" makes the contract agree with the section; the use in step 6 of 3.5(d), with `(F_c, V)` and the morphism `σ`, is unaffected.

## C02 — The description's sentence on fingerprints leaves out the change to GaussManinAndKatzPCurvature §2.4

The description says: "The entries for §A4.15 added to the Dependencies of Layer A4 change the fingerprints of that layer and of §§A4.1–A4.14; these eighteen changes are classified `editorial`". Run against the merge base, the repository's fingerprint check reports nineteen changes in two roadmaps: the eighteen recorded ones in AbelianSchemesAndArithmeticModuli, and `GaussManinAndKatzPCurvature.2.4` (`ae1656722cf9 → f491d3b70eb8`, own text), which follows the addition of §2.5 after it and has no entry in a record file. The description should say so, for instance: "the addition of GaussManinAndKatzPCurvature §2.5 also changes the fingerprint of its §2.4", with the record that classifies it once it is written. The record itself belongs to the GaussManinAndKatzPCurvature part of this pull request and is not a matter of this folder. The rest of the title and description agrees with this head: the four added sections (§2.5, §RG2.3.11, §A2.12, §A4.15), the one consumer line in ReductiveGroupsPartII, the prerequisite, supplier-contract and bibliography entries of AbelianSchemesAndArithmeticModuli, the four theorems of `Suggested.lean`, and the three differences between §A2.12 here and in the pull request that adds AbelianDualityAndLifting (citation key, needs line, two Checks).

## N01 — Some *Needs:* lines still name suppliers without the ids of their sections

Unchanged from the previous review: the *Needs:* lines of 1.2, 2.3, 2.4, 2.8 and 3.5 name CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII only through "the sections … that the Dependencies of this layer list", and cite DerivedDeRhamCohomology §0.27 and AbelianSchemesAndArithmeticModuli §A2.12 by their layer with the section in words. The Dependencies paragraphs give the signed ids. The ids of CrystalsAndSyntomicWindows (§§1.1, 2.3, 3.4) can be read at its open head and could go on the lines.

## N02 — §A2.12 of AbelianSchemesAndArithmeticModuli is carried by two open pull requests

This pull request and the one that adds AbelianDualityAndLifting both add §A2.12 there, as the same section. The description states the order (that one first) and which text stays, so nothing is renumbered and the citations here stand; no change is asked.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: "CrystalsAndSyntomicWindows (§§1.1, 2.3 and 3.4) is added by the open pull request #9840, which must merge first; AbelianDualityAndLiftingPartII … is not yet a pull request".
- C02 — repaired: "so over a field `R` the `p`-power of a nonzero tangent vector is nonzero exactly when `E` is ordinary" (2.8, Checks, line 774).
- N01 — not repaired: the *Needs:* lines are as they were; N01 above.

(The previous report had no finding R01, R02, …; its "Earlier findings" list is closed: R01, R02, C02, C04 repaired there, C03 deferred as D01.)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.8 Check, elliptic curve (changed) | `E/𝔽_p`, `R` a field, `v = c·b`; `R = 𝔽_p[η]/η²`, `v = ηb` | `v^[p] = c^p·Frob_*(dV b)`, `dV b = h·b`: `c^p h^p ≠ 0` iff `c ≠ 0`, `h ≠ 0`; supersingular `h = 0` gives `0`; `η^p = 0` now excluded | true as written | none |
| 2.8 identity (cited by the Check) | `𝔾_m` over `𝔽_p[T]`, `v = T`; `𝔾_a` | `v^[p] = T^p = Frob_*(T)`, `dV v = T`; `0 = Frob_*(0)` | holds; twist needed | none |
| ReductiveGroupsPartII §RG2.3.11, case used in 2.4(5) (route changed) | `𝔾_a`, `f = L(x^(p))`, `L = 1`; `R = 𝔽_p` | `Φ(x) = x − x^p`, derivative `1`: étale; `x^p − x + c` separable, root over strictly henselian `R`; over `𝔽_p` image `{0}` | statement unchanged; hypothesis needed | none |
| AbelianSchemesAndArithmeticModuli §A4.15(b) (wording changed) | `(f, g) = (F_c, V)` of 3.5(d) step 6; `f = g = id` | `dg : Lie(Y′) → Lie(Y)` transposes to `ω_Y → ω_(Y′)`, the vector part of `G_B → G_C`; identity gives identity | holds for any pair with a morphism `(1 × g)^*B → (f × 1)^*C` | C01 |
| AbelianSchemesAndArithmeticModuli §A2.12, last Check (changed) | `Y = 𝔾_m`, `S` connected; `S = S₁ ⊔ S₂` | `Hom(𝔾_m, 𝔾_m) = ℤ` on connected `S`: splittings `y ↦ (y^a, y)`; on two components `ℤ²` | "connected" needed, now stated | none |

The rows for the untouched statements stand as in the previous review, of `914256a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 | ShimuraCompactifications §6.18 | main | yes | `V ∘ F = [p]`; Checks: `V = id` on `𝔾_m`, `V = 0` on `𝔾_a`, `V^*` nonzero on `ω` exactly for ordinary curves |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | relative Frobenius and Verschiebung of commutative group schemes |
| 2.8 | AbelianDualityAndLifting §3.5 | open head | yes | Frobenius and Verschiebung |
| 2.8 | CrystalsAndSyntomicWindows (§2.3, by the Dependencies) | open head | yes | tangent maps and the two maps |
| 2.4 | ReductiveGroupsPartII §RG2.3.11 | this pull request | yes | statement unchanged; its needs line now names four Tau Ceti declarations, all present at the pin |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A2.12, A4.15 | this pull request | yes | §A4.15(b) reworded (C01); §A4.15 needs line adds SchemeAndStackFoundations §1.16 and JetSchemesAndArcSpaces §5.2, both on main |

- Changed passages: the one Check of 2.8 (two lines), read against 2.3(c), 2.8 and ShimuraCompactifications §6.18; the changes since `914256a` in AbelianSchemesAndArithmeticModuli (§A2.12 included, §A4.15(b) and its needs line, Dependencies, the JetSchemesAndArcSpaces contract, the SGA 7 entry) and ReductiveGroupsPartII (route and needs line of §RG2.3.11, one consumer line), read where this roadmap cites them.
- Library declarations opened at the pin (5): `TauCeti.AlgebraicGeometry.FormallySmooth.of_smooth_of_isAffine` and `formallyEtale_iff_existsUnique_lift_quotient` (`TauCeti/AlgebraicGeometry/Morphisms/FormallySmooth.lean`), `etale_of_formallyEtale` (`.../Morphisms/Etale/FormallyEtale.lean`), `existsUnique_algHom_comap_maximalIdeal_of_etale` (`TauCeti/RingTheory/Henselian/Strict.lean`), `ShortExact.extClass_baerSum` (`TauCeti/Algebra/Homology/Ext/BaerSum.lean`).
- Cross-roadmap citations resolved: the six rows above; §A2.12 compared with the same section at the open head that adds AbelianDualityAndLifting (three differences, as the description says).
- Automatic checks, run again at this head: dependency check `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line; section check `sections: 0 finding(s)` (AbelianDualityAndLifting read at its open head 49522a4). Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 101, 114, 122, 132), nothing else; the file did not change since `914256a`.
- Changes outside the folders this pull request carries: none. Fingerprints: no unit of this folder changes. `metadata.toml`: `math.AG`, `core = true`.
- Seeded sample: of the eight sampled sections only 2.8 is touched; the changed Check cites no source locator.
- Filed text: one passage compared (the changed Check of 2.8, beyond the filed text, board issue 45402); departures: none.

Overlap check: read AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartV, AbelianDualityOnTori, PCurvature, GaussManinAndKatzPCurvature as in the previous review (the list by results and headings is empty); the change adds no object, so nothing new is shared.

Source independence: changed passages only; 1 passage compared with 2 sources (the Check of 2.8 against SGA3-VIIA §§4.3, 6.1 and MilneADT III 5.9), none shared; largest share OAI26lib, 59 of about 73 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are the characteristic-`p` inputs of OpenAI's 2026 formal route to finite `Ш` and the Birch and Swinnerton-Dyer formula over global function fields (README Summary; OAI26TCD §13.2); the Cartier sequence parallels Milne (2006), III 5.6 and 5.9, and 2.8 rests on Gabriel, SGA 3 VII_A §§4.3, 6.1, 6.2. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests for the Cartier class, notes and pulses that OAI26lib carries; 2.8 is their general form, from SGA 3 VII_A (SMF, 2011). The field is algebraic geometry in characteristic `p`, and no cited author or owner matches CBirkbeck.

## Not verifiable

- AbelianDualityAndLiftingPartII is still no pull request; its citations were not read again in this round.
- Which unit of GaussManinAndKatzPCurvature §2.4 the addition of §2.5 changes was not traced: the fingerprint check names the section only.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its folder reported that §A2.12 of AbelianSchemesAndArithmeticModuli is not the next free id (A2.11) of its layer; that folder is one this pull request carries, with a review of its own, and the id is the one the same section has in the pull request that adds AbelianDualityAndLifting, which also adds A2.11 and merges first.

## Source issues

- none

## For the human reviewers

- Licence: `HasUnitPBasis` (`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/Suggested.lean`, line 62) plays the part of the formal library's structure `PB` (OAI26lib, Apache-2.0; used in `CartierSpec.lean` line 38), and the four theorems state fields of its class `Cartier` in another form.
