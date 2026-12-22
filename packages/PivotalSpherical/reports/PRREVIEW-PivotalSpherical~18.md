# Review of PivotalSpherical (pull request #7706 at 12c990d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 246 changed lines since `75ec326`. Checked: Layer 12 and its Lean declarations, the new sentences in the Summary, the consumer list and the supplier contracts, and the fingerprint record; the other statements of Layer 12 hold. Changes are needed for two findings: 12.5 asks the comparison to preserve a "product pivotal structure" on the Deligne product that nothing defines, and the Check of 12.4 says a category need not be equivalent to its conjugates, although 12.1's identity functor is a monoidal equivalence C ≃ C^γ (only k-linear equivalence can fail). There are nine small corrections (two on untouched text) and two format notes, none blocking, and nothing is left for a human beyond the final approval.

## R01 (P2) — 12.5 requires the comparison to preserve a "product pivotal structure" on the Deligne product that nothing defines

An implementer of the last clause of 12.5 (lines 879–880, "for pivotal `C` and `D` prove that it preserves the product pivotal structure") has no object to compare with. 12.5 cites 12.1–12.3, 6.4, Mathlib `TensorProduct` and `Mat_`. 6.4 gives the Deligne product's abelian, monoidal and fusion structure but no pivotal structure. The pinned Tau Ceti has none either: `TauCeti/CategoryTheory/Linear/DeligneProduct/` (Basic, Monoidal, Rigid, Semisimple) mentions no pivotal structure, and no `PivotalCategory` instance on a matrix category or `LinearTensor` exists. No roadmap on main or at an open head defines one: a search of every README for a pivotal or spherical structure on `C ⊠ D` finds only this line.

The smallest repair has two options. The first is to define the structure in 12.5 before using it: for pivotal `C` and `D`, the component at `X ⊠ Y` is `a_X ⊠ b_Y` followed by the identification of `(X ⊠ Y)ᘁᘁ` with `Xᘁᘁ ⊠ Yᘁᘁ` from the componentwise duals (Tau Ceti `TauCeti.LinearTensor.instRigidCategory`), extended over finite biproducts. 12.5 would then prove that this is a pivotal structure and that the equivalence preserves it, and would cite the rigid structure on its `*Needs:*` line. The second is to drop the pivotal clause: the consumer, ModularCategoryCongruenceAndGalois §6.3, uses 12.5 only through pivot-free squared norms.

## R02 (P2) — The Check of 12.4 says a category need not be equivalent to its conjugates, but the identity functor of 12.1 is a monoidal equivalence C ≃ C^γ

The Check (lines 868–871) ends "so the two are not monoidally equivalent: a category need not be equivalent to its conjugates". 12.1 gives `C^γ` the same objects, morphisms, tensor product, unit and associator as `C`, so the identity functor is a monoidal equivalence from `C` to `C^γ`. It is only not `k`-linear. In the Check's own instance, compose that functor with the `ℂ`-linear equivalence of 12.4, `Model(ω)^γ ≃ Model(ω̄)`, where `ω̄ = ω⁻¹` for a normalised `μ₃`-valued representative. The result is a monoidal equivalence `Vec^ω_(C₃) ≃ Vec^(ω⁻¹)_(C₃)`, which acts on morphisms by complex conjugation and is additive but not `ℂ`-linear. What fails is `ℂ`-linear monoidal equivalence: the `ℂ`-linear classes are `H³(C₃, ℂˣ)/Out(C₃)`, and inversion acts on `H³ ≅ ℤ/3` by `(−1)² = 1`, so `[ω] ≠ [ω⁻¹]`. The supplier this section cites makes the same point. PresentationsOfMonoidalCategories (Summary, and §3.2) says that Galois-conjugate Fibonacci and Yang–Lee data are related by a semilinear monoidal equivalence but are not gauge equivalent. In a layer about the difference between `C` and `C^γ`, a reader will take "equivalent" at its word.

