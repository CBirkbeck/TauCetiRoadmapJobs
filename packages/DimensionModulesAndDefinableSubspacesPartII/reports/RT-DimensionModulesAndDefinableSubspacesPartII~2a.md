<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40768#issuecomment-7903435449 -->
Red team round 2 pass a (claude) of e672151

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: mathematics (algebra: lattices of submodules with a value, completions, rank functions). All headlines (9.2, 10.2 with 10.5, 11.1, 12.3–12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c (2026, unrefereed, machine-written by its own README). It is a rewriting of the Alpöge et al. release, not that repository; 813 files of the release that I could search contain none of these notions, so decision 1 is not applied. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (the statements of 13.1(a)–(d) and 12.1, the routes of 9.3, 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c), 13.3 and 13.5, the Summary bullets on log volumes and subquotients, and the docstrings of `LogVolumeFunction` and `CalculusData.IsSubquotient`, against the docstrings and proof comments of RM/Completion.lean, RM/GeneratedHom.lean, RM/Subquotient.lean and RM/LogVolume.lean of LSABC26); none shared beyond formulas and runs of at most five words (the title of Layer 11 is the five-word title of the docstring of `RankModule.exists_reduction`); largest share LSABC26, 20 of 20 source notes; contents compared with LSABC26's folder New/Foundations/RankModule, which has no table of contents: independent. The pairs are Layers 9 and 10 ↔ the two halves of Completion.lean in the opposite order, Layer 11 ↔ GeneratedHom.lean, Layer 12 ↔ Subquotient.lean, Layer 13 ↔ LogVolume.lean; the order 9 → 10 → 11 → 13 is forced by the needs lines of 10.5 (§9.2), 11.1 (§9.3), 13.4 (§10.2) and 13.5 (§9.3), Layer 12 needs none of them, and 9.1, 10.3–10.6, 12.1(c), 13.1(e) and the uniqueness statements have no counterpart in the source.

**Research link:** log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (README 13.1, Checks, and Scope), whose one-label case is Sylvester rank functions; the docstrings of LSABC26 (Sernau, with Alpöge et al., 2026) present completion, subquotients and log volumes as the foundations of its Lean proofs. No refereed result using the headlines was found. Rests on the README and the source's module docstrings.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed Lean repository, a rewriting of the release the maintainers' decision names, not that release. No finding. Accepted; one small correction and one format note, none blocking. All nine remarks of round 1 are repaired at this head, and no repair introduced an error. I read every line of `packages/DimensionModulesAndDefinableSubspacesPartII/README.md` and `Suggested.lean` again, recomputed the 21 sections with their routes and 55 Checks, compared the 26 declarations with the README, opened every cited supplier section and every cited source declaration, and tested how the repository's section reader resolves the supplier citations.

Source independence: 16 passages compared with 1 source (the statements of 13.1(a)–(d) and 12.1, the routes of 9.3, 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c), 13.3 and 13.5, the Summary bullets on log volumes and subquotients, and the docstrings of `LogVolumeFunction` and `CalculusData.IsSubquotient`, against the docstrings and proof comments of RM/Completion.lean, RM/GeneratedHom.lean, RM/Subquotient.lean and RM/LogVolume.lean of LSABC26); none shared beyond formulas and runs of at most five words (the title of Layer 11 is the five-word title of the docstring of `RankModule.exists_reduction`); largest share LSABC26, 20 of 20 source notes; contents compared with LSABC26's folder New/Foundations/RankModule, which has no table of contents: independent. The pairs are Layers 9 and 10 ↔ the two halves of Completion.lean in the opposite order, Layer 11 ↔ GeneratedHom.lean, Layer 12 ↔ Subquotient.lean, Layer 13 ↔ LogVolume.lean; the order 9 → 10 → 11 → 13 is forced by the needs lines of 10.5 (§9.2), 11.1 (§9.3), 13.4 (§10.2) and 13.5 (§9.3), Layer 12 needs none of them, and 9.1, 10.3–10.6, 12.1(c), 13.1(e) and the uniqueness statements have no counterpart in the source.

Research link: log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (README 13.1, Checks, and Scope), whose one-label case is Sylvester rank functions; the docstrings of LSABC26 (Sernau, with Alpöge et al., 2026) present completion, subquotients and log volumes as the foundations of its Lean proofs. No refereed result using the headlines was found. Rests on the README and the source's module docstrings.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: mathematics (algebra: lattices of submodules with a value, completions, rank functions). All headlines (9.2, 10.2 with 10.5, 11.1, 12.3–12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c (2026, unrefereed, machine-written by its own README). It is a rewriting of the Alpöge et al. release, not that repository; 813 files of the release that I could search contain none of these notions, so decision 1 is not applied. No source author matches the pull request's author.

