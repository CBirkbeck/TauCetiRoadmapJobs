<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40822#issuecomment-7904519684 -->
Red team round 1 pass b (claude) of fac1e11

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is mathematics (lattices over discrete valuation rings, number theory), and the lowest rung sits directly on Tau Ceti's length index; but the published-mathematics test fails: every headline (rays, the module of rays, integral structures, the index) is carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c, machine-written and unrefereed by its own README; no refereed source found in the README. The maintainers' decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude, not this rewriting, so I did not apply it.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 31 passages compared with 1 source (the 22 locator paragraphs with their 91 compound declaration names, and 9 further passages: the glosses of 2.1 and 3.1, the Checks "A window saturates", "A congruence on the line", "Images and solutions of ϖ^a", "The unit of the log volume", "(b) on a line", the route of (P6) in 4.1 and the statement of 3.3(b), against the four LSABC26 files read in full); none shared beyond formulas, declaration names and two runs of under a dozen words (C02); largest share LSABC26, 22 of 22 locator paragraphs; contents compared with LSABC26's folder src/New/Foundations/Place and the reading order its Basic.lean gives: independent as a whole (Layers 1 and 2 divide Basic.lean in another order and add 1.2; Layer 6 and 3.2 for directed preorders have no counterpart; Reduction.lean and Pairing.lean are excluded), with Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in an order forced by the needs of 3.1 (on 2.1), 4.1 (on 3.1–3.4) and 5.1 (on 4.1).

**Research link:** the source uses these objects as the finite places of its Arakelov theory: its step 3 (Gaussian model) and step 4 (adelic model, where the index is the term of a prime in a slope inequality), in the Lean proofs credited to Alpöge et al. and rewritten by Sernau (2026, unrefereed). The line rests on the module docstrings of LSABC26, not on the README, which names no published result.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline and central notion rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release itself. No finding (P1 or P2) survived the pass. I read every line of `README.md` and `Suggested.lean`, recomputed every Check and every identity of the 22 sections, opened every cited supplier section at its head and every cited library declaration at the pins, and read the four cited source files in full. There are four small corrections and one format note, none blocking.

Source independence: 31 passages compared with 1 source (the 22 locator paragraphs with their 91 compound declaration names, and 9 further passages: the glosses of 2.1 and 3.1, the Checks "A window saturates", "A congruence on the line", "Images and solutions of ϖ^a", "The unit of the log volume", "(b) on a line", the route of (P6) in 4.1 and the statement of 3.3(b), against the four LSABC26 files read in full); none shared beyond formulas, declaration names and two runs of under a dozen words (C02); largest share LSABC26, 22 of 22 locator paragraphs; contents compared with LSABC26's folder src/New/Foundations/Place and the reading order its Basic.lean gives: independent as a whole (Layers 1 and 2 divide Basic.lean in another order and add 1.2; Layer 6 and 3.2 for directed preorders have no counterpart; Reduction.lean and Pairing.lean are excluded), with Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in an order forced by the needs of 3.1 (on 2.1), 4.1 (on 3.1–3.4) and 5.1 (on 4.1).

Research link: the source uses these objects as the finite places of its Arakelov theory: its step 3 (Gaussian model) and step 4 (adelic model, where the index is the term of a prime in a slope inequality), in the Lean proofs credited to Alpöge et al. and rewritten by Sernau (2026, unrefereed). The line rests on the module docstrings of LSABC26, not on the README, which names no published result.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (lattices over discrete valuation rings, number theory), and the lowest rung sits directly on Tau Ceti's length index; but the published-mathematics test fails: every headline (rays, the module of rays, integral structures, the index) is carried only by LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c, machine-written and unrefereed by its own README; no refereed source found in the README. The maintainers' decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude, not this rewriting, so I did not apply it.

## C01 — The route of 6.3 applies Tau Ceti's descent of full lattices to V^ι → V̂^ι without citing why that map is a base change

The four Tau Ceti lemmas cited for the bijection in 6.3 (line 565) are stated for one K-linear map f : V → W with `IsBaseChange (Completion K) f`. The section uses them in every arity, that is for the coordinatewise map V^ι → W^ι (the `LinearMap.compLeft` that the Mathlib contracts name for 6.4, line 683), and the companion Lean statement `bijOn_completionSubspace` does the same. That this map is again a base change is not cited anywhere, so an implementer following the route meets an uncited step. The pinned Mathlib has it: `IsBaseChange.finitePow` in `RingTheory/TensorProduct/IsBaseChangePi.lean` states exactly `IsBaseChange S (f.compLeft ι)` for a finite ι. Add it to the first bullet of the route of 6.3, to the *Needs:* line of 6.3, and to the contract line that already names `LinearMap.compLeft`.

