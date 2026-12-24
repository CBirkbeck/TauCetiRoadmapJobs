# Review of EllipticCohomology (pull request #4629 at ff00df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 483 changed lines since `b25317f`. Changes are needed for one reason: five sections of the newly divided Layer 2 state their needs inside the layer as "Layer 2 item n", and the content repository's reader of *Needs:* lines takes no edge from that wording, so E2.2, E2.3, E2.4, E2.5 and E2.8 can be scheduled before the sections they are built on. The previous review's finding (the clash of E2.6 and E5.1–E5.3 with `main`) and its small correction are repaired; the moved text is intact, the changed locators and the three supplier citations the change adds hold, and the file elaborates. There is one finding, one small correction in untouched text and no format note; one licence question stays with the human reviewers.

## R01 (P2) — Five sections of Layer 2 name their needs inside the layer as "Layer 2 item n", which is read as no need at all

The point of dividing the layer is that a section can be taken once the sections it needs are done. As the *Needs:* lines stand, E2.8 (the local E∞ realization of elliptic theories) is offered as soon as E1.2 and E2.7 are done, E2.5 (the chromatic gluing) with nothing of Layer 2 done, and E2.2 before the obstruction theory of E2.3 that its own line and the layer's Dependencies ("The obstruction machinery in E2.3 precedes its realization applications in E2.2 and E2.4–E2.5") say it uses.

How I know. I read the README with the content repository's own reader of *Needs:* lines (`gen_goals.Closure(...).stated_edges` of `.github/scripts/gen_goals.py`, at this head). The needs it records inside this roadmap are:

| section | its *Needs:* line says | edges read inside the roadmap |
| --- | --- | --- |
| E2.2 (line 498) | "Layer 2 item 3's obstruction machinery" | E1.5 only |
| E2.3 (line 528) | "Layer 2 item 1's continuous modules" | none |
| E2.4 (lines 583–585) | "Layer 2 item 1's continuous actions and Layer 2 item 3's cotangent resolutions" | E1.5, E2.1 (the latter from line 615, which says "E2.1") |
| E2.5 (line 680) | "Layer 2 items 1–4's local realizations" | E1.5 only |
| E2.8 (line 807) | "Layer 2 items 1–5's comparison diagrams" | E1.2, E2.7 |

Where the same paragraph was rewritten with the section's id, the edge is read: E2.6's "E2.2–E2.3" (line 748) gives both edges, and line 615's "E2.1" gives E2.4 → E2.1. From another layer the wording is read as the whole of Layer 2 (E5.5's "Layer 2 item 4's Igusa realization", line 1850, yields edges to all of E2.1–E2.8), which is wider than meant but loses nothing.

The smallest change: on those five lines write the ids the headings now carry: "E2.3's obstruction machinery" in E2.2; "E2.1's continuous modules" in E2.3; "E2.1's continuous actions and E2.3's cotangent resolutions" in E2.4 (its "this Layer 2 item 4" is the section itself and can stay in words); "E2.1–E2.4's local realizations" in E2.5; "E2.1–E2.5's comparison diagrams" in E2.8. The resulting edges (E2.2 → E2.3 → E2.1; E2.4 → E2.1, E2.3; E2.5 → E2.1–E2.4; E2.6 → E2.2, E2.3; E2.8 → E2.1–E2.5, E2.7) have no cycle. Lines 615, 887 and 1850 would read "E2.4" for "Layer 2 item 4" the same way, if the single-section edge is wanted there. The five edits change those sections' fingerprints, so the pull request's record file gains their entries.

## C01 — Untouched text: `TauCetiRoadmap/EllipticCohomology/README.md`, E5.6, third *Needs:* paragraph (line 2004): BP and the Quillen idempotent are BordismFormalGroups Layer 3, not Layer 4

