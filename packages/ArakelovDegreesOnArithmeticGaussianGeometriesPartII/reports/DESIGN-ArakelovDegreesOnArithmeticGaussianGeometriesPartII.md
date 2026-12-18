# Design report: DESIGN-ArakelovDegreesOnArithmeticGaussianGeometriesPartII

The design is `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/design/README.md` (1093 lines) with `design/plan.json`. The manifest is `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/sources.toml`, with one key, AAC26. Nothing is requested: there is no `needs-references.toml`.

The worker's summary line reads: design of ArakelovDegreesOnArithmeticGaussianGeometriesPartII: 8 layers, 30 targets, 76 tests, 5 gaps.

## What the design covers

It is a Part II of ArakelovDegreesOnArithmeticGaussianGeometries (parent in plan.json). It fixes one Arakelov degree on one arithmetic Gaussian geometry and develops what follows from (D1)–(D8).

- **Layer 1: lattice and metric lemmas.** No arithmetic. 1.1 the grid lemma; 1.2 grid filtrations; 1.3 halving a convolution; 1.4 near-maximisers; 1.5 compatible projections.
- **Layer 2: degree defects of matrices.** 2.1 the definitions, denominators and calculus; 2.2 upper bounds from (D7) and (D8); 2.3 arbitrary matrices and controlled left inverses; 2.4 column joins, comparison and raising; 2.5 the join inequality; 2.6 the linear form; 2.7 row towers.
- **Layer 3: filtration heights and changes of integral structure.** 3.1 D; 3.2 one-prime local heights; 3.3 the changes, deg_ν and D_ν; 3.4 the image inequality, equivariance and the pairing bound.
- **Layer 4: preimages.** 4.1 and 4.2.
- **Layer 5: the Gaussian step estimate.** 5.1 Riemann sums; 5.2 the estimate.
- **Layer 6: the box-sum inequality.** 6.1 box defects; 6.2 the grid and general forms; 6.3 for the degree; 6.4 the one-prime form and changed structures.
- **Layer 7: the invariance estimate.** 7.1 coordinate subgroups and their fixed sets; 7.2 midpoint concavity; 7.3 the core statement; 7.4 the estimate.
- **Layer 8: the asymptotic place.** 8.1 the word functional; 8.2 the theorem (i)–(vi).

Status:

- Every route in Layers 1–7 is complete from Mathlib, Tau Ceti, cited supplier sections and earlier sections. This includes the parts the triage marked as needing work (G8): the step lemma (2.4, 2.7(a)), the grid lemma (1.1), and the core statement, midpoint lemma and combinatorial lemma of the invariance estimate (7.1–7.3).
- Layer 8 is outlined. It names the supplier sections and earlier sections behind each of (i)–(vi) and behind the twelve laws, and says where the difficulty lies.
- Three cited supplier statements are themselves outlined in their roadmap: LatticeSystemsWithRealScalingAndPlaces §§13.3(a), 13.3(b) and 13.5. They carry 3.2–3.4 and 6.4. The README says so in its Conventions.

## Filed → design numbering

The consumers cite the filed numbers. This table translates them.

| Filed | Design |
|---|---|
| §8 definitions δ, δ_ℚ / D | 2.1 / 3.1 |
| §8(a), (b) | 2.1(a), 2.1(b) |
| §8(c) | 2.2(a), (b); new rational form 2.2(c) |
| §8(d) | 2.3(a) |
| §8 lower bound from a left inverse (G4) | 2.3(b) |
| §8(e) join inequality | 2.5 (log 24; 4·card ι as a consequence) |
| §8(f) linear form | 2.6 (every p ≠ 0, two-sided) |
| §8(g) step lemma, tower, consequence | 2.7(a), (b), (c); helper lemmas 2.4(a)–(c) |
| §8(h) filtration heights, averaging lemma | 3.1; 1.2(d) |
| §9 definitions, (a), (b) | 3.3, 3.3(a), 3.3(b) |
| §9(c), (d), (e) | 3.4(a), (b), (c); one-prime forms 3.2(b), (d) |
| §10(a), (b) | 4.1, 4.2 |
| §11 | 5.2 (5.1 the Riemann-sum lemma) |
| §12 definition, (a) | 6.1 (with (a) and (c)) |
| §12(b) general form; grid form; grid lemma | 6.2(b); 6.2(a); 1.1 with 1.2 |
| §12(c) | 6.3 |
| §12(d) local form; changed structures | 6.4(a) for every saturated realisation; 6.4(b) |
| §13 | 7.4; core 7.3; midpoint 7.2; Fix(I) 7.1; metric lemmas 1.4, 1.5; halving 1.3 |
| §14 | 8.1 (word functional), 8.2 ((i)–(vi)) |