## C02 — Two short sentences still stand close to docstrings of the source

Neither reaches the length at which a sentence counts as taken over (both are under a dozen words, with formulas in between), so this is no finding; I record them because the glosses around them were rewritten once already and these two were left.

- In the Check "The unit of the log volume" of 1.1 (line 69), "the unit in which o/πo has length one" is the phrase of the docstring of the place-module structure (LSABC26, Basic.lean extraction, line 99; nine consecutive tokens). It could read: "(A5) normalises val so that the quotient o/π¹o counts as length 1."
- In the Check "A congruence on the line" of 2.2 (line 218), the clause after the colon repeats the example in the docstring of the number of conditions (LSABC26, Basic.lean extraction, line 57) with the symbols exchanged. The formula before the colon already says it; the clause could go, or read: "so the solutions of a·x ∈ ϖ^e·O in O have log volume min(v(a), e) − e".

## C03 — The consumer line names the sections its consumer uses, and the list is not the one that consumer cites

In "Downstream consumers" (line 637) the consumer is called "a second part of LogVolumesOfLabelledMatricesAndTheirModels" and is said to use "1.1, 1.3, 1.4, Layer 2, 3.1, 3.3, 3.4 and Layer 4". That roadmap exists under its own name, LogVolumesOfLabelledMatricesAndTheirModelsPartII (it is in the merge order after this one, and its design is on the board at `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/design/README.md`), and its Dependencies paragraphs also cite §1.2, §3.2 and Layer 5 of this roadmap. A reader of this line is told that 1.2, 3.2 and Layer 5 have no consumer. Name the roadmap, and either give the list it cites or drop the list. The same name belongs in the second bullet of "Outside this roadmap" (line 660).

## C04 — Two planned roadmaps are written as if they existed

