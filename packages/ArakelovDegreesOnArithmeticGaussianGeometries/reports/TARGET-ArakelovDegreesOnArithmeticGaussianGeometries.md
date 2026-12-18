# TARGET-ArakelovDegreesOnArithmeticGaussianGeometries: triage report

**Verdict:** `design`.

**Name:** ArakelovDegreesOnArithmeticGaussianGeometries (kept as filed).

**Base:** none.

**Brief:** `packages/ArakelovDegreesOnArithmeticGaussianGeometries/target.md`.

**Manifest:** `packages/ArakelovDegreesOnArithmeticGaussianGeometries/sources.toml`, one key, AAC26.

No `needs-references.toml` is written.

## What I read

- The full filed statement, board issue #37110. The brief quotes it truncated after §4, so I read §§4–7, "Not in this roadmap", "Why it matters", "Known sources" and the licence note from the issue body itself.
- The full text of its Part II, #37111 (§§8–14).
- The open targets that cite this roadmap: #37138, #37139, #37162, #37240 and #37662. I also read the other family targets, #37130, #37131, #37161, #37238, #37239, #37249, #37351, #37352, #37355, #37356, #37431, #37432, #37663 and #37664. None of these defines a degree.
- The supplier READMEs at their pull-request heads, through `roadmaps show`:
  - ArithmeticGaussianGeometriesPartII, #7255;
  - EntropyProfilesAndGaussianModels, #7099;
  - EntropyProfilesAndGaussianModelsPartII, #7129;
  - LatticeSystemsWithRealScalingAndPlaces, #7030;
  - ContinuousRankLatticesAndFiltrations, #6941;
  - ContinuousRankLatticesAndFiltrationsPartII, #7002;
  - RealisationOfMatrixRankFunctionals;
  - GaussianModelsFromPlanarPricesPartII, #7258.
- The accepted board design `packages/ArithmeticGaussianGeometries/design/README.md`.
- The merge order. Supplier positions: ContinuousRankLatticesAndFiltrations 6, LatticeSystemsWithRealScalingAndPlaces 7, EntropyProfilesAndGaussianModels 501, GaussianModelsFromPlanarPricesPartII 503, EntropyProfilesAndGaussianModelsPartII 504, ArithmeticGaussianGeometries 506, ArithmeticGaussianGeometriesPartII 507.
- The board package index, which lists no package under review.
- The 31 AAC26 files named in the filed text, at commit 91ea0fd.

## Consolidation (step 0)

**#37111, Part II.** This is the planned second half. It begins at §8. Its "Owned elsewhere" list puts §§1–7 here (jdef, (D1)–(D8), max(g), cost(g), h, the lines L_q). Its §8 is a different calculus from T1 and T2:

- the integral defect δ(S, t) = deg S − deg(S ∩ ker t) − deg(tS) + gdef(t, S) and its cocycle identity;
- upper bounds from (D7) and (D8);
- the join inequality;
- the linear-form bound for multiplication by p₂X − p₁ on polynomial spaces.

No statement of §§1–7 is restated there. The split is clean, and the two targets are not a merge.

**Consumers.** Each of these lists this roadmap's objects as owned elsewhere and cites the filed §§2, 2(a) and 7:

- #37138 and #37139 (heights of filtered binary forms), mostly through Part II;
- #37162 §13 (residue log bound);
- #37240 §10, which needs "one arithmetic Gaussian geometry with an Arakelov degree";
- #37662 §§3–4: (K2) asks for a degree, and §3(a) uses deg 0 = deg W = 0.

**Designs.** The open designs EntireCurvesAndGeneralType and its Part IV are unrelated.

**Conclusion:** no real overlap, so no `merge-into`.

## Ownership searches (step 1)

`roadmaps grep` was run over main and the heads of every open roadmap PR.