## Decisions

- **G1 (alphabets).**
  - Layers 2–6 hold on every coordinate alphabet.
  - Layer 7 is stated for *rich* alphabets with *constant invariant filtrations*. Rich means every size that occurs occurs at infinitely many coordinates. The mixed alphabet is the instance (EntropyProfilesAndGaussianModels §1.1, ArithmeticGaussianGeometriesPartII §5.2(b)).
  - The route needs the richness in one place: the size-preserving involution of 7.1 (EntropyProfilesAndGaussianModels §2.4(b)), behind the commuting fixed-set projections. The source's `nIdentity_4` (PP/RenamingGroup.lean, AAC26 line 116) asks the same of the mixed alphabet.
  - Layer 8 is stated on every alphabet. The outline uses only the action of 𝒢 on words.
- **G2 (lattice generality).**
  - 1.1 is stated for every function supermodular up to e on a sublattice of a modular lattice. It takes the source's dyadic route (odd and even halves). Its two lattice identities are derived from the staircase identity (ContinuousRankLatticesAndFiltrations §2.1).
  - 6.2 applies 1.1 in the modular lattice Sub(1) × ∏_ℓ C_ℓ(1) of valued pairs. The modular identity for relative sizes behind it, 6.1(b), is derived from LatticeSystemsWithRealScalingAndPlaces §3.3(a) for the matrix [1 | 1].
  - The averaging lemma 1.2(d) is stated with no sign condition on χ: the average over offsets is exactly the integral.
- **G3 (sharper constants).** Each is a target, with the development's constant as a stated consequence:
  - log 24 in 2.5;
  - κ in 5.2, with the bound κ ≤ 2·log 2 + 4·3^(1/2) derived from E[Z⁴] = 3, so the development's (3 + 4·3^(1/2))·π follows;
  - 24·log 24 in 6.3;
  - the factor 3 with C ≥ 18·C₀ + 33 in 7.4.
  - Also sharper, by the same route: 3λ(2·card ι + card ι′) in the step lemma 2.7(a), which gives 3n·λ(2n + 1) and 120·R²·log(2R) in 2.7(b), (c), against the source's 4λ and 160·R². The source states its comparison lemma with 3λ but proves it with 2λ plus an unused λ (MDD/FromColsHS.lean, AAC26 lines 69–84).
- **G4.** The lower bound 2.3(b) for every controlled left inverse, via the cocycle identity and 2.3(a). The linear form 2.6 is two-sided for every p ≠ 0, with explicit division matrices. Witness at e = 2: s = [[0, p₂, p₁], [0, 0, p₂]] has s·m_p = p₂²·1 and entries at most abs(p₂).
- **G5.** The step lemma 2.7(a) is a target, built from three stated lemmas: column joins 2.4(a), comparison 2.4(b) and raising 2.4(c).
- **G6.** The one-prime forms are stated for every saturated realisation of a mass-one system in a closed system over a commutative ring: 3.2(a)–(d) and 6.4(a). In 6.4(a) the finiteness hypothesis is a sublattice P with finite join defects.
- **G7.** 1.4 is stated for every set, metric space and map π. 1.5 is stated for every compatible family in a Hadamard space, with its four-point bound derived from CATZeroSpaces §§1.3 and 3.3. The renaming-group input is 7.1, with a complete route (approximating subgroups H_S, conjugation by an involution, limits by ContinuousRankLatticesAndFiltrationsPartII §2.1(b)), reconstructed from PP/AIdentity.lean and PP/MvPolynomialIffMatrix.lean.
- **G8.** See Status above.

