# Review of LongitudinalIndexTheory (pull request #3409 at 83bb31f)

**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences that stand beside correct results: Lo3.2 says the Hilbert module `ℰ_E` is finitely generated and projective, which fails whenever the algebroid has positive rank, and the Check of Lo6.2 gives `(−1)^p` for the conjugate complex structure, which holds only when the bundle `N` is orientable. No stated theorem, definition or Lean statement was found wrong, and every locator of the sample was read in its source. There are seven small corrections (among them a wrong arXiv identifier for Nistor–Weinstein–Xu) and two format notes, none blocking; two points are left to the human reviewers.

## R01 (P2) — The module `ℰ_E` of Lo3.2 is not finitely generated and projective when the algebroid has positive rank

In Lo3.2, in the item on elliptic `P` over a compact `M` (line 414), the text says that the Hilbert `C*_r(G)`-module `ℰ_E` is "finitely generated and projective since `M` is compact". An implementer who takes this as a target is asked to prove something false, and one who relies on it would reduce the module index to a difference of classes of the modules themselves.

For the trivial line bundle, `ℰ_E` is `C*_r(G)` as a right module over itself, whose compact operators are `C*_r(G)`; the identity is compact only if `C*_r(G)` is unital, and the Check "Units of the algebra" of Lo3.1 (line 381) shows that for compact `M` this happens exactly when `G` is étale. Concretely, for the pair groupoid of a closed manifold of positive dimension, `ℰ = K(L²(M))` over `K(L²(M))`: every finite set of compact operators has ranges inside one proper operator range, so it does not generate. Connes–Skandalis (p. 1167) define the module and claim no such property, and OperatorKTheory 4.2 builds its index for countably generated modules "without requiring" finitely generated projective kernels, so nothing downstream needs the clause.

Smallest change: replace the clause by "countably generated, which is all OperatorKTheory K4.2 uses; its identity is a compact operator only when `G` is étale (Lo3.1, Checks)".

## R02 (P2) — The conjugate-structure Check of Lo6.2 holds only for orientable `N`

In the Check "The conjugate structure" of Lo6.2 (line 869), the text says that with `z̄ = η♯ + iw` in place of `z` "the composite is `(−1)^p`". The Thom lemma above it is stated for every real vector bundle `N → T`, and for that generality the sentence is false, so the Check misstates the very sign it is meant to pin.

For a complex bundle `E` of rank `p`, the wedge class of the conjugate bundle is `(−1)^p · [Λ^p Ē] ·` the wedge class of `E` (the same Clifford map on `Λ E ⊗ Λ^p E*`, with the grading shifted by `p`); for a line bundle `L` it is the identity `[ℂ, L̄; v] = −[L̄] · [ℂ, L; v]`. With `E = N ⊗ ℂ` the composite is therefore multiplication by `(−1)^p [Λ^p N ⊗ ℂ]`, the complexified orientation line of `N`. For `T = ℝP²` and `N` the tautological line bundle, `p = 1` and the composite is `−[L_ℂ]`, which sends `1` to `−[L_ℂ] ≠ −1` in `K⁰(ℝP²) = ℤ ⊕ ℤ/2`. IndexTheory's Conventions record the same twist: the dual class has index `(−1)^n det(V_ℂ)`, and its Check of 5.4 says "`(−1)^n det` instead of 1".

Smallest change: "the composite is multiplication by `(−1)^p [Λ^p N ⊗ ℂ]`, which is `(−1)^p` when `N` is orientable"; the example with `p = 1` over a point stays as it is.

## C01 — The arXiv identifier given for Nistor–Weinstein–Xu is that of another paper

The References (line 1146) give arXiv:funct-an/9702002, which is D. Juriev's note on hidden symmetries (4 pages). The paper cited is arXiv:funct-an/9702004, and the README's page numbers agree with its version 1: Definitions 6–7 and (10) on p. 7, Proposition 2 on p. 12, the adiabatic algebroid on p. 17, Example 7 on p. 20, Theorem 7 beginning on p. 24. One page is off: the Poincaré–Birkhoff–Witt Theorem 3 (Lo2.3, line 313) is stated on p. 16, and p. 15 only announces it; the converse part (iv) of Theorem 7 used in Lo2.2 is on p. 25.

