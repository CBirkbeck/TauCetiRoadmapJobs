# Review of GeneralAlgebraicKTheoryPartII (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `66d1f26`. The five rewritten citations (the *Needs* lines of §4.31, §6.3 and §8.5, and the Dependencies of Layers 6 and 8) name EllipticCohomology E5.1 and E2.2–E2.3; I resolved each against EllipticCohomology as this head leaves it, including the edits made to that README since the previous review, and each cites the unit that the merge base cited by layer and item. No finding. There is one small correction and two format notes, all on text this pull request does not touch or only half-touches, none blocking. The only point for the humans is that the source with the largest share of locators could not be read.

## C01 — Untouched text: the README keeps 21 supplier gaps inherited from `main`

They stand in *Needs* lines (for example §4.31, §6.3, §8.5 and §8.6) and under `## Exact supplier contracts`, for instance the eight "What EllipticCohomology must provide" paragraphs. The merge base has the same 21 distinct `gap:` tokens; this change moves none of them, and the rewritten clauses of §6.3, §8.5 and the two Dependencies paragraphs keep `gap:all-height-morava-realization` where it was. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier (or in this roadmap, when the supplier cannot own it) and cite that section.

## N01 — The same EllipticCohomology units are cited in two forms

The changed lines say "E5.1" and "E2.2–E2.3". Untouched citations of the same units keep the older forms: §4.32's *Needs* (line 1100) and the scope paragraph (line 2265) cite the J-homomorphism by layer, and the EllipticCohomology contract (line 2454) says "E2 items 2–3". All resolve (E2.2 and E2.3 still open with the list markers "2." and "3."), but a reader may take them for different units; one form throughout would help.

## N02 — Untouched text: locators carry line numbers of text extractions

136 lines of the README have locators of the form "<source id> line N", for example in §4.31 "(thom line 400, §3, Definition 3.1, …; akq line 186, §2.1, pp.5–6, …)". These point into files a reader does not hold. Each such locator also gives a theorem, section or page, so dropping "line N" loses nothing.

## Verified sound

Previous findings: the previous review of this folder (at 233ef48) had no finding. Its small correction (inherited gaps) and its two format notes are not repaired; the folder is unchanged since that head and the text concerned is untouched or outside the changed clauses. They are C01, N01 and N02 above.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.31 *Needs* → EllipticCohomology E5.1 (J-homomorphism bo→bgl₁(S)) | Möbius class at p=2 | π₁BO=ℤ/2→π₁BGL₁S=π₀GL₁S={±1}: generator ↦ −1 = 1−2; Thom over S¹ with monodromy −1 has π₀=ℤ/(1−(−1))=ℤ/2 | E5.1 constructs exactly this map; agrees with HF₂ |
| §4.31 statement (p-complete) | p=2, 3 | 1−p: −1, −2∈ℤ₃^×; π₀ Thom = ℤ_p/(1−(1−p)) = ℤ_p/p = 𝔽_p; on Ω²S³⟨4⟩, π₁=π₃S³⟨4⟩=0 so π₀=ℤ_p | agrees with thom Theorems 5.1, 5.7 |
| §4.31 Check on S³⟨4⟩ | targets K(ℤ,3), K(ℤ_p,3) | fiber: π₃=ker(id)=0, π₂=coker(ℤ→ℤ)=0, π₄=π₄S³=ℤ/2; with ℤ_p: π₂=coker(ℤ→ℤ_p)=ℤ_p/ℤ≠0 | Check true |
| §6.3 *Needs* → E2.2–E2.3 | h=1, k=𝔽_p; h=2; n=3 | E2.2: π₀=W(k)[[u₁,…,u_(h−1)]] gives ℤ_p and ℤ_p[[u₁]]; n=3 is outside h∈{1,2}, covered by the inherited gap in the same clause | same content as merge base "Layer 2 items 2–3" |
| §6.3 statement | n=1, 2 | yuan Theorem A: perfect k, height n≥1, L_T(n+1)K(E_n)≠0; README states the same hypotheses; n=1: T(2) | matches source |
| §8.5 *Needs* → E2.2–E2.3 | H=1; p=2, 3 supersingular | H=1: transfer = identity, surjective; \|GL₂(𝔽₃)\|=(9−1)(9−3)=48; G₂₄: 12·2=24; height 2 inside E2.2, other heights via inherited gap | meaning unchanged |
| Layers 6, 8 Dependencies | union of section needs | both list E2.2–E2.3 exactly as §6.3 and §8.5 do; Layer 6's "RefinedTraceMethods §6.1 (Spherical lifts of perfect δ-rings)" is the bold-labelled unit inside that section | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.31 | EllipticCohomology E5.1 | yes, "5.1 MString, units and the J-homomorphism (E5.1)" | yes | bo→bgl₁(S) whose infinite loop map classifies the universal stable spherical fibration; gl₁, bgl₁, E∞ Thom spectra |
| §4.31 | EllipticCohomology Layer 5 | yes | partly | units and Thom spectra in E5.1; the module-colimit interface is the three inherited gaps named in the same line |
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes | yes | Layers 3–7 present on main |
| §4.31 | BordismFormalGroups F6.1 | yes, "6.1 Spectral Bousfield localization (F6.1)" | yes | |
| §6.3 | EllipticCohomology E2.2–E2.3 | yes, "2.2 Morava E realizations at heights one and two", "2.3 Adams condition and Goerss–Hopkins obstruction theory" | heights 1–2 | all heights: inherited gap in the same clause, as on main |
| §6.3 | EllipticCohomology Layer 2 | yes | yes | |
| §6.3 | RefinedTraceMethods §2.3, §2.9 | yes | yes | "Postnikov bounds and the Tate fixpoint lemma"; "TC, its fiber formula and arithmetic completion" |
| §6.3 | KTheoryFiniteLocalFields §§1.6, 6.5a | yes | partly | spectral étale descent and strict henselian detection are inherited gaps in the same line |
| §6.3 | AInfCohomology §AI.7.2 | yes | yes | circle Tate construction and (X^t𝕋)^∧_p≃(X^tC_p)^h(𝕋/C_p) on bounded-below circle spectra |
| §8.5 | RefinedTraceMethods §4.10 | yes, "K-theory as tensor unit and the Dennis trace" | yes | |
| §8.5 | GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | §7.7 "Transfer maps and the projection formula" |
| §8.5 | EllipticCohomology E2.2–E2.3, Layer 2 | yes | height 2 | other heights via the inherited gap |
| Layers 6, 8 Dependencies | EllipticCohomology E2.2–E2.3 | yes | as above | |

