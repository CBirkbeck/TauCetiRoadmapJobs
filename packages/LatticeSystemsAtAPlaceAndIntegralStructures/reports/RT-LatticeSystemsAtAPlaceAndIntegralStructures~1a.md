<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40822#issuecomment-7904407185 -->
Red team round 1 pass a (claude) of fac1e11

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra and arithmetic (lattices over discrete valuation rings). All three headlines and the central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, a GitHub repository (2026, unrefereed; four files read at its commit). It rewrites the Alpöge et al. release and is not that repository; none of 816 cached files of the release contains these notions, so decision 1 is not applied. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 34 passages compared with 1 source (the 22 locator lines, and 12 passages of prose: the definitions of 1.1, 4.1 and 5.1, the glosses of 2.1 and 3.1, the statements of 3.3(b), 3.4(a) and 5.2, the route of (P6) in 4.1, the Check of 5.3, and the docstrings of `window` and `IsIntegralStructure`, against LSABC26 Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean read in full); no run of shared words beyond formulas, declaration names and statements of about ten words; two glosses keep the source's order of clauses (C04); largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place: Layers 1 and 2 divide Basic.lean in another order and add 1.2, Layer 6 has no counterpart, Reduction.lean and Pairing.lean are excluded, and Layers 3, 4, 5 ↔ Ray.lean, GenericFibre.lean, IntegralStructure.lean in an order that the needs of 3.1 (§2.1), 4.1 (§§3.1–3.4) and 5.1 (§4.1) force; independent as a whole, with that correspondence reported to the human reviewers.

**Research link:** the source uses these objects in its step 3 (Gaussian model, where subspaces are recovered from log volumes of lattices) and step 4 (adelic model, where the index is the term of a prime in a slope inequality) of its Lean proofs (Sernau, with Alpöge et al., 2026, unrefereed). The README names no published result; this rests on the module docstrings of LSABC26.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release itself. I read every line of `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md` and `Suggested.lean`, the four cited files of LSABC26 in full, the supplier DimensionModulesAndDefinableSubspaces at the head of its board package, and the cited sections of ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations at their open heads. All 22 sections were recomputed on instances, every supplier citation resolves and states what is used, every library name exists at the pins, and no statement of the Lean file was found false or at another generality than the README. There is no finding. There are five small corrections and two format notes, none blocking.

Source independence: 34 passages compared with 1 source (the 22 locator lines, and 12 passages of prose: the definitions of 1.1, 4.1 and 5.1, the glosses of 2.1 and 3.1, the statements of 3.3(b), 3.4(a) and 5.2, the route of (P6) in 4.1, the Check of 5.3, and the docstrings of `window` and `IsIntegralStructure`, against LSABC26 Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean read in full); no run of shared words beyond formulas, declaration names and statements of about ten words; two glosses keep the source's order of clauses (C04); largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place: Layers 1 and 2 divide Basic.lean in another order and add 1.2, Layer 6 has no counterpart, Reduction.lean and Pairing.lean are excluded, and Layers 3, 4, 5 ↔ Ray.lean, GenericFibre.lean, IntegralStructure.lean in an order that the needs of 3.1 (§2.1), 4.1 (§§3.1–3.4) and 5.1 (§4.1) force; independent as a whole, with that correspondence reported to the human reviewers.

Research link: the source uses these objects in its step 3 (Gaussian model, where subspaces are recovered from log volumes of lattices) and step 4 (adelic model, where the index is the term of a prime in a slope inequality) of its Lean proofs (Sernau, with Alpöge et al., 2026, unrefereed). The README names no published result; this rests on the module docstrings of LSABC26.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra and arithmetic (lattices over discrete valuation rings). All three headlines and the central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, a GitHub repository (2026, unrefereed; four files read at its commit). It rewrites the Alpöge et al. release and is not that repository; none of 816 cached files of the release contains these notions, so decision 1 is not applied. No refereed source is cited.

