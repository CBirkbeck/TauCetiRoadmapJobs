# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #3908 at ba1e6e4)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, all small to repair. Target 4.2 is stated only for strongly connected graphs although the theorem it cites (Mauldin and Williams, Theorem 2) holds whenever every vertex is the source of an edge, and its Check calls strong connectivity necessary; the surjectivity hypothesis of Schief's theorem (2.1, 2.2) is a consequence of the other hypotheses, because the pinned Tau Ceti has invariance of domain; and one sentence of 1.1 asserts an equality of sums that fails unless `Σ rᵢ^s = 1`. There are one small correction and three format notes, none blocking. Every route was recomputed and found correct apart from these points; two questions (the draft numbering of the main source, and the closeness of the route of 2.1 to its source's proof) are left to the human reviewers.

## R01 (P2) — Target 4.2 assumes strong connectivity, but the theorem it cites holds whenever every vertex is the source of an edge, and its Check calls strong connectivity necessary

An implementer who follows 4.2 proves less than the source states, and the reducible case that the Scope names as the next step (Mauldin and Williams, Theorem 4) needs exactly the part left out. Theorem 2 of Mauldin and Williams (p. 812) is stated for every construction graph; its proof (p. 819) uses only condition 2(a) of p. 811, that each vertex has an edge leaving it, to get `Φ(β) > 0` and `Φ(0) ≥ 1` (`MauldinWilliams1988` lines 46, 93–95, 372–386). The README's own Check in 5.1 is a witness: for vertices `1`, `2` with edges `1 → 1` (two), `1 → 2`, `2 → 2` (two), all of ratio `1/3`, the graph is not strongly connected, yet `Φ(β) = 2 · 3^(−β)` is continuous, strictly decreasing, `Φ(0) = 2 ≥ 1` and `Φ(s) = 1` exactly at `s = log 2 / log 3`. So the sentence in the Checks of 4.2, "Strong connectivity is needed: one edge `1 → 2` …", is not what that example shows: there vertex `2` is the source of no edge.

The smallest change: state 4.2, the Summary's sentence on the spectral radius, and `GraphIFS.strictAnti_perronRoot` for `V` nonempty and finite, `ι` finite and every vertex the source of an edge (`∀ v, ∃ e, G.src e = v`) in place of `G.IsStronglyConnected`, and reword the Check to "some hypothesis is needed: … vertex `2` is the source of no edge". The route of 4.2 survives with two pinned declarations of `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean` in place of the positive eigenvector: `Matrix.exists_mulVec_eq_smul_of_nonneg` gives `w ≥ 0`, `w ≠ 0` with `A_(β+ε) w = Φ(β+ε) w`, and `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`, applied to `r_max^ε A_β` and `Φ(β+ε) w ≤ r_max^ε A_β w`, gives `Φ(β+ε) ≤ r_max^ε Φ(β)`; the lower bound is symmetric, `A_0 𝟙 ≥ 𝟙` gives `1 ≤ Φ(0)` by the same declaration, and positivity of `Φ` follows from the two bounds and `Φ(0) ≥ 1`. Layers 5.1 and 5.2 keep strong connectivity, which their Checks show they need.

## R02 (P2) — The surjectivity hypothesis of 2.1 and 2.2 follows from the other hypotheses: the pinned Tau Ceti proves invariance of domain

Both headline theorems of Layer 2 ask the user for `hsurj : ∀ i, Function.Surjective (F i)`, and the Scope justifies it by "Mathlib has no invariance of domain, so the hypothesis is kept" (line 618). Tau Ceti, which the roadmap already consumes, has it: `Continuous.isOpenEmbedding_of_injective` in `TauCeti/AlgebraicTopology/Singular/InvarianceOfDomain.lean` (a continuous injection between manifolds charted on finite-dimensional real normed spaces of equal dimension is an open embedding). A similarity of ratio `r > 0` of `E` is continuous and injective, so its range is open; the range is closed because the map is a closed embedding; `E` is connected. The following elaborates at the pins with no error:

