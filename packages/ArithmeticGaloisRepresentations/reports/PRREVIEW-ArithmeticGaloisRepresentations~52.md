# Review of ArithmeticGaloisRepresentations (pull request #6712 at 774c744)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 373 changed lines since `4600424`. Every added passage of §§1.18, 1.19, 2.8, 2.9, 2.10 and 5.13a was checked, along with the §7.4 remark and the pointers added to §§1.2, 1.9, 2.2, the build guide, Scope and the supplier paragraphs. Every statement and Check was recomputed, every cited supplier section was opened on `main`, and the new source locators (Deligne 1973, 1.1 and 2.3; Khare–Wintenberger (I), §5.1; Calegari–Geraghty 2018, §8.4) were read; nothing false was found and no layer or item of `main` was lost. Accepted; three small corrections (the §1.19 decomposition map does not mention its finite-group counterpart, a short *Needs:* line in §5.13a, and an untouched page locator) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — For finite `Γ`, §1.19's decomposition map is the one RepresentationTheory/ModularCharactersAndBlocks §2.4 defines, and §1.19 does not say so

Without a comparison, a reader of either roadmap finds two decomposition maps on `G₀` of a finite group and no statement that they agree. ModularCharactersAndBlocks §2.4 defines `d : G₀(K[G]) → G₀(k[G])` by reducing stable lattices, for every `p`-modular system and finite `G`. It already records its agreement with ArithmeticGaloisDuality §R02.4.4. §1.19 (lines 1156–1170) defines the same reduction for every profinite `Γ` over `E/ℚ_ℓ` finite. For a finite `Γ` (discrete) and `K = E`, the two have the same basis and the same value `d[T] = [Λ_T/ϖΛ_T]`. The fix is one sentence after the first paragraph on the decomposition map: for finite `Γ`, `d` is ModularCharactersAndBlocks §2.4's decomposition map for the modular system `(E, O_E, k_E)`. This would mirror the identification §1.19 already makes with ArtinRepresentations §1.6.

## C02 — The *Needs:* line of §5.13a's function-field target (line 3846) cites only §5.13, though the target uses more

Its last clause identifies the `G`-valued notion with the linear one through a faithful representation. That clause rests on ReductiveGroups Layer 1 (faithful representations as closed immersions). The clause "the invariance statements of the number-field target" rests on the target above it. An implementer who reads the line alone does not see either input. Would "*Needs:* §5.13; the number-field target above; ReductiveGroups Layer 1" serve?

## C03 — Untouched text: §7.4's locator "Calegari–Geraghty 2018, §8.4, pp. 80–81" (line 4737) uses the arXiv pagination, which the References entry (lines 6443–6444) does not say

In arXiv:1207.4224v2, §8.4 starts on p. 80 and the trace condition is on p. 81. The Inventiones edition the entry names runs pp. 297–433, so a reader holding it cannot find p. 80. The entry for Khare–Wintenberger (I) already handles this case with the clause "locators use the preprint pagination"; the same clause would do here. The new remark cites §8.4 without a page and is fine. This is for a separate pull request.

## N01 — Names in code font that nothing declares under that form

`deRham_iff_potentiallySemistable` (lines 3825, 3883, 6360) is a name proposed in NoncommutativeAndEquivariantIwasawa §F.6.3; it is not a declaration. In §1.18, `cyclotomicPow ℓ 1` and `tateTwist ℓ ρ m` (lines 1099, 1102) are declared neither in `Suggested.lean` nor under that form in the pinned Tau Ceti, which has `TauCeti.cyclotomicPow` and `TauCeti.ContinuousRep.tateTwist` with other arguments. Prose ("the de Rham ⇔ potentially semistable theorem of §F.6.3") or the Tau Ceti names would fix this. Carried over in part from the previous review.

## N02 — §1.18 ("the Lean carries `ψ` with the hypothesis …", line 1098) and §2.8 ("on `G_K` the Lean reads them as …", line 2232) describe Lean forms that `Suggested.lean` does not contain

"A formal statement would carry …" says what is meant. Carried over.

## N03 — Untouched text: the References entry for Neukirch (line 6517) lists only Ch. VII, §§7–8

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9 (lines 1276, 1303, 1328, 1420). This is for a separate pull request. Carried over.

## Previous findings

The previous review read the same folder text at the head of #6292; this README is byte-identical to that one. That review had no finding (R) and no small correction. Its format notes:

- N01 (`deRham_iff_potentiallySemistable` in code font): not repaired; N01 above.
- N02 (§§1.18 and 2.8 describe Lean forms): not repaired; N02 above.
- N03 (Untouched text: Neukirch entry): not repaired; N03 above.

## Verified sound

