# Review of AInfCohomology (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `88b1f7a`. Checked: the two added units, §AI.1.8 (flat base change of filtered décalage) and §AI.3.4 (almost finite restriction images on toric charts), with their Checks, supplier citations, the four added list lines and the new reference, against BMS1, BMS2, Sch13 and SCH18. Both units are correct as stated and are new. Each sits at the end of its layer under an unused id, and every added list line is true. No finding. Four small corrections and two format notes, none blocking: two corrections are in the added units, and two corrections and one format note are in untouched text (two of these carried over from the previous review). Nothing is left for a human to decide.

## C01 — §AI.1.8 attributes the Beilinson t-structure on a ringed topos to a section that states it only for a ring

In the standing-hypotheses paragraph of §AI.1.8 (line 1197), "The Beilinson t-structure is that of DerivedDeRhamCohomology §1.18" sends the reader to a section that defines `DF(A)` and its Beilinson t-structure for a commutative ring `A` only (§1.14 and §1.18 of that roadmap, after BMS2 Definition 5.3 and Theorem 5.4, which are also stated for a ring). §AI.1.8 is stated for a flat morphism of ringed topoi, so its filtered clause uses the t-structure on filtered objects of `D(O)`. The route needs only the definition (graded pieces in `D^{≤i}`, filtration steps in `D^{≥i}`). Both conditions are levelwise, so they commute with the exact `g^*`, and the mathematics is right. The ring case of the last clause is covered as written.

A wording that would be accurate: "On filtered objects of `D(O)` it is the t-structure given by the two conditions of DerivedDeRhamCohomology §1.18 (stated there for a ring), the one *Filtered décalage as Beilinson truncation* (§AI.1.4) uses." The missing supplier for the topos case belongs to §AI.1.4 on main (C03), not to this unit.

## C02 — Two needs lines leave out the supplier target that their route uses

§AI.3.4 cites Sch13 Lemma 5.6(ii), and its needs line (line 1928) lists that proof's inputs except the one where strict containment enters. Sch13's proof (printed p. 32) uses that restriction between nested strictly contained affinoids is completely continuous. That is AdicSpacesPartIII R3.6 (*Relatively compact affinoid subdomains over an affinoid base (Kiehl)*, with its strictly completely continuous restriction), and AdicSpacesPartIII is already a supplier of this README. An implementer who follows the needs line finds that step with no owner. Add "AdicSpacesPartIII, R3.6 (relative compactness and completely continuous restriction)" to the needs line and to the sentence the change appends to the Layer AI.3 Dependencies.

The same kind of gap is in §AI.1.8 (line 1201). It cites EnhancedDerivedSheaves E1 as "(*Derived sheaf tensor*)", while the functor `g^*` in its statement is E1.4's *Enhanced pullback and pushforward of ringed topoi*. Name that target too.

## C03 — Untouched text: README, §AI.1.4, *Filtered décalage as Beilinson truncation* (line 943): the filtered derived category of a ringed topos has no supplier

The target is stated for an invertible ideal of a ringed topos and `K` in the enhanced derived category. Its source (BMS2, Proposition 5.8, printed p. 32) and its suppliers (DerivedDeRhamCohomology §§1.14, 1.18–1.19) are stated for a ring. No roadmap I searched on main states the filtered derived category of `D(T, O)` or its Beilinson t-structure (DerivedDeRhamCohomology, EnhancedDerivedSheaves, and the roadmaps that mention filtered derived categories). This was already the case on main, and §AI.1.8 now relies on it as well. A separate pull request could close it with a unit at the end of DerivedDeRhamCohomology Layer 1 (filtered objects of the derived category of a ringed topos and their Beilinson t-structure), which §AI.1.4 and §AI.1.8 would then cite.

## C04 — Untouched text: README, Exact supplier contracts, PadicPeriodRings bullet (line 4359), and §AI.0:period-comparison.1 (line 506): Layer 1 of PadicPeriodRings is still called finite over `ℚ_p`

