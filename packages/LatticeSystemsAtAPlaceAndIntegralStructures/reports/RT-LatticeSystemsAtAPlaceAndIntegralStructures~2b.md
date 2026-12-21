<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40822#issuecomment-7906215305 -->
Red team round 2 pass b (claude) of 9511bb6

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is mathematics (lattices over discrete valuation rings; number theory) and the lowest rung sits directly on Tau Ceti's length index. The published-mathematics test fails: every headline (rays, the module of rays, integral structures, the index) is carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c, unrefereed; no refereed source found in the README. The maintainers' decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; the cached files of that release contain none of these notions by name, so I did not apply it.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 1 source (LSABC26, its four cited files): the first two sentences of the Summary, the statements of 2.2, 3.3(b), 3.4(a) and 5.3(a) with their docstrings in `Suggested.lean`, the rewritten glosses of 2.1 and 3.1, the rewritten Checks of 1.1 and 2.2, the route and the Check of 5.3(b), the heading of 4.2, and the source lines of 5.2 and 6.2; none shared beyond formulas, statements that the mathematics forces and runs of at most nine words (N01); largest share LSABC26, 22 of 22 locator paragraphs; contents compared with LSABC26's folder src/New/Foundations/Place: independent (Layers 1 and 2 take Basic.lean in another order and add 1.2; 3.2 for directed preorders and Layer 6 have no counterpart; Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in the order that the needs of 3.1 on 2.1, of 4.1 on 3.1–3.4 and of 5.1 on 4.1 force).

**Research link:** the source uses these objects as the finite places of its Arakelov theory: the Gaussian model (its step 3) and the adelic model (its step 4), where the index is the term of a prime in a slope inequality; Lean proofs credited to Alpöge et al., rewritten by Sernau (2026, unrefereed). Rests on the module docstrings of LSABC26, not on the README.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline and central notion rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release itself. Round 2. All twelve remarks of round 1 (nine small corrections and three format notes, over the two passes) are repaired at this head, and no repair introduced an error. I then ran the full pass again: every line of `README.md` and `Suggested.lean` read, every identity, route and Check of the 22 sections recomputed, every cited supplier section reopened at its head, every cited library declaration reopened at the pins, and the four cited source files read again. No finding (P1 or P2). Accepted; two format notes, none blocking.

Source independence: 14 passages compared with 1 source (LSABC26, its four cited files): the first two sentences of the Summary, the statements of 2.2, 3.3(b), 3.4(a) and 5.3(a) with their docstrings in `Suggested.lean`, the rewritten glosses of 2.1 and 3.1, the rewritten Checks of 1.1 and 2.2, the route and the Check of 5.3(b), the heading of 4.2, and the source lines of 5.2 and 6.2; none shared beyond formulas, statements that the mathematics forces and runs of at most nine words (N01); largest share LSABC26, 22 of 22 locator paragraphs; contents compared with LSABC26's folder src/New/Foundations/Place: independent (Layers 1 and 2 take Basic.lean in another order and add 1.2; 3.2 for directed preorders and Layer 6 have no counterpart; Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in the order that the needs of 3.1 on 2.1, of 4.1 on 3.1–3.4 and of 5.1 on 4.1 force).

Research link: the source uses these objects as the finite places of its Arakelov theory: the Gaussian model (its step 3) and the adelic model (its step 4), where the index is the term of a prime in a slope inequality; Lean proofs credited to Alpöge et al., rewritten by Sernau (2026, unrefereed). Rests on the module docstrings of LSABC26, not on the README.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (lattices over discrete valuation rings; number theory) and the lowest rung sits directly on Tau Ceti's length index. The published-mathematics test fails: every headline (rays, the module of rays, integral structures, the index) is carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c, unrefereed; no refereed source found in the README. The maintainers' decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; the cached files of that release contain none of these notions by name, so I did not apply it.

## The repairs of round 1

Each remark of round 1 against this head. "a" and "b" are the two passes of round 1.

