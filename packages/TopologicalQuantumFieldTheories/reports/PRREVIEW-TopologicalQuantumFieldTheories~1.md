# Review of TopologicalQuantumFieldTheories (pull request #7151 at 0bb877b)
**Verdict:** needs changes

**Summary.** Changes are needed for three findings. First, `Suggested.lean` builds the bordism category and its dagger out of `sorry`'d instances and a `sorry`'d `dagger`. As a result every TQFT-level declaration in it is a statement about an unspecified category. Second, the 3-manifold inputs to the headline Theorem B.1 and to §11.1 are credited to two roadmaps that exist nowhere: Hempel's residual finiteness, Myers' excellent knots and the gluing lemma. Third, two statable headline formulas (lens spaces, Frobenius–Mednykh) are missing from the Lean file. The mathematics of the layers survived the adversarial pass: every Check and worked example I recomputed is correct. There are six small corrections and three format notes, none blocking. Nothing on scope is left for a human to decide.

## R01 (P1) — `Suggested.lean` builds `Bord n` and `dagger` out of `sorry`, so every TQFT statement in it is about an unspecified category

The four instances on `Bord n` (`Category`, `MonoidalCategory`, `SymmetricCategory`, `RigidCategory`, lines 75–85) and `dagger` (line 94) all have body `sorry`. The docstring calls them "targets of Layer 1, not stand-ins". Because the morphisms of `Bord n` are whatever the `sorry`'d `Category` instance provides, the `Bordism` structure (line 55) never enters any statement. So `TQFT`, `TQFT.partition` and `UnitaryTQFT` are built on an unspecified category, and the field `UnitaryTQFT.adjoint` constrains an unspecified map. The same goes for the five theorems `finiteDimensional_obj`, `partition_catTrace_id`, `partition_catTrace`, `TQFT.isIso_of_monoidal` and `UnitaryTQFT.posSemidef_partition`. None of them can be proved, and none tests the roadmap. The bordism category is a heavy construction (composition is gluing along collars), so it belongs in the README as a target, not in the Lean file.

There is a second defect in the same declarations. `TQFT` carries `[monoidal : toFunctor.Monoidal]` and `[braided : toFunctor.Braided]` as separate fields. `Functor.Braided` extends `Functor.Monoidal` (Mathlib `CategoryTheory/Monoidal/Braided/Basic.lean`), so these are two unrelated monoidal structures. `partition` may then use the one that the braiding axioms do not constrain.

The smallest repair has three parts:

- Delete the four instances and `dagger`.
- State the content of §§2.2, 2.3 and 2.5 for an arbitrary rigid symmetric monoidal category, which is how the README itself phrases those sections. Use a functor to `ModuleCat k` carrying `[F.Braided]` alone. For §3.2, take the dagger as an explicit argument with the adjointness hypothesis. Unitarity needs nothing else.
- Say in the module docstring that `Bord_n`, and with it every TQFT-level headline, is not statable at the pins.

These generic forms elaborate at the pins (witness; `catTrace` is the file's own, and `partition` is the file's definition with `Z.toFunctor` replaced by `F`):

```lean
variable {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C] [RigidCategory C]
  {k : Type} [Field k]
theorem finiteDimensional_obj (F : C ⥤ ModuleCat.{0} k) [F.Monoidal] (Y : C) :
    FiniteDimensional k (F.obj Y) := sorry
theorem partition_catTrace (F : C ⥤ ModuleCat.{0} k) [F.Braided] (Y : C) (W : Y ⟶ Y) :
    partition F (catTrace W) = LinearMap.trace k _ (F.map W).hom := sorry
theorem isIso_of_monoidal (F G : C ⥤ ModuleCat.{0} k) [F.Monoidal] [G.Monoidal]
    (α : F ⟶ G) [NatTrans.IsMonoidal α] : IsIso α := sorry
```

## R02 (P1) — The inputs to Theorem B.1 and to the three-dimensional form of §11.1 are credited to two roadmaps that exist nowhere

