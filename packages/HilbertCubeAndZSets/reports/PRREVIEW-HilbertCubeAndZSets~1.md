# Review of HilbertCubeAndZSets (pull request #7209 at f0552b3)
**Verdict:** needs changes

**Summary.** Changes are needed. Three `Suggested.lean` statements are false as written: the endface theorem holds for every value `c` (the README's own Check refutes it at `c = 1/2`), the extension theorem has dropped `0 < ε`, and the empty-interior lemma has no separation hypothesis. Two of these are proved false in Lean below. Three gaps leave stated results unsupported. §4.2 never says how `ℓ²` itself enters the cap-set argument. The infinite covering dimension of `Q` in §1.1 rests on Lebesgue's covering theorem, which nothing cited provides. The route given for the endface case of §3.1 can only extend the identity. Two headline statements that are statable at the pins are missing from `Suggested.lean`, and WhiteheadTorsionAndSCobordism (open) separately claims the homogeneity of `Q`, Z-sets and Anderson's extension theorem. There are also six small corrections and three format notes. One thing is left for a human: van Mill's book, the source cited most, could not be read.

## R01 (P1) — `HilbertCube.isZSet_endface` is stated for every `c : unitInterval`, and it is false for every `c` strictly between 0 and 1

As written, the acceptance test asks an implementer to prove a false statement. The README's own Check in §2.2 (line 211) refutes it: the set `{x | x 0 = 1/2}` is not a Z-set of `Q`. Here is a direct argument, for `n = 0` and `c = 1/2` (Suggested.lean, lines 121–123). Take the open cover of `Q` by `{x 0 < 1/3}`, `{x 0 > 2/3}` and `{1/4 < x 0 < 3/4}`. Suppose a map `f : Q → Q` misses the set. Then its image is connected, so it lies on one side, say in `{x 0 < 1/2}`. The constant point `1` lies only in `{x 0 > 2/3}`, so `f 1` would have to lie there too, which is impossible. The docstring of `HilbertCube.endface` (lines 45–47) says "for `c = 0` or `c = 1`", but neither the definition nor the theorem enforces it. The smallest repair is to add the hypothesis `(hc : c = 0 ∨ c = 1)` to `HilbertCube.isZSet_endface`.

## R02 (P2) — §4.2 gives Anderson's theorem no input that connects `ℓ²` to the Hilbert cube machinery

The route reads: "rests on the homeomorphism extension theorem (§3.1) and on the uniqueness of absorbing sets of the kind treated in §4.1; it uses nothing beyond Layers 1 to 3 and §4.1" (lines 343–345). However, the uniqueness theorem of §4.1 only compares complements of cap sets, and its consequence is `Q ∖ M ≃ₜ s`. To reach `ℓ²` the proof needs a statement that identifies `ℓ²` with such a complement: a cap set, or another absorber, inside `Q` or inside the convex model, whose complement is homeomorphic to `ℓ²`. Among §§1.1, 1.2, 3.1 and 4.1, the only statement that mentions `ℓ²` is the compact convex model of §1.1, which does not give this. The *Needs:* line of §4.2 lists nothing else. As the README stands, an implementer cannot write the proof of the headline from its targets. The repair is to state, as a target in §4.2, the identification of `ℓ²` with the complement of the absorber that the cited proof uses, with its locator and its *Needs:*. If that absorber is not a cap set in the sense of §4.1, its uniqueness theorem should be stated too.

## R03 (P2) — `HilbertCube.exists_homeomorph_extension` has dropped the hypothesis `0 < ε`, and it is false for `A = B = ∅` and `ε = 0`

§3.1 states the theorem for `ε > 0` (line 246), but the Lean signature (lines 134–137) does not have that hypothesis. With `A = B = ∅`, the hypothesis `hε` holds vacuously for any `ε`. For `ε = 0` the conclusion then asks for `ρ (H x) x < 0`, while `ρ ≥ 0`. A Lean proof of the negation of the signature, importing this module, feeds `isZSet_empty`, `Homeomorph.refl` and `ε := 0` into the statement and then uses `tsum_nonneg`. It elaborates with no `sorry`. The repair is to add `(hε₀ : 0 < ε)`, as `HilbertCube.IsCapSet.exists_homeomorph_image_eq` already does.

## R04 (P2) — `IsZSet.interior_eq_empty` has no separation hypothesis, and it fails in a three-point space

§2.1 states this API "for a metrizable space `X`" (line 134), but the Lean statement (lines 97–98) holds only `[TopologicalSpace X]`. Here is a counterexample. Take `Fin 3`, whose open sets are `univ` and the subsets of `{0, 2}`, and let `A = {0, 1}`. The set `A` is closed. The only open set containing `1` is `univ`, so every open cover contains `univ`, and the constant map `2` is close to the identity for every cover. So `A` is a Z-set, yet `{0}` is open and lies in `interior A`. A Lean proof of this counterexample elaborates with no `sorry`. The statement becomes true once `{x}ᶜ` is open, so the repair is to add `[T1Space X]`, or `[MetrizableSpace X]` to match the README.

## R05 (P2) — The infinite covering dimension of `Q` in §1.1 rests on Lebesgue's covering theorem, which neither pinned library nor a cited roadmap provides

§1.1 (lines 85–86) argues that "`Iⁿ` has covering dimension `n`". At the pin, Tau Ceti's `TauCeti/Topology/Dimension/Covering.lean` proves only `TauCeti.coveringDimension_eq_one`, the case of the unit interval. Nothing there gives a lower bound for `Iⁿ` with `n ≥ 2`. AlgebraicKTheory §4.3 on main makes the same claim about the Hilbert cube, but only in a Check, not as a target. The lower bound is a target of TopologicalManifolds §8.4, item (i) ("a subset of `ℝⁿ` has dimension `n` if and only if it has interior"), which is an open new roadmap that this README does not cite. The gap also passes downstream: HilbertCubeManifolds §1.1 (its line 96) deduces the infinite dimension of Q-manifolds from this section. The repair is either to cite TopologicalManifolds §8.4 for the lower bound in the *Needs:* line, or to state `dim Iⁿ ≥ n` here as a target with its locator. Lebesgue's covering lemma follows from Tau Ceti's Brouwer fixed-point theorem, `TauCeti.brouwerFixedPoint_*`.

## R06 (P2) — The route given for the first target of §3.1 extends only the identity

The target reads: "the theorem for `A`, `B` contained in a single endface, by a homeomorphism of `Q` that slides along the corresponding coordinate" (lines 252–253). Suppose `H` changes only coordinate `n`, and `A, B ⊆ W n 0` with `H a = h a`. Then `(h a) i = a i` for every `i ≠ n`, and `(h a) n = 0 = a n`. So `h a = a`, and this route can only extend `h = id`. An implementer who follows it is stuck at the first step of the layer. To extend an arbitrary `h`, the usual arguments need infinitely many free coordinates (Anderson's infinite deficiency, or Klee's trick in `Q ≃ₜ Q × Q`). The repair is to replace the route clause with the route the cited section actually uses, or to drop it and keep the statement.

## R07 (P2) — Two headline statements of the Summary are statable at the pins and missing from `Suggested.lean`

The Summary lists "Approximation by Z-embeddings" (lines 16–17) and "The complement of every cap set is homeomorphic to `s`" (line 26) as headlines. The module docstring says neither is unstatable. Both elaborate against this module:

```lean
theorem dense_isGδ_isZEmbedding (A : Type) [TopologicalSpace A] [CompactSpace A]
    [MetrizableSpace A] :
    IsGδ {f : C(A, HilbertCube) | IsZEmbedding f} ∧
      Dense {f : C(A, HilbertCube) | IsZEmbedding f} := by sorry
theorem compl_capSet {M : Set HilbertCube} (hM : HilbertCube.IsCapSet M) :
    Nonempty (↥Mᶜ ≃ₜ (ℕ → ℝ)) := by sorry
```

For compact `A`, the compact-open topology on `C(A, Q)` is the topology of the uniform metric induced by `ρ` that §2.3 uses. The repair is to add both statements.

## R08 (P2) — WhiteheadTorsionAndSCobordism separately claims the homogeneity of `Q`, `Q × Q ≃ₜ Q`, Z-sets in ANRs and Anderson's extension theorem

WhiteheadTorsionAndSCobordism is a new roadmap in open pull request #7153. Its §4.1 (README lines 336–351 at head bef3f02) asks to prove that `Q` is homogeneous, that `Q × Q ≅ Q` and `Q × [0, 1] ≅ Q`, and that homeomorphisms between Z-sets of `Q` extend. Its Scope (lines 535–536) claims "Hilbert cube manifolds as far as Chapman's theorem needs them", and it cites none of this roadmap. These are this roadmap's §§1.1, 2.1, 3.1 and 3.2, so the objects have two owners. The two roadmaps also define Z-sets differently. There the identity must be a uniform limit of maps into `X − A`. Here it must be `𝒰`-close to such maps for every open cover. On a noncompact ANR these two conditions are not the same. The repair is to make this roadmap the single owner of the general statements. WhiteheadTorsionAndSCobordism §4.1 would then cite §§1.1, 2.1, 3.1 and 3.2 here, and HilbertCubeManifolds for West's theorem, and use this definition of Z-sets. On this side, the Scope and ownership section would name it among the roadmaps that consume Layers 1–3.

## C01 — `IsStrongZSet.isZSet` holds by unfolding the definitions

The term `⟨h.1, fun 𝒰 h𝒰 => (h.2 𝒰 h𝒰).imp fun f hf => ⟨fun x hx => hf.1.notMem_of_mem_left (subset_closure (mem_range_self x)) hx, hf.2⟩⟩` closes it in one `exact`, so as a target it asks an implementer for nothing. You could mark it as a sanity check, or leave it to the README's API list.

## C02 — The consequence "Maps of compacta" in §2.2 holds for every space `K` and every space `X`

Compose `f` with the map `X → X ∖ A` given by the definition of a Z-set: the composite is `𝒰`-close to `f`. Compactness of `K` and the ANR hypothesis are not used (lines 187–189). If what is meant is the converse (a closed set is a Z-set as soon as maps of compacta, or of `Q`, can be pushed off it), that is the statement to write.

## C03 — Several locators are missing or not exact

§§1.1, 1.2, 2.1 and 3.2 cite nothing, and Keller is named in §3.2 without a locator. Every van Mill citation is a section title without a theorem number or page. The Toruńczyk 1978 citation in §2.2 could name Corollary 3.3, p. 103 (Z-sets in `LCⁿ` spaces) and Corollary 2.7, p. 102 (countable unions in completely metrizable spaces). Note that Toruńczyk's Z-sets are defined there through maps of cubes, not through the identity.

## C04 — The "Cubes" target of §2.2 uses the no-retraction theorem, which its *Needs:* line does not list

Tau Ceti has it as `TauCeti.noRetraction_diskBoundary` (`TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.lean`). The Checks of §§2.2 and 3.2 use it as well. Add it to the line.

## C05 — HilbertSpaceManifolds cites §4.1 for cap sets that §4.1 does not state

HilbertSpaceManifolds §1.1 (its lines 89–92) cites §4.1 for two claims: that the union of the endfaces over the coordinates `n ≥ 1` is a cap set, and that the union over the odd coordinates is one. §4.1 states this only for the pseudo-boundary. Stating it in §4.1 for the union of the endfaces over any infinite set of coordinates would make that citation valid.

## C06 — The Scope gives strong Z-sets in spaces that are not locally compact to HilbertSpaceManifolds, but §2.2 states that case here

The Scope sentence (lines 383–384) assigns HilbertSpaceManifolds "strong Z-sets and discrete approximation in spaces that are not locally compact". Yet §2.2 here gives the Bowers–Walsh example, which is exactly such a case, and HilbertSpaceManifolds takes strong Z-sets from this roadmap. "Strong Z-sets in `ℓ²`-manifolds" would say what is meant.

## N01 — `Suggested.lean` imports another roadmap's module

The file imports `TauCetiRoadmap.AbsoluteRetractsAndExtensors.Suggested` (line 4). Only Mathlib and individual `TauCeti.*` modules may be imported. The five notions it uses (`IsOpenCoverSet`, `CoverClose`, `IsHomotopyDense`, `IsAbsoluteRetract`, `IsAbsoluteNeighborhoodRetract`) would need local definitions.

## N02 — Three declarations lack docstrings

`HilbertCube.isHomotopyDense_pseudoBoundary`, `IsStrongZSet.isZSet` and `IsZSet.interior_eq_empty` (lines 68, 94 and 97) have no docstring.

## N03 — Mathlib has a metric on countable products, as a definition rather than an instance

The Conventions say "Mathlib provides no metric space instance on a countably infinite product". That is true, but Mathlib has `PiCountable.metricSpace` (`Mathlib/Topology/MetricSpace/PiNat.lean`) as a definition. Naming it, and saying why `ρ` is preferred, would help a reader.

## Questions for the author

- Which absorber and which identification of `ℓ²` does the proof cited in §4.2 use? The phrase "absorbing sets of the kind treated in §4.1" suggests it may not be a cap set. I could not read van Mill's book.
- Does the cited source state the estimated extension theorem of §3.1 for every compatible metric, or only for its own product metric (on `[−1, 1]`, with its own weights)? The README fixes `ρ` with weights `2⁻ⁿ⁻¹` on `[0, 1]`. The source text was not available.
- In the cap-set definition of §4.1, absorption is required for every Z-set `K`. Is that the convention of Chapman 1971 and van Mill, or do they require it for every compactum? Neither text was available.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 `ρ` and its Checks | constants 0, 1; one coordinate differing; `e n` | ρ(0,1) = Σ2⁻ⁿ⁻¹ = 1; one coordinate 0/1 gives 2⁻ⁿ⁻¹; sup distance(e n, 0) = 1 while ρ(e n, 0) = 2⁻ⁿ⁻¹ → 0 | holds | none |
| 1.1 convex model (Lean too) | weights 1/(n+1); unit-box set | Σ1/(n+1)² = π²/6; x ↦ ((n+1)x n + 1)/2 maps ±1/(n+1) to 0 and 1; ‖e n − e m‖ = √2, so the box is not compact | holds | none |
| 1.1 projections and sections | fill value c | ρ = Σ_{k≥n} 2⁻ᵏ⁻¹·dist(c, x k) ≤ 2⁻ⁿ | holds | none |
| 1.1 infinite dimension | Iⁿ, n ≥ 2 | needs dim Iⁿ = n; Tau Ceti has dim I = 1 only | unowned | R05 |
| 1.2 homotopies (Lean too) | t > 0; boundary homotopy on [1/(n+2), 1/(n+1)] | (1−t)x n + t/2 ∈ [t/2, 1−t/2]; coordinate n or n+1 is 0; coordinate k fixed for t < 1/(k+2) | holds | none |
| 1.2 pseudo-boundary connected | W n 0, W m 1 | W n 0 ∩ W m 1 ≠ ∅ for m ≠ n; W n 0 ∩ W m 0 ≠ ∅ | holds | none |
| 2.1 API and Checks | {0}, {1/2} in [0,1]; discrete X; ℚ | (1−ε)x + ε moves ≤ ε; a map into one side moves 0 or 1 by > 1/2; singleton cover forces f = id; clopen refinement of ℚ | holds | none |
| 2.1 Lean `interior_eq_empty` | Fin 3, opens univ and ⊆ {0,2}, A = {0,1} | IsZSet A via constant 2; 0 ∈ interior A; proved in Lean | false | R04 |
| 2.1 Lean `IsStrongZSet.isZSet` | one-term probe | closes with one `exact` | padding | C01 |
| 2.2 equivalences (Lean too) | X = ∅; n = 0; centre of I² | n = 0: density of complement; I² centre fails 3 by no-retraction | holds | C04 |
| 2.2 countable unions (Lean too) | ℓ²_f = union of finite-dimensional subspaces | closed σ-Z-set equal to the whole space, not a Z-set: completeness needed, and the Lean statement has it | holds | none |
| 2.2 Bowers–Walsh | comb without its limit tooth, p = (0,0) | matches Toruńczyk 1985, §A, Example A2, pp. 89–90 | holds | C06 |
| 2.2 Cubes | n = 0, 1 | I⁰: ∂ = ∅, the point is not a Z-set; I¹: {0} is, {1/2} is not | holds | C04 |
| 2.2 Lean `isZSet_endface` | n = 0, c = 1/2 | cover {x0<1/3}, {x0>2/3}, {1/4<x0<3/4} defeats every map into one side | false | R01 |
| 2.2 infinite deficiency | one vs infinitely many fixed coordinates | {x 0 = 1/2} is not a Z-set; infinitely many fixed coordinates give a Z-set | consistent | none |
| 2.3 dense G_δ and its Check | A = ∅; A = Q with insertion | C(∅,Q) is one point; ρ(ins x, x) ≤ 2⁻ⁿ⁻¹ + Σ_{k>n}2⁻ᵏ⁻¹ = 2⁻ⁿ, equality at alternating 1,0,1,… | holds | R07 |
| 3.1 HET (Lean) | A = B = ∅, ε = 0 | Lean asks ρ(Hx,x) < 0 with ρ ≥ 0; proved false; README has ε > 0 | Lean false | R03 |
| 3.1 corners Check | swap (1,0), (1,1) | an adjacent transposition fixing two adjacent corners is not in D₄ | holds | none |
| 3.1 endface route | H moving only coordinate n | (h a) i = a i for i ≠ n, (h a) n = 0 = a n, so h = id | route false | R06 |
| 3.1 corollary with ε > 1 | ρ ≤ 1 | Σ2⁻ⁿ⁻¹ = 1, so ε = 2 admits every h | holds | none |
| 3.2 homogeneity and Checks | constants 0 and 1; Iⁿ | ρ = 1, ε = 1 + δ; boundary point is a Z-set, interior point is not | holds | none |
| 4.1 cap sets and Checks | endface; countable dense set; Q itself | endface not dense; countable set contains no copy of Q; Q = ⋃ M n contradicts Baire | holds | C05 |
| 4.1 pseudo-boundary (Lean) | M n = endfaces with k ≤ n | finite unions of endfaces are Z-sets (finite unions in an ANR) | holds | none |
| 4.2 Anderson (Lean) | inputs of §§1.1, 1.2, 3.1, 4.1 | uniqueness yields only Q ∖ M ≃ₜ s; no ℓ² statement except the compact convex model | step unowned | R02 |
| 4.2 Checks | ℝⁿ minus a point, n = 0, 1, 2 | n = 0: empty set; n = 1: disconnected; n ≥ 2: π₁ or homology | holds | none |
| Summary: cap-set complement | probe | statable; elaborates | absent | R07 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AbsoluteRetractsAndExtensors §2.1 | yes | yes | covers, 𝒰-closeness |
| Conventions | AbsoluteRetractsAndExtensors §5.1 | yes | yes | homotopy dense |
| 1.1 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | `ℕ → unitInterval` an AR is listed |
| 1.1 | AbsoluteRetractsAndExtensors §1.4 | yes | yes | countable products of ARs |
| 1.2 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | `ℕ → ℝ` an AR |
| 1.2 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | |
| 2.1 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | |
| 2.1 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | control statement |
| 2.2 | AbsoluteRetractsAndExtensors §2.2 | yes | yes | |
| 2.2 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | small homotopies |
| 2.2 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | `A ∩ U` homotopy dense in `U` |
| 2.2 | AbsoluteRetractsAndExtensors §5.2 | yes | yes | its statement 2 for `X ∖ A` is statement 4 here |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | compact form |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | compact form |

- Downstream use: Anderson's estimated extension theorem (§3.1; HilbertCubeManifolds and HilbertSpaceManifolds cite it), 7 clauses: Q → §1.1 `HilbertCube`; ρ → `HilbertCube.rho`; Z-set → §2.1 `IsZSet` on AbsoluteRetractsAndExtensors §2.1; A ≃ₜ B → Mathlib `Homeomorph`; ε > 0 → README yes, Lean missing (R03); limit homeomorphism → CellLikeMapsAndNearHomeomorphisms §1.2; endface case → route unsound (R06).
- Downstream use: `ℓ² ≃ₜ ℕ → ℝ` (§4.2; HilbertSpaceManifolds cites it 16 times), 4 clauses: ℓ² → Mathlib `lp`; s → `ℕ → ℝ`; cap-set uniqueness → §4.1; ℓ² as complement of an absorber → no provider (R02).
- Downstream use: Z-sets in ANRs (§2.2), 6 clauses: ANR → AbsoluteRetractsAndExtensors Conventions and §1.1; homotopy dense → its §5.1; cubes → `Fin n → unitInterval`; 𝒰-close → its §2.1; 2 ⇔ 4 → its §5.2; countable union → Mathlib Baire theorem plus completeness of `C(Iⁿ, X)`.
- Source locators checked against the text: 4 (Toruńczyk 1985 §A Example A2; Toruńczyk 1978 Z-set definition p. 93, Corollary 2.7 p. 102, Corollary 3.3 p. 103).
- Library declarations opened at the pins: `TauCeti.coveringDimension`, `TauCeti.coveringDimension_eq_one` (Covering.lean), `TauCeti.noRetraction_diskBoundary` (BrouwerFixedPoint.lean), `TopologicalSpace.exists_embedding_l_infty` (Urysohn.lean), `PiCountable.metricSpace` (PiNat.lean, a def), `isCompact_univ_pi`, `Pi.topologicalSpace`; all eight Mathlib files of the supplier contracts exist.
- Cross-roadmap citations resolved: 14 supplier rows above, plus AlgebraicKTheory §4.3 (main), TopologicalManifolds §8.4, WhiteheadTorsionAndSCobordism §4.1, HilbertCubeManifolds §1.1 and HilbertSpaceManifolds §1.1 (open heads).
- Elaboration: the file elaborates with only `sorry` warnings (18). A `#check @` of all 27 declarations was compared with the README: three differ (R01, R03, R04). Lean probes importing the module prove R03 and R04 false without `sorry` and elaborate both statements of R07.
- Automatic checks: one form failure, the import of another roadmap's module (real; N01). Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`.
- Ownership against open pull requests was checked through the roadmaps index (WhiteheadTorsionAndSCobordism, TopologicalManifolds, DiffeomorphismGroupsOfThreeManifolds).

Overlap check: read WhiteheadTorsionAndSCobordism (the only roadmap the three closest lists name), CantorSetAndCompactMetricSpaces and AlgebraicKTheory §4.3. The homogeneity of `Q`, `Q × Q ≃ₜ Q`, Z-sets and the extension theorem are shared with WhiteheadTorsionAndSCobordism §4.1, and this roadmap should own them (R08). The infinite dimension of `Q` is only a Check in AlgebraicKTheory §4.3, so the owner is here, though its input is missing (R05). CantorSetAndCompactMetricSpaces shares nothing: it excludes characterisations of the Hilbert cube.

Source independence: the whole README was run against the 2 readable source texts (7-word runs; only bibliographic titles are shared), and 7 passages were compared by reading (the Z-set and strong Z-set conventions, §2.2 statements 1–4, the countable-union consequence, the Bowers–Walsh example, the docstrings of `IsZSet` and `IsStrongZSet`) with Toruńczyk 1978 §§2–3 and 1985 §A: none shared. The largest share of locators is van Mill 1989, 6 of 12. Its table of contents could not be read. Compared with the Chapter 6 section titles the README lists, the README places compacta in `s` after the `Q` theorem and folds Chapter 7 into Layer 2. The order Z-sets → extension → absorbers → `ℓ² ≅ s` is forced by the *Needs:* lines of §§3.1, 4.1 and 4.2: independent.

Research link: Layers 2–4 are the Z-set and absorber theory on which Toruńczyk's characterisation of `ℓ²`-manifolds (Fund. Math. 1978, corrected 1985) and Chapman's cap-set theory (Trans. AMS 1971) rest; the consumers HilbertCubeManifolds and HilbertSpaceManifolds build Toruńczyk's characterisations on them. This rests on the README and on the Toruńczyk texts read.

Scope: mainstream mathematics — Anderson, Bull. AMS 72 (1966); Chapman, Trans. AMS 154 (1971); Toruńczyk, Fund. Math. 101 (1978) and 125 (1985); Keller, Math. Ann. 105 (1931); Sakai, Springer Monographs 2020. Venues verified through Crossref records, and the two Toruńczyk texts were read. No source is by the pull request's author.

## Not verifiable

- van Mill, *Infinite-Dimensional Topology*, North-Holland 1989: Elsevier, paywalled, no legal copy. Its locators in §§2.2, 2.3, 3.1 (two), 4.1 and 4.2 are unchecked.
- Sakai, *Topology of Infinite-Dimensional Manifolds*, Springer 2020: DOI prefix 10.1007, uncertified. §§2.8 and 2.10 are unchecked; Crossref places them in Chapter 2, pp. 81–201.
- Anderson 1966 (Bull. AMS) and Chapman 1971 (Trans. AMS): ams.org returns HTTP 403.
- Keller 1931 (Math. Ann.): DOI prefix 10.1007, uncertified. It is cited in §3.2 by name only.

## Source issues

- none

## For the human reviewers

- Not tested: van Mill 1989 has the largest share of locators (6 of 12), but neither its text nor its table of contents could be read legally. The wording and arrangement checks were made against Toruńczyk 1978 and 1985 and against the section titles the README lists.
