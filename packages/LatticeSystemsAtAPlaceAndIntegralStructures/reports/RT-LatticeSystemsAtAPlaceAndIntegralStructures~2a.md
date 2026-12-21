<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40822#issuecomment-7906068029 -->
Red team round 2 pass a (claude) of 9511bb6

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra and number theory (lattices over discrete valuation rings); the lowest rung sits on Tau Ceti's length index. All headlines and central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, GitHub lsernau/abc-lean at commit 6b1a33c (2026, unrefereed; four files read). It is not the repository decision 1 names; none of the 816 cached files of that release contains these declarations, so the decision is not applied. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 35 passages compared with 1 source (the 22 locator lines, and 13 passages of prose: the two repaired glosses of 2.1 and 3.1, the two repaired Checks of 1.1 and 2.2, the Checks "A window saturates", "Images and solutions of ϖ^a" and "(b) on a line", the definitions of 2.2, 4.1 and 5.1, the route of (P6) in 4.1, the headline on conditions on images, and the docstrings of `window` and `truncIndex`, against LSABC26 Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean read in full); none shared beyond formulas, declaration names and statements of about ten words; largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place: Layers 1 and 2 divide Basic.lean in another order and add 1.2, Layer 6 and the nets of 3.2 have no counterpart, Reduction.lean and Pairing.lean are excluded, and Layers 3, 4, 5 ↔ Ray.lean, GenericFibre.lean, IntegralStructure.lean in an order that the needs of 3.1 (§2.1), 4.1 (§§3.1–3.4) and 5.1 (§4.1) force; independent as a whole, with that correspondence reported to the human reviewers.

