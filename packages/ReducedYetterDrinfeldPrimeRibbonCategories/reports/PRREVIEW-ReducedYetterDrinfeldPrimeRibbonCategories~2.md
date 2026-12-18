# Review of ReducedYetterDrinfeldPrimeRibbonCategories (pull request #6852 at 96879a6)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither of which is an error in the mathematics: `Suggested.lean` states none of the roadmap's headline theorems although the dimension of H(ω,n) is statable at the pins, and Layer 3 cites two sections of FiniteTensorAndExactModuleCategories that do not contain what it uses. Every statement of the eighteen sections that I recomputed or read against Zhou and Andruskiewitsch–Radford–Schneider is correct, including the negative A₂ relations, where the README is right and Zhou's display is not. There are three small corrections and one format note, none blocking; nothing is left for a human to decide beyond the usual approval.

## R01 (P2) — `Suggested.lean` states no headline theorem, although the dimension of H(ω,n) is statable at the pins, and its docstring names no theorem as not statable

The file is the roadmap's acceptance test, and as it stands a finished roadmap is tested against two integer congruences, the equality `(-3)·(-3) − 2·1 = 7` and one line of ideal arithmetic on free ring elements. None of them mentions an object the roadmap defines, so an implementer who proved all three would have built nothing of Layers 0–4.

The headlines of the summary are the triangular basis and dimension of U (0.3), the double quotient (1.3), factorizability and the unique ribbon element (1.4, 2.3), the quotient classification (3.2), primeness (3.3) and their instance H(ω,n) (4.3–4.4). The module docstring says only that the Hopf quotient and ribbon category "are construction targets"; it does not say which theorem lacks which carrier. One of them needs no missing carrier: 4.2–4.3 give H(ω,n) by a complete presentation, and Mathlib has `FreeAlgebra`, `RingQuot`, `IsPrimitiveRoot` and `Module.finrank`. I elaborated the following at the pins (the only warning is `sorry`):

```lean
inductive Gen | g (i : Fin 2) | v (i : Fin 2) | w (i : Fin 2)
-- G i, V i, W i : FreeAlgebra k Gen the generators; sc c the scalar c;
-- Q = !![-3, 1; 2, -3];  B ω = V 0 * V 1 - sc ω * V 1 * V 0;  B' ω = W 0 * W 1 - sc (ω⁻¹ ^ 2) * W 1 * W 0
inductive Rel (ω : k) (N z : ℕ) : FreeAlgebra k Gen → FreeAlgebra k Gen → Prop
  | gpow i : Rel ω N z (G i ^ N) 1
  | gcomm : Rel ω N z (G 0 * G 1) (G 1 * G 0)
  | conjV i j : Rel ω N z (G i * V j) (sc (ω ^ Q i j) * V j * G i)
  | conjW i j : Rel ω N z (G i * W j) (sc (ω ^ (-Q i j)) * W j * G i)
  | mixed i j : Rel ω N z (V i * W j - sc (ω ^ (-Q i j)) * W j * V i) (if i = j then ![G 0 ^ (5*z+1) * G 1 ^ ((N-3)*z), G 0 ^ (3*z) * G 1 ^ (8*z+1)] i - 1 else 0)
  | posA i : Rel ω N z (V i ^ N) 0 | posB : Rel ω N z (B ω ^ N) 0
  | posBA : Rel ω N z (B ω * V 0) (sc (ω ^ 2) * V 0 * B ω) | posCB : Rel ω N z (V 1 * B ω) (sc (ω ^ 2) * B ω * V 1)
  -- negA, negB, negBA, negCB: the same with W, B' and the coefficient ω⁻¹
theorem finrank_H [CharZero k] (ω : k) (n z : ℕ) (hn : 2 ≤ n) (hcop : n.Coprime 21)
    (hω : IsPrimitiveRoot ω (2 * n)) (hz : 7 * z ≡ 1 [MOD 2 * n]) :
    Module.finrank k (RingQuot (Rel ω (2 * n) z)) = (2 * n) ^ 8 := by sorry
```