| remark | repaired passage at this head | state |
|---|---|---|
| a C01, b C01 (6.3 uses the descent lemmas on V^ι) | route of 6.3, first bullet (line 565): "…applied to the coordinatewise map V^ι → V̂^ι, which is again a base change since ι is finite (Mathlib `IsBaseChange.finitePow`)"; the needs line of 6.3 and the Mathlib contract (line 683) name it. `IsBaseChange.finitePow` is in `Mathlib/RingTheory/TensorProduct/IsBaseChangePi.lean` at the pin, for `[Finite ι]` and `f.compLeft ι` | repaired |
| a C02 (6.1(c), 6.5(d) rested on a Check) | 6.1(c) (line 517): "A K-linear automorphism h of V with h(o) = o, acting on each coordinate of V^ι, is a symmetry of P(V, o) (1.4), and h·Ψ(W) = Ψ(hW)", with its own route (line 523); 6.5(d) (line 614) cites 6.1(c). Recomputed: h the swap on K², val(O ⊕ ϖO) = val(ϖO ⊕ O) = −1/2 | repaired |
| a C03, b C04 (planned roadmaps written as existing) | lines 659–660: "…are outside this roadmap, and no roadmap states them; a second part of this roadmap is planned for them" and "…no roadmap states it; a later roadmap is planned for it" | repaired |
| a C04 (glosses of 2.1 and 3.1) | 2.1 (line 166): "this is π^(−s)((X ⊓ B_s) ⊔ B_(s+n)): the part of X inside the ball B_s, modulo the deeper ball B_(s+n), moved back to depth 0"; 3.1 (line 237) likewise. Identity recomputed (π^(−s) commutes with ⊓ and ⊔, π^(−s)B_s = B_0, π^(−s)B_(s+n) = B_n); no run of words shared with the docstrings of `layer` and `depthShift` | repaired |
| a C05 (`lengthIndex` attributed to HermitianFormsAndLattices §4.0b) | line 665: "the index it defines is the one Tau Ceti states as `Submodule.lengthIndex`, from which 1.2 takes its log volume" | repaired |
| b C02 (two phrases near docstrings) | 1.1 Check (line 69): "(A5) fixes the unit: val o − val π¹o = 1"; 2.2 Check (line 218): "By (a), it is minus the log volume of the solutions of a·x ∈ ϖ^e·O in O, which form ϖ^(max(e − v(a), 0))·O for a ≠ 0 and O for a = 0". Recomputed at a = ϖ², e = 3 (ϖO, cond 1) and at e = −1 (O, cond 0) | repaired |
| b C03 (consumer line) | line 637: "…stated in LogVolumesOfLabelledMatricesAndTheirModelsPartII, which uses §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1–3.3 and 4.1–4.3 here, and the lattice system of 1.2 in a Check". That roadmap is now an open pull request; its supplier list at its head names exactly §§1.1, 1.2 (Checks of its 10.2), 1.3, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.2, 4.3 | repaired |
| a N01 (§1.3 of the supplier listed, never cited) | needs line of 1.1 (line 64) and the Dependencies of Layer 1 cite it; contract line 703 says "used in 1.1" | repaired |
| a N02 (letters reused in two Checks) | 5.1 Check (line 428): "where O and K now denote a discrete valuation ring and its fraction field, and R = O"; 6.2 Check (line 548): "the ray with the generators of the ray of 6.1, Checks, A_n = ℤ_p·(1, α_n) + p^n·ℤ_p²" | repaired |
| b N01 (order of the lattices in the Check of 1.2) | line 100: "B_1, one lattice for each line of k², infinitely many, and B_0, with log volumes −2, −1 and 0" | repaired |

The needs lines and the Dependencies paragraphs agree in all 22 sections after the repair (compared section by section; 1.1 and 6.1 are the two that changed). `Suggested.lean` is unchanged since round 1.

