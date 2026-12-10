# Review of QuaternionArithmetic (pull request #5144 at 389e90f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 328 changed lines since `280fad0`. I recomputed every statement and Check of the new §0.8 (the symbol algebra `ℍ[A,a,b]` over a commutative ring, its module and unit-group topologies, and `B̂`, `B̂^×` as restricted products), opened its roughly seventy pinned Mathlib and Tau Ceti citations and resolved its two roadmap citations, and found nothing that blocks acceptance. There are two small corrections (3.4's needs line does not list §0.8, although §0.8 says 3.4 takes `B̂^×` in its form; the unit-group comparison does not name the AdelicAlgebraicGroups AA.1.2 statement it is an instance of) and one format note on untouched text. Nothing new is left for a human beyond the standing note on Voight's share of the locators.

## C01 — §0.8 says 3.4 takes `B̂^×` and `Ô^×` in its form, but 3.4's needs line does not list §0.8

The closing sentence of §0.8 (README line 920, "This is the form in which 3.4 takes `B̂^×` and `Ô^×`") makes §0.8 a prerequisite of 3.4. But 3.4's *Needs:* line (line 1625) lists 3.1, 3.2, GlobalNumberFields Layers 4 and 6, CAC 7.72 and 7.78, AA.5.3 and §R18.5.16a, and not §0.8. Meanwhile 3.4 itself only writes `B̂ = B ⊗ 𝔸_{F,f}` and `Ô = O ⊗ ℤ̂`, and passes from `B^× \ J(B) / U(O)` to `B^× \ B̂^× / Ô^×` without a reference. So someone implementing 3.4 from its needs line does not learn that §0.8 supplies that identification.

The smallest repair is to append "§0.8 (`B̂^×` and `Ô^×` as restricted products)" to 3.4's *Needs:* line. This creates no cycle, since §0.8 needs only §0.1 and suppliers. If 3.4 is not meant to depend on §0.8, the sentence could instead read "the `B̂^×` and `Ô^×` of 3.4 are these groups".

## C02 — The unit-group comparison of §0.8 is the `GL_1(B)` case of AdelicAlgebraicGroups AA.1.2 and does not say so

The bullet at line 901 (`B̂^×` is isomorphic as a topological group to the restricted product of the `B_v^×` with respect to the `O_v^×`) and the ownership line 48 ("`B̂`, `B̂^×` as restricted products over the finite places") are the instance `G = GL_1(B)` of AdelicAlgebraicGroups AA.1.2 *restricted-product-comparison*. On main, that item states `G(𝔸_{F,f}) ≃ₜ* Πʳ v, [G(F_v), 𝓗(𝒪_v)]` for a finitely generated `H` with an integral model `𝓗`. AA.5.3 realises `GL_1(D)` with points `(D ⊗_F A)^×` and identifies the point topology at `𝔸_{F,f}` with the units topology of `D ⊗_F 𝔸_{F,f}`. This roadmap already consumes AA.5.3. As written, a reader sees two plans for one comparison.

The statements of §0.8 are correct, and its route through the pinned `ContinuousMulEquiv.restrictedProductUnits` is more direct. It also adds what AA does not state: the ring-level statement for `B̂`, and the integral structure `O_v` taken from the order. The smallest repair is one clause in §0.8, or in the ownership bullet, saying that this is the instance of AA.1.2 at `GL_1(B)` with the model given by `O`, proved here from the pinned restricted-product units. AA.1.2 would then be added to the AdelicAlgebraicGroups entry of the supplier contracts.

## N01 — Untouched text: the supplier contracts give library line numbers that have drifted

In *Exact supplier contracts*, line 238 places `map_star_of_algEquiv`, `reducedTrace_eq_of_algEquiv` and `normForm_eq_of_algEquiv` at "lines 106, 93, 114" of `Algebra/Quaternion/AlgEquiv.lean`. At the pin they are at 111, 98 and 120. Line 285 places `invMap_brauerGroupEquivBr_quaternionClass_eq_half_iff` at "line 79"; it is at 100. The declaration name and file are enough, so the line numbers would be dropped (for a separate pull request).

## Verified sound

