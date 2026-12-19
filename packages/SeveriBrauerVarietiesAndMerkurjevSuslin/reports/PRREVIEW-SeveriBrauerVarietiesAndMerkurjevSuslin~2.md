# Review of SeveriBrauerVarietiesAndMerkurjevSuslin (pull request #7211 at ae008d8)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason. The four findings of the previous review are repaired: the new §3.5 (Merkurjev–Suslin's Theorem 15.6) matches the source and removes the cycle with NormResidueIsomorphism, and §1.3 now has owners for all its inputs. One finding remains, on text the previous review did not test: the characteristic-p statements (no p-torsion in K₂, Hilbert 90 for K₂ of an Artin–Schreier extension) are already targets of KTheoryFiniteLocalFields §§3.0 and 3.4 on main, and neither roadmap names the other for them. There are four small corrections and one format note, and one question carried over. For a human: the main source, Gille–Szamuely, was again not read.

## R01 (P2) — The characteristic-p statements of §§3.1 and 3.3 are already targets of KTheoryFiniteLocalFields on main, and neither roadmap cites the other for them

Two roadmaps would each have an implementer prove the same theorems, by different routes and on different carriers, and nothing tells a reader which one the library is to contain.

KTheoryFiniteLocalFields, which is on main and earlier in the merge order, has:

- in §3.0, Izhboldin's theorem that `K^M_n(F)` has no p-torsion for every field F of characteristic p and every n, stated in its `Suggested.lean` as `milnor_no_p_torsion`;
- in §3.4, "Artin–Schreier Hilbert 90 for K₂": for every Artin–Schreier extension L of F of degree p, exactness of `0 → K₂(F) → K₂(L) → K₂(L) → K₂(F)` with maps `1 − σ` and the norm, and `K₂(F)[p] = 0`.

Here, the fifth bullet of §3.3 (line 1277, "A field of characteristic p > 0 has no p-torsion in `K^M_2`") and `milnorK_two_no_char_torsion` in `Suggested.lean` are the case n = 2 of the first. §3.1 (line 1131, "No hypothesis is made on the characteristic of k") contains the exactness at the middle term of the second. The scope section and the supplier contracts name KTheoryFiniteLocalFields only as a consumer, and KTheoryFiniteLocalFields §3.4 at this head cites only §3.2 of this roadmap.

The smallest repair has two parts, both possible in this pull request, which already edits KTheoryFiniteLocalFields §3.4:

- For the torsion statement, cite KTheoryFiniteLocalFields §3.0 in §3.3 in place of the fifth bullet, drop `milnorK_two_no_char_torsion`, and list the deferral in the scope section. §3.0 there needs nothing from this roadmap, so no cycle arises.
- For Hilbert 90, decide the owner and say so in both texts. §3.1 cannot cite KTheoryFiniteLocalFields §3.4, which needs §3.2 here. So either §3.1 keeps the theorem without a hypothesis on the characteristic and KTheoryFiniteLocalFields §3.4 takes the exactness at the middle term from §3.1 (it keeps its own statement, which adds injectivity on the left); or §3.1 is restricted to p invertible in k, and the Artin–Schreier remarks of §§0.6, 2.5 and 3.1 go.

## C01 — The Galois residue of §1.3 and that of K2SymbolsBrauerPartII §1.6 have opposite signs in degree two, and only the scope section says so

K2SymbolsBrauerPartII §1.6, on main, defines `∂ : H²(F, ℤ/m(2)) → H¹(k, μ_m)` with `∂(κ(u) ∪ κ(π)) = −κ(ū)`. §1.3 here defines the residue in every degree with `∂(Inf(x) ∪ κ_m(π)) = x`, so `∂(κ(u) ∪ κ(π)) = κ(ū)`. The scope section records this correctly (lines 1494–1496), but §1.3 itself does not, so an implementer of §1.3 has no statement tying the two maps together. A Check in §1.3 would do: over `ℚ_7` with m = 3, the residue of `κ(3) ∪ κ(7)` is `κ(3)` here and `−κ(3) = 2κ(3)` in K2SymbolsBrauerPartII §1.6, and 3 is not a cube modulo 7.

## C02 — §3.4 states the reduced norm criterion for prime degree, while the theorem it cites is for squarefree degree