The smallest change: state the dimension theorem of 4.3 on the presented algebra (the relations are those the README already lists in 4.1–4.3), and say in the module docstring which of the other headlines are not statable and what each lacks. At the pins that is: no Nichols algebra or Yetter–Drinfeld category (0.1–0.3, 2.1, 3.2), no Drinfeld double or R-matrix (1.1–1.4), no ribbon element (2.3), no finite braided tensor category with a primeness notion (2.2, 3.3). Mathlib does have `HopfAlgebra`, `Ideal.IsHopfIdeal`, `IsGroupLikeElem` and `Coalgebra.IsSkewPrimitiveElem`, so once the Hopf structure on the presented algebra is a target, `G(H) = Γ` and the absence of Hopf ideals other than `⊥`, the augmentation ideal and `⊤` become statable too; that is the author's choice.

## R02 (P2) — Section 3.3 and the supplier contracts cite FiniteTensorAndExactModuleCategories §§1.1 and 2.1 for finite models, Frobenius–Perron dimension and Deligne products, which those sections do not state

An implementer of 3.3 who opens the cited sections finds module functors and exact module categories, and nothing about the dimension the section tells them to record. The contract line reads "The latter's 1.1 and 2.1 supply finite models and FP dimension/Deligne products". In FiniteTensorAndExactModuleCategories on main, §1.1 is "Actions and equivalences" (module functors, transport of actions, exactness of the action) and §2.1 is "Projectivity and components" (the definition of an exact module category). What 3.3 uses is in Layer 0 of that roadmap: §0.1 "Finite algebra models", §0.4 "Finite Deligne products" and §0.5 "Finite tensor Frobenius–Perron theory". The open revision of that roadmap keeps the same numbering.

The smallest change: in the `*Needs:*` line of 3.3 (line 113) and in the contract paragraph (line 173), cite §§0.1, 0.4 and 0.5 instead of §§1.1 and 2.1.

## C01 — The locators are labels of the sources' TeX files, and several of them read as printed numbers of different theorems

A reader holding the arXiv PDFs cannot find `thm4.4` or `Unondegenerate`, and where a label looks like a number it sends them to the wrong statement. The reference list says "Theorem 2.5" of Zhou for the double quotient; printed Theorem 2.5 is Radford's parametrisation of ribbon elements, and the double quotient is Theorem 2.15. Likewise `thm4.4` is printed Theorem 4.9 (printed Theorem 4.4 is the ribbon-factorizability theorem), `thm4.5` is printed Theorem 4.4, and `lem3.4` is printed Lemma 3.2 (printed 3.4 is a proposition on odd group order).

The printed numbers, which I matched against both texts, are these. Zhou (arXiv v2): `thm2.5` → Theorem 2.15; `eq2.7`–`eq2.9` → (2.13)–(2.15); `ex3.1.x` → Example 2.11; `ex3.2.x`, `eq2.5.y`, `eq2.6.y` → Example 2.13, (2.8), (2.9); `ex3.3.x` → Example 2.16; `lem3.4` → Lemma 3.2; `thm4.5` → Theorem 4.4; `thm4.6` → Theorem 4.6; `coro4.4` → Corollary 4.7; `thm4.4` → Theorem 4.9; `coro4.2` → Corollary 4.10; "following reduced-data quotient theorem" → Theorem 4.12; "H-family prime corollary" → Corollary 4.15. Andruskiewitsch–Radford–Schneider (arXiv v1): `Masuoka` → Theorem 1.11; `DefreducedYD-datum` → Definition 3.2; `Unondegenerate` → Definition 3.3; `reducedlinking` → (3.7); `associate` → (3.8)–(3.12); `Lemmareduced` → Lemma 3.4; `form1` → (3.19)–(3.21); `tausigma` → (3.22); `form`, `form2`, `iso` → Theorem 3.7 and its two displays; `decomposition` → Corollary 3.8; `iota` → Corollary 3.9. Replacing each label by its number, and "Theorem 2.5" by "Theorem 2.15" in the reference list, is the whole repair. Both papers are published (J. Algebra 324 (2010) 2932–2970; J. Algebra 662 (2025) 832–851, the latter under another title), and the reference list could say so.