| Statement (README line) | Instances tried | Values computed (both sides) | Result |
| --- | --- | --- | --- |
| §0.8 conventions (727–741): `k² = −ab`, `trd x = 2x₀`, `nrd x = x₀² − a x₁² − b x₂² + ab x₃²`; Mathlib's `star_mk`, `self_add_star'` at `c₂ = 0` | `ℍ[ℤ,−1,−1]`, `x = 1+i` | `k² = ijij = −i²j² = −ab`; `nrd(1+i) = 1 − a = 2`; pin `star_mk` gives `x₀ + c₂x₁`, so `x₀` at `c₂ = 0` | holds |
| Pinned Gram matrix and determinant (750–751) | `c₂ = 0` | pin: `diagonal ![2, 2a, 2b, −2ab]`; `det = −(c₃·discr c₁ c₂)² = −(4ab)² = −16a²b²` | holds |
| `nrd` is a monoid-with-zero hom, inverse formula, one-sided inverse two-sided, `t ∈ A^×` iff unit of `Q` (776–780) | `ℍ[ℤ,−1,−1]`, `t = 2` | `nrd 2 = 4 ∉ ℤ^×`, `2 ∉ ℤ^×`; `xy = 1 ⇒ nrd x nrd y = 1 ⇒ nrd x` unit `⇒ x` unit (pinned `isUnit_iff_normForm_isUnit`) | holds |
| `trd`, `nrd` conjugation invariant (781–782) | general | `trd((ux)u⁻¹) = trd(u⁻¹ux)`; `nrd(u)nrd(x)nrd(u⁻¹) = nrd x` (`A` commutative) | holds |
| `φ_*` semilinear; injective/surjective iff `φ` is; `trd(φ_*x) = φ(trd x)` (783–785) | `ℤ → ℤ[1/2]`, `ℤ → 𝔽₂` | coordinatewise `φ⁴`; `2φ(x₀) = φ(2x₀)`; pinned `normForm_map` | holds |
| Base change natural in `A'` (786–788) | pure tensor `t ⊗ x` | LHS `ψ(t)·(ψφ')_*x`, RHS `ψ(t)·φ''_*x`, `ψφ' = φ''` | holds |
| `tr σ(x) = trd x` for `σ : Q ≃ M₂(A)`, no hypothesis (790–793) | `A = 𝔽₂`, `ℍ[𝔽₂,1,1]` (no iso exists) and `ℤ[1/2]`, `ℍ[·,1,1]` via Check 2 | pinned adjugate: `σx + adj σx = trd(x)·1`; `adj X = tr X·1 − X`; Check 2 matrix: `tr = 2x₀` | holds |
| Invariance of `trd`, `nrd`, conjugation under `σ : Q ≃ ℍ[A,a′,b′]` without `2` regular (794–802) | `A = 𝔽₂`, `a = b = 1`, any `σ` | `c(x)σ(x) = d(x)·1`; at `σx = i`: `1`-coord `d = 0`, `i`-coord `c = 0`; `c(1) = 2−2`. `𝔽₂`: `trd ≡ 0`, `σ(x)² = σ(nrd x) = nrd x` | holds; pin's `h2 : IsRegular 2` not needed |
| `Q ≃ M₂(A)` only if `2, a, b ∈ A^×` (803–805) | `ℍ[ℤ,1,1]`, `ℍ[ℤ,−1,1]`, `A = 0` | Gram det `−16a²b²` vs matrix units `−1`; ratio `det(P)²`, so `16a²b²` a unit; `ℤ`: `16` not a unit; `A = 0` trivial | holds |
| `tr(ψ(φ_*x)) = φ(trd x)`, `det(ψ(φ_*x)) = φ(nrd x)` (805–807) | `ℤ → ℝ`, `ℍ[ℝ,1,1] ≃ M₂(ℝ)` | composite of the two rows above with pinned `det_apply_eq_normForm_of_algEquiv_matrix`, `normForm_map` | holds |
| Topology claims (809–840): module topology is the finest; `Quaternion` is an `abbrev`; `ℍ[ℝ]` norm topology is the module topology | pin | `moduleTopology = sInf{ContinuousSMul ∧ ContinuousAdd}`; `abbrev Quaternion` (Algebra/Quaternion.lean:696); `isModuleTopologyOfFiniteDimensional` needs `T2`, finite-dim over complete `𝕜` | holds |
| `t ↦ t·1` embedding, closed image if Hausdorff; `φ_*` an embedding, open map or homeomorphism when `φ` is (842–845) | `A = ℤ_p → ℚ_p` | coordinates `A → A⁴`, `t ↦ (t,0,0,0)`; image `A × {0}³` closed iff `{0}` closed; `φ⁴` | holds |
| `Units.val : Q^× → Q` embedding iff `A^× → A` is (849–855) | `A = ℝ` (yes), `A = 𝔸_{ℚ,f}` (no) | units topology `= induced(val) ⊓ induced(inv∘val)` (Constructions.lean); forward `x⁻¹ = nrd(x)⁻¹x̄`; backward first coordinate of `(t·1)⁻¹` is `t⁻¹` | holds |
| `Λ_v` subring iff `a, b ∈ R_v` (866–869) | `ℍ[ℚ,2,1/3]` at `v = 3` | `j² = b = 1/3 ∉ ℤ_3`, so not a subring; `ik = aj` needs `a ∈ R_v` | holds |
| `O_v^×` compact open in `B_v^×` (873–875) | Hurwitz `O`, `p = 2` | `O_v^× = O_v ∩ nrd⁻¹(R_v^×)`, closed in compact `O_v`, open; subspace = units topology on a field | holds |
| `O_v = Λ_v` a.e. (886–890) | Hurwitz vs Lipschitz | `r = 2`: `2O ⊆ Λ ⊆ O`, differ only at `2`; pinned `eventually_baseChange_le (hM : FG) (hN : span = ⊤)` | holds |
| `B̂ ≅ Πʳ(B_v, O_v)` as topological rings; `B̂^× ≅ Πʳ(B_v^×, O_v^×)` (891–911) | `F = ℚ` | pinned `piRestrictedProductContinuousMulEquiv [Finite n]` (open `U`), `restrictedProductCongrRight` (eventual `BijOn`), `restrictedProductUnits` (open `B i`) | holds; C02 |
| `∏ O_v^×` compact open; `Ô = ∏ O_v`, `Ô^× = ∏ O_v^×` (912–921) | `ℤ`, Hurwitz `O` | pinned `isCompact_integralSubgroup` (each `U i` compact); `O ⊗_ℤ ℤ̂ = O ⊗_R ∏R_v = ∏ O_v` (`O` f.g. projective) | holds; C01 |
| Check 1 (961–963) | `x = 1+i` | `x² = 2i`; `2i − 2(1+i) + 2 = 0`; `(1+i)(1−i) = 2`; `(1+i)j(1−i)/2 = (2k)/2 = k`; `nrd j = nrd k = 1` | true |
| Check 2 (964–968) | `ℍ[A,1,1]` | `IJ = [[0,1],[−1,0]] = −JI`; image `[[x₀+x₁, x₂+x₃],[x₂−x₃, x₀−x₁]]`; `det = x₀²−x₁²−x₂²+x₃²`; coordinate det `(−2)(−2) = 4` | true |
| Check 3 (969–971) | `𝔽₂`, `a = b = 1` | `ji = ij`; `trd = 0`; `nrd = Σx_i² = (Σx_i)²`; unit iff `Σx_i = 1` | true |
| Check 4 (972–973) | `ℍ[A,0,b]` | `nrd i = −a = 0`; `nrd(1+i) = 1`; `(1+i)(1−i) = 1 − i² = 1` | true |
| Check 5 (974–980) | `𝔸_{ℚ,f}` | `x_n − 1 = (p_n − 1)` at `p_n` lies in `ℤ_{p_n}`; `x_n⁻¹` has `1/p_n ∉ ℤ_{p_n}`; `x_n ∉ ∏ℤ_p^×` | true |
| Check 6 (981–987) | `ℍ[ℚ,−1,−1]` | `nrd((1+i+j+k)/2) = 4/4 = 1`; coordinates `1/2 ∉ ℤ_2`; pinned index `2`; `changeOrder` is the identity in every coordinate | true |
| 3.4 (sampled; touched by C01) `Cls O ≃ B^× \ B̂^× / Ô^×` ([V, 27.6.8], (27.6.9)) | Voight Lemma 27.6.8 | voight line 19702–19706, printed p. 457 (running head, line 19676): locally principal right ideals ↔ `B̂^×/Ô^×`, and `Cls O ↔ B^×\B̂^×/Ô^×` | locator exact |
| Headline theorems | `Suggested.lean` (unchanged by the diff) | 30 `sorry`'d declarations elaborate | unchanged |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.8 | GlobalNumberFields Layer 4 | yes, on main (`Completed/GlobalNumberFields/README.md`, "Layer 4: finite adeles") | yes: placewise API of `FiniteAdeleRing (𝓞 K) K`, projections, integral subrings, restricted-product condition, unit group | already a supplier (contracts, line 414) |
| §0.8 | ClassicalArithmeticCompletion §7.72 | yes, on main (§7.72 "Ideles and lattice gluing for an arithmetic order") | yes: `J(B)`, `U(Λ)` with `B_v = F_v ⊗ B`, `Λ_v = O_v ⊗ Λ` over a number field | already a supplier (contracts, line 403) |
| Layer 0 Dependencies (996), Ordering (3190) | the same two | as above | as above | — |