## N01 — Three short phrases still stand close to the source's docstrings: "lattices come first, and" in the first sentence of the Summary (LSABC26, Basic.lean, module docstring; LSABC26 Basic.lean line 12 of the extraction; four words), the heading of 4.2, "Dimension as a growth rate" (the bold label of `tendsto_conditions_div` in GenericFibre.lean; five words), and "the number of conditions that u·x ∈ D imposes on" in 2.2 (the docstring of `conditions`; nine tokens). Each is under a dozen words and the last is a name, so none is copying; the first could read "lattices are the primitive objects, and subspaces are recovered from them" if the author wishes.

## N02 — In the supplier contracts the line for DimensionModulesAndDefinableSubspaces §1.3 (line 703) stands between §3.1 and §3.2; it would be found sooner after §1.2.

## Supplier citations

DMDS = DimensionModulesAndDefinableSubspaces, CRLF3 = ContinuousRankLatticesAndFiltrationsPartIII, LSRSP = LatticeSystemsWithRealScalingAndPlaces, CRLF = ContinuousRankLatticesAndFiltrations, each at the head of its open pull request. Every row was opened again this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DMDS 1.2 | yes | yes | d, completeness in every arity |
| 1.1 | DMDS 1.3 | yes | yes | existence of products, hence of the power (π^s o)^ι |
| 1.1 | DMDS 2.1 | yes | yes | strict calculi; its Check on lattice systems, for the last Check |
| 1.1 | DMDS 3.2 | yes | yes | (a) uniqueness, (c) powers |
| 1.1 | DMDS 7.1 | yes | yes | (b): lax maps commute with products |
| 1.1 | DMDS 7.3 | yes | yes | exact maps; (a) lax, (b) injective isometries commuting with ⊔, ⊓ |
| 1.1 (Check) | DMDS 2.4 | yes | yes | its Check on the zero ring |
| 1.1 (Check) | DMDS 4.1 | yes | yes | (e): real-valued lattice ⇔ complete in the arity |
| 1.1 (Check) | LSRSP 3.1 | yes | yes | (L5) shifts keep rel, (L6) o^ι ⊆ shift_s(o^ι), (L7) shifts commute with both operations |
| 1.1 (Check) | LSRSP 3.2 | yes | yes | (a) differences of ind; (b) ind(o^ι) = 0, ind(shift_s A) = ind A + s·card ι, bounded monotone sequences; its Check ind(shift_s o) = s |
| 1.1 (Check) | LSRSP 3.3 | yes | yes | (c): shift_s(A^ι) = (shift_s A)^ι |
| 1.1 (Check) | CRLF 1.1 | yes | yes | conditions (i)–(iv) |
| 1.2 | DMDS 2.1 | yes | yes | strictness |
| 1.2 | DMDS 4.1 | yes | yes | (c): d is a metric |
| 1.3 | DMDS 1.1 | yes | yes | (c): hom grows as the source shrinks and the target grows |
| 1.3 | DMDS 2.4 | yes | yes | (b), (d), (e): identities by points |
| 1.3 | DMDS 3.2 | yes | yes | (d): monotone boxes, box over ι ⊔ κ, every matrix in hom(U^ι, U^κ) |
| 1.3 | DMDS 4.1 | yes | yes | (a): val modular |
| 1.4 | DMDS 7.1 | yes | yes | (b) |
| 1.4 | DMDS 7.3 | yes | yes | (a), (c): the monoid of exact maps |
| 2.1 | DMDS 1.2 | yes | yes | (c): continuity of the operations |
| 2.1 | DMDS 3.1 | yes | yes | (a): modular lattice |
| 2.1 | DMDS 7.1 | yes | yes | (a) the two inclusions, (c) the criterion |
| 2.1 | DMDS 7.3 | yes | yes | (b) |
| 2.2 | DMDS 1.1 | yes | yes | (P6), (b), (d) |
| 2.2 | DMDS 2.1 | yes | yes | strictness |
| 2.2 | DMDS 2.4 | yes | yes | points |
| 2.2 | DMDS 3.2 | yes | yes | direct sums |
| 2.2 | DMDS 4.1 | yes | yes | (b): rel of comparable subspaces |
| 3.1 | DMDS 4.1 | yes | yes | (c): d a metric, limits unique |
| 3.2 | DMDS 4.1 | yes | yes | (c): metric lattice |
| 3.2 | CRLF3 4.2 | yes | yes | (a): increasing nets with val bounded above converge to their least upper bound, and dually; no ⊥ or ⊤ assumed; any directed preorder as index |
| 3.3 | DMDS 1.1 | yes | yes | (c) |
| 3.3 | DMDS 1.2 | yes | yes | (c) |
| 3.3 | DMDS 2.1 | yes | yes | strictness, for d(tS + T, T) = 0 ⇔ t ∈ hom(S, T) |
| 3.3 | DMDS 4.1 | yes | yes | (c) |
| 3.4 | DMDS 1.2 | yes | yes | (c): val continuous |
| 4.1 | DMDS 1.1 | yes | yes | (P0)–(P6) |
| 4.1 | DMDS 1.2 | yes | yes | completeness |
| 4.1 | DMDS 2.1 | yes | yes | strictness |
| 4.1 | DMDS 3.4 | yes | yes | images and kernels with ⊥ |
| 4.1 | DMDS 4.1 | yes | yes | (c) |
| 4.1 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 4.1 | DMDS 7.1 | yes | yes | lax maps, for A ↦ A_n |
| 4.1 | CRLF3 1.2 | yes | yes | complete when monotone Cauchy sequences converge, under a sorting inequality |
| 4.1 | CRLF3 2.2 | yes | yes | (e) sorting inequality of exponent 1, (g) convergence of comparable families |
| 4.3 | DMDS 7.3 | yes | yes | exact maps, (b), (c) |
| 5.1 | DMDS 3.4 | yes | yes | ⊥, images, kernels |
| 5.1 | DMDS 6.1 | yes | yes | dimension modules |
| 5.1 | DMDS 7.1 | yes | yes | (a) |
| 5.1 | DMDS 7.2 | yes | yes | reductions along σ : O → S with M over an O-algebra (the preamble of its Layer 7); (a) |
| 5.1 | DMDS 7.3 | yes | yes | equivariance of a reduction |
| 5.1 | DMDS 7.4 | yes | yes | (a) at equal masses: r⊥ = ⊥, r⊤ = ⊤ |
| 5.2 | DMDS 3.4 | yes | yes | (c): 1A = A, 0A = ⊥ |
| 5.2 | DMDS 6.1 | yes | yes | (b): dim tA + dim(A ∩ ker t) = dim A |
| 5.3 | DMDS 3.2 | yes | yes | (d) |
| 5.4 | DMDS 3.4 | yes | yes | (c): s(tA) = (st)A, A ∩ ker [k; p] |
| 6.1 | DMDS 7.3 | yes | yes | the two conditions of an exact map, verified for h in route (c) |
| 6.2 | DMDS 1.1 | yes | yes | (d): (P3), (P4) determine the operations |
| 6.2 | DMDS 2.1 | yes | yes | strictness |
| 6.3 | DMDS 1.1 | yes | yes | (d) |
| 6.4 | DMDS 7.3 | yes | yes | exact maps |
| 6.5 | DMDS 6.1 | yes | yes | its Check: the normalised field calculi of K^n are dimension modules |
| 6.5 | DMDS 7.3 | yes | yes | equivariance, exact maps |

