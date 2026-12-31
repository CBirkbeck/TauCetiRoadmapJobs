# Review of ContinuousRankLatticesAndFiltrationsPartIII (pull request #7443 at 3044083)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the README and all 14 theorems of `Suggested.lean` were recomputed on instances, the new general forms included (the modular law on one interval in 3.2, closed sets in preorders and semilattices in 5.1 and 5.2, closures in 5.4), and the source and library locators were read at their places. There are two small corrections (a Tau Ceti declaration that this branch's pin does not have yet, and one sentence of the description) and one format note, none blocking. Left to a human: the unrefereed source that carries Layers 1 and 5–7, the roadmap's own generalisations, and the licence of the Lean development the statements follow.

## C01 — The Tau Ceti theorem that 3.2 cites, `StrictMono.isModularLattice`, is not in the Tau Ceti this branch pins

A reader who opens `TauCeti/Order/ModularLattice/Grade.lean` at the pin of this branch finds no such file, so the sentence of 3.2 "this case is Tau Ceti `StrictMono.isModularLattice`", its `*Needs:*` line, the Dependencies of Layer 3, the scope paragraph, the supplier contract and the docstring of `sup_inf_eq_of_strictMonoOn_Icc` cannot be checked there. The branch's `lake-manifest.json` pins Tau Ceti at `f98bd9c`, where `TauCeti/Order/ModularLattice/` holds only `Basic.lean` and `Crapo.lean` and no declaration of that name exists anywhere in the library. The roadmap repository's main branch pins `cfcbe3f`, and there the file and the theorem exist with the statement the README describes: `[Add M] [IsRightCancelAdd M] [Preorder M]`, `StrictMono f`, the identity `f (a ⊔ b) + f (a ⊓ b) = f a + f b`, conclusion `IsModularLattice L`.

Nothing in the text is wrong once the branch carries main's pin: merging main into the branch is the whole repair. The statement and route of 3.2 do not depend on the citation.

## C02 — The description says the completeness of filtrations in ContinuousRankLatticesAndFiltrations is "supported here"; that roadmap rests on nothing in this one

In the summary block that opens the description, under "Why Tau Ceti wants it": "Square-integrable filtrations carry a complete metric in ContinuousRankLatticesAndFiltrations, supported here by the sorting and completeness criteria and rank-preserving maps." A reader takes this roadmap to be a prerequisite of that theorem. ContinuousRankLatticesAndFiltrations §6.2 on main needs its own §§1.2, 1.3, 5.1 and 5.2 and two Mathlib lemmas, and its README never names this roadmap; it is this roadmap's supplier. The README here says only what a roadmap stating the lattice of filtrations "would use" (Downstream consumers).

A sentence the files support: "The sorting inequality and the completeness criterion of Layer 1 are the general forms that the L² distance of square-integrable filtrations satisfies with exponent 2 in the source development; ContinuousRankLatticesAndFiltrations itself does not depend on them."

## N01 — The `*Needs:*` line of 3.2 lists a consequence, not a prerequisite

`StrictMono.isModularLattice` is the special case of 3.2 for strict increase on all of L; neither the statement nor the route of 3.2 uses it, and the line is read item by item as what must exist first. The sentence in the statement already says "this case is"; the item could leave the `*Needs:*` line.

## Questions for the author

- Which result does this Part ultimately serve, and through which roadmaps? The Summary opens with what the roadmap builds, and Downstream consumers names only "the source development" and its filtrations and subbundles. I did not propose a sentence because the files of this folder name no end theorem.

## Verified sound