| Statement | Instances tried, values computed | Result |
| --- | --- | --- |
| §1.18 twist laws: `M(2m/2)_ψ = M(m)`, composition, dual, `det` | `ψ^{2m} = χ_ℓ^m`; `ψ^kψ^{k'} = ψ^{k+k'}`; `(M⊗ψ^k)^∨ = M^∨⊗ψ^{−k}`; rank `r`: `det·ψ^{kr}` | Holds |
| §1.18 torsor under `μ_2(A)` | `η = ψ'ψ⁻¹`, `η² = χχ⁻¹ = 1` (`A` commutative); `M(k/2)_{ψ'} = M(k/2)_ψ(η^k)` | Holds |
| §1.18 canonical root, Hensel at `1` | `‖x−1‖ < ‖2‖²`: `ℓ⁻¹ < 1` (odd), `1/8 < 1/4` (`ℓ=2`); root within `‖2‖` of `1` is in `U_ℓ`; `−1 ∉ U_ℓ` | Holds |
| §1.18 Check: no root on `G_ℚ` | `ψ(c)² = 1`, `χ_ℓ(c) = −1`, so `2 = 0` in `A` would be needed | Holds |
| §1.18 Check: `ℓ = 3`, prime 7 | 7 splits in `ℚ(μ_3)`; `4² ≡ 5² ≡ 7 mod 9`; `4 ≡ 1`, `5 ≡ 2 mod 3` | Holds |
| §1.18 Check: `𝔽_q`, `±α` | `ψ(Frob)² = q`; `α ∈ O_E^×` extends to `Ẑ`; geometric Frobenius acts by `α⁻¹`; DeligneWeightsAndPurity §0.15: `V^{(q^{−1/2})}` | Holds |
| §1.19 `P_x = 1` for all `g` iff `x = 0` | `g = 1`: `(1−X)^{dim V} = (1−X)^{dim W}`; then equal charpolys, Brauer–Nesbitt on semisimplifications | Holds |
| §1.19 `d[V] = [Λ/ϖΛ]` | `Λ/(Λ∩V')` torsion-free (`ϖ^n x ∈ V'` gives `x ∈ V'`), free over a DVR, so the sequence splits and stays exact mod `ϖ` | Holds |
| §1.19 Check `ℤ/ℓ` | `v(ζ_ℓ − 1) = 1/(ℓ−1) > 0`; `d[χ] = d[1]`; `(1−ζX)/(1−X)` reduces to `1` | Holds |
| §1.19 Check unipotent | basis `e₁, ℓe₂`: matrix `(1 ℓa; 0 1)` reduces to the identity, while `ℤ_ℓ²` reduces to a nontrivial unipotent; both classes `2[1]` | Holds |
| §1.19 Check `𝔽_3` | traces `−3 ≡ 3 ≡ 0`; `(1+X)³ = 1+X³ ≠ 1−X³ = (1−X)³` | Holds |
| §2.8 restriction and reflection | `I_L = I_K ∩ G_L`; `I_K ⊆ G_L` for unramified `L`; `P_K ⊆ G_L` for tame `L` | Holds |
| §2.8 Check: `ℚ₂(√2)` | `e = 2 = p`; `G_0/G_1` has order prime to 2, so `G_1 = G` | Holds |
| §2.8 Check `Ẑ/ℤ` | `nx = m` forces `m ∈ nℤ`, so torsion-free; `x ≡ k mod nẐ`, so divisible; `Φ ↦ 0` | Holds |
| §2.8 Check `Φ ↦ ℓ` | a continuous character of `G_K` has compact image, inside `ℤ_ℓ^×`; `ℓ ∉ ℤ_ℓ^×` | Holds |
| §2.9 cocycle and conjugation | `(h,1)(φ̂,w̄)(h⁻¹,1) = (hφ̂ w̄(h)⁻¹, w̄)`; `φ̂(ww') = φ̂(w)w̄(φ̂(w'))` | Holds |
| §2.9 `φ̂ = 1` on `I_K`: values fixed, every `s` occurs | `φ̂(σw) = σ̄(φ̂(w)) = φ̂(w σ') = φ̂(w)`; `W_K = I_K ⋊ ⟨Φ⟩`, `Φ̄(s)` fixed by `I_K` | Holds |
| §2.9 Check: norm-one torus over `ℚ` | `2 · σ̄(2)⁻¹ = 2·(2⁻¹)⁻¹ = 4`; `{x : x⁻¹ = x} = {±1}`; `h s Φ̄(h)⁻¹ = s`: two classes | Holds |
| §2.10, `v ∤ ℓ` WD criterion | §2.4: `ρ(σ) = r(σ)exp(t(σ)N')`; `r(σ)` of finite order, commutes with `N'`; Jordan decomposition | Holds |
| §2.10 restriction at `v ∣ ℓ` | `L'_0⊗D_st,L → B_st⊗V` injective (§7.2); `dim ≥ dim V`, plus the §7.2 bound: equality | Holds |
| §2.10 locality route | `ρ(σ) ∈ 1+ℓ²M_n`: `v(α−1) ≥ 2`; `v(ζ_{ℓ^k}−1) = 1/(ℓ^{k−1}(ℓ−1)) ≤ 1`; prime-to-`ℓ` order: unit | Holds |
| §2.10 Checks | `η(I_2) = ±1` (ℓ odd); 11a1: `c₆ = 20008 ≡ −1 mod 11`, split; `η` of `ℚ(√−3)`: `−1 ∈ 1+2ℤ_2∖(1+4ℤ_2)` | Hold |
| §5.13a de Rham ⇔ pst, and KW (I) form | NoncommutativeAndEquivariantIwasawa §F.6.3 at `v ∣ ℓ`; §2.10 locality removes `v ∤ ℓ`; KW (I) §5.1 asks pst only above `ℓ` | Holds |
| §5.13a Check `⟨χ_ℓ⟩^s` | `g(a)/a = ψ(g)⁻¹χ(g)⁻ⁱ` takes finitely many values on inertia; `(ℓ−1)`-st power `⟨χ⟩^{(ℓ−1)(s+i)}` has infinite image | Holds |
| §5.13a Check `ℚ_ℓ(n)`, finite image | `D_cris = K₀·t^{−n}`, dimension 1; open kernel: finite ramification, trivial on `G_{K'}` | Holds |
| §5.13a function-field detection | `I_w = I_v` where `K'/K_C` is unramified, a cofinite set of places | Holds |
| §7.4 trace form weaker | `d=a−b`; even `n`, `ℓ≤n+1`: `d=ℓ−1`; odd `n`, `ℓ≤n`: `d=ℓ`; `ℓ=n+1`: `d=±n` only | Holds |
| §7.4 versus GlobalGaloisDeformationsPartII §0.2 | `(n²+d²)/2 − 1 = n(n−1)/2` gives `d² = 2−n`; complex: `(n+2)(n−1) = 0`; `n = 2`: `d = 0` | Holds |
| Seeded §1.9 (changed line) | DS, 6.12 on p. 523; BHKT, Def. 4.9 on p. 17; independence of the lattice at line 758, used by §1.19 | Holds |
| Seeded §2.10 | no source locator; PadicPeriodRings §§7.2–7.3 supply injectivity, dimension bounds, predicates and coefficient independence | Holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | EtaleCohomologyFoundations §F.4.0 | yes | yes: `TauCeti.ContinuousRep.baseChange` along a continuous coefficient map, built on `Representation.baseChange`; `baseChangeSelfIso`, `baseChangeTransIso` with their pure-tensor formulas | on main; in the untouched coefficient-extension paragraph (the change adds only the §1.18 pointer) |
| §2.8 | ClassFieldTheory Layer 9 | yes | yes: `inertiaToWeil` open embedding, `weilDegree` with kernel inertia | on main |
| §2.8 | LocalFieldsRamification | yes (completed) | yes: unramified extensions, Frobenius, `Gal(K^ur/K) ≅ Ẑ` | on main |
| §2.9 | ReductiveGroupsPartII RG2.5.2 | yes | yes: three forms, multiplication law, direct product when the action is trivial, the norm-one torus Check | on main |
| §2.10 | PadicPeriodRings §7.2 | yes | yes: injective comparison maps, dimension bounds | on main |
| §2.10 | PadicPeriodRings §7.3 | yes | yes: semistable predicate for any `ℚ_p`-space, coefficient independence, trivial representation | on main |
| §2.10 (text) | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes | yes: assumes pst with a finite Galois semistabilizing extension | not a need |
| §5.13a | PadicPeriodRings §§7.2–7.3 | yes | yes: de Rham predicate, stable lines `a·t^i` | on main |
| §5.13a | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes: de Rham ⇔ pst for finite-dimensional continuous representations over `p`-adic fields | on main |
| §5.13a | ReductiveGroups Layer 1 | yes | yes: comodules, faithful ⇔ closed immersion | on main |
| §1.18 Check | DeligneWeightsAndPurity §0.15 | yes | yes: half twist `V^{(q^{−1/2})}` | comparison, downstream |
| §1.19 | ArtinRepresentations §1.6 | yes | yes: `VirtualArtinRep` Grothendieck ring | comparison, downstream |
| §7.4 | IntegralHeckeAndGaloisDeterminants Layer 1 (§§1.2, 1.3, 1.7) | yes | yes for the algebraic reconstruction: semisimple realization over algebraically closed `k`, `d ≥ 1`, unique up to conjugacy (§1.2); over henselian local `A` with `D̄` split and absolutely irreducible, `ρ` unique up to conjugation (§1.3); GL pseudocharacters (§1.7) | on main; untouched paragraph on representations from determinants; continuity of `ρ` and splitness over a finite residue field are §7.4's own clauses |
| §7.4 | GlobalGaloisDeformationsPartII §0.2 | yes | yes: fixed dimension equals flag dimension at every infinite place | comparison |
| build guide, §§2.10, 5.13a | PadicHodgeTheory §3.8 | yes, at this head | yes: tensor stability, finite restriction, faithful test | downstream, this pull request |

