# Review of QuaternionArithmetic (pull request #5144 at 15d8cfd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 328 changed lines since `280fad0`. The folder is unchanged since the previous review's head, so I recomputed every statement and Check of the new §0.8 (the symbol algebra `ℍ[A,a,b]` over a commutative ring, its module and unit-group topologies, `B̂` and `B̂^×` as restricted products), opened the pinned Mathlib and Tau Ceti declarations it names, and resolved its two roadmap citations; nothing blocks acceptance. Two small corrections from the previous review still stand (3.4's needs line does not list §0.8; the unit-group comparison does not name the AdelicAlgebraicGroups statement it is an instance of), with one format note on untouched text. Nothing new is left for a human beyond the standing note on Voight's share of the locators.

## C01 — §0.8 says 3.4 takes `B̂^×` and `Ô^×` in its form, but 3.4's needs line does not list §0.8

Not repaired since the previous review (the text is unchanged). The closing sentence of §0.8 (README line 920, "This is the form in which 3.4 takes `B̂^×` and `Ô^×`") makes §0.8 a prerequisite of 3.4, and 3.4 passes from `B^× \ J(B) / U(O)` to `B^× \ B̂^× / Ô^×` (lines 1615–1616) without a reference. Its *Needs:* line (line 1625) lists 3.1, 3.2, GlobalNumberFields Layers 4 and 6, CAC 7.72 and 7.78, AA.5.3 and §R18.5.16a, and not §0.8, so an implementer of 3.4 is not told where that identification is stated.

The smallest repair is to append "§0.8 (`B̂^×` and `Ô^×` as restricted products)" to 3.4's *Needs:* line; §0.8 needs only §0.1 and suppliers, so no cycle arises. If 3.4 is meant to stay independent, the sentence of §0.8 could read "the `B̂^×` and `Ô^×` of 3.4 are these groups" instead.

## C02 — The unit-group comparison of §0.8 is the `GL_1(B)` case of AdelicAlgebraicGroups AA.1.2 and does not say so

Not repaired since the previous review. The bullet at line 901 (`B̂^×` is isomorphic as a topological group to the restricted product of the `B_v^×` with respect to the `O_v^×`) and the ownership bullet at line 40 are the instance `G = GL_1(B)` of AdelicAlgebraicGroups AA.1.2 *restricted-product-comparison*, which on main states `G(𝔸_{F,f}) ≃ₜ* Πʳ v, [G(F_v), 𝓗(𝒪_v)]` for an integral model `𝓗`; AA.5.3, which this roadmap already consumes, identifies the point topology of `GL_1(D)` at `𝔸_{F,f}` with the units topology. A reader meets two plans for one comparison with no link between them.

The statement of §0.8 is correct, its route through the pinned `ContinuousMulEquiv.restrictedProductUnits` is direct, and it adds the ring-level statement for `B̂` and the integral structure taken from the order, which AA does not state. One clause would do: that this is the instance of AA.1.2 at `GL_1(B)` with the model given by `O`, proved here from the pinned restricted-product units; AA.1.2 then joins the AdelicAlgebraicGroups entry of the supplier contracts.

## N01 — Untouched text: the supplier contracts give library line numbers that have drifted

In *Exact supplier contracts*, line 238 places `map_star_of_algEquiv`, `reducedTrace_eq_of_algEquiv` and `normForm_eq_of_algEquiv` at "lines 106, 93, 114" of `Algebra/Quaternion/AlgEquiv.lean`; at the pin they stand at 111, 98 and 120. Line 285 places `invMap_brauerGroupEquivBr_quaternionClass_eq_half_iff` at "line 79"; it is at 100. The name and file suffice (for a separate pull request).

## Verified sound

