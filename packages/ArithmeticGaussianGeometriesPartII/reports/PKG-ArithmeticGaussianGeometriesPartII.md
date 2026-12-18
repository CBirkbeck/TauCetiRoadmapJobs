# PKG-ArithmeticGaussianGeometriesPartII

Package of the accepted design of ArithmeticGaussianGeometriesPartII: `packages/ArithmeticGaussianGeometriesPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, as the base ArithmeticGaussianGeometries), `additions.json`; `sources.toml` unchanged (one work, AAC26; `sources check`: 0 problems; nothing requested, no `needs-references.toml`). `design/plan.json` is untouched.

## Headline theorems

Listed from the Summary before the Lean file was written. Every one is statable at the pins and stated, each with `sorry`.

| headline | README | Lean | status |
| --- | --- | --- | --- |
| Galois invariance of ranks under base change, for every K-automorphism of K′ | 1.3(b) | `IsSystemBaseChange.rel_map_algEquiv_eq` | stated |
| extension of rank-preserving morphisms along base changes, uniquely | 1.4(a) | `IsSystemBaseChange.existsUnique_comp_eq` | stated |
| extension of group actions by rank-preserving morphisms, uniquely | 1.4(b) | `IsSystemBaseChange.existsUnique_isRankPreservingAction` | stated |
| uniqueness of base change up to a unique rank-preserving isomorphism | 1.4(c) | `IsSystemBaseChange.existsUnique_bijOn` | stated |
| existence of base change along every algebraic extension | 1.5 | `IsFiniteMassSystem.exists_isSystemBaseChange` | stated |
| residue data exist over every algebraic extension of F_P under (H1)–(H4) | 4.3(b) (with 4.2) | `IsSaturatedRealisation.exists_isResidueData` | stated |
| the rank identity rank(t̄·red S) = rel_T(t·r S, scale_1(o^κ)) in characteristic P | 4.4(a) | `Alphabet.IsResidueData.rank_map_eq_rel` | stated |
| the pairing bound b_y(ev z) ≤ ⟨(red∘y)°, (red∘z)°⟩ for z with integer jumps | 4.6 | `Alphabet.IsResidueData.sqBusemann_le_pairing` | stated |
| every power-invariant model gives an arithmetic Gaussian geometry with exact two-step joins and Galois-invariant residue ranks | 6.1(b)–(d) | `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` | stated |
| every binary seed model gives such a geometry | 6.2(c) | `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` | stated |

Definitions made to state them, each with a real body: `IsSystemBaseChange` (1.1), `Alphabet.IsResidueData` (4.1), `Alphabet.IsArithmeticGaussianGeometry` (5.1). The supplier definitions they use are restated with the bodies of the companion files (88 blocks: 73 from the base package's file, which carries the CRL, LSRSP, EPGM, EPGM2, RMRF2 and AGG bodies, 10 from the EntropyProfilesAndGaussianModelsPartII head, 5 from the LatticeSystemsWithRealScalingAndPlaces head; copied by script and pruned to the definitions the statements reach; the only edit is "README" in a docstring replaced by the supplier's name, with seven of those docstrings rewrapped to 100 columns).

## Forms chosen for the formal statements, and what the README could not support

Nothing of the README is unsupported. Choices in the Lean forms, each said in the README's Conventions (Lean bullet) and at the section's "Lean:" line:

- **The place is not data.** LatticeSystemsWithRealScalingAndPlaces 12.2(a) makes Λ the map n of 11.4(c), and (A4) fixes B = X, so (A3), (A4), (A7) determine the place at ℓ from T_ℓ and r_ℓ (the README's first API bullet of 5.1 says so). `Alphabet.IsArithmeticGaussianGeometry` keeps (A3) "T_ℓ is a closed system" and drops the determined data. In 4.6 the ray ξ ↦ ev(ξ·y) and ev z are given as least closed upper bounds (`IsFiltrationLattice`), as in the Lean statement of LatticeSystemsWithRealScalingAndPlaces 12.3.
- **Residue fields.** `ZMod P` has no field instance for P : `Nat.Primes`, and an `Algebra (ZMod 1) k` into a field cannot exist (the image of 0 = 1 would be 1 ≠ 0), so the residue fields are a family `k : Nat.Primes → Type*` with fields `IsAlgClosed (k P)` and `Algebra.IsAlgebraic (ZMod P) (k P)`: any algebraic closure of F_P. The README's Conventions now define F̄_P as any algebraic closure (Mathlib's `AlgebraicClosure` an instance); all are isomorphic over F_P.
- **(H4)** is written v·r(∏_i U_i) in place of Σ_i v_i·r(U_i); 4.2 now says, citing 3.1(a), that the two are the same subspace.
- **Universes.** 1.5 puts N on a module in the universe of K′ ⊗_K W; 4.3(b) in that of k ⊗ W; 6.1 in that of M; 6.2(c) in `Type`, where EntropyProfilesAndGaussianModelsPartII 9.5 lands.
- **Alphabets.** Residue data and arithmetic Gaussian geometries are defined, as Gaussian geometries are (EntropyProfilesAndGaussianModelsPartII 5.1), on any coordinate alphabet; 5.2(b) and Layer 6 take the mixed alphabet, which EntropyProfilesAndGaussianModelsPartII 5.5 (its route exchanges coordinate sets by a size-preserving permutation of the mixed alphabet) and the existence chain need. The Conventions bullet "Gaussian geometries" now says this in place of "paths on the mixed alphabet".
- No statement uses a section `variable`; every binder is in the declaration's own signature. I put `#check @name` for all 13 declarations in one scratch file and elaborated it: every elaborated type carries the hypotheses of its README statement (finite mass of every system, algebraicity, the closed system, the saturated realisation, the scalar condition at P, `CharP k P`, the metric on X with its distance). The same file under `import Mathlib` and under the explicit header gives identical output.

