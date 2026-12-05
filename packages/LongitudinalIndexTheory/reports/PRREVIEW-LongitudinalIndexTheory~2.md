# Review of LongitudinalIndexTheory (pull request #3409 at 10aabed)

**Verdict:** accepted

**Summary.** Accepted: the two false sentences of the previous review (the module `ℰ_E` of Lo3.2 and the conjugate-structure Check of Lo6.2) are corrected, and the seven small corrections and two format notes are all applied, without a new problem in the changed passages. This round has no finding, no small correction and no format note. Two points on scope remain for the human reviewers, as before.

## Previous findings

- R01 — repaired: Lo3.2 (line 421) now reads "a countably generated module, which is all K4.2 uses; for `E = M × ℂ` it is `C*_r(G)` itself, finitely generated and projective only when `G` is étale".
- R02 — repaired: the Check of Lo6.2 now gives "multiplication by `(−1)^p [Λ^p N ⊗ ℂ]` … which is `(−1)^p` when `N` is orientable", with the tautological line bundle over `ℝP²` as the non-orientable instance.
- C01 — repaired: the References give arXiv:funct-an/9702004; Theorem 3 is cited at p. 16 and Theorem 7 (iv) at p. 25.
- C02 — repaired: the Conventions define `B(x) = x ⊠ β` with OperatorKTheory K3.4's product and derive the isomorphism from K3.1 and K3.4; Lo6.3 cites that definition and lists K3.4.
- C03 — repaired: Lo4.3 says "OperatorAlgebraDynamics D6 has the étale case; this is the case of a general Haar system", and the scope and the supplier contract say the same.
- C04 — repaired: Lo1.3 takes pushforward, pullback and product from PseudodifferentialOperators 9.2, with the transversality computation `N*_yZ₁ ∩ N*_yZ₂ = 0`; the scope owns only the conormal classes and symbols.
- C05 — repaired: the Check of Lo5.1 uses `h(y)∂_θ` with `h ∈ C_c^∞(ℝ)`, `h(y₀) ≠ 0`, and compares the source fibres over `y₀`.
- C06 — repaired: Lo3.4 (d) states that D4.Harmonic's transform has no conjugation and identifies `V*_x` with the dual group by `ξ ↦ (u ↦ e^{−i⟨u, ξ⟩})`.
- C07 — repaired: `indexIdempotent_of_inverse` is gone from `Suggested.lean`; the Check of Lo3.3 keeps the statement in prose.
- N01 — repaired: the three declaration names stand in an item of Lo1.2 above the Checks, and the Checks are prose.
- N02 — repaired: Lo3.3, its `*Needs:*` line, the scope and the supplier contract cite A3.2 for the relative group and A3.3 for its exact sequences.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Lo3.2, the module `ℰ_E` (sample) | pair groupoid of a closed `M`, `dim M > 0`; `G` étale, `M` compact | `ℰ = K(L²(M))` over itself, identity not compact, not finitely generated; étale: `C*_r(G)` unital, free of rank 1 | new sentence true; K4.2 asks for countably generated modules only |
| Lo6.2, conjugate-structure Check (sample) | `T = pt`, `p = 1`; `T = ℝP²`, `N` tautological | point: `−1` on `K⁰_c(ℂ)`; `ℝP²`: `−[L_ℂ]`, `c₁(L_ℂ) ≠ 0` in `H²(ℝP²; ℤ) = ℤ/2`, so `≠ −1` in `ℤ ⊕ ℤ/2` | true; agrees with IndexTheory's `(−1)^n det(V_ℂ)` |
| Conventions, Bott map `B(x) = x ⊠ β` | `A = ℂ`, `k = 1`; `β → −β` | `B(1) = 1 × β = β`, a generator of `K₀(C₀(ℝ²)) = ℤ`; `x × θ(b[1]) = θ(b(x × 1))`; `B → −B` | isomorphism from K3.1 periodicity and K3.4; K3.1 has `θ_(Sℂ)(b_ℂ[1]) = β` |
| Lo6.3, `ind_t = B⁻¹ ∘ e_T ∘ Φ` (sample) | `M = pt`; `β → −β` | `Φ(1) = β`, `B⁻¹(β) = 1`; `(−B)⁻¹ ∘ e_T ∘ (−Φ) = B⁻¹ ∘ e_T ∘ Φ` | Checks agree with the new definition of `B` |
| Lo1.3, operations from 9.2 (sample) | `ℝ²`, `Z₁ = ℝ × 0`, `Z₂ = 0 × ℝ`; `Z₁ = Z₂` | conormals `span(dy)`, `span(dx)`, intersection 0, no opposite covectors; equal case: `(0, η)` and `(0, −η)` both occur | product defined, resp. undefined, as the Check says; submersion: empty normal set |
| Lo3.4 (d), Fourier identification (sample: Lo3.2 route) | group `ℝ`, `χ_ξ(u) = e^{−iuξ}` | `f̂(χ_ξ) = ∫ f(u) e^{−iuξ} du = ℱf(ξ)`; `ℱ(f′) = iξ ℱf` | agrees with D4.Harmonic's unconjugated transform |
| Lo4.3, restriction sequence (sample) | étale `G`, invariant open `U` | D6: full sequence exact, reduced injective at `U` and onto `F`, middle exact when amenable | étale case is D6's; README's general Haar case does not restate it |
| Lo5.1, Check "Two integrations" | `h ∈ C_c^∞(ℝ)`, `h(y₀) ≠ 0` | support `S¹ × supp h` compact; `h(y₀)∂_θ` on `L²(ℝ)`: kernel 0; on `S¹`: constants | true |
| Lo3.3, relative group (sample) | AlgebraicKTheory headings | 3.2 "relative triple group of an additive functor", 3.3 "boundary and the exact sequences", 3.4 unitizations | citations resolve |
| `Suggested.lean` after the removal | whole file | 20 declarations, 7 `sorry` warnings at lines 114, 130, 145, 153, 162, 170, 231 | elaborates; no other diagnostic |