Merkurjev–Suslin's Theorem 12.2 (Mer82 line 1031) takes a central simple algebra of squarefree degree r prime to the characteristic, with the cup product in `H³(F, μ_r^{⊗2})`. §3.4 and its last Check restrict to a prime ℓ. The squarefree case follows from the prime case by the argument of step 1: for `A = A₁ ⊗ A₂` of coprime prime degrees, `Nrd(A^×) = Nrd(A₁^×) ∩ Nrd(A₂^×)`, by passing to a maximal subfield of one factor and using the norm principle of §0.7. Would the author add it under "Deduce", or say in the Check that the source's squarefree form is not stated here?

## C03 — Downstream consumers lists fewer sections than NormVarietiesAndRostVarieties and K2SymbolsBrauerPartII use

The paragraph at lines 1452–1459 gives §§0.6, 1.4, 2.3 and 2.5 for NormVarietiesAndRostVarieties. Its *Needs:* lines at this head also cite §§0.2, 0.3, 1.2, 1.3, 1.5, 2.1 and 2.2. K2SymbolsBrauerPartII's contract "From SeveriBrauerVarietiesAndMerkurjevSuslin" also consumes §1.2. Add them.

## C04 — NormResidueIsomorphism still says that §3.4 here uses its §§1.6 and 2.2

In `TauCetiRoadmap/NormResidueIsomorphism/README.md`, the Downstream consumers paragraph (line 1202) reads "SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 uses §§1.6 and 2.2 in degree two". At this head §3.4 uses §3.5 and nothing from NormResidueIsomorphism, as the pull request's description says. Delete that sentence there.

## N01 — "In particular" in the third bullet of §2.1 covers cases the sentence before it excludes

The bullet states `A_{d-i}(X, K^M_{j-d}) = H^i(X, 𝒦_j)` for `0 ≤ j ≤ 2` and then "In particular" `H^i(X, 𝒦_{i+1}) = A_{d-i}(X, K^M_{i+1-d})` for every i (lines 878–884). For i ≥ 2 this is not an instance of the first sentence. It is still true, because only the terms `K₂`, `K₁` and `K₀` of the Gersten resolution of `𝒦_{i+1}` enter `H^i`. Say that instead of "In particular".

## Questions for the author

- Step 4 of §1.6 attributes to Gille–Szamuely, Facts 7.6.10, the existence of a global character χ with `χ ∪ κ(a_i) = α_i` for all i whenever such characters exist locally at every place. Is it stated there in this form, and which supplier section provides it? ArithmeticGaloisDuality §§R02.4.3, R02.4.5b and R02.4.6 give Poitou–Tate duality and Grunwald–Wang, not this statement. I could not read Gille–Szamuely from a legal place.

## Previous findings

