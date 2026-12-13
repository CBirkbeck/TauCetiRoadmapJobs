# Review of AInfCohomology (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The eleven changed lines repoint citations of EnhancedDerivedSheaves' layer E5:spectra-comparison to the two sections this pull request divides that layer into; each object named in a changed citation was found in the section now cited, and no heading, layer or Lean declaration of this folder changes. Accepted: there is no finding. One small correction stands from the previous review, which this head does not repair (the folder's text is the one that review read): the needs line of the circle-action block cites only section .1 although the block's statement uses section .2. Two format notes concern untouched text. Nothing is left for a human to decide.

## C01 — The needs line of *Circle actions, homotopy fixed points and Tate constructions* cites only E5:spectra-comparison.1, although the block's statement and route rest on E5:spectra-comparison.2

At the merge base this needs line cited the whole layer E5:spectra-comparison, which reached both sections; narrowed to §E5:spectra-comparison.1 it no longer lists the comparison the block uses to reach (Sp), so an implementer who reads the list alone starts the block without it. The statement (line 3529) takes the finite-group Tate functor from BordismFormalGroups §F6.5, "transported to (Sp) by EnhancedDerivedSheaves E5:spectra-comparison.2", and the route (line 3549) begins "Transport the supplied finite-group norms and coherent products through the symmetric monoidal spectral comparison". In EnhancedDerivedSheaves at this head, §E5:spectra-comparison.1 is the abstract comparison `Mod_{HR}(Sp) ≃ D(R)` and names neither F6.5 nor concrete spectra; the equivalence `DK(SpΣ, W_st) ≃ Sp` that identifies F6.5's `Sp∞` with the abstract stabilization (*symmetricSpectra_equiv_spectra*) is §E5:spectra-comparison.2. The build order is unaffected: §AI.7.2 still reaches .2 through the Bökstedt block (line 3619) and the Dyer–Lashof block (line 3630).

The smallest change: add "EnhancedDerivedSheaves, §E5:spectra-comparison.2 (`symmetricSpectra_equiv_spectra`)" to the needs line at line 3549.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

<details><summary>What was checked</summary>

