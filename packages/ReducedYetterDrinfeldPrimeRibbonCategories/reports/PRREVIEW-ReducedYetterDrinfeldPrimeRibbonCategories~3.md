# Review of ReducedYetterDrinfeldPrimeRibbonCategories (pull request #6852 at 2b5cdf3)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, which is about the order of supply and not about the mathematics: section 3.3 takes the definition of primeness and the factor embeddings from three sections of BraidedFusionAndModularData that exist only in an open revision of that roadmap, not in the roadmap on main, so 3.3 cannot be scheduled. The previous round's two findings are repaired, and the new dimension statement for H(ω,n) in `Suggested.lean` is the algebra of 4.1–4.3, relation by relation. There are two small corrections and one format note, none blocking; nothing is left for a human to decide beyond the usual approval.

## R01 (P2) — Section 3.3 needs BraidedFusionAndModularData §§5.1, 5.6–5.7, which the roadmap on main does not have

A roadmap on main is cited as it is on main: an open pull request that revises it is not something a new roadmap can be scheduled against. BraidedFusionAndModularData on main ends at Layer 3; its Layer 5 ("finite nonsemisimple centralizers and decomposition", §§5.1–5.7) exists only at the head of the open pull request that also adds HopfCentralQuotients. The `*Needs:*` line of 3.3 (line 113) reads "BraidedFusionAndModularData §§5.1, 5.6–5.7", its source line (112) says "generic definition and factor embeddings from BraidedFusionAndModularData", and the contract paragraph (line 175) says "The former's 5.1, 5.6–5.7 supply finite topologizing tensor subcategories and nondegenerate ribbon factor inclusions". Read against main, each of the three ids resolves to nothing, and 3.3 with them 4.4. The previous round let this citation stand because the description names the revision; the rule for a roadmap already on main does not allow that, and I should have raised it then.

What 3.3 actually takes from those sections is small, and the README already has most of it. The Conventions define topologizing tensor full subcategories and define prime as having no decomposition into two nontrivial nondegenerate factors. The proof in 3.3 then uses one fact: for a decomposition `C ≃ A ⊠ B` of finite tensor categories the functor `X ↦ X ⊠ 1` is an exact fully faithful tensor inclusion whose image is closed under finite sums, subquotients and both duals, and is neither `Vec` nor `C` when both factors are nontrivial. The smallest change is to state that fact in 3.3 as part of its target, resting on FiniteTensorAndExactModuleCategories §0.4 (finite Deligne products, already on the line), and to remove the three ids from the `*Needs:*` line, the source line and the contract paragraph; the scope section can say in a sentence that the general finite nonsemisimple centralizer theory, and the equivalence of this notion of prime with the one by subcategories (Z Definition 2.4), belongs to Layer 5 of BraidedFusionAndModularData. Nothing else in the roadmap uses those sections.

## C01 — `metadata.toml` does not say that the roadmap is core

The file holds only `topic = "math.QA"`. The roadmap is algebra (finite-dimensional pointed Hopf algebras and their representation categories), and its suppliers on main in the same topic, HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, FiniteTensorAndExactModuleCategories and BraidedFusionAndModularData, all carry `core = true`. Without the line, workers that pick roadmaps for themselves pass this one over. Add `core = true` after the topic.

## C02 — The description pins a head of the HopfCentralQuotients pull request that is no longer its head

"#6845 (HopfCentralQuotients plus BraidedFusionAndModularData's finite nonsemisimple layer at 6603bb812e…)": that pull request is now at `99b4b78`. The sections of HopfCentralQuotients cited here (§§0.1–0.3, 1.1–1.4, 2.1–2.4) are unchanged in number and subject at the new head. Either update the hash or drop the hashes, which go stale with every push. If R01 is repaired as suggested, the description should also stop listing BraidedFusionAndModularData among the suppliers still open.

## N01 — Names in `Suggested.lean` and the library names in the contracts

The README names `HGen`, `HRel` and `finrank_hOmega` in 4.3 but not the helper definitions `hQ`, `hG`, `hV`, `hW`, `hB`, `hB'`, `hPaired`; one clause in 4.3 naming them would let a reader match the exponent matrix and the root vectors to the prose. In "From Mathlib and Tau Ceti" the library names stand without code font or namespace ("skewPrimitive carriers" is `Coalgebra.IsSkewPrimitiveElem`).

## Verified sound

