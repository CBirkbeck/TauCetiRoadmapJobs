# Review of TwoStepNilpotentGaloisGroups (pull request #7666 at f025a58)
**Verdict:** needs changes

**Summary.** Changes are needed, all of them local: four findings (P2). The mathematics of Layers 0–3, including the roadmap's own proofs in 1.5, 2.7 and 2.8, checked out by hand against Koymans–Pagano §§6–8; what blocks is (i) the invariance of `ker χ₋₁` stated only for admissible imaginary quadratic fields although the source and the README's own proof give it for every number field, (ii) the cyclotomic half of Theorem 1.4 missing from `Suggested.lean` although it is statable, (iii) a supplier section cited for the ray-class exact sequence that it does not state, and (iv) two Checks of 2.7 whose displayed exponents give the wrong number. There are six small corrections and three format notes, none blocking. One point is left for a human: sections 1.5, 2.7 and 2.8 prove statements that no published source contains.

## R01 (P2) — The invariance of `ker χ₋₁` is stated for admissible imaginary quadratic fields only, while the source and the README's own argument prove it for every number field

A reader of 3.5 and of `map_ker_chiNegOne` concludes that the class-number, inertness and imaginary-quadratic hypotheses are needed; an implementer proves a special case of what the route gives. KP Theorem 8.1 ends with "in particular, `ker(χ₋₁ : G_K^2(2) → 𝔽₂)` is invariant under `Aut(G_K^2(2))`" for an arbitrary number field `K`, and the README's proof in 3.5 uses only 0.3(3) (any profinite group) and 3.4 (any number field): quadratic and `ℤ/4` characters of `G_K` are those of `G_K^2(2)`, cup products vanish in one exactly when they vanish in the other, so the property of 3.4 is intrinsic to `G_K^2(2)` and has `χ₋₁` as its only solution. Nothing admissible enters. I wrote the statement of `map_ker_chiNegOne` without `[IsTotallyComplex K]`, `hK` and `hK2`, for `{K} [Field K] [NumberField K]`, and it elaborates unchanged.

Smallest change: add the "in particular" clause to 3.4 for every number field (*Needs:* add §0.3), drop the three hypotheses from `map_ker_chiNegOne`, and let 3.5 cite it for the `χ₋₁` half of KP Theorem 1.4(b).

## R02 (P2) — The cyclotomic half of Theorem 1.4 is a headline, is statable at the pins, and is absent from `Suggested.lean`

The Summary names it ("the kernel of the cyclotomic character [is] preserved by every automorphism of `G_K^2(ℓ)`") and 1.7, 2.9 and 3.5 state it, but the module docstring says only that it "is DecoratedRadoGroups' `map_ker_χOne` for the group of 1.3 and 2.6". That is a proof route, not a missing carrier. `ker π_cyc` is the set of `σ` whose `ℓ`-adic cyclotomic character is of finite order in `ℤ_ℓ^×` (the torsion is `μ_{ℓ−1}`, or `±1` at `ℓ = 2`), and Mathlib has `cyclotomicCharacter` in `Mathlib/NumberTheory/Cyclotomic/CyclotomicCharacter.lean`. The following elaborates against the file's own definitions:

```lean
theorem map_ker_cyc (ℓ : ℕ) [Fact ℓ.Prime] {K : Type*} [Field K] [NumberField K]
    [IsTotallyComplex K] (hK : Module.finrank ℚ K = 2) (hKℓ : IsAdmissible ℓ K)
    (N : Subgroup (classTwoProP (Field.absoluteGaloisGroup K) ℓ))
    (hN : ∀ σ : Field.absoluteGaloisGroup K, toClassTwoProP _ ℓ σ ∈ N ↔
      IsOfFinOrder (cyclotomicCharacter (AlgebraicClosure K) ℓ (galAct σ).toRingEquiv))
    (α : classTwoProP (Field.absoluteGaloisGroup K) ℓ ≃ₜ* classTwoProP (Field.absoluteGaloisGroup K) ℓ) :
    N.map α.toMulEquiv.toMonoidHom = N := sorry
```