```lean
import Mathlib
import TauCeti.AlgebraicTopology.Singular.InvarianceOfDomain
example {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (f : E → E) (r : ℝ) (hr : 0 < r) (hf : ∀ x y, dist (f x) (f y) = r * dist x y) :
    Function.Surjective f := by
  have hlip : LipschitzWith ⟨r, hr.le⟩ f := LipschitzWith.of_dist_le_mul fun x y => (hf x y).le
  have hanti : AntilipschitzWith ⟨r⁻¹, (inv_pos.2 hr).le⟩ f :=
    AntilipschitzWith.of_le_mul_dist fun x y => by
      rw [hf x y]; show dist x y ≤ r⁻¹ * (r * dist x y)
      rw [← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]
  have hopen := hlip.continuous.isOpenEmbedding_of_injective (E := E) (F := E) hanti.injective rfl
  have hclosed := (hanti.isClosedEmbedding hlip.uniformContinuous).isClosed_range
  exact Set.range_eq_univ.1 (IsClopen.eq_univ ⟨hclosed, hopen.isOpen_range⟩ (Set.range_nonempty f))
```

So Schief's theorem holds for every similarity system of a finite-dimensional real normed space, as Bishop and Peres state it for `ℝᵈ` (Theorem 9.6.1, p. 290), and the Lean statements are narrower than they need be. The smallest change: drop `hsurj` from `IFS.tfae_openSetCondition` and `IFS.closure_interior_eq_of_hausdorffMeasure_pos` and "surjective" from the Summary, 2.1 and 2.2; replace the second bullet after the route of 2.1 by the fact above, with the Tau Ceti declaration in its *Needs:* line and under "From Tau Ceti"; and replace the Scope sentence. The route itself is unchanged: it uses surjectivity as before, now as a proved fact.

## R03 (P2) — In 1.1 the sum over the cut-set equals the sum over the words of length `N` only when `Σ rᵢ^s = 1`

The last bullet of 1.1 (lines 94–96) says that "`Σ r_w^s` over `π_b` equals `Σ r_w^s` over the words of length `N`, which is `1` when `Σ rᵢ^s = 1`", after a bullet that treats `Σ rᵢ^s` as an arbitrary number. As written the equality is false: for ratios `(1/2, 1/4)`, `b = 0.3` and `s = 0`, `π_b` consists of the word of the second letter and the two words of length two beginning with the first letter, so its sum is `3`, while `N = 2` and the four words of length two give `4`. Grouping gives `Σ_(w ∈ π_b) r_w^s (Σ rᵢ^s)^(N − |w|) = (Σ rᵢ^s)^N`. The smallest change: "…, when `Σ rᵢ^s = 1`, `Σ r_w^s` over `π_b` equals `Σ r_w^s` over the words of length `N`, which is `1`". The same grouping is used correctly, under that hypothesis, in the route of 1.3.

## C01 — Several facts that 1.1 and 2.2 announce as "proved here" are stated by FractalGeometry

1.1 says "The following facts are proved here" (line 83) and then lists that `f_w` is `r_w`-Lipschitz with `r_w ≤ r_max^k`, that `K` is the union of the cylinders of each length, and that `Σ r_w^s = 1` over the words of a length and over a cut-set. These are the two bullets of FractalGeometry 1.1 and the second bullet of FractalGeometry 4.1 (sums over "every finite set of words such that each sequence has exactly one of them as a prefix"); likewise the first step of the route of 2.2 (`K ⊆ closure U`, and `U` may be taken bounded) is the second bullet of FractalGeometry 4.4. An implementer would prove them twice. Cite those bullets for these facts and keep as this roadmap's own what FractalGeometry does not state: the similarity of `f_w`, the incomparability of distinct elements of `π_b`, the unique prefix in `π_b`, and the bound `r_w > b · r_min`.

## N01 — The heading of 2.1 is the title of the source's section

"The open set condition is necessary" is the title of Section 9.6 of Bishop and Peres. A heading of the roadmap's own would be, for example, "Positive measure implies the open set condition".

## N02 — Corollary 9.6.2 of Bishop and Peres states only that the interior is nonempty

In 2.2 the locator follows "`K` is the closure of its interior". The source's statement is the weaker one; the closure form is what its proof shows (`K` is the closure of the open set). Saying so at the locator would let a reader match the two.

## N03 — Schief's paper is cited in 2.1 but has no entry in the References

