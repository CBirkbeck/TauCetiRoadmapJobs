# Review of SchurWeyl (pull request #3794 at 062e583)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1393 changed lines since `2b467e2`. It checks the new Layer 10 (§§10.1–10.13), its 63 new Lean declarations, the four Layer 4 renames, the edited overview, guide, consumer, scope, contract and reference text, and the pull request's description. Four findings block. The last clause of §10.9 item 3 is false: over `𝔽_4`, `σ_2` of a product of two `4 × 4` matrices is not a function of the traces of words and the characteristic coefficients of the generators. §10.11 takes its residue-field step from a roadmap that is not on `main`. The sentence comparing the multilinear Cayley–Hamilton identity with item 1 has the wrong sign for odd `n`. The base change of §10.8 item 2 is statable at the pins and is not stated. All five findings of the previous review are repaired. There are nine small corrections (one about untouched text) and two format notes. One point is left for the human reviewers: Procesi 1976, the most-cited source of Layer 10, could not be read.

## R01 (P1) — §10.9 item 3 says every `σ_j(ρ_A(w))` is an integer polynomial in the traces of positive words and the `σ_j(A_i)`; this fails for `n = 4` in characteristic two

A consumer who takes the clause as stated gets a false identity whenever `0 < char ≤ n`. The clause is "and every `σ_j(ρ_A(w))` is such a polynomial as well" (README lines 1746–1747), "such" being a polynomial in the `tr u(A)`, the `σ_j(A_i)` and `det(A_i)⁻¹`. Take `R = 𝔽_4 = 𝔽_2(c)`, `c² = c + 1`, `n = 4`, `w = γ_1 γ_2`, and the two pairs `(A, B) = (diag(c, c, c², c²), diag(c, c, c², c²))` and `(A', B') = (diag(c, c, c², c²), diag(c², c², c, c))`, all in `SL_4(𝔽_4)`. Every positive word in either pair is of the form `diag(λ, λ, μ, μ)` and has trace `2(λ + μ) = 0`. `B` and `B'` are conjugate, so the `σ_j` of the generators agree, and all determinants are `1`. But `AB = diag(c², c², c, c)` has `σ_2 = c⁴ + c² + 4c³ = c + c² = 1`, while `A'B' = 1` has `σ_2 = 6 = 0`. No polynomial in the listed quantities separates the two pairs.

The route (line 1765) proves something else, and that is the true statement: `σ_j(ρ_A(w))` is a scheme invariant of `O(GL_n^m)`, so by §10.8 items 1 and 4 it is an integer polynomial in the `σ_i(u(A))`, `u` a positive word, and the `det(A_i)⁻¹`. Replace the clause by that. The trace statement of item 3, and `exists_tracePolynomial_SL`, are not affected.

## R02 (P2) — §10.11 names CommutingMatricesAndSchursBound as a supplier, and that roadmap is not on `main`

SchurWeyl is on `main`, so it may consume only the pinned libraries and roadmaps on `main`; with this edge it cannot merge until that roadmap does. CommutingMatricesAndSchursBound exists only as an open pull request that adds it; it is not on `main` and not in the merge order (which is why the dependency check prints no line for it). It is cited as a supplier in the *Needs:* line of §10.11 (lines 1876–1877, "CommutingMatricesAndSchursBound §§1.1, 2.1–2.2"), in Layer 10's *Dependencies* (line 2047) and under *Exact supplier contracts* (line 2418).

The step it supplies is short and needs no supplier. Over a field `k` with `χ_g` separable, `g` is diagonalizable over `k̄` with `n` distinct eigenvalues; a matrix commuting with it preserves each eigenline, so the centralizer has dimension `n` over `k̄`, hence over `k` (it is the kernel of a `k`-linear map); `k[g]` has dimension `n` because the minimal polynomial is `χ_g`. Write that in the route in place of the citation, and remove the roadmap from the *Needs:* line, the *Dependencies* and the contracts. The sentence in *Scope and ownership* that leaves the general field theory to that roadmap can stay.

