<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50422#issuecomment-8310373260 -->
Review (claude) of 29f98ed

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (the five sections of Cor18 and six docstrings and headers of the Lean files), none shared; largest share OAI26lib, 9 of 9 source paragraphs (Cor18 has 12 locators); contents compared with the file layout of OAI26lib: independent (Levels.lean feeds 1.2–1.4, Add.lean feeds 1.4, 3.8 and 3.9, Grid.lean feeds 2.6 and 3.8; the order 1.1 → 1.2 → 1.4, 2.5 → 2.6, 2.5 → 2.7 → 3.8 → 3.9 is forced by the needs lines).

**Research link:** the headline targets are the real-filtration layer of the OpenAI formal library (2026, unrefereed) towards leading terms of L-functions of abelian varieties; on modular lattices of finite length they are Cornut's ℝ-filtrations with their lattice, sum and opposition (Cornut 2018, 2.2.1–2.2.9), used for Harder–Narasimhan filtrations. Rests on the README and on Cor18, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics: the headlines are carried by the OpenAI collection, whose files I read at commit a2bbc6f. Field: lattice and measure theory. Personal mathematics: the source's author is OpenAI; no match. Fit: rests on Mathlib complete lattices and Tau Ceti measure algebras.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed citation of `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone` in the quadrant representation is dropped on a ground the pinned library refutes

   The filed text (board issue 50362, §7, route and needs, and its paragraph of general inputs) proves that 𝒰 is closed under monotone sequential limits by this Tau Ceti lemma. The design removes the name from 2.7 (the fourth step of the route, line 218, the needs line, line 225, and the Tau Ceti contracts, lines 379–382) and derives ν(A △ A_n) → 0 by hand from Mathlib's `MeasureTheory.tendsto_measure_iUnion_atTop`; its report gives as the reason that the lemma is not in the pinned Tau Ceti. It is there: `TauCeti/MeasureTheory/Measure/Continuity.lean` at the pin cfcbe3f declares `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone`, for an increasing family of measurable sets indexed by a preorder with countably generated `atTop` whose union has finite measure, with conclusion μ(t_i △ ⋃_j t_j) → 0, which is the step used. So the filed name was no slip, the departure has no ground, and the route re-derives in a line what the library states.

   The route as written is still correct, so no statement changes. The smallest repair: in the fourth step of the route of 2.7(b), cite the Tau Ceti lemma for the increasing case (and, as filed, complements for the decreasing case, or keep `MeasureTheory.tendsto_measure_iInter_atTop` beside it); add the name to the needs line of 2.7, to the entry for `TauCeti/MeasureTheory/Measure/Continuity.lean` under "From Tau Ceti", and to the prerequisites of target 2.7 in the plan. I checked the repair on the instance of the route: A_n ∈ 𝒰 increasing to A under the finite measure ν satisfies the lemma's hypotheses (index ℕ, union of finite measure).

**Summary.** The mathematics of all nine sections was recomputed and no false statement was found; every supplier section and every library name the README cites resolves, and the cited Lean files and Cornut's paper bear out the locators. One finding blocks: the design drops a Tau Ceti lemma that the filed text cites in the quadrant representation, on the ground that the pinned library lacks it, and the pinned library has it. There are one small correction and two format notes, none blocking.

## C01 — `Grid` in the source is a definition, not a structure