## C01 — The comparison of 6.3 applies the descent of full lattices to V^ι, but the lemmas it cites are stated for one base change V → V̂, and the step from V to V^ι is not named.

In the route of 6.3 (line 565) the bijection "for every arity ι" is given by four Tau Ceti lemmas. Each takes a K-linear map f : V → W with `IsBaseChange (Completion K) f` (`TauCeti/Algebra/Module/Lattice/Completion.lean`, the variable block and `comap_span_image_completion`). To use them in arity ι one needs that the coordinatewise map V^ι → W^ι is again a base change. The pinned Mathlib has exactly this: `IsBaseChange.finitePow` in `Mathlib/RingTheory/TensorProduct/IsBaseChangePi.lean`, whose conclusion is `IsBaseChange S (f.compLeft ι)`, the map that `completionSubspace` uses. Add it to the route and the *Needs:* line of 6.3 and to the Mathlib contracts. Nothing in the statement changes.

## C02 — Parts 6.1(c) and 6.5(d) take "a K-linear automorphism h of V with h(o) = o is a symmetry of P(V, o)" from a Check of 1.4, so no target states the fact they use.

Line 517 and the route of 6.5(d) (line 614) cite "1.4, Checks". The Check "Automorphisms of V" (line 149) does carry the argument, and I verified it: val(hA) = idx(hA, h·o^ι)/d = idx(A, o^ι)/d by `Submodule.lengthIndex_map`, and h commutes with matrices over O and with ϖ^s. But a Check is a test of a definition, not a statement an implementer is asked to prove. Would the author move the sentence into 1.4 as part (c), or into 6.1(c) itself ("h is a symmetry of P(V, o), and h·Ψ(W) = Ψ(hW)")? Either keeps the Check as it is.

## C03 — "The subject of a second part of this roadmap" names a roadmap that does not exist.

Under "Outside this roadmap" (line 659) the lattices between B_n and B_0 as a dimension module, reduction modulo π^n and the local height pairing "are the subject of a second part of this roadmap". No such roadmap is on main, among the open pull requests, among the board's packages, or in the merge order. (The second part of LogVolumesOfLabelledMatricesAndTheirModels, named in the next bullet and under "Downstream consumers", does exist as a board package.) Say that these are outside this roadmap and that a second part is planned; the same for "the subject of a later roadmap" for the adelic model on line 660.

## C04 — The glosses of the window (2.1) and of the depth shift (3.1) keep the order of clauses of the source's docstrings.

The sentence after the definition of win_(s,n) (line 166) says, in this order: the members that π^s divides; the factor cancelled; taken modulo π^n; in base π, the s lowest digits vanish and the next n digits are kept. The docstring of `layer` (LSABC26 lines 204–207 of Basic.lean) has the same four clauses in the same order, in other words; the longest shared run is three words. The gloss of D_q (line 237) is in the same relation to the docstring of `depthShift` (LSABC26 lines 39–41 of Ray.lean). No words are copied, so this is not a finding, but a reader with the source open sees the same sentence twice. One sentence that starts from the lattice would be the roadmap's own, for example: "win_(s,n)(X) is the image in B_0/B_n of the lattice π^(−s)X ⊓ B_0, so it remembers X exactly between the depths s and s + n."

## C05 — The scope paragraph attributes Tau Ceti's `Submodule.lengthIndex` to HermitianFormsAndLattices §4.0b, which does not name it.

Line 665 says that the carrier of §4.0b of RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices is Tau Ceti `Submodule.lengthIndex`. That section on main defines idx(A, B) = length(A/D) − length(B/D), the same number, but carries no line naming a Tau Ceti declaration, and the module docstring of `TauCeti/Algebra/Module/Lattice/LengthIndex.lean` refers to a Lean formalisation, not to that roadmap. "The index it defines is the one Tau Ceti states as `Submodule.lengthIndex`" says what can be checked.