The rows for the untouched statements stand as in the previous review, of `83bb31f`.

- Source locators: the three corrected ones (arXiv:funct-an/9702004; Theorem 3, p. 16; Theorem 7 (iv), p. 25) are the values read in the text in the previous round; no source passage was added by the change.
- Supplier sections opened on main for the changed citations: 8 (PseudodifferentialOperators 9.2 in "Layer 9 … (P8)"; OperatorKTheory 3.1, 3.4, 4.2; OperatorAlgebraDynamics D4.Harmonic, D6; AlgebraicKTheory 3.2–3.3; IndexTheory Conventions), each saying what is cited.
- Dependency check: `depcheck: 52 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 7 `sorry` warnings and nothing else; no statement changed, one proved theorem was removed, and no name of it remains in the README.
- Pull request text: title and description still describe the head (six layers, 7 `sorry`s, the eleven suppliers, the dependence of Lo5.3 on the revision of Fo6.3); the change adds no supplier and removes no section.

Overlap check: read FoliationCStarAlgebras, LieGroupoidsPoisson, IndexTheory; nothing shared. The two shared objects of the previous round now have one owner each: the étale restriction sequences are OperatorAlgebraDynamics D6's, and the generic pullback, product and pushforward of distributions are PseudodifferentialOperators 9.2's.

Source independence: changed passages only; 9 changed passages compared with 3 sources (Debord–Skandalis, Nistor–Weinstein–Xu, Connes–Skandalis), none shared beyond formulas and standard names; largest share Debord–Skandalis, 25 of 68 source citations; no layer added, removed or reordered, so the contents comparison of the previous review stands: independent.

Research link: Lo6.4 is the longitudinal index theorem of Connes–Skandalis (1984); Lo2–Lo4 are the groupoid calculus and adiabatic index of Nistor–Weinstein–Xu (1999) and Debord–Skandalis (2019), used by Carrillo Rouse (2009) and Debord–Lescure–Nistor (2009); rests on the README's references and the texts read.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver reports ten supplier sections as absent (PseudodifferentialOperators P2.1, P2.2, P3.1, P4.1, P4.2, P6.1; OperatorKTheory K1.6; AlgebraicKTheory A0.3, A3.2, A3.4) because those roadmaps head their subsections "2.1", "1.6", "3.2" under layers labelled P2, K1, A3; each section exists and says what is cited. It also reports two names of this roadmap's own `Suggested.lean` as absent from the libraries, which is expected.

## Source issues

- none

## For the human reviewers

- **Scope.** The product formula of Lo4.4 carries no source locator; the description says the author found none for general Lie groupoids. The route given was checked step by step in the previous round, not against a published proof.
- **Scope.** Lo5.4 asserts `ind_a ∘ θ_M = ε·t_α` for every smooth flow on a compact manifold with an unspecified universal sign `ε`; Connes 1994 (pp. 139–140) states the comparison for one-dimensional foliations. Whether to fix `ε` before merging is a choice.