The source paragraph of 2.6 (line 206) speaks of "the structure Grid". In P2/Score/Grid.lean, `Grid f g x u` is a `Prop`-valued definition (for every a, the level x_a represents {u ≥ a} in the relation Event), and `Grid.law`, `Grid.pair`, `Grid.fst`, `Grid.snd`, `Grid.add` are lemmas of its namespace (OAI26lib, Grid.lean lines 24–25, 66, 73, 165–166, 207 of that file's text). A reader who looks for a structure with fields finds none. Say "the relation Grid", as the paragraph of 2.7 says "the relation Event". The other kinds named are right: `Score`, `Valid` and `IsMap` are structures, `HasGap` a class, `Event` an inductive relation.

## N01 — "Spectral family" also names a Tau Ceti structure on another carrier

1.1(a) calls E_t = x_(−t) a spectral family of K. The pinned Tau Ceti has `TauCeti.SpectralFamily` (`TauCeti/Analysis/InnerProductSpace/ProjValMeasure/SpectralFamily.lean`): increasing, strongly right-continuous families of orthogonal projections of a Hilbert space. The notions agree in form and differ in carrier, and nothing is duplicated; a clause saying so would spare a reader the search.

## N02 — A citation in the route of 2.5(d) reads as a repetition

"ContinuousRankLatticesAndFiltrations §1.3(b) and 1.3(b)" (line 168) is correct, the second being this roadmap's 1.3(b), but reads as a slip. Would "1.3(b) above and ContinuousRankLatticesAndFiltrations §1.3(b)" serve?

## Questions for the author

- The needs line of 3.8 lists 1.3 (as the filed text does), and I did not find the step of the route of 3.8 that uses it: 3.8(d) uses 1.2(c), 2.5 and 2.7. Which step needs 1.3?

## Verified sound

**Adversarial pass.** Every statement of 1.1–3.9 was recomputed; the rows below are the sampled targets, the headline theorems and the target R01 touches.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) reindexing, constants | h bijection; shift; t·const_1 | (const_c∘h)_a = ⊤ iff h(a) ≤ c iff a ≤ h⁻¹(c); shift_c(const_0) = const_c; (t·const_1)_a = ⊤ iff a ≤ t; `OrderIso.arrowCongr` at h⁻¹ sends p to p∘h | holds | none |
| 1.1(c) comparison test | T with least element; r < t | F(t) ≤ F⁺(r) ≤ G⁺(r) ≤ G(r); at a least t₀ the hypothesis forces G(t₀) greatest | holds | none |
| 1.1(d) closure | s ≡ ⊥, ⊥ ≠ ⊤ | s̃ = s, join ⊥ ≠ ⊤; for v < u, s_u ≤ s̃_u ≤ s_v | holds; hypotheses on join and meet needed | none |
| 1.1(e) duality | const_c; 1_S; affine e | (const_c)_(>t) = ⊤ for t < c, so (const_c)^op = const_(−c); (1_S)^op = ⊥, S, ⊤ on (−∞,−1], (−1,0], (0,∞), equal to shift_(−1) of the one-step filtration of K^op; both affine sides equal x_(>−(a+d)/k) | holds | none |
| 1.2(b) lower law needed | subgroups of ℤ | ⨅_n (3ℤ + 2ⁿℤ) = ℤ, 3ℤ + ⨅_n 2ⁿℤ = 3ℤ; (x ⊔ y)_1 = 3ℤ, (x ⊔ y)_b = ℤ for 0 < b < 1; x′_a + y′_a = ℤ for every a | Checks true | none |
| 1.2(b) meet, join ⊤ | upper law on x_(−n) | ⨆_n (y_b ⊓ x_(−n)) = y_b and y_b ⊓ x_(−n) ≤ (x ⊓ y)_(min(b,−n)) | holds | none |
| 1.2(b) bounds | const_a ≤ x ≤ const_b, const_c ≤ y ≤ const_e | const_(min(a,c)) ≤ x ⊓ y ≤ const_(min(b,e)) from const_c ⊓ const_e = const_(min(c,e)) | holds | none |
| 1.3(c) Hausdorff | indiscrete topology, s ≡ ⊤ | three limits hold, ⨅ s = ⊤ ≠ ⊥ | hypothesis needed, kept | none |
| 1.4(a) converse | d_n ↓ d; e_n ↑ e | the two step filtrations are decreasing and left-continuous (at 1: ⨅ d_n = d); x_(>1) = e | holds | none |
| 1.4 Check | [0,1], φ = 1 on (0,1], φ(0) = 0 | φ_*x = 1 on (−∞,1), 0 at 1 | not left-continuous, as stated | none |
| 2.5(a) hypotheses of the survival theorem | val(⊤) = 0; general | G = val(x_a ⊓ y_b) ∈ [0, val ⊤]; sup_b G(a,b) = val(x_a) → 0; zero measure when val(⊤) = 0 | holds | none |
| 2.5 Checks | 1_S; two lines of K² | μ_(1_S) = (val ⊤ − val S)δ_0 + val(S)δ_1; ν = (δ_(1,0) + δ_(0,1))/2; ν([1,∞) × (−∞,1)) = 1/2 = rel(ℓ₁, ℓ₂) | true | none |
| 2.5(d) | 1_S, ⊥ < S < ⊤ | μ((−∞,0)) = 0, μ((1,∞)) = 0, μ((1/2,∞)) = val S > 0 | agrees with 1.1 Checks | none |
| 2.6(a) in any complete K | U_a = ℝ, (β,∞), [β,∞), ∅ | stabilises, or infima rise to β and x_β = ⨅ x_β′; empty case ≤ ⨅_B x_B = ⊥; no distributive law used | lies in ℛ(K) | none |
| 2.6(a) adjunction | x = 1_S, φ = 2s; φ = −s | (φ∘x) = 2·1_S; for φ = −s the formula gives ⊤ at every level | holds; monotonicity needed | none |
| 2.6(d) | 1_S | law of (1_S)^op = val(S)δ_(−1) + (val ⊤ − val S)δ_0, the image under s ↦ −s; general: val ⊤ − val(x_(>−a) ⊔ y_(>−b)) = ν{s ≤ −a, t ≤ −b} by modularity | holds | none |
| 2.7(b) | two lines; independent uniforms | four classes with E-values 0, ℓ₁, ℓ₂, K² and masses 0, 1/2, 1/2, 1; an upper set a.e. containing {s < 1/2} contains [1/2,1]², of mass 1/4 | Checks true | R01 on the route's citation |
| 2.7(b) upper sets | compact C, empty C | ↑C ⊆ V_m; a point of every V_m is ≥ a limit point of C; C = ∅ gives V_m = ∅ | holds | none |
| 3.8(a) modular route | grid, gap δ | staircase with u_i = x_(a_(i−1)), w_i = y_(c−a_i) gives x_(−n) ⊓ y_(c−n) ⊓ ⨅ (x_(a_i) ⊔ y_(c−a_i)); each term ≤ N_(c−δ) | holds | none |
| 3.8 Check, one-step | S, T | M_c = ⊤, S ⊔ T, S ⊓ T, ⊥ on (−∞,0], (0,1], (1,2], (2,∞) | formula of Cor18 2.2.9 | none |
| 3.8(b) modularity needed | pentagon, x = (1, c, a, 0), y = 1_b | M = 1, c, 0 on (−∞,1], (1,2], (2,∞); N = 1, a, 0 on the same | two filtrations with both inclusions, as stated | none |
| 3.8(e) step | A′ ≤ A, G ≤ G′, A ⊓ G′ ≤ w | (A′ ⊔ G′) ⊓ (A ⊔ (w ⊓ G)) = A′ ⊔ (w ⊓ G) ⊔ (G′ ⊓ A) ≤ A′ ⊔ (w ⊓ G′) | holds; subgroups of ℤ: C_s = ℤ, h ≡ ℤ = x′ ∗ y′ | none |
| 3.9(a) unit | x = ⊤ on a < 0, ⊥ on a ≥ 0 | x ∗ const_0 = const_0 ≠ x at 0 | left-continuity needed, stated | none |
| 3.9 Check, associativity | three lines of K² | (1_ℓ₁ ∗ 1_ℓ₂) ∗ 1_ℓ₃ = shift_1(1_ℓ₃), 1_ℓ₁ ∗ (1_ℓ₂ ∗ 1_ℓ₃) = shift_1(1_ℓ₁); differ on (1,2] | not associative | none |
| 3.9(b) | 1_S, 1_T | both sides ⊥, S ⊓ T, S ⊔ T, ⊤ on (−∞,−2], (−2,−1], (−1,0], (0,∞) | agree | none |
| 3.9(d) | 1_S, shift_(−1)(1_T) | pairs (⊤,⊥), (S,T), (⊥,⊤) on a < 0, [0,1), a ≥ 1; sum = const_0 iff T complements S | holds; matches `add_eq_zero_iff` in the source | none |

