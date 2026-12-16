# Review of DrinfeldAssociatorsAndQuantization (pull request #6420 at f52e6d0)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: section 1.3 now keeps only the presentation and its Hopf maps, and topological freeness, the reduction to `U(𝔤)` and the universal R are conclusions of 4.3 after the quantization identification, so 1.3 no longer rests on 4.3; the five targets that referred to an unspecified carrier are stated. There are four small corrections (one of them a locator the previous review itself suggested, which is right only for an older version of the cited paper) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The corrected comparison morphism is in §3.2 of Brochier's paper as published, not §2.2

In 3.2 and in the references the README cites "Brochier §2.2", linking the arXiv abstract page. In the version that page now serves (v3, the text published as SIGMA 12 (2016), 088), Section 2 is "Poisson groups" and has no subsections; the two fibre functors and the corrected monoidal isomorphism are §3.2, Proposition 3.10, which rests on the modified duality of Proposition 3.4 (Brochier16 lines 257–312). The number 2.2 is the one the note in Etingof–Kazhdan I gives, and that note cites v2 of the preprint (EK1 lines 1464–1467, 1771); the previous review passed it on without opening the paper. Text that would be right: "Brochier §3.2, Proposition 3.10 (§2.2 in the numbering of arXiv v2, which the note in EK I uses)".

In the same way, "Etingof–Kazhdan VI §§3.2–3.3 for the presentation and its Hopf maps" in 1.3 leads to the Borel half only: Theorems 3.3 and 3.4 give the generators `h`, `E_i`, their relations and the coproduct of `E_i`; the full presentation with `F_i` is not printed there, and Theorem 3.7 refers for it to Drinfeld's "Quantum groups", Example 6.2, and to Jimbo. Add that reference for the `F_i`, the `[E_i, F_j]` relation and the antipode.

## C02 — In 1.3 the relation ideal is not an ideal of the free algebra before completion

"the h-adic completion of the quotient of the free k[[h]]-algebra on H_i,E_i,F_i by the formal Cartan and quantum Serre relations": the relation for `[E_i, F_i]` has right-hand side `sinh(d_i h H_i/2)/sinh(d_i h/2)`, a series in `h` whose coefficients are polynomials in `H_i` of unbounded degree, so it is not an element of the uncompleted free algebra and the quotient as written cannot be formed. The next sentence already speaks of "the closed relation ideal", which is the intended object: the quotient of the h-adically completed free algebra by the closed two-sided ideal the relations generate. Exchange the two operations in the definition. The same paragraph uses `⊗̂` on `U_h(𝔤)` (for the coproduct) before 4.3 shows it topologically free, while 0.1 defines `⊗̂` "For M=V[[h]] and N=W[[h]]"; the inverse-limit formula of 0.1 makes sense for any two modules, and one clause there saying so would cover this use.

## C03 — The tensor-exactness statement of 0.1 holds for every additive functor

"Prove that tensoring with N preserves split short exact sequences of topologically free modules": any additive functor preserves split exact sequences, so as written the target asks an implementer for nothing. The content is in the step before it: a short exact sequence `0 → M′ → M → M″ → 0` of complete modules with `M″ = V″[[h]]` splits continuously (lift a basis of `V″` and extend by completeness of `M`). Stating that, "every short exact sequence of topologically free modules splits, hence stays exact after `⊗̂N`", gives the claim something to prove.

## C04 — The comparison of `U_h(𝔤)[h⁻¹]` with the generic model has a map but no conclusion

In 1.3 and 4.3, "Compare U_h(𝔤)[h⁻¹] with the base change constructed in §1.3, sending K_i to exp(d_i h H_i/2)" now names the algebra, the coefficient map and the image of `K_i`, which is what the previous review asked for; what is to be proved about the map is still left to the reader. It would be: the assignment extends to a homomorphism of Hopf algebras over `k((h))` from the generic algebra at `q = exp(h/2)` into `U_h(𝔤)[h⁻¹]`, which is injective and not surjective (the images of the PBW monomials stay independent because the series `exp(h⟨λ,H⟩)` for distinct `λ` are linearly independent over `k((h))`, and `H_i` is not in the image), and under which a finite-dimensional type-one module of 4.3 restricts to the generic module with the same highest weight.

## N01 — Two headings describe what the change moved or removed

"Layer 2: braided tensor categories and monodromy" now holds 2.1 only, the monodromy comparison being 4.4; "1.1 Equations, associator actions and gauge transformations" no longer has an associator action, since the action of GRT₁ left the section. The overview already says "Layer 2 builds associator braided categories". The headings would follow it.

## N02 — Section 4.3 uses 0.1 without listing it

Its first paragraph uses "degreewise completed tensors of §§0.1 and 3.1" and its third the product completion, while the needs line begins at §§1.1–1.3. The dependency is there through 1.3 and 3.1; adding §0.1 makes the line say what the section uses.

## Previous findings

