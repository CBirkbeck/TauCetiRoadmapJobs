# Review of AdelicAlgebraicGroups (pull request #5162 at 5556c3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 512 changed lines since `d53a00b`. The eight new targets of §1.6 and §5.4 were checked one by one: each Check computed, every Tau Ceti and Mathlib declaration they name opened at the pin, their citations of GlobalNumberFields, ReductiveGroups and ReductiveGroupsPartII resolved on `main`, and the one new source locator (Dasgupta–Kakde, §7.2.1, p. 44) read in the arXiv text. There is no finding: the statements are true as written, the derivations go through, and every library name exists and states what it is cited for. Accepted, with three small corrections (an id clash with eight open pull requests, a hypothesis that §1.6 does not need, one sentence of the description) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — Eight open pull requests also add a `§1.6` and a `§5.4` to this README, with other subjects; the second to merge renumbers its addition and its citations.

The tree-wide revisions #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each give this README a `### 1.6 Archimedean points over a number field` and a `### 5.4 Local factors of congruence levels`. If this pull request merges second, its two sections and the citations of AA.5.4 in HilbertModularForms §§6.5–6.6 are renumbered.

## C02 — In the product-level target of §1.6, compactness and openness of `U_v` and `U^{(v)}` do not need `p_v(U) = U_v`.

The clause "if `U` is compact open with `p_v(U) = U_v`, then `U_v` is compact open in `G(F_v)` and `U^{(v)}` is compact open in `G^{(v)}`" (line 1164) reads as if the hypothesis were needed, so an implementer would carry it for nothing. By the preceding target `ι_v` is a continuous closed embedding, so `U_v = ι_v⁻¹(U)` is open and compact for every compact open `U`. `G^{(v)} = ker p_v` is closed, so `U ∩ G^{(v)}` is compact open in `G^{(v)}`. The `G_m` level of the first Check of that target shows this: there `p_3(U) ≠ U_3`, and `U_3 = 1 + 3ℤ_3` is still compact open. Dropping "with `p_v(U) = U_v`" from that half of the clause makes it say what is true. The converse half does not use the hypothesis either.

## C03 — The description says HilbertModularForms 6.5–6.7 cite AA.5.4, but 6.7 does not.

The sentence "HilbertModularForms 6.5–6.7 cite AdelicAlgebraicGroups 5.4 (new here) beside sections it already cited" does not match this head. The *Needs* line of HilbertModularForms §6.7 cites AdelicAlgebraicGroups §§3.1 and 3.6, and that layer's Dependencies say "§§6.5–6.6 use AdelicAlgebraicGroups §§5.2 and 5.4". The right text would be "HilbertModularForms 6.5 and 6.6 cite AdelicAlgebraicGroups 5.4 (new here); 6.7 cites its §§3.1 and 3.6".

## N01 — The Checks and proof text of §1.6 refer forward to AA.4.2, AA.4.4, AA.4.5 and AA.5.2, and no *Needs* line marks them.

These are the levels `K(N) ≤ K₁(N) ≤ K₀(N)` of AA.5.2 in the Checks at lines 1193 and 1237, the coset count of AA.4.5 at line 1271, and the identifications at line 1114. Listing them in a *Needs* line would close a cycle between Layers 1 and 5, because §5.4 needs §1.6. A short "(used by the Checks only)" would do.

## N02 — The downstream-consumer table does not name HilbertModularForms §§6.5–6.6, which consume AA.5.4.

A row in the table's own form, naming AA.5.4's arithmetic groups, component sets and one-prime cosets, would record it.

## N03 — The guide to the layers (line 56) still says Layer 5 works out "`GL₁`, `GL₂` over `ℚ` and definite quaternion groups".

Adding "and `GL₂` over a number field" would cover §5.4.

## Previous findings