**Sources, the seeded sample (all nine targets).** Cor18 (arXiv v2, the cached text): 2.2.1 defines ℝ-filtrations and f⁺ (Cor18 lines 197–202); 2.2.3 the sum as a join of meets (line 236); 2.2.5 functoriality and the rule for lattice maps (lines 265–272); 2.2.6 opposed filtrations (lines 284–285); 2.2.9 the levelwise lattice, the one-step sum and the remark that the sum is not associative (lines 308–343). All twelve uses in the README are supported. OAI26lib at commit a2bbc6f: I read P2/Score/Add.lean (the cached text) and, through the sources service, FlagsCore, Levels, Defs, LawBase, LawCore, Laws, Event, Grid, Path, P3/Jets/Comparison, P3/Jets/Capture and P2/Homogeneous/Ticket. Every declaration the nine source paragraphs name is declared in the file named (about 120 names; `Event` is an inductive relation; for `Grid` see C01). Hypotheses checked where the README describes them: `map_add_ge` and `map_add_le` assume the identities for all pairs and take u, v = the images (Add.lean lines 273–291), as 3.9 says; `combine_le_stairs` assumes modularity, antitone f, g and f p = g q = ⊤ (Capture.lean line 82), as 3.8(e) says; `add_eq_zero_iff` states complements of f.strict a and g.level (−a) (Path.lean line 130), as 3.9(d) says; the measures are built from Lebesgue measure and Radon–Nikodym derivatives (LawBase.lean lines 151–246), as the route of 2.5(a) says.

