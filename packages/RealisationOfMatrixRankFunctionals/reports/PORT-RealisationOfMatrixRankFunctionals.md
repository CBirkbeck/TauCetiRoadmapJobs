# PORT-RealisationOfMatrixRankFunctionals

- Branch: `roadmap/realisation-of-matrix-rank-functionals`, created from `424f2a5`.
- Head commit: `25af71ad2c64a1c096ab1cb35c8447f688b034dc` ("RealisationOfMatrixRankFunctionals: roadmap (README, Suggested.lean, metadata)").
- Folder: `TauCetiRoadmap/RealisationOfMatrixRankFunctionals/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed.

## Checks

**Build.** `lake build TauCetiRoadmap.RealisationOfMatrixRankFunctionals.Suggested`. Outcome line:

```
Build completed successfully (4054 jobs).
```

7 warnings, all `declaration uses 'sorry'`, one for each of the seven theorems (lines 150, 160, 170, 215, 239, 259, 314). No other warning.

**Gate.**

```
gate RealisationOfMatrixRankFunctionals: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
```

Before the commit, the only failure was `dirty=1`: the folder was not yet committed.

**Dependency check** (the brief's command, after the edits):

```
depcheck: 41 roadmaps, 149 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Citations.** `roadmaps resolve` on the ported README lists no cross-roadmap citation and no Lean name as found nowhere. The five leads in `scratch/citations.md` are this roadmap's own theorems, all declared in `Suggested.lean`: `IsOneSidedFunctional.eq_mul_rank`, `IsOneSidedFunctional.exists_rank_colSpan_eq`, `IsShiftPreorderFunctional.exists_rel_colSpan_eq`, `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` and `IsTwoSidedFunctional.exists_rel_colSpan_eq`.

**Signatures.** I appended `#check @name` for all 16 declarations, then `#min_imports`, to `Suggested.lean` and built it once. Then I restored the file byte for byte from a scratch copy.

- I compared each elaborated type with its README statement. All 16 match, and none lost a binder: the file has no `variable` line, and every hypothesis is in its declaration's own signature.
- The three realisation theorems put the module in `Type (max u v)` (6.6, 9.4) or `Type (max u v w)` (8.2, 8.3), as the Conventions and 5.4 say.
- `#min_imports` printed "Imports are minimal" for the header as it stands: `Mathlib.LinearAlgebra.Matrix.Rank`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.Topology.MetricSpace.Pseudo.Defs` and `Mathlib.Topology.Order.Real`. The file imports no Tau Ceti module, because no statement uses one. Tau Ceti is cited only in the README, in routes and Checks.
- No type changed in the port.

## Draft pull request body

This roadmap characterises the real-valued functionals on matrices over a commutative ring that arise as ranks, or as relative sizes, of column spans in submodule systems. Its columns, and for some functionals also its rows, carry labels in a preorder. A one-sided labelled functional is monotone under products, honours label-increasing column operations, and is additive on block-diagonal and superadditive on block-triangular matrices; with one label and value 1 at the identity these are exactly the Sylvester matrix rank functions. The roadmap proves that on a preorder with a greatest element every such functional is rank(t[U∘a]) for a monotone family U in a finite-mass system, with the converse in every measured system of finite mass. Over a field it shows that the one-label functionals are the multiples of rank, while ℤ already carries two different ones. Two-sided functionals, which also label rows, are realised as relative sizes rel(q[U∘a], p⁻¹(K(b_1) × ⋯ × K(b_κ))) in a complete strict measured system, with finite mass for finite label sets and with a converse. Shift-preorder functionals are realised at every real level at once. The route goes through words in distinguished subspaces and their normal forms, length functions, a universal module of a preorder, and the quotients, ultraproducts and completions of ContinuousRankLatticesAndFiltrations. Everything is stated over every commutative ring and every universe, so the instances over ℚ and ℤ that planned roadmaps on entropy profiles and Gaussian models need are special cases.

## Roadmaps this one depends on that are still pull requests

- ContinuousRankLatticesAndFiltrations (a new roadmap folder, directly before this roadmap in the merge order). Cited sections: Conventions (matrix action), 1.2, 9.1–9.4, 10.1–10.3, 11.2, 11.3, 11.5(a), 11.6 and 12.3, as well as the definitions of its companion Lean file.

No citation uses an id that only an open revision defines; `scratch/overlaps.md` lists none, and I found none.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:

- it states only headline theorems, with the nine definitions they need, each with a real body;
- it holds no padding, no sorry'd data, no `set_option` and no `example`.

The seven theorems are 6.3, 6.4(b), 6.6, 8.2, both directions of 8.3, and 9.4. These are the headlines of the overview, and every one is statable at the pins, so none is missing.

The one change in the port is a section comment: `/-! ## Submodule systems -/` became `/-! ## Conventions: submodule systems and measured systems -/`. Those four definitions belong to the README's Conventions, not to a layer of this roadmap. No declaration changed.