The citations of the scope section were reopened as well: LSRSP §3.1, Layers 9 and 12 and §12.1; RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b; ReductiveGroupsPartII RG2.2.4; LogVolumesOfLabelledMatricesAndTheirModelsPartII (its 10.2 states the lattice system of a convex log volume). Each exists and says what the README says of it. The suppliers' own texts do not name this roadmap, so no supplier states a claim about it that could disagree.

## Dependency and section checks

    depcheck: 59 roadmaps, 209 edges, 0 problem(s)
    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. The four suppliers (DMDS, CRLF3, LSRSP, CRLF) are earlier in the merge order; the one roadmap named as a consumer is later and is named in "Downstream consumers" and the scope only. The package adds no supplier section and declares no gap.

## The adversarial pass

P(K, O) is the system of 1.2 with d = 1, V = K, o = O.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, definition and three headlines | each clause against 1.1, 1.2, 3.1, 4.1, 4.2, 5.2, 5.3(a), 6.4, 6.5 | (A1)–(A5) all named; "d ≥ 1" and "full lattice" present; "complete or not" as 6.4; "lattice D contains π^n o^ρ" as 5.3(a) | no clause dropped | none |
| 1.1(a) val(π^s X) = val X − s·#ι | X = ϖ²O, s = 1, −1; ι = ∅ | −3; −1; 0 = 0 | holds | none |
| 1.1(b) | least ⊥ in ι ≠ ∅; ι = ∅ | val ⊥ ≤ −s·#ι for all s, impossible; one object, no claim | holds | none |
| 1.1 Checks | ϖ⁻¹ convention; 2·val; c_ι; zero ring; real flows | ϖ⁻¹O ⊄ O; −2 ≠ −1; (P6) gains c_ι + c_κ on both sides, val(o²) = 1; one object against −1 ≠ 0; ind(shift_(−s) o^ι) = −s·#ι, shift_(−1) o ⊆ o | hold | none |
| 1.2(a), Lean `value_eq_of_isBox` | box of ϖ^s·o; d = 2, s = 1, #ι = 1; V of infinite dimension | idx(ϖ^s o^ι, o^ι)/d = −s·#ι; −2/2 = −1; excluded, a full lattice makes V finite-dimensional, and `Nontrivial V` gives d ≥ 1 | holds | none |
| 1.2 Checks | O(ϖ, ϖ) + ϖ³O²; O ⊕ ϖO, d = 2; subgroups of (ℤ/16)², (ℤ/8)², ℤ/16; ℤ-lattices at p | ϖO ⊕ ϖ³O in the basis (1,1), (0,1): −4; −1/2; 16+24+20+14+9 = 83, 8+12+10+7 = 37, 5; val(p^s ℤ^ι) = −s·#ι by length | hold | none |
| 1.3(c), (d), (e) | S = ϖ²O, φ = 0, T = ϖO; points; X = ϖ²O, s = 1, 3 | O against ϖO; both sides {x ∈ B_φ ∩ X : gx ∈ Y}; −1 = −2 − (−1), 0 = −2 − (−2) | hold | none |
| 1.4 | h = diag(ϖ, 1) on O² | h(o) = ϖO ⊕ O, val −1/2 | not a symmetry | none |
| 2.1(a), (b), (d), (e) | modular law; s = 2, n = 3, φ = 4, 1, 9; X = ϖ⁻¹O, n = 1; n = 0 | two forms agree; B_2, B_0, B_3; 0 against 1; empty sum = val B_0 = 0 | hold | none |
| 2.1(f) | general; k = 0, m = 1, s = n = 1, X = B_2 | Y ⊔ B_(s+n) = win_(k,s+n)(X), then B_0 ⊓ B_(−s) = B_0; B_0 against B_1 | s + n ≤ m needed | none |
| 2.1 Check, saturation | X = O(ϖ, ϖ) + ϖ³O², (s, n) = (1, 2) | O(1, 1) + ϖ²O², −2 = −4 − (−2) | holds | none |
| 2.2(a)–(d) | (P6); chain rule on O², E = ϖO, D = ϖ²O; X ≤ X′ | 3 = 1 + 2; difference = val X′ − val X − (val of solutions′ − val of solutions) ∈ [0, val X′ − val X] | hold | none |
| 3.1(a), (b), (c) | D_q D_(q′); balls; constant B_0; ray | win_(k,n)(win_(k′,k+n+l)) with k + n ≤ k + n + l; B_(min(n+l, n)) = B_n; B_(min(0, n)) = B_0; val A_n = Σ_(j<n) val A_1 | hold | none |
| 3.1, 3.3 Checks | images ϖ^(min(a,n))O and solutions ϖ^(max(n−a,0))O under D_(k,l); X = (O(ϖ, ϖ) + ϖ^n O²)_n | depth min(max(0, min(a, k+n+l) − k), n) ≤ min(a, n), = 0 for k ≥ a; depth min(n+l−a, n) ≥ n − a, = n for l ≥ a; D_q X_n = O(1,1) + ϖ^n O² for k ≥ 1 | enlarge, shrink, limits as stated | none |
| 3.2 | X^(j) = (ϖ^j O)_n | val −j, no limit | lower bound needed | none |
| 3.3(b) | both directions | X ≤ lim X, lim X′ ≤ X′; closed relation d(tS + T, T) = 0 | holds | none |
| 3.4(a), (b), (c) | X_n = B_(2n); I, P | rate −2·#ι against −#ι, increment −#ι against −2·#ι; val(D_(k,k)I)_1 = val I_(k+1) − val I_k, the same for P | hypothesis needed; (c) holds | none |
| 4.1 | (P3), (P6), strictness, ranks of ⊥, ⊤; ι = ∅ | via 3.3(b) with a ray as second sequence; divide (P6) at depth m by m; val A′_n ≤ val A_n; 0 and #ι; one ray of rank 0 | holds | none |
| 4.1 Checks | K(1,0), K(1,ϖ) at depth 1; K(1,0), K(1,ϖ⁵) at depth 7 | −1 against 0; ϖ²O ⊕ ϖ⁷O, −9 against −14 | hold | none |
| 4.2 | t = (1 −1), (1 0) on the ray of K(1,1) | 0, dim 0; m, dim 1 | holds | none |
| 4.3 | π¹ on a ray, ι ≠ ∅ | (π¹A)_0 = B_1 ≠ B_0 | not a ray | none |
| 5.1(a), (b) | (I2) with ⊥, ⊤; 7.1(a) at depth n | lat(⊥, n) = B_n, lat(⊤, n) = B_0; t·lat(S,n) + B_n ≤ lat(tS, n) | hold | none |
| 5.2(a)–(d) | n = 0; t = 1; t = 0; (r, s, m) = (n + k, n, k) in 3.4(b) | tB_0 + B_0 = B_0; 0; lat(⊥, n) = B_n = 0·lat + B_n; i_(n+k) − i_k = val(Y_(n+k) ⊔ B_n) − val Z_n ≥ 0 | hold | none |
| 5.2 Checks | (ϖ^a); unit; diag(ϖ, ϖ²); rows (ϖ, ϖ), (0, ϖ) | min(a, n); 0; 0, 2, 3, 3; tO² = ϖO², 2·min(1, n) | hold | none |
| 5.3(a) | t = (ϖ²), u = (1), n = 1, D = ϖ³O | 3 − 1 = 2 > i_1 = 1 | B_n ≤ D needed | none |
| 5.3(b) | t = (c), v(c) = m, u = (1), D = B_n; ρ = ∅ | n + k − max(n + k − m, n) = min(m, k) ∈ [min(m, k), min(m, n + k)]; middle term i_(n+k) | holds | none |
| 5.4(a), (b) | a = b = 1, n = 1; kernel forms | 1 ≤ 1 ≤ 2; lat(S,n) ∩ t⁻¹B_n ∩ u⁻¹B_n ⊇ lat(S ∩ ker t, n) ∩ u⁻¹B_n | hold | none |
| 6.1(a), (b), (c) | W a line; α ∈ ℤ_p ∖ ℚ over ℤ_(p); h the swap | val Ψ(W)_1 = dim W/d − #ι; no rational line, the line of (0, 1) differs at depth 1; val kept | hold | none |
| 6.2 | Ã = ⋂ A_n; (ϖ⁻¹) on the constant ray | Ã + ϖ^n o^ι = A_n, Ã saturated in o^ι; O ↦ ϖ⁻¹O | holds | none |
| 6.3, 6.4 | length under Ô ⊗; d = 2, K̂(1, 0); ι = ∅ | factor length(Ô/𝔪_O Ô) = 1; rank 1/2; one ray, one subspace | hold | none |
| 6.5(a), (b), (c) | (I1), (I2); t = (a); diag(2, 4); rows (2, 2), (0, 2); ℤ[x] with x ↦ 0 | t(F·S) ⊆ F·T, dim_F(F·S) = dim_K S; Λ(tS) ∩ (tΛ(S) + ϖ^n R^(dκ)) = tΛ(S) + ϖ^n Λ(tS), min(v(a), n); index 3; 2ℤ₂², index 2; all i_n = 0 | hold | none |
| `exists_isIntegralStructure_saturatedLattice`, last clause | tΛ(S) ≤ Λ(tS), not full in (F^d)^κ | `Submodule.lengthIndex` is defined for all submodules; for B ≤ A it is the length of A/B, finite here | true as typed | none |
| `exists_isDimensionModule_rays` | the instance arguments of e; universe of C | `Fintype` and `DecidableEq` are subsingletons, so the rays do not depend on them; rays of P lie in the universe of its objects | true as typed | none |