**Research link:** the source uses these objects as the finite places of its Arakelov theory: step 3 (Gaussian model, subspaces from log volumes of lattices) and step 4 (adelic model, the index as a prime's term in a slope inequality), in Lean proofs credited to Alpöge et al., rewritten by Sernau (2026, unrefereed). Rests on LSABC26's module docstrings; the README names none.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release itself. This is the second round. All twelve remarks of the first round (nine small corrections, three format notes, two pairs overlapping) are repaired at this head, and no repair introduced an error. I then ran the whole pass again: every line of `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md` and `Suggested.lean`, the four cited files of LSABC26 in full, DimensionModulesAndDefinableSubspaces in full at its open head, and the cited sections of ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations at their open heads. No statement, route or Check was found false, no supplier citation fails, and no Lean statement differs in generality from the README. There is no finding. Two small corrections and two format notes follow, none blocking.

Source independence: 35 passages compared with 1 source (the 22 locator lines, and 13 passages of prose: the two repaired glosses of 2.1 and 3.1, the two repaired Checks of 1.1 and 2.2, the Checks "A window saturates", "Images and solutions of ϖ^a" and "(b) on a line", the definitions of 2.2, 4.1 and 5.1, the route of (P6) in 4.1, the headline on conditions on images, and the docstrings of `window` and `truncIndex`, against LSABC26 Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean read in full); none shared beyond formulas, declaration names and statements of about ten words; largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place: Layers 1 and 2 divide Basic.lean in another order and add 1.2, Layer 6 and the nets of 3.2 have no counterpart, Reduction.lean and Pairing.lean are excluded, and Layers 3, 4, 5 ↔ Ray.lean, GenericFibre.lean, IntegralStructure.lean in an order that the needs of 3.1 (§2.1), 4.1 (§§3.1–3.4) and 5.1 (§4.1) force; independent as a whole, with that correspondence reported to the human reviewers.

Research link: the source uses these objects as the finite places of its Arakelov theory: step 3 (Gaussian model, subspaces from log volumes of lattices) and step 4 (adelic model, the index as a prime's term in a slope inequality), in Lean proofs credited to Alpöge et al., rewritten by Sernau (2026, unrefereed). Rests on LSABC26's module docstrings; the README names none.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra and number theory (lattices over discrete valuation rings); the lowest rung sits on Tau Ceti's length index. All headlines and central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, GitHub lsernau/abc-lean at commit 6b1a33c (2026, unrefereed; four files read). It is not the repository decision 1 names; none of the 816 cached files of that release contains these declarations, so the decision is not applied. No refereed source is cited.

## The remarks of the first round, at this head

Both first-round passes had no finding. Their small corrections and format notes are listed by pass and number.

| remark | repaired passage at this head | state | checked how |
|---|---|---|---|
| pass a C01 and pass b C01: the descent of full lattices is used on V^ι with no reason why V^ι → V̂^ι is a base change | route of 6.3 (line 565): "applied to the coordinatewise map V^ι → V̂^ι, which is again a base change since ι is finite (Mathlib `IsBaseChange.finitePow`)"; the name is on the *Needs:* line (571) and in the Mathlib contracts (683) | repaired | `IsBaseChange.finitePow` opened in `Mathlib/RingTheory/TensorProduct/IsBaseChangePi.lean`: for `[Finite ι]` and `hf : IsBaseChange S f` it gives `IsBaseChange S (f.compLeft ι)`, the map `completionSubspace` uses |
| pass a C02: 6.1(c) and 6.5(d) took "h with h(o) = o is a symmetry" from a Check | 6.1(c) (line 517): "A K-linear automorphism h of V with h(o) = o, acting on each coordinate of V^ι, is a symmetry of P(V, o) (1.4), and h·Ψ(W) = Ψ(hW)"; route (523); 6.5(d) route (614) cites 6.1(c) | repaired | recomputed: val(hA) = idx(hA, h(o^ι))/d = idx(A, o^ι)/d by `Submodule.lengthIndex_map` (stated for every injective linear map); h commutes with matrices over O and with ϖ^s; negative control h = diag(ϖ, 1) has h(o) ≠ o. The *Needs:* line of 6.1 and the Dependencies of Layer 6 carry DimensionModulesAndDefinableSubspaces 7.3 |
| pass a C03 and pass b C04: two planned roadmaps written as if they existed | lines 659–660: "are outside this roadmap, and no roadmap states them; a second part of this roadmap is planned for them"; "is outside this roadmap, and no roadmap states it; a later roadmap is planned for it" | repaired | no such roadmap on main, among the open pull requests or in the merge order; see N02 for the clause the repair left out |
| pass a C04: the glosses of the window and of the depth shift kept the order of clauses of the source's docstrings | 2.1 (line 166): "this is π^(−s)((X ⊓ B_s) ⊔ B_(s+n)): the part of X inside the ball B_s, modulo the deeper ball B_(s+n), moved back to depth 0"; 3.1 (line 237) likewise | repaired | identity recomputed: π^(−s)((X ⊓ B_s) ⊔ B_(s+n)) = (π^(−s)X ⊓ B_0) ⊔ B_n by 1.1(a) and 1.3(a); set beside the docstrings of `layer` and `depthShift` (LSABC26, Basic.lean lines 204–212, Ray.lean lines 39–46): no clause in common |
| pass a C05: `Submodule.lengthIndex` attributed to HermitianFormsAndLattices §4.0b | line 665: "the index it defines is the one Tau Ceti states as `Submodule.lengthIndex`, from which 1.2 takes its log volume" | repaired | §4.0b exists on main under RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices ("Indices and lengths of lattices over a discrete valuation ring") |
| pass b C02: two sentences close to docstrings | line 69: "(A5) fixes the unit: val o − val π¹o = 1"; line 218: "By (a), it is minus the log volume of the solutions of a·x ∈ ϖ^e·O in O, which form ϖ^(max(e − v(a), 0))·O for a ≠ 0 and O for a = 0" | repaired | both recomputed (rows 1.1 and 2.2 of the adversarial table); the first now also holds for d = 2, where o/π¹o has length 2 |
| pass b C03: the consumer line named sections its consumer does not cite | line 637: "stated in LogVolumesOfLabelledMatricesAndTheirModelsPartII, which uses §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1–3.3 and 4.1–4.3 here, and the lattice system of 1.2 in a Check" | repaired | the supplier list of that roadmap at its open head names exactly §§1.1, 1.2 (Checks of its 10.2), 1.3, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.2, 4.3 |
| pass a N01: §1.3 of the supplier in the contracts but on no *Needs:* line | *Needs:* of 1.1 (line 64) and Dependencies of Layer 1 (160) carry "DimensionModulesAndDefinableSubspaces 1.3"; line 52 cites §§1.3 and 3.2 | repaired | §1.3 there proves that a product exists in every submodule calculus; §3.2(a) makes it unique |
| pass a N02: letters reused in two Checks | line 428: "where O and K now denote a discrete valuation ring and its fraction field, and R = O"; line 548: "the ray with the generators of the ray of 6.1, Checks, A_n = ℤ_p·(1, α_n) + p^n·ℤ_p²" | repaired | read |
| pass b N01: order of the lattices in "Length, not cardinality" | line 100: "are B_1, one lattice for each line of k², infinitely many, and B_0, with log volumes −2, −1 and 0" | repaired | values −2, −1, 0 in that order |

## C01 — Two Checks work the examples of the source's docstrings with the source's parameters, and their locator lines do not say so.

A reader who opens LSABC26 finds the Check "A window saturates" of 2.1 (line 190) in the docstring of `layer`: the same lattice o·(π, π) + π³·o², the same depth 1 and width 2, the same result (LSABC26, Basic.lean lines 210–212). The Check "Images and solutions of ϖ^a" of 3.1 (line 258) is the two-part example of the docstring of `depthShift`: the images for k ≥ a, then the solutions for l ≥ a (Ray.lean lines 41–46). The wording and the added computations are the roadmap's own, and the mathematics is correct. But the locator lines of 2.1 and 3.1 (lines 196 and 261) list declarations only, while those of 5.3 and 6.5 do say "with the example of its docstring" and "for the model ℚ → ℤ_p and the value min(n, ord a)". The same clause on the locator lines of 2.1 and 3.1 would make the attribution uniform. Changing the parameters would be the other way.

## C02 — The remark after 5.2 calls part (a) "this roadmap's", but its first claim is the source's `truncatedIndex_nonneg`.

The closing remark of 5.2 (line 456) says that "the index in [0, ∞], (a) and the limit are this roadmap's". Part (a) begins with i_n(t, S) ≥ 0, which is `truncatedIndex_nonneg` (LSABC26, IntegralStructure.lean line 118), a name the same remark lists three clauses earlier. What the roadmap adds in (a) is the three values i_0(t, S) = 0, i_n(1, S) = 0 and i_n(0, S) = 0. "The index in [0, ∞], the values at n = 0, t = 1 and t = 0 in (a), and the limit are this roadmap's" says what is the case.

## N01 — The Dependencies paragraphs say which Checks use 1.2 for 2.2 and for Layer 5 ("its Checks use 1.2", "The Checks use 1.2"), but not for the Checks of 1.1, 1.3, 1.4 and 2.1 and of Layers 3 and 4, which also compute in P(K, O) of 1.2; nor that a Check of 5.1 uses 5.2 and a Check of 6.5 uses 6.3. One sentence per layer, "the Checks use 1.2", would make the marking uniform.

## N02 — Under "Outside this roadmap" (line 659) the planned second part is named without what it would still need. LSABC26's Reduction.lean, read at its import lines, rests on the subquotients of rank modules and on rescaled real filtrations. The first are stated in DimensionModulesAndDefinableSubspacesPartII Layer 12, which is later than this roadmap in the merge order. Would the author add a clause saying so?

## Supplier citations

DMDS is DimensionModulesAndDefinableSubspaces, PartIII is ContinuousRankLatticesAndFiltrationsPartIII, LSRSP is LatticeSystemsWithRealScalingAndPlaces, CRLF is ContinuousRankLatticesAndFiltrations. Each was read at the head of its open pull request this round. The ten definitions that the Lean file restates were compared mechanically with DMDS's companion Lean file at that head: all ten bodies are identical.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DMDS 1.2 | yes | yes | d, completeness for Cauchy sequences |
| 1.1 | DMDS 1.3 | yes | yes | a product object exists for every splitting |
| 1.1 | DMDS 2.1 | yes | yes | strict calculi |
| 1.1 | DMDS 3.2 | yes | yes | (a) uniqueness, (b) the criterion `IsBox` states, (c) powers |
| 1.1 | DMDS 7.1 | yes | yes | (b) lax maps commute with products |
| 1.1 | DMDS 7.3 | yes | yes | exact maps; (a) lax along the identity, (b) injective isometries commuting with both operations |
| 1.2 | DMDS 2.1 | yes | yes | strictness; its Check on the lattice calculus |
| 1.2 | DMDS 4.1 | yes | yes | (c) d is a metric |
| 1.3 | DMDS 1.1 | yes | yes | (c) hom grows as the source shrinks and the target grows |
| 1.3 | DMDS 2.4 | yes | yes | (b), (d), (e) of the representation |
| 1.3 | DMDS 3.2 | yes | yes | (d) monotone, a box over ι ⊔ κ, every matrix in hom(U^ι, U^κ) |
| 1.3 | DMDS 4.1 | yes | yes | (a) val modular |
| 1.4 | DMDS 7.1 | yes | yes | (b) |
| 1.4 | DMDS 7.3 | yes | yes | (a), and (c) the monoid of exact maps |
| 2.1 | DMDS 1.2 | yes | yes | (c) continuity of both operations |
| 2.1 | DMDS 3.1 | yes | yes | (a) modular lattice |
| 2.1 | DMDS 7.1 | yes | yes | (c) the criterion, (a) the two inclusions; the identity of R is the case O = R = S, σ = id |
| 2.1 | DMDS 7.3 | yes | yes | (b) |
| 2.2 | DMDS 1.1 | yes | yes | (P2), (P3), (P5), (P6), (b), (d) |
| 2.2 | DMDS 2.1 | yes | yes | strictness |
| 2.2 | DMDS 2.4 | yes | yes | points |
| 2.2 | DMDS 3.2 | yes | yes | (c) direct sums |
| 2.2 | DMDS 4.1 | yes | yes | (b) rel(A, B) = 0 exactly when A ≤ B; rel of comparable subspaces |
| 3.1 | DMDS 4.1 | yes | yes | (c) metric, for uniqueness of limits |
| 3.2 | DMDS 4.1 | yes | yes | (c) the metric lattice |
| 3.2 | PartIII 4.2 | yes | yes | (a): in a metric lattice with complete metric, increasing nets with val bounded above converge to their least upper bound, and dually; a net there is indexed by a nonempty directed preorder |
| 3.3 | DMDS 1.1 | yes | yes | (c) |
| 3.3 | DMDS 1.2 | yes | yes | (c) |
| 3.3 | DMDS 2.1 | yes | yes | strictness |
| 3.3 | DMDS 4.1 | yes | yes | (c) |
| 3.4 | DMDS 1.2 | yes | yes | (c) val is 1-Lipschitz |
| 4.1 | DMDS 1.1 | yes | yes | (P0)–(P6) to verify |
| 4.1 | DMDS 1.2 | yes | yes | completeness |
| 4.1 | DMDS 2.1 | yes | yes | strictness |
| 4.1 | DMDS 3.4 | yes | yes | (b) image and kernel with ⊥ |
| 4.1 | DMDS 4.1 | yes | yes | (c) |
| 4.1 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 4.1 | DMDS 7.1 | yes | yes | lax along the identity |
| 4.1 | PartIII 1.2 | yes | yes | a lattice with a metric satisfying a sorting inequality is complete when monotone Cauchy sequences converge |
| 4.1 | PartIII 2.2 | yes | yes | (e) sorting inequality of exponent 1, (g) convergence of a family comparable with its limit |
| 4.3 | DMDS 7.3 | yes | yes | definition, (b), (c) |
| 5.1 | DMDS 3.4 | yes | yes | ⊥, ⊤, images, kernels |
| 5.1 | DMDS 6.1 | yes | yes | (b) mass 1 |
| 5.1 | DMDS 7.1 | yes | yes | (a) |
| 5.1 | DMDS 7.2 | yes | yes | a reduction of M over an O-algebra to N over S along σ : O → S: lax with equal differences of values; (a) 1-Lipschitz |
| 5.1 | DMDS 7.3 | yes | yes | equivariance |
| 5.1 | DMDS 7.4 | yes | yes | (a) with equal masses: r⊥ = ⊥, r⊤ = ⊤ |
| 5.2 | DMDS 3.4 | yes | yes | (c) 1A = A, 0A = ⊥ |
| 5.2 | DMDS 6.1 | yes | yes | (b) rank–nullity |
| 5.3 | DMDS 3.2 | yes | yes | (d) |
| 5.4 | DMDS 3.4 | yes | yes | (c) s(tA) = (st)A, A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p |
| 6.1 | DMDS 7.3 | yes | yes | definition of an exact map |
| 6.2 | DMDS 1.1 | yes | yes | (d) |
| 6.2 | DMDS 2.1 | yes | yes | strictness |
| 6.3 | DMDS 1.1 | yes | yes | (d) |
| 6.4 | DMDS 7.3 | yes | yes | exact maps |
| 6.5 | DMDS 6.1 | yes | yes | its first Check: the normalised field calculi of K^n are dimension modules; the Conventions there define them with val = dim_K/n |
| 6.5 | DMDS 7.3 | yes | yes | exact maps, equivariance |
| 1.1 (Check) | DMDS 2.4 | yes | yes | its Check: a strict calculus over the zero ring has one object in each arity |
| 1.1 (Check) | DMDS 2.1, DMDS 4.1 | yes | yes | the Check "Lattice systems" of 2.1; 4.1(e) |
| 1.1 (Check) | LSRSP 3.1 | yes | yes | (L5), (L6), (L7) |
| 1.1 (Check) | LSRSP 3.2 | yes | yes | (a), (b), and its Check ind(shift_s o) = s for every real s |
| 1.1 (Check) | LSRSP 3.3 | yes | yes | (c) shift_s(A^ι) = (shift_s A)^ι |
| 1.1 (Check) | CRLF 1.1 | yes | yes | conditions (i)–(iv) |

The scope section's other citations also resolve: RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b, ReductiveGroupsPartII RG2.2.4, and the divisibility indices of EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems on main; ArithmeticGaussianGeometriesPartII Layer 3 (ldef_r) and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 at their open heads; LSRSP Layers 9 and 12 and §12.1.

## Dependency and section checks

```text
depcheck: 59 roadmaps, 209 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The four suppliers are earlier in the merge order. The pull request changes only this package's folder and its reports. `additions.json` is `{"additions": []}`, and the README states no gap. The consumer named under "Downstream consumers" is later in the order and is cited on no *Needs:* line. I matched every route step against the *Needs:* line of its section: all are listed, apart from the Check-only uses of N01.

## The adversarial pass

P(K, O) is the lattice system of 1.2 with d = 1, V = K, o = O; ϖ is a uniformiser.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (A1)–(A5), direction of π | P(K, O); val ↦ 2·val; val + c_ι with c = 1 for #ι ≥ 2; ι = ∅; zero ring | val(ϖO) = −1, val(ϖ⁻¹O) = 1, ϖ⁻¹O ⊄ O; val o − val π¹o = 2 ≠ 1; val(o²) = 1 ≠ 0 at s = 0; the empty box has val 0 = −s·0; one object per arity gives val π¹o = val o against −1 | holds; each wrong model excluded | none |
| 1.1(a), (b) | X = ϖ²O, s = 3 and s = −1; a least lattice in arity one | val −5 = −2 − 3, val −1 = −2 + 1; val ⊥ ≤ −s for all s | holds | none |
| `IsExactMap` determines exact maps | commuting with tA + B from the two stated conditions | val φ(tA + B) − val φB = val A − val(A ∩ t⁻¹B) = val(tφA + φB) − val φB, and tφA + φB ≤ φ(tA + B), so equal by strictness | the two conditions suffice | none |
| 1.1 Check, real flows | π^s = shift_(−s) in a lattice system of LSRSP | shift_(−1)(o) ⊆ o from o ⊆ shift_1(o); ind(shift_(−s)(o^ι)) = −s·#ι; ind(shift_(1/2) o) = 1/2 ∉ ℤ | holds; converse fails as said | none |
| 1.2(a), values | ϖ^a·O; O(ϖ, ϖ) + ϖ³O²; d = 2: O ⊕ ϖO; val without 1/d at d = 2; ι = ∅; V = 0 | −a; ϖO ⊕ ϖ³O in the basis (1, 1), (0, 1), val −4; −1/2; val(ϖO²) = −2 ≠ −1; idx(0, 0) = 0 = −s·0; division by d = 0, excluded by V ≠ 0 | holds | none |
| 1.2 (P6), strictness, (A1) | A/(A ∩ t⁻¹B) ≅ (tA + B)/B; A ⊆ A′ with val A′ ≤ val A; distances | idx(A, A ∩ t⁻¹B) = idx(tA + B, B); length(A′/A) ≤ 0; d ∈ (1/d)·ℤ≥0, so Cauchy sequences are eventually constant | holds | none |
| 1.2 Checks, counts | lattices between 2^n·ℤ² and ℤ² by Hermite normal forms, n = 1, …, 4; ℤ/16; k[[x]]; ℤ-lattices with π = p | 5, 15, 37, 83; 5; vals −2, −1, 0; length(ℤ^ι/p^s·ℤ^ι) = s·#ι | holds | none |
| 1.3(c), (d), (e) | S = ϖ²O, φ = 0, T = ϖO, g = (1); points of (d); X = ϖ²O, s = 1, 3 | O against ϖO without the hypothesis; x ∈ B_φ gives gx ∈ B_φ; ϖO of val −1 = −2 − (−1), O of val 0 = −2 − (−2) | holds; hypothesis needed | none |
| 1.4 | h = diag(ϖ, 1) on K², o = O²; π¹ | h(o) has val −1/2; π¹o ≠ o | holds | none |
| 2.1(a), (b), (d) | s = 2, n = 3, φ = 4, 1, 9; X = O(ϖ, ϖ) + ϖ³O², (s, n) = (1, 2) | B_2, B_0, B_3; O(1, 1) + ϖ²O², val −2 = −4 − (−2) | holds | none |
| 2.1(e), (f) | all 83 lattices between 16·ℤ² and ℤ², by machine; X = ϖ⁻¹O, n = 1; (f) on balls in general; k = 0, m = 1, s = n = 1, X = B_2 | the sum equals val X in all 83 cases; 0 against 1 outside the bounds; min(max(0, min(max(0, φ − k), m) − s), n) = min(max(0, φ − k − s), n) when s + n ≤ m; B_0 against B_1 when s + n > m | holds; hypotheses needed | none |
| 2.2(a)–(d) | u = (a), D = ϖ^e·O with a = ϖ², e = 3; a = 0; e = −1; chain rule on O² | 1 = 3 − 2 with solutions ϖO; 0; 0 with solutions O; 3 = 1 + 2 | holds | none |
| 3.1(a)–(d) | D_q∘D_(q′) on a general X; balls; v = (ϖ, ϖ) | win_(k,n)(win_(k′,k+n+l)(·)) = win_(k+k′,n)(·) as k + n ≤ k + n + l; B_n; D_(1,0) gives O(1, 1) + ϖO² ≠ ϖO² | holds | none |
| 3.1 Check, ϖ^a | images B_min(a,n); solutions B_max(n−a,0); a = 2 | depth min(max(0, min(a, k+n+l) − k), n) = 0 for k ≥ a; depth min(n + l − a, n) = n for l ≥ a; vals 0, −1, −2, −2, −2 | holds | C01 |
| 3.2 | X^(j) = (ϖ^j·O)_n | val −j, unbounded; excluded by B_n ≤ X_n | holds; lower bound needed | none |
| 3.3(a)–(c) | images and solutions of ϖ^a; X = (O(ϖ, ϖ) + ϖ^n·O²)_n | shifted depth ≤ min(a, n), limit B_0; shifted depth ≥ max(n − a, 0), limit B_n; win_(k,n)(X_m) = O(1, 1) + ϖ^n·O² for k ≥ 1, X_n for k = 0 | holds | none |
| 3.4(a)–(c) | X_n = B_(2n); I and P for general rays; t = (ϖ^a) | D_q X = balls, val X_m/m = −2·#ι against −#ι, val(D_(1,1)X)_1 = −#ι ≠ −2·#ι; I_m ⊔ B_n = tA_n + A′_n; val(D_(k,k)P)_1 = (val P_(2k+1) − val P_k) − (val P_(2k+1) − val P_(k+1)); −min(a, m)/m → 0 | holds; hypothesis of (a) needed | none |
| 4.1 axioms | (P3) through 3.3(b); (P6) at depth m over m; balls and constant ray; ι = ∅ | s ∈ hom(lim I, Y) iff st ∈ hom(A_n, Y_n) and s ∈ hom(A′_n, Y_n) for all n; val I_m/m + val P_m/m = val A_1 + val A′_1; ranks 0 and #ι; one ray, rank 0 | holds | none |
| 4.1 Checks | rays of K(1, 0), K(1, ϖ); K(1, 0), K(1, ϖ⁵) at depth 7 | A_1 + A′_1 has val −1, the join has val 0; A_7 ∩ A′_7 = ϖ²O ⊕ ϖ⁷O, val −9, the meet has val −14 | holds | none |
| 4.2 | ray of K(1, 1), t = (1 −1), (1 0); κ = ∅ | cond = 0 and m, limits 0 and 1; 0 = 0 | holds | none |
| 4.3 | π¹ on a ray of a nonempty arity | (π¹A)_0 = B_1 ≠ B_0 | holds | none |
| 5.1(a) from (I1), (I2) | ranks of L(⊥), L(⊤) | rank L(⊤) − rank L(⊥) = #ι with both in [0, #ι], so 0 and #ι, hence the ray of balls and the constant ray by strictness of Rays(P) | holds; uses that M is a dimension module | none |
| 5.2(a)–(d) | t = (ϖ^a); unit; t = 1; t = 0; n = 0; diag(ϖ, ϖ²); rows (ϖ, ϖ), (0, ϖ) | min(a, n); 0; 0; 0; 0; 0, 2, 3, 3 with limit 3 = v(det); 2·min(1, n), limit 2 = v(det); i_(n+k) − i_k = val(Y_(n+k) ⊔ B_n) − val Z_n from 3.4(b) with r = n + k, s = n, m = k | holds | C02 |
| 5.3(a) | t = (ϖ²), u = (1), n = 1, D = ϖ³O | 3 − 1 = 2 > i_1 = 1, with B_1 ≤ D false | holds; hypothesis needed | none |
| 5.3(b) | t = (c), v(c) = m, u = (1), D = B_n; k = 0 | (n + k) − max(n + k − m, n) = min(m, k), between min(m, k) and min(m, n + k); lower bound i_0 = 0 | holds, lower bound attained | none |
| 5.4(a), (b) | t = (ϖ^a), u = (ϖ^b), a = b = 1, n = 1 and n ≥ 2 | 1 ≤ 1 ≤ 2; 1 ≤ 2 ≤ 2 | holds | none |
| 6.1 | W = K(1, 1); saturation; ℤ_(p) with α ∈ ℤ_p ∖ ℚ; h the swap on K² | rank 1; x ∈ o^ι with ϖ^s x ∈ (W ∩ o^ι) + ϖ^m o^ι gives x ∈ (W ∩ o^ι) + ϖ^(m−s) o^ι; β ≡ α mod p^n for all n is impossible in ℚ; Ψ(K(1, 0)) ↦ Ψ(K(0, 1)) | holds; Ψ not onto without completeness | none |
| 6.2, 6.3, 6.4 | limit of y_m ∈ A_m; O = ℤ_p against ℤ_(p); d = 2, line K̂(1, 0) in arity one; t = (ϖ⁻¹); Φ∘Ψ | A_j ≤ A_m for j ≥ m, so the limit lies in every A_m; the same 83 lattices; rank 1/2; sends O to ϖ⁻¹O, not over O; K̂·⋂_n (Ô(W ∩ o^ι) + ϖ^n ô^ι) = K̂ ⊗_K W | holds | none |
| 6.5(a)–(c) | (I2); modular law; ℤ → ℚ, ℤ₂, t = (a); ℤ[x], x ↦ 0; diag(2, 4); rows (2, 2), (0, 2); d = 2, t square | dim_F(F·S) = dim_K S; Λ(tS) ∩ (tΛ(S) + ϖ^n R^(dκ)) = tΛ(S) + ϖ^n Λ(tS); min(v₂(a), n); every i_n = 0; limit 3; limit 2; det of t on (F^d)^ι is (det t)^d, so idx/d = v(det t) | holds | none |

## The declarations of `Suggested.lean`

The file has no `variable` line: every one of the 36 declarations carries all its binders in its own signature, so none can lose a hypothesis. I compared each with its README statement, as written and as elaborated in the types supplied with this review.

| declaration | README | context and what was compared | result |
|---|---|---|---|
| `matrixAct`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `.objDist`, `.IsComplete`, `.IsStrict`, `.IsLeastObject`, `.IsGreatestObject`, `.IsDimensionModule`, `.IsBox` | Conventions | R a commutative ring; bodies against the supplier's companion file at its open head | identical, all ten |
| `CalculusData.IsExactMap` | Conventions | two calculi over one ring; equal differences of values and φ(A ∩ t⁻¹B) = φA ∩ t⁻¹φB | the two conditions of the supplier's 7.3 |
| `CalculusData.IsLatticeSystemAtPlace` | 1.1 | extends `IsStrict`; (A1), (A3) in three fields, (A4), (A5) on every box; (A2) is the argument `o` | agrees |
| `CalculusData.IsBallFamily` | Conventions | box of copies of π^φ o in every arity; unique by strictness | agrees |
| `CalculusData.window`, `.condCount` | 2.1, 2.2 | (B_0 ∩ 1⁻¹π^(−s)X) + B_n with s, n natural; val(uX + D) − val D | agree |
| `CalculusData.shiftDepth`, `.IsDepthRay`, `.IsLimitRayOf` | 3.1, 3.3 | win_(q.1,n)(X_(q.1+n+q.2)); fixed by every q; limit along the tails of ℕ × ℕ, depth by depth | agree |
| `…IsLatticeSystemAtPlace.exists_isLimitRayOf` | 3.3(a) | P a lattice system at a place, B its balls; either monotone case; a limit that is a ray | agrees; headline |
| `…forall_mem_homSet_iff_of_isLimitRayOf` | 3.3(b) | arities ι, κ; shifts enlarge X and shrink X′; both directions | agrees; headline |
| `…exists_isDimensionModule_rays` | 4.1(a) | a calculus in the universe of P's objects with a bijection onto the rays in every arity; hom, both operations as limit rays, value val A_1 + #ι. The bijection can be chosen for every pair of instances, the set of rays not depending on them | agrees; headline |
| `…tendsto_condCount_div` | 4.2 | A a ray, L the limit ray of n ↦ tA_n + B_n; limit val L_1 + #κ; the term m = 0 is 0 and does not affect the limit | agrees; headline |
| `CalculusData.IsIntegralStructure`, `.truncIndex` | 5.1, 5.2 | M over K, P over R, both O-algebras; rays, (I1) through both `algebraMap`s, (I2) at depth 1; image formed with a least Z | agree |
| `…IsIntegralStructure.truncIndex_nonneg_monotone` | 5.2(a), (d) | M a dimension module, Z least | agrees; headline |
| `…condCount_sub_le_truncIndex` | 5.3(a) | B_n(ρ) ≤ D as a hypothesis; (u·t) mapped entrywise | agrees; headline |
| `…truncIndex_le_condCount_kernel` | 5.3(b) | φ_j ≤ n natural; D and E as boxes on ρ and κ ⊕ ρ; `fromRows t u` | agrees; headline |
| `fullLatticeCalculus`, `fullLatticeShift`, `fullLatticeBall` | 1.2 | O a Noetherian domain with fraction field K; real bodies; the proofs inside the data only show that the operations stay among full lattices | agree |
| `isLatticeSystemAtPlace_fullLatticeCalculus` | 1.2(a) | O a discrete valuation ring, V nontrivial, o full, ϖ the image of an irreducible | agrees; headline |
| `completionSubspace`, `bijOn_completionSubspace` | 6.4 | the binders are exactly the variable block of Tau Ceti's descent lemmas (`TauCeti/Algebra/Module/Lattice/Completion.lean`), with `[Nontrivial V]`, o full and ϖ; four clauses: bijection onto all subspaces, hom criterion, rank, Φ∘Ψ | agree; headline |
| `normalisedFieldCalculus`, `saturatedLattice`, `exists_isIntegralStructure_saturatedLattice` | 6.5 | d ≠ 0, o = R^d, both towers to F; Z = ⊥; "∃ N, ∀ n ≥ N" is needed since i_0 = 0; `Submodule.lengthIndex` of t·Λ(S) ⊆ Λ(tS) is the finite length of the quotient | agree; headline |

Headline theorems of the README: the module of rays (4.1, 4.2), the index (5.2, 5.3), discrete valuation rings (1.2, 6.4, 6.5), with limit rays (3.3) named among them in the Conventions. Each is stated; none through a stand-in; the module docstring names none as not statable, correctly. No declaration is padding: none follows from one library lemma, restates a definition or mirrors a Check.

## Verified sound

- Declarations read: 36 of 36. Targets read: 22 sections of 22, with every part, route and Check.
- Locators verified: 22 locator lines of 22. Every declaration name in them was found in the four files of LSABC26 at its commit, and every README statement that carries a locator was set beside the source's statement: all agree. The remarks "this roadmap's" agree with the source, except the one of C02. The six attributions to docstrings (lines 104, 299, 532, 551, 598, 625) were read at their places.
- Checks tested: 55 of 55; none false, none vacuous.
- Sibling citations checked: the 64 rows above, and the neighbour citations of the scope section listed under the table.
- Library names: 26 Mathlib and 21 Tau Ceti declarations found at the pins in the files the contracts name. Opened and compared with their use: `Submodule.lengthIndex` (integer-valued, lengths read through `toNat`), `lengthIndex_map`, `lengthIndex_mono_left`, `lengthIndex_add_lengthIndex`, `lengthIndex_smul_right_self` (idx(L, aL) = v(a)·dim V for a unit a of K, negative powers included), `lengthIndex_map_right_self_eq_log_ordFrac_det`, `lengthIndex_baseChange` (the factor is length(S/𝔪_R·S), equal to 1 by `map_maximalIdeal_integer`), `exists_maximalIdeal_pow_smul_le`, the three descent lemmas, `Ring.ordFrac_irreducible`, `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, `Module.free_of_finite_type_torsion_free`, `IsBaseChange.finitePow`, the instances `Submodule.IsFullLattice.smul`, `.sup`, `.inf`.
- Ownership against open work: searched main and the open roadmap pull requests by object (lattice system at a place, module of rays, depth shift, number of conditions, saturated lattice). The only other roadmap with these objects is the consumer LogVolumesOfLabelledMatricesAndTheirModelsPartII, which cites this one. No declaration carries the fully qualified name of a declaration of another roadmap.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, sorry'd data or `True` placeholder; every section has a locator or says that no source states it, and a *Needs:* line.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass; I relied on the elaborated types supplied with the review.
- The Alpöge et al. release as a whole: I searched the 816 files of it that are held locally, not the repository.
- LSABC26's Pairing.lean, named in the scope: not read; nothing in the roadmap rests on it.

## Source issues

- none

## For the human reviewers

- Scope: every headline and central notion rests on LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed); none of the 816 locally held files of the Alpöge et al. release declares these notions, so decision 1 was not applied.
- Personal mathematics: the pull request author (CBirkbeck) matches no author or owner of LSABC26. Sections 1.2(a) and 6.1–6.5 say that no source states them; they are the package's own derivations, with complete routes.
- Arrangement: Layers 3, 4, 5 cover the declarations of Ray.lean, GenericFibre.lean, IntegralStructure.lean of LSABC26, in that order; the needs of 3.1, 4.1 and 5.1 force the order.
- Licence: LSABC26 is Apache-2.0 (notice: Anthropic, PBC). Four Checks (2.1 "A window saturates", 3.1 on ϖ^a, 4.1 "A line", 5.3(b)) rework examples of its docstrings; see C01.
- Licence: `sources.toml` records LSABC26 as `author-page`, from the repository of one of its authors; the recorded text is the repository's README, and the four Lean files were read from the same repository and commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9511bb673e491b5545b137695257e15794e8aa44", "job": "RT-LatticeSystemsAtAPlaceAndIntegralStructures~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
