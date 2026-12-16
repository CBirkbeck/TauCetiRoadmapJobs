# Review of DeligneLusztigTheory (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** Changes are needed for three findings. First, if this part merges alone, main has two owners of Deligne–Lusztig induction and of Green's theory of `GL_n(𝔽_q)`: this roadmap and FiniteReductiveGroups, whose revision citing this roadmap stays in #3027. Second, `Suggested.lean` restates pinned Tau Ceti material behind private stand-ins, and two conjuncts of one of its targets are pinned theorems. Third, its claim that Harish-Chandra induction for `GL_n` is not at the pins is false, so the §2.2 (d) and §2.5 headlines can be stated but are missing. There are two small corrections and one format note carried over from the previous review, none blocking; a human should confirm how the ownership move is sequenced.

## R01 (P2) — After this pull request merges, Deligne–Lusztig induction and Green's theory of `GL_n(𝔽_q)` are owned twice on main, here and in FiniteReductiveGroups

A reader or a citing roadmap finds the same targets under two ids and two Lean namespaces, with nothing to say which one is authoritative. "This roadmap owns" (line 1068) lists Layers 1 and 2 in full. But `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md` on main states the same material, and so does its `Suggested.lean`:
- Its Layer 4, §§4.1–4.11 (lines 1058–1499), carries the titles and statements of §§1.1–1.11 here.
- Its Layer 5 (lines 1500–2053) states §§2.4 and 2.6–2.12 in its 5.2, 5.4–5.7 and 5.9–5.11, and its 0.4, 1.4 and 2.4 state §§2.1, 2.5 and 2.2.
- Its `Suggested.lean` declares `IsCuspidal`, `HasCuspidalValues`, `exists_cuspidal_of_regular` and `exists_regular_of_isCuspidal` (lines 136, 149, 174, 193). These are the statements this `Suggested.lean` makes under the same names in another namespace.

That README never mentions DeligneLusztigTheory. The revision that makes it cite this roadmap ("(b) is DeligneLusztigTheory §1.1", "This is DeligneLusztigTheory §1.3") is in #3027 and not in this part. The description says the rest of #3027 stays there.

Smallest change: carry #3027's revision of FiniteReductiveGroups (README and `Suggested.lean`, ids kept, each section citing this roadmap) into this part, so that ownership moves in one merge, and name it in the description. If the split must leave that revision in #3027, the description should say that FiniteReductiveGroups keeps these statements until the rest of #3027 merges, and a human then accepts the interim state.

## R02 (P2) — `Suggested.lean` restates pinned Tau Ceti theorems and definitions instead of using them

An implementer is sent to prove again what the library already proves. §2.9's pairing and §2.12 (a) are also stated through stand-ins that no library lemma applies to. Each of the following was opened at the pinned Tau Ceti commit f98bd9c:
- Conjunct 2 of `norm_isConj_bijective` (line 352) is `Matrix.GeneralLinearGroup.isConj_of_isConj_map` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Conjugacy/Descent.lean:93`). Written out against the pin, the conjunct closes with one `exact` of that lemma.
- Conjunct 1 is `AlgEquiv.exists_isConj_map_shintaniNorm` (`…/GeneralLinearGroup/TwistedRoot.lean:279`) for `AlgEquiv.shintaniNorm` (`…/GeneralLinearGroup/Shintani/Norm.lean:53`), δ·σ(δ)⋯σ^{ord σ−1}(δ). For σ the `q`-Frobenius this is `normGL` (line 344), and `frobGL` (line 338) is the entrywise action of σ.
- `stdChar` and `gelfandGraevCharacter` (lines 154, 160) restate a regular character of `U` and the character of `TauCeti.gelfandGraev` (`TauCeti/RepresentationTheory/CharacterTable/GLn/GelfandGraev.lean:76`, the representation induced from a character satisfying `TauCeti.UpperUnitriangularGroup.IsRegularChar`). Its degree is `TauCeti.finrank_gelfandGraev`.

ShortGRH/IntegralRepresentationsOfGeneralLinearGroups 7.5 (a) on main states the norm classes for every σ. §2.12 (a) (line 967) cites neither that section nor the pinned theorems.

Smallest change:
- In §2.12 (a), name the two pinned theorems (and 7.5 (a) there). Drop conjuncts 1–2 from `norm_isConj_bijective`, or mark them as checks against those theorems.
- State §2.12 (a)–(b) with `AlgEquiv.shintaniNorm` for the Frobenius in place of `normGL`/`frobGL`.
- State `gelfandGraevCharacter_pairing_self` for `(TauCeti.gelfandGraev χ).character`.
- Add these declarations to the "From Tau Ceti" contract (line 1124).

## R03 (P2) — Harish-Chandra induction from the standard Levi subgroups of `GL_n` is at the pins, so §2.2 (d) and §2.5 are statable headlines missing from `Suggested.lean`

The Hecke-algebra theorem of §2.5 is one of the results the Summary names, and it gets no formal statement. The docstring's reason (lines 66–78) is that standard parabolic subgroups of `GL_n` with their Levi projections, and so Harish-Chandra induction, are not at the pins. The pin has all three:
- `TauCeti.blockTriangularGroup F b` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Basic.lean:70`);
- `TauCeti.BlockTriangularGroup.diagBlocks F b`, the projection of the parabolic subgroup onto `∏ₐ GL {i // b i = a} F` (`…/UpperTriangular/Block/Basic.lean:113`);
- `Rep.harishChandraInd k P π`, with both adjunctions (`TauCeti/RepresentationTheory/HarishChandra/Basic.lean:71`).