- **Library declarations opened at the pins** (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): every Mathlib and Tau Ceti name in §0.8 and its two new supplier entries (about 70), each with its namespace and stated hypotheses. Examples: `QuadraticMap.continuous` (`Topology/Algebra/QuadraticForm/Continuity.lean`, any `2`), `IsDedekindDomain.FiniteAdeleRing.not_isEmbedding_val` (`[Infinite (HeightOneSpectrum R)]`), `QuaternionAlgebra.map_star_eq_adjugate_of_algEquiv_matrix` (no hypothesis on `R`), `reducedTrace_eq_of_algEquiv` (`h2 : IsRegular 2`).
- **Source locators:** the diff adds none. Checked 1 from the sample, `[V, 27.6.8]` in 3.4. No other sampled target lies in changed or affected text.
- **Cross-roadmap citations resolved:** 2, both on main and both earlier suppliers. The citation resolver lists no unresolved cross-roadmap citation.
- **Dependency check** (`--movable`): `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Automatic checks:** the worker's gate flags only one backticked name in the README. My rerun also flags the five other roadmap folders of this pull request as changes outside the folder; both are set aside below. The diff touches nothing outside the six folders the pull request owns.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0 with 30 `declaration uses 'sorry'` warnings and no other message. The diff does not touch the file.
- **Record:** 11 layers at the merge base and at the head, none removed or retitled; 1 heading added (`0.8`), at the end of Layer 0 under the next free id; 0 lines removed.
- **Pull-request text:** title and description agree with the head for this folder ("0.8 The symbol algebra over a commutative ring"; README only; no Lean change; every cited roadmap on main).

Overlap check: read ArithmeticFuchsianGroups (open at this head and on main), AbelianVarietiesOverFiniteFields, HilbertModularForms, and also AdelicAlgebraicGroups and QuaternionicModularForms. AbelianVarietiesOverFiniteFields and HilbertModularForms share nothing with §0.8. ArithmeticFuchsianGroups §1.8 (this pull request) states `tr S(x) = place(trd x)` for its own real splittings: the case `A' = ℝ` of §0.8's coefficient-change trace identity, which it needs because it precedes this roadmap, so there is no second owner. AdelicAlgebraicGroups owns the general restricted-product comparison, of which §0.8's unit-group statement is an instance (C02). QuaternionicModularForms takes `D_f^×` from AA.5.3 and restates nothing of §0.8. No board package was listed.

