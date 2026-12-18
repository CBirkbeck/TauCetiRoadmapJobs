# Review of TopologicalQuantumFieldTheories (pull request #7151 at 36414ee)
**Verdict:** needs changes

**Summary.** Changes are needed for three findings. The two findings about `Suggested.lean` from the previous review stand unchanged, because this head changes only the wording of Myers' theorem in the README: the bordism category and its dagger are still `sorry`'d data, and two statable headline formulas (lens spaces, Frobenius–Mednykh) are still absent. The third finding is new: §11.4 cites GeometricTopology §5.1 for knot exteriors in `S¹ × S²` and in `C`, and that section treats only links in `S³`. The previous finding about unowned 3-manifold inputs is settled, since both supplier roadmaps now exist as open pull requests and state the results. The mathematics of the layers survived the adversarial pass again. There are seven small corrections and three format notes, none blocking, and nothing for a human to decide.

## R01 (P1) — `Suggested.lean` still builds `Bord n` and `dagger` out of `sorry`, so every TQFT statement in it is about an unspecified category

The four instances on `Bord n` (`Category`, `MonoidalCategory`, `SymmetricCategory`, `RigidCategory`, lines 75–85) and `dagger` (line 94) have body `sorry`; the file is unchanged since the previous review. The morphisms of `Bord n` are whatever the `sorry`'d `Category` instance provides, so the `Bordism` structure (line 55) enters no statement. `TQFT`, `TQFT.partition`, `UnitaryTQFT` (whose field `adjoint` constrains an unspecified map) and the five theorems `finiteDimensional_obj`, `partition_catTrace_id`, `partition_catTrace`, `TQFT.isIso_of_monoidal` and `UnitaryTQFT.posSemidef_partition` are therefore statements about an unspecified category: none can be proved and none tests the roadmap. The defect now propagates: the supplier contract of the open PositivityOfUniversalPairings says its Lean file copies `BordObj`, `Bordism`, `Bord`, the category and monoidal instances and `dagger` from this one.

A second defect sits in the same declarations. `TQFT` carries `[monoidal : toFunctor.Monoidal]` and `[braided : toFunctor.Braided]` as separate fields, and Mathlib's `Functor.Braided` extends `Functor.Monoidal` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`). These are two unrelated monoidal structures, and `partition` and `NatTrans.IsMonoidal α` may use the one the braiding axioms do not constrain.

The smallest repair: delete the four instances and `dagger`; state §§2.2, 2.3 and 2.5 for an arbitrary rigid symmetric monoidal category, as the README itself phrases them, with a functor to `ModuleCat k` carrying `[F.Braided]` alone; for §3.2 take the dagger as an explicit argument with the adjointness hypothesis; and say in the module docstring that `Bord_n`, and with it each TQFT-level headline on it, is not statable at the pins. These generic forms elaborate at the pins beside the file's own `catTrace`:

```lean
variable {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C] [RigidCategory C]
  {k : Type} [Field k]
theorem finiteDimensional_obj (F : C ⥤ ModuleCat.{0} k) [F.Monoidal] (Y : C) :
    FiniteDimensional k (F.obj Y) := sorry
theorem isIso_of_monoidal (F G : C ⥤ ModuleCat.{0} k) [F.Monoidal] [G.Monoidal]
    (α : F ⟶ G) [NatTrans.IsMonoidal α] : IsIso α := sorry
```

## R02 (P2) — Two headline formulas that are statable at the pins are missing from `Suggested.lean`, and the docstring does not say what the README-only headlines lack

The summary lists the Frobenius–Mednykh formula and `Z_G(L(p, q)) = |{x ∈ G : x^p = 1}|/|G|` as headline theorems, in the same bullet as `Z_G(#_g S¹ × S²) = |G|^{g−1}`, which the file states (`groupoidMass_loc_of_free`). Neither is in the file, and the docstring does not name them as unstatable. Both elaborate at the pins against the file's `Loc`, `TauCeti.LensSpace` (`TauCeti/AlgebraicTopology/UniversalCover/LensSpace/Basic.lean`) and `TauCeti.SurfaceGroup.Orientable` (`TauCeti/GroupTheory/SurfaceGroup/Basic.lean`); I elaborated them again at this head:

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