## C02 — The three theorems of `Suggested.lean` ask an implementer for nothing

`character_determinant` closes by `rfl`; `pivot_exponents` closes by unfolding the two definitions and `linear_combination 3 * hz`; `paired_group_relation_mem` is the term `hrel ▸ J.sub_mem (J.mul_mem_right w hv) (J.mul_mem_left q (J.mul_mem_left w hv))`, and its variables are arbitrary ring elements with no tie to the roadmap. If they are kept as sanity checks, say so in their docstrings; the first two are already the arithmetic Checks of 4.1 and 4.4 and could live there alone.

## C03 — Two sentences of the description do not match the head

"current open Nichols/Yetter PR searches returned no matches" stands a few lines above the description's own list of open suppliers, which includes DiagonalNicholsAlgebrasAndPointedGeneration and CoalgebraFiltrationsAndChevalley, the open owners of the Nichols presentations and of the Nichols algebra and Yetter–Drinfeld conventions that Layers 0 and 4 cite. Say instead that no open roadmap states the reduced-data linked algebra or H(ω,n). The description also pins BraidedFusionAndModularData's finite nonsemisimple layer at `e4a43d4`; that pull request's head is now `6603bb8` (§§5.1, 5.6 and 5.7 are still there and still state what 3.3 uses).

## N01 — Form of `Suggested.lean`