The source's bibliography gives it as Andreas Schief, Separation properties for self-similar sets, Proc. Amer. Math. Soc. 122 (1994). An entry, marked as cited through Bishop and Peres, would complete the list.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 word map | `x/3`, `(x+2)/3`; words `[0,1]`, `[1,0]` at `0` | `F₀(F₁(0)) = 2/9`; `F₁(F₀(0)) = 2/3`; Lean `foldr` gives `F i ∘ (F j ∘ id)` | agrees | none |
| 1.1 cut-set sum | ratios `(1/2, 1/4)`, `b = 0.3`, `s = 0`, `N = 2` | `π_b` has 3 words, sum 3; words of length 2: sum 4 | fails without `Σ rᵢ^s = 1` | R03 |
| 1.2 cover bound | `s = 0` one map; `{0,1} ⊄ K`; exponent `1/2`; steps (a), (b) | `μH[0]` point `= 1 ≤` sum; `2 > 1`; `∞ > 1`; (b) gives `S + 3η` or `S + 2η` by indexing | true; Checks true | none |
| 1.3 null overlaps | `x/2` twice; empty word with second letter; one-letter alphabet | `μH[1]{0} = 0`; overlap length `1/2`; all words comparable, vacuous | true | none |
| 2.1 Schief (TFAE) | `E = 0`; one map; `x/2, −x/2`; exact overlap; `3x/4` pair; rotations | `s=0`: all hold; `K` point, `s>0`: all fail; 8 translations `0,1,3,4,6,9,10,12`; `ρ: 0→1→1+i→i→0` | true; route steps (0)–(5) recomputed | R02 (hypothesis) |
| 2.1 surjectivity | similarity of ratio `r > 0` on finite-dimensional `E` | probe elaborates: range open (Tau Ceti), closed, `E` connected | automatic | R02 |
| 2.2 closure of interior | `n = 0`; `(x+d)/3`; gasket projection; Cantor set | `K = E`; `[0,1]`; maps `t/3, t/3+2/3, t/3+1/3`, attractor `[0,1]`; `s ≠ 1` | true | N02 |
| 3.1 attractor predicate | one vertex; vertex with no edge; golden-mean system | constant family ⇔ IFS attractor; empty union; `K₁ = K₁/2 ∪ (K₁/4+1/2) ⊆ [0, 2/3]` | determines object | none |
| 3.2 existence, uniqueness | empty `V`; empty `X`; outside library statement opened | empty family unique; no nonempty set; `existsUnique_gdAttractor` has `Finite V`, `Finite Gamma`, complete nonempty `X`, out-edges, ratios in `(0,1)` | as described | none |
| 4.1 matrix, Perron root | one vertex; no loop; empty `V`; golden mean | `(Σ rᵢ^β)`; `(0)` not irreducible (positive-length paths); spectrum empty, `Φ = 0`; `2^(−β)(1+√5)/2` | agrees with Mathlib `IsIrreducible` | none |
| 4.2 exponent | loop; 2-cycle; golden mean; edge `1→2`; reducible graph of 5.1 | `r^β`; `(rt)^(β/2)`; `s ≈ 0.6942`, eigenvector `(φ,1)`; `Φ = 0`; `2·3^(−β)` satisfies all four conclusions | true, narrower than source | R01 |
| 5.1 finite measure | reducible graph of the Check; `s = 0` | level `n`: `2ⁿ` sets of measure `2^(−n−1) μH[s] C`, total `∞`; `0^0 = 1` harmless | true; needs strong connectivity | none |
| 5.2 positive measure, dimension | one vertex; golden mean `U₁=(0,1)`, `U₂=(0,1/2)`; two loops components; cycle; wrong ratios | images `(0,1/2)`, `(1/2,3/4)`, `(0,1/2)`; `Φ(1)=max(2/3,1)`, `dim K₁ = log2/log3 < 1`; `μH[0]=1`; `s=1 ≠ log2/log3` | true; counting steps (a)–(d) recomputed | none |

