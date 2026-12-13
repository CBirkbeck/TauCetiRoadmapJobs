# Review of EllipticCohomology (pull request #4629 at 233ef48)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 193 changed lines since `66d1f26`. It checked the sixteen new section headings, every rewritten *Needs:* paragraph, the two moved blocks (the analytic comparison, now 1.6, and the Landweber block, now 2.6) and the README's agreement with the pull request's description. One finding: section 1.2 keeps the ℤ[1/6] duality statement (dualizing line ω^(−10), perfect pairing onto H¹(ω^(−10))≅ℤ[1/6]). That statement rests on the cubic Hopf algebroid and the ℤ[1/6] presentation of sections 1.3–1.4, which in turn cite 1.2, so the two sections depend on each other and 1.2 cannot be worked on its own. There are also three small corrections (an id clash with #5314, a misdirected Goerss locator, one sentence of the description) and one format note; one licence question is left for a human.

## R01 (P2) — Section 1.2 states the ℤ[1/6] duality, but the computation it needs belongs to 1.3–1.4, which in turn need 1.2

1.2 is now a separate unit with the *Needs:* "SchemeAndStackFoundations §§1.18–1.22 …; §4.15's stable genus-one stack; E1.1's moduli comparison" (lines 162–163). Its paragraph at lines 152–160 asks for three results: identify the dualizing line after inverting 6 as ω^(−10) with shift 1; prove the perfect pairing `H⁰(ω^k)⊗H¹(ω^(−10−k))→H¹(ω^(−10))≃ℤ[1/6]`; and build the integral presentation resolutions. None of the cited inputs gives these. A worker who takes 1.2 with its stated needs cannot prove them.

The README's own route goes through later sections. It cites "the atlas/cobar route of Goerss §3 and CDvN §4.1" (line 165). CDvN §4.1 (Definition 4.1, Proposition 4.3) is the cubic Hopf algebroid (A,Γ) of Bauer §3, which 1.3 constructs (lines 236–243). The ℤ[1/6] presentation is 1.4's ("and its ℤ[1/6] presentation", line 295), and both 1.3 and 1.4 cite 1.2 (lines 267, 333). The computation shows the dependence. Over ℤ[1/6], 1.3's compactified locus together with 1.4's presentation is the weighted projective stack P(4,6) in c₄,c₆, whose dualizing sheaf is O(−10). On the cover {c₄≠0},{c₆≠0}, H¹(ω^(−10)) is free on the Čech class 1/(c₄c₆), because 4a+6b=10 with a,b≥1 has only the solution (1,1). The same count gives H¹(ω^(−9))=0 for the Check in Layer 4 (line 872). No supplier provides another route: there is no Kodaira–Spencer isomorphism in ModularCurves or SchemeAndStackFoundations, and §4.15 has dualizing sheaves of the curves only. On `main` all of this sat in one layer. Cutting the layer is what made the omission matter, and the description's own rule ("Where two blocks used each other they share one section") applies here.

The smallest repair moves text and rewrites nothing. Move the sentences from "Construct the compactified stack's coherent trace" to "cohomological-dimension-one claim" (lines 152–160), and the Check beginning "Away from 6, H⁰(O)=ℤ[1/6]" (lines 179–182), to the end of 1.4. 1.4's *Needs:* already cites E1.2 and E1.3, and would add "the ℤ[1/6] presentation above". Alternatively, let 1.2–1.4 share one section. If the author intends a route that avoids the presentation, 1.2's *Needs:* should instead name the section that supplies the Kodaira–Spencer identification and stacky Serre duality.

## C01 — This pull request and #5314 give the ids E2.6 and E5.1–E5.3 different subjects

Here 2.6 is the Landweber-exact theories (line 688), and 5.1–5.3 are MString, the Ando–Hopkins–Rezk orientation and the image of σ. At its head, #5314 adds Layer 2 item 6, the Morava E-theories at every finite height, after the block that is 2.7 here. Its ChromaticHomotopyTheory README cites that item as "EllipticCohomology E2, including E2.6" and "E2.6's at every finite height". #5314 also adds Layer 5 items 1–3 (R-lines, Thom R-modules, multiplicative Thom R-modules), which its GeneralAlgebraicKTheoryPartII cites as "EllipticCohomology E5 item 1" and "Layer 5 item 2"; this README reads "item n" as En.n (E2.4 is item 4). The two EllipticCohomology READMEs may merge without a textual conflict. If they do, the citations silently point at the wrong sections. The second of the two to merge renumbers its new units and the citations of them.

## C02 — "Goerss §3.1" is cited for the cubic presentation and the analytic comparison, but that section is the moduli stack of formal groups