`pivotExponentTwo` has no docstring; the module docstring has no title line and does not say that it states headline theorems against the pinned APIs; none of the five Lean names appears in the README.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 braiding of W, double braiding | generic i, j | `c(wᵢ⊗wⱼ)` coefficient `χⱼ⁻¹(fᵢ) = qⱼᵢ⁻¹`; `c_{W,V}c_{V,W}` coefficient `qᵢⱼ⁻¹·qᵢⱼ = 1` | agrees with README; ADH Def. 3.3, (3.3)–(3.4) | none |
| 0.2 presentation, antipode | generators | mixed relation equals ADH (3.7) with K=g, L=f; `S²(vᵢ) = qᵢᵢ⁻¹vᵢ`, `S²(wᵢ) = qᵢᵢwᵢ` from `S(vᵢ) = −gᵢ⁻¹vᵢ` | agrees | none |
| 0.3 triangular decomposition | dimension count | `dim U = dim B(V)·dim B(W)·|Γ|`; ADH Cor. 3.8(1) gives the bijection; H(ω,n): `N³·N³·N² = N⁸` | agrees | none |
| 1.1 skew pairing | laws, generator values | README laws equal ADH (3.19)–(3.20); values equal Thm 3.7(1) under `zᵢ ↦ χᵢ`: `χᵢ·wⱼ = χᵢ(gⱼ)⁻¹wⱼ = qⱼᵢ⁻¹wⱼ = ηⱼ(zᵢ)wⱼ` | agrees | none |
| 1.3 graph and quotient | relation `∏χᵢ^{nᵢ}=1`; Γ=C₆, χ of order 3, f=g | `χⱼ(∏fᵢ^{nᵢ}) = ∏χᵢ(gⱼ)^{nᵢ} = 1` so F is well defined; in C₆ case `(χf)³ = g³ ≠ 1`, and g³ is central in U but the quotient has no central grouplike | README right; generation hypothesis is needed | none (source issue) |
| 1.4 bicharacter | generators | `χᵢ(fⱼ)χⱼ(fᵢ) = qᵢⱼqⱼᵢ`; Z Cor. 3.3 proof has `χᵢ(gⱼ)χⱼ(gᵢ)`; H: `det(Q+Qᵀ) = 36−9 = 27` | agrees | none |
| 2.1 primitives | a = 1; n = 2 | `gᵢ ≠ 1 ≠ fᵢ` since `qᵢᵢ ≠ 1`, so `P_(1,1) = 0`; n=2: `P_(g₁,1) = k(g₁−1)⊕kv₁⊕kw₂` | consistent with worked example 1 | none |
| 2.2 ideals ↔ subcategories | J=0, J=ker ε, J=U | Rep(U), Vec, zero category (no unit, excluded by "proper") | agrees | none |
| 2.3 pivot | signs on v and w | `Ad_t(vᵢ) = χᵢ(t)vᵢ`, `S²(vᵢ) = qᵢᵢ⁻¹vᵢ`; `Ad_t(wᵢ) = χᵢ(t)⁻¹wᵢ = qᵢᵢwᵢ = S²(wᵢ)`; `v = ut⁻¹`, pivot `uv⁻¹ = t` | agrees with Z Thm 3.7 (`g₀⁻¹u`) | none |
| 2.4 isolation | J∩kΓ ≠ 0; J∩kΓ = 0 | `(g−1)vᵢ ≡ (χᵢ(g)−1)vᵢ mod J`; else `x = Σ a_g g vᵢ ∈ J` and the χᵢ-component of `(π⊗π)Δx` forces `π(g vᵢ) = 0` | holds; needs χᵢ ≠ 1, which `qᵢᵢ ≠ 1` gives | none |
| 3.1 propagation | vᵢ ∈ J | `cᵢ−1 ∈ J`; `(cᵢ−1)wᵢ ≡ (qᵢᵢ⁻²−1)wᵢ`; `χⱼ(cᵢ) = qⱼᵢqᵢⱼ` | agrees with Z Thm 4.9 proof | none |
| 3.3 primeness | definition | Z Def. 2.4 and BraidedFusionAndModularData §5.7 (open head) both by topologizing nondegenerate subcategories | consistent | none |
| 4.1 datum | general n; n=2; n=5 | `χ₁(f₁)=ω^(−21z)=ω⁻³`, `χ₂(f₁)=ω^(14z)=ω²`, `χ₁(f₂)=ω^(7z)=ω`, `χ₂(f₂)=ω⁻³`; det Q=7; `det(I+F)=1+13z+49z²=27/7`; n=2: z=3, f₁=g₁³g₂³, f₂=g₁; n=5: z=3, f₁=g₁⁵g₂, f₂=g₁⁹g₂⁴; signed characters distinct iff N∤2 | all as stated | none |
| 4.2 Nichols relations | positive, negative | positive: `ba=(q₁₁q₁₂)⁻¹ab=ω²ab`, `cb=(q₁₂q₂₂)⁻¹bc=ω²bc`; negative with `q^W=(qⱼᵢ⁻¹)`: `b̄ā=q₁₁q₂₁āb̄=ω⁻¹āb̄`, `c̄ā=ω²(āc̄−b̄)`, `c̄b̄=ω⁻¹b̄c̄` | README right; Z (2.19) has ω⁻², ω, ω⁻² | none (source issue) |
| 4.3 dimension | n=2, 5 | `4⁸ = 65536`, `10⁸ = 100000000` | agrees, Z Ex. 2.16 | R01 |
| 4.4 pivot | general; n=2; n=5 | `−3(−15z)+2(−12z)=21z=3`, `(−15z)−3(−12z)=21z=3`; n=2: t=g₁³; n=5: t=g₁⁵g₂⁴; `q₁₂q₂₁=ω³≠1`, `qᵢᵢ²=ω⁻⁶≠1` iff N∤6 | all as stated | none |
| 3.3 supplier line | FiniteTensorAndExactModuleCategories §§1.1, 2.1 | module functors; exact module categories; FP dimension is §0.5 | does not state what is used | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes | left-left YD category, braiding `v₋₁·w⊗v₀`, bosonization |
| 0.1 | CoalgebraFiltrationsAndChevalley §3.1 | yes (open) | yes | B(V) as quotient of T(V) |
| 0.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–0.3 | yes (open) | yes | diagonal realizations, braided calculus, pairing |
| 0.2 | NonsymmetricTannakaReconstruction §§4.2, 5.4 | yes | yes | cocycle twist `H_σ`; bosonization |
| 0.3 | CoalgebraFiltrationsAndChevalley §§0.2–0.3, 1.1, 3.1–3.2 | yes | yes | coradical filtration, gr, Taft–Wilson, `gr H ≅ R#k[G]` |
| 0.3 | DiagonalNicholsAlgebrasAndPointedGeneration §1.2 | yes | yes | convex PBW bases |
| 0.3 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 1.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§0.2–0.3 | yes | yes | skew derivations and χ-pairing |
| 1.1, 1.2 | HopfBraidingAndDoubles §§0.2, 3.1–3.2 | yes (main) | yes | finite dual, opposite adapters, coordinate double, R |
| 1.3 | HopfCentralQuotients §§0.1, 1.3–1.4 | yes (open) | yes | central quotient, central pairs, double quotient |
| 1.4 | HopfCentralQuotients §§0.2–0.3, 1.1–1.4 | yes | yes | quotient R, Drinfeld-map criterion, mixed-modulus kernels |
| 1.4 | HopfBraidingAndDoubles §§1.1, 2.1, 3.1 | yes | yes | R-matrices, Drinfeld element, `(R_E)₂₁⁻¹` |
| 2.1 | CoalgebraFiltrationsAndChevalley §§1.1–1.2, 3.1–3.2 | yes | yes | |
| 2.2 | NonsymmetricTannakaReconstruction §§6.1–6.3 | yes | yes | coefficient sub-bialgebras, quotient Hopf algebras |
| 2.2 | HopfCentralQuotients §0.2; HopfBraidingAndDoubles §§0.1–0.2 | yes | yes | restriction along a Hopf quotient |
| 2.3 | HopfCentralQuotients §§2.1–2.4; HopfBraidingAndDoubles §§2.1–2.2 | yes | yes | square-root pivots, odd eigenvalues, ribbon dictionary |
| 2.4 | CoalgebraFiltrationsAndChevalley §§1.1–1.2 | yes | yes | Taft–Wilson, first-layer injectivity |
| 3.3 | HopfCentralQuotients §0.3 | yes | yes | |
| 3.3 | BraidedFusionAndModularData §§5.1, 5.6–5.7 | yes, only at the open head of the pull request that adds HopfCentralQuotients | yes | named in the description's dependency list |
| 3.3 | FiniteTensorAndExactModuleCategories §§1.1, 2.1 | yes (main) | no | R02: §§0.1, 0.4, 0.5 state it |
| 4.1 | HopfCentralQuotients §1.1 | yes | yes | |
| 4.2 | DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.2, 2.1–2.2 | yes | yes | |
| 4.4 | HopfCentralQuotients §§2.1–2.2 | yes | yes | |