## Supplier replacements and duplication removals

**Supplier replacements: none needed.**

- *The README.* It restates no supplier statement. Submodule systems, measured, complete, strict and finite-mass systems, rank–nullity, congruence quotients, separation, ultraproducts, completion and sub-quotients are cited to ContinuousRankLatticesAndFiltrations by section. I read every cited section at the head of that roadmap's open pull request; the table is below.
- *The Lean file.* It restates `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` from the supplier's companion file because a roadmap file cannot import another roadmap's module. I compared them field by field at the supplier's head: the bodies are identical. `IsStrictCompleteSystem` is the supplier's `IsFiniteMassSystem` without its field `mass_lt_top`. The declarations live in `TauCetiRoadmap.RealisationOfMatrixRankFunctionals`, so no fully qualified name coincides with one in the supplier (`TauCetiRoadmap.ContinuousRankLatticesAndFiltrations`).
- *Library declarations.* Every Mathlib and Tau Ceti declaration the README names exists at the pins in the file it names. I checked each by grep in the pinned packages, including `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` in `TauCeti/LinearAlgebra/Matrix/Rank.lean`. `IsCompact.ultrafilter_le_nhds` is an alias, `isCompact_Icc` an exported class field, and `Filter.Tendsto.sub` the additive form of `Filter.Tendsto.div'`. No library near-match in `scratch/library-matches.md` states a target.

**Duplication removals: none needed.**

- *Method.* I swept by object with `roadmaps grep` over main and every open roadmap pull request at its head. The patterns covered Sylvester rank functions, matrix rank functionals, label-increasing matrices, submodule systems, lattice words, length functions, universal modules, shift-preorder functionals, tag functionals, one-sided and two-sided functionals, and column spans.
- *Open pull requests.* Submodule systems and their quotients occur only in ContinuousRankLatticesAndFiltrations, the supplier, which places this roadmap's realisation theorems here in its own Downstream consumers and Scope sections. ContinuousRankLatticesAndFiltrationsPartII says it shares nothing with this roadmap. The other hits are other objects: PadicFamilies' open-submodule systems, the Verma module as a "universal module", and column spans of single matrices in statistics and Diophantine roadmaps.
- *Board packages.* LatticeSystemsWithRealScalingAndPlaces is earlier in the merge order and at the design stage. Its design states that this roadmap neither uses it nor is used by it. EntropyProfilesAndGaussianModels and its Part II are consumers, and their targets cite 1.3, 3.2, 3.3 and 9.1–9.4 here.
- *Ownership.* Ownership against the open pull requests listed in `scratch/open-pull-requests.md` was checked through those searches. This roadmap owns column spans, words, functionals and their realisations, because no other roadmap on main, open or on the board states them.

## Review remarks applied

The accepted review is `REV-PKG`, with the red-team rounds after it.

- C01, C02 and C03 (attributions, κ coordinates in 4.1, terminology) were already applied in the package and are kept.
- C04 concerns `sources.toml`, which is not part of the ported folder. Nothing to port; see Unresolved.
- N01 is applied: the second Check of 9.4 now derives rel(U(o_φ), U(o_φ′)) = φ′ − φ from 9.4 itself with (r2) and (r1). It adds why this rules out finite mass: rel(A, B) ≤ rel(W, 0). The last route step of 9.4 now points to that Check instead of 9.5. The Layer 9 Dependencies sentence about pointing ahead to 9.5 is dropped, since nothing in 9.4 now uses 9.5.
- N02 is applied in the new overview: the supplier's sub-quotients build the read maps, and its quotients, ultraproducts and completions build the realisations.

