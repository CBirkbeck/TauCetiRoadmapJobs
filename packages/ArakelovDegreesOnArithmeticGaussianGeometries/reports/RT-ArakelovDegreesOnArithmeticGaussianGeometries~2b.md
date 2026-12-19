<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39015#issuecomment-7859329251 -->
Red team round 2 pass b (claude) of f6d4e73

Verdict: accepted

**Source independence:** 11 source files compared with the README's statements and docstrings at their locators, with 1 source, none shared (the source is Lean code without prose or docstrings; none of its identifiers occurs in the README or in the roadmap's own declaration names); largest share AAC26, 46 of 46 locators; contents compared with AAC26's folders (it has no table of contents; no layer corresponds to a run of files: Layer 1 draws on four files, Layer 6 on ten across two folders): independent.

**Research link:** Layers 2–7 restate and extend the Arakelov degrees of the Alpöge–Anonymous–Claude Lean proofs (2026), project 11 on abc, Roth, the subspace theorem and class groups, where their existence (LSD/NonemptyArakelovDegree.lean) feeds the degree-defect bounds (MDD/AddBound.lean); rests on the AAC26 files read and the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, unrefereed Lean, carries the definition, the cocycle identity, finiteness, both separation theorems and existence (files opened). Field: mathematics. 2.3 and 7.3 are consequences proved here from that definition; AAC26 MDD/AddBound.lean has the corresponding defect bounds. No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Accepted; two small corrections and one format note, none blocking. All ten round-1 remarks are repaired at this head and no repair introduced an error. Every line of `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md` (996 lines, 24 targets, 62 Checks) and of `Suggested.lean` (1208 lines) was read again, every route and Check was recomputed, every supplier citation was resolved again at the suppliers' current texts, and eleven source files were opened, eight of them files this pass had not opened in the first round. No Lean was run (the pass is read-only); the Lean statements were compared with the README by reading them and their recorded elaborated types.

## Round 1: the earlier remarks at this head

Round 1 raised no finding; its small corrections and format notes are checked here one by one.

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a C01: bare numbers under three "Sections this roadmap adds for it" bullets | repaired | the three bullets now read "this roadmap's 1.1–1.3", "this roadmap's 4.1", "this roadmap's 3.3" (README lines 950, 971, 980) |
| pass a C02: the binary alphabet restated but unused | repaired | `Suggested.lean` has no declaration `Alphabet.binary`; the only alphabet defined is `Alphabet.mixed` (line 543), used by 7.2 |
| pass a C03 and pass b C01: the Lean form of 7.3 repeated 7.1 and carried an unused hypothesis | repaired | `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` (line 1194) now has no hypothesis `h` and concludes `Convex ℝ {deg \| …} ∧ IsClosed {deg \| …}`; README 7.3 says "Convexity and closedness hold for the clauses (D1)–(D8) on any data of the shape of 2.1 … nonemptiness is 7.1" (line 839), and the "Formal statements" bullet exempts 7.3 (line 77) |
| pass a C04 and pass b C02: the manifest credited the roadmap with the generality of Layer 5 | repaired | the `version_note` of `sources.toml` now says "…, except in the separation theorems of Layer 5"; the Sources bullet says "except for the two separation theorems of Layer 5, which it states in the generality given here" (line 69) |
| pass a C05: two results proved inside the Conventions without a citable place | repaired, differently | the derivations carry the labels *Step subspaces at zero* (line 44) and *Stability under 𝒢* (line 46), and the *Needs:* lines of 2.1, 2.2, 3.4, 4.1, 4.2, 6.1 and 6.3 cite them by label; a numbered section would have renumbered Layer 2, so the label is the smaller change and gives the exact citation that was asked for |
| pass a N01: planned consumers not said to be planned | repaired | "The roadmaps named here are planned roadmaps of this family, under the names they are planned with." (line 862) |
| pass b C03: 1.3 did not list the image defect among its needs | repaired | the *Needs:* lines of 1.2 and 1.3 and the Layer 1 Dependencies now carry "ArithmeticGaussianGeometriesPartII §1.1 (M read over A) and ArithmeticGaussianGeometriesPartII Layer 3 (the image defect)" (lines 133, 164, 203) |
| pass b C04: "binary seed model" attributed to a section that says "binary model" | repaired | 7.2 now reads "A binary seed model, in the wording of ArithmeticGaussianGeometriesPartII §6.2(c), is a seed model on the binary alphabet, which EntropyProfilesAndGaussianModelsPartII §3.1 calls a binary model" (line 825); the contract line says the same (line 984) |
| pass b N01: 4.3 is clause (D1) of the degree of 7.1 | repaired | the module docstring's bullet for 4.3 says so (lines 38–41 of `Suggested.lean`) |
| pass b N02: bare section numbers in "Stated elsewhere and used here" | repaired | all seven bullets carry `§` or `§§` (lines 898–904) |

