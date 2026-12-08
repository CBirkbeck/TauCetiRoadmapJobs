# Review of ParetoEfficiencyAndScalarization (pull request #4756 at 51654c9)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eleven stated results were recomputed on degenerate and separating instances (no objectives, one objective, the parabola and three-point problems, the `y² ≤ 0` constraint) and each route was read as a proof; the statements, the Checks and the Lean signatures agree, and the supplier statements exist on main as cited. There is one small correction (several targets carry no source locator) and two format notes, none blocking, and one question about an attribution. Two matters are left to the human reviewers: the declared overlap with a public Apache-2.0 formalization, and the fact that the four primary papers were cited without being read.

## C01 — Seven targets cite no theorem number, and three of them cite no source at all

A reader who wants to compare a statement with the literature has nothing to open for 1.3 (existence), 4.1 (positive weights for linear problems) and 5.2 (Kuhn–Tucker under MFCQ), which name no source, and only a paper or a book without a place in it for 2.1, 2.2 and 2.3 ("Geoffrion, 1968") and 3.1 ("Chankong and Haimes, 1983"). The References list gives a locator only for Benson (Theorem 3.2), Emmerich–Deutz and Huong.

No stated result depends on this, since each route is written out in full. The smallest change is to add the theorem number where the text can be read, and otherwise to say at the target that the statement is proved here and the work is cited for attribution only, as 1.4 and 4.2 already do through Huong §1.

## N01 — Three Checks report an experiment instead of a computation

The first Check of 2.1, the first of 3.1 and the second of 3.2 ("On random finite problems with up to four objectives …") give no instance a reader can evaluate. One explicit problem with its values would serve, for example for 2.1 the three-point problem `(1, 0), (0, 1), (3/5, 3/5)` with `w = (1, 2)`, minimizer `(1, 0)`, and the bound `M = 2 · 2 / 1 = 4` against the only ratio `1/1`.

## N02 — The Dependencies line of Layer 1 chains 1.3 after 1.2

"1.1 → 1.2 → 1.3, 1.4" (line 177) reads as if 1.3 needed 1.2, while its own Needs line (line 124) lists 1.1 only, which is what the route uses.

## Questions for the author