Smallest change: state it (in this or an equivalent form) and correct the docstring's sentence.

## R03 (P2) — ClassFieldTheory §13.1 is cited for the ray-class exact sequence, which it does not state

The construction of `π_v` in 1.1 (and through it 1.2 and 2.4) rests on `𝒪_K^× → (𝒪_K/𝔪)^× → Cl(K, 𝔪) → Cl(K) → 0`, and the supplier contracts list it under "From ClassFieldTheory §13.1". That section gives the ray class fields and `gal_rayClassField_equiv_rayClassGroup`; it does not state the sequence, and ClassFieldTheory §13.2 itself imports it as "the ray-class exact sequence of GlobalNumberFields Layer 2". GlobalNumberFields (completed, on main) Layer 2 has it: "the ray-class exact sequence including the unit-sign obstruction". As written, the scheduling edge to the roadmap that owns the input is missing.

Smallest change: add `GlobalNumberFields Layer 2` to the *Needs:* lines of 1.1 and 2.4, move the sequence in the contracts to a `### From GlobalNumberFields` entry, and keep ClassFieldTheory §13.1 for the ray class fields and their Galois groups.

## R04 (P2) — Two Checks of 2.7 display exponents that give `16` and `512`, not the stated `8` and `256`

In the first Check of 2.7 (line 503) the text reads "of degree `8 = |H| = 2^{2+3+1−1−1}`"; `2 + 3 + 1 − 1 − 1 = 4`. In the second (line 506), "`256 = |H| = 2^{4+5+2−1−1}`"; `4 + 5 + 2 − 1 − 1 = 9`. The values `8` and `256` are right: `|H| = |P|/2^{1+|S₀|}` with `|P| = 2^{2Σk_s} · 2^{N−1} · 2^m`, so the exponent is `2Σk_s + N + m − 2 − |S₀|`, that is `2 + 3 + 1 − 2 − 1 = 3` and `4 + 5 + 2 − 2 − 1 = 8`, in agreement with step 4 of the proof and with the degree counts in the same Checks. Replace the two exponents by `2+3+1−2−1` and `4+5+2−2−1`.

## C01 — 0.3(3) applies 0.3(2) to `A = ℤ/n × ℤ/n`, but `(χ, χ′)` need not be onto and 0.3 assumes `ρ` surjective

For `χ = χ′` the image is the diagonal. Parts 1 and 2 never use surjectivity (a lift to `E_c` and its factorisation through `G^2` make sense for any continuous `ρ`), so either drop "surjection" from the opening sentence of 0.3 or take `A` to be the image of `(χ, χ′)`.

## C02 — The Check of 2.4 on `ℚ(√−11)` depends on an identification `K₂ ≅ ℚ₂(√5)` that the text does not fix

Which of `±(1 + √−11)/2` has `y = 0` changes with the embedding, because conjugation sends `ε = 2 + √5` to `−ε^{−1}`, so for `f = 1` (where `x = 1`) it exchanges normalized and non-normalized. Computing in `ℤ₂[ω]/8`, `ω = (1 + √5)/2`: if `(1 + √−11)/2 ↦ 4 + ω` its class is `ε·u₀` (normalized, the opposite of the Check); if `(1 + √−11)/2 ↦ 5 + 7ω` its class is `−ε·u₀` and the Check holds as written. `(3 + √−11)/2` has class `u₀` under both. Say which embedding is meant (for instance "with `(1 + √−11)/2 ≡ (1 − √5)/2 mod 2`"). The Check of 2.6 that uses these generators is unaffected: the sum is `1` under either embedding.

## C03 — `χ_a(Art_w(b)) = (a, b)_w` is attributed to ClassFieldTheory §14.1 in the Conventions and to §7.1 in the contracts; neither states it

