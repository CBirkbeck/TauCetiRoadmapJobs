# FIX-DESIGN-TensorTriangularGeometryDictionary~2

This round repairs the findings of REV-DESIGN-TensorTriangularGeometryDictionary, the review of head 24b55b1. That review has 4 findings, 5 small corrections and 3 format notes. All of them are applied and none is disputed. The review's adversarial table labels the findings R01–R04; they are the same items as F01–F04.

## F01 (P1) — applied

1.3(iii): "J is radical exactly when x ∈ ⟨x ⊗ x⟩ for every x" → "Every thick ⊗-ideal of K is radical exactly when x ∈ ⟨x ⊗ x⟩ for every x (Prop 4.4)". Added a 1.3 negative-control Check: the square-zero category, x = (0, k), ⟨0⟩ not radical, x not rigid. Mirrored in plan 1.3 (statement, `radical_iff`, test `square_zero_not_radical`).

## F02 (P2) — applied

2.1(vi) now begins "For K ≠ 0", and its locator says that Balmer2010 Prop 4.2's last step needs K ≠ 0. Added a 2.1 Check: the zero category satisfies the nilpotence condition but is not local. Plan 2.1 is updated (statement, hypothesis "for (vi): K ≠ 0", `isLocal_iff`, test `zero_not_local`). Balmer2010's `version_note` records the slip.

## F03 (P1) — applied

5.2 definition: "the inclusion of S^⊥ has a left adjoint" → "the inclusion of S has a right adjoint (Def 2.8, through Krause2010 Prop 4.9.1 (2))". (ii) now lists "the inclusion of S^⊥ has a left adjoint and ^⊥(S^⊥) = S" as an equivalent condition. New negative-control Check: D(ℤ) with the perfect complexes. Plan 5.2 mirrors this (test `perfect_not_bousfield`).

## F04 (P2) — applied

8.1 now defines the canonical action through any graded ring map θ: R → End*(1), followed by 3.1(iii); θ = id is the End*(1) case. 8.1(v), 8.2's tensor bullet, 8.2(iii) and 8.2's Remark: "the canonical action" → "a canonical action". New Check: H*(G, k) acting on the stable module category, where Ĥ⁻¹(G, k) = k ≠ 0.

## Small corrections and format notes

None is disputed, and each is applied as follows:

- **C01.** 0.2(iv) now defines an R-algebra (Def 2.45) and the class S_A (Notation 2.46) before Thm 2.47. This is mirrored in plan 0.2 and in the `sources.toml` locator.
- **C02.**
  - 8.1(iii) now cites coproduct preservation to BensonIyengarKrause2008 Cor 6.5 (p. 21), with 5.3(iii), and says that Prop 4.5 is the existence of L_V. The reference entry and `sources.toml` are updated.
  - In the Balmer2010 reference, "pp. 8–10" → "pp. 6–10".
- **C03.** 2.1(v) now reads "K_Y is a radical thick ⊗-ideal, since supp(x^(⊗n)) = supp(x) by (i)". Plan 2.1 drops the hypothesis "for (v) radicality: K rigid".
- **C04.** The tautological Check of 4.2 is replaced by a test that could fail: the non-quasi-compact open `Spec k[x₁, x₂, …] ∖ {m}` (Balmer2010 Remark 6.2). Plan test `kernel_check` is replaced by `non_quasi_compact_open`.
- **C05.**
  - 5.1(i), its *Needs:* line, the Layer 5 Dependencies, Scope and the DGAInfinity contract now cite **DGAInfinity §5.6** (with Neeman1992 Def 0.2, p. 548). The working label and the word "planned" are gone.
  - The plan keeps `gap:compact-objects-thick`, because `validate_plan` requires it; its `detail` names §5.6.
- **N01.** File line numbers are removed from all 42 library entries under "From Mathlib" and "From Tau Ceti". The names and files stay.
- **N02.** Removed "not read" from the HoveyPalmieriStrickland1997 entry, "a planned dictionary" from Downstream consumers (twice), and the working label (C05).
- **N03.** 0.1(i) now proves that each D(s) is quasi-compact: a homogeneous x lies in every p ⊇ I exactly when a power of x lies in I. So the quasi-compact opens are the finite unions of the D(s). See also the first answer under "Questions for the author".

## Evidence for each finding (sources read)

- **F01.** Balmer2005 Prop 4.4 (Balmer2005 line 586) states "(i) every thick ⊗-ideal is radical ⇔ (ii) a ∈ ⟨a ⊗ a⟩ for all a". The witness is the square-zero category:
  - (0, k) ⊗ (0, k) = (0 ⊗ 0, 0 ⊗ k ⊕ k ⊗ 0) = 0;
  - x ≠ 0, since a complex concentrated in one degree has only zero null-homotopies;
  - so x ∉ ⟨0⟩, and the per-ideal reading fails at J = K.

  If x were rigid, x would be a summand of x ⊗ x ⊗ D(x) = 0 (Remark 4.3), so x is not rigid and (iv) keeps its hypothesis.
