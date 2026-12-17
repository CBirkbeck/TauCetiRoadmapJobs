# Review of DeligneLusztigTheory (pull request #6701 at 11b3c3e)

**Verdict:** needs changes

**Summary.** Changes are needed for two findings. The earlier finding on ownership stands: after this pull request merges, Deligne–Lusztig induction and Green's theory of `GL_n(𝔽_q)` are stated twice on main, here and in FiniteReductiveGroups, and neither the README nor the description says so. And the rest of §2.12 (a) with the isometry of §2.12 (b) is proved in the pinned Tau Ceti, while the README says only the first clause is and `Suggested.lean` sets three targets for it; the other earlier findings are repaired. There are two small corrections, none blocking, and the sequencing of the ownership move is left for a human.

## R01 (P2) — Deligne–Lusztig induction and Green's theory of `GL_n(𝔽_q)` are still owned twice once this pull request merges: here and in FiniteReductiveGroups on main

This is the previous review's first finding, and this head does not repair it. A reader, and every roadmap that cites these results, finds the same targets under two ids with nothing saying which is authoritative.

"This roadmap owns" (line 1097) lists Layers 1 and 2 in full. On main, `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md` states the same material: its §§4.1–4.11 (lines 1060–1491) carry the titles and statements of §§1.1–1.11 here (compare its 4.4, line 1166, with §1.4), and its §5.11 (line 1915) states §2.12 (a)–(c) in the same words up to notation, and (d); its 5.2, 5.4–5.7, 5.9, 5.10, 0.4, 1.4 and 2.4 are §§2.4, 2.6–2.11, 2.1, 2.5 and 2.2. Its `Suggested.lean` declares `IsCuspidal`, `HasCuspidalValues`, `exists_cuspidal_of_regular` and `exists_regular_of_isCuspidal` (lines 136–193). That folder is not part of this pull request, its README on main does not mention DeligneLusztigTheory, and 21 other READMEs on main name FiniteReductiveGroups; for example IntegralRepresentationsOfGeneralLinearGroups §§5.1 and 7.5 cite "FiniteReductiveGroups §5.11 (a), (b)". The revision that turns those sections into citations of this roadmap is in #3027 (153 mentions of DeligneLusztigTheory in its FiniteReductiveGroups README) and is not carried here. Since the last review the README lost its Downstream consumers section, and the description names FiniteReductiveGroups only for CharacterSumsOverFiniteFields §3.1a.

Smallest change, either of:
- carry #3027's revision of FiniteReductiveGroups (README and `Suggested.lean`, every id kept, each section citing §1.x or §2.x here) into this pull request, so that ownership moves in one merge; or
- keep the split, and say so where a reader looks: one sentence in Scope and ownership ("FiniteReductiveGroups Layers 4 and 5 and its 0.4, 1.4 and 2.4 state these results for the same groups; this roadmap states them in the general roadmaps' numbering") and one in the description, that FiniteReductiveGroups keeps its statements until the rest of #3027 merges. A human then accepts the interim state.

## R02 (P2) — The bijection and fibre count of §2.12 (a) and the isometry of §2.12 (b) are proved in the pinned Tau Ceti; the README says only the first clause of (a) is, and `Suggested.lean` sets them as targets

An implementer is asked for three theorems the library has, and the README's account of what Tau Ceti contains is incomplete. Line 1053 says "The first clause of (a) … is `AlgEquiv.exists_isConj_map_shintaniNorm`", and line 1064 "the rest of (a) is `norm_isConj_bijective` with `card_norm_fiber_mul_card`, the isometry in (b) is `shintaniLift_isometry`". Opened at the pinned commit f98bd9c:

