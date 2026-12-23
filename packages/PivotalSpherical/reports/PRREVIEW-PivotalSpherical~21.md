# Review of PivotalSpherical (pull request #8038 at 51785dd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 229 changed lines since `d6212b7`. Checked: the two new sections 9.2 and 11.7 with their Checks, their six Lean declarations, the changed docstring line, the new supplier contracts, the Scope bullet and the references. The indicator formula of 11.7 holds with the exponent `+n` for Tau Ceti's half-braidings, twist and rotation: computed on twisted `Vec(ℤ/3)` from `TauCeti.pivotalRotate` and the pinned twist formula of the centre, which give `ν₃(δ_1) = ζ₉³` on both sides. The statements of 9.2 hold, and no finding remains. There are five small corrections, none blocking: the Lean form of "duals from tensor powers" is narrower than 9.2, the changed docstring line is out of date about the pin, the overview and the Dependencies paragraphs do not mention the new sections, and two concern untouched text. The proof of the source theorem behind 11.7 has an error, recorded under Source issues; it does not affect the roadmap, which gives its own derivation. Nothing is left for a human beyond the final approval.

## C01 — The Lean form of "duals from tensor powers" assumes finitely many simple classes in `C`; 9.2 assumes them only in ⟨X⟩

9.2 says "Suppose that ⟨X⟩ has finitely many simple classes, as it does when C is fusion" (README line 633). `tensorGenerated_iff_tensorPow` (Suggested.lean line 249) instead takes `[Finite (SimpleClasses C)]`. So proving the Lean target does not give the case that the README states and that CategoricalOperatorAlgebras CA2e uses: a category with infinitely many simple objects in which only finitely many occur in words in X. An example is `Vec_ℤ` with `X = δ_0`, where ⟨X⟩ = `Vec` has one simple class but the instance fails. The README's generality can be written at the pin: with `(hX : {T : SimpleClasses C | tensorGenerated X T.repr}.Finite)` in place of the instance, the statement elaborates against the pinned libraries. Alternatively, 9.2 could say that the Lean form is the fusion case.

## C02 — The changed docstring line says the induction adjunctions and the averaging identity do not exist at the pin, but they do

Line 40 of Suggested.lean lists "the two adjunctions of the induction functor `C ⥤ Center C` and the averaging identity" under "Not stated here, because the carrier is a construction that does not exist at the pin". The pinned Tau Ceti has `CategoryTheory.Center.forgetInductionAdjunction` (`Monoidal/Center/Induction/Adjunction.lean`), `CategoryTheory.Center.inductionForgetAdjunction`, and the averaging identity `CategoryTheory.Center.forgetInductionAdjunction_unit_app_comp_inductionForgetAdjunction_counit_app_f` (`Induction/LeftAdjunction.lean`). The README's new contract bullet "Induction to the centre (Layer 11)" says the adjunctions are "consumed, not rebuilt", yet 11.1 and 11.2 still read as open targets. The docstring line could say that these are realised at the pin and so are not restated. By the record rule, 11.1 and 11.2 would also each get an `*In Tau Ceti:*` line naming them after the statement.

## C03 — The overview, the consumer list and the Dependencies of Layers 9 and 11 do not mention 9.2 and 11.7

- **Overview.** The guide says "Layers 8 and 9 treat `Vec^ω_G`" and names Layer 11 only for the centre theorem.
- **Scope.** The "Owned here" bullet reads "Everything in the Summary, including … (9.2) … (11.7)", but the Summary mentions neither section.
- **Downstream consumers.** The list omits CategoricalOperatorAlgebras, whose CA2e needs §9.2.
- **Layer 9 Dependencies.** They still read "Layer 8; supplier contracts of Layer 9", but 9.2 needs 3.3, 3.4 and the new full-monoidal-subcategory contracts.
- **Layer 11 Dependencies.** They read "Layers 3, 6 and 10; supplier contracts of Layer 10", but 11.7 also uses the Layer 7 contract `TauCeti.frobeniusSchurIndicator` and the new induction contracts.

One clause in each place would bring them up to date.