The *Needs:* of 1.6 ends "E1.5's Tate construction for the comparison route (Goerss §3.1)" (line 410). The *Needs:* paragraph of 1.3 ends "The cubic presentation and its invariant ring follow Bauer §3 and Goerss §3.1" (line 271). Goerss §3.1 is "The moduli stack of formal groups" and mentions neither Weierstrass curves nor q-expansions. Deligne's ring M_* = ℤ[c₄,c₆,Δ]/(c₄³−c₆²−1728Δ) is in Goerss §1.3, and the q-expansion through the Tate curve, injective into ℤ[[q]], is in §1.4. Both locators were carried over unchanged from `main`. Would cite Goerss §§1.3–1.4 at line 410 and Bauer §3 alone (or with Goerss §1.3) at line 271.

## C03 — The description says each section now comes after the ones it needs, but 2.2 still precedes 2.3, which it needs

The description says "A few blocks move so that each section comes after the ones it needs." At this head the *Needs:* of 2.2 cites "Layer 2 item 3's obstruction machinery for the realization proof" (line 486). Layer 2's Dependencies record that E2.3 precedes E2.2 (lines 744–745). Suggested wording: "A few blocks move so that each section comes after the ones it needs, except where a layer's Dependencies record another order (EllipticCohomology E2.2 uses E2.3)." If R01 is repaired by moving the duality paragraph, the description would also say that this README moves it.

## N01 — Two of the Checks placed in 5.2 test 5.1's constructions

