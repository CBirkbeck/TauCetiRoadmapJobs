# Review of FiniteGroupDoubleSubcategories (pull request #6847 at 277de91)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: Müger's double-centralizer theorem and the dimension formula `FPdim(D)·FPdim(D′) = FPdim(C)`, on which the classification, the join and the prime criterion all rest, are cited to sections of BraidedFusionAndModularData that do not state them. The statements checked against Naidu–Nikshych–Witherspoon, including every formula with a β factor and all worked examples, are correct. There are seven small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The double-centralizer theorem and the centralizer dimension formula are used in 0.4, 1.3, 2.3 and 3.2 but the cited supplier sections do not state them

An implementer who follows the `*Needs:*` lines cannot prove the saturation lemma of 0.4, and with it nothing in Layers 1–3. The lemma is obtained, as 0.4 says, "from the generated fusion subcategories and the categorical dimension theorem", that is from `FPdim(D)·FPdim(D′) = FPdim(C)` for a fusion subcategory `D` of a nondegenerate `C`; 1.3 uses `D″ = D` for `K_(D′) = H_D`; 2.3 computes the join as `(D′ ∩ E′)′`, which is `D ∨ E` only by `D″ = D`; and 3.2 needs the dimension formula to turn the functor `D ⊠ D′ → C` into an equivalence. Their `*Needs:*` lines cite BraidedFusionAndModularData §§0.1–0.2 and 1.2 (0.4, line 58; 3.2, line 128), §0.1 alone (2.3, line 108), or no section of that roadmap (1.3, line 82).

On main, BraidedFusionAndModularData §0.1 proves only `D ⊆ D″`, §0.2 constructs `C ⊠ C^revBraided → Z(C)` and the functor from two centralizing images, and §1.2 is the criterion `C′ ≃ Vec` iff that functor is an equivalence, with the fully faithful equal-dimension criterion. None gives `D″ = D` or the product formula. They are stated in BraidedFusionAndModularData §4.2 ("For nondegenerate braided fusion C prove D″=D and FPdim(D)FPdim(D′)=FPdim(C)"), which exists only in the open revision that Layer 6 already depends on (6.2 cites §§4.2 and 4.4).

The smallest change: add BraidedFusionAndModularData §4.2 to the `*Needs:*` lines of 0.4, 1.3, 2.3 and 3.2, and name it in the supplier-contract paragraph "From BraidedFusionAndModularData and PivotalSpherical" (line 247), which now describes these inputs in words only ("fusion centralizers, FP dimensions, the categorical factorization comparison"). The pull request's dependency on that revision is already declared, so nothing else changes.

## C01 — The saturation lemma of 0.4 does not say that the ambient category is nondegenerate

In 0.4 (line 56) the lemma reads "centralizing full semisimple subcategories with product dimension dim(C) are fusion subcategories and are mutual centralizers", and `C` is not introduced in that section. Read for an arbitrary braided fusion `C` it fails: in the symmetric category `Rep(ℤ/4)` take both subcategories to be the span of the unit and a faithful character; they centralize each other, the product of their dimensions is `2·2 = 4 = dim C`, and neither is closed under tensor product. The source's Lemma 2.1 uses `dim(Ã)·dim(Ã′) = dim(C)`, which needs `C` modular. Say "in the modular category `C = Rep(D^κ(G))`" (or "for nondegenerate `C`").

## C02 — The locators into the sources are TeX labels, which a reader of the arXiv PDF or the published article cannot find

All 60 locators on the `Source:` lines are labels of the TeX sources (`lem-twisted`, `prop:sil`, `pro4.3`, `key step`), and 6.3 says its corollary is "located by its predecessor label". The labels all exist in the TeX sources, and each points at the right statement; the numbers a reader needs are:

