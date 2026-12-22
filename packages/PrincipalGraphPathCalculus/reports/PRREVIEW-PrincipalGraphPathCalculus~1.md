# Review of PrincipalGraphPathCalculus (pull request #7893 at 6d29145)
**Verdict:** needs changes

**Summary.** The mathematics holds up: every statement, Check and worked example I recomputed is correct, including the return formula and the marginal theorem, and the Lean statements are true as written. Changes are needed for three reasons. No section has a source locator. Section 1.3 relies on a Tau Ceti declaration, `TauCeti.leftPartialTrace`, that does not exist at the pin. Section 1.1, and `mult_tensor_right` in Suggested.lean, restate multiplicity and reciprocity results that the pinned Tau Ceti already proves. There are four small corrections and three format notes, none blocking. Nothing is left for a human to decide beyond the facts listed at the end.

## R01 (P2) — No statement in the roadmap has a source locator, so none of its results can be checked against the literature

A reader or implementer cannot check any target against a source, and this review could verify none of the fifteen sampled sections (1.1, 1.2, 2.1–2.3, 3.1, 3.2, 3.4, 4.2–4.6, 5.1, 5.2) at a source.

How I know:
- The README gives no theorem, section, equation or page number of any work.
- `## References` lists seven works, each with a topic, but no section cites any of them.
- The description says the references "were cited from memory, without locators, and have not been checked against the sources".

The repair:
- Give each section the locator of a source that states it.
- Where a result is the roadmap's own deduction, say so and show the derivation from the sections it cites. Section 3.4 already does this for the return formula. The marginal theorem of 4.3 and the formulas of 4.4–4.6 would need the same.

Several background results already have locators in the supplier roadmaps. They could be reused once checked:
- Penneys, Theorem A (p. 3) and Proposition 3.24 (p. 16), for balanced duals (CategoricalOperatorAlgebras CA2a).
- Penneys, Theorem C (p. 4), for the shaded correspondence used in 5.2 (CategoricalOperatorAlgebras CA2b).
- Longo–Roberts §§2–3, for standard solutions and dimension (Subfactors 2.4).
- Jones–Penneys §3, for the edge weights `√(μ(w)/μ(v))` that 4.1's reversal uses (Subfactors 7.1).
- Jones, *Planar algebras I*, Theorem 4.2.1, for 5.2 (Subfactors 6.4).

## R02 (P2) — Section 1.3 compares `lptr` with a Tau Ceti declaration that does not exist

Section 1.3 asks to "Compare `lptr` with `TauCeti.leftPartialTrace`" (line 162). The same name appears on 1.3's *Needs:* line (line 182) and in the From Tau Ceti contract (line 680). There is no declaration of that name anywhere in the pinned Tau Ceti or Mathlib sources. So the comparison clause has no object, and the *Needs:* line names a prerequisite that nobody supplies.