Two probes elaborate against the pin, with no error. The first is `Rep.harishChandraInd ℂ (blockTriangularGroup F b) (BlockTriangularGroup.diagBlocks F b)`, as a functor `Rep ℂ (∀ a, GL {i // b i = a} F) ⥤ Rep ℂ (GL m F)`. The second is a twelve-line statement of §2.2 (d): `σ × σ ≅ V ⊞ W` with `V`, `W` simple and non-isomorphic, for `b = Prod.fst` on `Fin 2 × Fin d`, each factor pulled back along `Matrix.GeneralLinearGroup.reindex`. `TauCeti.TypeAHeckeAlgebra` is pinned, as the docstring itself says (line 78).

Smallest change: state §2.2 (d) and §2.5 against these declarations. For §2.5 that means `End_G(R_L^G σ^{⊠m}) ≅ H_m(q^d)` for `L = GL_d^m`, with the `m`-fold product written as an iterated `⊗` in `Rep ℂ L`, or at least Iwahori's case `L = T`, `σ = 1`. Then correct the bullets for §2.2, §2.5, §§2.6/2.8 and §2.12 (c) so that each names only what is still missing.

## C01 — The Downstream consumers section describes citations that are on neither main nor this pull request

Lines 1059–1064 say that FiniteReductiveGroups, BaseChangeAndGaloisRepresentationsForUnitaryGroups (for its 10.33d, 10.34, 14.2) and OrbitMeasuresOnAdelicGroups (for its 4.1) use given layers here. On main none of the three mentions DeligneLusztigTheory: the last two cite FiniteReductiveGroups. The citations described are in #3027's revisions of those roadmaps. Carry those revisions here, or word each line as what that roadmap would take from this one.

## C02 — Layer 2 does not cite the Hall-algebra form of Green's theory that Tau Ceti and ShortGRH/IntegralRepresentationsOfGeneralLinearGroups already have

IntegralRepresentationsOfGeneralLinearGroups Layers 4–5 and 7.3–7.5 on main, implemented at the pin, prove special cases of §§2.4, 2.7, 2.9 and 2.12. A contributor reading §§2.4–2.9 is not told this:
- cuspidality of Green's `τ_P` (`TauCeti.HallAlgebra.isCuspidal_greenTau`);
- irreducibility and the degree formula of `Ξ_c` for squarefree labels (`TauCeti.HallAlgebra.toClassFunction_labelChar_mem_irreducibleCharacters`, `toClassFunction_labelChar_one_mul_prod`), that is, the characters whose label has every partition equal to `(1)`;
- the Shintani lift of Hall-algebra class functions (`AlgEquiv.shintaniLift`).

These are more special statements, so this is no duplication. Name them in §§2.4, 2.7, 2.9 and 2.12 and in Scope and ownership.

## N01 — The Dudas–Michel locator in §1.1 gives the page of the definition but not of the models