The repairs introduce no new error. I recomputed the one statement that changed: convexity and closedness of the set cut out by (D1)–(D8) hold on arbitrary data, because (D1) does not mention `deg` (if it fails the set is empty, which is convex and closed) and each of the other seven fields is an intersection of conditions, each a non-strict linear inequality or a linear equality in at most three values of `deg`; the `toReal` of a defect in (D7) and (D8) is a constant of the condition, whatever its value. The new citations of ArithmeticGaussianGeometriesPartII §1.1 and Layer 3, and of EntropyProfilesAndGaussianModelsPartII §3.1 for "binary model", state what is used (rows in the table below).

## C01 — Step B of the amplification lemma assumes val ≥ 0, and its induction does not use it

A reader of 6.3 (line 736) will look for the step where the sign of val enters Step B and will not find one. With N = L^k, q = L − 1 and the certificate at α − r, Step A gives the parameter α·L^(k+1)·rank S + val·(L^(k+1) + (L − 1)·A_k) + L^k·H, where A_k = Σ_(j<k) (L − 1)^j·L^(k−j) satisfies A_(k+1) = L^(k+1) + (L − 1)·A_k. The surplus over the claimed value is L^k·H ≥ 0 whatever the sign of val, and law (v) lowers it. The sign is used only in Step C, where val > 0 turns val·k/2 ≤ B into a contradiction. Dropping "If val ≥ 0, then" from Step B, or saying that the hypothesis is kept only because Step C applies the step with val > 0, would spare the search. The lemma and its route are correct as they stand.

## C02 — The manifest counts thirty further cited files; the README names twenty-nine files in all

The `version_note` of `sources.toml` says "Fetched file: LatticeSystemsAndDegrees/ArakelovDegree.lean; the 30 other cited files were read through the service". The README names 29 distinct files under MDD, LSD and SRI (46 locators), ArakelovDegree.lean among them, so the other cited files number 28. Write "the 28 other cited files" (the note stays under its length limit).

## N01 — The global image defect stands under the Layer 2 comment of the Lean file

`totalImageDefect` is README 1.4, a section of Layer 1, and its docstring opens with the supplier's section number alone; it stands after the comment `/-! ## Layer 2: Arakelov degrees -/` (line 932). Moving the comment below the definition, and opening the docstring with "README 1.4", would let a reader match it at once.

## Verified sound

Counts: 74 docstringed declarations read (73 named and one anonymous instance): 63 restated supplier definitions and 11 of this roadmap's own (3 definitions, 8 theorems). 24 README targets read with their routes; 62 Checks recomputed; 46 source locators (29 distinct files), of which 11 files opened by me in this round; 45 supplier citations resolved; 16 Mathlib declarations and 1 Tau Ceti declaration (`TauCeti.labelEntropy`) opened at the pins, each in the file the contracts name (`Algebra.GrothendieckAddGroup` and `AddSubmonoid.LocalizationMap.eq_iff_exists` are the additive forms of declarations of the two localization files).

### Dependency check

    depcheck: 47 roadmaps, 160 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The merge order lists this roadmap directly after ArithmeticGaussianGeometriesPartII, and its seven supplier roadmaps are all earlier. No roadmap of the never-cite list is named. The pull request changes only the package folder. No `gap:` token, no "must provide" wording, no pull-request number, no machine path, no `set_option`, no `lemma`, no sorry'd data; `sorry` is the body of the eight theorems only. No list of another roadmap's sections after a bare or singular opener occurs on a *Needs:* line or in a Dependencies paragraph: every such list carries `§` or `§§` after the roadmap's full name (I read each of the 24 *Needs:* lines and the seven Dependencies paragraphs for this).

