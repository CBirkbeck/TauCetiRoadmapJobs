# Review of LieGroups (pull request #5317 at 5c0b808)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 157 changed lines since `32c9f79`. I checked the two new units, §5.5 (π₁ of `SU(r)`, `U(r)` and `Sp_{2r}(ℝ)`, the double cover `G̃/⟨z²⟩` and its uniqueness) and §6.10 (the bracket constant equals the longest root length and is attained on a longest-root `𝔰𝔲(2)`). I computed their statements, routes and Checks on `r = 0, 1, 2`, `SU(2)`, `SO(3)` and `SO(5)`, elaborated every library declaration they cite at the pins, and checked the consumer sentence and scope entries against YangMillsConnectionsAndCaloricGauge §7.7 and SymplecticReidemeisterTorsionModSquares §8.1, the record of the README at the merge base, the dependency check and the elaboration of `Suggested.lean`. There is no finding: both units are true as stated and every step of their routes is a cited section or a declaration that exists at the pin with the hypotheses used. Accepted with two small corrections, none blocking. One is a §5.5 id that eight other open pull requests also add. The other concerns untouched text: `simplyConnectedSpace_SU2` is already in Tau Ceti. There are also two format notes. The previous review of this folder raised no finding, and nothing is left for the human reviewers.

## C01 — Eight other open pull requests add a different §5.5 to this README, and the merge-order paragraph orders this one against only two of them

#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 all change this README, and each adds `### 5.5 Integration on connected sources`, the connected-source criterion moved out of §5.1. This pull request adds `### 5.5 The fundamental group and double cover of the real symplectic group`. All eight heads conflict with this one in this file. The description's merge-order paragraph puts this pull request before #4172 and #4355 and says nothing about the other six.

