# Review of AutomorphicBundles (pull request #5133 at 1d14962)

**Verdict:** accepted

**Summary.** An incremental re-review of the 125 lines changed since `0bd3bce`, all in 12.25 (the hypotheses for a level group `U/U′` with `U` not sufficiently small, the explicit left action and its transport on constant lines, the new statement for `K₀(𝔫)/K₁(𝔫)` with the lower-right character, one new Check) and in the Downstream consumers list. The new mathematics was recomputed and holds; the Tau Ceti declarations it names exist at the pin with the stated meaning. No finding. The three small corrections of the previous review are repaired; one new small correction about the description and two format notes remain, none blocking. Two points are left for the human reviewers.

## C01 — The description says only AbelianSchemesAndArithmeticModuli changes a `Suggested.lean`, but the pull request also removes a declaration from ShimuraCompactifications' file

"README files (4), and in AbelianSchemesAndArithmeticModuli also `Suggested.lean`" leaves out that `TauCetiRoadmap/ShimuraCompactifications/Suggested.lean` changes as well: the theorem `HilbertCusp.bounded_cusp_support_is_positive` (8.5) and one import are removed, and the module docstring now says the result is proved in the pinned Tau Ceti. A removed `Suggested.lean` declaration is something a reader of the description must be told. This concerns another folder of the pull request, not this one; it is recorded here because the description is read against the head in every review.

The text that would be right: "README files (4), and `Suggested.lean` in AbelianSchemesAndArithmeticModuli and in ShimuraCompactifications; the latter no longer restates the Koecher support theorem of 8.5, which the pinned Tau Ceti proves as `TauCeti.HilbertCusp.bounded_cusp_support_is_positive`."

## N01 — Untouched text: the PadicPeriodRings range at lines 2606 and 6007 is wider than PadicHodgeTheory §0.1 names

"§§1.1–1.9, 2.1–2.8, 3.1–3.3" could read "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3". Either form is acceptable. Carried from the previous review.

## N02 — The Dependencies line of Layer 12 does not name H5.3, which the needs line of 12.25 now cites

The needs line of 12.25 cites HilbertModularVarietiesAndShimuraCurves H5.3 directly, while the Layer 12 Dependencies line (line 5712) reads "HilbertModularVarietiesAndShimuraCurves H2, H3". The section is reached through 7.1 as well, so nothing is unowned; "H2, H3, H5.3" would make the two lines agree.

## Previous findings

The previous report (of `0bd3bce`) had no finding (no R-numbered point). Its small corrections and format note at this head:

