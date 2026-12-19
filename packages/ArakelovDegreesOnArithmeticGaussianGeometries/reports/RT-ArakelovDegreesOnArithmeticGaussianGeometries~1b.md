<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39015#issuecomment-7858272349 -->
Red team round 1 pass b (claude) of 07cb61c

Verdict: accepted

**Source independence:** 18 source files compared with the README's statements and with 15 of the source's identifiers searched in the README and the Lean file, none shared (the source files carry no prose); largest share AAC26, 46 of 46 locators; contents compared with AAC26's two folders (no table of contents; no layer corresponds to a run of files: Layer 1 draws on four files, Layer 6 on ten across both folders): independent.

**Research link:** Layers 2–7 restate and extend the Arakelov degrees of the Alpöge–Anonymous–Claude Lean proofs (2026), project 11 on abc, Roth, the subspace theorem and class groups, where their existence (LSD/NonemptyArakelovDegree.lean) feeds the degree-defect and filtration-height bounds (MDD/AddBound.lean, MDD/ScalarColumnImage.lean); rests on the AAC26 files read and the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, unrefereed Lean, carries the definition, the cocycle identity, finiteness, both separation theorems and existence (files opened). Field: mathematics. 2.3 and 7.3 are consequences proved here from that definition; AAC26 MDD/AddBound.lean has the corresponding defect bounds. No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Accepted; four small corrections and two format notes, none blocking. Every line of `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md` (994 lines, 24 targets) and of `Suggested.lean` (1233 lines) was read. Each statement, route and Check was recomputed; the values are in the tables below. All 44 supplier citations were opened at the suppliers' current texts, 18 of the 29 cited AAC26 files were opened at their locators, and all 14 Mathlib declarations the routes name were opened at the pin. No Lean was run in this pass (read-only); the Lean statements were compared with the README by reading them and their recorded elaborated types.

There are no findings (R). The remarks below are small corrections and format notes.

## C01 — The Lean statement of 7.3 repeats 7.1 in its first clause and carries a hypothesis its other two clauses do not use

`Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` (`Suggested.lean`, the last theorem) concludes "nonempty ∧ convex ∧ closed". The first clause is word for word the conclusion of `exists_isArakelovDegree` (7.1). The other two hold for the predicate on arbitrary data, as the theorem's own docstring says ("only nonemptiness, which is 7.1, uses the hypothesis `h`"): (D1) does not mention `deg`, and (D2)–(D8) are non-strict linear conditions in finitely many values. So the statement, as an acceptance test, asks for nothing beyond 7.1 that needs the geometry, and an implementer proving convexity and closedness has to carry about forty implicit binders and `h` for no use.

The smallest change: state convexity and closedness of `{deg | IsArakelovDegree A relM e F φ rel r deg}` without `h` (the binders `D`, `o`, `L`, `shift`, `C`, `scale`, `act`, the residue data and `h` then disappear) and leave nonemptiness to 7.1. The README text of 7.3 already says this and needs no change. Keeping the theorem as it is would also be defensible; then the docstring already tells the reader which clause is which.

## C02 — The manifest says the separation theorem "for every abelian group" is the roadmap's own; the source already states it for every abelian group

`sources.toml`, `version_note`, lists among the roadmap's own statements those "for … every abelian group". AAC26 LSD/AddSubmonoidMaximal.lean opens with an arbitrary additive commutative group `V` (AAC26, that file, line 13) and proves the statement of 5.1 at that generality (line 87); LSD/GramEqDet.lean line 157 has 5.2 for every group whose finite subsets generate finite subgroups, as the README's own locator line at 5.2 correctly says. A reader of the errata register or of the manifest would credit the roadmap with a generalisation it did not make. The README itself does not make the claim. Remove "and every abelian group" from that sentence of the `version_note`.

## C03 — The `*Needs:*` line of 1.3 does not list the image defect its statement (a) is about

1.3(a) is the identity rel_T(r(S + e(u)·W), r(S) + e(u)·o) = ldef_r(M_u, S), and 1.3 stands under the mass-one hypothesis "of ArithmeticGaussianGeometriesPartII Layer 3" and uses M read over A. Its `*Needs:*` line (README line 164) and the sentence for 1.3 in the Layer 1 Dependencies (line 203) list ArithmeticGaussianGeometries, LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations only. Add "ArithmeticGaussianGeometriesPartII §1.1 (M read over A) and ArithmeticGaussianGeometriesPartII Layer 3 (the image defect)" to both, as 1.1 has them. No edge of the merge order changes: 1.1 and 1.2 already carry it.