The first Checks block of 5.2 (lines 1583–1591) opens with BString→BO killing π₁, π₂ and π₄ (hence π₃MString≅ℤ/24) and with the homotopy of bstring=τ_(≥8)ko. These test 5.1's MString and bstring, so a reader of 5.1 does not see them. They would sit at the end of 5.1.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 moduli comparison, Checks (sample) | y²=x³−x over ℚ; y²=x³+x² | Aut over ℚ is {±1} ([i] needs i∉ℚ); nodal cubic has Δ=0, so it lies in Mbar_ell but not M_ell | holds | none |
| 1.2 Γ₁(3) Check (sample) | (a₁,a₃)=(0,1),(1,0) | c₄=a₁⁴−24a₁a₃, c₆=−a₁⁶+36a₁³a₃−216a₃², b₈=0 so Δ=a₁³a₃³−27a₃⁴; values (0,−216,−27) and (1,−1,0); −46656=1728·(−27) | holds | none |
| 1.2 ℤ[1/6] duality (R01) | P(4,6), weights −10, −9, 0 | H¹(O(−10)) free on 1/(c₄c₆) (4a+6b=10, a,b≥1); H¹(O(−9))=0; H¹(O)=0 | true, but needs 1.3–1.4's presentation | R01 |
| 1.3 coproduct-order Check (sample) | C=(1,1,0,0), C′=(1,0,1,0) | (uv,rv²+R,vs+S,tv³+rSv²+T): CC′=(1,1,1,1), C′C=(1,1,1,0) | holds | none |
| 1.4 / `isIntegralModularForm_iff` (headline) | C=(u,0,0,0); c₄+Δ; nodal | c₄↦u⁻⁴c₄; c₄+Δ↦u⁻⁴c₄+u⁻¹²Δ, no single weight; (16,−64,0): 16³=4096=64² | holds; Bauer §3 p. 16 gives H⁰(A,Γ) | none |
| `ker_aeval_c₄_c₆_Δ` (headline) | a₁=a₂=a₃=0 | c₄=−48a₄, c₆=−864a₆ algebraically independent; relation primitive | holds; elaborates with `sorry` | none |
| 1.5 Tate chart Check (sample) | p=2,3, law X+Y+XY | [2]X=2X+X²≡X² mod 2; [3]X=3X+3X²+X³≡X³ mod 3; additive law [p]=0 | holds; Goerss §§3.2–3.3 match | none |
| 1.6 analytic comparison Checks (moved block) | first q-coefficients | c₄=1+240q, c₆=−1+504q, Δ=q−24q², Δ⁻¹=q⁻¹+24; c₄³−c₆²: 720q+1008q=1728q | holds; locator C02 | C02 |
| 2.1 Mahler Check (sample) | binomial(x,2) | binomial(x+1,2)−binomial(x,2)=x; 1↦0, x↦1 | holds | none |
| 2.2 Morava E (sample) | h=1,2, k=𝔽_p | π₀=W(k)[[u₁..u_(h−1)]]: ℤ_p, ℤ_p[[u₁]]; Goerss Theorem 3.6 states existence, contractibility, Aut action | holds | none |
| 2.3 obstruction Check (sample) | A=ℤ_p, A/p | Tor₁^(ℤ_p)(𝔽_p,𝔽_p)=𝔽_p≠0; Tor_i(A⊕A,M)=0 | holds | none |
| 2.4 Frobenius Check (sample) | p=2, f=1+q | θ(f)=((1+q²)−(1+q)²)/2=−q; identity map gives (−q−q²)/2 | holds; Goerss §4.5, Theorem 4.13 | none |
| 2.6 Landweber block (moved) | ℚ; 𝔽_p; multiplicative law over ℤ_(p) | ℚ: p injective, R/p=0; 𝔽_p: p·1=0; (1+x)^p−1≡x^p so v₁=1, R/(p,v₁)=0 | holds; Goerss §3.2 contains Remark 3.4 | none |
| 2.7 needs E2.6 (sample) | text "Landweber exactness supplies the represented theory comparison" | E2.6 constructs the represented theory | needs line correct | none |
| 5.1 units Check (sample) | Hℤ, H𝔽₂, zero ring | π₀gl₁Hℤ={±1}, π₁=0; H𝔽₂ units {1}; π₁bgl₁Hℤ=ℤ/2 | holds; ABGHR Def 4.2, Lemma 4.8, Thms 4.9, 5.2 match | N01 |
| 5.2 Kummer/Hecke Checks (sample) | (p,c)=(2,3),(3,2); T(2),T(3) | 560/240=7/3, −80; 390/240=13/8, −15; σ₃(2)=9=1+2³, σ₃(3)=28; AHR Thm 12.1 (i)–(iii) match | holds | none |
| 5.3 B construction Check (sample) | π₁₂S⁹≅ℤ/24, ΩS⁹→N→ΩS¹³ | 2ν has order 12 = order of π₁₂O(10); series 1/((1−t⁸)(1−t¹²)); Devalapurkar Construction 3.1, Prop 3.2 match | holds | none |
| 5.3 new needs sentence | BordismFormalGroups F2.2, F4.2 | F2.2 "Steenrod algebras and mod-p Adams towers"; F4.2 "Higher Toda operations" | correct | none |
| C01 id clash | ChromaticHomotopyTheory at #5314 | its "E2.6" = all-height Morava; here 2.6 = Landweber; "E5 item 1" = R-lines, here 5.1 = MString | ids collide | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ModularCurves Layers 0–2 | yes (§0.5, Layer 1, §1.5) | yes: elliptic curves over a base, base change, polarised elliptic descent | |
| 1.1 | SchemeAndStackFoundations §§1.18–1.22, §4.15 | yes | yes: stacks in groupoids, algebraic stacks, presentations; §4.15's `Mbar.smooth` gives M_(1,1) | |
| 1.2 | SchemeAndStackFoundations §§1.18–1.22, §4.15 | yes | yes: stacks, presentations, quasi-coherent modules, stable pointed-curve stack | duality identification not covered (R01) |
| 1.2 | ModularCurves Weierstrass presentation | yes (§§1.3, 3.4) | yes: variable changes, ω=u⁻¹ω′, action groupoid | |
| 1.3 | SchemeAndStackFoundations §4.15 | yes | yes: stable range includes (1,1), nodal curve | |
| 1.3 | ModularCurves Weierstrass presentation | yes (§§1.3, 3.4) | yes: variable changes and node smoothing charts | |
| 1.5 | ModularCurves §§7.1–7.5 | yes | yes: p-divisible group, formal completion, universal deformations, Serre–Tate | |
| 1.5 | EllipticCurves Layer 1(i) | yes (§1.10(i), on main and at this head) | yes: elliptic formal group law | |
| 1.5 | BordismFormalGroups Layer 5 | yes | yes: F5.5 Lubin–Tate deformations | |
| 1.6 | ModularForms level-one q-expansions | yes | yes: §0.1 Eisenstein q-expansions (E₄: 1, 240) | |
| 2.1 | BordismFormalGroups Layer 6 | yes | yes: F6.5 local group actions, transfer/norm, completion comparisons | |
| 2.1 | GeneralizedCohomology G3.8 | yes | yes: tower homotopy limits, lim and lim¹ | |
| 2.2 | BordismFormalGroups Layers 5, 6 | yes | yes: F5.5 Lubin–Tate; F6.1 Bousfield localization at F3.3's K(h) | |
| 2.3 | GeneralizedCohomology Layer 2 | yes | yes: G2.2–G2.3 symmetric spectra and model structure; G2.8 commutative rings and cells | |
| 2.3 | BordismFormalGroups Layers 4, 6 | yes | yes: F4.3 comodules, MU/BP resolutions; F6.5 completed local categories | |
| 2.4 | BordismFormalGroups Layer 6 | yes | yes: F6.5 K(n)-local Tate vanishing, localized norm equivalence | |
| 2.4 | GeneralizedCohomology G3.8 | yes | partly: tower limits give holim X/pⁿ; derived prime completion itself is G3.9 | line carried over unchanged from main; not raised |
| 2.5 | ModularCurves §5.2 | yes | yes: full ordered bases and fixed pairing | |
| 2.5 | BordismFormalGroups Layer 6 | yes | yes: F6.4 chromatic fracture square | |
| 2.5 | GeneralizedCohomology G3.8 | yes | yes: derived limits of towers | |
| 2.6 | BordismFormalGroups Layers 5, 6 | yes | yes: F5.4 exact functor theorem; F6.3 finite height | |
| Layer 3 | GeneralizedCohomology G2.8, G3.8 | yes | yes: commutative localization; connective covers, tower limits | |
| 5.1 | GeneralizedCohomology Layer 2, G3.8, G5.3, G5.4, G5.5 | yes | yes: commutative-ring models in G2.2 and G2.8; ko, KO, MSpin in G5.4; ABS in G5.5 | |
| 5.2 | GeneralizedCohomology G5.5 | yes | yes: G5.5-ABS bundle orientation | |
| 5.2 | ModularForms Layer 2(b) | yes | yes; ModularForms' earlier-label table maps old Layer 2 Hecke operators to Tau Ceti | |
| 5.2 | PadicMeasuresIwasawaAlgebras §§1.6, 2.1 | yes | yes: moments and characters of unit measures; Mahler derivation | |
| 5.3 | GeneralizedCohomology G2.5, G5, G5.3 | yes | yes: Freudenthal; G5.0 stable Spin classifier; Thom spectra from diagrams | |
| 5.3 | BordismFormalGroups Layers 2, 4 | yes | mostly: F2.2 Steenrod, F4.1–F4.2 Toda, F4.3 BP resolutions; the p-typical idempotent is F3.1 | "Layer 4's … idempotent" carried over unchanged; not raised |