- R01 — repaired: "Topological freeness, reduction to U(𝔤) and the universal R are conclusions of §4.3"; 4.3 deduces them "from this quantization identification (EK VI Corollary 3.5 and Theorem 3.7)" and does not need them from 1.3.
- R02 — repaired: universal R "in U_h(𝔟₊)⊗̂U_h(𝔟₋), the product completion over opposite positive-root degrees"; base change "along q↦exp(h/2) into k((h))"; 0.1's four statements; 1.1's braided monoidal functor; finite, weak and restricted graded duals in 3.1 (see C02–C04 for what is left, none blocking).
- C01 — repaired: the Drinfeld–Kohno comparison is 4.4, with needs "§§1.2–1.3, 2.1, 4.3"; the overview gives the order 4.1, 4.3, 4.2, 4.4 (the Layer 2 heading: N01).
- C02 — repaired: the cocycle field reads `cobracket ⁅x, y⁆ = ⁅x, cobracket y⁆ - ⁅y, cobracket x⁆` with `import Mathlib.Algebra.Lie.TensorProduct`; the two private definitions are gone.
- C03 — repaired: the GRT₁ statement is withdrawn; "Grothendieck–Teichmüller group and associator-torsor classification is outside this roadmap", and 1.2 obtains non-emptiness for each µ by rescaling.
- C04 — partly repaired: the correction is cited and in the references, at "Brochier §2.2", which is the numbering of an older version (C01).
- C05 — repaired: "Etingof–Kazhdan I §§1.3–1.4 and §7.7"; "Gavarini … Theorem 1.6"; "Enriquez–Geer Theorems 2.1 and 3.1 and §4".
- C06 — repaired: the description now describes this folder (twelve sections, two declarations, no theorem) and the pins it names are those of the manifest.
- N01 — repaired: the sentences answering an earlier discussion are gone from 4.3, 4.4, the scope section and the Lean docstrings.
- N02 — repaired: 3.1 names `LieBialgebraData` and `cyclicPermutation`; the module docstring is titled "…: target signatures" and says the README is the specification.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `M⊗̂N ≅ (V⊗W)[[h]]`, reduction, base change | `V = 0`; `V = W = k`; `V, W` infinite-dimensional; `K/k` | level n: `(V⊗W)⊗k[h]/hⁿ` both sides; limit `(V⊗W)[[h]]`; mod h `V⊗W`; `Σ hⁿ vₙ⊗wₙ` not in algebraic tensor | true | none |
| 0.1 tensor exactness | split sequence; additive functor | holds for any additive functor; sequences with free complete quotient split | true, no content | C03 |
| 1.1 equations ⇔ braided monoidal functor | generators of parenthesized braids | associativity move ↦ Φ, crossing ↦ permutation∘`exp(µh t_ij/2)`; pentagon and two hexagons are the defining relations | agrees with conventions and 2.1 | none |
| 1.2 non-empty for each µ ≠ 0 | `t ↦ λt` on completed `U(𝔱_n)` | `Φ(λx,λy)` with `exp(λµ t/2)` satisfies pentagon and hexagons; `λ = µ′/µ` | true | none |
| 1.3 presentation, `K_i` | EK VI Theorems 3.3, 3.4; `[E_i,F_i]` | source `Δ(E_i) = E_i⊗q^(d_i h_i)+1⊗E_i`, `q = exp(ℏ/2)`: `exp(d_i h H_i/2)` as README; RHS series of unbounded H-degree | convention agrees; order of quotient and completion | C02, C01 |
| 1.3 coefficient map | `q ↦ exp(h/2)` | `k` algebraically closed in `k((h))`, so `exp(h/2)` transcendental; infinite order; roots `exp(h/2M)` exist | supplier's hypotheses met | C04 |
| 3.1 cocycle (README and Lean) | `[x,y]=y`, `δy = x⊗y−y⊗x`, `δx = 0` | LHS `δy`; `[x,δy] = x⊗y−y⊗x`, `[y,δx] = 0`; `⁅x,a⊗b⁆ = ⁅x,a⁆⊗b + a⊗⁅x,b⁆` by `simp` | equal; README = Lean | none |
| 3.1 doubles | EK I §7.4; Enriquez–Geer §4.2 | `𝔞` discrete, `𝔞*` full dual with weak topology; ℕ-graded of finite type with graded dual | agrees | none |
| 3.2 finite-dimensional comparison | EK I Proposition 9.7 note; Brochier v3 | note cites v2 "Subsection 2.2"; v3 has it in §3.2, Propositions 3.4, 3.10 | statement right, locator old | C01 |
| 4.3 duality, doubles, flatness | Enriquez–Geer Theorems 2.1, 3.1, §4.2; EK VI Corollaries 3.5, 3.6, Theorem 3.7 | 2.1 duality, 3.1 doubling, §4.2 graded finite type; 3.5 flat by definition of quantization, 3.6 Serre ideal, 3.7 double | agrees; no input from 1.3 beyond the presentation | none |
| 4.3 universal R carrier | EK VI §4.2 | source: `R ∈ U_ℏ(𝔟₊)⊗̂U_ℏ(𝔟₋)` from `U_ℏ(𝔟₊) → U_ℏ(𝔟₋)*ᵒᵖ`, completion by grading | agrees | none |
| 4.4 Check (moved from 2.2) | `𝔰𝔩₂`, `V₁⊗V₁` | Casimir `n(n+2)/2`: Ω = `(4−3)/2 = 1/2` on Sym², `(0−3)/2 = −3/2` on Λ²; `e^(h/4)`, `−e^(−3h/4)` = `q^(1/2)`, `−q^(−3/2)` | agrees | none |