- `Arakelov degree` (-i): 57 hits on main and more at PR heads. All of them are the classical degree of hermitian bundles over O_K: ArakelovGeometryAndAbelianHeights §§1.3, 1.5, 1.6, 1.14 and its consumers (HeightsRationalPointsAndObstructions; ChowFormsAndHeightsOfSubvarieties, HeightsForLogSingularMetrics, SlopesOfHermitianVectorBundles and GluedTargetAndDivisionInequality, all under RiemannHypothesisForDirichletLFunctions; ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData; FaltingsFinitenessAndIsogenyTheorems; ExplicitConsequencesOfAbc). The exceptions are three family READMEs that leave Arakelov degrees on arithmetic Gaussian geometries to later roadmaps or to this one:
  - #7030, LatticeSystemsWithRealScalingAndPlaces README line 1260, under "Not here";
  - #7129, EntropyProfilesAndGaussianModelsPartII README line 1249: "Arakelov degrees, planned for ArakelovDegreesOnArithmeticGaussianGeometries";
  - #7255, ArithmeticGaussianGeometriesPartII README line 689, under "Not in this roadmap".

  The classical degree is a different object, with metrics at the complex embeddings. That is a name boundary, recorded in the brief's Risks.
- `elimination chain`: no match.
- `maximal submonoid|submonoid of V|additive function above|homomorphism f : V → ℝ`: no match.
- `image defect|join defect`: only ArithmeticGaussianGeometriesPartII #7255. That is Layer 3 (`ldef_r`, laws 3.2(a)–(f)) and the Suggested.lean docstrings. It has no join defect, no restriction law and no cocycle identity. Its boundary paragraph says this roadmap is planned to state the cocycle identity, which implies its subadditivity 3.2(b), and that no statement is shared.
- `riesz_extension|Hahn.Banach (for|on) (an )?(abelian|commutative) (group|monoid)|sandwich theorem|…`:
  - MultivariateMomentProblemsAndPositivstellensatze uses Mathlib's `riesz_extension` on vector spaces.
  - ArithmeticTensorPricesPartII #6991 has a minimax lemma for bounded functions. It concerns tensors and is not T5.
  - The relevant neighbour is GaussianModelsFromPlanarPricesPartII 3.2 (#7258), the "sandwich theorem". It involves a commutative monoid M, finitely many subadditive doubling q_ℓ with weights, and a submonoid B of M × ℝ under (H1) t ≤ Σ w_ℓ q_ℓ and a domination (H2). It concludes with additive Δ_ℓ compatible with the relations a ≤_(q_ℓ, c) b. T5(a) has no majorant, V is a group, and its (H2) only asks that each fibre be nonempty.
  - I tried q = −top(−·), the natural subadditive majorant of the fibre tops. It is not doubling in general, and the domination (H2) of 3.2 needs elements e with q(e + w) ≤ q(w) for all w, which T5(a) does not provide. So neither theorem is an instance of the other on its face. Both stay, with the boundary named in G3.
- `locally finite|finitely generated subgroups? …`: 3,600+ hits, all for locally finite measures, complexes, categories and modules. None states T5(b).
- `cut inequality|image inequality|amplification`: VonNeumannAlgebras "amplification" and the like. None is relevant.
- Mathlib at the pin:
  - `riesz_extension` and `exists_extension_of_le_sublinear`, Mathlib/Analysis/Convex/Cone/Extension.lean, for real vector spaces;
  - `zorn_le_nonempty₀`;
  - `Algebra.GrothendieckAddGroup`, the to_additive form of `Algebra.GrothendieckGroup` in Mathlib/GroupTheory/MonoidLocalization/GrothendieckGroup.lean;
  - `Real.binEntropy` and `binEntropy_le_log_two`;
  - `padicValInt`;
  - `Real.log_nat_eq_sum_factorization`.

  Mathlib has no separation theorem for abelian groups or monoids and no locally finite group class used for averaging.
- Tau Ceti at the pin: no file matches separation of submonoids, Arakelov-type degrees of subspaces, or elimination chains.
- Name check: no folder ArakelovDegreesOnArithmeticGaussianGeometries on main, under Completed, in `roadmaps list`, or among the board packages except this job's.

## Why `design`

This is a new roadmap, not a Part II of ArithmeticGaussianGeometriesPartII. That roadmap ends with the geometries and their existence chain, and lists Arakelov degrees as out of scope. The target adds a new structure on those geometries (a degree, with eight conditions), the general separation theorems, and a long existence proof. It also has its own Part II (#37111). Nothing in the tree or the libraries owns it.

## Generality decisions (step 3), with the evidence

- **G1, the defect calculus for every saturated realisation.**
  - The filed routes for §1(a)–(d) use only: the kernel law r(S ∩ ker t) = r(S) ∩ ker t, which is ArithmeticGaussianGeometries 2.1(a), from (R3) with S″ = 0; (R2), (R4) and r(0) = 0; and the axioms (ii)–(iv) of a measured system (ContinuousRankLatticesAndFiltrations 10.1). All of these hold for every saturated realisation over a commutative ring, the setting of ArithmeticGaussianGeometriesPartII Layer 3.
  - The kernel splitting rel(Y, X) = rel(sY, sX) + rel(Y ∩ ker s, X ∩ ker s), for X ⊆ Y, is checked step by step in the brief's route: (iv) gives rel(sY, sX) = rel(Y, s⁻¹sX), and (ii) with the modular identity Y ∩ s⁻¹(sX) = X + (Y ∩ ker s) gives the first term; (iii) splits; (iv) with t = 1 and (ii) give the second term.
  - It is not in ContinuousRankLatticesAndFiltrations 10.1, whose listed consequences are monotonicity, the triangle inequality and the contractions. So it is stated here, as T1(o).
  - The source's local identity is `relEqEvalDistinct` (AAC26 RedBound.lean extraction lines 117–119). Its second term rel(r(tS ∩ ker s), t·r(S ∩ ker(st))) is ldef_ℓ(t, S ∩ ker(st)) after the kernel law. The global form is at LogSum.lean lines 90–91, under step-generation for finiteness. In [0, ∞] the global identity needs no step-generation, because termwise sums commute with tsum.
- **G2, lines for every integer column.**
  - Lower bound: (D7) with g = v (n × 1). Here max(g) = m, cost(g) = z·log 2, and gdef(v, W) = log d. That last value comes from v = d·v′, the product formula (ArithmeticGaussianGeometriesPartII 5.3(a)), and 3.2(a) there for v′, which has an integer left inverse by Bézout.
  - Upper bound: reorder coordinates by (D4) so that a coordinate i₀ with |v_(i₀)| = m comes first, then apply (D8).
    - flat(v·W) = 0, because v_(i₀)·w = 0 forces w = 0 in the ℚ-module W.
    - pr(v·W) = v_(i₀)·W = W.
    - The global cocycle identity with s = pr, t = v and S = W reads gdef((v_(i₀)), W) + gdef(v, 0) = gdef(pr, v·W) + gdef(v, W), that is, log m + 0 = gdef(pr, v·W) + log d.
    - So deg(v·W) ≤ −log(m/d) + n·log 2.
  - For v = (q, 1) this gives the filed bound ±2·log 2 around −log|q|.
- **G3, the separation theorems in a layer of their own.** The sources confirm the filed forms:
  - AddSubmonoidMaximal.lean lines 15 and 87–88: T5(a), with condition (H1) and nonempty fibres;
  - GramEqDet.lean lines 157–163: T5(b), whose hypothesis at line 158 is that every finite subset generates a finite subgroup.

  EntropyProfilesAndGaussianModels 2.2(c) states that 𝒢 is locally finite on every coordinate alphabet. The boundaries with GaussianModelsFromPlanarPricesPartII 3.2 and Mathlib `riesz_extension` are explained above.
- **G4, the induction principle; the relative-size lemma.**
  - I checked each step of the filed proof of the principle: W^∅ as a flat, 0 as the image of W^∅, tS = pr((t; 1)S), S ∩ t⁻¹S′ as a flat of an injective integer image of S ⊕ S′, and clearing denominators. The members of the generated family are reached through the normal form of ContinuousRankLatticesAndFiltrations 9.4(a).
  - The filed text calls the bound rel(Z, Z′) ≤ rel(tZ, tZ′), for t with a left inverse s, "not outlined". It is rel(Z, Z′) = rel(stZ, stZ′) ≤ rel(tZ, tZ′), from the contraction rel(sA, sB) ≤ rel(A, B) of ContinuousRankLatticesAndFiltrations 10.1. LatticeSystemsWithRealScalingAndPlaces 7.1 gives equality for closed subspaces and t injective on ℤ^ι.
- **G5, every coordinate alphabet.** ArithmeticGaussianGeometriesPartII 5.1 defines its geometries on any coordinate alphabet (its Lean line), and EntropyProfilesAndGaussianModels 2.2(c) is stated for every alphabet. The source's existence theorem (NonemptyArakelovDegree.lean line 18) is on the mixed alphabet only, because its renaming group is that of the mixed alphabet.
- **G6, unconditional existence.**
  - GaussianModelsFromPlanarPricesPartII 11.3 ("a binary model exists"; Lean `exists_isBinaryModel`) is at merge-order position 503, before ArithmeticGaussianGeometries and its Part II.
  - Its Downstream consumers say that its binary models and those of EntropyProfilesAndGaussianModelsPartII 3.1 have the same data and clauses.
  - ArithmeticGaussianGeometriesPartII 6.2(c) takes a binary seed model, and its scope lists the existence of one as out of scope.
  - So T7(b) is unconditional. The conditional form is kept as the fallback.
- **G7.** (D1) stays a clause; T4(b) proves it automatic. The convexity and closure of the set of degrees, a remark in the filed §7, becomes T7(c).

## Consumers (step 5)

| Consumer | Uses |
|---|---|
| #37111 ArakelovDegreesOnArithmeticGaussianGeometriesPartII | all of §§1–7 |
| #37240 RankDimensionComparisonAndPrimeVanishingPartIII §10 | §§2, 7; one geometry with a degree |
| #37162 PrimePowerFiltrationSystemsPartII §13 | §§2, 7 |
| #37662 FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry §§3–4 | §§2, 2(a), 7; (D2) |
| #37138, #37139 HeightsOfFilteredBinaryForms and Part II | §2, (D2), mostly via #37111 |

Since they cite filed numbers, the brief keeps T1–T7 equal to the filed §§1–7, and asks the design to publish the correspondence in its report.

## Suppliers and the dependency graph

Every supplier precedes this roadmap in the merge order: 6, 7, 501, 503, 504, 506 and 507. None names this roadmap as a supplier. Three of them (#7030, #7129, #7255) name it as "not here", "planned for" or a downstream consumer, which are edges in the right direction.

The filed text cites its suppliers by their filed section numbers. The brief translates every one of these to the suppliers' design numbers in its table. Examples:

- "ArithmeticGaussianGeometriesPartII §7" becomes 5.1, 3.1–3.2 and 5.3(a).
- "§8(b)" becomes 6.2(c).
- "ArithmeticGaussianGeometries §4" becomes (A14) of 5.1, with ArithmeticGaussianGeometries 6.3 as its proof for the built geometries.
- "EntropyProfilesAndGaussianModels §4" (row allocations) becomes 8.2.
- "EntropyProfilesAndGaussianModelsPartII §10" becomes 5.1–5.2.
- "ContinuousRankLatticesAndFiltrations §§3, 4" becomes 9.1–9.4 and 10.1–10.2.

One supplier, ArithmeticGaussianGeometries, has an accepted design and a package in revision (`REV-PKG … needs_changes` in the board log), with no pull request. Its numbers come from the design. This is recorded in Risks.

## Sources

AAC26 is the only key. All 31 files cited by the issue exist at 91ea0fd (src tree 561093b, 3,435 blobs, listing not truncated). Three were already cached. I fetched the other 28 through the sources service, one scratch manifest per file, licence class author-page; there were no refusals. `ArakelovDegree.lean` was recorded in the package manifest under AAC26. No file contains `sorry` or an axiom.

Witnesses, as extraction lines, which are the repository line plus 4:

- AAC26 ArakelovDegree.lean lines 49–62: the eight-field structure. These match (D1)–(D8) clause by clause: summability, nonpositivity, direct sums, reindexing, the action, the binary-entropy step bound, the image inequality with injectivity of `mulVec`, and the cut inequality.
- Lines 32–37 of the same file: the local and global image defects and the join defect.
- Count.lean lines 25–33 (the inductive chain relation, matching (E0), (E1)) and 64–65 (the bound X ≠ ∞ ∧ X + y ≤ E(U, a)).
- NonemptyArakelovDegree.lean line 18 (existence) and lines 22–24 (deg is f of the class on step-generated subspaces, and 0 elsewhere).

The manifest locator is folder-level, because a list of the 31 file names would exceed the 1,000-character limit. The file names per target are in the brief.

## Checks before submission

- No absolute or home path appears in target.md, sources.toml or this report.
- No table cell contains a pipe, and there are no fenced blocks.
- Every manifest string field is under 1,000 characters.
- The four header lines are in the required form.

## Suspicious text

None. The issue text and the fetched files contain no instructions addressed to the worker.
