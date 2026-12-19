# Review of AffineLieAlgebraTensorCategories (pull request #7192 at ab63dbb)
**Verdict:** needs changes

**Summary.** One finding blocks: §0.2 asks to prove that the contragredient functor `D` fixes each simple object `L(k, λ)`, but with the action the README itself gives, `D(L(k, λ)) ≅ L(k, −w₀λ)`, as §2.2 and §4.1 require; `sl₃` with `λ = ω₁` is a counterexample. The five repairable findings of the previous review are repaired at this head (the orientation of `S`, Zhang's false proposition, complex weights, the strange formula, Miyamoto's law), and the sixth is deferred. There are one small correction, one format note and one question for the author; nothing is left for a human to decide.

## R01 (P1) — §0.2 states that the contragredient `D` fixes each `L(k, λ)`, but `D(L(k, λ)) ≅ L(k, −w₀λ)`

An implementer asked to prove the fourth bullet of §0.2 (lines 123–125) will find it false whenever `−w₀ ≠ 1` (types `A_n` with `n ≥ 2`, `D_{2n+1}`, `E₆`), and the rest of the roadmap uses the opposite statement. The bullet defines `D(W) = ⊕_n (W_{[n]})*` with `x ⊗ tⁿ` acting by `−(x ⊗ (−t)^{−n})*` and says that `D` is "an exact contravariant involution of `O_κ` fixing each `L(k, λ)`". At `n = 0` that action is `x ↦ −x*`, the ordinary dual `g`-action, so the lowest `L_0`-eigenspace of `D(L(k, λ))` is `L(λ)* ≅ L(−w₀λ)`. `D(L(k, λ))` is simple, so it is `L(k, −w₀λ)`. For `g = sl₃` and `λ = ω₁` this is `L(k, ω₂) ≇ L(k, ω₁)`; the two have the same conformal weight, which is why the weights do not show it.

The README agrees with this elsewhere: §1.1 identifies `D` with the VOA contragredient `W′`, §2.2 states `L(k, λ)′ ≅ L(k, −w₀λ)`, and §§4.1–4.2 make `D` the rigid dual, which `F_κ` carries to `V_q(λ)* ≅ V_q(−w₀λ)`. The sources cited for the bullet do not state the fixing either: Zhang's Theorem 2.5 says only that `D` preserves `O_κ` and gives the graded-dual formula (Zhang07 lines 229–234). The smallest repair is to replace "fixing each `L(k, λ)`" by "with `D(L(k, λ)) ≅ L(k, −w₀λ)`". A Check that tells the two apart: for `sl₃`, `D(L(k, ω₁)) ≅ L(k, ω₂)`.

## Deferred findings

- D01 — stands

## Earlier findings