**Library names at the pins.** All 25 Mathlib names of the README are declared in the files the contracts give (`le_iInf_iff`, `Monotone.map_iInf_le` and `GaloisConnection.l_unique` are the duals generated from `iSup_le_iff`, `Monotone.le_map_iSup` and `GaloisConnection.u_unique`); `LeftOrdContinuous` quantifies over nonempty sets, as 1.2(a) says; `MeasurableSet.exists_isCompact_sdiff_lt` needs `InnerRegularCompactLTTop`, supplied for finite Borel measures on ℝ² by the instance of `MeasureTheory/Measure/RegularityCompacts.lean`. The seven Tau Ceti names resolve in `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean` and `TauCeti/Topology/MetricSpace/Holder.lean`.

**Suppliers.** ContinuousRankLatticesAndFiltrations on main: §§1.1, 1.2, 1.3(b)–(e), 2.1, 2.2, 3.1–3.4, 4.1–4.4 and 7.1 exist and state what is used (2.2 for decreasing maps on linear orders into a modular lattice with ⊥; 4.1 with hypotheses (a)–(d); 7.1 the formula ⨅_(c′<c) ⨆_b). ContinuousRankLatticesAndFiltrationsPartIII at its open head: §§2.2(f),(g), 3.1(c), 4.1 with its Check on order duals, 4.2(a), 6.1(a),(b). ContinuousRankLatticesAndFiltrationsPartIV at its open head: §§1.1(a),(b), 2.3(e), 4.2, 4.3(a)–(d). Both are new roadmaps earlier in the merge order. No gap is declared and none is needed.

Dependency check output: `candidate: ContinuousRankLatticesAndFiltrationsPartV is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIV (the intake inserts it when its design is accepted)`; `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)` (citations of Parts III and IV read at the heads of the pull requests that add them).

**Duplication.** Mathlib and the pinned Tau Ceti have no lattice-valued real filtrations, no inf-join convolution and no quadrant representation (searched by object). The base roadmap's statements on 𝔉(L) are cited and extended, not restated; LatticeSystemsWithRealScalingAndPlaces Layer 6 builds one closed system from filtrations of a module of finite length and does not own the general notion.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIV, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces; convolution on 𝔉(L): the base §7.1 and Part IV §§4.2–4.3, with the general form on ℛ(K) here (3.8); opposed pairs: the lattice criterion here (3.9(d)), the measured form on 𝔉(L) in Part II §9.1, which is later in the merge order and whose §9.1(c) is the forward half of 3.9(d) on 𝔉(L); nothing has two owners.