## C02 — The map `B` is not the Bott map of OperatorKTheory K3.1

The Conventions (lines 93–95), Lo3.4 (b) (line 495) and Lo6.3 (lines 899–901) call `B : K₀(A) → K₀(A ⊗ C₀(ℝ^{2m}))` "OperatorKTheory K3.1's Bott map" and use `B(x) = x ⊠ β` (for instance `B⁻¹(β) = 1` in the Check of Lo6.3). K3.1 defines `b_A : K₀(A) → K₁(SA)`, proves `K_i(S²A) ≃ K_i(A)` and fixes one class `β ∈ K₀(C₀(ℝ²))`; it names no map into `A ⊗ C₀(ℝ^{2m})` and no identity `B(x) = x ⊠ β`. A reader looking for `B` in K3.1 does not find it. It would be enough to define `B(x) = x ⊠ β^{⊠m}` with K3.4's external product, and to say that it is an isomorphism by K3.1's periodicity and K3.4's compatibility with Bott maps; "a fixed generator" can then read "K3.1's class `β`, or its negative".

## C03 — The restriction sequence of Lo4.3 has an étale case already owned by OperatorAlgebraDynamics D6

Lo4.3 (lines 609–615) and the scope paragraph (line 981) state and own the exact sequence `0 → C*(H_U) → C*(H) → C*(H_Z) → 0` for locally compact Hausdorff groupoids with Haar systems. OperatorAlgebraDynamics D6 already proves, for étale groupoids, the full exact sequence for an invariant open set and its closed complement, injectivity and surjectivity for the reduced algebras, and middle exactness for amenable ones. The README does not mention it, so the two read as two owners of one statement. One clause settles it: "D6 has the étale case; this is the case of a general Haar system, by D5's disintegration".

## C04 — The generic pullback, product and pushforward of distributions used in Lo1.3 are owned by PseudodifferentialOperators 9.2

Lo1.3 (lines 191–200) introduces the pullback `q^!` by a submersion, the product of two distributions conormal to transverse submanifolds, and the pushforward, citing only ComplexKahlerGeometry K5a for the carrier. PseudodifferentialOperators 9.2 owns exactly these operations: pullback when the wave front set avoids the normal set (always, for a submersion), the product when no wave front covector of one factor is the negative of one of the other, and pushforward of densities. The product criterion holds here, since `N*_yZ₁ ∩ N*_yZ₂ = (T_yZ₁ + T_yZ₂)^⊥ = 0`. Citing 9.2 for the existence of the three operations, and keeping as Lo1.3's own the statements about conormal classes and principal symbols, would remove the second construction.

## C05 — In the Check "Two integrations" of Lo5.1, `∂_θ` is not compactly supported

The Check (lines 729–731) says that `∂_θ` on `S¹ × ℝ` "defines elements of `Ψ¹_c(Mon)` and of `Ψ¹_c(Hol)`". The units `S¹ × ℝ` are not compact, and by Lo2.3 only the compactly supported `G`-differential operators lie in `Ψ^m_c`. The comparison of the two integrations is unaffected: take `h(y)∂_θ` with `h ∈ C_c^∞(ℝ)`, or the circles `S¹ × {y}` in `S¹ × S¹`.

## C06 — Lo3.4 (d) cites OperatorAlgebraDynamics D4.Harmonic for a transform with the opposite character convention

Lo3.4 (d) (line 508) writes `ℱf(x, ξ) = ∫ e^{−i⟨u, ξ⟩} f(x, u)` and cites D4.Harmonic. D4.Harmonic's transform is `f̂(χ) = ∫ f(g) χ(g) dμ(g)`, "with no conjugation". The two agree once `V*_x` is identified with the dual group by `ξ ↦ (u ↦ e^{−i⟨u, ξ⟩})`; since the Check "Fourier sign" below shows that the sign changes `ind_a` on `K₁`, the identification deserves its half sentence.

## C07 — `indexIdempotent_of_inverse` follows by one `simp`