§14.1 is the product formula and §7.1 the Artin map. The identity follows, for `𝔽₂`-valued symbols, from §5.1 (`localSymbol_eq_zero_iff_mem_normGroup`: the symbol vanishes exactly on norms from `K_w(√a)`) together with §7.1 (the kernel of the Artin map on a finite layer is the norm group). Cite those two, in the Conventions line and in the contract.

## C04 — The Summary's "so that" derives the invariance of the cyclotomic kernel from the property of `χ₋₁`

"…a group-theoretic property of characters singles out the quadratic character `χ₋₁` …, so that its kernel and the kernel of the cyclotomic character are preserved by every automorphism of `G_K^2(ℓ)`." The cyclotomic kernel is preserved by DecoratedRadoGroups §5.10 for weakly Rado groups (1.7, 2.9), independently of `χ₋₁`, and `χ₋₁` is a character of `G_K^2(2)` only. Two sentences would say it correctly.

## C05 — `nonempty_continuousMulEquiv_classTwoProP_of_odd` and `…_two` are instances of the statement of Theorem 1.2

With `nonempty_continuousMulEquiv_classTwoProP` in scope, the dyadic one is `nonempty_continuousMulEquiv_classTwoProP 2 K₁ K₂ h₁ h₂ hK₁ hK₂` (checked) and the odd one the same with `ℓ`. If they are kept as the two milestones from which 3.1 is assembled, their docstrings would say so; as acceptance tests they add nothing to Theorem 1.2.

## C06 — The headings of Layers 1–3 and the guide in the Summary name the layers by KP's §§6, 7 and 8

"Layer 1: odd `ℓ` (KP §6)", "Layer 2: `ℓ = 2` (KP §7)", "Layer 3: the theorems (KP §8)", and "Layer 3 proves the theorems of KP §8". The order is forced by the *Needs:* lines (3.1 needs 1.7 and 2.9; inside each layer the chain is linear) and the split by parity is forced by the inputs, so the arrangement stands; but a layer is named by its mathematics, and the locators at each section already carry the KP numbers. Dropping the three parentheticals and "of KP §8" is enough.

## N01 — Two names in code font are declared nowhere

`classTwoQuotient.lift` (0.1) and `inflation_eq_zero_iff_classTwo` (0.3) are not in `Suggested.lean`; write them as proposed names in prose, or declare them.

## N02 — Three Tau Ceti names lack their namespace or are ambiguous

`iwasawaSigma_mul_iwasawaTau_mul_inv` is `TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv`; `NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants` is `TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants`; `TauCeti.kummerCharacter` names three declarations, and the one meant is in `FieldTheory/GaloisCohomology/MuTwo/KummerCharacter.lean`.

## N03 — The *Needs:* line of 2.5 lists §2.4 only

Its route ("the proof of 1.2 applies") uses ClassFieldTheory §§11.1 and 13.1 as 1.2 does.

## Questions for the author