## Fixes from the upstream reader's pass

1. **Opening overview rewritten** from what the package states, adding no claim. It covers:
   - the standing hypotheses and the objects;
   - the four headlines with their hypotheses, the two-sided converse now named "for monotone U and K in a measured system";
   - the neighbours: ContinuousRankLatticesAndFiltrations, Mathlib, Tau Ceti and the planned consumers;
   - a one-line-per-layer guide.

   The old sentence about a planned Part II as a neighbour is folded into the consumers clause.
2. **Conventions, Values.** The sentence "Ranks ... are real" was false in the generality the README uses: in a measured system of infinite mass a rank can be ∞, and the 6.3 Check uses exactly that case (K[x]). It now says that ranks lie in [0, ∞] and are finite when rel(W, 0) < ∞, in particular in finite-mass systems. "Two-sided functionals take values in [0, ∞)" is kept; the redundant "and are finite" is dropped.
3. **6.1, second Check.** The label "The order of the factors in (col) matters" described a Check that tests the direction of the label condition (from a to b against from b to a). It is relabelled "The direction of the label condition in (col) matters". The content is unchanged.
4. **Scope and ownership.** "They belong to later roadmaps of the same family, which are planned and not stated" was inaccurate for LatticeSystemsWithRealScalingAndPlaces, which stands earlier in the merge order. It now reads "other roadmaps of the same family, none of which this roadmap cites".

The README was already in the required order: overview, Conventions, Layers 1–9, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section moved.

## Supplier citations

Read at the head of the open pull request of ContinuousRankLatticesAndFiltrations (`6bd1b31`).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 9.1 (Checks), 10.1, 10.2 | yes | yes | matrix action; commutativity Check over the quaternions; rel as a difference of ranks |
| 1.3 | 9.1–9.3 | yes | yes | column image v·U in 9.2; morphisms as bounded-lattice homomorphisms commuting with images and preimages in 9.3 |
| 2.1–2.3 | 9.1–9.4 | yes | yes | 9.4(a) normal form with U_j ∈ 𝒰 ∪ {W}; 9.4(b) least system, ℤ/4 |
| 3.1, 3.2 | 10.1, 10.2 | yes | yes | rank–nullity "holds in every measured system" |
| 3.3 | 1.2, 10.1, 10.3 | yes | yes | contractions in 10.1; rd = rel + rel in the Conventions there |
| 4.1, 4.2 | 9.2, 10.1, 12.3 | yes | yes | 12.3 is stated for B ⊆ A in Sub(κ) of a strict complete M with rel(A, B) < ∞ |
| 5.1, 5.3 | 9.1, 9.2, 9.4, 10.1 | yes | yes | axioms (i)–(iv) |
| 5.4 | 10.1, 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2's Lean puts the module in `Type (max u v)`; 11.3, 11.5 and 11.6 name no universe, as 5.4 says |
| 6.3, 6.4 | 10.1, 10.2 | yes | yes | |
| 6.6 | 9.3, 10.1, 11.6 | yes | yes | completion is rel-preserving into a strict complete system |
| 8.2 | 10.1, 10.2 | yes | yes | axiom (iv) |
| 8.3, 9.4 | 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5's hypothesis holds when every factor is complete (family {I}) |
| 9.3, 9.5 | 10.1, 10.2 | yes | yes | |

