# PORT-ArithmeticGaussianGeometriesPartII

- **Branch:** `roadmap/arithmetic-gaussian-geometries-part-ii`, created from main at 8936d77.
- **Head commit:** 7864ba0d7f81af5489bb31bb377246591221c2fa, "ArithmeticGaussianGeometriesPartII: roadmap (README, Suggested.lean, metadata)". It adds the three files of `TauCetiRoadmap/ArithmeticGaussianGeometriesPartII/` and changes nothing else. The working tree is clean.

## Checks

- **Build.** `lake build TauCetiRoadmap.ArithmeticGaussianGeometriesPartII.Suggested` ends with this line:

      Build completed successfully (6688 jobs).

  It prints 12 warnings, all `declaration uses `sorry``, one for each headline theorem: lines 1139, 1156, 1191, 1216, 1244, 1308, 1360, 1395, 1542, 1591, 1644 and 1696. There is no error and no other warning.
- **Gate** (`--base origin/main --supplier-gaps add`), run after the commit:

      gate ArithmeticGaussianGeometriesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

  Before the commit, `dirty=1` was the only failing check, for the uncommitted folder.
- **Dependency direction** (`gate --depcheck … --movable`), printed in full:

      depcheck: 42 roadmaps, 144 edges, 0 problem(s)

  It printed no UPWARD, CYCLE or `moved:` line.
- **`#check @` for every declaration.** I appended `#check @name` for all 102 declarations of `Suggested.lean` to the module and built it once with the brief's `lake build` command. I then restored the file and confirmed it byte-identical with `cmp`. The build printed 102 elaborated signatures and no error. The file has no `variable` and no `include`, so no declaration can lose a section binder. Every hypothesis is an explicit binder of its own declaration.

  I compared the 15 declarations of this roadmap with their README statements: `IsSystemBaseChange`, its four theorems, `IsFiniteMassSystem.exists_isSystemBaseChange`, `Alphabet.IsResidueData`, `IsSaturatedRealisation.exists_isResidueData`, `Alphabet.IsResidueData.rank_map_eq_rel`, `Alphabet.IsResidueData.sqBusemann_le_pairing`, `Alphabet.IsArithmeticGaussianGeometry` and the four existence theorems of 6.1 and 6.2. The generality is the same on both sides:
  - algebraicity of K′/K in 1.3–1.5;
  - finite mass of every system involved;
  - the scalar condition at P and `CharP k P` in 4.4 and 4.6;
  - (H1)–(H4), and an algebraic extension `k` of `ZMod P`, in 4.3(b);
  - the mixed alphabet in 6.1, 6.2(a) and 6.2(b), and the binary alphabet as input to 6.2(c).

  No signature changed in the port, so the scratch file of elaborated signatures still applies unchanged.
- **Imports.** The header has 19 `Mathlib.*` modules and `TauCeti.InformationTheory.LabelEntropy`. It imports no other package, no roadmap module and nothing twice. All of them exist at the pins, since the module builds, and the gate's import checks are 0.
- **Citations.** `roadmaps resolve` on the ported README leaves two leads, both expected:
  - "ArithmeticGaussianGeometries §1.1";
  - "RealisationOfMatrixRankFunctionalsPartII §1.1".

  Both roadmaps are earlier in the merge order than this one (lines 506 and 505, this roadmap 507). Neither is on main or in an open pull request: in this board checkout each is a design that its review accepted. I read their sections there (below). No Lean name of the README is unresolved.

## Draft pull request body

This roadmap turns the integral structure of a Gaussian model at each prime into an arithmetic Gaussian geometry. Such a geometry is a Gaussian geometry over ℚ with the following data:

- at every prime ℓ, a closed system over ℤ with the scalar condition at ℓ, and an equivariant saturated realisation of the geometry in it;
- the prime defect bound, summed over all primes;
- at every prime P, a residue Gaussian geometry over an algebraic closure of F_P with a rank-preserving reduction map.

