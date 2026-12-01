# Review of BridgelandStability (pull request #3351 at bad54a3)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the roadmap's flagship calculation, that the stability conditions on the bounded derived category of finite-dimensional vector spaces form a copy of `ℂ` covering `ℂ^×`, is statable against the pinned libraries but is missing from `Suggested.lean`, whose docstring says it cannot be set up. No stated result was found false: every definition, theorem, Check and worked example was recomputed, and every locator into Bridgeland (2007, 2008), Bayer, Bayer–Macrì–Stellari and Huybrechts was read at its place. There is one small correction (the route cited for the wall theorem) and one format note; for the humans, a licence remark and one unread source.

## R01 (P2) — The calculation of `Stab` for finite-dimensional vector spaces (§8.1) is statable at the pins, but `Suggested.lean` omits it and says it cannot be set up

The summary of the README calls §8.1 "the flagship calculation", and it is the only headline that tests the definitions (`Slicing`, the ray condition, the support property, the topology) on an actual category; without it the acceptance test contains no statement that a wrong definition of any of these would fail on a concrete example. The module docstring of `Suggested.lean` (lines 54–56) lists it among the headline theorems not stated, because it "needs `D^b` of vector spaces as an essentially small category with its `K₀`, which this file does not set up".

Nothing needs setting up. The pinned Tau Ceti has `TauCeti.AbelianK0.boundedDerivedK0Equiv` (`CategoryTheory/GrothendieckGroup/Derived/Basic.lean`, line 320), which takes essential smallness of `DerivedCategory.Bounded A` as an instance hypothesis, and `TauCeti.AbelianK0.finrankEquiv` (`CategoryTheory/GrothendieckGroup/FiniteDimensionalVectorSpace.lean`, line 231); both modules build at the pin. With the two imports `TauCeti.CategoryTheory.GrothendieckGroup.Derived.Basic` and `TauCeti.CategoryTheory.GrothendieckGroup.FiniteDimensionalVectorSpace` added, the following elaborates at the end of the file with `sorry` as its only warning (universes `w' v₁ u₁` declared; the universe of essential smallness is that of `k`, which `finrankEquiv` fixes):

```lean
theorem vect_example (k : Type u₁) [Field k] [Small.{v₁} k]
    [HasDerivedCategory.{w'} (FGModuleCat.{v₁} k)]
    [EssentiallySmall.{u₁} (DerivedCategory.Bounded (FGModuleCat.{v₁} k))] :
    ∃ e : ℂ ≃ₜ StabilityCondition
        (((AbelianK0.boundedDerivedK0Equiv (FGModuleCat.{v₁} k)).symm.trans
          (AbelianK0.finrankEquiv k)).toAddMonoidHom),
      ∀ l : ℂ, (e l).Z (1 : ℤ) = Complex.I * Complex.exp (-(Real.pi : ℂ) * l * Complex.I) := by
  sorry
```

It is the second and third bullets of §8.1: with `v[k] = 1`, the map `λ ↦ λ · σ₀` has `Z(1) = exp(−iπλ) · i`. The hypothesis is not vacuous (the objects are finite sums of shifts of `k` and the Hom spaces are finite-dimensional over `k`), and the README keeps its proof as a target. The smallest change is to state this theorem, or the author's preferred form of it, in a `Layer 8` section of `Suggested.lean`, and to drop §8.1 from the docstring's list of headlines not stated; the reason given there for §8.2 (stability functions need the abelian structure on hearts, absent at the pin) is correct and stays.

## C01 — The route cited for the wall theorem (§7.3) has a step that fails for a general compact set `B`

§7.3 (README, line 696) gives "Bridgeland, *K3 surfaces*, Proposition 9.3 and its proof" for the wall-and-chamber theorem. That proof shows that the semistable locus of `E` is open in a chamber `𝒞` by taking a ball of Bridgeland's metric around `σ` that is contained in `𝒞` and using that the ball is connected and meets no wall. A chamber is a connected component of `B` minus the walls, and for a compact `B` with empty interior it contains no ball, so an implementer following the proof is stuck at that step. The statement is still true as the README has it: the heart `P((φ − 1/2, φ + 1/2])` is fixed by `σ`, the subobjects of `E` in it that can destabilise have classes in a finite set, and for each such class `a` either `a` is proportional to `v(E)` or `Im(W(a)/W(E)) < 0` strictly at `σ` (because `σ` is on no wall), which persists for `W` near `σ.Z`; so the semistable locus is open in the complement of the walls, with no connectedness needed. A sentence in §7.3 naming this step (finiteness of classes and continuity of `Z` in place of the ball) would save the implementer the detour.

## N01 — One locator is missing from the references

§6.1 cites Bayer's Lemma 4.2, which the References entry for Bayer (line 936) does not list among his statements.

## Previous findings

