# Review of AdelicAlgebraicGroups (pull request #5162 at 5556c3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 512 changed lines since `d53a00b`. The eight new targets of §1.6 and §5.4 were recomputed one by one (every Check, every index and conjugation formula, the injectivity argument for the component bijection), the Tau Ceti and Mathlib declarations they name were opened at the pin, their citations of GlobalNumberFields, ReductiveGroups and ReductiveGroupsPartII were resolved on `main`, and the one new source locator ([Dasgupta–Kakde], §7.2.1, p. 44) was read in the arXiv text. There is no finding: the statements are true as written and every cited section and declaration states what it is cited for. Accepted, with two small corrections (an id shared with eight open pull requests; a hypothesis §1.6 does not need) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — Eight open pull requests also add a `§1.6` and a `§5.4` to this README, with other subjects; the second to merge renumbers its addition and its citations.

The tree-wide revisions #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each give this README headings `1.6` and `5.4` over text it already has (archimedean points; local factors of congruence levels), so the two ids would name different things after either merge. The description already states the order (this pull request is the one rebased, its sections taking the next free ids). Nothing more is needed here than that the citations of AA.5.4 in HilbertModularForms §§6.5–6.6 follow the renumbering when it happens.

## C02 — In the product-level target of §1.6, compactness and openness of `U_v` and `U^{(v)}` do not need `p_v(U) = U_v`.

The clause "if `U` is compact open with `p_v(U) = U_v`, then `U_v` is compact open in `G(F_v)` and `U^{(v)}` is compact open in `G^{(v)}`" (line 1164) makes an implementer carry a hypothesis for nothing. By the preceding target `ι_v` is a continuous closed embedding, so `U_v = ι_v⁻¹(U)` is open, and compact as a closed subset of the compact `U` transported back; `G^{(v)} = ker p_v` is closed, so `U ∩ G^{(v)}` is compact and open in `G^{(v)}`. The section's own `G_m` Check is an instance: there `p_3(U) = ℤ_3^× ≠ U_3`, and `U_3 = 1 + 3ℤ_3` is still compact open. Dropping "with `p_v(U) = U_v`" from that clause states what is true.

## N01 — The Checks and remarks of §1.6 point forward to AA.4.2, AA.4.4, AA.4.5, AA.5.2 and AA.5.3, and no *Needs* line says they are used by Checks and remarks only.

These are the levels of AA.5.2 (lines 1193, 1237), the coset count of AA.4.5 (line 1271), the identifications with AA.4.4 and AA.4.2 (line 1114) and the quaternion remark (line 1225). They must not enter a *Needs* line (§5.4 needs §1.6); a short "(used by the Checks only)" would tell a reader so.

## N02 — The downstream-consumer table has no row for HilbertModularForms §§6.5–6.6, which consume AA.5.4.

A row in the table's own form, naming the arithmetic groups, the component sets and the one-prime cosets of AA.5.4, would record it.

## N03 — The guide to the layers (line 56) still says Layer 5 works out "`GL₁`, `GL₂` over `ℚ` and definite quaternion groups".

Adding "and `GL₂` over a number field" would cover §5.4.

## Previous findings