- R01 (§3.4 rested on NormResidueIsomorphism): repaired. Step 2 now reads "By the exactness at `H²(k, μ_ℓ^{⊗2})` of the sequence of §3.5 for K"; the contract "From NormResidueIsomorphism" is gone; §3.5 states Theorem 15.6 with *Needs:* §§0.6, 1.1–1.3, 1.5, 3.1, 3.2.
- R02 (unowned inputs of the residue in §1.3): repaired. The sketch cites "ArithmeticGaloisDuality §R02.2.1, statement 4 of the degeneration of the Hochschild–Serre spectral sequence", EtaleCohomologyFoundations §F.3a and ProfiniteCohomology §§10.1, 10.7, 11.5, 11.6; each states what is used.
- R03 (restated symbol algebra and Brauer symbol): repaired. §1.5 reads "Tau Ceti proves that … `β_ζ{a, b} = [A_ζ(a,b)]`"; `Suggested.lean` imports Tau Ceti's symbol and states `merkurjevSuslin_brauerSymbolMod` on it.
- R04 (norm Checks false for inseparable extensions): repaired. §2.3 reads "for K purely inseparable of degree q it is `x ↦ x^q`, which is injective"; §2.5 says "K separable of degree p".
- C01–C05 and N01: all applied (sign sentence, Albert form, "proof of Lemma 1.15", "nonarchimedean", the two consumers, the "follows" sentences).

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
|---|---|---|---|---|
| 0.2 `SB_d(A)` has a point iff `ind ∣ d` | `A = M_2(D)`, D quaternion | minimal right ideal has dim `n·d = 4·2 = 8`; `SB(A)` needs dim 4: none; `SB_2(A)`: one | holds | none |
| 0.3 Châtelet; index = gcd of point degrees | conic over ℝ; `M_2(D)` | degrees all 2 = `ind ℍ`; twisted linear dims `2d'−1` odd, hyperplane has dim 2 | holds | none |
| 0.4 `Pic X = eℤ`, embedding in `ℙ^N` | conic (n = e = 2); degree 4, period 2 | `N+1 = C(3,1) = 3`; Pic `2ℤ`, point degrees in `4ℤ` | holds | none |
| 0.6 norm hypersurface; symbol split by `k(X)` | `𝔽₇((t))`, a = 3; closure of Z, p = 3 | cubes mod 7 are {1,6}; `{a,b} = N{α^p,y} = pN{α,y}`; singular locus `l₁=l₂=z=0` nonempty for p ≥ 3 | holds; Hae19 Lemma 1.15 proof agrees | none |
| 0.7 Wang; `SK₁` killed by index | separable L, Sylow field E; purely inseparable L | `K₁(D)→L^×→K₁(D)` is `ind`; `a^{[E:k]}`, `a^p` trivial, coprime; `a^p = 1 ⇒ a = 1` | holds | none |
| 1.2 Galois symbol | ℚ, a = 2, m = 2 | `N(1+√2) = −1`, so `κ(2)∪κ(−1) = 0` | holds | none |
| 1.3 residue decomposition | inputs: P, I/P, Hochschild–Serre | `H^q(P)=0`; `H¹(I,ℤ/m(j)) = ℤ/m(j−1)`, `H^{≥2}(I) = 0`; two rows, split by `∪κ(π)` | holds; inputs owned | none |
| 1.3 `∂`, `s_π`, inseparable norm | `ℚ_5`, π = 5, 10; `𝔽₂(s)/𝔽₂(t)`, m = 3 | `∂{2,5} = {2}`, 2 non-square mod 5; `λ_{10}{5} = {1/2} = {3}`; `κ₃(t) = 2Res⁻¹κ₃(s)` | holds | none |
| 1.3 vs K2SymbolsBrauerPartII §1.6 | `κ(u)∪κ(π)` | here `κ(ū)`; there `−κ(ū)` | opposite, recorded in scope only | C01 |
| 1.4 reductions | statement 2 at n = 1; ℓ-special | connecting map sends ω to its class in `k^×/p^{r−1}`; char p ≠ ℓ forces perfect | holds; Hae19 Lemma 1.3, Def. 1.9 agree | none |
| 1.5 `β_ζ`, norm criterion | m composite, `a = c^d`; `ℚ_7`, m = 3 | `k[x]/(x^m−a) ≅ L^d`, norm group `N(L^×)`; `[A(3,7)] = −[A(7,3)]`, order 3 | holds | none |
| 1.6 Tate, number fields | ℚ, p = 2 | `(−1,−2)` ramified at {2,∞}; `(2,3)_3 = −1`; `−3 ≡ 5 mod 8`, non-square in `ℚ_2` | holds; Gille–Szamuely not read | question |
| 2.1 Gersten complex | `𝔸¹`; curve, n = −1; smooth X, `𝒦_{i+1}`, i ≥ 2 | `A_0 = 0`, `A_1 = K^M_{n+1}(k)`; `ℤ → 0`; only `K₂, K₁, K₀` terms enter | holds; wording | N01 |
| 2.3 norm on `Spec K` | `𝔽₄/𝔽₂`; `𝔽_p(t^{1/p})` | kernel of norm has order 3; `x ↦ x^p` injective | holds as now stated | none |
| 2.4 Quillen | conic of ℍ; degree 4, period 2 | `K_0 = ℤ⊕ℤ`, J ↦ `2[O(−1)]`; `K_1 = ℝ^× ⊕ ℝ_{>0}`; `ind(A^{⊗2}) = 1` | holds | none |
| 2.5 image `Nrd(A^×)`, norm injective | coefficient of `h^i`, i ≥ 1; `L ⊗ K` not a field | only `x_j`, j ≥ i; `N_{L⊗K|K}(x⊗1) = N_{L|k}(x)` | holds | none |
| 3.1 Hilbert 90 for K₂ | ℂ/ℝ; degree zero; char p | `N∘i = 2` on divisible part; `ℤ →0 ℤ →p ℤ` exact; Artin–Schreier case is KTheoryFiniteLocalFields §3.4 | holds; second owner | R01 |
| 3.2 Merkurjev–Suslin (headline) | ℝ, m = 2; ℚ, m = 2; local field | ℤ/2 both; `ℤ/2 ⊕ ⊕_{p odd} ℤ/2` both; `gcd(m, q−1)` both | holds; Mer82 Theorem 11.5 agrees | none |
| 3.3 torsion, cyclic generation | ℝ, m = 2; `𝔽_p(t)`; prime-to-ℓ norm | `{−1,b} ∈ {0,{−1,−1}}`; `⊕ κ(P)^×` orders `p^r−1`; `x = N(i x)/d` | holds; bullet 5 owned elsewhere | R01 |
| 3.4 criterion, steps 2–3 | `χ ↔ κ(a)`; residue of `{y,c}`; `ℓ ∣ deg E` | `κ(a)(σ) = ζ¹`; `c^{−ord_x y}`; `y·g/σ(g) = w`, `b = N(w)`, contradiction; `gcd(deg E, ℓ) = 1 ⇒ c ∈ Nrd` | holds | none |
| 3.4 generality | degree `ℓ₁ℓ₂` | `Nrd(A) = Nrd(A₁) ∩ Nrd(A₂)` via `c^{ℓ_i}` and norm principle; source: squarefree | narrower than Mer82 12.2 | C02 |
| 3.5 cyclic sequence | ℂ/ℝ, p = 2; composites; θ | `ℤ/2 → 0 → ℤ/2 → ℤ/2 → 0`; `Cor Res = p = 0`, `χ∪Cor y = Cor(Res χ ∪ y) = 0`; `θ = d⁻¹ χ∪Cor λ'` | holds; Mer82 15.1–15.6 agree | none |
| Lean `merkurjevSuslin_brauerSymbolMod` | n = 1; char p | source `K₂/1 = 0`, both conjuncts trivial; primitive root forces `p ∤ n` | holds | none |
| Lean `brauer_torsion_mem_closure_symbolAlgebra` | n = 1 | `β = 1` in every closure | holds; not one tactic | none |
| Lean `milnorK_two_torsion_eq_symbol` | ℝ, m = 2 | `{−1,b}`: 0 for b > 0, `{−1,−1}` for b < 0 | holds | none |
| Lean `milnorK_two_no_char_torsion` | `𝔽_p(t)` | orders `p^r − 1`, prime to p; n = 2 case of `milnor_no_p_torsion` | true; owned on main | R01 |