## The declarations of `Suggested.lean`

The file has no `variable` or `include` line: every binder is in the declaration's own signature, so no declaration can lose a section binder. I compared the 36 declarations with their elaborated types as supplied with the review and with their README statements; I ran no Lean.

| declaration | section | instance context | against the README |
|---|---|---|---|
| `matrixAct`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `.objDist`, `.IsComplete`, `.IsStrict`, `.IsLeastObject`, `.IsGreatestObject`, `.IsDimensionModule`, `.IsBox` | DMDS, restated | `[CommRing R]`, finite arities | bodies identical to those of the supplier's companion file at its head (compared mechanically, whitespace normalised, this round) |
| `CalculusData.IsExactMap` | DMDS 7.3 | two calculi over one ring | the two conditions of 7.3; the supplier's file declares no such predicate |
| `CalculusData.IsLatticeSystemAtPlace`, `.IsBallFamily` | 1.1, Conventions | strict, o and π as parameters | (A1), (A3) with π⁰ and π^(s+s′), (A4), (A5) on every box; B φ ι the box of π^φ o |
| `CalculusData.window`, `.condCount` | 2.1, 2.2 | | (B_0 ⊓ π^(−s)X) ⊔ B_n; val(uX + D) − val D |
| `CalculusData.shiftDepth`, `.IsDepthRay`, `.IsLimitRayOf` | 3.1, 3.3 | | win_(k,n)(X_(k+n+l)); fixed by all shifts; limit for d, depth by depth, over ℕ × ℕ |
| `…exists_isLimitRayOf`, `…forall_mem_homSet_iff_of_isLimitRayOf` | 3.3(a), (b) | hP, hB | as stated |
| `…exists_isDimensionModule_rays`, `…tendsto_condCount_div` | 4.1, 4.2 | hP, hB | existence form with hom, both operations as limit rays, value val A_1 + #ι; limit val L_1 + #κ |
| `CalculusData.IsIntegralStructure`, `.truncIndex` | 5.1, 5.2 | `[Algebra O K] [Algebra O R]` | rays, (I1), (I2); i_n with a least Z |
| `…truncIndex_nonneg_monotone`, `…condCount_sub_le_truncIndex`, `…truncIndex_le_condCount_kernel` | 5.2, 5.3 | hM, hP, hB, hlat, hZ | 5.2(a), (d); 5.3(a); 5.3(b) with φ : ρ → ℕ, φ j ≤ n |
| `fullLatticeCalculus`, `fullLatticeShift`, `fullLatticeBall`, `isLatticeSystemAtPlace_fullLatticeCalculus` | 1.2 | Noetherian domain for the definitions; discrete valuation ring, `[Nontrivial V]`, o full, ϖ a uniformiser for the theorem | as 1.2(a) |
| `completionSubspace`, `bijOn_completionSubspace` | 6.4 | valuative relation with a discrete valuation ring as valuation ring, base change f | bijection, criterion on matrices, rank, Φ∘Ψ |
| `normalisedFieldCalculus`, `saturatedLattice`, `exists_isIntegralStructure_saturatedLattice` | 6.5 | discrete valuation ring R, fraction field F, towers O → K → F and O → R → F, `[NeZero d]` | 6.5(a), (b) |