## R03 (P2) — §10.9 item 2: with all `X_i = X` the multilinear identity is `(−1)ⁿ n!` times item 1, not `n!` times

A test written from the sentence "with all `X_i = X` it is `n!` times item 1" (line 1741) fails for odd `n`. For `n = 1` the sum is `tr X_1 · 1 − X_1`, and item 1's left side is `X − tr X`. In general the top-degree term comes from the `(n+1)`-cycles: there are `n!` of them, each of sign `(−1)ⁿ`, so the coefficient of `Xⁿ` is `−1, 2, −6, 24` for `n = 1, 2, 3, 4`, against `+1` in item 1. Write "`(−1)ⁿ n!` times the left side of item 1". The `n = 2` Check is correct as it stands.

## R04 (P2) — The base change of §10.8 item 2 is statable at the pins, but `Suggested.lean` omits it and its docstring says it is not

Base change is one of the three clauses of the gap that §10.10 answers, and the overview states it among the headline results, so the acceptance test should carry it. The module docstring says the base change comparison needs "the scheme invariants as a functor of the coefficient ring" (lines 62–63). `schemeMatrixInvariants R m n` is already defined for every `R`, and this elaborates when appended inside the Layer 10 section:

```lean
theorem schemeMatrixInvariants_baseChange (R S : Type u) [CommRing R] [CommRing S] [Algebra R S]
    (m n : ℕ) :
    Function.Injective ((schemeMatrixInvariants R m n).val.toLinearMap.baseChange S) ∧
      schemeMatrixInvariants S m n = Algebra.adjoin S
        (MvPolynomial.map (algebraMap R S) '' (schemeMatrixInvariants R m n : Set (TupleCoord R m n))) :=
  sorry
```

State it (in this or another form) and drop base change from the docstring's list. The Vaccarino comparison does lack its carrier `E_X(n)` at the pins, and that part of the docstring is right.

## C01 — The *Needs:* lines of §10.7 and §10.9 name each other

§10.7 needs "§§7.8, 10.3, 10.5, 10.9" (line 1635) and §10.9 needs "§§10.5–10.8" (line 1766). The guide resolves this by building "§10.9 item 2" before §10.7 (line 116), but what §10.7's route uses is Cayley–Hamilton, which is item 1. Only item 4 of §10.9 needs §10.7, and only item 3 needs §10.8. Write "§10.9 item 1" in §10.7's line, split §10.9's line by item (items 1–2: §10.5 and IntegralHeckeAndGaloisDeterminants §0.2; item 3: §10.8; item 4: §§10.6–10.7), and make the guide say "§10.9 items 1–2".

## C02 — "Good `GL_n`-module" in §10.8 item 4 and §10.12 item 2 has an owner on `main` that is not cited

Both items state that a coordinate ring is a good module and conclude `Hⁱ = 0`, but neither the *Needs:* lines nor the contracts say where good filtrations over a field, and their acyclicity, come from. IntegralHeckeAndGaloisDeterminants §6.4 covers only `GL_2` over `ℤ`. LanglandsParameterStacks §4.1 (*Highest-weight modules and good filtrations*), on `main`, defines good filtrations of rational `G`-modules and proves Donkin's criterion and tensor stability. Add it to the *Needs:* lines of §§10.8 and 10.12 and to the contracts.

## C03 — The route for §10.8 item 4 gets torsion-freeness of `H¹` from the universal coefficient sequence alone, which does not give it

The sequence in degree `0` is `0 → H⁰(C) ⊗ 𝔽_p → H⁰(C ⊗ 𝔽_p) → Tor_1(H¹(C), 𝔽_p) → 0`, so `H¹(C)[p] = 0` is exactly the surjectivity of reduction on invariants, which is item 2. In degrees `≥ 2` the vanishing over `𝔽_p` does give it. A group that is `p`-divisible for every `p` and rationally zero need not vanish (`ℚ/ℤ`), so the step matters. Add "by item 2 in degree one" at line 1704.