- `TauCeti.exists_isTwistedRoot_glMapMulAut` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/TwistedRoot.lean`): for `σ ∈ Gal(F′/F)` there is `ρ` from the `σ`-fixed matrices to `GL_n(F′)` with `Nm_σ(ρ γ) = γ` (`MonoidHom.IsTwistedRoot.twistedNorm_eq`). This is the first conjunct of `norm_isConj_bijective`, with equality in place of conjugacy.
- `MonoidHom.IsTwistedRoot.exists_inl_mul_mul_inv_eq_of_pow_orderOf` (`TauCeti/GroupTheory/SemidirectProduct/TwistedRoot.lean`): every element over `σ` whose `ord σ`-th power is `γ` is conjugate by `GL_n(F′)` to `ρ(γ)·σ`. This is the second conjunct.
- `MonoidHom.IsTwistedRoot.card_smul_sum_eq` (`#N^σ • Σ_a f(a) = #N • Σ_γ f(ρ γ)` for twisted-conjugation-invariant `f`) gives `card_norm_fiber_mul_card` at the indicator of a norm class.
- `MonoidHom.IsTwistedRoot.inv_card_mul_sum_star_mul_eq`, headed "Shintani's isometry" there, is `shintaniLift_isometry` over the fixed subgroup, which `TauCeti.fixedSubgroupGlMapMulAutEquiv` identifies with `GL_n(F)`.
- `Monoid.End.shintaniNormClassEquiv` and `Monoid.End.card_shintaniNormClassEquiv_comp_quotientMk_fiber_mul` (`TauCeti/GroupTheory/FixedSubgroup/Shintani.lean`) are the bijection and the fibre count for any group with Lang lifts, by the route §2.12 (a) describes.

Two probes elaborate against the pin with no error or `sorry` (after `open TauCeti`); the first, for surjectivity:

```lean
example {F F' : Type*} [Field F] [Field F'] [Finite F'] [Algebra F F'] {n : ℕ} (σ : F' ≃ₐ[F] F')
    (hfix : Set.range (algebraMap F F') = Function.fixedPoints σ) (γ : GL (Fin n) F) :
    ∃ δ : GL (Fin n) F', σ.shintaniNorm δ = Matrix.GeneralLinearGroup.map (algebraMap F F') γ := by
  obtain ⟨ρ, hρ, -⟩ := exists_isTwistedRoot_glMapMulAut (n := Fin n) (L := F') σ (by simp)
  let e := fixedSubgroupGlMapMulAutEquiv (n := Fin n) (L := F') (G := F' ≃ₐ[F] F') (σ := σ)
    (by simpa using hfix)
  have h := hρ.inl_mul_inr_pow_orderOf (e γ)
  rw [σ.inl_mul_inr_pow_orderOf_eq_shintaniNorm] at h
  exact ⟨ρ (e γ), (SemidirectProduct.inl_injective h).trans
    (coe_fixedSubgroupGlMapMulAutEquiv_apply _ γ)⟩
```

The second derives the `Fr`-conjugacy of `δ, δ′` with `Nm δ = Nm δ′ = γ` in ten lines from `exists_inl_mul_mul_inv_eq_of_pow_orderOf`. The owner on main is IntegralRepresentationsOfGeneralLinearGroups §5.1 (b), "Roots and isometry", which Scope and ownership already names through its Layer 5.

Smallest change: in the "From Tau Ceti" paragraph of §2.12 and in the contract row for §2.12, name these declarations for the whole of (a) and for the isometry of (b). In `Suggested.lean`, either drop `norm_isConj_bijective`, `card_norm_fiber_mul_card` and `shintaniLift_isometry` and list them in the docstring with the other statements "not restated", or mark each as a restatement for `GL_n(F) ⊂ GL_n(F′)` of the pinned theorem it follows from. §2.12 (d) is then the one Shintani target of the file, as Scope and ownership already says ("Shintani's lifting theorem for every degree `d`").

## C01 — `nonempty_algEquiv_end_harishChandraProduct` cannot see the parameter `q^d`

