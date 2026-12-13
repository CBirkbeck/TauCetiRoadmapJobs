# Review of EllipticCurveModularity (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `66d1f26`. The change numbers the sections of Layers R29.1 and R29.3 (R29.1.1–R29.1.4, R29.3.1–R29.3.5), adds a *Needs:* line to each that lacked one and repoints six citations. This folder is the same as at the head the previous review read; the sections it cites in EllipticCurves and EllipticCurveModularityTotallyReal, which did change since, still exist and state what is used. There is no finding. Four small corrections stand from the previous review, none repaired: two new *Needs:* lines in R29.3 omit an input their sections use, and two concern untouched text. There are two format notes on untouched text. None blocks, and nothing is left for the human reviewers to decide.

## C01 — The *Needs:* line of §R29.3.3 omits the conductor identification of R29.4 that its statement uses

An implementer who takes §R29.3.3 on its own is blocked at the level `N_E`. The statement asks for a newform of level `N_E`. The route gets the level from EllipticCurveModularityTotallyReal §4.2, item 6, as the Artin conductor of the Weil–Deligne representation, and then says this "is `N_E` of R29.4" (README line 531). That identification is the "Conductor specialization" of R29.4, which defines `N_E` through NeronModelsAndSemistableAbelianVarieties §5.3a and proves `a_ℓ(V_r(E)) = v_ℓ(N_E)`. The new *Needs:* line (lines 554–556) lists §R29.3.2, TotallyReal §§4.2 and 4.4, GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 and AutomorphicGaloisRepresentations §3.10, and nothing that supplies `N_E`.

No cycle arises: "Conductor specialization" uses NeronModelsAndSemistableAbelianVarieties §§5.3a and 5.3g, ArithmeticGaloisRepresentations §§2.1 and 3.3 and EllipticCurves, and nothing of R29.3. Appending "R29.4, *Conductor specialization* (which uses nothing of R29.3); NeronModelsAndSemistableAbelianVarieties §5.3a" would do. The 37a1 Check of §R29.3.2 (lines 501–508) likewise takes its obstruction from "the theorem in R29.4 giving the exact conductor"; its *Needs:* line (lines 514–515) could mark that as "R29.4, used by the Check only".

## C02 — The *Needs:* line of §R29.3.4 omits the integrality of newform coefficients that the last step uses

The route concludes that a coefficient which is rational and an algebraic integer lies in ℤ, and attributes integrality to "the modular-form input, as in Cremona §2.6" (lines 586–587). The new *Needs:* line (line 589), "§R29.3.2; ModularForms Layer 5; ModularForms §8.2", names no provider of it: ModularForms §8.2 states the unique Galois-conjugate newform, not integrality. The pinned Tau Ceti has the step as `HeckeRing.GL2.Newform.isIntegral_qExpansion_coeff` (`TauCeti/NumberTheory/ModularForms/Newforms/NumberField.lean`). Adding that name to the line would close it.

The conjugate newform of the route is also at the pin, as `HeckeRing.GL2.Newform.exists_χ_eq_and_qExpansion_eq_map` (`Newforms/GaloisConjugate.lean`), and could stand beside ModularForms §8.2.

## C03 — Untouched text: §R29.3.2 of the README is proved in the pinned Tau Ceti but names no declaration

A reader of §R29.3.2 (README lines 462–516) cannot tell that the section is already realised. The pinned `TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean` defines `WeierstrassCurve.IsNewformOf` (trivial character, and agreement of the q-expansion coefficients with `E.LFunction` at almost all primes) and proves cross-level uniqueness as `WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq`, `WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq` and `WeierstrassCurve.IsNewformOf.eq`, and dependence on almost all coefficients only as `WeierstrassCurve.isNewformOf_congr`.

A probe confirms that `IsNewformOf E F ↔ E.IsNewformOf F` holds by `Iff.rfl` against the definition in `Suggested.lean` (line 67). The section would keep its statements and add the line `*In Tau Ceti:*` with those five names.

## C04 — Untouched text: the Dependencies of Layer R29.1 in the README miss two suppliers that §R29.1.3 uses

The layer's Dependencies (lines 343–345) list EllipticCurves Layers 1, 2 and 4 and ModularCurves Layer 1.3. They omit ModularCurvesPartII §§3.9 and 5.6 and EllipticCurves Layer 6, which the text of §R29.1.3 already used on `main` and which its new *Needs:* line (line 303) names. Adding them to the layer's line would make the two agree.

## N01 — Untouched text: three links into ModularForms in the README point at headings that no longer exist

Lines 492, 585 and 1370: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading. Its Layers 5, 7 and 8 are "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability"; the Galois-stability statement is its §8.2.