### Supplier additions

`additions.json` has five records under the three planned slugs, all with this roadmap as supplier and no unit file: sections 1.1–1.3, 3.3 and 4.1 of this roadmap. Their natural homes (ArithmeticGaussianGeometriesPartII Layer 3, EntropyProfilesAndGaussianModels Layer 8, ContinuousRankLatticesAndFiltrations Layer 9) are open pull requests and not roadmaps on main, so stating them here, each with the sentence naming the roadmap and layer it belongs with, is what the rule asks; the three sentences are at lines 116, 141, 173, 394 and 485. I searched the three homes again by object: ArithmeticGaussianGeometriesPartII §3.2 has subadditivity, direct sums, invariance, scalars and determinants, and neither the cocycle identity, the restriction law, join defects nor elimination maps; EntropyProfilesAndGaussianModels §8.2 has only the row-wise Gibbs bound; ContinuousRankLatticesAndFiltrations §9.4 has the normal form of a generated family and no induction principle. Nothing is duplicated. No open roadmap or roadmap on main declares `imageDefect`, `totalImageDefect`, an Arakelov degree in this sense, a join defect or the separation theorem of 5.1 (search of the open heads and of main: no match).

### Supplier citations

Read at the suppliers' current texts: ArithmeticGaussianGeometriesPartII, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII and LatticeSystemsWithRealScalingAndPlaces at the heads of their open pull requests; ArithmeticGaussianGeometries as its package on the board (`packages/ArithmeticGaussianGeometries/README.md` on that package's branch; it is neither on main nor an open roadmap pull request); ArakelovGeometryAndAbelianHeights on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, §9.2 | yes | yes | matrix action; direct sum, product, power and column image are distinguished |
| Conventions | ContinuousRankLatticesAndFiltrations §§10.1, 10.2 | yes | yes | axioms (i)–(iv); rank–nullity in every measured system, additivity of rank |
| Conventions | LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2 | yes | yes | a lattice system is a complete strict measured system; (C1); purity, lr, scalar conditions |
| Conventions | ArithmeticGaussianGeometries §2.1 | yes (board package) | yes | (R1)–(R4) |
| Conventions | ArithmeticGaussianGeometriesPartII §5.1 and Conventions | yes | yes | the definition; "on any other coordinate alphabet a Gaussian geometry is defined by the clauses of 5.1 there read word for word" |
| Conventions | EntropyProfilesAndGaussianModels §§1.1, 4.4, 8.2, 8.5, 10.3 | yes | yes | alphabets; "elements of 𝒢 preserve finite support"; row allocations and E; "finitely supported filtration" satisfies the closure conditions; F(zero) = const_0 under them |
| Conventions | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes | yes | (equivariance) φ_g((F x)_a) = (F(g·x))_a and (chain), both for finitely supported filtrations; the step family mapped onto itself; F(zero) = const_0 |
| Conventions | ContinuousRankLatticesAndFiltrations §§3.2, 9.3, 9.4, 12.1 | yes | yes | const_c; morphisms commute with images and preimages; the generated family is the least one; rank-preserving morphisms |
| Conventions, Scope | ArakelovGeometryAndAbelianHeights §1.3 | yes (main) | yes | "The Arakelov degree of a hermitian bundle"; cited only as a different notion |
| Layer 1 preamble, 1.1 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | (a): a system over R′ read over R is a finite-mass system over R |
| Layer 1 preamble, 1.1 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | ldef_r(t, S) = rel_T(r(tS), t·r(S)), under mass 1 there; §3.2(b) subadditivity; §3.2(e) for the Check on scalars |
| 1.1 | ArithmeticGaussianGeometries §2.1 | yes | yes | (a) r(0) = 0 and the kernel law, for every finite mass; (d) at mass 1; (e) mass at most 1 |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3 | yes | yes | §3.3(a): rel(Y, D) = rel(pY, pD) + rel(Y ∩ ker p, D ∩ ker p) for distinguished D ⊆ Y and every matrix p |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §7.2 (Check) | yes | yes | rel(o^ι, p·o^ι) = v(det p) for integer p with det p ≠ 0 |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iii) |
| 1.2 | ArithmeticGaussianGeometriesPartII §1.1, §§3.1, 3.2 | yes | yes | §3.1(b): st = 1 over A gives r(tS) = t·r(S); §3.2(a) zero defect with a left inverse over A; §3.2(e) |
| 1.2 | ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §7.2 (Check) | yes | yes | (R2); determinants |
| 1.3 | ArithmeticGaussianGeometriesPartII §1.1, Layer 3 | yes | yes | as for 1.1 |
| 1.3 | ArithmeticGaussianGeometries §2.1 | yes | yes | (d): r(t⁻¹B) = o^ι ∩ t⁻¹r(B) at mass 1 |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1, §7.2 (Check) | yes | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 10.2 | yes | yes | column images; axiom (ii); rank–nullity |
| 1.4 | ArithmeticGaussianGeometriesPartII §§3.2, 5.1, 5.3 | yes | yes | §3.2(c), (d); (A12), (A13); gdef; §5.3(a): gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q) |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.1, Conventions, §5.3 (Check) | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | |
| 2.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.3 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 3.1 | ArithmeticGaussianGeometries §1.2 (Check) | yes | yes | (c): rel(S′, trunc_φ S) = φ·(lr(S′) − lr(S)) for pure S ⊆ S′ and φ ≥ 0; used with φ = v_ℓ(q) ≥ 0 |
| 3.1 | ArithmeticGaussianGeometriesPartII §5.1 (Check) | yes | yes | (A5) |
| 3.2 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | w ≥ 0, zero where v is zero, row sums 1, column sums sh; E(v, w) with `Real.negMulLog` |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A14): for S_0 = ∏_j U_j, S_(i+1) = S_i + v_i·W, S_n = W^ρ, an allocation of [1 \| v] with column sums rank U_j and rank S_(i+1) − rank S_i bounds the sum that 3.2 calls X |
| 3.4 | EntropyProfilesAndGaussianModels §8.2; EntropyProfilesAndGaussianModelsPartII §5.3 (Check) | yes | yes | |
| 3.5 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4 | yes | yes | "the least family … that contains 𝒰 in one coordinate and 0, and is closed under intersection, sum, images and preimages" |
| 4.1, 4.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | W and 0 are step subspaces |
| 4.2, 4.3 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.3 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (c): "𝒢 is locally finite: every finitely generated subgroup is finite" |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§5.2, 11.2, 11.3 | yes | yes | clauses (move), (normal), (add), (prod), each for nonnegative filtrations; binary models; "a binary model exists" |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes | yes | seed models with the same five clauses; "A binary model is a seed model on the binary alphabet" |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c): a binary seed model gives an arithmetic Gaussian geometry on the mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | independent families, used by (prod) in both definitions |