- Record: the merge-base README and the head have the same 7 layers; no heading or item removed; each of the 12 deleted lines comes back extended; no section tag touched.
- Source locators checked against the text: 6 (Deligne 1973, 1.1 p. 507 and 2.3 p. 523; KW (I) §5.1 p. 7 of the preprint; CG 2018 §8.4 pp. 80–81 of arXiv v2; DS 6.12 p. 523; BHKT Def. 4.9 p. 17).
- Library declarations opened at the pins: Tau Ceti `inertiaSubgroup`, `wildInertiaSubgroup`, `exists_isArithFrobeniusLift`, `continuousLocalCyclotomicCharacter`, `jordanHolderMultiplicity`, `jordanHolderMultiplicity_eq_add_of_exact`, `weilDegree`, `inertiaToWeil`, `TauCeti.ContinuousRep.tateTwist`, `TauCeti.cyclotomicPow`; Mathlib `hensels_lemma`, `FreeAddCommGroup`. None of the new sections' objects is in Tau Ceti.
- Cross-roadmap citations resolved: 15, as in the table. No supplier README changed on `main` since the merge base.
- Dependency check: `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 20 `declaration uses sorry` warnings and nothing else. No declaration was added or restated, so no `#check` comparison or one-tactic probe was needed. The tool's lead that `isEnormous_symPower` dropped `[Fintype n] [DecidableEq n]` is a false positive: those binders belong to a section type variable `n` that the theorem's own `n : ℕ` shadows.
- Pull-request text: title and every prose sentence checked against the head: the seven sections, the pointers in existing parts, the §7.4 remark, "everything cited is on main or in this part", and the README being byte-identical to #6292's (diffed). No change outside the two folders.
- Downstream use: headline theorems and `Suggested.lean` unchanged; the new sections are definitions consumed by PadicHodgeTheory §3.8, whose clauses each cite a section that exists here.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. ArtinRepresentations shares the virtual classes over `ℂ`: the general ring is §1.19's, ArtinRepresentations is downstream, and §1.19 states the identification. The other two share nothing (NeronModels' semistability is of abelian varieties). Searched by object, on main and in the open heads: geometric representations, global semistability, L-parameter ramification and half twists have no other owner; finite-group decomposition maps are owned by RepresentationTheory/ModularCharactersAndBlocks §2.4 (C01). Open pull requests #6292 (the same text) and #5417 also change this folder; both merge cleanly.