In §1.1 (line 114), "Definition 14.2 and the models after it, p. 61": the models are on p. 62. Write "pp. 61–62". Carried over from the previous review; unchanged at this head.

## Questions for the author

- §2.12 (d) and `exists_shintaniCorrespondence` allow a sign `ε = ±1` with `A^d = 1`. For odd `d` the sign cannot be absorbed into `A`. IntegralRepresentationsOfGeneralLinearGroups 7.5 (c) gets `ε = +1` for cuspidal characters in prime degree. Does Shintani's theorem give `ε = +1` for every `χ` and every `d`? I could not read Shintani 1976 (no open copy).

## Verified sound

| Statement | Instances | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| §1.1 varieties | `GL₂`, `w = 1, s` | `X₁ = P¹(𝔽_q)`, `q+1` points; `X_s = P¹ ∖ P¹(𝔽_q)`, `χ_c = 2 − (q+1) = 1 − q` | agrees; page slip | N01 |
| §1.2 characters, Green functions | `GL₂`, both tori, at `1` and regular unipotent `u` | `Q_{T₁}(1) = q+1`, `Q_{T_s}(1) = 1−q`; `Q_{T₁}(u) = Q_{T_s}(u) = 1` | agrees | none |
| §1.3 character formula | `GL₂`, `T_s`, central `z` | `R_{T_s}(θ)(z) = (1−q)θ(z)`; cuspidal `−R`: `(q−1)θ(z)` = degree × central character | agrees | none |
| §1.4 inner product | `GL₂(𝔽₂) = SL₂(𝔽₂)`, nonsplit `T` | count `[θ′=θ] + [θ′=θ⁻¹]`: 2 at `θ = 1`; `R_T(1) = 1 − St`, norm 2 | agrees | none |
| §1.5 (a), (b), (d) | `G = T = 𝔾_m/𝔽₃`; `GL₂` | (a) 2 points against 4 (control); (b) `(Ind_B 1)^U = 2·1`; (d) `⟨St, R_{T₁}(1)⟩ = 1`, wrong variant 2 | agrees | none |
| §1.6 Steinberg | `U₃(q)`; `GL₃`, `s = diag(a,a,b)` | `St(1) = q³` (wrong sign `q³+2`); `⟨St,St⟩ = 2−1−1+1 = 1` (not 5); `St(s) = 3(q+1) − 2(q+2) + 1 = q` | agrees | none |
| §1.7 degree, sign | `GL₂`, `T_s` | `R_{T_s}(1)(1) = −(q−1) = ε_Gε_T·(q−1)(q²−1)/(q²−1)` | agrees | none |
| §1.8 regular character | `GL₂(𝔽₂)`, at `1` and `u` | at `1`: `3·½·(3 + (−1)(−3)/3) = 6 = |G|`; at `u`: `3·½·(1 − 1) = 0` | agrees, DudasMichel2015 Cor. 15.11 | none |
| §1.10 regular unipotent | `GL₂` | `Q_{T₁}(u) = Q_{T_s}(u) = 1` | agrees | none |
| §1.11 Gelfand–Graev | `GL₂` | `⟨Γ, R_{T₁}(θ)⟩ = +1`, `⟨Γ, R_{T_s}(θ)⟩ = −1 = ε_Gε_{T_s}` | agrees | none |
| † locators (39 marks) | statements of §§1.1–1.11 they support | statements tested in the rows above; DL 1976, DL 1983, Carter, Digne–Michel unreadable | not verifiable | none |
| §2.1 classes, pairs | `GL₂(𝔽₂)`; pairs, `n = 2` | `μ`-data: 3 = `k(GL₂(𝔽₂))`; pairs `½(q−1)q + ½(q²+q−2) = q²−1 = c₂` | agrees | none |
| §2.2 (b), (c), (d) | `P₂`; `GL₃`; `d = 1` | `|P₂| = (q−1) + (q−1)² = q(q−1)`; `GL₃` cuspidal: `(q−1)(q²−1)`, `−(q−1)`, `1`; `D = 1`, degrees `1, q` | agrees; (d) statable | R03 |
| §2.4 cuspidal `σ_θ` | `GL₂`, `θ` regular and not | degree `q−1`, elliptic value `−(θ(x)+θ(x^q))`; non-regular: `−R = α·St − α∘det` | agrees | none |
| §2.5 Hecke algebras | `GL₂`, `GL₃`, `σ = 1` | `T_s` eigenvalues `q, −1`; `1 + 2q(q+1) + q³ = (q+1)(q²+q+1)` flags | agrees; statable | R03 |
| §2.6 characteristic map | `GL₂`, `κ = 2·{1}` | `ch(h₂) = 1`, `ch(e₂) = St`; Gelfand–Graev pairing sign `= ⟨p_ν, e₂⟩` | agrees | none |
| §2.7 degree formula | `GL₂`; `GL₃`, `λ = (2,1)` | degrees `1, q, q+1, q−1`; `(2,1)`: `q(q+1)` | agrees | none |
| §2.8 uniformity | Coxeter torus, `n = 2` | `Q_{T_(n)}(1) = ∏_{i<n}(1−q^i) = 1−q`; (b) central `(q+1)θ̃ + (1−q)θ̃ = 2θ̃` | agrees | none |
| §2.9 generic | `GL₂` | `(q−1)(q−2)/2 + (q−1) + q(q−1)/2 = q² − q = ⟨Γ₂,Γ₂⟩` | agrees | none |
| §2.10 counting | `c₁`–`c₆` | `q^n − c_n = 1, 1, q, q, q²+q−1, q²`, all in `[0, q^{n−1}]`; `N*_q(3) = (q³−q)/3` | agrees | none |
| §2.11 Gauss sums | `n = 1, 2` | `n = 1`: `g₁`; `n = 2`: total `−q(q−1)g₂`, `w = −q·g₂` | agrees | none |
| §2.12 (a) fibres | `GL₂(𝔽₂) ⊂ GL₂(𝔽₄)` | fibres `30, 90, 60` (sum 180); `×6 = 180, 540, 360` = class sizes `1, 3, 2` × 180 | agrees | R02 |
| `exists_equiv_conjClasses_GL` | `n = 2`, `q = 2` | `μ(X+1) ∈ {(2),(1,1)}` or `μ(X²+X+1) = (1)`: 3 classes = `k(GL₂(𝔽₂))` | agrees | none |
| `card_semisimple_conjClasses_GL` | `n = 1, 2`, `q = 2` | `q − 1 = 1`; `q² − q = 2` = classes of `1` and of order 3 | agrees | none |
| `coeff_card_conjClasses_GL_mul_prod` | `N = 1, 2` | both sides `−1`; `c₁ = q−1`, `c₂ = q²−1` | agrees | none |
| `card_conjClasses_GL_bounds` | `n = 5` | `c₅ = q⁵ − q² − q + 1 ∈ [q⁵ − q⁴, q⁵]` for `q ≥ 2` | agrees | none |
| `isGeneric_and_finrank_of_isCuspidal` | `n = 1, 2` | `ϖ₀ = 1`, `ϖ₁ = q − 1` | agrees | none |
| `isCuspidal_iff_character_mirabolic` | `n = 2` | cuspidal restricts to the `(q−1)`-dimensional irreducible of `P₂`; principal series does not | agrees | none |
| `character_unipotent_of_isCuspidal` | `n = 2, 3` | `GL₂`: `q−1`, `−1`; `GL₃`: `(q−1)(q²−1)`, `−(q−1)`, `1` | agrees | none |
| `exists_cuspidal_of_regular` | `n = 2` | `HasCuspidalValues`: `(q−1)θ(z)`, `−θ(z)`, `0` split, `−(θ(x)+θ(x^q))` = `GL₂` table | agrees | none |
| `exists_regular_of_isCuspidal` | `n = 2` | `(q²−q)/2` cuspidals = `(q²−1−(q−1))/2` Frobenius orbits of regular `θ` | agrees | none |
| `exists_equiv_irreducibleCharacters_GL` | `n = 2`, `q = 2` | degrees `1, 2, 1`; `1 + 4 + 1 = 6 = |GL₂(𝔽₂)|` | agrees | none |
| `gelfandGraevCharacter_pairing_self` | `n = 1, 2` | `Γ₁` regular of `F^×`: `q − 1`; `n = 2`: `q² − q` | agrees; stand-in | R02 |
| `ncard_cuspidal_characters_GL` | `n = 2, 3` | `(q²−q)/2`; `(q³−q)/3` monic irreducible cubics | agrees | none |
| `ncard_generic_characters_GL` | `n = 2` | `q² − q` | agrees | none |
| `gaussSum_of_hasCuspidalValues` | `n = 1, 2` | as §2.11 | agrees | none |
| `norm_isConj_bijective` | `q = 2`, `d = 2` | 3 `Fr`-classes ↔ 3 classes; conjuncts 1–2 close with the pinned lemmas | agrees; duplicate | R02 |
| `card_norm_fiber_mul_card` | as §2.12 (a) | `30·6 = 1·180`, `90·6 = 3·180`, `60·6 = 2·180` | agrees | none |
| `shintaniLift_isometry` | `n = 1` | `N` onto, fibres `(q^d−1)/(q−1)`; both sides `|F^×|⁻¹Σ f·f̄′` | agrees | none |
| `shintaniLift_det` | any `n` | `det Nm(δ) = ∏ Fr^i(det δ) = N(det δ)` | agrees | none |
| `exists_shintaniCorrespondence` | `n = 1` | `ω ↦ ω∘N` onto `Fr`-fixed characters of `F′^×`; `A = 1`, `ε = 1` | agrees | none |
| R01: FiniteReductiveGroups on main | §§4.1–4.11, 5.1–5.11 there | titles of 4.k equal those of 1.k, `k ≤ 11`; four Lean declarations equal | duplicate owner | R01 |
| R02: pinned conjuncts | conjuncts 1–2 written against the pin | each closes with one `exact` of the pinned lemma | duplicate | R02 |
| R03: §2.2 (d) in Lean | `b = Prod.fst` on `Fin 2 × Fin d` | twelve-line statement elaborates; `d = 1`: `Ind_B 1 = 1 + St`, degrees `1, q` | statable, absent | R03 |
| N01 locator | DudasMichel2015 Def. 14.2 | definition p. 61, models p. 62 | page slip | N01 |

