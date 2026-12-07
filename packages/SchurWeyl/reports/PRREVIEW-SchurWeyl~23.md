# Review of SchurWeyl (pull request #3794 at 4bfc10a)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1445 changed lines since `2b467e2`. It checks the new Layer 10 (§§10.1–10.13), its 65 new Lean declarations, the four Layer 4 renames, the edited overview, guide, consumer, scope, contract and reference text, and the pull request's description. The four findings of the previous review are repaired and no finding remains: the `σ_j` clause of §10.9 item 3 is now the true statement with its counterexample as a Check, §10.11 consumes no roadmap outside `main`, the sign `(−1)ⁿ n!` is right, and the base change and the Nagata–Higman theorem are stated in Lean. There are four small corrections (one about untouched text) and three format notes, none blocking. One point is left for the human reviewers: Procesi 1976, the source Layer 10 cites most, could not be read.

## C01 — `trace_conjLinear` is an instance of a theorem the pinned Tau Ceti already proves

As a target it asks an implementer for nothing, and the route of §10.11 item 2 re-derives through the Kronecker product a formula the library has. `Matrix.trace_mulLeft_comp_mulRight` (`TauCeti/LinearAlgebra/Matrix/Trace/LinearMap.lean`) states, for all square `A, B` over a commutative ring, that `Z ↦ A Z B` has trace `tr A · tr B`; on a copy of the file, `exact Matrix.trace_mulLeft_comp_mulRight _ _` closes the statement of `trace_conjLinear` with no error.

Cite that declaration in the route and the *Needs:* line of §10.11 and under *From Tau Ceti*. In the Lean file, either mark the theorem as a sanity check of the convention or state in its place the part of item 2 that is new, the trace `tr A · tr A⁻¹ − 1` of the restriction to the trace-zero matrices.

## C02 — The module docstring does not name three Layer 10 results that the overview announces and the file does not state

A reader of the docstring concludes that everything in Layer 10 except the invariants of `GL_n^g` and Zubkov's relations is stated. Not stated either are: the relations for `O_n` (§10.13 item 2; the overview has "with Procesi's and Lopatin's relations for `O_n`"), which lack the same symbolic ring `N_σ` and the elements `σ_(t,r)`; the determinantal description of the semi-invariants of a general quiver (§10.12 item 4, of which only the Kronecker case `kroneckerSemiInvariants_eq_adjoin_det` is stated), which lacks the additive category of paths; and the vanishing `Hⁱ(GL_n, R[M_n^m]) = 0` of §10.8 item 4, which lacks a carrier for rational cohomology. Add a sentence naming them with what each lacks.

## C03 — §§10.4, 10.6 and the generators of §10.10 still cite their primary sources by year alone

"(Procesi 1976)" closes §10.4 (line 1526) and §10.6 (line 1599), and the route of §10.10 has "Procesi 1984" and "Domokos–Kuzmin–Zubkov 2002" (lines 1836–1837), each without a theorem or section. The other sections of the layer now carry open secondary locators, all of which check (Drensky 2007, Theorems 2.5 and 2.11; Lopatin 2012, Theorem 1.4; Derksen–Makam, §6). Give the theorem or section numbers for these three as well.

## C04 — Untouched text: README, *From Tau Ceti*, Layer 0 (line 2262), names a declaration that exists in neither pinned library

`TauCeti.partitionEquivYoungDiagram` is declared nowhere at the pins; the equivalence is Mathlib's `YoungDiagram.equivPartition` (`Mathlib/Combinatorics/Enumerative/Partition/YoungDiagram.lean`). Carried over from the two previous reviews, for a separate pull request.

## N01 — The description's generated `depends-on` block still lists CommutingMatricesAndSchursBound and SurfaceGroupCharacterVarieties as suppliers that merge first. At this head the first is named only in the scope paragraph, as the owner of the field theory that §10.11 does not consume, and the second only as a consumer of §§10.6–10.11; the prose of the description says so correctly ("consumes no other roadmap").

## N02 — The contract paragraph for IntegralHeckeAndGaloisDeterminants §0.2 cites the titled statement *The trace of a determinant is a pseudocharacter*; under that title it stands in §0.5 there (§0.2 defines pseudocharacters and announces it). Cite §§0.2 and 0.5.

## N03 — *From Mathlib* and *From Tau Ceti* list `Matrix.trace_fin_two` and `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two` for Layer 10; no section of the layer uses either (they served the rank-two material that moved to SurfaceGroupCharacterVarieties Layer 0).

## Previous findings