Earlier findings at this head: R01 of the previous round (no headline in `Suggested.lean`) repaired: `finrank_hOmega` states the dimension of 4.3 and the module docstring lists four groups of headlines with the carrier each lacks. R02 (FiniteTensorAndExactModuleCategories §§1.1, 2.1) repaired: line 113 now reads "FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5" and line 175 "The latter's 0.1, 0.4 and 0.5 supply finite algebra models, finite Deligne products and finite tensor Frobenius–Perron dimension". C01 (TeX labels as locators) repaired: every source line now carries a printed number, each re-read below. C02 (three theorems closing in one step) repaired: they are gone. C03 (description) repaired in the sentence on open Nichols roadmaps; the pinned hash is stale again (C02 above). N01 repaired.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 braidings | generic i, j | `f_i·w_j = χ_j⁻¹(f_i)w_j = q_ji⁻¹w_j`; double braiding `q_ij⁻¹·q_ij = 1` | as stated; ADH Defs 3.2–3.3 | none |
| 0.2 presentation | mixed relation | README relation equals ADH (3.7) with K=g, L=f; Z (2.14) is the case ℓ=1 | as stated | none |
| 0.3 dimension | H(ω,n) | `N³·N³·N² = N⁸`; ADH Cor. 3.8 gives the bijection | as stated | none |
| 1.1 pairing | generator values | `τ(γ,g)=γ(g)⁻¹`, `τ(w_i,v_j)=−δ_ij ℓ_i`; Z display before Thm 2.15 has ℓ=1; laws equal ADH (3.19)–(3.21) | as stated | none |
| 1.2 dual isomorphism | source | ADH Thm 3.7, Cor. 3.9; Z Thm 2.15 quotes the nondegenerate form | supports it | none |
| 1.3 graph quotient | Γ=C₆, χ(g)=ζ₃, f=g | `q=ζ₃≠1`, `fg=g²≠1`, `(χf)³=g³≠1` | reduced datum, quotient kills g³; generation hypothesis needed | none |
| 1.4 bicharacter | H(ω,n) | `χ_i(f_j)χ_j(f_i)=q_ij q_ji`; `det(Q+Qᵀ)=36−9=27`, unit mod 2n iff 3∤n | as stated; Z Thm 4.6(iv) | none |
| 2.1 primitives | n=2 | `f₂=g₁`, so `P_(g₁,1) = k(g₁−1)⊕kv₁⊕kw₂` | consistent with worked example 1 | none |
| 2.2 correspondence | J=0, ker ε, U | Rep(U), Vec, zero category (excluded as not proper) | as stated | none |
| 2.3 pivot | v and w | `Ad_t(v_i)=χ_i(t)v_i=q_ii⁻¹v_i=S²(v_i)`; `Ad_t(w_i)=q_ii w_i=S²(w_i)` | as stated; Z Thm 4.6 proof | none |
| 3.1 propagation | v_i ∈ J | `χ_i(c_i)=q_ii²`, `χ_j(c_i)=q_ji q_ij`; H: `χ₂(c₁)=ω²·ω=ω³` | as stated | none |
| 3.3 primeness | definitions | Conventions: no two nontrivial nondegenerate factors; Z Def. 2.4: by topologizing nondegenerate subcategories; 3.3 uses only the factor inclusion | consistent | R01 |
| 4.1 datum | general; n=2; n=5 | `χ₁(f₁)=ω^(−21z)=ω⁻³`, `χ₁(f₂)=ω^(7z)=ω`, `χ₂(f₁)=ω^(14z)=ω²`, `χ₂(f₂)=ω^(−21z)=ω⁻³`; `det(I+F)=49z²+13z+1=27/7`; n=2: z=3, f₁=g₁³g₂³, f₂=g₁; n=5: z=3, f₁=g₁⁵g₂, f₂=g₁⁹g₂⁴ | as stated | none |
| 4.1 signed characters | N=4 and general | `χ₁=χ₂` needs ω⁴=ω⁵=1; `χ₁=χ₁⁻¹` needs ω⁴=ω⁶=1; `χ₁=χ₂⁻¹` needs ω²=1; `q_ii²=ω⁻⁶≠1` iff N∤6 | distinct for N=2n, n≥2, 3∤n | none |
| 4.2 Nichols relations | both signs | positive: `(q₁₁q₁₂)⁻¹=ω²`, `(q₁₂q₂₂)⁻¹=ω²`; negative with `q^W_ij=q_ji⁻¹`: `(ω³ω⁻²)⁻¹=ω⁻¹` twice, `b̄=w₁w₂−ω⁻²w₂w₁`; root self-braiding ω⁻³ of order N | as stated; Z (2.19) differs (source issue) | none |
| 4.3 / `finrank_hOmega` | each constructor of `HRel` | `conj_pos`: `ω^(Q i j)=χ_j(g_i)`; `mixed`: `g₁^(5z+1)g₂^((N−3)z)=f₁g₁` since `g₂^N=1`, `g₁^(3z)g₂^(8z+1)=f₂g₂`; `pos_ba`, `pos_cb` ω²; `neg_ba`, `neg_cb` ω⁻¹; omitted `ca`, `c̄ā` relations are the definitions of b, b̄ | Lean presentation equals README 4.1–4.3; value independent of z mod N | none |
| 4.3 dimension | n=2, 5 | `4⁸=65536`, `10⁸=100000000` | Z Ex. 2.16 | none |
| 4.4 pivot | general; n=2; n=5 | `−3(−15z)+2(−12z)=21z=3`, `(−15z)−3(−12z)=21z=3`; n=2: `t=g₁³`; n=5: `t=g₁⁵g₂⁴` | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes | Radford projection, YD modules, bosonization |
| 0.1 | CoalgebraFiltrationsAndChevalley §3.1 | yes (open) | yes | YD modules and Nichols algebras |
| 0.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–0.3 | yes (open) | yes | diagonal realizations, braided calculus, doubles |
| 0.2 | NonsymmetricTannakaReconstruction §§4.2, 5.4 | yes | yes | twisting; bosonization |
| 0.3 | CoalgebraFiltrationsAndChevalley §§0.2–0.3, 1.1, 3.1–3.2 | yes | yes | coradical, graded coalgebras, pointedness, degree-zero projection |
| 0.3 | DiagonalNicholsAlgebrasAndPointedGeneration §1.2 | yes | yes | convex PBW bases |
| 0.3 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 1.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.2–0.3 | yes | yes | |
| 1.1, 1.2 | HopfBraidingAndDoubles §§0.2, 3.1–3.2 | yes (main) | yes | pairings and opposites; coordinate double |
| 1.3 | HopfCentralQuotients §§0.1, 1.3–1.4 | yes (open, re-read at its new head) | yes | central quotient; central pairs; double quotient |
| 1.4 | HopfCentralQuotients §§0.2–0.3, 1.1–1.4 | yes | yes | quotient R; Drinfeld-map criterion; mixed-modulus kernels |
| 1.4 | HopfBraidingAndDoubles §§1.1, 2.1, 3.1 | yes | yes | |
| 2.1 | CoalgebraFiltrationsAndChevalley §§1.1–1.2, 3.1–3.2 | yes | yes | first layer, injectivity criterion |
| 2.2 | NonsymmetricTannakaReconstruction §§6.1–6.3 | yes | yes | sub-bialgebras, quotient Hopf algebras |
| 2.2 | HopfCentralQuotients §0.2; HopfBraidingAndDoubles §§0.1–0.2 | yes | yes | restriction along a Hopf quotient |
| 2.3 | HopfCentralQuotients §§2.1–2.4; HopfBraidingAndDoubles §§2.1–2.2 | yes | yes | square-root pivots, centre-free uniqueness, odd eigenvalues |
| 2.4 | CoalgebraFiltrationsAndChevalley §§1.1–1.2 | yes | yes | |
| 3.3 | HopfCentralQuotients §0.3 | yes | yes | |
| 3.3 | BraidedFusionAndModularData §§5.1, 5.6–5.7 | not on main; only at the head of an open revision | yes, there | R01 |
| 3.3 | FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5 | yes (main) | yes | finite algebra models, Deligne products, Frobenius–Perron theory |
| 4.1 | HopfCentralQuotients §1.1 | yes | yes | |
| 4.2 | DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.2, 2.1–2.2 | yes | yes | |
| 4.4 | HopfCentralQuotients §§2.1–2.2 | yes | yes | |