## C04 — 7.2 attributes the term "binary seed model" to a section that calls the object a binary model

README line 825: "A binary seed model is a seed model on the binary alphabet (EntropyProfilesAndGaussianModelsPartII §3.1)." That section defines "a binary model" as a seed model on the binary alphabet; "binary seed model" is the wording of ArithmeticGaussianGeometriesPartII §6.2(c). The identification the paragraph then makes (the binary model of GaussianModelsFromPlanarPricesPartII §11.2 has the data and the five clauses of EntropyProfilesAndGaussianModelsPartII §3.1) is correct: I compared (move), (normal), (add), (prod) and (prime defect) in both texts. Write "A binary seed model, in the wording of ArithmeticGaussianGeometriesPartII §6.2(c), is a seed model on the binary alphabet, which EntropyProfilesAndGaussianModelsPartII §3.1 calls a binary model."

## N01 — `totalImageDefect_ne_top` (4.3) is clause (D1) of the degree that 7.1 gives

Given `h`, the conclusion of `totalImageDefect_ne_top` is the first field of any witness of `exists_isArakelovDegree`. This is by design (2.1 keeps (D1) as a clause so that Layer 2 does not depend on Layers 3 and 4, and 4.3 is an input of 7.1), and both are headline statements; a sentence in the module docstring saying that 4.3 is what makes (D1) hold would spare a reader the question.

## N02 — "Scope and ownership" cites supplier sections by bare numbers

The list "Stated elsewhere and used here" (README lines 896–902) writes "(3.3(a))", "(3.2)", "(9.1–9.4)" after a roadmap's name, where every `*Needs:*` line and Dependencies paragraph writes `§`. The `*Needs:*` lines and Dependencies paragraphs are all in the signed form (I read each one); only this list differs. Writing `§` there too would make the README uniform.

## Verified sound

Counts: 75 docstringed declarations read (the 74 named ones and one anonymous instance), 24 README targets read with their routes, 46 file locators into AAC26 (29 distinct files) of which 18 files opened, 62 Checks recomputed, 44 supplier citations opened, 14 Mathlib declarations and 1 Tau Ceti declaration (`TauCeti.labelEntropy`) opened at the pins.

### Dependency check

    depcheck: 47 roadmaps, 160 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The merge order has ArithmeticGaussianGeometriesPartII immediately before this roadmap; all seven suppliers are earlier.

### Supplier citations