- Downstream use: Schief's theorem (Summary; 2.1), 8 clauses: finite index → `Fintype`; similarity system → `IFS.IsSimilarity` (FractalGeometry 4.1, copied); finite-dimensional real normed space → Mathlib; attractor → `IFS.IsAttractor` (FractalGeometry 1.1, copied); `Σ rᵢ^s = 1` → hypothesis (FractalGeometry 4.1); open set condition → FractalGeometry 4.4, copied; strong condition → 2.1; `μH[s]` → Mathlib. Surjectivity: provable, R02.
- Downstream use: theorem of Mauldin and Williams (Summary; 5.2), 7 clauses: system → `GraphIFS` (3.1); similarity → `GraphIFS.IsSimilarity` (3.1); strong connectivity → 4.1 with Mathlib `Matrix.IsIrreducible`; open set condition → 5.2; attractor → 3.1; `Φ(s) = 1` → 4.1, existence by 4.2; `μH[s]`, `dimH` → Mathlib. Both statements are in `Suggested.lean` and elaborate.
- Source locators checked against the text: 14 (Bishop and Peres: Proposition 2.1.3(i)–(iii) p. 50, Definition 2.2.3, Theorem 9.6.1 pp. 290–293, Corollary 9.6.2 p. 293, the gasket pp. 293–294, Lemma A.2.4; Mauldin and Williams: (3), (5), Theorems 1–4, Lemmas I, II, V, (69)–(71), the Note pp. 815–816); all at the stated places.
- Library declarations opened at the pin: 24 of Mathlib (all those of the supplier contracts; `Matrix.IsIrreducible` is nonnegativity with `IsSStronglyConnected` of `toQuiver`) and 5 of Tau Ceti (the three cited, and the two of R01); all exist with the stated content. Neither library has an iterated function system.
- Cross-roadmap citations resolved: FractalGeometry 1.1, 1.3, 2.2, 4.1, 4.2, 4.4 and its Scope on main; the copied definitions agree with its `Suggested.lean`; PeriodicNonnegativeMatrices, RegularSplittingsAndMMatrices and GraphSpectra on main do consume the Perron–Frobenius files.
- Elaboration: `Suggested.lean` gives 7 `sorry` warnings and nothing else; the elaborated signatures were compared with the README statements (generality equal, no binder lost); no theorem closes with `simp`, `rfl`, `infer_instance` or `exact?`.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no change outside the folder; the automatic checks all passed.
- Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), SelfAffineCarpets, DimensionOfBrownianPaths, DimensionOfMeasuresAndDigitSets (open); shared objects are the iterated function system, its attractor, similarity condition, open set condition and similarity dimension, owner FractalGeometry, copied and cited here (C01 for the API facts); nothing else shared. A search by object over all open roadmaps and main found no other graph-directed system, strong open set condition or Schief theorem.
- Fetching the two sources through the sources service recorded their entries in `packages/GraphDirectedSystemsAndSchiefsTheorem/sources.toml` on the board, which did not exist before.

Source independence: 12 passages compared with 2 sources (and every README sentence and docstring mechanically), none shared, longest common run 9 words; largest share MauldinWilliams1988, 10 of 17 citations; contents compared with MauldinWilliams1988 (no sections, Theorems 1–4 in sequence): Layers 3–5 follow Theorems 1–3 in the order the *Needs:* lines of 4.1, 5.1 and 5.2 force, with scopes of their own: independent.

Research link: Layer 2 is Schief's theorem (Schief 1994, after Bandt and Graf 1992) and its corollary used for self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams 1988 for strongly connected graphs. Rests on the README and on Bishop and Peres, Section 9.6.

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122): the publisher's page refused the sources service; the README cites it only through Bishop and Peres, whose text was read.
- The outside formalizations named in the Scope, other than `Dynamics.existsUnique_gdAttractor` (opened on the repository's default branch, not at the commit named): not opened.

## Source issues

- **Misprint** in BishopPeres at Theorem 9.6.1, proof of Step 4, p. 293: the source says the strings `jτ` range over the cut-set indexed by the diameter of `G_v`; it should be the cut-set indexed by the diameter of `G_(iσv)`, as its next sentence has; affects nothing.
- **Misprint** in BishopPeres at Section 2.9 (Notes), p. 77: the source says Schief's theorem will be proven in Chapter 8; it should be Chapter 9 (Section 9.6); affects nothing.
- **Gap** in BishopPeres at Theorem 9.6.1, proof of Step 1, p. 291: the source bounds the measure of the union of two cylinders by a cover of unrestricted diameters citing part (i) of Proposition 2.1.3; it should cite part (ii), for a measurable subset of the attractor; affects the proof.

## For the human reviewers

- Licence: the main source for Layers 1 and 2 is the draft of 1 December 2015 of Bishop and Peres on the first author's course page; its numbering and pages may differ from the published book (README References, line 685).
- Licence: the Mauldin and Williams text is a JSTOR scan, with JSTOR's terms page, hosted on the first author's page (README References, line 693).
- Licence: the route of 2.1 keeps the five-step division and the notation of the source's proof (`Γ(v)`, `G`, `G*`, `π_b`, `θ`, `δ`); no run of more than 9 words is shared (BishopPeres lines 12373–12455).
- Licence: `GraphIFS.strictAnti_perronRoot` resembles in name `Dynamics.strictAnti_perronRoot_ggdcWeightMatrix` of google-deepmind/formal-papers; that file was not opened, so the statements were not compared.