The previous review of this head had no finding. Of its remarks: the id shared with open pull requests stands (C01); the unneeded hypothesis at line 1164 is not repaired (C02: the clause still reads "if `U` is compact open with `p_v(U) = U_v`"); its remark on the description is repaired: the description now reads "HilbertModularForms 6.5 newly cites AdelicAlgebraicGroups §§5.2 and 5.4, and 6.6 its §5.4 (5.4 new here); 6.7 cites AdelicAlgebraicGroups §§3.1 and 3.6", which agrees with the *Needs* lines of those sections; its three format notes stand (N01–N03).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.6 inclusions: `ι_v` homomorphism, centralizes `G^{(v)}`, closed embedding, `G ≃ₜ* G(F_v) × G^{(v)}` | `G_a`, `G_m/ℚ` at `p`; `GL₂(ℚ_p)` | `ι_p(p)` is `1` at `q ≠ p`, diagonal `p` is `p`; `[[1,1],[0,1]][[1,0],[1,1]] = [[2,1],[1,1]]`, reverse `[[1,1],[1,2]]` | holds; Checks true |
| 1.6 product levels: `p_v(U) = U_v` iff `U = ι_v(A)B`; conjugation formulas | `U = ker χ_3χ_5 ≤ ℤ̂^×`; `GL₂(ℤ̂)`, `x = ι_p(diag(p,1))` | `χ_3(−1)χ_5(2) = (−1)(−1) = 1`; `χ_3(−1) = −1`; `p_3(U) = ℤ_3^×`, `U_3 = 1+3ℤ_3`; `x⁻¹ι_v(g)x = ι_v(a⁻¹ga)` | holds; compact clause carries an unneeded hypothesis (C02) |
| 1.6 hyperspecial factors | `G_m/ℚ`; `GL_n`; `K₀(N)`, `N ≠ 𝒪_F` | `ℤ_q^×` unique hyperspecial (RG2.3.1, split tori); `p_5(U) = ℤ_5^× ≠ ker χ_5 = U_5`; `U_v = GL₂(𝒪_v)` iff `v ∤ N` | holds |
| 1.6 double cosets: `bU′_v ↦ ι_v(b)U′` bijective on `U_v aU′_v/U′_v` | `GL₂(ℤ̂)`, `a = diag(p,1)`; commutative `G`; `p_3(U)` for `U_3` | `p` lattices with columns `(p,0),(j,1)` plus `ℤ_p × pℤ_p`: `p+1`; `x = ι_v(p_v x)y`, `y` commutes with `ι_v(a)`; `ι_3(−1) ∉ U` | holds; fits `decompQuotientEquivOfInf` with `H′ = U`, `P = ι_v(G(F_v))` |
| 5.4 determinants, normality, indices | `N = 𝒪_F`; `ℚ`, `N = 4`, `3`; `ℚ(i)`, `(1+i)`, `(3)` | zero ring: one unimodular row; `2·3 = 6 = 4+2`; `q = 2`: `3`; `q = 9`: `10`; `(0,1)(a b; c d) = (c,d)`; `−1 ≢ 1 mod 3` | holds |
| 5.4 one-prime level change | `𝔮 ∤ N`, `𝔮 ∣ N`; `ℚ`, `N = 1, p`; `𝔮 = 5`, `diag(1,2)` | `ηgη⁻¹ = (a ϖb; ϖ⁻¹c d)`, `η⁻¹gη = (a ϖ⁻¹b; ϖc d)`; index `q+1` at `e = 0`, `q` at `e ≥ 1`; `ϖ·diag(ϖ⁻¹,1) = diag(1,ϖ)`; `d = 2 ≢ 1 mod 5` | holds; agrees with the two `diagGL` conjugation lemmas |
| 5.4 arithmetic groups `Γ_{g,U}` | `ℚ`; `ℚ(√3)`; `GL₂(ℤ̂)`; `diag(t,1)`, `diag(1,t)` | `diag(t,1)⁻¹ξ diag(t,1) = (α t⁻¹β; tγ δ)`: `β ∈ 𝔱`, `γ ∈ N𝔱⁻¹`; `2−√3 > 0`, units `±(2+√3)^n`; `diag(−1,1)`: index `2 = 2^{r₁}` | holds; equals `gl2Pos ⊓ Gamma0Component N 𝔱⁻¹` (`b ∈ 𝔞⁻¹`, `c ∈ 𝔞N` at `𝔞 = 𝔱⁻¹`) |
| 5.4 components: `det` bijection onto `F_+^×\𝔸_{F,f}^×/det U` | `ℚ`, `K(N)`, `K(3)`; `ℚ(√3)`, `ℚ(√2)`, `ℚ(√−5)` | `(ℤ/N)^×`; `h = 1, h⁺ = 2`; `N(1+√2) = −1`, `h⁺ = 1`; `h = 2`; `(ℤ/3)^×/{±1}` trivial; `g′ = γ g (g⁻¹vg)` | holds |
| 5.4 remark on [Dasgupta–Kakde] §7.2.1 | `(t) = (𝔱_λ𝔡)⁻¹` | `β ∈ 𝔱 = (𝔱_λ𝔡)⁻¹`, `γ ∈ N𝔱⁻¹ = 𝔱_λ𝔡N`, `δ ≡ 1 mod N`, determinant a totally positive unit | agrees with the source (Dasgupta–Kakde lines 1614–1622, printed p. 44) |
| 5.4 lift of unimodular rows "for finite `A/I`" | `A = ℤ`, `I = (5)`, row `(0,2)` | `(5,2)` is a bottom row: `3·2 − 1·5 = 1`; in general `SL₂` of a finite ring is elementary and elementary matrices lift | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6, local components | GlobalNumberFields Layer 4 | yes (`Completed/GlobalNumberFields` on main) | yes: finite adeles, placewise API | |
| §1.6, hyperspecial factors | ReductiveGroupsPartII §RG2.3.1 | yes | yes: *reductive-model*, `IsHyperspecialSubgroup`, `(O^×)^r` the unique hyperspecial subgroup of a split torus | also in Layer 1 Dependencies |
| §5.4, arithmetic groups | GlobalNumberFields Layer 1 | yes | yes: total sign map on `K^×` surjective | |
| §5.4, arithmetic groups | GlobalNumberFields Layer 4 | yes | yes: finite-idele description of ideals and the class group | |
| §5.4, components | GlobalNumberFields Layers 1, 2, 4, 7 | yes | yes: signs; moduli, ray class and narrow class groups; finite ideles; `rayClassQuotient` | also in Layer 5 Dependencies and the contract |
| §5.4, components | ReductiveGroups Layer 6 | yes | yes: simply connected predicate | as AA.4.2 cites it |