At the pin, partial traces appear only inside the statements of `TauCeti.leftTrace_tensorObj` and `TauCeti.rightTrace_tensorObj` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Tensor.lean`). They are written there as composites for a `TauCeti.PivotalCategory`.

The repair is one of two:
- Compare `lptr` with the composite in `TauCeti.leftTrace_tensorObj`, taken for the pivotal structure of the balanced dual of CategoricalOperatorAlgebras CA2a, and cite that theorem.
- Or drop the comparison.

In either case, remove the name from the *Needs:* line and from the supplier contract.

## R03 (P2) — Section 1.1's multiplicity identification and Frobenius reciprocity, and `mult_tensor_right`, restate what the pinned Tau Ceti proves

A new roadmap cites what the library already has. Restating it plans work that is already done. At the pin:
- `TauCeti.finrank_hom_simple_eq_simpleMultiplicities` (`TauCeti/CategoryTheory/Semisimple/Finrank.lean`) states that `dim Hom(S, X)` is the multiplicity of the class of S in X. Its setting is an abelian, finite semisimple, ℂ-linear category with finite-dimensional Hom spaces. This is 1.1's "Identify `[a : z]` with `TauCeti.simpleMultiplicities`…".
- `TauCeti.simpleMultiplicities_eq_of_iso` and `TauCeti.simpleMultiplicities_biprod` (`…/Semisimple/Multiplicity.lean`) give the invariance and additivity of the first bullet.
- `TauCeti.tensorRightHomLinearEquiv` and `TauCeti.tensorLeftHomLinearEquiv` (`TauCeti/CategoryTheory/Monoidal/Rigid/Preadditive.lean`) are the linear reciprocity isomorphisms behind the third bullet.

On a copy of Suggested.lean, `mult_tensor_right` closes with the single term `(TauCeti.tensorRightHomLinearEquiv (k := ℂ) c b' b a).finrank_eq.symm`. That proof uses neither `[ExactPairing b b']` nor the finite-dimensionality instance.

The repair:
- In 1.1, cite these declarations for the identification, the invariance and additivity, and the reciprocity bullet, on its *Needs:* line and in From Tau Ceti.
- Keep as targets only what they do not give: the orthogonal decomposition by isometries, `End(a)` as a *-algebra, duality, and multiplicity one of the unit summands.
- In Suggested.lean, drop `mult_tensor_right`, or mark it as a sanity check.

## C01 — The Summary's gloss on the return formula holds for every generator

Line 22 reads: "So the word after the first discrepancy contains an old simple object again". By 3.2, the word `W_(ε,n+1)` contains `f_(ε,n−1)` n times for every shaded generator, with or without a discrepancy. These are the (n+1)-step walks from 0 to n−1 on the half-line. The content of 3.4 is that the Jones–Wenzl object `f_(n+1)` contains `f_(n−1)`, with multiplicity `B − 1`.

Suggested wording: "So the Jones–Wenzl object `f_(n+1)` contains the old simple object `f_(n−1)` again, `B − 1 ≥ 1` times, whatever the graph does beyond its branch point."

## C02 — The docstring of Suggested.lean says both main theorems are stated, but the marginal theorem is not

Lines 11–14 say "the two main theorems are stated here in forms that need only a self-dual cup, respectively a cup and its dagger". The marginal theorem of 4.3 (the sum over prefixes and suffixes for `W = L A R`) is not in the file. `sum_smul_leftMarginal` is only the one-letter left identity.

In it, each reversed edge carries `√(dx / d a)` once in `reverseEdge` and once in its dagger. So the weight multiplies out to `d a · (dx / d a) = dx` for any positive d and dx. The identity then follows from `hr`, the interchange law and coherence alone, with no hypothesis on `R'`.

Repair: say in the docstring that the marginal theorem is not stated, and what it lacks: path bases over words, and the dimensions of the balanced dual of CategoricalOperatorAlgebras CA2a. Describe `sum_smul_leftMarginal` as the one-letter left identity of 4.3 with arbitrary positive weights.

## C03 — 3.4 assumes a first discrepancy at n, while `mult_jonesWenzl_add_one` drops that hypothesis

The Lean theorem assumes the Temperley–Lieb property only below n + 2, not its failure at n + 2. Its docstring nonetheless says "with `n + 2` the first discrepancy". The statement is true as written: if level n + 2 is also Temperley–Lieb, both sides are 1. The derivation in 3.4 likewise uses only the levels below n.

Repair, either of:
- State 3.4's identity under "Temperley–Lieb below n", keeping `B ≥ 2` for the first discrepancy.
- Or say in the docstring that the failure at n + 2 is not assumed.

## C04 — Scope and ownership does not mention CategoricalOperatorAlgebras CA8, which owns the unshaded counterparts of 2.2, 4.1 and 4.3

For unshaded factor planar algebras, CA8 owns:
- the rooted principal graph, with reciprocity, local finiteness and the eigenvector relation;
- orthonormal loop bases fixed by the reciprocity involution;
- extremum weights `sqrt(μ(w)/μ(v))`;
- a trace-preserving planar embedding, without assuming the graph bipartite or of finite depth (its README, lines 1366–1377).

A reader comparing owners finds no line separating these from 2.2–2.3, 4.1 and 4.3. Suggested repair: one line under Scope and ownership naming CA8, and saying that this roadmap treats a shaded generator with `u ≇ ū` and states path-entry formulas rather than a planar embedding.

## N01 — The README names no declaration of Suggested.lean

For instance, `mult_jonesWenzl_add_one` is not named in 3.4, nor `IsJonesWenzlObject` in 3.1, nor `sum_smul_leftMarginal` in 4.3. A reader cannot match a prose statement to its formal form.

## N02 — "First discrepancy" is the README's own term

What 3.3 calls first discrepancy n, the subfactor literature calls (n − 1)-supertransitivity (Morrison–Penneys–Peters–Snyder, §2.1; Subfactors 7.4 also uses the word). Naming it once in 3.3 would help readers.

## N03 — The docstring of Suggested.lean uses the older catalogue wording

It says the file suggests "forms for some of its definitions and theorems … not an exhaustive checklist". It does not describe the file as the acceptance test that states the headline theorems.

## Questions for the author