The rows for statements the change does not touch stand as in the previous review, of `76b075d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | GenericQuantumGroupTensorCategories §§0.1–0.2, 1.1 | yes, on main | yes | 0.1: `U_q → k⊗_A U_A` an isomorphism for any field and `q` of infinite order, here `k((h))`, `exp(h/2)`; the integral form itself is its supplier's |
| 3.2 | NonsymmetricTannakaReconstruction §§1.0–1.1, 2.1–2.4 | yes, on main | yes, as conventions | 1.0 coring reconstruction, 1.1 coend coalgebra and universal coaction, 2.1–2.4 bialgebra on the coend, antipode from duals; algebraic only, the equicontinuous complete-module reconstruction is stated in 3.2 itself |
| 4.2 | QuasiHopfAlgebrasAndTwists §§2.1, 3.1–3.2 | yes, on main | yes, as conventions | arbitrary normalized twists, quasi-hexagon, braided twisting |
| 4.3 | GenericQuantumGroupTensorCategories §§0.2, 1.1 | yes, on main | yes, as conventions | highest weights; `c = τDΘ`, `D` acting by `b(λ,μ)` |
| 4.4 | GenericQuantumGroupTensorCategories §1.1 | yes, on main | yes | normalization `b(λ,μ)` on highest-weight vectors, `q^(1/2)` for the Check |

- Source locators checked against the text: 12 (EK VI Theorems 3.3, 3.4, Corollaries 3.5, 3.6, Theorem 3.7, §4.2, Theorems 4.1, 4.2; EK I §7.4, Proposition 9.7 note; Enriquez–Geer Theorems 2.1, 3.1, §4.2; Brochier §3.2).
- Library declarations opened at the pin: `TensorProduct.LieModule` bracket on `L ⊗[k] L` (`Mathlib/Algebra/Lie/TensorProduct.lean`), used through a probe: `⁅x, a ⊗ₜ b⁆ = ⁅x, a⁆ ⊗ₜ b + a ⊗ₜ ⁅x, b⁆` closes by `simp`.
- Cross-roadmap citations resolved: 5 (table above), all on main; no roadmap on main or at an open head cites this roadmap, so moving 2.2 to 4.4 breaks nothing.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed. `Suggested.lean` elaborates with no error and no warning (no `sorry`, no theorem, no `set_option`). `#check @LieBialgebraData.cocycle` shows binders `k`, `L`, `CommRing`, `LieRing`, `LieAlgebra` kept and the cocycle with Mathlib's bracket; nothing changed. One-tactic probe: no theorem to probe.
- Headlines: the three headline statements remain not statable at the pins, and the module docstring names the missing carriers for each; the GRT₁ torsor is no longer a statement of the roadmap.
- Pull request text: title and description read against this head; section count (twelve), declarations (two), pins (Lean v4.37.0-rc1, Tau Ceti f98bd9c, Mathlib 9a422c5) and the described moves agree.

Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared (a search of main and the open heads for Lie bialgebras, Etingof–Kazhdan and Drinfeld–Kohno finds no other owner).

Source independence: changed passages only: 7 passages compared with 4 sources (Etingof–Kazhdan I and VI, Enriquez–Geer, Brochier), none shared beyond formulas; largest share Etingof–Kazhdan I, as in the previous review; the change moves one section and adds no layer, and the contents comparison stands.

Research link: Layers 1–2 are Drinfeld (1991) and Kohno (1987); Layers 3–4 are Etingof–Kazhdan I, II (1996, 1998), VI (2008 revision), Enriquez–Geer (2007) and Gavarini (2002). EK VI uses the comparison for characters of quantized Kac–Moody algebras. Rests on the README's references and the texts read.

## Not verifiable

- Etingof, Gelaki, Nikshych, Ostrik, Tensor Categories, §5.16.1 and §8.27.7: not read (no legal copy in the previous round; not tried again, the change does not touch these locators).
- Drinfeld, Leningrad Math. J. 2 (1991), and Kohno, Ann. Inst. Fourier 37 (1987): not read; the README gives no locator in either.
- Brochier, arXiv:1604.08450v2: not read; that its §2.2 is the §3.2 of v3 rests on the note in Etingof–Kazhdan I and on v3.
- Drinfeld, Quantum groups (ICM 1986), Example 6.2: not read; C01 relies on EK VI's reference to it.

## Source issues

- **Misprint** in Etingof–Kazhdan VI at Theorem 3.3 (and the proof of Proposition 3.2), pp. 4–5: the source says the coproduct of a Cartan element `h` is zero; it should be the primitive coproduct `h⊗1+1⊗h`; affects nothing.

## For the human reviewers

- none
