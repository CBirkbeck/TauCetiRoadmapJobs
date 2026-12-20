# Review of ContinuousRankLatticesAndFiltrationsPartIII (pull request #7443 at 941929c)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check of the seven layers was recomputed and holds, the twelve Lean statements agree with the README and none closes in one tactic, and every source locator, library name and supplier section resolves. There is one small correction, to the pull request's description, and no format note. Two points are left for the human reviewers: the unrefereed source that carries Layers 1 and 5–7, and the licence of the Lean development the statements follow.

## C01 — The description announces a list of results that is not there

The description's first paragraph of prose ends "For these the roadmap proves the following:" and the next paragraph is about the roadmap folder, so a reader is promised statements and gets none. Either delete that sentence, or follow it with the four headline statements of the README's overview (metric lattices, completeness, closed sublattices and extension, outer parts). The rest of the description agrees with the head: the pull request adds the folder (three files), changes nothing outside it, and names ContinuousRankLatticesAndFiltrations as its one open supplier.

## Verified sound

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, at its open head | yes | §1.1 conditions (i)–(iv); §1.3(c) completeness of rd |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(b) value of a directed join; §1.3(d) complete lattice |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | definition; §1.3(d); §1.3(e) is the interval case |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition of a continuous rank lattice |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(d) states `b ⊔ ⨅ a_i = ⨅ (b ⊔ a_i)` for codirected families |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 sorting inequality, (a)–(c) | subsets of {1,2}; ℝ at (0,2,1,1); Boolean lattice with d(b,⊤)=ε; pentagon | p>1: 0+2^p > 2; p<1: 2 > 2^p; p=0: both sides 2, (a) gives 1 > ε; rd(a,c)=0, c ≰ a | Checks true; p>0 and metric needed | none |
| 1.2 completeness (headline) | atoms a_n with d=abs(1/n−1/m); route constants | sorting fails 2 > abs(1/n−1/m)^p; d(j(n,k),j(n,k+1)) < 2^(−n−k−1); d(J_n,J_(n+1)) ≤ 2^(1−n) | true; route sound | none |
| 2.1 relative ranks | pentagon 0,1,1,1,2; three lines of K²; [0,1] | (V1) 2+0=1+1; rel(c,a)=0; (a) 0 < 1; (f) 1 ≤ 2, and 2 = 2 for K²; rel(0.7,0.3)=0.4 | (a)–(h) rederived from (V1),(V2) | none |
| 2.2 rank pseudometric | K² lines for (c), (d), (g); [0,1] dual k=1 | (c) 1+1=2, c=ℓ₃: 4≠2; (d) 0→2, without hypothesis 2→0; (g) val equal, rd=2; dual rel 0.4 | true; (c) needs only (V1) | none |
| 2.3 vanishing at ⊥ | three lines; chain with val(0)=−1 | 2 < 3; (c) 1 ≤ 0+1; (b) fails −1 > −2 | true; val(⊥)=0 needed | none |
| 3.1 metric iff strictly increasing | chain 0,1/2,2,3; decreasing val on 0<1; 𝔽₂²; empty L | rd(1,3)=5/2; rd(0,1)=−1; lines at distance 2, not distributive | both directions true | none |
| 3.2 modularity | pentagon; subgroups of ℤ with Σ 2^(−p)·2^(−v_p) | u⊔y=v⊔y=x⊔y, u⊓y=v⊓y=y⊓z; (V1) forces val(a)=val(c); gcd/lcm give min/max of v_p | true | none |
| 3.3 separation quotient | pentagon; K²; constant val; empty L | classes {0},{a,c},{b},{1}, values 0,1,1,2; L̄=L; L̄ a point; L̄ empty | true; Lean binder `TopologicalLattice` restricts nothing | none |
| 4.1 real-valued iff complete | ℚ∩[0,1]; chain 2ⁿℤ; dual with val(⊤)−val and −val; 𝔽₂³ | (iii) fails at 1/√2; rd=(2^(−n)−2^(−m))/4, val → Σ_(p odd) 2^(−p) > 0; −val gives val(⊥)=−val(⊤) | both directions true | none |
| 4.2 monotone nets | ℚ∩[0,1], x²<1/2; ℕ with val(n)=n; [0,t], t<1/2 | no limit; no limit, distances ≥ 1; limit [0,1/2] at 1/2−t | true; completeness and bound needed | none |
| 4.3 joins of families | singletons in [0,1]; three lines; empty family | join ⊥ though union is [0,1]; 2 < 3; ⊥, 0 ≤ C | true | none |
| 5.1 closed sets | (1/3,2/3] in [0,1]; {ℓ₁,ℓ₂} in K² | meet 1/3 outside; meet 0 outside a closed set | true; both hypotheses needed | none |
| 5.2 minimal elements | (1/3,2/3]; classes with val ≥ 1/2 | none minimal; minimal = value 1/2, only maximal ⊤ | true | none |
| 5.3 closed sublattices (headline) | ℚ∩[0,1]; classes of [0,q]; {ℓ₁}; S containing ⊥,⊤ | not closed, fails; closure ≅ [0,1]; val−val(ℓ₁)=0, val alone gives 1 at the least element | true; Lean `∃ BoundedOrder S` is the only one possible | none |
| 6.1 val-preserving maps | 𝔽₂² collapse of lines; chains of total ranks (3,3),(3,2),(2,3); [0,1]→[0,2] | f(ℓ₂⊔ℓ₃)=𝔽₂² ≠ ℓ₁; exists only for (3,3); f(⊤)=1≠2 | true | none |
| 6.2 extension (headline) | [0,1)⊂[0,1] into [0,2]; S={0,K²}; reflection on interval classes | extension sends 1 to 1≠2; two extensions; unique [A]↦[1−A] | true; total-rank hypothesis and density needed | none |
| 7.1 outer parts, union law | finite L; Lebesgue example with U=ℚ, {x}, [0,1], ∅ | P=⨆g(x); val P_e(U)=λ(U∩[0,1]); P_e(ℚ)=⊥ not admissible; P_e({x})=⊥, P_e([0,1])=⊤; P_e(∅)=⊥ | true; (d) finite unions only | none |
| 7.2 Lebesgue bound (headline) | c=0 with λ(U)=∞; U=[2,3]; frac(1/t) family; e≡⊤ with ℓ_k=1; radii | 0·∞=0 and P=⊥; 0 ≤ 1; P_e({x})=⊤ > 0; 1 > 0; cℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ cℓ_k < 2Mr | true; (M) and ℓ_k→0 needed; `u < v` in (M),(S) suffices | none |

