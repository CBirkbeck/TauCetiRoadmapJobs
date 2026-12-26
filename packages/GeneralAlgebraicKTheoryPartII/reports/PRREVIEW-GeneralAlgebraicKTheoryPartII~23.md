# Review of GeneralAlgebraicKTheoryPartII (pull request #4629 at e330f9b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `ff00df2`: seven citation lists of EllipticCohomology sections, each rewritten with the sign `§§`. The one finding of the previous review is repaired: the *Needs* line of §4.31 is now read with all four of its EllipticCohomology sections, and the other six lists are in the signed form. No finding remains; there are three small corrections and two format notes, none blocking. The one point for the humans is that the source with the largest share of locators could not be read.

## C01 — Untouched text: the README keeps 13 supplier gaps inherited from `main`

They stand in *Needs* lines (for example §6.3, §8.6 and §9.2) and under `## Exact supplier contracts` ("What SchemeKTheoryOperations must provide", "What EllipticCohomology must provide"). The merge base has the same 13 distinct `gap:` tokens and this pull request moves none. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier (or in this roadmap, when the supplier cannot own it) and cite that section.

## C02 — Untouched text: `Suggested.lean` still states the universal property and the topological monoid on its own carrier, without saying how that carrier relates to Tau Ceti's

§4.30b says that `TauCeti.JamesReducedProduct.lift`, `lift_unique` and `continuousMul` realise the two items on Tau Ceti's carrier (compactly generated refinement of the powers), and that the two carriers agree for Hausdorff CW complexes. `Suggested.lean` keeps `existsUnique_lift` (line 126) and `continuousMul` (line 147) with `sorry` on the roadmap's Δ-generated carrier, and its module docstring does not mention the library's carrier, so an implementer cannot tell on which carrier the three remaining statements are wanted. For a separate pull request: one sentence in the module docstring naming the intended carrier, or the three remaining statements restated on `TauCeti.JamesReducedProduct` and the two realised ones dropped.

## C03 — The description names four second adders of SchemeAndStackFoundations §0.32 but not #9165, which also adds AdicSpacesPartII R0.23

The description now says that #7685, #7710, #7690 and #8268 add other sections under SchemeAndStackFoundations §§0.32–0.34. The open pull request #9165 does the same: at its head §0.32 is "Idempotents of tensor products over a field and geometric connectedness" (here: "G-rings under strict henselization"), and its AdicSpacesPartII R0.23 is "the product seminorm over an arbitrary nonarchimedean field" (here: "pseudoaffinoid algebras over a complete discrete valuation ring"). The second to merge renumbers its addition and its citations. Adding "#9165 §0.32, and AdicSpacesPartII R0.23" to that sentence would complete it. This roadmap cites none of these ids.

## N01 — Untouched text: EllipticCohomology's all-height realization is cited in two forms

The lines this pull request rewrote say "E2.6"; the *Needs* lines of §§4.26–4.28, 6.1a, 6.2 and 8.4 and the scope paragraph, which are `main`'s, say "Layer 2, with item 6" or "E2 item 6". Both resolve at this head; one form throughout would help.

## N02 — Untouched text: locators carry line numbers of text extractions

Many locators have the form "<source id> line N", for example in §4.31 "(thom line 400, §3, Definition 3.1, …)". These point into files a reader does not hold. Each also gives a theorem, section or page, so dropping "line N" loses nothing.

## Previous findings

- R01 — repaired: §4.31 now reads "EllipticCohomology §§E5.1 (R-lines and BGL₁R), E5.2 (Thom R-modules), E5.3 (multiplicative Thom R-modules) and E5.4 (the units spectrum gl₁(R) and the stable J-homomorphism bo→bgl₁(S))"; the six other lists carry `§§`.

