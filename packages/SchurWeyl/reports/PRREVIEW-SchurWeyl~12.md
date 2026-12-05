# Review of SchurWeyl (pull request #3794 at 0605cd2)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 742 changed lines since `2b467e2`. It checks the new Layer 10, its 35 Lean declarations, the edited overview, guide, consumer, scope and contract text, and the suppliers and consumers it names. The mathematics holds wherever it was computed: the Fricke identities, the `GL_2` triple relation, the pair independence and every Check of §§10.1–10.4 and 10.6–10.8. Two sentences are false, though: the trace expansion in the proof sketch of §10.2 uses `σ` where it needs `σ⁻¹` and contradicts that section's own Check, and the fourth Check of §10.5 forgets `t_1`. Three planning defects also block: §10.8 restates NonabelianLevelStructures §5.1's `integral_trace_coordinates`, the *Needs:* lines of §§10.7–10.8 run in two cycles, and step 5 of §10.8 rests on a good filtration that nobody states. There are nine small corrections (one about untouched text) and five format notes (one about untouched text). One point is left for the human reviewers: Procesi 1976, the most-cited source of Layer 10, could not be read.

## R01 (P2) — §10.8's `SL_2 × SL_2` statements are NonabelianLevelStructures §5.1's `integral_trace_coordinates` in another model, so that theorem now has two owners

As things stand, two roadmaps on `main` would plan and prove the same surjectivity and the same algebraic independence, and a reader cannot tell which declaration the library should have. NonabelianLevelStructures §5.1, on `main`, states the following for every commutative ring: `R[x, y, z] → 𝒪(SL₂ × SL₂)`, `x, y, z ↦ tr A, tr B, tr AB`, is injective, and its image is the set of functions invariant under `GL₂`-conjugation on `S`-points (`integral_trace_coordinates` in its `Suggested.lean`). It also plans its own independence proof. `exists_pairTraceCoordinates_of_isSLTupleConjInvariant` and `pairTraceCoordinates_injective` state the same two halves on `R[M_2²]/(det A − 1, det B − 1)`, with the same invariance predicate. Step 4 of §10.8 even says that its injectivity is "NonabelianLevelStructures §5.1's injectivity Check" (README line 1679). The gap that §10.8 answers asks for less: generation of the pair invariants by traces of words and determinants, compatibility with base change, and surjectivity of the restriction to `SL₂ × SL₂` (NonabelianLevelStructures, *What LanglandsParameterStacks must provide*).

There are two ways to fix this. (a) State the third clause in the gap's own terms, dropping the trace-coordinate form: every function on `SL₂ × SL₂` that is invariant under `GL₂`-conjugation is the restriction of an element of `schemeMatrixInvariants R 2 2`. Then drop `pairTraceCoordinates_injective`, and in the overview, in §10.7 and in the consumer list describe `O(SL₂ × SL₂)^(GL₂) = R[x, y, z]` as what NonabelianLevelStructures §5.1 derives from §10.8. (b) Keep both statements here, and revise NonabelianLevelStructures §5.1 in its own pull request so that it cites them and keeps only the transport to Tau Ceti's Hopf-algebra model.

## R02 (P2) — The *Needs:* lines of §10.7 and §10.8 form two cycles, one inside Layer 10 and one through two other roadmaps

As written, no order of construction satisfies these dependency lines. Inside the layer: §10.8 needs §10.7 (line 1693), while §10.7 gets the independence of its five pair generators, and of `x, y, z`, from "§10.8's step 4" (lines 1578–1580). That forward reference is missing from §10.7's *Needs:* line (1610), and listing it would close the loop §10.7 → §10.8 → §10.7. Across roadmaps: §10.7 needs SurfaceGroupCharacterVarieties §0.5 (line 1610). At the head of that roadmap's open revision, §0.5 needs NonabelianLevelStructures §5.1 ("uniqueness in item 1"), and this README makes NonabelianLevelStructures §5.1 a consumer of §10.8 (line 1734).