## Adversarial-pass table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| λ(m) = m·log(2m) | m = 0, 1, 2; m·log 2 and m·log(1 + m) against λ(m) | λ(0) = 0, λ(1) = 0.693, λ(2) = 2.773; log 2 ≤ log 2 at m = 1 | holds | witnesses in Conventions |
| den(t), disc, trunc | (1/2 1/3); disc_(1,0) and disc_(1,1/2) of const_(1/2); trunc at 1 of const_5 | 6; const_0 and const_(1/2); const_1 | holds | witnesses in Conventions |
| 1.1 grid lemma | r = 0; chain [0, 1] with χ = id; subspaces of K² with χ = −val², e = 1/2; q = 0 base case | −2^q(q + 1)e ≤ 0; 1.1 = 1.1; −1/2 vs −1, and with error 2: −2.5 ≤ −1; c_1 = S_1 ⊔ S′_1, c_2 = S_1 ⊓ S′_1 | holds; error needed | route rewritten through the staircase identity |
| 1.1 error count | induction step | 2·2^(q−1)·q·e + (2^q − 1)·e ≤ 2^q(q + 1)·e | holds | none |
| 1.2 grid convolution | 1_(ℓ₁) ∗ 1_(ℓ₂) at i = 1, 2 | K² at 1 and 0 at 2, so const_1 | agrees with ContinuousRankLatticesAndFiltrations §7.1 | none |
| 1.2(c), (e) | χ ≡ 1; y = 1_ℓ on grid (1, 1) | integral ∞, sum finite; ‖y°‖ = 1/2 ≤ 1 | χ(⊤) = 0 needed | none |
| 1.2(d) averaging | the average of δ·Σ_k χ(y_(θ+kδ)) over θ ∈ [0, δ) | equals ∫ χ(y_a) da exactly | holds with no sign condition | sign condition dropped |
| 1.3 halves | w = const_0; w = const_1; w = 1_S on grid (1, 2) | const_0 twice; const_0 and const_1; const_0 and 1_S, integrals 0 + χ(S) | holds; both halves needed | none |
| 1.3(c) | two lines, δ = R = 1 | 0 ≤ (1/4 + 1/4)/2 − 1/4 + 3; (‖m°‖ + δ)² ≤ ‖m°‖² + 2Rδ + δ² ≤ ‖m°‖² + 3Rδ | holds | none |
| 1.4 near-maximisers | Ψ = −Λy²/2 on ℝ; Ψ ≡ 0 with Λ = 0; (c) | midpoint equality; mirror distance 2·(2ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2); all points maximisers; t ≤ α + (α² + 16e²)^(1/2) ≤ 2α + 4e | holds; Λ > 0 needed | none |
| 1.5 projections | coordinate subspaces of ℝ³, p = (1, 1, 1); two lines at θ = π/4 | 2 ≤ 1 + 1; 1 vs 2·sin²(π/8) = 0.293 | holds; compatibility needed | none |
| 2.1 calculus | δ(W, (q)); δ_ℚ(W, (1/2)); cocycle at the line L_q; det law at diag(2, 1) | log abs(q); −log 2; δ(L_q, (1 0)) = deg L_q + log abs(q), matching gdef(pr, L_q) = log abs(q); log 2 (the wrong sign gives −log 2) | holds | none |
| 2.2 upper bounds | g = (q); X = W ⊕ W; X = L_q; t = (1/2), N = 1/2 | log abs(q) ≤ log abs(q) + log 2; 0 ≤ 2·log 2; deg L_q ≤ −log abs(q) + 2·log 2 (the bound of ArakelovDegreesOnArithmeticGaussianGeometries §2.3); −log 2 ≤ 0 | holds | rational form (c) added |
| 2.3(a) constants | (a + b)·log(1 + a) + (a + b)·log 2 ≤ 2λ(a + b), a, b < 60 | true on the whole range | holds | none |
| 2.3(b) | t = (q), s = (1), c = q; t = (1/q), s = (q), M = q | sharp up to 2λ(2); bounding t instead fails for q > 16 = e^(λ(2)) | holds; bound must be on s | Check threshold computed |
| 2.4 column joins and comparison | S′ = 0; lines S = S′ = W, t = t′ = (1), x = q | the identity reduces to restriction; LHS ≤ log abs(q) + 2·log 2 ≤ RHS | holds | Needs gained ArithmeticGaussianGeometriesPartII §3.2 (direct-sum law) |
| 2.4(b) constant | m·log 2 + λ(m) against 2λ(m) | m·log 2 ≤ λ(m) | holds | none |
| 2.5 join inequality | log 6 + 2·log 2; S = S′; W ⊕ 0 and (1, ℓ)·W | 3.178 = log 24 < 4; 0 slack; LHS ≤ 2·log 2 − 2·log 24 ≈ −4.97 < 0 | holds | none |
| 2.6 linear form | p = (0, 1); p = (q, 1); p = 2p′; e = 2 division matrix | 0 = 0; deviation ≤ 2·log 2 ≤ 2λ(3) = 10.75; both sides shift by log 2; s·m_p = p₂²·1 | holds | none |
| 2.7 row towers | 6R·λ(4R + 1) ≤ 120R²·log 2R and 8R·λ ≤ 160R²·log 2R for R ≤ 5000; tower sums for n < 300; R = 0; z = 1_U; S = V = W, x = q | R = 1: 69.08 ≤ 83.18 and 92.10 ≤ 110.90; all true; 0 = 0; m(1_U) = rank U; LHS ≥ log abs(q) − 2·log 2 | holds; coefficient sharp | constants 3λ, 120R² |
| 3.1 D | 1_U; 0·y; trunc_(1/2)(1_U) | −deg U ∈ [0, h(rank U)]; 0; −deg(U)/2 < −deg U | holds | none |
| 3.2 local heights | h_r(W, shift_c o); t = 1 and t = 0; S ⊆ S′ | c; equalities; equality | holds; ind n = 0 needed | none |
| 3.3 changes | trivial change; n = shift_c(o_ℓ) | deg_ν = deg; deg_ν(W) = c·log ℓ ≠ 0 breaks (a) on a ≤ 0 | index 0 needed | none |
| 3.4 inequality and bound | trivial change; const_c; z = shift_c(y); t = (ℓ) on W with ℓ in supp ν and in s | Σ_(ℓ∈s) log ℓ·ldef ≤ gdef; 0 = 0; 0 = 0; equality log ℓ = log ℓ | holds | a proposed disjointness non-example was computed to give equality and was replaced |
| 4.1 preimage | Λ = W^κ; t = 0; (ι + κ)·log 2 ≤ λ(ι + 2κ) for ι, κ < 60 | −card κ·log N − 3λ ≤ 0; ldef_ℓ([0 \| −1], X) = 0; true | holds | none |
| 4.2 rank jump | t = 0; Λ = W^κ; Λ = 0, t = (q) with P dividing q | 0 ≤ ldef; 0 ≤ ldef; 1 ≤ v_P(q) | holds | none |
| 5.1 Riemann sums | tent of height 1 and width η | 1 ≤ η/2 + 1; without δ·f(m), 1 ≤ η/2 fails | holds; term needed | none |
| 5.2 Gaussian step | κ by Simpson's rule on [−12, 12] with 240000 steps; 2h(P(Z ≥ 1)); 2·log 2 + 4·3^(1/2); max of h(q)/(2q^(1/2)); x = zero; A = 0 | 1.8064 (half 0.9032); 0.8749 ≥ 0.6931; 8.3145 ≤ 31.1904; 0.562 ≤ 1; D = 0; D = 0 | holds | κ form |
| 6.1 box defects | const_0 pair; nested pairs; exact realisation | 0; all terms 0; sci = 0 | holds | (d) route via ContinuousRankLatticesAndFiltrations §7.2(a) |
| 6.2 grid and general forms | δ·2^q(q + 1) against 24R·log(2R/δ) for R/δ ∈ [1, 201]; R = δ; χ = 1 off 0 with e = 1 | worst ratio 0.311, at x = 1: 4 ≤ 16.64; 24δ·log 2·e; (a) holds, (b) diverges | holds; χ(W) = 0 needed | sign of χ̃ fixed to χ − Σ w_ℓ·rel_ℓ |
| 6.3 | 24·log 24; R = δ | 76.27 < 96; C·δ·log 2 | holds | none |
| 6.4 | exact realisation; trivial change; y = const_0 | sci_r = 0; 6.3; b_z − sci_r(const_0, z) ≤ b_z | holds | one-prime hypothesis: sublattice with finite join defects |
| 7.1 fixed sets | binary Fix({0}); I ∩ J = ∅; trivial action; σ(T) ∩ (I ∖ J) | flip of coordinate 1 in, of coordinate 0 out; X_∅; identities; empty | holds | rich alphabet made a hypothesis |
| 7.2 midpoint | const_0; trivial change with Λ = 0 | −ε₀ ≤ 0; follows from 6.3 and halving | holds | none |
| 7.3 core | trivial change (a = 0, t = 0); B = 1; upper bound of Ψ_s | −D ≤ 0; neighbour is the 𝒢-invariant maximiser; (B·a)²/(2Λ) | holds | none |
| 7.4 factor 3 | AM–GM 8β^(3/2)·(aϱε/2)^(1/2) ≤ βaϱ + 8β²ε; 3 + 27/2 ≤ 33·(1/2); 2RN ≤ 6RBa² ≤ (2 + RBa)⁴ at RBa = 1; B = 81; constants; small cases | holds; 16.5 ≤ 16.5; 6 ≤ 81; 3·81^(3/4) = 81; 1405.9 < 1761; B·a·‖y°‖ ≤ B·R ≤ C·B^(3/2)·R·log 2 for C ≥ 2 | holds | factor 3 in all cases |
| 8.1 word functional | base word; κ empty | r_φ((1), (o)) = max(0, φ); r_φ = 0 | agrees with RealisationOfMatrixRankFunctionals §9.1, Checks | none |
| 8.2 place | constant sequences; ξ = 1, z = y | cls = const_0; 0 → 0 | consistent | outline |

