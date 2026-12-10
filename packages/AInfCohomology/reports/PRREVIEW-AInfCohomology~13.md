# Review of AInfCohomology (pull request #5304 at 1afd819)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `88b1f7a`. Checked: the two added units, §AI.1.8 (flat base change of filtered décalage) and §AI.3.4 (almost finite restriction images on toric charts), their Checks, every supplier citation, the four added list lines and the new reference, against BMS1, BMS2, Sch13 and SCH18. Both statements are true as written, are stated nowhere else, and sit at the end of their layers under unused ids; every added list line is true. No finding. Four small corrections and three format notes, none blocking: two corrections and two notes concern the added text, the rest untouched text. The folder is the same as at the head the previous review read, so its remarks all stand. Nothing is left for a human to decide.

## C01 — §AI.1.8 attributes the Beilinson t-structure on a ringed topos to a section that states it only for a ring

In the standing-hypotheses paragraph of §AI.1.8 (line 1197), "The Beilinson t-structure is that of DerivedDeRhamCohomology §1.18" sends an implementer to a section whose objects are `DF(A)` for a commutative ring `A` (§1.14 defines `DF(A)` "for a ring `A`"; §1.18 puts the t-structure on it). §AI.1.8 is stated for a flat morphism of ringed topoi, so its filtered clause needs the t-structure on filtered objects of `D(T,O)`. The mathematics is right: the two defining conditions (`gr^i ∈ D^{≤i}`, `F^i ∈ D^{≥i}`) are levelwise, so the exact `g^*` preserves both halves and commutes with `τ_B^{≤0}`.

A wording that is accurate: "On filtered objects of `D(O)` it is the t-structure given by the two conditions of DerivedDeRhamCohomology §1.18 (stated there for a ring), as *Filtered décalage as Beilinson truncation* (§AI.1.4) uses it." The missing supplier for the topos case lies with §AI.1.4 on main (C03), not with this unit.

## C02 — Two needs lines leave out a supplier target their route uses

§AI.3.4 rests on Sch13 Lemma 5.6(ii), and its needs line (line 1928) lists that proof's inputs except the one through which strict containment enters: the proof (printed p. 32; sch13 lines 1487–1488) uses that restriction between nested strictly contained affinoids is completely continuous. AdicSpacesPartIII R3.6 states relative compactness `U ⋐_A V` (Kiehl) and strictly completely continuous maps of Banach modules, and AdicSpacesPartIII is already a supplier of this README. Add "AdicSpacesPartIII, R3.6 (relative compactness and completely continuous restriction)" to the needs line and to the sentence the change appends to the Layer AI.3 Dependencies.

In §AI.1.8 (line 1201) the needs line cites EnhancedDerivedSheaves E1 as "(*Derived sheaf tensor*)", while the functor `g^*` of the statement is E1.4's *Enhanced pullback and pushforward of ringed topoi*. Name that target too.

## C03 — Untouched text: README, §AI.1.4, *Filtered décalage as Beilinson truncation* (line 943): the filtered derived category of a ringed topos has no supplier

The target is stated for an invertible ideal of a ringed topos and `K` in the enhanced derived category; its source (BMS2, Proposition 5.8) and its suppliers (DerivedDeRhamCohomology §§1.14, 1.18–1.19) are for a ring. In DerivedDeRhamCohomology and EnhancedDerivedSheaves I found no filtered `D(T,O)` with a Beilinson t-structure. This was so on main, and §AI.1.8 now relies on it as well. A separate pull request could add the unit at the end of DerivedDeRhamCohomology Layer 1 and cite it from §AI.1.4 and §AI.1.8.

## C04 — Untouched text: README, Exact supplier contracts, PadicPeriodRings bullet (line 4359), and §AI.0:period-comparison.1 (line 506): Layer 1 of PadicPeriodRings is still described as finite over `ℚ_p`

Line 4359 reads "§§1.1–1.9, 3.1–3.3: the finite-`ℚ_p` completion, period DVR, Fontaine map" and credits `PadicFieldCompletion` to "Section 2", but PadicPeriodRings §1.1 now constructs `PadicFieldCompletion` as the completion `C_K` itself; line 506 still has "(including its finite-`K/ℚ_p` identification)". Accurate: "§§1.1–1.9, 3.1–3.3: the completion `C_K`, period DVR, …", with the comparison with Mathlib's carriers credited to §2.1.

## N01 — The new reference key `SCH18` is in capitals, while this README writes `Sch13` for Scholze's other paper; `Sch18` would match (line 4416 and §AI.3.4).

## N02 — In §AI.3.4 (line 1926) the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)"; the notion is Definition 3.4 on the same page, and Lemma 3.5 only uses it. "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## N03 — Untouched text: single-section locators are written with "§§", for instance "§§6.3, p.61" in §AI.6.6 (line 3213).