"Outside this roadmap" (lines 659–660) says that the reduction modulo π^n and the local height pairing "are the subject of a second part of this roadmap", and that the adelic model "is the subject of a later roadmap". Neither is on main, an open pull request, or a package on the board (the merge order and the board's packages have no second part of this roadmap and no roadmap of that adelic model). Say that they are outside this roadmap and planned; for the first, the README can add that it would rest on 4.1 and 5.2 here and on nothing that lacks an owner.

## N01 — In the Check "Length, not cardinality" of 1.2 (line 100) the lattices are listed as B_1, B_0 and the lines, and their log volumes as −2, −1 and 0; the lines have −1 and B_0 has 0. Listing B_1, the lines, B_0 would match.

## Supplier citations

DMDS = DimensionModulesAndDefinableSubspaces (head of its open pull request), CRLF3 = ContinuousRankLatticesAndFiltrationsPartIII, LSRSP = LatticeSystemsWithRealScalingAndPlaces, CRLF = ContinuousRankLatticesAndFiltrations (heads of their open pull requests). Every row was opened.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DMDS 1.2 | yes | yes | completeness in every arity, the distance d |
| 1.1 | DMDS 2.1 | yes | yes | strict calculi; its Check on lattice systems, used in the last Check |
| 1.1 | DMDS 3.2 | yes | yes | powers and their uniqueness (3.2(a), (c)) |
| 1.1 | DMDS 7.1 | yes | yes | 7.1(b): lax maps commute with products |
| 1.1 | DMDS 7.3 | yes | yes | exact maps; (a) lax, (b) injective isometries commuting with ⊔, ⊓ |
| 1.1 (Check) | DMDS 2.4 | yes | yes | its Check: one object per arity over the zero ring |
| 1.1 (Check) | DMDS 4.1 | yes | yes | 4.1(e): real-valued lattice ⇔ complete in the arity |
| 1.1 (Check) | LSRSP 3.1 | yes | yes | (L5)–(L7): shifts, o^ι ⊆ shift_s(o^ι), commuting with preimages |
| 1.1 (Check) | LSRSP 3.2 | yes | yes | (a) differences of ind; (b) ind(shift_s A) = ind A + s·card ι, bounded monotone sequences; its Check ind(shift_s o) = s |
| 1.1 (Check) | LSRSP 3.3 | yes | yes | (c): shift_s(A^ι) = (shift_s A)^ι |
| 1.1 (Check) | CRLF 1.1 | yes | yes | real-valued lattices, conditions (i)–(iv) |
| 1.2 | DMDS 2.1 | yes | yes | strictness |
| 1.2 | DMDS 4.1 | yes | yes | 4.1(c): d is a metric |
| 1.3 | DMDS 1.1 | yes | yes | 1.1(c): hom grows as the source shrinks |
| 1.3 | DMDS 2.4 | yes | yes | identities by points, (b), (d), (e) |
| 1.3 | DMDS 3.2 | yes | yes | 3.2(d): monotone boxes, box over ι ⊔ κ, every matrix in hom(U^ι, U^κ) |
| 1.3 | DMDS 4.1 | yes | yes | 4.1(a): val modular |
| 1.4 | DMDS 7.1 | yes | yes | 7.1(b) |
| 1.4 | DMDS 7.3 | yes | yes | 7.3(a), (c): the monoid of exact maps |
| 2.1 | DMDS 1.2 | yes | yes | 1.2(c): continuity of the operations |
| 2.1 | DMDS 3.1 | yes | yes | 3.1(a): modular lattice |
| 2.1 | DMDS 7.1 | yes | yes | 7.1(a), (c): the criterion and the two inclusions |
| 2.1 | DMDS 7.3 | yes | yes | 7.3(b) |
| 2.2 | DMDS 1.1 | yes | yes | (P6), 1.1(b), 1.1(d) |
| 2.2 | DMDS 2.1 | yes | yes | strictness |
| 2.2 | DMDS 2.4 | yes | yes | points |
| 2.2 | DMDS 3.2 | yes | yes | direct sums |
| 2.2 | DMDS 4.1 | yes | yes | rel of comparable subspaces, 4.1(b) |
| 3.1 | DMDS 4.1 | yes | yes | 4.1(c): uniqueness of limits |
| 3.2 | DMDS 4.1 | yes | yes | 4.1(c): metric lattice |
| 3.2 | CRLF3 4.2 | yes | yes | (a): monotone nets with bounded val converge to the lub or glb, no ⊥ or ⊤ assumed |
| 3.3 | DMDS 1.1 | yes | yes | 1.1(c) |
| 3.3 | DMDS 1.2 | yes | yes | 1.2(c) |
| 3.3 | DMDS 2.1 | yes | yes | strictness |
| 3.3 | DMDS 4.1 | yes | yes | 4.1(c) |
| 3.4 | DMDS 1.2 | yes | yes | 1.2(c): val continuous |
| 4.1 | DMDS 1.1 | yes | yes | (P0)–(P6) |
| 4.1 | DMDS 1.2 | yes | yes | completeness, continuity of val |
| 4.1 | DMDS 2.1 | yes | yes | strictness |
| 4.1 | DMDS 3.4 | yes | yes | images and kernels with ⊥ |
| 4.1 | DMDS 4.1 | yes | yes | 4.1(c) |
| 4.1 | DMDS 6.1 | yes | yes | (R1)–(R4) |
| 4.1 | DMDS 7.1 | yes | yes | lax maps, for A ↦ A_n |
| 4.1 | CRLF3 1.2 | yes | yes | completeness from monotone Cauchy sequences under a sorting inequality |
| 4.1 | CRLF3 2.2 | yes | yes | (e) sorting inequality of exponent 1, (g) convergence of comparable families |
| 4.3 | DMDS 7.3 | yes | yes | exact maps, 7.3(b), (c) |
| 5.1 | DMDS 3.4 | yes | yes | ⊥, images, kernels |
| 5.1 | DMDS 6.1 | yes | yes | dimension modules |
| 5.1 | DMDS 7.1 | yes | yes | 7.1(a) |
| 5.1 | DMDS 7.2 | yes | yes | reductions along σ : O → S, with M over an O-algebra; 7.2(a) |
| 5.1 | DMDS 7.3 | yes | yes | equivariance of a reduction |
| 5.1 | DMDS 7.4 | yes | yes | 7.4(a) with equal masses: r⊥ = ⊥, r⊤ = ⊤ |
| 5.2 | DMDS 3.4 | yes | yes | 3.4(c): 1A = A, 0A = ⊥ |
| 5.2 | DMDS 6.1 | yes | yes | 6.1(b): dim tA + dim(A ∩ ker t) = dim A |
| 5.3 | DMDS 3.2 | yes | yes | 3.2(d) |
| 5.4 | DMDS 3.4 | yes | yes | 3.4(c): s(tA) = (st)A, A ∩ ker [k; p] |
| 6.2 | DMDS 1.1 | yes | yes | 1.1(d): (P3), (P4) determine the operations |
| 6.2 | DMDS 2.1 | yes | yes | strictness |
| 6.3 | DMDS 1.1 | yes | yes | 1.1(d) |
| 6.4 | DMDS 7.3 | yes | yes | exact maps |
| 6.5 | DMDS 6.1 | yes | yes | its Check: the normalised field calculi of K^n are dimension modules |
| 6.5 | DMDS 7.3 | yes | yes | equivariance, exact maps |

The other sibling citations of the scope section were opened too: LSRSP Layers 9 and 12 and §12.1; RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b; ReductiveGroupsPartII RG2.2.4; "truncated index" in EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems; ArithmeticGaussianGeometriesPartII Layer 3 (ldef_r); ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3. Each exists and says what the README says of it.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a), val(π^s X) = val X − s·#ι | P(K, O): X = ϖ²O, s = 1, −1 | −3 = −2 − 1; −1 = −2 + 1 | holds | none |
| 1.1 Check, direction of π | ϖ⁻¹ convention | ϖ⁻¹O ⊄ O | (A4) excludes it | none |
| 1.1 Check, 2·val | val(ϖO) | −2 ≠ −1 | (A5) excludes it | none |
| 1.1 Check, c_ι | (P6) for arities ι, κ; arity one; arity two, s = 0 | both sides + c_ι + c_κ; −s + 0; 0 + 1 = 1 ≠ 0 | as stated | none |
| 1.1 Check, zero ring | one object per arity | val(π¹o) = −1 against val o = 0 | no system | none |
| 1.1 Check, real flows | π^s = shift_(−s) | ind(shift_(−s) o^ι) = −s·#ι; shift_(−1) o ⊆ o from o ⊆ shift_1 o | (A1)–(A5) hold | none |
| 1.1(b) | least ⊥ in ι ≠ ∅ | val ⊥ ≤ −s·#ι for all s | impossible | none |
| 1.2 (A5), Lean `value_eq_of_isBox` | box of ϖ^s·o over ι; ι = ∅; d = 2, s = 1, #ι = 1 | idx(ϖ^s o^ι, o^ι)/d = −s·d·#ι/d; 0; −2/2 = −1 | holds | none |
| 1.2 Checks, values | O(ϖ, ϖ) + ϖ³O²; O ⊕ ϖO with d = 2 | ϖO ⊕ ϖ³O in the basis (1,1), (0,1): −4; −1/2 | hold | none |
| 1.2 Check, counts | subgroups of ℤ/16, (ℤ/16)², (ℤ/8)² | 5; 16+24+20+14+9 = 83; 8+12+10+7 = 37 | hold | none |
| 1.2 Check, ℤ-lattices | val(p^s ℤ^ι); strictness; d ∈ ℤ | −s·#ι; length(A′/A) ≤ 0 ⇒ A = A′; complete | (A1)–(A5) hold | none |
| 1.2 Check, k[[x]] | lattices between B_1 and B_0 in arity two | B_1: −2, lines: −1, B_0: 0 | holds | N01 |
| 1.3(c) and its Check | S = ϖ²O, φ = 0, T = ϖO, g = (1) | left O, right ϖO | hypothesis needed | none |
| 1.3(d) | points x ∈ B_φ, gx ∈ B_φ | both sides {x ∈ B_φ ∩ X : gx ∈ Y} | holds | none |
| 1.3(e) and its Check | X = ϖ²O, s = 1, 3 | ϖO, −1 = −2 − (−1); O, 0 = −2 − (−2) | holds | none |
| 1.4 Check | h = diag(ϖ, 1), o = O² | h(o) = ϖO ⊕ O, val −1/2 | not a symmetry | none |
| 2.1(a) | modular law, B_n ≤ B_0 | (B_0 ⊓ π^(−s)X) ⊔ B_n = B_0 ⊓ (π^(−s)X ⊔ B_n) | holds | none |
| 2.1(b) and its Check | s = 2, n = 3, φ = 4, 1, 9 | B_2, B_0, B_3 | holds | none |
| 2.1(d), (e) | telescoping; X = ϖ⁻¹O, n = 1 | val(X ⊔ B_n) − val(X ⊔ B_0) = val X; 0 against 1 | holds; bounds needed | none |
| 2.1(f) and its Check | k = 0, m = 1, s = n = 1, X = B_2 | B_0 against B_1 | s + n ≤ m needed | none |
| 2.1 Check, saturation | X = O(ϖ, ϖ) + ϖ³O², (s, n) = (1, 2) | O(1, 1) + ϖ²O², −2 = −4 − (−2) | holds | none |
| 2.2(a), (d) | (P6); X ≤ X′ | cond = val X − val(X ∩ u⁻¹D); difference ≤ val X′ − val X | holds | none |
| 2.2 Checks | a·x on O modulo ϖ^e, a = 0, e < 0; chain rule on O² | e − min(v(a), e); 0; 0; 3 = 1 + 2 | hold | C02 (wording) |
| 3.1(a) | (D_q D_(q′) X)_n | win_(k,n)(win_(k′,k+n+l)(·)) = win_(k+k′,n)(·), as k + n ≤ k + n + l | holds | none |
| 3.1(b) | balls, constant B_0 | B_(min(max(0, n + l), n)) = B_n; B_(min(0, n)) = B_0 | rays | none |
| 3.1 Checks | v primitive; v = (ϖ, ϖ); images and solutions of ϖ^a; a = 2 | Ov ⊕ ϖ^n Ow; O(1,1) + ϖO² ≠ ϖO²; constant O for k ≥ a, balls for l ≥ a; 0, −1, −2, −2, −2 | hold | none |
| 3.2 and its Check | X^(j) = (ϖ^j O)_n | val −j, no limit | lower bound needed | none |
| 3.3(b), both directions | X ≤ lim X, lim X′ ≤ X′; closed relation | forward by monotony of hom, converse by the limit | holds | none |
| 3.3 Checks | images and solutions of ϖ^a; O(ϖ, ϖ) + ϖ^n O² | X ≤ D_q X, D_q P ≤ P for all q; limit O(1,1) + ϖ^n O² | hold | none |
| 3.4(a) and its Check | X_n = B_(2n) | D_q X = balls; rate −2·#ι against −#ι; increments −#ι against −2·#ι | hypothesis needed | none |
| 3.4(b), (c) | I, P for rays | I_m ⊔ B_n = t(A_m ⊔ B_n) + A′_n = I_n; val(P_r ⊔ B_s) = val P_r − val P_m; increments of val I and val P at (k, k) | hold | none |
| 4.1 (P6), strictness, (R3), (R4) | divide by m; ranks of balls and of B_0 | rank(tA + A′) + rank(A ∩ t⁻¹A′) = rank A + rank A′; 0 and #ι | hold | none |
| 4.1 Checks | line K(1,1); K(1,0) and K(1,ϖ); K(1,0) and K(1,ϖ⁵) at depth 7; ι = ∅ | rank 1; −1 against 0; ϖ²O ⊕ ϖ⁷O, −9 against −14; one ray | hold | none |
| 4.2 and its Check | t = (1 −1), (1 0) on the ray of K(1,1) | 0 and dim 0; m and dim 1 | holds | none |
| 4.3 Check | π¹ on a ray | (π¹A)_0 = B_1 ≠ B_0 | not a ray | none |
| 5.1(a) | (I2) with ⊥, ⊤ | rank L(⊥) ≥ 0, rank L(⊤) ≤ #ι, difference #ι | L(⊥) = balls, L(⊤) = B_0 | none |
| 5.1 Check, 5.2 Checks | t = (ϖ^a); unit; diag(ϖ, ϖ²); rows (ϖ, ϖ), (0, ϖ) | min(a, n); 0; 0, 2, 3, 3; 2·min(1, n) | hold | none |
| 5.2(b), (c), (d) | definitions, rank–nullity, 3.4(b) with (r, s, m) = (n + k, n, k) | n·dim tS − i_n; val Y_n − val Z_n; val(Y_(n+k) ⊔ B_n) − val Z_n | hold | none |
| 5.3(a) and its Check | t = (ϖ²), u = (1), n = 1, D = ϖ³O | 3 − 1 = 2 > i_1 = 1 | B_n ≤ D needed | none |
| 5.3(b) and its Check | t = (c), v(c) = m, u = (1), D = B_n | n + k − max(n + k − m, n) = min(m, k), between min(m, k) and min(m, n + k) | holds | none |
| 5.4(a), (b) | a = b = 1, n = 1; n ≥ a + b | 1 ≤ 1 ≤ 2; b ≤ a + b ≤ a + b | hold | none |
| 6.1(a), (b) and Checks | W a line; α ∈ ℤ_p ∖ ℚ over ℤ_(p) | val Ψ(W)_1 = dim W/d − #ι; no rational line, the line (0, 1) and v_p(β) < 0 differ at depth 1 | hold | none |
| 6.2 | Ã = ⋂ A_n; (ϖ⁻¹) on the constant ray | Ã + ϖ^n o^ι = A_n, Ã saturated; O ↦ ϖ⁻¹O | holds | none |
| 6.3 | length index under Ô ⊗ | factor length(Ô/𝔪_O Ô) = 1 | holds | C01 |
| 6.4 and Checks | d = 2, K̂(1, 0) in arity one | rank 1/2; ranks in (1/2)ℤ ∩ [0, #ι] | holds | none |
| 6.5(a) | (I1), (I2) | t(F·S) ⊆ F·T; dim_F(F·S)/d = dim_K S/d | holds | none |
| 6.5(b), (c) and Checks | t = (a); diag(2, 4); rows (2, 2), (0, 2); ℤ[x] with x ↦ 0 | min(v(a), n); min(1, n) + min(2, n), index 3; 2·min(1, n), index 2; all i_n = 0 | hold | none |
| `exists_isIntegralStructure_saturatedLattice`, last clause | Λ(tS) ⊇ t·Λ(S) not full in (F^d)^κ | `Submodule.lengthIndex` is defined for all submodules; for B ≤ A it is length(A/B), finite here | true as typed | none |

## Suggested.lean: declarations

The file has no `variable` or `include` line: every binder is in the declaration's own signature, so no declaration can lose a section binder. I compared each of the 36 declarations with its elaborated type as supplied with the review and with its README statement; I ran no Lean.

| declaration | section | instance context | against the README |
|---|---|---|---|
| `matrixAct`, `CalculusData` (5 fields), `CalculusData.IsSubmoduleCalculus`, `.objDist`, `.IsComplete`, `.IsStrict`, `.IsLeastObject`, `.IsGreatestObject`, `.IsDimensionModule`, `.IsBox` | DMDS, restated | `[CommRing R]`, finite arities | token for token the bodies of the supplier's companion file at its head (compared mechanically) |
| `CalculusData.IsExactMap` | DMDS 7.3 | two calculi over one ring | the two conditions of 7.3 |
| `CalculusData.IsLatticeSystemAtPlace` | 1.1 | strict, o and π as parameters | (A1), (A3) with π⁰ and π^(s+s′), (A4), (A5) on every box |
| `CalculusData.IsBallFamily` | Conventions | | B φ ι is the box of π^φ o |
| `CalculusData.window`, `.condCount` | 2.1, 2.2 | | (B_0 ⊓ π^(−s)X) ⊔ B_n; val(uX + D) − val D |
| `CalculusData.shiftDepth`, `.IsDepthRay`, `.IsLimitRayOf` | 3.1, 3.3 | | win_(k,n)(X_(k+n+l)); fixed by all shifts; limit for d depth by depth over ℕ × ℕ |
| `…exists_isLimitRayOf`, `…forall_mem_homSet_iff_of_isLimitRayOf` | 3.3(a), (b) | hP, hB | as 3.3(a), (b) |
| `…exists_isDimensionModule_rays` | 4.1 | hP, hB | calculus in the universe of the objects of P, bijection onto rays, hom, both operations as limit rays, value val A_1 + #ι |
| `…tendsto_condCount_div` | 4.2 | hP, hB, ray A | limit val L_1 + #κ for the limit ray L of n ↦ tA_n + B_n |
| `CalculusData.IsIntegralStructure`, `.truncIndex` | 5.1, 5.2 | `[Algebra O K] [Algebra O R]` | rays, (I1), (I2); the definition of i_n with a least Z |
| `…truncIndex_nonneg_monotone`, `…condCount_sub_le_truncIndex`, `…truncIndex_le_condCount_kernel` | 5.2, 5.3 | hM dimension module, hP, hB, hlat, hZ | as 5.2(a), (d), 5.3(a), (b); φ : ρ → ℕ with φ j ≤ n |
| `fullLatticeCalculus`, `fullLatticeShift`, `fullLatticeBall` | 1.2 | Noetherian domain, fraction field | real bodies; value idx(A, o^ι)/finrank |
| `isLatticeSystemAtPlace_fullLatticeCalculus` | 1.2(a) | DVR, `[Nontrivial V]`, o full, ϖ a uniformiser | as 1.2(a) |
| `completionSubspace`, `bijOn_completionSubspace` | 6.4 | valuative relation with DVR valuation ring, base change f | bijection, criterion on matrices, rank, Φ∘Ψ |
| `normalisedFieldCalculus`, `saturatedLattice`, `exists_isIntegralStructure_saturatedLattice` | 6.5 | DVR R, fraction field F, towers O → K → F and O → R → F, `[NeZero d]` | 6.5(a), (b) |

Headline theorems of the README (the three bullets of its Summary and the list of its Conventions): the module of rays (4.1) with dimension as a growth rate (4.2); the truncated index (5.2) with the conditions on images and kernels (5.3); the lattice system of a discrete valuation ring (1.2), its rays (6.4) and the saturated integral structure (6.5); with limit rays (3.3). Each is stated, and none through a stand-in. No declaration follows from the library in one step or mirrors a Check: nothing is padding.

## Gates

    depcheck: 57 roadmaps, 198 edges, 0 problem(s)
    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. The package adds no supplier section and declares no gap.

## Verified sound

- Declarations read: 36 of 36, every line of `Suggested.lean`. Ten restated definitions compared mechanically with the supplier's companion file: identical.
- Targets read: 22 sections of 6 layers, every line of the README; every identity and route recomputed as in the table above.
- Checks tested: 55 Check bullets, each evaluated against its section's formulas; none false, none vacuous.
- Locators verified: 22 of 22 locator paragraphs, with all 91 compound declaration names and the plain ones (ball, layer, symmetries, index and the like), against the four LSABC26 files read in full at commit 6b1a33c; the remarks "this roadmap's" (1.1(b), 2.2(a), 3.2, 3.3(c), 5.2, 5.4, Layer 6) agree with what the source does and does not state.
- Sibling citations checked: 62 rows above, and 8 further citations of the scope section.
- Library declarations checked at the pins: 25 of Mathlib and 21 of Tau Ceti, each in the file the contracts name; the statements of `Submodule.lengthIndex` (defined for all submodules of a module over any ring), `lengthIndex_smul_right_self`, `lengthIndex_baseChange`, the three descent lemmas, `Ring.ordFrac_irreducible`, `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, `Module.free_of_finite_type_torsion_free` and `Filter.Tendsto.cesaro` were opened and cover the use.
- Ownership: no roadmap on main, open pull request or board package states lattice systems at a place, depth shifts, the module of rays or this index; the nearest objects (the image defect of ArithmeticGaussianGeometriesPartII, the lattice systems of LSRSP) are on other carriers and the scope section says so. No declaration carries the fully qualified name of a declaration of another roadmap.
- Policy: no `lemma`, no `set_option`, no sorry'd data, no pull-request number or process narrative, no gap; every section has a locator paragraph and a *Needs:* line.

## Not verifiable

- That `Suggested.lean` elaborates: I ran no Lean; I relied on the elaborated types supplied with the review.
- Whether the Alpöge et al. release itself carries place modules, rays and the index: only the rewriting LSABC26 was read.

## Source issues

- none

## For the human reviewers

- Scope: all 22 locator paragraphs cite LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c), unrefereed and machine-written by its own README; the maintainers' decision 1 names the repository AndrewVSutherland/alpoge-anon-claude. Whether it covers this rewriting is yours to decide.
- Scope, personal mathematics: the source's authors are L. Sernau and L. Alpöge et al., with Claude; the package's git author is CBirkbeck; no name matches.
- Licence: the README of LSABC26 states Apache-2.0, copyright Anthropic PBC. `Suggested.lean` shares no declaration name with it, but `window`, `shiftDepth`, `condCount` and `truncIndex` have the bodies of its `layer`, `depthShift`, `conditions` and `truncatedIndex` (src/New/Foundations/Place) on another carrier.
- Licence: `sources.toml` records LSABC26 as `author-page`, from the repository of one of its authors; the cached text is the repository's README only, and the four Lean files were read from the same repository and commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fac1e11520a00190f8cb7c6e9b868366ffe19731", "job": "RT-LatticeSystemsAtAPlaceAndIntegralStructures~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