The edge §10.8 → §10.7 is not needed. §10.8 takes from §10.7 only the `2 × 2` Cayley–Hamilton identity and `tr(X adj Y) = tr X tr Y − tr XY` (step 1), and its step 4 already uses these directly through `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two`. The fix: drop §10.7 from §10.8's *Needs:* line, write "the `2 × 2` trace identities of step 4" in step 1, and add §10.8 (step 4) to §10.7's *Needs:* line. Both cycles then open.

## R03 (P2) — Step 5 of §10.8 uses a good filtration of the polynomial ring under conjugation that no target and no supplier states

The surjectivity onto `O(SL₂ × SL₂)^(GL₂)` therefore rests on a theorem that nobody is asked to prove. Step 5 takes "Over every field F, F[M_2²] has a good filtration (Donkin 1992)" from the literature alone (line 1682). IntegralHeckeAndGaloisDeterminants §6.4 supplies the acyclicity of modules with good filtrations and the good filtrations of the adjoint tensor powers `𝒜^{⊗k}`, but it mentions the polynomial ring `ℤ[a, b, c, d]` only in a Check. LanglandsParameterStacks states a good filtration for `O(Gⁿ)`, the group rather than the matrix space, and Layer 10 has no such target. The integral statement is DKSW, Theorem 4.10 (`ℤ[a_i, b_i, c_i, d_i]` under simultaneous conjugation has a good filtration).

The fix: add this as a target of §10.8 with that locator. Together with §6.4's integral acyclicity it gives `Hⁱ(GL₂, ℤ[M_2²]) = 0` for `i > 0` at once, and the route's universal-coefficient step then covers every `R` without going through fields. Alternatively, ask IntegralHeckeAndGaloisDeterminants §6.4 to state it as a target.

## R04 (P2) — The expansion in the proof sketch of §10.2 is the one for `σ`, not `σ⁻¹`, and it contradicts the section's own Check

An implementer who follows the sketch derives `tr_(σ⁻¹)` and cannot reach the stated identity. `TauCeti.permTensorAction R n N σ` is `PiTensorProduct.reindex σ`, which puts `v_j` in slot `σ j` (`reindex_tprod`, as the sketch says). So slot `k` of `(σ⁻¹ ∘ (X_1 ⊗ ⋯ ⊗ X_N))(e_i)` holds `X_(σ k) e_(i_(σ k))`, and the diagonal coefficient is `∏_j (X_j)_(i_(σ⁻¹ j), i_j)`. The sketch writes `∏_j (X_j)_(i_(σ j), i_j)` (line 1423). Take the second Check's matrices with `σ = finRotate 3`. The correct sum is `5 = tr(X_0 X_1 X_2)`, as the theorem and the Check say. The sketch's sum is `4 = tr(X_0 X_2 X_1)`, and summing its product along a cycle reads the cycle backwards. The fix: write `Σ_i ∏_j (X_j)_(i_(σ⁻¹ j), i_j)`.

## R05 (P2) — The fourth Check of §10.5 is false as written: modulo the cyclic relations alone, the kernel in multidegree `(1, 1, 1)` is not a line

A test written from this Check would fail. `t_1` has multidegree `0`, so `(t_1 − 2) t_X t_Y t_Z` and `t_1 · fundamentalTraceIdentity(X, Y, Z)` both have multidegree `(1, 1, 1)` and lie in the kernel of `traceSymbolMap K 3 2`. Modulo the cyclic relations, `K[t_w]` is a polynomial ring in which `t_1` is a variable, and there these elements are independent of the fundamental trace identity, which contains no `t_1` (line 1537). The fix: "modulo the cyclic relations and `t_1 − n`", or "among the six products `t_X t_Y t_Z, …, t_(XZY)`".

## C01 — §§10.2 and 10.5 restate IntegralHeckeAndGaloisDeterminants §0.2 without citing it

The cycle trace `tr_σ` (`cycleWord`, `cycleTrace`) is that roadmap's `cycleProduct` and `cycleTerm` with `T = tr`, and the fundamental trace identity is its pseudocharacter identity. Its *The determinant of a matrix representation* (applied to the identity of `M_n(A)`) and *The trace of a determinant is a pseudocharacter* (`Determinant.isPseudocharacter_trace`) together show that every fundamental trace identity vanishes on `n × n` matrices over every ring. That is the inclusion `traceRelations ⊆ ker` of `ker_traceSymbolMap`. Name these in §10.2, in §10.5 and in the supplier contracts. The Lean carriers here stay, since another roadmap's module cannot be imported.