Three places cite GeometrizationAndItsConsequences for Hempel's residual finiteness and CharacteristicSubmanifoldsOfThreeManifolds for Myers' theorem and the gluing lemma:

- the three-dimensional form of §11.1 (around line 1151);
- steps 1 and 3 of §11.4 (lines 1219–1236) and its *Needs:* line (lines 1257–1260);
- the two supplier contracts (lines 1444–1458).

Neither roadmap is on main, in an open roadmap pull request, or on the board. The scope section itself calls them "planned roadmaps" (line 1310). The nearest existing owner, the open ResidualFinitenessAndSubgroupSeparability, states only Hempel's group-theoretic criterion (its §9.2). Its "Not treated here" paragraph puts Hempel's theorem for 3-manifold groups outside its scope.

So the headline Theorem B.1 rests on three statements nobody owns: residual finiteness of Haken 3-manifold groups, Myers' excellent-knot theorem, and the gluing lemma for irreducible manifolds along incompressible tori. The separation theorem in dimension three rests on the first of these. The dependency check does not catch this because the two names resolve to no roadmap.

The repair is to state the three results and cite them where the two names now stand:

- **Where.** GeometricTopology Layer 8 ("decompositions of 3-manifolds and geometrization"; §8.3 owns Haken manifolds) is the natural supplier. Add them as new sections at the end of that layer, after §8.6, with the next free ids, in this pull request. Alternatively, state them as sections of Layer 11 here.
- **Hempel's theorem.** The Haken case, with the general case through §8.6's geometrization.
- **Myers' theorem.**
- **The gluing lemma.**

Each section needs its own locator: Hempel 1987, Myers 1993, and for the gluing lemma a source that states its general form (see C02).

## R03 (P2) — Two headline formulas that are statable at the pins are missing from `Suggested.lean`, and the docstring does not say what the other README-only headlines lack

The summary lists as headline theorems the Frobenius–Mednykh formula and the lens space value `Z_G(L(p, q)) = |{x ∈ G : x^p = 1}|/|G|`. They are in the same "Computations" bullet as `Z_G(#_g S¹ × S²) = |G|^{g−1}`, which the file does state (`groupoidMass_loc_of_free`). Neither formula appears in `Suggested.lean`, and the docstring does not name them as unstatable. Both statements elaborate at the pins against the file's own `Loc` and these carriers:

- `TauCeti.LensSpace` (`TauCeti/AlgebraicTopology/UniversalCover/LensSpace/Basic.lean`);
- `TauCeti.SurfaceGroup.Orientable g 0` (`TauCeti/GroupTheory/SurfaceGroup/Basic.lean`);
- a complete family of irreducible representations, as in the hypotheses of `TauCeti.ClassFunction.basisOfIrreducibleCharacters`.

Witness:

```lean
theorem groupoidMass_loc_lensSpace (G : Type) [Group G] [Finite G] (p : ℕ) [NeZero p]
    (q : (ZMod p)ˣ) : TauCeti.groupoidMass (Loc G (TauCeti.LensSpace p ![1, q])) =
      (Nat.card {x : G // x ^ p = 1} : ℚ) / Nat.card G := sorry
theorem card_hom_surfaceGroup (G : Type) [Group G] [Finite G] (g : ℕ) {ι : Type} [Fintype ι]
    {V : ι → Type} [∀ i, AddCommGroup (V i)] [∀ i, Module ℂ (V i)] [∀ i, FiniteDimensional ℂ (V i)]
    (ρ : ∀ i, Representation ℂ G (V i)) [∀ i, (ρ i).IsIrreducible]
    (hind : Pairwise fun i j => IsEmpty ((ρ i).Equiv (ρ j)))
    (hcard : Nat.card ι = Nat.card (ConjClasses G)) :
    (Nat.card (TauCeti.SurfaceGroup.Orientable g 0 →* G) : ℚ) =
      Nat.card G * ∑ i, ((Nat.card G : ℚ) / Module.finrank ℂ (V i)) ^ (2 * (g : ℤ) - 2) := sorry
```