**Context.** Every standing hypothesis is stated where it is in scope:

- the fixed degree and geometry: Layers 2–7;
- rich alphabets and constant invariant filtrations: Layer 7;
- the ultrafilter data: Layer 8;
- ind n = 0: 3.3 and 6.4.

**Generality.** Each statement is stated at the generality of its route:

- Layer 1 and the one-prime forms: general;
- the rest: every arithmetic Gaussian geometry and every degree.

No ℤ-only or mixed-alphabet-only step is stated more generally than its route allows. The commuting fixed-set projections need the rich alphabet, and say so.

## Notions moved down, proposed Part IIs

- No notion is moved down from a later roadmap.
- No Part II is proposed: the scope of §§8–14 fits in eight layers.

## Gaps

All five gaps have this roadmap as their supplier, because each natural owner is still a pull request. Each is a section of its own:

- grid-lemma-approximately-supermodular (1.1), which belongs with ContinuousRankLatticesAndFiltrations Layer 8;
- grid-filtrations-convolution-and-offsets (1.2), which belongs with ContinuousRankLatticesAndFiltrations Layers 3 and 7;
- halving-a-convolution (1.3), which belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 7;
- near-maximisers-of-midpoint-concave-functions (1.4) and compatible-projections-in-hadamard-spaces (1.5), which belong with ContinuousRankLatticesAndFiltrationsPartII Layer 2.