- Section 1.2 asks to prove that `Tr` is a faithful positive trace and that `d ≥ 1`. CategoricalOperatorAlgebras CA2a already asks to prove that the traces of a unitary dual functor are positive and that nonzero objects have positive dimension. Is 1.2 meant to cite CA2a for positivity, and add only faithfulness and `d ≥ 1`? I did not establish whether CA2a's "positive" includes faithfulness.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 multiplicities, reciprocity | `Hilb_fd`; `End†(Hilb_fd ⊕ Hilb_fd)`; Lean probe | `[ℂ³:ℂ]=3`, `dim Hom(ℂ²,ℂ³)=6=3·2`; `e₁₂e₁₂=0`, `e₁₂e₂₁≅1₁`; `mult_tensor_right` closed by one term | true; restates pin | R03 |
| 1.2 trace, `Tr(T²) ≤ 1/c` | sum of simples of dims 1, 2; positive T | projection `Tr = 2`, matrix trace 1; `Σd_z tr T_z² ≤ Σ(d_z tr T_z)²/d_z ≤ 1/c` | true; no locator | R01 |
| 1.3 partial traces, bending | a simple, `T = R_a R_a*`; pin search | `rptr(T)=1_a`, `Tr T = d_a`, `rptr(1)=d_a·1_a`; `leftPartialTrace`: no hit in Tau Ceti or Mathlib | cited name absent | R02 |
| 2.1 `Y`, `R_Y` | X of type (+,−) | on X: `(R_X*⊗1)(1⊗R_X̄)=1_X`; `R_Y*R_Y = δ` on 1₊ and 1₋; `X⊗X = 0` | true | R01 |
| 2.2 the two graphs | S₃, both graphs | Γ₊ star, 6 edges, dims 1; Γ₋ edges 1,1,2: `1+1+2·2 = 6 = δ·d_X̄`; `[W_(−,2):ρ]=2` | true | R01 |
| 2.3 fusion matrices | S₃, σ = +, b = X | `AX = 6X`; Γ₋ two-step count `1²+1²+2² = 6`; `N_z^T = N_z̄` by reciprocity | true | R01 |
| 3.1 JW objects | j = 2 | `(RR*)² = δRR*`, so `1 − RR*/δ` idempotent; `Tr f₂ = δ²−1`; `rptr f₂ = δ−δ⁻¹ = D₂/D₁` | true | R01 |
| 3.2 strand recursion | general j; j = 1; Lean, any E | isometry scalar `c²·D_j/D_(j−1) = 1`; j = 1 gives `δ^(−1/2)R`; `p₂(G)(1_σ,x) = G² − [x=1_σ]` | true | R01 |
| 3.3 first discrepancy | S₃, n = 2 | `B₊ = 5` (five dims 1), `B₋ = 1+2² = 5`; Q ⊥ TL ⇔ caps kill bent tensor, both directions | true | N02 |
| 3.4 return formula | S₃; TL at δ ≥ 2; Lean with `E⊗Y = 0` | `f₃ = 4X_ε`, `D₃ = 4δ`, `B−1 = 4`; TL: `0+1 = 1`; hloop forces `E⊗Y ≠ 0` | true | C01, C03 |
| 4.1 edge reversal | general; S₃ parallel edges | `v_ē*v_ē = (d_x/d_y)(d_y/d_x) = 1`; double reversal `= v_e`; cup on `e ē′` is 0 | true | R01 |
| 4.2 path bases | `T = R_X R_X*`, x = 1₊ | one loop, entry `δ²/δ = δ`; `Tr T = δ = R*R` | true | R01 |
| 4.3 marginal theorem | half-line δ > 2, x = f₁, T = 1; `T = R_ū R_ū*` | `1 + (δ²−1) = δ² = δ·δ`, unweighted count 2; `d_y·(d_x/d_y) = d_x` | true | C02 |
| 4.4 rotation of loop mass | `t = R_u`, loop `e ē` | `t_x = √(d_y/d_x)`; `ρ(R_u) = R_ū`, `√(d_x/d_y) = (d_x/d_y)·√(d_y/d_x)` | true | R01 |
| 4.5 density on an arc | k = 0, 1, k < n | mass `d_x²`; `Σ_y [xX:y]·d_x d_y/δ = d_x²`; `LL* ∈ ℂf_k` with trace 1, so `f_k/D_k` | true | R01 |
| 4.6 bent endomorphism | T = 1; A = B = u, `T = R_ū R_ū*` | entry `√(d_y/d_x)√(d_z/d_x)` both sides; `S = 1_(uū)`, `T_y = d_x/d_y` | true | R01 |
| 5.1 extremal subfactor | `M^G ⊆ M`; corner inclusion t ≠ ½ | N–N Rep(G), M–M Hilb(G), shadings exchanged; `d(X) = 1+1 = 2` against index `1/t + 1/(1−t) > 4` | true | R01 |
| 5.2 planar algebra | TL planar algebra, δ > 2 | `dim P_j = catalan j`, half-lines, no discrepancy; `P_(0,±) = ℂ` ⇔ `1_±` simple (CA2b) | true | R01 |
| Summary gloss (line 22) | any generator, n ≥ 2 | `W_(ε,n+1)` contains n copies of `f_(ε,n−1)`, discrepancy or not | vacuous as worded | C01 |
| `sum_smul_leftMarginal` | arbitrary `d > 0`, `dx > 0`, `R'` | `d_a·(√(dx/d_a))² = dx`; `Σ r_a† ≫ r_a = 1` gives right side by interchange | true; weights inert | C02 |