- Source locators checked against the text: 25 (DudasMichel2015 22, FulmanGuralnick2012 2, Geck2017 1). 24 agree; 1 page slip (N01).
- Unverified locators: 39 † marks, into Deligne–Lusztig 1976 and 1983, Carter 1985 and Digne–Michel 1991/2020. None could be read.
- Library declarations opened at the pin, all in Tau Ceti f98bd9c:
  - `Rep.harishChandraInd` (`TauCeti/RepresentationTheory/HarishChandra/Basic.lean:71`);
  - `TauCeti.blockTriangularGroup` (`…/UpperTriangular/Basic.lean:70`) and `TauCeti.BlockTriangularGroup.diagBlocks` (`…/UpperTriangular/Block/Basic.lean:113`);
  - `AlgEquiv.shintaniNorm` (`…/Shintani/Norm.lean:53`), `AlgEquiv.exists_isConj_map_shintaniNorm` (`…/TwistedRoot.lean:279`) and `Matrix.GeneralLinearGroup.isConj_of_isConj_map` (`…/Conjugacy/Descent.lean:93`);
  - `TauCeti.gelfandGraev` (`…/GLn/GelfandGraev.lean:76`), `AlgEquiv.shintaniLift` (`…/HallAlgebra/Shintani/NormClass.lean:67`) and `TauCeti.TypeAHeckeAlgebra` (`TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean:109`);
  - the six declarations of the supplier contract.