Add both. In the docstring sentence that lists the classifications in dimensions one and two, the twisted theories and Theorem B.1 as README-only, name for each the carrier it lacks (after R01, the bordism categories belong there too).

## R03 (P2) — §11.4 cites GeometricTopology §5.1 for knot exteriors, and that section treats only links in `S³`

The definition of a good knot and steps 1–5 of §11.4 use the exterior `N ∖ N(J)` of a knot in `S¹ × S²` and in the interior of `C`, and the *Needs:* line (line 1257) gives "GeometricTopology §5.1 (knot exteriors)" for it. GeometricTopology §5.1 on main opens "For a link `L ⊂ S³`" and builds `TauCeti.linkExterior` and `TauCeti.knotExterior` from solid-torus neighbourhoods in `S³`; it says nothing about another ambient manifold. An implementer of §11.4 who follows the citation finds no exterior for `K ⊂ S¹ × S²` or `J ⊂ int C`, so the object the whole route is built on has no provider.

The providers exist. GeometricTopology §1.5 gives tubular neighbourhoods of a smooth embedding into a boundaryless manifold (here the interior of the ambient manifold), and CharacteristicSubmanifoldsOfThreeManifolds §8.1, which §11.4 already depends on, speaks of the exterior `P ∖ int N(J)` of a compact properly embedded 1-manifold in a compact 3-manifold. Replace the citation of §5.1 by GeometricTopology §1.5 and CharacteristicSubmanifoldsOfThreeManifolds §8.1, or define `N(J)` in §11.4 as a closed tubular neighbourhood from GeometricTopology §1.5.

## C01 — The two open supplier roadmaps are cited without sections and are still called "planned"

§11.1, §11.4 (steps 1 and 3 and the *Needs:* line), the Layer 11 Dependencies and the two supplier contracts cite GeometrizationAndItsConsequences and CharacteristicSubmanifoldsOfThreeManifolds by name and result only, and the scope section (line 1311) says "Both are planned roadmaps". Both are now open pull requests whose heads state the results: residual finiteness of all compact 3-manifold groups with the Haken case is GeometrizationAndItsConsequences §7.4; the gluing lemma is CharacteristicSubmanifoldsOfThreeManifolds §3.1; Myers' theorem is its §8.2. Cite those sections and drop "planned".

## C02 — The gluing lemma is attributed to Calegari–Freedman–Walker, Remark 3.21, which states only the closed two-piece case

Step 3 of §11.4 and the supplier contract credit Remark 3.21 with: gluing irreducible manifolds along incompressible tori stays irreducible, and the tori stay incompressible. The remark (p. 17) says only that under the hypotheses of Theorem 3.20 the closed manifolds `AB`, `AA`, `BB` are irreducible and prime. §11.4 glues `2^i` pieces and needs the remaining boundary tori to stay incompressible; that is the general lemma of CharacteristicSubmanifoldsOfThreeManifolds §3.1, which derives Remark 3.21 from it. Cite §3.1 for the lemma and the remark as its closed two-piece case.

## C03 — Atiyah §2 is cited for finite dimensionality and duality, which it takes as axioms

The summary and §2.2 (line 344) cite Atiyah §2 for `Z(Y)` being finite dimensional and `Z(Ȳ)` its dual. At Atiyah §2 (p. 178), finite generation is datum (A) and duality is axiom (2). The derivation §2.2 asks for, from the symmetric monoidal functor, is Lurie, Proposition 1.1.8. Cite it in §2.2; Atiyah §2 (p. 180) remains right for the trace formulas of §2.3.

## C04 — Lurie, Example 1.1.9 is cited for a statement about every symmetric monoidal category, and it treats vector spaces only

