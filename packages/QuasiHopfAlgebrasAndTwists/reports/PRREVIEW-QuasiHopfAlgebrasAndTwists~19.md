# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 8ad0fc3)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `8ad0fc3`: the folder is as the previous review accepted it, and this round read the pull request's title and description against the head and against the change from `main`. The previous small correction is repaired; the description still understates the change to 4.2 and attributes to the README summary something only the Lean module documentation says. Accepted with no finding and two small corrections, both about the description; the questions left to the human reviewers are those of the previous review.

## C01 — The description calls the change to 4.2 a sharpened source line, but 4.2 gains a formula and two proof targets

The first paragraph says the revision "sharpens the source lines of 2.1, 3.2 and 4.2". Against `main`, 4.2 (`README.md` lines 387–396) now defines `b_a(h,g)=α(a,h,g)α(h,h⁻¹ah,g)⁻¹α(h,g,(hg)⁻¹ahg)` with `α=ω⁻¹`, asks for its normalization and the identity `b_x(g,h)b_x(gh,l)=b_x(g,hl)b_(g⁻¹xg)(h,l)`, and says that the θ denominator of [GM] is not used for nonabelian groups; on `main` the multiplication was the presentation of [GM] §2 as it stands. A reader of the description would not learn that the multiplication of the twisted double is now specified by a different formula from the one cited source prints. 2.2 also gains a source line ([Kassel] Exercise XV.6.1), which the list omits.

Text that would be right: "fixes the multiplication cocycle `b_a` of 4.2 by an explicit formula with its normalization and twisted cocycle identity as targets (the θ denominator of [GM] is not used for nonabelian groups), and sharpens the source lines of 2.1, 2.2, 3.2 and 4.2".

## C02 — The README summary names the results of 4.3 and 4.4 but not their missing carriers

The fourth paragraph says "Both the README summary and Suggested.lean's documentation name the 4.3 and 4.4 end results and their missing carriers." The summary (`README.md` lines 14–17) states the two results and names no carrier; only the module documentation of `Suggested.lean` (lines 13–17) says that both need the double and its simple modules. Writing "Both name the 4.3 and 4.4 end results; Suggested.lean's documentation also names the carriers they lack" agrees with the head.

## Previous findings

The previous report (of `8ad0fc3`) had no finding; its one small correction, for the record:

- C01 — repaired: the description's first paragraph and its closing line both read "Suggested.lean's module documentation and the docstring of `IsQuasiBialgebra`", in agreement with its second paragraph and with the diff against `main`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 `b_a` and its twisted cocycle identity (C01 touches it) | `α=1`; `G=C₃`, `α(a,h,g)=ζ₃^(a⌊(h+g)/3⌋)` | `α=1`: `b=1`, identity `1=1`. `C₃`: conjugation trivial, the middle and last factors cancel, `b_a(h,g)=ζ₃^(a⌊(h+g)/3⌋)=δγ` with `γ(h)=ζ₉^(ah)`, so a 2-cocycle; `b_a(a,h)=b_a(h,a)` | holds |
| 4.3 C₃ control, `ord(T)=9`, `T^(se)=1` (cited by the description's 4.3 paragraph) | `a=1`, `s=e=3` | projective characters `χ_l(h)=ζ₉^(ah)ζ₃^(lh)`; `T=χ(a)/χ(1)=ζ₉^(a²+3la)`, at `a=1` of order 9; `T⁹=1`; 9 simples, `Σdim²=9=|G|²`, `9≥2k(G)−1=5` | holds |
| 4.3 phase `η(t,a)=b(t,t⁻¹)/(b(t,a)b(ta,t⁻¹))` (description: "the projective column relation with its η(t,a) phase") | `b=1`; `b=δγ`, `γ(1)=1` | `b=1`: `η=1`. `b=δγ`: `η=γ(tat⁻¹)/γ(a)`, and `χ=γχ₀` gives `χ(tat⁻¹)=η(t,a)χ(a)` | holds |

The rows for the untouched statements stand as in the previous review, of `8ad0fc3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | CohomologyOfGroups §6.1 | on main, "6.1 Normalized cochains and the extension filtration" | yes: normalized cochains | unchanged this round; named in the description as an added supplier |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main, "2.3 The modular centre", "3.1 Gauss sums" | yes: modularity of the centre, Gauss sums | unchanged; named in the description as an added supplier |
| 4.3 | PivotalSpherical §§8.1–8.3 | on main, "8.1 The category", "8.2 Pivotal structures", "8.3 Spherical structures" | yes | unchanged; the description's 4.3 paragraph names them |
| 4.3, 4.4 | HopfBraidingAndDoubles §§1.1, 2.2, 3.1–3.2 | on main, all four headings | yes: R-matrix and ribbon dictionaries, the ordinary double | unchanged |

- Source locators checked against the text: none new (no folder change; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: none new; the signatures are those of the previous review.
- Cross-roadmap citations resolved: the 4 rows above, 10 section headings found on main; the tool lists no citation or Lean name found nowhere.
- Record: against the merge base, 0 headings removed, 4 added; 0 Lean declarations removed, added or restated; 0 layers removed or retitled; nothing changed outside the folder.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 77 and 86).
- Pull request text: title and every paragraph of the description read against the head and the diff against `main`; the hosted build named in the closing line was opened and shows success at this head; two small corrections (C01, C02); the supplier additions, the added sections 4.3 and 4.4, the rewrite of 1.2 and the unchanged declarations are stated correctly.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound for the untwisted double; 4.4 here owns the twisted family, of which that is the case `α=1` (left to the human reviewers). Another open pull request touches this folder's metadata and merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage this round, so no new wording to compare with a source; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text), and the description's statement that they were checked against the printed pages: the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text): only the arXiv version was read, whose pages are numbered from 1.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 486–492). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (`README.md` lines 557–578). Whether this is mathematical background or a computational procedure is yours to judge.