- Cross-roadmap citations resolved: 49 rows, one per section and cited roadmap (table below). All are found, and all state what is used.
- Automatic checks all passed. The dependency check prints the line below; there are no UPWARD, CYCLE or `moved:` lines.
- Elaboration of `Suggested.lean`: 19 `sorry` warnings and nothing else; no `set_option`. Five probes written against the pin elaborate after targeted builds of five Tau Ceti modules.
- Previous review (of #3027 at f9436a3): it had no finding. Its N01 is not repaired (line 114 unchanged), and its question on `ε` is kept.
- Description against the head: 22 sections (11 + 11), as stated. The dated sources of this folder run from 1955 to 2020, and every citation resolves at this head or on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ReductiveGroups Layers 7a–7e, 9E | yes, at this head | yes: `G^F`, Frobenius and Steinberg endomorphisms, Harish-Chandra functors | 9E extends 7a–7f, 7h, 7i |
| Conventions | CharacterTheory Layers 0, 3 | yes, on main | yes: class functions, pairing, virtual characters | |
| Layer 1 notation | ReductiveGroups §§7a.4, 7a.5, 7.5, Layers 4, 7c, 7e | yes, at this head | yes: rational Borel pairs, tori of type `w`, Jordan decomposition, centralisers, Harish-Chandra functors | |
| Layer 1 conventions | EtaleCohomologyFoundations §§F.2.5, F.3, F.4.5 | yes, at this head | yes: `H_c`, finiteness, rational realisation | |
| Layer 1 conventions | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head (line 7435) | yes: Lefschetz numbers of finite-order automorphisms, integers independent of `ℓ` | |
| 1.1 | ReductiveGroups §§7a.6, 7.4, Layers 7C, 9E | yes, at this head | yes: Lang torsor, Bruhat decomposition, cell coordinates, Steinberg endomorphisms | |
| 1.1 | SchemeAndStackFoundations §§1.1, 1.15 | yes, on main | yes: descent, torsors | |
| 1.2 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head | yes: *lefschetzIntegrality*, *lefschetzDevissage* (a), (d), *lefschetzJordanFormula* | |
| 1.3 | ReductiveGroups §7.5 | yes, at this head (line 3268) | yes: `C_G(s)°` reductive and rational, containing the tori through `s` | |
| 1.3 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head | yes: *lefschetzJordanFormula*; *lefschetzDevissage* (a), value on a finite scheme | |
| 1.4 | ReductiveGroups §§7a.6, 7.4 | yes, at this head | yes: Lang torsor, Bruhat decomposition | |
| 1.4 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head | yes: integrality; *lefschetzDevissage* (a)–(c); *lefschetzGroupActions* (b), (c) | |
| 1.4 | EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7 | yes, at this head | yes: `H_c`, quotient by a finite group, Künneth | |
| 1.5 | ReductiveGroups §7c.1, Layers 7a, 7b, 7c, 7e | yes, at this head | yes: transitivity, parabolics and Levis, Harish-Chandra functors, independence of the parabolic | |
| 1.5 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head | yes: *lefschetzGroupActions* (a), (c); *lefschetzDevissage* (a) | |
| 1.5 | EtaleCohomologyFoundations §§F.2.5, F.2.5a | yes, at this head | yes: `H_c` of a quotient by a finite group as a module | |
| 1.5 | InductionRestriction Layer 2 | yes, on main | yes: induced characters, Frobenius reciprocity | |
| 1.6 | ReductiveGroups §§7a.4, 7a.5, 7.5, 7c.1, Layers 7b–7d | yes, at this head | yes: rational Bruhat decomposition, tori of type `w`, centralisers, transitivity, Mackey theorem (7d) | |
| 1.6 | InductionRestriction Layer 3 | yes, on main | yes: Mackey decomposition | |
| 1.7 | ReductiveGroups §§7a.5, 7.5 | yes, at this head | yes: tori of type `w`, centralisers | |
| 1.8 | EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7 | yes, at this head | yes: quotient by a finite group, Künneth compatible with automorphisms | |
| 1.8 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head | yes: integrality, *lefschetzGroupActions* (a), (c) | |
| 1.9 | ReductiveGroups §7h.1 | yes, at this head | yes: cuspidal representations | |
| 1.10 | ReductiveGroups 7C.6 | yes, at this head (line 3426) | yes: regular unipotent elements | |
| 1.10 | EtaleDualityAndPerverseSheaves §7.6 | yes, at this head | yes: quotient formula, *lefschetzDevissage* (c) | |
| 1.11 | ReductiveGroups §§7i.1–7i.3, 7C.6 | yes, at this head | yes: regular characters, multiplicity one with connected centre, degenerate Gelfand–Graev and restriction, regular unipotents | |
| 2.1 | ClassicalArithmeticCompletion §3.59 | yes, on main | yes: similarity classified by invariant factors | |
| 2.1 | ReductiveGroups §7a.5 | yes, at this head | yes: rational maximal tori, twisted classes of `W` | |
| 2.1 | CharacterTheory §9.1 | yes, on main | yes: the four class families of `GL₂(𝔽_q)` | cited by a Check |
| 2.2 | ReductiveGroups Layers 7c–7e, §§7c.1, 7h.1–7h.3, 7i.2 | yes, at this head | yes: Harish-Chandra functors, Mackey, cuspidal support, endomorphism algebras, multiplicity one | |
| 2.2 | InductionRestriction Layers 0, 2–5 | yes, on main | yes: transitivity, Frobenius reciprocity, Mackey, intertwining numbers, Clifford theory | |
| 2.2 | CharacterTheory §3.6 | yes, on main (line 384) | yes: external tensor product, irreducibles of product groups | |
| 2.4 | ReductiveGroups §7a.5 | yes, at this head | yes: rational maximal tori, the Coxeter torus as the type of an `n`-cycle | |
| 2.4 | CharacterTheory §9.1 | yes, on main | yes: the cuspidal family of `GL₂(𝔽_q)` | cited by a Check |
| 2.5 | ReductiveGroups Layers 7b–7e, §§7c.1, 7h.3 | yes, at this head | yes: transitivity, endomorphism algebras of Harish-Chandra induced cuspidals | |
| 2.5 | TypeAHeckeAlgebras §§1.1, 1.2 | yes, on main | yes: quadratic relation (after `T ↦ √a·T`), semisimplicity criterion | |
| 2.6 | ReductiveGroups §7i.2 | yes, at this head | yes: multiplicity one | |
| 2.6 | SchurWeyl §§7.5–7.7 | yes, at this head | yes: `Λ`, Hall form, `p_μ`, `s_λ`, characteristic map | |
| 2.7 | SchurWeyl Layers 4, 7 | yes, at this head | yes: irreducible characters of `S_n`, `ch(f) = Σ f(μ)p_μ/z_μ`, `ch(χ^λ) = s_λ` | |
| 2.7 | CharacterTheory §9.2 | yes, on main | yes: the degrees and table of `GL₂(𝔽_q)` | cited by a Check |
| 2.8 | ReductiveGroups Layers 7c, 7d, §7c.1 | yes, at this head | yes: adjunction, Mackey theorem, transitivity, induction of virtual characters | |
| 2.8 | SchurWeyl Layer 4, §7.6 | yes, at this head | yes: `χ^λ`, `s_λ = Σ χ^λ(ν)p_ν/z_ν` | |
| 2.9 | ReductiveGroups §7i.2 | yes, at this head (line 4323) | yes: Gelfand–Graev multiplicity free with connected centre | |
| 2.10 | CharacterTheory Layer 2 | yes, on main | yes: irreducibles indexed by `Fin (Nat.card (ConjClasses G))` | |
| 2.11 | SemisimpleAlgebras Layer 1 | yes, on main | yes: Schur's lemma | |
| 2.11 | CharacterTheory §9.1 | yes, on main | yes: the four class families of `GL₂(𝔽_q)` | cited by a Check |
| 2.12 | ReductiveGroups Layers 7a, 7b, 7c | yes, at this head | yes: Lang's theorem (§7a.2), parabolics, `R_L^G = Ind_P^G ∘ Inf_L^P` | |
| 2.12 | InductionRestriction Layer 2 | yes, on main | yes: induced characters | |
| 2.12 | ClassicalArithmeticCompletion §3.56 | yes, on main (line 6348) | yes: rational canonical form | |

Overlap check: read FiniteReductiveGroups (on main and at #3027's head), ShortGRH/IntegralRepresentationsOfGeneralLinearGroups, PSHAlgebras and CharacterTheory, plus the pinned Tau Ceti `GL_n` files. Deligne–Lusztig induction and Green's theory are owned by FiniteReductiveGroups on main and claimed here (R01). Norm classes are stated in IntegralRepresentationsOfGeneralLinearGroups 7.5 (a) and proved in Tau Ceti (R02). The Hall-algebra `τ_P` and `Ξ_c` belong to that roadmap's Layers 4–5 (C02). PSHAlgebras only cites FiniteReductiveGroups.

Downstream use: §1.4 inner product formula, 6 clauses: `Y_U`, `R_T^G(θ)` → §§1.1, 1.2; `H_c` with finite group actions, Künneth, quotients → EtaleCohomologyFoundations §§F.2.5, F.2.5a, F.2.7; Lang torsor → ReductiveGroups §7a.6; Bruhat decomposition → ReductiveGroups §7a.4; dévissage, torus and affine-fibration formulas → EtaleDualityAndPerverseSheaves §7.6; pairing → `TauCeti.ClassFunction.characterPairing`. In Lean: not statable, correctly (no `ℓ`-adic cohomology at the pins).

Downstream use: §2.6 (d), the Harish-Chandra series of a label, 6 clauses: labels and pairs → §2.1; `ch_κ` → §2.6 (a), (b) from §§1.2, 1.4, 1.5 (a), 1.8; `s_λ`, Hall form, `f^λ = ⟨s_λ, p₁^k⟩` → SchurWeyl §§7.5–7.7; `σ_κ` → §2.4; `R_{L_κ}^G` and Harish-Chandra series → ReductiveGroups Layers 7c, 7h; multiplicity one → §1.11, ReductiveGroups §7i.2. In Lean: not statable, correctly (`ch_κ` needs Deligne–Lusztig characters).

Downstream use: §2.7 degree formula (`exists_equiv_irreducibleCharacters_GL`), 5 clauses: Green data → §2.6; `χ_λ` → §2.6 (d); degrees of `R_T^G(θ)` and Green functions → §§1.2, 1.3, 1.7 (a); hook lengths → `YoungDiagram.hookLength`, `YoungDiagram.ofPartition`; Schur specialisation → SchurWeyl Layers 4, 7. In Lean: stated as a bijection carrying the degrees.

`depcheck: 37 roadmaps, 144 edges, 0 problem(s)`

Source independence: 12 passages compared with 3 sources (DudasMichel2015 §§11, 13–15 against §§1.1–1.4, 1.6–1.8 and 2.5; FulmanGuralnick2012 §3 against §2.10; Geck2017 Example 2.13 against §2.8), none shared. The largest share is DeligneLusztig1976, with 15 of about 120 source mentions. Contents compared with DudasMichel2015: independent. Layer 1 follows its own dependency order and Layer 2 has no counterpart there. The text and table of contents of DeligneLusztig1976 could not be read.

Research link: Layer 1 is Deligne–Lusztig 1976, the basis of Lusztig's classification of the characters of finite reductive groups (DudasMichel2015 §15). Layer 2 is Green 1955, Kondo 1963, Shintani 1976 and Howlett–Lehrer 1980 for `GL_n(𝔽_q)`, used by FiniteReductiveGroups and IntegralRepresentationsOfGeneralLinearGroups on main. Rests on the README and DudasMichel2015.

## Not verifiable

- Deligne–Lusztig 1976 and 1983, Carter 1985, Digne–Michel 1991 and 2020 (all † locators): no open copy through the sources service (publisher pages only).
- Green 1955 and Brundan–Dipper–Kleshchev 2001: the publisher refused access, and no open copy was found.
- Kondo 1963 and Shintani 1976: the Project Euclid pages carry no open PDF.
- Howlett–Lehrer 1980, S. I. Gelfand 1970, Zelevinsky (LNM 869), Gelfand–Kazhdan 1975, Bernstein–Zelevinsky 1976, Gelfand–Graev 1962, Iwahori 1964, Macdonald, Lusztig–Srinivasan, Fong–Srinivasan, Feit–Fine, Maslen–Rockmore, Curtis, Solomon: no legal copy found.
- The description was read as it stood for this head; a later edit was not seen.

Automatic checks set aside as false positives: the four names that the citation check reports as Lean names declared nowhere are the roadmap names in the supplier headings (`TauCetiRoadmap.RepresentationTheory.CharacterTheory` and three others). The note on the bare `import Mathlib` concerns form only.

## Source issues

- none

## For the human reviewers

- Ownership: the earlier decision moves FiniteReductiveGroups' Deligne–Lusztig and Green sections to this general roadmap. Whether this part may merge before FiniteReductiveGroups' revision in #3027, leaving two owners on main in between (R01), is for a human to decide.
- FiniteReductiveGroups Layer 3 on main has the title of EtaleDualityAndPerverseSheaves §7.6, which this pull request adds and which §§1.2, 1.4 cite. That folder is outside this review; the same question of two owners may arise there.
- Not tested: the source with the largest share, Deligne–Lusztig 1976 (15 mentions), could not be read legally. Its wording and table of contents were not compared with Layer 1.
