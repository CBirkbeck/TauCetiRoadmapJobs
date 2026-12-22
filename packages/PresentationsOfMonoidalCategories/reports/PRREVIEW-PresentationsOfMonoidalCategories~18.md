# Review of PresentationsOfMonoidalCategories (pull request #7930 at 00e6b0e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 188 changed lines since `19322f3`. I recomputed every statement and Check of the new sections 3.5–3.8 and found all of them true. I also checked the new supplier citation of ClassicalArithmeticCompletion §§3.22, 3.24 and 3.40, the rewritten Dependencies of Layers 3 and 4, and the fingerprint record, and ran the dependency check, the section check and the elaboration. Changes are needed for one reason. Part (a) of 3.7 is a backtracking search procedure with a pruning option and a correctness claim, not a mathematical statement, and the project's principles exclude computational algorithms from roadmaps (R01). There are two small corrections and no format notes, none of them blocking. Nothing is left for a human to decide.

## R01 (P2) — 3.7 (a) states a search procedure for enumerating `Aut(N)`, not a theorem about `Aut(N)`

The roadmap principles exclude computational algorithms. As written, 3.7 (a) asks an implementer to prove that a program is correct. The library would get no fact about `Aut(N)` beyond its definition. The text (lines 524–528) tells the reader to "extend injective partial maps one label at a time" from `u ↦ u` and to discard one as soon as an equality of `N` fails. It then offers an optional pruning step by invariant functions, and closes with "The completeness of the list is a theorem."

This is backtracking search. Its proof sketch is a correctness argument for that search, and its first Check tests the procedure's domain ("(a) applies to these rules"). The mathematics in it is the definition of `Aut(N)` two lines above, together with the remark that a partial injection violating `N` on its assigned labels extends to no automorphism.

The smallest repair replaces (a) with the mathematical fact the procedure rests on. For example: "(a) Invariants. Every function on `ι` defined from `N` alone, such as `a ↦ Σ_{b,c} N_{ab}^c` or the duality `a ↦ ā` where it is defined, is constant on `Aut(N)`-orbits. An injection defined on a subset containing `u` extends to an element of `Aut(N)` only if it preserves `N` on that subset." Then drop the enumeration, its proof sketch and its pruning sentence. Alternatively, (a) could be removed, keeping the definition and the description of `Aut(N)` as the basis-permuting automorphisms of `⊕_a ℤa`. In the first Check, "(a) applies to these rules" would then read "`Aut(N)` is defined for these rules". The description's "§3.7 enumerates the automorphisms" would change with it.

## C01 — The new supplier and the Mathlib names of 3.8 are missing from the supplier contracts

A reader of `## Exact supplier contracts` (README lines 801–833) does not learn that the roadmap now consumes ClassicalArithmeticCompletion. The new needs of 3.8 do not appear there either. The supplier edge is named only on the *Needs:* line of 3.5 and in Layer 3's Dependencies.

The repair is a `### From ClassicalArithmeticCompletion` entry naming §§3.22, 3.24 and 3.40: existence and uniqueness of the Smith normal form of a rectangular integer matrix, and the cokernel read off from it. `Matrix.PosDef`, `Matrix.IsHermitian`, `Matrix.conjTranspose` and `StarRing` would also go in the Mathlib list.

## C02 — Sections 3.5–3.8 cite no source and do not say that their statements are the roadmap's own

1.4 and 4.4 say "The statements and proofs are this roadmap's own". 3.5–3.8 neither say this nor cite a source, so a reader cannot tell which of these statements the literature states. Part of it is in sources the README already lists:

- EGNO Remark 9.4.7 (pp. 283–284) introduces Hermitian fusion categories, and calls one unitary when its forms are positive definite. This is the notion 3.8 makes concrete.
- EGNO Proposition 2.6.1 (iii) and Example 2.6.4 (pp. 33–34) give the classification of `Vec^ω_G` up to `Out(G)`. They also identify `H³(ℤ/nℤ, ℂ^×)` with `((ℤ/nℤ)^∨)^{⊗2}` as an `Aut(ℤ/nℤ)`-module, which is the `ℤ/5` Check of 3.7.
- Kitaev §E.6.1 ((239)–(242), pp. 90–91) is already cited for the gauge.

Adding these locators, and a sentence like 1.4's for the rest, would settle it.

## Verified sound