This is carried over from the previous review and is not repaired. Line 4359 still reads "§§1.1–1.9, 3.1–3.3: the finite-`ℚ_p` completion, period DVR, Fontaine map". It credits the general base to "Section 2's `PadicFieldCompletion`", but PadicPeriodRings §1.1 now constructs `PadicFieldCompletion` for every `K` of its Conventions. Line 506 still has "(including its finite-`K/ℚ_p` identification)", although that identification is §2.1's. A wording that would be accurate: "§§1.1–1.9, 3.1–3.3: the completion `C_K` for every `K` below, period DVR, …; §2.1 compares it with Mathlib's carriers for a specified valued embedding; §2.8 supplies `tateSen_character`".

## N01 — The new reference key `SCH18` is in capitals, while this README writes `Sch13` for Scholze's other work; `Sch18` would match (line 4416 and §AI.3.4).

## N02 — Untouched text: single-section source locators are still written "§§", for instance "ČK (arXiv v3), §§6.3, p.61" in §AI.6.6 (line 3213) and "§§4.3, printed pp.41–43" (line 510); carried over from the previous review.

## Questions for the author

- Which section states that the valuative strict containment of §AI.3.4 implies Kiehl's relative compactness `U ⋐_C V`, the form in which AdicSpacesPartIII R3.6 gives complete continuity? I found no such comparison in AdicSpacesPartII, AdicSpacesPartIII, ClassicalAdicEtaleCohomology or RigidAnalyticGeometry on main. I did not search every roadmap, so I raise this as a question and not as a correction.

## Previous review

The previous report (of another pull request, at `4e8b9f1`) had no finding. Its remarks were three small corrections and one format note.