## Corrections and the review's notes

All notes of the accepted review applied:

- C01: the source lines of 4.5, 4.6 and 5.3 now write `RPA/IntegralIdentityRes.lean`, `RPA/PrimesSubCondition.lean` and `GRE/DigitsCore.lean` (the folders are in the Sources bullet). `plan.json` stays as accepted.
- C02: the needs line of 4.1 and the Layer 4 Dependencies now list 1.1(a), Layer 3 (the image defect; 3.2(a) in a Check) and ArithmeticGaussianGeometries 2.1.
- C03: 1.1(a) is stated for every homomorphism of commutative rings R → R′ (N read over R is a finite-mass system with the same subspaces, rel, rank and mass; route unchanged: the axioms quantify over matrices only through their action, completeness, strictness and finite mass not at all). The Conventions cite it; the openings of Layers 3 and 4 and the needs lines of 3.1, 3.2, 4.1 cite it; Scope and ownership now says that Layer 3 uses of this roadmap only 1.1(a).
- C04: the five Checks that every candidate passes are gone. 1.3 has instead "(a) does not use (B5)" (the reviewer's verified B₂ into N₂); 1.4 "Extending the conjugation" (computed below); 4.3 "Ranks, not subspaces" over F_4; 6.1 "Distances at every prime" (through LatticeSystemsWithRealScalingAndPlaces 11.4(b)); 5.2's tautology is dropped, its Constants Check remains.
- C05: "which GaussianModelsFromPlanarPricesPartII is planned to construct from a certificate".
- N01: `ENNReal.tsum_eq_iSup_sum` (deprecated at the pin) replaced by `tsum_eq_iSup_sum` of `Mathlib/Topology/Algebra/InfiniteSum/Order.lean`, in the Conventions and the Mathlib contract.
- N02: the Field systems Check of 1.1 closes (B5): t·B(A) + t₁·B(A₁) = [t | t₁]·B(A ⊕ A₁), and every subspace is a finite sum of lines.

Other changes: a "Lean:" line at 1.1, 1.3, 1.4, 1.5, 4.1, 4.3, 4.4, 4.6, 5.1, 6.1, 6.2; 4.2 needs 3.1 (for the form of (H4)); 4.3 and 5.1 needs list `IsAlgClosed`, `Algebra.IsAlgebraic`; 6.1's needs and Dependencies now agree (LatticeSystemsWithRealScalingAndPlaces 11.4 added for its new Check); the Mathlib contract gains `IsAlgClosed`, `ZMod` as a field (`Mathlib/Algebra/Field/ZMod.lean`) and `CharP` (`Mathlib/Algebra/CharP/Defs.lean`); the LatticeSystemsWithRealScalingAndPlaces contract gains 3.4 (X and its distance, used by 4.6); the Tau Ceti contract names `TauCeti.labelEntropy` (`TauCeti/InformationTheory/LabelEntropy.lean`), on which the restated entropy of a partition is built. The opening overview is 476 words; nothing else of the design's text changed.

## Supplier additions

The plan's two `gaps` entries are sections of this roadmap, as the design placed them, because neither natural owner is on main (ArithmeticGaussianGeometries is a board package, LatticeSystemsWithRealScalingAndPlaces an open pull request); each keeps its sentence saying where it belongs. `additions.json` has one record per slug, supplier `ArithmeticGaussianGeometriesPartII`, no unit files: `image-defects-of-saturated-realisations` → Layer 3, keyed to its section 3.2 "Laws of the image defect" (the check matches a record to a section title, and a layer heading is not a section); `local-height-integer-jump-lattice` → 4.5. No statement was found missing at this stage. `additions.package_problems`: `[]`.

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

Searched by object (base change of finite-mass or measured systems, residue data, image defects, arithmetic Gaussian geometries, integer jumps, residue geometries) on main, in the 44 open roadmap pull requests at their heads (`roadmaps grep`, index of 2026-12-18T08:22:34Z) and in the board packages:

- ContinuousRankLatticesAndFiltrations (its Scope) names base change of finite-mass systems along algebraic extensions as planned under the name ArithmeticGaussianGeometriesPartII.
- LatticeSystemsWithRealScalingAndPlaces leaves saturated realisations and arithmetic Gaussian geometries to later roadmaps (its Scope); its 9.1 reduction and 12.2–12.3 places are cited, not restated.
- EntropyProfilesAndGaussianModelsPartII mentions residue geometries only as work of its consumers.
- GaussianModelsFromPlanarPricesPartII (board design, not in the merge order) names this roadmap as the owner of arithmetic Gaussian geometries.
- Pinned Mathlib has `Submodule.baseChange` (one submodule), not base change of systems; pinned Tau Ceti has no submodule systems, rank functions of this kind, Gaussian geometries or residue data.

No duplication found: nothing removed. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (all are under `TauCetiRoadmap.ArithmeticGaussianGeometriesPartII`).

## Adversarial pass

One row per statement written or changed in this package (the design's statements were recomputed by the accepted review).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `IsSystemBaseChange` (B4), Lean form | E = K, b = (1); E = ℚ(i), b = (1, i) | Mathlib entry (i, j) of `leftMulMatrix b x` is the i-th coordinate of x·b_j: for E = K the matrix of x is (x), A^1 ≅ A, card n = 1, so (B4) reads rank(t·B A) = rank(tA); for c = i, i·1 = i gives column (0, 1), i·i = −1 gives (−1, 0), λ_b(i) = [[0, −1], [1, 0]] | matches the README convention | none |
| 1.1(a) for R → R′ | ℤ → ℚ with the field system of ℚ; the zero ring | axiom (iv) for an integer t is axiom (iv) for its image in ℚ; completeness, strictness, rel(W, 0) = 1 unchanged; over R′ = 0 the module is 0 and every rel is 0 | holds | stated for every ring map |
| 1.3(b) Lean | σ = id; L = ℚ(i), weights 1/2, t = (1, i), A = L·(1, −i); t = 0 | id: both sides equal; σ(t)·B(A) = 0 × L, t·B(A) = L × 0, ranks 1/2 and 1/2; t = 0: 0 = 0 | holds; subspaces differ | none |
| 1.3 Check "(a) does not use (B5)" | K = ℚ, K′ = ℚ(i), ι = 1, U_1 = U_2 = ℚ, t = (1, i) | rank B₂(ℚ) = 2·1/2 = 1 = dim ℚ; Σ t_i·B₂(U_i) = (K′ + i·K′)² = K′², rank 1 = dim_(K′) K′ | agrees with the field system of K′ | new Check |
| 1.4(a)–(c) Lean | N₂ (B5 fails) | in one coordinate t·B(A) ∈ {0, K′²} of ranks 0, 1, the line K′·(1, 0) of rank 1/2 at distance 1/2 from both | uniqueness needs (B5), which `IsSystemBaseChange` carries | none |
| 1.4 Check "Extending the conjugation" | L = ℚ(i), b = (1, i), A = L·(1, i) ⊆ L² | J(1, −i) = (i, 1) = i·(1, −i), J(1, i) = (−i, 1) = −i·(1, i); σ(1, −i) = (1, i), so σ(V₊) = V₋; λ_b(a + bi) = [[a, −b], [b, a]] rational, commutes with σ; σ(A) = L·(1, −i), and (1, −i) = c·(1, i) forces c = 1, −i = i: false | χ_σ exchanges the factors; the identity is not the extension | new Check |
| 1.5 Lean | K′ = K; F_2 → F̄_2 | identity base change; N₀ = all subspaces of F̄_2^ι (finitely many vectors lie over some F_(2^k)), already complete | holds | none |
| `Alphabet.IsResidueData` (N5) | t = 0; t = 1; t = P·1 in characteristic P | t = 0: rel_N(red 0, 0) ≤ rel_T(r 0, 0) = 0 forces red 0 = 0, as (N1) and strictness do (rank 0); t = 1: rel(red S, red S) = 0 ≤ 0; t = P·1: P̄ = 0, rel_N(red S, 0) = rank S ≤ rel_T(r S, scale_1 r S) = lr(r S) = rank S | consistent, the last with equality | none |
| 4.2 (H4), product form | κ = 2, v = (1 1) | v·(Y₁ × Y₂) = Y₁ + Y₂ = Σ_i v_i·Y_i; r(U₁ × U₂) = r(U₁) × r(U₂) (3.1(a)) | same subspace | sentence added |
| 4.3(b) Lean | trivial scalar condition (v = 0) | the reduction is then over ℚ (LatticeSystemsWithRealScalingAndPlaces 9.3(b)), no system over F_P | (H1) needed, carried as `hscalar` | none |
| 4.3 Check "Ranks, not subspaces" | F_4 = F_2(ω), ω² = ω + 1, t = (1, ω)ᵀ | σ(ω) = ω² = ω + 1; (w, ωw) = (w, (ω + 1)w) forces w = 0; (1, 0)·(1, ω)ᵀ = 1 = (1, 0)·(1, ω + 1)ᵀ, so both images have rank 1 − 0 = 1 | ranks equal, subspaces meet in 0 | new Check |
| 4.4(a) Lean | t = 0, 1, P·1, q·1 with P ∤ q; characteristic ≠ P | 0 = rel(0, scale_1 o^κ) = 0; rank S = lr(r S); 0 = rel(scale_1 r S, scale_1 o^ι) = rel(r S, o^ι) = 0; rank S = lr(q·r S) = lr(r S); in characteristic ≠ P, t = P·1 gives rank S on the left and 0 on the right | holds; `CharP k P` needed | none |
| 4.6 Lean | z = const_0; y = const_c; z = const_(1/2) | const_0: n(z°) = o, b(o) = 0, ν′ has second marginal at 0, right side 0; const_c: y° = const_0, every ray point is o, b ≡ 0, first marginal of ν′ at c, right side 0; const_(1/2): z(0.3) = ⊤ but z(⌈0.3⌉) = z(1) = ⊥ | 0 ≤ 0 twice; const_(1/2) is excluded by the integer-jump hypothesis | none |
| `Alphabet.IsArithmeticGaussianGeometry` | (A5) at q = ℓ, q = −1; P = 1 if indexed by ℕ; (A14) with m = 0; one step subspace of rank u, v = (q) | v_ℓ(ℓ) = 1, v_ℓ(−1) = 0; `Algebra (ZMod 1) k` would send 0 = 1 to 1 ≠ 0, so indexing by `Nat.Primes`; m = 0: S_0 = ⊤, both sides 0; (1 − u)·log abs(q) ≤ η(u) + (1 − u)·log abs(q) + η(1 − u) | holds; the ℕ-indexed form would be unsatisfiable | indexed by `Nat.Primes` |
| 6.1 Lean | (c) with U ⊆ U′; (d) with t over F_P | r(U′) = r(U) + r(U′) by monotonicity; σ(t) = t | holds | none |
| 6.1 Check "Distances at every prime" | y = F x, y′ = F x′ | (c) is r(y_a + y′_b) = r(y_a) + r(y′_b) for step subspaces, the hypothesis of LatticeSystemsWithRealScalingAndPlaces 11.4(b), whose conclusion is d(n(F x), n(F x′)) = d(F x, F x′) | holds | new Check |
| 6.2(c) Lean | universes | EntropyProfilesAndGaussianModelsPartII 9.5 and 11.4 land in `Type`, and 6.1 keeps the universe of M | `Type` throughout | none |
| F̄_P any algebraic closure | `AlgebraicClosure (ZMod 2)` and another closure | isomorphic over F_2; residue data move along the isomorphism by 4.3(a), an extension of degree 1 | statements independent of the choice | Conventions |
| alphabet generality | 5.2(b); 4.4, 4.6 | EntropyProfilesAndGaussianModelsPartII 5.5 exchanges a finite coordinate set with a disjoint copy by a size-preserving permutation of the mixed alphabet; the routes of 4.4 and 4.6 use no alphabet | 5.2(b) and Layer 6 on the mixed alphabet, the rest on any | Conventions |

## Elaboration

`lake env lean` on `packages/ArithmeticGaussianGeometriesPartII/Suggested.lean`, from the content checkout: exit 0, about 3 s, exactly 10 warnings, all `` warning: declaration uses `sorry` `` (lines of the 10 theorems), no other message. The header is 19 Mathlib modules and `TauCeti.InformationTheory.LabelEntropy` (the restated entropy of a partition uses `TauCeti.labelEntropy`). Its object files are present in the pinned Tau Ceti build, and no build was run. `#min_imports` proposed 6 Mathlib modules, one of them unrelated (`Mathlib.Algebra.Lie.OfAssociative`), so I listed the carriers' modules by hand. The `#check @` output under this header and under `import Mathlib` is identical. Pins: Mathlib 9a422c5, Tau Ceti f98bd9c, as in `lake-manifest.json`. The import of a Tau Ceti module means the worker runs a targeted build, which it refuses below 20 × 10⁹ B free. At the end of this run 26 042 650 624 B were free.

## Dependency check

```
depcheck: 42 roadmaps, 142 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The merge order already lists the roadmap after ArithmeticGaussianGeometries, its last supplier.

## Other checks

- Full gate on a scratch copy of the three files: every count 0 except `git=1`. The copy is not a git checkout, so this failure comes from the copy, not the files.
- `board.file_problems` on README.md, Suggested.lean, metadata.toml, sources.toml and additions.json: `[]` each.
- `roadmaps resolve` on the README: one lead, "ArithmeticGaussianGeometries Layer 2: no roadmap ArithmeticGaussianGeometries on main or in an open pull request". It is a false positive: the base roadmap is a board package, earlier in the merge order, and its Layer 2 "Saturated realisations" exists there. The lead comes from the sentence in 3.2 that says where Layer 3 belongs. Lean names found nowhere: none. On this host, names outside TauCetiRoadmap are not checked, so the Mathlib and Tau Ceti declarations that the README and Suggested.lean name (22 of them) were elaborated with `#check @` at the pins. Each contract file was confirmed to contain its declaration.
- Every cross-roadmap citation was resolved against the open heads, which are byte-identical to the design stage's copies: ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, its Part II and RealisationOfMatrixRankFunctionals. ArithmeticGaussianGeometries was read at its latest package text (sections 1.1, 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 as cited), and RealisationOfMatrixRankFunctionalsPartII at its package branch (1.1, 3.1). The citations added here (LatticeSystemsWithRealScalingAndPlaces 3.4 and 11.4(b), RealisationOfMatrixRankFunctionalsPartII 3.1(d)) state what is used.
- Ownership against open pull requests was checked through the 44 listed in the brief, which `roadmaps grep` and `roadmaps show` searched. No open pull request changes this roadmap or drops an id it cites (overlaps: none).
