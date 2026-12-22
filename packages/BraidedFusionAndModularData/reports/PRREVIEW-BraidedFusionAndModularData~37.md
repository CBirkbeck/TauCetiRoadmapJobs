# Review of BraidedFusionAndModularData (pull request #7707 at e5ff183)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 110 changed lines since `75ec326`. I checked the new §1.3, its three `Suggested.lean` statements, the two edited lines in the supplier contracts and references, and the description. No finding: the isomorphism `Inv(C) ≅ Aut_⊗(id_C)` for a nondegenerate braided fusion category is [DGNO] Lemma 3.31(iii) as stated, the route through factorizability is correct (signs and half-braiding direction included), the pivotal-structure deductions hold, and the Lean statements say what the README says. Three small corrections and one format note, none blocking: the Summary does not mention §1.3, four new targets lack locators that EGNO and DGNO supply, and the description omits one textual conflict. Nothing is left for a human to decide.

## C01 — The Summary's guide to the layers does not mention §1.3

The opening says "Layers 0 and the pivot-free part of 1.2 work over any algebraically closed field `k` of characteristic zero" and "Layers 0–1 build centralizers and S-data" (lines 9–10, 18–19). §1.3 is a third pivot-free part over general `k`, and it is about invertible objects and pivotal structures, not S-data. Someone who reads only the Summary will not learn that the roadmap now owns `Inv(C) ≅ Aut_⊗(id_C)` or the uniqueness and sphericality of pivotal structures. One clause would fix this, for example "§1.3 identifies the invertible objects of a nondegenerate braided fusion category with the tensor automorphisms of its identity functor and deduces when its pivotal structure is unique and spherical".

## C02 — Four targets of §1.3 carry no locator, although EGNO and DGNO state them

Only the nondegenerate isomorphism has a locator ([DGNO] Lemma 3.31(iii), printed p. 28, checked). The others can be cited too, so a reader need not rebuild them:
- half-braidings on the unit (line 115): [EGNO] Exercise 9.2.5, p. 279. It says the invertible subobjects of `I(𝟙)` in `Z(C)` form a group isomorphic to `Aut_⊗(id_C)`.
- the perfect pairing with `U(C)` (line 133): [DGNO] the paragraph after Lemma 3.31 with pairing (47), p. 28, or [EGNO] (8.96), p. 249.
- the torsor of pivotal structures (line 136): [EGNO] Exercise 4.7.16, p. 75.
- "`s_j = id` implies spherical" (line 144): [EGNO] Corollary 7.21.8 and the argument of Corollary 7.21.10, pp. 180–181. The other direction is PivotalSpherical §6.7.

The double-braiding paragraph (line 120) is [DGNO] Lemma 3.31(i)–(ii); writing "Lemma 3.31" there as well would cover it.

## C03 — The description names textual conflicts with #6418 and #6845 but not the one with #6773

A trial merge of this head with the head of #6773 conflicts in `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` (the merges with #6418, in both files, and with #6845, in the README, conflict as the description says). The generated merge-order block lists #6773 only under "Also changed by". Add a sentence such as "It also conflicts with #6773 at the end of `Suggested.lean`; whichever merges second is rebased onto the first."

## N01 — The module docstring of `Suggested.lean` still describes two blocks

Lines 14–15 say that "The numerical block over ℂ and the GeneralField block over k" state the README. The new `Invertible` block for §1.3 is not mentioned. A clause such as "and the `Invertible` block states §1.3 without a pivotal structure" would fix it.

## Verified sound