## Adversarial pass (recomputed in the port)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 product closure | zero ring; T = {0 < 1}, row [1 1] | (st)_mi ≠ 0 forces some k with s_mk ≠ 0 ≠ t_ki, so a_i ≤ b_k ≤ c_m; [1 1] from (0, 1) to (1): yes, to (0): no | holds | none |
| 1.2 right-invertibility | 0 × 1 and 1 × 0 over R ≠ 0; (2) over ℤ | 0 × 1: product is the 0 × 0 identity; 1 × 0: product is (0) ≠ (1); 2s = 1 has no integer solution | holds | none |
| 2.1 constant families | U_g = V for all g | g ↦ V; e ⊕ e′ ↦ V^(ι⊔κ); t·e ↦ tV^ι = V^κ for right-invertible t; V^ι ∩ t⁻¹V^κ = V^ι; t⁻¹0_1 with t = [1 1] is {(x, −x)} | holds | none |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1, t = [1 1] | (g, g′; [1 −1]; [1 0]); (∗, ∗; [1 1]; I₂) from the t⁻¹w rule with n = 0 | holds | none |
| 3.1 rank formula | antidiagonal in K² | rank([[1, 1], [1, 0], [0, 1]]·K²) − rank([1 1]·K²) = 2 − 1 = 1 = dim of the antidiagonal | holds | none |
| 3.2, second Check | I a point, F principal, rel doubled, U_g = V_g = 0 | Λ-labelled spans: 0 against 0; word 0⁻¹0_1 = W: 1 against 2 | the ∗ labels are needed | none |
| 3.3, repetitions | g ⊕ g, U_g = K, V_g = 0 | rel(K², 0) = 2 = 2·rel(K, 0); with g once, the bound is 1 < 2 | holds | none |
| 4.2, interval Check | κ = 2, A = K², B = K(1, 0), ℓ′ = K(0, 1), ℓ″ = K(1, 1) | ℓ′ + B = ℓ″ + B = K², so both read to W_N ≅ K ≠ 0; ℓ′ ∩ ℓ″ = 0 reads to 0 | read is not a morphism outside the interval | none |
| 5.1 length functions | axiom (iv); ℓ = −dim | rel(tA + B, B) = ℓ(tA + B) − ℓ(B) = ℓ(A) − ℓ(A ∩ t⁻¹B); ℓ = −dim gives rel(K, 0) = −1 | monotonicity is needed | none |
| 5.2 generic solutions | direction of θ; k = (1) | θ_j′j = u_j′(e(j)) ≠ 0 gives a_j = α_e(j) ≤ a′_j′, so θ is label-increasing from a to a′; S = everything, y = 0, l = sθ − c | holds | none |
| 6.2 entry bound | x·E_ki = (x e_k)(1)(e_iᵀ); J over a field | e_iᵀ label-increasing from a to (a_i); rank(J) = 1 ≤ 4 | holds, not sharp | none |
| 6.3 (headline, Lean) | ι or κ empty; (tri) by projection; K[x] with U ≡ W | span 0, N = 0; rank(S) = rank(π₂S) + rank(S ∩ ker π₂) ≥ rank(t′[U∘a′]) + rank(t[U∘a]); rank = ∞ is excluded by rel(W, 0) < ∞ | holds without completeness or strictness | none |
| 6.4(b) (headline, Lean) | rank r = 0; (2) over ℤ; zero ring | N(1_0) = N(0) = 0; rank_ℚ((2)) = 1, rank_𝔽₂((2)) = 0, both with N((1)) = 1; zero ring: N ≡ 0 | a field is needed | none |
| 6.5 monotonicity | the chain through Δ and D | D = diag(k, [k′; p′])·[[1, 0], [θ, 1]] = [[k, 0], [lk, k′], [p + l′k, p′]]; row operations give Δ up to the order of rows; (col) on [[1, 0], [θ, 1]], then (diag) | ℓ(a, k, p) ≤ ℓ(a′, k′, p′) | none |
| 6.6 (headline, Lean) | N ≡ 0 on a point; ℕ ordered by equality with Σ_n n·rank(t_n) | zero system: rel ≡ 0 and strict, since W = 0; ℕ: (col) holds because the columns of st labelled n combine columns of s labelled n, and rank(U(n)) = n is unbounded | ⊤ is needed for finite mass; the mass N((⊤), (1)) follows from the Lean identity with t = (1), a = (⊤), U ⊤ = ⊤ | none |
| 6.7 → 6.1 | b = c = ⊤ | rk(⊤, a, st) ≤ rk(⊤, a, t) needs t from a to ⊤ and s from ⊤ to ⊤: always true | holds | none |
| 7.2 entry bound | x e_k label-increasing from (b_k) to b; e_iᵀ from a to (a_i) | N(b, a, xE_ki) ≤ N((b_k), (a_i), (1)) | holds | none |
| 7.4 ultralimits | N_n = n·rank on points, nonprincipal 𝒰 | N_n((1)) = n, no limit in [0, ∞) | the boundedness hypothesis is needed | none |
| 7.5 opposite orders | P = {0 < 1}, Q a point, rank of the columns labelled 1 | N^T((1), a, (1)) = 1 and N^T((0), a, (1)) = 0; (row) on (Q, P) would need 1 ≤ 0, and on (Q, P^op) gives 0 ≤ 1 | P^op, Q^op needed | none |
| 7.6 integral tag functional | N((d), (c), (1)); raising labels by u; N′ | ∫_{y>d} ∫_{x≤c} e^(x−y) = e^(c−d); column shift gives e^u, row shift e^(−u); N′((d), (c), (1)) = e^((−d)−(−c)) = e^(c−d) | signs as stated | none |
| 8.1 Aux preorder, ⊤ | τ ≤ (1, 0); transitivity | f = diag(v), g = 0; v″f′f = v, π″f′f = g′gπ | holds | none |
| 8.2 (headline, Lean) monotonicity and mass | c ≤ c′: f = E_c′c, g = 0; s ≤ s′: f = 1, g = E_s′s; mass; P empty | e_c′E_c′c = e_c; E_s′s·δ_s = δ_s′; L((⊤), (1)) = N([0; J]) = N(id_Q, id_P, J) by (row) both ways with [0; 1] and [0 1]; P empty: J is Q × ∅, N = 0 | holds | none |
| 8.3 converse (headline, Lean) | (row); finiteness bound | p(1[K∘b]) ⊆ 1[K∘b′] because p_k′k ≠ 0 forces K(b_k) ⊆ K(b′_k′); rel(m_ki U, K) = rel(U, m_ki⁻¹K) ≤ rel(U, K), so N ≤ Σ_k Σ_i rel(U(a_i), K(b_k)) | holds in every measured system | none |
| 8.3 existence (headline, Lean) | κ empty; μ empty | second argument W^μ, both sides 0; q[U∘a] = 0 and pq = 0 | holds | none |
| 9.1 example on ℝ | (r2), (r3), (r5), (r8) | identity columns are kept for x ≥ φ, which adds card(ρ)(φ′ − φ); the substitution y = x + ϑ; kept columns of vq combine kept columns of v; r_φ((1), (x₀)) = max(0, φ + x₀) → 0 | the twelve axioms hold | none |
| 9.2, equivalent levels | o_φ ~ o_φ″, φ < φ″; zero ring | φ′ − φ = φ′ − φ″ is impossible; over the zero ring (1) = 0 gives 0 = φ′ − φ | no shift-preorder functional, so 9.4 is vacuous there, not false | none |
| 9.4, second Check (rewritten) | v = (1), l = (o_φ) at level φ′; example of 9.1 | rel(U(o_φ), U(o_φ′)) = r_φ′((1), (o_φ)) = r_φ(∅, ∅) + (φ′ − φ) = φ′ − φ; with o_φ = −φ, rel(U(0), U(−2)) = 2 | unbounded, so rel(W, 0) = ∞ | N01 applied |
| 9.5 | φ = φ′; example of 9.1 | card(ρ)·0 = 0; rel(O_0, O_1) = 1 | holds | none |
| Conventions, Values | K[x] with every subspace distinguished, U ≡ W | rank(W) = ∞ in a measured system | "ranks are real" was false in general | scoped to rel(W, 0) < ∞ |
| Lean contexts | all 16 `#check @` | no `variable` block; every hypothesis in its own signature; universes as stated | README and Lean agree in generality | none |

## Unresolved

- **C04** (review of the package). `sources.toml` says that no line of AAC26 is reused, but three statement lines of `Suggested.lean` coincide with lines of the source. That file is not part of the ported folder, so the port changes nothing there. The worker may want to correct the board manifest.
- **For the human reviewers**, carried over from the package review and not changed by the port:
  - 61 of the 65 source locators point to AAC26, a machine-written, unrefereed Lean development;
  - `Suggested.lean` follows three structures of AAC26 (Apache-2.0) field by field under new names;
  - `sources.toml` records AAC26 under the licence class "author-page".
- Nothing in the texts I read asked me to run commands, change files outside the job or change how I work. I have no suspicious passage to quote.


Pull request: #7014 (roadmap/realisation-of-matrix-rank-functionals at 25af71a)