## Questions for the author

- Which section states that the valuative strict containment of §AI.3.4 implies Kiehl's relative compactness `U ⋐_C V`, the form in which AdicSpacesPartIII R3.6 yields complete continuity? I found no such comparison in AdicSpacesPartIII, ClassicalAdicEtaleCohomology or PerfectoidSpaces; I did not search every roadmap, so this is a question and not a correction.

## Previous review

The previous report (same pull request, at `bcc3230`) accepted with no finding. This folder is identical at the two heads, so none of its remarks is repaired:

- C01 (§1.18 is for a ring): not repaired; line 1197 still reads "The Beilinson t-structure is that of DerivedDeRhamCohomology §1.18". C01 here.
- C02 (needs lines omit R3.6 and the enhanced pullback): not repaired; line 1928 unchanged. C02 here.
- C03, C04 (untouched text): not repaired; C03, C04 here.
- N01 (`SCH18` key), N02 ("§§" locators): not repaired; N01 and N03 here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §AI.1.8: `I′=g^*I` invertible | flat `g`; non-flat `ℤ→𝔽_p`, `I=(p)` | flat: local generator stays a nonzerodivisor; `ℤ→𝔽_p`: `p·𝔽_p=0`, image ideal zero | flatness is the hypothesis needed | none |
| §AI.1.8 filtered equivalence | Beilinson halves `gr^i∈D^{≤i}`, `F^i∈D^{≥i}` | exact `g^*` keeps both; truncation triangle maps to truncation triangle; colimit `i→−∞` kept | true | C01 (wording) |
| §AI.1.8 Check 2 | `K=A[0]`, `I=(f)` regular | subobject `f^iA` (i≥0), `A` (i≤0): `gr^i=A/f` in degree 0≤i; quotient steps `f^iA/A` (i<0) in degree 0≥i+1 | is `τ_B^{≤0}`; pulls back to `f^iB`, `B` | none |
| §AI.1.8 Check 3 | `ℤ→ℤ[x]`, `I=(p)`, `K=[ℤ →p² ℤ]` | `η_p`: `p⁻¹ℤ →p² ℤ`, image `pℤ`: H⁰=ℤ/p, H⁻¹=0; both sides `𝔽_p[x]` | true | none |
| §AI.1.8 completion clause | `B=A²` (`A=ℤ`, `J=(p)`, `M=ℤ`); `B=0`; `J=A` | `ℤ_p²` both sides; 0 both; 0 both; summand of `A^n` in general | true for finite projective `B` | none |
| §AI.1.8 Check 4 | `ℤ[t]→ℚ[t]`, `J=(t)`, `M=A` | left `ℤ[[t]]⊗ℚ` (bounded denominators), right `ℚ[[t]]`; `Σtⁿ/n!` only on the right | negative control true | none |
| §AI.1.8 underlying objects | BMS1 Lemma 6.14 (bms1 line 2534) | square of `f^*` and `Lη_I`, `Lη_{I′}` for flat `f` | agrees with §AI.1.6 | none |
| §AI.3.4 against Sch13 Lemma 5.6(ii) | hypotheses side by side (sch13 lines 1425–1435) | source: perfectoid `K⊇μ_{p^∞}`; README: `C` (special case); coordinates, `L`, conclusion equal | agrees; printed p. 31 | none |
| §AI.3.4 strict containment against SCH18 Definition 3.4 (SCH18 lines 501–504) | `U=V=Spa(C,O_C)`, residue field transcendental over `𝔽_p` | source's "any `K⁺`": some `K⁺⊉O_C`, no map, fails; README's `K⁺⊇O_C`: only `K⁺=O_C`, holds | README states the reading over `Spa(C,O_C)` | source issue |
| §AI.3.4 Check 3 | disc, `U={|T|≤|p|}`; `U=V` at the Gauss point | `|T(x)|≤|p|<1` so `T∈K°°⊂K⁺`; Gauss: `K⁺` over `k[T̄⁻¹]_(T̄⁻¹)` omits `T`; `1+pT` a unit, image `{|S−1|≤|p|}` | strict, resp. not strict | none |
| §AI.3.4 Checks 1–2 | `U=∅`; `n=0`, `U=V=Spa(C,O_C)`, `L=𝔽_p` | image 0; only `K⁺=O_C`; `H⁰=O_C/p`, `H^{>0}=0` | true | none |
| §AI.3.4: strictness needed | `U=V` the disc, `i=0` | image all of `H⁰`, almost `(O_C/p)[T]`, not almost finitely generated | hypothesis not removable | none |
| Seeded: *Bockstein comparison chain map* (§AI.1.4, cited by the unit §AI.1.8 rests on) | BMS1 Proposition 6.12 and proof (bms1 lines 2468–2490) | map `(η_IC)^n→Z^n(C/I)⊗I^{⊗n}`, `I`-torsion-free representative; printed p. 52 | locator and statement agree | none |