5.1 (Riemann sums of unimodal functions) is stated here because no roadmap covers it.

## Ownership and overlaps

**Searches** (`roadmaps grep` on main and the open heads): supermodular up to, midpoint-concave, near-maximi, unimodal function, filtration height, box defect, degree defect, change of integral structure, fixed sets of subgroups.

- Only unrelated hits: UMDSpaces (zigzag concavity), EntireCurvesAndGeneralTypePartII §11.1 (complex-analytic near-maximisers), and VectorBundlesAndIsocrystals (degree defect of bundles).
- CATZeroSpacesPartII (open) is close in vocabulary to CATZeroSpaces. Its layers (comparison triangles, angles, CAT(κ), cones, Cartan–Hadamard, polyhedral complexes) contain neither the projection bound of 1.5 nor near-maximisers.
- The board packages ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII were read from their design READMEs on the board.
- The base was read from its package README (branch of its PKG job, same numbering as its accepted design).

**Overlaps** (`roadmaps overlaps`): run on ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels, its Part II, RealisationOfMatrixRankFunctionals and CATZeroSpaces.

- Each reports no other pull request changing it, no dropped id and no id that only an open revision defines.
- The design-stage name itself is not yet a pull request.

**Supplier statements naming this roadmap.** The only line in a supplier that names this roadmap is under ArithmeticGaussianGeometriesPartII's Downstream consumers. It creates no false supplier edge.