- The Conventions say page numbers are those of the printed Math. Z. version. In arXiv v1 the construction of `K(S₀, m)` is on pp. 33–34, not "pp. 32–33" (1.5); the other pages cited (p. 3, pp. 6–7) agree with v1. Do the printed pages differ here? The published version is behind a paywall and I could not read it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 class-two quotients | `ℤ_ℓ²`; free pro-`ℓ` on 2 generators; pin's series | `λ₀ = ⊤`, `λ_{k+1}` = closed step, so `G/λ₂ = G/γ̄₃`; Heisenberg has `γ₂/γ₃ ≅ ℤ_ℓ` | true | N01 |
| 0.2 product decomposition | `ℤ̂`; `S₃` | `∏ℤ_ℓ`; `S₃(2) = ℤ/2`, `S₃(3) = 1`, product of order 2 ≠ 6 | true; Lean hypothesis `commutator ≤ center` = class ≤ 2 | none |
| 0.3 inflation, cup comparison | `ℤ/4`, `ℤ/2` with `χ = χ′` | `χ∪χ = 0` resp. `≠ 0`; image of `(χ, χ)` is the diagonal | true; surjectivity unused | C01 |
| 0.4 freeness | chase with `0→ℤ/n→ℚ/ℤ→ℚ/ℤ→0` | `c_n − δψ ↦ c` in `H²(G^ab, ℚ/ℤ)`, inflates to 0 in `G_K`, hence in `G_K^2` by 0.3 | matches DecoratedRadoGroups §4.5's definition | none |
| 1.1 vertices, characters | `ℚ(i)`, `ℓ = 5`; `ℚ(√−3)`, `ℓ = 3` | `41 = 1 + 5·8`, `41 ≡ 16 mod 25`, `g = 3`; `9 ≢ 1 mod 5`; `μ₃ ⊗ ℤ₃ ≠ 0` | true; KP Prop. 6.1 at KP line 1164 | R03 |
| 1.2 abelianization | ideles: `∏_{v∤ℓ} k_v^×(ℓ) × U¹(K ⊗ ℚ_ℓ)` | `ℤ_ℓ²` × torsion-free iff no `ζ_ℓ` locally | true; KP Prop. 6.2 | none |
| 1.4 labels | determinant on `(Frob_w, σ_w)`; KP sign | `π_x(F)·1 − 0·π_w(F)`; `λ(w,v) = −λ^KP(w,v) = π_w(Frob_v)` | true; KP Prop. 6.4 | none |
| 1.5 `H(S₀, m)` odd | `ℚ(√−11)`, `ℓ = 11`; `S₀ = ∅`, `m = 1` | `W` = squares, index 2; `ℓ(ℓ−1)·ℓ = |P(∅,1)|`; cocycle law `κ(στ) = κ(σ) + cκ(τ)` | true; printed map not onto when `K ⊂ ℚ(ζ_ℓ)` | none |
| 1.6 Frobenius coordinates | reciprocity for `π_v`, `α_s` | terms `hπ_v(Frob_s)` at `s`, `−c_v i_n(α_s/v)` at `v`, 0 elsewhere; `x ∈ H` since `c ≡ 1 mod ℓ` | request of DecoratedRadoGroups §1.4 realized with `γ = c_v` | none |
| 2.1 units of `ℚ₄` | `ℤ₂[ω]/8` | 48 units, 6 squares, 8 classes; `N(ε) = −1`, `N(u₀) = 5`, `u₀ ≡ 1 + 4ω`; `(ε,−1) = (−1,−1)_{ℚ₂} = 1`, `(−1,u₀) = (−1,5)_{ℚ₂} = 0` | matrix as stated | none |
| 2.3 local–global | Grunwald–Wang special case for `ℚ(√−p)`, `p ≡ 3 mod 8` | `s = 2`, `ℚ₄(ζ₈)/ℚ₄` biquadratic, so `S_F = {2} ⊄ ∅`: not special | true; KP Lemma 7.3 | none |
| 2.4 `π_v`, normalized generators | `ℚ(√−11)`, norms 3 and 5, both embeddings | classes `εu₀` / `−εu₀` for `(1+√−11)/2`; `u₀` for `(3+√−11)/2`; `x = [f = 1]` both | (N), 1–3 true; Check depends on embedding | C02, R03 |
| 2.5 abelianization at 2 | ideles modulo diagonal `−1` | `(∏ℤ/2^{f(v)} × {±1} × ℤ₂²)/⟨−1⟩ ≅ ∏ℤ/2^{f(v)} × ℤ₂²` | true; KP Prop. 7.5 | N03 |
| 2.6 reciprocity | `ℚ(√−11)`, norm-3 pair; norm 3 with norm 5 | `−θ ≡ −1 mod w` nonsquare, `1−θ ≡ 1 mod v` square: sum 1; second pair `0 + 0` | true | none |
| 2.7 `H(S₀, m)` at 2 | `S₀ = {s}`, `(f, m) = (1, 1)`, `(≥2, 2)` | `|P| = 32`, `|H| = 8`; `|P| = 1024`, `|H| = 256`; README exponents give 16, 512 | theorem true; Checks' exponents wrong | R04 |
| 2.8 weak Rado at 2 | `n = 1 = f(s)`; `n ≥ 2` | dyadic term `2^{n−1}[f(s) = 1] ≡ δ_s`; `log₂(−q) mod 2 = [q ≡ 3 mod 8]`; `2n − 2 ≥ n` iff `n ≥ 2` | true; `x ∈ H(S₀, n)` | none |
| 2.9, 3.1 Theorem 1.2 | `ℓ = 2`, `3`, `11` | hypotheses as KP Thm. 1.2 (KP line 75) | README = Lean = source | C05 |
| 3.2 five fields | `p = 11, 19, 43, 67, 163` | all `≡ 3 mod 8`; none divisible by 3; `h = 1` from the pinned theorem (nine discriminants) | true | N02 |
| 3.3 Cor. 1.3, Thm. 1.1 | `ℚ(√−11)`, `ℚ(√−19)` | discriminants `−11 ≠ −19` | true | none |
| 3.4 Theorem 8.1 | `ℚ(i)`; `ℚ` | `χ₋₁ = 0`; `(−1,−1)` ramified at 2, ∞ | true for every number field; Lean keeps `[NumberField K]` | R01, C03 |
| 3.5 Theorem 1.4 | general `K`; torsion of `ℤ_ℓ^×` | `χ₋₁` part needs no admissibility; `ker π_cyc` = finite-order values | true but narrowed; half absent in Lean | R01, R02 |
| 3.6 Cor. 1.5 | `ℚ(√−7)` | `2` splits, `(−1,−1)_{ℚ₂} = 1` at both places; `−7 ≡ 2 mod 3` | true | none |