Source independence: changed passages only; 6 passages compared with 3 sources (Deligne 1973 ×3, Khare–Wintenberger (I) ×2, Calegari–Geraghty 2018 ×1); no shared wording beyond formulas. Largest share of the changed passages' locators: Deligne 1973, 2 of 4. Arrangement not compared (no layer added, removed or reordered).

Research link: the new sections supply the hypotheses of Serre's conjecture and of automorphy lifting. §5.13a is the "geometric" condition of Khare–Wintenberger 2009 (I) §5.1, and §7.4's trace form is Calegari–Geraghty 2018 §8.4's oddness. §2.10 is the global semistability used with Fontaine's period rings (PadicPeriodRings). Rests on the README and those two texts.

## Not verifiable

- Ribet 1976, §2, p. 154 (on §1.9's rewrapped line, unchanged since `main`): not in the sources cache; not needed by the change.
- Khare–Wintenberger 2009 (II): settled as uncertified; not cited by the change.

## Source issues

- **Error** in Calegari–Geraghty 2018 (arXiv:1207.4224v2) at §8.4, p. 81: the source says that `Trace(c_v) ∈ {−1, 0, 1}` over any field of characteristic ≠ 2 gives formula (1), but in characteristic `n + 1`, `n` even, `c_v ↦ ±1` passes with `dim H⁰(F_v, ad⁰V) = n² − 1`; it should be the condition that the `±1`-eigenspace dimensions differ by at most one; affects a stated result.

## For the human reviewers

- none