## C02 — Goldman 2009 is cited at §2 for the three-generator Fricke relation, which is in §5.1

The References entry (line 2091) gives "§2", and §10.7 cites Goldman 2009 only in its triples paragraph. Goldman's §2 is *Traces in SL(2, C)* (cyclic and two-generator groups). The sum and product relations, and the statement that `t_123` and `t_132` are the roots of an irreducible monic quadratic, are §5.1, (5.1.1)–(5.1.2). Write "§5.1, (5.1.1)–(5.1.2)" for the triples, and §2.2 if the pair statement is also meant.

## C03 — Most of Layer 10's citations name a paper with no theorem, section or page

"Procesi 1976" (§§10.2–10.6), "Razmyslov 1974", "Formanek 1991", "Sibirskii 1968; Procesi 1984", "Horowitz 1972; Magnus 1980", "Donkin 1992" and "Domokos–Kuzmin–Zubkov 2002" carry no locator. In a 75-page article, a reader cannot find the first or second fundamental theorem from the year alone. Add the theorem numbers (and printed pages where useful).

## C04 — The module docstring says §10.6 is not statable for want of a localization carrier, but its `SL_n^g` half needs no localization

The generation of the invariants of `SL_n^g` by traces of words is the statement `exists_frickeTripleCoordinates_of_isSLTupleConjInvariant` makes, written for all `m, n` with the file's own `IsSLTupleConjInvariant` and `detOneIdeal`. GeometricTopologyPartII §2.1 consumes exactly this statement. The following, appended inside the Layer 10 section, elaborates:

```lean
theorem slTuple_traceGeneration (K : Type u) [Field K] [CharZero K] (m n : ℕ)
    (f : TupleCoord K m n) (hf : IsSLTupleConjInvariant f) :
    ∃ p ∈ Algebra.adjoin K (Set.range (wordTrace K m n)), f - p ∈ detOneIdeal K m n := sorry
```

Either state it, or limit the docstring's sentence to `GL_n^g`.

## C05 — Two consumers named in the consumer list do not consume what is attributed to them

"LanglandsParameterStacks §3.8 consumes §10.3" (line 1736): that section, on `main`, takes the generation of invariant functions on tuples from Lafforgue's Remark 11.8 with Procesi's inputs, and its *Needs:* line names no SchurWeyl section. "NonabelianLevelStructures §5.1 consumes §10.8" (line 1734): that roadmap names LanglandsParameterStacks as the supplier of `gap:integral-rank-two-invariants`. Write "can consume" or "whose gap §10.8 provides (the gap names LanglandsParameterStacks as its supplier)", or revise those roadmaps in their own pull requests.

## C06 — The irreducibility argument for the Fricke polynomial in §10.7 works over `ℚ`, not over every field of characteristic zero

Saying that `P² − 4Q` is "negative at a rational point, hence not the square of a polynomial" (line 1602) does not exclude `P² − 4Q = −G²` with `G ∈ ℚ[x]`, which is a square over `ℂ` (`−64 = (8i)²`). The conclusion is true: `x_1² x_2² x_3²` has coefficient `1` in `P² − 4Q`, so a square root over `K̄` would lie in `ℚ[x]` up to sign. Add that sentence.

## C07 — `aeval_frickeRelation_mem_detOneIdeal` asks for nothing beyond SurfaceGroupCharacterVarieties §0.3

Its docstring says as much: it is that roadmap's two root identities evaluated at the generic triple in `R[M_2³]/(det X_i − 1)`. If it is kept as the sanity check that `frickeRelation` is the polynomial whose roots are `tr ABC` and `tr ACB`, which is useful, say so in its docstring.

## C08 — The description names SurfaceGroupCharacterVarieties as a consumer and omits two suppliers this head adds