- Source locators checked against the text: 24 in KP (arXiv v1; Thms. 1.1, 1.2, 1.4, Cors. 1.3, 1.5, Conjs. 1.6, 1.7, Props. 6.1–6.4, Cor. 6.5, Thm. 6.6, Props. 7.1, 7.2, 7.4–7.7, Lemma 7.3, Cors. 7.8, 7.9, Thm. 7.10, Thm. 8.1, §8.2), 2 in Shimizu (Conj. 7.12, Rem. 7.15).
- Library declarations opened at the pin: 9 (`TauCeti.pLowerCentralSeries`, `TauCeti.maximalProPQuotient`, `TauCeti.existsUnique_continuousMonoidHom_maximalProPQuotient`, `TauCeti.nonempty_continuousMulEquiv_freeProP_of_not_mu`, `TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv`, `TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants`, `NumberField.Chebotarev.infinite_frobeniusPrimeSet`, `TauCeti.kummerCharacter`, Mathlib `cyclotomicCharacter`).
- Cross-roadmap citations resolved: 31 (table below), one not stating what is used (R03).
- Dependency check: `depcheck: 69 roadmaps, 252 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The roadmap is last in the merge order.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the 13. `#check` types read for all 21 declarations: the three flagged losses of `[NumberField K]` are on `LiftsToZModFour`, `galAct`, `IsChiNegOne`, definitions that do not use it; the theorems keep it.
- Downstream use: KP Thm. 1.2, 5 clauses: imaginary quadratic → Mathlib `finrank`, `IsTotallyComplex`; admissible → `IsAdmissible`; `G_K^2(ℓ)` → `classTwoProP` on `Field.absoluteGaloisGroup`; isomorphism → `≃ₜ*`; proof → 1.7, 2.9.
- Downstream use: KP Cor. 1.3 / Thm. 1.1, 3 clauses: five fields → `discr K = -p`; `G_K^2` → `classTwoQuotient`; product decomposition → 0.2.
- Downstream use: KP Thm. 1.4, 3 clauses: `ker χ₋₁` → `map_ker_chiNegOne` (R01); `ker π_cyc` → no Lean provider (R02), README 1.7, 2.9 with DecoratedRadoGroups §5.10; automorphisms → `≃ₜ*`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | ProfiniteCohomology §2.1, §8.1 | yes | yes | explicit `H²`, `(1,1)` cup |
| 0.4 | DecoratedRadoGroups §4.4, §4.5 | yes | yes | `ν_G`, `IsFreeOnAbelianization` |
| 0.4 | ArithmeticGaloisRepresentations §7.6 | yes | yes | *Projective lifting*: `H²(G_F, ℚ/ℤ) = 0` |
| 0.4 | ProfiniteCohomology §4.3, §5.3 | yes | yes | coefficient colimits, long exact sequence |
| 1.1 | ClassFieldTheory §11.1, §13.1 | yes | no | ray-class exact sequence is GlobalNumberFields Layer 2 (R03) |
| 1.2 | ClassFieldTheory §11.1, §13.1 | yes | yes | reciprocity, ray class fields |
| 1.3 | DecoratedRadoGroups §5.2, §4.3 | yes | yes | (C1)–(C4); `ℤ_ℓ` coefficients, step 2 |
| 1.3 | ArithmeticGaloisDuality §R02.4.5a, §R02.4.5b | yes | yes | (3) `Ш²(K, ℤ/n)` dual to `Ш¹(K, μ_n)`; zero when `8 ∤ n` |
| 1.3 | ClassFieldTheory §5.1 | yes | yes | `h2MuEquivZMod_mixed`, invariants |
| 1.4 | DecoratedRadoGroups §5.3, §5.5, §5.7 | yes | yes | order-free labels, model group, coordinates |
| 1.5 | ProfiniteCohomology §9.6; ClassFieldTheory §13.1 | yes | yes | Kummer isomorphism; class fields |
| 1.6 | DecoratedRadoGroups §1.4, §5.8 | yes | yes | requests over `S ⊆ Ω_fin`, realized up to `γ` |
| 1.6 | ClassFieldTheory §7.1, §11.1 | yes | yes | units to inertia; `globalArtinMap_principal` |
| 1.7 | DecoratedRadoGroups §5.9, §5.10 | yes | yes | `nonempty_continuousMulEquiv`, `map_ker_χOne` |
| 2.1 | ClassFieldTheory §5.1, §14.1 | yes | yes | Hilbert pairing |
| 2.2 | ClassFieldTheory §5.1; ProfiniteCohomology §5.3 | yes | yes | Tate duality |
| 2.3 | ClassFieldTheory §14.1 | yes | yes | `hilbertProductFormula` |
| 2.3 | ArithmeticGaloisDuality §R02.4.5a, §R02.4.6 | yes | yes | exact dyadic obstruction via `S_F` |
| 2.4 | ClassFieldTheory §7.1, §11.1, §13.1, §14.1 | yes | partly | ray-class sequence (R03); symbol identity (C03) |
| 2.4 | ProfiniteCohomology §9.8 | yes | yes | mod-2 Kummer classes |
| 2.6 | DecoratedRadoGroups §1.2, §5.2, §5.3, §5.5, §5.7 | yes | yes | reciprocity law for distinct `v, w` |
| 2.6 | ClassFieldTheory §14.1 | yes | yes | |
| 2.7 | ProfiniteCohomology §9.6, §9.8; ClassFieldTheory §13.1 | yes | yes | |
| 2.8 | DecoratedRadoGroups §1.4, §5.8 | yes | yes | request conditions at `ℓ = 2` as used |
| 2.8 | ClassFieldTheory §7.1, §11.1 | yes | yes | |
| 2.9 | DecoratedRadoGroups §5.9, §5.10 | yes | yes | |
| 3.4 | ClassFieldTheory §5.1, §14.1 | yes | yes | nondegeneracy `forall_localSymbol_kummerClass_eq_zero_iff` |
| 3.4 | ArithmeticGaloisDuality §R02.4.5b, §R02.4.6 | yes | yes | exponent 2 |
| 3.4 | ProfiniteCohomology §8.6, §9.8 | yes | yes | Bockstein, cup square |
| 3.6 | ClassFieldTheory §14.1 | yes | yes | |
| Conventions | ClassFieldTheory C.6; DecoratedRadoGroups Conventions | yes | yes | arithmetic Frobenius; `LogNormalization` |