Add both. In the docstring sentence that lists the classifications in dimensions one and two, the twisted theories and Theorem B.1 as README-only, give for each the carrier it lacks. After R01, the bordism categories and the TQFT-level forms of Layers 2–3 belong in that sentence too.

## C01 — Atiyah §2 is cited for finite dimensionality and duality, which it takes as axioms

The summary ("Atiyah's consequences") and §2.2 (line 344) cite Atiyah §2 for the facts that each `Z(Y)` is finite dimensional and that `Z(Ȳ)` is its dual. At Atiyah §2 (p. 178), finite generation is datum (A) of the definition and duality is axiom (2). The derivation from the symmetric-monoidal-functor definition, the one §2.2 asks for, is Lurie, Proposition 1.1.8. Cite Lurie 1.1.8 in §2.2. Atiyah §2 (p. 180) remains the right locator for the trace formulas of §2.3.

## C02 — Calegari–Freedman–Walker, Remark 3.21 states only the closed two-piece case of the gluing lemma

Step 3 of §11.4 (line 1236) and the supplier contract (lines 1456–1458) credit Remark 3.21 with the general gluing lemma: gluing irreducible manifolds along incompressible tori stays irreducible, and the tori stay incompressible. At p. 17 the remark says only this: under the hypotheses of Theorem 3.20, the closed manifolds `AB`, `AA` and `BB` are irreducible and prime. It says nothing about gluing several pieces or about the tori remaining incompressible, and §11.4 needs both. When the lemma is stated (R02), either cite a source for the general form or describe Remark 3.21 as the two-piece closed case.

## C03 — The Foams entry under downstream consumers points at an unoriented model

Lines 1274–1275 say that Foams "builds a combinatorial category of orientable cobordisms (Foams §0.4) and may identify it with `Bord_2^SO`". Foams §0.4 is the model of unoriented nilvalent prefoams. Its boundary circles are unoriented and it contains Klein bottles, so it cannot be identified with `Bord_2^SO`. Foams' oriented category is §0.3 (`PreFoam`, with its oriented nilvalent subcategory). Foams on main does not cite this roadmap. Point the entry at Foams §0.3, and state the comparison as one this roadmap does not make, without "may".

## C04 — PositivityOfUniversalPairings is named as consumer and owner but exists nowhere

The summary (line 64), §3.2 (line 461), the downstream consumers and the scope section (line 1313, "owns universal pairings…") all name PositivityOfUniversalPairings. It is not on main, in an open pull request, or on the board. This roadmap needs nothing from it. Say that it is a planned roadmap outside this one.

## C05 — The "Gluing map is data" Check of §1.5 uses an orientation-reversing map

The Check at lines 248–250 glues two solid tori through `C_f`, with `f` the factor swap of `T²`. The swap has determinant −1, so by §1.5's own definition it has no mapping cylinder in `Bord_3^SO`. The neighbouring Check is set in `Bord_2^SO`. The computation holds in `Bord_3^O`. Say `Bord_3^O`, or use `(x, y) ↦ (y, −x)`, which also gives `S³`.

## C06 — The pull request description presents three nonexistent roadmaps as existing

Two sentences need changing. The first is "PositivityOfUniversalPairings consumes its unitary TQFTs, the positivity of partition-function matrices and the real Dijkgraaf–Witten package." The second says the roadmap "cites GeometrizationAndItsConsequences (residual finiteness of 3-manifold groups) and CharacteristicSubmanifoldsOfThreeManifolds (Myers' excellent knots, the CFW gluing lemma) from that family". None of the three roadmaps exists. A correct version, once R02 is repaired: "Its unitary TQFTs and Gram positivity are the input planned for a roadmap on positivity of universal pairings. Hempel's residual finiteness, Myers' theorem and the gluing lemma are stated in GeometricTopology Layer 8 by this pull request." Adjust the second sentence if they are stated here instead.