The previous report on this folder reviewed the §3.4 of another pull request (#6762), which is not in this head and not on `main`. Its findings (R01, R02, C01–C04, N01–N02) concern text this head does not contain, so none applies here.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.3 half-braidings on 𝟙: `Aut_⊗(id_C) ↪ Inv(Z(C))`, image = kernel of forgetting | `Vec_k`; `Vec(C₂)` (toric centre) | 1 → 1 → 1; `\|Aut\| = 2`, `\|Inv Z\| = 4`, `\|Inv C\| = 2`: 2·2 = 4, kernel 2 = image 2 | true; EGNO Ex. 9.2.5 | C02 |
| 1.3 α(Y) monoidal, homomorphism, kernel = transparent invertibles | semion; symmetric `Rep(C₂)`; hexagon | semion: α(s)_s = −1, kernel 1; `Rep(C₂)`: kernel = Inv (order 2); hexagon gives α_{X⊗W} = α_X ⊗ α_W | true; DGNO L3.31(i)(ii) | none |
| 1.3 α iso if `C′ ≃ Vec` | semion; toric code; Fibonacci | 2 = 2; 4 = 4 (`U` = group of simples); 1 = 1 | true; DGNO L3.31(iii), p. 28 | none |
| 1.3 surjectivity route, `a = α(Z)⁻¹ = α(Y)` | general, Mathlib direction `X ⊗ U ≅ U ⊗ X` | `e = β_{Y⊗Z,X} ∘ ((Y⊗Z) ◁ α(Z)_X⁻¹)`; via `Y⊗Z ≅ 𝟙`: `λ ≫ α(Z)⁻¹ ≫ ρ⁻¹`; α(Y)α(Z) = α(𝟙) | true; signs consistent with 0.2 | none |
| 1.3 perfect pairing `Inv(C) × U(C) → kˣ` | semion | `Inv = U = C₂`, ⟨s, odd⟩ = −1, nondegenerate; needs `U` abelian (braided) | true; DGNO (47) | C02 |
| 1.3 `\|Inv(C)\|` pivotal structures (nondegenerate, if one exists) | Ising; Fibonacci; semion | 2 (d_σ = ±√2); 1; 2 (d_s = ±1) | true | none |
| 1.3 `s_j` on simple = ratio of dimensions; spherical iff `s_j = id` | PivotalSpherical §6.7 formula; `Vec(C₃)`, χ(g) = ω | `s_j(L) = tr(j_L)/tr(j_{Lᘁ}) = d_L/d_R`, using `j_{Lᘁ} = ((j_L)ᘁ)⁻¹`; `Vec(C₃)`: ratio χ⁻² = ω ≠ 1, not spherical | true | C02 |
| 1.3 `Aut_⊗` trivial ⇒ ≤ 1 pivotal, spherical | Fibonacci; Yang–Lee | d_τ = φ; d = (1−√5)/2 ≈ −0.618, d² = 1 + d (0.382 = 0.382) | true | none |
| `exists_doubleBraiding_eq` | `Vec_k`; `Rep(C₂)` (fails hC) | a = id, Y = Z = 𝟙: id = 𝟙 ◁ id; `Rep(C₂)`: sign character a, every double braiding trivial, so no Y: hC needed | true; binders all present | none |
| `subsingleton_pivotalCategory` | class at pin; Ising (fails hinv) | `PivotalCategory` = `pivotalIso` + Prop field, `RigidCategory` a parameter (Pivotal/Basic.lean); Ising has ψ and 2 structures | true; not vacuous | none |
| `sphericalCategory_of_center` | Fibonacci; `Vec(C₃)` (fails hinv) | `Inv Z(Fib)` = 1 ⇒ spherical; `Inv Z(Vec C₃)` order 9, and χ = ω gives a non-spherical structure | true | none |
| Checks of 1.3 | Yang–Lee, Fib, Ising, `Rep(C₂)`, `Vec_k` | U = 1, 1; d_σ² = 1 + d_ψ = 2, d_ψ = 1 in both; `\|Inv\| = \|Z(C₂)\| = 2`, α = 1; 1, 1 | all true; third Check discriminates | none |
| 1.2 (cited by 1.3) | semion | `FPdim(C ⊠ C^rev) = 2·2 = 4 = FPdim Z(C)` | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | PivotalSpherical §6.1 | yes, on main | yes: `doubleDualTrace`, unit on simples, product = leftDim·rightDim | |
| §1.3 | PivotalSpherical §6.7 | yes, on main | yes: `radfordIso C`, `j ≫ jᘁᘁ ≫ R⁻¹` monoidal, trace characterization on simples | converse derived in 1.3 |
| §1.3 | PivotalSpherical §10.1 | yes, on main | yes: braided spherical semisimple with scalar simples ⇒ ribbon | |
| §1.3 | FiniteTensorAndExactModuleCategories §0.4 | yes, on main | yes: simples of `C ⊠ D` are `S_i ⊠ T_j` | |
| §1.3 | this roadmap §§0.1–0.2, 1.2 | yes | yes: transparent simple classes, central functor, factorizability | |

- Source locators checked: 7 (DGNO Lemma 3.31 and the pairing (47), p. 28; EGNO Lemma 8.22.9, (8.96), p. 249; Ex. 4.7.16, p. 75; Ex. 9.2.5, p. 279; Cor. 7.21.8, 7.21.10, pp. 180–181).
- Library declarations opened at the pins: `TauCeti.PivotalCategory` (Monoidal/Pivotal/Basic.lean), `PivotalCategory.instTorsor` (Pivotal/Torsor.lean), `TauCeti.monoidalAutCharacterEquiv` (Grading/Classification.lean), `TauCeti.universalGradingGroup` (Grading/Universal.lean), `TauCeti.SphericalCategory` (Pivotal/Spherical.lean, a `Prop` class), `IsFiniteSemisimpleCategory`, Mathlib `HalfBraiding` and the monoidal structure on `𝟭 C`.
- Cross-roadmap citations resolved: the 5 rows above. In the overlap search, only #6418's §4.6 (pseudo-unitary case, S-matrix formula) and the Check in ModularCategoryCongruenceAndGalois §6.4 at #7706 touch the same objects.
- Elaboration: `lake env lean` of `Suggested.lean` exit 0, 18 `sorry` warnings and nothing else. I compared the elaborated types of the three new theorems with the README and found every binder present. One-tactic probe (`infer_instance`, `simp`, `rfl`, `trivial`): none closes any of the three.
- Dependency check: `depcheck: 74 roadmaps, 262 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`. Full gate: every key 0, `OK`. Supplier-gap check: no gap.
- Changes outside the folder: none. `metadata.toml` has `core = true`. No hidden characters in the added lines.
- Downstream use: `Inv(C) ≅ Aut_⊗(id_C)` for nondegenerate braided fusion `C` over algebraically closed `k` of characteristic 0, 6 clauses: field → Mathlib `IsAlgClosed`, `CharZero`; fusion → `IsFiniteSemisimpleCategory`, `Simple (𝟙_ C)`, `Finite (SimpleClasses C)`, `RigidCategory`, `Linear k C`; nondegenerate → hC via §0.1; monoidal automorphism → `NatTrans.IsMonoidal` on Mathlib's `(𝟭 C).Monoidal`; invertible → `Y ⊗ Z ≅ 𝟙`; factorization → §1.2 with FiniteTensorAndExactModuleCategories §0.4.
- Overlap check: read PivotalSpherical (main and #7706), BraidedFusionAndModularData at #6418, ModularCategoryCongruenceAndGalois (#7706), QuantumGroupModularData, ConcreteFusionCategories. The Radford isomorphism is owned by PivotalSpherical §6.7 and the pivotal torsor by Tau Ceti; §1.3 cites both. The pseudo-unitary isomorphism with its S-matrix formula is #6418's proposed §4.6 of this same roadmap, which the description says can cite §1.3. Nothing else is shared.
- Filed text: none found.

Source independence: changed passages only; 8 passages (the standing paragraph, the four bold paragraphs of 1.3, the `s_j` paragraph, the Checks, the Lean docstrings) compared with 2 sources (DGNO §3.3.4, EGNO §§4.7, 7.21, 8.22, 9.2). None is shared beyond formulas, and the surjectivity route (through factorizability) is not the sources' route (through grading duality). Largest share of the README's locators: EGNO. Contents not compared, since no layer is added, removed or reordered.

Research link: §1.3 is the duality between invertible objects and the universal grading of a nondegenerate braided fusion category, from Drinfeld–Gelaki–Nikshych–Ostrik (2010) Lemma 3.31 and EGNO (2015) Lemma 8.22.9. It is used in the structure theory of braided fusion categories (DGNO §3.3) and, with the Radford isomorphism of ENO, for pivotal structures of Galois-conjugate categories such as Yang–Lee. This rests on the README and DGNO §3.3.

Scope: mainstream mathematics — §1.3's headline is Lemma 3.31(iii) of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue checked in the Crossref record), also Lemma 8.22.9 of Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015), where the pivotal deductions' inputs also appear. No cited author matches the pull request's author.

## Not verifiable

- nothing

## Source issues

- **Misprint** in DGNO at the proof of Lemma 3.31, printed p. 28: the source says "Lemma 3.27" gives `(C_pt)′ = C_ad`; it should be Corollary 3.27, its second statement; affects nothing.
- **Misprint** in EGNO at the proof of Lemma 8.22.9, printed p. 249: the source says "Lemma 8.22.8" gives `(C_pt)′ = C_ad`; it should be Corollary 8.22.8; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