Previous review (of `10dd52d`): it had no finding, no small correction and no format note, so nothing is carried.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 sorting inequality, (a)–(c) | subsets of {1,2}; x=y=∅, x′={1}, y′={2}; x=∅, x′={1,2}, y=y′={1}; p=0 skewed Boolean lattice | 0+2^p vs 2 (fails p>1); 2 vs 2^p (fails p<1); p=0: 2 vs 2, (a) gives 1 > ε | Checks true; p>0 needed | none |
| 1.2 completeness | atoms a_n with d=abs(1/n−1/m); route constants | sorting at (a_n,a_n,a_n,a_m): 2 vs abs(1/n−1/m)^p; d(u_n,J_n) ≤ 2^(−n), d(J_n,J_(n+1)) ≤ 2^(1−n) | holds; inequality needed | none |
| 2.1 relative ranks (a)–(h) | [0,1]; pentagon 0,1,1,1,2; three lines in K² | rel(0.7,0.3)=0.4, rel(0.3,0.7)=0; rel(c,a)=0; (a): 0 vs 1; (f): 1 vs 2, 2 vs 2 | all hold | none |
| 2.2 rank pseudometric (a)–(i) | lines in K²; pentagon; dual on [0,1], k=1 | (c): 1+1=2, hypothesis off 4≠2; (d): defect 0→2, off 2→0; rd(a,c)=0; dual rel(0.3,0.7)=0.4 | all hold | none |
| 2.3 val(⊥)=0 | lines in K²; chain 0<1 with values −1, 0 | 2<3; (c): 1 ≤ 0+1; without val(⊥)=0: −1 > −2 | holds; hypothesis needed | none |
| 3.1 metric iff strictly increasing | chain values 0,1/2,2,3; decreasing val on 0<1; 𝔽₂² | rd(1,3)=5/2; rd(0,1)=−1; lines at distance 2; ℓ₁ vs 0 distributivity | both directions hold | none |
| 3.2 modular law on [x,z] | pentagon × {0<1}; truncated addition on {0,1,2,3}; indicators into X→ℤ | [(a,0),(a,1)]: both sides (a,j); [(a,0),(c,0)], y=(b,0): (c,0) vs (a,0); 1⊕2=2⊕2=3 | strictness on [x,z] and cancellation each needed | C01, N01 |
| 3.3 separation quotient | pentagon; dimension on K²; constant val | classes {0},{a,c},{b},{1}, values 0,1,1,2; L̄=L; one point with v̄=k | descent is a positive valuation | none |
| 4.1 real-valued iff complete | ℚ∩[0,1]; subgroups of ℤ; dual with val(⊤)−val and −val | rd(2ⁿℤ,2ᵐℤ)=(2^(−n)−2^(−m))/4; limit value Σ_(p odd)2^(−p) > 0; −val: bottom value −val(⊤) | both directions hold | none |
| 4.2 monotone nets | ℚ∩[0,1], x²<1/2; ℕ with val(n)=n; [0,t], t<1/2 | no limit; distances ≥1, net (n) diverges; limit [0,1/2] at distance 1/2−t | holds; bound and completeness needed | none |
| 4.3 joins of families | singletons in Lebesgue algebra; empty family; three lines | C=0 gives ⊥; F=∅ reads 0 ≤ C; 2<3 | holds | none |
| 5.1(a), Lean both halves | (1/3,2/3]; {ℓ₁,ℓ₂} in 𝔽₂²; intervals [n,n+2^(−n)] in Lebesgue algebra of ℝ | meet 1/3 outside; meet 0 outside a set not closed under ⊓; union of measure 2 in C | holds; each hypothesis needed | none |
| 5.2 minimal elements | (1/3,2/3]; val ≥ 1/2 in Lebesgue algebras of [0,1] and ℝ; ℤ | no minimum; minimal = classes of measure 1/2; A∪[0,n] has val ≥ n; ℤ has neither | holds; chain hypothesis needed | none |
| 5.3 closed sublattices, Lean | ℚ∩[0,1]; S={ℓ₁} in 𝔽₂² | not complete; val−val(ℓ₁)=0 gives total rank 0, val alone gives bottom value 1 | holds; the subtraction is needed | none |
| 5.4 closures | ℝ² rational half-plane q+q′≥0; 4-point topology {∅,{⊥,⊤},{a,b},all}; indiscrete 𝔽₂² | (1,−1)⊓(−1,1)=(−1,−1); closure of {a} is {a,b}, lacks ⊤; closure of {0} not distributive | (a), (b) hold; continuity and T2 needed | none |
| 6.1 val-preserving maps | lines ↦ ℓ₁ on 𝔽₂²; ranks (3,2); [0,1]→[0,2] | f(ℓ₂⊔ℓ₃)=𝔽₂² ≠ ℓ₁; none exists; f(⊤)=1≠2, val′(⊤)=2≠1 | (a)–(d) hold | none |
| 6.2 extension, Lean | [0,1) ⊂ [0,1] into [0,2]; S={0,K²}; reflection | extension sends 1 to 1≠2; two extensions; [A]↦[1−A] | holds; both hypotheses needed | none |
| 7.1 outer parts, (d), Lean | Lebesgue algebra, e=[u,v]∩[0,1]; finite L | P_e(ℚ)=⊥ not admissible; P_e({x})=⊥, P_e([0,1])=⊤; finite: ⨆g(x) | (a)–(d) hold; no infinite unions | none |
| 7.2 bound, Lean | c=0 with λ(U)=∞; U=[2,3]; s(t)=frac(1/t); e≡⊤, ℓ_k=1 | 0·∞=0 and P=⊥; 0 vs 1; P_e({x})=⊤ vs 0; 1 > 0 | holds; (M) and ℓ_k→0 needed | none |

Supplier citations of the `*Needs:*` lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, on main | yes | conditions (i)–(iv); 1.3(c) completeness |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, on main | yes | 1.3(b) value of a directed join; 1.3(d) complete lattice |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, on main | yes | definitions; 1.3(c), (d); 1.3(e) is the interval case |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, on main | yes | definition of a continuous rank lattice |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes, on main | yes | definition |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes, on main | yes | 1.3(d): b ⊔ ⨅ a_i = ⨅ (b ⊔ a_i) for codirected families |