## Round 1: each remark against this head

Round 1 had no finding; its small corrections and format notes are checked here one by one.

- **Pass a, C01 (Summary wider than 10.6 and the Check of 12.4): repaired.** Line 12 now reads "for strict calculi whose arity one has a least and a greatest subspace, the completion here is that of measured systems of ContinuousRankLatticesAndFiltrations, and the sub-quotients there of finite-mass systems, in one coordinate, are subquotients here". This is what 10.6 and the second Check of 12.4 show.
- **Pass a, C02 and pass b, N01 (three route steps close to the source's comments): repaired.** 13.1(d), line 471: "v, diag(v, v) and their products with the zero matrix map onto R^∅ = 0 and kill every vector, so (b), with the zero matrix as θ, gives vol(diag(v, v), (a, a)) ≤ vol(v, a) and the reverse inequality". 13.2(c), line 499: "The stacked matrix of tw + w′ is the equation matrix of w ∩ t⁻¹w′ …, so these two terms cancel in the sum." 13.3, (P3), line 516: "Restricting to x′ = 0 shows that the block θ serves st from w, and restricting to x = 0 that θ′ serves s from w′". Each new text was recomputed (rows 13.1(d), 13.2(c), 13.3 of the table below) and compared again with RM/LogVolume.lean (LSABC26 lines 105–106, 218 and 269 of that file's extraction): no run of more than three words is shared.
- **Pass a, C03 (12.3(a) not stated in Lean): repaired.** `CalculusData.IsSubquotient.isStrict_subquotientCalculus` (lines 437–449) concludes `(subquotientCalculus hW bot (N.value top - N.value (bot Unit)) lift).IsStrict` without the completeness hypothesis; the README names it at 12.3 (line 388), in the Conventions (line 37) and the module docstring lists it. The statement is true as typed (row 12.3 Lean below).
- **Pass a, N01 (lines over 100 characters): repaired.** No line of `Suggested.lean` exceeds 100 characters.
- **Pass a, N02 (11.1 missing from the Summary): repaired.** The *Extension* bullet (line 7) now carries the form for generators with the hypotheses of 11.1 (R a localisation of O, ⊥ and ⊤ among the U_a, density of the definable subspaces, a least subspace of arity one in N, equal values above the least subspace). Taking 𝒰 to be all the U_a loses nothing: the subspaces definable from a subset are definable from the whole family.
- **Pass a, N03 (Dependencies paragraphs omitting sections used by Checks): repaired.** Line 122 names DimensionModulesAndDefinableSubspaces 7.3 for the Checks of 9.2, line 574 names 8.2 for those of 13.4, line 277 names 1.2 for those of 10.3, and the contract entry "In Checks" (line 641) lists §§1.2, 2.1, 4.1, 4.6, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3, 8.2 and 8.3, each of which a Check uses.
- **Pass b, C01 (the scalar condition at a prime cited without its section): repaired.** The Check of 12.4 (line 416) cites "LatticeSystemsWithRealScalingAndPlaces §4.2", and so do the Dependencies of Layer 12 (line 442), the Scope paragraph (line 595) and the contract entry (line 658). §4.2 of that roadmap at its open head defines the v-scalar condition with the case at a prime and the trivial case.
- **Pass b, C02 (unused hypothesis in the universal property): repaired.** `CalculusData.IsCompletion.existsUnique_isReduction` no longer takes `C.IsSubmoduleCalculus`; its docstring and 10.5(c) (lines 231 and 239) say that C need satisfy none of (P0)–(P6). The route of (c) is correct: d(fA, fA′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = v(Â) + v(Â′) − 2·v(Â ⊓ Â′) = d(Â, Â′), the last by (P6) of the completion.
- **Pass b, N02 ("the spans of the U_a"): repaired.** Line 307 reads "for every matrix v over O and every labelling a, the images v(∏_i U_(a_i)) and σ(v)(∏_i V_(a_i)) have equal dimensions".

No new finding (no S item).

## C01 — The Scope paragraph says log-volume functions "are realised here in calculi without least or greatest subspaces", which the README's own example contradicts if read of every realisation

A reader of the entry on RealisationOfMatrixRankFunctionals under "Stated elsewhere and used here" (line 594) can take the clause as a property of the realisation of 13.4. It is not one: for the rank of the columns labelled 1 over 𝔽₂, the first Check of 13.4 identifies the completion with the field calculus of 𝔽₂, which has ⊥ = 0 and ⊤ = 𝔽₂^ι; for the largest label sum of a basis (13.5, Checks) val U(a) = a is unbounded in both directions and there is neither. What the contrast with finite-mass systems means is that the target is a strict complete calculus that need not have least or greatest subspaces. The smallest change: "are realised here in strict complete calculi, which need not have least or greatest subspaces".

## N01 — The entry "From Tau Ceti" says the pinned library's subquotients "are those of homological algebra"

The pinned Tau Ceti also has subquotients of modules outside homological algebra (`Submodule.subquotientEquivOfEqTop` and `LinearMap.mapSubquotientEquivOfInjective` in `TauCeti/Algebra/Module/Submodule/Quotient.lean`). None is a subquotient of a family of subspaces, so the claim "Nothing" stands; "its subquotients are quotients of submodules" would be exact.

## Declarations of `Suggested.lean`

The file has no `variable` or `include` line: every binder is in the declaration's own signature. Elaborated types were read from the worker's listing for this head (26 declarations, none with a lost binder). "DMDS" is DimensionModulesAndDefinableSubspaces; "=" means that the body agrees token for token, docstrings aside, with that roadmap's Lean file at the head of its package on the board.

| declaration | section | context in its signature | compared with |
|---|---|---|---|
| `CalculusData` | DMDS 1.1 | `R : Type u`, `[CommRing R]`; objects in `Type w` for every `ι : Type` | = DMDS |
| `CalculusData.IsSubmoduleCalculus` | DMDS 1.1 | laws for `[Fintype ι]`; `[DecidableEq ι]` where 1 occurs | = DMDS |
| `CalculusData.objDist` | DMDS 1.2 | `[Fintype ι] [DecidableEq ι]` | = DMDS; 2·val(1A + A′) − val A − val A′ |
| `CalculusData.IsComplete` | DMDS 1.2 | Cauchy sequences for `objDist` | = DMDS |
| `CalculusData.IsStrict` | DMDS 2.1 | extends the axioms | = DMDS |
| `CalculusData.IsLeastObject`, `IsGreatestObject` | DMDS 3.4 | `[Fintype ι] [DecidableEq ι]` | = DMDS |
| `CalculusData.IsDimensionModule` | DMDS 6.1 | (R1)–(R4) in every finite arity | = DMDS |
| `CalculusData.IsBox` | DMDS 3.2 | `U : ι → C.Object Unit` | = DMDS |
| `CalculusData.IsReduction` | DMDS 7.2 | `[Algebra O R]`, `σ : O →+* S`, family over `[Fintype ι]` | README 7.2 there: lax along σ and differences of values |
| `CalculusData.IsExactMap` | DMDS 7.3 | both calculi over `R` | README 7.3 there |
| `LabelledFormula` | DMDS 8.1 | `Var`, `Equation : Type`, finite, `[k; p]` surjective | = DMDS |
| `CalculusData.IsFormulaValue` | DMDS 8.2 | `σ : O →+* R`, box and least objects by their properties | = DMDS |
| `CalculusData.IsDefinableSubspace` | DMDS 8.3 | inductive, matrices over `R` | = DMDS |
| `CalculusData.IsStrict.existsUnique_isReduction_of_dense` | 9.2 | `hM`, `hN` strict, `hNc` complete, `D`, `hD`, `hdense`, `g`, `hg`, `hval` | 9.1 (i), (ii) and 9.2(a), (b); every hypothesis of the README present |
| `CalculusData.IsCompletion` | 10.2 | `C Ĉ` over one ring and one universe of objects | the definition of a completion in 10.2 |
| `CalculusData.IsSubmoduleCalculus.exists_isCompletion` | 10.2 | `hC` | 10.2(a), (b) in existence form |
| `CalculusData.IsCompletion.existsUnique_isReduction` | 10.5 | `hj`, `hN`, `hNc`, `f`, `hf`, `hval`; no axiom of `C` | 10.5(a) in the form (c) |
| `CalculusData.IsStrict.existsUnique_isReduction_of_generators` | 11.1 | `[IsLocalization P R]`, `hNbot`, `hdense`, `h𝒰`, `hbot`, `htop`, `hval` | (i)–(iii) of 11.1; ⊥ and ⊤ of M through `hbot`, `htop` |
| `CalculusData.IsSubquotient` | 12.1 | finite arities; least and greatest in arity `Unit` | 12.1 |
| `CalculusData.subquotientCalculus` | 12.3 | `hW`, `bot`, `m`, `lift : S → R`; real body | 𝒲_ℓ for one lift |
| `CalculusData.IsSubquotient.isStrict_subquotientCalculus` | 12.3(a) | `hN`, `hbot`, `htop`, `hm` (m > 0), `h𝔞`, `ℓ`, `hlift` | 12.3(a) |
| `CalculusData.IsSubquotient.isDimensionModule_subquotientCalculus` | 12.4 | the same and `hcomplete` | 12.4 |
| `IsLabelIncreasing` | 13.1 | `[Preorder T]`, `[Zero R]` | = RealisationOfMatrixRankFunctionals at its open head |
| `LogVolumeFunction` | 13.1 | `[CommRing R]`, `[Preorder T]`; (V1)–(V3) | 13.1, with #κ′ = #κ in (V1) and surjectivity in (V1), (V2) only |
| `LogVolumeFunction.exists_realisation` | 13.4, 13.5 | `[Nonempty T]`; `G` in a universe of its own, after the calculus | 13.4(a), (b), (d), (e) and 13.5 without uniqueness |

## The adversarial pass

One row per statement; "✓" after the values means that the two sides agree.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1(a), (b) | g ≡ ⊤ on the normalised field calculus of K; identity to val = dim + 5·#ι | d(⊤, ⊤) = 0 against d(0, K) = 1; both sides of (ii) gain 5·#ι − 5·#ι = 0 | (ii) needed; ✓ | none |
| 9.2(a)–(c) | D = {A × A} in K², arity one; reduction mod π at A = K, t = (π), B = 0 | d(ℓ, 0) = d(ℓ, K²) = 1/2, swap and identity differ at K·(1, 0); r(A ∩ t⁻¹B) = 0 against rA ∩ 0⁻¹r0 = k | density needed; (b) excludes reduction mod π; ✓ | none |
| 9.2, laxness of r | t over O with t ∈ hom(A, B) | A = A ∩ t⁻¹B, so rA = rA ∩ σ(t)⁻¹rB and σ(t) ∈ hom(rA, rB) | ✓ | none |
| 9.2 Lean | uniqueness as equality of functions of (ι, instance) | hypotheses on r′ quantified over every instance; `Fintype` a subsingleton | true as typed | none |
| 9.3 | trivial calculus, T nonempty; T = ∅ over O ≠ 0 | d(ψw, ψw′) = d(φw, φw′) = 0; O^(E ⊔ ι) = 0 forces E = ι = ∅ | ✓ | none |
| 10.1(a), (d) | val = 0 field calculus; lattice calculus | one point per arity, K̂ = 0̂ with 1 ∉ hom(K, 0); abs(a − b); E above s(tA + B) + D iff st ∈ hom(A, E), s ∈ hom(B, E), D ≤ E, the same for (st)A + (sB + D) | ✓ | none |
| 10.2, hom a submodule, (P1)–(P6), strict | as + bt ∈ hom(A, sA + (tA + B)); (P4) converse; 1X + X′ = X′ | s ∈ hom(D, (sD + A) ∩ t⁻¹((ts)D + B)) by (P4) of C; d(X, X′) = v(X′) − v(X) ≥ 0, and 0 forces X = X′ | ✓ | none |
| 10.2, the notion of a completion | two completions (Ĉ, j), (Ĉ′, j′) | 10.5(c) with f = j′ gives an exact map Ĉ → Ĉ′, an isometry with dense image, hence bijective | the definition determines its object | none |
| 10.3 | finite strict calculi; lattice calculus | finite metric spaces and integer distances are complete; coercion bijective | ✓ | none |
| 10.4(a)–(d) | empty arity; val + c_ι with c = (0, 0, 1, …); val = 0 field calculus | 1 is the 0 × 0 zero matrix; val ⊥ = 1 in arity two, (R3) fails; ⊥̂ = ⊤̂ of value 0 | ✓; the hypothesis in every arity is needed | none |
| 10.5(a)–(c) | dyadic C = N, f = id; C the data of a strict complete M with empty hom sets, j = id | limit of value 0 + 1/3, not dyadic; C fails (P1), d(fA, fA′) = d_M(A, A′) and the theorem is 9.2 with D everything | completeness of N needed; (c) has content; ✓ | none |
| 10.6(a), (b) | dimension module; dyadic calculus; constant c = 1 in ContinuousRankLatticesAndFiltrations §11.6 | rel(Â, B̂) = v(Â) − v(Â ⊓ B̂) = rel(A, B); χ an isometry with complete, dense image; both completions the mass-1 system | ✓ | none |
| 11.1 | doubling over 𝔽₂; V_u a line; mass 1 into mass 2 with V_u a line of the unnormalised calculus of 𝔽₂² | halved dim(A × A) = dim A; 1/2 against 1; dim(A ⊗ ℓ) = dim A, r(A) = A ⊗ ℓ | ✓; (iii) needed; val₀ form has content | none |
| 11.1, r⊥ | U_z = ⊥ | (iii) at v = (1): val₀ V_z = 0, so V_z = ⊥ by strictness | consistent | none |
| 11.1 Lean | box formula of one variable; `hval` at [k; p] and k | value U a in M and V a in N; rows `w.Equation ⊕ ι` are a finite `Type` | true as typed | none |
| 11.2 | f, b identities, c the swap of 𝔽₂² | swap fixes every A × A | ✓ | none |
| 12.1(a)–(c) | ℤ/4 above 2·(ℤ/4)^ι; all subgroups; lattices between π^n and 1, n = 0 included; {(K^n)^ι} | m = 1 − 1/2 = 1/2, 𝔞 = 2ℤ, members 1, 2, 5 of 1, 3, 15; m = 1, 𝔞 = 4ℤ; m = n, 𝔞 = π^n·O; m = 0, 𝔞 = K | ✓ | none |
| 12.2 | even matrices on ℤ/4; (2) on (ℤ/4, 0) | image in 2·(ℤ/4)^κ; 2·1 ≠ 0 and 0 is no member | ✓ | none |
| 12.3 | ℤ/4 to 𝔽₂; O/π^n | (length/2 − #ι/2)/(1/2) = dim over 𝔽₂; (val A + n·#ι)/n = length(A/(π^n·O)^ι)/n | ✓ | none |
| 12.3, 12.4 Lean | `lift` not additive (1 ↦ 3 on 𝔽₂ → ℤ); zero matrix; R the zero ring; value of `bot ι` and of ⊤_ι | 3 − 9 = −6 ∈ 2ℤ, entries `lift 0` ∈ 𝔞, so 12.2 applies; 1 = 0 gives top ≤ bot against `hm`; 0 and m·#ι/m = #ι | true as typed | none |
| 12.4 | dyadic, all subspaces; finite-mass B ⊊ A with ℓ : R → R/𝔞; closed system at P | fails (R2); val_ℓ = rel(S, B^ι)/rel(A, B); c·o ⊆ scale_1(o) iff P divides c, length 0 − (−1) = 1 | ✓ | none |
| 12.5 | stabiliser of L in K²; A ↦ π·A | acts on K²/L by a scalar, every subspace fixed; value −n − 1 < −n | ✓ | none |
| 13.1 (V1)–(V3), (a)–(e) | C·#κ; κ′ = ∅ with C = −1; rank of columns labelled 1; zero ring; N(a, v) | equalities; 0 ≤ −1 false; (1) from (1) to (0) would give 1 ≤ 0; l = θ = 0 gives dependence on #κ only; (col) then (row), (tri), (diag) | ✓ | none |
| 13.1(b) | v′ = (v′u)·v·θ | 1 − u·vθ maps into ker vθ, where v′ vanishes | ✓ | none |
| 13.1(d) | v without rows, θ = 0 both ways | vol(diag(v, v)) ≤ vol(v) ≤ vol(diag(v, v)) = 2·vol(v) | vol(v) = 0 | none |
| 13.2(b) | Δ, D, Q of the route | DQ(x, x′) = 0 gives kx = 0, k′x′ = 0, px + p′x′ = 0, that is Δ(x, x′) = 0; rows #E + #ι + #E′ on both sides | vol([k; p]) + vol(k′) ≤ vol(k) + vol([k′; p′]) ✓ | none |
| 13.2(c), (d) | box(1), t = (1) over 𝔽₂ | output (1 1) of vol 1; 2 − 1 = 1; 1 + 1 = 1 + 1 | ✓ | none |
| 13.3 (P3), (P4) | (θ ∣ θ′); (1 ∣ 0), (0 ∣ 1), [θ; θ′] | p″(θx + θ′x′) = s(tpx + p′x′); tpθx″ + p′θ′x″ = ts·p″x″ − ts·p″x″ = 0 | ✓ | none |
| 13.3 Checks | box(a) against box(a) ∩ 1⁻¹box(a); C·#κ | one and two variables, each below the other; vol(w) = C·(#E + #ι) − C·#E = C·#ι | ✓ | none |
| 13.4(a)–(e) | columns labelled 1 over 𝔽₂; C·#κ | w ↦ w(U) onto, keeps values and both operations, so the field calculus of 𝔽₂ is the completion; one point, both sides C·#κ | ✓ | C01 (Scope wording) |
| 13.5 | T = ℤ with the largest label sum of a basis; d(g) = −g; an action not preserving ≤ | #(B′ with label ≥ s) ≤ #(B with label ≥ s) for every s, shift #κ·g, val U(a) = a; a + g ≠ a − g; val ψ_g(w) = vol(w) + (#E + #ι)·d − #E·d, so distances of the ψ_g(w) are those of the ŵ without any monotonicity of g | ✓; sign pinned; no condition on the preorder needed | none |
| 13.5 Lean | `g • a` pointwise; zero ring with vol = C·#κ | one object per arity of value C·#ι, (P6) reads C·#κ + C·#ι on both sides, every conjunct holds | true as typed | none |

## Supplier citations

DMDS = DimensionModulesAndDefinableSubspaces, read in its package on the board at the head of its own repair round (it is neither on main nor an open pull request of the roadmap repository yet, and is earlier in the merge order); CRLF = ContinuousRankLatticesAndFiltrations and RMRF = RealisationOfMatrixRankFunctionals, at their open heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DMDS 3.1 | yes | yes | (a): A ⊓ A′ = A ∩ 1⁻¹A′ |
| 9.1 | DMDS 4.1 | yes | yes | (b), (c): rel = 0 iff ≤; d = rel + rel, a metric |
| 9.2 | DMDS 1.2 | yes | yes | (c): operations uniformly continuous, val 1-Lipschitz |
| 9.2 | DMDS 4.1 | yes | yes | (c): d a metric on subspaces |
| 9.2 | DMDS 7.1 | yes | yes | (c): the criterion for laxness |
| 9.2 | DMDS 7.2 | yes | yes | the definition; (a): 1-Lipschitz |
| 9.3 | DMDS 3.1 | yes | yes | (a) |
| 9.3 | DMDS 4.1 | yes | yes | (c) |
| 9.3 | DMDS 8.1 | yes | yes | w ∩ t⁻¹w′ is a formula; box formulas |
| 10.1 | DMDS 1.1 | yes | yes | (a)–(c), (P3), (P5) |
| 10.1 | DMDS 1.2 | yes | yes | (a), (c) |
| 10.2 | DMDS 1.1 | yes | yes | (a), (c) and the axioms |
| 10.2 | DMDS 1.2 | yes | yes | d and completeness in an arity |
| 10.2 | DMDS 2.1 | yes | yes | strict calculi |
| 10.3 | DMDS 3.3 | yes | yes | (a) |
| 10.3 | DMDS 4.1 | yes | yes | (c) |
| 10.3 | DMDS 7.3 | yes | yes | exact maps between strict calculi over one ring |
| 10.4 | DMDS 1.1 | yes | yes | (c) |
| 10.4 | DMDS 1.3 | yes | yes | products exist in every calculus |
| 10.4 | DMDS 6.1 | yes | yes | (R1)–(R4); (a): (R4) from arity one given (R1), (R3) |
| 10.5 | DMDS 1.2 | yes | yes | (a): d = val(A + A′) − val(A ∩ 1⁻¹A′) |
| 10.5 | DMDS 3.1 | yes | yes | (a) |
| 10.5 | DMDS 4.1 | yes | yes | (c) |
| 10.5 | DMDS 7.2 | yes | yes | reductions |
| 10.6 | DMDS 3.4 | yes | yes | (b): images tA + ⊥, preimages ⊤ ∩ t⁻¹B |
| 10.6 | DMDS 5.1 | yes | yes | the submodule system of points |
| 10.6 | DMDS 5.2 | yes | yes | (a), (b): strict measured system, δ = d, completeness |
| 10.6 | CRLF 9.3 | yes | yes | morphisms: bounded-lattice homomorphisms commuting with images and preimages, no map of modules |
| 10.6 | CRLF 10.1 | yes | yes | δ complete in a strict complete measured system |
| 10.6 | CRLF 11.6 | yes | yes | completion and its universal property with a constant c ≥ 0 |
| 11.1 | DMDS 3.2 | yes | yes | (b): the box criterion |
| 11.1 | DMDS 4.6 | yes | yes | val₀; (b), (d) need only ⊥ |
| 11.1 | DMDS 8.2 | yes | yes | (a), (b), for a calculus with a least subspace |
| 11.1 | DMDS 8.3 | yes | yes | definable subspaces |
| 11.1 | DMDS 8.5 | yes | yes | over a localisation, a strict calculus with ⊥ and ⊤, members and ⊥, ⊤ among the U_a |
| 11.2 | DMDS 7.2 | yes | yes | (a) |
| 11.2 | DMDS 7.3 | yes | yes | (b) |
| 11.2 | DMDS 8.2 | yes | yes | (a): relabelling |
| 11.2 | DMDS 8.4 | yes | yes | (a): no condition on φ⊥ |
| 12.1 | DMDS 1.1 | yes | yes | the axioms |
| 12.1 | DMDS 2.1 | yes | yes | strictness |
| 12.1 | DMDS 3.4 | yes | yes | (a): ⊥ and ⊤ from arity one |
| 12.1 | DMDS 4.6 | yes | yes | (a): the mass formula, m ≥ 0, m = 0 |
| 12.2 | DMDS 1.1 | yes | yes | (c) |
| 12.2 | DMDS 3.3 | yes | yes | (c) |
| 12.3 | DMDS 1.1 | yes | yes | the axioms |
| 12.3 | DMDS 2.1 | yes | yes | strictness |
| 12.3 | DMDS 3.1 | yes | yes | joins and meets at t = 1 |
| 12.3 | DMDS 4.1 | yes | yes | (b), (c) |
| 12.4 | DMDS 1.2 | yes | yes | completeness |
| 12.4 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 12.5 | DMDS 7.3 | yes | yes | (c): the monoid of exact maps |
| 13.1 | RMRF 1.1 | yes | yes | the definition; the identity from a′ to a for a′ ≤ a |
| 13.2 | DMDS 8.1 | yes | yes | tw + w′ and w ∩ t⁻¹w′, and the stacked matrix of the first as the equations of the second |
| 13.2 | RMRF 1.1 | yes | yes | zero matrix, products |
| 13.3 | DMDS 1.1 | yes | yes | the definition of a submodule calculus |
| 13.3 | DMDS 8.1 | yes | yes | box formulas |
| 13.4 | DMDS 3.2 | yes | yes | (b) |
| 13.4 | DMDS 8.1 | yes | yes | the formula v·box(a) + box(b) |
| 13.5 | DMDS 7.3 | yes | yes | exact maps |
| 13.5 | DMDS 8.1 | yes | yes | relabelling |

In Checks and Scope, also opened: CRLF §12.3 (the sub-quotient is over R, of mass rel(A, B), with rank rel(S, B^ι); B ⊆ A in any Sub(κ), which the Check of 12.4 narrows to one coordinate and B ⊊ A); RMRF §§6.1 and 6.2 ((zero), (row), (col), (diag), (tri); N ≥ 0 and equality in (diag)); LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.2, 4.1, 4.2, 9.1 and 9.3 ((C4) makes the closed subspaces between scale_1(o^ι) and o^ι lattices; ind(shift_s A) = ind A + s·card ι gives length 1; the scalar condition at P gives 𝔞 = Pℤ, the trivial one 𝔞 = 0); DMDS §2.1, Checks (the lattices of a lattice system as a strict calculus with val = ind).

**How the citations are read.** The needs lines and Dependencies paragraphs cite suppliers as the roadmap's full name followed by one id, without a section sign (`ContinuousRankLatticesAndFiltrations 9.3`), and this roadmap has sections 9.3, 10.1 and 12.3 of its own. I ran the content repository's section reader on a tree holding this README beside the four suppliers' READMEs: every one of the 61 citations resolves to the supplier's section (10.6 to ContinuousRankLatticesAndFiltrations 9.3, 10.1 and 11.6; 13.1 and 13.2 to RealisationOfMatrixRankFunctionals 1.1), and none is read as a section of this roadmap. Without the suppliers in the tree the same lines create no edge and no error.

## Verified sound

Counts: 26 declarations read; 21 targets read with their routes; 55 Checks recomputed; 61 declaration names of LSABC26 found in the six files the notes cite (and Subbundle.lean as the module docstring of RM/Completion.lean names it); 61 supplier citations on needs lines resolved, and those of the Checks and of the Scope besides; 30 Mathlib names found at the pin in the files the contracts give, with the stated side conditions (`uniformly_extend_of_ind` under a T0 target, `UniformSpace.Completion.UniformCompletion.completeEquivSelf` for a complete T0 space, `Matrix.mulVec_surjective_iff_isUnit` for a square matrix).

**Headline theorems and padding.** Headlines: the extension theorem (9.2); the completion (10.2) with its universal property (10.5); reductions from generators (11.1); the strict calculus of a subquotient over S (12.3(a)) and the dimension module of a complete one (12.4); the realisation (13.4) with the action (13.5). Each is stated. The uniqueness clause of 13.5 is named in the module docstring as not stated, with a reason that holds: the calculus of formulas is not a simple definition, its operations carrying a surjectivity proof. Every definition is used by a stated theorem; no declaration follows by one tactic, restates a definition or mirrors a Check. The two theorems on subquotients are not redundant: the dyadic calculus with all subspaces satisfies the hypotheses of the first and not `hcomplete`.

**Restated definitions.** The twelve definitions restated from DMDS agree token for token, docstrings aside, with that roadmap's Lean file at the head of its package (it changed in its own repair round; the comparison was made again). `IsLabelIncreasing` agrees with RealisationOfMatrixRankFunctionals at its open head. The namespaces differ, so no fully qualified name is shared. No name of the file is a declaration name in the 137 cached files of LSABC26.

**Source.** The statements of LSABC26 match what the notes say of them: `ValuedModule.exists_extension_of_denseRange` is for families indexed by formulas, existence only; `RankModule.exists_reduction` is over the fraction field of a domain and for rank modules; `Subquotient` asks for closed families, bounds in every power and a natural length; `LogVolume` has the three laws of 13.1 with the row count in the first; `exists_action` assumes nothing relating the action to the preorder, as 13.5 says.

**Ownership.** No roadmap on main or open roadmap pull request states a completion of a submodule calculus, a subquotient of a family of subspaces or a log-volume function (searched by object: "log volume", "submodule calculus", "label-increasing", "premodule", "valued module"). DMDS hands exactly these to this roadmap in its Scope, and the two designs on the board that mention log-volume functions cite §§10.2 and 13.1–13.5 here. The pinned Tau Ceti has none of these objects.

**Policy.** The pull request changes only this package's folder; `additions.json` is empty and no gap is declared or left. No `lemma`, `set_option`, `#eval`, process word, pull-request number or machine path in the README or the Lean file; every section has a source note or says that the statement is this roadmap's.

**Dependency check.**

```
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
```

**Needs of the sections.**

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Not verifiable

- No Lean was run in this pass. The comparison of types rests on the elaborated signatures the worker recorded for this head, which list 26 declarations and no lost binder.
- DMDS is a package on the board in its own red-team round. Every citation and every restated definition was checked against its text as it stands; a later repair there that renumbers a section or changes a restated body would have to be followed here.
- In the third Check of 12.4, that the closed subspaces between scale_1(o^ι) and o^ι are stable under both operations rests on (C1) and on §4.4(b) of LatticeSystemsWithRealScalingAndPlaces as its §9.1 uses them; §4.4 was not opened.
- New/Foundations/Sections/Subbundle.lean of LSABC26 is cited "located only"; only its naming in the module docstring of RM/Completion.lean was confirmed.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline and both new notions cite only LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c; unrefereed, written by an AI by its own README). It is a rewriting of the release decision 1 names; 813 cached files of that release contain none of these notions.
- **Scope.** The README of LSABC26 lists the Riemann hypothesis and the abc conjecture among its theorems (lines 20 and 23 of its extraction). The roadmap uses only its foundations folder.
- **Scope.** Marked as the roadmap's own, with no source: 9.1 for sets D_ι, 10.3(b), 10.4, 10.5, 10.6, 12.1(c), 13.1(e), the uniqueness clauses of 9.2, 9.3, 11.1 and 13.5, real lengths in Layer 12.
- **Licence.** `LogVolumeFunction` and `CalculusData.subquotientCalculus` have the mathematical content of `LogVolume` (RM/LogVolume.lean) and `Subquotient.valuedModule` (RM/Subquotient.lean) of LSABC26, under other names; the manifest records that repository as Apache-2.0.
- **Supplier.** The base roadmap DimensionModulesAndDefinableSubspaces is a board package, not yet a pull request of the roadmap repository; this roadmap cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e672151f80bdea87af21d33d1766f12f2d6026cb", "job": "RT-DimensionModulesAndDefinableSubspacesPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
