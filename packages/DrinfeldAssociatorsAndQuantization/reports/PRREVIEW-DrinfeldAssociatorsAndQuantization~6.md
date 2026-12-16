# Review of DrinfeldAssociatorsAndQuantization (pull request #6420 at 9f3eea2)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review had no finding; its four small corrections and two format notes are all taken up at this head, and the new statements were recomputed: the continuous splitting of short exact sequences with topologically free quotient, the definition of `U_h(𝔤)` as a quotient of the completed free algebra, and the injectivity, non-surjectivity and rank-zero case of the map from the generic algebra into `U_h(𝔤)[h⁻¹]`. Two small corrections remain, neither blocking: the comparison map of 4.3 is called a Hopf homomorphism without the images of `E_i`, `F_i` or the coproduct convention that makes it one, and the Jimbo paper in the references is not the one Etingof–Kazhdan VI cites. Nothing is left for a human to decide.

## C01 — The comparison map of 4.3 is a Hopf map only once the coproduct convention and the images of `E_i`, `F_i` are fixed

In 4.3 (line 126), "the assignment K_i↦exp(d_i h H_i/2) extends to an injective Hopf k((h))-algebra homomorphism" leaves two things for the implementer to guess. First, 1.3 says "Define … coproduct" without a formula and cites Etingof–Kazhdan VI §§3.2–3.3, where `Δ(E_i) = E_i⊗q^(d_i h_i) + 1⊗E_i` (Theorem 3.3), while GenericQuantumGroupTensorCategories fixes `Δ(E_i) = E_i⊗1 + K_i⊗E_i` in its Conventions. With `K_i ↦ q^(d_i h_i)` and `E_i ↦ E_i` the second is sent to `E_i⊗1 + q^(d_i h_i)⊗E_i`, which is the opposite of the first; so with the source's coproduct on `U_h(𝔤)` the map as described intertwines the generic coproduct with the opposite one. Second, `U_h(𝔤)[h⁻¹]` is not a Hopf algebra over `k((h))` for the algebraic tensor product: its coproduct takes values in `(U_h(𝔤)⊗̂U_h(𝔤))[h⁻¹]`.

Text that would be right: state in 1.3 the coproduct chosen for `U_h(𝔤)` (the supplier's, or the source's together with the word "opposite" in 4.3), give the images of `E_i` and `F_i` in 4.3, and say that the map is a homomorphism of `k((h))`-algebras compatible with coproducts through the natural map into `(U_h(𝔤)⊗̂U_h(𝔤))[h⁻¹]`, with counit and antipode. Injectivity, non-surjectivity and the restriction of modules do not depend on the choice.

## C02 — The Jimbo paper in the references is not the one Etingof–Kazhdan VI cites

In 1.3 (line 66) the full presentation is attributed to "Drinfeld, Quantum groups, Example 6.2, and Jimbo … as cited by EK VI Theorem 3.7", and the references give Jimbo's "A q-difference analogue of U(𝔤) and the Yang–Baxter equation", Letters in Mathematical Physics 10 (1985), 63–69. Theorem 3.7 of Etingof–Kazhdan VI does refer to Drinfeld's Example 6.2, but its Jimbo reference is "A q-analog of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation", Letters in Mathematical Physics 11 (1986), 247–252. The 1985 paper is the one that treats a general `𝔤` and is a reasonable choice; then "as cited by EK VI Theorem 3.7" should cover Drinfeld only, or the 1986 paper should be named as the one that theorem cites.

## Previous findings

The previous report (of `f52e6d0`) had no finding; its small corrections and format notes at this head:

