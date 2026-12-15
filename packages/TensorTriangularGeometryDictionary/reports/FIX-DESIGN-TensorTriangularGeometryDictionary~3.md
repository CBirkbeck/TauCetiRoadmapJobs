# FIX-DESIGN-TensorTriangularGeometryDictionary~3

This round repairs the findings of REV-DESIGN-TensorTriangularGeometryDictionary~2, the review of head 056fd52. That review has one finding (F01), four small corrections (C01–C04) and two format notes (N01–N02). All of them are applied. None is disputed. The review's adversarial table labels F01 as R01; they are the same item.

## F01 (P2) — applied

4.1: "monoidal and rigid by Tau Ceti's Karoubi envelope" → "monoidal by Tau Ceti's Karoubi envelope, and rigid when K is rigid". Contract: "the monoidal and rigid idempotent completion" → "the monoidal idempotent completion, rigid when the category is rigid". New 4.1 Check: the square-zero K^♮ is not rigid. Plan 4.1 mirrors this (`karoubi_tt`, new test `karoubi_not_rigid`).

## C01 (C) — applied

Added to 4.1's central localization: for a set S of homogeneous elements of R•_φ, J_S and S⁻¹K are those of the multiplicative system S generates in R_φ, the smallest central 2-ring containing φ's values (DellAmbrogioStevenson2014 Example 2.29). Its ideal is ⟨cone s : s ∈ S⟩. The trivial monoid covers R_K. Mirrored in plan 4.1.

## C02 (C) — applied

6.2(ii): "e ∧ e′ = e ⊗ e′ and f ∨ f′ = f ⊗ f′" → "S ∩ S′ is a smashing ideal with left idempotent e_S ⊗ e_(S′), and the smallest smashing ideal containing S and S′ is Ker(− ⊗ f_S ⊗ f_(S′)), with right idempotent f_S ⊗ f_(S′) (Prop 3.11)". Plan 6.2 is updated likewise.

## C03 (C) — applied

1.1: "The first two items are Balmer2005 Def 1.1 and Balmer2010 Def 1.2. The compatibilities are …" → "A triangulated category with a symmetric monoidal structure whose tensor product is exact in each variable is Balmer2005 Def 1.1 and Balmer2010 Def 1.2. The compatibilities of the second item are …". Checked against Balmer2005 line 180 and Balmer2010 line 266.

## C04 (C) — applied

0.2(i): "(Lemma 2.22)" → "(Lemma 2.22; Prop 2.43 and its proof)" (DellAmbrogioStevenson2014 lines 764–766 and 1081–1090). 1.4(iv): "(BarthelCastellanaHeardSanders2023 Def 2.9)" → "(… Def 2.9, Remark 2.10)" (BarthelCastellanaHeardSanders2023 lines 582–592). Example 2.29 and Remark 2.10 were added to the reference list, `sources.toml` and the plan locators.

## N01 (N) — applied

Removed eight locators that are cited nowhere from the reference list and from `sources.toml`: Balmer2010 Example 4.3, BalmerFavi2011 Remark 5.11, BarthelHeardSanders2023Strat Remark 1.22, BalmerGallauer2025 Notation 13.7, AroneBarthelHeardSanders2025 Def 2.32, Def 2.34 and Remark 2.35, and HoveyPalmieriStrickland1997 Def 3.3.2. BensonIyengarKrause2011 "§4 (Thm 4.2, …)" now reads "§4 (before Thm 4.2; …)", matching 8.2's use.

## N02 (N) — applied

8.2(i): "If c generates, T is Noetherian exactly when …" → "If a compact object c generates T, T is Noetherian exactly when …". This matches BensonIyengarKrause2011 §5, lines 762–766, printed p. 16. The plan's 8.2 statement and its API entry now say "compact generator".

## Pattern repairs (other places)

- **F01.**
  - I searched every statement about rigidity of a derived construction: K/J, K(U) (4.2), T^c (6.1(iii)), T/Loc⊗⟨A⟩ (6.3(i)), and the 4.2 Checks "for rigid K this is K^♮".
  - Each either assumes rigidity or follows from the definition of rigidly-compactly generated categories, so none needs a change.
  - The plan's 4.1 statement now says "monoidal, and rigid when K is rigid".
- **C01.** 4.1(v) "likewise with ρ_φ and ρ_K" and 4.2(ii) "the central localization of 4.1 at the powers of s" are covered by the new sentence without further edits.
  - For (v): P ⊇ J_S ⇔ cone s ∈ P for every s ∈ S ⇔ S ∩ ρ_φ(P) = ∅.
  - For 4.2(ii): {s} and its powers generate the same system.
