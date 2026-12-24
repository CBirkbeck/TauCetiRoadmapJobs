# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `7bbc75a`. No finding: the two new supplier citations (Gabber's finiteness theorem for §7.2, the big smooth étale site for §7.7) arrived with the merge of `main`, exist where cited and state what is used, and the pull request's own change to this folder, eight lines of citations and dropped line numbers, is correct. There are three small corrections and no format note, none blocking: one sentence of the References that the last dropped line numbers leave without an object, and two on text that is `main`'s (ten inherited supplier gaps; three citation lists the tools may misread). Nothing is left for a human to decide.

## C01 — The References still explain line locators, and the README no longer has any

The opening of the References (line 1366) says "Line locators refer to the source-service extraction for the specified version; H uses the published PDF's text extraction and page numbering." At the merge base the README had five such locators (SW line 3295 in Scope and ownership; Z lines 507, 635, 755 and 475 in the SchemeAndStackFoundations contract); this pull request drops them, and the head has none (counted: 0). A reader now looks for locators that are not there.

Deleting the sentence from "Line locators" on, or keeping only that H is cited by the published page numbers, makes the paragraph true.

## C02 — Untouched text: the supplier contracts (README, "Exact supplier contracts", lines 1224–1334) still carry ten supplier gaps inherited from main

Sections 0.2, 0.3, 1.1 and later ones rest on statements that no supplier section states, written as "What <Supplier> must provide (gap:…)": gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory). The eleventh of the previous review, gap:quasi-excellent-direct-images, is closed on `main` by the citation of EtaleDualityAndPerverseSheavesPartII §4.2.

The repair, for a separate pull request, would state each one in its supplier as a new section at the end of the layer the contract names and cite it by its id, or state it here if it is special to this roadmap.

## C03 — Untouched text: three lists of another roadmap's sections (README lines 494, 1110 and 1170) are written so that the repository's tools may drop ids from them

In the Dependencies paragraph at line 494, "AInfCohomology §AI.0:integral.1, AI.1 and §AI.4.1" lists `AI.1` after a singular sign; in the *Needs:* line of §7.4 (line 1110), "AdicSpacesPartV RZ.5 (rigid resolution), RZ.2, RZ.4 and RZ.0", and in Layer 7's Dependencies (line 1170), "AdicSpacesPartV RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5", list ids after a bare name. The tools that build the merge order from these lines keep the first id and are not sure of the others; they drop one whenever this roadmap has, or later gains, a section of that number. No section here is numbered `AI.1` or `RZ.n` today, so no supplier edge is lost at this head. All three lists are at the merge base as they are here.

For a separate pull request: "AInfCohomology §§AI.0:integral.1, AI.1 and AI.4.1"; "AdicSpacesPartV §§RZ.5 (rigid resolution), RZ.2, RZ.4 and RZ.0"; "AdicSpacesPartV §§RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5".

## Previous findings

