# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #3908 at 68557c2)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason. The existence and uniqueness of the attractor of a graph-directed system (3.2) is declared "not a target" because a library outside Tau Ceti proves it, so the predicate `GraphIFS.IsAttractor` on which both theorems of Layer 5 rest has no existence theorem that Tau Ceti can use; the route is already written in 3.2, so the repair is small. The three findings of the previous review are repaired, and every statement, route and Check was recomputed and found correct. There are one small correction and one format note, neither blocking; four licence observations are left to the human reviewers.

## R01 (P2) — The existence and uniqueness theorem for graph-directed attractors (3.2) has no owner: it is handed to a library Tau Ceti does not depend on

After this roadmap is carried out, Tau Ceti would have `GraphIFS.IsAttractor` and two theorems about every attractor (5.1, 5.2), but no way to produce one: the hypothesis "`K` an attractor" of both headline theorems cannot be discharged for any system, and the Examples of Layers 3 and 5 ("the golden-mean system has exactly one attractor", "both of its sets have this Hausdorff dimension") assert what no target proves. Section 3.2 says the theorem "is proved … in google-deepmind/formal-papers as `Dynamics.existsUnique_gdAttractor`" and "is not restated here". I opened that file at the commit named: the theorem is there, without `sorry`, but its conclusion is `∃! D : V → Set X, IsMetricGraphDirected I T Φ c D`, a predicate of that library on separate functions `I`, `T`, `Φ`, `c`. It says nothing about `GraphIFS`, and the Scope itself records that "none of the libraries below is a dependency of Tau Ceti, so every statement credited here that a target needs remains a target". A statement leaves a roadmap when Mathlib, the pinned Tau Ceti or another roadmap has it; none does here (a search of every roadmap on main and every open roadmap pull request for graph-directed systems finds only FractalGeometry's Scope, which lists them as outside it). FractalGeometry keeps the one-vertex case as its target 1.3.

The smallest change: make 3.2 a target again, under its number. Its text already contains the statement with exact hypotheses, the locator (Mauldin and Williams, Theorem 1, p. 812) and a complete route from `Metric.hausdorffEDist_iUnion_le`, `ContractingWith.fixedPoint` and `ContractingWith.fixedPoint_unique'`, all of which exist at the pin; "for orientation" becomes "*Route.*", the line "*Proved in:*" becomes a *Needs:* line, and the credit to formal-papers stays in the Scope as prior formalization. The Summary's sentence "This is formalised elsewhere (Scope) and is not a target here", the heading's "(not a target here)", the Dependencies of Layer 3, the Scope's "whose existence and uniqueness theorem is credited below" and the module docstring of `Suggested.lean` change with it, and so does the third bullet of the pull request's description. The statement is one of the Summary's and is statable at the pins; the following elaborates when added to the file:

```lean
theorem GraphIFS.existsUnique_isAttractor {V ι X : Type*} [MetricSpace X] [CompleteSpace X]
    [Nonempty X] [Finite ι] (G : GraphIFS V ι X) (hsrc : ∀ v, ∃ e, G.src e = v) :
    ∃! K : V → Set X, G.IsAttractor K := by
  sorry
```

## C01 — The locator of 2.1 covers one implication of the three-way equivalence; the strong open set condition is not in the text cited

In 2.1 (lines 190–192) the equivalence of the open set condition, the strong open set condition and `0 < μH[s] K` is followed by "(Schief 1994, as cited by Bishop and Peres; Bishop and Peres, Theorem 9.6.1, pp. 290–293, in `ℝᵈ`)". Theorem 9.6.1 states only that positive measure gives the open set condition (`BishopPeres` lines 12357–12359), and the draft nowhere mentions a strong open set condition (no occurrence of the phrase). The strong form here is the README's own observation in step (5), that `V ⊇ f_v(K)`, which is correct. Saying so at the locator, as 2.2 does for the closure form ("Theorem 9.6.1 … which states that positive measure gives the open set condition; that the set of its Step 5 meets `K` is read off its construction"), would let a reader match the two.

## N01 — The last bullet of 5.2 names `dimH_union` for a union over the vertices

`dimH_union` is the statement for two sets; for the finite family `K v` the pinned declaration is `dimH_iUnion` (same file, a countable index type).

## Verified sound

Previous findings (review of ba1e6e4): R01 repaired (4.2 now reads "Let `V` be nonempty and finite, `ι` finite, and every vertex the source of an edge", the Lean hypothesis is `hsrc : ∀ v, ∃ e, G.src e = v`, the Check reads "Some hypothesis is needed"); R02 repaired (`hsurj` is gone from both Lean statements; 2.1 proves surjectivity from `Continuous.isOpenEmbedding_of_injective`); R03 repaired ("when `Σ rᵢ^s = 1`, `Σ r_w^s` over `π_b` is `1`"); C01, N01, N02, N03 applied.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 word map, cut-set | `x/3`, `(x+2)/3`, words `[0,1]`, `[1,0]` at `0`; `π_b` length bound | `2/9` and `2/3`; `r_(w⁻) > b ≥ r_max^N` forces `|w| ≤ N`; `r_w > b·r_min` | agrees with Lean `foldr` | none |
| 1.2 cover bound | one map (`s = 0`); `{0,1}`; exponent `1/2`; steps (a), (b) | `μH[0]` point `1 ≤` sum; `2 > 1`; `2·2^(−1/2) = √2 ≠ 1`; (b) gives `S + 2η` or `S + 3η` | true | none |
| 1.3 null overlap | `x/2` twice; empty word with one letter; one-letter alphabet | `μH[1]{0} = 0`; overlap length `1/2`; all words comparable | true | none |
| 2.1 Schief, three conditions | `E = 0` with one and two maps; one map; exact overlap; `3x/4` pair; rotation | one map: all hold; two maps on `E = 0`: all fail, `μH[s]{0} = 0`; translations `0,1,3,4,6,9,10,12`; `s = log 2/log(4/3) ≈ 2.41`; `ρ: 0→1→1+i→i→0` | true; steps (0)–(5) recomputed | C01 (locator) |
| 2.1 surjectivity | similarity of ratio `r > 0` | range open (Tau Ceti, read at the pin), closed (antilipschitz), `E` connected | provable | none |
| 2.2 closure of interior | `n = 0`; `(x+d)/3`; gasket projection; Cantor set | `K = E`; `[0,1]`; first coordinates `0, 1, 1/2` give `t/3, t/3+2/3, t/3+1/3`; `s ≠ 1` | true | none |
| 3.1 attractor predicate | one vertex; vertex without edge; golden mean | constant family ⇔ attractor; empty union; `K₁ = K₁/2 ∪ (K₁/4+1/2) ⊆ [0,1/3] ∪ [1/2,2/3]` | determines the object | none |
| 3.2 existence, uniqueness | empty `V`; empty `X`; outside statement opened | empty family; no nonempty set; outside conclusion is on `IsMetricGraphDirected`, not `GraphIFS` | true, unowned | R01 |
| 4.1 matrix, Perron root | one vertex; no loop; empty `V`; golden mean | `(Σ rᵢ^β)`; `(0)` not irreducible (`IsSStronglyConnected`, positive length); `Φ = 0`; `2^(−β)(1+√5)/2` | agrees with Mathlib | none |
| 4.2 exponent | loop; 2-cycle; golden mean; triangular Check; edge `1→2`; route (i)–(iv) | `r^β`; `(rt)^(β/2)`; `0.6942`, `(φ+1, φ) = φ(φ,1)`; crossing `log 2/log 1.5 = 1.7095`, `s = 1.2619`, other branch `0.834 < 1`; `Φ = 0` | true | none |
| 5.1 finite measure | reducible Check; `s = 0`; empty `V` | `2ⁿ` disjoint copies of measure `2^(−n−1) μH[s] C`, total `∞`; `C = max 1/v₀`; `Φ(s) = 1` impossible | true | none |
| 5.2 positive measure, dimension | one vertex; golden mean; two components; cycle; wrong ratios; steps (a)–(d) | images `(0,1/2)`, `(1/2,3/4)`, `(0,1/2)`; `Φ(1) = max(2/3,1)`, `dim K₁ = 0.63 < 1`; `μH[0] = 1`; `s = 1 ≠ 0.63`; count `c = (1+D)ⁿ μ(B)/(r_minⁿ m)` | true | N01 |

- Downstream use: Schief's theorem (Summary; 2.1), 8 clauses: finite index → `Fintype`; similarity system → `IFS.IsSimilarity` (FractalGeometry 4.1, copied); finite-dimensional real normed space → Mathlib; attractor → `IFS.IsAttractor` (FractalGeometry 1.1; existence FractalGeometry 1.3); `Σ rᵢ^s = 1` → FractalGeometry 4.1; open set condition → FractalGeometry 4.4; strong condition → 2.1; `μH[s]` → Mathlib.
- Downstream use: theorem of Mauldin and Williams (Summary; 5.2), 8 clauses: system → `GraphIFS` (3.1); similarity → 3.1; strong connectivity → 4.1; open set condition → 5.2; attractor predicate → 3.1; an attractor exists → no provider (R01); `Φ(s) = 1` → 4.1, existence 4.2; `μH[s]`, `dimH` → Mathlib.
- Source locators checked against the text: 13 (Bishop and Peres: Proposition 2.1.3(i)–(iii) on printed p. 50, Theorem 9.6.1 pp. 290–293, Corollary 9.6.2 p. 293, the gasket pp. 293–294, Lemma A.2.4; Mauldin and Williams: (3), (5), Theorems 1–3 pp. 812–813, proof of Theorem 1 p. 815, Lemma V p. 820, (69)–(71) p. 821); all at the stated places.
- Library declarations checked at the pin: 26 of Mathlib by `#check` (all exist; `Matrix.IsIrreducible` is nonnegativity with `Quiver.IsSStronglyConnected`), 5 of Tau Ceti read in source (`PerronFrobenius/Irreducible.lean`, `Positive.lean`, `Nonnegative.lean`, `Singular/InvarianceOfDomain.lean`), with the hypotheses the contracts give.
- Cross-roadmap citations resolved on main: FractalGeometry 1.1, 1.3, 2.2, 4.1, 4.2, 4.4 and its Scope; the five copied definitions agree with its `Suggested.lean`.
- Outside credits: 16 of 16 declarations named in the Scope exist in the files named at the commits named (formal-papers `73c76b4ba`, formal-papers-2026 `061e36e45`, lean-fractal-geometry `2f3f2589c`), none of the eleven files contains `sorry`; five statements read and as described.
- Elaboration: `Suggested.lean` gives 7 `sorry` warnings and nothing else; elaborated signatures compared with the README (no binder lost, generality equal); the one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`) closes none of the 7 theorems.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no change outside the folder; the automatic checks all passed.

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), SelfAffineCarpets, DimensionOfBrownianPaths, DimensionOfMeasuresAndDigitSets (open); shared objects are the iterated function system, its attractor, the similarity condition, the open set condition and the similarity dimension, owner FractalGeometry, copied and cited here; nothing else shared.

Source independence: 8 passages compared with 2 sources (the statements and proofs at Proposition 2.1.3, Theorem 9.6.1 Steps 1, 3, 4, 5, Corollary 9.6.2, Mauldin–Williams Theorems 1–3 and (69)–(71)), none shared beyond formulas; largest share MauldinWilliams1988, 10 of 17 locators; contents compared with MauldinWilliams1988 (no sections; Theorems 1–3 in sequence): Layers 3–5 keep that order because the *Needs:* lines of 4.1, 5.1 and 5.2 force it, with routes of their own: independent.

Research link: Layer 2 is the theorem of Schief 1994 (after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams 1988 for strongly connected graphs. Rests on the README and on Bishop and Peres, Section 9.6.

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122): not read; the README cites it only through Bishop and Peres.
- That formal-papers-2026's `IsContractingSimilitudeSystem` includes surjectivity: its definition is in a file not opened.
- "No outside statement of 1.3 or 5.1 was found" and the description's negative searches of other outside libraries: a negative over whole repositories was not checked.

## Source issues

- **Misprint** in BishopPeres at Theorem 9.6.1, proof of Step 4, p. 293: the source says the strings `jτ` range over the cut-set indexed by the diameter of `G_v`; it should be the cut-set indexed by the diameter of `G_(iσv)`, as its next sentence has; affects nothing.
- **Misprint** in BishopPeres at Section 2.9 (Notes), p. 77: the source says Schief's theorem will be proven in Chapter 8; it should be Chapter 9 (Section 9.6); affects nothing.
- **Gap** in BishopPeres at Theorem 9.6.1, proof of Step 1, p. 291: the source bounds the measure of a union of two cylinders by a cover of unrestricted diameters and cites part (i) of Proposition 2.1.3; it should cite part (ii), for a measurable subset of the attractor; affects the proof.

## For the human reviewers

- Licence: the main source of Layers 1 and 2 is the draft of 1 December 2015 of Bishop and Peres on the first author's course page; its numbering and pages may differ from the published book (README References).
- Licence: the Mauldin and Williams text is a journal scan hosted on the first author's page (README References).
- Licence: the route of 2.1 keeps the five-step division and the notation of the source's proof (`Γ(v)`, `G`, `G*`, `π_b`, `θ`, `δ`); no sentence is shared (`BishopPeres` lines 12373–12455).
- Licence: `GraphIFS.strictAnti_perronRoot`, `perronRoot`, `weightMatrix` and `wordMap` share name stems with google-deepmind/formal-papers (`GeometricGraphDirected/Dimension.lean`, `strictAnti_perronRoot_ggdcWeightMatrix`); the statements differ (a simple graph with an adjacency predicate there, a multigraph structure here).