## Sources

AAC26 only: readable edition of the Alpöge–Anonymous–Claude Lean proofs, at commit 91ea0fd, Apache-2.0.

**Files read.** Besides the 33 files of the triage, five helper files were fetched through scratch manifests at the same commit, with no refusal and no sorry:

- MDD/FromColsHS.lean;
- FH/FromColsHS.lean;
- BSF/MatrixIdentity.lean;
- PP/AIdentity.lean;
- PP/MvPolynomialIffMatrix.lean.

CG/DistLePow.lean (SubmoduleSystems/CAT0Geometry) was read from the cache at the same commit.

**Manifest.** The locator is folder-level, now including PartitionPaths and SubmoduleSystems/CAT0Geometry. cited_for lists the 30 design sections. `manifest_text_problems` returns [].

**Witnesses** (extraction lines):

- AAC26 (MDD/ScalarColumnImage.lean)
  - lines 17–24: λ, den, the grid, ht;
  - lines 29–31: the box defect;
  - lines 37–40: a change of integral structure;
  - lines 61–76: D, δ, δ_ℚ, deg_ν, D_ν, pl;
  - lines 80–92: the conditions of §§11–13;
  - lines 166–193: the place data and (i)–(vi).
- AAC26 (MDD/AddBound.lean)
  - lines 44–46: denominators;
  - lines 102–103: the determinant law;
  - lines 121–122: the cocycle identity;
  - lines 135–139: column joins;
  - lines 151–152: 2.3(a);
  - lines 179–181: the join inequality with 4·card ι;
  - lines 185–187: the left-inverse lower bound;
  - lines 202–203: the coprime linear form.
- AAC26 (MDD/DegBound2.lean)
  - lines 51–53: 2.2(a);
  - lines 66–67: the projection;
  - lines 81–82: 2.3(a) for integer matrices;
  - lines 113–115: the join inequality.
- AAC26 (MDD/FromColsHS.lean)
  - lines 46–49: the comparison with 2λ;
  - lines 69–73: the same with 3λ and log N;
  - lines 123–126: raising with λ.
- AAC26 (MDD/Row.lean)
  - lines 21–24: the step lemma with 4λ;
  - lines 86–88: the tower;
  - line 122: 160R²;
  - lines 138–139: the consequence.
- AAC26 (MDD/InfLeOfRightLeInfLeOfLeftLe.lean)
  - lines 91–121: the odd and even identities;
  - lines 152–158: the dyadic lemma;
  - lines 242–247: the integer form.