The statement is an isomorphism of abstract `ℂ`-algebras `End(σ × ⋯ × σ) ≃ H_m(u)` with `u² = q^d`. By TypeAHeckeAlgebras §1.2, every `H_m(u)` with `∏_r (1 + u² + ⋯ + u^{2(r−1)}) ≠ 0` is isomorphic to `∏_{λ⊢m} M_{f^λ}(ℂ)`, so the statement is equally true with `q` or any positive real in place of `q^d`: it asks for `End ≅ ℂ[S_m]` and the hypothesis `hu` plays no part. The content of §2.5 that fixes the parameter is the quadratic relation `(T_s − q^d)(T_s + 1) = 0` of the operator supported on `P ṡ P`. Would you either add that clause (the isomorphism carries Tau Ceti's generator `T i` to `u⁻¹` times an endomorphism supported on the double coset of the `i`-th block transposition), or say in the docstring that the algebra isomorphism alone does not determine the parameter and that the README statement does?

## C02 — The description's sentence on byte-identical files is false for this folder

"The text of the 15 files is carried from #3027. Apart from the READMEs named next, each is byte-identical to its version there." DeligneLusztigTheory's README and `Suggested.lean` differ from #3027's by 85 and 323 lines and are not among the files named. Text that would be right, after the AdelicAlgebraicGroups sentence: "DeligneLusztigTheory's README and `Suggested.lean` differ as well: they name the Tau Ceti declarations for §§2.2, 2.4, 2.5, 2.7, 2.9 and 2.12, state §2.2 (d) and §2.5 for one cuspidal type, and have no list of downstream consumers".

## Questions for the author

- §2.12 (d) and `exists_shintaniCorrespondence` allow `ε = ±1` together with `A^d = 1`. For odd `d` the sign cannot be absorbed into `A`. Does Shintani's Theorem 1 give `ε = +1` for a suitable extension for every `χ` and `d`, as IntegralRepresentationsOfGeneralLinearGroups 7.5 (c) does in prime degree? I could not read Shintani 1976 (the Project Euclid page offers no open PDF).

## Verified sound

Earlier findings (review at 6e8ac8e): R01 not repaired (R01 above). R02 repaired: the two pinned conjuncts are gone from `norm_isConj_bijective`, the file uses `AlgEquiv.shintaniNorm`, `TauCeti.glMapMulAut` and `TauCeti.gelfandGraev`, and the contract lists them; the same defect remains for the rest of (a) and (b) (R02 above). R03 repaired: `harishChandraProduct`, `exists_iso_biprod_harishChandraProduct_self` and `nonempty_algEquiv_end_harishChandraProduct` are stated and the docstring bullets corrected. C01 repaired (the section is gone). C02 repaired (§§2.4, 2.7, 2.9, 2.12 and Scope name the Hall-algebra declarations). N01 repaired ("pp. 61–62").

| Statement | Instances | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| §1.1 varieties | DudasMichel2015 Def. 14.2 and models; `GL₂`, `w = 1` | definition printed p. 61, models p. 62; `Y_U = G^F/U^F`, `(q²−1)(q−1)` points | agrees | none |
| §1.2 characters, Green functions | Def. 14.2 (i), Prop. 14.8; `GL₂`, `T₁`, `u` | source: `|L^F|⁻¹ Σ L((g,l),X)λ(l⁻¹)`; README `θ(t)⁻¹`; `Q_{T₁}(u) = (q−1)⁻¹·(q−1) = 1` | agrees | none |
| §1.3 regular semisimple case | `x⁻¹sx ∈ T` | forces `xTx⁻¹ = T′`, `Q^{T′}_{T′}(1) = 1`; sum over `T′^F\{x}` | agrees | none |
| §1.4 inner product | Cor. 14.6; `SL₂(𝔽₂)`, nonsplit `T` | source `|N_{G^F}(T,θ)/T^F|` or 0; README count `[θ′=θ]+[θ′=θ⁻¹]`, 2 at `θ = 1` | agrees | none |
| §1.5 (a)–(d) | Prop. 14.3, C.-Thm 14.4, Prop. 14.13 (iii); `GL₂`, `f = St` | `*R_T f = Res f` gives (c), (d); control: `(q(q−1)+(q−1)(q−2))/(q−1)² = 2 ≠ 1` | agrees | none |
| §1.6 Steinberg | Lemma 15.2, Cor. 15.3, Prop. 15.10; `U₃`; `GL₃`, `diag(a,a,b)` | `2−1−1+1 = 1`; `3(q+1) − 2(q+2) + 1 = q = ε_Gε_C·|C^F|_p` | agrees | none |
| §1.7 degree | Prop. 15.6, Remark 15.7; `GL₂`, `T_s` | `−(q²−1)(q−1)/(q²−1) = −(q−1) = (1−St)(1)` | agrees | none |
| §1.8 regular character | Cor. 15.11 | `Σ_{H¹}|C_W(wF)|⁻¹ = |W|⁻¹Σ_W`; `dim R = ε_Gε_T|G|_{p′}/|T^F|`; formulas coincide | agrees | none |
| §1.9 cuspidality | empty Mackey index set; `GL₂`, `T_s` | `*R_{T₁}(R_{T_s}θ) = 0`; `−R_{T_s}(θ)` of degree `q−1` | agrees; † locators unread | none |
| §1.11 Gelfand–Graev | `GL₂` | `⟨Γ, Ind_B(α⊗β)⟩ = 1`, `⟨Γ, R_{T_s}θ⟩ = −1 = ε_Gε_{T_s}` | agrees; † locators unread | none |
| §2.1 generating function | `t¹…t⁴` | `q−1`, `q²−1`, `q³−q`, `q⁴−q` | agrees | none |
| §2.2 (a), (d) | `P₂`; `σ × σ` | `(q−1)+(q−1)² = q(q−1)`; `ϖ_{2d}/(q^d−1)² = (q^d+1)D` | agrees | none |
| §2.4 values | `s = 1` | `(−1)^{n−1}∏_{i<n}(1−q^i) = ϖ_{n−1}(q)` | agrees | none |
| §2.5 Hecke algebra | `GL₃`, `σ = 1` | `1 + 2q(q+1) + q³ = (q+1)(q²+q+1)` | agrees | C01 |
| §2.6 characteristic map | Geck2017 Example 2.13; `n = 2`, `κ = 2·{1}` | source: all class functions uniform for type A, connected centre; `ch(e₂) = St` | agrees | none |
| §2.7 degree formula | `GL₂`; `GL₃`, `(2,1)` | `1, q, q+1, q−1`; `ϖ₃·q/((q³−1)(q−1)²) = q(q+1)` | agrees | none |
| §2.8 special values | `τ = (n)`, `μ = (1^n)` | both give `∏_{i<n}(1−q^i)` | agrees | none |
| §2.9 count | `GL₂` | `(q−1)+½(q−1)(q−2)+½q(q−1) = q²−q` | agrees | none |
| §2.10 bounds | FulmanGuralnick2012 Prop. 3.5 (2); `n ≤ 4` | source states `q^n−q^{n−1} ≤ k ≤ q^n`; `q^n − c_n = 1, 1, q, q` | agrees | none |
| §2.11 Gauss sum | `n = 2` | `(q−1) − (q²−1) = −q(q−1)` on `F^×`; total `−q(q−1)g₂`; `w = −q g₂` | agrees | none |
| §2.12 (a) fibres | `GL₂(𝔽₂) ⊂ GL₂(𝔽₄)` | `30·6 = 180`, `90·6 = 3·180`, `60·6 = 2·180`; `30+90+60 = 180` | agrees; pinned | R02 |
| `exists_equiv_conjClasses_GL` | `n = 2`, `q = 2` | 3 data = `k(GL₂(𝔽₂))` | agrees | none |
| `card_semisimple_conjClasses_GL` | `n = 1, 2` | `q−1`; `q²−q` | agrees | none |
| `coeff_card_conjClasses_GL_mul_prod` | `N = 0, 1` | `1 = 1`; `c₁ − q·c₀ = −1 = −1` | agrees | none |
| `card_conjClasses_GL_bounds` | `n = 1, 3` | `q−1 ≤ q−1 ≤ q`; `q³−q² ≤ q³−q ≤ q³` | agrees | none |
| `isGeneric_and_finrank_of_isCuspidal` | `GL₁`, `GL₂` | empty product 1; `q − 1` | agrees | none |
| `isCuspidal_iff_character_mirabolic` | `GL₁`; `GL₂` at 1 | both sides 1; `q−1` against `1, q, q+1` for non-cuspidal | agrees | none |
| `character_unipotent_of_isCuspidal` | `n = 0, 2` | `1`; `q−1` at 1, `−1` at regular `u` | agrees | none |
| `harishChandraProduct`, §2.2 (d) | `d = 1`, `σ = 1`; `d = 0` | `q·(q−1) = q·ϖ₁`, `1·(q−1) = ϖ₁`; no `e` exists for `d = 0` | agrees | none |
| `nonempty_algEquiv_end_harishChandraProduct` | `m = 0, 1, 2`; `d = 0` | dimensions `1, 1, 2 = m!`; `d = 0`, `m = 2`: `1 ≠ 2`, excluded by `hd` | agrees; parameter invisible | C01 |
| `exists_cuspidal_of_regular`, `exists_regular_of_isCuspidal` | `n = 2` | `(q²−q)/2` orbits = cuspidals; values `(q−1)θ(z)`, `−θ(z)`, `−(θ(x)+θ(x^q))` | agrees | none |
| `exists_equiv_irreducibleCharacters_GL` | `n = 2`, `f = X − a` | `(1,1)`: `q`; `(2)`: `1`; transposing every partition permutes the data, so the statement holds in either convention | agrees | none |
| `gelfandGraev_character_pairing_self` | `GL₁`, `GL₂` | `q − 1`; `q² − q` | agrees | none |
| `ncard_cuspidal_characters_GL`, `ncard_generic_characters_GL` | `n = 1`; `GL₂` | `q−1` linear polynomials `≠ X`; `q²−q` | agrees | none |
| `gaussSum_of_hasCuspidalValues` | `n = 1, 2` | `g₁`; `−q g₂` | agrees | none |
| `norm_isConj_bijective` | probes against the pin | both conjuncts follow from `exists_isTwistedRoot_glMapMulAut` and `exists_inl_mul_mul_inv_eq_of_pow_orderOf` | pinned | R02 |
| `card_norm_fiber_mul_card`, `shintaniLift_isometry` | pinned statements read | `card_smul_sum_eq`; `inv_card_mul_sum_star_mul_eq` | pinned | R02 |
| `exists_shintaniCorrespondence` | `n = 1` | `ω ↦ ω∘N`, `A = 1`, `ε = 1`: `ω(γ) = ω(N δ)` | agrees | none |
| R01: FiniteReductiveGroups on main | its §§4.1–4.11, 5.11 | eleven titles equal; §5.11 (a)–(c) equal to §2.12 (a)–(c) up to notation; folder untouched by this pull request | duplicate owner | R01 |

- Source locators checked against the text: 26 (DudasMichel2015 23, with printed pages; FulmanGuralnick2012 2; Geck2017 1); all agree.
- Unverified locators: 64 † marks in 35 lines, into Deligne–Lusztig 1976 and 1983, Carter 1985 and Digne–Michel 1991/2020; none readable.
- Library declarations opened at the pin (Tau Ceti f98bd9c): the 26 of the "From Tau Ceti" contract, and for R02 `TauCeti.exists_isTwistedRoot_glMapMulAut`, `TauCeti.fixedSubgroupGlMapMulAutEquiv`, `MonoidHom.IsTwistedRoot` with five of its theorems, `Monoid.End.shintaniNormClassEquiv`; for C01 `TauCeti.TypeAHeckeAlgebra` (`m` strands, `Fin (m − 1)` generators, `T² = (u − u⁻¹)T + 1`).
- Cross-roadmap citations resolved at this head: the 51 rows below; all found.
- Automatic checks: all passed; nothing outside the pull request's own folders changes.
- Elaboration of `Suggested.lean`: 20 `sorry` warnings, no error, no `set_option`. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 20 closes. `#check` of the 25 declarations against the README: the four definitions lose `[Finite F]`, which they do not use; every theorem carries it.
- Description against the head: 22 sections and "A `Suggested.lean` states Layer 2" hold; C02.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ReductiveGroups Layers 7a–7e, 9E | yes (lines 3545–4080, 6520) | yes | |
| Conventions | CharacterTheory Layers 0, 3 | yes, on main | yes | |
| Layer 1 notation | ReductiveGroups §§7a.4, 7a.5, 7.5, Layers 4, 7c, 7e | yes | yes: rational Borel pairs, tori of type `w`, centralizers | |
| Layer 1 cohomology | EtaleCohomologyFoundations §§F.2.5, F.3, F.4.5 | yes (983, 1059, 1629) | yes | |
| Layer 1 cohomology | EtaleDualityAndPerverseSheaves §7.6 | yes (7435) | yes: lefschetzIntegrality | |
| 1.1 | ReductiveGroups §7a.6, Layers 7, 7C, 9E | yes (3699, 3138, 3429, 6520) | yes: Lang map a finite étale `G^F`-torsor for a smooth connected group | |
| 1.1 | SchemeAndStackFoundations §§1.1, 1.15 | yes (2712, 3463) | yes | |
| 1.2 | EtaleDualityAndPerverseSheaves §7.6 | yes | yes: lefschetzDevissage (a), (d), lefschetzJordanFormula | |
| 1.3 | ReductiveGroups §7.5 | yes (3313) | yes | |
| 1.3 | EtaleDualityAndPerverseSheaves §7.6 | yes | yes | |
| 1.4 | ReductiveGroups §7a.6, Layer 7 (§7.4) | yes (3699, 3268) | yes | |
| 1.4 | EtaleDualityAndPerverseSheaves §7.6 | yes | yes: lefschetzGroupActions | |
| 1.4 | EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7 | yes (983, 1713, 1156) | yes | |
| 1.5 | ReductiveGroups §7c.1, Layers 7a, 7b, 7c, 7e | yes (3923) | yes: transitivity on modules | |
| 1.5 | EtaleDualityAndPerverseSheaves §7.6 | yes | yes | |
| 1.5 | EtaleCohomologyFoundations §§F.2.5, F.2.5a | yes | yes | |
| 1.5 | InductionRestriction Layer 2 | yes, on main (226) | yes | |
| 1.6 | ReductiveGroups §§7a.4, 7a.5, 7.5, 7c.1, Layers 7b–7d | yes | yes | |
| 1.6 | InductionRestriction Layer 3 | yes, on main (447) | yes | |
| 1.7 | ReductiveGroups §§7a.5, 7.5 | yes | yes | |
| 1.8 | EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7 | yes | yes | |
| 1.8 | EtaleDualityAndPerverseSheaves §7.6 | yes | yes | |
| 1.9 | ReductiveGroups §7h.1 | yes (4285) | yes: cuspidal by `*R_L^G` and by `U_P^F`-invariants | |
| 1.10 | ReductiveGroups 7C.6 | yes (3471) | yes | |
| 1.10 | EtaleDualityAndPerverseSheaves §7.6 | yes | yes: quotient formula | |
| 1.11 | ReductiveGroups §§7i.1–7i.3, 7C.6 | yes (4361, 4384, 4405) | yes: `Γ_ψ` independent of `ψ` for connected centre | |
| 2.1 | ClassicalArithmeticCompletion §3.59 | yes, on main (6437) | yes | |
| 2.1 | ReductiveGroups §7a.5 | yes (3679) | yes: types and `N_{G^F}(T)/T^F` | |
| 2.1 | CharacterTheory §9.1 | yes, on main (1127) | yes | Check only |
| 2.2 | ReductiveGroups Layers 7c–7e, §§7c.1, 7h.1–7h.3, 7i.2 | yes | yes | |
| 2.2 | InductionRestriction Layers 0, 2–5 | yes, on main | yes | |
| 2.2 | CharacterTheory §3.6 | yes, on main (384) | yes | |
| 2.4 | ReductiveGroups §7a.5 | yes | yes | |
| 2.4 | CharacterTheory §9.1 | yes, on main | yes | Check only |
| 2.5 | ReductiveGroups Layers 7b–7e, §§7c.1, 7h.3 | yes (4322) | yes: `dim End = |W(L,σ)|`, simple modules ↔ series | |
| 2.5 | TypeAHeckeAlgebras §§1.1, 1.2 | yes, on main (115, 171) | yes | C01 |
| 2.6 | ReductiveGroups §7i.2 | yes | yes | |
| 2.6 | SchurWeyl §§7.5–7.7 | yes (679, 730, 762) | yes | |
| 2.7 | SchurWeyl Layers 4, 7 | yes (229, 435) | yes | |
| 2.7 | CharacterTheory §9.2 | yes, on main (1148) | yes | Check only |
| 2.8 | ReductiveGroups Layers 7c, 7d, §7c.1 | yes | yes | |
| 2.8 | SchurWeyl Layer 4, §7.6 | yes | yes | |
| 2.9 | ReductiveGroups §7i.2 | yes | yes | |
| 2.10 | CharacterTheory Layer 2 | yes, on main | yes | |
| 2.11 | SemisimpleAlgebras Layer 1 | yes, on main (111) | yes | |
| 2.11 | CharacterTheory §9.1 | yes, on main | yes | Check only |
| 2.12 | ReductiveGroups Layers 7a, 7b, 7c | yes (§7a.2, 3592) | yes | |
| 2.12 | InductionRestriction Layer 2 | yes, on main | yes | |
| 2.12 | ClassicalArithmeticCompletion §3.56 | yes, on main (6348) | yes | |
| Scope | SmoothRepresentationsOfLocalGroupsPartII §§4.1, 4.9 | yes, on main (775, 899) | yes: the split case of §1.6 (a) | |
| Scope | IntegralRepresentationsOfGeneralLinearGroups Layers 4, 5, §§7.3, 7.5 | yes, on main (§7.5 at 2073) | yes, and more than the text says | R02 |

Overlap check: read FiniteReductiveGroups (on main and in #3027), IntegralRepresentationsOfGeneralLinearGroups and PSHAlgebras; Deligne–Lusztig induction, Green's theory and Shintani descent are stated by FiniteReductiveGroups on main and by this roadmap, with no owner named (R01); twisted roots, norm classes and the isometry are owned by IntegralRepresentationsOfGeneralLinearGroups §5.1 (b) and proved in Tau Ceti (R02); PSHAlgebras cites FiniteReductiveGroups only. #3027 changes this folder too, and after this part merges it no longer carries these files (description, first paragraph).

Downstream use: §1.4 inner product formula, 6 clauses: `Y_U`, `R_T^G(θ)` → §§1.1, 1.2; `H_c` with finite group actions, Künneth, quotients → EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7; Lang torsor → ReductiveGroups §7a.6; Bruhat decomposition → ReductiveGroups §7.4; additivity, torus fixed points, affine fibrations → EtaleDualityAndPerverseSheaves §7.6; pairing → `TauCeti.ClassFunction.characterPairing`. In Lean: not statable, correctly (no `ℓ`-adic cohomology at the pins).

Downstream use: §2.7 parametrisation and degree formula, 5 clauses: Green data → Layer 2 notation; `χ_λ` → §2.6 (d); degrees of `R_T^G(θ)` → §1.7 (a); hook lengths → `YoungDiagram.hookLength`; principal specialisation → SchurWeyl Layers 4, 7. In Lean: `exists_equiv_irreducibleCharacters_GL`, a bijection carrying the degrees.

Downstream use: §2.5 for one cuspidal type, 4 clauses: `σ` cuspidal → `IsCuspidal`; `R_L^G(σ^{⊠m})` → `harishChandraProduct` on `Rep.harishChandraInd`, `TauCeti.blockTriangularGroup`, `TauCeti.BlockTriangularGroup.diagBlocks`; `End` → `CategoryTheory.End`; `H_m(q^d)` → `TauCeti.TypeAHeckeAlgebra ℂ u m`, `u² = q^d`. In Lean: stated; the parameter does not constrain it (C01).

`depcheck: 40 roadmaps, 130 edges, 0 problem(s)`

Source independence: 17 passages compared with 3 sources (DudasMichel2015 §§11, 13–15 against §§1.1–1.8 and 2.5; FulmanGuralnick2012 §3.2 against §§2.1, 2.10; Geck2017 Example 2.13 against §§2.6, 2.8; four docstrings), none shared; largest share DeligneLusztig1976, 15 of about 110 source mentions (Shintani 1976 has as many, all in §2.12); contents compared with DudasMichel2015: independent (the character formula precedes the inner product formula here and follows it there; Layer 2 has no counterpart). The text and contents of Deligne–Lusztig 1976 could not be read.

Research link: Layer 1 is Deligne–Lusztig 1976, the basis of Lusztig's classification of characters of finite reductive groups (DudasMichel2015 §15, Geck2017). Layer 2 is Green 1955, Kondo 1963, Shintani 1976 and Howlett–Lehrer 1980, used by FiniteReductiveGroups and IntegralRepresentationsOfGeneralLinearGroups on main. Rests on the README and the two texts read.

Scope: mainstream mathematics — Deligne–Lusztig, Ann. of Math. 103 (1976), verified in Geck2017's bibliography; Shintani and Kondo, J. Math. Soc. Japan 28 (1976) and 15 (1963), verified on the journal's DOI pages; Green, Trans. Amer. Math. Soc. 80 (1955), as the README gives it. No source is the author's.

## Not verifiable

- Deligne–Lusztig 1976 and 1983, Carter 1985, Digne–Michel 1991 and 2020 (all † locators): the journal pages are closed or on a host with no licence class; no open copy.
- Kondo 1963 and Shintani 1976: the Project Euclid pages offer no open PDF.
- Green 1955, S. I. Gelfand 1970, Zelevinsky (LNM 869), Brundan–Dipper–Kleshchev 2001, Howlett–Lehrer 1980, Macdonald, Fong–Srinivasan, Lusztig–Srinivasan, Feit–Fine, Maslen–Rockmore, Curtis, Solomon, Iwahori, Gelfand–Kazhdan, Bernstein–Zelevinsky: no legal copy found.

Automatic checks set aside as false positives: the four names reported as Lean names declared nowhere are the roadmap names in the supplier headings (`TauCetiRoadmap.RepresentationTheory.CharacterTheory` and three others).

## Source issues

- none

## For the human reviewers

- Ownership: whether this part may merge before #3027's revision of FiniteReductiveGroups, leaving Layers 4–5 there and Layers 1–2 here as two statements of the same theory on main in between (R01), is a maintainer's decision.
- Not tested: Deligne–Lusztig 1976 carries 15 locators (the largest share) and could not be read legally; its wording and table of contents were not compared with Layer 1.