Two general constructions carry it, and the roadmap proves these theorems:

- **Base change of finite-mass systems.** Along an algebraic field extension K′/K, every finite-mass system over K has a base change. It is unique up to a unique rank-preserving isomorphism, and rank-preserving morphisms and group actions extend uniquely. Ranks of the base change are invariant under every K-automorphism of K′, with no separability assumed.
- **Residue data of a saturated realisation.** At a prime P, residue data exist over every algebraic extension of F_P when four hypotheses hold: the scalar condition at P, equivariance, additivity on two step subspaces and power invariance in local rank. Over any field of characteristic P, residue data satisfy the rank identity rank(t̄·red(S)) = rel(t·r(S), scale_1(o^κ)). They also satisfy the pairing bound b_y(ev z) ≤ ⟨(red∘y)°, (red∘z)°⟩.
- **Existence.** Every power-invariant Gaussian model gives an arithmetic Gaussian geometry, and so, through the existence chain, does every binary seed model. In this geometry every realisation is additive on two step subspaces, and the residue ranks are invariant under all of Gal(F̄_P/F_P).

Two blocks are stated here in places of their own, because their natural owners are not yet on main:

- the calculus of image defects of a saturated realisation (Layer 3), which belongs with ArithmeticGaussianGeometries Layer 2;
- a local-height bound at the lattice of a filtration with integer jumps (§4.5), which belongs with LatticeSystemsWithRealScalingAndPlaces Layer 13.

## Roadmaps this one depends on that are still pull requests

Open roadmap pull requests:

- ContinuousRankLatticesAndFiltrations
- ContinuousRankLatticesAndFiltrationsPartII
- LatticeSystemsWithRealScalingAndPlaces
- EntropyProfilesAndGaussianModels
- EntropyProfilesAndGaussianModelsPartII
- RealisationOfMatrixRankFunctionals

Not yet pull requests. Both are earlier in the merge order, and their designs are accepted on the board:

- ArithmeticGaussianGeometries, cited for §§1.1, 2.1, 4.1, 4.5, 5.1, 5.3 and 6.3;
- RealisationOfMatrixRankFunctionalsPartII, cited for §§1.1 and 3.1.

Their pull requests have to exist and merge before this one. I read them in their design READMEs on the board. This brief gave no head for them.