"It consumes IntegralHeckeAndGaloisDeterminants §6.4 (…) and names SurfaceGroupCharacterVarieties, LanglandsParameterStacks §3.8 and GeometricTopologyPartII as consumers." At this head, §10.7 consumes SurfaceGroupCharacterVarieties §§0.3 and 0.5 (Layer 0 of its open revision), and §10.8 consumes ReductiveGroups §1.1. "Closes `gap:integral-rank-two-invariants`" also needs NonabelianLevelStructures to name SchurWeyl as the gap's supplier, since it names LanglandsParameterStacks. Suggested text: "It consumes IntegralHeckeAndGaloisDeterminants §6.4, ReductiveGroups §1.1 and SurfaceGroupCharacterVarieties §§0.3, 0.5, and names NonabelianLevelStructures §5.1, LanglandsParameterStacks §3.8 and GeometricTopologyPartII as consumers; it provides what `gap:integral-rank-two-invariants` asks for."

## C09 — Untouched text: README, *From Tau Ceti*, Layer 0 (line 1875), names a declaration that exists in neither pinned library

`TauCeti.partitionEquivYoungDiagram` is declared nowhere at the pins. The equivalence between Young diagrams with `n` cells and partitions of `n` is Mathlib's `YoungDiagram.equivPartition` (`Mathlib/Combinatorics/Enumerative/Partition/YoungDiagram.lean`).

## N01 — Pull-request numbers in the text: README lines 62, 1593, 1597, 1610, 1737, 1821, 1826 and 2042, and the docstring of `aeval_frickeRelation_mem_detOneIdeal`

"(open PR 3784)" and "(extension in open PR 3797)" will be wrong once those pull requests merge. Cite GeometricTopologyPartII and SurfaceGroupCharacterVarieties Layer 0 by name and section.

## N02 — Layer 10's *Dependencies* (line 1719) omit SurfaceGroupCharacterVarieties §§0.3 and 0.5, which §10.7 needs.

## N03 — `conjSubst g` is `f ↦ f(g X g⁻¹)`, the action of `g⁻¹` for the README's convention `(g · f)(X) = f(g⁻¹ X g)`; this is harmless for invariants, and one clause in the Layer 10 introduction would say so.

## N04 — §10.1 cites Goodman–Wallach §5.3.1, which is not among the locators in that work's References entry.

## N05 — Untouched text: `Suggested.lean`, `spechtModule_tensor_sign_iso`, `inducedSpechtTranspose`, `kroneckerDoubleTranspose`, `kroneckerSingleTranspose`

These conclude `Nonempty (…)` of an isomorphism or intertwining equivalence, but their names read as names of the maps. The convention would be a `nonempty_…` name, or the map given as data.

## Previous findings

The previous AI review of this folder read pull request #3027, which adds §8.4. Its findings are matched here against this head:

