# Review of SorgenfreyLineAndClassicalCounterexamples (pull request #3209 at 011fcad)

**Verdict:** accepted

**Summary.** Accepted: no statement, route, Check or example was found false, and every statement of `Suggested.lean` agrees with its README statement and elaborates with `sorry` as the only warning. The routes of 1.2–1.6, 2.2, 2.3 and 3.1–3.3 were re-derived, the finite counts of the Checks of 3.1 and 3.3 were recomputed and agree, and the locators into Bowron, Chodounský, Kalemba–Plewik and Gardner's notes were read at their places; Sorgenfrey 1947 and Jones 1937 could not be read. There are three format notes, none blocking. Two questions are left for the human reviewers: the relation to Mathlib's `Counterexamples` and `Archive` libraries, and the scope.

## N01 — Two Mathlib names are given without their namespace

In the supplier contracts and in the Examples of Layer 1 (lines 180, 440, 442), `metrizableSpace_of_t3_secondCountable` and `instSeparableSpaceProd` are declared inside `namespace TopologicalSpace` at the pin, so a search for the bare names as written finds nothing at the root. Write `TopologicalSpace.metrizableSpace_of_t3_secondCountable` and `TopologicalSpace.instSeparableSpaceProd`.

## N02 — Three sentences narrate how the text was produced

"Both counts were recomputed in an exact model of the subsets of `ℝ` …" (Examples of Layer 3, lines 369–371), "it is re-proved here because that file cannot be imported" (1.6, lines 163–164) and "the book itself was not consulted" (References, line 478) describe the work, not the mathematics. The first would read as a Check if it said what the model is and what it gives (the seven sets of the closure–interior orbit are short enough to list: `s`, `[0,2] ∪ {3} ∪ [4,5]`, `(0,1) ∪ (1,2)`, `[0,2]`, `(0,2) ∪ (4,5)`, `[0,2] ∪ [4,5]`, `(0,2)`); the other two could be dropped or put timelessly ("the numbering is that of the notes").

## N03 — The README names no reader for its statements

No sentence says which later theory or roadmap uses the two spaces or the orbit bounds. Two open roadmaps, MetrizationTheorems (its Checks on pseudometrizability and on T₃ non-metrizable spaces) and CardinalInvariantsOfTopologicalSpaces (the Check on the cellularity of the Sorgenfrey line), quote Sorgenfrey-line facts from Mathlib's `Counterexamples/SorgenfreyLine.lean` and remark that it is not importable. If the type `Sorgenfrey` here is meant to serve such Checks, a sentence in the scope section saying so (and that first countability, separability and non-metrizability then follow from 1.1 and the Examples of Layer 1) would tell an implementer what the type is for.

## Verified sound

