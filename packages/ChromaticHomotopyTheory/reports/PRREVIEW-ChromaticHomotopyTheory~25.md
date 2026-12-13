# Review of ChromaticHomotopyTheory (pull request #5314 at 081d5ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `d8eca89`, all in the module docstring of `Suggested.lean`, together with a first reading of the pull request's title and description as they now stand. The new docstring item names the 0-affineness theorem of §5.0 with the same hypotheses and conclusions as the README, and the carriers it calls missing are absent from the pinned Mathlib and Tau Ceti; the title's count (17) and every sentence of the description about this folder agree with the head. No finding and no small correction; four format notes on untouched text are carried from the previous review, none blocking. One licence fact is left to the human reviewers, as before.

## N01 — Untouched text: source locators given as line numbers of a text extraction

For example "csy line 1597" in §4.2 and "mm line 1757, line 1764 and line 1801" in §5.1. A reader holding the arXiv or published text cannot resolve them; the theorem and page locators beside each already identify the passage.

## N02 — ModularCurves is cited under two labellings

§5.1's *Needs:* cites ModularCurves §4.3, §3.5 and §5.2, while the Layer 5 Dependencies, Scope and the supplier contract cite the same sections as §§3D, 4C, 5B and 7E–7F. Both resolve through ModularCurves' table of older labels; one spelling throughout would spare the reader the table.

## N03 — Two phrases of §5.0's proof route

"After inverting an integer that bounds the cohomological dimension of the stack": in Mathew–Meier (Lemma 4.15, p.29) the integer is a multiple of the orders of the stabilizers, and inverting it makes the cohomological dimension finite. "A height-n Morava E-theory E_n": n is any bound on the heights occurring, so n=2 for the elliptic stacks; saying so fixes the chart.

## N04 — Scope could say that GeneralAlgebraicKTheoryPartII still asks EllipticCohomology for the affineness statement

The Scope bullet on EllipticCohomology records this for the level-three Galois extension; the same holds for affineness, as the description says. One clause in Scope would say it in the roadmap.

## Previous findings