- **N01.** The reverse direction was checked by script:
  - Every keyed locator in the text now appears in the reference list. Two were missing and are added: Balmer2010 Prop 3.7 (4.1(iii)) and Balmer2010 Thm 7.3, printed p. 21 (Scope).
  - `sources.toml` also lost the manifest-only locators that neither the README nor the plan cites: BarthelHeardSanders2023Strat Example 2.5; BensonIyengarKrause2011 Thm 3.1, Lemma 4.1 and Thm 5.1; BensonIyengarKrause2012 Prop 9.1; BarthelCastellanaHeardSanders2023 Terminology 2.1.
  - HoveyPalmieriStrickland1997's `cited_for` drops "6.2", which only Def 3.3.2 supported.
  - BensonIyengarKrause2011 Cor 5.3 stays in the manifest, because plan 8.2's locator cites it.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1: K^♮ monoidal, rigid when K is rigid | K = 0; Perf(k); square-zero K (pairs (V, W), x = (0, k)) | K = 0: K^♮ = 0, rigid. Perf(k) is idempotent complete, so K^♮ = Perf(k), rigid, every x a summand of x ⊗ Dx ⊗ x. Square-zero: id_x ≠ 0 in K, so x ≠ 0 in K^♮ (fully faithful); x ⊗ x = (0, 0 ⊗ k ⊕ k ⊗ 0) = 0; a rigid x is a summand of x ⊗ x ⊗ Dx = 0, contradiction | unconditional claim false, conditional claim true | F01, new Check |
| 4.1 new Check | the same square-zero category | x ≠ 0 and x ⊗ x = 0 in K^♮, so x is not rigid. Tau Ceti `Karoubi.instRigidCategory` takes `[RigidCategory C]` (TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Rigid.lean) | true | added |
| 4.1: system generated by S ⊆ R•_φ, ideal ⟨cone s : s ∈ S⟩ | S = {0 : 1 → φ(m)}; S = homogeneous units; trivial monoid with Perf(ℤ), S = integers prime to p; S = {s} versus the powers of s | cone(0: 1 → φ(m)) = φ(m) ⊕ Σ1 ∋ Σ1, so J_S = K (matches the Check "S contains a zero morphism"). Units have cones 0, so J_S = 0. Trivial monoid: R•_φ = ℤ, the system is S itself, End(ℤ) in S⁻¹K = ℤ_(p) (matches the Check). cone(g ⊗ s) ≅ g ⊗ cone(s), since g ⊗ − is triangulated. Octahedral axiom: cone(s) → cone(ts) → cone(t) → Σcone(s). cone(iso) = 0. The composites of translates and isomorphisms are closed under translates, because translation is a functor | true | C01 |
| 4.1(v) with ρ_φ | K = Perf(ℤ), φ trivial, S = {p} | P ⊇ J_S ⇔ cone(p) = ℤ/p ∈ P ⇔ p ∉ ρ_K(P). Spc(S⁻¹K) = {P : ℤ/p ∈ P} = U(ℤ/p) ↔ D(p) | true | none |
| 6.2(ii): meet e ⊗ e′, join Ker(− ⊗ f ⊗ f′) | T₁ × T₂ with S = 0 × T₂, S′ = T₁ × 0; S = 0; S = S′; D(ℤ) with S = Loc⟨ℤ/p⟩, S′ = Loc⟨ℤ/q⟩, p ≠ q | product: e ⊗ e′ = (0, 1) ⊗ (1, 0) = 0 = e of S ∩ S′ = 0; f ⊗ f′ = 0, Ker(− ⊗ 0) = T, the join. S = 0: e = 0 gives meet 0; f = 1 gives join S′. S = S′: e ⊗ e ≅ e (6.2(iv)). D(ℤ): f ⊗ f′ = ℤ[1/pq], whose kernel is Loc⟨ℤ/p, ℤ/q⟩; e ⊗ e′ = Σ⁻²(ℤ/p^∞ ⊗ᴸ ℤ/q^∞) = 0 = e of S ∩ S′ = 0 | true (BalmerFavi2011 Prop 3.11, lines 459–465) | C02 |
| 1.1 locator sentence | Balmer2005 Def 1.1; Balmer2010 Def 1.2 | both: triangulated K plus a symmetric monoidal ⊗ exact in each variable, with no shift compatibilities, which are the second bullet's (HoveyPalmieriStrickland1997 A.2) | true | C03 |
| 0.2(i) locator | DellAmbrogioStevenson2014 Lemma 2.22 and Prop 2.43 | Lemma 2.22: D_r a basis. Prop 2.43 and its proof: D_r ≅ Spec R_r quasi-compact (via Prop 2.36), D_r ∩ D_s = D_(r̃s) | true | C04 |
| 1.4(iv) locator | BarthelCastellanaHeardSanders2023 Def 2.9 and Remark 2.10 | Def 2.9 uses the internal hom; Remark 2.10 gives the Hom-group form for an ideal E, which is L here | true | C04 |
| 8.2(i), compact generator | D(A), c = A, A Noetherian; T = 0, c = 0; D(k), c = k | End*(A) = A is finite over R = A: Noetherian. T = 0: End*(0) = 0. D(k): End*(k) = k is Noetherian over k. With R Noetherian (8.1) and compacts = thick⟨c⟩ (5.3(v)), finite generation passes along triangles and summands | true | N02 |
| ABHS Prop 2.36, p. 16 | running heads | AroneBarthelHeardSanders2025 line 798 "16 GREGORY ARONE, …" heads the page holding Prop 2.36 (line 820). The next head, line 843, is 17 | p. 16 correct | none |
| Balmer2010 Thm 7.3, p. 21 | running heads | head "SPECTRA, SPECTRA, SPECTRA 21" at Balmer2010 line 1177; Thm 7.3 at line 1223, before the next head (22) at line 1249 | p. 21 correct | added to the list |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, main (heading "Stable monoidal structures") | yes | unchanged citation |
| 1.1 (Check) | SchemeAndStackFoundations §2.18 | yes, main (heading "Derived categories of quasi-coherent complexes") | yes | unchanged citation |
| 4.1 | GeneralAlgebraicKTheory §11.4a | yes, main (heading "Triangulated idempotent completion") | yes | triangulated K^♮; rigidity now comes from the Tau Ceti instance, under K rigid |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, at the head of its open pull request, a new roadmap (heading "Central localization of triangulated categories") | yes | unchanged citation |
| 6.2 (Remark) | AnalyticStacks §2.5 | yes, main | yes | unchanged citation |
| 6.2 (Remark) | BordismFormalGroups §6.1 | yes, main | yes | unchanged citation |
| 6.2 (Remark) | GeneralAlgebraicKTheoryPartII §4.5 | yes, main | yes | unchanged citation |