Downstream use: return formula (3.4), 9 clauses: unitary multitensor C → CategoricalOperatorAlgebras CA2a; shaded generator X, Y = X ⊕ X̄, cup of sign +1 → 2.1, `TauCeti.IsSignedCup`; δ ≥ 2 → balanced dual, CA2a; TL action → 3.1, TemperleyLieb §3.1a; JW objects → 3.1, `TauCeti.TemperleyLieb.jonesWenzl`, `TauCeti.HasUnitarySplittings`; strand recursion → 3.2, TemperleyLiebOperatorAlgebras §3.4; reciprocity → 1.1, `TauCeti.tensorRightHomLinearEquiv`; `Hom(f_(n−2), f_n) = 0` and B → 3.3; conclusion → 3.4. Lean probe: `mult_jonesWenzl_add_one` elaborates; it generalises to any nonzero E and drops the failure hypothesis (C03).

Downstream use: marginal theorem (4.3), 8 clauses: words of homogeneous letters → Layer 4 preamble, 1.1; edge bases and reversal → 4.1; dimensions `d_x` → 1.2, CA2a; paths and `v_b` → 4.2; entries `T_x[b,b]` → 4.2; `ptr_(L,R)` → 1.3 and Conventions (the Tau Ceti comparison object is absent, R02); finiteness of the sums → 2.2, 4.1; one-letter statements → 4.3. Lean: only the one-letter left case is stated, with free weights (C02).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CategoricalOperatorAlgebras CA1a | yes | yes | orthogonal sums, unitary splittings |
| 1.1 | CategoricalOperatorAlgebras CA2a | yes | yes | balanced solutions, dimension |
| 1.2 | CategoricalOperatorAlgebras CA2a | yes | yes | equal-weight state spherical for the balanced choice |
| 3.1 | TemperleyLieb §3.1a | yes | yes | functor from a self-duality with `η ≫ ε = δ` |
| 3.1 | TemperleyLieb §§4.4–4.7 | yes | yes | Markov trace, expectation, uniqueness |
| 3.1 | TemperleyLieb §§6.1, 6.4 | yes | yes | JW characterisation, partial trace `[n+2]/[n+1]`, absorption |
| 3.1 | Subfactors §§3.1–3.3 | yes | yes | analytic adjoint; `R_n = 0` at δ ≥ 2 |
| 3.2 | TemperleyLiebOperatorAlgebras §3.4 | yes | yes | `X_a ⊗ X_1` rule, isometric inclusions |
| 5.1 | Subfactors §§2.3, 2.4, 3.4 | yes | yes | tower, statistical dimension, TL action |
| 5.1 | Subfactors §§5.1, 5.2 | yes | yes | intertwiner identification, extremality, principal graphs |
| 5.1 | CategoricalOperatorAlgebras CA1b, CA2a | yes | yes | correspondence bicategory, duals |
| 5.2 | Subfactors §§6.1, 6.4 | yes | yes | subfactor planar algebras, Jones Thm 4.2.1 |
| 5.2 | CategoricalOperatorAlgebras CA2b | yes | yes | shaded correspondence, Penneys Thm C |