## N01 — Roadmaps and a Mathlib design are cited by pull-request number

Lines 99, 557, 1276, 1319–1337 and 1360 contain "open PR 6681", "PR 6718", "the open Mathlib PR 42067" and similar. Name roadmaps by their names only, and name the Mathlib design by its declaration (`FrobeniusAlgebra`).

## N02 — The docstring of `Suggested.lean` describes the file as optional suggestions

The docstring calls the file "a collection of suggested forms, not an exhaustive checklist", and says the instances are "left as `sorry`". After R01 it would read better as saying that the file states the roadmap's headline theorems against the pinned APIs, followed by the list of headlines that are not statable and what each lacks.

## N03 — Two wording slips

§5.3 (line 607) says "closed oriented surface `Σ` with `r` boundary circles"; this means compact connected. The Check of §2.1 titled "Not monoidal" gives as its reason that the assignment is not a functor.

## Questions for the author

- Is Calegari–Freedman–Walker Theorem B.1 statable at the pins? It would need `T(M)` as the least number of 3-simplices of an `AbstractSimplicialComplex` with `Realization K ≃ₜ M` (the shape of `TauCeti.IsTriangulable`), an irreducibility predicate, and integral homology from Mathlib's singular homology. If a carrier is missing, which one? I did not write the irreducibility predicate, so I could not settle this either way.
- Is §7.3 meant to give an isomorphism of groupoids `Loc_G(A ∪_S B) ≅ Loc_G(A) ×_{Loc_G(S)} Loc_G(B)` for the closed pieces? The stated route thickens to an open cover of which `A`, `B` and `S` are deformation retracts. That gives equivalences `Π₁(A) ≃ Π₁(U)`, not isomorphisms. A strict pullback of the closed pieces then needs a van Kampen theorem for closed bicollared pieces. I did not check which form of Brown's theorem the route relies on.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.3 two discs | `D² ≫ D²†` | glued manifold `S²`; README `S²` | holds | none |
| §1.4 pants not invertible | `P ≫ Q` vs `𝟙_{S¹⊔S¹}` | incoming circles in one component vs two components | holds | none |
| §1.5 `C_{g∘f} = C_f ≫ C_g` | glue `M×[0,1]`, `N×[0,1]` | outgoing end `((gf)⁻¹p, 2)` on both sides | holds | none |
| §1.5 `C_f† = C_{f⁻¹}` | map `(y,t) ↦ (f⁻¹y, 1−t)` | ends and orientation match | holds | none |
| §1.5 Check, gluing solid tori | factor swap on `T²` | det −1, so no `C_f` in `Bord_3^SO`; `S³` in `Bord_3^O` | holds unoriented | C05 |
| §1.7 Dehn-twist Check | `A = [[1,1],[0,1]]` | `H₁(T_f) = ℤ ⊕ ℤ`; `H₁(T³) = ℤ³` | holds | none |
| §2.3 / Atiyah §2 | `Y × S¹`; `T_f` | `dim Z(Y)`; `tr Z(f)` (Atiyah p. 180) | holds | none |
| §2.2 locator | Atiyah p. 178 | finiteness is datum (A); Lurie 1.1.8 proves it | locator | C01 |
| §3.1 unitary ⇒ real `Z` unoriented | `M† = M` | `Z(M) = conj Z(M)` | holds | none |
| §3.1 Hermitian non-unitary Check | `ℝ`, `ε(1) = −1` | `Z(S²) = −1 = h(1,1)` | holds | none |
| §3.2 `Z(A ≫ B†) = ⟨Z B, Z A⟩` | adjointness at `∅` | `h_∅(1, Z(B†)Z(A)) = h_S(Z B, Z A)` | holds | none |
| §3.2 (3.2.2) | `A = B`; `Z(A) = 0` | equality forces `Z A = Z B`; CFW p. 10–11 agrees | holds | none |
| §3.2 Gram Check | `A₁ = A₂ = D²` | `Z(S²)[[1,1],[1,1]]`, kernel `(1,−1)` | holds | none |
| Lean `posSemidef_partition` | entry `(i,j)` | `⟨Z A_i, Z A_j⟩`, the `Matrix.gram` convention | correct shape | R01 (sorry'd `dagger`) |
| §4.2 symmetry Check | `[[1,1],[0,1]]` | det 1, nondegenerate, not symmetric | holds | none |
| §5.1 / §5.3 dual numbers | `k[x]/(x²)`, `ε(x) = 1` | `δ(1) = 1⊗x + x⊗1`, `h = 2x`, `ε(h) = 2 = dim` | holds | none |
| §5.4 semisimple | `k^r`, `ε(e_i) = λ_i` | `h = Σ λ_i⁻¹ e_i`; `Z(Σ_g) = Σ λ_i^{1−g}`; `r = 1`: `λ^{χ/2}` | holds | none |
| §5.5 real `ℂ` factor | `ε = μ Re` | `h = 2/μ`; `ε(h^g) = 2(μ/2)^{1−g}`; `g = 1`: 2 | holds | none |
| §5.5 `ℤ/3` Check | idempotents of `ℝ[ℤ/3]` | `λ = 1/9`, `μ = 2/9`; `3·9^{g−1} = 3^{2g}/3` | holds | none |
| §5.5 vs FQ (5.16) | FQ's `λ_i²` | `Σ (λ_i²)^{1−g}` matches with README `λ_i` | holds | none |
| §6.1 / TT Def. 2.5, Ex. 2.6, Lemma 2.8 | text pp. 1075–1076 | axioms (1)(2), `θ = √N x^{(N−1)/2}`, `θ³` identity match | holds | none |
| §6.2 Check | `k[x]/(x^N)`, `N ≥ 3` odd | `ε(θ) = 0`; `ε(θ²) = N = tr id` | holds | none |
| §7.1 disc-over-circle Check | holonomy `x` | fibre empty for `x ≠ 1`, point for `x = 1`; `1/|G| = 1/|G|` | holds | none |
| §7.1 annulus Check | strict fibres | `1 = Σ_{[x]} 1/|C(x)|`, the class equation | holds | none |
| §7.1 non-isofibration Check | `pt → SingleObj G` | `1 ≠ 1/|G|` | holds | none |
| §7.2 `ℝP²`, `S₃` | `#{x² = 1}` | `4/6` | holds | none |
| §7.3 sphere Check | two discs | `|Loc_G(S²)| = 1/|G|` | holds | Q2 on strictness |
| §8.2 / CFW App. A | solid torus; `D^n` | 1 iff meridian holonomy trivial; `Z = 1`; matches CFW p. 76 | holds | none |
| §8.3 identity Check | `Y × I` | `Z_{Y×I}(a,a') = |Iso(a,a')|` gives `f([b])` | holds | none |
| §8.4 positivity Check | `S = S²` | `‖χ_triv‖² = 1/|G| = Z(S³)` | holds | none |
| §8.5 `T³`, `S₃` | Burnside | `18 + 12 + 18 = 48`; `48/6 = 8 = dim V(T²)` | holds | none |
| §8.5 connected sum | free product | `|G| (H_M/|G|)(H_N/|G|)` | holds | none |
| §9.1 / FQ (1.2), (2.12) | Klein four, `T²` | `Σ_{a,b} β(a,b) = 4`, so `Z_ω = 1`; `Z_G = 16/4 = 4` | holds | none |
| §9.2 / FQ Prop. B.1 | items (a)–(f), (B.2), (B.3) | match FQ pp. 39–40 at `d = n − 1` | holds | none |
| §10.1 / FQ (5.19) | `S₃`, `g = 2` | `36 + 36 + 9 = 81`; `6³ · 9/4 = 486 = 6 · 81` | holds | none |
| §10.1 handle element | `ε(e_χ)` | `(χ(1)/|G|)²`, so `h = Σ (|G|/χ(1))² e_χ` | holds | none |
| §10.2 Möbius band | `Z(a)` with `∂ ↦ c²` | `#{x : x² = y}`, so `θ = Σ x²`; `ℝP²`: `4/6` | holds | none |
| §10.3 lens values, `S₃` | `L(2,1)`, `L(3,1)`, `L(6,1)` | `4/6`, `3/6`, `6/6` | holds | R03 |
| §10.3 `L(5,1)` vs `L(5,2)` | `qq' ≡ ±n² mod 5` | 2 is not in `{1, 4}`: not homotopy equivalent | holds | none |
| §10.4 Klein four | `ω`-regular classes | only the identity; `1 = Z_ω(T²)` | holds | none |
| §11.1 / CFW Lemma 3.8 | route | `Z_B(α) > 0`, `Z_A(α) = 0`; CFW p. 11 | holds | R02 (supplier) |
| §11.2 | `S³`; `#_g S¹×S²` | `1/|G| ≤ |G|⁰/|G|`; equality at genus `g` | holds | none |
| §11.3 / CFW (B.0.1)–(B.0.2) | `DC_1`, `DC_2` | `l² = l^{2¹}`; `≥ (l²)² = l⁴` | holds (≥) | source issue |
| §11.4 / CFW Thm B.1 | statement p. 77; homology of `DC_i` | `H₁ = ℤ`, `H₂ = ℤ` by Mayer–Vietoris; `g − 1 ≥ 2^i log l/log |G|` | holds | R02, C02 |
| Lean `groupoidMass_loc_le_heegaardGenus` | rank bound at pin | `|Hom| ≤ |G|^{rank} ≤ |G|^{g}`, divided by `|G|` | true | none |
| Lean `exists_relPartition_ne` | finite quotient detecting `γ` | `relPartition i a = 0` vs `> 0` (fibre nonempty, finite) | true | none |
| Lean `groupoidMass_loc_eq_dwPairing` | van Kampen with interiors covering, isofibrations | pullback formula with finite fibres from `hA`, `hAB` | true | none |
| Lean `relPartition_eq_of_iso` | injective `i`, conjugate by `η` | fibres over `a`, `b` equivalent; `groupoidMass_eq` | true | none |
| Lean `groupoidMass_loc_of_free` | `Hom(F_g, G) ≃ G^g` | `|G|^g/|G|` | true | none |

- Source locators checked against the text: 31, in five sources (Calegari–Freedman–Walker 12, Freed–Quinn 11, Turaev–Turner 4, Atiyah 2, Lurie 2).
- Library declarations opened at the pins: `TauCeti.groupoidMass` (`TauCeti/CategoryTheory/Groupoid/Mass.lean`), `TauCeti.HeegaardSplitting` and `TauCeti.heegaardGenus` (`TauCeti/LowDimTopology/Heegaard/Splitting.lean`), `TauCeti.rank_fundamentalGroup_le_heegaardGenus` (`.../Heegaard/FundamentalGroup.lean`), `TauCeti.LensSpace`, `TauCeti.SurfaceGroup.Orientable`, `TauCeti.ClassFunction.basisOfIrreducibleCharacters`, Mathlib `Functor.Braided`. I also confirmed by search that 22 further Tau Ceti names in the README exist.
- Cross-roadmap citations resolved: 20 sections in 5 roadmaps on main, all found (table below); 2 cited roadmaps not found anywhere (R02).
- Automatic checks: the build passes with only `sorry` warnings (17 declarations). The dependency check reports `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`, with no UPWARD or CYCLE line. No change outside the roadmap folder.
- `#check @name` comparison: the elaborated types of all 26 named declarations (the four anonymous instances aside) match their README statements, and no section binder is lost. The two entries the signature listing parses out of docstring text are not declarations.
- Probes: the generic Layer 2 statements (R01) and the lens-space and Frobenius–Mednykh statements (R03) elaborate at the pins.
- Downstream use: CFW Theorem B.1, 7 clauses: closed orientable 3-manifold → GeometricTopology §9.1 / `TauCeti.HeegaardSplitting`; irreducible → GeometricTopology Layer 8; homology of `S¹×S²` → Mathlib singular homology; `heegaardGenus` → `TauCeti.heegaardGenus`; `T(M)` → §11.4 definition on `TauCeti.IsTriangulable`; DW bound → §§11.2–11.3; Hempel, Myers, gluing lemma → no provider (R02).
- Downstream use: Gram positivity in a unitary TQFT (§3.2, the consumer's form), 4 clauses: unitary TQFT → §3.1 (Lean carrier sorry'd, R01); bordisms `∅ → S` → Layer 1 (README only); `A ≫ B†` → §1.4 dagger; `Matrix.PosSemidef` → Mathlib.
- Downstream use: real DW package (§8.4), 4 clauses: `V_G(S)` → §8.1 / `StateSpace`, `dwForm`; `Z_G(A)` → §8.2 / `relPartition`; gluing → §8.3 / `groupoidMass_loc_eq_dwPairing`; bundle dictionary → §7.4 / `TauCeti.CoveringSpace.monodromyEquivalence`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2, §1.3, §4.1, §7.3 | GeometricTopology §1.1 | yes | yes | smooth collars as data |
| §1.3, §1.5, §1.7 | GeometricTopology §1.3 | yes | yes | gluing, bicollar of seam, exterior collars, the solid-tori Check |
| §5.2 | GeometricTopology §1.3.1 | yes | yes | Morse functions on triads |
| §8.5 | GeometricTopology §1.4 | yes | yes | `TauCeti.ConnectedSum` |
| §5.2, §6.2 | GeometricTopology §1.7 | yes | yes | classification, orientable and not, with boundary |
| §1.5, §5.2, §10.3 | GeometricTopology §1.7.2 | yes | yes | `Mod⁺`, cutting along arcs |
| §1.5 | GeometricTopology §3.1 | yes | yes | topology on `Diff(M)` |
| §10.3 | GeometricTopology §5.2 | yes | yes | lens spaces, `π₁ ≅ ℤ/p` |
| §11.4 | GeometricTopology §5.1 | yes | yes | link exteriors |
| §11.1 | GeometricTopology §8.1 | yes | yes | Dehn's lemma |
| §11.4 | GeometricTopology §8.3 | yes | yes | Haken manifolds |
| §8.5, §11.2 | GeometricTopology §9.1 | yes | yes | splitting exists for closed connected orientable |
| §11.2, §11.4 | GeometricTopology §9.2 | yes | yes | Heegaard genus |
| §11.4 | GeometricTopology §11.2 | yes | yes | 3-dimensional triangulations |
| §7.2, §7.4 | GeometricTopology §11.3 | yes | yes | smooth triangulation, finite CW type |
| §1.2 | TangentialBordism §2.4, §3.1 | yes | yes | witnesses; `M⊔(−N)` convention in its conventions |
| §1.5 | TeichmullerGeometry §0.2 | yes | yes | stated for every compact smooth manifold |
| §5.1 | Foams §0.8 | yes | yes | finite-free Frobenius theory, handle element |
| §9.2 | AlgebraicTopology §6.3 | yes | yes | relative fundamental classes with boundary |
| §11.1, §11.4 | GeometrizationAndItsConsequences | no | — | exists nowhere (R02) |
| §11.4 | CharacteristicSubmanifoldsOfThreeManifolds | no | — | exists nowhere (R02) |

Overlap check: read TuraevViroStateSum, TuraevViroCentreComparison, SeifertFiberedSpaces, GeometricTopology (on main and at the head that adds §1.7.4), SurfacesInFourManifolds, GraphManifolds, and ResidualFinitenessAndSubgroupSeparability. Shared object: an oriented 3-dimensional bordism category. Its PL form is owned by TuraevViroStateSum §2.1 and the smooth `Bord_n^SO` here, two different carriers whose comparison the README records. Weighted cobordisms belong to GeometricTopology §1.7.4 at that head, a different object. Hempel's theorem is owned by nobody (R02).

Ownership: this roadmap is the owner of smooth `Bord_n` in every dimension, of TQFTs on it and of finite gauge theory; no roadmap on main or open owns these. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap I could read.

Source independence: 12 passages compared with 5 sources (definitions of §6.1, §5.5 route, §8.4 package, §9.2, §11.3–11.4 route, §2.3, §4.2, §10.1, docstrings of `relPartition` and `groupoidMass_loc_eq_dwPairing`), none sharing wording beyond formulas and forced hypothesis lists. The largest share of locators is Calegari–Freedman–Walker's, about 20 of about 75. Contents compared with Calegari–Freedman–Walker and with Freed–Quinn: independent. Only Layer 9's order (integration lines, classical action, TQFT) follows Freed–Quinn's App. B → §1 → §2, and the *Needs:* lines of §§9.3–9.4 force that order.

Research link: Layers 3, 8 and 11 carry the unitary Dijkgraaf–Witten machinery that Calegari, Freedman and Walker (2010) use for the positivity of the 3-dimensional universal pairing and for the Heegaard genus bound of their Theorem B.1. Layers 5–6 are the classifications of Abrams (1996) and Turaev–Turner (2006). Basis: README and CFW §3.2 and Appendices A–B, which I read.

Scope: mainstream mathematics — Atiyah, Publ. Math. IHÉS 68 (1988), verified on Numdam; Freed–Quinn, Comm. Math. Phys. 156 (1993); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010), both verified from the arXiv journal references; Turaev–Turner, Algebr. Geom. Topol. 6 (2006), verified from the arXiv text's header; author kim-em matches no cited author.