## C04 — The overview states Zubkov's relations "over a field" and the classical-group generators with no field hypothesis; the layer assumes an infinite field

Overview, lines 55–56: "over a field the relations are generated by the vanishing of the coefficients of degree above `n` (Zubkov)". §10.8 item 5 and Lopatin 2012, §1.1 and Theorem 1.5, assume `F` infinite, and the generators `σ_t(a)`, `a` an `F`-linear combination of words, are not obviously enough over a finite field. The sentence on `O_n` and `Sp_(2l)` (lines 71–73) likewise omits "over an infinite field", which §10.13 has. Add the hypothesis in both places.

## C05 — The primary sources of §§10.2–10.6, 10.10, 10.12 item 1 and 10.13 are still cited by year alone

"Procesi 1976" occurs ten times in Layer 10 without a theorem or page, and "Razmyslov 1974", "Formanek 1991", "Procesi 1984", "Domokos–Kuzmin–Zubkov 2002", "Le Bruyn–Procesi 1990", "Donkin 1994", "Zubkov 1996" and "Zubkov 1999" likewise. The new secondary locators (Drensky, Lopatin, Derksen–Makam, Chenevier) cover §§10.7, 10.8, 10.12 items 2–4 and 10.13, and all of them check. For the rest, give the theorem numbers, or an open secondary locator: the first fundamental theorem is Drensky 2007, Theorem 2.5, and the second is Lopatin 2012, Theorem 1.4.

## C06 — The docstring's reason for omitting the Nagata–Higman theorem does not hold

It says "Mathlib has no powers in a non-unital algebra to state `x ^ n = 0`" (line 61). A non-unital algebra is a two-sided ideal of its unitization, and for an ideal the statement elaborates at the pins:

```lean
theorem nagataHigman_sq (K : Type*) [Field K] [CharZero K] (n : ℕ) (A : Type*) [Ring A]
    [Algebra K A] (I : Ideal A) [I.IsTwoSided] (h : ∀ x ∈ I, x ^ n = 0)
    (x : Fin (n ^ 2) → A) (hx : ∀ i, x i ∈ I) : (List.ofFn x).prod = 0 := sorry
```

Either state it in such a form or change the reason given.

## C07 — The description omits a supplier this head adds, and lists a consumer as a supplier that merges first

"It consumes IntegralHeckeAndGaloisDeterminants §§0.2, 0.4–0.5 and 6.4 (…), ReductiveGroups §1.1 (…) and the CommutingMatricesAndSchursBound roadmap (…) §§1.1, 2.1–2.2": the head also consumes QuiverRepresentations Layer 1 (§10.12 and a new contract subsection). The dependency block lists SurfaceGroupCharacterVarieties among "suppliers still open; they merge first". At this head that roadmap is a consumer only: its open revision cites §§10.8–10.10 here, which only this pull request defines, and this README cites its §§0.3 and 0.5 only as consumers. So this pull request merges first. After R02 the block should be empty.

## C08 — §10.12: "`0` for `j ≥ 1` otherwise" is wrong for the empty word

Line 1910 says `σ_j(w(X̃))` is `0` for `j ≥ 1` when `w` is not an oriented cycle. For the empty word `w(X̃) = 1` and `σ_j = binom(N, j)`. Say "for a nonempty word". The generating sets are unaffected, since these are constants.

## C09 — Untouched text: README, *From Tau Ceti*, Layer 0 (line 2231), names a declaration that exists in neither pinned library

`TauCeti.partitionEquivYoungDiagram` is declared nowhere at the pins; the equivalence is Mathlib's `YoungDiagram.equivPartition`. Carried over from the previous review, for a separate pull request.

## N01 — The References entries for Goldman 2009 and Magnus 1980 are cited nowhere in the text, and Horowitz 1972 and Culler–Shalen 1983 appear only as names in the scope and consumer prose; the statements they supported moved to SurfaceGroupCharacterVarieties Layer 0.