- Source locators checked against the text: 1 added by the change ([Dasgupta–Kakde] §7.2.1, printed p. 44 of arXiv:2010.00657v3). The seeded sample's targets §1.6 and §5.4 are the changed sections and were checked in full; its other targets lie in untouched text the change does not affect.
- Library declarations opened at the pin: all 72 names of the added lines found in the files the contract table gives; statements read for `finiteAwayContinuousMulEquiv`, `eventually_comap_mulSingle_eq_and_map_eval_eq`, `IsHyperspecialSubgroup`, `decompQuotientEquivOfInf`, `map_bijective_of_inf`, `GL2K0`, `GL2K1`, `level0`, `level1`, `principalLevel`, the two `diagGL` conjugation lemmas, the right-coset decomposition, `GL2K0.index_maximalIdeal_pow`, `Gamma0Component`, `finiteAdelicRowStabilizer`, `gl2Pos`, `componentGroup`, `ker_rayClassQuotient`, `toFractionalIdeal`.
- Internal citations resolved: AA.1.1 (reductive integral models), AA.1.2 (splitting, *restricted-product-comparison*), AA.1.5 (*local-congruence-levels*, conjugation), AA.3.4 (`levelArithmetic`, finite index), AA.4.2 (*strong-approximation-sufficiency*), AA.4.4, AA.4.5 (class sets), AA.5.2 (*number-field-congruence-levels*, `Γ_{g,U}` over `ℚ`).
- The roadmap as a record: no layer, item or id removed or retitled; the three deleted lines are Dependencies and contract lines that gain a sentence at their end; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: exit 0, 19 `sorry` warnings, nothing else. No change outside the pull request's three folders.
- Duplication: the pinned Tau Ceti has no place-`v` inclusion for a general group, no number-field `Γ_{g,U}`, no adelic one-prime level change and no component bijection; a search of the open pull requests and `main` for the component set `F_+^×\𝔸_{F,f}^×/det U` finds it only in this pull request (here and in its consumer HilbertModularForms).
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; hyperspecial subgroups are owned by ReductiveGroupsPartII §RG2.3.1 and cited here; nothing else shared.
- Downstream use (recorded for the consumer): forms at level `U` of HilbertModularForms §6.5, 4 clauses: `Γ_{g,U}` → AA.5.4 arithmetic groups; components and representatives `diag(t_λ,1)` → AA.5.4 components; `K(𝔫) ≤ K₁(𝔫) ≤ K₀(𝔫)` → AA.5.2 and Tau Ceti `level0`, `level1`, `principalLevel`; cosets at `𝔮` → AA.5.4 one-prime level change.

Source independence: changed passages only; 3 passages compared with 2 sources, none shared beyond formulas (the §5.4 remark against [Dasgupta–Kakde] §7.2.1; the definition of `Γ_{g,U}` against [Milne] Lemma 5.13, p. 57; the injectivity route of the component bijection against [Milne] p. 61); the only locator the change adds is [Dasgupta–Kakde], 1 of 1; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3–4 are the adelic reduction and approximation theory of Borel (1963) and Rapinchuk (2012); the new AA.5.4 gives the adelic `GL₂` levels, arithmetic groups and narrow-class components that Hilbert modular forms at general level use, the groups of Dasgupta–Kakde (2020), §7.2.1. Rests on the README and [Dasgupta–Kakde] §7.2.1.

## Not verifiable

- none

Automatic checks set aside as false positives: a Tau Ceti declaration (the continuity of the local projection of finite adelic points at a place, which exists at the pin and which the text labels as Tau Ceti's) was read as a name this roadmap claims to declare, because the roadmap's Lean file opens a namespace with the same last component.

## Source issues

- none

## For the human reviewers

- none
