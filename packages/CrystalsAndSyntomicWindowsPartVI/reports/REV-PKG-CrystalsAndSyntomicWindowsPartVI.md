<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8141363346 -->
Review (claude) of bd81586

Verdict: needs_changes

**Source independence:** 17 passages compared with 3 sources, none copied (closest: two sentences of 3.7, N04); largest share OAI26lib, 8 of 15 locators; contents compared with OAI26lib's folder listing: independent (Layer 0 has no counterpart there, one folder spans 2.2 to 3.7, and the order of the sections is forced by their *Needs:* lines).

**Research link:** 3.7 is the step that the formal proof of the Birch and Swinnerton-Dyer formula over function fields (OpenAI, 2026) uses in place of the syntomic comparison of Kato and Trihan (2003), which gives the rank and leading-coefficient formulas when one primary part of Ш is finite; README 3.7, OAI26lib Comparison.lean and OAI26TCD §1.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (read at commit 25d68c0, not refereed), which carries every headline. Field: arithmetic geometry. The general forms 0.8(c), 2.2(h), 3.7(g) have routes written from Mathlib and the suppliers. Layer 0 elaborates at the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The third clause of the "Frames" headline, that the cup product of good frames commutes with connecting maps without sign, is statable at the pins and is missing from `Suggested.lean`.

   The Summary lists four headline theorems, and the last one ends "good frames carry a cup product of degree `2` that commutes with connecting maps without sign"; 0.8(b) states it (`∂(cup x) = cup(∂ x)`), 1.1(b)–(c) repeat it, and two consumers are listed as using the cup product. The Lean file states the first two clauses of that bullet (`Frame.good_iff`, `Frame.good_two_out_of_three`) and stops; its docstring lists three headlines as not statable (3.7, 2.4(e), 3.6(b)) and the Conventions bullet "Acceptance test" lists what is "not a headline" (2.4(d), 2.3(b), WinCmp); the cup clause is in neither list. So the one sign statement the README pins with three Checks has no acceptance test, and a reader of the Lean file cannot tell whether it was judged unstatable or forgotten.

   It is statable with two short definitions with real bodies. I appended the following to a copy of the file (with `Mathlib.Algebra.Homology.HomotopyCategory.ShortExact` and `Mathlib.Algebra.Homology.HomologySequence` added to the imports); it elaborates with `sorry` as the only warning:

   ```lean
   noncomputable def fibreδ {C : Type u} [Category.{v} C] [Abelian C] {X Y : CochainComplex C ℤ}
       (f : X ⟶ Y) (i j : ℤ) (h : i + 1 = j) : Y.homology i ⟶ (mappingCocone f).homology j :=
     (homologyFunctor C (ComplexShape.up ℤ) 0).shiftMap (mappingCocone.triangle f).mor₃ i j (by lia)
   noncomputable def Frame.cup {C : Type u} [Category.{v} C] [Abelian C] (F : Frame C) (hF : F.Good)
       (n : ℕ) (hn : 0 < n) (i : ℤ) : F.ar.homology i ⟶ F.ar.homology (i + 2) :=
     haveI := hF n hn
     homologyMap F.res i ≫ fibreδ (𝟙 F.geo - F.Φ) i (i + 1) rfl ≫
       fibreδ (n • 𝟙 F.weil) (i + 1) (i + 2) (by lia) ≫
       inv (homologyMap (mappingCocone.mapOfHomotopy (f₁ := n • 𝟙 F.ar) (f₂ := n • 𝟙 F.weil)
         (u := F.hs) (v := F.hs) (Homotopy.ofEq (by simp))) (i + 2)) ≫
       homologyMap (mappingCocone.fst (n • 𝟙 F.ar)) (i + 2)
   -- with f : Hom F G, g : Hom G K, hSar, hSgeo as in `good_two_out_of_three`, hF : F.Good, hK : K.Good:
   --   K.cup hK n hn i ≫ hSar.δ (i + 2) (i + 3) _ =
   --     hSar.δ i (i + 1) _ ≫ F.cup hF n hn (i + 1) ≫ eqToHom _
   ```

   `fibreδ` is the connecting map that Tau Ceti's `CochainComplex.mappingCocone.liftCycles_homologyπ_shiftMap_triangle_mor₃` computes (the class of `y` goes to the class of `inr y`, which is `(0, −y)` in relative coordinates), so it is the `δ` of 0.8(a) with the README's sign. The witness shows statability only; I did not prove the equation, and the fix should check the two index proofs and the `eqToHom`. The smallest change: add the two definitions and the theorem to `Suggested.lean` under Layer 0, add its name to 0.8(b) and to the "Acceptance test" bullet, and add it to the docstring's list.