## C04 — Untouched text: README, Exact supplier contracts, "Traces and spherical structures" (line 1002): `TauCeti.leftDim_ne_zero_of_simple` does not exist at the pin

The pinned nondegeneracy lemma is `TauCeti.leftDim_ne_zero_of_surjective` (`Monoidal/Pivotal/Nondegenerate.lean`). A separate pull request would replace the name.

## C05 — Untouched text: Suggested.lean Layer 6 (lines 123–188) and README 6.1–6.2 restate what the pin has

The pin has `TauCeti.doubleDualTrace`, `TauCeti.squaredNorm` and `TauCeti.normGlobalDim` (`Monoidal/Pivotal/SquaredNorm.lean`). Their bodies are the same as those of the file's `doubleDualTrace`, `squaredNorm` and `normGlobalDim`. The pin also proves `TauCeti.squaredNorm_congr` (under the weaker hypothesis of surjectivity), `TauCeti.squaredNorm_pivotalIsoApp` and `TauCeti.normGlobalDim_eq_globalDim`, which the file states with `sorry`. By the record rule, a separate pull request would keep 6.1–6.2 as they are, add `*In Tau Ceti:*` lines, and remove the restatements from Suggested.lean.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.7 `dim C·ν_n(V) = Tr(θ_{IV}ⁿ)` | `Vec^ω(ℤ/3)`, ω of Layer 8, `V = δ_1`, `n = 3` | LHS: rotation scalar `ω(2,1,2)⁻¹·ω(1,1,1) = ζ₉³`, times 3. RHS: `β(1)³` summed over `β(1) ∈ {ζ₉,ζ₉⁴,ζ₉⁷}` gives `3ζ₉³`; `−n` would give `3ζ₉⁶` | true, sign `+n` | none |
| 11.7 twist of `(δ_g, β)` | pinned `balancedOfBraidedPivotal_twist_inv_app_f` | `θ⁻¹ = χ(g)⁻¹·ω(g,g⁻¹,g)⁻¹·β(g⁻¹)`, and `β(g⁻¹) = ω(g,g⁻¹,g)/β(g)`, so `θ = χ(g)β(g)` | matches the Check | none |
| 11.7 recursion for β | Mathlib `HalfBraiding.monoidal` | `β(hl) = β(h)β(l)ω(h,g,l)/(ω(g,h,l)ω(h,l,g))`; for ℤ/3, `β(2) = β(1)²` and `1 = β(1)³ζ₉⁻³` | true | none |
| 11.7 Check ℤ/2 | trivial and nontrivial ω | twists `±1` give `ν₂ = 1`; twists `±i` give `ν₂ = −1`; `θ⁻²` gives the same values | true; does not detect the sign | none |
| 11.7 Check Fibonacci | `n = 1,…,5` | `ν₁: −φ²+φ² = 0`; `ν₂ = ν₃ = 1`; `ν₄ = 0`; `ν₅ = (3φ+1)/(1+φ²) = φ`; `Hom(𝟙,τ⁵)` has dimension 3, eigenvalues `1, ζ₅^{±1}`, sum `φ` | true | none |
| 11.7 `n = 1, V = 𝟙` | `Vec(C₂)`, Fibonacci | twist-weighted dimension sums `1+1 = 2` and `1+φ²`, each equal to `dim C` | true | none |
| 11.7 `ν_n = dim V` when `N∣n`; inverse rotation | Fibonacci `n = 5`; ℤ/3 | `Tr(𝟙_{IV}) = dim C·d_V`, giving `φ`; `Tr(E⁻¹) = ζ₉⁻³ = (1/3)∑β⁻³ ≠ ν₃` | true | none |
| 11.7 derivation, step 1 | `Vec_G`, two simples over `δ_e` with `ψ₁ ≠ ψ₂`, `g = E₁₂` and `g = diag(a,b)` | `Tr(av(g))`: `0 = |G|·0`; and `|G|(a+b)` | true | none |
| 11.7 derivation, step 2 | triangle identities | `η_{IV}≫I(p) = 𝟙` and `I(q)≫ε_{IV} = 𝟙`, so `av(p≫q) = 𝟙`; naturality of ε gives `h = av(p≫q≫Fh)` | true | none |
| 11.7 conventions vs NS07 | NS07 §2, p. 5 | left centre `V⊗(–)→(–)⊗V` = Mathlib `HalfBraiding.β`; NS07's `u` (with `c⁻¹_{V,V∨∨}`) = pinned `drinfeldIso` (with `β_{V,Vᘁ}`), using `c_{V,𝟙} = id` and the hexagon | same conventions | none |
| 11.7 Lean signature | `#check` | CharZero, IsAlgClosed, Pivotal, Spherical, Fintype present; `n : ℕ+` | matches README | none |
| 9.2 `isLeast_tensorGenerated` | membership and minimality | `X ≅ X⊗𝟙`; `W⊗W'` ≅ the concatenated word; `Wᘁ` = reversed product with `Sᘁᘁ ≅ S`; monos split; subobject closure gives repleteness and `P 0` | true | none |
| 9.2 simple objects | `Rep(S₃)` with `X = V`; `X = 0` | `V⊗V ⊇ ε`; words in 0 are `≅ 𝟙` or `0`, so only `𝟙` | true | none |
| 9.2 tensor powers | `Vec(ℤ/4)`; `Vec_ℤ`; ⟨0⟩ | `δ_1ᘁ = δ_3 = δ_1^{⊗3}`; `δ_{−1} ∈ ⟨δ_1⟩` but in no `δ_1^{⊗n}`; `𝟙` via `n = 0` | true; finiteness needed | C01 |
| 9.2 Lean vs README generality | `C = Vec_ℤ`, `X = δ_0` | ⟨X⟩ finite (1 class), `SimpleClasses C` infinite | Lean narrower | C01 |
| 9.2 functoriality | inclusion `Vec(ℤ/2) ⊂ Vec(ℤ/4)` | `⟨δ_1⟩ = Vec(ℤ/2) ≌ ⟨δ_2⟩` (support `{0,2}`) | true | none |
| 9.2 adjoint comparison | `Vec(C₂)`; `Rep(S₃)` | `A = 2δ_e`, ⟨A⟩ = `Vec`; `A ⊇ 𝟙, ε, V`, ⟨A⟩ = `Rep(S₃)` (`U = 1`) | true | none |
| docstring line 40 | `#check` at the pin | both adjunctions and the averaging identity elaborate | out of date | C02 |
| README line 1002 (untouched) | grep at the pin | no such name; `leftDim_ne_zero_of_surjective` exists | missing | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | CategoricalOperatorAlgebras CA2e | yes, this pull request | yes: unitary structure on ⟨X⟩ | prose pointer, not a need |
| 9.2 | BraidedFusionAndModularData §0.1 | yes, main | yes: centralizers of full fusion subcategories | prose pointer |
| 11.7 | ModularCategoryCongruenceAndGalois §0.3 | yes, main | yes: `E_(m,l)` on `Hom_C(X,Vᵐ)`, modular action, FS exponent | prose pointer |

