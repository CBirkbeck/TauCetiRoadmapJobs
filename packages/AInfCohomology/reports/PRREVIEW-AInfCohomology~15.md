# Review of AInfCohomology (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `66d1f26`. The eleven changed lines repoint citations of EnhancedDerivedSheaves' layer E5:spectra-comparison to the two sections this pull request gives that layer. Each object named in a changed citation lies in the section now cited, and no heading, layer or Lean declaration of this folder changes. Accepted: there is no finding. There is one small correction: the needs line of the circle-action Tate block now cites only section .1, although the block's statement uses section .2. There are also two format notes on untouched text. None of these blocks acceptance, and nothing is left for a human to decide.

## C01 — The needs line of *Circle actions, homotopy fixed points and Tate constructions* now cites only E5:spectra-comparison.1, although the block's statement and route rest on E5:spectra-comparison.2

Before the change the needs line cited the whole layer E5:spectra-comparison, so it reached both sections. Narrowing it to §E5:spectra-comparison.1 drops the comparison the block actually uses to reach (Sp). The statement (line 3529) defines the `C_p` Tate functor as BordismFormalGroups §F6.5's, "transported to (Sp) by EnhancedDerivedSheaves E5:spectra-comparison.2". The route (line 3549) begins "Transport the supplied finite-group norms and coherent products through the symmetric monoidal spectral comparison". At this head, EnhancedDerivedSheaves §E5:spectra-comparison.1 is the abstract comparison `Mod_{HR}(Sp) ≃ D(R)` and does not mention F6.5 or concrete spectra. The identification of F6.5's enhancement `Sp∞` with the abstract `Sp` is *symmetricSpectra_equiv_spectra*, which is in §E5:spectra-comparison.2. Section §AI.7.2 as a whole still reaches .2, through the layer citation in the Bökstedt block (line 3619) and through the Dyer–Lashof block (line 3630), so the build order is unchanged. Only this block's own list is incomplete.

The fix is to add "EnhancedDerivedSheaves, §E5:spectra-comparison.2 (`symmetricSpectra_equiv_spectra`)" to the needs line at line 3549.

## N01 — Untouched text: the reference key `SCH18` (line 4437, cited in §AI.3.4 at line 1942) is in capitals, while the README writes `Sch13` for Scholze's other paper; `Sch18` would match.

## N02 — Untouched text: in §AI.3.4 (line 1942) the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on the same page, and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

<details><summary>What was checked</summary>