**Summary.** The package needs one change before it is accepted: the cup-product clause of the "Frames" headline (the cup of a good frame commutes with connecting maps without sign) can be stated against the pinned libraries, and `Suggested.lean` neither states it nor names it as not statable. Everything else I checked holds: the file elaborates with `sorry` as its only warning, none of its six theorems closes in one tactic, every formal-library locator of the eight sections resolves, the supplier sections state what is used, and the filed text is carried without departure. There are three small corrections and four format notes, none blocking.

## C01 — Two entries of the dependency lists disagree with what the sections use.

The rule of 3.6(b)(v), the relation WinCmp of 3.6(d) and the headline 3.7(e) all take "the coefficient of `P_ik` at an index" in `ℤ_p` for an element of `GW`; that map is CrystalsAndSyntomicWindows §1.1(d) (*Laurent coefficients*, `c_i : GW → ℤ_p`), which I read in that roadmap's accepted design. The Dependencies paragraph of Layer 3 lists clauses (f), (i), (j), (k) for 3.6 and (j) for 3.7, and the supplier contract lists (a), (c), (f), (h), (i), (j), (k): clause (d) is in neither. Add it to both.

In the other direction, the supplier contracts have an entry "From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII" (good test rings), but no *Needs:* line and no Dependencies paragraph names that roadmap; 2.2 defines a good test ring through AbelianDualityAndLiftingPartII §1.1(a). Either list Part III in the Dependencies of Layer 2 for 2.2(a), or say in the contract entry that the notion is only compared with Part III's.

## C02 — The reason given for "not statable" says the pins have none of the data of the comparison; they have three of them.