- **F02.** Balmer2010 Def 4.1 and Prop 4.2 (Balmer2010 lines 758–788): the step (iv)⇔(v) is called a reformulation. For K = 0, (v) holds, but Spc(0) = ∅, and the empty cover has no member equal to Spc(0).
- **F03.** BalmerFavi2011 Def 2.8 refers to the conditions of Thm 2.6 (BalmerFavi2011 lines 229–247). Krause2010 Prop 4.9.1 (6) carries "⊥(S^⊥) = S" (Krause2010 line 899). Witness: in D(ℤ) with S the perfect complexes, S^⊥ = 0 and ⊥0 = D(ℤ) ≠ S.
- **F04.** BensonIyengarKrause2011 §7 (lines 941–946, printed p. 19) defines a canonical action as one arising from any homomorphism R → End*(1). Example 7.4 (line 982) uses H*(G, k). In Tate cohomology, Ĥ⁻¹(G, k) = ker(N: k → k) with N = |G| = 0, so it equals k.
- **C05 ownership.** No owner of "compact objects are thick" exists:
  - `roadmaps grep` over main and the 313 open roadmap pull requests finds none;
  - no board package's `additions.json` names DGAInfinity;
  - no file under `TauCeti/` has it.

  DGAInfinity Layer 5 on main (ad325d5) ends at `### 5.5`. No `### 5.6` heading exists in DGAInfinity on main or at any open head, including #3364, #5319 and #5417, which change DGAInfinity. The README's "§5.6" mentions in DGAInfinity follow "GrothendieckEulerForms", so they do not block the id.

## Pattern repairs (other places)

- **F02.** 3.2(v) ("If K is local …") needs no change: local implies Spc(K) ≠ ∅, so K ≠ 0.
- **F03.** The other uses of "Bousfield subcategory" now inherit the corrected definition and need no edit: 5.3(ii) (through the triangle of (ii)), 5.2(iii), the smashing ideals of 6.2 and 6.2(iii).
- **F04.** The 8.1 Remark now says "Noetherian (8.2) and stratified by the canonical action of End*(1)". BarthelHeardSanders2023Strat Cor 7.11 (line 1727) assumes Noetherian, and Cor 7.14 is the End*(1) case. 8.2's Noetherian bullet and 8.3 keep "the canonical action of End*(1)": they are the identity case, as the review asked.
- **C03.** The other rigidity clauses are true and stay: 4.2's Check "for rigid K this is K^♮" and 4.2(ii) "Rigidity makes K_(supp cone s) equal to ⟨cone s⟩". In both, rigidity is what makes √⟨0⟩ = 0.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1(i): D(s) quasi-compact, x ∈ ⋂_(p ⊇ I) p ⇔ xⁿ ∈ I, Spec^h spectral | k[t] with deg t = 2; R = 0; the Zorn step; k[t, t⁻¹] in char 2 | D(t) = {(0)}, and D(t) ⊆ ⋃ D(tᵢ) forces tⁿ ∈ (tᵢ); R = 0 gives D(1) = ∅. For a maximal p avoiding the powers of x, if a, b ∉ p with ab ∈ p, then x^(m+n) ∈ p + RaRbR = p + RabR ⊆ p, a contradiction (the middle step uses ε-commutativity). Char 2 Laurent: V(0) is irreducible with generic point (0) | true | stated |
| 0.2(iv) R-algebra and S_A | A = R with F = id; A = K with R a central 2-ring | for A = R, S_A = S (Prop 2.31); for A = K, S_A is generated by the twists x ⊗ s and the isomorphisms, which is 4.1(iv) | true | stated |
| 1.3(iii) global criterion | square-zero K; Perf(k); K = 0 | square-zero: both sides false; Perf(k): both true, since x is a summand of x ⊗ x ⊗ D(x); K = 0: both true | true | F01 |
| 2.1(v) K_Y radical in every K | K = 0; Perf(ℤ) with Y = {(p)} | K = 0: K_Y = K. Perf(ℤ): supp((ℤ/p)^(⊗n)) = {(p)}; ℤ/p ⊗ᴸ ℤ/p ≠ 0 | true | C03 |
| 2.1(vi) for K ≠ 0 | K = 0; Perf(k); Perf(k × k) | K = 0: the third condition is true, local is false (excluded now). Perf(k): one point, and x ⊗ y = 0 ⇒ x = 0 or y = 0; all three true. Perf(k × k): two closed points, and (1, 0) ⊗ (0, 1) = 0 with neither factor nilpotent; all three false | true | F02 |
| 4.2 new Check (U not quasi-compact) | f = x₁; f = x₁x₂ + x₃² | V(x₁) ∋ (x₁) ≠ m; V(x₁x₂ + x₃²) ∋ (x₁, x₂, x₃) ≠ m; in general V(f) ∋ (x₁, …, x_N). So K_Z = 0 and Spc(K) = Spec A ≠ U | true | C04 |
| 5.2 definition and (ii) | S = 0; S = T; p-torsion complexes in D(ℤ); perfect complexes in D(ℤ) | S = 0: right adjoint 0. S = T: right adjoint id. p-torsion: right adjoint Σ⁻¹(ℤ[1/p]/ℤ) ⊗ −. Perfect complexes: S^⊥ = 0 and ⊥0 = D(ℤ) ≠ S, so no right adjoint | true | F03 |
| 8.1 canonical action via θ | θ = id; G = ℤ/2, k = 𝔽₂; R = 0 | θ = id gives the earlier definition. For G = ℤ/2, k = 𝔽₂: H* = 𝔽₂[t] → Ĥ* = 𝔽₂[t, t⁻¹], deg t = 1, with Ĥ⁻¹ = 𝔽₂ ≠ 0. R = 0: a unital θ forces End*(1) = 0, so T = 0 (the existing Check) | true | F04 |
| 8.1(iii) coproducts | V = ∅; V = Spec^h R | Γ_∅ = 0 and L_∅ = id; Γ = id and L = 0. Both preserve coproducts; in general this follows from 5.3(iii), since T_V is generated by compacts (ii) | true | C02 |
| 8.1 Remark | the hypotheses of BHS Cor 7.11 | Noetherian is required there, and was missing here | added Noetherian | pattern |
| 8.2(iii) for a canonical action | D(k), R = k | supp(x ⊗ y) is the point ⇔ x ≠ 0 and y ≠ 0 ⇔ supp x ∩ supp y is the point | true | F04 |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1(i) | DGAInfinity §5.6 | not on main | yes, as written in the plan gap `compact-objects-thick` | supplier addition to DGAInfinity Layer 5, to be written at the package stage; the next free id at the end of Layer 5 on main |
| 5.1 | DGAInfinity §5.5 | yes, main | yes | definition of compact objects |
| 8.1 (definition) | LocalizationOfDGCategories §0.3 | yes, at its open head (new roadmap) | yes | Z*(T), unchanged citation |