The other remarks of the previous report: C01 (inherited gaps) not repaired, untouched text, written again as C01; C02 (`Suggested.lean` carrier) not repaired, untouched text, written again as C02; C03 (second adders of SchemeAndStackFoundations §§0.32–0.34) repaired in the description for #7685, #7710, #7690 and #8268, with #9165 left out (C03 above); N01 and N02 not repaired, untouched text, written again.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.31 *Needs* → EllipticCohomology | goal graph (`.github/scripts/gen_goals.py --graph`) at `ff00df2` (previous review) and at this head | before: {5.4}; now: {5.1, 5.2, 5.3, 5.4}; line states E5.1–E5.4 | stated = read; R01 repaired |
| §4.32 *Needs* → EllipticCohomology | goal graph at head | {5.1,…,5.6}: "Layer 5" (`main`'s clause) gives all six; "§§E5.2 … and E5.3" inside it | read; signed form |
| §6.3 *Needs* → EllipticCohomology | goal graph at head; n=1 and n=3 | {2.2, 2.3, 2.6}; E2.2 heights one and two, E2.6 every finite height (n=3 only there) | read; signed form |
| §8.5 *Needs* → EllipticCohomology | goal graph at head | {2.2, 2.3, 2.6} | read; signed form |
| Dependencies of Layers 4, 6, 8 | text at head, lines 1362, 1741, 2108 | "EllipticCohomology §§E5.1 …, E5.2 … and E5.3"; "§§E2.2–E2.3 and E2.6" twice; ids E5.1–E5.3, E2.2, E2.3, E2.6 are headings at head | same sections as before the change, signed |
| Whole graph, this roadmap | goal graph at head | 0 references of this README that do not resolve; 0 units of it held | no new edge lost or invented |

The rows of the previous review for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes, 126 sections 3.1–7.36 | yes | whole layers; `main`'s clause |
| §4.31 | BordismFormalGroups F6.1 | yes, "6.1 Spectral Bousfield localization (F6.1)" | yes | `main`'s clause |
| §4.31 | EllipticCohomology §§E5.1, E5.2, E5.3 and E5.4 | yes, "5.1 R-lines and their classifying space (E5.1)", "5.2 Thom R-modules (E5.2)", "5.3 Multiplicative Thom R-modules (E5.3)", "5.4 MString, units and the J-homomorphism (E5.4)" | yes | all four read by the section tool |
| §4.32 | EllipticCohomology Layer 5, with the stable J-homomorphism | yes, Layer 5; J in E5.4 | yes | `main`'s clause |
| §4.32 | EllipticCohomology §§E5.2 and E5.3 | yes | yes | signed |
| §4.32 | BordismFormalGroups F6.3 | yes, "6.3 Finite height, periodicity and telescopes (F6.3)" | yes | `main`'s clause |
| §6.3 | RefinedTraceMethods §2.3; §2.9 | yes, "2.3 Postnikov bounds and the Tate fixpoint lemma", "2.9 TC, its fiber formula and arithmetic completion" | yes | `main`'s clauses |
| §6.3 | EllipticCohomology §§E2.2–E2.3 and E2.6 | yes, "2.2 Morava E realizations at heights one and two", "2.3 Adams condition and Goerss–Hopkins obstruction theory", "2.6 Morava E-theories at every finite height" | yes | signed |
| §6.3 | BordismFormalGroups F1.5, F2.1, F6.4 | yes, "1.5 Height and Lazard's classification", "2.1 Complex orientations and their formal laws", "6.4 Johnson–Wilson classes, smashing and fracture" | yes | `main`'s clause |
| §6.3 | KTheoryFiniteLocalFields §§1.6 and 6.5a | yes, "1.6 Coefficients, algebraic closure and derived completion", "6.5a Periodic étale K-theory and field descent" | partly | the two inherited gaps named on the line: C01 |
| §6.3 | AInfCohomology §AI.7.2 | yes, "AI.7.2 Relative cyclotomic traces" | yes | `main`'s clause |
| §8.5 | RefinedTraceMethods §4.10 | yes, "4.10 K-theory as tensor unit and the Dennis trace" | yes | `main`'s clause |
| §8.5 | GeneralAlgebraicKTheory §§7.1–7.7 | yes, seven sections | yes | `main`'s clause |
| §8.5 | EllipticCohomology §§E2.2–E2.3 and E2.6 | yes | yes | signed |

- Change since `ff00df2`: `README.md` (+7 −7), all seven lines read; `Suggested.lean` unchanged. Against the merge base `b25317f` the folder differs in 20 lines of `README.md`; no heading, layer or Lean declaration removed or added.
- Cross-roadmap citations resolved: 14 rows over the four *Needs* lines the change touches, each against the cited roadmap at this head; the three Dependencies paragraphs cite the same EllipticCohomology ids.
- Source locators read: none; the diff changes no locator and no statement, so no seeded target falls in it.
- Dependency check, my run: `depcheck: 149 roadmaps, 774 edges, 0 problem(s)`. Section check, my run: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/Suggested.lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else. The file is unchanged, so the `#check` comparison and the one-tactic probe were not repeated.
- Fingerprint record, my run of `.github/scripts/check_fingerprint_changes.py` against the merge base: 2468 sections of 86 roadmaps, 2420 editorial, 48 strengthened, 0 unclassified, 0 problems; this roadmap's entry is 68 sections, editorial, with a new digest, which fits a change of citation form.
- The pull request's text: "91 READMEs and 15 `Suggested.lean` files", "2468 sections in 86 roadmaps … 2420 editorial and 48 strengthened" and the entries for this folder (§4.30b; EllipticCohomology's ids E2.6, E5.1–E5.6) agree with this head. One omission: C03.
- Outside the folder since `ff00df2`: `TauCetiRoadmap/ErdosProgressionPowers/README.md`, a folder of this pull request with a review of its own, and the pull request's fingerprint record.

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared. The change adds no object. One open pull request (#6810) changes this folder and merges cleanly with this one; none drops an id this README cites.

Filed text: none found.

Source independence: changed passages only; 7 passages compared (citation lists, no prose of a source), none shared; largest share lmmt, about 92 of 197 locators, not readable (settled as uncertified); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are published results: the purity theorem and Theorem A of Land–Mathew–Meier–Tamme (2024), redshift for Lubin–Tate theories by Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent and vanishing theorems of Clausen–Mathew–Naumann–Noel (2020, 2024). Rests on the README overview and on yuan and cmnn20 as read in an earlier review.

Scope: mainstream mathematics — purity: Land–Mathew–Meier–Tamme, J. Amer. Math. Soc. 2024 (DOI 10.1090/jams/1043); descent: Clausen–Mathew–Naumann–Noel, J. Eur. Math. Soc. 22 (2020); redshift: Yuan, J. Eur. Math. Soc. 28. Venues verified in Crossref metadata. Algebraic K-theory; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- lmmt, the source with the largest share of the README's locators, is cited by locator only (settled as uncertified).
- The worker's own fingerprint report could not be made; the figures above are from my run of the repository's check against the merge base, and the kinds of the other 85 roadmaps were not read. Against the tip of `main` the same check stops, because `main` has since gained a record file this branch lacks; a merge of `main` settles that, and it concerns no file of this folder.
- The seeded targets were not reread: none falls in the changed lines.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (about 92 of 197) and is cited by locator only (settled as uncertified), so wording and arrangement could not be compared with it.