- [NNW], arXiv v2: `abelian subcat. is fusion` = Lemma 2.1; `Gamma`, `d` = (3), (4); `centralize` = Lemma 3.3; `centralize''` = Note 3.5; `FR` = Lemma 3.9; `bijection` = Theorem 3.12; `prop:subcat` = Proposition 4.1; `intersection and join` = Proposition 4.2; `prop:sil` = Proposition 4.3; `prop:Mueger center of S(K,H,B)` = Proposition 4.4; `S(K,H,B) is nondegenerate iff` = Proposition 4.5; `p^n` = Remark 4.6 (the remarks after it are Remark 4.7); `prop:gauss sum` = Proposition 4.8; `gens. of S(K,H,1)` = Lemma 4.10; `adjoint of S(K,H,1)` = Proposition 4.11; the unlabelled corollary = Corollary 4.12; `beta-defn` = (14); `beta-reln` = (18); `four-relns` = (19); `gamma beta relation 1` = (20); `lem-twisted` = Lemma 5.1; `prop-HDKD` = Proposition 5.2; `lem-E` = Lemma 5.3; `BD-defn`, `BD-alternate` = (22), (23); `inv-bichar` = Definition 5.4; `rem:G-inv` = Remark 5.5; `lemma:nu-beta-reln` = Lemma 5.6; `lem-KE` = Lemma 5.8; `lem-dimS` = Lemma 5.9; `lemma:twisted-prime` = Lemma 5.10; `theorem:twisted-main` = Theorem 5.11; `remark:braided` = Remark 5.12; `prop:subcat prime` = Proposition 6.1; `prop:intersection and join` = Proposition 6.3; `lemma:noname prime` = Lemma 6.4; `prop:z2` = Proposition 6.6; `thm:nondegenerate` = Proposition 6.7; `definition of twisted S(K,H,B)` = (25); `used in proof` = Remark 7.1; `interpretation` = Theorem 7.2.
- [Z], arXiv v2: `pro4.3` = Proposition 4.18.
- [GN], arXiv v1: `upp=low` = Theorem 4.16; `key step` = Proposition 6.7; `low = centralizer up` = Theorem 6.8; `cor2` = Corollary 6.10.

Replace each label by its number (keeping the label beside it if wanted).

## C03 — InductionRestriction §2.1.1 is cited in 1.3 and 6.1 for something it does not state

The `*Needs:*` lines of 1.3 (line 82) and 6.1 (line 190) cite InductionRestriction §2.1.1. That section defines two adapters for an equivalence of representations (its restriction along a homomorphism, and the induced equivalence on the invariants of a normal subgroup), written for Gassmann equivalences. What 1.3 uses is kernels of characters and the identification of representations trivial on `H` with representations of `G/H`; what 6.1 uses is that restriction `Rep(G/H) → Rep(C_G(a)/H)` is dominant, which is Frobenius reciprocity with semisimplicity. Mathlib, already on both lines, covers the first, and InductionRestriction Layer 2 (induced characters and Frobenius reciprocity) the second. Drop §2.1.1 from the two lines and cite `InductionRestriction Layer 2` in 6.1.

## C04 — `inverse_transpose_involutive` holds by cancelling a double inverse and mentions no transpose

The statement is `(fun a c ↦ ((b a c)⁻¹)⁻¹) = b` for an arbitrary function `b : A → B → kˣ`. One `simp` closes it, so as a target it asks an implementer for nothing, and its docstring ("gives the complementary centralizer pairing") describes Lemma 5.10 of [NNW], which it is not. If a sanity check on the inverse transpose is wanted, state what has content: that `(Bᵒᵖ)⁻¹` again satisfies the three laws of a `G`-invariant κ-bicharacter (the symmetry of 1.1, [NNW] Lemma 5.6(iii)), which can be written at the pins for a function `κ : G → G → G → ℂˣ`. Otherwise mark it as a sanity check.

## C05 — `OrdinaryBicharacter` is used by no statement of the file

The structure is declared and never appears in a theorem, and the README's objects are the twisted bicharacters, which its docstring says it is not. A definition in this file is kept only to make a headline statable. Either remove it, or replace it by the structure the roadmap is about (the three displayed laws of the Conventions for a given `κ`), which C04's suggested statement would then use.

## C06 — The module docstring does not say which headline theorems are not statable at the pins, or what each lacks

The docstring reads "Suggested scalar interfaces only. README.md specifies the full categorical targets." The headline theorems (the classification of 1.4, the nondegeneracy and prime criterion of 3.2, the recognition theorem of 5.3, the nilpotency statement of 6.4) are indeed not statable: the pinned Tau Ceti has projective representations and twisted group algebras but no twisted double, no category `Rep(D^κ(G))` with its braiding, and no fusion-subcategory or de-equivariantization carrier. Say so in the docstring, one clause per headline with the missing carrier, so that a reader does not take the two group-theoretic lemmas for the acceptance test.