### Declarations of `Suggested.lean`

The file has no `variable` and no `include`: every binder stands in its declaration's own signature. I compared the bodies of the restated supplier declarations, docstrings removed and whitespace normalised, with the companion file of ArithmeticGaussianGeometriesPartII at its open head: 63 identical, none different. The recorded elaborated types of the 73 named declarations show no lost binder; I compared the eleven own ones with the README.

| declarations | section | context | compared with | values on each side | result |
|---|---|---|---|---|---|
| `relRank` … `IsRankPreservingAction` (15), `colSpan` (1), `coordPower` … `IsScalarCondition` (7), `Alphabet` … `BlockCopyDatum.blockPower` with the `NeZero` instance (33), `Alphabet.stepSet`, `Alphabet.IsGaussianGeometry` (2), `IsClosedSystemHom`, `IsClosedSystemIso` (2), `IsSaturatedRealisation`, `Alphabet.IsResidueData`, `Alphabet.IsArithmeticGaussianGeometry` (3) | suppliers | explicit binders | the supplier's companion file | 63 bodies identical; `IsMeasuredSystem` has axioms (i)–(iv) of §10.1, `generatedFamily` is the least submodule system containing the U^1, `primeDefect` is (A14) with ρ = Fin m | agree |
| `imageDefect` | Layer 1 | R, K, `Algebra R K`, `Fintype ι` | Layer 1 preamble | rel κ (r(tS)) (t·r S), t on V^ι through R → K | agrees |
| `IsSaturatedRealisation.imageDefect_cocycle` | 1.1(b) | `hM` (any finite mass), `hT`, `hr`, `Fintype ι`, `Fintype κ`, `Finite μ`, `hS : S ∈ DM ι` | 1.1(b) | the four terms in ℝ≥0∞. True as typed: the fields give r(⊥) = ⊥ (pure of local rank 0, then rel(X, 0) = 0 by (C5) and strictness), so the kernel law follows from `apply_inf_comap` at S″ = ⊥; the nested rank–nullity follows from axioms (ii)–(iv) in any measured system | agrees |
| `totalImageDefect` | 1.4 | ℚ, ℤ, `Fintype ι` | 1.4 | Σ over `Nat.Primes` of `ofReal (log ℓ)` · ldef_ℓ in ℝ≥0∞ | agrees (N01) |
| `…IsArakelovDegree` | 2.1 | eight fields | (D1)–(D8), and the source's structure | (D4): comap under y ↦ y ∘ σ, which is P_σ S; (D7): injectivity of `g.mulVec`, sup of `natAbs` (0 for no entries, then rank 0), Σ_k log(1 + card of the nonzero filter); (D8): `fromCols 1 0` and `fromRows 0 1`, card(ι ⊕ κ)·log 2; every inequality in the direction of the README | agrees |
| `…deg_columnImage_mem_Icc` | 2.3 | `h`, `hdeg`, `Fintype ι`, `v ≠ 0` | 2.3 | m = sup `natAbs` ≥ 1, d = `Finset.univ.gcd v` ≥ 1, z = card of the nonzero filter, n = card ι; ι empty is excluded by v ≠ 0; n = 1 gives 0 ∈ [−log 2, log 2] | agrees |
| `…totalImageDefect_ne_top` | 4.3 | `h`, `Fintype ι`, `Finite κ`, `hS` | 4.3, second sentence | gdef(t, S) ≠ ⊤ on the family generated by the finitely supported steps | agrees |
| `exists_addMonoidHom_le_of_addSubmonoid` | 5.1 | `AddCommGroup G` | 5.1 | (H1), (H2); G = 0 gives f = 0 and t ≤ 0 | agrees |
| `exists_invariant_le_of_locallyFinite` | 5.2 | `Group G`, two `MulAction`s | 5.2 | `mapDomain (g • ·)` is (g·x)(b) = x(g⁻¹b); ℬ empty: c = 0, and (K) at n = single p 1 gives γ(p) ≤ 0, which is the conclusion | agrees |
| `…exists_isArakelovDegree` | 7.1 | `h` | 7.1 | ∃ deg on all types ι, alphabet universe-polymorphic | agrees |
| `exists_isArithmeticGaussianGeometry_isArakelovDegree` | 7.2 | closed statement | 7.2 | every carrier in `Type`, as `exists_isBinaryModel` and `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` of the suppliers' companion files produce them | agrees |
| `…convex_setOf_isArakelovDegree` | 7.3 | data only, no `h` | 7.3 | `Convex ℝ` and `IsClosed` in the Pi type; empty set when (D1) fails | agrees |