Supplier citations of every section of the roadmap, one row per section and supplier (each cited heading opened at this head):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SemisimpleAlgebras §§5.1, 6.1, 6.2, 6.3 | yes | yes | Skolem–Noether, Brauer group, splitting fields, index |
| 0.1 | ProfiniteCohomology §§9.5, 10.1 | yes | yes | Hilbert 90; finite-quotient colimit |
| 0.1 | SchemeAndStackFoundations §§0.3, 0.11, 1.1, 1.24, 2.3 | yes | yes | Proj and base change, descent along field extensions, Galois descent, torsor classes |
| 0.2 | SemisimpleAlgebras §§4.1, 4.2, 6.2, 6.3 | yes | yes | scalar extension, degree, splitting, index |
| 0.2 | SchemeAndStackFoundations §§0.3, 4.14 | yes | yes | §4.14 has the Grassmannian `Gr(r, n)` as a Quot scheme |
| 0.3 | SemisimpleAlgebras §§4.2, 6.2, 6.3 | yes | yes | |
| 0.4 | SchemeAndStackFoundations §§1.1, 3.4 | yes | yes | descent of quasi-coherent modules; Picard groups |
| 0.4 | ProfiniteCohomology §§9.5, 10.3 | yes | yes | Hilbert 90; long exact sequence |
| 0.5 | SemisimpleAlgebras §§4.2, 6.1, 6.3 | yes | yes | |
| 0.5 | SchemeAndStackFoundations §4.14 | yes | yes | Grassmannians |
| 0.6 | SemisimpleAlgebras §§4.2, 6.2 | yes | yes | |
| 0.6 | K2SymbolsBrauerPartII §§2.1, 2.2 | yes | yes | symbol algebra, its splitting representation and central simplicity |
| 0.6 | ProfiniteCohomology §9.5 | yes | yes | Hilbert 90 |
| 0.6 | SchemeAndStackFoundations §0.11 | yes | yes | descent along field extensions |
| 0.7 | SemisimpleAlgebras §§4.1, 4.2, 5.1, 6.2 | yes | yes | |
| 0.7 | GeneralAlgebraicKTheory §3.2 | yes | yes | K-theory of unital rings |
| 0.7 | AlgebraicKTheory §2.3 | yes | yes | Morita for K₁, Dieudonné determinant |
| 0.7 | ProfiniteCohomology §9.5 | yes | yes | Hilbert 90 |
| 1.1 | ProfiniteCohomology §§9.3, 9.7, 10.1, 10.2, 10.3, 10.4, 10.5, Layer 12 | yes | yes | Kummer coefficients, functoriality in the field, all-degree groups, graded cup product |
| 1.1 | K2SymbolsBrauerPartII §§1.2, 1.3 | yes | yes | primitive-root bases in every weight; contraction by a root |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | finite Tate twists of the roots-of-unity sheaf |
| 1.2 | K2SymbolsBrauer §§5.4, 5.6, 5.8, 5.10 | yes | yes | Milnor K-theory, symbols, functoriality, skew-symmetry |
| 1.2 | ProfiniteCohomology §§9.5, 9.6, 9.7, Layer 12 | yes | yes | |
| 1.3 | K2SymbolsBrauer §§9.11, 9.15, 9.16, 10.5, 10.10, 10.24 | yes | yes | |
| 1.3 | ProfiniteCohomology §§9.6, 10.1, 10.3, 10.4, 10.5, 10.7, 11.5, 11.6, Layer 12 | yes | yes | annihilation by index; `cd` of closed subgroups, `cd Ẑ = 1` |
| 1.3 | ArithmeticGaloisDuality §R02.2.1 | yes | yes | statement 4: long exact sequence for two rows; cup products |
| 1.3 | EtaleCohomologyFoundations §F.3a | yes | yes | inertia sequence, wild inertia, Kummer form of the tame character |
| 1.4 | K2SymbolsBrauer §§9.11, 9.17, 10.5, 10.24 | yes | yes | residues, rigidity for complete fields, Bass–Tate sequence, norms |
| 1.4 | ProfiniteCohomology §§10.2, 10.3, 10.5 | yes | yes | filtered colimits, long exact sequence, corestriction |
| 1.5 | K2SymbolsBrauerPartII §§1.2, 1.3, 2.1, 2.2 | yes | yes | |
| 1.5 | SemisimpleAlgebras §§6.1, 6.2 | yes | yes | |
| 1.5 | ProfiniteCohomology §§9.5, 9.6, Layer 12 | yes | yes | |
| 1.6 | ClassFieldTheory §10.1 | yes | yes | local invariants and the global Brauer interface |
| 1.6 | ArithmeticGaloisDuality §§R02.4.3, R02.4.5b, R02.4.6 | yes | yes | Poitou–Tate; Grunwald–Wang with its exceptional class |
| 1.6 | K2SymbolsBrauer §§5.4, 10.24 | yes | yes | |
| 2.1 | K2SymbolsBrauer §§5.4, 7.2, 9.11, 9.13, 9.18, 10.10, 10.24, 10.27, 10.29, 11.6, 11.7 | yes | yes | residues with finite support and ramification, norms, reciprocity, comparison with Quillen `K₂` |
| 2.1 | SchemeKTheoryOperations §§4.5, 4.6 | yes | yes | coherent coniveau and residues; Gersten exactness |
| 2.1 | SchemeAndStackFoundations §5.1 | yes | yes | cycle groups and rational equivalence |
| 2.2 | K2SymbolsBrauer §§9.18, 10.5, 10.24, 10.25, 10.27, 10.29 | yes | yes | |
| 2.2 | SchemeAndStackFoundations §§0.3, 5.1 | yes | yes | |
| 2.3 | K2SymbolsBrauer §§9.5, 10.24, 10.29 | yes | yes | tame symbol, norms, Suslin reciprocity on a proper curve |
| 2.3 | SchemeAndStackFoundations §5.1 | yes | yes | |
| 2.4 | SchemeKTheoryOperations §§2.1, 5.5 | yes | yes | K-theory of schemes; projective bundle equivalence |
| 2.4 | GeneralAlgebraicKTheory §§2.5, 3.2, 7.7 | yes | yes | K-groups of an exact category, of rings; transfers |
| 2.4 | SemisimpleAlgebras §§4.1, 6.1 | yes | yes | |
| 2.5 | SchemeKTheoryOperations §§4.5, 4.6, 5.5 | yes | yes | |
| 2.5 | GeneralAlgebraicKTheory §7.7 | yes | yes | transfer and projection formula |
| 2.5 | K2SymbolsBrauer §§7.2, 11.6, 11.7 | yes | yes | Milnor `K₂` is Quillen's; Milnor norm is Quillen's transfer |
| 3.1 | K2SymbolsBrauer §§5.2, 5.4, 9.11, 10.5, 10.24, 10.27 | yes | yes | |
| 3.1 | ProfiniteCohomology §9.5 | yes | yes | Hilbert 90 |
| 3.2 | K2SymbolsBrauer §§5.2, 5.4, 9.11, 9.17, 10.5, 10.24 | yes | yes | |
| 3.2 | ProfiniteCohomology §§10.3, 10.5 | yes | yes | |
| 3.3 | K2SymbolsBrauer §§5.4, 9.11, 10.24 | yes | yes | |
| 3.3 | K2SymbolsBrauerPartII §§2.1, 2.2 | yes | yes | |
| 3.3 | SemisimpleAlgebras §6.1 | yes | yes | Brauer group |
| 3.4 | K2SymbolsBrauer §§5.4, 9.11, 10.24, 10.25 | yes | yes | no citation of NormResidueIsomorphism remains |
| 3.4 | ProfiniteCohomology §§10.3, 10.4, 10.5, Layer 12 | yes | yes | |
| 3.5 | ProfiniteCohomology §§10.1, 10.3, 10.4, 10.5, Layer 12 | yes | yes | Shapiro, corestriction, cup product |