In `Suggested.lean` (line 219) the statement that the index idempotent of an invertible `D` is `diag(1, 0)` is proved by `simp` after unfolding, and it restates the Check "Invertible operators" of Lo3.3, so as a target it asks an implementer for nothing. Its docstring already points to the Check; it would be enough to say there that it is kept as a sanity check, or to leave the statement to the README. The three pairing identities of Lo1.2 (`conormalPairing_one`, `conormalPairing_I_mul`, `conormalPairing_inv_one_add_sq`) also mirror Checks, but none closes by one tactic and they pin the Fourier convention against Mathlib's, which is a reason to keep them.

## N01 — Checks that name Lean declarations

The Checks of Lo1.2 and Lo3.3 name `conormalPairing_one`, `conormalPairing_I_mul`, `conormalPairing_inv_one_add_sq` and `indexIdempotent_of_inverse`; a Check is prose and the names would sit better in the item above it.

## N02 — The relative group is AlgebraicKTheory A3.2's

Lo3.3 (lines 441, 449) and the supplier contract cite "A3.3's relative group"; the triple group is defined in A3.2 and A3.3 has its boundary and exact sequences. Cite A3.2–A3.3.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions, Fourier sign | `a = iξ` on the group `ℝ` | `2πiζ 𝓕⁻g = −𝓕⁻(g′)`, integral `−g′(0)`; convolution with `δ′` is `d/du`; Debord–Skandalis's pairing gives `+f′(0)` | agrees |
| Conventions, orders | delta of `0 ∈ ℝ^k`; pair groupoid | `μ = m − (n − 2k)/4`: `0 + k/4`; `n = 2d, k = d` gives `μ = m` | agrees |
| Conventions, coherent states | `p = 1`, `P = d/dy` | `∫(2n)^{1/2}e^{−2nπy²} = 1`; `⟨φ_n, φ_n′⟩ = inξ` | agrees |
| Lo1.1 homogeneous model (sample) | `a = χ(ξ)|ξ|`, `m = 1`; `a = 1` | `t·|ξ/t| = |ξ|`; printed `t^{−m}` gives `|ξ|/t²`; remainder `t^m r_N(ξ/t) = O(t^N|ξ|^{m−N})` | README's exponent right; source misprinted |
| `tendsto_principal` | `N = 1` remainder | `t^{−m}·C(1 + t²|ξ|²)^{(m−1)/2} → 0`; `a_m(tξ) = t^m a_m(ξ)` | true |
| `contDiffOn_homogeneousModel` | points `(ξ ≠ 0, t = 0)`, `(0, t > 0)` | Taylor terms `t^j a_{m−j}(ξ)`; `t^m a(x, 0)` | true on the stated set |
| Lo1.2 pairing, `conormalPairing` | `ξ = 2πζ` | `(2π)^{−p} dξ = dζ`, kernel `e^{2πi⟨u,ζ⟩}` = Mathlib's `𝓕⁻` | definition matches README |
| `conormalPairing_one`, `_I_mul` | `p = 0`, `p = 1` | `∫𝓕⁻g = g(0)`; Dirac volume on `ℝ⁰`; `−g′(0)` | true |
| `exists_continuous_kernel` | `p = 0`; `p = 1, m = −2` | `k(x) = a(x, 0)`; `(2π)⁻¹∫e^{iuξ}(1 + ξ²)⁻¹dξ = e^{−|u|}/2` | true; `−↑p` is real |
| Lo1.3 (sample) | `Z = Y`; `ℝ²`, `μ = x + y` | `I^m_c = C_c^∞`; `μ_*(δ_{ℝ×0}·δ_{0×ℝ}) = δ_0`, orders `0 + 0 = 0` | agrees with pp. 14–16 |
| Lo2.2 (sample) | group `ℝ`; pair groupoid | `P_{iξ} * f = f′`; `σ_1(−d/du) = −iξ`; `(P₁P₂)_x = P_{1,x}P_{2,x}` | agrees; NWX Prop. 2 p. 12, Thm 7 pp. 24–25 |
| Lo3.1 (sample) | `p = 0` and `p ≥ 1`, `M` compact | `σ(1) = 1 ≠ 0` so `1 ∉ C*_r`; `p = 0`: indicator of `M` | agrees; DS Prop. 3.4, Thm 3.5 |
| Lo3.2 (sample) | unit groupoid; point, `(ℂ^a, ℂ^b, 0)` | `C_μ = C_ψ = C₀(M)`, identity; `a − b` | definition = DS Def. 3.6; see R01 |
| Lo3.3 (sample), `indexIdempotent` | `P = 1, Q = 1/2`; `Q = 0` | `e = [[3/4, 3/4], [1/4, 1/4]]`, `e² = e`; wrong corner gives `11/16`; rank `a`, index `a − b` | matches Connes p. 136; proofs compile |
| Lo3.4 (c), (d) | `P` with `σ(P)|_Z = 0`; group `ℝ` | `π_x(h_nP′) = 0` for `x ∈ Z`; `ℱ(f′) = iξℱf` | exact; identity through `ℱ` |
| Lo4.1 (sample), `contDiff_dncLift` | `Y = ℝ, Z = 0`, `f = y` | chart `(λξ, λ)`, rank 1 at `λ = 0`; `f^dnc = ξ`; `f(x, λv)/λ = ∫₀¹∂_uf(x, sλv)v ds` | true; DS §2.3.1 pp. 9–10 |
| Lo4.2 (sample) | `G = ℝ^p`; pair groupoid of `ℝ` | `(g/λ, λ)` trivialises; `v = (x − y)/λ`, `dv = dx/|λ|` | agrees with DS Cor. 2.11, NWX pp. 17, 20 |
| Lo4.3 `ind_ad = ind_a` | point over `ℝ`; unit groupoid | `K₀(C₀(ℝ)) = 0 → ℤ` not iso; both identities | route closes with Lo3.4 (c), (d) |
| Lo4.4 (sample) | `S¹`, `P = e^{−iθ}Π₊ + 1 − Π₊`; `ℝ × ℝ` | kernel `1 − e^{−iθ}`, onto, index 1, `1·1 = 1`; flip acts by `−1` on `x ⊠ x` | route: `ev_j ∘ r_Δ = ev_j ⊗ ev_j` checked |
| Lo5.1 (sample) | `p = 0`; one leaf | unit groupoid, identity; pair groupoid | agrees with Connes pp. 134–137; see C05 |
| Lo5.3 (sample) | trivial covering; trivial `φ` | `C*_r(Γ) = ℂ`; `Hol = M_φ ×_P M_φ` | matches Fo6.3 as revised for regular coverings |
| Lo5.4 (sample) | free flow; rational slope | one path class per pair of endpoints on a line, `Mon = Hol`; `ℤ²` against `K⁰(S¹) = ℤ` | agrees with Connes pp. 139–140 |
| Lo6.1 (sample) | `p = 0`; horizontal lines | `Ω = T`, extension by zero; `C₀(0,1) ⊗ K` | agrees with Connes p. 125, p. 138 |
| Lo6.2 Thom lemma | `T = pt`; `T = ℝP²`, `p = 1` | `ind_a(w_{ℝ^p⊗ℂ}) = 1`; conjugate gives `−[L_ℂ] ≠ −1` | lemma sound; Check false (R02) |
| Lo6.3 (sample) | `M = pt`; `F = 0` | `dim T = dim M + 2m − p`; `di(v) + ξ = 0, v ∈ F ⇒ v = 0`; `B⁻¹(β) = 1`; `m = id` | agrees with Connes p. 138 |
| Lo6.4 (sample) | the four steps for `σ ∈ K⁰_c(F*)` | `B(ind_a σ) = ι_* M_T⁻¹(Φσ) = e_T(Φσ)` | CS Thm 4.14 p. 1172; CR Thm 6.4 pp. 26–27 |