| Statement (README line) | Instances tried | Values computed (both sides) | Result |
| --- | --- | --- | --- |
| §0.8 conventions (727–741) | `ℍ[ℤ,−1,−1]`, `x = 1+i` | `k² = ijij = −i²j² = −ab`; `nrd x = 1 − a = 2`; pin `star_mk` first coordinate `x₀ + c₂x₁ = x₀` at `c₂ = 0` | holds |
| Gram matrix and determinant (750–751) | `c₂ = 0` | `trd(i²) = 2a`, `trd(j²) = 2b`, `trd(k²) = −2ab`; product `2·2a·2b·(−2ab) = −16a²b²`; pin `−(c₃·discr)² = −(4ab)²` | holds |
| Polar identity (758) | general | `xȳ + yx̄ = trd(xȳ)`; `nrd(x+y) − nrd x − nrd y` the same | holds |
| `nrd` on `Q` and `Q^×`; one-sided inverse; `t` unit of `Q` iff of `A` (776–780) | `t = 2` in `ℍ[ℤ,−1,−1]` | `nrd 2 = 4 ∉ ℤ^×`; `xy = 1 ⇒ nrd x·nrd y = 1`; `nrd t = t²` | holds |
| Conjugation invariance (781–782) | general | `trd(u(xu⁻¹)) = trd((xu⁻¹)u)`; `nrd u·nrd x·nrd u⁻¹ = nrd x` | holds |
| `φ_*` semilinear, injective/surjective with `φ`, trace compatible (783–785) | `ℤ → 𝔽₂`, `ℤ → ℤ[1/2]` | coordinatewise `φ⁴`; `φ(2x₀) = 2φ(x₀)`; `t ↦ t·1` recovers `φ` | holds |
| Naturality of base change (786–788) | `y = t ⊗ x` | both sides `ψ(t)·(ψφ)_*x` | holds |
| `tr σ(x) = trd x` for `σ : Q ≃ M₂(A)` (790–793) | Check 2 at `A = ℤ[1/2]` | `σx + adj σx = trd(x)·1`, `adj X = tr X·1 − X`; Check 2: `(x₀+x₁) + (x₀−x₁) = 2x₀` | holds |
| Invariance under `σ : Q ≃ ℍ[A,a′,b′]` without `2` regular (794–802) | `σx = i`; `x = 1`; `A = 𝔽₂` | `c(x)·i = d(x)·1` gives `c = d = 0`; `c(1) = 2 − 2`; `c` linear, zero on a basis | holds; pin's `h2 : IsRegular 2` not used |
| `Q ≃ M₂(A)` only if `2, a, b ∈ A^×` (803–805) | `ℍ[ℤ,1,1]`; zero ring | Gram det of `tr(XY)` in matrix units `−1`; `−16a²b² = −det(P)²`; over `ℤ`, `16` not a unit | holds |
| `tr(ψ(φ_*x)) = φ(trd x)`, `det = φ(nrd x)` (805–807) | `ℤ → ℝ`, `a = b = 1` | composite of the two rows above with pinned `normForm_map` | holds |
| Topology on `Q` (809–840) | pin | `equivFunHomeomorph` over any topological semiring with finite basis; `QuadraticMap.continuous` needs `Module.Finite`, no `2`; `isModuleTopologyOfFiniteDimensional` needs `T2Space` | holds |
| `t ↦ t·1` embedding; `φ_*` embedding, open or homeomorphism with `φ` (842–845) | `ℤ_p → ℚ_p` | image `A × {0}³`, closed iff `{0}` closed; `φ⁴` open, as `ℤ_p` is open | holds |
| `Units.val` on `Q^×` embedding iff on `A^×` (849–860) | `ℝ` (yes), `𝔸_{ℚ,f}` (no) | forward: `x⁻¹ = nrd(x)⁻¹x̄`; backward: first coordinate of `(t·1)⁻¹` is `t⁻¹` | holds |
| `Λ_v` a subring iff `a, b ∈ R_v` (866–869) | `ℍ[ℚ,2,1/3]`, `v = 3` | `j² = 1/3 ∉ ℤ_3`; `i² = a`, `k² = −ab`, `ik = aj` | holds |
| `O_v = Λ_v` almost everywhere (886–890) | Hurwitz, Lipschitz | `2O ⊆ Λ ⊆ O`, equal away from `2`; pin `eventually_baseChange_le (hM : M.FG) (hN : span = ⊤)` | holds |
| `B̂ ≅ Πʳ(B_v, O_v)`; `B̂^× ≅ Πʳ(B_v^×, O_v^×)` (891–909) | `F = ℚ` | pin: `piRestrictedProductContinuousMulEquiv [Finite n]` (open `U`), additive forms exist; `restrictedProductUnits (hB : open)` | holds; C02 |
| `∏ O_v^×` compact open; `Ô = ∏ O_v` (910–921) | Hurwitz `O` | pin `isOpen_integralSubgroup`, `isCompact_integralSubgroup` coordinatewise; `O ⊗_R ∏R_v = ∏O_v`, `O` finitely presented | holds; C01 |
| Check 1 (961–963) | `x = 1+i` | `x² = 2i`; `2i − 2 − 2i + 2 = 0`; `(j+k)(1−i)/2 = (j+k+k−j)/2 = k` | true |
| Check 2 (964–968) | `ℍ[A,1,1]` | `IJ = [[0,1],[−1,0]] = −JI`; `det = x₀²−x₁²−x₂²+x₃²`; coordinate det `(−2)(−2) = 4` | true |
| Check 3 (969–971) | `𝔽₂` | `nrd = Σxᵢ² = (Σxᵢ)²`; `trd = 0`; `x² = nrd x` | true |
| Check 4 (972–973) | `ℍ[A,0,b]` | `nrd i = 0`; `nrd(1+i) = 1`; `(1+i)(1−i) = 1 − i² = 1` | true |
| Check 5 (974–980) | `𝔸_{ℚ,f}` | `x_n` has `p_n ∈ ℤ_{p_n}`, so in each basic neighbourhood for large `n`; `1/p_n ∉ ℤ_{p_n}` | true |
| Check 6 (981–987) | `ℍ[ℚ,−1,−1]` | `nrd((1+i+j+k)/2) = 4/4 = 1`; coordinate `1/2 ∉ ℤ_2`; pin index `2`; `changeOrder_apply` is `α v` | true |
| 3.4 (affected; C01) `Cls O ≃ B^× \ B̂^× / Ô^×` (`[V, 27.6.8]`, (27.6.9)) | Voight Lemma 27.6.8 | voight line 19702–19706, printed p. 457: locally principal right ideals ↔ `B̂^×/Ô^×`, then the class set | locator exact |
| Headline theorems | `Suggested.lean`, untouched by the diff | elaborates, 30 `sorry` warnings | unchanged |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.8 | GlobalNumberFields Layer 4 | yes, on main (completed; "Layer 4: finite adeles") | yes: the finite adele ring, its local components and integral subrings | already a supplier |
| §0.8 | ClassicalArithmeticCompletion §7.72 | yes, on main ("7.72 Ideles and lattice gluing for an arithmetic order") | yes: `J(B)`, `U(Λ)` with `B_v = F_v ⊗ B`, `Λ_v = O_v ⊗ Λ` over a number field | already a supplier |
| Layer 0 Dependencies (996), build order (3190) | the same two | as above | as above | — |