- Downstream use: Merkurjev–Suslin for every field (Summary, §3.2; KTheoryFiniteLocalFields §§3.0b, 3.4, K2SymbolsBrauerPartII §§5.0b–5.2), 6 clauses: field with m invertible → Mathlib; `K^M_2(k)` → `TauCeti.MilnorK.degree`, K2SymbolsBrauer §5.4; `μ_m^{⊗2}` → §1.1; `H²` → ProfiniteCohomology §10.1; `h²` → §1.2; bijectivity → §3.2 via §§1.4, 1.6, 3.1. The root-of-unity form is in `Suggested.lean` on `brauerSymbolMod` and elaborates.
- Downstream use: reduced norm criterion (§3.4; LogicAndDefinabilityInNumberTheoryPartII §1.6), 5 clauses: `Nrd` → §0.7; `[A] ∈ H²(k, μ_ℓ)` → §1.5; `κ_ℓ(c)` → `TauCeti.kummerMapCanonical`; cup into `H³` → ProfiniteCohomology Layer 12, §1.1; exactness at `H²(k)` → §3.5. Not statable (no reduced norm at the pins), as the docstring says.
- Downstream use: injective norm map of the Severi–Brauer variety of a symbol (§2.5; NormVarietiesAndRostVarieties), 5 clauses: `SB(A)` → §0.2; `A₀(X, K₁)`, `N_{X|k}` → §2.3; injectivity → §2.5 via §2.4; Wang → §0.7; splitting of `{a,b}` → §0.6. Not statable (no Severi–Brauer varieties), as the docstring says.
- Source locators checked against the text: 11 (Hae19 Lemma 1.3, Definition 1.9, Lemma 1.15 and its proof, Propositions 1.19 and 1.25; Mer82 Theorems 11.5, 12.2 and 15.6, Propositions 15.1, 15.2 with Corollary 15.3 and Remark 15.4, Proposition 15.5). All support the text; 12.2 is wider (C02).
- Library declarations opened at the Tau Ceti pin: 14, among them `brauerSymbolMod` and `brauerSymbolMod_pow_eq_nsmul` (`Kummer/Symbol.lean`), `brauerGroupEquivBr_brauerClass` (`Kummer/SymbolAlgebra.lean`), `kummerBrauerClass_eq_neg_relBrInfl_cyclicClass` (`Kummer/CyclicClass.lean`), `SymbolAlgebra.brauerClass`, `MilnorK.degreeTwoEquiv`, `Algebra.reducedTrace`, `ContCohomology.explicitIso_cup`, `kummerMapCanonical`. No norm on `MilnorK` and no reduced norm exist there.
- Cross-roadmap citations resolved at this head: every cited id of the 13 supplier roadmaps has its heading (about 125 ids).
- Dependency check: `depcheck: 50 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. `#check @` of the four theorems: binders as in the README. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `aesop`, `omega`): none closes.
- Changes outside the folders of this pull request: none.
- Overlap check: read K2SymbolsBrauerPartII, K2SymbolsBrauer, KTheoryFiniteLocalFields and QuadraticFormInvariants; searched HigherLocalClassFieldTheoryKato, HigherLocalClassFieldTheoryFoundations, HigherLocalClassFieldTheoryFesenko and LocalExplicitReciprocity by object. Shared: p-torsion of K₂ in characteristic p and Artin–Schreier Hilbert 90 for K₂, owner KTheoryFiniteLocalFields §§3.0, 3.4 (R01); the symbol algebra and Brauer symbol, owner K2SymbolsBrauerPartII and Tau Ceti, cited; the degree-two Galois residue, owner K2SymbolsBrauerPartII §1.6 with the opposite sign (C01); Milnor residues and norms, owner K2SymbolsBrauer, cited. The others share nothing.

