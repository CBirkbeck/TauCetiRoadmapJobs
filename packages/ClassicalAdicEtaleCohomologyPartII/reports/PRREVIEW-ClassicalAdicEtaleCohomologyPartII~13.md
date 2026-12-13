# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The folder is the same as at the head the previous review read; the change rewrites three citations of AdicCoefficientsAndComparisons (the *Needs:* lines of §§0.3 and 1.1 and the scope paragraph) from slugs to §§L2.4, L2.5. I re-resolved those citations at this head, where the supplier's Layer L2 changed again from §L2.8 on: §§L2.4 and L2.5 are untouched, are the two sections the slugs named, and state what §§0.3 and 1.1 use. No layer, item or Lean declaration is removed. There are no findings; two small corrections and one format note, all on text the change did not write, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts still carry eleven supplier gaps inherited from main

Sections 0.2, 0.3, 1.1 and later ones rest on statements no supplier section states yet, written as "What <Supplier> must provide (gap:…)": gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII, lines 1224–1234); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV, lines 1282–1284); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations, lines 1300–1304); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory, lines 1328–1330); gap:quasi-excellent-direct-images (EtaleCohomologyFoundations, line 1354). The two *Needs:* lines this change edits still lean on two of them ("with the valuation-upper-shriek contract"), exactly as on main.

The repair would state each one in its supplier as a new section at the end of the layer the contract names (SchemeAndStackFoundations after §2.21, AdicSpacesPartIII R2, AdicSpacesPartV RZ.1 and RZ.2, PadicHodgeTheory Layer 2, EtaleCohomologyFoundations F) and cite it by its id, or state it here if it is special to this roadmap. The gaps predate the change, so this does not block.

## C02 — Untouched text: 145 source locators end with a line number of a text extraction that no reader can resolve

Examples: "AC line 5504" in §0.3, "Z line 831" in §1.1, "SW line 3295" in the scope paragraph (a sentence the change edited, in a clause it did not write). By source: Z 65, BH 35, Han 22, AC 12, FQ 4, H 3, PS 2, SW 1, U 1. A reader holding the arXiv or published text has no such line numbers. Each stands beside the theorem number and printed page, which locate the statement on their own, so deleting the "<key> line N" parts loses nothing.

## N01 — Untouched text: the paragraph after the SchemeAndStackFoundations contracts (line 1306) still cites the two supplier sections by slug

The three citations the change rewrote read "AdicCoefficientsAndComparisons §§L2.4, L2.5"; line 1306 still reads "L2/fp-compactification-limit (`fpCompactificationLimit`) and L2/fp-strict-cofiltered (`fpStrictCofiltered`)". The slugs still stand in the supplier's headings, so the citation resolves; `fpCompactificationLimit` is a proposed target name of §L2.4 only (the supplier's Lean file declares `fpStrictCofiltered` alone). One uniform wording would be "AdicCoefficientsAndComparisons §§L2.4, L2.5 (`fpStrictCofiltered`)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 almost coherent proper duality (sample; *Needs:* changed) | n=0, f=id, A=B=O_Cᵃ/p; n=1 over O_C/p² | n=0: both sides O_Cᵃ/p in degree 0, 1↦1. n=1: resolution …→R→R by p; Hom into O_C/p has zero differentials, so Extⁱ=O_C/p, H¹=O_Cᵃ/p | Check true | none |
| §0.3 other Checks and locator | smooth curve; split two-point cover; AC §5.5 | Ω¹[1]: H⁻¹=Ω¹. Counit B⊕B→B is the sum, (1,0)↦1. AC Def 5.5.2 and Thm 5.5.5 p.129, Lemma 5.5.6 (F∈D⁻_acoh, G∈D⁺_aqc) p.130, Thm 5.5.7 p.130 | locator and hypotheses agree | none |
| §1.1 formal dualizing complexes (*Needs:* changed) | Spf O_K, d=0; Spf O_K⟨T₁,T₂⟩, d=2 | d=0: ω•=O_K, amplitude [0,0]. d=2: generator dT₁∧dT₂ in degree −2. Z Def 2.4.1, Warning 2.4.2, Thm 2.4.4(1)–(3) p.19, Cor 2.4.5 (flatness) | locator agrees | none |
| Supplier §L2.4 as used by §§0.3, 1.1 | Spec(O_C/pⁿ⁺¹) as limit of noetherian affines | hypotheses: directed, least index, qcqs, affine transitions, X₀→Y₀ separated f.p.; conclusion an equivalence; same as Z Lemma 2.1.4 p.10 | states what is used | none |
| Supplier §L2.5 as used by §§0.3, 1.1 | u=v; B=C=Y⊔Y, identity and fold | u=v: E=B. Fold: E=first copy, containing the interior Y, so E→B strict. Three clauses equal Z Cor 2.1.5(1)–(3) p.11, any qcqs base | states what is used | none |
| §3.7 headline `monomial_root_duality` (Lean, unchanged) | m=0; n=0 | m=0: τ=id, pairing is multiplication, Ext^k(A,A)=0 for k≥1. n=0: A=𝔽_p, positive-exponent monomials vanish on both sides | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | SchemeAndStackFoundations §§2.18–2.21 | yes | on its stated bases | the valuation-quotient case is the inherited gap:valuation-upper-shriek (C01) |
| §0.3 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head (headings at lines 1026 and 1050); on main the same sections carry the slugs only | yes | ids given by this same pull request; its later change to L2.10–L2.11 does not touch them |
| §0.3 | EnhancedDerivedSheaves §§0.1–0.4, E1.1–E1.5 | yes | yes | unchanged item |
| §1.1 | SchemeAndStackFoundations §§2.18–2.21 | yes | on its stated bases | valuation-base cases are the inherited contracts (C01) |
| §1.1 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head | yes | as above |
| §1.1 | AdicSpacesPartIII §§R2.2–R2.8 | yes | yes | unchanged item |
| §1.1 | DerivedModuleAlgebra §§1.1–1.8 | yes | yes | unchanged item |