- none: the review of `7bbc75a` accepted with no finding (no R-numbered point). Its small corrections: C01 (eleven inherited gaps) partly repaired, ten remain, C02 above; C02 (54 line numbers of an extraction, and the description's sentence) repaired, 0 remain and the description's sentence is gone; the sentence explaining them stays, C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| EtaleDualityAndPerverseSheavesPartII §4.2 as §7.2 uses it (finite-type f over Spec A, ℤ/n) | A=K algebraically closed, f: 𝔾_m→Spec K; control: 𝔸¹ over 𝔽̄_p with ℤ/p | Rf_*ℤ/n: ℤ/n in degree 0, ℤ/n(−1) in degree 1, 0 above; control H¹(𝔸¹,ℤ/p)=k[x]/(Fr−1)k[x], infinite | bounded constructible; n invertible is needed and holds, char K=0 | none |
| §7.7 on the big smooth étale site of AdicSpacesPartIV §R4.4a | Z=Spa K, m=0 and 1, Y=𝔾_m | R⁰g_*ℤ/n constant ℤ/n, R¹=0; H¹(Z×Y)=ℤ/n(−1)≠0=H¹(Z) | sheaf statement holds; the README's caution (not equality of groups) is the right one | none |
| §§0.3, 1.1 citing AdicCoefficientsAndComparisons §§L2.4, L2.5 (the pull request's own lines) | headings at this head | L2.4 "Finitely presented compactifications over a limit", L2.5 "Strict cofilteredness of finitely presented compactifications" | the former names L2/fp-compactification-limit, L2/fp-strict-cofiltered are these sections' tags | none |

The rows for the roadmap's other statements stand as in the previous review, of `7bbc75a`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2 | EtaleDualityAndPerverseSheavesPartII §4.2 | yes, on main, "4.2 Gabber's finiteness theorem" | yes: X noetherian quasi-excellent, f of finite type, n invertible on X, Rf_* preserves D^b_c | covers Spec A, A affinoid over K of characteristic zero; its *Needs:* name no section of this roadmap |
| §7.7 | AdicSpacesPartIV §R4.4a | yes, on main, "R4.4a the big smooth étale site" | yes: smooth X-spaces, étale jointly surjective coverings, small site continuous and cocontinuous; X=Spa(K,K°) named | sheaves valued in universe u+1, as the contract paragraph says |
| §7.2 | RigidAnalyticGeometry §§1.1–1.2 | yes, on main, "1.1 Presentations and complete topology", "1.2 Normalisation, points and dimension" | yes: §1.2 proves affinoid algebras excellent in every characteristic, with open regular locus | unchanged since `7bbc75a`; same text at this head |
| §7.2 | ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.8 | yes, on main, "7.5 Strong non-embedded resolution", "7.8 Field and affinoid specializations" | yes: §7.8 resolves Spec A and finite-type A-schemes, A generically reduced K-affinoid, char K = 0, isomorphic over the regular locus | §7.5 is for generically reduced noetherian quasi-excellent ℚ-schemes; unchanged since `7bbc75a` |
| §7.2 | ClassicalAdicEtaleCohomology §§2.5, 8.2 and 11.1 | yes, on main, "2.5 Relative and constant-coefficient comparison", "8.2 Universal compactifications and proper algebraic comparison", "11.1 Nonproper algebraic comparison and finiteness" | yes: affinoid Spec A–Spa A comparison for torsion sheaves (2.5), proper algebraic comparison (8.2), relative purity and the normal-crossings open comparison (11.1) | 11.1 needs n prime to char k, met in characteristic zero; unchanged since `7bbc75a` |
| §7.2 | AdicSpacesPartIII §§R3.1–R3.8 | yes, at this head (the pull request's own folder) and on main, eight headings R3.1–R3.8 | yes: coherent sheaves and Kiehl (R3.1–R3.3), differentials and proper mapping (R3.6), proper GAGA (R3.7), finite locally free traces (R3.8) | the range also takes in R3.4–R3.5, not used by the statement; unchanged since `7bbc75a` |
| §7.2 | AdicSpacesPartV RZ.1 | yes, on main, "Layer 1 (RZ.1): Normalization, global components and connected complements" | yes for normalization (1.1), irreducible components (1.4) and Riemann extension (1.7); the finite-branched-covers statement is not there | that statement is one of the inherited supplier gaps of C02; unchanged since `7bbc75a` |
| §7.2 | EtaleCohomologyFoundations §§G.1–G.3 and F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2 | yes, on main, all ten headings | yes: scheme compactification and Nagata over a qcqs base (G.1–G.3), finite and constructible étale module sheaves (F.0.1) | F.0.2–F.0.A2 (fundamental groups, twists, topological invariance) are wider than the stated use; unchanged since `7bbc75a` |
| §7.7 | ClassicalAdicEtaleCohomology §§1.1–1.4 | yes, on main, "1.1 Module sheaves and derived direct images" to "1.4 Finite local systems, constructibility and twists" | yes: module sheaves and derived direct images, the étale–pro-étale comparison, finite local systems | unchanged since `7bbc75a` |
| §0.3 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head (the pull request's own folder) | yes | as in the previous review |
| §1.1 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head | yes | as in the previous review |

- Change since `7bbc75a`: 61 lines in the folder (README 60, `metadata.toml` 1), none of them the pull request's own: against the merge base `b25317f` the folder differs by 8 lines (lines 94, 174, 1198, 1310), unchanged since `7bbc75a`; the rest is `main`'s text brought by the merge (the two citations, the contract paragraphs for AdicSpacesPartIV and EtaleDualityAndPerverseSheavesPartII, 49 dropped line numbers, `core = true`).
- Source locators checked against the text: 1 (Han Proposition 4.2, printed pp.19–20, Han lines 801–816: finite-type morphism of quasi-excellent Noetherian schemes, Λ Noetherian killed by an integer invertible on the target; the contract's "case of ℤ/n coefficients" is right). The seeded sample falls in the changed passages only at the *Needs:* line of §7.2, checked by this locator and the table above; §7.3 is unchanged.
- Cross-roadmap citations resolved: 11 (the table above), on main at `14af52f` and at this head.
- Library declarations: none new; `Suggested.lean` is unchanged since `7bbc75a` and its 8 elaborated types lost no binder.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 110 roadmaps, 514 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The check of citation signs reports the three lists of C03.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, no error.
- Pull-request text: title and description read against this head. The folder has no entry of its own; "In the other changed READMEs only citations change, or names and numbers that belong to one" covers its eight lines (two section citations in four places, the name `fpCompactificationLimit`, five line numbers). "91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with the diff against the merge base (91, 15, one other file). No layer removed, retitled or added (7 layers at the merge base and here). `core = true` is set in `metadata.toml`.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; rigid étale sites and coefficients are owned by ClassicalAdicEtaleCohomology §§1.1–1.4, the one-block semistable chart and tower by AInfCohomology §§AI.6.1–AI.6.2 (§3.1 here extends it to products), rigid Zariski geometry and resolution by AdicSpacesPartV RZ.0–RZ.5; nothing shared has two owners. No other open pull request changes this roadmap and no cited id is dropped by one. The overlaps the tools list concern other folders of this pull request (ReductiveGroups §3A.8 and SchemeAndStackFoundations §§0.32–0.34, each added by other open pull requests too: the second to merge renumbers its addition and its citations).
- Filed text: none found.

Source independence: changed passages only; 1 passage compared with 1 source (the contract paragraph for Gabber's theorem against Han Proposition 4.2), none shared beyond the hypotheses the mathematics forces; largest share Z; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

Scope: mainstream mathematics — arithmetic geometry; the duality headlines are Zavyalov, Annals of Mathematics 201 (2025), 647–773 (journal page read); base change is Bhatt–Hansen, read as arXiv:2101.09759v2, journal not verified; no cited author is the pull request's author; rests on ClassicalAdicEtaleCohomology on main.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives for this roadmap were not checked.
- H (Heuer 2025) is settled as uncertified; its venue and the locator of §7.7 were not read. Heuer21, which AdicSpacesPartIV §R4.4a cites for the site, was not read either.
- The journal of BH was not verified: its arXiv page carries no journal reference.

## Source issues

- none

## For the human reviewers

- none