0.2(i), 1.4(iv) and 8.2(i) changed only in source locators or wording, and their roadmap citations did not change.

## Checks run

- **Dependency check.** Run after the last edit, including the final reflow. There is no UPWARD and no CYCLE line:

      candidate: TensorTriangularGeometryDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
      note: supplier LocalizationOfDGCategories of TensorTriangularGeometryDictionary is not in the merge order; it must be inserted before TensorTriangularGeometryDictionary
      depcheck: 33 roadmaps, 132 edges, 0 problem(s)

- **Plan validator.** `design.validate_plan` returns `[]` and reports "design of TensorTriangularGeometryDictionary: 10 layers, 26 targets, 111 tests, 1 gap (1 for suppliers)". The count rose from 110 by the new 4.1 test. `plan.json` keeps its two-space layout and its trailing newline.
- **Citation resolver.** `roadmaps resolve` finds no cross-roadmap citation and no Lean name that is missing anywhere. It checked main 1f77b74 and 308 open heads.
- **Manifest.** `sources check` reports 0 problems for `sources.toml`.
- **Lean.** This is the design stage, so there is no `Suggested.lean` and no `#check` or elaboration step.
- **Sources.** No new fetch was needed. Every new locator was read in the cached texts.
- **Ownership.** The only new notion is the central 2-ring generated by the values of φ, with the multiplicative system that S generates in it. It is a step inside 4.1's central localization, which this roadmap owns. LocalizationOfDGCategories §5.1 treats central localization without tensor products and is cited as before. Ownership against the 35 listed open pull requests is unchanged from the previous round: no other owner of tt-central localization.

## Questions for the author (answered, no edit beyond N01)

- **ABHS2025 printed page.** Prop 2.36 is on printed p. 16 of arXiv v2: the running head "16" stands at AroneBarthelHeardSanders2025 line 798 and the proposition at line 820. The reference entry now cites only Prop 2.36, p. 16 (N01).
- **TriangulatedGenerationAndDecompositionsDictionary.** It is a filed target that has not been designed, not a roadmap, so nothing can be compared.
  - This package's `target.md` and the MinimalModelProgramDictionary package name it.
  - Layer 5 here owns compact generation and Bousfield localization of plain triangulated categories at the generality stated, as Scope says.
  - The Downstream consumers entry says that roadmap "would cite" 5.1–5.3. If it is designed later, it cites this roadmap.

## For the maintainer

- **Changed names.** No section id, layer id or Lean name changed. No other roadmap cites anything here that moved.
- **DGAInfinity §5.6.** This planned supplier addition is unchanged. The package stage writes it as `additions/compact-objects-thick.md`. If another package takes §5.6 first, the second to merge renumbers its addition and its citations.
- **Suspicious instructions.** None were found in the review or in the texts read.