Suppliers were read at their current texts: ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII and GaussianModelsFromPlanarPricesPartII at the heads of their open roadmap pull requests; ArithmeticGaussianGeometries as the package on the board (`packages/ArithmeticGaussianGeometries/README.md` on its own branch; it is on neither main nor an open roadmap pull request, and is in the merge order two places before this roadmap); ArakelovGeometryAndAbelianHeights on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, §9.2 | yes | yes | matrix action; direct sum, product, column image |
| Conventions | ContinuousRankLatticesAndFiltrations §§10.1, 10.2 | yes | yes | axioms (i)–(iv); rank–nullity in every measured system |
| Conventions | LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2 | yes | yes | lattice systems; closed systems; purity, lr, scalar conditions |
| Conventions | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4) |
| Conventions | ArithmeticGaussianGeometriesPartII §5.1, Conventions | yes | yes | 𝔄; Gaussian geometries on every coordinate alphabet |
| Conventions | EntropyProfilesAndGaussianModels §§1.1, 4.4, 8.2, 8.5, 10.3 | yes | yes | alphabets; 𝒢 preserves finite support; row allocations; closure conditions; F(zero) = const_0 |
| Conventions | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes | yes | clauses (chain), (equivariance); step family stable; F(zero) = const_0 |
| Conventions | ContinuousRankLatticesAndFiltrations §§3.2, 9.3, 9.4, 12.1 | yes | yes | const_c; morphisms; generated family is the least one; rank-preserving actions |
| Conventions, Scope | ArakelovGeometryAndAbelianHeights §1.3 | yes | yes | "The Arakelov degree of a hermitian bundle"; named only as a different notion |
| 1.1 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | 1.1(a): a system read over R |
| 1.1 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | ldef_r = rel_T(r(tS), t·r(S)); §3.2(b) subadditivity; §3.2(e) under mass 1, as the Check says |
| 1.1 | ArithmeticGaussianGeometries §2.1 | yes | yes | (a) r(0) = 0 and the kernel law; (d) at mass 1; (e) mass ≤ 1 |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3 | yes | yes | §3.3(a) is stated for distinguished D ⊆ Y, which covers X ⊆ Y closed |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §7.2 (Check) | yes | yes | rel(o^ι, p·o^ι) = v(det p) |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iii) |
| 1.2 | ArithmeticGaussianGeometriesPartII §§3.1, 3.2 | yes | yes | §3.1(b) split images; §3.2(a) zero defect with a left inverse over A; §3.2(e) |
| 1.2 | ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §7.2 (Check) | yes | yes | (R2); determinants |
| 1.3 | ArithmeticGaussianGeometries §2.1 | yes | yes | (d): r(t⁻¹B) = o^ι ∩ t⁻¹r(B) at mass 1 |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1, §7.2 (Check) | yes | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 10.2 | yes | yes | axiom (ii); rank–nullity |
| 1.4 | ArithmeticGaussianGeometriesPartII §§3.2, 5.1, 5.3 | yes | yes | §3.2(c), (d); (A13); gdef; §5.3(a) product formula |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.1, §5.3 (Check) | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | |
| 2.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.3 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 3.1 | ArithmeticGaussianGeometries §1.2 (Check) | yes | yes | (c): rel(S′, trunc_φ S) = φ·(lr S′ − lr S) for pure S ⊆ S′, φ ≥ 0 |
| 3.1 | ArithmeticGaussianGeometriesPartII §5.1 (Check) | yes | yes | (A5) |
| 3.2 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | row allocations of (v, sh), E(v, w) |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A14), with the column sums 3.3 needs |
| 3.4 | EntropyProfilesAndGaussianModels §8.2; EntropyProfilesAndGaussianModelsPartII §5.3 (Check) | yes | yes | |
| 3.5 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4 | yes | yes | |
| 4.1, 4.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | W and 0 are step subspaces |
| 4.2, 4.3 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.3 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (c): every finitely generated subgroup of 𝒢 is finite |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§5.2, 11.2, 11.3 | yes | yes | model clauses; binary models; "a binary model exists" |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes | yes | the term there is "binary model" (C04) |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c): from a binary seed model, on the mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | independent families |

### Supplier additions

`additions.json` records five units under three slugs, all with this roadmap as supplier and no unit file: 1.1–1.3, 3.3 and 4.1 are sections of this roadmap, each with the sentence saying where it belongs (ArithmeticGaussianGeometriesPartII Layer 3, EntropyProfilesAndGaussianModels Layer 8, ContinuousRankLatticesAndFiltrations Layer 9). All three natural homes are open pull requests, not roadmaps on main, so stating the units here is the rule. No `gap:` token and no "must provide" wording occurs in the README, the Lean file or the manifest. I searched the three suppliers for each statement by object (cocycle or kernel correction term of ldef; an entropy bound for allocations of [1 | v]; an induction principle for generated families): ArithmeticGaussianGeometriesPartII §3.2 has subadditivity only, EntropyProfilesAndGaussianModels §8.2 has the Gibbs bound E(v, w) ≤ Σ_j log Σ_i abs(v_ji) only, ContinuousRankLatticesAndFiltrations §9.4 has the normal form only. None is duplicated.

### Declarations of `Suggested.lean`

The file has no `variable` or `include` line: every binder is in each declaration's own signature. The 64 restated supplier definitions were compared, body for body after whitespace normalisation, with the companion file of ArithmeticGaussianGeometriesPartII at its open head: 64 identical, 0 different, as the module docstring says.

