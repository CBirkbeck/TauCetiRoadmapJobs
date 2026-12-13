# Review of EllipticCohomology (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 245 changed lines since `66d1f26`. It checked the sixteen new section headings, every rewritten *Needs:* paragraph, the moved blocks (the analytic comparison in 1.6, the Landweber block in 2.6, the ℤ[1/6] duality paragraph now at the end of 1.4, the BString and bstring Checks now in 5.1) and the description's entry for this roadmap. The previous review's finding is repaired: the duality paragraph stands after the cubic and ℤ[1/6] presentations it uses, with a *Needs:* paragraph that names them, and its new locator (Goerss §4.6) supports the statement. No finding, no small correction and no format note remain; one licence question is left for a human, and the id clash with #5314 stays deferred to whichever of the two merges second.

## Earlier findings

- R01 — repaired. 1.2 now ends "These are stack targets here; the scheme/algebraic-space site and cohomology suppliers do not already give them." and its *Needs:* reads "The site and cohomology constructions use the atlas/cobar route"; the paragraph "Construct the compactified stack's coherent trace … cohomological-dimension-one claim" and its Check stand at the end of 1.4 (lines 341–363) with the *Needs:* "SchemeAndStackFoundations §4.15's proper stable genus-one stack; E1.2's stack cohomology and Hodge line; E1.3's cubic groupoid and compactified locus; the ℤ[1/6] presentation above". 1.2 cites no later section.
- C01 — not repaired: deferred (D01).
- C02 — repaired. 1.3: "follow Bauer §3 and Goerss §1.3" (line 259); 1.6: "for the comparison route (Goerss §§1.3–1.4)" (line 422). Goerss §1.3 has the ring of modular forms and §1.4 the q-expansion on the Tate curve over ℤ[[q]].
- C03 — repaired. The description now reads "except where a layer's Dependencies record another order (EllipticCohomology E2.2 uses E2.3, which follows it)", and says that the duality paragraph and the two Checks move.
- N01 — repaired. The Checks on BString→BO and on bstring=τ_(≥8)ko stand at the end of 5.1 (lines 1551–1558).

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.4 ℤ[1/6] duality (moved; R01 of the previous review) | P(4,6) over ℤ[1/6]; k=0, 4, 12, −1 | H¹(ω^(−10−k)) has basis c₄^(−a)c₆^(−b), a,b≥1, 4a+6b=10+k: ranks 1, 1 (2,1), 2 ((4,1),(1,3)), 0; H⁰(ω^k) ranks 1, 1, 2, 0 | perfect pairing holds; dualizing line O(−4−6) | none |
| 1.4 duality Check | weights −10, 0; C₂ on ℤ | 4a+6b=10 only (1,1): H¹(ω^(−10)) rank 1; 4a+6b=0 none: H¹(O)=0; H²(C₂,ℤ)=ℤ/2 | holds | none |
| 1.4 duality *Needs:* (new text) | Goerss §4.6; CDvN Definition 4.1; SchemeAndStackFoundations §4.15 | §4.6: Ω≅ω^(−10), perfect pairing and projective stack of M_* after inverting 6; 4.1: cubic Hopf algebroid; §4.15 proves properness | locators support the text | none |
| 1.1 moduli comparison Checks (sample) | y²=x³−x over ℚ; y²=x³+x²; y²=x³ | automorphisms ±1 over ℚ; nodal Δ=0, c₄=16≠0; cusp c₄=Δ=0 | holds | none |
| 1.2 Γ₁(3) Check (sample) | (a₁,a₃)=(0,1),(1,0) | b₂=a₁², b₄=a₁a₃, b₆=a₃²: (c₄,c₆,Δ)=(0,−216,−27),(1,−1,0); 0−46656=1728·(−27) | holds | none |
| 1.3 coproduct-order Check (sample) | C=(1,1,0,0), C′=(1,0,1,0) | (uv,rv²+R,vs+S,tv³+rSv²+T): CC′=(1,1,1,1), C′C=(1,1,1,0) | holds | none |
| 1.4 / `isIntegralModularForm_iff` (headline) | C=(u,0,0,0); c₄+Δ; u=±1 over ℤ | c₄↦u⁻⁴c₄; c₄+Δ↦u⁻⁴c₄+u⁻¹²Δ, no single weight; over ℤ, 1 passes weight 4 | holds; elaborated type matches 1.4 | none |
| `ker_aeval_c₄_c₆_Δ` (headline) | a₁=a₂=a₃=0 | c₄=−48a₄, c₆=−864a₆ independent; C₄³−C₆²−1728D primitive | holds; elaborates with `sorry` | none |
| 1.5 Tate chart Check (sample) | p=2,3, law X+Y+XY | [2]X=2X+X²≡X²; [3]X=3X+3X²+X³≡X³; additive [p]=0 | holds | none |
| 1.6 analytic comparison Checks (moved; locator changed) | first q-coefficients | c₄³−c₆²: (1+720q)−(1−1008q)=1728q; Δ=q−24q², Δ⁻¹=q⁻¹+24 | holds; Goerss §§1.3–1.4 fit | none |
| 2.1 Mahler Check (sample) | binomial(x,2) | binomial(x+1,2)−binomial(x,2)=x | holds | none |
| 2.2 Morava E (sample) | h=1,2 | π₀=ℤ_p, W(k)[[u₁]]; *Needs:* cites E2.3, recorded in Layer 2 Dependencies | holds | none |
| 2.3 obstruction Check (sample) | A=ℤ_p, M=𝔽_p | Tor₁(𝔽_p,𝔽_p)=𝔽_p≠0 | holds | none |
| 2.4 Frobenius Check (sample) | p=2, f=1+q | θ(f)=((1+q²)−(1+q)²)/2=−q | holds | none |
| 2.5, 2.7 *Needs:* (sample) | cited units | ModularCurves §5.2 full ordered bases; BordismFormalGroups F6.4 fracture; E2.6 represented theory | resolve | none |
| 2.6 Landweber block (moved) | ℚ; 𝔽_p; multiplicative law over ℤ_(p) | (1+x)^p−1≡x^p mod p, so v₁ a unit and R/(p,v₁)=0 | holds | none |
| 5.1 Checks moved in (N01 of the previous review) | BO⟨8⟩, Σ⁸ko, Σ⁸ku | π₃S=ℤ/24, π₄S=0, π₄MSpin=ℤ; Σ⁸ko: ℤ,ℤ/2,ℤ/2,0,ℤ in degrees 8–12; Σ⁸ku: π₉=0, π₁₀=ℤ | holds | none |
| 5.2 Kummer/Hecke Checks (sample) | T(2), T(3); ratios | σ₃(2)=1+8=9, σ₃(3)=1+27=28; 560/240=7/3, 390/240=13/8 | holds | none |
| 5.3 B construction Check (sample) | π₁₂S⁹ | π₃ˢ=ℤ/24; 2ν of order 12; series 1/((1−t⁸)(1−t¹²)) | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ModularCurves Layers 0–2 | yes | yes: elliptic schemes, base change, §1.5 polarised descent | |
| 1.1 | SchemeAndStackFoundations §§1.18–1.22, §4.15 | yes | yes: stacks in groupoids, presentations, quasi-coherent modules; `Mbar.smooth` | |
| 1.2 | SchemeAndStackFoundations §§1.18–1.22, §4.15 | yes | yes | duality no longer asked of this section |
| 1.2 | ModularCurves Weierstrass presentation | yes (§§1.3, 3.4) | yes | |
| 1.3 | SchemeAndStackFoundations §4.15 | yes | yes: stable range includes (1,1) | |
| 1.3 | ModularCurves Weierstrass presentation | yes (§§1.3, 3.4) | yes | |
| 1.4 (duality) | SchemeAndStackFoundations §4.15 | yes | yes: `Mbar.algebraicFiniteTypeDM`, `Mbar.properOfStableReduction` give the proper stack | |
| 1.5 | ModularCurves §§7.1–7.5 | yes | yes: p-divisible group to Serre–Tate | |
| 1.5 | EllipticCurves Layer 1(i) | yes (§1.10) | yes: the formal group | |
| 1.5 | BordismFormalGroups Layer 5 | yes | yes: F5.5 Lubin–Tate deformations | |
| 1.6 | ModularForms level-one q-expansions | yes (§0.1) | yes | |
| 2.1 | BordismFormalGroups Layer 6 | yes | yes: F6.5 local group actions | |
| 2.1 | GeneralizedCohomology G3.8 | yes | yes: spectral homotopy limits | |
| 2.2 | BordismFormalGroups Layers 5, 6 | yes | yes: F5.5; F6.1 | |
| 2.3 | GeneralizedCohomology Layer 2 | yes | yes: G2.2–G2.3, G2.8 | |
| 2.3 | BordismFormalGroups Layers 4, 6 | yes | yes: F4.3; F6.5 | |
| 2.4 | BordismFormalGroups Layer 6 | yes | yes: F6.5 | |
| 2.4 | GeneralizedCohomology G3.8 | yes | partly: prime completion itself is G3.9 | line unchanged from `main`; not raised |
| 2.5 | ModularCurves §5.2 | yes | yes: full ordered bases and fixed pairing | |
| 2.5 | BordismFormalGroups Layer 6 | yes | yes: F6.4 | |
| 2.5 | GeneralizedCohomology G3.8 | yes | yes | |
| 2.6 | BordismFormalGroups Layers 5, 6 | yes | yes: F5.4; F6.3 | |
| 5.1 | GeneralizedCohomology Layer 2, G3.8, G5.3, G5.4, G5.5 | yes | yes | |
| 5.2 | GeneralizedCohomology G5.5 | yes | yes: G5.5-ABS | |
| 5.2 | ModularForms Layer 2(b) | yes | yes | |
| 5.2 | PadicMeasuresIwasawaAlgebras §§1.6, 2.1 | yes | yes: moments and characters; Mahler derivation | |
| 5.3 | GeneralizedCohomology G2.5, G5, G5.3 | yes | yes: G2.5 sphere/space comparisons, G5.0, G5.3 | |
| 5.3 | BordismFormalGroups Layers 2, 4 | yes | mostly: F2.2, F4.1–F4.3; p-typicalization is F3.1 | wording unchanged from `main`; not raised |