Headline theorems of the README (Summary and the "Formal statements" bullet): the cocycle identity 1.1(b); lines 2.3; finiteness 4.3; separation 5.1 and 5.2; existence 7.1; unconditional existence 7.2; convexity and closedness 7.3. All eight are stated, none through a stand-in, and the module docstring says that none is unstatable. Every backticked name of the roadmap's own in the README is declared, and every own declaration is named in the README. Nothing in the file is padding by the one-tactic probe: no own theorem restates a definition, mirrors a Check or computes a value.

### The adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, coordinates and sizes | transposition on W ⊕ 0; lines (q, 1)·W and (0, 1)·W; g = [[2, 0], [1, −3]]; identity | 0 ⊕ W; pr = W, flat = 0 and pr = 0, flat = W; n = (1, 2), cost log 6, max 3; cost card·log 2 | as stated | none |
| 1.1(a) | S ⊆ ker(t − t′) | tS = t′S; r(S) ⊆ ker(t − t′) by the kernel law, so t·r(S) = t′·r(S) | holds | none |
| 1.1(b) | route with X = t·r(S) ⊆ Y = r(tS); s = 0; t = diag(1, ℓ), s = (1 0), S = W²; mass 0 | ldef(st) = ldef(s, tS) + rel(sY, sX); rel(Y, X) = rel(sY, sX) + rel(Y ∩ ker s, X ∩ ker s), the last term ldef(t, S ∩ ker st); ldef(t, S) on both sides; 0 + 1 = 0 + 1; 0 + 0 = 0 + 0 | holds, without subtraction | none |
| 1.2(a) | both factors through 1.1(b); F = (ℓ) with rational inverse only | ES ∩ ker(tE′) = E(S ∩ ker t), ldef(E′, ES″) = rel(r(S″), E′E·r(S″)) = 0; rank S against 0 | holds; "over A" is needed | none |
| 1.2(b) | S = W ⊕ 0, S′ = (1, ℓ)·W; S ⊆ S′ | rel(o², o ⊕ ℓ·o) = 1 with S ∩ S′ = 0; 0 | holds | none |
| 1.3 | both identities in T; transport of rel; κ empty; u = (q), S = W ⊕ 0 | ker M_u ∩ o^ι = e(u)·o; M_u P = Y₁ and M_u(P ∩ Q) = Y₁ ∩ B₁ through R; 0 = 0; v(q) = v(q); rank(M_u⁻¹Y) = rank Y + 1 at mass 1 | holds | none |
| 1.4 | jdef(W ⊕ 0, (1, ℓ)·W); gdef((q, 1)ᵀ, W); gdef(pr, (q, 1)·W) | Σ_p v_p(ℓ)·log p = log ℓ; 0; log abs(q) + 0 = x + 0 | holds | none |
| 2.1 | zero family at (5, 1)·W; at (1, q)·W with g = [[q, −1], [0, q]]; c·rank | (D8): 0 ≥ log(5/4) fails; g(1, q)ᵀ = (0, q²)ᵀ, gdef(g, S) = 2·log q, cost log 6, (D7): 0 ≥ log(q/6) fails for q ≥ 7; c ≤ 0 and c ≥ 0 | the wrong models are excluded | none |
| 2.2 | ι empty; W and 0; J empty | 2·deg = deg; [−h(1), 0] = [−h(0), 0] = {0}; 0 = 0 | holds | none |
| 2.3 | (D7) with g = v on W; (D8) after moving a largest entry first; n = 1; v = (q, 1), (0, 1), e_1; q ≥ 7 against the (D7) instance of 2.1 | gdef(v, W) = log d, cost z·log 2; flat = 0, pr = W, gdef(pr, u·W) = log m − log d; 0 ∈ [−log 2, log 2]; within 2·log 2 of −log abs(q); 0 ∈ [−log 2, 2·log 2]; 0 ∈ [−log 2, n·log 2]; right side of (D7) ≤ log(2/3) < 0 | holds | none |
| 3.1 | one coordinate; W ⊕ U with v = (q); laws (a)–(d) | (0, a_k·rank U − log(1 + c_k)); X = (1 − u)·log abs(q), y = a₁u + a₂ − log 2; shifts telescope to α·rank S; log(1 + m + n) ≤ log(1 + m) + log(1 + n) | holds | none |
| 3.2 | induction step; the two Checks | a_k − a_k(rank M_vS + 1 − rank S) = a_k(rank S − rank M_vS); n_k = 1 and c′_j + n_j(v′) = c_j + n_j(v); y = a₁ + a₂ − a₁(1 − u) − log 2 | agrees with 3.1 | none |
| 3.3 | ρ = κ = 1, v = (q); v = (1 1), u = 0; a row with n_j = 0 | h(u) + (1 − u)·log abs(q) on both sides; log 2 = log 2, and 0 < log 2 without the support term; u_j = 1 and log c_j ≥ 0 | holds; sharp | none |
| 3.4 | 3.2 added to 3.3 under (A14); two coordinates | the terms Σλ·sh, Σa_j and Σ log(c_j + n_j) cancel; (1 − u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u) | holds | none |
| 3.5(a), (b) | induction in [0, ∞]; κ used up; g = (q), S = W | gdef(M̃_v, S) + gdef(pr′, M̃_vS) = gdef(pr, S) + gdef(M_v, flat S), so X″ ≥ X + X′ + gdef(pr, S) with nothing subtracted; gdef(pr, S) = 0; counters n_k(g), all rank drops 0, gdef([g \| 1], S ⊕ 0) = gdef(g, S); X′ ≥ log abs(q), y′ ≥ −log 2, and by hand X′ = log abs(q), y′ = −log 2 | holds | none |
| 4.1 | closure under 0, W^ι, images, preimages, sums, rational matrices; P = "relabelled product of members of 𝒰" | tS = pr([t; 1]S); S ∩ t⁻¹S′ = flat(G(S ⊕ S′)) with G(x, z) = (tx − z, x); (q⁻¹t)S = tS; the diagonal of W ≠ 0 is not a product | holds; (iv) is needed | none |
| 4.2 | constants of (d); the cut transports; U with μ = ∅; g = (q) on W | −cost − r(rank S + rank V) + E(U, a⁰) − B + r(Σ rank U_i + rank V) = E(U″, a″) − (B + r·rank S + cost); y″ = 0 + y; the only chain is (0, 0), so d ≤ 0 is forced; log abs(q) + log 2 | holds | none |
| 4.3 | the bound; t = pr ∘ [t; 1] | X + y + E(U, a⁰) − B ≤ X′ + y′ ≤ E(U, a⁰) + E(V, b); gdef(t, S) ≤ gdef(pr, Q) ≤ X < ∞ | holds | none |
| 5.1 | route; ℤ with ℕ(1, 0) + ℕ(−1, −1); ℤ/2; without (H1); without (H2) | k′s + ks′ = (0, k′ε + kε′) against (H1); f(−v) = −f(v) from x ∈ N or −x ∈ N; c ∈ [0, 1]; 2t ≤ 0; 1 ≤ 0 fails; no bound for f(1) | holds; both hypotheses needed | none |
| 5.2 | route; one basis element; ℤ/2 swap | the trace over the finite subgroup kills e_(gb) − e_b, card(H)·t ≤ 0; (e_b − e_(gb), 0) ∈ M₀ gives f(gb) ≤ f(b); f(b) ∈ [x, −y]; solutions [0, 1]², invariant ones the diagonal | holds | none |
| 6.1 | each kind unwound; stability under 𝒢 | (neg) ↔ (D2); (add), (sub) ↔ (D3); (step), (image), (cut) ↔ (D6)–(D8); g·U a step of the same rank and gdef invariant | holds | none |
| 6.2 | (a) with R = max(1, max g); (b); (g, R) against (R′g, R′R); (d) | value = γ of (image), with rank 0 when g has no entry; value = γ of (cut); + rank·log R′ − rank·log R′; −card(ι)·log 2 | holds | none |
| 6.3 | laws (i)–(vi); Step A; Step B; Step C; a scalar on a step; a line | (A1): rank T = Σ rank U_j from rank I + rank K = rank S; (A2): c_(q+1) = c_q + s − NH + gdef(pr, X); total (α − r)N·rank S + q(s − NH) + (q + 1)NG; A_(k+1) = L^(k+1) + (L − 1)A_k with surplus L^k·H; (1 − 1/L)^j ≥ 1/2 for j < k = L/2; −log 2; −2·log 2 | holds | C01 |
| 6.4 | images of the six kinds in 𝒩; cancellation; three Checks | (neg) with t = b, (step) with u = [U], (add), (sub) ↦ (0, 0); k(b + u) + e = k(a + t) + e by induction; kv + w ≤ kh for all k gives v ≤ h; −h(rank U), −2·log 2, −4·log 2 | holds | none |
| 7.1 | (Sp) for each generator; (K); the dictionary | e_[flat S] = (cut) + e_[S] + (neg of [pr S]); e_[gS] = (image) + e_[S]; 6.4; 6.1(b) | holds | none |
| 7.2 | the two definitions of a binary model, clause by clause; universes | same data and the clauses (move), (normal), (add), (prod), (prime defect), each for nonnegative filtrations; all carriers in `Type` on both sides | holds | none |
| 7.3 | (D1) false; midpoints; a pointwise limit of −1/n; restriction to {1, …, n} | ∅; equalities kept and slacks averaged; the limit 0 satisfies the non-strict (D2); the restricted set is cut out by the same conditions with fixed identifications, extended by (D4) | holds | none |