- 2.3 calls the nonnegative-weights characterization of weak efficiency "the weak-efficiency half of Geoffrion's weighted-sum theorem, 1968" (lines 243–244). Does Geoffrion's paper state a result on weak efficiency? I could not open it (the publisher's page is closed to the sources service), and the two texts I could read attribute to it only the definition of proper efficiency and the positive-weights theorem. If it does not, the sentence should name the result without that attribution.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsEfficient`, `IsWeaklyEfficient` | `ι` empty; one objective; `{(1,0),(0,1),(1,1)}` | Empty: efficient ⇔ `x ∈ S`, weak fails at `y = x` (both proved in Lean against the file). `(1,1)`: dominated by `(1,0)`, yet weakly efficient. | agrees with bullets and Check | none |
| 1.2 `IsProperlyEfficient`, Benson's cone | parabola `f t = (t, t²)` on `[−1,0]`; `ι` empty | At `y = −1/N`: gain `1/N`, loss `1/N²`, ratio `N`. `N•(f(−1/N) − f 0) = (−1, 1/N) → (−1, 0)`. `t<0`: `2|t|s + s²` minimal at `s = t`. | agrees | none |
| 1.2 wrong variant: convex cone | `(0,0), (−2,1), (1,−2)`, `x = a` | Sum of the two differences `(−1,−1) ≤ 0`, nonzero, in the convex cone; `a` efficient in a finite problem, hence proper. | variant excluded by the README's own example | none |
| 1.3 `exists_isEfficient_le` | `S = (0,1]`, `f t = (t,t)`; compact image | Lower section of `f 1` is `{(t,t): 0<t≤1}`, not closed; `t/2` dominates `t`. Route: minimizer of coordinate sum on `K`; differences ≥ 0 with sum ≤ 0 vanish. | true as stated | none |
| 1.4 Geoffrion ⇔ Benson | one objective; `ι` empty; route both ways | Forward: limit gives `−z i ≤ M z j ≤ 0` against `z i < 0`. Back: `z_n = max(t_n d_n, −1)`, `z_n i = −1`, positive coordinates `< 1/n`, limit `≤ 0` with `z i = −1`. | true, no convexity used | none |
| 2.1 `isProperlyEfficient_of_isMinOn` | `p = 1`; zero weight `w = (1,0)` on `(0,0),(0,−1)` | `M = p·max w/min w`; `w·d < −w_i a + ((p−1)/p) w_i a ≤ 0`. `p = 1`: `M = 1`, no `j`. Zero weight: both minimize, `a` dominated by `b`. | true; positivity needed | none |
| 2.2 `isProperlyEfficient_iff_exists_pos_isMinOn` | parabola at `0`; `(1,0),(0,1),(3/5,3/5)`; `ι` empty | Parabola: minimizer `max(−1, −w₀/2w₁) < 0`. Three points: `0.6(w₀+w₁) > (w₀+w₁)/2 ≥ min(w₀,w₁)`. Separation: `φ(−e_k) < u < v < 0`, so `w_k > 0`. | true; convexity needed | none |
| 2.3 `isWeaklyEfficient_iff_exists_nonneg_isMinOn` | `ι` empty; parabola at `0` | Empty: left side false, `w ≠ 0` impossible. Parabola: `w = (0,1)` minimizes `s²` at `0`. Separation gives `u = 0`, `w_k ≥ 0`, `φ(−1) < 0`. | true | none |
| 3.1 `isEfficient_iff_exists_forall_isMinOn` | `ι` empty; one objective; `(0,0),(0,−1)`, `ε = (0,5)` | Empty: both sides `x ∈ S`. One objective: constraint vacuous, minimizer. Two points: `a` passes `l = 0` (0 vs 0), fails `l = 1` (0 vs −1). | true, also for infinite `ι` | none |
| 3.2 Chebyshev | three-point problem, `z = 0`; `(1,1/2),(1,0)`, `z = (−1,−1)` | Weights `(5/3,5/3)`: values `5/3, 5/3, 1`. Second: values `max(2,3/2) = 2`, `max(2,1) = 2`; `a` weakly efficient, dominated by `b`. | true; `Nonempty ι` is in scope | none |
| 4.1 linear, positive weights | `P = {y ≥ 0, y₀+y₁ ≥ 1}`, `C = 1`; Farkas shape | Farkas on `−Mᵀ`, `Cᵀ1`: alternative is `A_I d ≤ 0`, `C d ≤ 0`, `∑(Cd) < 0`. `w = 1+v`, `w·Cy = −u·A_I y ≥ −u·b_I = w·Cx`. `(2,0)` dominated by `(1,0)`. | true; matches supplier statement | none |
| 4.2 efficient ⇔ proper (linear) | parabola (non-linear control) | 4.1 then 2.1; converse by definition. Not closed by `rfl`, `simp` or unfolding. | true | none |
| 5.1 Fritz John | `f y = (y,−y)`; `g = y²`, `f = (y,y)`; `ρ` empty | `w=(1,1)`: `1 − 1 = 0`. Second: `w₀+w₁ = 0` forces `w = 0`, `μ = 1`, `g'(0) = 0`. At `(0,1)`: `μ₀ = ∑ μ'(inl k)`. `ρ` empty: hypothesis unsatisfiable. | true; reduction fits supplier's hypotheses | none |
| 5.2 Kuhn–Tucker under MFCQ | `g = y²` at `0` | No `d` with `g'(0)d < 0`; `w₀+w₁ = 0` contradicts `∑ w = 1`. Route: `w = 0` ⇒ `μ_i g_i'(x)d = 0` ⇒ `μ = 0` ⇒ `ν = 0`. | true; MFCQ needed | none |
| `feasibleSet`, `MFCQ` | compared with NonlinearProgrammingOptimality `Suggested.lean` | Bodies identical character for character; both drop the same unused binders. | faithful copies | none |

- Source locators checked against the text: 11 (Emmerich–Deutz Definition 74, Theorems 71 and 75, §5.4 after Lemma 76; Huong §1 twice, §2, Propositions 3.1 and 3.2, Theorems 3.3 and 5.1). All support what the README attributes to them.
- Library declarations opened at the pin: 18, all present under the cited names (`Topology/Order/Compact.lean`, `Topology/Sequences.lean`, `Data/Fintype/Pigeonhole.lean`, `Analysis/Convex/Topology.lean`, `Analysis/Convex/Hull.lean`, `Analysis/LocallyConvex/Separation.lean`, `LinearAlgebra/Pi.lean`, `Analysis/Calculus/FDeriv/{Comp,Prod,Basic}.lean`, `Topology/Constructions.lean`, `Topology/Algebra/Monoid.lean`). No efficiency, scalarization or multiobjective declaration in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: 4 (ConvexAnalysisAndDuality 1.4 `exists_nonneg_mulVec_eq_iff`; NonlinearProgrammingOptimality 1.1 `feasibleSet`, 1.2 `MFCQ`, 2.2 `exists_fritzJohn`), each with the statement the README assumes.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eleven `sorry` warnings, nothing else. Elaborated types of all 19 declarations compared with the README: equal generality; the two definitions flagged as losing binders use none of them.
- One-tactic probe on a copy of the file (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`): none of the eleven theorems closes. No padding.
- Downstream use: 2.2 (Geoffrion), 5 clauses: feasible set and objectives → Conventions; finite `ι` → `Fintype`; convex upper image → 1.2 `upperImage`, Mathlib `Convex`; proper efficiency → 1.2; positive-weight minimizer → Mathlib `IsMinOn`, `⬝ᵥ`.
- Downstream use: 1.4 (Benson), 3 clauses: proper efficiency → 1.2; Benson's cone → 1.2 with Mathlib `closure`, pointwise `•`; finiteness → `Fintype ι`. Downstream use: 5.2, 5 clauses: `E` → Mathlib; constraints → local copies of NonlinearProgrammingOptimality 1.1, 1.2; local weak efficiency → 1.1; smoothness → Mathlib `fderiv`, `HasStrictFDerivAt`; multipliers → stated in the conclusion. Statements taken from the README's Summary (it names no consumer).