- Downstream use: 11.7, 7 clauses: spherical fusion C over algebraically closed char-0 k → Tau Ceti instance classes; I → `CategoryTheory.Center.induction`; θ → `TauCeti.balancedOfBraidedPivotal (Center C)` with `Center.pivotalCategory` and Mathlib `braidedCategoryCenter`; ν_n → `TauCeti.frobeniusSchurIndicator`; Tr → `TauCeti.leftTrace` and `Center.leftTrace_f`; dim C ≠ 0 → `TauCeti.globalDim`, `TauCeti.globalDim_ne_zero`; decomposition of I V → 11.3 and `Center.forgetInductionAdjunction`.
- Downstream use: 9.2 duals from tensor powers as consumed by CategoricalOperatorAlgebras CA2e, 4 clauses: ⟨X⟩ → `tensorGenerated`; tensor powers → `TauCeti.tensorPow`; finiteness of ⟨X⟩ → README 9.2 (in Lean, only finiteness of C: C01); `Hom(𝟙, S^{⊗N}) ≠ 0` → [EGNO] Lemma 4.11.3 inside 9.2.
- Source locators checked against the text: 10. NS07 §2 pp. 3–7, twist `u⁻¹j` p. 5, Lemma 3.1 p. 8, Lemma 3.2 p. 9, Theorem 4.1 and Remark 4.3 p. 10 (markers = printed pages); NS Definition 3.1 p. 8; EGNO Definition 4.11.1, Lemma 4.11.3 and Corollary 4.11.4, p. 80 (marker 97). The venue of NS07 was confirmed with Crossref.
- Library declarations opened at the pins: `pivotalRotate`, `frobeniusSchurRotate`, `frobeniusSchurEnd`, `frobeniusSchurIndicator` (`Pivotal/FrobeniusSchur/Basic.lean`); `tensorPow`, `tensorPowSuccIso`, `tensorPowAddIso`; `balancedOfBraidedPivotal`, `drinfeldIso`, `drinfeldIso_hom_f`; `Center.pivotalCategory`, `Center.leftTrace_f`, `balancedOfBraidedPivotal_twist_inv_app_f`; `Center.induction`, both adjunctions and the averaging identity; `globalDim`, `globalDim_ne_zero`; `nonempty_iso_rightDual_rightDual`; `SimpleClasses.IsAdjoint`; `exactPairingFullSubcategory`, `monoidalLift`, `Functor.IsPivotal`; `IsTensorGenerator`; Mathlib `HalfBraiding`, `Center.braiding`, `ObjectProperty.IsMonoidal`.
- Seeded sample: 9.2 and 11.7 were checked in full. The other thirteen sampled targets lie in text the change neither alters nor affects.
- Record: no layer, heading or declaration of the merge base is removed or retitled; two sections and six declarations are added. The fingerprint report finds no changed unit.
- Automatic checks: all passed. Dependency check: `depcheck: 84 roadmaps, 333 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else. `#check` of the new declarations shows every binder present, although the signature report says some look dropped.
- Changes outside the folder: only CategoricalOperatorAlgebras, the pull request's own. The description's statements on PivotalSpherical match the head.
- Filed text: none found.