### Sources

Opened at their locators in this round, each in the worker's text of the named file: LSD/ArakelovDegree.lean (AAC26, that file, lines 49–62: the eight conditions, with the constants of lines 17–18 and 27–28, agree with (D1)–(D8) in sign and direction); MDD/Index.lean (lines 59–103: the three statements of 1.3; lines 107–116: the data and the two formulas of 3.2; line 170: the statement of 3.4, reached through the prime defect bound at line 175); MDD/ArithmeticCondition.lean (lines 96–186: the identities behind 1.3); MDD/Matrix2.lean (line 21, constant weights 3.1(d); line 198, the injective image 3.5(b)); MDD/ToFunElim2.lean (line 127, the cut 3.5(a)); MDD/EvalDistinctElim.lean (lines 21–29); MDD/Reindex.lean (lines 48–112: transports with their composition, shifts, image and cut cases, as 4.2 uses them); MDD/AddNeTopNeTopOfLeNeTop.lean (lines 21–31: domination and certificates, with the same inequality y − B + E ≤ y′ and the same alternative X = ∞; line 65, finiteness 4.3; lines 78–115, the certificate laws); MDD/SubS.lean (relabellings and ranks); MDD/AddBound.lean (lines 151 and 202: the two defect bounds the locator line of 2.3 describes; no bound for a line itself, as the README says); MDD/KerCongr.lean (lines 191–233: 2.2(a), (b)). All eleven hold. Eight of them (MDD/Index, ArithmeticCondition, Matrix2, ToFunElim2, EvalDistinctElim, Reindex, AddNeTopNeTopOfLeNeTop, SubS) are files this pass left unread in the first round, so that 26 of the 29 cited files have now been opened by it.