§4.2 (line 514) attaches the locator to "for every symmetric monoidal category `C` and object `X` of `C` with a right dual, the category of symmetric monoidal functors `Bord_1^SO ⥤ C` is equivalent to the groupoid of such `X`". Example 1.1.9 describes a one-dimensional theory with values in vector spaces and says it is determined by `V = Z(P)` up to isomorphism; it states no equivalence of categories and no general target. The general statement is the roadmap's own, by the normal-form route §4.2 gives. Move the locator to the first conclusion bullet (theories over `k`), or say "the vector-space case is Lurie, Example 1.1.9".

## C05 — Freed–Quinn §5 does not state the count of `ω`-regular classes

§10.4 cites "Freed–Quinn, §5, the twisted 1 + 1-dimensional theory" for `dim E_ω(S¹)` being the number of `ω`-regular conjugacy classes. The source's paragraph on the twisted theory in §5 (p. 33) only describes it through the central extension determined by the cocycle and leaves the details to the reader; regular classes do not appear. The statement is true and follows from the last bullet of §9.4 once the action of the centralizer on the line is computed. Say that, and cite Freed–Quinn §5 for the setting only.

## C06 — The Foams entry under downstream consumers points at an unoriented model

Line 1275 says Foams "builds a combinatorial category of orientable cobordisms (Foams §0.4) and may identify it with `Bord_2^SO`". Foams §0.4 on main is "Unoriented nilvalent prefoams", with unoriented boundary circles and non-orientable components. The oriented model is Foams §0.3. Point the entry at §0.3 and state the comparison as one this roadmap does not make, without "may".

## C07 — The "Gluing map is data" Check of §1.5 does not say which category it is in

The Check (lines 248–250) uses the factor swap of `T²`, of determinant −1 on `H₁`, which by §1.5's own definition has no mapping cylinder in `Bord_3^SO`; the neighbouring Check is set in `Bord_2^SO`. The computation (`S³`) holds in `Bord_3^O`. Say `Bord_3^O`, or use `(x, y) ↦ (y, −x)`, which also gives `S³`.

## N01 — Roadmaps and a Mathlib design are cited by pull-request number

Lines 99, 557, 1277, 1320–1338 and 1361 contain "open PR 6681", "PR 6718", "the open Mathlib PR 42067" and the like. Name roadmaps by name only and the Mathlib design by its declaration (`FrobeniusAlgebra`).

## N02 — The docstring of `Suggested.lean` describes the file as optional suggestions

It calls the file "a collection of suggested forms, not an exhaustive checklist" and the instances "left as `sorry`". After R01 it should say that the file states the headline theorems against the pinned APIs, then list the headlines that are not statable and what each lacks.

## N03 — Two wording slips

§5.3 (line 607) says "closed oriented surface `Σ` with `r` boundary circles"; compact connected is meant. The Check of §2.1 titled "Not monoidal" gives as its reason that the assignment is not a functor.

## Earlier findings