- Automatic checks on this head: all passed (the targeted build of `Suggested.lean` included). The check that every supplier precedes this roadmap in the merge order and that no citation cycle exists read 35 roadmaps and 154 supplier edges and found no upward supplier and no cycle. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else. The file is unchanged since the merge base.
- The previous review of this folder (at another pull request's head) had no finding. Its C01 (the filtered derived category of a ringed topos had no supplier) is repaired on `main`: §AI.1.9 *The Beilinson t-structure on filtered objects of a ringed topos* was added, and §AI.1.8 cites it. Its C02 (PadicPeriodRings described as finite over `ℚ_p`) is repaired on `main`: line 4379 now reads "the completion `C_K`". Its N01 and N02 are not repaired and appear as N01 and N02 here. Its N03 (single-section "§§") is repaired. Its question on §AI.3.4 concerns untouched text and was not re-examined.
- Seeded sample: of the fifteen seeded targets, only *Circle actions, homotopy fixed points and Tate constructions* falls in changed text. Its sources were checked: BMS2 §2.3 and Nikolaus–Scholze Lemma I.2.1, Theorem I.3.1, Corollary I.4.3 and Lemmas II.4.1–II.4.2. The other fourteen lie in untouched text that the change does not affect.
- Not verifiable: the README cites Nikolaus–Scholze by the pages of the author copy, and the copy read was arXiv v2, where each cited statement falls one page later. The BMS2 Publ. IHÉS page (p. 216 for §2.3) could not be checked because the copy read was arXiv v2.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Circle actions: `E_2` terms, fixed-point support (line 3529; seeded) | `X = Hℤ`, trivial action | `H*(B𝕋;ℤ)=ℤ[t]`, `t` at `(s,t)=(−2,0)`; `π_* X^{h𝕋}`: ℤ in degrees 0, −2, −4, …; cofibre of norm adds `π_{n−2}X_{h𝕋}`, ℤ in even `n≥2` | `X^{t𝕋}` has ℤ in every even degree, which is `ℤ[t^{±1}]`; agrees with BMS2 §2.2–2.3 indexing | none |
| Circle actions: completed comparison (NS Lemma II.4.2) | `X = Hℤ` | `π_*Hℤ^{t𝕋}=ℤ[t^{±1}]`; `π_*Hℤ^{tC_p}=𝔽_p` in even degrees; completion `ℤ_p[t^{±1}]` reduces mod p to that | consistent; bounded-below hypothesis stated, as in NS | none |
| Circle actions: Tate orbit lemma bullet | bounded-below `C_{p²}`-spectrum, `Hℤ` trivial | `π_*Hℤ_{hC_p}`: ℤ in degree 0, ℤ/p in odd degrees, bounded below; NS Lemma I.2.1 gives vanishing | statement matches NS (bounded below; NS Example I.2.3 shows the hypothesis is needed) | none |
| Circle actions needs line (C01) | needs list against statement and route | needs: §.1 (`eilenbergMacLane`, `moduleSpectra_equiv_derived`); statement: transport by §.2; .1 has no concrete-spectra content | needs line omits .2 | C01 |
| EnhancedDerivedSheaves §E5:spectra-comparison.1 (cited six times) | `R=ℤ`, `M=N=ℤ/p` | resolution `ℤ→ℤ` (×p) tensored with `ℤ/p` gives zero map `ℤ/p→ℤ/p`; `π_0=π_1=ℤ/p` | its Check holds; the .2 Check gives the same values | none |
| §E5:spectra-comparison.2 as the transport (lines 3529, 3628, 4126, 4313) | sphere; `HR`; lax monoidal functor | .2: symmetric monoidal `DK(SpΣ,W_st)≃Sp`, identifies F6.5's `Sp∞`, sphere to `S`, concrete `HR` to `eilenbergMacLane R` | transport along a symmetric monoidal equivalence keeps lax monoidality; supports the sentences | none |
| Dyer–Lashof values (line 3628) | p=2, i=1; p=3, i=0, 1 | `|ξ̄_1|+2=3=|ξ̄_2|`; `|τ̄_0|+2·1·2=5=|τ̄_1|`; Bökstedt `|x|=1`: `γ_3(σx)` degree 6, `d²` gives 5; `σβQ¹x` degree 5 | degrees agree; TangentialBordism §4.4 has `|ξ_i|=2(p^i−1)`, `|τ_i|=2p^i−1` | none |
| Relative THH weights (line 3605) | n=1, p=2; general | `s(z^p)^n=sz^{pn}`; `λ∈C_p`: `λ^{pn}=1`; `t=λ^p`: `λ^{pn}=t^n` | statement holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2, Circle actions (statement, line 3529) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes | yes: `Sp∞ ≃ Sp`, symmetric monoidal | C01 (missing from needs) |
| §AI.7.2, Circle actions (lines 3529, 3544, 3549) | BordismFormalGroups §F6.5 | yes (§6.5) | Borel norm, Tate cofibre, coherent Tate product | — |
| §AI.7.2: Circle actions; Spectral Tate diagonal; THH cyclotomic; relative traces; Dyer–Lashof | EnhancedDerivedSheaves §E5:abstract.2 (*Operadic algebras*) | yes | yes | — |
| §AI.7.2: the same five; Bökstedt spectral sequence; Quasisyntomic unfolding | EnhancedDerivedSheaves §E5:presentability.2 (*spectra*) | yes | yes | — |
| §AI.7.2: Circle actions; Spectral Tate diagonal; THH cyclotomic; relative traces; Quasisyntomic unfolding | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes | yes: `eilenbergMacLane`, `moduleSpectra_equiv_derived` | — |
| §AI.7.2, Bökstedt spectral sequence (line 3619) | EnhancedDerivedSheaves Layer E5:spectra-comparison | yes (.1 and .2) | yes: `symmetricSpectra_equiv_spectra`, `eilenbergMacLane` | — |
| §AI.7.2: Circle actions; relative traces | EnhancedDerivedSheaves §E2.1 (*Countable products in a replete topos*) | yes | yes | — |
| §AI.7.2, Dyer–Lashof (lines 3628, 3630) | EnhancedDerivedSheaves §E5:spectra-comparison.2 (`symmetricSpectra_equiv_spectra`) | yes | yes | — |
| §AI.7.2, Quasisyntomic unfolding (lines 3667, 3676) | EnhancedDerivedSheaves §E2.6 (*Unbounded hypercover descent*) and Layer E2 | yes (§E2.6 *Hypercovers and descent*) | yes | — |
| §AI.7.2, Relative trace specializations (line 3713) | EnhancedDerivedSheaves §E1.4 (*Derived sheaf tensor*) | yes (§E1.4 *Tensor, internal Hom, pullback, pushforward and change of coefficients*) | yes: derived tensor | untouched line |
| §AI.7.2, Bökstedt spectral sequence (line 3619) | DGAInfinity Layer 8 | yes (§8.1) | yes for the Hochschild chain complex and `HH_*` of DG algebras; §8.1 states normalization on the cochain side only | untouched line |
| §AI.7.2: Bökstedt spectral sequence (line 3619); Dyer–Lashof (lines 3628, 3630) | TangentialBordism §§4.2, 4.4 | yes (B4.2, B4.7) | dual Steenrod generators, degrees, coproduct, conjugation | — |
| §AI.7.2: Bökstedt periodicity (line 3642); Perfectoid trace coefficients (line 3655) | PerfectoidQuotients §0.3 (`perfectoid_absolute_cotangent`) | yes | yes: completed absolute cotangent complex `(ker θ/(ker θ)²)[1]` | untouched lines |
| §AI.7.2, Relative trace specializations (line 3713) | PerfectoidQuotients §§1.3–1.4 | yes | yes: `bhattRootExtension` (§1.3); almost faithful flatness modulo `t` (§1.4) | untouched line |
| §AI.7.2: Bökstedt periodicity (line 3642); Perfectoid trace coefficients (lines 3653, 3655) | PerfectoidSpaces §P1.18 | yes | yes: `ker θ` generated by a primitive nonzerodivisor | untouched lines |
| §AI.7.2, Relative trace specializations (line 3713) | PerfectoidSpaces P1 | yes (Layer P1) | yes: perfectoid Tate rings and tilts | untouched line |
| §AI.7.2, Characteristic-p trace (line 3702) | CrystallineCohomology CR.4 (*Nygaard, conjugate, Hodge and lift filtrations*) | yes (in CR.4.7) | yes: `gr^i_N WΩ ≃ τ^{≤i}Ω^*` for R smooth over perfect k | untouched line |
| §AI.7.2, Characteristic-p trace (line 3702) | CrystallineCohomology CR.4 (*Relative Frobenius–Verschiebung procomplexes*) | yes (in CR.4.6) | yes: F–V procomplexes for `A→R` | untouched line |
| §AI.7.2: Quasisyntomic unfolding (line 3676); Characteristic-p trace (line 3702) | DerivedDeRhamCohomology §1.18 | yes | Beilinson t-structure | — |
| §AI.7.2, Quasisyntomic unfolding (lines 3667, 3676) | DerivedDeRhamCohomology §§5.1–5.5, 5.23 | yes | §§5.1–5.5: yes; the 5.23 citation is untouched and was not re-examined | — |
| §AI.7.3, Frobenius-twisted relative trace complex (line 3768) | EnhancedDerivedSheaves E1 (*Derived sheaf tensor*), E5:abstract, §E5:presentability.2, §E5:spectra-comparison.1 | yes | yes | — |
| §AI.7.3, Bott-inverted descent (line 3781) | EnhancedDerivedSheaves E1 (*Derived sheaf tensor*) | yes (§E1.4) | yes: derived tensor | untouched line |
| §AI.7.3, Cohomological Breuil–Kisin complex (line 3800) | EnhancedDerivedSheaves E1, E2, E5:abstract | yes | yes | untouched line |
| §AI.7.3, Cohomological Breuil–Kisin complex (line 3800) | DerivedDeRhamCohomology §§5.1–5.5, 5.23 | yes | §§5.1–5.5: quasisyntomic sites, QRSP basis and unfolding | untouched line |
| §AI.7.3: Bott-inverted descent (line 3781); Nygaard non-descent test (line 3825) | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4 (*Breuil–Kisin coefficient rings*) | yes (R07.4.1) | yes: `φ : 𝔖 → 𝔖` finite free of rank `p` | untouched lines |
| §AI.7.3, Nygaard non-descent test (line 3825) | AdicSpacesPartIII F0 (*formal GAGA*) | yes (F0.8) | yes: algebraization of morphisms of proper formal schemes | untouched line |
| Supplier contracts (lines 4126, 4313) | EnhancedDerivedSheaves E5:spectra-comparison.2 | yes | concrete-to-abstract transport of F6.5 and B4 inputs | — |

- Source locators checked against the text: 7 (BMS2 §2.3 and §2.2's spectral sequences; NS Lemma I.2.1, Theorem I.3.1, Corollary I.4.3, Lemmas II.4.1–II.4.2; SCH18 Definition 3.4 and Lemma 3.5).
- Cross-roadmap citations resolved: 27 rows above, every cited roadmap of §§AI.7.2–AI.7.3 (EnhancedDerivedSheaves and TangentialBordism read as this pull request leaves them, the others on main; the ids cited are present).
- Library declarations opened: none; no Lean statement changed.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and merges cleanly with this head; no cited id dropped by any open pull request.
- Supplier order: the check that every supplier precedes this roadmap in the merge order and that no citation cycle exists read 35 roadmaps and 154 supplier edges and found no problem.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Pull request text: the description's sentence on citations naming one section's object agrees with the eleven changed lines; the folder's change is listed under "Shared folders"; nothing removed needs stating.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, RefinedTraceMethods. Nothing is shared: none of them states the circle Tate construction or the Tate-orbit comparison, which AInfCohomology owns (supplier contracts, line 4313), and the change touches no ownership.

Source independence: changed passages only: 11 changed lines, whose changes are section ids. The paragraph of the one changed line with a seeded target (*Circle actions…*) was compared with 2 sources (bms2 §2.3, NS Corollary I.4.3 and Lemma II.4.2), and nothing is shared beyond the formula for the Tate cofibre. Largest share is CK (about 440 of about 870 locator mentions, by a rough count). Contents were not compared, since no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017). Layer AI.7, where the change lies, is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), built on the cyclotomic spectra of Nikolaus–Scholze (2018). This rests on the README summary and on bms2 §§1.2, 2.3 and 11.

## Not verifiable

- The Nikolaus–Scholze page numbers in the author copy the README cites: the copy read was arXiv v2, where each cited statement falls one page later.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read was arXiv v2 (printed p. 14). Its position in the article is consistent with p. 216.
- The fourteen other seeded targets lie in untouched text that the change does not affect, and were not read.

## Source issues

- none

## For the human reviewers

- none