- C01 — repaired: "Brochier §3.2, Proposition 3.10, with the modified duality of Proposition 3.4 (§2.2 in the arXiv v2 numbering used by the EK I note)"; 1.3 adds Drinfeld's Example 6.2 and Jimbo for `F_i` (the Jimbo entry: C02 above).
- C02 — repaired: "first h-adically complete the free k[[h]]-algebra A … form the closed two-sided ideal I … define U_h(𝔤) as the separated complete quotient lim_n A/(I+hⁿA)"; 0.1 defines `⊗̂` "For arbitrary k[[h]]-modules M and N".
- C03 — repaired: "every short exact sequence of h-adically complete topologically free modules and continuous k[[h]]-linear maps splits continuously", then "Deduce that tensoring with topologically free N preserves these short exact sequences".
- C04 — repaired: 4.3 states an injective homomorphism, its proof route, non-surjectivity in positive rank, the rank-zero case and the restriction of type-one modules (what "Hopf" means there: C01 above).
- N01 — repaired: "Layer 2: associator braided tensor categories"; "1.1 Equations, rescaling and gauge transformations".
- N02 — repaired: the needs line of 4.3 begins "§§0.1, 1.1–1.3, 2.1, 3.1–3.2, 4.1".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `⊗̂` for arbitrary modules | `M = N = k[[h]]/(h)`; `M = V[[h]]`, `N = W[[h]]`; `M = 0` | level n: `k⊗k = k`, limit `k`; free case `(V⊗W)⊗k[h]/hⁿ`, limit `(V⊗W)[[h]]`; zero gives 0 | defined, agrees with the free case | none |
| 0.1 continuous splitting | `0→M′→M→V″[[h]]→0`, `M` complete; `V″ = 0`; quotient `k[[h]]/(h)` (not free) | section `Σhⁿvₙ ↦ Σhⁿs(vₙ)` converges in `M`, is `k[[h]]`-linear, continuous; `k[[h]]→k` has no section, excluded by freeness | true; hypothesis needed | none |
| 0.1 exactness after `⊗̂N` | split sequence, `N = W[[h]]` | `M ≅ M′⊕M″` gives `M⊗̂N ≅ M′⊗̂N ⊕ M″⊗̂N` at each level and in the limit | true | none |
| 1.3 definition of `U_h(𝔤)` | relation `[E_i,F_i]`; rank 0; `𝔰𝔩₂` mod h | `sinh(d_i hH_i/2)/sinh(d_i h/2) = H_i + O(h²)`, in `A`, numerator divisible by `h`; rank 0: `A = k[[h]]`, `I = 0`; mod h: `[E,F] = H` | relations lie in `A`; quotient separated and complete | none |
| 4.3 `K_i` convention | supplier `K_i = K_(d_i h_i)`, eigenvalue `q^(d_i⟨λ,h_i⟩)` | `exp(d_i hH_i/2)E_j exp(−d_i hH_i/2) = exp(d_i a_ij h/2)E_j = q_i^(a_ij)E_j` at `q = exp(h/2)` | agrees | none |
| 4.3 Hopf compatibility | `Δ(E_i)`: supplier `E_i⊗1+K_i⊗E_i`; EK VI `E_i⊗q^(d_i h_i)+1⊗E_i` | image of supplier's: `E_i⊗1+q^(d_i h_i)⊗E_i` = flip of EK VI's | equal only up to opposite coproduct; convention not stated | C01 |
| 4.3 injectivity | `Σ c_λ exp(h⟨λ,H⟩) = 0`, `c_λ ∈ k((h))`; evaluate `H ↦ n·v`, `n ≥ 0` | `Σ c_λ (e^(h a_λ))ⁿ = 0` for all n, `e^(h a_λ)` distinct in `k[[h]]` (characteristic 0): Vandermonde gives `c_λ = 0` | true | none |
| 4.3 non-surjectivity, rank ≥ 1 | `H_i = Σ c_λ exp(h⟨λ,H⟩)`; `H ↦ t·v` in `k[t][[h]]`, shift `t ↦ t+1` | exponentials are eigenvectors with distinct eigenvalues `e^(h a_λ)`; `t` satisfies `(S−1)²t = 0`, `(S−1)t = 1 ≠ 0`: not a finite sum of eigenvectors | true | none |
| 4.3 rank 0 | empty Cartan datum | generic algebra `k(q)`, base change `k((h))`; `U_h[h⁻¹] = k((h))`; map identity | surjective, as stated | none |
| 4.3 restriction of modules | weight vector of weight μ in `V((h))` | `K_i` acts by `exp(d_i h⟨μ,h_i⟩/2) = q_i^(⟨μ,h_i⟩)`: type one, same highest weight | true | none |
| 3.2 corrected comparison | Brochier, SIGMA version | §3.2 "Two fiber functors"; Proposition 3.10 the map, resting on Proposition 3.8 and the duality of Proposition 3.4 | locator agrees | none |