- C01 (PadicPeriodRings contract): not repaired. Line 4359 still reads "the finite-`ℚ_p` completion". It is untouched text, so it is C04 here.
- C02, C03: these concerned the description of that other pull request and do not apply to this one.
- N01 (single-section "§§" locators): not repaired. Line 3213 still reads "§§6.3, p.61". It is untouched text, so it is N02 here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §AI.1.8: `I′=g^*I` invertible | flat `g`; non-flat `ℤ→𝔽_p`, `I=(p)` | flat: local generator stays a nonzerodivisor on `O′`; `ℤ→𝔽_p`: `p⊗𝔽_p→𝔽_p` is zero, image not invertible | flatness is the needed hypothesis | none |
| §AI.1.8 filtered equivalence; Check 2 | `A→B` flat, `K=A[0]`, `I=(f)` regular | `τ_B`: `gr^i=A/f` (i≥0), 0 (i<0); steps `f^iA`, `A`; both sides `f^iB`, `B` | Check true | none |
| §AI.1.8 Check 3 | `ℤ→ℤ[x]`, `I=(p)`, `K=ℤ/p²` | `η_p[p⁻¹ℤ →p² ℤ]`: H⁰=ℤ/p, H⁻¹=0; both sides `𝔽_p[x]` in degree 0 | Check true | none |
| §AI.1.8 completion clause | `B=A²`, `A=ℤ`, `J=(p)`, `M=ℤ`; `B=0`; `J=A` | `ℤ_p²` both sides; 0 both; 0 both | true for finite projective `B` | none |
| §AI.1.8 Check 4 (negative control) | `ℤ[t]→ℚ[t]`, `J=(t)`, `M=A` | left `ℤ[[t]]⊗ℚ` (bounded denominators), right `ℚ[[t]]`; `Σtⁿ/n!` only on the right | Check true; flatness alone insufficient | none |
| §AI.1.8 route: `g^*` commutes with `τ_B^{≤0}` | Beilinson halves as in DerivedDeRhamCohomology §1.18 | exact `g^*` keeps `gr^i∈D^{≤i}` and `F^i∈D^{≥i}`; colimit `i→−∞` preserved | sound; §1.18 is stated for a ring only | C01, C03 |
| §AI.3.4 against Sch13 Lemma 5.6(ii) | hypotheses side by side (sch13 lines 1425–1435) | source: perfectoid `K⊇μ_{p^∞}`; README: `C` algebraically closed (special case); `L`, `n`, good coordinates, conclusion identical | agrees; printed p. 31 | none |
| Strict containment against SCH18 Definition 3.4 | `k` transcendental over `𝔽_p`, `U=V=Spa(C,O_C)` | literal source: `K⁺⊊O_C` admits no map (`O_C⊄K⁺`), fails; README (`K⁺⊇O_C`): only `K⁺=O_C`, holds | README states the intended reading | source issue |
| §AI.3.4 Check 3 | disc `V`, `U={|T|≤|p|}`; `U=V` at the Gauss point | `|T(x)|≤|p|<1`, so `O_C⟨T⟩→K⁺`; Gauss: `K⁺` over `k[T̄⁻¹]_(T̄⁻¹)` omits `T` | strict, resp. not strict, as stated | none |
| §AI.3.4: strictness needed | `U=V` disc, `i=0` | `H⁰≈(O_C/p)[T]`, image all of it, not almost finitely generated over `O_C` | exclusion of `U=V` justified | none |
| §AI.3.4 Checks 1–2 | `U=∅`; `n=0`, `U=V=Spa(C,O_C)`, `L=𝔽_p` | image 0; `H⁰=O_C/p`, `H^{>0}=0` | true | none |
| Consumer interface, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower contract (its line 824) | its definition against §AI.3.4's | "every `K⁺`" implies "every `K⁺⊇O_C`": its hypothesis implies §AI.3.4's | §AI.3.4 serves it | none |
| Consumer line, HabiroCohomologyFoundations §4.26 | its §4.26 (line 1512) and contract (line 2495) | §4.26 uses AI.1 filtered décalage; contract names AI.1.8 for flat base change, rest kept as gap | added line true | none |
| Seeded: *Surjectivity of the Bockstein comparison* | BMS1 Proposition 6.12, proof | surjectivity step on printed p. 53 (bms1 lines 2512–2519); `I`-torsion-free representatives | locator and statement right | none |
| Seeded: *Cohomology of completed direct sums* | BMS1 Lemmas 6.17–6.18 | `J` locally principal, uniform bound on `J^∞`-torsion, `H⁰` = classical completion; replete standing hypothesis of §6.2; p. 54 | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.1.8 | DerivedDeRhamCohomology §1.18 | yes | for a ring `A` only | topos case through §AI.1.4 (C01, C03) |
| §AI.1.8 | DerivedDeRhamCohomology §1.19 | yes | yes for a ring; route does not use the heart | — |
| §AI.1.8 | EnhancedDerivedSheaves E1 (*Derived sheaf tensor*) | yes, E1.4 | tensor yes; `g^*` is E1.4's enhanced pullback | C02 |
| §AI.1.8 | EnhancedDerivedSheaves E4 (*Derived complete sheaves*) | yes, E4.1 | yes; on the point topos, derived `J`-completeness | — |
| §AI.3.4 | PerfectoidSpaces P3 | yes | almost purity; P3.21 almost acyclicity | — |
| §AI.3.4 | PerfectoidSpaces P6 | yes | affinoid pro-étale perfectoid objects | — |
| §AI.3.4 | PerfectoidSpaces P0 | yes, P0.10 | almost finite generation | — |
| §AI.3.4 | AdicEtaleGeometry A1 | yes | pro-étale site, corrected coverings, toric towers | — |
| §AI.3.4 | ClassicalAdicEtaleCohomology §1.3 | yes | étale–pro-étale comparison, Čech, profinite `G`-sets | — |
| Layer AI.3 Dependencies (line 1943) | ClassicalAdicEtaleCohomology §1.3, PerfectoidSpaces P0 | yes | exactly §AI.3.4's needs not listed before | — |
| Downstream consumers (lines 3996–3997) | HabiroCohomologyFoundations §4.26 | yes | yes (with its contract) | — |
| Downstream consumers (lines 3998–3999) | ScholzeFunctorAndModpCohomologyOfTheLubinTateTower §1.3 | yes | yes, through its gap contract | — |

