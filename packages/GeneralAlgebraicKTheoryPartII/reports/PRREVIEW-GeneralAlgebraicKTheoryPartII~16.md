# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `081d5ca`: fourteen Needs lines now cite EllipticCohomology by "Layer N" where they said "EN", the form `main` took when it was merged into the branch. Every rewritten citation names the same layer and item as before and each resolves at this head; no statement, hypothesis or Lean declaration changed. No finding. Two small corrections (the fifteen supplier gaps inherited from `main`; one sentence of the description that still quotes the old wording) and one format note, none blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

## C01 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 4, 6, 7 and 9, §8.6 and the subsections of `## Exact supplier contracts`. The fifteen tokens were on `main` and this pull request leaves them as they were (it closes six others); the description says so for the two a reader would ask about, the level-three Galois extension and the spectral affineness statement. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier, or in this roadmap when the supplier cannot own it, and cite that section.

## C02 — The description quotes an entry of two Needs lines in wording they no longer have

The note on §6.3 says: "In §§6.3 and 8.5 and in the Dependencies of Layers 6 and 8, a bare "EllipticCohomology E2" entry beside "EllipticCohomology E2 items 2–3 and 6" is dropped". That holds for the two Dependencies lines (README lines 1739 and 2106). In the Needs lines of §6.3 and §8.5 (lines 1662 and 2080) the kept entry now reads "EllipticCohomology Layer 2 items 2–3 and 6", and the entry dropped, as `main` has it, is "EllipticCohomology Layer 2, with the all-height extension in the supplier contract". A reader who searches §6.3 for the quoted words finds them only in the Dependencies. The same holds for "the bare "EllipticCohomology E5" entry" of §4.31, which is "EllipticCohomology Layer 5, with the module-colimit extension in the supplier contract" on `main`. It would be enough to write "a bare entry for the whole of EllipticCohomology's Layer 2 (E2) beside the entry for its items 2–3 and 6 is dropped, and in §4.31 the bare entry for Layer 5 (E5) is merged into the specific one".

## N01 — Untouched text: the README's locators carry line numbers of text extractions

README throughout, 136 lines (for example "(bsy line 389, Proposition 2.2, p.10; …)" in §6.1a). "<source id> line N" points into a file readers do not have; each such locator also gives the theorem and the page, so dropping "line N" loses nothing.

## Previous findings

- The previous report (at `081d5ca`) had no finding (R); its other remarks:
- C01 (fifteen inherited supplier gaps) — not repaired: untouched text, fifteen distinct tokens at this head; C01 above.
- N01 (line numbers of extractions in locators) — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| EllipticCohomology Layer 2 item 6, mapping spaces between Morava E-theories of one height (cited by the changed Needs lines of §§4.26, 4.27, 4.29, 6.1a, 6.2, 6.3, 8.4, 8.5) | h=1, (𝔽_p, Ĝ_m), E=KU_p^∧; source of height 2, target of height 1; h=1 with k=𝔽_p→𝔽_(p²) | End of (𝔽_p,Ĝ_m): ℤ_p^×, the Adams operations ψ^a, discrete. L_K(1)E₂→E₁ exists while FG_p has no morphism across heights: excluded by "same height". Field maps 𝔽_p→𝔽_(p²): 1, times ℤ_p^× | statement holds on the instances; hypothesis needed |
| §6.1a, cover theorem (seeded target whose Needs line changed) | R=0; R=E(L), L algebraically closed; R=Hℚ[x] | R=0: A=0 allowed, Krull dimension "at most zero" covers it. E(L): identity, A=L, tilt π₀E(L)/𝔪=L. Hℚ[x]→Hℚ(x)[u^±1]: id of R/x ↦ 0, not nilpotent; product over residue fields detects | agrees with bsy Theorems 5.1, 5.3 and the Checks |
| Rewritten citations, "EN" ↦ "Layer N" | the 14 changed lines, 18 occurrences | Layer 2↔E2 (8), Layers 1–4 and 6↔E1–E4 and E6 (5), Layer 5↔E5 (3), Layer 6↔E6 (1), Layer 3↔E3 (1); headings read "Layer 2: E2. …" and so on | same layer and item each time |
| Description: "15 gap declarations become ordinary citations"; title "17" | gap slugs at the merge base minus head, this folder | 21 distinct at `66d1f26`, 15 at this head: 6 gone, as in the previous review | agrees |
| Description: Needs lines "cite EllipticCohomology's layers and items as `main` does" | Needs lines at this head | 14 Needs lines use "Layer N"; Dependencies lines and Scope keep "EN", as on `main` | agrees; C02 for the one sentence that does not |