- Previous review: accepted with no finding, so there is none to check for repair; its two small corrections and its format note stand unrepaired in untouched text and are C01, C02 and N01 above.
- Merge base against head: 3 lines replaced, citations only; no heading removed or added, no Lean declaration removed, added or restated.
- Source locators checked against the text: 10 (AC Def 5.5.2, Thm 5.5.5, Lemma 5.5.6, Thm 5.5.7; Z Def 2.4.1, Warning 2.4.2, Thm 2.4.4, Cor 2.4.5; Z Lemma 2.1.4 and Cor 2.1.5 behind §§L2.4–L2.5), all correct. Of the seeded sample only §0.3 lies in the change; the others (§§0.2, 1.6, 2.2, 2.4, 2.8, 3.4, 3.5, 3.10, 4.2, 4.6, 5.1, 5.6, 5.9, 7.7) are untouched and unaffected and were not re-read.
- Cross-roadmap citations resolved: the 7 rows above. The one other open pull request that changes this folder merges with this head without conflict in it.
- Pull-request text: the description's sentence that citations naming a single section now name it covers this folder's three rewrites; nothing in it is contradicted by this folder.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` (the headline), no error; the file is unchanged and the elaborated types of its 8 declarations lost no binder.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; rigid étale sites and coefficients are owned by ClassicalAdicEtaleCohomology §§1.1–1.4, the one-block semistable chart and tower by AInfCohomology §§AI.6.1–AI.6.2 (§3.1 here extends it to products), rigid Zariski geometry and resolution by AdicSpacesPartV RZ.0–RZ.5; the change moves no ownership.
- Source independence: changed passages only; 3 changed citation clauses compared with 2 sources (AC §5.5; Z §§2.1, 2.4), none shared (the clauses carry section ids only); largest share Z, 65 of the 145 line-tagged locators; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

## Not verifiable

- none in the changed passages. H (Heuer 2025) is settled as uncertified; none of its locators lies in the change.

## Source issues

- **Misprint** in AC at Theorem 5.5.5, p. 129: the source writes the pushforward Rf_* from the almost category of Y to that of X; it should go from X to Y, as its next sentence says; affects nothing.
- **Misprint** in AC at Lemma 5.5.6, p. 130: the source says the comparison is an isomorphism in the almost derived category of X; both sides are complexes on Y, as its proof says; affects nothing.
- **Misprint** in Z at Theorem 2.2.3, p. 11: the source defines the upper-shriek pseudofunctor on separated finitely presented R-schemes; the section fixes the base S, so it should read S-schemes; affects nothing.

## For the human reviewers

- none