- C01 (description: a line changed in its middle; newly cited sections) — repaired: the description now states that the Layer 12 dependencies widen "from §4.5 to §§3.1, 3.4, 4.5" and lists AdelicAlgebraicGroups §§3.1, 3.4 and IntegralIwasawaTheory §9.3.
- C02 (description: no order against #3027) — repaired: "Whichever of the two merges second is rebased on the other and keeps both additions unchanged."
- C03 (Downstream consumers names IntegralIwasawaTheory) — repaired: the entry now reads "(AutomorphicPadicLFunctions, AutomorphicCongruences)"; neither removed roadmap mentions AutomorphicBundles on `main`, and the description says so.
- N01 (PadicPeriodRings range) — not repaired, untouched text: carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 12.25 Hypotheses: `Γ_{c,U} = B(F)_+ ∩ gUg⁻¹` equals `{b : gδ ∈ bgU′ for some δ ∈ U}` | both inclusions | `b = gδg⁻¹ ⇒ gδ = bg ∈ bgU′`; `gδ = bgu′ ⇒ b = gδu′⁻¹g⁻¹ ∈ gUg⁻¹` | equal |
| `levelGroup`: `f ↦ r_δ^*f` is a left action; `(δx)_c̃ = x_{c̃δ}` is a left action | composition on forms and on families | `r_{δδ′} = r_{δ′}∘r_δ`, so `r_{δδ′}^* = r_δ^*r_{δ′}^*`; `(δ(δ′x))_c̃ = (δ′x)_{c̃δ} = x_{c̃δδ′} = ((δδ′)x)_c̃` | holds |
| `levelGroup`: scalars `ε·1`, `ε ∈ O_F^× ∩ U` | cusp fixed; 7.5's relation at `α = δ = ε`, `β = 0` | `B(F)_+gεU′ = B(F)_+εgU′ = B(F)_+gU′` (`det = ε²` totally positive); degree `α⁻¹δt = t`, phase `1`, factor `χ_m(ε)χ_{k+m}(ε) = χ_{k+2m}(ε)` | trivial under the unit condition at `U` |
| `levelGroup`: no determinant factor for `δ ∈ U` | Diamond22 §6.1 (line 1059): the level action carries the factor `‖det g‖` | `‖det δ‖ = 1` for `δ ∈ GL₂(Ô_F)` | agrees with the source |
| `levelGroup_lowerRight`: lower-right and upper-left entries as characters of `K₀(𝔫)` | product of two matrices with `c, c′ ∈ 𝔫` | lower right `cb′ + dd′ ≡ dd′`; upper left `aa′ + bc′ ≡ aa′`; `diag(u, 1) ∈ K₁(𝔫)` has upper-left `u`, onto `(O_F/𝔫)^×` | holds; upper-left does not factor through `Δ` |
| `levelGroup_lowerRight`: stabilizer of `c_∞` | `δ = bu`, `b ∈ B(F)_+`, `u ∈ K₁(𝔫)` | `b = δu⁻¹ ∈ GL₂(Ô_F) ∩ GL₂(F) = GL₂(O_F)`, so `α, d ∈ O_F^×`; `d_δ ≡ d·d_u ≡ d`; conversely `d·1` fixes `c_∞` | `Δ_{c_∞}` = image of `O_F^×` |
| `levelGroup_lowerRight`: `Δ_{c_∞}` acts trivially on `C_{c_∞}(R)` | `b = diag(α, d)` with `α ≠ d`, nonparallel `m` | `ε(b) = χ_m(α/d)·χ_{k+2m}(d)`; `diag(α/d, 1) ∈ Γ_{c,U′}`, so `χ_m(α/d) − 1 ∈ I_c`, which kills `C_c(R)` | trivial, as claimed |
| `levelGroup_lowerRight`: eigen-submodules killed by `χ(ε) − 1` | scalar `ε·1 ∈ K₀(𝔫)` | `d_{ε·1} = ε mod 𝔫`, so `f = ε·f = χ(ε)f`; over a domain `χ(ε) − 1 ≠ 0` is injective on sections of a line bundle on flat `Y_R` | holds |
| New Check, `F = ℚ(√5)`, `7 ∣ 𝔫`, `k = (2,2)`, `m = 0` | squares mod 7; order of `φ`; class of 2 | squares mod 7 are `{1,2,4}`, 5 inert; `φ⁸ = φφ̄ = −1`, order 16, `−1 ∈ ⟨φ⟩`; `2¹⁶ = 2 ≠ 1` so `2 ∉ ⟨φ⟩`, `2³ = 1`; quotient of order `48/16 = 3` | as stated |
| New Check, components and wrong variants | `δ = diag(1, s)`, `δ′ = diag(s, 1)` | `x_{c̃δ} = ψ(δ)x = ζx`, `x_{c̃δ²} = ζ²x`; with `ψ⁻¹` or `x_{c̃δ⁻¹}`: `ζ²x`, `ζx`; upper-left gives `δ′ ∈ K₁(𝔫)` eigenvalue `ζ ≠ 1` | each variant excluded |
| Complex comparison sentence | 11.12's line `⊗ ω_τ^{k_τ} ⊗ δ_τ^{(w−k_τ)/2}` against `A_{k,m}` | `m = (w − k)/2` iff `k + 2m = w`; 7.1 states the generic-fibre identification with H5.3 | consistent |

The rows for every other statement stand as in the previous review, of `0bd3bce`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.25 | AdelicAlgebraicGroups §3.1 | yes (*Adelic Iwasawa decomposition and integration formula*) | yes | unchanged use: finiteness of the cusp set |
| 12.25 | AdelicAlgebraicGroups §3.4 | yes (*Finiteness of class numbers*) | yes: every linear algebraic group | unchanged use |
| 12.25 | AdelicAlgebraicGroups §4.5 | yes (*Hecke correspondences*) | yes: right translation `[x, a] ↦ [x, ag]` | new citation in the needs line; §4.5 was already cited by Layer 12 |
| 12.25 | HilbertModularVarietiesAndShimuraCurves H5.3 | yes (Hilbert Hodge splitting and descent) | yes: embedding factors `ω_τ` in characteristic zero | new in the needs line; already cited by 7.1 and 11.12 |

- Library declarations opened at the pin: 8, all found with the stated meaning: `TauCeti.GL2K0`, `TauCeti.GL2K1` (lower-left in `I`; for `K₁` also lower-right `− 1` in `I`), `TauCeti.GL2K0.lowerRight`, `TauCeti.GL2K0.lowerRight_surjective`, `TauCeti.GL2K1.subgroupOf_GL2K0` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.lean`); `IsDedekindDomain.FiniteAdeleRing.level0`, `level1` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel.lean`); `integralGL_diagGL_mem_level1` (`…/CongruenceLevel/Determinant.lean`).
- Source locators checked against the text: 3 seeded targets that the changed text cites. 12.17 (Diamond22 §§6.1–6.2, printed pp. 23–25; lines 1045–1140), 12.19 (§6.3, pp. 25–26; lines 1149–1180, including the ideal generated by `χ_m(α)χ_{k+m}(δ) − 1`), 7.1 (§2.7, p. 5; line 215). Diamond22 line 644 confirms that `U₁(𝔫)` is sufficiently small for suitable `𝔫`, and line 633 that its `U₁` also normalises the lower-right entry.
- Internal citations of the changed text resolved: 0.7, 7.1–7.5, 11.9, 11.12, 11.15, 11.18, 11.22, 12.17, 12.18, 12.19, 12.24, each with the name the needs line gives.
- Changes outside the folder: the three-dot diff against `origin/main` touches only the four roadmap folders of the pull request; the supplier sections this roadmap cites (SchemeAndStackFoundations §2.23a, AdelicAlgebraicGroups, HilbertModularVarietiesAndShimuraCurves H5.3) are unchanged since `0bd3bce`.
- Record check: no heading or Lean declaration removed; the Downstream consumers entry loses two names, neither a layer nor an item.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): one warning, `declaration uses sorry` at line 79.
- Overlaps: #3027 conflicts in this README (order now stated in the description); #4628 and #4629 are reported as merging cleanly; the id A6.39 that #4811 also adds belongs to the AbelianSchemesAndArithmeticModuli review.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; shared: Hilbert `q`-expansions and constant terms, owned by ShimuraCompactifications Layer 8 in the tame setting and by this roadmap (12.17–12.19, 12.25) at prime-to-`p` level with weights `(k, m)`, as the scope states; nothing else shared. IntegralIwasawaTheory §9.3 owns `C_{p,k}(ψ, B)`, cited by 12.25. The congruence levels and the lower-right character are Tau Ceti's, cited and not restated.