**Headline theorems.** Order and duality (1.1(e), 1.2(b)); laws and the quadrant representation (2.5(a), 2.7); convolution (3.8(a),(b),(d), 3.9). Each is a statement of the layers with the same hypotheses. A design has no Lean file; this lane does not elaborate.

Downstream use: real filtrations as a lattice with duality, 5 clauses: complete lattice K → Mathlib `CompleteLattice`; the predicate → 1.1(a); the two sequential laws → Conventions; levelwise meet and join → 1.2(b); x^op → 1.1(e).
Downstream use: joint rank measure and quadrant representation, 5 clauses: continuous rank lattice with its complete-lattice structure → ContinuousRankLatticesAndFiltrations §§1.1 and 1.3(d); ν_(x,y) → 2.5(a); the metric on classes → Tau Ceti `TauCeti.FiniteMeasuredSets`; the isometry e → 2.7(b); upper sets → 2.7(b).
Downstream use: convolution and its law, 6 clauses: complete modular K → Mathlib `IsModularLattice`; laws → Conventions; x ∗ y ∈ ℛ(K) → 3.8(a); uniqueness → 3.8(b); μ_(x∗y) → 3.8(d) with 2.5(a); agreement on 𝔉(L) → 3.8(a) with ContinuousRankLatticesAndFiltrations §7.1.

Source independence: 11 passages compared with 2 sources (the five sections of Cor18 and six docstrings and headers of the Lean files), none shared; largest share OAI26lib, 9 of 9 source paragraphs (Cor18 has 12 locators); contents compared with the file layout of OAI26lib: independent (Levels.lean feeds 1.2–1.4, Add.lean feeds 1.4, 3.8 and 3.9, Grid.lean feeds 2.6 and 3.8; the order 1.1 → 1.2 → 1.4, 2.5 → 2.6, 2.5 → 2.7 → 3.8 → 3.9 is forced by the needs lines).

Research link: the headline targets are the real-filtration layer of the OpenAI formal library (2026, unrefereed) towards leading terms of L-functions of abelian varieties; on modular lattices of finite length they are Cornut's ℝ-filtrations with their lattice, sum and opposition (Cornut 2018, 2.2.1–2.2.9), used for Harder–Narasimhan filtrations. Rests on the README and on Cor18, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics: the headlines are carried by the OpenAI collection, whose files I read at commit a2bbc6f. Field: lattice and measure theory. Personal mathematics: the source's author is OpenAI; no match. Fit: rests on Mathlib complete lattices and Tau Ceti measure algebras.

Filed text: 9 sections compared, with the five opening paragraphs; departures: R01. Beyond the filed text the design adds 1.3(c), 1.4(d), the Checks and the use of `TauCeti.FiniteMeasuredSets`; these were reviewed above and are true.

## Not verifiable

- The Lean files of the special cases (Snapshot, Clip, Reading, Pin, Tensor, Flat, Cylinder, Register, Rec, Call, Grade, Approx, Term) were not opened; they carry no statement of this roadmap.
- Nothing of the source was built: that the cited declarations are proved is read from the files, not checked.
- ContinuousRankLatticesAndFiltrationsPartVI, LeadingTermsOfLFunctionsOfAbelianVarieties, FlagsInLatticesWithLength and the other planned consumers are neither on main, nor open pull requests, nor packages I could read (GaussianFamiliesOfFlags is a triage only); what the README says they plan could not be checked. The README words them as planned and gives them no ownership.
- The journal reference of Cor18 was taken from the manifest; I read the arXiv version only.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is machine-written and unrefereed, under the Apache License 2.0 with the copyright placeholder unfilled (as the filed text records); the manifest classes the organisation's own repository as an author page. The README gives locators only.
- Library past the pin: of the 13 directories listed for the library's main branch, only `TauCeti/AlgebraicGeometry/Curves/CoherentSheaf/HarderNarasimhan/` is near in name (filtrations of sheaves on curves, not of lattices); none was opened, and no target here is a candidate to drop.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "29f98ed117f91220bf1198cface1765f82ec84f7", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