The module docstring says of 3.7(e) that its data are commutative groups over `Spec 𝔽_p[T, T⁻¹]`, a dual pair, a universal vector extension in cocycle form, a model over the weak completion and a package, and "the pins have none of them"; the "Acceptance test" bullet says the same of "commutative groups over a base given by their points". At the pins Mathlib has commutative group objects of `Over S` (`CategoryTheory.GrpObj` with `CategoryTheory.IsCommMonObj`), which is exactly how the Conventions of AbelianDualityAndLifting define a commutative group over a base; Tau Ceti has `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) and `TauCeti.Dagger.weakCompletion` (`TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`). The conclusion stands, because universal vector extensions in cocycle form, models, packages and the Godement cochains on the small étale site are absent (I found none in either library). Name those four as what is missing and drop "none of them".

## C03 — Six suppliers are named on the *Needs:* lines without section ids, and three sections are cited by title only; the port has to write the ids.

The *Needs:* lines of 1.1, 2.2, 2.3, 2.4, 3.6 and 3.7 end "and the sections of … that the Dependencies of this layer list for this section", so the line that is read for scheduling carries no section of CrystalsAndSyntomicWindows and Parts II and IV, AbelianDualityAndLifting and Part II, or NeronModelsAndHeights. The ids are in the Dependencies paragraphs and I resolved each against the accepted designs on the board (table below), so nothing is unowned; but those roadmaps exist only as designs, and the citations must be written on the *Needs:* lines, with the roadmap's name and a sign, once they have text to resolve against.

Three sections are cited by title because their numbers were not settled: the two sections RankGapsOnThickCrosses adds to SchemeAndStackFoundations Layer 2 (at that pull request's head they are §2.26, *Étale direct images along integral morphisms*, and §2.27, *Godement cochains on the small étale site*, and both state what is used), the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to GaloisActionOnEtaleCohomology Layer 2 (§2.7 at its head), and the section on Lang's theorem that CrystalsAndSyntomicWindowsPartII plans for ReductiveGroupsPartII Layer RG2.3, which is an entry of that design's plan and not yet a written unit. The port should cite each by the id it has then, and its merge-order paragraph should name RankGapsOnThickCrosses and CrystalsAndSyntomicWindowsPartII as carrying these additions.

## N01 — Several letters carry two or three meanings within a section: `k` (the algebraic closure of `𝔽_p`, the target of `π : R → k` in 2.2, a coefficient index in 3.6), `G` (the ring `𝔽_p[T, T⁻¹]`, the connection matrix, a group in 2.4(d)), `T` (the coordinate and the ring of a lift), `c` (base change and the package), `d` (a condition, the operator, a differential), `a`, `B`, `H`. A sentence in the Conventions listing the overloads, or primes on the local ones of 2.4(d), would help.

## N02 — The module docstring of `Suggested.lean` carries its title line twice.

## N03 — Two passages are not timeless: the Conventions sentence "Other additions to that layer may take their numbers first, so this roadmap cites both by their titles … and never by a number", and the `version_note` of KT03 in `sources.toml`, which names a pull request by number.

## N04 — Two sentences of 3.7 about the manuscript keep its phrases: "(of sections reducing to zero) in the Zariski topology, filtered by coherent additive groups" (OAI26TCD line 3432–3433, runs of five and four words) and "derives its identity directly from its equation (13.4) to avoid the leading-coefficient formula" (OAI26TCD line 3467–3468, two runs of four). They are short reports of technical terms and I do not count them as copied; wording them further from the source would remove the question (for instance "works with the subsheaf of sections with trivial reduction, which has a filtration with coherent graded pieces, and so needs no finer topology than Zariski's").

## Questions for the author

- 3.7(g) says the Artin–Schreier statement "is a theorem of" CrystalsAndSyntomicWindows §3.4. In that design the headline has status "T2 given the class of AbelianDualityAndLifting §3.5(c)", and §3.5(c) there is "proved given (Rig), the class of §2.4 and (b)". I read the sentence of AbelianDualityAndLifting that none of its statements needs the resolution statement, but did not follow §2.4 to a complete route. Is every class on that chain a target with a route in its home, so that "T1 given (f) and its five homes" is the right status for (g)?

## Supplier citations

Family roadmaps are read in their accepted designs on the board; DivisorClassesOnSurfacesOverFiniteFieldsPartIII at its open head; SchemeAndStackFoundations on main and, for the two added sections, at the head of RankGapsOnThickCrosses; HabiroRings and ReductiveGroupsPartII on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | `S` locally noetherian there; `Spec G` is; (a) sections and stalks, (c) pull-back |
| 1.1 | SchemeAndStackFoundations Layer 2 (Godement cochains) | yes, §2.27 at the RankGapsOnThickCrosses head | yes | `etaleGodement_cohomology`, `etaleGodement_functorial` (strict), `etaleGodement_structureSheaf` |
| 1.1 | NeronModelsAndHeights §1.1(a) | yes | yes | `G_p`, Laurent series, `ι_e` with the index reversed at `∞` |
| 1.1 | CrystalsAndSyntomicWindows §1.1(a) | yes | yes | returning series, geometric rings |
| 1.1 | AbelianDualityAndLifting §1.1(a) | yes | yes | with its Conventions: separated, of finite type, so locally of finite presentation over `Spec G` |
| 2.2 | HabiroRings §§0.2 and 0.4 | yes | yes | no condition on `I` in §0.2; §0.4 needs `I` finitely generated, here `(p)` |
| 2.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 2.2 | SchemeAndStackFoundations Layer 2 (integral morphisms) | yes, §2.26 at the RankGapsOnThickCrosses head | yes | `finite_pushforward_stalk`; geometric points with algebraically closed field |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes | (PB) is the Lean `IsUnitPBasis`; (b) unique Euler derivation; *Lifting*, *Laurent examples* present |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4(d) | yes | yes | matrix `P` and map `d` |
| 2.2 | CrystalsAndSyntomicWindows §1.1(c), (h), (i) | yes | yes | `ε_∞ = −1` as in the first Check of 2.2 |
| 2.2 | AbelianDualityAndLiftingPartII §1.1(a) | yes | yes | (i): complete and separated implies weakly complete; `1 − pa` a unit |
| 2.3 | AbelianDualityAndLiftingPartII §§1.2(c), 3.5(e) | yes | yes | a universal vector extension includes "`A` is an abelian scheme" |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §§2.3(c), 3.4(e) | yes | yes | Lie block first, `D = diag(p, 1)`, `V = P·E`; (L1)–(L7), (D1)–(D4), (M1)–(M3) |
| 2.3 | CrystalsAndSyntomicWindows §2.3(h), (i) | yes | yes | `pc`, the lift of Verschiebung |
| 2.3 | CrystalsAndSyntomicWindowsPartII §§1.1(e), 2.4 | yes | yes | clause (5) of (Cart) |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (Lang over a strictly henselian ring) | planned | yes | entry of the plan of CrystalsAndSyntomicWindowsPartII's design; see C03 |
| 2.4 | CrystalsAndSyntomicWindows §3.4 | yes | yes | (1)–(4); see the question above |
| 2.4 | CrystalsAndSyntomicWindowsPartII §§2.4, 3.5(e) | yes | yes | "(Cart) holds"; (RV) for a principal ideal domain, `G` is one |
| 2.4 | AbelianDualityAndLifting §1.1(b) | yes | yes | dual pairs |
| 3.5 | SchemeAndStackFoundations §2.10 | yes | yes | `quasiCoherent_topology_comparison` |
| 3.6 | CrystalsAndSyntomicWindows §1.1(f), (i), (j), (k) | yes | yes | (d) is also used and not listed: C01 |
| 3.7 | the sections above, and SchemeAndStackFoundations §§2.10, 2.11 | yes | yes | as above |

Dependency check:

    depcheck: 179 roadmaps, 1075 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No upward citation and no cycle: every supplier is on main or earlier in the merge order, and the consumers (CrystalsAndSyntomicWindowsPartVII, the FunctionFieldLeadingTerms parts, AbelianDualityOnTori and Part II) are named only under Downstream consumers. `additions.json` is empty and the README leaves no gap.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.8(a) coordinates | Mathlib's cocone, degree `p` | Mathlib: `d(x, y′) = (dx, −f x − dy′)`; with `y = −y′`: `(dx, f x − dy)` | agrees with `relativeCoordinates` (second coordinate negated) | none |
| 0.8(a) sign of `δ` | `f : 0 → ℤ[0]` | fibre is `ℤ` in degree 1; `δ(1) = (0, −1)`; Tau Ceti: class of `inr y`, and `inr b = (0, −b)` | Check true | none |
| 0.8(a) `∂∘δ = −δ∘∂_Y` | cycle `c`, lift `b`, `db = e` | `∂(δc) = [(0, e)]`, `δ(∂c) = [(0, −e)]` | true | none |
| 0.8(a) `fibre(u ⫽ n) ≅ (fibre u) ⫽ n` | components | left `(dx, nx − dx′, ux − dy, ux′ − ny + dy′)`; right `(dx, ux − dy, nx − dx′, ny − ux′ + dy″)`; equal under `y″ = −y′` | true | none |
| 0.8(c), `Frame.good_iff` | point frames below | reduces to `(fibre hs) ⫽ n` acyclic iff `n` bijective on every `Hⁱ` | true | none |
| 0.8(e), `pointFrame_good_iff` | `(ℤ, ℤ, id, id)`; `(ℚ, ℚ, id, id)`; `(ℚ, ℚ, r = 0, id)`; `(ℤ/ℓ, id, id)` | fibre of `hs` is `A → B → B`, maps `r`, `−(id − φ)`; cohomology `(0, 0, ℤ)`: not good; `(0, 0, ℚ)`: good; `(ℚ, ℚ, ℚ)`: good; `(0, 0, ℤ/ℓ)`: not good | four Checks true | none |
| 0.8(d) two out of three | class of objects with all `n` invertible | closed under kernels, cokernels, extensions; third `Hⁱ` is an extension of a kernel by a cokernel | true | none |
| 0.8(f)(i), `fibre_matches_of_shortExact` | `Q = A ⊕ T`; `A = Q, T = 0`; `A = 0, T = Q` | `κ = id_A`, `j∘k = id_T`: both acyclic; `id_Q` and `0 → 0`: both acyclic; same | true | none |
| 0.8(f)(ii), `fibre_matches_shift` | general | `H¹,²,³(fibre α) = ker H¹α, H¹(Z)/im, coker H¹γ`; `H⁰,¹,²(N)` the same | true, shift by one | none |
| 0.8(b), cup and connecting maps | two fibre `δ`s | each anticommutes with `∂`, `H(res)`, `H(hs ⫽ n)`, `H(π)` commute: sign `(−1)² = 1` | true; not in Lean | R01 |
| 1.1(j) boundary | `d₀ = 0 → ℤ`, `d′ = id_ℤ`, `d = ℤ → 0` | `∂b = [(0, 1)]`, `y = z = 1`, `δz = [(0, −1)]` | `−∂b = δz`, Check true | none |
| 1.1 Example | `Dᵥ = 0`; `Dᵥ = Lᵥ`, `inc = id` | `tot = C`; map onto with kernel `U` | true | none |
| 2.2(b) `δσ = pσδ` | `G_c`; end `∞`; `d/dT` on `ℤ_p[T]` | `δσ(T^i) = pi·T^(pi) = pσδ(T^i)`; `δ_∞(t⁻¹) = t⁻¹ = ι_∞(δT)`; `δσT = pT^(p−1) ≠ p` | Checks true | none |
| 2.2(h), `EulerLift.exists_indEtale` | `B = 0`; strict henselisation of `k[T, T⁻¹]` at `T = 1` | `T = 0` is an Euler lift (zero ring: `p` regular, complete, `0` a unit `p`-basis); the henselisation is local of dimension 1, so not of finite type | true; Check true | none |
| 2.2(h) completion step | `p·x = 0`, `x = (x_m)` | `p·x̃_m ∈ p^m T∞` gives `x̃_m ∈ p^(m−1) T∞`, `x_(m−1) = 0` | `p` regular | none |
| 2.3(a) `liftP` | split `Q = M ⊕ A` | `liftP_n(a) = (0, pⁿa)`; reduction from `n + 1` is `p·liftP_n(a)` | true | none |
| 2.3(c) square | laws (L4)–(L7) | `∇(Dx − Pσx) = ∇(Dx) − Vσ(∇(Dx))` | `right∘top = bot∘left` | none |
| 2.4(d) | `F = 0, G = ℤ, H = ℤ/p`; `n = 0` | hypothesis holds, `p²w = p` has no solution; `w = y, x = 0` | `p` injective on `H` needed; true | none |
| 2.4(e) | `n = 0`; `A = 0` | `0 → A → A → 0 → 0 → 0`; `0 → 0 → M̄ → M̄² → M̄ → 0` | consistent | none |
| 3.5 Checks | `Γ(U, ℤ) ⊕ ℤ`; constant `ℤ/p` on `Spec 𝔽_p` | `(0, 1)` maps to the zero section; chart `Spec(𝔽_p × 𝔽_p)`: sheaf `(ℤ/p)²`, presheaf `ℤ/p` | both not valid, as stated | none |
| 3.6(b)(i) | `j = 0`, `g = 1`; `j > 0` | `(1, (1, 1))` nonzero in `H⁰`; for `j > 0` coefficients vanish at `k ≤ 0` and at `k ≥ 0` | `j > 0` needed | none |
| 3.6(b)(iii) | `j = 0`; `n = 1, j = 1` | `Slot = 0` and `δ = 0`; `Slot = k^I`, difference of constants | consistent | none |
| 3.6(b)(v) rule | `p = 2, n = 1, j = 2, P = −T, D = 0` | rule: `l − 2l′ = 1` at `(1, 0)`, `(−1, −1)`: `h(x) = (a(x₋₁), 0, a(x₀))`; direct: exponents `−1, 1, 3` | equal; `φ_W` variant differs off `𝔽_4` | none |
| 3.6(d) WinCmp | `I = ∅` | square's complex `0`; holds iff `X` acyclic | true | none |
| 3.7(f) constant | `(a, b) = (0, 1)`, `n = 1`; `(0, 0)` | `C = 4`: `⌊j/2⌋ ≥ 2 ≥ bn`; `C = 1`: `j = 1`, bottom depth `0`; `C = 0`: `j = 0` | `2b` and `+2` both used; the library's instance has `a + 2*b + 2` | none |
| 3.7 degrees | `T, M, B` in degree 1 | `fibre α` in degrees 1, 2, 3; `N` in 0, 1, 2 | shift by one | none |

Lean signatures: `Frame`, `Frame.weil`, `Frame.hs`, `Frame.Good`, `Frame.Hom`, `pointFrame`, `Matches`, `IsUnitPBasis`, `IsReduction`, `IsCoordBase`, `EulerLift` and the six theorems agree with their README statements; each carries its binders in its own signature (no `variable` block is used), and `EulerLift` has the same generality as 2.2(b) with `δ_S` as data, as the README says.

## Verified sound

- **Elaboration.** `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean` from the content checkout: six warnings, all `declaration uses sorry`; no error, no `set_option`, no `lemma`, no sorried data.
- **Padding.** Each of the six theorems tried with `rfl`, `simp`, `infer_instance`, `simp_all` and `constructor <;> simp` on a copy: none closes. None restates a definition or mirrors a Check.
- **Headlines.** From the Summary: the comparison (3.7(e), (g)), the local resolution (2.4(e)), the window (3.6(b)): named in the docstring as not statable, and the reasons hold after C02; Frames: criterion and two out of three stated, the cup clause absent (R01).
- **Library names.** 35 Mathlib and Tau Ceti names of the README resolved by `#check` in a copy; 9 more read in the pinned sources: `LaurentSeries` and `PadicInt` in Mathlib, and `CochainComplex.mappingCocone.prodModel`, `…prodModelIsoMappingCocone`, `…liftCycles_homologyπ_shiftMap_triangle_mor₃`, `TauCeti.DisplayFrame.ofFrobeniusLift` with `isPFrame_ofFrobeniusLift`, `TauCeti.StrictHenselization.indEtale` with `algebra` (`TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/ProdModel.lean`, `…/MappingCocone/ShortExact.lean`, `TauCeti/RingTheory/DisplayFrame/FrobeniusLift.lean`, `TauCeti/RingTheory/StrictHenselization/IndEtale.lean`). The 17 names the README gives as this roadmap's own are all declared in the file.
- **Sources, the sample (all eight sections).** All 51 cited files of OAI26lib are at commit 25d68c0, and the 261 declaration names the eight sections cite are declared in the files cited for them (260 by search, `nab_d₁` by reading). Read against the README: `Frame`, `W`, `hs`, `Good`, `cupMod`, `cup` (SelmerComplexes/Frame.lean); the fibre's differential and `δ_cl` with `y ↦ (0, −y)` (Geo/Cx/Fiber.lean); `good_point` with exactly the three hypotheses of 1.1(d) (FrameSingle.lean); `boundary` with `−∂b = δz` (Low.lean); `Probe`, `CoordBase`, `EulerLift`, `exists_of_lift` (Probe.lean, EulerLift.lean); `TailSide` field by field and `Tail` (Tail.lean); `Slot.Rule` and `WinCmp` (DworkTrace/WinCmp.lean); `rule`, `concentrated` (needs `0 < j`), `existsWindow`, `window_Φ` (ModuleWindow.lean); the class `Comparison` with the quantifier order of 3.7(e) (OAI26lib line 27–37); the instance with `a + 2*b + 2` and its five class arguments (Comparison.lean); the closed term (Assembly/BirchSwinnertonDyer.lean). OAI26TCD: §1.1, p. 2 (line 50); §13.2, p. 63 (line 3135); Definition 13.6, p. 65 (line 3215); §13.3.1, pp. 68–69 (lines 3399, 3433); §13.4, pp. 69–70 (lines 3447, 3467); reference [39], p. 77 (line 3845); printed page numbers read from the running heads. Stacks, Definition 13.9.1 (Stacks line 1442).
- **Duplication.** Searched main and the open heads for Euler lifts, syntomic windows and presheaves on charts: no other owner. SelmerIwasawaCohomology §2.21 and ArithmeticGaloisDuality §D7.7 are Selmer complexes of Galois cochains and are cited as comparisons; the étale lifting of HabiroRings §0.2 is cited, not restated (NeronModelsAndSemistableAbelianVarietiesPartII §1.9 states the same lifting, as the README says). What the libraries have of 0.8(a) is cited.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, RankGapsOnThickCrosses, PrismaticCohomologyPartIII, PurityForFlatCohomology, SchemeAndStackFoundations; nothing shared (the étale sheaf `A_s` is DivisorClassesOnSurfacesOverFiniteFieldsPartIII's, Godement cochains and integral direct images are SchemeAndStackFoundations', the theorem of Kato and Trihan is DivisorClassesOnSurfacesOverFiniteFields', the key formula over perfect schemes is PurityForFlatCohomology's, the syntomic complexes of PrismaticCohomologyPartIII are prismatic and another object; all cited or compared).
- Downstream use: 3.7(e), 9 clauses: `p`, `G` and the ends → NeronModelsAndHeights §1.1(a); dual pair → AbelianDualityAndLifting §1.1(b); `U` → AbelianDualityAndLiftingPartII §1.2(c); model over `GW` → AbelianDualityAndLiftingPartII §3.5(e) with CrystalsAndSyntomicWindows §1.1(c); package, `P`, `V` → CrystalsAndSyntomicWindowsPartIV §3.4(e); coefficients in `ℤ_p` → CrystalsAndSyntomicWindows §1.1(d) (C01); condition and its frame → 1.1(g), (h); `Tail` → 3.7(a) with 2.3, 3.6; WinCmp → 3.6(d) with 2.3(b).
- Downstream use: 2.4(e), 6 clauses: Euler lift → 2.2(b); strictly henselian → `TauCeti.IsStrictlyHenselianLocalRing`; (Cart), Artin–Schreier, (RV) → their homes; dual pair → AbelianDualityAndLifting §1.1(b); `Q̄`, `liftP`, `d̄`, `θ̄` → 2.3(a), (c); `∇̄`, `bot̄` → 2.3(c).
- Downstream use: frames with their cup product (FunctionFieldLeadingTerms, AbelianDualityOnTori), 4 clauses: frame, goodness → 0.8(b), `Frame`, `Frame.Good`; criterion → `Frame.good_iff`; short exact sequences → `Frame.good_two_out_of_three`; cup and its sign → 0.8(b), no Lean statement (R01).
- Filed text: 7 sections compared, with the Scope, statuses, Conventions and the two closing paragraphs of §7 (board issue 45406); departures: none. §4(e) is carried with "which for `n > 0` is not the identity", the correction C02 of the second design review, which is right (`point̄∘liftP = p⁰`); citations that follow their text: "DIV-III §2(a)–(c)" is DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a)–(c), "PurityForFlatCohomology Layer 2" is its §2.1, the Godement complexes are SchemeAndStackFoundations'. The Summary opens with the filed end goal.
- `metadata.toml`: `topic = "math.AG"`, `core = true`, as the subject requires. No machine path in the five files.