## C07 — The description was written for an earlier head

"FiniteGroupDoubleSubcategories has 22 targets": the head has 26 sections (0.1–0.4, 1.1–1.4, 2.1–2.4, 3.1–3.3, 4.1–4.4, 5.1–5.3, 6.1–6.4). "The roadmap does not … include the source's central-series formulas": Layer 6 states them (6.2–6.3 are [NNW] Proposition 4.11 and Corollary 4.12) and adds the nilpotency class in 6.4. The description also names neither the fourth source, Gelaki–Nikshych, nor that Layer 6 needs BraidedFusionAndModularData §§4.2 and 4.4–4.6. Text that would be right: "26 targets in seven layers; Layer 6 gives the ordinary double's adjoint subcategory, upper and lower central series and nilpotency class ([NNW] §4.3, [GN] §6), using BraidedFusionAndModularData §§4.2 and 4.4–4.6 of the revision listed under Depends on."

## N01 — Process words and a pull-request number in the README

Line 263 has "in unmerged #6418" (cite the roadmap and sections only); line 158 has "so this scope has no unmerged HopfCentralQuotients input"; "in this proposal" occurs at lines 5, 231 and 271, and "this charter" at lines 231 and 233.

## N02 — One Mathlib name carries the wrong namespace

In 6.4 (line 217) `Group.nilpotent_iff_lowerCentralSeries` is `Subgroup.nilpotent_iff_lowerCentralSeries` at the pin (`Mathlib/GroupTheory/Nilpotent.lean`). The other names of Layer 6 (`Subgroup.lowerCentralSeries`, `Subgroup.upperCentralSeries`, `Group.IsNilpotent`, `Group.nilpotencyClass`) are right.

## N03 — The three Lean names appear nowhere in the README

`OrdinaryBicharacter`, `intersection_central_of_join_top` (the centrality statement of 3.2) and `inverse_transpose_involutive` are not mentioned in the sections they belong to, so a prose statement cannot be matched to its formal one.

## Verified sound