| declarations | section | context | compared with | result |
|---|---|---|---|---|
| `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem`, `IsStrictCompleteSystem`, `supConv`, `constFiltration`, `filtrationDilation`, `generatedFamily`, `IsRankDense`, `IsSystemHom`, `IsRankPreservingAction` (15) | ContinuousRankLatticesAndFiltrations | explicit binders | supplier's companion text | identical bodies; `IsMeasuredSystem` fields are axioms (i)–(iv) of §10.1 |
| `colSpan` (1) | RealisationOfMatrixRankFunctionals §1.3 | explicit | same | identical |
| `coordPower`, `coordSum`, `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace`, `closedLocalRank`, `IsScalarCondition` (7) | LatticeSystemsWithRealScalingAndPlaces | explicit | same | identical; (L1)–(L7), (C1)–(C7) read against §§3.1, 4.1 |
| `Alphabet` … `HasGaussianQuadrants`, the `NeZero` instance, `BlockCopyDatum.blockPower` (34) | EntropyProfilesAndGaussianModels | explicit | same | identical; `IsRowAllocationOf` and `allocationEntropy` are §8.2 |
| `Alphabet.stepSet`, `Alphabet.IsGaussianGeometry` (2) | EntropyProfilesAndGaussianModelsPartII §5.1 | explicit | same | identical; eight clauses as in §5.1 |
| `IsClosedSystemHom`, `IsClosedSystemIso` (2) | RealisationOfMatrixRankFunctionalsPartII §3.1 | explicit | same | identical |
| `IsSaturatedRealisation` (1) | ArithmeticGaussianGeometries §2.1 | A, K, `Algebra A K` explicit | §2.1 | monotone, (R1) as two fields, (R2)–(R4) |
| `Alphabet.IsResidueData`, `Alphabet.IsArithmeticGaussianGeometry` (2) | ArithmeticGaussianGeometriesPartII §§4.1, 5.1 | explicit | same | identical; `primeDefect` is (A14) with ρ = Fin m |
| `imageDefect` | Layer 1 | R, K, `Algebra R K`, `Fintype ι` | README Layer 1 preamble | rel κ (r(tS)) (t·r S), t through R → K: as README |
| `totalImageDefect` | 1.4 | `Fintype ι` | README 1.4 | Σ over `Nat.Primes` of ofReal(log ℓ)·ldef_ℓ in [0, ∞]: as README |
| `IsSaturatedRealisation.imageDefect_cocycle` | 1.1(b) | `hM` finite mass (any mass), `hT` closed system, `hr`, `Fintype ι`, `Fintype κ`, `Finite μ`, `hS : S ∈ DM ι` | README 1.1(b) | same four terms, same generality (no mass hypothesis) |
| `…IsArakelovDegree` | 2.1 | eight fields | (D1)–(D8) | each field read against its clause; max(g) is a `Finset.sup` of `natAbs` (0 on no entries, and Lean's log 0 = 0 matches "the term is 0 when ι is empty"); e·S is the comap under y ↦ y ∘ σ; pr and flat by `fromCols 1 0`, `fromRows 0 1` |
| `…deg_columnImage_mem_Icc` | 2.3 | `h`, `hdeg`, `Fintype ι`, `hv : v ≠ 0` | README 2.3 | m = sup natAbs, d = `Finset.univ.gcd v` (normalised, ≥ 1 for v ≠ 0), z = card of the nonzero filter, n = card ι: as README |
| `…totalImageDefect_ne_top` | 4.3 | `h`, `Fintype ι`, `Finite κ`, `hS` step-generated | README 4.3, second sentence | as README (N01) |
| `exists_addMonoidHom_le_of_addSubmonoid` | 5.1 | `AddCommGroup G` | README 5.1 | (H1), (H2), conclusion: as README |
| `exists_invariant_le_of_locallyFinite` | 5.2 | `Group G`, two `MulAction`s | README 5.2 | `hc` with `Finsupp.mapDomain (g • ·)` is (g·x)(b) = x(g⁻¹b); (K), (Sp), invariance: as README |
| `…exists_isArakelovDegree` | 7.1 | `h`, alphabet universe-polymorphic | README 7.1 | as README, every coordinate alphabet |
| `exists_isArithmeticGaussianGeometry_isArakelovDegree` | 7.2 | closed statement, all types in `Type` | README 7.2 | mixed alphabet; same universes as the existence statements of ArithmeticGaussianGeometriesPartII and GaussianModelsFromPlanarPricesPartII |
| `…convex_setOf_isArakelovDegree` | 7.3 | `h` | README 7.3 | true; C01 |

Headline theorems of the README (Summary and the "Formal statements" bullet): cocycle identity 1.1(b); lines 2.3; finiteness 4.3; separation 5.1 and 5.2; existence 7.1; unconditional existence 7.2; convexity and closedness 7.3. All eight are stated; the module docstring says none is unstatable. No headline is absent and none goes through a stand-in. Every backticked name of the README's own is declared, and every own declaration is named in the README. No `set_option`, no `lemma`, no sorry'd data, no `#eval`; `sorry` occurs only as the body of the eight theorems.

### The adversarial pass

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions, sizes | g = [[2,0],[1,−3]]; identity; (1,2)ᵀ; (1 −1) | n = (1,2), cost = log 2 + log 3, max 3; cost card·log 2; injective; kernel (1,1) | as stated |
| Conventions, coordinates | transposition on W ⊕ 0; lines (q,1)·W, (0,1)·W | 0 ⊕ W; pr = W, flat = 0; pr = 0, flat = W | as stated |
| 1.1(b) cocycle | route recomputed with X = t·r(S), Y = r(tS); s = 0; t = diag(1,ℓ), s = (1 0), S = W² at mass 1; mass 0; scalars q, q′ | chain sX ⊆ sY ⊆ r(stS), kernel term r(t(S ∩ ker st)) against t·r(S ∩ ker st); 0 + ldef(t,S) both sides; 0 + 1 = 0 + 1; 0 + 0 = 0 + 0; (v(q) + v(q′))·rank S both sides | true, in [0, ∞] with no subtraction |
| 1.1(a) restriction | t − t′ vanishing on S | tS = t′S and t·r(S) = t′·r(S) by the kernel law for t − t′ | true |
| 1.2(a) split maps | both factors through 1.1(b); F = (ℓ) with rational inverse only | ldef(F,tS) = 0 and kernel term 0; ES ∩ ker(tE′) = E(S ∩ ker t), ldef(E′, ES″) = 0; rank S against 0 | true; the negative control separates |
| 1.2(b) joins | S = W ⊕ 0, S′ = (1,ℓ)·W; S ⊆ S′ | rel(o², o ⊕ ℓ·o) = 1 though S ∩ S′ = 0; 0 | true |
| 1.3 elimination maps | two identities in T; κ empty; ι = {1,2}, u = (q), S = W ⊕ 0 | x − Ru′·w ∈ o^ι; both sides 0; both sides v(q) | true; needs mass 1, as stated |
| 1.4 global forms | jdef(W ⊕ 0, (1,ℓ)·W); gdef((q,1)ᵀ, W); gdef(pr, (q,1)·W) | log ℓ; 0; log abs(q) from log abs(q) + 0 = x + 0 | true |
| 2.1 (D1)–(D8) | zero family at (5,1)·W for (D8); zero family at (1,q)·W, g = [[q,−1],[0,q]], q ≥ 7 for (D7); c·rank | 0 ≥ log(5/4) fails; det q², g(1,q)ᵀ = (0,q²)ᵀ, gdef = 2 log q, cost log 6, 0 ≥ log(q/6) fails; c ≤ 0 and c ≥ 0 | the wrong models are excluded |
| 2.2 | ι empty; W and 0; empty product | 2 deg = deg; deg ∈ [−h(1), 0] = {0}, [−h(0), 0] = {0}; 0 = 0 | true |
| 2.3 lines | lower via (D7) with g = v; upper via (D8) after moving a largest entry first; v = (q,1), (0,1), e_1, d′·v | gdef(v,W) = log d, cost z·log 2; gdef(pr, u·W) = log m − log d; [−log abs(q) − 2 log 2, −log abs(q) + 2 log 2]; 0 ∈ [−log 2, 2 log 2]; 0 ∈ [−log 2, n log 2]; same bounds | true |
| 3.1 chains (a)–(d) | one coordinate; W ⊕ U with v = (q) | (0, a_k·rank U − log(1 + c_k)); X = (1 − u)·log abs(q), y = a₁u + a₂ − log 2 | true; (c) by (1+m)(1+n) ≥ 1+m+n |
| 3.2 unfolding | induction step recomputed; the two Checks | a_k − a_k(rank M_vS + 1 − rank S) = a_k(rank S − rank M_vS); n_k = 1, n_j = n_j(v′) + [v_j ≠ 0]; y = a₁ + a₂ − a₁(1 − u) − log 2 | agrees with 3.1 |
| 3.3 entropy estimate | ρ = κ = 1, v = (q); v = (1 1), u = 0; a row with n_j = 0 | both sides h(u) + (1 − u) log abs(q); log 2 = log 2; u_j = 1 and log c_j ≥ 0 by c_j + n_j ≥ 1 | true; sharp |
| 3.4 chain bound | 3.2 + (A14) + 3.3 added; two coordinates | terms Σλ·sh, Σa_j, Σ log(c_j + n_j) cancel; (1 − u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u) | true |
| 3.5(a), (b) | induction in [0, ∞] without subtraction; g = (q), S = W | X″ ≥ gdef(pr,S) + X′ + X by the cocycle identity; each rank drop 0; X′ ≥ log abs(q), y′ ≥ −log 2, and directly X′ = log abs(q), y′ = −log 2 | true |
| 4.1 induction principle | closure under 0, ∩, +, images, preimages recomputed; P = "relabelled product" | tS = pr([t;1]S); S ∩ t⁻¹S′ = flat(G(S ⊕ S′)); the diagonal of W ≠ 0 is not a product | true; (iv) is needed |
| 4.2 domination (a)–(e) | constants in (d) added up; U with weight 0 on μ = ∅; g = (q) on W | −cost − r(rank S + rank V) + E − B + r(Σ rank U_i + rank V) = E(U, a⁰ + r) − (B + r·rank S + cost); only chain (0, 0), so d ≤ 0 is forced; log abs(q) + log 2 | true |
| 4.3 finiteness | bound; t = pr ∘ [t;1] | X + y ≤ X′ + y′ − E(U,a⁰) + B ≤ E(V,b) + B; gdef(t,S) ≤ gdef(pr,Q) ≤ X < ∞ | true |
| 5.1 | route recomputed (maximal submonoid, x or −x, upper envelope); ℤ with ℕ(1,0) + ℕ(−1,−1); ℤ/2; no (H1); no (H2) | k′s + ks′ = (0, k′ε + kε′); c ∈ [0,1]; t ≤ 0; 1 ≤ 0 fails; f(1) ≥ every t fails | true; both hypotheses needed |
| 5.2 | route recomputed (trace over the finite subgroup, (e_b − e_(gb), 0) ∈ M₀); one basis element; ℤ/2 swap | card(H)·t ≤ 0; f(b) ∈ [x, −y]; solutions [0,1]², invariant ones the diagonal | true |
| 6.1 dictionary | each kind unwound | (neg) ↔ (D2), (add)+(sub) ↔ (D3), (step), (image), (cut) ↔ (D6)–(D8) | true |
| 6.2 composites | (a) with R = max(1, max g); (b); rescaling (g,R) → (2g, 2R); (d) | val = γ of (image); val = γ of (cut); +rank·log 2 − rank·log 2; −card(ι)·log 2 | true |
| 6.3 certificates and amplification | laws (i)–(vi); Step A; Step B induction; Step C; scalar on a step; a line | A1: rank T = Σ rank U_j from rank I + rank K = rank S; B: new value − claimed value = L^k·H ≥ 0, using G = val + r·rank S + H; C: (L−1)^j L^(k−j) ≥ L^k/2 for j < k = L/2; −log 2; −2 log 2 | true |
| 6.4 consistency | images of the six kinds in 𝒩; cancellation; three Checks | (neg) with t = b, (step) with u = [U], (add), (sub) ↦ (0,0); kv + w ≤ kh for all k; −h(rank U), −2 log 2, −4 log 2 | true |
| 7.1 | (K), (Sp) by 4.1, (D1)–(D8) | e_[flat S] = (cut) + e_[S] + (neg of [pr S]) | true |
| 7.2 | the chain of four cited statements | clauses of the two definitions of a binary model compared | true (C04 on a term) |
| 7.3 | each clause linear and non-strict; restriction to {1,…,n}; L_5 | finite-coordinate closed half-spaces; the restricted set is cut out by the same conditions with fixed identifications; deg(L_5) ≤ log(4/5) < 0 | true (C01 on the Lean form) |

### Sources

Opened at the locator, each in the worker's text of the named file: LSD/ArakelovDegree.lean (lines 49–62: the structure with the eight conditions; the constants of (D7) and (D8) and the direction of every inequality agree with 2.1); LSD/NonemptyArakelovDegree.lean (line 18, existence; lines 22, 31–51 use the degree inequalities as 7.1 does); MDD/RedBound.lean (line 117, the cocycle identity with its kernel term; line 131 subadditivity; lines 149, 168 permutations and joins); MDD/LogSum.lean (line 20 restriction; lines 45–85 global forms); MDD/Count.lean (lines 25–31 the chain relation; 64, 91, 109, 128: chain bound, relabelling, shifting, raising counters); MDD/RelBound.lean (line 125, the estimate of 3.3 with the same four terms); MDD/Bound.lean (lines 19–22 the predicate; 27–120: (a)–(e), the bound and finiteness); LSD/SubHI.lean (line 44); LSD/SubTopSumPermData.lean (lines 112–155); LSD/AddSubmonoidMaximal.lean (line 87); LSD/GramEqDet.lean (line 157); MDD/KerCongr.lean (lines 191–234: empty index set, products, deg(0) = deg(W^ι) = 0); MDD/AddBound.lean (lines 151, 202: the two bounds the README's locator line at 2.3 describes; no bound for deg(v·W), as the README says); MDD/MvPolynomial.lean (lines 38, 78, 93: one round, iteration, conclusion); MDD/WordOneLe.lean (lines 43–85: composites, their value, rescaling); MDD/IdealInclusion.lean (lines 16–60: classes and their monoid); LSD/FinsuppLinearCombinationsInCompletion.lean (line 23 onwards); MDD/GrothendieckAddGroupSuccNsmul.lean (lines 18–81). All 18 hold. The files have no docstrings and no prose.