- Source locators checked against the text: 15 of 15 sampled sections; 15 labels of Z and 13 of ADH matched to printed statements; none flagged unverified by the README.
- Library declarations opened at the pin: `Ideal.IsHopfIdeal` (Mathlib/RingTheory/HopfAlgebra/Quotient.lean), `Ideal.IsTwoSided` (Mathlib/RingTheory/Ideal/Defs.lean), `Coalgebra.IsSkewPrimitiveElem` (Mathlib/RingTheory/Coalgebra/Primitive.lean); no Nichols algebra, Yetter–Drinfeld module, Drinfeld double, R-matrix or ribbon declaration in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 23 rows above, 22 good.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning; the elaborated types of all five declarations compared with the file (it has no `variable` block), no binder lost. One-tactic probe: three of three theorems close (C02).
- Headline theorems: triangular basis and dimension (0.3), double quotient (1.3), factorizability (1.4), unique ribbon element (2.3), quotient classification (3.2), primeness (3.3), H(ω,n) (4.3–4.4); none in `Suggested.lean` (R01).
- Downstream use: "for n ≥ 2 coprime to 21, H(ω,n) has dimension (2n)⁸ and Rep H(ω,n) is a prime factorizable ribbon category", 6 clauses: datum → 4.1; Nichols bases → 4.2 with DiagonalNichols §§2.1–2.2; Hopf algebra and dimension → 0.2–0.3, 4.3; R and factorizability → 1.3–1.4 with HopfCentralQuotients §§1.1–1.4; ribbon element → 2.3, 4.4 with HopfCentralQuotients §2.2; primeness → 2.2, 3.2–3.3 with BraidedFusionAndModularData §5.7; FP dimension → FiniteTensorAndExactModuleCategories §0.5 (cited as §§1.1, 2.1: R02).
- Overlap check: read HopfCentralQuotients, SemisimpleCentralDoubleQuotients, CoalgebraFiltrationsAndChevalley, DiagonalNicholsAlgebrasAndPointedGeneration, ArithmeticNicholsRigidity, HopfBraidingAndDoubles; nothing shared. HopfCentralQuotients and SemisimpleCentralDoubleQuotients each place H(ω,n) outside their scope; DiagonalNichols §0.3 owns the diagonal double over the lattice, this roadmap the linked algebra over a finite group Γ and its comparison with the ordinary double.