Overlap check: read DecoratedRadoGroups (main), ProfiniteArithmetic (completed), LocalAnabelianGeometryPartII (main), StableSetsOfPrimes, DecompositionGroupsOfNumberFields, ProfiniteProPGroups (open); nothing shared. DecoratedRadoGroups owns the graphs and groups on `(Ω, f, g)` and this roadmap cites it; the class-two quotient and the product decomposition of pronilpotent groups have no other owner in the roadmaps or in the pinned Tau Ceti.

Source independence: 9 passages compared with 2 sources (KP proofs of Props. 6.1–6.4, 7.2, 7.4, Lemma 7.3, Thm. 8.1; Shimizu Rem. 7.15), none shared beyond six-word mathematical phrases; largest share KP, about 40 of 45 locators; contents compared with KP: Layers 1–3 run parallel to §§6–8, an order the *Needs:* lines force (3.1 needs 1.7 and 2.9; each layer a linear chain), Layer 0 and the statements of 1.5, 2.7, 2.8 are the roadmap's own (C06). The published version and Miyake–Opolka could not be read.

Research link: The headline targets are Theorems 1.1, 1.2, 1.4 and Corollaries 1.3, 1.5 of Koymans–Pagano (2024), a negative anabelian result set against Neukirch–Uchida and Saïdi–Tamagawa; Shimizu (arXiv 2023, Conj. 7.12, Rem. 7.15) discusses its conjectural extension. Rests on KP §1.3 and Shimizu, both read.