- Source locators checked: 0 (the README has none). Venues confirmed through Crossref: Longo–Roberts (K-Theory 11, 1997), Penneys (Higher Structures 4, 2020), Jones–Penneys (Quantum Topol. 2, 2011), Morrison–Penneys–Peters–Snyder (Internat. J. Math. 23, 2012); §2.1 of the last read in arXiv v3.
- Library declarations opened at the pin: `TauCeti.IsSignedCup` (Dagger/SignedCup.lean:51), `.exactPairing` (:86), `TauCeti.HasUnitarySplittings` (Dagger/Basic.lean:312), `TauCeti.DaggerCategory` (Basic.lean:39), `TauCeti.leftTrace`/`rightTrace` (Pivotal/Trace.lean:88, 93), `leftTrace_tensorObj`/`rightTrace_tensorObj` (Pivotal/Tensor.lean:143, 156), `TauCeti.qInt` (QuantumInteger/Chebyshev.lean:75), `jonesWenzl` (TemperleyLieb/JonesWenzl.lean:118), `jonesWenzl_mul` (:333), `star_jonesWenzl` (:165), `simpleMultiplicities` (Semisimple/Multiplicity.lean:92), `finrank_hom_simple_eq_simpleMultiplicities` (Semisimple/Finrank.lean:43), `tensorRightHomLinearEquiv`/`tensorLeftHomLinearEquiv` (Monoidal/Rigid/Preadditive.lean:98, 76); `leftPartialTrace`: none.
- Cross-roadmap citations resolved: 25 section ids and 7 layer ids, in CategoricalOperatorAlgebras, TemperleyLieb, TemperleyLiebOperatorAlgebras and Subfactors, all on main. All resolve with the content repository's parser and by reading; PresentationsOfMonoidalCategories owns F-symbols as the Scope section says.
- Automatic checks: every worker check passed. Dependency check: `depcheck: 80 roadmaps, 295 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`. No supplier gap; no change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean gives four `sorry` warnings and nothing else. I compared the elaborated signatures with the README: definitions keep only the classes they use, and the theorems carry every binder their statements need. One-tactic probe: `mult_tensor_right` closes by one term; the other three theorems need the Temperley–Lieb theory or a coherence calculation.
- Copy check: 8-word runs, README against the cached Morrison–Penneys–Peters–Snyder text: 10 shared, all bibliography titles.
- Overlap check: read Subfactors, CategoricalOperatorAlgebras (main; its open revision drops no id cited here), TemperleyLiebOperatorAlgebras, PivotalSpherical (main), SUTypeUnitaryReconstruction, SU2ModuleCategoriesAndFullCentreRealization, QuantumGroupsAtRootsOfUnity. Owners of shared objects:
  - principal graphs of an inclusion: Subfactors 5.2 (compared in 5.1);
  - unshaded principal graph and loop bases: CategoricalOperatorAlgebras CA8 (C04);
  - unitary TL fusion rule: TemperleyLiebOperatorAlgebras 3.4 (cited);
  - multiplicities and reciprocity: pinned Tau Ceti (R03).
- Filed text: none found.

Source independence: no locator in the README, so no passage could be set beside a source at its locator. 5 passages (Summary, 2.2, 3.3, 4.1, 4.3) were compared with 1 source (Morrison–Penneys–Peters–Snyder §2.1); none shared. Largest share: none (0 locators); contents comparison: not applicable.

Research link: 3.3–3.4 concern supertransitive principal graphs and the new lowest-weight vectors at the first non-Temperley–Lieb level, the setting of the index-below-5 classification (Morrison–Penneys–Peters–Snyder 2012, §2.1, read). Layer 4 is the loop-weight calculus of graph planar algebras (Jones–Penneys 2011, a README reference; weights as located in Subfactors 7.1).

Scope: mainstream mathematics — operator-algebraic tensor categories (math.OA). Refereed sources: Longo–Roberts (K-Theory 11, 1997), Penneys (Higher Structures 4, 2020), Jones–Penneys (Quantum Topol. 2, 2011), Morrison–Penneys–Peters–Snyder (Internat. J. Math. 23, 2012); venues via Crossref. These carry the surrounding theory; the README locates neither headline (R01).

## Filed text

Filed text: none found.

## Not verifiable

- The sampled sections' locators: the README gives none, so no source text could be checked against a statement.
- The venues of Wenzl (C. R. Math. Rep. Acad. Sci. Canada 9, 1987), Jones, *The annular structure of subfactors* (Monogr. Enseign. Math. 38, 2001) and Goodman–de la Harpe–Jones (MSRI Publ. 14, 1989): not indexed by Crossref; not opened.

## Source issues

- none

## For the human reviewers

- Neither headline (3.4 return formula, 4.3 marginal theorem) has a source in the README. The Scope line rests on refereed literature for the surrounding theory. No cited work lists the pull request's author.
- The copy and arrangement checks could not be made against the cited works, because no locator ties any section to a source.