- Automatic checks on this head: all passed, the targeted build of `Suggested.lean` included. The check that every supplier precedes this roadmap in the merge order and that no citation cycle exists reports 35 roadmaps, 154 edges and no problem. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged since the merge base. No file outside the pull request's own roadmap folders changes.
- The previous review (at 233ef48) had no finding. Its C01 is not repaired and is C01 here: the folder, and the EnhancedDerivedSheaves and TangentialBordism folders it cites in the changed lines, are identical at the two heads. Its N01 and N02 concern untouched text, are not repaired, and are N01 and N02 here.
- Seeded sample: none of the fifteen seeded targets lies in a changed line or in a passage the change affects (the changed lines are in §AI.7.2, §AI.7.3 and the supplier contracts; the change is a section id in each). One was read all the same, *Almost finite restriction images on toric charts* (§AI.3.4), against Sch13 Lemma 5.6(ii) and SCH18 Definition 3.4 and Lemma 3.5: the statement, with its `𝔽_p`-local system and strict rational subset, is Sch13's. The sources of the changed block *Circle actions…* were read: BMS2 §2.3 and Nikolaus–Scholze Lemma I.2.1, Theorem I.3.1, Corollary I.4.3, Lemmas II.4.1–II.4.2.
- Not verifiable: the Nikolaus–Scholze page numbers and the BMS2 Publ. IHÉS page (below).

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Circle actions: `E_2` terms and fixed-point support (line 3529) | `X = Hℤ`, trivial action | `H*(B𝕋;ℤ)=ℤ[t]`, `t` in `(s,t)=(−2,0)`: `π_*X^{h𝕋}` is ℤ in degrees 0, −2, −4, …; the norm cofibre adds `π_{n−2}X_{h𝕋}`, ℤ in even `n≥2` | `π_*X^{t𝕋}=ℤ[t^{±1}]`, as stated; fixed-point term in nonpositive even `s` | none |
| Circle actions: `(X^{t𝕋})^∧_p ≃ (X^{tC_p})^{h(𝕋/C_p)}` | `X = Hℤ` | left: `ℤ_p[t^{±1}]`; right: `π_*Hℤ^{tC_p}=𝔽_p[t^{±1}]`, residual fixed points give a p-complete even-degree ring reducing to it | consistent; bounded-below hypothesis as in NS Lemma II.4.2 (line 2208) | none |
| Circle actions: Tate orbit bullet | `Hℤ`, trivial `C_{p²}` action | `π_*Hℤ_{hC_p}`: ℤ in 0, ℤ/p in odd degrees; bounded below; NS Lemma I.2.1 hypothesis is bounded below | matches NS (line 599) | none |
| Circle actions: needs line (line 3549) | needs list against statement | needs: §.1 only; statement: "transported to (Sp) by … .2"; .1 has no concrete spectra | .2 missing from the list | C01 |
| EnhancedDerivedSheaves §E5:spectra-comparison.1 (cited six times) | `R=ℤ`, `M=N=ℤ/p` | `ℤ →(p) ℤ` tensored with `ℤ/p`: zero map, so `π₀=π₁=ℤ/p` | its Check and the .2 Check agree | none |
| §E5:spectra-comparison.2 as the transport (lines 3529, 3628, 4126, 4313) | sphere; `HR`; a lax monoidal functor | .2: symmetric monoidal `DK(SpΣ,W_st) ≃ Sp`, F6.5's `Sp∞` identified, sphere to `S`, G2.7's `HR` to `eilenbergMacLane R` | transport along a symmetric monoidal equivalence keeps products and `can` | none |
| Dyer–Lashof values (line 3628) | `p=2, i=1`; `p=3, i=0`; Bökstedt differential, general `i` | `1+2=3=|ξ̄_2|`; `1+2·1·2=5=|τ̄_1|`; `|γ_p(σx)|−1=2ip−1`; `|σβQ^i x|=(2i−1)+2i(p−1)−1+1=2ip−1` | degrees agree; TangentialBordism line 1035 has `|ξ_i|=2(p^i−1)` | none |
| Relative THH weights (line 3605) | `n=1`, `p=2`; general | `s(z^p)^n=s z^{pn}`; `λ∈C_p`: `λ^{pn}=1`; `t=λ^p`: `λ^{pn}=t^n` | as stated | none |
| Almost finite restriction images (§AI.3.4, seeded) | `U=V`, closed disc; hypotheses against Sch13 5.6(ii) | rank-one Gauss point with a higher-rank `K⁺` does not extend: `U=V` not strict; Sch13: `𝔽_p`-local system, rational strict subset, image almost finitely generated | statement is the source's | N02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2, Circle actions (statement, line 3529) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes | yes: `Sp∞ ≃ Sp`, symmetric monoidal | C01: absent from the needs line |
| §AI.7.2, Circle actions (line 3549) | BordismFormalGroups §F6.5 | yes (§6.5, F6.5) | yes: Borel actions, norm, Tate cofibre | — |
| §AI.7.2: Circle actions; Spectral Tate diagonal; THH cyclotomic; relative traces; Dyer–Lashof | EnhancedDerivedSheaves §E5:abstract.2 | yes (*Algebras, modules and the monoidal envelope*) | yes: operadic algebras | — |
| §AI.7.2: the same five; Quasisyntomic unfolding | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes: *spectra* | — |
| §AI.7.2: Circle actions; Spectral Tate diagonal; THH cyclotomic; relative traces; Quasisyntomic unfolding (lines 3549, 3563, 3585, 3605, 3676) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes | yes: *eilenbergMacLane*, *moduleSpectra_equiv_derived* are provided there | — |
| §AI.7.2: Circle actions; relative traces | EnhancedDerivedSheaves §E2.1 | yes | yes: countable products in replete topoi | — |
| §AI.7.2, Dyer–Lashof (lines 3628, 3630) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes | yes: *symmetricSpectra_equiv_spectra* | — |
| §AI.7.2, Dyer–Lashof (line 3630) | TangentialBordism §§4.2 and 4.4 | yes (B4.2, B4.7) | yes: dual Steenrod generators and degrees | — |
| §AI.7.2, Quasisyntomic unfolding (line 3676) | EnhancedDerivedSheaves §E2.6 | yes (*Hypercovers and descent*) | yes | — |
| §AI.7.2, Quasisyntomic unfolding (line 3676) | DerivedDeRhamCohomology §1.18; §§5.1–5.5, 5.23 | yes | §1.18 Beilinson t-structure; §§5.1–5.5 quasisyntomic sites, QRSP covers, unfolding; 5.23 is an unchanged citation, not re-examined | — |
| §AI.7.3, Frobenius-twisted relative trace complex (line 3768) | EnhancedDerivedSheaves E1, E5:abstract, E5:presentability.2, E5:spectra-comparison.1 | yes | yes: derived tensor (§E1.4), operadic algebras, *spectra*, *eilenbergMacLane* | — |
| Supplier contracts (lines 4126, 4313) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | yes: transport of the F6.5 and B4 inputs | — |
| §AI.7.2, Bökstedt spectral sequence (line 3619; needs line unchanged) | DGAInfinity Layer 8 | yes (*Hochschild cochains, deformations, Massey products, and formality*, §8.1) | yes for the Hochschild chain complex and `HH_*` of DG and `A∞` algebras; §8.1 states normalization for cochains of a strictly unital algebra, the chain-side normalization is this section's own transport | unchanged citation |
| §AI.7.2: Bökstedt periodicity; Perfectoid trace coefficient calculation (lines 3642, 3655); Bott inversion (line 3713) | PerfectoidQuotients §0.3; §§1.3–1.4 | yes (§0.3 *Elementary Witt torsion and cotangent consequences*; §1.3, §1.4) | yes: `perfectoid_absolute_cotangent` is proved in §0.3; `bhattRootExtension` is defined in §1.3 and its almost faithful flatness is §1.4 | unchanged citations |
| §AI.7.2: Bökstedt periodicity; Perfectoid trace coefficient calculation (lines 3642, 3653, 3655); Bott inversion (line 3713) | PerfectoidSpaces P1.18; P1 | yes (P1.18 *Fontaine's `θ`: the primitive kernel*; Layer P1) | yes: `ker θ` is generated by a primitive nonzerodivisor | unchanged citations |
| §AI.7.2, the Nygaard-filtered comparison (line 3702) | CrystallineCohomology CR.4 (*Nygaard, conjugate, Hodge and lift filtrations*; *Relative Frobenius–Verschiebung procomplexes*) | yes (both bold units of Layer CR.4, in CR.4.7 and CR.4.6) | yes: the graded pieces of the Nygaard filtration for `R` smooth over perfect `k`; F–V procomplexes of a map of `ℤ_(p)`-algebras | unchanged citations |
| §AI.7.3: Bott-inverted Breuil–Kisin descent (line 3781); the comparison unit at line 3825 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4 | yes (§R07.4.1 *The Breuil–Kisin coefficient rings `𝔖, 𝒪_ℰ, 𝔖^ur, 𝒪` and `S`*) | yes: `φ : 𝔖 → 𝔖` is finite free of rank `p` on the basis `1, u, …, u^{p−1}` | unchanged citations |
| §AI.7.3, the unit at line 3800 | DerivedDeRhamCohomology §§5.1–5.5, 5.23 | yes | yes: §§5.1–5.5 quasisyntomic sites, QRSP basis and unfolding; 5.23 is an unchanged citation, not re-examined | unchanged citation |
| §AI.7.3, the comparison unit at line 3825 | AdicSpacesPartIII F0 | yes (Layer F0, §F0.8, *Grothendieck's algebraization theorem (formal GAGA)*) | yes: algebraization of a proper formal scheme with an ample line bundle over an adic noetherian ring | unchanged citation |

- Source locators checked against the text: 9 (BMS2 §2.3; NS Lemma I.2.1, Theorem I.3.1, Corollary I.4.3, Lemmas II.4.1 and II.4.2; Sch13 Lemma 5.6(ii); SCH18 Definition 3.4 and Lemma 3.5).
- Cross-roadmap citations resolved: the 19 rows above, EnhancedDerivedSheaves and TangentialBordism as this pull request leaves them, BordismFormalGroups, DerivedDeRhamCohomology, DGAInfinity, PerfectoidQuotients, PerfectoidSpaces, CrystallineCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory and AdicSpacesPartIII as in the branch (folders this pull request does not change).
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and is reported to merge cleanly with this head (the description lists it under shared folders); no id this README cites is dropped by an open pull request.
- Supplier order: the check of the merge order reports 35 roadmaps, 154 edges and 0 problems; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: "Citations elsewhere that name a single section's title or object now name that section" and "EnhancedDerivedSheaves: E5:spectra-comparison → 2" agree with the eleven changed lines; nothing is removed from this folder that the description would have to state.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, RefinedTraceMethods; nothing shared. Of these only RefinedTraceMethods mentions the circle Tate construction and the Tate orbit lemma, and it cites AInfCohomology §AI.7.2 for them; the change touches no ownership.

Source independence: changed passages only: 11 changed lines, each changed in a section id alone; the block of the first (*Circle actions…*) was compared with 2 sources (bms2 §2.3; Nikolaus–Scholze Corollary I.4.3, Lemmas II.4.1–II.4.2), nothing shared beyond the cofibre formula for the Tate construction. Largest share of locators: CK, as in the folder on main (not recounted; no locator changes). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7, where the change lies, is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549: the copy read is arXiv v2, where each cited statement stands one page later than the README's pages (for example Corollary I.4.3 on p. 29, Lemmas II.4.1–II.4.2 on pp. 48–49); the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version (printed p. 14).
- Fourteen of the fifteen seeded targets lie in untouched text the change does not affect and were not read.

## Source issues

- none

## For the human reviewers

- none