## Not verifiable

- Elaboration: no Lean was run in this pass. The types compared are those in the file and the elaborated types the worker recorded for the 74 named declarations.
- The 11 AAC26 files not opened (MDD/Index, ArithmeticCondition, Matrix2, ToFunElim2, EvalDistinctElim, Reindex, AddNeTopNeTopOfLeNeTop, SumSumSumCommFlat, BlockDiagonalApplyToRealNatCast, SubS; SRI/ArithmeticGaussianGeometry): they are in the worker's cache; they locate routes, and the routes were recomputed independently above.
- Ownership against board packages other than ArithmeticGaussianGeometries: not checked beyond the roadmaps on main and the open roadmap pull requests, which the search covers.
- Whether ArithmeticGaussianGeometries has a later text than the one read (one commit on its board branch was visible).

Source independence: 18 source files compared with the README's statements and with 15 of the source's identifiers searched in the README and the Lean file, none shared (the source files carry no prose); largest share AAC26, 46 of 46 locators; contents compared with AAC26's two folders (no table of contents; no layer corresponds to a run of files: Layer 1 draws on four files, Layer 6 on ten across both folders): independent.

Research link: Layers 2–7 restate and extend the Arakelov degrees of the Alpöge–Anonymous–Claude Lean proofs (2026), project 11 on abc, Roth, the subspace theorem and class groups, where their existence (LSD/NonemptyArakelovDegree.lean) feeds the degree-defect and filtration-height bounds (MDD/AddBound.lean, MDD/ScalarColumnImage.lean); rests on the AAC26 files read and the README's Downstream consumers.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): AAC26, unrefereed Lean, carries the definition, the cocycle identity, finiteness, both separation theorems and existence (files opened). Field: mathematics. 2.3 and 7.3 are consequences proved here from that definition; AAC26 MDD/AddBound.lean has the corresponding defect bounds. No cited author is the pull request's author.

## Source issues

- none

## For the human reviewers

- Licence: `IsArakelovDegree` in `Suggested.lean` has the fields of AAC26 LSD/ArakelovDegree.lean (lines 49–62) in the same order, with the same expressions for max(g) and cost(g) (lines 17–18, 27–28); `sources.toml` records the repository as Apache-2.0.
- Licence: `exists_invariant_le_of_locallyFinite` has the binder names `hG`, `c`, `γ`, `hc`, `hγ` and the sum expressions of AAC26 LSD/GramEqDet.lean line 157; its name, its form of `hc` and the order of its conclusion differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "07cb61c8bef9485cb6aa2b08990f19cea44a48f2", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