Whichever of two pull requests merges second renumbers its addition and its citations. If this one merges second, §5.5 becomes §5.6 here, in the Downstream consumers sentence (line 2354) and in the scope list (line 2365). If it merges first, each of the others renumbers its §5.5 and the pointer to it in §5.1 (line 835 at #4172's head). Naming the other six in the merge-order paragraph would settle it.

## C02 — Untouched text: `Suggested.lean`, `simplyConnectedSpace_SU2` (lines 120–124), and README §2.4 (line 490): the pinned Tau Ceti already proves this theorem

Tau Ceti's `Matrix.instSimplyConnectedSpaceSpecialUnitaryGroupFinTwoComplex` (`TauCeti/Topology/Algebra/Quaternion/Unitary.lean`) is an instance of exactly `SimplyConnectedSpace (Matrix.specialUnitaryGroup (Fin 2) ℂ)`. With that module imported, `inferInstance` closes the Lean statement. `TauCeti.SU2.instSimplyConnectedSpace` gives the same for the carrier `TauCeti.GLSpecialUnitary (Fin 2) ℂ`. A target the pinned library proves stays in the README with its statement and is not restated with `sorry`. So §2.4 would name these declarations on an *In Tau Ceti:* line, and the restatement would leave `Suggested.lean`. This belongs in a separate pull request.

## N01 — Seven names in code font in §§5.5 and 6.10 are declared nowhere

`simplyConnectedSpace_specialUnitaryGroup`, `fundamentalGroup_unitaryGroup`, `maslovIndex_fundamentalGroup`, `universalCover_symplecticGroup`, `symplecticDoubleCover_unique`, `lieBracketNorm_eq_max_norm_root` and `lieBracketNorm_rankOne_of_longest` are neither in `Suggested.lean` nor at the pins. Every other target name in code font in this README is a declaration of `Suggested.lean`, so a reader looks for them there. Items 1 and 3 of §5.5 are statable at the pins as written: `SimplyConnectedSpace (Matrix.specialUnitaryGroup (Fin r) ℂ)`, and an `≃* Multiplicative ℤ` on `FundamentalGroup (TauCeti.GLSymplectic (Fin r) ℝ) 1` sending the class of `γ` to `TauCeti.GLSymplectic.maslovIndex γ`. Both elaborate. Declare them, or write the seven as proposed names in prose.

## N02 — The Dependencies paragraphs of Layers 5 and 6 do not list the new units' library inputs

Layer 5's paragraph (line 1069) lists its Tau Ceti inputs one by one but not those §5.5 adds: the real symplectic group with its Maslov index, the circle degree, the special-unitary sphere fibration and the polar deformation. Layer 6's paragraph (line 1483) does not list `QuadraticMap.lieBracketNorm`.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §5.5.1 `SU(r)` simply connected | `r = 1, 2, 3` | `SU(1) = {1}`; fibres `SU(1)`, `SU(2)` over `S³`, `S⁵`; Tau Ceti sphere lemma needs `1 ≤ k`, here `k = r`; Kirillov p. 18: `π₁(SU(n)) = {1}` | holds |
| §5.5.2 `π₁(U(r)) ≅ ℤ` by `deg det` | `r = 1`; `r = 2`: `diag(e^{2πit}, 1)`, `e^{2πit}·1` | degrees `1` and `2`; `det(u δ(det u)⁻¹) = 1`, `v δ(c) ↦ (v, c)`: inverse maps, base points kept; Kirillov: `ℤ` | holds |
| §5.5.3 Maslov index `π₁(Sp_{2r}(ℝ), 1) ≅ ℤ` | `r = 1` rotation loop; `r = 2` scalar loop | indices `1`, `2` (`maslovIndex_scalarRotationLoop = card n`); polar homotopy fixes `1` (`polarDeformation_toUnits`); Kirillov: `ℤ` | holds |
| §5.5.4 `G̃₂ = G̃/⟨z²⟩ → Sp` | `r = 1`, `U` of Layer 5's Examples | `ker p = 2ℤ ⊂ Z(U) = ℤ`, `⟨z²⟩ = 4ℤ`, kernel `ℤ/2`; `⟨z²⟩` discrete, hence closed, quotient Hausdorff | holds |
| §5.5.5 uniqueness over `Sp` | `E = Sp × {±1}`; `G̃/⟨z⁴⟩`; `φ` over `Sp` | `f(ker p) = ker q`, `[ker p : ker f] = 2` in `ℤ` ⇒ `ker f = 2ℤ`; `x ↦ φ(x)x⁻¹ ∈ ker q`, constant `1` | holds; both hypotheses needed |
| §5.5.5 connectedness remark | `Sp × {±1}`; `G̃₂` | first: `ε ∉ E⁰`, section exists; second: `ε ∈ E⁰`, no section | holds |
| §5.5 Checks `r = 0`, scalar loop | `Sp₀ = SU(0) = {1}`; `r = 2` | `π₁ = 1 ≠ ℤ`; `det = e^{4πit}`, degree `2 ≠ 1` | true, discriminating |
| §5.5 vs RealSemisimpleLieGroups example (main, line 626) | `r = 1` | preimage of `{±1}` in `U/4ℤ` is `Z(U)/4ℤ = ℤ/4`, cyclic of order 4 | consistent |
| §6.10.1 `γ₀ = max ‖α‖` | `SU(2)`, `−tr` | `α♯ = diag(i, −i)`, `‖α‖² = 2`; direct: `|X|² = |Y|² = 2`, `[X, Y] = [[0, 2i], [2i, 0]]`, `|[X, Y]|² = 8`, ratio `√2` | `√2 = √2` |
| §6.10.1 cross-check | `𝔰𝔬(3)`, `−tr₃` | `B|𝔱 = 2θθ′`, `‖e₁‖² = ½` ⇒ `1/√2`; direct `|[J₁₂, J₁₃]|/2 = √2/2` | `1/√2 = 1/√2` |
| §6.10 scaling Check | `cB` | `α♯/c`, `‖α‖²/c` ⇒ `c^{−1/2}γ₀`; Tau Ceti `lieBracketNorm_smul`: `(√c)⁻¹·γ₀` | agree |
| §6.10.2 and the `B₂` Check | `𝔰𝔬(5)`, `−tr` | `B|𝔱 = 2(θ₁θ₁′ + θ₂θ₂′)`; `‖e₁ ± e₂‖² = 1`, `‖e₁‖² = ½`; `γ₀ = 1`; short `𝔰_α` gives `1/√2` | true; "longest" needed |
| §6.10 orthogonality step, commutative case | generic `H ∈ 𝔱`; a torus | `(ad H)²` symmetric, eigenvalue `0` on `𝔱`, `−α(H)²` on `𝔤_α`, distinct; torus: no roots, `γ₀ = 0` | holds; hypothesis present |
| §6.10 vs YangMills §7.7 (head) | `SU(2)`, `−tr`; `𝔰 = 𝔰_α` | `16π²/γ₀² = 16π²/2 = 8π²` = BPST; §7.7's `γ₀(𝔰) = γ₀(𝔤)` is §6.10.2 | supplies the use |
| `simplyConnectedSpace_SU2` (C02) | `inferInstance` with Tau Ceti's quaternion module | closes; the instance's type is the Lean statement | restates library |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (line 2354) | YangMillsConnectionsAndCaloricGauge §7.7 | yes, at this head (line 1328) | yes: its *Needs:* is LieGroups §6.10; it uses `γ₀(𝔰) = γ₀(𝔤)` for an `𝔰𝔲(2)` subalgebra | identity component, as its contract says |
| Downstream consumers (line 2354) | SymplecticReidemeisterTorsionModSquares §8.1 | yes, on `main` (line 1100) | in part: it needs LieGroups Layer 5 and a contract asking for `π₁(Sp) ≅ ℤ` and `G̃/2ℤ` ≅ metaplectic | the identification with MetaplecticAutomorphicForms §2.4b stays with the consumer, as the description says |

- Source locators read at their text: 3. These are kirillov2008 Thm. 2.5 (p. 10, line 216), the table after Thm. 2.29 (p. 18, lines 566–572), and OhTataru-TopClass Lemma 6.4 (lines 2381–2401). The new units cite no source; their routes cite §§1.3, 2.3, 5.1, 5A.1, 6.3, 6.5–6.7, which I read and which state what is used.
- Library declarations elaborated at the pins: all 30 that §§5.5 and 6.10 cite. In Tau Ceti they are in `Analysis/Matrix/SymplecticGroup/Maslov.lean`, `Topology/Circle/Degree.lean`, `AlgebraicTopology/UniversalCover/{Circle/FundamentalGroup,Group}.lean`, `Topology/Grassmannian/SphereBundle/SpecialUnitary.lean`, `AlgebraicTopology/Sphere/SimplyConnected.lean`, `Topology/Homotopy/SerreFibration/Exact.lean`, `Analysis/Matrix/Polar/{Deformation,GLSymplectic}.lean`, `Topology/Algebra/Matrix/Realify.lean` and `Algebra/Lie/BracketNorm.lean`. In Mathlib they are in `Topology/Covering/Quotient.lean`, `Topology/Homotopy/Lifting.lean` and `AlgebraicTopology/FundamentalGroupoid/Product.lean`. Nothing of §5.5 or §6.10 is proved at the pins: the only simple-connectivity instance for `specialUnitaryGroup` is `Fin 2`, and there is no fundamental group of `unitaryGroup` or `GLSymplectic`.
- Cross-roadmap: no roadmap on `main` cites LieGroups §5.5 or §6.10. MetaplecticAutomorphicForms §2.4b (main) builds `Mp(W)` from the oscillator and states neither `π₁(Sp)` nor the uniqueness of the connected double cover. The only other mention of `γ₀` on `main` is YangMills.
- Record: at the merge base the README has 11 layers, and this head removes or retitles none. It adds 2 headings at the ends of Layers 5 and 6. The two scope lines it edits keep every old entry.
- Automatic checks: all passed; the one note (the bare `import Mathlib`) is not a remark. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`. Nothing changes outside the pull request's own folders.
- Elaboration of `Suggested.lean`, which this pull request does not change: 26 warnings, each `declaration uses sorry`, and nothing else. A scratch probe stated §5.5 items 1 and 3 and the quotient `G̃/⟨z²⟩` of `TauCeti.UniversalCover`; all elaborate. The three declarations flagged for a dropped section binder (`FiniteCartanMatrixModel`, `CartanInvolution`, `IsRealReductive`) are untouched and are more general, not false.
- Downstream use: YangMills §7.7, 2 clauses: `γ₀(𝔤) = max ‖α‖` → §6.10.1; an `𝔰𝔲(2)` subalgebra with `γ₀(𝔰) = γ₀(𝔤)` → §6.10.2 with §6.6.
- Downstream use: SymplecticReidemeisterTorsionModSquares §8.1, 3 clauses: `π₁(Sp_{2r}(ℝ)) ≅ ℤ` → §5.5.3; `G̃/2ℤ` a double cover → §5.5.4 and §5.5.5; its identification with `Mp` → MetaplecticAutomorphicForms §2.4b and the consumer, outside this roadmap.

Overlap check: I read LieGroupsPartII (main, and the heads of #4628 and #4629), RealSemisimpleLieGroups (main and the head of #4186) and CompactGroupsPartII (main), and also MetaplecticAutomorphicForms (main) and YangMillsConnectionsAndCaloricGauge (this head). None of them owns the fundamental groups of `SU(r)`, `U(r)` or `Sp_{2r}(ℝ)`, the classification of the connected double cover, or the bracket constant. RealSemisimpleLieGroups uses the double cover of `SL₂(ℝ)` as an example, and MetaplecticAutomorphicForms owns the oscillator construction of `Mp(W)`. Nothing is shared: §§5.5 and 6.10 are owned here.

Source independence: 5 passages compared (changed passages only) with 2 sources. §5.5 items 1–3 were set against kirillov2008's table on p. 18, which gives only values. §5.5 item 4 was set against kirillov2008 Thm. 2.5, sharing only the forced phrase "discrete central". The statement of §6.10, its route and its `SU(2)` Check were set against OhTataru-TopClass Lemma 6.4. That lemma bounds `ad(A)` through the eigenvalues on a maximal abelian subalgebra; §6.10 instead conjugates into `𝔱` and uses an orthogonal root-plane decomposition, and the two share no wording beyond formulas. The largest shares of the README's source mentions are kirillov2008 and knapp2002, 15 each of about 70, and this pull request adds no locator. No layer was added, removed or reordered, so the contents were not compared.

Research link: §6.10 gives the identity `γ₀ = |α|` for a highest root, which Oh–Tataru (2019, Lemma 6.4) use for the ground-state energy of hyperbolic Yang–Mills (YangMills §7.7). §5.5 serves the symplectic Reidemeister torsion of Abdurrahman–Venkatesh (2025) through SymplecticReidemeisterTorsionModSquares §8.1. Layer 7's period quotient is Heins (2025, Prop. 2.1). This rests on the READMEs' references and on OhTataru-TopClass, which I read.

## Not verifiable

- The seeded sample lies in untouched, unaffected text, and its locators were not rechecked: §§1.4, 2.2, 4.3, 5.3, 6.3, 6.5–6.7, 7.1, 7.6, 7.10, 8.3, 8.4, 9.1 and 9.3. Those of §§6.3 and 6.5–6.7, which §6.10 cites, point to Bröcker–tom Dieck, recorded as uncertified (no legal text).

## Source issues

- **Misprint** in kirillov2008 at the table of complex classical groups after Thm. 2.29, p. 18: the source gives `π₁(SO(n, ℂ)) = π₁(O(n, ℂ)) = ℤ₂` with no range of `n`; it should carry the `n ≥ 3` of the real table, since `SO(2, ℂ) ≅ ℂ^×` has `π₁ = ℤ`; affects nothing.

## For the human reviewers

- none