Source independence: 4 passages compared (changed passages only) with 1 source, none shared beyond forced phrases ("restricted product … with respect to", "index 2"). The four were the finite-adele paragraph of §0.8 against voight 27.6.1–27.6.7 (lines 19654–19697), the units-topology bullet and Check 5 against voight 27.4.10 (lines 19488–19496), Check 6 against voight Lemma 11.1.2 (lines 7252–7256), and the conventions paragraph against the README's own Conventions. Largest share voight, 186 `[V, …]` locators of about 230. Contents not compared again: the diff adds, removes or reorders no layer.

Research link: Layers 5–7 give the Eichler mass and class number formulas and the Brandt matrices with which Dembélé and Voight (2013) compute Hilbert modular forms. Layers 8–9 give the Shimura curves `X_0(D;N)` and Rotger's (2004) polarized orders behind the LMFDB's Shimura-curve pages. §0.8 supplies the `B̂^×` of the idelic class-set dictionary 3.4 ([V, 27.6.8]). Rests on the README summary and its References.

## Not verifiable

- The survey of a third-party Lean development that the description names as the origin of the list of sections. It is not part of this folder and was not opened. Every name §0.8 uses is a pinned Mathlib or Tau Ceti declaration, checked above.
- The other sources (`pizer1976`, `eichler1955`, the LMFDB knowls, and the uncertified `ogg1983`, `vigneras1980`, `pizer1980`, `shimizu1965`, `alsina_bayer2004`) are not cited by any changed or affected passage.

Automatic checks set aside as false positives: the check that every backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged `toSubmodule_standardOrder`, which is the Tau Ceti theorem `TauCeti.QuaternionAlgebra.toSubmodule_standardOrder` at the pin (`NumberTheory/Quaternion/Order/Basic.lean`), cited as such. In my rerun, the check for changes outside the folder flagged the five other roadmap folders that this pull request revises; they are its own and each has its own review.

## Source issues

- none

## For the human reviewers

- Voight's book carries 186 of about 230 locators (README line 17 cites it by its numbering without saying the roadmap follows it). The arrangement was compared with its contents in earlier rounds; this diff adds no layer, so it was not compared again.