Overlap check: read OcneanuRigidity (main, #6785 head), BraidedFusionAndModularData (main, #6418, #6762, #7707 heads), PresentationsOfMonoidalCategories (main, #7890 head), ModularCategoryCongruenceAndGalois (main) and TensorEndomorphismLocalizations (#6764 head). I also searched every README for EGNO §4.11 and for indicator–twist formulas. One object is shared: the generated fusion subcategory and its positive-power generation, also constructed in TensorEndomorphismLocalizations §0.2. Its owner is PivotalSpherical 9.2, on main and earlier; §0.2 would cite it, as the description proposes. The indicator formula has no other owner: MCCG §0.3 treats indicators with coefficients in the centre and the exponent. The open revisions #6418, #6759 and #7706 also change this folder, with no id collision; the description's merge-order block states that whichever of them merges second is rebased.

Source independence: changed passages only; 8 passages compared with 3 sources (NS07, NS, EGNO), none shared beyond standard formulas and names; largest share EGNO, 21 of 55 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 11.7 is Ng–Schauenburg's indicator formula (Adv. Math. 2007, Theorem 4.1), which their Frobenius–Schur exponent theorem (§5) uses. ModularCategoryCongruenceAndGalois §0.3 consumes that exponent. 9.2 is the tensor subcategory of EGNO §4.11 that adjoint subcategories and centralizers are built from. This rests on the README and on NS07 §§4–5 as read.

Scope: mainstream mathematics — 11.7 is Theorem 4.1 of Ng–Schauenburg, Adv. Math. 211 (2007) 34–71 (Crossref, DOI 10.1016/j.aim.2006.07.017). 9.2 rests on Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS (2015) §4.11 (publisher's notice on the cached author's version). No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Error** in NS07 at Theorem 4.1, proof, display (4.3), p. 10: the source says the sums with `ω^{−n}` and `ω^{n}` agree because dimensions are real; for twisted `Vec(ℤ/3)`, `V = δ_1`, `n = 3` they are `3ζ₉⁻³` and `3ζ₉³`; it should be: the exponent's sign fixed from the paper's own conventions, under which the `ω^{n}` form, the theorem as stated, is the correct one; affects the proof.

## For the human reviewers

- none