Overlap check: read NonlinearProgrammingOptimality, ConvexAnalysisAndDuality, GeneralEquilibriumTheory, SupportVectorMachines; the feasible set and MFCQ are owned by NonlinearProgrammingOptimality and Farkas' lemma by ConvexAnalysisAndDuality, both cited; efficiency, proper efficiency and the scalarizations occur in no other roadmap, open or on main (searched by object).

Source independence: 9 passages compared with 2 sources, none shared; largest share Huong2023, 6 of 11 locators; contents compared with Huong2023 and EmmerichDeutz2024: independent (the first-order layer comes last here and before scalarization in the notes; Benson's characterization and the linear layer have no counterpart chapter). Geoffrion 1968, Benson 1979, Isermann 1974 and Chankong–Haimes 1983 could not be read.

Research link: The headline targets are Geoffrion (1968), Benson (1979, Theorem 3.2) and Isermann (1974); Huong (2023) builds approximate proper efficiency on Benson's characterization and the linear case (its §3 and §5). Rests on the README's references and on Huong2023 §1.

## Not verifiable

- Geoffrion 1968, Benson 1979: publisher DOI not resolved by the sources service; no open copy found.
- Isermann 1974: publisher page refused access; no open copy found.
- Chankong–Haimes 1983: a book with no open copy; not requested since no locator is cited.
- The parenthetical on the density theorem in Scope: no source cited, not checked.
- The Lean-Microeconomics declarations named in Scope: not opened. Of the PaperLib declarations, only those of `Basic.lean` and `ProperEfficiency.lean` were opened, and they match the README's description.

## Source issues

- **Misprint** in EmmerichDeutz2024 at Theorem 75, printed p. 61: the source says the scalar problem minimizes the plain sum of the objectives; it should be the weighted sum with the positive weights just introduced; affects nothing.
- **Misprint** in Huong2023 at §2, Geoffrion's definition, printed p. 5 (and again in the proof of Proposition 3.2, p. 8): the source says the competing point ranges over the cone `K`; it should be the feasible set `X`; affects nothing.

## For the human reviewers

- **Licence.** `Suggested.lean` shares the names `IsEfficient`, `IsWeaklyEfficient`, `upperImage`, `IsBensonProperlyEfficient` with google-deepmind/formal-papers, `PaperLib/Optimization/Multiobjective/{Basic,ProperEfficiency}.lean` (Apache-2.0 per the README); bodies and binder names differ. README lines 484–537 declare it.
- **Scope.** The README states that PaperLib already proves versions of most targets (lines 484–517); the headline theorems date from 1968–1983. Whether restating them for Tau Ceti is wanted is yours to decide.
- **Not tested.** The four primary works (Geoffrion 1968, Benson 1979, Isermann 1974, Chankong–Haimes 1983) were read neither by the author nor in this review; wording and attribution were checked only against Emmerich–Deutz (lecture notes) and Huong (arXiv preprint).