- Source locators checked against the text: all 15 sampled sections; Z Definition 2.4, Examples 2.11, 2.13, 2.16, (2.8)–(2.9), (2.13)–(2.15), Theorems 2.15, 4.4, 4.6, 4.9, 4.12, Lemma 3.2, Corollaries 4.7, 4.10, 4.15; ADH Theorem 1.11, Definitions 3.2–3.3, (3.7), (3.8)–(3.12), Lemma 3.4, (3.19)–(3.22), Theorem 3.7, Corollaries 3.8–3.9. None flagged unverified by the README.
- Library at the pins: no Nichols algebra, Yetter–Drinfeld module, Drinfeld double, R-matrix or ribbon element declaration, as the module docstring says; the statement uses `FreeAlgebra`, `RingQuot`, `IsPrimitiveRoot`, `Module.finrank` only.
- Cross-roadmap citations resolved: 23 rows, 22 good, one on an open revision only (R01).
- Dependency check: `depcheck: 90 roadmaps, 365 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: three `UNRESOLVED` lines, all for line 113, BraidedFusionAndModularData §§5.1, 5.6, 5.7 "not in the README" (R01); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. The ten elaborated types compared with the file (no `variable` block): no binder lost; `hz` elaborates as `7 * ↑z = 1` in `ZMod (2 * n)`. One-step probe (`rfl`, `simp`, `infer_instance`, `exact Module.finrank_self k`): `finrank_hOmega` does not close.
- Headline theorems: triangular basis and dimension (0.3), double quotient (1.3), factorizability (1.4), unique ribbon element (2.3), quotient classification (3.2), primeness (3.3), H(ω,n) (4.3–4.4). Stated: the dimension of H(ω,n). The others are named in the module docstring with the missing carrier; none of those carriers is declared by a roadmap on main in a form the file could import.
- Downstream use: "for n ≥ 2 coprime to 21, H(ω,n) has dimension (2n)⁸ and Rep H(ω,n) is a prime factorizable ribbon category", 6 clauses: datum → 4.1; Nichols bases → 4.2 with DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2; Hopf algebra and dimension → 0.2–0.3, 4.3, `finrank_hOmega`; R and factorizability → 1.3–1.4 with HopfCentralQuotients §§1.1–1.4; ribbon element → 2.3, 4.4 with HopfCentralQuotients §2.2; primeness → 2.2, 3.2–3.3, whose definition and factor inclusion are cited from sections main lacks (R01).
- Overlap check: read HopfCentralQuotients, SemisimpleCentralDoubleQuotients, CoalgebraFiltrationsAndChevalley, HopfBraidingAndDoubles, DiagonalNicholsAlgebrasAndPointedGeneration; nothing shared. A search of all open and main roadmaps for the reduced datum, the linked algebra and H(ω,n) finds them only here; HopfCentralQuotients and SemisimpleCentralDoubleQuotients name Zhou's other families and leave this one out.
- Filed text: none found.

Source independence: 12 passages compared with 2 sources (Z, ADH), none shared; largest share Z, 35 of 52 numbered locators on the source lines; contents compared with Z (§§2.1–2.4, 3, 4.1–4.4): independent, since Layer 1 follows no section of Z, Layer 2 joins Z §3 with the primitive computation, and Layer 4 collects Examples 2.11, 2.13, 2.16 and Corollaries 4.7, 4.15.

Research link: The headline targets are Theorems 2.15, 4.6, 4.14 and Corollaries 4.7, 4.15 of Zhou (2025), which build prime nonsemisimple modular categories on the reduced data and double quotient of Andruskiewitsch–Radford–Schneider (2010), Definition 3.2 and Theorem 3.7; rests on the README and both texts as read.

Scope: mainstream mathematics — Andruskiewitsch–Radford–Schneider, J. Algebra 324 (2010) 2932–2970 (arXiv journal reference); Zhou, J. Algebra 662 (2025) 832–851 (Crossref record of the published version, read here as arXiv v2); Etingof–Gelaki–Nikshych–Ostrik, AMS 2015. The pull request's author is not an author of any; pointed Hopf algebras and modular tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- The published text of Zhou's article (J. Algebra 662): behind the publisher's wall; the arXiv v2 numbering was used, as the README says it does.
- The description's sentence that the printed matrix of K(α,n) "fails character generation for odd n=1 mod 3": not checked; the README makes no such claim and places K(α,n) outside its scope.
- Laugwitz–Walton's Definition 4.19 and Theorem 4.17, which the open revision of BraidedFusionAndModularData cites for §§5.6–5.7: not opened; R01 asks for no locator from it.

## Source issues

- **Error** in Z at Theorem 2.15: the source says U(D_red) is the quotient of the double by the elements χᵢfᵢ − 1 for every reduced datum; it should be assumed that the χᵢ generate the character group (for C₆ with χ of order 3 the quotient kills g³); affects a stated result.
- **Error** in Z at Example 2.16, (2.19): the source says the negative relations have coefficients q₁₁q₁₂, q₁₂, q₁₂q₂₂; it should be q₁₁q₂₁, q₂₁, q₂₁q₂₂, because the braiding matrix of W is the inverse transpose and q₁₂ ≠ q₂₁; affects a stated result.
- **Misprint** in Z at (2.13), (2.16): the source says conjugating wᵢ by g gives a multiple of vᵢ; it should be a multiple of wᵢ; affects nothing.
- **Misprint** in Z at Theorem 2.9: the source says the exponents of the basis monomials run up to and including N_k; it should be strictly below N_k, as the dimension formula shows; affects nothing.
- **Misprint** in Z at Theorem 4.14: the source says the representation category is a modular tensor category; it should be a prime modular tensor category, which is what its proof shows and Corollary 4.15 uses; affects a stated result.
- **Misprint** in Z at the proof of Theorem 4.6: the source says S² of g₀ equals the conjugate of vᵢ by g₀; it should be S² of vᵢ; affects nothing.

## For the human reviewers

- none