Adversarial table.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 definition, clopen `[a, b)` | `b ≤ a`; `a < b`; open intervals as the wrong variant | `b ≤ a`: `Ico` empty, the two unions cover `ℝ`; `a < b`: complement `(−∞,a) ∪ [b,∞)`; open intervals give `ℝ`, `[0,1]` compact uncountable | true; Check separates the variant | none |
| 1.2 hereditarily Lindelöf | lemma with `x < y` in `V \ W`; `V = ∅`; reduction lemma at the pin | `y ∉ (x, b(x))` gives `y ≥ b(x)`, intervals disjoint; `HereditarilyLindelofSpace.of_forall_isOpen` takes `∀ s, IsOpen s → IsLindelof s` | route sound; [Ga30] Example 3 gives Lindelöf for the line (Ga30 lines 90–110) | none |
| 1.3 `T6Space` | class at the pin; closed `F = univ`; `F` proper | `T6Space` = `T0Space` + `PerfectlyNormalSpace` (normal, closed ⇒ Gδ); `F = ⋂ (C n)ᶜ` with `C n` clopen | matches README; [Ga31] Example 2 gives normality (Ga31 lines 82–92) | none |
| 1.4 paracompact | universe of the index; disjointification `D n` | `ParacompactSpace` wants `β : Type v`, here `Type 0 ∋ ℕ`; `D n` clopen, disjoint, cover, `D n ⊆ C n` | route sound; [Ga41] Theorem 41.5 and Example 4 as cited (Ga41 lines 101, 111–117) | none |
| 1.5 compact ⇒ countable | `K = ∅`; `K ∩ (−∞, x) = ∅`; `x < y` in `K` | cover `(−∞, x − 1/(n+1))` increasing with union `(−∞, x)`; `x ≤ y − δ(y)`, intervals disjoint | true | none |
| 1.6 plane not Lindelöf, not paracompact | points with `x + y > 0`, `< 0`; box at `(x, −x)` | sums `≥ x + y > 0`; sums `< x + y + 2δ = 0`; `u ≥ x`, `−u ≥ −x` ⇒ `u = x`; Jones' lemma needs `SeparableSpace`, closed, discrete, `𝔠 ≤ #s` | true; [Ga30] Example 4, [Ga41] Example 4 as cited | none |
| 2.1 definition | `r > 0`; `r = 0`; `r < 0`; first family not cut down to `E` | `D(t,r)`: `|q − (t,0)|² < 2 r q.2`, so `q.2 > 0`; `r ≤ 0`: disc empty, singleton open; uncut discs are open already by 2.1.1, same topology | Lean body equals the Conventions; Check excludes `r ≤ 0` | none |
| 2.2 `T35Space` | `p ∈ E`; `p = (t,0)`; axis point `t' ≠ t`; `ε ∈ (0,1]` | class wants `f p = 0`, `f = 1` on `K`, and `f = 1 − g`; off `D(t,r)`: `|q−p|² ≥ 2 r q.2`, `g = 0`; on `D(t, εr)`: `g > 1 − ε` | true; [Ch] §1 first sentence, p. 38 (Ch line 47) | none |
| 2.3 separable, not normal | axis point with no generating set chosen; `L` | smallest tangent disc is a nonempty Euclidean open subset of `E`; `{(t,0)} ∪ D(t,1)` meets `L` in one point; `#L = 𝔠` | true | none |
| key identities `kiki = ki`, `ikik = ik` | derivation; all closure operators on ≤ 4 points | `k i y ≤ k y = y` and `k i x ≤ k i k i x`; 1, 2, 7, 61, 2480 operators enumerated | hold | none |
| 3.1 bound 14 | multiplication table of `W`; `n = 0..4`; one-element algebra | 14 products all in `W`; largest orbits 1, 2, 4, 8, 10; `{⊥}` | true; Checks true | none |
| 3.2 bound 7 | `n = 0..4`; the fourteen-set of `ℝ` | largest closure–interior orbits 1, 2, 3, 5, 5; seven distinct sets for the fourteen-set | true; sharp in `ℝ` | none |
| 3.3 bound 10 | topologies on ≤ 4 points; `ℝ` | 1, 1, 4, 29, 355 topologies; 1, 1, 4, 26, 255 extremally disconnected; largest orbits 1, 2, 4, 6, 8; `kik = ik`, `iki = ki` | true; [Bo] Table 4 has 10 for the type (Bo line 418) | none |
| Examples of Layer 1 | not locally compact, not σ-compact, not metrizable, not second countable | `[x, y)` uncountable against 1.5; metrizable square would be paracompact against 1.6; T₃ + second countable ⇒ metrizable | true | none |
| Lean ↔ README | all 12 declarations, elaborated types | each type equals its README statement; no section variables in the file | agree | none |