- Source locators checked against the text: Sch13 Lemma 5.6 and proof (arXiv v2, pp. 31–32); SCH18 Definition 3.4, Lemma 3.5, Corollary 3.6 (arXiv v1, pp. 12–13, read through the sources service for this review); BMS2 Definition 5.3, Theorem 5.4, Proposition 5.8, Corollary 5.10 (pp. 29–33); BMS1 Proposition 6.12, Lemmas 6.14, 6.17–6.18 (pp. 52–54).
- Cross-roadmap citations resolved: 9 in the added units and 3 in the added list lines (table above); also opened HodgeTateAndCanonicalSubgroups §7.1, PadicHodgeTheory §2.7, AdicSpacesPartIII R3.6, PrismaticCohomologyPartII §3.27, PadicPeriodRings §1.1.
- Library declarations opened: none new; `Suggested.lean` is unchanged by the change, and neither new unit is statable at the pins (derived décalage on ringed topoi, étale cohomology of adic spaces are absent).
- Record: no heading, layer, item or Lean declaration removed or retitled. Two headings were added, at the end of AI.1 and AI.3, and neither id occurs in the README at the merge base.
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`. Merge order: AInfCohomology 89, HodgeTateAndCanonicalSubgroups 196, HabiroCohomologyFoundations 217, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower 418. All cited suppliers are on main.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Changes outside the folder: 36 other roadmap folders, all the pull request's own; 37 README files in all; nothing outside `TauCetiRoadmap/`.
- Open pull requests #4628 and #4629 change this folder. Neither adds §AI.1.8 or §AI.3.4, and neither conflicts here.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV. None states flat base change of filtered décalage or the strict-restriction finiteness lemma. Also read HodgeTateAndCanonicalSubgroups §7.1 (a logarithmic analogue, later in the order) and PrismaticCohomologyPartII §3.27 (Nygaard base change, a different object). The owner of both new statements is AInfCohomology.

Source independence: changed passages only: 7 passages (both statements, both hypothesis paragraphs, the route of §AI.1.8, both Check lists) compared with 4 sources (sch13 Lemma 5.6; SCH18 Definition 3.4 and Lemma 3.5; bms2 Definition 5.3 and Proposition 5.8; bms1 Lemma 6.14). The longest shared run is 9 words, the forced hypothesis "a composite of rational embeddings and finite étale maps" (sch13 line 1427). Largest share: ČK, 371 explicit citations against 310 for BMS1, unchanged by this change. Contents not compared (no layer added, removed or reordered).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017). §AI.3.4 is Scholze's 2013 local finiteness lemma, which his 2018 Lubin–Tate finiteness theorem uses. §AI.1.8 serves the q-Hodge filtrations of Habiro cohomology. This rests on the README summary and sources sch13 and SCH18.

## Not verifiable

- The pages of Sch13 in Forum Math. Pi and of SCH18 in Ann. Sci. ENS: only arXiv v2 and v1 were read; the README cites SCH18 by its arXiv v1 pages, as it states.
- The description's counts for other folders (98 requests, 45 not closed, 17 kept tokens): not recomputed; they do not concern this folder alone.

## Source issues

- **Misprint** in SCH18 at Definition 3.4, printed p. 12: the source quantifies over every open bounded valuation subring `K⁺`; it should range over those containing the image of `O_C` (maps over `Spa(C,O_C)`); affects the proof (when `C`'s residue field is not algebraic over `𝔽_p`, no rational subset containing a classical point would be strict).
- **Misprint** in bms1 at Proposition 6.12, proof, printed p. 53: the source writes `η_f C` in the injectivity and surjectivity steps; it should be `η_I C`; affects nothing.
- **Gap** in sch13 at Lemma 5.6(ii), printed p. 31 (arXiv v2): the source assumes the subset is strictly contained without defining the term; it should define it, as SCH18 Definition 3.4 later does; affects a stated result.

## For the human reviewers

- none