- R01 (the `σ_j` clause of §10.9 item 3 false for `n = 4` in characteristic two): repaired. Item 3 now reads "Every `σ_j(ρ_A(w))` … is an integer polynomial in the `σ_i(u(A))` … and the `det(A_i)⁻¹`", the route goes through `ℤ[M_n^m]^(GL_n)[1/∏ det X_i]`, and the `𝔽_4` pair is the last Check (recomputed below).
- R02 (CommutingMatricesAndSchursBound as a supplier): repaired. The route of §10.11 proves the residue-field step itself; the roadmap is gone from the *Needs:* line, the *Dependencies* and the contracts, and remains only in the scope paragraph as an owner of what §10.11 does not treat.
- R03 (sign in §10.9 item 2): repaired; "`(−1)ⁿ n!` times the left side of item 1 (for `n = 1` it reads `tr X_1 · 1 − X_1`)".
- R04 (base change statable and absent): repaired; `schemeMatrixInvariants_baseChange` is stated, §10.8 item 2 names it with the universe restriction, and the docstring no longer lists it as not statable.
- C01 (*Needs:* of §§10.7 and 10.9), C02 (LanglandsParameterStacks §4.1), C03 (torsion-freeness of `H¹`), C04 (infinite field in the overview), C06 (Nagata–Higman stated as `nagataHigman_sq`), C07 (description), C08 (empty word), N01, N02: repaired. C05: partly (C03 here). C09: not repaired, untouched text (C04 here).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.1 `intertwiningMap_tensorPowerRep_eq_zero` | `n = 1, p = 0, q = 1`; `𝔽_2` | `t` acts by `1` and `t`; over `𝔽_2`, `GL_1 = 1`, identity equivariant | holds; `Infinite K` needed |
| §10.2 `trace_permTensorAction_comp_map` | `σ = finRotate 3`, the Check's matrices; `reindex_tprod` convention | `Σ_i ∏_k (X_k)_(i_(σ⁻¹k), i_k)`; `tr X_0X_1X_2 = 5`, `tr X_0X_2X_1 = 4` | holds |
| §10.2 `ker_permTensorActionAlgHom` | `n = 0`, `N ≥ 1` | antisymmetrizer of one letter `= 1`, ideal everything; target `End(0) = 0` | holds |
| §10.3, §10.7 generation theorems | `n = 0`; `n = 1` | `n = 0`: ring `K`, empty word trace `0`, adjoin `= ⊥ = K`; `n = 1`: length `≤ 1` gives coordinates | holds |
| §10.5 `ker_traceSymbolMap` | `n = 0`; `m = 0` | `n = 0`: identities are the `t_w`, kernel `(t_w)`; `m = 0`: `t_1(t_1 − 1)⋯(t_1 − n) ∈ (t_1 − n)` | holds |
| §10.7 `nagataHigman_sq` | `n = 0, 1, 2` | `n = 0`: `0⁰ = 1 = 0`, `A` trivial, empty product `1 = 0`; `n = 1`: `B = 0`; `n = 2`: `N(2) = 3 ≤ 4` | holds; Drensky 2007, Thm 2.6 and after 2.7 |
| §10.8 item 2 `schemeMatrixInvariants_baseChange` | `S = 0`; `n = 0`; `ℤ → 𝔽_2`, `n = 2, m = 1` | both sides `0`; all of `R`; `𝔽_2[tr X, det X]` is the image of `ℤ[tr X, det X]` | holds; needs item 1 and flatness of `C_d` |
| §10.8 route, items 2 and 4 | exact sequences `0 → I → F → B → 0`, `0 → B → F ⊗ O → C → 0` | `Tor_1(C, 𝔽_p) = I_(𝔽_p)/im(I ⊗ 𝔽_p)`; `H¹ ⊆ C_d`; `Tor(H^(i+1), 𝔽_p) = 0` for `i ≥ 1` | sound as rewritten |
| §10.8 item 5, `n = 1` Check | Amitsur at `x + y` | `σ_2(x + y) = σ_2(x) + σ_2(y) + tr x tr y − tr xy` | true; Lopatin 2012, Thm 1.5, Remark 1.6 |
| §10.9 item 2 `multilinearCayleyHamilton` | `n = 0`; `n = 1` from the Lean body | `n = 0`: `1 = 0` in `M_0`; `n = 1`: `tr X_1 · 1 − X_1 = 0` | holds |
| §10.9 item 2, "`(−1)ⁿ n!`" | `n = 1, 2` | `n = 1`: `−(X − tr X)`; `n = 2`: coefficient of `X²` is `2` | true |
| §10.9 item 3, `σ_j` clause and last Check | `𝔽_4`, `D = diag(c, c, c², c²)`, `D'` | `det = c⁶ = 1`; `D² = D'`; `σ_2(D') = c⁴ + 4c³ + c² = c + c² = 1`; `DD' = 1`, `σ_2 = 6 = 0`; word traces `2(λ + μ) = 0` | Check true; clause now consistent with it |
| §10.9 item 3 `exists_tracePolynomial_SL` | `n = 0`; `n = 1`; `j > n` | trace `0`, `P = 0`; `P = 1`; `charCoeff` at `j > n` is `±det = ±1`, harmless | holds |
| §10.10 pair, Checks | unipotent pair; `R = 0` | `(2, 2, 1, 1, 3)`, mod 2 `(0, 0, 1, 1, 1)`; trivial | true |
| §10.11 item 1 and new route | `diag(1, 2)`, `diag(1, 3)` over `ℤ`; `n = 0, 1` | discriminants `1`, `4`; `diag(a, b) = (2a − b) + (b − a)g`; `β = −1/2`; both sides `⊤` | holds; route self-contained |
| §10.11 item 2 `trace_conjLinear` | the pinned `Matrix.trace_mulLeft_comp_mulRight` | closes by `exact` with that lemma | true; C01 |
| §10.12 items 1–4 | empty word; `A_2`, `α = (n, n)`; Kronecker `m = 1` | `w(X̃) = 1`; `det(g_2⁻¹ X g_1)`, weight `(1, −1)`; `f_T = tⁿ det X` | holds; Derksen–Makam Thm 6.2, Cor 6.3; DM15 Thms 1.4, 5.1 |
| §10.13 definitions and item 1 | `Sp_2`; `O_1` | `g⁻¹ = −J gᵀ J`, `X^* = adj X`; trivial action, coordinates are traces | holds; Lopatin 2009, Cor 2(b), (e) |
| §10.13 item 2 | Lopatin 2012, Thms 1.1 and 1.3 | `t + 2r = n + 1` in characteristic zero; `t + 2r > n` modulo free relations for `char ≠ 2` | as cited |