The previous review of this folder (of another pull request's head) had no findings. Its one format note concerned a unit 4.15 that is not in this head: that unit is added by another open pull request, so the note does not apply here.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.6 inclusions: `ι_v` homomorphism, commutes with `G^{(v)}`, closed, `G ≃ₜ* G(F_v) × G^{(v)}` via `(g,y) ↦ ι_v(g)y` | `G_a`, `G_m/ℚ` at `p`; `GL₂(ℚ_p)` | `ι_v(g)y·ι_v(g′)y′ = ι_v(gg′)yy′`; `ι_p(p)` is `1` at `q ≠ p`, diagonal `p` is not; `[[1,1],[0,1]][[1,0],[1,1]] = [[2,1],[1,1]] ≠ [[1,1],[1,2]]` | holds; Checks true |
| 1.6 product levels: `p_v(U) = U_v` iff `U = ι_v(A)B`; conjugation formulas | `U = ker(χ_3(x_3)χ_5(x_5)) ≤ ℤ̂^×`; `GL₂(ℤ̂)`, `x = ι_p(diag(p,1))` | `(−1 at 3, 2 at 5)`: `χ_3(−1)χ_5(2) = (−1)(−1) = 1 ∈ U`; `ι_3(−1)`: `−1 ∉ U`; `p_3(U) = ℤ_3^×`, `U_3 = 1+3ℤ_3`; `x⁻¹ι_v(g)x = ι_v(a⁻¹ga)` | holds; hypothesis of compact clause unneeded (C02) |
| 1.6 hyperspecial factors | `G_m/ℚ`; standard `GL_n`; `K₀(N)` | split torus: `ℤ_q^×` unique hyperspecial (RG2.3.1); `U_q = ℤ_q^×` for `q ∉ {3,5}`, `p_5(U) ∋ 2`, `ι_5(2) ∉ U` | holds |
| 1.6 double cosets: `bU′_v ↦ ι_v(b)U′` bijective on `U_v aU′_v/U′_v` | `GL₂(ℤ̂)`, `a = diag(p,1)`; commutative `G`; `p_3(U)` in place of `U_3` | `p+1` index-`p` lattices: columns `(p,0),(j,1)` and `ℤ_p × pℤ_p`; `x = ι_v(p_v x)y`, `y ∈ U^{(v)}` commutes with `ι_v(a)` | holds; `HeckeCoset.map_bijective_of_inf` applies with `Δ = Δ′ = ι_v(G(F_v))` |
| 5.4 determinants, normality, indices | `N = 𝒪_F`; `ℚ`, `N = 4`, `N = 3`; `ℚ(i)`, `(1+i)`, `(3)` | zero ring: `ℙ¹` a point; `2·3 = 6 = 4+2`; `q = 2`: `3`; `q = 9`: `10`; `−1 ≢ 1 mod 3` | holds |
| 5.4 one-prime level change | `𝔮 ∤ N`, `𝔮 ∣ N`; `ℚ`, `N = 1, p`; `𝔮 = 5`, `diag(1,2)` | `η g η⁻¹ = (a ϖb; ϖ⁻¹c d)` at `𝔮`; index `q^e(q+1)/q^{e−1}(q+1) = q`, `e = 0`: `q+1`; `B(𝔽_q)/T(𝔽_q)` has `q` cosets; `d = 2 ≢ 1 mod 5` | holds |
| 5.4 arithmetic groups `Γ_{g,U}` | `ℚ`; `ℚ(√3)`; `GL₂(ℤ̂)`; `diag(t,1)` conjugation | `diag(t,1)⁻¹ξ diag(t,1) = (α t⁻¹β; tγ δ)`; `2±√3 > 0`, units `±(2+√3)^n`; `diag(−1,1) ∈ GL₂(ℤ)∖SL₂(ℤ)`, index `2 = 2^{r₁}` | holds; matches `gl2Pos ⊓ Gamma0Component N 𝔱⁻¹` |
| 5.4 components: `det` bijection onto `F_+^×\𝔸_{F,f}^×/det U` | `ℚ`, `K(N)`, `K(3)`; `ℚ(√3)`, `ℚ(√2)`, `ℚ(√−5)` | `(ℤ/N)^×`; `h = 1, h⁺ = 2`; `N(1+√2) = −1`, `h⁺ = 1`; `h = 2`; `(ℤ/3)^×/{±1}` trivial | holds; injectivity route `g′ = γ g(g⁻¹vg)` checked |
| 5.4 remark on [Dasgupta–Kakde] §7.2.1 | `(t) = (𝔱_λ𝔡)⁻¹` | `β ∈ 𝔱 = (𝔱_λ𝔡)⁻¹`, `γ ∈ N𝔱⁻¹ = 𝔱_λ𝔡N`, `δ ≡ 1`, det in `𝒪_F^*` totally positive | agrees with the source, printed p. 44 |
| 1.6 (seeded sample) | owned deductions, no source locator | statements checked as above | sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6, local components | GlobalNumberFields Layer 4 | yes (`Completed/GlobalNumberFields` on main) | yes: placewise finite-adele API, elements supported at one place | |
| §1.6, hyperspecial factors | ReductiveGroupsPartII §RG2.3.1 | yes | yes: *reductive-model*, `IsHyperspecialSubgroup`, split torus unique hyperspecial | also Layer 1 Dependencies |
| §5.4, arithmetic groups | GlobalNumberFields Layer 1 | yes | yes: total sign map surjective on `K^×` | |
| §5.4, arithmetic groups | GlobalNumberFields Layer 4 | yes | yes: finite-idele description of the class group | |
| §5.4, components | GlobalNumberFields Layers 1, 2, 4, 7 | yes | yes: signs; ray class groups and narrow class group; fractional ideal of an idele; `rayClassQuotient` with kernel `raySubgroup` | also Layer 5 Dependencies and the contract |
| §5.4, components | ReductiveGroups Layer 6 | yes | yes: simply connected predicate, `SLₙ` the simply connected form | as AA.4.2 already cites it |

- Source locators checked against the text: 2. [Dasgupta–Kakde] §7.2.1 is on printed p. 44 of arXiv:2010.00657v3 (Dasgupta–Kakde line 1608). [Rapinchuk] Theorem 2.3, p. 12 (rapinchuk line 565) is the strong approximation used through AA.4.2. The seeded sample's other targets lie in untouched text that the change does not affect.
- Library declarations opened at the pin: 72 names in the added lines, all found with the namespaces written. Statements read for those whose content the text uses: the adelic points at a place (`finiteLocalProjection`, `finiteAwayContinuousMulEquiv`), the product-level lemma, `IsHyperspecialSubgroup`, `decompQuotientEquivOfInf`, `map_bijective_of_inf`, the `GL_n` place lemmas, the three levels and their determinants, `GL2K0`, `GL2K1`, `lowerRight_surjective`, the index lemmas, the `diagGL` conjugation lemmas, `Gamma0Component`, `finiteAdelicRowStabilizer`, `gl2Pos`, the totally positive units, `componentGroup` and its lemmas, `rayClassQuotient`, `ker_rayClassQuotient` and `narrowEquivNarrowClassGroup`. File paths in the contract table match the pin.
- Internal citations resolved: AA.1.3 (functoriality), AA.1.4 (matrix comparison), AA.1.5 (conjugation, *local-congruence-levels*), AA.3.4 (`levelArithmetic = G(F) ∩ xUx⁻¹`, finite index), AA.4.2 (*strong-approximation-sufficiency*), AA.4.4 (place splitting), AA.4.5 (left-coset degree, the `p+1` and Iwahori Checks, class sets) and AA.5.2. All agree with the new text.
- Consumers: HilbertModularForms §§6.5–6.6 use the determinants, the conjugation and finite-index clauses, the component bijection with its disjoint union, the `K(𝔫)` ray class identification and the `K₀` one-prime cosets of AA.5.4, all stated there.
- The roadmap as a record: no layer, item or id removed or retitled. The three deleted lines are Dependencies and contract lines that gain a sentence at their end. `Suggested.lean` is unchanged.
- Automatic checks: one form hit, set aside below. Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error. No change outside the three folders of the pull request.
- Duplication: the pinned Tau Ceti has no general place-`v` inclusion, number-field `Γ_{g,U}`, one-prime level change or component bijection. No roadmap on main or in an open pull request states the component bijection.
- Overlap check: read ReductiveGroupsPartII, GlobalFields and AdelicUnitaryGroupsAndAlgebraicModularForms, plus HilbertModularSurfaces and HilbertModularForms as consumers. Hyperspecial subgroups are owned by ReductiveGroupsPartII §RG2.3.1 and cited here. AdelicUnitaryGroupsAndAlgebraicModularForms uses place-`v` inclusions for its own unitary groups only. HilbertModularSurfaces indexes components by narrow classes by convention. Otherwise nothing is shared.

Downstream use (incremental review, recorded for the consumer): `S_k(U)` of HilbertModularForms §6.5, 4 clauses: `Γ_{g,U}` → AA.5.4 arithmetic groups; components → AA.5.4 components; `K(𝔫)`, `K₁(𝔫)`, `K₀(𝔫)` → AA.5.2 and Tau Ceti `level0`, `level1`, `principalLevel`; Hecke cosets at `𝔮` → AA.5.4 one-prime level change.

Source independence: changed passages only; 7 passages compared with 4 sources, none shared beyond formulas. The passages are the §5.4 remark against [Dasgupta–Kakde] §7.2.1; the §5.4 injectivity route against [Milne] pp. 57 and 61; the definition of `ι_v` and the description of local families against [Borel] §1.2; the strong-approximation step against [Rapinchuk] Theorem 2.3; and the definition of `Γ_{g,U}` against [Milne] Lemma 5.13. The only new locator is [Dasgupta–Kakde] (1 of 1). The arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel (1963) and Arthur (2005). The new AA.5.4 gives the adelic `GL₂` levels, arithmetic groups and narrow-class components on which HilbertModularForms §§6.5–6.6 build Hilbert modular forms at arbitrary level. These are the level groups of Dasgupta–Kakde (2020), §7.2.1, in the Brumer–Stark proof. This rests on the README, those consumer sections and [Dasgupta–Kakde] §7.2.1.

## Not verifiable

- none

Automatic checks set aside as false positives: a Tau Ceti declaration (the continuity of the finite local projection at a place, which exists at the pin and which the text labels as Tau Ceti's) was read as this roadmap's own name, because `Suggested.lean` opens a namespace with the same last component (`AdelicPoints`).

## Source issues

- none

## For the human reviewers

- none