- C01, C02 and N01 of that review concern §8.4 (its *Needs:* line, the overlap with AutomorphicLFunctionsAndLocalFactorsPartII §4.4, a convention Check). §8.4 is not in this head, which branches from a `main` that does not have it, so they do not apply here. They stay with pull request #3027, which merges cleanly with this one.
- C03 (`TauCeti.partitionEquivYoungDiagram`): not repaired; untouched text, restated as C09.
- N02 (the four `Nonempty` names): not repaired; untouched text, restated as N05.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.1 `intertwiningMap_tensorPowerRep_eq_zero` | `n = 0`; `n = 1, p = 0, q = 1` over infinite `K` and `𝔽_2` | `n = 0`: source or target `0`; `t·1` acts by `t^p`, `t^q`, so `(t^p − t^q) f = 0`; over `𝔽_2` the identity is equivariant | holds; `Infinite K` used |
| §10.1 Check 2 | `p = q = 2`, `n = 2, 1` | `dim End_GL(V ⊗ V) = 2` (identity, flip); `n = 1`: `1` | true |
| §10.2 `trace_permTensorAction_comp_map` | `σ = finRotate 3` with the Check's matrices; `N = 0`; `n = 0` | `tr(σ⁻¹ ∘ X^⊗) = 5 = tr X_0X_1X_2`; `N = 0`: `1 = 1`; `n = 0, N ≥ 1`: `0 = 0` | holds; Check true |
| §10.2 sketch expansion (R04) | same matrices | sketch's `Σ_i ∏_j (X_j)_(i_(σ j), i_j) = 4 = tr X_0X_2X_1`, against `5` | false |
| §10.2 `ker_permTensorActionAlgHom` | `n = 2, N = 3`; `n = 1, N = 2`; `n = 0, N = 1` | `dim ker = 1 = dim I_(1,1,1)`, span of `tr_σ` is `6 − 1 = 5`; `tr X tr Y − tr XY`; `n = 0`: antisymmetrizer `= 1`, ideal = all = kernel | holds |
| §10.2 Check 3 relation | `X = Y = Z = I_2` | `8 − 4 − 4 − 4 + 2 + 2 = 0` | true |
| §10.3 `matrixInvariants_eq_adjoin_wordTrace` | `n = 0`; `m = 0`; `n = 1`; `m = 1, n = 2`, char 2 | `n = 0`: `K = adjoin{0}`; `m = 0`: `K`; `n = 1`: monomials; char 2: `tr X² = (tr X)²`, `det X` missing | holds in char 0; Checks true |
| §10.4 `slMatrixInvariants_eq` and Checks | `diag(2,1)` over `ℚ`; `n = 1`; product of six `GL_2(𝔽_2)`-conjugates of `x_11` | `x_12 ↦ 2x_12`, needs `t² = 2`; product is `(ab)³` on `diag(a,b)` but `0 ≠ det³ = 1` at `[[1,1],[0,1]]` | holds; Checks true |
| §10.5 `ker_traceSymbolMap` | `n = 0`; `m = 0`; `n = 1`; `n = 2`, all words `X` | `n = 0`: both `(t_w)`; `m = 0`: `t_1(t_1 − 1)⋯(t_1 − n) ∈ (t_1 − n)`; `p_1³ − 3p_1p_2 + 2p_3 = 6e_3` | holds |
| §10.5 Check 3 | `S_(n+1)`, signed cycle count | `Σ sgn(σ) x^(c(σ)) = x(x−1)⋯(x−n)`; for `n' < n` the trace map kills the other relations, not `t_1 − n` | true |
| §10.5 Check 4 (R05) | `(t_1 − 2) t_X t_Y t_Z` | in the kernel, multidegree `(1,1,1)`, independent of FTI modulo cyclic relations | false as written |
| §10.6 `GL_n^g`, `SL_n^g` | `n = 1`; `n = 2, g = 1` | `K[x_i^(±1)]` = trace functions; `O(SL_2)^(SL_2) = K[tr X]`, `tr X⁻¹ = tr X` | holds; `SL` half statable (C04) |
| §10.7 and §10.8 pair independence | step-4 pair over `R[x,y,a,b,ζ^(±1)]` | `tr = x, y`; `det = a, b`; `tr AB = −aζ⁻¹ − bζ`; `ζ^d` coefficient `(−b)^d c` | holds over every `R` |
| §10.7 Fricke relation | 300 random triples in `SL_2(ℤ)` | `t + t' = P` and `t t' = Q` in all 300 | holds |
| §10.7 Checks | the four listed triples | `(2,2,0,3,1,−1)`, `P = Q = 0`; `(2,2,3,3,4,4)`: `13 = 7+6`, `42 = 7·6`; `(0,0,0,2,2,2)`: `−64`; all `2`: `P = Q = 4` | true |
| §10.7 `GL_2` triple relation | 500 random triples in `M_2(ℤ)` | sum and determinant-weighted product formulas hold in all 500; multihomogeneous of degree `(2,2,2)` | holds |
| §10.7 commutator trace | 200 random pairs in `SL_2(ℤ)`; `(I, I)` | `x² + y² + z² − xyz − 2` in all 200; value `2` at `(I, I)` | holds |
| §10.7 irreducibility (C06) | `K = ℂ` | `−64 = (8i)²`; coefficient of `x_1²x_2²x_3²` in `P² − 4Q` is `1` | conclusion true, reason ℚ-only |
| §10.8 step 3 | `F = F_d`, `G = F_d ⊗ O(GL_2)`, `C = coker(δ − ι)` | `ker((δ−ι)⊗𝔽_p)/(ker ⊗ 𝔽_p) ≅ Tor_1(C, 𝔽_p)`, the image being torsion-free | holds |
| §10.8 step 5 | `det A − 1`, `det B − 1` | unit constant coefficient, so regular; `(M/I)^G = M^G/(f_1,f_2)M^G` from `H¹ = H² = 0` | holds given R03's input |
| §10.8 Checks | the unipotent pair; `𝔽_2`; `R = 0` | `(2,2,1,1,3)`, mod 2 `(0,0,1,1,1)`; `tr A² = (tr A)²`; both sides `0` | true |
| R01 | NonabelianLevelStructures §5.1 against §10.8 | there: injective and range = invariants on `𝒪(SL₂)⊗𝒪(SL₂)`; here: the same two halves on `R[M_2²]/(det − 1)` | duplicate |
| R02 | §§10.7, 10.8, SurfaceGroupCharacterVarieties §0.5, NonabelianLevelStructures §5.1 | §10.8→§10.7 (l. 1693); §10.7→§10.8 step 4 (l. 1578); §10.7→§0.5→§5.1→§10.8 | cycles |
| R03 | IntegralHecke §6.4, LanglandsParameterStacks, Layer 10 | §6.4: polynomial ring only in a Check; LanglandsParameterStacks: `O(Gⁿ)`; DKSW Theorem 4.10 states it over `ℤ` | unowned |