Previous findings: the previous report on this folder was a review of the other open pull request that changes it. Its findings concern Layer 7 and sections 1.5, 2.5, 2.6 and 4.5–4.8, none of which this head contains, so none of them applies here.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.5 (a) solvability, conditions `j > r` | `x = 1`, `x = −1`; `A = (1 1)` | `Q = [[1,−1],[0,1]]`, `D = (1 0)`, `c'_2 = c_1⁻¹c_2 = −1`; solvable iff `1 = −1` | True | none |
| 3.5 (a) torsor `Hom(coker A, M)` | `x² = 1` in `ℝˣ`, in a field of characteristic 2 | `M[2] = {±1}`; `(x−1)² = 0` gives `{1}` | True | none |
| 3.5 (b) reduction | `ℤ/2`, `F^{111}_1 = ±1` | `G_L = g^{11}_0 g^{01}_1 = g^{11}_0 = G_R`; exponent vector 0; equivalent iff `1 = −1` | True | none |
| 3.5 (b), Fibonacci entry | `[(1,0,0),(τ,0,0)]` | `G_L = g^{ττ}_1`, `G_R = (g^{ττ}_τ)²`; vector `(1,−2)`, `d_1 = 1`; symmetry needs `(g_1g_τ^{−2})² = 1/a = φ` | True | none |
| 3.5 `C₂ × C₂` Check | `t = x(g)y(h)` | `δt = 2x(g)y(l)(x(h)−y(h))`; test product `= c·1·1`; on normalized `δβ` it is `(β(g,h)/β(h,g))²` | True | none |
| 3.5 (c) normal form | two gauges giving `1` on `S` | quotient kills columns of `A_S`, so lies in `Hom(coker A_S, Rˣ)`; trivial on the rest gives one normal form | True | none |
| 3.6 (a) invariants | Fibonacci block, `a = φ⁻¹` | `p' = g_xFh_y⁻¹·h_yF̄g_x⁻¹ = p`; first row `(a², a)`, `a² + a = 1` from `φ² = φ + 1` | True | none |
| 3.6 (a) needs diagonal gauges | `F = 1`, `G_L = [[1,1],[1,2]]` | `F̄' = [[2,−1],[−1,1]]`; `p[1,1]`: `1` before, `2` after | True | none |
| 3.6 (b) closed walks | `[[1,1],[1,2]]` vs `[[1,1],[1,3]]` | walk `1,1,2,2`: `(1/1)(2/1) = 2` vs `3`; telescoping `g_{x_i}/g_{x_{i+1}}` for invariance | True | none |
| 3.7 definitions and Checks | non-associative rules; `(ℤ/2)²`; Fibonacci | `(aa)a = ba = a`, `a(aa) = ab = 0`; `Aut = GL₂(𝔽₂) ≅ S₃`; Fibonacci trivial | True | none |
| 3.7 `ℤ/5` Check | `R ⊇ μ₅` | `H³(ℤ/5, Rˣ) = Rˣ[5] ≅ ℤ/5`; `m` acts by `m²`: `2 ↦ 4`, `−1 ↦ 1` (EGNO Ex. 2.6.4) | True | none |
| 3.7 (a) enumeration | the text | backtracking with pruning; its content beyond the definition of `Aut(N)` is a correctness claim for the search | Algorithm | R01 |
| 3.8 (a) gauge on form families | Kronecker blocks | `(g⊗g')(H⊗H')(g⊗g')* = gHg*⊗g'H'g'*`; `F'H'_RF'* = G_LFH_RF*G_L* = H'_L` | True | none |
| 3.8 (b) isometry criterion | `ℚ(i)`, `ℚ`; `diag(2,2)`, `diag(3,3)` | `2 = (1+i)(1−i)`; `√2 ∉ ℚ`; `hhᵀ = diag(2,2)` for `h = [[1,1],[1,−1]]`; `3 ≠ p² + q²` over `ℚ` | True | none |
| 3.8 Fibonacci, trivial involution | block `τττ → τ` | `FH_RFᵀ` entries `a²(h₁+h_τ²)`, `ah₁ − a²h_τ²`, `h₁ + a²h_τ²` give `h₁ = ah_τ²`; `N(φ⁻¹) = −1`, not a square | True | none |
| 3.8 Yang–Lee and `ℤ/4` Checks | `a = −φ`; `t(3) = −1` | `h₁ = −φh_τ² < 0` under `φ > 0`; `H^{11}_2 = 1`, `H^{12}_3 = t(1)t(2)/t(3) = −1` | True | none |
| 3.8 (c) positivity | `ε` with `ε(x*) = conj ε(x)`; `ℚ(√2)` | leading minors fixed by `*` and positive; `LDL*`; `ε(k)(√D_ii)` conjugation-stable; real embeddings force `* = id` | True | none |
| 3.8 (d) the model | associator of 1.2 | `α.inv` has entries `F`, its conjugate transpose has `F*`; equals `α.hom` (entries `F̄`) iff `FF* = 1` | True | none |
| Layer 4 Dependencies | 4.1, 4.2, 4.4 at head | no Layer 3 section used; 4.3 needs 4.1, 3.3 (so 3.1–3.3) | True; editorial | none |
| Sample 3.1 | Kitaev §E.6.1 | (239)–(242) on printed pp. 90–91: basis change, tensor-functor phase, braiding change, redundancy `h_ch_ah_b` | Locator holds | none |
| Sample 3.4 | EGNO | Example 2.3.8 on p. 28; Proposition 2.6.1 begins p. 33 | Locator holds | none |
| Sample 3.2, 1.2, 4.1 | EGNO §4.10; Kitaev §§E.7.2, E.7.3, E.7.5 | §4.10 begins p. 78; (259)–(261) p. 99; E.7.3 p. 100; Definition E.29 p. 103 | Locators hold | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | ClassicalArithmeticCompletion §3.40 | yes, main | yes | `P ∈ GL_m(ℤ)`, `Q ∈ GL_n(ℤ)`, positive chain `d₀ ∣ ⋯`, any rectangular `A` |
| 3.5 | ClassicalArithmeticCompletion §3.24 | yes, main | yes | `ℤᵐ/Aℤⁿ ≅ ⊕ ℤ/d_i ⊕ ℤ^{m−r}`, giving `Hom(coker A, M)` |
| 3.5 | ClassicalArithmeticCompletion §3.22 | yes, main | yes | uniqueness of the invariant factors (indexed from 0 there, from 1 here) |