Headline theorems of the README (the three bullets of its Summary and the list in its Conventions): limit rays (3.3); the module of rays (4.1) with dimension as a growth rate (4.2); the truncated index (5.2) with the conditions on images and kernels (5.3); the lattice system of a discrete valuation ring (1.2), its rays (6.4) and the saturated integral structure (6.5). Each is stated, none through a stand-in, and the module docstring names each. No declaration follows from the library in one step, restates a definition as a theorem or mirrors a Check: nothing is padding. The one same-name lead, Mathlib's `IsComplete` (completeness of a set in a uniform space), is another notion in another namespace.

## Verified sound

- Declarations read: 36 of 36, every line of `Suggested.lean`; ten restated definitions compared mechanically with the supplier's companion file: identical.
- Targets read: 22 sections of 6 layers, every line of the README; every identity and route recomputed, as in the table above.
- Checks tested: 55 Check bullets, each evaluated against the formulas of its section; none false, none vacuous.
- Locators verified: 22 of 22 locator paragraphs against the four LSABC26 files at commit 6b1a33c; the hypotheses of the source's statements (a place module over any commutative ring; rays; `HasFiniteIndex` for its real index) are those of the README or weaker here, and the remarks "this roadmap's" (1.1(b), 1.2, 2.2(a), 3.2, 3.3(c), 5.2, 5.4, Layer 6) agree with what the source does and does not state.
- Sibling citations checked: 64 rows above, and 5 further citations of the scope section.
- Library declarations checked at the pins: 23 of Mathlib and 21 of Tau Ceti, each found in the file the contracts name (`Submodule.FG.of_le` in `RingTheory/Noetherian/Basic.lean`, `IsBaseChange.finitePow` in `RingTheory/TensorProduct/IsBaseChangePi.lean`); the statements of `Submodule.lengthIndex`, `lengthIndex_of_le`, `lengthIndex_mono_left`, `lengthIndex_smul_right_self`, `lengthIndex_map_right_self_eq_log_ordFrac_det`, `lengthIndex_baseChange` and `comap_span_image_completion` were opened and cover the use.
- Ownership: searched main and the open roadmap pull requests for lattice systems at a place, the module of rays, depth shifts, limit rays, numbers of conditions and the truncated index. Only LogVolumesOfLabelledMatricesAndTheirModelsPartII uses them, as a consumer later in the merge order that cites this roadmap; "truncated index" in EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems is another object, as the scope says. No declaration carries the fully qualified name of a declaration of another roadmap.
- Source reuse: no declaration name, field name or statement line of `Suggested.lean` occurs in any of the 139 cached files of LSABC26.
- Policy: no `lemma`, no `set_option`, no sorry'd data, no pull-request number or process narrative, no gap; every section has a locator paragraph and a needs line.