Scope: mainstream mathematics — Koymans–Pagano, Math. Z. 306 (2024), art. 31, carries every headline target; the venue was confirmed by the citation resolving to the journal's publisher record, the text read in arXiv:2301.10342v1. Field: number theory. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Miyake–Opolka, Nagoya Math. J. 125 (1992), Thm. 2 (i), cited in 0.4: the journal's host could not be read legally from here; the statement of 0.4 was checked by its own proof instead.
- The printed Math. Z. pagination of KP (paywalled): pages were compared with arXiv v1 only.
- The three computer-verified Checks (2.1 for four fields, 2.6 on about 3000 pairs, 2.7 on quartic symbols): not rerun; one instance of each was computed by hand.
- NSW Thm. 7.5.11 and Cor. 9.1.10: not read; the roadmap uses them through supplier sections, which were read.

## Source issues

- **Gap** in KP at Corollary 7.9, printed p. 39 (arXiv v1): the source says the weak Rado property at `2` follows as in Corollary 6.5 with a slightly smaller Galois group, which it does not identify; it should be the subgroup `b ≡ [c ≡ 3 mod 4]`, `κ_s ≡ ρ_s mod 2`, with the cyclotomic coordinate modulo `2^{2m+1}`; affects the proof.
- **Error** in KP at §6, the paragraph before Corollary 6.5 (arXiv v1 pp. 33–34): the source says `π(S₀, m)` is an isomorphism onto the full semidirect product; it should be onto the subgroup with `c mod ℓ` in the image of `Gal(K(ζ_ℓ)/K)`, proper when `K ⊂ ℚ(ζ_ℓ)`; affects the proof.
- **Gap** in KP at Proposition 7.4, proof: the source lifts a character of the extension unramified outside `v`, which is trivial when `f(v) = 1`, so ramification at `v` is not obtained; it should treat `f(v) = 1` by the Kummer character of a generator of `𝔭_v^h`; affects the proof.

## For the human reviewers

- Sections 1.5, 2.7 and 2.8 state and prove results that KP asserts differently or leaves without proof (the group `H(S₀, m)`, the proof of Cor. 7.9). No published source contains them; this review checked them by hand. A number theorist's read of 2.7–2.8 is advisable.
- Miyake–Opolka (Nagoya Math. J. 1992) and the printed Math. Z. text of KP were not read; wording and arrangement were compared with arXiv:2301.10342v1.