Source independence: 17 passages compared with 3 sources, none copied (closest: two sentences of 3.7, N04); largest share OAI26lib, 8 of 15 locators; contents compared with OAI26lib's folder listing: independent (Layer 0 has no counterpart there, one folder spans 2.2 to 3.7, and the order of the sections is forced by their *Needs:* lines).

Research link: 3.7 is the step that the formal proof of the Birch and Swinnerton-Dyer formula over function fields (OpenAI, 2026) uses in place of the syntomic comparison of Kato and Trihan (2003), which gives the rank and leading-coefficient formulas when one primary part of Ш is finite; README 3.7, OAI26lib Comparison.lean and OAI26TCD §1.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (read at commit 25d68c0, not refereed), which carries every headline. Field: arithmetic geometry. The general forms 0.8(c), 2.2(h), 3.7(g) have routes written from Mathlib and the suppliers. Layer 0 elaborates at the pins.

## Not verifiable

- KT03 (Invent. Math. 153): paywalled and settled as uncertified; its page 541 is taken from OAI26TCD, §1.1, which I read.
- OAI26lib was read as text; nothing of it was built, so "Lean accepts the closed term" rests on the repository's own account, as the README says.
- Seven Tau Ceti declarations sit in four modules with no object file in this checkout; I read them in the pinned sources instead of elaborating them.
- The family suppliers have no text on main or in an open pull request; their citations are resolved against the accepted designs on the board, which the packages of those roadmaps may still change.
- Automatic checks set aside as false positives: seven "citation found nowhere" leads (the family roadmaps are board designs) and three "Lean name found nowhere" leads (`Frame.good_iff`, `Frame.good_two_out_of_three`, `EulerLift.exists_indEtale` are this file's own declarations).

## Source issues

- none

## For the human reviewers

- Licence: `Frame` and `EulerLift` in `packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean` have the field names and order of `Sel.Frame` (SelmerComplexes/Frame.lean) and `EulerLift` (SyntomicCohomology/EulerLift.lean) of github.com/openai/math, Apache-2.0 by its `lean/LICENSE`.
- Order: six family suppliers and the section on Lang's theorem planned for ReductiveGroupsPartII exist only as accepted designs on the board; this package cannot be ported before they have text (C03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bd815861569315fff03b1967d2c63ceaf8ed4052", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