The paragraph that owns the `B∧DA(1)≃T(2)` construction (X(4), "its Quillen-idempotent summand T(2)", the maps to BP) cites "BordismFormalGroups Layer 4's BP and idempotent machinery". In BordismFormalGroups, Brown–Peterson theory, the splitting of idempotents and the p-typicalization idempotent are §3.1 (F3.1, "p-typicalization and Brown–Peterson theory"); Layer 4 is comodules, Toda brackets and the Adams–Novikov spectral sequence. The edges read from E5.6 reach BordismFormalGroups Layers 2 and 4 and no section of Layer 3. The clause is `main`'s and this pull request did not write it; for a separate change: "BordismFormalGroups §3.1's BP and idempotent machinery" (keeping Layer 4 for the attaching systems).

## Previous findings

- R01 of the review of `7bbc75a` (E2.6 and E5.1–E5.3 each named two units after the merge with `main`) — repaired. The head has `### 2.6 Morava E-theories at every finite height (E2.6)` and `### 5.1 R-lines and their classifying space (E5.1)`, `### 5.2 Thom R-modules (E5.2)`, `### 5.3 Multiplicative Thom R-modules (E5.3)` for `main`'s units, and numbers its own after them (E2.7, E2.8, E5.4–E5.6). The citations follow: "E5.4's units spectrum" (line 1658), "E5.4's bstring, E5.5's orientation σ" (line 1948), "E5.5's orientation and genus comparison" (line 2225); StringOrientation cites "EllipticCohomology E5.4's MString" and "E5.5's σ"; GeneralAlgebraicKTheoryPartII cites "E5.4 (the units spectrum gl₁(R) and the stable J-homomorphism bo→bgl₁(S)), E5.1 (R-lines and BGL₁R), E5.2 … and E5.3".
- C01 of that review (the description spoke of #5314 as open) — repaired: "#5314, merged into `main` on 2026-12-17, added Layer 2 item 6 and Layer 5 items 1–3 to this README, cited as E2.6 and E5.1–E5.3; this pull request numbers its sections around them".

## Filed text

Filed text: none found.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ModularCurves Layers 0–2 | yes | yes | elliptic schemes over a base, isogenies; untouched clause |
| 1.1 | SchemeAndStackFoundations §§1.18–1.22 | yes | yes | stacks, DM stacks, quasi-coherent modules on stacks |
| 1.1 | SchemeAndStackFoundations §4.15 | yes | yes | `Mbar.smooth` is the open substack of smooth families |
| 1.2 | SchemeAndStackFoundations §§1.18–1.22 | yes | yes | as above |
| 1.2 | SchemeAndStackFoundations §4.15 | yes | yes | stable pointed curves, g=n=1 allowed (2g−2+n=1>0) |
| 1.2 | ModularCurves (Weierstrass presentation, no section named) | yes | yes | it is ModularCurves §1.3 "Pole sheaves, Weierstrass coordinates, and variable changes"; clause as on `main` |
| 1.3 | SchemeAndStackFoundations §4.15 | yes | yes | untouched clause |
| 1.3 | ModularCurves (Weierstrass presentation, no section named) | yes | yes | ModularCurves §1.3, as for 1.2; clause as on `main` |
| 1.4 (duality) | SchemeAndStackFoundations §4.15 | yes | yes | new clause "proper stable genus-one stack": §4.15 has "Stable reduction and stack properness" |
| 1.5 | ModularCurves §§7.1–7.5 | yes | yes | p-divisible group, formal completion, universal deformations, Serre–Tate |
| 1.5 | EllipticCurves Layer 1(i) | yes | yes | §1.10, milestone (i), the formal group law; Layer 1 is not among the layers this pull request divides |
| 1.5 | BordismFormalGroups Layer 5 | yes | yes | §5.5 Lubin–Tate deformations |
| 1.6 | ModularForms (level-one q-expansion theory, no section named) | yes | yes | level-one Eisenstein series and Δ with their q-expansions, and q-expansion injectivity, are stated in ModularForms; clause as on `main` |
| 2.1 | BordismFormalGroups Layer 6 | yes | yes | §§6.4–6.5 fracture, local group actions |
| 2.1 | GeneralizedCohomology G3.8 | yes | yes | §3.8 spectral homotopy limits and Postnikov covers |
| 2.2 | BordismFormalGroups Layers 5 and 6 | yes | yes | untouched clause |
| 2.3 | GeneralizedCohomology Layer 2 | yes | yes | commutative-ring models of the spectral model |
| 2.3 | BordismFormalGroups Layers 4 and 6 | yes | yes | §4.3 comodules; untouched clause |
| 2.4 | BordismFormalGroups Layer 6 | yes | yes | untouched clause |
| 2.4 | GeneralizedCohomology G3.8 | yes | yes | untouched clause |
| 2.5 | ModularCurves §5.2 | yes | yes | "Full ordered bases and fixed pairing" |
| 2.5 | BordismFormalGroups Layer 6 | yes | yes | untouched clause |
| 2.5 | GeneralizedCohomology G3.8 | yes | yes | untouched clause |
| 2.6 | BordismFormalGroups §§1.5, 5.4, 5.5 | yes | yes | height and Lazard; Landweber; Lubin–Tate |
| 2.6 | GeneralizedCohomology §2.11 | yes | yes | quasicategorical and monoidal foundations |
| 2.7 | BordismFormalGroups Layers 5 and 6 | yes | yes | §5.4 exact functor theorem; untouched clause |
| 5.1 | GeneralizedCohomology §2.11 | yes | yes | as above |
| 5.1 | EnhancedDerivedSheaves §E5:abstract.2, §E5:presentability.2 | yes | yes | algebras and modules; presentable categories and spectra |
| 5.2 | EnhancedDerivedSheaves §E3.1, §E5:abstract.2 | yes | yes | "Kan extensions and finality" |
| 5.3 | EnhancedDerivedSheaves §E3.1, §E5:abstract.1, §E5:abstract.2 | yes | yes | symmetric monoidal ∞-categories and ∞-operads |
| 5.4 | GeneralizedCohomology Layer 2 | yes | yes | new clause: the commutative-ring model is G2.3–G2.5's |
| 5.4 | GeneralizedCohomology G3.8, G5.3, G5.4, G5.5-ABS | yes | yes | covers; Thom spectra from diagrams; ko/KO; "G5.5-ABS: bundle ABS orientation" |
| 5.5 | GeneralizedCohomology G5.5-ABS | yes | yes | untouched clause |
| 5.5 | ModularForms Layer 2(b) | yes, through ModularForms' table of earlier labels | yes | "Layer 2, Hecke ring and Hecke operators" → Tau Ceti Hecke operators and §§2.1–2.2; untouched clause |
| 5.5 | PadicMeasuresIwasawaAlgebras §§1.6 and 2.1 | yes | yes | moments and characters of unit measures; moments |
| 5.6 | GeneralizedCohomology G2.5, G5 | yes | yes | §2.5 has the general Freudenthal theorem |
| 5.6 | BordismFormalGroups Layers 2 and 4 | yes | yes | new clause: §2.2 "Steenrod algebras and mod-p Adams towers" (Milnor's dual, comodule algebra); §4.2 "Higher Toda operations" |
| 5.6 | GeneralizedCohomology G5.3 | yes | yes | underlying Thom colimit; untouched clause |
| 5.6 | BordismFormalGroups Layer 4 (attaching systems) | yes | yes | untouched clause |
| 5.6 | BordismFormalGroups Layer 4 ("BP and idempotent machinery") | yes | no: BP and the idempotent are §3.1 | untouched clause; C01 |

The first column gives each section by the number its heading carries (1.1 is E1.1, and so on). The rows of 1.2, 1.3 and 1.6 that name no section cite ModularCurves and ModularForms as on `main`.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Needs of E2.1–E2.8 as the content tools read them | the stated edges of the reader at this head | E2.2: {E1.5}; E2.3: {}; E2.4: {E1.5, E2.1}; E2.5: {E1.5}; E2.6: {E2.2, E2.3}; E2.7: {E1.2, E1.5}; E2.8: {E1.2, E2.7} | five stated needs unread | R01 |
| Needs of E1.1–E1.6 and E5.1–E5.6, same reader | same | E1.2→E1.1; E1.3→E1.2; E1.4→E1.2,E1.3; E1.5→E1.2,E1.3; E1.6→E1.2,E1.4,E1.5; E5.1→E5.4; E5.2→E5.1; E5.3→E5.1,E5.2; E5.5→E5.4,…; E5.6→E5.4,E5.5,Layer 6 | as written; no cycle | none |
| Moved text against the merge base | line multisets of both READMEs, indentation ignored | 42 lines only at the base, all *Needs:*/Dependencies clauses or locator lines with a counterpart at the head; 0 statement or Check lines lost; 20 headings added | nothing removed | none |
| E1.4 duality after inverting 6 (new route sentence: weighted projective stack, weights 4 and 6) | P(4,6) over ℤ[1/6]; k=0, 2, 12 | ω_P=O(−4−6)=O(−10); H¹(O(−10))=ℤ[1/6]·(c₄c₆)⁻¹; k=12: rank H⁰=2 (c₄³, c₆²), rank H¹(ω⁻²²)=2 (c₄⁻⁴c₆⁻¹, c₄⁻¹c₆⁻³); k=2: 0 and 0 | perfect pairing as stated | none |
| E1.4 integral caution (moved Check) | C₂ acting trivially on ℤ | H²(C₂,ℤ)=ℤ/2≠0 | Check true | none |
| E1.6 Checks (moved after the Tate curve) | q-expansions to order q | c₄³=1+720q, c₆²=1−1008q, difference 1728q; Δ=q−24q², Δ⁻¹=q⁻¹+24 | Checks true | none |
| E2.7 Check (moved): multiplicative law over ℤ_(p) | [p](x)=(1+x)^p−1 | ≡x^p mod p, so v₁ is a unit and R/(p,v₁)=0 | true | none |
| E5.1 ("units spectrum gl₁(R) of E5.4") | R=Hℤ, R=0 | π₁Line=ℤ^×=ℤ/2, higher groups 0: Bℤ/2; zero ring: all points | true; E5.4 builds gl₁ | none |
| E5.4 Checks moved from E5.5 | π_iBO, i<8; ko | π₁=π₂=ℤ/2, π₄=ℤ; unit 7-connected so π₃MString=π₃S=ℤ/24, π₄=π₄S=0; π₈…π₁₂bstring=ℤ,ℤ/2,ℤ/2,0,ℤ | true | none |
| E5.6 third Needs, "BordismFormalGroups Layer 4's BP and idempotent machinery" | headings of BordismFormalGroups | BP and p-typicalization idempotent: §3.1; Layer 4: §§4.1–4.6, none on idempotents | wrong layer, untouched | C01 |
| Ids E2.6, E5.1–E5.3 against `main`'s citers | ChromaticHomotopyTheory, GeneralAlgebraicKTheoryPartII, StringOrientation, KTheoryFiniteLocalFields at this head | every "E2.6" lands on Morava E at every height; "E5.1–E5.3" on R-lines and Thom modules; "E5.4" on MString and units | no clash | none |
| `ker_aeval_c₄_c₆_Δ` (headline, unchanged) | y²=x³+x | c₄=−48, c₆=0, Δ=−64; (−48)³=−110592=1728·(−64) | holds | none |
| `isIntegralModularForm_iff` (headline, unchanged) | c₄+Δ under C=(u,0,0,0) | u⁻⁴c₄+u⁻¹²Δ, no single weight; in ℤ[c₄,c₆,Δ] but not homogeneous | iff holds weight by weight | none |

- Downstream use: Deligne's theorem (`isIntegralModularForm_iff`, `ker_aeval_c₄_c₆_Δ`), 4 clauses: polynomial ring → Mathlib `MvPolynomial WeierstrassCurve.Coeff ℤ`; universal curve and specialization → Tau Ceti `WeierstrassCurve.Universal.curve`, `specialize`; invariance → `IsIntegralModularForm` (E1.4); weights → `coefficientWeight` (E1.4). The orientation σ:MString→tmf, 3 clauses: MString → E5.4; tmf → Layers 3–4; E∞ map and criterion → E5.5; not statable at the pins, as the module docstring says.
- Source locators checked against the text (changed or in changed lines): Goerss §1.3 (the ring of modular forms, `goerss-tmf` lines 152–160), §§1.3–1.4 (q-expansion through the Tate curve, lines 185–188), §4.6 (ω^(−10), the pairing and the projective stack away from 6, lines 1021–1032), §3.2 with Remark 3.4 (Landweber, line 555), Theorem 3.6 (line 656), §4.3 (line 853), §4.5 and Theorem 4.13 (lines 933, 980), Theorem 1.2 (line 129); CDvN §4.1, Definition 4.1 (the cubic Hopf algebroid, `cdvn-dss` lines 1553–1570). The earlier "Goerss §3.1" at E1.3 and E1.6 was the moduli of formal groups; §1.3 and §§1.3–1.4 are right.
- Cross-roadmap citations resolved: the 34 rows above, at this head (which contains `main`); BordismFormalGroups, GeneralizedCohomology, ModularCurves, ModularForms and PadicMeasuresIwasawaAlgebras are unchanged by the pull request.
- Dependency check: `depcheck: 112 roadmaps, 506 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. `Suggested.lean` (unchanged by the pull request) elaborates with two `sorry` warnings (lines 52 and 63) and nothing else; its four elaborated types are those of the earlier reviews.
- Record: against the merge base no layer, item, Check or Lean declaration is removed; Layers 1–6 keep ids and subjects; the README carries no section tag at either commit.
- Overlaps: no open pull request changes this README; no id it cites is dropped by one. The ids two pull requests add to one supplier (ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are cited by no line of this folder.
- Filed text: none found.

Overlap check: read BordismFormalGroups, StringOrientation, ChromaticHomotopyTheory; nothing shared.

Source independence: 4 passages compared with 2 sources (changed passages only: the new route sentence of E1.4 and the changed locator clauses of E1.2, E1.3 and E1.6, against Goerss and Carrick–Davies–van Nigtevecht), none shared; largest share Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions, as in the earlier reviews; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3) with the Serre-type duality of Goerss §4.6; Layer 2 realizes Goerss–Hopkins–Miller; Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem (2024); Layer 5 is the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

Scope: mainstream mathematics — algebraic topology; Douglas–Francis–Henriques–Hill, Topological Modular Forms (AMS Surveys 201, 2014) and Bauer (Geometry & Topology Monographs 13, 2008) state the headline targets; Goerss and Carrick–Davies–van Nigtevecht read as arXiv texts; venues as the README and arXiv headers give them, publisher pages not opened; no author is the pull request's author.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made at this head, so the kinds the record file `goals/fingerprint-changes/section-remaining-layers.toml` gives for this folder's sections were not checked.
- DFHH Chapters 6–8 and 12 (locators of E2.1, E2.3, E2.4, E2.5, E2.8): no readable legal copy, as in the earlier reviews; those locators are unchanged.
- The locators into Ando–Blumberg–Gepner–Hopkins–Rezk, Ando–Hopkins–Rezk and Devalapurkar in E5.4–E5.6 lie in text the change moved without altering and were not read again this round.
- The description's tree-wide counts (2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) are outside this folder and were not recomputed.

## Source issues

- **Misprint** in goerss-tmf at §4.6, equation (10), printed page 1005–26: the source says the multiplication pairing takes values in H⁰ of ω^(−10), equal to ℤ; it should be H¹ of ω^(−10), the group the preceding sentence identifies with ℤ; affects nothing.

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
- The Ando–Hopkins–Rezk orientation of Layer 5 is cited to a 2010 preprint on an author's page; the refereed texts beside it are the AMS volume and Ando–Blumberg–Gepner–Hopkins–Rezk (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