The rows for untouched statements stand as in the previous review, of `081d5ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | StableHomotopyKTheoryPartII §§4.4–4.5 | yes | yes | "4.4 Degree-zero power operation", "4.5 The transfer ideal for a prime power operation" |
| §4.26 | EllipticCohomology Layer 2, item 6 | yes | yes | "Layer 2: E2. Elliptic theories and local spectral realization"; item 6, every finite height h≥1 over perfect k |
| §4.26 | BordismFormalGroups Layers 1–3 | yes | yes | F1, F2, F3 |
| §4.26 | EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3 | yes | yes | all eight headings present |
| §4.27 | EllipticCohomology Layer 2, item 6 | yes | yes | as above |
| §4.27 | BordismFormalGroups F6.2–F6.3 | yes | yes | "6.2 Nilpotence and its proof constructions (F6.2)", "6.3 Finite height, periodicity and telescopes (F6.3)" |
| §4.29 | EllipticCohomology Layer 2, item 6 | yes | yes | as above |
| §4.30 | EllipticCohomology Layers 1–4 and 6 | yes | yes | five layer headings; Layer 4 has Δ²⁴ and Tmf[(Δ²⁴)⁻¹]≃TMF as the contract says |
| §4.30 | ModularCurves §§7.1, 7.3 | yes | yes | "7.1 The p-divisible group, the connected–étale sequence, and Frobenius", "7.3 Supersingular curves" |
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes | yes | five layer headings |
| §4.31 | BordismFormalGroups F6.1 | yes | yes | "6.1 Spectral Bousfield localization (F6.1)" |
| §4.31 | EllipticCohomology Layer 5, items 1–3 | yes | yes | item 1 R-lines and BGL₁R, item 2 Thom R-modules, item 3 multiplicative Thom R-modules, in "Layer 5: E5." |
| §4.32 | EllipticCohomology Layer 5, items 2 and 3 | yes | yes | as above |
| §4.32 | BordismFormalGroups F6.3 | yes | yes | as above |
| §6.1a | EllipticCohomology Layer 2, item 6 | yes | yes | as above |
| §6.1a | RefinedTraceMethods §6.1 | yes | yes | "6.1 Spherical bases and compatible global lifts", its unit "Spherical lifts of perfect δ-rings" with the universal property |
| §6.1a | PrismaticCohomology §0.65 | yes | yes | "§0.65 Perfect δ-rings and Witt vectors of perfect rings" |
| §6.1a | BordismFormalGroups Layers 1–3, §F6.2 | yes | yes | as above |
| §6.1a | EnhancedDerivedSheaves E5:abstract.1–4, E5:presentability.1–3 | yes | yes | as above |
| §6.2 | EllipticCohomology Layer 2, item 6 | yes | yes | as above |
| §6.3 | EllipticCohomology Layer 2 items 2–3 and 6 | yes | yes | items 2–3 heights one and two with obstruction machinery; item 6 with its marking |
| §6.3 | BordismFormalGroups F1.5, F2.1, F6.4 | yes | yes | "1.5 Height and Lazard's classification (F1.5)", "2.1 Complex orientations and their formal laws (F2.1)", "6.4 Johnson–Wilson classes, smashing and fracture (F6.4)" |
| §6.3 | RefinedTraceMethods §§2.3, 2.9 | yes | yes | "2.3 Postnikov bounds and the Tate fixpoint lemma", "2.9 TC, its fiber formula and arithmetic completion" |
| §6.3 | KTheoryFiniteLocalFields §§1.6, 6.5a | yes | yes, with the two declared gaps | "1.6 Coefficients, algebraic closure and derived completion", "6.5a Periodic étale K-theory and field descent"; the spectral statements are the inherited gaps of C01 |
| §6.3 | AInfCohomology §AI.7.2 | yes | yes | "AI.7.2 Relative cyclotomic traces" |
| §7.9 | EllipticCohomology Layers 1–4 and 6 | yes | yes | as above |
| §7.11 | GeneralizedCohomology G5.4; TopologicalKTheory T7.1 | yes | yes | "5.4 Canonical examples and maps (G5.4)"; item 1 of "T7. Real K-theory and concrete acceptance calculations", which that README itself calls T7.1 |
| §7.11 | EllipticCohomology Layers 1–4 and 6 (twice) | yes | yes | as above; the entry stands twice on the line, as on `main` |
| §8.4 | EllipticCohomology Layer 2, item 6 | yes | yes | item 6's coherent semilinear action of 𝔾(k,Γ₀) |
| §8.4 | GeneralizedCohomology Layer 2 and §G5.1 | yes | yes | "Layer 2: A concrete spectral model and represented theories", "5.1 Finite spectra and Spanier–Whitehead duality (G5.1)" |
| §8.5 | RefinedTraceMethods §4.10; GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | "4.10 K-theory as tensor unit and the Dennis trace"; §§7.1–7.7 present, 7.7 "Transfer maps and the projection formula" |
| §8.5 | EllipticCohomology Layer 2 items 2–3 and 6 | yes | yes | as above |
| §8.6 | EllipticCohomology Layers 1–4 and 6 | yes | yes | as above |
| §8.6 | EllipticCohomology Layer 6 item 1 | yes | yes | "Prove the K(2)-local level-three comparison at p=2", GL₂(𝔽₃)-equivariant, E₂=E(𝔽₄,Ĉ₄) |
| §8.6 | EllipticCohomology Layer 3 item 1 | yes | yes | "Prove the K(2)-local description of the global sections, and compute it at the prime 3" |

- Changed passages: 14 Needs lines (§§4.26, 4.27, 4.29, 4.30, 4.31, 4.32, 6.1a, 6.2, 6.3, 7.9, 7.11, 8.4, 8.5, 8.6), each changed only in how it names EllipticCohomology's layers. Against the merge base the folder differs by 63 lines, the same content as before with `main`'s citation form.
- Source locators checked against the text: 16, all of bsy for §6.1a (Proposition 2.2, Construction 2.34, Lemma 2.37, Theorem 2.38, Definition 4.29, Lemma 4.30, Proposition 4.24, Lemma 4.32, Corollary 4.37, Theorem 4.40, Corollary 4.44, Theorems 5.1 and 5.3, Propositions 5.9, 5.15, 5.17): each number stands where cited; bsy line 809 gives the coefficient ring and full faithfulness as stated, bsy line 2416 the cover theorem.
- Cross-roadmap citations resolved at this head: the 35 rows above. EllipticCohomology changed since `081d5ca` only by the same rewrite of its own internal citations; items 6 of Layer 2, 1 of Layer 3, 1–3 of Layer 5 and 1 of Layer 6 are where the pull request put them.
- Seeded sample: §6.1a is the one target with a changed line; the other fourteen lie in untouched text and were not reread.
- Record: headings 0 removed, 0 added; ten layers kept with their titles; Lean declarations unchanged.
- Changes outside the folder: none besides the nine other folders this pull request owns (the three-dot diff against `main` with the ten folders excluded is empty); the other files the change set lists came in with the merge of `main`.
- Automatic checks: every check of the worker passed. My run agrees on every count except the changes outside the folder, which it reports for the other folders this pull request owns (expected). Dependency check, my run: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`.
- Elaboration: `lake env lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else; `Suggested.lean` is unchanged, so the earlier `#check` comparison and one-tactic probe stand. The three names reported as found nowhere (README line 1008) are declared at lines 137, 157 and 175. Downstream-use check: not run (incremental).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared beyond what is cited. Formal-group, Brown–Peterson and chromatic localization layers: BordismFormalGroups, cited. Faithful TMF[1/3]→TMF(3): ChromaticHomotopyTheory §5.1, downstream, so the contract stays. No cited id is dropped by an open pull request. #4629 conflicts with this head in this README; the description names it, with the rule that whichever merges second takes `main`. #5417 merges cleanly. #4628, which the previous round listed, is on `main` and merged into this branch.

Source independence: changed passages only. 14 changed lines compared, with no source: each is a list of supplier sections and holds no prose taken from a text; the 16 locators of §6.1a were read against bsy and its statement shares no run of words with bsy Theorems 2.38 and 5.1 beyond the formulas. Largest share: lmmt, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which an earlier review read.

## Not verifiable

- Fourteen of the fifteen seeded targets lie in untouched text and were not reread this round.
- The description's count "of the 33 requests, 10 are not closed" spans all ten folders; only the parts about this folder were recomputed.

Automatic checks set aside as false positives: when the checks are run by hand on this folder alone, the changes in the nine other folders that this pull request owns are reported as changes outside the folder; they are the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it.