- **Library declarations opened at the pins:** 84 names of §0.8 and its two supplier entries, each found in the stated file; hypotheses read for the ones the text relies on (`map_star_eq_adjugate_of_algEquiv_matrix` and `det_apply_eq_normForm_of_algEquiv_matrix`: any commutative ring; `reducedTrace_eq_of_algEquiv`: `h2 : IsRegular 2`; `not_isEmbedding_val`: `[Infinite (HeightOneSpectrum R)]`; `toSubmodule_standardOrder`: parameters in the range of `R → F`).
- **Source locators:** the diff adds none; 1 checked (`[V, 27.6.8]` in the affected 3.4). No target of the seeded sample lies in changed or affected text.
- **Cross-roadmap citations resolved:** 2, both on main.
- **Dependency check:** `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Elaboration:** `Suggested.lean` exits 0 with 30 `declaration uses 'sorry'` warnings and nothing else.
- **Record:** 11 layers at the merge base and at the head; one heading added (`0.8`, last unit of Layer 0); no line removed.
- **Pull-request text:** for this folder the title and description agree with the head (one new section 0.8, README only, both cited roadmaps on main); the eight conflicting pull requests touch another README and the description states the order.
- **Previous review:** no findings to repair; its C01, C02 and N01 stand as written, the folder being unchanged.

Overlap check: read ArithmeticFuchsianGroups, AbelianVarietiesOverFiniteFields, HilbertModularForms, and also AdelicAlgebraicGroups. The first three share no object with §0.8 (ArithmeticFuchsianGroups §1.8 of this pull request states the real-splitting trace identity for its own splittings, since it precedes this roadmap). AdelicAlgebraicGroups owns the general restricted-product comparison, of which §0.8's unit-group statement is an instance (C02). No board package was listed.

Source independence: 4 passages compared (changed passages only) with 1 source, none shared: the finite-adele paragraph against voight 27.6.1–27.6.7 (lines 19654–19697), the units-topology bullet and Check 5 against 27.4.10 (lines 19488–19496), Check 6 against Lemma 11.1.2 (lines 7252–7256), 3.4's dictionary against Lemma 27.6.8; largest share voight, 186 of 188 bracketed locators; contents not compared, as the diff adds, removes or reorders no layer.

Research link: Layers 5–7 give the Eichler mass and class number formulas and Brandt matrices used by Dembélé and Voight (2013) to compute Hilbert modular forms; Layers 8–9 the Shimura curves `X_0(D;N)` and Rotger's (2004) polarized orders behind the LMFDB pages; §0.8 supplies the `B̂^×` of the dictionary 3.4. Rests on the README summary and References.

## Not verifiable

- The third-party Lean development the description names as the origin of the list of sections: not part of this folder and not opened; every name in §0.8 was checked at the pins instead.
- The sources other than Voight are cited by no changed or affected passage and were not reopened.

Automatic checks set aside as false positives: the check that a backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged `toSubmodule_standardOrder`, which is the pinned Tau Ceti theorem of `NumberTheory/Quaternion/Order/Basic.lean`, cited as a library declaration.

## Source issues

- none

## For the human reviewers

- Voight's book carries 186 of the 188 bracketed locators. The arrangement was compared with its contents in earlier rounds; this change adds no layer, so it was not compared again.