- Source locators checked against the text: 41, in six sources (Debord–Skandalis 19, Connes 1994 9, Nistor–Weinstein–Xu 6, Carrillo Rouse 4, Connes–Skandalis 2, Debord–Lescure–Nistor 1); 2 slips (C01).
- Library declarations opened at the pins: 9 (among them `exists_diffeomorph_normalBundle_subset` at `Geometry/Manifold/TubularNeighborhood/Existence.lean` line 53, `exists_embedding_euclidean_of_compact` at `WhitneyEmbedding.lean` line 132, `Matrix.mul_fin_two` at `Notation.lean` line 476, `TauCeti.Foliation` at `Foliation/Basic.lean` line 63, `TauCeti.SplitK0` at `GrothendieckGroup/Split.lean` line 128); no symbol class, conormal pairing or Hadamard lemma of this shape exists in either library.
- Cross-roadmap citations resolved: all sections cited of the eleven suppliers exist on main under the cited numbers; Fo6.3 is used in the form of the open revision that the description names.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the targeted build succeeds with 7 `sorry` warnings and no other; the elaborated signatures of the 22 declarations were compared with the README (no binder lost; `m < -↑p` is a real inequality).
- One-tactic probe: none of the 7 sorried theorems closes by `rfl`, `simp`, `infer_instance` or `simp_all`; one proved theorem is a single `simp` (C07).
- Headline theorems (the calculus of Lo2, the symbol extension, `ind_ad = ind_a`, the product formula, flows, `ind_a = ind_t`): none is statable at the pins, and the module docstring names the missing carrier for each layer.
- Pull request text: title and description agree with the head (six layers, 7 `sorry`s, the dependence on the revision of Fo6.3 is stated).

