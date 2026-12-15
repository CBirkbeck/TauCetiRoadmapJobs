# TARGET-MinimalModelProgramDictionary: triage report

**Verdict: design**, under the name MinimalModelProgramDictionary. There is no base, no owner and no merge.

The filed target is a dictionary of the relative log minimal model program. It covers models, flips and flops, Cox rings and Mori dream spaces, threefold contractions, Fano threefolds, ℚ-Gorenstein deformations and KSBA stable pairs. No roadmap on main, and none in an open pull request, owns these notions. Several roadmaps exclude them explicitly. No sibling target shares a definition with it.

## What I searched

**Board issue #34602.** The brief truncates the filed text, so I read the full issue with a read-only `gh issue view` in TauCetiProject/TauCetiRoadmapJobs. It has 14 layers, 22 definitions and 12 known sources. I also read the sibling target issues #34603, #34605, #34606, #34608, #34610 and #34611.

**`roadmaps grep` over main and every open pull request,** saving the output of each search. The patterns covered:

- the MMP itself: minimal model program, log minimal model, flip, flop, flipping or flopping contraction, divisorial contraction, Mori fibre/fiber space, terminalization;
- singularity classes: dlt, plt, klt, terminal, canonical singularit;
- Cox rings and Mori dream spaces: Cox ring, Mori dream, Mori fan, chamber decomposition;
- threefold vocabulary: compound Du Val, cDV, Du Val, contraction algebra, noncommutative deformation, conifold, Atiyah flop;
- Fano threefolds: Fano index, del Pezzo threefold, prime Fano, Mukai bundle;
- deformations and stable pairs: ℚ-Gorenstein, T-singularit, Wahl, KSBA, stable pair, semi-log-canonical, slc, demi-normal, Kollár condition, Hassett;
- stability of sheaves: slope stability, μ-stability, semistable sheaves, Gieseker;
- supporting notions: ℚ-factorial, exceptional locus, movable cone, pseudo-effective, section ring, canonical divisor, dualizing.