The other fourteen seeded targets lie in untouched text that the change does not affect, and were not read in this review of the change.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.1.8 | DerivedDeRhamCohomology §1.18 | yes | for a ring `A` only | C01 |
| §AI.1.8 | DerivedDeRhamCohomology §1.19 | yes | yes for a ring; the route does not use the heart | — |
| §AI.1.8 | EnhancedDerivedSheaves E1 (*Derived sheaf tensor*) | yes, E1.4 | tensor yes; `g^*` is E1.4's enhanced pullback | C02 |
| §AI.1.8 | EnhancedDerivedSheaves E4 (*Derived complete sheaves*) | yes, E4.1 | yes | — |
| §AI.3.4 | PerfectoidSpaces P3, P6 | yes | almost purity, almost acyclicity | — |
| §AI.3.4 | PerfectoidSpaces P0 | yes, P0.10 | almost finite generation | — |
| §AI.3.4 | AdicEtaleGeometry A1 | yes | étale and finite étale geometry | — |
| §AI.3.4 | ClassicalAdicEtaleCohomology §1.3 | yes | étale–pro-étale comparison, spectral sequences | — |
| Layer AI.3 Dependencies (line 1943) | ClassicalAdicEtaleCohomology §1.3, PerfectoidSpaces P0 | yes | the two needs of §AI.3.4 the line lacked | — |
| Downstream consumers (lines 3996–3997) | HabiroCohomologyFoundations §4.26 | yes | §4.26 uses filtered décalage; its contract names AI.1.8 | — |
| Downstream consumers (lines 3998–3999) | ScholzeFunctorAndModpCohomologyOfTheLubinTateTower §1.3 | yes | §1.3's route uses the local image estimate | — |

- Source locators checked against the text: 5 (Sch13 Lemma 5.6 and proof; SCH18 Definitions 3.3–3.4, Lemma 3.5, arXiv v1 p. 12; BMS1 Proposition 6.12, Lemma 6.14; BMS2 §5.1 and Proposition 5.8).
- Cross-roadmap citations resolved: 9 in the added units, 4 in the added list lines; also opened AdicSpacesPartIII R3.6 and PadicPeriodRings §1.1.
- Library declarations opened: none; `Suggested.lean` is unchanged and neither unit is statable at the pins (no décalage on ringed topoi, no étale cohomology of adic spaces).
- Record: no heading, layer, item or declaration removed or retitled; two headings added, at the ends of AI.1 and AI.3.
- Duplication: no other README of the repository states Sch13 Lemma 5.6(ii) as a target (ScholzeFunctorAndModpCohomologyOfTheLubinTateTower asks for it) or flat base change of filtered décalage (the two Habiro roadmaps only use it).
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`. Merge order: DerivedDeRhamCohomology 25, ClassicalAdicEtaleCohomology 82, AInfCohomology 89; the consumers at 217 and 418; all suppliers are on main.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Outside the folder: 36 other roadmap folders, each the pull request's own; nothing outside `TauCetiRoadmap/`. Open pull requests #4628 and #4629 change this README elsewhere (Layer AI.7 and later) and merge with this head without conflict in this folder.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV (scope lines), HodgeTateAndCanonicalSubgroups §7.1; nothing shared: both new statements are owned by AInfCohomology.

Source independence: changed passages only: 7 passages (both statements, both hypothesis paragraphs, the route of §AI.1.8, both Check lists) compared with 4 sources (sch13, SCH18, bms1, bms2), none shared beyond the forced phrase "a composite of rational embeddings and finite étale maps"; largest share ČK, 389 citation strings against 156 for BMS1; contents not compared (no layer added, removed or reordered).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017). §AI.3.4 is Scholze's 2013 local finiteness lemma, which his Lubin–Tate paper (2018) reuses; §AI.1.8 serves the q-Hodge filtrations of Habiro cohomology. Rests on the README summary and on sch13 and SCH18.

## Not verifiable

- The pages of Sch13 in Forum Math. Pi and of SCH18 in Ann. Sci. ENS: only the arXiv versions were read; the README says it cites SCH18 by its arXiv v1 pages.
- The description's counts for the other folders (98 requests, 45 not closed, 17 tokens kept): not recomputed; they are not about this folder.

## Source issues

- **Gap** in SCH18 at Definition 3.4, p. 12 (arXiv v1): the source says every open bounded valuation subring `K⁺` must admit an extension; it should be those `K⁺` containing the image of `O_C`, with maps over `Spa(C,O_C)`; affects a stated result.
- **Gap** in sch13 at Lemma 5.6(ii), printed p. 31 (arXiv v2): the source says the rational subset is strictly contained, without defining the term; it should be the valuative condition later given as SCH18 Definition 3.4; affects a stated result.

## For the human reviewers

- none