Write "so the two are not `ℂ`-linearly monoidally equivalent, although the identity functor of 12.1 composed with the equivalence above is a monoidal equivalence between them: a category need not be `k`-linearly equivalent to its conjugates". Cite the classification the Check uses, PresentationsOfMonoidalCategories §§3.2 and 3.4 or [EGNO] Remark 4.10.4, p. 78. Add PresentationsOfMonoidalCategories §§3.2 and 3.4 to the `*Needs:*` line of 12.4, marked as used by the Check only.

## C01 — The Lean pointer of 12.6 names a declaration that is only the underlying equivalence

12.6 asks for "the `k`-linear braided monoidal equivalence `Z(C)^γ ≃ Z(C^γ)`" and then gives "Lean: `Conjugate.centerEquivalence`" (line 893). In `Suggested.lean` that declaration is `Equivalence.refl` on `Center C`, an equivalence of categories, and `centerEquivalence_functor_linear` adds its linearity. Neither its monoidal nor its braided structure is stated, and neither is anything about pivotal structures, twists or induction. A reader who takes the pointer at its word would think the braided statement is already stated in Lean. Say "Lean: `Conjugate.centerEquivalence` (the underlying equivalence) and `Conjugate.centerEquivalence_functor_linear`". If the braided structure should be tested, a statement such as `Nonempty (centerEquivalence γ C).functor.Braided` would do it.

## C02 — Three of the four theorems `Suggested.lean` adds for Layer 12 close in one step and ask an implementer for nothing

`finrank_hom` (line 359) is proved by one `exact` with Mathlib's `rank_eq_of_equiv_equiv`. On a copy of the file, `homEquiv_smul` (line 316) closes with the single term `(congrArg (· • f) (γ.symm_apply_apply a)).symm`, and `centerEquivalence_functor_linear` (line 346) closes with `map_smul f r := rfl`. They check that the conjugate is defined as intended, and `homEquiv_smul` already says it pins the direction of conjugation. Mark the other two as sanity checks of the definition in the same way. Alternatively, replace them with statements of what Layer 12 is for, such as the braided structure in C01 or the 12.5 equivalence (C04).

## C03 — `leftDim_eq` is narrower than the statement of 12.3 it is listed for

12.3 states `dimL_(C^γ)(X) = γ(dimL_C(X))` "when `𝟙` has scalar endomorphisms", which the Conventions read as `Function.Bijective (algebraMap k (End 𝟙))` over a commutative ring. The Lean `leftDim_eq` (line 370) requires a field `k` with `[IsAlgClosed k]`, `[Abelian C]`, `[Simple (𝟙_ C)]` and finite-dimensional `End 𝟙`. It also assumes the same two instances again on `Conjugate γ C`, although 12.2 derives them from those on `C`. Either state it under the Conventions' scalar hypothesis, or say in 12.3 that the Lean is the algebraically closed case.

## C04 — The new line of the module docstring says the carrier of 12.5 does not exist at the pin, but the pinned Tau Ceti has the Deligne product

Under "Not stated here, because the carrier is a construction that does not exist at the pin", the line for Layer 12 (line 42) puts 12.5 among the statements whose carriers are missing. The pinned Tau Ceti declares `TauCeti.DeligneProduct k C D` (`Mat_` of `TauCeti.LinearTensor`) with its `Linear k` structure, its universal property `TauCeti.DeligneProduct.lift`, the componentwise monoidal and rigid structures, and finite semisimplicity (`TauCeti/CategoryTheory/Linear/DeligneProduct/`). So the `k`-linear equivalence `Conjugate γ (DeligneProduct k C D) ≌ DeligneProduct k (Conjugate γ C) (Conjugate γ D)` can be stated. For 12.4 the line is right: Tau Ceti has `FSymbols`, `RSymbols` and `FSymbols.Model` as a linear category, but no monoidal structure on `Model P`. Narrow the line to 12.4, or state 12.5.

## C05 — Two Checks of Layer 12 cannot tell the intended object from the plausible wrong one