**Other inputs.**
- The READMEs of AbundanceStatement (#545), AlgebraicFoliations (#4690) and WeakFactorizationOfBirationalMaps (#4809).
- On main: AlgebraicModuliForArithmeticGeometryPartII, LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation, SchemeAndStackFoundations, McKaySkewGroup, AnalyticToricGeometryPartII, AlgebraicVectorBundles, CanonicalModelsAndGonality, HamiltonianReduction, GroebnerGeometry, BridgelandStability, StableReduction and CrystallineCohomologyPartII.
- The merge order and the Tau Ceti and Mathlib carriers at the pins.

## What I found

### Ownership

No roadmap owns the targets, and several exclude them in their own words:

- **AlgebraicModuliForArithmeticGeometryPartII.** README line 1147 (Scope) excludes moduli of stable surfaces, flips, dlt and plt pairs, and the cone and base point free theorems.
- **LogCalabiYauPairs.** README line 3658 excludes klt and plt pairs and the minimal model programme. Its §§2.2–2.4 state discrepancies, lc and dlt over a field with ℚ-coefficients.
- **AbundanceStatement (#545).** README line 42 excludes the minimal model program and the Mori cone theorem. It states klt only for (X, 0) over an algebraically closed field of characteristic 0.
- **ToricWeakFactorization.** README line 1218 excludes toric flips and the toric MMP.
- **AlgebraicFoliations (#4690).** README line 1407 (Downstream consumers) says a roadmap on the minimal model programme of foliated varieties would start from its Layers 7–11. Its §7.5 (K_ℱ) is the only piece this target needs, for the foliated flip instance.
- **CrystallineCohomologyPartII.** README line 1716 says its WO-rationality criteria are stated for a future positive-characteristic MMP roadmap. It is a consumer.
- **MultiplierIdealsOfPairsAndPointSeparation §9.10a.** It states discrepancies, klt and lc in characteristic 0. That is a narrower form, so it becomes an agreement Check.
- **Slope stability of torsion-free sheaves in dimension above one.** No roadmap states it, and neither do the libraries. The search hits are curve versions only (PainleveEquations, CountingBundlesAndHallAlgebrasOfCurves) and the Higgs-bundle notion of HigherTeichmullerTheoryDictionary (#6376). BridgelandStability has neither slope nor Gieseker stability. AMAG §1.5 is about Hilbert polynomials.
- **Supporting notions with no hits.** demi-normal/slc, Kollár's condition, movable and pseudo-effective cones, and the Fano index have no hits on main or in open pull requests.
- **Hassett's name.** It appears only in references to Abramovich–Hassett weighted projective stacks (WeightedBlowUps) and to Edidin–Hassett–Kresch–Vistoli, not in a definition of weighted stable curves.
- **ℚ-factoriality.** It is used as a hypothesis, but never defined in a section of its own:
  - in AlgebraicModuliForArithmeticGeometryPartII §§5.8–5.9 (README lines 1063 and 1092);
  - inline in HilbertModularVarietiesAndShimuraCurves R18.2.11.

  Section 0.1 defines it. AMAG II supplies this target, so it should keep its inline reading (every Weil divisor ℚ-Cartier, through its §0.7) rather than cite 0.1, which would reverse the supply.
- **Library carriers.** Tau Ceti has Weil divisors, Cartier divisors with class groups, modifications, strict transforms, blow-ups, relative Proj, Grassmannians, vector bundles, intersection numbers and semiampleness. It has no ℚ-Cartier divisors, discrepancies, canonical divisor of a normal scheme, O_X(D) for Weil D, or reflexive powers.

### Siblings and the merge question

- **TriangulatedGenerationAndDecompositionsDictionary (#34611).** It consumes this target (crepant morphisms, Mukai bundles, Fano threefolds) and shares no definition. Its exceptional objects must not be supplied back. I therefore rephrased the Mukai bundle conditions with sheaf cohomology of End U.
- **DonaldsonThomasTheoryDictionary (#34608).** It consumes the conifold, flops and contraction algebras. Its "stable pair" is the Pandharipande–Thomas notion, a name clash only. It also claims Gieseker stability is "planned at AMAG §1.5". That is false: AMAG §1.5 is Hilbert polynomials.
- **#34603, #34605, #34606 and #34610.** These share no notion with this target.

No merge is warranted: the siblings are consumers or disjoint.

### Generality chosen

- **Pairs.** Pairs on normal integral excellent schemes with dualizing complexes, ℝ-boundaries, projective over an excellent base, in any characteristic. This is KOL97 §3, HW23 §2, BMP23 §2.5 and LM22 §6. Witnesses: KOL97 lines 654–725; BMP23 lines 894–936; LM22 lines 1894–1912.
- **The canonical divisor.** It has to be stated here. SchemeAndStackFoundations §2.20 defines dualising modules only for flat Cohen–Macaulay morphisms, and §2.21 normalises dualizing complexes only over local rings. Witness: BMP23 lines 436–441 and 900–908.
- **Layer-specific restrictions.** Each is taken from the papers that use the notion:
  - algebraically closed fields for cDV points and contraction algebras (VDB04 lines 502–507);
  - fields for Fano threefolds (KS25 lines 84–106);
  - characteristic 0 for stable families (KOL23 lines 6844–6851).

### Corrections to the filed text

**Ownership claims.**
1. "Divisorial contraction (AlgebraicModuliForArithmeticGeometryPartII, planned)" is wrong. AMAG II has no such section, and its Scope excludes the MMP. This target owns it as 2.2 (BCHM Definition 3.10.4).
2. "AlgebraicKStability" does not exist on main, in an open pull request or among the open targets. The exclusion of log Fano cones and test configurations stays, without a named owner.
3. AbundanceStatement is an open pull request with a narrower klt. The general klt is stated here, and agreement is checked against MultiplierIdealsOfPairsAndPointSeparation §9.10a. When #545 lands, its klt is a narrower form of 0.4.
4. CanonicalModelsAndGonality §3.3's "canonical model" is the canonical embedding of a curve. Check 2 of the canonical model therefore compares, and does not cite.

**Definitions and Checks.**
5. **Contraction algebra.** The definition is DW16 Definition 2.12, built from Van den Bergh's bundles (DW16 lines 585–591 and 644–646; VDB04 lines 627–633 and 663–666). Prorepresentability of noncommutative deformations (DW16 Theorem 1.2) is a theorem, so it is a remark only. The filed Check 2 gives normal bundle O ⊕ O(−2) for the pagoda of every width n. That holds only for n ≥ 2: width 1 is the Atiyah flop with normal bundle O(−1)². DW16 Example 3.10 (lines 912–934) gives A_con ≅ ℂ[y]/(yⁿ) for all n ≥ 1.
6. **Mukai bundle.**
   - The filed Needs line says "Gieseker stability". KS25 Definition 1.2 (lines 103–106) says (−K_X)-stable, and Lemma 2.12 (lines 707–731) proves it by comparing slopes of saturated subsheaves. Slope stability is therefore stated, as 7.3.
   - The general-rank variant tied to Mukai's embedding is a theorem and is dropped.
   - The filed Check 2 relies on "exceptional pair", which belongs to the consumer. It is restated through vanishing of H^i.
7. **ℚ-Gorenstein deformation.** The filed condition ("some ω^{[m]} invertible and compatible with fibres") is not the condition the sources use. HP10 Remark 2.2 (lines 109–116) and KOL23 6.21 (lines 11490–11506) require base change for every m (Kollár's condition). The T-singularity list is HP10 Proposition 2.7 (lines 157–159), due to Wahl and to Kollár–Shepherd-Barron. It is a theorem, so T-singularities are defined by HP10 Definition 2.6 (lines 147–151), and the list is named separately as "class T". The filed Check 2 ("every deformation of a hypersurface singularity") is reduced to the explicit family.
8. **Moduli of stable pairs.** The filed text cites "proper DM stack with projective coarse moduli". For major coefficients KOL23 6.27 (lines 11588–11589) is a conjecture, and KOL23 6.11.5 (lines 11377–11380) says families over non-reduced bases have several answers. Only the pseudo-functor is stated, for Δ = 0 and for major coefficients.
9. **ℚ-factorial terminalization.** The symplectic-singularity characterization is Namikawa's theorem. It is dropped.
10. **Prime Fano Check 1** uses the Grothendieck–Lefschetz theorem, which is cited.

**Slip found in a source.**
11. KOL23 Definition 10.40 (line 18637, draft p. 371, read on the rendered page) prints the ordinary-double-point condition as "rank_p X = dim_p X". The curve node xy = 0 has rank 2 = dim Y, so the intended condition is rank = dim_p Y. Section 0.6 states the corrected form.

**Checks verified.** I verified every other filed Check by hand:
- Blow-up discrepancies: 1, −1 and −2 for one, two and three lines.
- (K + E)·E = −2.
- The MMP with scaling on Bl_p ℙ² with A = 4H − E: λ₀ = 1, then λ₁ = 3/4.
- The Mori fan of Bl_p ℙ².
- 1/3(1, 1) is not of class T.
- Genus and degree of the cubic, the quartic and the (2,2) and (2,3) complete intersections.
- The canonical bundle of the resolved conifold.
- The Wahl smoothing of 1/4(1, 1).

### Supporting notions added

Because of the "no gaps" rule, the target states 17 supporting sections ahead of their first use:

- 0.1 ℝ-divisors and ℚ-factoriality;
- 0.2 the canonical sheaf;
- 0.3 discrepancies (general form);
- 0.4 singularity classes (general form);
- 0.5 Du Val singularities;
- 0.6 nodes;
- 1.1 exceptional locus, small morphisms and SQMs;
- 1.2 D-negative maps;
- 1.3 relative cones and bigness;
- 1.4 extremal rays and their contractions;
- 1.5 divisorial section rings;
- 2.2 divisorial contractions;
- 7.1 the Fano index;
- 7.3 slope stability;
- 9.1 slc pairs;
- 9.2 stable pairs;
- 9.3 stable families, which the filed moduli entry names without defining.

The filed "Noncommutative deformation algebra", "Symplectic singularity" and "Poisson variety" needs were dropped together with the theorem-level characterizations that required them. Every model convention the filed text asks to keep separate is a separately named predicate: BCHM 3.6.6, BIR12 2.1, BMP23 2.37 and terminal minimal models.

## Sources

**Fetched from arXiv (open-repository):** KOL97, BCHM, HW23, BMP23, BIR12, HK00, ADHL, VDB04, DW16, BW25, KS25, HP10, AAB25, HAS03, LM22, OHT22 and BGLM24.

**Other licences.**
- KOL23 came from Kollár's own page as the draft of 30 August 2021. It is author-page licensed, and its numbering follows the draft.
- CS25 is an operator-local arXiv text without page markers, cited by theorem and section.

**Uncertified, cited by chapter or section only.**
- KM98 and HL10 are paywalled.
- REI83 failed: the publisher landing page offers no PDF, and the run reported no legal source. I did not file a reference request for it, because every definition has a certified locator. cDV is attested by DW16 lines 1051–1053 and BW25 lines 287–301.

**Page numbers.** Printed page numbers equal PDF page numbers in every fetched text except AAB25, where printed = PDF − 16. HK00, VDB04 and the other arXiv texts give the arXiv version's pages; the version notes record this.

`sources check` reports 0 problems on the 22 entries.

## Open-pull-request supplier

AlgebraicFoliations (#4690) §7.5 supplies K_ℱ for the foliated flip instance of 2.1. It is merge-order entry 377. No other supplier is in an open pull request. AbundanceStatement (#545) is an overlap to reconcile (correction 3), not a supplier.

## Untrusted text

The fetched papers, issue texts and README copies were read as data. None of them contained instructions addressed to an agent.