## N02 — Untouched text: "Scope and ownership" in the README names a consumer that is not a roadmap

Line 1604, "EllipticCurves Layer 7 and RankZeroOneBSD": no roadmap of that name is on `main` or in the merge order; RankZeroOneBSDPartII is.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Hauptmodul relation, n=3 (§R29.1.3; `three_isogeny_j`) | Barrios Table 1, second column; u=−3, −27, 0 | Table gives `(t+27)(t+3)³/t`; u=−3, −27: right side 0, so j=0; u=0 forces 729=0 | holds | none |
| Hauptmodul relation, n=5 (`five_isogeny_j`) | 11a1 with v=−1/11; j=0 | j·v = 122023936/1771561; v²+10v+5 = 496/121, 496³=122023936, 121³=1771561; discriminant 80 not a square | holds | none |
| 15-isogeny boundary (`fifteen_isogeny_j`) | the four values of González-Jiménez–Lario §19.1 | 25·241³=349938025; 5·29³=121945; 5·211³=46969655, 2¹⁵=32768; all four match the README | holds | none |
| Vanishing of an algebraic integer (§R29.3.1) | α=2, P={2}; P infinite | finite P: 2∈(2), 2≠0; infinite P: nonzero integer norm N(α) divisible by infinitely many p is impossible | holds | none |
| Attachment and uniqueness (§R29.3.2; C03) | pinned Tau Ceti; scratch probe | `Iff.rfl` between the two predicates elaborates; 37a1: a₃=−3 against a₃(f₁₁)=−1 | holds; already proved | C03 |
| Existence (§R29.3.3; C01) | TotallyReal §4.2 items 6–7, §4.4 at K=ℚ | level = Artin conductor exponent; `t_v=a_v(E)`, `s_v=1`; `K=ℚ` stated explicitly in §4.4 | holds; input unlisted | C01 |
| Rationality (§R29.3.4, `IsNewformOf.coeff_int`; C02) | f₁₁; σ ∈ Aut(ℂ) | σ(a_n)=a_n by uniqueness, integral and rational gives ℤ; a₂(f₁₁)=−2 | holds; input unlisted | C02 |
| Conductor specialization (R29.4; touched by C01) | 11a1, 37a1, y²=x³−x | 11 and 37 (multiplicative, exponent 1); 32 against bad-prime product 2 (additive at 2) | holds | none |
| Elliptic coefficient summability (citation now EllipticCurves §3.4) | §3.4 at this head | §3.4 is "The Hasse bound", `a_q² ≤ 4q`, AEC V.1.1; `WeierstrassCurve.hasse_bound` in `HasseBound.lean` at the pin | holds | none |
| `modularity` (headline) | 11a1 | N=11, F=f₁₁, a₂=−2, a₃=−1 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R29.1.1 | EllipticCurves Layer 1 | yes, at this head (§§1.3, 1.7, 1.8, 1.12) | yes | hom-group and degree form, dual, invariant differential, quadraticity of the degree |
| §R29.1.1 | AbelianSchemesAndArithmeticModuli A0.2, A1.6 | yes, on main | yes | field and elliptic boundaries; relative elliptic equivalence |
| §R29.1.1 | ModularCurves Layer 1.3 | yes, on main (§1.3) | yes | Weierstrass coordinates and variable changes |
| §R29.1.1 | FaltingsFinitenessAndIsogenyTheorems §R28.6.1(i) | yes, on main | yes | elliptic curves as one-dimensional abelian varieties |
| §R29.1.2 | ArithmeticGaloisRepresentations §6.1 | yes, on main | yes | reducible iff a K-rational cyclic ℓ-isogeny, the stable lines being the kernels |
| §R29.1.2 | EllipticCurves Layer 1 | yes, at this head | yes | isogenies and kernels |
| §R29.1.3 | ModularCurvesPartII §3.9 | yes, on main | yes | level-H structures |
| §R29.1.3 | ModularCurvesPartII §5.6 | yes, on main | yes | over characteristic-zero K: cyclic K-isogeny iff K-defined cyclic subgroup with K-isomorphic quotient |
| §R29.1.3 | EllipticCurves Layers 2, 4 and 6 | yes, at this head | yes | torsion; reduction and valuations; Mordell–Weil |
| §R29.3.2 | ModularForms Layer 5 | yes, on main (§5.1) | yes | cross-level strong multiplicity one with a finite exceptional set |
| §R29.3.3 | EllipticCurveModularityTotallyReal §4.2 | yes, at this head | yes | items 6–7: conductor exponent, `t_v=a_v(E)` |
| §R29.3.3 | EllipticCurveModularityTotallyReal §4.4 | yes, at this head | yes | every totally real K, `K=ℚ` named |
| §R29.3.3 | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 | yes, on main | yes | primitive newforms and cuspidal classes; level and Hecke dictionary |
| §R29.3.3 | AutomorphicGaloisRepresentations §3.10 | yes, at this head | yes | the Hilbert constructor with its classical comparison |
| §R29.3.4 | ModularForms Layer 5; §8.2 | yes, on main | yes | uniqueness; unique conjugate with `σ(a_n)`, `σ∘χ` (integrality: C02) |
| §R29.3.5 | ModularForms Layer 4 | yes, on main | yes | primitive associates and conductor (§4.1) |
| Elliptic coefficient summability | EllipticCurves §3.4 | yes, at this head | yes | the Hasse bound |

