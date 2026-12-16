# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 0ea6730)

**Verdict:** needs changes

**Summary.** Needs changes, for one remaining point: the new `Suggested.lean` states Chevalley's theorem for groups and the absence of primitives, but the first-layer injectivity criterion of 1.2, which the Summary names as a headline, is statable at the pins with two short definitions and is neither stated nor named in the module docstring; the Lie-algebra half of 2.3 is missing in the same way. The Yetter–Drinfeld supplier finding is repaired, as are all eight earlier small corrections; no stated mathematics was found false in the changed passages. There are two small corrections and three format notes, none blocking, and one point for the human reviewers.

## R01 (P2) — The injectivity criterion of 1.2 and the Lie-algebra form of 2.3 are statable at the pins and absent from `Suggested.lean`

The module docstring lists what cannot be stated (the Loewy bound of 2.1, Nichols algebras and bosonization, the Cartier–Gabriel–Kostant isomorphism) and is silent on 1.2, so a reader takes the two theorems of the file to be everything statable. They are not. The Summary gives "the criterion that injectivity on the first coradical layer implies injectivity" as a result of the roadmap, and it can be written against the pinned Tau Ceti with two definitions that have real bodies. The following elaborated at this head with `sorry` as the only warning (imports `TauCeti.Algebra.Coalgebra.Subcoalgebra.Lattice` and `Mathlib.RingTheory.Coalgebra.Hom`):

```lean
noncomputable def coradical (k C : Type*) [Field k] [AddCommGroup C] [Module k C]
    [Coalgebra k C] : TauCeti.Subcoalgebra k C := sSup {S | IsAtom S}
noncomputable def coradicalOne (k C : Type*) [Field k] [AddCommGroup C] [Module k C]
    [Coalgebra k C] : Submodule k C :=
  (LinearMap.range (TensorProduct.map (coradical k C).carrier.subtype LinearMap.id) ⊔
    LinearMap.range (TensorProduct.map LinearMap.id (coradical k C).carrier.subtype)).comap
      (Coalgebra.comul : C →ₗ[k] C ⊗[k] C)
theorem injective_of_injOn_coradicalOne (f : C →ₗc[k] D)
    (h : Set.InjOn f (coradicalOne k C)) : Function.Injective f := by sorry
```

Likewise 2.3 is stated in the README "for any group or Lie algebra", and `chevalley`, whose docstring says "README 2.3", covers groups only. The Lie form elaborates with `[LieRing L] [LieAlgebra k L]`, two finite-dimensional `LieModule`s with `[LieModule.IsIrreducible k L V] [LieModule.IsIrreducible k L W]`, `CharZero k`, and the conclusion `ComplementedLattice (LieSubmodule k L (V ⊗[k] W))` (imports `Mathlib.Algebra.Lie.TensorProduct`, `Mathlib.Algebra.Lie.Semisimple.Defs`).

Add the two statements (the coradical and `C₁` as the definitions of the Conventions, line 11). If the injectivity of `U(Prim(H)) → H` of 4.1 is left out, name it in the docstring with the carrier it lacks.

## C01 — The supplier contract calls NonsymmetricTannakaReconstruction §§6.2–6.4 "pointed reconstruction", which they are not

In "From NonsymmetricTannakaReconstruction" (line 162). On main §6.2 is tensor subcategories and sub-bialgebras, §6.3 quotient Hopf algebras and generated categories, §6.4 finite generation; none mentions pointed coalgebras. Section 3.3 uses them for the generation statements, which they do cover. Write "§§6.2–6.4 sub-bialgebras, generated categories and finite generation".

## C02 — The description's "Revision head: 8990049…" is not the head, and is not on the branch

The head is `0ea6730` ("Import squarefree arithmetic for grading signatures"); commit `8990049` is not among its ancestors. The sentences on the continuous-integration run "at this revision" therefore refer to another commit. Give the present head, or drop the line.

## N01 — The Check of 2.2 writes `k^{S₃}` in TeX

Line 87. Write `k^(S₃)` in a code span, or "the function algebra of S₃".

## N02 — "Identify R₁ with the infinitesimal braiding" equates a module with a map

In 3.2 (line 109). The infinitesimal braiding is the braiding of the Yetter–Drinfeld module `R₁` (Andruskiewitsch–Schneider, Definition 1.15): "identify the braiding of R₁ as the infinitesimal braiding of H".

## N03 — Three library names lack their namespace

`primitiveEquiv` is `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv`, and `Subcoalgebra`, `Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem`, `Comodule.matrixCoefficientSubcoalgebra` are under `TauCeti.` (lines 35, 133, 154).

## Previous findings