## Checks run

- **Dependency check.** Run after the last edit; the unedited README gives the same three lines.

      candidate: TensorTriangularGeometryDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
      note: supplier LocalizationOfDGCategories of TensorTriangularGeometryDictionary is not in the merge order; it must be inserted before TensorTriangularGeometryDictionary
      depcheck: 33 roadmaps, 132 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The review saw 32 roadmaps and 126 edges because the corpus has drifted since its run.
- **Plan validator.** `design.validate_plan` returns `[]` and reports "design of TensorTriangularGeometryDictionary: 10 layers, 26 targets, 110 tests, 1 gap (1 for suppliers)". The test count rises from 106 by four new tests (1.3, 2.1, 5.2, 8.1); one 4.2 test is replaced. `plan.json` keeps its two-space layout with a trailing newline.
- **Citation resolver.** `roadmaps resolve` finds no cross-roadmap citation and no Lean name that is missing anywhere. It did not flag the planned §5.6, as it often misses such ids; the heading grep above confirms the id is free.
- **Lean.** This is the design stage, so there is no `Suggested.lean` and no `#check` or elaboration step.
- **Sources.** No new fetch was needed. Every locator was checked against the cached texts. The `sources.toml` edits:
  - Balmer2010: Example 4.4 added, plus the Prop 4.2 note;
  - DellAmbrogioStevenson2014: Def 2.45 and Notation 2.46;
  - BensonIyengarKrause2008: Cor 6.5;
  - BensonIyengarKrause2011: §7 canonical actions, (7.1) and Example 7.4;
  - Neeman1992: Def 0.2.

## Questions for the author (answered with small edits)

- **Spectrality of Spec^h(R).** For any commutative monoid M, 0.1(i) now proves that Spec^h(R) is spectral:
  - it is T₀, since the closure of {p} is V(p);
  - an irreducible V(I) has a generic point, the radical of I, which is prime by the Zorn argument;
  - its quasi-compact opens are the finite unions of the D(s), and they are closed under intersection.

  The "spectral map" of the Summary and of 3.2(ii) is therefore meant between spectral spaces.
- **ABHS2025 numbering.** In arXiv v2, Def 2.32, Def 2.34, Remark 2.35 and Prop 2.36 are all on printed p. 16 (AroneBarthelHeardSanders2025 lines 803–835). The extraction prints them as "Definition2.34", without a space, which defeats a plain search. The reference entry now gives "p. 16".

## For the maintainer

- **DGAInfinity §5.6.** It is the id this roadmap cites for the planned DGAInfinity addition, "compact objects of a triangulated category with small coproducts form a thick subcategory". The package stage writes it as `additions/compact-objects-thick.md` with `"id": "5.6"`.
  - The board package InverseGaloisAndArithmeticFundamentalGroupsPartII also plans a gap in DGAInfinity Layer 5 (graded Tor). If it takes §5.6 first, the second to merge renumbers its addition and its citations.
- **Changed names.** No section id, layer id or Lean name changed. Other roadmaps cite nothing here that moved.
- **No suspicious instructions** were found in the review or in the fetched texts.