- Downstream use: NonabelianLevelStructures §5.1's `gap:integral-rank-two-invariants`, 3 clauses: generation by traces of words and determinants over every `R` → `schemeMatrixInvariants_fin_two`, `schemeMatrixInvariants_two_two`; base change → `schemeMatrixInvariants_baseChange`; surjective restriction to `SL_2 × SL_2` → `exists_schemeMatrixInvariants_of_isSLTupleConjInvariant`.
- Downstream use: GeometricTopologyPartII §2.1, trace generation of the invariants of `SL_n^g` in characteristic zero, 3 clauses: the ring → `detOneIdeal`; invariance → `IsSLTupleConjInvariant`; generation → `exists_wordTrace_of_isSLTupleConjInvariant`.
- Source locators checked against the text (21): Drensky 2007, Theorems 2.5, 2.6, 2.7, 2.10, 2.11 and the bounds between 2.7 and 2.10 (Drensky2007 lines 349–409, 456–470); Lopatin 2012, §1.1, Theorems 1.1, 1.3, 1.4, 1.5, Remark 1.6, the references to Definition 3.2 and Remark 3.4 (Lopatin2012 lines 22–60, 106–168); Derksen–Makam 2016, Theorem 1.2, Proposition 4.1, the paragraph before Theorem 6.2, Theorems 6.1–6.2, Corollary 6.3, Proposition 7.2 (DerksenMakam2016 lines 62, 217, 287–318); Lopatin 2009, §2.2 and Corollary 2(b), (d), (e) (Lop06 lines 284–299, 517–532); Derksen–Makam 2015, Theorems 1.4 and 5.1 (DM15 lines 87, 640–651).
- Library declarations opened at the pins: `TauCeti.permTensorAction` (`RepresentationTheory/Symmetric/TensorAction/Basic.lean`, the reindexing representation), `Matrix.trace_mulLeft_comp_mulRight` (`LinearAlgebra/Matrix/Trace/LinearMap.lean`), `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`, `TauCeti.permTensorActionAlgHom_injective_iff`, `TauCeti.ComoduleAlgebra.coinvariants`, `TauCeti.ComoduleAlgebra.comap_map_coinvariants`, `Matrix.discr`, `Matrix.trace_kronecker`, `NonUnitalSubalgebra`, `Matrix.ProjGenLinGroup`, `Matrix.J`, `Matrix.symplecticGroup`, `YoungDiagram.equivPartition`. Neither pin has the Nagata–Higman theorem, a centralizer theorem under a discriminant hypothesis, or pseudocharacters.
- Cross-roadmap citations resolved: IntegralHeckeAndGaloisDeterminants §§0.2, 0.4, 0.5, 6.4 with `Determinant.exists_vaccarino` and `Determinant.isPseudocharacter_trace` (that roadmap's `Suggested.lean`), ReductiveGroups §1.1, QuiverRepresentations Layer 1, LanglandsParameterStacks §§2.1, 3.8, 4.1 (its good filtrations, `Hⁱ(G, ∇_λ) = 0`, Donkin's criterion and tensor stability are as the contract says), NonabelianLevelStructures §5.1 and its gap text, SurfaceGroupCharacterVarieties §§4.1, 7.2 (all on `main`); SurfaceGroupCharacterVarieties Layer 0, §§0.3, 0.5 and GeometricTopologyPartII §2.1 (open pull requests, cited as consumers and named in the description).
- Merge-base comparison: no layer, heading or item removed or retitled; Layer 10 added; the four Lean names removed are the four renamed, statements unchanged.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 51 `declaration uses sorry` warnings, no error, no other warning. `#check @` of the two new theorems agrees with §§10.7 and 10.8 item 2. One-tactic probe on a copy: `trace_conjLinear` closes (C01); `nagataHigman_sq`, `schemeMatrixInvariants_baseChange`, `centralizer_eq_adjoin_of_isUnit_discr` and `multilinearCayleyHamilton` do not. No file changed outside the folder.