## N02 — Line 1455 reads "Over a infinite field"; in §10.12 item 4 (line 1936) `O(v)` is used without saying what it is (the object of the vertex `v` in the additive category generated by the paths).

## Previous findings

- R01 (§10.8 restated NonabelianLevelStructures §5.1's `integral_trace_coordinates`): repaired. §10.10 now states the restriction to `SL_2 × SL_2` in the gap's terms (`exists_schemeMatrixInvariants_of_isSLTupleConjInvariant`), the injectivity theorem is gone, and "belongs to NonabelianLevelStructures §5.1" stands in the scope.
- R02 (cycles in the *Needs:* lines): repaired across roadmaps (no section here needs SurfaceGroupCharacterVarieties); inside the layer a coarse loop between §10.7 and §10.9 remains, which the guide resolves by item (C01).
- R03 (unowned good filtration): repaired. §10.8 item 4 and the paragraph of §10.10 on `ℤ[M_2^m]` (DKSW, Theorem 4.10) are targets.
- R04 (`σ` for `σ⁻¹` in §10.2): repaired; "`Σ_i ∏_j (X_j)_(i_(σ⁻¹ j), i_j)`", recomputed as `5`.
- R05 (fourth Check of §10.5): repaired; "modulo the cyclic relations and `t_1 − 2`".
- C01, C02, C04, C05, C08 and N01–N05: repaired. C06 and C07 no longer apply (the Fricke material moved out). C03: partly (C05 here). C09: not repaired, untouched text (C09 here).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.1 `intertwiningMap_tensorPowerRep_eq_zero` | `n = 0`; `n = 1, p = 0, q = 1`; `𝔽_2` | `n = 0`: source or target `0`; `t` acts by `t^p`, `t^q`; over `𝔽_2` identity equivariant | holds; `Infinite K` used |
| §10.2 `trace_permTensorAction_comp_map` | `σ = finRotate 3`, the Check's matrices | `tr(σ⁻¹ ∘ X^⊗) = 5 = tr X_0X_1X_2`; with `σ`: `4 = tr X_0X_2X_1` | holds; sketch now `σ⁻¹` |
| §10.2 `ker_permTensorActionAlgHom` | `n = 0, N ≥ 1`; `n = 2, N = 3` random triple | `n = 0`: antisymmetrizer `= 1`, ideal = all = kernel; `S_3` relation evaluates to `0` | holds |
| §10.3 `matrixInvariants_eq_adjoin_wordTrace` | `n = 0`; `n = 1`; char 2, `m = 1, n = 2` | `K = adjoin{0}`; monomials; `tr X² = (tr X)²`, `det X` missing | holds in char 0 |
| §10.5 `ker_traceSymbolMap`, Check 4 | `n = 0`; `(t_1 − 2) t_X t_Y t_Z` | both sides `(t_w)`; element now killed by `t_1 − 2` | holds; Check true |
| §10.6 `exists_wordTrace_of_isSLTupleConjInvariant` | `m = 0`; `n = 2, g = 1` | `detOneIdeal = ⊥`, invariants `K`; `O(SL_2)^(SL_2) = K[tr X]` | holds |
| §10.7 bounds and Checks | `n = 1, 2`; `m = 3` multidegree `(1,1,1)` | `N(1) = 1`, `N(2) = 3`; six `tr_σ` span `5`, four products of short traces, so `tr X_1X_2X_3` is new | holds; Drensky 2.6, 2.7, 2.10 agree |
| §10.8 item 1, Checks | `n = 1`; `n = 2, m = 1` over `ℤ` | monomials; `(tr X)² − tr X² = 2 det X` | holds |
| §10.8 item 4 route (C03) | degree `0` universal coefficients | `H⁰(C ⊗ 𝔽_p)/H⁰(C) ⊗ 𝔽_p = H¹(C)[p]` | needs item 2 |
| §10.8 item 5, `n = 1` Check | Amitsur at `x + y` | `σ_2(x + y) = σ_2(x) + σ_2(y) + tr x tr y − tr xy` | true; Lopatin 2012, Thm 1.5 |
| §10.9 item 2 `multilinearCayleyHamilton` | random integer tuples, `n = 1, 2, 3, 4`; `n = 0` | sum is the zero matrix in all four; `n = 0`: matrix ring trivial | holds |
| §10.9 item 2, "`n!` times item 1" (R03) | `n = 1, 2, 3, 4` | coefficient of `Xⁿ`: `−1, 2, −6, 24`; `n!`: `1, 2, 6, 24` | sign `(−1)ⁿ` missing |
| §10.9 item 2 Check | `X_1 = [[1,1],[0,1]]`, `X_2 = [[1,0],[1,1]]` | `[[3,2],[2,3]] − [[4,2],[2,4]] + 1 = 0`; `tr X_1X_2 = 3` | true |
| §10.9 item 3, trace clause | `n = 0, 1`; `n = 3` | `P = 0`; `P_w = 1` on `SL_1`; `σ_2 = 3 = tr adj A` for a `3 × 3` matrix of determinant `7` | holds |
| §10.9 item 3, `σ_j` clause (R01) | `𝔽_4`, `n = 4`, two pairs in `SL_4` | all word traces `0` on both; `σ_2(AB) = 1`, `σ_2(A'B') = 0` | false |
| §10.10 pair independence | `A = [[x,−a],[1,0]]`, `B = [[0,−bζ],[ζ⁻¹,y]]` | `tr = x, y`; `det = a, b`; `tr AB = −aζ⁻¹ − bζ`; `ζ^d` coefficient `(−b)^d c` | holds over every `R` |
| §10.10 Checks | unipotent pair; `R = 0` | `(2, 2, 1, 1, 3)`, mod 2 `(0, 0, 1, 1, 1)`; both sides `0` | true |
| §10.11 item 1 | `diag(1,2)`, `diag(1,3)` over `ℤ`; `n = 0` | discriminants `1`, `4`; `diag(1,0) = α + βg` needs `β = −1/2`; `n = 0`: both sides `⊤` | holds |
| §10.11 item 2 `trace_conjLinear` | a `3 × 3` integer matrix of determinant `7`; `A = −1`, `n = 2` | `9/7 = tr A · tr A⁻¹`; `4`, and `3` on `𝔰𝔩_2` | holds |
| §10.12 items 1–3 | one vertex; `A_2`; `1 ⇄ 2` at `(1,1)`; empty word | §10.3 and §10.8; `I = K`; `I = K[ab]`, `tr X̃_1 = 0`; `σ_j(1) = binom(N, j)` (C08) | holds |
| §10.12 item 4, weights | `A_2`, `α = (n, n)`; Kronecker `m = 1` | `(g · det)(X) = det(g_1) det(g_2)⁻¹ det X`, weight `(1, −1)`; `f_T = tⁿ det X` | true; Derksen–Makam 2015, 1.4 and 5.1 |
| §10.13 adjoints | `Sp_2`; `g J gᵀ = J` | `−J Xᵀ J = [[d,−b],[−c,a]] = adj X`; `J² = −1` gives `g⁻¹ = −J gᵀ J` | true |
| §10.13 Checks | `O_1`; `O_2` reflection | trivial action; `r⁻¹ J_2 r = −J_2`, so `tr(X J_2)` changes sign | true |
| R02 | content `main`, the merge order, the open pull requests | CommutingMatricesAndSchursBound: absent from `main` and from the merge order; present as an open pull request adding it | supplier not on `main` |
| R04 | the base-change statement of R04, appended to a copy of the file | elaborates with only the `sorry` warning | statable |

- Downstream use: NonabelianLevelStructures §5.1's `gap:integral-rank-two-invariants`, 3 clauses: generation of the pair invariants by traces of words and determinants over every `R` → `schemeMatrixInvariants_fin_two`, `schemeMatrixInvariants_two_two`; base change → §10.8 item 2, README only (R04); surjective restriction to `SL_2 × SL_2` → `exists_schemeMatrixInvariants_of_isSLTupleConjInvariant`.
- Downstream use: GeometricTopologyPartII §2.1, trace generation of the `SL_n`-invariants of `SL_n^g` in characteristic zero, 3 clauses: the ring → `detOneIdeal`; invariance → `IsSLTupleConjInvariant`; generation → `exists_wordTrace_of_isSLTupleConjInvariant`.
- Source locators checked against the text (26): Drensky 2007, Theorems 2.5, 2.6, 2.7, 2.10 and the bounds between them (Dre05 lines 349–408); Lopatin 2012, §1.1, Theorems 1.1, 1.3, 1.4, 1.5, Remark 1.6, the reference to Definition 3.2 and Remark 3.4 (Lop09 lines 22–165); Lopatin 2009, §2.2 and Corollary 2(b), (d), (e) (Lop06 lines 269–315, 506–532); Derksen–Makam 2016, Theorem 1.2, Proposition 4.1, Theorems 6.1–6.2, Corollary 6.3, Proposition 7.2 (DM16 lines 62, 217, 292–318); Derksen–Makam 2015, Theorems 1.4 and 5.1 (DM15 lines 87, 605–651); Schofield–Van den Bergh, Theorem 2.3 (SB99 line 427); Chenevier, Proposition 2.38, p. 40 (Che08 lines 1645–1663); Chen 2024, Theorem 5.2.1 (Che20 line 3191); DKSW, Theorems 4.10 (p. 24) and 4.16 (DKS+23 lines 1025, 1111); Goldman 2009, (5.1.1)–(5.1.2) (Gol09 lines 2549–2550).
- Library declarations opened at the pins: `Matrix.discr` (`LinearAlgebra/Matrix/Charpoly/Disc.lean`, `A.charpoly.discr`), `Matrix.trace_kronecker`, `LieAlgebra.SpecialLinear.sl`, `Matrix.J` and `Matrix.symplecticGroup` (`A * J * Aᵀ = J`), `Matrix.ProjGenLinGroup`, `Fin.castLEEmb`, `PiTensorProduct.reindex_tprod`, `PiTensorProduct.dualDistribEquiv`, `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two`, `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`, `TauCeti.permTensorActionAlgHom_injective_iff`, `TauCeti.permTensorAction`. No Layer 10 theorem is in either pin.
- Cross-roadmap citations resolved: IntegralHeckeAndGaloisDeterminants §§0.2, 0.4, 0.5, 6.4 with `Determinant.isPseudocharacter_trace` and `Determinant.exists_vaccarino` (that roadmap's own `Suggested.lean`), ReductiveGroups §1.1, QuiverRepresentations Layer 1, LanglandsParameterStacks §§2.1, 3.8, 4.1, NonabelianLevelStructures §5.1 and its gap text, SurfaceGroupCharacterVarieties §§4.1, 7.2 (all on `main`); SurfaceGroupCharacterVarieties §§0.3, 0.5, GeometricTopologyPartII §2.1, CommutingMatricesAndSchursBound §§1.1, 2.1, 2.2, AmitsurLevitzki (open pull requests). The other open revision of this roadmap has the same four `nonempty_…` names.
- Merge-base comparison: no layer, heading or item removed or retitled; Layer 10 added; the four Lean names removed are the four renamed, statements unchanged.
- Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the edge of R02, whose target is not in the merge order.
- Elaboration of `Suggested.lean`: 49 `declaration uses sorry` warnings, no error, no other warning. Elaborated types of the new declarations compared with the README: the five quiver definitions drop the finiteness instances their types do not mention, which changes no statement. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`): none of the 23 Layer 10 theorems closes. No file changed outside the folder.

Overlap check: read SymmetricFunctions, ClassicalGroups, NonintersectingPathsAndLGV (on `main`) and ModularSchurWeyl (open); nothing shared. Searched every roadmap, open and on `main`, for the Nagata–Higman theorem, semi-invariants of quivers, Le Bruyn–Procesi, Razmyslov, Zubkov, the fundamental trace identity and centralizers under a discriminant hypothesis: the hits are consumers of Layer 10 (GeometricTopologyPartII §2.1, SurfaceGroupCharacterVarieties Layer 0) or exclusions (AmitsurLevitzki). Neither QuiverRepresentations nor QuiverRepresentationsPartII has invariant rings, so §10.12 is their owner; good filtrations over a field are owned by LanglandsParameterStacks §4.1 (C02); pseudocharacters and Vaccarino's theorem by IntegralHeckeAndGaloisDeterminants, cited. Ownership was checked against the open pull requests given.

Source independence: changed passages only; 8 passages compared with 6 sources (the Nagata–Higman statement and the `n = 2` generators of §10.7 with Drensky §2; §10.8 item 5 and §10.13 item 2 with Lopatin 2012 §§1.1–1.2; §10.13 item 1 with Lopatin 2009 Corollary 2; §10.12 items 2–3 with Derksen–Makam 2016 §6; §10.12 item 4 with Derksen–Makam 2015 §5; §10.8 item 3 with Chenevier p. 40), none shared beyond forced formulas and the five-word phrase "a surjection of graded rings"; largest share Procesi 1976, 10 of about 60 Layer 10 citations, without locators and not read; among the sources read, Derksen–Makam 2016 with 7; contents compared with Derksen–Makam 2016 (eight sections against thirteen, no run in common): independent. Layer 10's order is forced by its *Needs:* lines up to §10.9 (C01).

Research link: Layer 10 states the Procesi (1976)–Razmyslov (1974) fundamental theorems for matrix invariants, Donkin's (1992) and Zubkov's (1996) characteristic-free forms, and the quiver theorems of Le Bruyn–Procesi (1990) and Derksen–Weyman (2000); Chen (2024) uses the integral rank-two case for nonabelian level structures. Rests on the README's references and consumer list, and on Lopatin 2012 §1.

## Not verifiable

- Procesi 1976 (Adv. Math.), Razmyslov 1974, Formanek 1991, Procesi's *Lie Groups* Chapter 11: paywalled or print only; the citations of §§10.2–10.6 and 10.13 that rest on them alone were not checked (seeded targets 10.2 and 10.3).
- Goodman–Wallach §5.3.1 (seeded target 10.1): Springer only.
- Procesi 1984 and Domokos–Kuzmin–Zubkov 2002 (seeded target 10.10, generators): paywalled. The other locators of §10.10 were checked.
- Le Bruyn–Procesi 1990, Donkin 1992 and 1994, Derksen–Weyman 2000, Domokos–Zubkov 2001, Domokos 2000, Zubkov 1996 and 1999, De Concini–Procesi 1976 (seeded target 10.12 and §§10.8, 10.13): not fetched; their statements were checked through Derksen–Makam, Lopatin and Chenevier where those restate them.
- The seeded targets 4.1, 7.2, 7.6, 7.8, 8.1, 8.3, 9.1, 9.7 and 9.9 lie in text the change neither touches nor affects; 4.2 is touched only by the rename. Their locators were not re-read.
- Whether `Polynomial.discr` of a monic polynomial of degree `1` is `1` at the pin (the case `n = 1` of §10.11 item 1) was not settled; the theorem is true either way.

Automatic checks set aside as false positives: two names reported as found in neither pinned library, `Determinant.exists_vaccarino` and `Determinant.isPseudocharacter_trace`, are declarations of another roadmap's `Suggested.lean` and are cited as such.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi 1976 (Adv. Math. 19), the source Layer 10 cites most (10 of about 60 citations, none with a locator), could not be read legally; Layer 10's wording and arrangement were not compared with it.
