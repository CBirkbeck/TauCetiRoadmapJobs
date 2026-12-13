# Review of CharacteristicClasses (pull request #5314 at 6874ec7)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `c153c4a` (0 lines), and this round reads the pull request's title and description against this head. Every sentence of the description about this folder agrees with the head: the two new sections §5a.8 and §6.6, the rewording of C2.1 to the three pinned Thom-class theorems, and the removal of two restated theorems from `Suggested.lean`, which elaborates with its four remaining statements. No finding, no small correction, and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — The supplier-table row for C5a.8 (line 3560) names no declaration and points to §5a.8 instead

The sentence under the table says that every declaration named in the table is consumed; listing the Tau Ceti and Mathlib names in the row would let the table be read on its own.

## Previous findings

The review of `c153c4a` had no finding (no R-numbered remark) and no small correction. Its other remark:

- N01 (supplier-table row without names) — not repaired: the row is unchanged, "The graded indecomposables, base-change, exterior-algebra and cotangent declarations named in §5a.8."; carried as N01 above.

## Verified sound

The folder's diff since `c153c4a` is empty, so no statement changed. Rows for the statements the pull request's text describes for this folder:

| statement | instances tried | values computed (README / independent) | result | change |
| --- | --- | --- | --- | --- |
| C6.6: `⟨s(chₙ),Hur(εₙ)⟩=1` with `εₙ=(−1)^n clutch(u^n)`, `ch(u)=−v` | n=1, 2, 3; sign omitted | n=1: ch(−u)=v, value 1; n=2: (−v)²=v², 1; n=3: −(−v)³=v³, 1; without `(−1)^n`: −1, 1, −1 | true; Checks agree | none |
| C5a.8: `Q(A)=A₊/(A₊·A₊)`, homogeneous quotient `A^q/ΣA^iA^j` | Λ(x₃,x₅) in degree 8, 3, 5; k[u], \|u\|=2; A=k | A⁸=k·x₃x₅=A³A⁵, Q⁸=0; Q³, Q⁵ of dimension 1; k[u]: Q²=k·u, Q⁴=0 since u²∈A²A²; A=k: A₊=0, Q=0 | true; Checks agree | none |
| C2.1 as the description gives it: three pinned theorems, existence over an arbitrary base, mod 2 for a commutative ring with 2=0 | the declarations at the pin | `exists_isThomClass` and `existsUnique_singularCohomology_thomPair_fiber` in `Orientation/ThomClass.lean`; `exists_isThomClass_of_two_eq_zero` in `MayerVietoris/DirectedUnion.lean`; `exists_isThomClass_of_compactSpace` absent | description true of the head | none |
| Description: "the file builds with its other four statements and `sorry` as its only warning" | elaboration of `Suggested.lean` | four theorems (C2.2, C2.3, C2.4a, C7.3a); four `declaration uses sorry` warnings, nothing else | true | none |
| Description, table row "CharacteristicClasses \| §5a.8, §6.6 \| BorelRegulators (tokens kept)" | headings at the head; BorelRegulators at the head | both headings present, at the ends of Layers 5a and 6; BorelRegulators unchanged by the pull request and still writes its two tokens for these statements | true | none |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `c153c4a`.

Supplier citations: the diff since `c153c4a` changes no section of this folder, so no changed section cites another roadmap. The citations of the two sections the description names were resolved again at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.6 | TopologicalKTheory §T1 | yes, "Continuous finite-rank bundles as a category" | yes | clutching and stable classification |
| 6.6 | TopologicalKTheory §T3.4 | yes, T3 item 4 | yes | nonpositive degrees by iterated right reduced suspension |
| 6.6 | TopologicalKTheory §T4.8 | yes, T4 item 8 | yes | Bott periodicity through smash products |
| 6.6 | AlgebraicTopology §5.5 | yes, "Serre applications" | yes | sphere fibrations' exact sequences |
| 6.6 | AlgebraicTopology §8.3 | yes, "Absolute Hurewicz" | yes | the Hurewicz map |
| 5a.8 | no other roadmap; pinned Tau Ceti and Mathlib declarations | as in the earlier reviews | yes | unchanged |

- Changed passages: none in the folder. The one file changed outside it since `c153c4a` is `TauCetiRoadmap/GeometricTopology/README.md` (5 lines: a Check of 4.5.1 and the Kirby–Siebenmann bullet of Scope and ownership); this roadmap cites GeometricTopology §1.5 and §11.3 only, which those lines do not touch.
- Pull request text against this head: the title's 17 is the 15 declarations turned into citations plus the 2 that ChromaticHomotopyTheory now states; "19 new units in 5 supplier roadmaps" is 7+2+6+2+2 by the table; the note "A Tau Ceti name in existing CharacteristicClasses text" matches C2.1 and `Suggested.lean` sentence by sentence; the description says that the roadmap is revised (two units added, C2.1 reworded, two Lean theorems removed), and no section, layer or supplier of this folder is removed or renumbered. The two sentences added for the GeometricTopology change agree with the diff (`1 − t²` computed: `t(t⁻¹ − t)`). The quoted description is cut after the note on source locators; what follows was not read.
- Library declarations opened at the pin: 3 (the three Thom-class theorems above, by file).
- Cross-roadmap citations resolved: 5 (table above), all present; supplier rows for AlgebraicTopology and TopologicalKTheory exist on `main` as well, so the change adds no supplier.
- Automatic checks: all passed on this head as the worker ran them (one note on the form of the import header, not a remark). Nothing outside the pull request's ten roadmap folders differs from `main`.
- Dependency check output: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CharacteristicClasses/Suggested.lean` gives four `declaration uses sorry` warnings and nothing else. Seeded sample: no sampled target falls in a changed passage, there being none.

Overlap check: read TopologicalKTheory, AlgebraicTopology, TangentialBordism; nothing shared (as in the previous review; no object was added since). The two other open pull requests that change this roadmap merge cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share of the README's locators: dupont-ccc (uncertified, text not held), by the earlier count about 12 of 70; contents not compared, since no layer was added, removed or reordered.

Research link: C6's Chern character and Riemann–Roch statements are those of Atiyah–Hirzebruch (1959); C2.4a is Thom (1954). The new §6.6 fixes the normalization BorelRegulators uses for Borel's regulator (Borel 1977; Burgos 2002, Proposition 9.22, as that roadmap cites them). Rests on the README's references and BorelRegulators' citations.

## Not verifiable

- The end of the pull request's description, after the note on source locators: cut in the copy given to this review.

Automatic checks set aside as false positives: the list of Lean declarations computed against `main` reports a declaration named `of` as added; it is the module-docstring line that begins "class of `Hʳ(E, E₀; R, M)`", read as a `class` declaration (the file declares four theorems and nothing else). A rerun of the checks for this folder alone reports the pull request's nine other roadmap folders as changes outside the folder; they are the pull request's own, each with its own review.

## Source issues

- none

## For the human reviewers

- none