Adversarial table.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: β and its twisted law | against [NNW] (14), (18); against QuasiHopfAlgebrasAndTwists §4.2 `b_a` with α=ω⁻¹ | same three factors, denominator κ(x,x⁻¹ax,y) on both sides; β_e ≡ 1 | agrees | none |
| Conventions: three laws, normalization | C₂ with κ=(−1)^(abc): β_1(1,1)=−1; law 1 gives B(1,1)²=−1; law 2 gives 1=(−1)(−1) | B(1,1)=±i; B(a,1)=B(1,h)=1 from β(1,1)=1 | consistent | none |
| Conventions: q, b on K∩H | C₂ twisted: q(1)=±i, b(1,1)=−1, q(0)=q(1)²b(1,1)=1; cocycle ratio F satisfies F²=1 by (20) | quadratic function with bicharacter b | holds | none |
| 0.3 scalar-block sum ([NNW] Lemma 5.8) | E=Z(Q₈), sign character, F=Q₈ | one irreducible of degree 2, 2²=4=[F:E]; no degree-1 extension | holds; matches fourth worked example | none |
| 0.4 centralization formula | against [NNW] Lemma 5.1(ii); Ω=1 | four β factors and two denominators agree; reduces to Lemma 3.3(ii) | agrees | none |
| 0.4 saturation lemma | Rep(ℤ/4), A=B=⟨1,χ⟩ | 2·2=4=dim C, A not tensor closed | false without nondegeneracy | C01, R01 |
| 1.1 symmetry of invariance | [NNW] Lemma 5.6(iii), Remark 5.5(ii); S(G,1,1), S(1,G,1) | laws hold for B=1 since β_e=1 and β normalized | holds | C04 suggestion |
| 1.2 dimension and centralizer | C₂ twisted K=H=G: 2·1=2; ordinary C₃: 3·1=3; product of dims \|K\|[G:H]·\|H\|[G:K]=\|G\|² | 2, 3, \|G\|² | holds | none |
| 1.3 formula for B_D | against [NNW] (22) | identical factors | agrees | none |
| 1.4 inverse classification | [NNW] Theorem 5.11; extremes | S(G,1,1)=whole, S(1,G,1)=Vec | holds | R01 (input) |
| 2.2 φ, ψ | φ(a)(hh′): β_a(h,h′)⁻¹ cancels; φ(aa′)(h): β_h(a,a′) cancels | φ a homomorphism; ψ as [NNW] §6.1 | holds | none |
| 2.3 join | recomputed ((ψ for (Bᵒᵖ)⁻¹,(B′ᵒᵖ)⁻¹)ᵒᵖ)⁻¹ at (kk′,h) | β_h(k,k′)B(k,h)B′(k′,h), i.e. ψ formed with κ⁻¹; C₃, t=1,2: ker φ trivial, join S(G,1,1), dim 9 | README's caution is right | source issue |
| 2.4 transparent centre | φ for (B,(Bᵒᵖ)⁻¹) on K∩H | a ↦ b(a,·), kernel = radical of b | holds | none |
| 3.1 symmetric / isotropic / Lagrangian | [NNW] Propositions 6.5, Lemma 6.4; S(1,H,1) | K=1≤H, B=1: symmetric, isotropic | holds | none |
| 3.2 nondegeneracy, primality | C₂ ordinary: B(1,1)=±1, b=1 degenerate; C₂ twisted: b(1,1)=−1 nondegenerate; S₃: no pair | toric code prime; double semion not; D(S₃) prime | holds | R01 (input) |
| 3.3 Gauss sums | C₂ twisted, B(1,1)=±i | τ=(2/2)(1±i)=1±i; ζ=(1±i)/√2, an 8th root of unity | holds | none |
| 4.1 centre-free and indecomposable ⇒ prime | KH=G ⇒ K∩H central = 1 ⇒ G=K×H | both factors nontrivial unless (G,1) or (1,G) | holds for every twist | none |
| 4.2 cyclic p^n | \|K\|=m<p^n: B(y,y)=ζ^(p^n/m) of order ≤ m/p; p=2: B² of order ≤ 2^(n−1) | degenerate; K=H=G forced; p=2 prime | holds ([NNW] Remark 4.6) | none |
| 4.3 C_p⋊C_q, r of exact order q | order pq nonabelian, centre 1, a direct decomposition would be abelian; S₃ | prime by 4.1; [Z] Proposition 4.18 states Ω=1 | holds | source issue |
| 4.4 Hopf quotients, Ω=1 | identity quotient ↔ (G,1,1); counit ↔ (1,G,1); dimension \|K\|[G:H] | 36 and 1 for S₃ | consistent with 1.2 | N01 |
| 5.1–5.3 | [NNW] Remark 5.12, Theorem 7.2; S(1,H,1) ⊆ S(K,H,B) by 2.1 | Rep(G/H) Tannakian; module category of dimension \|K\|[G:H]/[G:H]=\|K\| | holds | none |
| 6.1 generators | [NNW] Lemma 4.10 | same generating set | agrees | C03 |
| 6.2 adjoint triple | K=G,H=1: S([G,G],Z(G),1); K=1: S(1,π⁻¹Z(G/H),1)=Rep((G/H)/Z) | both as expected | holds | none |
| 6.3 series | recurrence C_G(γₙ)∩π⁻¹Z(G/Hₙ)=C_G(γₙ)∩Zₙ₊₁ by the three-subgroup lemma; n=1 | S([G,G],Z(G),1); FPdim C_pt=\|Z\|[G:G′] | holds | none |
| 6.4 class and Checks | S₃: S(C₃,1,1), 3·6=18; D₄: S(C₂,C₂,1), 2·4=8, C^(2)=S(1,G,1); abelian: class 1; trivial: 0 | all as stated; C^(n)=Vec iff γₙ=1 | holds | N02 |
| `intersection_central_of_join_top` | one-tactic probe (`simp_all`, `aesop`) | neither closes it; true since a commutes with K and with H | a real lemma (3.2) | N03 |
| `inverse_transpose_involutive` | one-tactic probe | `simp` closes it | padding | C04 |