- R01 of the previous review (`sorry`'d `Bord n` instances and `dagger`): not repaired; `Suggested.lean` is unchanged, "instance (n : ℕ) [NeZero n] : Category.{1} (Bord n) := sorry". Raised again as R01.
- R02 (inputs credited to two roadmaps that existed nowhere): settled without a change of the text. GeometrizationAndItsConsequences and CharacteristicSubmanifoldsOfThreeManifolds are now open pull requests that add those folders, the description lists both as dependencies, and their §7.4, §3.1 and §8.2 state Hempel's theorem, the gluing lemma and Myers' theorem with hypotheses covering §11.1 and §11.4. The residue is C01.
- R03 (two statable headlines absent): not repaired. Raised again as R02.
- C01 (Atiyah §2): not repaired, now C03. C02 (Remark 3.21): not repaired, now C02. C03 (Foams §0.4): not repaired, now C06. C05 (§1.5 Check): not repaired, now C07.
- C04 (PositivityOfUniversalPairings exists nowhere) and C06 (the description presents three nonexistent roadmaps): settled; all three are open pull requests, and PositivityOfUniversalPairings cites §§1.4, 3.1, 3.2, 8.4 and 11.1 of this roadmap.
- N01–N03: not repaired; repeated above.
- Repaired by this head: Myers' theorem now reads "every nonempty compact 1-manifold" in step 1 of §11.4 and in the supplier contract, in agreement with CharacteristicSubmanifoldsOfThreeManifolds §8.2 and its Check on the empty 1-manifold.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 / Atiyah §2 | axioms p. 178; traces p. 180 | data (A), axioms (1)–(3); `Z(S×S¹) = dim`, `Z(S_f) = Trace Z(f)` | definition and §2.3 supported | C03 for §2.2 |
| §2.2 / Lurie Prop. 1.1.8 | statement and proof | finite dimensional and perfect pairing, via coevaluation | supports §2.2 | C03 |
| §3.1 unitary definition | `ℝ`, `ε(1) = −1` | `Z(S²) = −1 = h(Z D², Z D²) < 0` | Hermitian, not unitary | none |
| §3.2 `Z(A ≫ B†) = ⟨Z B, Z A⟩` | adjointness with `W = B`, `x = 1` | `h_S(Z B, Z A) = h_∅(1, Z(B†)Z(A))` | holds | none |
| §3.2 / CFW (3.2.2) | `A = B` | three values equal; source: strict or `Z_k(A) = Z_k(B)` | matches p. 10–11 | none |
| §3.2 Gram matrix; Lean `posSemidef_partition` | entry `(i, j)` | `Z(A_j ≫ A_i†) = ⟨Z A_i, Z A_j⟩`, a Gram matrix | PSD, convention agrees | R01 (dagger) |
| §4.1 | — | Milnor's appendix not readable | not verified | none |
| §4.2 / Lurie Ex. 1.1.9 | text | vector spaces only; `Z(S¹) = dim V` | special case only | C04 |
| §4.2 Check | `[[1,1],[0,1]]` | det 1; not symmetric | holds | none |
| §5.2 | — | Kock 1.4.16, Thm 3.6.19 not readable | not verified | none |
| §5.5 / FQ (5.15)–(5.16) | FQ's `λ_i²` vs README `λ_i` | `Σ (λ_i²)^{1−g}`; README `Σ λ_i^{1−g}` | agree | none |
| §5.5 real `ℂ` factor | `ε = μ Re`, basis `1, i` | `h = 1/μ + i·i/(−μ) = 2/μ`; `ε(h^g) = 2(μ/2)^{1−g}` | holds | none |
| §5.5 `ℤ/3` Check | idempotents of `ℝ[ℤ/3]` | `ε(e₀) = 1/9`, `ε(1 − e₀) = 2/9`; `3·9^{g−1} = 3^{2g}/3` | holds | none |
| §6.1 / TT Def. 2.5, Ex. 2.6, Lemma 2.8 | axioms; `k[x]/(x^N)` | (1) `φ(θv) = θv`, (2) `m(φ⊗1)Δ(1) = θ²`; `mΔ(1) = N x^{N−1}`; `mΔ(θ) = θ³` | match pp. 1075–1076 | none |
| §6.2 Check | `N ≥ 3` odd | `ε(θ) = 0`; `ε(θ²) = N = tr id` | holds | none |
| §7.1 fibre formula | disc over circle; annulus | `1·1/|G|`; `1 = Σ_{[x]} 1/|C(x)|` | holds | none |
| §7.1 isofibration needed | `pt → SingleObj G` | `1 ≠ 1/|G|` | holds | none |
| §7.3 strict pullback for closed pieces | paths with ends in `A` inside the thickening | homotopic rel ends to paths in `A` by the collar retraction | isomorphism holds | none |
| §8.4 / CFW App. A | form; `Z(M)(a)`; gluing | `1/|Aut α|`; sum of inverse relative automorphisms; `Z(A∪B) = ⟨Z A, Z B⟩` | match pp. 75–76 | none |
| §8.4 Check | `S²` | `‖χ_triv‖² = 1/|G| = Z(S³)` | holds | none |
| §8.5 / CFW Lemma B.2 | `g = 0, 1` | `1/|G|`; `1`; source `D^{g−1}` | match | none |
| §8.5 `T³`, `S₃` | classes of commuting pairs | `3 + 3 + 2 = 8`; `48/6 = 8` | holds | none |
| §9.1 Klein four | `Σ_{a,b} β(a,b)` | `4`, so `Z_ω(T²) = 1`; `Z_G(T²) = 4` | holds | none |
| §9.2 / FQ Prop. B.1 | items (a), (b), statement | line `I_{Y,α}`, unit-norm integral, functoriality, orientation | match pp. 39–40 | none |
| §9.3 / FQ Thm 1.7 | items (a)–(d) | functoriality, orientation, additivity, gluing (1.15) | match pp. 7–8 | none |
| §10.1 / FQ Prop. 5.17, (5.19) | `S₃`, `g = 2`; `g = 0` | `36 + 36 + 9 = 81`; `Σ (χ(1)/|G|)² = 1/|G|` | holds | R02 |
| §10.2 | `ℝP²`, `S₃` | `(1 + 1 + 2)/6 = 4/6` | holds | none |
| §10.3 lens values, `S₃` | `p = 2, 3, 6` | `4/6`, `3/6`, `6/6` | holds | R02 |
| §10.4 / FQ §5 | text p. 33 | central extension only; no count of regular classes | true, locator overstated | C05 |
| §10.4 Check | Klein four | only the identity regular; `1 = Z_ω(T²)` | holds | none |
| §11.1 / CFW Lemma 3.8 | route | `Z_B(α) > 0`, `Z_A(α) = 0` | matches p. 11 | C01 |
| §11.2 | `S³`; `#_g S¹×S²` | `1/|G| ≤ |G|⁰/|G|`; equality | holds | none |
| §11.3 / CFW (B.0.1)–(B.0.2) | `i = 1, 2` | `Z(DC₁) = l²`; `‖Z C₂‖ ≥ l²`, `Z(DC₂) ≥ l⁴`; `l > 1` from equality case | holds with `≥` | source issue |
| §11.4 homology | Mayer–Vietoris for `S¹×S² = S ∪ C`, double | `H₁(C) = ℤ`, `μ ↦ 0`; `H₁(DC) = ℤ²/(g, g) = ℤ` | holds | none |
| §11.4 constant | (B.0.3), (B.0.4) | `g − 1 ≥ 2^i log l/log|G|`, `T < c″2^i`, so `c = log l/(c″ log|G|)` | holds | source issue |
| §11.4 pieces | `DC₁`, `DC₂` | 2 and 4 pieces `= 2^i` | holds | C02 |
| §11.4 exteriors | GeometricTopology §5.1 | links in `S³` only | not supplied | R03 |
| Lean `exists_relPartition_ne` | finite quotient detecting `γ` | fibre over `a` empty on `A`; nonempty with finite classes on `B` | true | none |
| Lean `groupoidMass_loc_le_heegaardGenus` | rank bound at the pin | `|Hom| ≤ |G|^{rank} ≤ |G|^{g}` | true | none |
| Lean `groupoidMass_loc_eq_dwPairing` | `A ∩ B = ∅` | `|Loc X| = |Loc A||Loc B|` | true | none |
| Lean `dwForm_self_pos`, `relPartition_eq_of_iso`, `groupoidMass_loc` | `simp` with unfolding | goals remain | not padding | none |

- Source locators checked against the text: 19, in five sources (Calegari–Freedman–Walker 8, Freed–Quinn 6, Turaev–Turner 3, Atiyah 1, Lurie 2).
- Library declarations opened at the pins: `TauCeti.groupoidMass` (`TauCeti/CategoryTheory/Groupoid/Mass.lean`), `TauCeti.rank_fundamentalGroup_le_heegaardGenus` (`TauCeti/LowDimTopology/Heegaard/FundamentalGroup.lean`), `TauCeti.LensSpace`, `TauCeti.SurfaceGroup.Orientable`, Mathlib `Functor.Braided`.
- Cross-roadmap citations resolved: 20 sections in 5 roadmaps on main and 3 sections in 2 open roadmaps (table below); one does not state what is used (R03).
- Dependency check: `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. The elaborated types of the declarations agree with their README statements and none lost a section binder; nothing changed since the previous head.
- Probes: the generic Layer 2 statements (R01) and the lens-space and Frobenius–Mednykh statements (R02) elaborate at the pins; four one-tactic attempts closed nothing.
- Downstream use: CFW Theorem B.1, 8 clauses: closed orientable 3-manifold → GeometricTopology §9.1; irreducible → GeometricTopology Layer 8 and CharacteristicSubmanifoldsOfThreeManifolds §3.1; homology of `S¹×S²` → Mathlib singular homology; `heegaardGenus` → `TauCeti.heegaardGenus`; `T(M)` → §11.4 on `TauCeti.IsTriangulable`; DW bound → §§11.2–11.3; Hempel, Myers → GeometrizationAndItsConsequences §7.4, CharacteristicSubmanifoldsOfThreeManifolds §8.2; knot exteriors → no provider cited (R03).
- Downstream use: Gram positivity in a unitary TQFT (§3.2, the form PositivityOfUniversalPairings §2.2 consumes), 4 clauses: unitary TQFT → §3.1 (Lean carrier `sorry`'d, R01); bordisms `∅ → S` → Layer 1 (README only); `A ≫ B†` → §1.4; `Matrix.PosSemidef` → Mathlib.
- Downstream use: real DW package (§8.4), 4 clauses: `V_G(S)` → §8.1 / `StateSpace`, `dwForm`; `Z_G(A)` → §8.2 / `relPartition`; gluing → §8.3 / `groupoidMass_loc_eq_dwPairing`; bundle dictionary → §7.4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2, §1.3, §4.1, §7.3 | GeometricTopology §1.1 | yes | yes | smooth collars |
| §1.3, §1.5, §1.7, §8.5 | GeometricTopology §1.3 | yes | yes | gluing, bicollar of the seam, handle attachment |
| §5.2 | GeometricTopology §1.3.1 | yes | yes | Morse functions with boundary |
| §8.5 | GeometricTopology §1.4 | yes | yes | `π₁(M # N)` for `n ≥ 3` |
| §5.2, §6.2 | GeometricTopology §1.7 | yes | yes | orientable and non-orientable, with boundary |
| §1.5, §5.2, §10.3 | GeometricTopology §1.7.2 | yes | yes | `Mod⁺` |
| §1.5 | GeometricTopology §3.1 | yes | yes | topology on `Diff(M)` |
| §11.4 | GeometricTopology §5.1 | yes | no | links in `S³` only (R03) |
| §10.3 | GeometricTopology §5.2 | yes | yes | `TauCeti.LensSpace p ![1, q]`, `π₁ ≅ ℤ/p` |
| §11.1 | GeometricTopology §8.1 | yes | yes | Dehn's lemma |
| §11.4 | GeometricTopology §8.3 | yes | yes | Haken manifolds |
| §8.5, §11.2 | GeometricTopology §9.1 | yes | yes | existence of splittings |
| §11.2, §11.4 | GeometricTopology §9.2 | yes | yes | Heegaard genus, rank bound |
| §11.4 | GeometricTopology §11.2 | yes | yes | triangulations in dimension three |
| §7.2, §7.4 | GeometricTopology §11.3 | yes | yes | smooth triangulations |
| §1.2 | TangentialBordism §2.4, §3.1 | yes | yes | collared witnesses, bordism quotient |
| §1.5 | TeichmullerGeometry §0.2 | yes | yes | every compact smooth manifold |
| §5.1 | Foams §0.8 | yes | yes | finite free Frobenius algebras, handle element |
| §9.2 | AlgebraicTopology §6.3 | yes | yes | homological orientation, fundamental classes |
| §11.1, §11.4 | GeometrizationAndItsConsequences (no section) | yes, §7.4 at its open head | yes | all compact 3-manifolds; Haken case stated separately (C01) |
| §11.4 | CharacteristicSubmanifoldsOfThreeManifolds (no section) | yes, §§3.1, 8.2 at its open head | yes | gluing lemma with remaining boundary; Myers for nonempty 1-manifolds (C01) |

Overlap check: read PositivityOfUniversalPairings, CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, TuraevViroStateSum (its headings and §2.1), GeometricTopology and Foams; nothing shared. PositivityOfUniversalPairings leaves TQFTs, unitarity and the finite gauge theories to this roadmap and owns universal pairings; TuraevViroStateSum §2.1 owns a PL bordism category in dimension three, a different carrier whose comparison the README records; the gluing lemma, Myers' theorem and residual finiteness are owned by the two open suppliers.

Ownership: this roadmap is the owner of smooth `Bord_n` in every dimension, of TQFTs on it and of finite gauge theory; a search of the open heads and of main by object (bordism category, Dijkgraaf–Witten, unitary TQFT) found no other owner.

Source independence: 12 passages compared with 5 sources (the definitions of §6.1 and §8.1, the routes of §5.5, §9.2, §9.3, §11.1, §11.3 and §11.4, the statement of §2.3 and §4.2, the docstrings of `relPartition` and `groupoidMass_loc_eq_dwPairing`), none shared beyond formulas and forced hypothesis lists; largest share Calegari–Freedman–Walker, about 20 of about 75 locators; contents compared with Calegari–Freedman–Walker and Freed–Quinn: independent (Layer 9 runs integration lines, action, theory, an order its *Needs:* lines force).

Research link: Layers 3, 8 and 11 carry the unitary Dijkgraaf–Witten machinery that Calegari, Freedman and Walker (2010) use for positivity of the 3-dimensional universal pairing and for their Theorem B.1; Layers 5–6 are the classifications of Abrams (1996) and Turaev–Turner (2006). Rests on the README and on CFW §3.2 and Appendices A–B, which I read.

Scope: mainstream mathematics — Atiyah, Publ. Math. IHÉS 68 (1988), read on Numdam; Turaev–Turner, Algebr. Geom. Topol. 6 (2006), from the article's header; Freed–Quinn, Comm. Math. Phys. 156 (1993), and Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010), read as arXiv texts; author kim-em matches no cited author.

## Not verifiable

- Kock, *Frobenius Algebras and 2D TQFTs* (CUP 2004), 1.3.32, 1.4.16, Lemma 2.4.5, Theorems 3.3.2 and 3.6.19 (sample targets §2.1 and §5.2): no open copy.
- Turaev, *Quantum invariants of knots and 3-manifolds*, Chapter III (sample target §3.1): no open copy.
- Milnor, *Topology from the Differentiable Viewpoint*, Appendix (sample target §4.1): no open copy.
- Myers (1993): settled as cited by locator alone. Abrams (1996), Mednykh (1978), Hempel (1987), Dijkgraaf–Witten (1990): not fetched, none a locator of the sample.

Automatic checks set aside as false positives: the three TeX-syntax hits at lines 1031–1032 lie inside one code span broken across two lines; the two undeclared-identifier hits, `Bord_2` and `Bord_n`, are notation for bordism categories and not Lean names; the dropped-name hit at line 1342 names HomotopySpheres in the scope section as the owner of h-cobordisms, not as a supplier.

## Source issues

- **Misprint** in CFW at (B.0.2), proof of Theorem B.1, arXiv v3 p. 77: the source says the partition function of `DC_i` strictly exceeds `l^{2^i}`; it should be `≥`, since the value for `DC_1` is exactly `l²`; affects nothing.
- **Misprint** in CFW at the end of Appendix B, arXiv v3 p. 78: the source says it combines "(B.3)" with (B.0.4), and no (B.3) exists; it should be (B.0.3); affects nothing.
- **Misprint** in CFW at (B.0.5), arXiv v3 p. 78: the source says the genus exceeds `c′c″` times `T`; it should be `c′/c″` times `T`, from `h > c′·2^i` and `T < c″·2^i`; affects nothing.
- **Gap** in CFW at the proof of Theorem B.1, arXiv v3 pp. 77–78: the source says the `DC_i` are irreducible while asking of `ω` only a homology isomorphism; it should choose `ω` with irreducible, boundary-incompressible exterior and apply a gluing lemma; affects the proof.

## For the human reviewers

- none
