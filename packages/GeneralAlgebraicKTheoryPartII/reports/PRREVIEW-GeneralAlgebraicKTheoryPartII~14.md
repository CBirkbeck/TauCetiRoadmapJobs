# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at 081d5ca)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d8eca89` (0 lines), so this round reads the pull request's title and description against the head. Every sentence they make about this folder agrees with it, and the description now states §6.3's use of BordismFormalGroups F6.4 and of §§4.4, 4.19 and 4.24, which the previous review asked for. No finding. One small correction (the fifteen supplier gaps inherited from `main`) and one format note, none blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

## C01 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 4, 6, 7 and 9, §8.6 and the subsections of `## Exact supplier contracts`. The fifteen tokens were on `main` and this pull request leaves them as they were (it closes six others); the description says so for the two a reader would ask about, the level-three Galois extension and the spectral affineness statement. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier, or in this roadmap when the supplier cannot own it, and cite that section.

## N01 — Untouched text: the README's locators carry line numbers of text extractions

README throughout (for example "(yuan line 58, Theorems A and C, manuscript pp.2–3; …)" in §6.3). "<source id> line N" points into a file readers do not have; each such locator also gives the theorem and the page, so dropping "line N" loses nothing.

## Previous findings

- The previous report (at `d8eca89`) had no finding (R); its other remarks:
- C01 (description omits §6.3's use of F6.4 and §§4.4, 4.19, 4.24) — repaired: the note on §6.3 now ends "§6.3's Needs line gains §4.19, BordismFormalGroups F6.4 and §§4.4 and 4.24 (…), and Layer 6's Dependencies gain F6.4."
- C02 (fifteen inherited supplier gaps) — not repaired: untouched text; C01 above.
- N01 (line numbers of extractions in locators) — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.3, uniqueness over strictly henselian rings (the description's note on §6.3 cites it) | A=𝔽̄_p; A=𝔽_p; A=𝔽̄_p[[u]] with v₁=u, v₂=1 | 𝔽̄_p: Lazard, one class per height. 𝔽_p: height-one twists form ℤ_p^×, not one class. 𝔽̄_p[[u]]: v₁ scales by b^(1−p), u never becomes 1 | both hypotheses needed; statement holds on the instances |
| §6.3, mapping property | n=1, R=E₁=KU_p^∧; R=0 | pairs (f,α) over π₀R/I₁=𝔽_p: Aut(Ĝ_m/𝔽_p)=ℤ_p^×, the Adams operations; R=0: one pair, one map; over π₀R=ℤ_p: no map 𝔽_p→ℤ_p, zero pairs | quotient by I_n is required, as stated |
| §6.3 route, last step (F6.4 with §4.19) | N a homotopy MU_(p)-module; N=R^sh_𝔭, an E_(n+1)-algebra | F6.4 item 1: L_n^fN≃L_nN as a retract of MU_(p)∧N; complex-orientable rings are such modules; so T(n)- and K(n)-local parts vanish together | description's sentence agrees with the route |
| Description: "15 gap declarations become ordinary citations"; title "17" | gap slugs at the merge base minus head | this folder 6 gone, 15 distinct remain (counted at this head); with the other consumers 6+2+4+1+2=15, and 2 stated in ChromaticHomotopyTheory §5.0: 17 | agrees |
| Description: bare "E2" dropped in §§6.3, 8.5 and Dependencies of Layers 6, 8; "E5" merged in §4.31 | the five lines at this head | each reads "EllipticCohomology E2 items 2–3 and 6" once; §4.31: "E5 (…), with its item 1 …, item 2 … and item 3" | agrees |
| Description: ChromaticHomotopyTheory cites this roadmap's "§8.6" for former "§8.8"; §5.0 consumes §1.3 | README's table of former numbers; headings | row "§8.8 ↦ §8.6"; "8.6 Supersingular fixed-point description"; "1.3 Additive and stable Schwede–Shipley comparison" | agrees |
| Description: this roadmap "keeps its own declaration of the affineness statement" and of the level-three Galois extension | tokens at this head | gap:elliptic-spectral-affineness 1 occurrence, gap:elliptic-level-three-galois 2 | agrees |

The rows for untouched statements stand as in the previous review, of `d8eca89`.

No section of the folder changed this round; the citations of the one section the checked text describes were resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | BordismFormalGroups F1.5, F2.1, F6.4 | yes | yes | "1.5 Height and Lazard's classification (F1.5)", "2.1 Complex orientations and their formal laws (F2.1)", "6.4 Johnson–Wilson classes, smashing and fracture (F6.4)", item 1: L_n^fN≃L_nN for homotopy MU_(p)-modules |
| §6.3 | EllipticCohomology E2 items 2–3 and 6 | yes | yes | item 6 is at this head of the pull request ("Extend the realization of item 2 to every finite height") |

- Changed passages: none in the folder (0 lines since `d8eca89`); against the merge base it differs by the 63 lines read before. Outside the folder, `ChromaticHomotopyTheory/Suggested.lean` (a docstring) and `HermitianKTheoryOfPoincareCategories/README.md` changed; both are the pull request's own folders with reviews of their own, and the description's sentences on them were read.
- The pull request's text: title and whole description, as they stand on the pull request, against this head; 9 sentences or table cells that name this folder checked, all agree (rows above).
- Cross-roadmap citations resolved at this head: BordismFormalGroups F1.5, F2.1, F6.4; EllipticCohomology E2 item 6, E3 item 1, E5 items 1–3, E6 item 1; this roadmap's §§1.3, 4.4, 4.19, 4.24, 4.31, 5.5, 8.5, 8.6.
- Seeded sample: no target lies in a changed passage; the fifteen were not reread.
- Record: headings 0 removed, 0 added; ten layers kept with their titles; Lean declarations unchanged.
- Automatic checks: every check of the worker passed. My run agrees on every count except the changes outside the folder, which it reports for the nine other folders this pull request owns (expected). Dependency check, my run: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`.
- Elaboration: `lake env lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else; `Suggested.lean` is unchanged, so the earlier `#check` comparison and one-tactic probe stand. The three names reported as found nowhere (README line 1008) are declared at lines 137, 157 and 175.
- Downstream-use check: not run (incremental).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared beyond what is cited. Formal-group, Brown–Peterson and chromatic localization layers: BordismFormalGroups, cited. Faithful TMF[1/3]→TMF(3): ChromaticHomotopyTheory §5.1, downstream, so the contract stays. No cited id is dropped by an open pull request. Of the open pull requests reported as conflicting in this README, #4186, #4189 and #4349 carry it at their heads exactly as `main` has it (same blob), so they change nothing here once they take `main`; #4628 and #4629 are named in the description, with the rule that whichever merges second takes `main`.

Source independence: changed passages only. 0 passages of prose compared: the folder did not change. Largest share: lmmt, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which the previous review read.

## Not verifiable

- The fifteen seeded targets lie in untouched text and were not reread this round.
- The description's count "of the 33 requests, 10 are not closed" spans all ten folders; only the parts about this folder were recomputed.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it.