Supplier citations of the sections (all sections are new).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuasiHopfAlgebrasAndTwists §§4.1–4.3 | yes (main) | yes | same b_a, α=ω⁻¹ |
| 0.1 | HopfBraidingAndDoubles §§1.1–1.3, 2.2, 3.1–3.2 | yes (main) | yes | |
| 0.1 | PivotalSpherical §§8.1–8.3, 11.5 | yes (main) | yes | |
| 0.1 | TensorMoritaAndCentres §3.2 | yes (main) | yes | |
| 0.2 | QuasiHopfAlgebrasAndTwists §4.3 | yes | yes | |
| 0.2 | InductionRestriction §§7.2–7.4 | yes (main) | yes | |
| 0.3 | QuasiHopfAlgebrasAndTwists §§2.1, 3.2, 4.4 | yes | yes | |
| 0.3 | InductionRestriction §§7.9–7.10 | yes (this pull request) | yes | Lemma 5.8 and the induced trace |
| 0.3 | CohomologyOfGroups §6.1 | yes (main) | yes | |
| 0.4 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes (main) | no | dimension theorem absent: R01 |
| 1.1 | CohomologyOfGroups §6.1 | yes | yes | |
| 1.2 | PivotalSpherical §§6.2–6.3 | yes | yes | |
| 1.3 | InductionRestriction §§2.1.1, 7.2–7.4 | yes | §2.1.1 no | C03; D″=D uncited: R01 |
| 2.3 | BraidedFusionAndModularData §0.1 | yes | no | D″=D absent: R01 |
| 2.4 | BraidedFusionAndModularData §0.1 | yes | yes | transparent centre |
| 3.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 3.1 | PivotalSpherical §§10.1, 11.5 | yes | yes | |
| 3.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes | in part | functor and criterion yes; dimension formula no: R01 |
| 3.3 | InductionRestriction §7.10 | yes (this pull request) | yes | |
| 3.3 | BraidedFusionAndModularData §3.1 | yes | yes | τ± and reversal |
| 4.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes | yes | |
| 4.2 | ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | |
| 4.4 | NonsymmetricTannakaReconstruction §§1.3, 2.2–2.4, 6.1–6.3 | yes (main) | yes | |
| 4.4 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | yes | yes | |
| 4.4 | BraidedFusionAndModularData §1.2 | yes | yes | |
| 5.1 | ConcreteFusionCategories §4.1 | yes | yes | |
| 5.1 | TensorMoritaAndCentres §3.2 | yes | yes | |
| 5.1 | BraidedFusionAndModularData §0.2 | yes | yes | |
| 5.2 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes (main) | yes | |
| 5.2 | ConcreteFusionCategories §0.1 | yes | yes | |
| 5.2 | FiniteTensorAndExactModuleCategories §1.2 | yes (main) | yes | |
| 5.3 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes | yes | §1.3 crossed product |
| 5.3 | TensorMoritaAndCentres §§0.1–0.2, 2.2 | yes | yes | |
| 5.3 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | |
| 6.1 | InductionRestriction §§2.1.1, 7.2–7.4 | yes | §2.1.1 no | C03 |
| 6.2 | BraidedFusionAndModularData §§4.2, 4.4 | open revision only | yes | declared under Depends on |
| 6.3 | BraidedFusionAndModularData §§4.5–4.6 | open revision only | yes | |
| 6.4 | BraidedFusionAndModularData §4.5 | open revision only | yes | |