The previous review (of `aea865a`) had no finding. Its other remarks:

- C01 (the action of `ℂ` stated with three hypotheses it does not use) — repaired: `exists_complexAddAction` now stands before `variable [Module.Finite ℤ Λ]` and carries no `[IsTriangulated C]`; its docstring reads "It holds for every `Λ` and every pretriangulated `C`", and §5.2 says "Neither the action of `GL2PlusCover` nor that of `ℂ` needs `[IsTriangulated C]` or that `Λ` be free of finite rank". The elaborated type has only the six category binders, `EssentiallySmall` and `AddCommGroup Λ`.
- N01 (two locators for the extension closure) — repaired: §0.3 now reads "Bridgeland, the paragraph before Lemma 3.4", as the docstring of `Slicing.interval` does.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 `HNFiltration`, `Slicing` | zero object; `P ≡ 0`; `Y ∈ P(φ+1)` not literally a shift | `n = 0` iff zero; nonzero object has no filtration; `Y ≅ (Y⟦−1⟧)⟦1⟧` gives `Y⟦−1⟧ ∈ P(φ)` | true; `shift_iff` with iso-closure is `P(φ+1) = P(φ)[1]` | none |
| §0.2 uniqueness, `φ±` | `φ'₁ > φ₁`; shift by `c`; triangle bound | `Hom(A'₁, E) = 0` but `A'₁ → E ≠ 0` since `Hom(A'₁, A'ₘ[−1]) = 0`; `P(ψ) = P(ψ+c)` forces `Hom(A,A) = 0` | true, no octahedral axiom used | none |
| §0.3 intervals, Lemma 3.4 | `I = ∅`; `I = [t, t+1]`; `X[1] → X[1] ⊕ X → X` | empty closure is the empty property, so "nonempty" needed; `φ(A₁) > φ⁺(E) ≥ t ≥ φ⁺(B[−1])`; `1 ≤ 1` | true at length exactly one | none |
| §0.4 `edist` | `edist = 0`; shift by `c`; one-sided against symmetric | phases in `[φ−ε, φ+ε]` for all `ε` give `{φ}`; `sup |φ⁺ − c − φ⁺| = |c|`; both equal `d` by Lemma 6.1 | true | none |
| §1.2 `exists_tStructure` | `a = 0` on a bounded heart; `a = 1/2`, `1`; `le n` at `a+1` | `le 0 = P(>a)`, `ge 1 = P(≤a)`, `Hom = 0`; hearts `A`, `A`, `A[1]`; `P(>a+1−n)` both sides | true; type keeps `[IsTriangulated C]` | none |
| §1.2 Check, quiver `1 → 2` | phases `φ+n` against `ψ+m` | higher-to-lower needs `Ext^{≤0}`: `Hom(P₁,S₂) = Hom(S₁,S₂) = 0`; `P₁ → S₁` mono and epi in `add(P₁,S₁)`; `Z(S₂)` on the line of `φ` | true | none |
| §2.1 stability functions | `i·dim`, `−dim`, `dim`; `Z(S₁) = −1+i`, `Z(S₂) = 1+i`; kernel of a map in phase `φ` | phases `1/2`, `1`, not in `ℍ`; `1/4 < 1/2 < 3/4`, exchanged `3/4 > 1/4`; `Z(K) = Z(E) − Z(I)` positive multiple | true | none |
| §2.2 pre-stability conditions | `v = 0`; mass of `E ⊕ E[1]`; slice in heart `P((φ−1, φ])` | `Z(E) = 0` contradicts the ray; `|Z| = 0 < mass = 2|Z(E)|`; kernel and cokernel on the ray by Lemma 3.4 | true | none |
| §3.1 support property | `Λ = ℤ`, `Z(1) = i`; `Λ = ℤ²`, `Z = i(a + b√2)`; `Q = K²|Z|² − ‖x‖²` | `ker Z_ℝ = 0`; kernel spanned by `(√2, −1)`, `|Z_ℝ|² = 0` there; `Q = −‖x‖² < 0` on kernel, `≥ 0` on semistables | true | none |
| §3.2 local finiteness | `η < 1/2`, chain in `P((t−η, t+η))` | `Re(Z e^{−iπt}) ≥ cos(πη)·mass ≥ cos(πη)·m₀ > 0`, additive on strict sequences: length `≤ Re(Z(E)e^{−iπt})/δ` | true | none |
| §3.3 Jordan–Hölder | `A = ⊥`; Mathlib instance | `Simple Y ↔ IsAtom Y ↔ ⊥ ⋖ Y`; `IsMaximal := (· ⋖ ·)`, `Iso` generated by `(x, x⊔y) ~ (x⊓y, y)` | true; instance at `Order/JordanHolder.lean:82` | none |
| §3.4 stable objects | two simples of `P(φ)` | a nonzero map between simples is an isomorphism; `End` a division ring | true | none |
| §4.1 charges | `Λ = 0`; `Λ = ℤ`; torsion `Λ`; openness of `negDefKernelCharges` | a point; `Z ↦ Z(1)`; torsion dies in `ℂ` and `Λ_ℝ`; unit `xₙ ∈ ker Wₙ` with `Q ≥ 0` has a limit in `ker W` | true | none |
| §4.2 Lemma 2.9 | `ε = 1/8`; `ε ∈ (1/2, 1)`; `ε = 1`; `ε = 2.1` | angle `< πε`; hypothesis equals that of `1 − ε`, conclusion `< 1 − ε < ε`; vacuous unless `C = 0`; equals `ε = 0.1` | true for every `ε > 0` | none |
| §4.3 Bridgeland's metric | `Λ = ℤ²`, image `ℤ × 0`; `d = 0` | same slicing and masses, `Z ≠ Z'` at `(0,1)`: `d = 0`, separated by `Z`; `Z = W` on semistable classes | true: pseudometric; metric when the image spans | none |
| §5.1 pair model | `(1, φ+1)`; `(−1, φ+1)`; kernel; jump of `f` | `−e^{iπφ}` not a positive multiple; image of `λ = −1`; `(1, φ+2)`; jump `≥ 2` against rise `1` | true | none |
| §5.2 `exists_complexAddAction` | ray; `l = 1`; `l = 2`; `([1], −1)` | `e^{−iπl} m e^{iπ(φ+Re l)} = m e^{π Im l} e^{iπφ}`; `(−Z, P(φ+1))`; `(Z, P(φ+2)) ≠ σ`; equals `1·σ` | true; left action agrees with Convention 11 and Bridgeland's right action inverted | none |
| §6.1 `isLocalHomeomorph_Z` | `Λ = 0`; `v` not surjective; torsion | empty or one point over a point; `Stab_Λ = Stab_{im v} ×_{Hom(im v)} Hom(Λ)`, a pulled-back local homeomorphism | true with `Module.Finite` only | none |
| §6.1 `isCoveringMap_Z_restrict` | `Q` negative definite; `D^b(vect)²`, `Q` positive definite on `ℝ²` | forces `C = 0`, a homeomorphism; preimage `{Re(λ₁−λ₂) ∉ ℤ}`, each strip covers one orientation component | true; `hσ` puts `σ.Z` in the set, surjectivity automatic | none |
| §6.2 manifold | charts `e ∘ (local inverse)⁻¹` | transition maps are identities; `chartedSpaceComap`, `isManifold_chartedSpaceComap` at `Geometry/Manifold/Instances/Comap.lean:71, 101` | true | none |
| §7.1 tilt | `F = 0`; `T = 0` | `t⁺.le 0 = t.le 1`, heart `A[−1]`, `A♯ = A`; `t⁺ = t`, `A♯ = A[1]`; `Hom(F[1], T) = Ext^{−1} = 0` | true; agrees with EtaleDualityAndPerverseSheaves §2.3 and its Checks | none |
| §7.2 tilting | `b ∈ (0,1)` | `⟨P((1, b+1]), P((b, 1])⟩ = P((b, b+1])`; `(b·σ).P((0,1]) = σ.P((b, b+1])` | true | none |
| §7.3 walls | `B` two points; `B` an arc around `{Z(a) = 0}`; `v(E)` primitive | trivial; persistence by finiteness and continuity at `σ`; factor class `k·v(E)`, `k ≥ 1`, leaves `(1−k)Z(E)` | true as stated | C01 |
| §8.1 vector spaces | `k[n]`; `λ·σ₀`; uniqueness of `λ` | phase `1/2 + n`, `Z = (−1)ⁿ i`; `Z(k) = e^{π Im λ} e^{iπ(1/2 − Re λ)}`; `Re λ = 1/2 − ψ`, `Im λ = log m / π` | true; statable at the pins | R01 |
| §8.2 finite-length hearts | all `Im Z(Sᵢ) > 0`; quiver Check | phases in `[δ, 1−δ]`, hearts nested for `d < δ/2` so equal: open; `φ(S₁) − φ(S₂)` from `1/2` to `−1/2` crosses `0` | true | none |

- Source locators read at the text: 34 (Bridgeland 2007: 19; Bayer: 9; Bayer–Macrì–Stellari: 4 in Appendix A; Bridgeland 2008: 3; Huybrechts: 4, with overlaps counted once per statement).
- Library declarations opened at the pins: 31 in Mathlib and Tau Ceti, among them `TStructure.bounded` (`CategoryTheory/Triangulated/TStructure/Basic.lean:262`), `Abelian.TorsionTheory` (`CategoryTheory/Abelian/TorsionTheory/Basic.lean:66`), `TStructure.onBounded` (`CategoryTheory/Triangulated/TStructure/Induced.lean:148`), `TriangulatedK0.mapEquiv` (`CategoryTheory/GrothendieckGroup/Triangulated.lean:381`), `IsCoveringMap.continuousMulEquivUniversalCover` (`AlgebraicTopology/UniversalCover/Group.lean:345`).
- Cross-roadmap citations resolved on main: EtaleDualityAndPerverseSheaves §§2.1, 2.3 (with its Checks), RepresentationTheory/LieGroups §5.1, ZigzagPreprojective §8.2, GrothendieckEulerForms §4.1, GeometryOfNumbersAndQuadraticArithmetic (`stableKHeartComparison`), ScatteringDiagrams, CountingBundlesAndHallAlgebrasOfCurves, DifferentialGeometry: all present and saying what is cited.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four warnings, all `declaration uses sorry` (lines 131, 204, 219, 233); no `set_option`, no `lemma`, no line over 100 characters; imports `Mathlib` and one `TauCeti` module. `#check @name` on the theorems and on `negDefKernelCharges`, `chargeTopology`, `SupportProperty`: every needed binder is present, and `isLocalHomeomorph_Z` and `isCoveringMap_Z_restrict` carry `Module.Finite ℤ Λ` and `IsTriangulated C` only, as §6.1 says.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on a copy: none of the four theorems closes. Nothing is padding.
- Automatic checks: all passed on this head. Files changed outside the folder: none.
- Pull request text read against this head: no sentence contradicted and no change left unstated.