Source independence: changed passages only; 3 passages of 12.25 compared with 1 source (Diamond22 §§4, 6.1, 6.3), none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds automorphic vector bundles and integral classical forms on Shimura varieties (Milne90, LanPEL, Diamond21–22); the new constant-term and level-eigenpart sections are inputs for group-ring-valued Hilbert forms (Silliman 2020, as cited by SchemeAndStackFoundations §2.23b and IntegralIwasawaTheory §9.3). Rests on the README's summary and references and on those two sections.

## Not verifiable

- The twelve seeded targets that no changed passage cites: not re-read in an incremental re-review.
- The description's tool counts (84 dependencies dropped for cycles, 29 components, 470 unresolved references): not reproduced.
- That a level map of 7.3 for `δ ∈ U ⊂ GL₂(Ô_F)` acts on the fine-level family by the identity is taken from 7.1 and 7.3 as they state it; Diamond21, which those sections cite for it, was not opened this round.

## Source issues

- none

## For the human reviewers

- The description says the twelve sections were chosen by surveying an external Lean development on Hilbert modular forms (a public GitHub pull request). This folder adds README prose only and no Lean declaration, so nothing could be compared with it.
- IntegralIwasawaTheory (31st in the merge order) owns a Hilbert cusp geometry and constant-term lifting (§9.3) ahead of this roadmap (194th); the head keeps both modules and states their relation in 12.25. Whether one geometry should serve both is a question of ordering the two roadmaps.
