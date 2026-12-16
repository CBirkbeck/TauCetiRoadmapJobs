# Review of GeneralAlgebraicKTheoryPartII (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `1fc077c`. All of them are in the two generated files `PROGRESS.md` and `STATUS.md`, which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the five citation clauses this pull request rewrites still resolve against EllipticCohomology as this head has it. No finding. There are two small corrections and two format notes, all on untouched text, none blocking. The one point for the humans is that the source with the largest share of locators could not be read.

## C01 — Untouched text: the README keeps 21 supplier gaps inherited from `main`

They stand in *Needs* lines (for example §4.31, §6.3, §8.5 and §8.6) and under `## Exact supplier contracts`, for instance the "What EllipticCohomology must provide" paragraphs. The merge base has the same 21 distinct `gap:` tokens and this pull request moves none. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier (or in this roadmap, when the supplier cannot own it) and cite that section.

## C02 — Untouched text: two §4.30b statements that `Suggested.lean` leaves open are proved in the pinned Tau Ceti, and §4.30b does not name the declarations

`Suggested.lean` defines its own carrier `JamesReducedProduct` and states `existsUnique_lift` (line 126) and `continuousMul` (line 147) with `sorry`. The pinned Tau Ceti has a James reduced product of its own in `TauCeti/AlgebraicTopology/JamesReducedProduct/`, and on it proves the universal property (`TauCeti.JamesReducedProduct.lift` with `lift_unique`, in `Basic.lean`) and the topological monoid for a Hausdorff CW complex with countably many cells (the instance `TauCeti.JamesReducedProduct.continuousMul`, in `TopologicalMonoid.lean`, with no 0-cell hypothesis). The folder's own `STATUS.md` now lists both as done, so a reader sees a status page and an acceptance file that disagree, and an implementer cannot tell which carrier the remaining three statements should be proved on. The pin is the same as at the previous review, so this is not new with this change.

The smallest repair is a line `*In Tau Ceti:*` after the corresponding items of §4.30b naming these declarations; the items and their statements stay. The CW structure and the two forms of the James theorem would then best be stated on Tau Ceti's carrier, with the two restatements leaving `Suggested.lean`; this can be a separate pull request.

## N01 — The same EllipticCohomology units are cited in two forms