Source independence: 11 passages compared with 2 sources (Hae19, Mer82), none shared beyond forced wording; largest share Gille–Szamuely, 81 of 95 locators; its text and contents were not read, so the wording and arrangement were not compared with it. The order of Layer 3 differs from Mer82 §§9–15.

Research link: §§0.6, 2.3 and 2.5 make the Severi–Brauer variety of a symbol the degree-two Rost variety, the base case of the Voevodsky–Rost proof of the norm residue theorem (Haesemeyer–Weibel 2019, Proposition 1.25); §3.2 is Merkurjev–Suslin 1982, Theorem 11.5. Rests on the README and on Hae19 and Mer82, both read.

Scope: mainstream mathematics — Gille–Szamuely, Cambridge University Press 2006 (publisher's page, previous round); Merkurjev–Suslin, Izv. Akad. Nauk SSSR Ser. Mat. 46:5 (1982), read from the article's own heading; Haesemeyer–Weibel, Princeton University Press 2019, DOI registered to the publisher. No source author matches the pull request's author.

## Not verifiable

- Gille–Szamuely, *Central Simple Algebras and Galois Cohomology*, both editions: no copy from a legal place. The locators of §§0.2, 0.3, 0.4, 1.2, 1.3, 1.5, 1.6, 2.1, 2.4, 3.1, 3.2 and 3.3 of the sample, and the Gille–Szamuely locators of §§0.6 and 3.4, are unchecked.
- Quillen, Higher algebraic K-theory I, §8 (Springer): behind the publisher's paywall; not read.

Automatic checks set aside as false positives: none failed. The listing of Lean declarations reports a declaration named `over`, read from the phrase "theorem over a field" in the module docstring of `Suggested.lean`; there is no such declaration.

## Source issues

- **Error** in Hae19 at Proposition 1.25, proof, printed p. 18: the source says the motivic homology group `H_{-1,-1}(X)` of the Severi–Brauer variety of a symbol equals `H¹(X, 𝒦₂)`; it should be the group of zero-cycles with `K₁` coefficients, `H^{ℓ-1}(X, 𝒦_ℓ)`, which equals `H¹(X, 𝒦₂)` only for ℓ = 2; affects the proof.

## For the human reviewers

- Not tested: Gille–Szamuely carries 81 of the 95 locators and was not read; wording and arrangement were not compared with it.
- Licence: the sources cache holds a copy of Gille–Szamuely fetched from a page that is neither the authors' nor the publisher's. I did not use it; whether it may be used is yours to decide.