## N01 — The supplier contracts list DimensionModulesAndDefinableSubspaces §1.3 (line 703), but no *Needs:* line cites it; either cite it in 1.1, where the powers of (A5) are formed, or say in the contract that it is used through §3.2.

## N02 — Two Checks reuse letters: in the Check of 5.1 (line 428) O and K are first the rings of Layer 5 and then the discrete valuation ring and its fraction field of 1.2; in the Check of 6.2 (line 548) "the ray A of 6.1, Checks" is the ray with the same generators over ℤ_p, not the ray over ℤ_(p) defined there. One clause each would remove the doubt.

## Supplier citations

DMDS is DimensionModulesAndDefinableSubspaces, read at the head of its board package (its `Suggested.lean` there has the ten restated definitions token for token: `matrixAct`, `CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsLeastObject`, `IsGreatestObject`, `IsDimensionModule`, `IsBox`). PartIII is ContinuousRankLatticesAndFiltrationsPartIII, LSRSP is LatticeSystemsWithRealScalingAndPlaces, CRLF is ContinuousRankLatticesAndFiltrations, each at its open head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DMDS 1.2 | yes | yes | completeness in every arity, for Cauchy sequences |
| 1.1 | DMDS 2.1 | yes | yes | strict calculi |
| 1.1 | DMDS 3.2 | yes | yes | (c) powers, (b) the box criterion of `IsBox` |
| 1.1 | DMDS 7.1 | yes | yes | (b) lax maps commute with products |
| 1.1 | DMDS 7.3 | yes | yes | exact maps; (a) lax, (b) injective isometries commuting with both operations |
| 1.2 | DMDS 2.1 | yes | yes | strictness |
| 1.2 | DMDS 4.1 | yes | yes | (c) d is a metric |
| 1.3 | DMDS 1.1 | yes | yes | (c) hom grows as the source shrinks |
| 1.3 | DMDS 2.4 | yes | yes | representation by points |
| 1.3 | DMDS 3.2 | yes | yes | (d) monotone boxes, box over ι ⊔ κ, every matrix in hom(U^ι, U^κ) |
| 1.3 | DMDS 4.1 | yes | yes | (a) val modular |
| 1.4 | DMDS 7.1 | yes | yes | (b) |
| 1.4 | DMDS 7.3 | yes | yes | (c) the monoid of exact maps |
| 2.1 | DMDS 1.2 | yes | yes | (c) continuity of the operations |
| 2.1 | DMDS 3.1 | yes | yes | (a) modular lattice |
| 2.1 | DMDS 7.1 | yes | yes | (c) criterion of laxness, (a) the two inclusions; identity of R is the case O = R = S |
| 2.1 | DMDS 7.3 | yes | yes | (b) |
| 2.2 | DMDS 1.1 | yes | yes | (P2), (P3), (P6), (b), (d) |
| 2.2 | DMDS 2.1 | yes | yes | strictness |
| 2.2 | DMDS 2.4 | yes | yes | points |
| 2.2 | DMDS 3.2 | yes | yes | direct sums |
| 2.2 | DMDS 4.1 | yes | yes | (b) rel of comparable subspaces |
| 3.1 | DMDS 4.1 | yes | yes | (c) metric, for uniqueness of limits |
| 3.2 | DMDS 4.1 | yes | yes | (c) metric lattice |
| 3.2 | PartIII 4.2 | yes | yes | (a) increasing nets with val bounded above converge to their least upper bound, and dually; a net there is indexed by a nonempty directed preorder |
| 3.3 | DMDS 1.1 | yes | yes | (c) |
| 3.3 | DMDS 1.2 | yes | yes | (c) continuity of (S, T) ↦ tS + T |
| 3.3 | DMDS 2.1 | yes | yes | strictness |
| 3.3 | DMDS 4.1 | yes | yes | (c) |
| 3.4 | DMDS 1.2 | yes | yes | (c) val continuous |
| 4.1 | DMDS 1.1 | yes | yes | the axioms to verify |
| 4.1 | DMDS 1.2 | yes | yes | completeness |
| 4.1 | DMDS 2.1 | yes | yes | strictness |
| 4.1 | DMDS 3.4 | yes | yes | (b) images and kernels with ⊥ |
| 4.1 | DMDS 4.1 | yes | yes | (c) |
| 4.1 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 4.1 | DMDS 7.1 | yes | yes | lax along the identity |
| 4.1 | PartIII 1.2 | yes | yes | completeness from monotone Cauchy sequences under a sorting inequality |
| 4.1 | PartIII 2.2 | yes | yes | (e) sorting inequality of exponent 1, (g) convergence of comparable families |
| 4.3 | DMDS 7.3 | yes | yes | exact maps, (b), (c) |
| 5.1 | DMDS 3.4 | yes | yes | ⊥, ⊤, images, kernels |
| 5.1 | DMDS 6.1 | yes | yes | dimension modules, mass 1 |
| 5.1 | DMDS 7.1 | yes | yes | (a) with ⊥ as second argument |
| 5.1 | DMDS 7.2 | yes | yes | reductions along σ : O → S for M over an O-algebra; (a) 1-Lipschitz |
| 5.1 | DMDS 7.3 | yes | yes | equivariance is defined there |
| 5.1 | DMDS 7.4 | yes | yes | (a) with equal masses: r⊥ = ⊥, r⊤ = ⊤, val₀ kept |
| 5.2 | DMDS 3.4 | yes | yes | (c) 1A = A, 0A = ⊥ |
| 5.2 | DMDS 6.1 | yes | yes | (b) rank–nullity |
| 5.3 | DMDS 3.2 | yes | yes | (d) |
| 5.4 | DMDS 3.4 | yes | yes | (c) s(tA) = (st)A and A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p |
| 6.2 | DMDS 1.1 | yes | yes | (d) |
| 6.2 | DMDS 2.1 | yes | yes | strictness |
| 6.3 | DMDS 1.1 | yes | yes | (d) |
| 6.4 | DMDS 7.3 | yes | yes | exact maps |
| 6.5 | DMDS 6.1 | yes | yes | its Checks state that the normalised field calculi of K^n are dimension modules; stated there as a Check |
| 6.5 | DMDS 7.3 | yes | yes | exact maps, equivariance |
| 1.1 (Check) | DMDS 2.4 | yes | yes | its Check on the zero ring |
| 1.1 (Check) | DMDS 2.1, DMDS 4.1 | yes | yes | Check "Lattice systems" of 2.1; 4.1(e) |
| 1.1 (Check) | LSRSP 3.1 | yes | yes | (L5)–(L7) |
| 1.1 (Check) | LSRSP 3.2 | yes | yes | (a), (b), and its Check ind(shift_s o) = s |
| 1.1 (Check) | LSRSP 3.3 | yes | yes | (c) shift_s(A^ι) = (shift_s A)^ι |
| 1.1 (Check) | CRLF 1.1 | yes | yes | real-valued lattices, conditions (i)–(iv) |