The rewritten lines say "E5.1" and "E2.2–E2.3"; untouched citations of the same units keep the older forms (§4.32's *Needs*, the scope paragraph, and "E2 items 2–3" in the EllipticCohomology contract). All resolve, but one form throughout would help.

## N02 — Untouched text: locators carry line numbers of text extractions

Many locators have the form "<source id> line N", for example in §4.31 "(thom line 400, §3, Definition 3.1, …)". These point into files a reader does not hold. Each also gives a theorem, section or page, so dropping "line N" loses nothing.

## Previous findings

The previous review (of `1fc077c`) had no finding (no R item). Its small correction and two format notes are unchanged, since `README.md` is unchanged: they are C01, N01 and N02 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.30b universal property (named as realised in the changed `STATUS.md`) | W={w₀}; W={w₀,a} discrete, M any monoid, f(a)=m | J({w₀}) trivial, lift trivial; J({w₀,a})=free monoid on a=ℕ, lift n↦mⁿ, unique since a generates | agrees with README item and `TauCeti.JamesReducedProduct.lift`, `lift_unique` |
| §4.30b filtration quotients (named in `STATUS.md`) | W=S⁰, r≥1 | J_r={aⁱ: i≤r}, r+1 points; J_r/J_(r−1) has 2 points; (S⁰)^∧r=S⁰, 2 points | agrees |
| §4.30b connectivity of stages (named in `STATUS.md` frontier) | W=S², c=2, r=1,2 | (r+1)c−1 = 3, 5 = 2r+1; first cell outside J_r in dimension 2(r+1) = 4, 6 | agrees with README "(2r+1)-connective" |
| §4.31 *Needs* → EllipticCohomology E5.1 | Möbius class, p=2 | π₁BO=ℤ/2 → π₀GL₁S={±1}, generator ↦ −1 = 1−2; π₀ Thom = ℤ/(1−(−1)) = ℤ/2 | E5.1 constructs bo→bgl₁(S); unchanged at this head |
| §6.3, §8.5, Layers 6 and 8 Dependencies → E2.2–E2.3 | h=1, 2; n=3 | E2.2: π₀=W(k)[[u₁,…,u_(h−1)]] = ℤ_p (h=1, k=𝔽_p), W(k)[[u₁]] (h=2); n=3 outside h∈{1,2}, covered by the inherited gap in the same clause | same content as the merge base's "Layer 2 items 2–3" |

The rows of the previous review for untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.31 | EllipticCohomology E5.1 | yes, "5.1 MString, units and the J-homomorphism (E5.1)" | yes | stable J-homomorphism bo→bgl₁(S), gl₁, bgl₁, E∞ Thom spectra |
| §4.31 | BordismFormalGroups F6.1 | yes, "6.1 Spectral Bousfield localization (F6.1)" | yes | |
| §6.3 | EllipticCohomology E2.2–E2.3 | yes, "2.2 Morava E realizations at heights one and two", "2.3 Adams condition and Goerss–Hopkins obstruction theory" | heights 1–2 | all heights: inherited gap in the same clause, as on main |
| §6.3 | RefinedTraceMethods §2.3, §2.9 | yes | yes | supplier README changed since `1fc077c` only in how it cites AInfCohomology §AI.7.2 |
| §6.3 | KTheoryFiniteLocalFields §§1.6, 6.5a | yes | partly | étale descent and strict henselian detection are inherited gaps in the same line |
| §6.3 | AInfCohomology §AI.7.2 | yes | yes | one route sentence reworded since `1fc077c`; the Tate comparison on bounded-below circle spectra stands |
| §8.5 | RefinedTraceMethods §4.10; GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | "K-theory as tensor unit and the Dennis trace"; §7.7 "Transfer maps and the projection formula" |
| §8.5, Layers 6 and 8 Dependencies | EllipticCohomology E2.2–E2.3 | yes | as §6.3 | |

- Change since `1fc077c`: `PROGRESS.md` (+7) and `STATUS.md` (+18 −17), both byte-identical to `main`'s; `README.md`, `Suggested.lean`, `metadata.toml` and the library pins unchanged. Against `main` the folder differs in 10 lines of `README.md` (the five citation clauses).
- Supplier folders since `1fc077c`: EllipticCohomology, StableHomotopyKTheory, BordismFormalGroups and GeneralAlgebraicKTheory unchanged; AInfCohomology and RefinedTraceMethods READMEs changed in citation wording only, no cited statement altered.
- Library declarations opened at the pin: 3 (`TauCeti.JamesReducedProduct.lift`, `lift_unique` in `TauCeti/AlgebraicTopology/JamesReducedProduct/Basic.lean`; `continuousMul` in `TopologicalMonoid.lean`).
- Source locators: none reread; none of the fifteen seeded targets lies in a changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is a note of form only.
- Dependency check, my run, output: `depcheck: 38 roadmaps, 155 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/Suggested.lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else. The file is unchanged, so the `#check` comparison and the one-tactic probe were not repeated.
- The pull request's text, read from the live description: "against `main` it changes 91 READMEs" agrees with this head (91 READMEs, with 13 `Suggested.lean` files that the entries name); its general sentence on citations covers this folder's five clauses; the shared-folders block names the other open pull request that changes this README. Nothing in it is contradicted by this folder. No file outside `TauCetiRoadmap/` differs from `main`.

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared. The change adds no object. No id this README cites is dropped by an open pull request. The open pull request that closes declared supplier gaps of the topology roadmaps rewrites lines of this README and the two heads conflict there; the description states the order rule for shared folders, so no remark.

Source independence: changed passages only; the diff changes no prose of the README or the Lean file, so 0 passages compared; largest share lmmt, about 92 of 197 locators, not readable (settled as uncertified); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are published results: the purity theorem and Theorem A of Land–Mathew–Meier–Tamme (2024), redshift for Lubin–Tate theories by Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent and vanishing theorems of Clausen–Mathew–Naumann–Noel (2020, 2024). Rests on the README overview and on yuan and cmnn20 as read in the previous review.

## Not verifiable

- lmmt, the source with the largest share of the README's locators, is cited by locator only (settled as uncertified).
- The fifteen seeded targets lie in untouched text, so they were not reread.
- The description's tree-wide counts of unresolved citations and cycles span every folder of the pull request and were not recomputed.

Automatic checks set aside as false positives: the citation resolver listed three Lean names of the James paragraph of Layer 4 (the CW structure, and the weak and the homotopy equivalence of the James map) as found nowhere; they are this roadmap's own theorems, declared in `Suggested.lean` in its James reduced product namespace.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (about 92 of 197) and is cited by locator only (settled as uncertified), so wording and arrangement could not be compared with it.