- R01 — partly repaired: `Suggested.lean` now states `chevalley` (groups) and `primitive_eq_zero` and names four headlines as not statable; 1.2 and the Lie form of 2.3 are absent and unnamed (R01 above).
- R02 — repaired: "Use the left-left Yetter–Drinfeld category of NonsymmetricTannakaReconstruction §5.4. Check its conventions …"; §5.4 heads the Needs line; bijectivity of S is placed at inverse braiding and finite duals.
- C01 — repaired: "Source: EGNO §1.5 for length and §1.13, Definition 1.13.1 and the following Loewy-filtration discussion."
- C02 — repaired: "Source: EGNO Theorem 8.25.3, Proposition 8.25.5 and the discussion before Proposition 8.25.9; Andruskiewitsch–Schneider …"; the References entry now lists §§1.5 and 8.25.
- C03 — repaired: "prove Prim(R)=R₁ using that gr H is coradically graded. If R is generated by R₁, prove the quotient R→B(R₁) from §3.1 is an isomorphism."
- C04 — repaired: the definitional equivalence is gone; "Prove conversely that the bound for simple nonzero X,Y implies the Chevalley property", with Remark 4.12.7.
- C05 — repaired: the Check of 2.2 is now the S₃ computation in characteristic 2 (its notation: N01).
- C06 — repaired: "§3.1 owns B(V) for arbitrary Yetter–Drinfeld modules, with HopfologicalAlgebra §7.3 supplying its diagonal cases"; the contracts give §7.3 the Taft bosonization.
- C07 — repaired: the Needs lines of 0.2, 1.1 and 4.1 and "From Mathlib and Tau Ceti" name the declarations (namespaces: N03).
- C08 — repaired: Taft–Wilson dropped; Montgomery Theorems 5.3.1, 5.4.1 at 1.2, 1.1; Andruskiewitsch–Schneider Definition 2.1, Proposition 2.2 at 3.1.
- N01 — partly repaired: 2.3 now says "the Zariski closure of the joint group image"; 3.2 says "Identify R₁ with the infinitesimal braiding" (N02 above).
- N02 — repaired: "The indexing is Socⁿ⁺¹(C)=Cₙ for the regular comodule; a group coalgebra has Soc¹(C)=C₀=C."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `chevalley` (2.3, groups) | trivial group, `V = W = k`; `S₃` in characteristic 2; one-tactic probes | `k⊗k` one-dimensional, semisimple; `V⊗V = P(1) ⊕ V`, 2+2 = 4, not semisimple, so `CharZero` needed; `infer_instance`, `simp` fail | true; not padding | none |
| 2.3, Lie form (R01) | probe statement with `LieModule.IsIrreducible`, `LieSubmodule k L (V ⊗[k] W)` | elaborates, `sorry` only warning | statable, absent | R01 |
| `primitive_eq_zero` (3.3) | `H = k`; `k[x]/(xᵖ)` in characteristic p; `simp_all`, `aesop` | in `k`: `x = 2x`, so `x = 0`; `x` primitive nonzero, dimension p: fails without `CharZero`; both tactics fail | true; not padding | none |
| 1.2 injectivity criterion (R01) | probe statement on `TauCeti.Subcoalgebra`; group coalgebra | elaborates; `C₁ = C₀ = C`, hypothesis is injectivity of `f` itself | statable, absent | R01 |
| 0.2 `Socⁿ⁺¹(M) = ρ⁻¹(M⊗Cₙ)` | n = 0; group coalgebra; Sweedler `H₄` regular comodule | `Soc¹ = ρ⁻¹(M⊗C₀)` is the socle; `Soc¹(C) = C`; `C₀ = ⟨1,g⟩`, `C₁ = H₄ = Soc²` | true | none |
| 2.1 converse | `X`, `Y` simple | bound gives `Lw(X⊗Y) ≤ 1+1−1 = 1`: semisimple; sums of simples follow | true (EGNO Remark 4.12.7) | none |
| 2.2 Check | `S₃`, characteristic 2 | `V` of dimension 2 = 2-part of 6, projective; `Hom(1,V⊗V) = End(V) = k`; `V⊗V = P(1) ⊕ V`, `P(1)` uniserial of length 2 | true; agrees with Exercise 4.12.8 (Sylow 2-subgroup not normal) | N01 |
| 3.1 quotient `R → B(V)` | `R = T(V)`; `V` of rank one, braiding `q` of order N | `T(V) → B(V)`; `k[x] → k[x]/(xᴺ)`; kernel in degrees ≥ 2 lies in `I` | true (Andruskiewitsch–Schneider Prop. 2.2(3)) | none |
| 3.2 `Prim(R) = R₁`, `R ≅ B(R₁)` | Taft algebra, N ≥ 2 | `gr H = H`, `R = k[x]/(xᴺ)`; `Δ(xʲ)` has nonzero q-binomial middle terms for 1 < j < N, so `Prim(R) = kx = R₁` | true | N02 |