No supplier is on main. No citation depends on a revision's numbering: the overlap report lists no dropped id and no id that only an open revision defines.

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` already has the required form:

- it states every headline theorem with `sorry`: 1.3(b), 1.4(a)–(c), 1.5, 4.3(b), 4.4(a), 4.6, 6.1(b)–(d) and 6.2(a)–(c);
- it has the three definitions those statements need, as structures with real bodies: base change, residue data and arithmetic Gaussian geometry;
- it has no sorry'd data, no padding, no `set_option` and no `lemma`.

Its other 87 definitions restate the supplier definitions the statements use. The suppliers cannot be imported, and the earlier reviews compared these bodies mechanically with the suppliers' companion files. They are kept, in this roadmap's namespace. No declaration has the fully qualified name of a declaration of a readable roadmap.

The only Lean change is one sentence in the docstring of `Alphabet.IsArithmeticGaussianGeometry` (below).

## Supplier replacements and duplication removals

None was needed. I swept by object over main, the 420 open roadmap pull requests at their heads and the board's packages, looking for:

- base change of finite-mass, measured or submodule systems;
- residue data and residue geometries;
- image defects;
- local heights at integer-jump lattices;
- arithmetic Gaussian geometries;
- transport of Gaussian geometries along rank-preserving maps.

Results:

- ContinuousRankLatticesAndFiltrations lists "base change of finite-mass systems along algebraic field extensions" as outside its scope.
- The ArithmeticGaussianGeometries design hands "base change of Gaussian geometries, residue geometries, arithmetic Gaussian geometries …" to this roadmap.
- The "residue data" hits in ArithmeticDynamics, AutomorphicPadicLFunctionsPartII, EffectiveDiophantineMethods and SieveMethodsAndPrimePatterns are unrelated objects.
- LatticeSystemsWithRealScalingAndPlaces Layer 13, at its open head, states 13.1–13.5 and no bound of the form of 4.5.
- ArithmeticGaussianGeometries 1.3 (the lattice n(Y) of a decreasing family and its log index) is a different statement from 4.5, which bounds local heights at such a lattice.
- EntropyProfilesAndGaussianModelsPartII Layer 5 has no transport statement.

So this roadmap owns its six layers. No other open pull request changes this roadmap.

At the pins:

- Tau Ceti has no submodule systems, Gaussian geometries or residue data.
- Mathlib has extension of scalars of one submodule (`Submodule.baseChange`), which 1.2 and 1.5 use as a step. It has no base change of systems.

Every Mathlib and Tau Ceti name in the supplier contracts exists at the pin, in the file named:

- `Algebra.leftMulMatrix` and `Algebra.leftMulMatrix_eq_repr_mul`, at lines 1033 and 1051 of `Mathlib/LinearAlgebra/Matrix/ToLin.lean`;
- `IntermediateField.map` and `IntermediateField.equivMap`, at lines 473 and 809 of `Mathlib/FieldTheory/IntermediateField/Basic.lean`;
- `IntermediateField.finiteDimensional_adjoin`, at line 621 of `Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean`;
- `Submodule.baseChangeOrderEmbedding`, at line 647 of `Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.lean`;
- `FiniteField.frobeniusAlgEquivOfAlgebraic`, at line 363 of `Mathlib/FieldTheory/Finite/Basic.lean`;
- `tsum_eq_iSup_sum`, at line 319 of `Mathlib/Topology/Algebra/InfiniteSum/Order.lean`;
- `charP_of_injective_algebraMap`, at line 61 of `Mathlib/Algebra/CharP/Algebra.lean`;
- `TauCeti.labelEntropy`, at line 87 of `TauCeti/InformationTheory/LabelEntropy.lean`;
- the rest of the contracts' names, also found where the contracts place them.

## Supplier additions

Both records of `additions.json` name this roadmap itself as supplier: Layer 3 (§§3.1, 3.2) for `gap:image-defects-of-saturated-realisations`, and §4.5 for `gap:local-height-integer-jump-lattice`. Each section says in which roadmap and layer it belongs. Neither owner is on main, so the brief has the statement made here. Nothing is written outside the folder, and the README has no gap (`gaps=0`).

## README changes made in the port (upstream-reviewer read)

The package README already had the required shape. Its parts are in this order: the `**Summary.**` overview (483 words), Conventions, Layers 1–6, each with Examples and Dependencies, then Downstream consumers, Scope and ownership, Exact supplier contracts and References. No reordering was needed. Changes:

1. **Summary, residue headline: hypotheses made exact.** The bullet read as if the rank identity and the pairing bound needed all four hypotheses (H1)–(H4). 4.4 and 4.6 need only the scalar condition at P and a field of characteristic P. The bullet now says this in its first sentence and puts the other three hypotheses on the existence statement only. It also names the coordinates of S and t and the place of r in one coordinate. No claim was added.
2. **Review remark N03, the characteristic of F̄_P.** The accepted review asked for one sentence saying that the rank identity and the pairing bound apply at a prime of an arithmetic Gaussian geometry. Their `CharP (k P) P` hypothesis follows from `k P` being a field and a `ZMod P`-algebra. Changes:
   - a sentence in the docstring of `Alphabet.IsArithmeticGaussianGeometry`;
   - a clause in the second API bullet of 5.1;
   - Mathlib `charP_of_injective_algebraMap` added to the *Needs:* line of 5.1 and to the Mathlib contracts.

The other remarks of the accepted review (C01–C04, N01, N02 and the first half of N03) were already applied in the package. I checked each in the text:

- the source lines of 3.1 and 3.2 cite MDD/RedBound.lean alone;
- 3.2 credits "(d) for every group";
- 6.2 explains GGE/Diophantine/BinaryGaussianModel.lean;
- 6.2(a), (b) are stated in Lean;
- the Conventions give the sections of seed, represented and power-invariant models in matching order;
- the Dependencies paragraphs are complete;
- 5.2(b) says "on the mixed alphabet".

The README has no process wording, LaTeX or pull-request number (gate `residue`, `latex`, `prnum` all 0). It uses "is planned to use" for consumers, as the other roadmaps of this family do.

## Supplier citations checked

These were read at the open heads (CRLF, CRLF II, LSRSP, EPGM, EPGM II, RMRF), or in the board designs for AGG and RMRF II.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 1.5 | ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 10.1–10.3, 11.6, 12.1 | yes | yes | headings at the open head: 9.2 constructions, 9.3 morphisms, 10.1 measured systems, 11.6 completion, 12.1 rank-preserving morphisms |
| 1.4 | ArithmeticGaussianGeometries §1.1 | yes (design) | yes | (b) uniqueness of rd-nonexpanding extensions; (d) the join form |
| 2.1, 4.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2 | yes | yes | 5.1 lists (equivariance), (chain), (normal), (scale), (add), (lift), (dist lift), (power), mass 1 |
| 2.1, 4.1, 4.6 | ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2, 8.2 | yes | yes | |
| 3.1–3.2 | ArithmeticGaussianGeometries §2.1 | yes (design) | yes | (a) r(tS) = sat(t·r(S)); (d) mass 1 gives r(W^ι) = o^ι and r(t⁻¹B) = o^ι ∩ t⁻¹r(B) |
| 3.2 | RealisationOfMatrixRankFunctionalsPartII §1.1 | yes (design) | yes | "Additivity on direct sums, products and powers" |
| 4.3 | RealisationOfMatrixRankFunctionalsPartII §3.1 | yes (design) | yes | "Morphisms and isomorphisms" |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §§13.1, 13.2 | yes | yes | 13.1(a), (b): B_φ = φ·lr(S) − rel(scale_(−φ)S, n^ι), constant once n ⊆ scale_(−φ)(o); 13.2(a), (b) |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 12.3, 13.5 | yes | yes | 12.2(a) Λ = n of 11.4(c); 12.3(c), (d); 13.5 for finite-step y and ind n = 0 |
| 5.1 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | E(v, w) = Σ (w log abs(v) + negMulLog w) |
| 6.1, 6.2 | EntropyProfilesAndGaussianModelsPartII §§3.1, 4.3, 8.5, 9.1, 9.5, 11.4, 11.5 | yes | yes | headings present at the open head |
| contracts | RealisationOfMatrixRankFunctionals §1.3 | yes | yes | column spans |

## Adversarial mathematics pass (recomputed in the port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, λ_b witness | E = ℚ(i), b = (1, i) | i·1 = i has coordinates (0, 1); i·i = −1 has (−1, 0); so λ_b(i) = [[0, −1], [1, 0]] | as stated | none |
| Conventions, Frobenius witness | F_4 = F_2(ω), ω² = ω + 1 | ω ↦ ω² = ω + 1; ω + 1 ↦ ω² + 1 = ω; 0 and 1 fixed | as stated | none |
| 1.2 Check, (B4) is a condition | weights α, 1 − α; t = (1, i); A = L·(1, −i) | λ_b(t)·A² = {(p + iq, −i(p + iq))}, of dim_L 1; card(n)·rank(t·B A) = 2α | equal only at α = 1/2 | none |
| 3.2(e) against 3.2(f) | p = q·1_κ, tS = W^κ | v(det p) = κ·v(q) = v(q)·rank(W^κ) | the two laws agree | none |
| 3.2 Check, determinants | diag(2, 3); [[1, 1], [1, −1]] | v_2(6) = 1; det = −2, v_2 = 1, v_3 = 0 | as stated | none |
| 4.1(d) | t = 0; general t | t = 0: 0 + rd(red S, X) ≤ rd(red S, X); general: rd(t̄D, t̄X) + rd(D ∩ ker, X ∩ ker) ≤ rank(D + X) − rank(D ∩ X) = rd(D, X), and each defect term ≤ ldef | holds | none |
| 4.4(a) "≥" | u = [t ∣ P·1] | card κ − rank(t̄·red S) ≤ rel(o^κ, t·r S + scale_1 o^κ) = card κ − rel(t·r S, scale_1 o^κ) | holds | none |
| 4.4 Checks | t = P·1; t = q·1 with P ∤ q | P·1: 0 = rel(scale_1 r S, scale_1 o) = 0; q·1: rank S = lr(r S) | as stated | none |
| 4.5(a), two lines | finite-length system of K², S = r(ℓ), m = 1, Y_1 = r(ℓ′) | ℓ′ = ℓ: h = 1/2 − 0 and right side 1/2; ℓ′ ≠ ℓ: h = 1/2 − ∫_(0,1] dim(ℓ)/2 = 0, and trunc_1 r(ℓ) ∩ trunc_1 r(ℓ′) = scale_1(o), so the right side is 0 | equality | none |
| 4.5(a), route | j-th term | scale_j(G) ⊆ scale_1(o) + scale_(j−m)(Y_j), since Y_k ⊆ Y_j for k ≥ j and scale_(j−k)(Y_k) ⊆ scale_1(o) for k < j; o ∩ scale_(−u)(Y_j) = Y_j by purity | each step holds | none |
| 4.3 Check, ranks not subspaces | F_4, t = (1, ω)ᵀ | (w, ωw) = (w, (ω + 1)w) forces w = 0; both ranks 1 by the left inverse (1, 0) | as stated | none |
| 5.1 (A14) Check | ρ one point, v = (q), u = 1/2, q = 2 | left (1/2)·log 2 ≈ 0.347; E([1 ∣ 2], (1/2, 1/2)) = log 2 + (1/2)·log 2 ≈ 1.040 | holds | none |
| 5.3 Check | gdef(q·1, W), q = 12 | 2·log 2 + log 3 = log 12 | as stated | none |
| Summary, residue bullet | against 4.3(b), 4.4(a), 4.6 | 4.4 and 4.6 need only the scalar condition at P and characteristic P | restated precisely | change 1 |
| 5.1 API and 4.4 | k_P a field and a ZMod P-algebra | `charP_of_injective_algebraMap` gives CharP (k P) P | hypothesis available | change 2 |

## Unresolved, and notes for the maintainer

- **Suppliers not yet in pull requests.** ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII exist on this board only as designs that their reviews accepted. Their packages and pull requests have to exist and merge first.
- **Docstring claim I could not check.** The module docstring says that `IsSaturatedRealisation`, `IsClosedSystemHom` and `IsClosedSystemIso` have the bodies of ArithmeticGaussianGeometries' companion file. That file is not in this checkout, so I could not compare them. Round 2a of the red team compared them at the package's head and found them identical.
- **Binary model hypothesis.** GaussianModelsFromPlanarPricesPartII (earlier in the merge order, board design) says this roadmap "takes the existence of a binary model (11.3)". This roadmap instead keeps the binary seed model as the hypothesis of 6.2(c), and its Scope section says the existence belongs to GaussianModelsFromPlanarPricesPartII. The two texts are consistent; this roadmap states no unconditional existence.
- **Ownership against open pull requests** was checked against the 420 indexed heads through the search tools, and against the 44 sibling checkouts for the family's open roadmaps.
- No suspicious instruction was found in any text read.


Pull request: #7255 (roadmap/arithmetic-gaussian-geometries-part-ii at 7864ba0)