- Source locators checked against the text: 53 into [NNW] (every label resolved in the TeX source and its statement read in the PDF text), 2 into [Z], 5 into [GN].
- Library declarations opened at the pin: `Subgroup.upperCentralSeries`, `Subgroup.lowerCentralSeries`, `Subgroup.nilpotent_iff_lowerCentralSeries`, `Group.IsNilpotent`, `Group.nilpotencyClass` (`Mathlib/GroupTheory/Nilpotent.lean`); the pinned Tau Ceti searched for a twisted double, fusion and braided-fusion carriers: none.
- Cross-roadmap citations resolved: 38 rows above, 35 on main, 3 at the head of the open revision of BraidedFusionAndModularData.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as its only warnings (two). `#check` types compared with the README: no binder lost.
- Downstream use: classification ([NNW] Theorem 5.11), 7 clauses: `Rep(D^κ(G))` modular → QuasiHopfAlgebrasAndTwists §§4.2–4.3 and 0.1; fusion subcategory → Conventions, BraidedFusionAndModularData §0.1; triples → 1.1; S(K,H,B) and its dimension → 1.2, InductionRestriction §7.9; centralization criterion → 0.4; D″=D and the dimension formula → no cited provider (R01); inverse maps → 1.3–1.4.
- Downstream use: nondegeneracy and primality ([NNW] Proposition 6.7), 4 clauses: transparent centre → 2.4; radical of b → Conventions, 2.2; K∩H central → 3.2 (`intersection_central_of_join_top`); complementary factor → BraidedFusionAndModularData §§0.2, 1.2 with the dimension formula (R01).
- Downstream use: recognition theorem ([NNW] Theorem 7.2), 4 clauses: group-theoretical → ConcreteFusionCategories §4.1; realization as S(K,H,B) → 5.1; de-equivariantization pointed → 5.2, TensorGroupActionsAndEquivariantization §§2.1–2.2; converse → 5.3, TensorGroupActionsAndEquivariantization §1.3. None statable in Lean at the pins (C06).

Overlap check: read SemisimpleCentralDoubleQuotients, FusionArithmeticAndLifting, HopfCentralQuotients, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, QuasiHopfAlgebrasAndTwists; nothing shared (SemisimpleCentralDoubleQuotients consumes §§3.2 and 4.1–4.3 of this roadmap; FusionArithmeticAndLifting owns the Lagrangian-centre recognition, which this roadmap leaves to it; the revision of BraidedFusionAndModularData §4.5 hands the group formulas for `Rep(D(G))` to this roadmap).

Source independence: 24 passages compared with 3 sources, none shared; largest share NNW, 53 of 60 locators; contents compared with NNW: independent (its untwisted §§3–4 and twisted §§5–6 are merged into Layers 1–3, its §4.3 is Layer 6, its remarks are Layer 4; the order 1 → 2 → 3 is forced by the `*Needs:*` lines of 2.1 and 3.1).

Research link: Layers 1–3 are the classification and prime criterion of Naidu–Nikshych–Witherspoon (2009), answering Müger's (2003) prime-factorization question for twisted doubles; Layer 5 is their characterization of braided group-theoretical categories; Layer 6 specializes Gelaki–Nikshych (2008). Rests on the README's sources, read.

Scope: mainstream mathematics — headline targets are in Naidu–Nikshych–Witherspoon, International Mathematics Research Notices 2009 (venue verified in Crossref, DOI 10.1093/imrn/rnp084), and Gelaki–Nikshych, Adv. Math. 217 (2008) (from the former's bibliography); no cited work is by the pull request's author; suppliers are roadmaps on main.

## Not verifiable

- [EGNO] (Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*): not read; no statement of a layer is cited to it, it appears only in the References.
- The published numbering of [Z]: only arXiv v2 was read; C02 gives its numbers.

## Source issues

- **Gap** in NNW at Lemma 2.1, p. 4: the source says two centralizing full abelian subcategories of the ambient category with product of dimensions dim(C) are fusion and mutual centralizers; it should be assumed that C is modular, as the proof uses; affects a stated result.
- **Misprint** in NNW at Proposition 6.3(ii), p. 24: the source says the join's pairing is ψ formed from the transposes, with ψ as defined for ω-bicharacters; it should be ψ formed with ω⁻¹, since transposes are ω⁻¹-bicharacters; affects nothing.
- **Misprint** in NNW at the proof of Proposition 4.3(ii), p. 11: the source says the symmetric case follows "by (ii)"; it should be by part (i); affects nothing.
- **Misprint** in NNW at the proof of Proposition 5.7, p. 20: the source says the product is a multiple of B at x·h₂h₂·x⁻¹; it should be at x·h₁h₂·x⁻¹; affects nothing.
- **Misprint** in Z at §4.4, p. 22: the source says the exponent l satisfies lⁿ ≡ 1 and "m ≢ 1 (mod m)"; it should be l ≢ 1 (mod m), so that l has exact order n; affects nothing.

## For the human reviewers

- none