The rows for statements the change does not touch stand as in the previous review, of `f52e6d0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | GenericQuantumGroupTensorCategories §§0.1–0.2, 1.1 | yes, on main | yes | 0.1 generic and divided-power models with integral specialization; Conventions fix `K_i = K_(d_i h_i)` and the coproduct (C01) |
| 2.1 | QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1 | yes, on main | yes, as conventions | citation unchanged (only the layer heading above 2.1 changed); 0.1–0.2 quasi-bialgebra and module category, 1.1–1.2 quasi-antipode and finite duals, 2.1 normalized twists with tensorator `J⁻¹`; algebraic only, h-adic versions stay here |
| 3.2 | NonsymmetricTannakaReconstruction §§1.0–1.1, 2.1–2.4 | yes, on main | yes, as conventions | unchanged citation; the changed sentence is the Brochier locator |
| 4.3 | GenericQuantumGroupTensorCategories §§0.2, 1.1 | yes, on main | yes, as conventions | 0.2 highest weights; 1.1 locally finite R action |

- Source locators checked against the text: 7 (Brochier §3.2, Propositions 3.4, 3.10, journal reference SIGMA 12 (2016), 088; Etingof–Kazhdan VI Theorems 3.3, 3.4, 3.7 and its reference list for Drinfeld and Jimbo).
- Library declarations opened at the pin: none new; the change touches no Lean statement and names no new library declaration.
- Cross-roadmap citations resolved: 4 (table above), all on main.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Automatic checks: all passed. `Suggested.lean` is unchanged since the previous review and elaborates with no error and no warning (two definitions, no theorem, no `sorry`, no `set_option`); no theorem to probe with one tactic.
- Headlines: unchanged; the three headline statements remain not statable at the pins and the module docstring names the missing carriers.
- Pull request text: title and description read against this head; the paragraph on the repairs (completion before relations, completed tensors before freeness, continuous splitting, injective comparison with its rank cases, source versions, direct dependencies) agrees with the diff; nothing to correct.

Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared.

Source independence: changed passages only: 6 passages compared with 2 sources (Etingof–Kazhdan VI, Brochier), none shared beyond formulas; largest share Etingof–Kazhdan I, as in the previous review; the change adds, removes and reorders no layer, so the contents comparison stands.

Research link: Layers 1–2 are Drinfeld (1991) and Kohno (1987); Layers 3–4 are Etingof–Kazhdan I, II (1996, 1998), VI (2008 revision), Enriquez–Geer (2007) and Gavarini (2002). EK VI uses the comparison for characters of quantized Kac–Moody algebras. Rests on the README's references and the texts read.

## Not verifiable

- Drinfeld, Quantum groups (ICM 1986), Example 6.2: not read (no legal copy at hand); that Example 6.2 is the presentation rests on the reference in Etingof–Kazhdan VI, Theorem 3.7.
- Jimbo, Letters in Mathematical Physics 10 (1985), 63–69: not read; only the bibliographic data were compared with the reference list of Etingof–Kazhdan VI.
- Brochier, arXiv:1604.08450v2: not read; that its §2.2 is §3.2 of the published version rests on the note in Etingof–Kazhdan I and on the published version.
- Etingof, Gelaki, Nikshych, Ostrik, Tensor Categories, §5.16.1 and §8.27.7; Drinfeld (1991); Kohno (1987): not opened in this round, the change does not touch these locators.

## Source issues

- **Misprint** in Etingof–Kazhdan VI at Theorem 3.3, p. 5: the source says the coproduct of a Cartan element `h` is zero; it should be the primitive coproduct `h⊗1+1⊗h`; affects nothing.

## For the human reviewers

- none