- Source locators checked against the text: 4 (thom Theorem 5.1 at thom line 768 and Theorem 5.7 at thom line 847; yuan Theorem A at yuan line 58; cmnn20 Theorem B.2 at cmnn20 line 1651). None of the fifteen seeded targets lies in a changed or affected passage.
- Cross-roadmap citations resolved at this head: 13 rows above. At the merge base, items "2." and "3." of EllipticCohomology Layer 2 are the texts now under the headings E2.2 and E2.3, and the J-homomorphism sentence of its Layer 5 is now in E5.1. The edits to EllipticCohomology since the previous review (the duality paragraph moved to E1.4, two Goerss locators, the BString Checks moved into E5.1) touch none of the three cited units' statements.
- Record: no heading of this folder is removed, added or retitled; `Suggested.lean` is unchanged (13 declarations, none removed, added or restated).
- Automatic checks: all passed; the bare `import Mathlib` is a note of form only.
- Dependency check, my run, output: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/Suggested.lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else. The file is unchanged since the merge base, so no `#check` comparison or one-tactic probe was repeated.
- The pull request's text: its general sentence on citations ("Citations elsewhere that name a single section's title or object now name that section") covers this folder's five lines; "against `main` it changes 87 READMEs" agrees with this head (87 files, all READMEs). Nothing in it is contradicted by this folder.
- Downstream-use check: not run (a review of a change).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared. The change adds no object; the Morava E realizations and the J-homomorphism stay with EllipticCohomology (E2.2–E2.3, E5.1). No id this README cites is dropped by an open pull request. One other open pull request (the one closing declared supplier gaps of the topology roadmaps) rewrites the same lines and a trial merge of the two heads conflicts in this README; the description already fixes the rule (no fixed order, whichever merges second is rebased onto the first) and names the clash of the EllipticCohomology units, so no remark.

Source independence: changed passages only; 5 changed citation clauses and the statements of §4.31, §6.3 and §8.5 compared with 3 sources (thom, yuan, cmnn20), none shared beyond forced notation; largest share lmmt, about 92 of 197 locators, not readable (settled as uncertified); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are published results: the purity theorem and Theorem A of Land–Mathew–Meier–Tamme (2024), redshift for Lubin–Tate theories by Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent and vanishing theorems of Clausen–Mathew–Naumann–Noel (2020, 2024). Rests on the README overview and on yuan and cmnn20 as read.

## Not verifiable

- lmmt, the source with the largest share of the README's locators, is cited by locator only (settled as uncertified).
- The fifteen seeded targets lie in untouched text the change does not affect, so they were not reread.
- The description's tree-wide counts of unresolved citations and cycles span every folder of the pull request and were not recomputed.

Automatic checks set aside as false positives: the citation resolver listed three Lean names of the James paragraph of Layer 4 (existence of a CW structure, and the weak and the homotopy equivalence of the James map) as found nowhere; they are this roadmap's own theorems, declared in `Suggested.lean` in its James reduced product namespace.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (about 92 of 197) and is cited by locator only (settled as uncertified), so wording and arrangement could not be compared with it.