- R01 (orientation of `S`) — repaired. §3.4 now reads "the normalized categorical `S`-matrix of Conventions is `conj(S^{KP}) = S^{KP} C`", §5.3 reads "`(conj(S^{KP}), diag(exp(−2πi h_λ)))`", the summary says "the complex conjugate of the Kac–Peterson matrix", and §3.4 has the `sl₃`, `k = 1` Check. I recomputed it: `(conj(S^{KP}) T)³ = −i (conj S^{KP})²`, and the pair `(S^{KP}, T)` satisfies no such relation.
- R02 (Zhang's Proposition 5.8) — repaired. The clause is gone; §1.1's second bullet now states only that objects of `O_κ` "are `C₁`-cofinite and quasi-finite-dimensional (Zhang Propositions 5.10 and 5.11)".
- R03 (complex weights) — repaired. §2.1 opens with the target "the complex-weight form of 9.2: … the real-weight hypothesis replaced by finite length of every object of `C`", with Huang's Proposition 2.1 and Remarks 3.2 and 4.2 as the route; each locator checked.
- R04 (strange formula) — repaired. §3.2 opens "Prove the Freudenthal–de Vries strange formula `(ρ, ρ) = h∨ dim g/12`" with a route and a Check; I recomputed the route's degree comparison and the three values.
- R05 (type-A second owner) — not repaired: deferred (D01)
- R06 (Miyamoto's law) — repaired. §3.4 opens "Prove Miyamoto's transformation law for trace functions with a Heisenberg insertion", with hypotheses and the factor `exp(−πi ⟨v, v⟩/τ)`; it is Miyamoto's Theorem A at `α = S` with `v` replaced by `v/τ`, and the specialization `v = −z(−1)1` gives `⟨v, v⟩ = −k (z, z)` as stated.
- C01–C06, C08, C09, N01 — applied as asked. C07 and N02 — settled: `Suggested.lean` now declares nothing.

## C01 — §2.1 attributes the number "KL I, Theorem 7.9" to Zhang's Theorem 2.5, which gives no number

In the first closure item of §2.1 (line 251) the parenthesis reads "(Zhang Theorem 2.5, citing KL I, Theorem 7.9)". Zhang introduces Theorem 2.5 as proved in Kazhdan–Lusztig's paper without a theorem number; the number 7.9 comes from Huang, arXiv:1702.00133, §4 (the proof of Proposition 4.1), as the pull request's description says. Writing "(Zhang Theorem 2.5; KL I, Theorem 7.9, as cited by Huang, arXiv:1702.00133, §4)" would make the locator traceable.

## N01 — In Conventions (lines 47–50) `h` names both the Cartan subalgebra and the Coxeter number; the Coxeter number is not used again, so its clause could go or take another letter.

## Questions for the author

- §4.1 assumes `p ≥ p_KL(g)` with `p_KL(E₈) = 32`, so it covers `κ = −32`, the level opposite to `(E₈, 2)`. §5.1 nevertheless excludes `(E₈, 2)`, and Ciamprone–Giannone–Pinzari §1 say the Kazhdan–Lusztig construction does not apply at the levels of the four excluded cases. Is the bound for `E₈` strict (`p > 32`), in which case §4.1 overclaims at `κ = −32`, or does Finkelberg's argument need more than §4.1? Chen–Fu's table gives 32 as the minimal value of `p`; I could not read Kazhdan–Lusztig IV, Tanisaki or Finkelberg.

## Verified sound

| target | instances tried | values on each side | result |
|---|---|---|---|
| 0.1 Weyl modules | `sl₂`, `k = j = 1`; `k = 0` vacuum | `h = 3/12 = 1/4`; `(y⊗t)(x⊗t⁻¹)1 = [y,x]1 + 0 = 0` | true; Zhang Prop 5.1(a) at its locator |
| 0.2 `O_κ` | `sl₃`, `λ = ω₁`: top of `D(L(k, λ))` | `L(ω₁)* = L(ω₂)`, so `D(L(k,ω₁)) = L(k,ω₂) ≠ L(k,ω₁)`; `h_{ω₁} = h_{ω₂} = 1/3` | R01; other bullets match Zhang Def 2.3–2.4, Thm 2.5, Prop 5.1(b) |
| 0.3 `P₊^k` | marks of `E₆, E₇, E₈` | `(1,2,2,3,2,1)`, `(2,2,3,4,3,2,1)`, `(2,3,4,6,5,4,3,2)` give the stated sets | true |
| 0.4 KacMoody comparison | infinite sum `⊕_n L(Λ − nδ)` | excluded: `d = −L_0 + h_λ` forces one shift, finite weight spaces force finite multiplicity | true |
| 1.1 VOA modules | Zhang Thm 5.2, Props 5.10, 5.11 | 5.10 `C₁`-cofinite, 5.11 quasi-finite-dimensional; false 5.8 no longer a target | true |
| 1.2 `L_k(g)` | DLM Thm 3.7 and its proof | `L(ℓ, 0)` regular; relation `Y(e_θ, z)^{ℓ+1} = 0` | locator correct |
| 1.3 regularity | Li Thm 3.8 | class `A` ⇒ `C₂`; regular VOAs named in the theorem | locator correct |
| 2.1 braided `O_κ` | `sl₂`, `κ = i`, `λ = ω`; Huang Thm 3.1, Rem 3.2, 4.2, Prop 2.1, 4.1; HLZ VII Thm 11.8 | `h = −3i/4`; Rem 3.2 replaces real weights by finite length; 11.8(1) gives convergence and extension | true; C01 |
| 2.2 MTC `Õ_k` | `E₈` `k = 1, 2`; `E₆, E₇` `k = 1` | `60/64 = 15/16`, `96/64 = 3/2`, `(52/3)/26 = 2/3`, `(57/2)/38 = 3/4`, `c = 31/2` | Checks true |
| 3.1 theta functions | `γ = Σ(m_i + a_i)β_i` in SpecialFunctionsTheta §7.1's series; `sl₂` | exponent `πi nτ(γ,γ) − 2πi n(γ,z)` both sides; matrix `(2n)^{−1/2} e^{−πi jl/n}` | true |
| 3.2 characters, strange formula | degree-`N` term of `Δ(π · h∨(x,x)/24)`; `E₆, E₇, E₈`; `A₁, A₂` | `h∨(2r + 4N)/24 · π = h∨ dim g/12 · π`; `78, 399/2, 620`; `1/2, 2` | true |
| 3.3 Kac–Peterson | numeric `S^{KP}`: `sl₂` `k = 1, 3`; `sl₃` `k = 1, 2`; `E₆` `k = 1` | unitary and symmetric to `10⁻¹⁵`; `S_00 = 0.7071, 0.3717, 0.5774, 0.3035, 0.5774`; `(S T^{KP})³ = S²` | true |
| 3.4 Miyamoto's law | Theorem A at `α = S`, `v → v/τ`; `v = −z(−1)1` | `q^{−⟨v,v⟩/2τ²} = exp(−πi⟨v,v⟩/τ)`; `v(1)v = k(z,z)1`, factor `exp(πi k(z,z)/τ)` | true |
| 3.4 modular data, Verlinde | `sl₃` `k = 1, 2`; `E₆` `k = 1` | `conj S`: `ξ = −i`, `e^{−2πi·3.2/8}`, `+i`, each `e^{−2πi c/8}`; `S^{KP}`: residual `1`; `N` integral; `Dim = S_00⁻²` | true |
| 4.1 KL | Chen–Fu Table 1, footnote 2 | `1, 1, 3, 14, 20, 32`; KL IV printed `26` for `E₈` | matches; question |
| 4.2 negative level | QuantumGroupsAtRootsOfUnity §1.4 | `∇(λ) = Δ(−w₀λ)*`, so `D(M(k,λ)) ↦ ∇(−w₀λ)` | consistent with R01's value |
| 5.1 Finkelberg | `κ ≥ p_KL` outside the four cases | `E₆` `k ≥ 2`: `14 ≥ 14`; `E₇`: `20 ≥ 20`; `E₈` `k ≥ 3`: `33 ≥ 32` | route's hypothesis covered |
| 5.2 exceptional | `θ_X = e^{−πi/8}`, `d = √2` | `ζ = e^{πi/8}`, `ζ⁸ = −1`, `ζ² + ζ⁻² = √2`, `ε = +1`; DGNO B.16, B.20, 2.41 at their numbers | true |
| 5.3 `C(g, k)` data | `sl₃` `k = 1`; `sl₂` `k = 1` | Weyl sum gives `e^{−2πi/3}/√3 = conj(S^{KP}_{ω₁ω₁})`; `e^{2πi·3/24} = e^{πi/4}` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AffineLieAlgebras A3.1, A6.2 | yes | yes | |
| 0.1 | LieHighestWeight Layer 3 | yes | yes | `L(λ)` |
| 0.2 | AffineLieAlgebras A3.1 | yes | yes | |
| 0.3 | KacMoody §§1.5, 3.2–3.3 | yes | yes | |
| 0.4 | KacMoody §§1.5, 3.2, 3.3, 4.5 | yes | yes | |
| 1.1 | AffineLieAlgebras A6.1–A6.2 | yes | yes | |
| 1.1 | VertexOperatorAlgebrasAndTensorCategories §0.3a, §§1.1–1.3, §2.2a | yes, on main | yes | numbered paragraphs on main |
| 1.2 | VertexOperatorAlgebrasAndTensorCategories §2.2a, §3.3a | yes | yes | |
| 1.3 | VertexOperatorAlgebrasAndTensorCategories §4.0, §4.1, §4.2b | yes | yes | |
| 2.1 | VertexOperatorAlgebrasAndTensorCategories §§1.6–1.7, §§9.1–9.2 | yes | yes for real `κ`; the complex-weight form is §2.1's own target | 9.1 assumes real weights |
| 2.2 | VertexOperatorAlgebrasAndTensorCategories §§10.0a–10.3b | yes | yes | |
| 3.1 | SpecialFunctionsTheta §7.1 | yes | yes | real characteristics, Siegel half-space |
| 3.1 | ThetaSeries §§1.1, 1.6 | yes | yes | |
| 3.2 | KacMoody §§4.4–4.5 | yes | yes | |
| 3.2 | LieHighestWeight Layer 6 | yes | yes | denominator identity is the `λ = 0` case of its character formula |
| 3.2 | AffineLieAlgebras A2.2 | yes | yes | `Killing = 2h∨κ0` |
| 3.4 | VertexOperatorAlgebrasAndTensorCategories §5.3a, §§10.0a–10.0b, §§10.3–10.3b | yes | yes | 10.0a: traces with intertwiner insertions and their `SL₂(ℤ)` law; 10.3a leaves the orientation to be fixed, §3.4 fixes it |
| 3.4 | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes | yes | |
| 3.4 | QuantumGroupModularData §§1.2–1.3, 2.1–2.2 | yes | yes | |
| 3.4 | QuantumGroupsAtRootsOfUnity §§0.3–0.4, 9.5 | yes | yes | |
| 4.1 | QuantumGroupsAtRootsOfUnity §§1.1, 1.3–1.5, 2.1–2.3, 3.1–3.4 | yes | yes | |
| 4.1 | GenericQuantumGroupTensorCategories §§0.1–0.2, 1.1–1.2 | yes | yes | |
| 4.2 | QuantumGroupsAtRootsOfUnity §§1.3–1.5, 8.1–8.2, 9.1–9.2 | yes | yes | |
| 5.1 | QuantumGroupsAtRootsOfUnity §§9.2–9.5 | yes | yes | |
| 5.2 | QuantumGroupsAtRootsOfUnity §§0.4, 9.3–9.5 | yes | yes | |
| 5.2 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 5.2 | BraidedFusionWittAndCores §3.2 (open head) | yes | yes | classification of braidings; twist formula proved in §5.2 |
| 5.2 | PivotalSpherical Layer 10 | yes | yes | |
| 5.3 | QuantumGroupModularData §§1.2–1.3, 4.1 | yes | yes | |
| 5.3 | BraidedFusionAndModularData §§3.1–3.2 | yes | yes | |
| 5.3 | ModularCategoryCongruenceAndGalois Layers 3–4 | yes | yes | |

- Source locators checked against the text this round: 27 (Huang 1702.00133: 6; Zhang: 7; Miyamoto: 3; DGNO: 4; HLZ VII: 1; Li: 1; DLM: 2; Chen–Fu: 2; Krauel–Miyamoto: 1); wrong: none; one attribution (C01).
- Library declarations opened at the pin: `TauCeti.KacMoody.IrreducibleModule` (`TauCeti/Algebra/Lie/KacMoody/Irreducible.lean`), `RootPairing.affineWeylGroup`, `RootPairing.fundamentalAlcove`, `RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`, `RootPairing.Base.dualCoxeterNumber`; no modular tensor category, no `Rep_q(G)` for general `G`, no tilting category, no strange formula at the pins, as the docstring says.
- Cross-roadmap citations resolved: 13 roadmaps, 50 section ids, all found (12 on main, BraidedFusionWittAndCores at its open head).
- Elaboration: `lake env lean` on `TauCetiRoadmap/AffineLieAlgebraTensorCategories/Suggested.lean` gives no message; the file declares nothing, so there is nothing to probe with one tactic and no signature to compare.
- Automatic checks: all passed; dependency check `depcheck: 48 roadmaps, 162 edges, 0 problem(s)`, no UPWARD or CYCLE line; no change outside the folder.
- Downstream use: `Õ_k` is a modular tensor category with modular data `(conj(S^{KP}), diag(e^{−2πi h_λ}))` and Kac–Walton fusion, 9 clauses: modules → §§0.1, 0.3; VOA → §1.2; hypotheses → §1.3; MTC → §2.2 with VertexOperatorAlgebrasAndTensorCategories Layer 10; strange formula → §3.2; characters and transformation → §§3.1–3.3; analytic `S` = Kac–Peterson → §3.4 (Miyamoto's law); orientation → §3.4 first bullet; Kac–Walton → QuantumGroupsAtRootsOfUnity §9.5.
- Downstream use: Kazhdan–Lusztig equivalence, 5 clauses: `O_κ` → §0.2 (duality clause: R01); braided structure → §2.1 (complex-weight form stated there); `Rep_q(G)` → QuantumGroupsAtRootsOfUnity §§1.1, 2.1–2.3; generic case → GenericQuantumGroupTensorCategories §§0.1–1.2; equivalence → §4.1.
- Downstream use: Finkelberg equivalence, 5 clauses: `Õ_k` → §2.2; `C(G, q, s)` → QuantumGroupsAtRootsOfUnity §9.2; level `−κ` → §§4.1–4.2; Verlinde → §3.4; exceptional cases → §5.2 with ConcreteFusionCategories §§2.1–2.2 and BraidedFusionWittAndCores §3.2. Not statable in Lean at the pins; the docstring's reasons hold.

Overlap check: read FiniteTypeAVOARealization, TypeAFusionReconstruction, QuantumGroupsAtRootsOfUnity, QuantumGroupModularData, BraidedFusionWittAndCores, SpecialFunctionsTheta; shared: the type-A integral-level statements with FiniteTypeAVOARealization (D01, deferred); Kazhdan–Lusztig, Finkelberg and Kac–Peterson are excluded by QuantumGroupsAtRootsOfUnity's scope, so this roadmap owns them; the strange formula, Miyamoto's law and the complex-weight tensor theorem are stated in no other roadmap, on main or open.

Dependency check output: `depcheck: 48 roadmaps, 162 edges, 0 problem(s)`.

Source independence: 14 passages compared with 9 sources, none shared beyond forced terms (longest common run about 6 words, with Ciamprone–Giannone–Pinzari §1 on the route of §5.1); largest share Zhang07, 13 of about 62 locators; contents compared with Zhang07 (§§1–5): independent.

Research link: §§2.1, 4.1 and 5.1 are the Kazhdan–Lusztig (1993–94) and Finkelberg (1996) equivalences and their vertex-algebraic realization (Zhang 2008, Huang 2017); Huang (2018, §4) poses the remaining cases as Problems 4.2 and 4.4, taken up by Ciamprone–Giannone–Pinzari (2026). Rests on those texts, read.

Scope: mainstream mathematics — Kazhdan–Lusztig I–IV, J. Amer. Math. Soc. 6–7 (1993–94); Finkelberg, Geom. Funct. Anal. 6 (1996); Huang, Commun. Contemp. Math. 10 (2008); Zhang, New York J. Math. 14 (2008); Frenkel–Zhu, Duke Math. J. 66 (1992). Zhang checked on the journal's volume page, the others from Zhang's and Huang's bibliographies; no author matches kim-em.

## Not verifiable

- Kazhdan–Lusztig I–IV (J. Amer. Math. Soc.): not readable legally; KL I Theorem 7.9 and KL IV Corollary 2 only through Huang 1702.00133 §4 and Chen–Fu §1.1.
- Finkelberg 1996 and erratum 2013 (Geom. Funct. Anal.): paywalled; the route of §5.1 was checked only against Huang 1811.05123 §4.3 and Ciamprone–Giannone–Pinzari §1.
- Kac, *Infinite-dimensional Lie algebras*, Chapters 10, 12, 13, and Kac–Peterson 1984: no legal copy; §§3.1–3.3 were recomputed instead.
- Frenkel–Zhu 1992 (Duke Math. J.): paywalled.
- Tanisaki (2004), the source of the bound 32 for `E₈`: not cited in the README and not read.

Automatic checks set aside as false positives: the lead that VertexOperatorAlgebrasAndTensorCategories §§0.3a and 2.2a exist only at an open revision: main has both as numbered paragraphs, and the README cites them as they are on main.

## Source issues

- **Error** in Zhang07 at Proposition 5.8, p. 18: the source says every lower-truncated finitely generated generalized `V(ℓ, 0)`-module lies in `O_κ`; it should require finite-dimensional generalized weight spaces, since a Verma-induced module is a counterexample; affects the proof; corrected in print at Huang, arXiv:1702.00133, §4, Proposition 4.1.
- **Error** in Huang18 at Theorem 4.1, p. 6: the source says the Kazhdan–Lusztig equivalence holds for every `g` and every level with `ℓ + h∨ ∉ ℚ_{≥0}`; it should restrict to simply laced `g` and exclude small roots of unity, as Chen–Fu §1.1, Table 1 records; affects nothing.

## For the human reviewers

- none