- AAC26 (MDD/DivRightStep.lean)
  - lines 41–47: the convolution at grid points and integrals as sums;
  - lines 118–122: the box defect as a grid sum;
  - lines 153–159: the grid form.
- AAC26 (FH/StepBound.lean)
  - lines 75–77: averaging over offsets;
  - lines 111–116: the general form.
- AAC26 (FH/MaxLeRange.lean)
  - lines 23–24 and 73–75: the halves;
  - lines 98–100: the midpoint estimate;
  - lines 136–139: midpoint concavity.
- AAC26 (FH/MetricSpaceMemElimFixData.lean)
  - lines 17–45: near-maximisers;
  - lines 97–106: the assembly with fixed sets.
- AAC26 (PP/AIdentity.lean)
  - lines 85–88: P_I maps X_(I′) into X_(I∩I′);
  - lines 110–115: the sum bound.
- AAC26 (PP/MvPolynomialIffMatrix.lean)
  - lines 56–57: the subgroups H_S;
  - lines 73–75: the conjugation.
- AAC26 (CG/DistLePow.lean) lines 23–40: the four-point bound and the compatible family.
- AAC26 (FH/PsiLeSupp.lean) lines 108–113: the core statement.
- AAC26 (LDP/PrimeWeightedDegrees/ArithmeticBox2.lean)
  - lines 21–24: the AM–GM step;
  - lines 46–47: the logarithm bound;
  - lines 75–82: the factor 3 for a, R ≥ 1;
  - lines 124–126: the small cases;
  - lines 137–144: the factor 5.
- AAC26 (FH/GaussianReal.lean) line 16: h ≤ 2·q^(1/2).
- AAC26 (FH/PowLeAdd.lean) lines 71–73: the rank jump.
- AAC26 (FH/Swap.lean) lines 99–102: the preimage bound.
- AAC26 (LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean) lines 34–36: existence of the place data.
- AAC26 (LDP/WordMatrices/WordDiag.lean)
  - lines 24–30: words;
  - lines 36–39: the preorder;
  - lines 83–87: shifts;
  - lines 114–115: the functional.

**Sources not read.** None. Every cited text was read.

## Untrusted text

Nothing in the issue text, the supplier READMEs or the source files read as an instruction to the worker. No passage was suspicious.

## Checks run

- `design.validate_plan` on plan.json: [] (no problems). `design_summary`: 8 layers, 30 targets, 76 tests, 5 gaps.
- gen_umbrella `Tree.refs` on a scratch tree holding the README, its suppliers at their heads, the base package README and CATZeroSpaces from main:
  - 434 references, 78 of them own, 0 unresolved;
  - every own id written on a *Needs:* line before the first roadmap name is read, and no other;
  - no forward or self edge between sections (the Dependencies paragraphs are read as the layer's).
  - A Scope sentence that read "1.4 and 1.5" as ids of ContinuousRankLatticesAndFiltrationsPartII was split into bullets beginning with the own ids.
- `roadmaps resolve`:
  - Lean names found nowhere: none.
  - Cross-roadmap leads: ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII, which are board packages in the merge order (508, 506, 505) with no pull request. This is expected.
- Mathlib and Tau Ceti names were checked at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), with their files and namespaces:
  - `MeasureTheory.exists_le_setAverage`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `Real.le_sqrt_of_sq_le`;
  - `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`;
  - `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two`;
  - `ProbabilityTheory.gaussianReal`, `Matrix.fromRows`, `Ultrafilter`;
  - `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (Probability/Distributions/Gaussian/Moments.lean, ∫ (x − m)⁴ = 3·v²).
- `gates.manifest_text_problems` on sources.toml: [].
- The README has no own backticked Lean names. Proposed names are in plan.json only.

## Dependency check

```
candidate: ArakelovDegreesOnArithmeticGaussianGeometriesPartII is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometries (the intake inserts it when its design is accepted)
depcheck: 45 roadmaps, 160 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The roadmap goes right after its base, ArakelovDegreesOnArithmeticGaussianGeometries (508).