- Downstream use: 3.5 (b), 8 clauses: `N ≤ 1` and the unit index → 0.1; F-symbols with zero-or-unit entries → 0.1; normalized gauge and `G_L`, `G_R` → Conventions, 3.1; the monomial system → 3.5 (a); Smith form and cokernel → ClassicalArithmeticCompletion §§3.40, 3.24; relabelings → 0.2; equivalence of models → 3.2; braided models → 4.3.
- Downstream use: 3.8 (b)–(c), 6 clauses: field with involution → Mathlib `StarRing`; form families and compatibility → 3.8 (a); gauge → 3.1; Hermitian and conjugate transpose → Mathlib `Matrix.IsHermitian`, `Matrix.conjTranspose`; positivity → Mathlib `Matrix.PosDef`; `LDL*` over `k` → derived in the proof sketch from nonvanishing minors.
- Source locators checked against the text: 10 (Kitaev (239)–(242), (259)–(261), E.7.3, Definition E.29; EGNO Ex. 2.3.8, Prop. 2.6.1, Ex. 2.6.4, §4.10, Prop. 4.8.1, Prop. 4.14.3, Remark 9.4.7). Of the seeded sample, 3.5 and 3.6 fall in changed text and cite no source.
- Library declarations opened at the pins: Mathlib `Matrix.PosDef` (LinearAlgebra/Matrix/PosDef.lean), `Matrix.IsHermitian` (LinearAlgebra/Matrix/Hermitian.lean), `Matrix.conjTranspose` (LinearAlgebra/Matrix/ConjTranspose.lean), `StarRing` (Algebra/Star/Basic.lean). The pinned Tau Ceti `FSymbols` modules have relabeling and base change but no gauge action, unitary data or `Aut(N)`. Its integer Smith form (`Matrix.exists_smith_normal_form_of_det_ne_zero`) is square and nonsingular, so citing the rectangular statement of ClassicalArithmeticCompletion is right.
- Duplication: no layer or item of the README at the merge base is removed or renumbered (0 headings removed, 4 added). Nothing in 3.5–3.8 is stated by Mathlib, Tau Ceti or another roadmap.
- Automatic checks: all passed. Dependency check: `depcheck: 80 roadmaps, 292 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19322f3f9c5b (CYCLE, UNRESOLVED and HELD block)`. No change outside the folder other than the pull request's own fingerprint record.
- Lean: `Suggested.lean` is unchanged by the pull request and elaborates with five `sorry` warnings only. The two declarations whose section binders a scan reported as dropped (`existsUnique_fSymbols`, `existsUnique_rSymbols`) carry every instance in their elaborated types.
- Fingerprints: 34 units are classified `editorial`. They changed only through the overview's layer-guide sentence and the Dependencies paragraphs of Layers 3 and 4. What each requires is unchanged, so the classification is right. `metadata.toml` has `core = true`, which is right for this subject.
- Filed text: none found.

Overlap check: read OcneanuRigidity (main and its open revision), PivotalSpherical (main and its three open revisions), G2TensorCategoryReconstruction (open), TemperleyLieb (main) and CategoricalOperatorAlgebras (main). Unitary and C*-tensor categories as abstract structures are owned by CategoricalOperatorAlgebras, and PivotalSpherical and OcneanuRigidity exclude unitary structures. Unitary F-symbols, form families and gauges to unitary data are this roadmap's, on its own data, and restate nothing there. G2TensorCategoryReconstruction uses block gauge invariants by citing this roadmap. Nothing else is shared. The other open revision of this roadmap conflicts textually, adds no id this pull request adds, and the description states that whichever merges second rebases.

Source independence: changed passages only; 5 passages compared with 2 sources (3.5 (b) and Kitaev (239)–(242); 3.7's `ℤ/5` Check and EGNO Ex. 2.6.4 and Prop. 2.6.1; 3.8 (a)–(b) and EGNO Remark 9.4.7), none shared; largest share Kitaev, 16 of 26 bracketed citations; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 3.5–3.7 make the classification up to gauge and relabeling (Kitaev 2006, §E.6.1; EGNO 2015, Proposition 2.6.1) decidable by explicit tests and identify which fusion-rule symmetries are realized (EGNO, Example 2.6.4). 3.8 gives coordinates for unitary fusion categories (EGNO, Remark 9.4.7). Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006) 2–111 (verified on the arXiv abstract page), and EGNO, AMS Mathematical Surveys and Monographs 205 (2015) (verified in the text), with the Smith normal form from ClassicalArithmeticCompletion; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