Overlap check: read StableInfinityCategories, GrothendieckEulerForms, EtaleDualityAndPerverseSheaves; nothing shared. Torsion theories and the tilt are owned by EtaleDualityAndPerverseSheaves §2.3 and cited; the abelian heart is Tau Ceti's and cited; the theorems of the heart of GeometryOfNumbersAndQuadraticArithmetic and GeneralAlgebraicKTheoryPartII are about K-theory of stable ∞-categories, a different object from `K₀` of a triangulated category. A search of every open roadmap and of main for slicings, stability functions and central charges found no second owner.

Source independence: 11 passages compared with 5 sources, none shared beyond formulas and standard phrases of at most six words; largest share Bridgeland 2007, about 40 of about 85 citations; contents compared with Bridgeland 2007: independent (its §3 precedes its §2 here, its §4 is not a layer, its §8 is split between Layers 4 and 5, and the actions precede the deformation theorem because Bayer's route in §6.1 needs them). Happel–Reiten–Smalø could not be read.

Research link: The headline is the deformation theorem of Bridgeland (2007, Theorem 1.2) in the effective form of Bayer–Macrì–Stellari (2016, Proposition A.5) and Bayer (2019, Theorem 1.2); Layer 7 is the wall-and-chamber input of Bridgeland's K3 paper (2008, §9). Rests on the README's references and the texts read.

## Not verifiable

- Happel–Reiten–Smalø, Chapter I, Proposition 2.1 (AMS Memoir 575): no legal copy; the statement it is cited for was checked against Huybrechts, §1.4 and Proposition 1.17.
- Kontsevich–Soibelman, §§1.2 and 2.1: not opened; cited only for the origin of the support property, and Bayer–Macrì–Stellari attribute Definition A.2 and Lemma A.4 to the same two sections.
- The declarations the README says are on Tau Ceti's main branch and absent at the pin (`heartAbelian`, `instAbelianHeartFullSubcategory`, `shortExact_iff_exists_distTriang`, `Subobject.isModularLattice`, `CategoryTheory.length`, `length_eq_add_of_shortExact`, `TauCeti.RankDegree`): their absence at the pin was confirmed; their presence on main could not be checked from the pinned copy.
- The author's repository named under Provenance was not opened in this round.

## Source issues

- **Misprint** in Bridgeland2007 at Lemma 4.3, p. 13 (arXiv v3): the source says the strict short exact sequences correspond to triangles whose vertices are objects of the ambient category `D`; it should be objects of the interval subcategory `P(I)`; affects nothing.
- **Gap** in BridgelandK3 at the proof of Proposition 9.3, p. 23 (arXiv v2): the source says a metric ball around `σ` lies in the chamber and uses its connectedness; it should argue by finiteness of destabilising classes and continuity at `σ`, since a chamber of a compact set need contain no ball; affects the proof.

## For the human reviewers

- **Licence.** The Provenance section (README, line 914) names the author's own repository derived-alg-geo-lean (MIT/Apache-2.0) as a source for Layers 0–6; an earlier review found its `Slicing` structure to have the same axioms under different field names.
- **Not tested.** Happel–Reiten–Smalø (AMS Memoir 575) could not be read; its one locator (§7.1) was checked only through Huybrechts' notes.