- none — the previous report (at `d8eca89`) raised no finding (no R01).
- Its C01 (docstring does not name §5.0's theorem) — repaired: "The 0-affineness of the elliptic spectral stacks, QCoh(M̄_ell,Otop)≃Mod(Tmf) and QCoh(M_ell,Otop)≃Mod(TMF), and of M_ell[1/N] with global sections TMF[1/N] for every N≥1 (§5.0): missing Deligne–Mumford stacks with sheaves of E∞ rings, …".
- Its C02 (title counts 15 closed gaps) — repaired: the title reads "Close 17 declared supplier gaps, …"; recounted below.
- Its N01–N04 — not repaired (the README is unchanged since `d8eca89`); carried above under the same numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| New docstring item on §5.0 (0-affineness of M̄_ell, M_ell, M_ell[1/N]) | compactified against open stack; N=1; N=6 | README §5.0: M̄_ell↔Tmf, M_ell↔TMF, M_ell[1/N]↔TMF[1/N], N≥1; docstring: the same three pairs, N≥1; N=1 gives M_ell, TMF, consistent | docstring equals the README statement; mm Theorem 7.2 (1) TMF↔M_ell, (2) Tmf↔compactified (mm line 1729–1732, pp.36–37) | none |
| Docstring's "missing" carriers | identifiers `DeligneMumford`, `TMF`, `Tmf`, ring-spectrum or E∞ structures in pinned Mathlib and Tau Ceti | no declaration of a Deligne–Mumford stack, of an E∞ ring or of Tmf/TMF; "tmf" occurs only in prose of Tau Ceti's elliptic-curve files; `TauCeti.SymmetricSpectrum` is point-set only, as the docstring says | not statable at the pins, as claimed | none |
| §5.0 as cited by the docstring: Proposition 3.28 for M_ell[1/N] | open substack of a 0-affine stack | mm Proposition 3.28 (mm line 1169, p.25): open substack of a 0-affine derived stack given by inverting sections is 0-affine; N∈π₀TMF | supports the third clause | none |
| Title: "Close 17 declared supplier gaps" | distinct gap tokens per README, merge base `2c00ae5` against head | 4→0, 21→15, 1→0, 2→0, 8→4 in the five consumer folders: 4+6+1+2+4=17; description: 15 citations + 2 stated in §5.0 = 17 | title and description agree with the head | none |

The rows for the untouched statements (§§3.1, 4.1–4.4, 5.0's API and Checks, 5.1) stand as in the previous review, of `d8eca89`.

No changed passage cites another roadmap (the change is one docstring item citing this roadmap's own §5.0), so there is no supplier-citation table this round; the 35 rows of the previous review stand.

- Source locators checked against the text: 2, both in mm (Theorem 7.2, pp.36–37; Proposition 3.28, p.25), the locators of the statement the new docstring item names. Of the seeded sample only §5.0 is touched by the change; §§3.1, 4.1–4.4 and 5.1 are untouched.
- Library declarations opened: none exist to open; searches of the pinned Mathlib and Tau Ceti for the carriers the docstring calls missing returned no declaration.
- Cross-roadmap citations resolved: none in the changed passage; the worker's resolver reports none unresolved for the README.
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` gives no output, exit 0 (the file declares nothing; no `sorry`, no `set_option`, so no one-tactic probe applies).
- Record of the roadmap: README unchanged since `d8eca89`; against the merge base no heading removed, one added (§5.0), 6 layers before and after.
- Changes outside the folder since `d8eca89`: 4 added lines in `TauCetiRoadmap/HermitianKTheoryOfPoincareCategories/README.md`, one of the pull request's own folders with its own review; against the merge base nothing outside the pull request's ten roadmap folders.
- The pull request's text: the title's count is right (row above); the paragraph on ChromaticHomotopyTheory (two declarations replaced by §5.0, what §5.0 consumes, no gap left, GeneralAlgebraicKTheoryPartII keeping its declaration), the sentence on the docstring of `ChromaticHomotopyTheory/Suggested.lean`, the note on the corrected citation of GeneralAlgebraicKTheoryPartII §8.6 (README Scope, bullet on EllipticCohomology) and the rows of the "New units" table naming this roadmap (GeneralizedCohomology G5.8, EllipticCohomology E2 item 6) all agree with the head: 4 tokens at the merge base, 2 become citations and 2 are stated in §5.0.

Overlap check: read GeneralAlgebraicKTheoryPartII (this head), BordismFormalGroups and RefinedTraceMethods as in the previous review; the change adds no object. Owners unchanged: quasicoherent spectral modules and elliptic 0-affineness, this roadmap's §5.0; stable Schwede–Shipley, GeneralAlgebraicKTheoryPartII §1.3. No id cited here is dropped by an open pull request and none is defined only by an open revision.

Source independence: changed passages only; 1 passage (the new docstring item) compared with 1 source (mm, Theorem 7.2), none shared beyond the forced names of the objects; largest share csy, 25 of 79 keyed locators; arrangement not compared again, since the diff adds no layer.

Research link: Layer 4 states the Carmeli–Schlank–Yanovski theorems on higher semiadditivity (csy 2018, Theorems 5.3.1, 5.3.5, 5.4.4) and the sharp bound of Land–Mathew–Meier–Tamme (lmmt 2020, Remark 2.12); Layer 5 the Mathew–Meier affineness and Galois theorems (mm 2013, Theorems 7.2, 7.6); Part II targets Burklund–Hahn–Levy–Schlank (bhls 2023). Rests on the README's summary and those sources as read.

## Not verifiable

- The description is longer than the text given to this review: what follows its note on GeneralAlgebraicKTheoryPartII §6.3 was not read, including whether it states a merge order against the other open pull requests that change this README (six now do; five of their heads conflict with this one).
- The description's statements about the nine other folders (beyond the token counts above) are left to those folders' reviews.
- hs, greenlees-sadofsky, hesselholt-ku: settled as uncertified, no text to read; no changed line cites them.

## Source issues

- none

## For the human reviewers

- Licence: the References link hs, greenlees-sadofsky and hesselholt-ku to copies in the "otherpapers" folder of Douglas Ravenel's university page; Ravenel is not an author of these, and the manifest records all three as uncertified. Untouched by this change.