## Not verifiable

- Kock, *Frobenius Algebras and 2D TQFTs* (CUP 2004), 1.3.32, 1.4.16, Lemma 2.4.5, Theorems 3.3.2 and 3.6.19: no open copy.
- Turaev, *Quantum invariants*, Chapter III (cited in sample target §3.1): only the de Gruyter landing page, no open copy.
- Abrams (1996), Mednykh (1978), Milnor (1965, both books), Myers (1993), Hempel (1987), Dijkgraaf–Witten (1990): not fetched, and none is a locator of the sample.

Automatic checks set aside as false positives:
- The three TeX-syntax hits at lines 1031–1032 lie inside one code span broken across two lines.
- The two "undeclared identifier" hits, `Bord_2` and `Bord_n`, are notation for bordism categories, not Lean names.
- The dropped-name hit at line 1341 names HomotopySpheres as the owner of h-cobordisms in the scope section, not as a supplier.

## Source issues

- **Misprint** in Calegari–Freedman–Walker at (B.0.2), proof of Theorem B.1, arXiv v3 p. 77: the source states a strict inequality `Z(DC_i) > l^{2^i}`; it should be `≥`, since `Z(DC_1) = l²` exactly. Affects nothing.
- **Misprint** in Calegari–Freedman–Walker at the end of Appendix B, arXiv v3 p. 78: the text combines "(B.3)" with (B.0.4), and no equation (B.3) exists; it should be (B.0.3). Affects nothing.
- **Gap** in Calegari–Freedman–Walker at the proof of Theorem B.1, arXiv v3 pp. 77–78: the source asserts that the `DC_i` are irreducible while requiring only that `ω` induce a homology isomorphism; it should choose `ω` with irreducible, boundary-incompressible exterior and apply a gluing lemma. Affects the proof.

## For the human reviewers

- none
