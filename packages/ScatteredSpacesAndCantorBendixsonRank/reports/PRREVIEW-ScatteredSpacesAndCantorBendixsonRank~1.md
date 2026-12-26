# Review of ScatteredSpacesAndCantorBendixsonRank (pull request #3355 at e692782)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eleven statements were recomputed on degenerate and non-Hausdorff instances and each proof route was followed to the end; the three sources say what the README attributes to them at the locators given, every cited Mathlib and Tau Ceti declaration exists at the pins with the hypotheses the README states, and `Suggested.lean` elaborates with `sorry` as its only warning. There are one small correction and three format notes, none blocking, and one question for the author. One licence question is left for the human reviewers.

## C01 — `metadata.toml` lacks the line `core = true`

The folder's `metadata.toml` holds only `topic = "math.GN"`. The repository README (Filing a roadmap) gives a roadmap in topology the line `core = true` after its topic, and workers that choose a roadmap for themselves choose only among roadmaps that carry it, so this one would be passed over. The neighbouring general-topology roadmap on main, CantorSetAndCompactMetricSpaces, has both lines. Add `core = true` as the second line.

## N01 — The base case of the Mazurkiewicz–Sierpiński induction is on p. 19, not p. 18

In 3.2 (README line 252), "the proof there starts from `(1, 1)`" follows the locator "p. 18" (line 249). Page 18 carries the characteristic system and the statement; the base case opens p. 19. "The proof (p. 19) starts from `(1, 1)`" would be exact.

## N02 — Five targets carry a route but no source locator

1.2, 1.3, 2.1, 3.1 and 3.3 are marked "(Proved here.)" and cite no source. Each route is complete and was checked, so nothing is unsupported; a textbook locator for the countable-rank theorem 2.1 and for 3.3 (which the 1920 paper also states) would let a reader place them in the literature.

## N03 — A Mathlib pull-request number and a closing date stand in the scope section

"A pull request to Mathlib … closed without merging in June 2026" (README lines 405–406) is a pull-request reference with a date, which the house style keeps out of a README. The facts are right (the pull request is closed, unmerged, and defines scattered sets with basic lemmas). A timeless wording would be: "Mathlib has no notion of scattered set; a proposed definition (sets with no nonempty preperfect subset) with basic lemmas was not merged."

## Questions for the author