The rows for the untouched statements stand as in the previous review, of `44006b4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §0.1 | yes (this pull request and main) | yes: finite algebra models of finite abelian categories | |
| 0.1 | ArtinAlgebras §2.3 | yes (main, under RepresentationTheory) | yes: duality `D_R` exchanging projectives and injectives, injective envelopes | |
| 0.2 | NonsymmetricTannakaReconstruction §0.3 | yes (main) | yes: coefficient subcoalgebras, `Coeff(B₀) = B₀` | |
| 1.1 | NonsymmetricTannakaReconstruction §5.3 | yes (main) | yes: one-dimensional comodules and group-likes (stated there for a bialgebra) | |
| 2.1 | FiniteTensorAndExactModuleCategories §§0.2, 0.6 | yes (this pull request and main) | yes: tensor exactness; units and blocks | |
| 2.2 | NonsymmetricTannakaReconstruction §§0.2–0.3, 2.1–2.4 | yes (main) | yes: left duals from a bijective antipode, coefficient subcoalgebras; coend bialgebra, bialgebra reconstruction, antipode from duals, bijective antipode | |
| 3.1 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes: left-left `YD(K)`, same two formulas, no bijectivity assumed | R02 repaired |
| 3.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main) | yes: double, centre, comparison with §5.4's model | |
| 3.1 | HopfologicalAlgebra §7.3 | yes (main) | yes: diagonal Nichols algebras, Taft bosonization | |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes: Radford projection and biproduct | |
| 3.3 | NonsymmetricTannakaReconstruction §§0.3, 6.2–6.4 | yes (main) | yes; see the contracts row for §§6.2–6.4 | C01 |
| contracts | FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.6 | yes | yes | |
| contracts | ArtinAlgebras §2.3 | yes (main, under RepresentationTheory) | yes: duality, injective hulls | |
| contracts | NonsymmetricTannakaReconstruction §§0.2–0.3, 2.1–2.4, 5.3, 5.4, 6.2–6.4 | yes (main) | yes; the label of §§6.2–6.4 is wrong | C01 |
| contracts | HopfBraidingAndDoubles §§3.1–3.2; HopfologicalAlgebra §7.3 | yes (main) | yes | |

Dependency check output: `depcheck: 35 roadmaps, 133 edges, 0 problem(s)`.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories (and HopfologicalAlgebra §7.3); Yetter–Drinfeld modules and Radford's projection: NonsymmetricTannakaReconstruction §5.4, now cited; diagonal Nichols algebras and the Taft algebra: HopfologicalAlgebra §7.3, now cited; the finite double: HopfBraidingAndDoubles; coradical filtration, Chevalley property, general `B(V)`, Cartier–Gabriel–Kostant: no other owner on main or at the open heads.

Source independence: changed passages only: 7 passages compared with 2 sources (EGNO, Andruskiewitsch–Schneider), none shared beyond forced phrases of at most 4 words; largest share EGNO, 13 of 17 source citations; contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read.

- Source locators checked against the text: 11 (EGNO §1.5, Definition 1.13.1 with the Loewy paragraph p. 17, Corollary 1.13.6 and Proposition 1.13.8 with their Montgomery attributions, Remark 4.12.7, Exercise 4.12.8, Theorem 8.25.3, Proposition 8.25.5, the text before Proposition 8.25.9; Andruskiewitsch–Schneider (a)–(b) and Definition 1.15, Definition 2.1 and Proposition 2.2).
- Library declarations opened at the pins: `Coalgebra.IsSkewPrimitiveElem` (`Δ a = g ⊗ a + a ⊗ h`, as the Conventions) and `Coalgebra.skewPrimitive` (Mathlib, `RingTheory/Coalgebra/Primitive.lean`); `TauCeti.Subcoalgebra`, `TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem`, `TauCeti.Comodule.matrixCoefficientSubcoalgebra`, `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι`, `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv`; Yetter–Drinfeld modules: still absent from both pins.
- Cross-roadmap citations resolved: 11 rows above, all found.
- Automatic checks: one form failure (TeX in line 87), real, N01; targeted build passed; dependency check clean.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (2 declarations); elaborated types compared with README 2.3 and 3.3: `chevalley` lacks the Lie half (R01), `primitive_eq_zero` equals 3.3; no binder lost.
- Pull request text: 59 numbered sections holds (11+10+11+14+13); five new `Suggested.lean` modules holds; "general Yetter–Drinfeld supplier" and "exact source locators" hold for this folder; the revision-head line does not (C02).

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read; EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to exactly these numbers.
- The published pagination of Andruskiewitsch–Schneider: the arXiv version (v1) was read; the README cites it by definition and proposition number only.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its validation consists of "source checks, not complete mathematical or original-source review". The changed EGNO and Andruskiewitsch–Schneider locators were all found correct here; EGNO was read in the authors' final version on an author's page.