## Not verifiable

- That `Suggested.lean` elaborates: I ran no Lean and relied on the elaborated types supplied with the review; the file is unchanged since round 1.
- Whether the Alpöge et al. release carries place modules, rays and the index under other names: a search of its cached files for the names of LSABC26 found none, and I did not read that release in full.

## Source issues

- none

## For the human reviewers

- Scope: all 22 locator paragraphs cite LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c), unrefereed; the maintainers' decision 1 names AndrewVSutherland/alpoge-anon-claude, whose cached files contain none of these notions by name. Whether it covers this rewriting is yours.
- Scope, personal mathematics: the source's authors are L. Sernau and L. Alpöge et al., with Claude; the package's git author is CBirkbeck; no name matches.
- Licence: `sources.toml` records LSABC26 as Apache-2.0. `Suggested.lean` shares no name or line with it, but `window`, `shiftDepth`, `condCount` and `truncIndex` have the bodies of its `layer`, `depthShift`, `conditions` and `truncatedIndex` on another carrier.
- Licence: `sources.toml` records LSABC26 as `author-page`, from the repository of one of its authors; the manifest entry is the repository's README, and the four Lean files were read from the same repository and commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9511bb673e491b5545b137695257e15794e8aa44", "job": "RT-LatticeSystemsAtAPlaceAndIntegralStructures~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
