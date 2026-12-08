# Review of SelmerIwasawaCohomology (pull request #3403 at b0ef9fd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 92 changed lines since `ee5214c`. The three added sections (§2.12b on the quadratic Weil restriction, §3.15a on the `j_*` localization triangle, §3.15b on the unramified change of support) were recomputed statement by statement, with every Check, together with the two new Milne locators, the supplier citations and the sections of §§2.12–2.12a, 2.21–2.23 and 3.15 they rest on; no statement was found false or unsupported, and nothing on `main` is removed or renumbered. Accepted, with three small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — §2.12b states results about `Sel_{p^∞}` of abelian varieties, which the README defines only for elliptic curves

An implementer of §2.12b has to state `Sel_{p^∞}(R/F) ≅ Sel_{p^∞}(A/K)` and the corank identity for `R = Res_{K/F}(A_K)`, which has dimension `2·dim A ≥ 2`, and for "any abelian variety" `A`; the only definition of `Sel_{p^∞}` in the README is §2.12 (line 545), for an elliptic curve, and §2.12a defines `Sel_φ`, `Sel_n` and `Ш` but no `p^∞` group. The proof plan of §2.12b (line 629) also takes from §2.12a that the 2-torsion of `Sel_{p^∞}` is finite and applies the finite-cotype decomposition to `Sel_{2^∞}`; §2.12a proves finiteness of `Sel_φ` and applies the decomposition to `Ш[p^∞]` only.

The two candidate definitions (the direct limit of the `Sel_{p^m}` of §2.12a, and the kernel of `H¹(F, A[p^∞]) → ∏_v H¹(F_v, A)`) agree, so no stated result changes. One sentence in §2.12b would settle it: define `Sel_{p^∞}(A/F)` for an abelian variety as the direct limit of the `Sel_{p^m}(A/F)` of §2.12a, in the sequence `0 → A(F) ⊗ ℚ_p/ℤ_p → Sel_{p^∞}(A/F) → Ш(A/F)[p^∞] → 0`, and note that its `p`-torsion is a quotient of the finite group `Sel_p(A/F)`, which is what the kernel bound and the decomposition need.

## C02 — The new paragraph of "Downstream consumers" omits two of the sections that use §2.12b

The paragraph at line 3090 names RankOneConverse §§3.1 and 4.3 and RationalTwoTorsionTwoConverse §7.4 as the users of §2.12b. At this head RankOneConverse also cites §2.12b in the *Needs* line of its §6.1 (line 402), and RationalTwoTorsionTwoConverse states its quadratic corank identity from it in §0.5 (lines 251 and 265); that roadmap's own supplier contract gives "§§0.5, 7.4". A reader tracing who depends on the `p = 2` corank identity misses its main use. Write "RankOneConverse (§§3.1, 4.3 and 6.1) and RationalTwoTorsionTwoConverse (§§0.5 and 7.4)".

## C03 — The pull request's description does not say that it revises this roadmap

The title and description present the pull request as the new roadmap RationalTwoTorsionTwoConverse only. It also revises SelmerIwasawaCohomology, which is on `main`: it adds §§2.12b, 3.15a and 3.15b (88 lines), extends the Layer 2 dependencies, the ownership list, the AbelianSchemesAndArithmeticModuli contract and the references, and removes nothing. It likewise revises RankOneConverse, whose declared request for the quadratic Weil-restriction comparison §2.12b answers. The line "Depends on #1805 (RankOneConverse)" with "suppliers still open" is out of date: RankOneConverse is on `main`. A sentence such as "Also adds §§2.12b, 3.15a and 3.15b to SelmerIwasawaCohomology and repoints RankOneConverse's request for the quadratic comparison to §2.12b; no section of either is removed or renumbered" would be right.

## N01 — The first Check of §3.15b tests nothing