Overlap check: read FoliationCStarAlgebras (main and its open revision), LieGroupoidsPoisson, IndexTheory; nothing shared with these. Beyond the three lists: restriction sequences are shared with OperatorAlgebraDynamics D6 in the étale case (owner D6, C03), and generic distribution pullbacks and products with PseudodifferentialOperators 9.2 (owner 9.2, C04).

Source independence: 24 passages compared with 6 sources, none shared beyond formulas and standard names; largest share Debord–Skandalis, 25 of 68 source citations; contents compared with Debord–Skandalis (§2.3.1, §§3.1.1–3.1.4, 3.2, 3.3): independent (the deformation to the normal cone is moved after the analytic index and merged with §3.3, Lo2, Lo3 and Lo5 draw mainly on other sources, and the order Lo1 → Lo2 → Lo3 is forced by the dependency of operators on symbols and of the index on the closure).

Research link: Lo6.4 is the longitudinal index theorem of Connes–Skandalis (1984); Lo2–Lo4 are the groupoid calculus and adiabatic index of Nistor–Weinstein–Xu (1999) and Debord–Skandalis (2019), used by Carrillo Rouse (2009) and Debord–Lescure–Nistor (2009); rests on the README's references and the texts read.

## Not verifiable

- none: all six sources were read (four on arXiv, Connes's book on the author's site, Connes–Skandalis on J-STAGE).

Automatic checks set aside as false positives: the citation resolver reports ten supplier sections as absent (PseudodifferentialOperators P2.1, P2.2, P3.1, P4.1, P4.2, P6.1; OperatorKTheory K1.6; AlgebraicKTheory A0.3, A3.3, A3.4) because those roadmaps head their subsections "2.1", "1.6", "3.4" under layers labelled P2, K1, A3; each section exists and says what is cited. It also reports two names of this roadmap's own `Suggested.lean` as absent from the libraries, which is expected.

## Source issues

- **Misprint** in Debord–Skandalis (arXiv:1907.05258v1) at Remark 3.1, p. 13: the source says the homogeneous function attached to a symbol of order m is t to the power −m times the symbol at ξ/t; it should be t to the power m, as its own Taylor expansion on the same page requires; affects nothing.
- **Misprint** in Debord–Skandalis (arXiv:1907.05258v1) at Proposition 3.3 b), p. 15: the source says the pullback of a compactly supported conormal distribution by a submersion is again compactly supported; it should be in the class without support condition unless the submersion is proper; affects nothing.
- **Gap** in Debord–Skandalis (arXiv:1907.05258v1) at §3.1.2, "Formal adjoint", p. 16: the source says the adjoint is the pushforward by inversion; it should also take the complex conjugate (and the pointwise adjoint with bundles), as the involution of the convolution algebra does; affects nothing.

## For the human reviewers

- **Scope.** The product formula of Lo4.4 (README line 659) carries no source locator; the description says the author found none for general Lie groupoids. The route given was checked here step by step, not against a published proof.
- **Scope.** Lo5.4 asserts `ind_a ∘ θ_M = ε·t_α` for every smooth flow on a compact manifold with an unspecified universal sign `ε`; Connes 1994 (pp. 139–140) states the comparison for one-dimensional foliations. Whether to fix `ε` before merging is a choice.