Overlap check: read SymmetricFunctions, ClassicalGroups, NonintersectingPathsAndLGV (on `main`) and ModularSchurWeyl (open); nothing shared. Searched every roadmap, open and on `main`, for the Nagata–Higman theorem: the hits are consumers of §10.7 (GeometricTopologyPartII, SurfaceGroupCharacterVarieties). Good filtrations over a field are owned by LanglandsParameterStacks §4.1 and now cited; pseudocharacters and Vaccarino's theorem by IntegralHeckeAndGaloisDeterminants, cited. AmitsurLevitzki and CommutingMatricesAndSchursBound, to which the scope paragraph leaves two subjects, are open pull requests whose files were not given: ownership against them was not checked.

Source independence: changed passages only; 10 passages compared with 5 sources (the Nagata–Higman statement of §10.7, the `n = 2` generators, §10.3 and the kernel of §10.2 with Drensky 2007 §2; the `σ_j` convention, §10.8 item 5 and §10.13 item 2 with Lopatin 2012 §§1.1–1.2; §10.13 item 1 with Lopatin 2009 Corollary 2; §10.12 items 1–3 with Derksen–Makam 2016 §6; §10.12 item 4 with Derksen–Makam 2015 §5), none shared beyond forced formulas and the five-word phrase "a surjection of graded rings"; largest share Procesi 1976, 10 of 62 Layer 10 citations, not read; among the sources read, Derksen–Makam 2016 with 8; contents compared with Drensky 2007 §2 (Theorems 2.5, 2.6, 2.7, 2.10, 2.11 fall in §§10.3, 10.7, 10.7, 10.7, 10.2 and 10.5: another order) and Derksen–Makam 2016: independent.

Research link: Layer 10 states the Procesi (1976)–Razmyslov (1974) fundamental theorems for matrix invariants, Donkin's (1992) and Zubkov's (1996) characteristic-free forms, and the quiver theorems of Le Bruyn–Procesi (1990) and Derksen–Weyman (2000); Chen (2024) uses the integral rank-two case. Rests on the README's references and consumer list, and on Lopatin 2012 §1.

## Not verifiable

- Procesi 1976, Razmyslov 1974, Formanek 1991, Procesi's *Lie Groups* Chapter 11: paywalled or print only; the citations of §§10.4 and 10.6 that rest on Procesi 1976 alone were not checked (seeded target 10.6). Seeded targets 10.2 and 10.3 were checked through Drensky 2007.
- Goodman–Wallach §5.3.1 (seeded target 10.1): Springer only.
- Procesi 1984 and Domokos–Kuzmin–Zubkov 2002 (generators of §10.10): paywalled.
- Chenevier, Proposition 2.38; DKSW, Theorems 4.10 and 4.16; Chen 2024, Theorem 5.2.1; Schofield–Van den Bergh, Theorem 2.3: not re-read in this round (the passages citing them are unchanged since the previous review, which read them).
- The seeded targets 4.1, 4.3, 7.1, 7.3, 7.5, 8.1, 9.3 and 9.6 lie in text the change neither touches nor affects; their locators were not re-read.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi 1976 (Adv. Math. 19), the source Layer 10 cites most (10 of 62 citations, none with a theorem number), could not be read legally; Layer 10's wording and arrangement were not compared with it.