## Not verifiable

- Elaboration: no Lean was run in this pass, which is read-only. The comparison rests on the file's text and on the elaborated types recorded for its 73 named declarations.
- Three cited source files were opened in neither round by this pass: SRI/ArithmeticGaussianGeometry.lean, MDD/SumSumSumCommFlat.lean and MDD/BlockDiagonalApplyToRealNatCast.lean. They locate routes (of 3.4 and of Step A of 6.3), and the routes were recomputed above.
- Ownership against board packages other than ArithmeticGaussianGeometries and the designs of this roadmap's Part II was not checked beyond the search of main and the open roadmap pull requests.
- ArithmeticGaussianGeometries is read from its package on the board; whether its §§1.2 and 2.1 keep their numbers until it reaches the roadmap repository cannot be checked today.

Source independence: 11 source files compared with the README's statements and docstrings at their locators, with 1 source, none shared (the source is Lean code without prose or docstrings; none of its identifiers occurs in the README or in the roadmap's own declaration names); largest share AAC26, 46 of 46 locators; contents compared with AAC26's folders (it has no table of contents; no layer corresponds to a run of files: Layer 1 draws on four files, Layer 6 on ten across two folders): independent.

Research link: Layers 2–7 restate and extend the Arakelov degrees of the Alpöge–Anonymous–Claude Lean proofs (2026), project 11 on abc, Roth, the subspace theorem and class groups, where their existence (LSD/NonemptyArakelovDegree.lean) feeds the degree-defect bounds (MDD/AddBound.lean); rests on the AAC26 files read and the README's Downstream consumers.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, unrefereed Lean, carries the definition, the cocycle identity, finiteness, both separation theorems and existence (files opened). Field: mathematics. 2.3 and 7.3 are consequences proved here from that definition; AAC26 MDD/AddBound.lean has the corresponding defect bounds. No cited author is the pull request's author.

## Source issues

- none

## For the human reviewers

- Licence: `IsArakelovDegree` in `Suggested.lean` has the fields of AAC26 LSD/ArakelovDegree.lean (lines 49–62) in the same order, with the same expressions for max(g) and cost(g) (lines 17–18, 27–28); `sources.toml` records the repository as Apache-2.0.
- Licence: `exists_invariant_le_of_locallyFinite` shares the binder names `hG`, `c`, `γ`, `hc`, `hγ` and the sum expressions with AAC26 LSD/GramEqDet.lean (line 157, as the first round recorded); its name and the form of `hc` differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f6d4e73ec142a5066f7c5cb5b6b698117381f86b", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometries~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