- Source locators checked against the text: 18 LSABC26 source lines (about 45 named declarations in Basic.lean, Closure.lean, OuterMeasure.lean, and the two RealFiltration files of the consumer note), all found with the stated hypotheses (natural exponents, metric lattices, `⊥ ⊤ ∈ s`, `g` on all of L, `U ∩ [0,1]`); Loc10 Definition 3 and Lemma 4 (LSABC26 lines 74–113, 152–181, 196–266 of Basic.lean's extraction; Loc10 lines 129–151).
- Library declarations opened at the pins: 40 Mathlib names and 7 Tau Ceti names of the supplier contracts, each in the file the README gives (`zorn_ge_nonempty₀` and `Maximal` are the `to_dual` forms in those files); `Besicovitch.exists_closedBall_covering_tsum_measure_le` takes any set `s`.
- Cross-roadmap citations resolved: ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3(b)–(e), 1.4(b), 3.4; ContinuousRankLatticesAndFiltrationsPartII §§8.2, 10.2; VonNeumannAlgebras V5.LatticeFinite. The three restated definitions have the bodies of the supplier's Lean file.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder. `core = true` with topic `math.RA` is right.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; no `variable` line, so no binder can be lost, and the 20 elaborated types were compared with the README. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`): 12 of 12 stay open.
- Headlines: all of 1.2, 2.2(b),(e), 3.1–3.3, 4.1, 4.2(a), 5.3, 6.2, 7.1(d), 7.2 are stated; none is declared not statable.
- Downstream use: 6.2 extension, 6 clauses: continuous rank lattices → ContinuousRankLatticesAndFiltrations §1.1; rank metric → 2.2(b), 3.1; dense sublattice → Mathlib `Sublattice`, `Dense`; val-preserving → 6.1; total rank → hypothesis; uniqueness → 6.1(c).
- Downstream use: 7.2 bound, 5 clauses: complete-lattice structure → ContinuousRankLatticesAndFiltrations §1.3(d); outer part → 7.1; (M), (S) → hypotheses; Lebesgue outer measure → Mathlib `MeasureTheory.volume`; subadditivity → 4.3. Downstream use: 1.2 at p = 2 for filtrations, 3 clauses: criterion → 1.2; the lattice of filtrations and its exponent-2 inequality → the consumer, as the README's consumer section says.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, VonNeumannAlgebras; the maps with val′∘f = val and f(⊤) = ⊤ are used in the first two (§3.4, §8.2) and the class and its facts are owned here; modularity of projection lattices stays with VonNeumannAlgebras; nothing else shared. No other open roadmap or pinned library file states the sorting inequality, isotone or positive valuations, or outer parts. ContinuousRankLatticesAndFiltrationsPartIV is a board design with no README yet and was not read.

Source independence: 9 passages compared with 2 sources, none shared; largest share LSABC26, 22 of 29 locators; contents compared with LSABC26 (three files): independent — seven layers grouped by hypothesis (pseudometric, isotone, positive, complete, closed sets, maps, outer parts) against three files, with 2.3, 4.3 and 6.1 moved and 3.3, 4.1 new; the order is forced by the Needs lines 1.1 → 2.2 → 3.1 → 4.1 → 5.3 → 6.2 and 4.3 → 7.2.

Research link: Layers 2–4 are Birkhoff's metric lattices and von Neumann's continuous geometries (Loc10, Definition 3 and Lemma 4, crediting Birkhoff's Lattice Theory); Layers 1 and 5–7 are the lattice lemmas the Lean development LSABC26 (Sernau, after Alpöge et al., 2026) uses for filtrations and subbundles. Rests on the README's sources.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: Layers 1 and 5–7 are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: lattice theory. Loc10 is arXiv 1005.5155v1, no journal. Sernau, Alpöge et al., Lochmann: none is the author of the pull request.

## Not verifiable

- Birkhoff, Lattice Theory, ch. X, which Loc10 and LSABC26 name as the classical source: not cited by the README and no legal copy read.
- Ownership against ContinuousRankLatticesAndFiltrationsPartIV: a design on the board without a README.

## Source issues

- none

## For the human reviewers

- Scope: 1.1, 1.2, 5.3, 6.2, 7.1 and 7.2 are located only in LSABC26, an unrefereed Lean repository; the uniqueness in 6.2, the general rate in 7.2 and sections 3.3 and 4.1 are the roadmap's own formulations.
- Licence: the Lean statements follow lsernau/abc-lean, src/Lib/ValuedLattice (Basic.lean, Closure.lean, OuterMeasure.lean), with other names and binders; its NOTICE says Apache 2.0, its README "Copyright 2026 Anthropic PBC".
