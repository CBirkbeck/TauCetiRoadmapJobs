# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at c60dbbb)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cfadc92`, so this round read the pull request's title and whole description against the head and re-resolved the supplier sections that the folder's three rewritten citations name; AdicCoefficientsAndComparisons §§L2.4 and L2.5 state the same things as before and still give what §§0.3 and 1.1 use. There are no findings; three small corrections, two carried on untouched text and one on a sentence of the description that this folder does not yet satisfy; none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts still carry eleven supplier gaps inherited from main

Sections 0.2, 0.3, 1.1 and later ones rest on statements no supplier section states yet, written as "What <Supplier> must provide (gap:…)": gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory); gap:quasi-excellent-direct-images (EtaleCohomologyFoundations). The two *Needs:* lines this pull request edits still lean on two of them ("with the valuation-upper-shriek contract"), exactly as on main.

The repair would state each one in its supplier as a new section at the end of the layer the contract names (SchemeAndStackFoundations after §2.21, AdicSpacesPartIII R2, AdicSpacesPartV RZ.1 and RZ.2, PadicHodgeTheory Layer 2, EtaleCohomologyFoundations F) and cite it by its id, or state it here if it is special to this roadmap. The gaps predate the change, so this does not block.

## C02 — Untouched text: 145 source locators end with a line number of a text extraction that no reader can resolve

Examples: "AC line 5504" in §0.3, "Z line 831" in §1.1, "SW line 3295" in the scope paragraph (a sentence this pull request edited, in a clause it did not write). A reader holding the arXiv or published text has no such line numbers. Each stands beside the theorem number and printed page, which locate the statement on their own, so deleting the "<key> line N" parts loses nothing.

## C03 — The description says that citations naming a single section now name it by id; one citation in this folder still names two sections by slug, and the description has no entry for this roadmap

The description's opening paragraph reads "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". The description, read in full at this head, has no entry and no sentence for ClassicalAdicEtaleCohomologyPartII outside the generated merge-order block. Three citations of the folder follow the sentence (the *Needs:* lines of §§0.3 and 1.1 and the scope paragraph now read "AdicCoefficientsAndComparisons §§L2.4, L2.5"). The paragraph after the SchemeAndStackFoundations contracts (line 1306) does not: it still reads "AdicCoefficientsAndComparisons L2/fp-compactification-limit (`fpCompactificationLimit`) and L2/fp-strict-cofiltered (`fpStrictCofiltered`)". The slugs still stand in the supplier's headings of §§L2.4 and L2.5, so the citation resolves and nothing in the README is false; a reader of the description would expect the ids.

The smallest change is in the README: "AdicCoefficientsAndComparisons §§L2.4, L2.5 (`fpStrictCofiltered`)"; `fpCompactificationLimit` is a target name §L2.4 proposes and no Lean file declares, so it is better dropped or called proposed. Otherwise the description would add the entry: "ClassicalAdicEtaleCohomologyPartII: no layer is divided; three citations of AdicCoefficientsAndComparisons name §§L2.4 and L2.5, and the contract paragraph keeps the slugs."

## Previous findings

- none: the review of `cfadc92` accepted with no finding (no R-numbered point). Its small corrections C01, C02 and C03 stand unrepaired, the folder and the description's sentences on it being unchanged, and are C01, C02 and C03 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| AdicCoefficientsAndComparisons §L2.5, equaliser clause, cited by §§0.3, 1.1 and the scope paragraph | u=v; B=C=Y⊔Y over a point Y, u=id, v=fold onto the first copy | u=v: E=B×_{C×C}C=B. Fold: (u,v) sends b₁↦(1,1), b₂↦(2,1); diagonal {(1,1),(2,2)}; E={b₁}, closed in B, contains the interior | strict equaliser, as stated | none |
| AdicCoefficientsAndComparisons §L2.4, cited by the same lines | Spec(O_C/pⁿ⁺¹) as a directed limit of noetherian affines, n=0; constant system | hypotheses met (affine transitions, least index, qcqs; X₀→Y₀ separated f.p.); constant system: colimit is Comp_fp itself, the functor the identity | states what §§0.3, 1.1 use | none |

The rows for the roadmap's own statements stand as in the previous review, of `cfadc92`: the diff since then changes none.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | SchemeAndStackFoundations §§2.18–2.21 | yes | on its stated bases | the valuation-quotient case is the inherited gap:valuation-upper-shriek (C01) |
| §0.3 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head | yes | statements unchanged since `cfadc92`; the supplier's change since is in L2.11 |
| §0.3 | EnhancedDerivedSheaves §§0.1–0.4, E1.1–E1.5 | yes | yes | supplier's change since `cfadc92` is in Layer E5 only |
| §1.1 | SchemeAndStackFoundations §§2.18–2.21 | yes | on its stated bases | valuation-base cases are the inherited contracts (C01) |
| §1.1 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head | yes | as above |
| §1.1 | AdicSpacesPartIII §§R2.2–R2.8 | yes | yes | README unchanged since `cfadc92` |
| §1.1 | DerivedModuleAlgebra §§1.1–1.8 | yes | yes | README unchanged since `cfadc92` |

- Change since `cfadc92`: 0 lines in the folder. Against the merge base `72435ad`: 3 lines replaced, citations only; no heading, layer or Lean declaration removed, added or restated; all 7 layers keep id and title.
- Suppliers this README cites whose READMEs changed since `cfadc92`: AdicCoefficientsAndComparisons (L2.11 opening and one clause; §§L2.4, L2.5 intact), EnhancedDerivedSheaves (new §E5:abstract.6 and Layer E5 lines), PadicHodgeTheory (new §4.7, Layer 4 Dependencies, two contract subsections, a reference; §§2.1–2.7 headings and text stand).
- Cross-roadmap citations resolved: the 7 rows above, headings opened at this head. Source locators: none lies in a changed passage; the seeded sample (§§0.2, 0.5, 1.6, 2.2, 2.8, 2.9, 3.1, 3.4, 3.5, 3.7, 3.10, 4.1, 4.2, 5.1, 5.6) falls wholly in untouched text and was not re-read.
- Pull-request text: title and the whole description read against this head. "against `main` it changes 88 READMEs" agrees with the diff against the merge base (88 READMEs, 11 Lean files). No layer of this roadmap is divided and the description claims none; its general sentence on citations covers the folder's three rewrites, with the one exception of C03.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 32 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at the headline (line 89), no error; the file is unchanged and its 8 elaborated types lost no binder.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; rigid étale sites and coefficients are owned by ClassicalAdicEtaleCohomology §§1.1–1.4, the one-block semistable chart and tower by AInfCohomology §§AI.6.1–AI.6.2 (§3.1 here extends it to products), rigid Zariski geometry and resolution by AdicSpacesPartV RZ.0–RZ.5; nothing shared has two owners. No cited id is dropped by an open pull request; the conflict of this pull request with the open revision of PadicHodgeTheory lies in that roadmap's README, not in this folder, and the description states it.
- Source independence: changed passages only; none changed since `cfadc92`, and the 3 citation clauses changed against main carry section ids only, compared with 2 sources (AC §5.5; Z §§2.1, 2.4), none shared; largest share Z, 65 of the 145 line-tagged locators; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

## Not verifiable

- H (Heuer 2025) is settled as uncertified; none of its locators lies in a changed passage.

## Source issues

- none

## For the human reviewers

- none