The Check of 12.1 (line 807) uses `γ` with `γ(√2) = −√2`, so `γ⁻¹` also sends `√2` to `−√2`. With the opposite convention, where `a` acts as `γ(a) •`, one also gets `f = −√2 • g`, so this Check does not fix the direction that the paragraph above it says is fixed. One that does: take `γ(ζ₅) = ζ₅²` and `f = ζ₅ • g` in `C`. Then `f = ζ₅² • g` in `C^γ`, while the opposite convention gives `ζ₅³ • g`.

The Check of 12.6 (line 898) gives twists `1, 1, 1, −1`, which every `γ` fixes. A comparison that forgot to conjugate twists would pass it too. One that can fail: for the Fibonacci category the centre `Fib ⊠ Fib^rev` has twist `ζ₅² = e^(4πi/5)` on `τ ⊠ 1`. For `γ(ζ₅) = ζ₅²` (so `γ(√5) = −√5`), the conjugate centre has twist `ζ₅⁴` there, the Yang–Lee value.

## C06 — The new downstream-consumer entry lists only Layer 12 sections, but the consumer cites several others

Line 905–906 says ModularCategoryCongruenceAndGalois Layer 6 uses "12.1–12.3, 12.5 and 12.6". At this head that Layer 6 also cites PivotalSpherical §§6.1–6.2, 6.4, 6.8 and 11.4 (its §6.3 `*Needs:*` line). The roadmap's earlier layers cite §§2.1, 6.9, 10.1 and 11.1–11.5, and this list did not name the roadmap before. List the sections it uses.

## C07 — Layer 12 cites no source

No section of Layer 12 has a locator. The statements are deductions from 12.1 and the cited sections, and the text would be clearer if it said so. The literature does state the notion, and a reader should be pointed to it. [ENO] Remarks 3.6 and 8.26 consider the Galois images of the Yang–Lee category, and they note that Frobenius–Perron and global dimensions need not be Galois conjugate, which is the phenomenon of 12.3. A sentence at the head of Layer 12 citing them, and saying that the sections are deductions, would do.

## C08 — Untouched text: README, supplier contracts, "Traces and spherical structures": `TauCeti.leftDim_ne_zero_of_simple` does not exist at the pin

Line 973 names nondegeneracy as `TauCeti.leftDim_ne_zero_of_simple`. The pinned Tau Ceti has `TauCeti.leftDim_ne_zero_of_surjective` and `TauCeti.rightDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`) and no declaration of the first name. A separate pull request would replace the name.

## C09 — Untouched text: README 6.4, the "Split Deligne products" contract and the Layer 6 docstring line predate Tau Ceti's Deligne product

The pinned Tau Ceti realises most of 6.4. It has `TauCeti.DeligneProduct` with `TauCeti.DeligneProduct.lift` and `TauCeti.DeligneProduct.liftUnique` for the universal property, `TauCeti.LinearTensor.instMonoidalCategory` with `TauCeti.DeligneProduct.uncurryBifunctorMonoidal`, `TauCeti.LinearTensor.instRigidCategory`, and the semisimple instances. Yet the contract says "the universal property and monoidal/rigid structure remain those of 6.4" (line 997), and the module docstring lists the Deligne product as a missing carrier. A separate pull request would name these on an `*In Tau Ceti:*` line in 6.4, keeping its statement, and correct the two sentences.

## N01 — Layer 12 ends without `### Examples` and `### Dependencies`

Every other layer ends with both. A Dependencies paragraph would also record the edge to PresentationsOfMonoidalCategories that 12.4 adds.

## N02 — Three declarations of `Suggested.lean` are not named in the README

`Conjugate.of`, `Conjugate.homEquiv` and `Conjugate.centerEquivalence_functor_linear` appear only in the Lean file.

## Previous findings