- Locators checked against the text: Goerss §§1.3, 1.4, 3.1, 3.2 (Remark 3.4), 3.3 (Theorem 3.6), 4.3, 4.5 (Theorem 4.13), Theorem 1.2; Bauer §3 pp. 15–16; CDvN §4.1 (Definition 4.1, Proposition 4.3); ABGHR Definition 4.2, Lemma 4.8, Theorems 4.9, 5.2; AHR Theorems 12.1, 12.3; Devalapurkar Construction 3.1, Propositions 3.2, 3.5.
- Section graph from the head's *Needs:* lines: acyclic. The one forward edge is 2.2→2.3 (C03); R01 is a dependency the lines omit.
- Cross-roadmap citations resolved: 19 changed *Needs:* paragraphs, 28 rows, one per section and cited roadmap (table above); other roadmaps' citations of this README at this head (KTheoryFiniteLocalFields E2.1, E2.2; StringOrientation E5.1, E5.2; GeneralAlgebraicKTheoryPartII E2.2–E2.3, E5.1; §1.4) match their subjects.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. `Suggested.lean` is unchanged by the change and elaborates with two `sorry` warnings (lines 52, 63) and nothing else. The elaborated types of its four declarations agree with the README's 1.4.
- Record: no layer, item or Lean declaration removed; Layer ids 1–6 keep their subjects; the change touches no file outside the pull request's own folders.
- Previous findings: none to account for. The last review of this folder, of #5314, had no finding; its one small correction concerned that pull request's description.
- Overlap check: read BordismFormalGroups, StringOrientation, ChromaticHomotopyTheory. The change adds no object. MString and σ are owned here, as StringOrientation's scope cites E5. Toda and Steenrod inputs belong to BordismFormalGroups F2/F4 and are cited. Morava realization is owned here (E2), as ChromaticHomotopyTheory cites. The id clash with #5314 is C01.

Source independence: 10 passages compared with 6 sources (changed passages only: the moved blocks of 1.6 and 2.6, the sampled sections, the rewritten *Needs:* lines), none shared beyond formulas and standard names; largest share Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3); Layer 2 realizes Goerss–Hopkins–Miller (Goerss 2009, Theorem 3.6); Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem; Layer 5 is the Ando–Hopkins–Rezk orientation and Devalapurkar's surjectivity. Rests on the README and the texts read.

## Not verifiable

- DFHH Chapters 6–8 and 12 (locators of 2.1, 2.3, 2.4, 2.5, 2.7): the cached extraction of the linked copy is empty, and the sources service does not classify its host; these locators lie in text the change moved without rewording.
- Automatic checks set aside as false positives: a rerun of the folder's checks outside the worker reports the 86 other roadmap READMEs this pull request revises as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- **Misprint** in goerss-tmf at §1.3, printed page 1005–05: the source writes the relation of the modular-form ring as an equation inside the ideal brackets, (c₄³ − c₆² = 1728Δ); it should be the ideal (c₄³ − c₆² − 1728Δ); affects nothing.

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