- In 3.2 (README lines 251–252) the README says of the 1920 statement that it "does not exclude `α = 0`", for which the three-point discrete space is a counterexample. The statement on p. 18 is for a set that is "borné, fermé et dénombrable". If "dénombrable" there means countably infinite, as in Sierpiński's usual usage ("fini ou dénombrable" for at most countable), then `P⁽⁰⁾ = P` is infinite and `α ≥ 1` is automatic, and the sentence attributes to the source an error it does not make. The scan read here does not settle which meaning the paper uses. Can you confirm it from the paper, or soften the sentence to "the statement there carries no explicit hypothesis `α > 0`"?

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsScattered` | empty space; discrete; `ℚ`; Sierpiński space; `ℕ` cofinite | empty: vacuous, true. Sierpiński: `{0,1}` has `1` isolated by `{1}`, singletons by the whole space: true. `ℚ`, cofinite `ℕ`: `s = univ` has no isolated point: false | definition separates the examples | none |
| 1.2 four forms | empty space; Sierpiński; `ℚ`; `[0, ω]` | empty: all four true (`a = 0`). Sierpiński: stages `{0,1}, {0}, ∅`, kernel `∅`: all true. `ℚ`: every stage `ℚ`, kernel `ℚ`: all false. `[0, ω]`: stages `X, {ω}, ∅` | equivalent; no separation axiom used; `Preperfect.perfect_closure` has none at the pin | none |
| 1.3 products | Sierpiński × Sierpiński; `X = ∅`; `[0, ω]²` | route: `(U × V) ∩ A = {(x, y)}` holds with no axiom; `∅ × Y = ∅` scattered | true | none |
| 1.4 continuous images | `X` Sierpiński (non-Hausdorff domain) onto a point; `[0, ω] →` cofinite `ℕ` | Zorn step: `P \ {f(x)} = f(F \ U)` compact, closed in Hausdorff `Y`, so `f(x)` isolated in `P`. T1 target: preimage of `ℕ \ F` open in both cases `0 ∈ F`, `0 ∉ F`; target not scattered | true; Hausdorff needed, compact Hausdorff domain not | none |
| 2.1 countable stabilisation | `X = ∅`; `{0} ∪ {1/(k+1)}`; `ℚ`; non-closed `s = {1/(k+1)}` in `ℝ` | `∅`: `a = 0`. Sequence: kernel `∅` first at `a = 2`. `ℚ`: `a = 0`. Non-closed `s`: `sᵈ[1] = ∅` (relative derivative), `a = 1`. Injection `b ↦ B_b` into a countable basis | true for every `s`; `ω₁` is `ω_ 1` in `Ordinal.{u}` | none |
| 2.2 top derivative | one point; Sierpiński; `[0, ω]`; discrete `ℕ`; `[0, ω₁]` | point: `a = 0`. Sierpiński: `a = 1` (`{0}`, then `∅`). `[0, ω]`: `a = 1`. Discrete `ℕ`: stage 0 infinite, later stages empty, no `a`. `[0, ω₁]`: `a = ω₁`, stage `{ω₁}` | true without T1; compactness needed; stages closed without T1 (isolated points are relatively open) | none |
| 3.1 metrizable | empty; finite; `[0, ω]` | neighbourhood basis at `x`: finite intersections of the `U_y`, countable; cover of `X \ W` by `X \ closure U_y` | true; not closed by `infer_instance` | none |
| 3.2 Mazurkiewicz–Sierpiński | `a = 0`, three points; `n = 0`, `[0, ω]`; `a = 1, n = 1`; `a = 1, n = 2`; uncountable `a` | `a = 0`: 3 points against `[0, 3]` with 4. `n = 0`: `[0, ω]` against `{0}`. `(1,1)`: `[0, ω]`. `(1,2)`: `[0, ω·2]`. Uncountable `a`: stage empty, hypothesis fails | true as stated; both side conditions needed; source Theorem 2.1 has `α > 0` and `K ∼ ω^α·p + 1` | none |
| 3.3 countable ordinals | `m` points; `[0, ω]`; `[0, ω^ω]` | finite: `γ = m − 1`, `[0, m−1]` has `m` isolated points. Infinite: `γ = ω^a·n`, `card ≤ max ℵ₀ (card a)` | true; `γ : Ordinal.{u}` for `X : Type u` | none |
| 4.1 maps onto `[0, 1]` | `K = ∅`; `[0, ω₁]`; Cantor space; `[0, 1]` | `∅`: scattered, no surjection onto a nonempty space. Cantor space: not scattered, binary expansion onto `[0, 1]`. `[0, 1]`: identity | both directions hold; source proves (0) ⇔ (3) through (2) | none |
| 4.2 atomic measures | Dirac mass; zero measure; Dieudonné measure on `[0, ω₁]`; Lebesgue on `[0, 1]` | Dirac: both sides `δ_x`. Zero: `0 = 0`. Dieudonné: point masses `0`, total `1`, `{ω₁}` null but every open neighbourhood has measure `1`: not outer regular. Lebesgue: space not scattered | true with outer regularity and T1 only; chain step `ν F > ν univ − ε` | none |
| C01 `metadata.toml` | the folder's file against the neighbour on main | `topic = "math.GN"` alone; neighbour has `core = true` | key missing | C01 |
| N01 locator of the base case | 1920 paper, printed pages 18 and 19 | statement at MazurkiewiczSierpinski1920 lines 66–69 (p. 18); base case `(1, 1)` at lines 73–75 (p. 19) | page off by one for the proof | N01 |

Downstream use: Mazurkiewicz–Sierpiński (3.2), 6 clauses: countable → Mathlib `Countable`; compact Hausdorff → Mathlib `CompactSpace`, `T2Space`; `a`-th derivative → Mathlib `iteratedDerivedSet` on `univ`; exactly `n` points → `Set.encard`; ordinal interval → `Set.Iic` in `Ordinal.{u}` with the subspace topology (order topology by `orderTopology_of_ordConnected`); homeomorphism → Mathlib `≃ₜ`. Stated in `Suggested.lean`; elaborates.

Downstream use: scattered iff no map onto `[0, 1]` (4.1), 4 clauses: compact Hausdorff → Mathlib; scattered → 1.1 `IsScattered`; continuous map → Mathlib `C(K, unitInterval)`; onto → `Function.Surjective`. Stated in `Suggested.lean`; elaborates.

Downstream use: countable rank (2.1), 4 clauses: second-countable → Mathlib; stages → `iteratedDerivedSet`; kernel → `perfectKernel`; countable ordinal → `a < ω₁`. Stated in `Suggested.lean`; elaborates.

Overlap check: read CantorSetAndCompactMetricSpaces, ArcwiseConnectedness, CountableModelCounting, BorelEquivalenceRelations (main); nothing shared. The open roadmaps OrdinalNotationsAndGoodstein and GlimmEffros, and every other open roadmap, were searched for scattered spaces, the Mazurkiewicz–Sierpiński theorem and countable compact Hausdorff spaces, with no hit; their scope sections were not read. CountableModelCounting's back-and-forth scatteredness is a model-theoretic notion on other carriers; BorelEquivalenceRelations lists Cantor–Bendixson ranks among what it leaves out.

Source independence: 13 passages compared with 3 sources (8 locators and 5 routes or docstrings), none shared; largest share PelczynskiSemadeni1959, 4 of 9 locators; contents compared with PelczynskiSemadeni1959 (preliminaries, main theorem, later sections on `C(Ω)`): independent, the four layers follow the dependencies 1.2 → 2.1, 2.2 → 3.2 → 3.3 and 1.4 → 4.1.

Research link: 4.1 and 4.2 are conditions (3) and (10) of the main theorem of Pełczyński–Semadeni (1959) on `C(Ω)` for dispersed compact `Ω`; 3.2 is Mazurkiewicz–Sierpiński (1920), proved for metric spaces by Álvarez-Samaniego–Merino (2018). Rests on the sources read.

Scope: mainstream mathematics — general topology. Mazurkiewicz–Sierpiński, Fundamenta Mathematicae 1 (1920), and Pełczyński–Semadeni, Studia Mathematica 18 (1959), verified from the running heads of the scans; Álvarez-Samaniego–Merino, Australian Journal of Mathematical Analysis and Applications 16 (2019), from the arXiv journal reference. No cited author is the pull request's author.

- Filed text: none found.
- Source locators checked against the text: 8 (Álvarez-Samaniego–Merino Theorem 2.1 and Definition 1.2; Mazurkiewicz–Sierpiński p. 18 for 2.2 and for 3.2; Pełczyński–Semadeni Lemma 1, and (0) ⇒ (1), (0) ⇔ (3), (0) ⇒ (10) of the Main theorem with the footnote crediting Rudin).
- Library declarations opened at the pins: 37, among them `iteratedDerivedSet`, `iteratedDerivedSet_succ` (`relDerivedSet sᵈ[a]`), `perfectKernel` (`⋂ a, sᵈ[a]`), `perfect_perfectKernel`, `Perfect.subset_perfectKernel` in `Mathlib/Topology/CantorBendixson.lean`; `Preperfect.perfect_closure` in `Mathlib/Topology/Perfect.lean`; `MeasurableSet.exists_isOpen_sdiff_lt` in `Mathlib/MeasureTheory/Measure/Regular.lean`; `Perfect.mk_eq_continuum` in `TauCeti/Topology/MetricSpace/Perfect.lean` (`[PolishSpace X]`). Mathlib's `sum_smul_dirac` needs `[Countable α]` and is no duplicate of 4.2; no notion of scattered space at either pin.
- Cross-roadmap citations resolved: 1 (BorelEquivalenceRelations on main, in the scope section); no section's `*Needs:*` cites another roadmap, so no table of supplier citations is owed.
- Dependency check: `depcheck: 155 roadmaps, 800 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout. Nothing changes outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 10 `sorry` warnings and nothing else; the 11 elaborated signatures were compared with the README statements, none lost a binder. One-tactic probe (`rfl`, `infer_instance`, `simp`, `tauto` after unfolding) on a copy: none of the 10 theorems closes.
- Headline theorems: 2.1, 2.2, 3.1, 3.2, 3.3, 1.4, 4.1, 4.2 of the overview are all stated; none is declared not statable.
- Title and description read against the head: ten theorems, one definition, no roadmap supplier, sources and locators as the README has them; no sentence contradicted.

## Not verifiable

- The journal version of Álvarez-Samaniego–Merino was not read; Theorem 2.1 and Definition 1.2 were checked in the arXiv text, version 2.
- Mazurkiewicz–Sierpiński and Pełczyński–Semadeni were read as OCR of scans: the sentences are legible, several displayed formulas are not.
- The LeanPool files named in the scope section (README lines 381–403) were not opened, so what the README says they contain, and that their derivatives agree with Mathlib's stages, was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the README says an implementer "may reuse or adapt" LeanPool/lean-pool (Apache-2.0, commit c948577) for the converse of 3.2 (README lines 381–399). That repository was not opened; no declaration of `Suggested.lean` was compared with its files.