- Downstream use: NonabelianLevelStructures §5.1's `gap:integral-rank-two-invariants`, 3 clauses: generation of the pair invariants by traces of words and determinants over every `R` → `schemeMatrixInvariants_fin_two`, `schemeMatrixInvariants_two_two` (§10.8); base change → §10.8 step 3 (README only); surjective restriction to `SL₂ × SL₂` → `exists_pairTraceCoordinates_of_isSLTupleConjInvariant`, stated in trace-coordinate form (R01). Invariance notion: `IsSchemeConjInvariant` is matched to Tau Ceti's coinvariants by the README's universal-point paragraph.
- Downstream use: GeometricTopologyPartII §2.1, "the `SL₂`-invariants of `SL₂ⁿ` are generated by traces of words in characteristic zero", 3 clauses: the ring → `detOneIdeal`; invariance → `IsSLTupleConjInvariant`; generation → §10.6 in the README, absent from `Suggested.lean` (C04).
- Source locators checked against the text: Goldman2009 §5.1, (5.1.1)–(5.1.2) (Goldman2009 lines 2549–2563; the README's "§2" is C02); DKSW Theorem 4.16 (DKSW lines 1111–1120) and Theorem 4.10 (line 1025). The rest are under *Not verifiable*.
- Library declarations opened at the pins: `TauCeti.permTensorAction` (it is `PiTensorProduct.reindex σ`, `RepresentationTheory/Symmetric/TensorAction/Basic.lean`), `PiTensorProduct.reindex_tprod`, `TauCeti.tensorPowerRep`, `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two` and `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two` (`LinearAlgebra/Matrix/Trace/FinTwo.lean`), `Matrix.ProjGenLinGroup.innerAut_bijective` (needs `[IsLocalRing K]`), Mathlib `Matrix.ProjGenLinGroup`, `TauCeti.ComoduleAlgebra.coinvariants`, `comap_map_coinvariants`, `TauCeti.GeneralLinear.coordinateHopfAlgebra`, `genericMatrix`, `linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`, `centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`, `permTensorActionAlgHom_injective_iff`, `dualTensorHomEquiv`, `PiTensorProduct.dualDistribEquiv`, `Fin.castLEEmb`, `Equiv.Perm.viaEmbedding`: all present. Neither pin has a Layer 10 theorem.
- Cross-roadmap citations resolved: NonabelianLevelStructures §5.1, IntegralHeckeAndGaloisDeterminants §§0.2, 0.4, 6.4, ReductiveGroups §1.1, LanglandsParameterStacks §3.8 (all on `main`); SurfaceGroupCharacterVarieties §§4.1, 7.2 (`main`) and §§0.3, 0.5 (its open revision, named in the description's dependency block); GeometricTopologyPartII §§2.1–2.2 and AmitsurLevitzki (their open pull requests).
- Merge-base comparison: no layer or heading removed or retitled; Layer 10 added; `Suggested.lean` keeps all 41 earlier declarations and adds 35.
- Dependency check: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`. It follows neither the gap edge nor SurfaceGroupCharacterVarieties' open revision; R02 was found by reading the *Needs:* lines.
- Elaboration of `Suggested.lean`: 39 `declaration uses sorry` warnings (13 new), no error, no other warning. `#check @` of the 35 new declarations: every binder present, generality equal to the README's. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`): none of the 13 new theorems closes. The C04 witness elaborates.
- Automatic checks: the pull-request-number hits are real (N01); the `Nonempty` names are real and in untouched text (N05); the unresolved Lean name is real and in untouched text (C09).
- Overlap check: read SymmetricFunctions, ClassicalGroups (on `main` and at the head of its open revision), TypeAHeckeAlgebras, SymmetricGroupBlocks, ModularSchurWeyl, TemperleyLieb and DifferentialPosets; none states invariants of matrix tuples. Shared objects found outside these lists: `O(SL₂ × SL₂)^(GL₂) = R[x, y, z]`, owned by NonabelianLevelStructures §5.1 (R01); the cycle product and the pseudocharacter identity of the matrix trace, owned by IntegralHeckeAndGaloisDeterminants §0.2 (C01); the Fricke root identities, owned by SurfaceGroupCharacterVarieties §0.3 and cited; trace generation for finitely generated groups, owned by GeometricTopologyPartII §2.1, a consumer of §10.6. Ownership against open pull requests was checked against the 45 open roadmap pull requests given.

Source independence: changed passages only; 6 passages compared with 2 sources: the triples paragraph of §10.7, its root sentence and its irreducibility sentence against Goldman2009 §5.1; §10.8 step 2, step 5 and the IntegralHeckeAndGaloisDeterminants contract against DKSW §§4.2–4.3. None is shared beyond forced formulas and a six-word statement fragment ("by the traces and determinants of"). Largest share Procesi1976, 5 of 25 Layer 10 locators. Its contents could not be read; Layer 10's order is the one its *Needs:* lines force (§10.1 → §10.2 → §10.3 → §§10.4–10.6 → §10.7 → §10.8).

Research link: Layer 10 states Procesi's (1976) and Razmyslov's (1974) fundamental theorems for matrix invariants, the free-group trace generation of Culler–Shalen (1983), and the integral rank-two invariants that Chen (2024, Ann. of Math., Appendix 6.2) uses for nonabelian level structures; this rests on the README's references and consumer list (NonabelianLevelStructures §5.1, GeometricTopologyPartII §2.1).

## Not verifiable

- Procesi 1976 (Adv. Math.), Procesi 1984 (J. Algebra), Domokos–Kuzmin–Zubkov 2002 (J. Pure Appl. Algebra): the sources service resolves the publisher's DOIs only to paywalled pages; the locators of §§10.2–10.8 that cite them were not checked.
- Razmyslov 1974 (Izv. Akad. Nauk SSSR): the Math-Net.Ru landing page offers no PDF. Sibirskii 1968: no legal source found.
- Culler–Shalen 1983 (Ann. of Math.), cited in §10.6: JSTOR only, no legal copy.
- Donkin 1992 (Invent. Math.) and Magnus 1980 (Math. Z.): publisher DOIs paywalled.
- Horowitz 1972 (Wiley), Formanek 1991 (AMS), Procesi's *Lie Groups* and Goodman–Wallach (Springer): publisher copies only; not fetched.
- Chen 2024, Appendix 6.2 (the alternative route of §10.8): no arXiv copy located this round.
- The twelve seeded targets in Layers 4–9 lie in text the change neither touches nor affects, so their locators were not re-read.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi 1976, the source with the largest share of Layer 10's locators (5 of 25), and Procesi's *Lie Groups*, Chapter 11, could not be read legally; Layer 10's wording and arrangement were not compared with them.