"`S = S′`: nothing is added and the map is the identity" (line 2217) holds for any construction functorial in `S`; the three Checks after it carry the content. It could be dropped or left as it is.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.12b: `R(F) ≅ A(K)`, `Sel_n`, `Ш` of `R/F` and `A/K` | `v` real, `K_w = ℂ`; `v` split | `H¹(F_v,R) = H¹(ℂ,A) = 0`; split: `H¹(F_v,A)²`; Shapiro for index 2 | holds | none |
| §2.12b: `α`, `β`, composites `[2]` | matrix `[[1,1],[1,−1]]` over `K` | square `= 2·I`; `ker α = {(P,−P): 2P=0}`, order `2^{2g}`; `β∘α=[2] ⇒ α∘β=[2]` as `α` is epi | holds; agrees with A6.34 (degree 4 for `g=1`) | none |
| §2.12b: finite kernels and cokernels killed by 2 | `p` odd; `p = 2`; whole `Ш` | kernel `⊆` source`[2]`; cokernel quotient of target`/2`: `0` for odd `p`, `F/2F` for `(ℚ₂/ℤ₂)^r ⊕ F` | holds | C01 (definition of `Sel_{p^∞}`) |
| §2.12b: `±` splitting for odd `p`, corank sum for all `p`, `Ш` finiteness iff | `p = 2` | projectors `(1±σ)/2` need `2` invertible; corank from finite kernel and cokernel | holds; `p=2` asserts corank only | none |
| §2.12b Check 1 | `y² = x³ − x`, `K = ℚ(i)` | `E(ℚ)[2] = {O,(0,0),(±1,0)}`, order 4; `σP = P = −P` so `(P,−P) ∈ (A×A^χ)(ℚ)` | true | none |
| §2.12b Check 2 | `E/ℝ` with two components | `H¹(ℝ,E) ≅ π₀(E(ℝ)) ≅ ℤ/2`; `H¹(ℂ,E) = 0` | true | none |
| §3.15a finite-level triangle | `T` unramified at `v`; `T` ramified | `R^q j_* = 0` for `q ≥ 2` (`cd_p I_v = 1`); `R¹j_*` skyscraper with stalk `H¹(I_v,T)`; LES starts with §3.15's Leray sequence | holds | none |
| §3.15a tower triangle | `w \| v` in `F_n`, limit over `n` | `I_w = I_v`; `⊕_w RΓ(k(w),N) = RΓ(k(v), N ⊗ O[Γ/Γ^{p^n}])`; finitely many `w` since `v ∤ p` | holds | none |
| §3.15a Check 1 | `ℚ`, `p=3`, `Σ₀={7}`, `ℤ₃(1)` | `H¹(I_7,T) = Hom(ℤ₃(1),ℤ₃(1)) = ℤ₃`, Frobenius trivial; vertex `ℤ₃` in degrees 1, 2; `7 ↦ 1`, `3 ↦ 0` | true | none |
| §3.15a Check 2 | same, cyclotomic `ℤ₃`-tower | `v₃(7−1)=1`, so `7` generates `1+3ℤ₃`: inert; `γ^{−1}−1` injective on `Λ`, cokernel `ℤ₃` in degree 2 | true | none |
| §3.15a Check 3 | `T` unramified at `v` | `H¹(I_v,T) = T(−1)`; `[T(−1) → T(−1)]` by `Fr_v − 1`; not acyclic when `q_v ≡ 1` on `𝔽_p` | true | none |
| §3.15b quasi-isomorphism | `M = 𝔽₃`, `S′={3,∞}`, `S={3,7,∞}` and `{3,5,∞}` | `Hom(ℤ₃^×,𝔽₃)=𝔽₃`; relaxed at 7: `Hom(ℤ₃^××ℤ₇^×,𝔽₃)=𝔽₃²`, `7^{−1}≡1`; at 5: `5^{−1}≡2`, `Fr−1 = 1` invertible, no change | true; matches §2.23 triangle (rank 1 → 2) | none |
| §3.15b: `U_v^− ≅ RΓ(G_v/I_v, H¹(I_v,M))[−1]` | `M` finite free over `R`, `v ∤ p`; `v \| p` | `M^{I_v}=M`, `H¹(I_v,M)=Hom(ℤ_p(1),M)=M(−1)`, `H^{≥2}(I_v,M)=0`; at `v \| p`, `Hom(I_v,𝔽_p)` infinite | holds; exclusion of `v \| p` needed | none |
| §2.21 (sampled, cited by §3.15b) | fibre and triangles used | `RΓ_f → RΓ_global → ⊕U_v^−` with `U_v^− = Cone(i_v^+)` is as §3.15b uses it | consistent | none |
| §2.22a (sampled, cited by §3.15b) | inflation `C(G_v/I_v, T^{I_v}) → C(G_v,T)` | `H^j(Ẑ, M) = 0` for `j ≥ 2` and profinite `M`; `H⁰ = M^{G_v}` | consistent | none |

- Source locators checked against the text: 4 (Milne 1972 §1(a), printed p. 178, `Milne1972` line 63; proof of Theorem 1, printed p. 183, `Milne1972` line 248; Milne, *Arithmetic Duality Theorems*, II, proof of Proposition 1.1(a), printed p. 149, and Lemma 1.4, printed p. 150, `MilneADT` lines 5578 and 5614).
- Seeded sample: none of its fifteen targets is added or changed by the diff; §§2.21 and 2.22a are cited by §3.15b and were read for what it uses; the other thirteen are untouched and unaffected and were not reopened.
- Library declarations opened: none new; the diff adds no backticked name except `finiteCotype_primaryDecomposition`, which `Suggested.lean` declares.
- Cross-roadmap citations resolved on `main`: 5 (AbelianSchemesAndArithmeticModuli §A6.34; ProfiniteCohomology Layer 7, §7.2; DerivedModuleAlgebra §1.T.1; ArithmeticGaloisDuality §D7.7.4; RankOneConverse §§3.1, 4.3) and at this head: RationalTwoTorsionTwoConverse §§5.4, 6.4, 7.1, 7.4, 7.5, 7.6.
- Record: no layer or item of the README at `ee5214c` is removed, retitled or renumbered; 3 headings added, 4 lines changed by appending.
- Dependency check: `depcheck: 50 roadmaps, 203 edges, 0 problem(s)`. The two roadmaps the new consumer paragraph names are named as consumers, not suppliers.
- Automatic checks: all passed at this head, including the targeted build; `Suggested.lean` is unchanged by the pull request and was not elaborated again.
- Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems, ModularIwasawaMainConjectures (and NoncommutativeAndEquivariantIwasawa §F.4); nothing shared. The Weil-restriction comparison was a request RankOneConverse on `main` addressed to this roadmap, and ModularIwasawaMainConjectures consumes §3.15 without owning a triangle. The open revision of EulerSystemsAndKolyvaginSystems was not among the heads available, so ownership against it was checked on `main`'s text only.

Source independence: changed passages only; 5 passages compared with 2 sources (Milne 1972; Milne, *Arithmetic Duality Theorems*), none shared; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Selmer complexes and Iwasawa cohomology in the sense of Nekovář, Mazur–Rubin (2013) and Kato, as the README's sources give them; the added sections serve the converse theorems for elliptic curves planned in RankOneConverse and RationalTwoTorsionTwoConverse (README, Downstream consumers).

## Not verifiable

- Kato, §8.2, pp. 180–181, cited in §3.15a for the `j_*` convention: not opened; the locator repeats the one in §3.15 on `main`.

## Source issues

- none

## For the human reviewers

- none