- Source locators checked against the text: 13 ([Bo] p. 1, §2.1, footnote 8, Table 4 p. 9, Corollary 14 p. 33; [Ch] p. 37, §1 p. 38; [KP] §3.1; [Ga30] Examples 3, 4; [Ga31] Example 2; [Ga41] Theorem 41.5, Example 4); 2 not readable.
- Library declarations opened at the pin: 19 cited names elaborated with `#check`, all present with the stated hypotheses; the classes `T6Space`, `PerfectlyNormalSpace`, `T35Space`, `CompletelyRegularSpace`, `ParacompactSpace`, `ExtremallyDisconnected` read in their files.
- Mathlib's `Counterexamples/SorgenfreyLine.lean`, `Counterexamples/Omega1Space.lean`, `Archive/Kuratowski.lean` and `Archive/Examples/Kuratowski.lean` read at the pin: the README's description of each is accurate; none states 1.2–1.6 (the Sorgenfrey file lists paracompactness as a TODO), and the Archive bound is for topological closure with `Set.ncard`.
- Cross-roadmap citations: none in the README; no supplier table is needed. Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (10 of them). One-tactic probe (`infer_instance` on the six class statements, `simp` or `simp_all` on the four others): none closes.
- Automatic checks: all passed; the bare `import Mathlib` is noted by them as form only.
- Downstream use: 1.6 (the square of the Sorgenfrey line is neither Lindelöf nor paracompact), 4 clauses: the type → 1.1; product topology → Mathlib's instance (checked by `inferInstance`); `LindelofSpace` → Mathlib; `ParacompactSpace` → Mathlib.
- Downstream use: 2.2 with 2.3 (a separable completely regular space that is not normal), 4 clauses: the type and topology → 2.1; `T35Space` → Mathlib; `SeparableSpace` → Mathlib; `NormalSpace` → Mathlib. Downstream use: 3.1, 4 clauses: Boolean algebra → Mathlib; `ClosureOperator` → Mathlib; the orbit → `Relation.ReflTransGen` with the two moves, in the statement; the count → `Set.encard`.

Overlap check: read MetrizationTheorems, CardinalInvariantsOfTopologicalSpaces, RingsOfContinuousFunctions, BooleanAlgebrasAndStoneDuality, ScatteredSpacesAndCantorBendixsonRank; nothing shared (the first two mention the Sorgenfrey line in Checks only and own no statement on it; BooleanAlgebrasAndStoneDuality uses `ExtremallyDisconnected` for Stone spaces and owns no orbit bound). No roadmap on main is close.

Source independence: 9 passages compared with 4 sources ([Ga30] Examples 3 and 4, [Ga31] Example 2, [Ga41] Example 4, [Ch] p. 37 and §1, [KP] §3.1, [Bo] p. 1 and footnote 8), none shared beyond formulas the mathematics forces (the boxes `[a, a+1) × [−a, −a+1)`); largest share [Bo], 7 of 18 locators; contents compared with [Bo] (sections on the closure–complement–boundary monoid) and with the three sections of Gardner's notes: independent, the order 1.2 → 1.3 → 1.4 being forced by the Needs lines of 1.3 and 1.4. [So] and [Jo] could not be read.

Research link: Layer 3 states the bounds studied in Bowron (2024) on Kuratowski monoids and their space types (Table 4); Layer 2 is the space whose pairs of closed sets not separated by open sets Chodounský (2007) characterises and which Kalemba–Plewik (2017) use to build regular, not completely regular spaces. Rests on the sources read.

## Not verifiable

- [So] Sorgenfrey 1947, pp. 631–632 (cited in 1.4 and 1.6, including "for the non-negative half-line" and the Baire category argument): the publisher's page and file refuse automated access and no other legal copy was found.
- [Jo] Jones 1937, Theorem 1, p. 671 (cited in 2.3): the same. The statement used is Mathlib's `IsClosed.not_normal_of_continuum_le_mk`, which was read at the pin.

## Source issues

- **Misprint** in Ga30 at Example 3, p. 5: the source writes the union defining the set `C` with a capital letter for the left endpoint of the open intervals; it should be the lower-case endpoint `a_α` of the covering intervals; affects nothing.

## For the human reviewers

- **Scope.** The headline theorems are classical textbook counterexamples (1922–1947). The refereed sources are [So], [Jo], [Ch] (2007) and [Bo] (2024); Layer 1's locators are mostly into R. Gardner's unpublished lecture notes on Munkres' textbook.
- **Licence.** Gardner's notes (faculty.etsu.edu) follow Munkres' *Topology* section by section with its numbering; the README cites the notes and says the book was not read. No wording of the notes was found in the README.
- **Not tested / duplication.** Mathlib's `Counterexamples` library already has a Sorgenfrey line type (with other theorems) and `Archive` the bound 14 for topological closure. Both are `lean_lib`s of the Mathlib package with no built objects in this environment; the roadmap defines its own type.