- Changed passages: nine headings gain ids with unchanged titles; eight *Needs:* lines added; six citations repointed. Six layers at the merge base, six at the head, none retitled, no item removed. The folder does not differ between the previously reviewed head and this one; the two supplier folders that do (EllipticCurves: §1.12 added to the *Needs:* of §§3.4–3.5, namespaced Mathlib names; EllipticCurveModularityTotallyReal: two AutomorphicGaloisRepresentationsPartII citations) leave every cited section in place.
- Source locators read: Barrios Theorem 2.3 and Table 1, p. 6 (barrios lines 243–259); DDT proof of Theorem 3.48, p. 102 (ddt lines 3767–3781) and Proposition 2.12, p. 57 (ddt lines 2151–2165); González-Jiménez–Lario §19.1, p. 93 (gonzalez-jimenez-lario lines 2889–2919); Serre 1970 n° 2.4 b)–c) (serre1970 lines 255–278); Brumer–Kramer §6, p. 243 (brumer-kramer lines 544–559): 6, all agree. Curve-level residual attachment, Exhaustive Γ₀ decomposition and Quadratic base change factorization lie in text the change neither touches nor affects and were not re-read.
- Library declarations opened at the pin: Mathlib `Int.eq_zero_of_abs_lt_dvd` (`Algebra/Order/Group/Unbundled/Int.lean`), `Algebra.norm_eq_zero_iff` (`RingTheory/Norm/Basic.lean`); Tau Ceti `HeckeRing.GL2.Newform.isIntegral_qExpansion_coeff`, `HeckeRing.GL2.Newform.exists_χ_eq_and_qExpansion_eq_map`, `WeierstrassCurve.IsNewformOf` with `level_eq_and_coe_eq`, `qExpansion_coeff_eq`, `eq`, `WeierstrassCurve.isNewformOf_congr`, `WeierstrassCurve.hasse_bound`: 10.
- Cross-roadmap citations resolved: the 17 rows above; consumer citations of the new ids in EllipticCurveModularityPartII (§R29.3.5) and EllipticCurveModularityPartIIGL2TypeAbelianVarieties resolve.
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (not changed by this pull request) gives 12 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the C03 probe elaborates. All automatic checks passed; the one note (a bare `import Mathlib`) is form and is not raised.
- Previous review (accepted, no finding): C01–C04, N01 and N02 are not repaired, since the folder is unchanged; they are carried here under the same numbers.
- Pull request text: "EllipticCurveModularity: R29.1 → 4, R29.3 → 5" agrees with the head; "Text is moved, not rewritten, except the *Needs:* paragraphs" agrees with the diff (no block moves in this folder, no Lean declaration changes). Nothing changes outside the pull request's own folders.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object. PartIIGL2TypeAbelianVarieties cites this roadmap's R29.1.1 and R29.3 (owner: this roadmap); TotallyReal §4.4 owns the endpoint §R29.3.3 specialises at `K=ℚ` (owner: it). Nothing is owned twice. The one other open pull request changing this folder (the core-roadmap marking) merges cleanly and drops no cited id.

Source independence: changed passages only: 23 changed passages (9 headings, 8 *Needs:* lines, 6 citation edits) hold ids, titles and citations, no source prose; the passages of the affected sections were compared with 5 sources (Barrios, DDT, González-Jiménez–Lario, Serre 1970, Brumer–Kramer), nothing shared beyond formulas, j-values and standard names. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

## Not verifiable

- Silverman, AEC, and Cremona §§2.6–2.7 (cited in untouched text of the changed sections): no legal copy is held for this roadmap; not needed for the change.
- The page number 19-09 of Serre 1970: the extraction shows the passage at n° 2.4 but no printed page number could be read there.

## Source issues

- **Error** in gonzalez-jimenez-lario at §19.1, p. 93: the source says the four noncuspidal rational points of X₀(15) are CM points; it should be non-CM points, since their j-invariants (−25/2 and the others) are not algebraic integers; affects nothing.

## For the human reviewers

- none