Source independence: 20 passages compared with 2 sources (Z, ADH), none shared; largest share Z, 30 of 49 locators; contents compared with Z (§§2.1–2.4, 3, 4.1–4.4): independent, since Layer 1 follows no section of Z, Layer 2 joins Z §3 with the primitive computation, and Layer 4 collects Examples 2.11, 2.13, 2.16 and Corollaries 4.7, 4.15.

Research link: The headline targets are Theorems 2.15, 4.6, 4.14 and Corollaries 4.7, 4.15 of Zhou (2025), which build prime nonsemisimple modular categories on the reduced data and double quotient of Andruskiewitsch–Radford–Schneider (2010), Definition 3.2 and Theorem 3.7; rests on the README and both texts as read.

Scope: mainstream mathematics — Andruskiewitsch–Radford–Schneider, J. Algebra 324 (2010) 2932–2970 (arXiv journal reference); Zhou, J. Algebra 662 (2025) 832–851 (Crossref record of the published version, read here as arXiv v2); Etingof–Gelaki–Nikshych–Ostrik, AMS 2015. The pull request's author is not an author of any; pointed Hopf algebras and modular tensor categories.

## Not verifiable

- The published text of Zhou's article (J. Algebra 662): behind the publisher's wall; the arXiv v2 numbering was used, and whether the published numbering agrees was not checked.
- The description's sentence that K(α,n)'s "named fourth root is zero": not checked; the README makes no such claim.

## Source issues

- **Error** in Z at Theorem 2.15: the source says U(D_red) is the quotient of the double by the elements χᵢfᵢ − 1 for every reduced datum; it should be assumed that the χᵢ generate the character group (for C₆ with χ of order 3 the quotient kills g³); affects a stated result.
- **Error** in Z at Example 2.16, (2.19): the source says the negative relations have coefficients q₁₁q₁₂, q₁₂, q₁₂q₂₂; it should be q₁₁q₂₁, q₂₁, q₂₁q₂₂, because the braiding matrix of W is the inverse transpose and q₁₂ ≠ q₂₁; affects a stated result.
- **Misprint** in Z at (2.13), (2.16), (2.20): the source says conjugating wᵢ by g gives a multiple of vᵢ; it should be a multiple of wᵢ; affects nothing.
- **Misprint** in Z at Theorem 2.9: the source says the exponents of the basis monomials run up to and including N_k; it should be strictly below N_k, as the dimension formula shows; affects nothing.
- **Misprint** in Z at Theorem 4.14: the source says the representation category is a modular tensor category; it should be a prime modular tensor category, which is what its proof shows and Corollary 4.15 uses; affects a stated result.
- **Misprint** in Z at the proof of Theorem 4.6: the source says S² of g₀ equals the conjugate of vᵢ by g₀; it should be S² of vᵢ; affects nothing.

## For the human reviewers

- none