The previous report on this folder reviewed another pull request (#6418, at 831061e). It had no finding.

- Its C01 (6.8 citing [EGNO] Theorem 8.18.1 for finite order) concerns text that pull request adds. That text is not at this head, so it does not apply.
- Its C02 (`TauCeti.leftDim_ne_zero_of_simple`): not repaired. The name still stands at line 973, which this change does not touch, so it is C08 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 12.1 semilinearity of `C → C^γ` | general `a`, `f` | `a•f = γ⁻¹(γa)•f = γ(a)⋆f`; Lean `homEquiv_smul` proves it | true | none |
| 12.1 `(C^γ)^δ ≃ C^(δγ)` | scalar actions | `δ⁻¹(a)` then `γ⁻¹`: `γ⁻¹δ⁻¹(a) = (δγ)⁻¹(a)` | true | none |
| 12.1 functoriality `F^γ` linear | `k`-linear `F` | `F(γ⁻¹(a)f) = γ⁻¹(a)F(f) = a⋆F(f)` | true | none |
| 12.1 Check `V ↦ k ⊗_γ V` | `b ⊗ cv = γ(c)b ⊗ v` | `id ⊗ γ⁻¹(a)f` sends `b⊗v` to `a·b ⊗ f v`: linear from `Vec^γ` | true | none |
| 12.1 Check `√2` | `γ(√2)=−√2`; inverse convention | `(−√2)⋆g = γ⁻¹(−√2)g = √2 g = f`; inverse convention also gives `f` | true, tests nothing | C05 |
| 12.2 Hom dimensions, FPdim | semilinear bijection of Hom; `frobeniusPerronDim` ℝ-valued | bases go to bases; `fusionCoeff` equal; based rings equal, so FPdim equal | true | none |
| 12.3 `dimL(C^γ) = γ(dimL C)` | `leftDim X = c•id` in `C` | `c•id = γ(c)⋆id`, so the scalar is `γ(c)`; Lean `leftDim_eq` proves the alg. closed case | true | C03 |
| 12.3 `ν_n` | `LinearMap.trace` at the pin | matrix entries `c_ij ↦ γ(c_ij)` in the same basis; trace `γ(ν_n)`; nonfree case `0 = γ(0)` | true | none |
| 12.3 `radfordIso` unchanged | trace characterisation of 6.7 | `c₁•R = c₂•M` in `C` iff `γc₁⋆R = γc₂⋆M` in `C^γ`; uniqueness gives the same iso | true | none |
| 12.3 pseudo-unitary iff | `dim C^γ = γ(dim C) = γ(FPdim C)`, `FPdim C^γ = FPdim C` | equal iff `γ` fixes `FPdim C` | true | none |
| 12.3 canonical structure iff | dims `γ(FPdim X)` versus `FPdim X`; nonzero simple dims | same dims on simples forces the same pivotal structure (torsor by characters) | true | none |
| 12.3 Check Fibonacci | `γ(√5)=−√5` | `γ(φ) = (1−√5)/2 = −φ⁻¹ ≈ −0.618`; dim `1+φ⁻² ≈ 1.382`, FPdim `1+φ² ≈ 3.618` | true | none |
| 12.3 Check Ising | dims `1,1,±√2` | `|σ|² = 2`, dim `= 4 = FPdim`; transported `dim σ = −√2 ≠ √2` | true | none |
| 12.4 `Model(P)^γ ≃ Model(γP)` | apply `γ` entrywise to matrices | `γ(γ⁻¹(a)M) = aγ(M)`; associator `P ↦ γ(P)`; R-symbols likewise | true | none |
| 12.4 bases give F-symbols `γ(P)` | relation `x = Σ P•y` in `C` | equals `Σ γ(P)⋆y` in `C^γ` | true | none |
| 12.4 Check `Vec^ω_(C₃)` | ω normalised `μ₃`-valued; conjugation on `H³ ≅ ℤ/3` | `ω̄ = ω⁻¹`; `Out(C₃)` acts by `(−1)² = 1`; identity functor `C ≃ C^γ` monoidal, not linear | false as written | R02 |
| 12.5 Hom map `(M⊗N)^γ → M^γ⊗N^γ` | relations in both | `(γ⁻¹a)m⊗n = m⊗(γ⁻¹a)n` both sides; `a⋆(m⊗n) = (a⋆m)⊗n` | true | none |
| 12.5 product pivotal structure | 6.4; Tau Ceti DeligneProduct; all READMEs | no definition found anywhere | unowned | R01 |
| 12.6 `Z(C)^γ ≃ Z(C^γ)` | half-braidings, `Center.instLinear` | same half-braidings; scalars `γ⁻¹(a)` on both sides; Lean linearity closes by `rfl` | true | C01 |
| 12.6 induction carried | 11.1 half-braiding via dual bases | dual bases are the same morphisms in `C` and `C^γ`; scalars read through `γ` cancel | true | none |
| 12.6 Check `Z(Vec(C₂))` | twists `θ_(g,χ) = χ(g)` | `1,1,1,−1`, fixed by every `γ`; unconjugated variant agrees | true, tests nothing | C05 |
| 6.4 (cited by 12.5; seeded sample) | [EGNO] Def. 1.11.1, Prop. 1.11.2(iv), p. 15 | Hom of `X⊠Y` is the tensor of Homs, as 6.4 states | supported | C09 |
| 6.7 (cited by 12.3; seeded sample) | [EGNO] Thm 7.21.7, p. 180 | `TrL(φ⁻¹)TrL(φδ⁻¹) = |X|²` characterises `δ` on simples | supports 6.7 | none |
| 11.3 (cited by 12.6; seeded sample) | [ENO] Theorem 2.15 | `Z(C)` fusion of dimension `dim(C)²` | supports 11.3 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.4 | PresentationsOfMonoidalCategories §0.1 | yes, main | yes: F- and R-symbols | |
| 12.4 | PresentationsOfMonoidalCategories §0.2 | yes, main | yes: entrywise base change `map f`, both structures | `γ(P) = P.map γ` |
| 12.4 | PresentationsOfMonoidalCategories §1.1 | yes, main | yes: `Model P` | |
| 12.4 | PresentationsOfMonoidalCategories §1.2 | yes, main | yes: monoidal structure | |
| 12.4 | PresentationsOfMonoidalCategories §1.3 | yes, main | yes: `Model P ⥤ Model (P.map f)` monoidal | |
| 12.4 | PresentationsOfMonoidalCategories §2.2 | yes, main | yes: extraction from bases | |
| 12.4 | PresentationsOfMonoidalCategories §2.3 | yes, main | yes: reconstruction | |
| 12.4 | PresentationsOfMonoidalCategories §2.4 | yes, main | yes: abelian comparison | |
| 12.4 | PresentationsOfMonoidalCategories §4.1 | yes, main | yes: braidings from R-symbols | |
| 12.4 | PresentationsOfMonoidalCategories §4.2 | yes, main | yes: extraction of R-symbols | |

- Downstream use: `C^γ` of a modular `C` over `ℂ` has S- and T-matrices `γ(S)`, `γ(T)` (ModularCategoryCongruenceAndGalois §6.1), 6 clauses: conjugate category → 12.1; braiding → 12.1; fusion → 12.2; spherical structure → 12.3; S-entries as traces of double braidings → 12.3 ("the trace of every endomorphism"); twist scalars → 12.1 semilinearity.
- Downstream use: `ε_γ(C ⊠ D) = ε_γ(C)ε_γ(D)` (ModularCategoryCongruenceAndGalois §6.3), 4 clauses: `(C⊠D)^γ ≃ C^γ⊠D^γ` monoidal → 12.5; `dim(C^γ) = γ(dim C)` → 12.3; `dim(C⊠D) = dim C·dim D` → that section itself; positivity → PivotalSpherical 6.9. No clause needs the pivotal clause of R01.
- Source locators checked against the text: [EGNO] Def. 1.11.1 and Prop. 1.11.2 (p. 15, `egno` lines 1224–1240); Thm 7.21.7 and Cor. 7.21.8 (p. 180, lines 8991–9006); Prop. 2.6.1, Remarks 2.6.2 and 4.10.4 (pp. 33–34 and 78, lines 2086–2104, 4225–4230); [ENO] Theorem 2.15 (line 273); Remarks 3.6 and 8.26 (lines 581–589, 1592–1600). Layer 12 itself carries no locator.
- Library declarations opened at the pins: `TauCeti.frobeniusSchurIndicator` (`Monoidal/Pivotal/FrobeniusSchur/Basic.lean`), `TauCeti.frobeniusPerronDim` (ℝ-valued, `Semisimple/FrobeniusPerron.lean`), `TauCeti.globalDim`, `CategoryTheory.Center.instLinear`, `CategoryTheory.Center.pivotalCategory`, `TauCeti.DeligneProduct` with `lift`, `liftUnique`, `LinearTensor.instMonoidalCategory`, `LinearTensor.instRigidCategory` (no pivotal structure), `TauCeti.FSymbols`, `RSymbols`, `FSymbols.Model` (no monoidal instance), `TauCeti.leftDim_ne_zero_of_surjective`; no conjugate or semilinear category in Mathlib or Tau Ceti.
- Record: no layer, section, heading or Lean declaration of the merge base is removed or retitled. Layer 12 and 8 declarations are added. The only changed old lines are the Summary's guide and the "From presentations" paragraph, each extended by one sentence.
- Fingerprint record: 37 PivotalSpherical units are classified editorial, and the check reads them so. Each changes only through the sentence added to the Summary's guide. Read at the merge base and at this head, no unit requires more.
- Automatic checks: all passed. Dependency check: `depcheck: 73 roadmaps, 261 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else. The Layer 12 declarations elaborate with proofs. On a copy of the file, `homEquiv_smul` and `centerEquivalence_functor_linear` close in one term each.
- Changes outside the folder: only ModularCategoryCongruenceAndGalois, which is this pull request's own, and its fingerprint record. The pull request's prose about PivotalSpherical (Layer 12, the type synonym, dimensions against FP dimensions, what `Suggested.lean` proves) agrees with this head.

Overlap check: read PresentationsOfMonoidalCategories (main), OcneanuRigidity (main and its open head), BraidedFusionAndModularData (main and its open head) and QuantumGroupModularData (main). None of them owns the conjugate category. PresentationsOfMonoidalCategories owns entrywise base change of F- and R-symbols (§0.2) and the semilinear remark (§3.2); 12.4 cites the base change and restates neither. The two other open pull requests that change this folder add no Layer 12 and merge cleanly with this head.

Source independence: changed passages only; 6 passages compared with 2 sources (eno, egno) and the supplier PresentationsOfMonoidalCategories §§0.2, 1.3, 3.2, none shared. The largest share is egno, 19 of 46 bracketed citations. Contents compared with egno, since a layer is added: independent (egno has no chapter on Galois conjugation, and Layers 2–11 are unchanged).

Research link: Layer 12 is the Galois conjugation of fusion categories that Etingof–Nikshych–Ostrik (2005, Remarks 3.6 and 8.26) use for the Galois images of the Yang–Lee category and the gap between global and Frobenius–Perron dimension. ModularCategoryCongruenceAndGalois Layer 6 consumes it for conjugate modular data. Based on `eno` and the README.

Scope: mainstream mathematics — Galois conjugates of fusion categories appear in Etingof–Nikshych–Ostrik, On fusion categories, Ann. of Math. 162(2) (2005) 581–642 (venue read on the journal's page), Remarks 3.6 and 8.26. The added sections are deductions from them and from this roadmap's Layers 6 and 11. No source of Layer 12 is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Error** in egno at Remark 2.6.2, p. 34: the source says the classification of Proposition 2.6.1 holds for the categories `Vec^ω_G` when the monoidal functors considered are additive; it should require `k`-linear functors: complex conjugation gives an additive monoidal equivalence `Vec^ω_(C₃) ≃ Vec^(ω⁻¹)_(C₃)` for ω generating `H³`; affects nothing.

## For the human reviewers

- none