- Source locators checked against the text: 22 of LSABC26 (every declaration named in 1.1–7.2 and the two files of Downstream consumers, read in `src/Lib/ValuedLattice/Basic.lean`, `Closure.lean`, `OuterMeasure.lean`, `RealFiltration/Basic.lean`, `RealFiltration/Metric.lean` at commit 6b1a33c) and 6 of Loc10 (Definition 3, Lemma 4 and the paragraph after it, Loc10 lines 129–151); all support the statements as written.
- Library declarations opened at this branch's pins: the 66 Mathlib names the supplier contracts give with a file, each found in that file (the 13 basic names listed without a file were not opened one by one), and 7 of 8 Tau Ceti names; the eighth is C01.
- Cross-roadmap citations resolved on main: ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3(b)–(e), 1.4(b), 3.4 and Layers 3–8, and VonNeumannAlgebras V5.LatticeFinite; the restated `IsRealValuedLattice`, `IsContinuousRankLattice` and `rankDist` have the bodies of that roadmap's Lean file.
- Dependency check: `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No file changes outside the folder; `metadata.toml` is `math.RA` with `core = true`; no fingerprint of an existing unit changes.
- Elaboration of `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`: 14 `sorry` warnings and nothing else. `#check @name` for all 22 declarations: every binder of each README statement is in the elaborated type; nothing changed.
- One-tactic probe on a copy (`simp`, `rfl`, `infer_instance`, `exact?`, `aesop`): all 14 theorems stay open; no padding.
- Headline theorems of the Summary (metric lattices, completeness, closed sublattices and extension, outer parts): each is stated in the Lean file; the module docstring names none as not statable, correctly.
- Filed text: none found.

Downstream use: the sorting inequality of exponent 2 for filtrations (ContinuousRankLatticesAndFiltrationsPartIV §2.1, its `*Needs:*`), 3 clauses: lattice with a pseudometric → 1.1; exponent p > 0 → `SatisfiesSortingInequality`; completeness from monotone Cauchy sequences → 1.2.
Downstream use: extension from a dense sublattice (Summary), 5 clauses: continuous rank lattices → ContinuousRankLatticesAndFiltrations §1.1; dense sublattice → Mathlib `Sublattice`, `Dense`; val-preserving → 6.1; total ranks → hypothesis of 6.2; uniqueness → 6.1(c).
Downstream use: the bound by Lebesgue outer measure (Summary), 5 clauses: complete-lattice structure → ContinuousRankLatticesAndFiltrations §1.3(d); outer part → 7.1; (M), (S) → 7.2; λ on arbitrary sets → Mathlib `MeasureTheory.volume`; product in [0, ∞] → Conventions.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIV, ContinuousRankLatticesAndFiltrations, DimensionModulesAndDefinableSubspaces; PartIV owns the inequality of exponent 2 for filtrations and cites §§1.1, 1.2, 2.1–2.3 and 4.2 here; DimensionModulesAndDefinableSubspaces names §6.1 here as owner of val-preserving maps; the special cases for real-valued lattices stay with ContinuousRankLatticesAndFiltrations §§1.1–1.3; nothing has two owners.

Source independence: 23 passages compared with 2 sources, none shared (longest common run three words); largest share LSABC26, 22 of 28 locators; contents compared with LSABC26: independent (seven layers against five headed blocks of one file and two further files; 2.3, 4.3 and 6.1 regrouped, 3.3, 4.1 and 5.4 new; the order is forced by the needs 2.2→1.1, 3.1→2.2, 4.1→3.1, 5.3→4.2, 6.1→5.3, 7.2→4.3).

Research link: Layers 2–4 are Birkhoff's metric lattices (Loc10, Definition 3 and Lemma 4, crediting Birkhoff's Lattice Theory); Layers 1 and 5–7 are the lattice lemmas the Lean development LSABC26 (Sernau, after Alpöge et al., 2026) uses for filtrations and subbundles. Rests on the README's sources and on LSABC26 as read.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: Layers 1 and 5–7 are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: lattice theory. Loc10 is arXiv 1005.5155v1, no journal. Sernau, Alpöge et al., Lochmann: none is the author of the pull request.

## Not verifiable

- Elaboration against the pins of main (Tau Ceti `cfcbe3f` and its Mathlib): the file was elaborated at this branch's pins only.
- The description's sentence on how many review rounds preceded the port: nothing in the repository shows it.

Automatic checks set aside as false positives: the scan for backticked names that the Lean file should declare lists `IsClosed.completeSpace_coe`, `IsClosed.mem_of_tendsto` and `IsClosed.sInf_mem`; these are Mathlib declarations, named as Mathlib's in the `*Needs:*` lines and the supplier contracts and present at the pin, and they are taken for the roadmap's own only because the Lean file now states two theorems under the same prefix.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Sources: 1.1, 1.2, 5.1–5.3, 6.2, 7.1 and 7.2 are located only in LSABC26, an unrefereed Lean repository that rewrites the release of Alpöge et al.; the maintainers' numbered decision names the repository AndrewVSutherland/alpoge-anon-claude, not this rewriting.
- Own formulations: the interval form of 3.2, 3.3, 4.1, 5.1 for preorders with (a)–(c), 5.4(b), the uniqueness in 6.2 and the general rate in 7.2 are stated in no cited source (the README says so at each).
- Licence: the Lean statements follow lsernau/abc-lean, `src/Lib/ValuedLattice`, with other names and binders; its README says "Copyright 2026 Anthropic PBC. Licensed under the Apache License 2.0, except where noted".