Every statement, route and Check uses only sections that its *Needs:* line or the layer's Dependencies paragraph lists; I matched each route step against the line.

## Dependency and section checks

```text
depcheck: 57 roadmaps, 198 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The four supplier roadmaps are all earlier in the merge order. The pull request changes only this package's folder and its reports; `additions.json` is `{"additions": []}` and the README states no gap.

## The adversarial pass

P(K, O) is the lattice system of 1.2 with d = 1; ϖ a uniformiser.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (A1)–(A5), direction of π | P(K, O); val ↦ 2·val; val + c_ι with c = 1 for #ι ≥ 2; ι = ∅; zero ring | val(ϖO) = −1, val(ϖ⁻¹O) = 1; −2 ≠ −1; val(o²) = 1 ≠ 0 at s = 0; empty box has val 0 = −s·0; one object per arity gives val(π¹o) = val o against −1 | holds; each wrong model is excluded | none |
| 1.1(a), (b) | X = ϖ²O, s = 3; least lattice in arity one | val(ϖ⁵O) = −5 = −2 − 3; val ⊥ ≤ −s for all s | holds | none |
| 1.1 Check, real flows | LSRSP axioms with π^s = shift_(−s) | (A4) from o ⊆ shift_1(o); ind(shift_(−s)(o^ι)) = 0 − s·#ι; ind(shift_r o) = r not in ℤ for r = 1/2 | holds; converse fails as said | none |
| 1.2 (a), values | d = 1: ϖ^a·O; X = O(ϖ, ϖ) + ϖ³O²; d = 2: O ⊕ ϖO; val = idx without 1/d, d = 2; V = 0 | −a; ϖO ⊕ ϖ³O in the basis (1,1), (0,1), val −4; −1/2; val(ϖO²) = −2 ≠ −1; all values 0, (A5) fails, so V ≠ 0 is needed and is assumed | holds | none |
| 1.2 Checks, counts | subgroups of ℤ/16, (ℤ/16)², (ℤ/8)²; k[[x]] between B_1 and B_0; ℤ-lattices with π = p | 5, 83, 37; vals −2, −1 (one per line of k²), 0; val(p^s ℤ^ι) = −s·#ι | holds | none |
| 1.3(c), (e) | S = ϖ²O, φ = 0, T = ϖO, g = (1); X = ϖ²O, s = 1 and 3 | O against ϖO (hypothesis fails); ϖO of val −1 = −2 − (−1); O of val 0 = −2 − (−2) | holds; hypothesis needed | none |
| 1.4 | h = diag(ϖ, 1) on K², o = O²; π¹ | h(o) = ϖO ⊕ O, val −1/2 ≠ 0; π¹o = ϖo ≠ o | holds | C02 |
| 2.1(a), (b), (d) | s = 2, n = 3, φ = 4, 1, 9; X = O(ϖ, ϖ) + ϖ³O², (s, n) = (1, 2) | B_2, B_0, B_3; O(1, 1) + ϖ²O², val −2 = −4 − (−2) | holds | none |
| 2.1(e), (f) | X = ϖ⁻¹O, n = 1; n = 0; k = 0, m = 1, s = n = 1, X = B_2 | win = O of val 0 against val X = 1; empty sum 0 = val B_0; B_0 against B_1 when s + n > m | holds; hypotheses needed | none |
| 2.2(a)–(d) | arity one, u = (a), D = ϖ^e·O, a = 0 included; X = O², p = (1 0), E = ϖO, u = (0 1), D = ϖ²O | e − min(v(a), e), and 0 for a = 0; 3 = 1 + 2 with X ∩ p⁻¹E = ϖO ⊕ O | holds | none |
| 3.1(a)–(c) | balls; constant B_0; v = (ϖ, ϖ); composition of shifts | win_(k,n)(B_(k+n+l)) = B_n; B_0; D_(1,0) gives O(1, 1) + ϖO² ≠ ϖO²; win_(k,n)(win_(k′,k+n+l)) = win_(k+k′,n) as k + n ≤ k + n + l | holds | none |
| 3.1 Check, ϖ^a | images B_min(a,n), k ≥ a; solutions B_max(n−a,0), l ≥ a; a = 2 | depth min(max(0, a − k), n) = 0; depth min(n + l − a, n) = n; vals 0, −1, −2, −2, −2 | holds | none |
| 3.2 | X^(j) = (ϖ^j·O)_n decreasing | val −j unbounded, no limit; excluded by B_n ≤ X_n | holds; lower bound needed | none |
| 3.3(a)–(c) | images and solutions of ϖ^a; X = (O(ϖ, ϖ) + ϖ^n·O²)_n; a ray | depths min(max(0, min(a, k+n+l) − k), n) ≤ min(a, n), so shifts enlarge, limit B_0; shifts shrink the solutions, limit B_n; win_(k,n)(X_m) = O(1, 1) + ϖ^n·O² for k ≥ 1; constant net | holds | none |
| 3.4(a)–(c) | X_n = B_(2n); t = (ϖ^a), A = B_0, A′ = balls | D_q X = balls, val X_m/m = −2·#ι against −#ι, and val(D_(1,1)X)_1 = −#ι ≠ −2·#ι; −min(a, m)/m → 0 | holds; hypothesis of (a) needed | none |
| 4.1 axioms and values | balls, constant ray; (P6) divided by m; strictness; ι = ∅ | ranks 0 and #ι; val I_m/m + val P_m/m = val A_1 + val A′_1 in the limit; val A′_n = n·val A′_1 ≤ val A_n forces A_n = A′_n; one ray, rank 0 | holds | none |
| 4.1 Checks | rays of K(1,0), K(1,ϖ); K(1,0), K(1,ϖ⁵) at depth 7 | A_1 + A′_1 = O(1,0) + ϖO², val −1, join has val 0; A_7 ∩ A′_7 = ϖ²O ⊕ ϖ⁷O, val −9, meet has val −14 | holds | none |
| 4.2 | ray of K(1,1), t = (1 −1), (1 0); m = 0 | cond = 0 and m; limits 0 and 1 = dim tA; the term at m = 0 is 0/0 = 0 in ℝ and does not affect the limit | holds | none |
| 4.3 | π¹ on a ray of a nonempty arity | (π¹A)_0 = B_1 ≠ B_0 | holds | none |
| 5.1 (a)–(c) | tautological structure on Rays(P(K, O)), t = (ϖ^a), S = ⊤ | lat(⊥, n) = B_n, lat(⊤, n) = B_0; t·B_0 + B_n = B_min(a,n) ≤ B_0 = lat(t⊤, n) | holds | N02 |
| 5.2 (a)–(d) | t = (ϖ^a); unit c; t = 1; t = 0; n = 0; diag(ϖ, ϖ²); rows (ϖ, ϖ), (0, ϖ) | min(a, n); 0; 0; val B_n − val B_n = 0; 0; min(1,n) + min(2,n) with limit 3 = v(det); 2·min(1, n) with limit 2 = v(det) | holds; index in [0, ∞] has no junk value | none |
| 5.3(a) | t = (ϖ²), u = (1), n = 1, D = ϖ³O | 3 − 1 = 2 > i_1 = 1, with B_1 ≤ D false | holds; hypothesis needed | none |
| 5.3(b) | t = (c), v(c) = m, u = (1), D = B_n; k = 0 | (n + k) + 0 − max(n + k − m, n) = min(m, k), between i_k = min(m, k) and i_(n+k) = min(m, n + k); lower bound i_0 = 0 | holds, lower bound attained | none |
| 5.4(a), (b) | t = (ϖ^a), u = (ϖ^b), a = b = 1, n = 1 and n ≥ 2 | 1 ≤ 1 ≤ 2; 1 ≤ 2 ≤ 2; the difference of 5.3(a) with D = B_n is i_n(ut, S) − i_n(u, tS) | holds | none |
| 6.1 | W = K(1,1); ℤ_(p) with α ∈ ℤ_p ∖ ℚ; lines ℚ(1, β) with β ∉ ℤ_(p), ℚ(0, 1) | rank 1; β ≡ α mod p^n for all n is impossible in ℚ; the other lines give ℤ_(p)(0,1) + p·ℤ_(p)² at depth 1, not ℤ_(p)(1, α_1) + p·ℤ_(p)² | holds; Ψ not onto without completeness | none |
| 6.2, 6.3, 6.4 | O = ℤ_p against ℤ_(p); d = 2 line K̂(1, 0) in arity one; ι = ∅; t = (ϖ⁻¹) | same 83 lattices between B_4 and B_0; rank 1/2 = 1/2; both sides 0; not over O, sends O to ϖ⁻¹O | holds | C01 |
| 6.5 (a)–(c) | O = ℤ, K = ℚ, R = ℤ₂, t = (a); O = ℤ[x], x ↦ 0, t = (x); diag(2, 4); rows (2,2), (0,2); S = 0; d = 2, S = ℚ(1,0) in arity one | min(v₂(a), n); tS = 0 and every i_n = 0; min(1,n) + min(2,n), limit 3; 2·min(1,n), limit 2; Λ(0) = 0 and index 0; val lat(S, 1) = −1/2 = 1/2 − 1 | holds; the hypothesis of (c) is read in K, as written | none |

## The declarations of `Suggested.lean`

All 36 declarations are at top level of the namespace, each with every binder in its own signature (the file has no `variable` line), so none can lose a hypothesis; I compared each signature, as written in the file, with its README statement.

| declaration | README | compared | result |
|---|---|---|---|
| `matrixAct`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `.objDist`, `.IsComplete`, `.IsStrict`, `.IsLeastObject`, `.IsGreatestObject`, `.IsDimensionModule`, `.IsBox` | Conventions | bodies against the supplier's companion file at its head | identical |
| `CalculusData.IsExactMap` | Conventions, DMDS 7.3 | identity: both conditions hold; A ↦ ϖA: values drop by #ι on both sides; reduction mod ϖ at A = K, t = (ϖ), B = 0: 0 against k | the two conditions of 7.3 |
| `CalculusData.IsLatticeSystemAtPlace` | 1.1 | (A1), (A3) three fields, (A4), (A5) on every box; (A2) is the argument `o` | agrees |
| `CalculusData.IsBallFamily` | Conventions | the box of copies of π^φ o; unique by strictness | agrees |
| `CalculusData.window` | 2.1 | (B_0 ∩ 1⁻¹π^(−s)X) + B_n, s, n natural | agrees |
| `CalculusData.condCount` | 2.2 | val(uX + D) − val D | agrees |
| `CalculusData.shiftDepth`, `.IsDepthRay`, `.IsLimitRayOf` | 3.1, 3.3 | win_(q.1, n)(X_(q.1+n+q.2)); fixed by all q; limit along `atTop` of ℕ × ℕ, depth by depth | agree |
| `…IsLatticeSystemAtPlace.exists_isLimitRayOf` | 3.3(a) | both monotone cases; conclusion: a limit that is a ray | agrees; headline |
| `…IsLatticeSystemAtPlace.forall_mem_homSet_iff_of_isLimitRayOf` | 3.3(b) | arities ι, κ; enlarge X, shrink X′; iff | agrees; headline |
| `…IsLatticeSystemAtPlace.exists_isDimensionModule_rays` | 4.1(a) | existence form: bijection onto the rays, hom, both operations as limit rays, value val A_1 + #ι; names the roadmap's objects | agrees; headline |
| `…IsLatticeSystemAtPlace.tendsto_condCount_div` | 4.2 | limit val L_1 + #κ for the limit ray L of n ↦ tA_n + B_n | agrees; headline |
| `CalculusData.IsIntegralStructure`, `.truncIndex` | 5.1, 5.2 | rays, (I1) through both `algebraMap`s, (I2) at depth 1; image formed with a least Z | agree |
| `…IsIntegralStructure.truncIndex_nonneg_monotone` | 5.2(a), (d) | M a dimension module, Z least; ≥ 0, 0 at 0, monotone | agrees; headline |
| `…IsIntegralStructure.condCount_sub_le_truncIndex` | 5.3(a) | B_n(ρ) ≤ D as a hypothesis; both bounds | agrees; headline |
| `…IsIntegralStructure.truncIndex_le_condCount_kernel` | 5.3(b) | φ_j ≤ n; D and E as boxes; `fromRows t u` on κ ⊕ ρ; both bounds | agrees; headline |
| `fullLatticeCalculus`, `fullLatticeShift`, `fullLatticeBall` | 1.2 | Noetherian domain; real bodies, proofs inside the data only for "stays a full lattice"; value `lengthIndex`/`finrank` | agree |
| `isLatticeSystemAtPlace_fullLatticeCalculus` | 1.2(a) | DVR, V nontrivial, o full, ϖ the image of an irreducible | agrees; headline |
| `completionSubspace`, `bijOn_completionSubspace` | 6.4 | Tau Ceti's setting; bijection onto all subspaces, hom criterion, rank, Φ∘Ψ; (U ⊓ o^ι) ⊔ ball by precedence | agree; headline |
| `normalisedFieldCalculus`, `saturatedLattice`, `exists_isIntegralStructure_saturatedLattice` | 6.5 | d ≠ 0, o = R^d, composites to F agree; "∃ N, ∀ n ≥ N" needed (i_0 = 0) | agree; headline |

Headline theorems of the README: the module of rays (4.1, 4.2), the index (5.2, 5.3), discrete valuation rings (1.2, 6.4, 6.5), with limit rays (3.3) listed among them in the Conventions. Each is stated; none is forced through a stand-in; the module docstring names none as not statable, correctly. No declaration is padding: none follows from one library lemma, restates a definition, or mirrors a Check.

## Verified sound

- Declarations read: 36 of 36. Targets read: 22 sections of 22, with every part, route and Check.
- Locators verified: 22 locator lines of 22, every declaration name in them found in the four files of LSABC26 at its commit (about 90 names), and the six attributions to docstrings (lines 104, 299, 532, 551, 598, 625) read at their places.
- Checks tested: 55 of 55, all recomputed in the table above; none false, none vacuous.
- Sibling citations checked: the 62 rows above, all found, all stating what is used.
- Library names: 23 Mathlib and 21 Tau Ceti declarations opened at the pins with their files, all present where the contracts say; the hypotheses of the completion lemmas (a valuative relation whose valuation ring is a discrete valuation ring, a base change f) are those of the Conventions and of `bijOn_completionSubspace`; `Submodule.lengthIndex_baseChange` carries the factor length(S/𝔪_R·S), which is 1 here by `UniformSpace.Completion.map_maximalIdeal_integer`.
- Ownership against open work: searched the open roadmap pull requests and main by object (lattice system at a place, module of rays, depth shift, truncated index, saturated lattice). No second owner. The neighbours the scope paragraph names (the image defect of ArithmeticGaussianGeometriesPartII Layer 3, the changes of integral structure of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3, the divisibility indices of EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems) are other objects, as it says.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, sorry'd data or `True` placeholder in either file; every target has a locator or says that no source states it.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass, so the signatures were compared as written, not as elaborated.
- The Alpöge et al. release as a whole: I searched the 816 files of it that are cached, not the repository.

## Source issues

- none

## For the human reviewers

- Scope: every headline and central notion rests on LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed); none of 816 cached files of the Alpöge et al. release contains these notions, so decision 1 was not applied.
- Personal mathematics: the pull request author matches no author or owner of LSABC26. Sections 1.2(a) and 6.1–6.5 say that no source states them; they are the package's own derivations, with complete routes.
- Arrangement: Layers 3, 4, 5 cover the declarations of Ray.lean, GenericFibre.lean, IntegralStructure.lean of LSABC26, in that order; the needs of 3.1, 4.1 and 5.1 force the order.
- Licence: LSABC26 is Apache-2.0 (notice: Anthropic, PBC). Four Checks (2.1 "A window saturates", 3.1 on ϖ^a, 4.1 "A line", 5.3(b)) recompute worked examples of its docstrings.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fac1e11520a00190f8cb7c6e9b868366ffe19731", "job": "RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