- Locators checked against the text this round: Goerss §§1.3, 1.4, 4.6 (with Remark 4.2 named there) and the headings of §§3.1–3.3; CDvN §4.1, Definition 4.1 and the P(4,6) statement in its §7.2; the earlier round's readings of Bauer §3, ABGHR, AHR and Devalapurkar lie in text unchanged since.
- Library and supplier text opened: SchemeAndStackFoundations §4.15 in full; headings of the 20 cited supplier units in ModularCurves, BordismFormalGroups, GeneralizedCohomology, EllipticCurves, ModularForms and PadicMeasuresIwasawaAlgebras.
- Cross-roadmap citations resolved: 28 rows above; other roadmaps' citations of this README (KTheoryFiniteLocalFields E2.1, E2.2; StringOrientation E5.1, E5.2; GeneralAlgebraicKTheoryPartII E2.2–E2.3, E5.1; the unitary Shimura roadmap's §1.4) keep their subjects, and none cites E1.2 for duality.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. `Suggested.lean` is unchanged by the pull request and elaborates with two `sorry` warnings (lines 52 and 63) and nothing else; the four elaborated types agree with 1.4. One-tactic probes were not repeated: no declaration changed.
- Record: no layer, item or Lean declaration removed; Layers 1–6 keep their ids and subjects; no file outside the pull request's own folders changes.
- Section graph: with the duality paragraph in 1.4, the *Needs:* lines of Layer 1 give 1.1→1.2→1.3→1.4→(1.5)→1.6 with no backward edge; the one forward edge in the folder is 2.2→2.3, recorded in Layer 2's Dependencies and in the description.
- Overlap check: read BordismFormalGroups, StringOrientation, ChromaticHomotopyTheory; nothing shared. The change adds no object: MString and σ are owned here and cited by StringOrientation; Toda, Steenrod and localization inputs are BordismFormalGroups' and cited; Morava realization is owned here and cited by ChromaticHomotopyTheory.

Source independence: 6 passages compared with 3 sources (changed passages only: the new duality *Needs:* paragraph against Goerss §4.6 and CDvN §4.1 and §7.2, the two corrected locator sentences, the moved Checks), none shared beyond formulas and standard names; largest share Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3) with the Serre-type duality of Goerss §4.6; Layer 2 realizes Goerss–Hopkins–Miller; Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem (2024); Layer 5 is the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- DFHH Chapters 6–8 and 12 (locators of 2.1, 2.3, 2.4, 2.5, 2.7): no readable legal copy through the sources service; these locators lie in text the change moved without rewording.

## Source issues

- **Misprint** in goerss-tmf at §1.3, printed page 1005–05: the source writes the relation of the modular-form ring as an equation inside the ideal brackets; it should be the ideal generated by c₄³ − c₆² − 1728Δ; affects nothing.
- **Misprint** in goerss-tmf at §4.6, equation (10), printed page 1005–26: the source gives the target of the multiplication pairing as H⁰ of ω^(−10); it should be H¹ of ω^(−10), as the sentence before it says; affects nothing.

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
