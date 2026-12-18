# Review of SurgeryTheory (pull request #7227 at 2b7bc3c)
**Verdict:** needs changes

**Summary.** Changes are needed for four findings. Two are mathematical. First, §2.5 and a Check of §8.1 say that a local kink changes the normal Euler number by ±2 in every dimension, which is false in odd dimensions. Second, the "corrected" formula for μ(xa) in §8.1 puts its group element in the wrong order for the section's own right-module convention, which makes it false for nonabelian π. The other two findings: §1.1 restates a theorem that GeometricTopology §2.1 on main already owns (PL local flatness in codimension at least three), and three definitions of `Suggested.lean` contain sorried proofs, so no L-group headline can ever be certified free of `sorry`. There are eight small corrections and four format notes. Two matters are left to a human: whether HomotopySpheres may be cited as a supplier, and the fact that Wall's book, the most-cited source, could not be read.

## R01 (P2) — A local kink changes the normal Euler number by ±2 only in even dimensions, yet §2.5 and a Check of §8.1 state it for every dimension

As written, §2.5 asks an implementer to prove something false whenever q is odd, and the second Check of §8.1 is false whenever k is odd. Take q ≥ 2. The sphere S^q is simply connected, so the normal bundle ν of an immersion S^q → M^(2q) is orientable of rank q. For odd q, the fibrewise antipodal map reverses the orientation, so e(ν) = −e(ν) in H^q(S^q; ℤ) ≅ ℤ. Hence χ_N(x) = 0 for every immersion, kinked or not. For q = 1 the normal line bundle is either trivial or has no integral Euler number. The formula of §8.1 is consistent with this. For odd k, a kink changes μ by 1 in Q_k, but μ − μ̄ changes by 0, so χ_N must stay at 0. The ±2 change is correct for even q. For example, Whitney's immersed S² in ℝ⁴ has one double point of sign ∓1 and χ_N = ±2, and λ(x,x) = 2μ + χ_N = 0.

The smallest repair: in §2.5 (line 352), say that for q even a kink changes the Euler number of the normal bundle by ±2, and that for q odd that Euler number is zero. In the second Check of §8.1 (line 948), add "for k even".

## R02 (P2) — The corrected formula for μ(xa) in §8.1 has its group element in the wrong order for the section's own convention, and is false for nonabelian π

§8.1 asks for the identity μ(xa) = ā μ(x) a + Σ_(i<j) n_i n_j w(g_i) g_j g_i⁻¹ χ_N(x) (lines 937–939). §8.2's quadratic form rests on these relations. The section's conventions use right multiplication: μ(xa) = ā μ(x) a, λ(xa, yb) = ā λ(x, y) b, μ(x + y) − μ(x) − μ(y) = λ(x, y) and λ(x, x) = μ(x) + (−1)^k μ̄(x) + χ_N(x). Expand μ(x(g + h)) using them. The difference from āμ(x)a is ḡλ(x,x)h − ḡμh − h̄μg = (−1)^k ḡμ̄h − h̄μg + χ_N ḡh. The first term is (−1)^k times the bar of the second, so the two cancel in Q_k. The correction term is therefore Σ_(i<j) n_i n_j w(g_i) g_i⁻¹ g_j χ_N(x).

A witness: take π = S₃, w trivial, k = 2, any x with μ(x) = 0 and χ_N(x) = 1, and a = (12) + (123). The correct term is (12)(123) and the README's term is (123)(12). These are two different transpositions, because (12) and (123) do not commute. The group Q₂ = ℤ[S₃]/{b − b̄} is free on the classes {g, g⁻¹}, so the two terms differ in Q₂.

The smallest repair: write w(g_i) g_i⁻¹ g_j (that is, ḡ_i g_j). If Wall's footnote prints the other order, it is written for left multiplication. Under μ(ax) = a μ(x) ā the term is g_i ḡ_j χ_N(x), and the README should translate it rather than say "as printed there".

## R03 (P2) — §1.1 restates GeometricTopology §2.1's theorem that PL embeddings of codimension at least three are locally flat

As written, two roadmaps own one theorem, and the owner on main is earlier in the merge order. GeometricTopology §2.1 is on main. Its bullet on the PL criterion by codimension asks for a proof that the link pair of a PL embedding is standard in codimension at least three, by Zeeman's unknotting theorem (Rourke–Sanderson, Chapter 7), hence that the embedding is locally flat. It gives the cone on a trefoil in S³ = ∂D⁴ as the failure in codimension two. §1.1 (lines 127–129) asks for the same theorem from the same chapter, and its second Check (line 144) is the same example.

The smallest repair: in §1.1, cite GeometricTopology §2.1 for local flatness in codimension at least three and for the trefoil cone, and add it to §1.1's *Needs:* line and to the GeometricTopology supplier contract. Keep only what that section does not state, such as Zeeman's unknotting of balls if §§1.3–1.4 use it beyond local flatness, and record the deferral under Scope and ownership.

## R04 (P2) — Three definitions of `Suggested.lean` contain sorried proofs, so none of the eight L-group statements can ever be certified free of `sorry`

The eight L-group statements depend on `sorryAx` through their carriers, however they are later proved. If one of the sorried laws were false, every one of those statements would become provable. The `StarRing` instance on `TwistedGroupRing` (line 52) leaves `star_involutive`, `star_mul` and `star_add` as `sorry`. `k1Star` (line 68) leaves `map_one'`, `map_mul'` and the compatibility with stabilization that `AlgebraicK1.lift` requires. `Decoration.s` (line 91) leaves `star_mem`. `Decoration` mentions `k1Star` in its field `star_mem`, so even the two statements about L(ℤ) depend on line 68. Elaboration reports "declaration uses `sorry`" at all three.

I checked that every sorried proposition is true, so no statement is vacuous today:
- w(g⁻¹)w(g) = 1 gives involutivity.
- w(gh)(gh)⁻¹ = w(h)h⁻¹ · w(g)g⁻¹ gives anti-multiplicativity.
- The conjugate transpose of the block sum (u, 1) is the block sum (u*, 1), and K₁ is abelian; together these give the laws of `k1Star`.
- [g]* = [w(g)g⁻¹] lies in s.

The smallest repair: give these proofs (they are short computations with `Finsupp.sum`, `Matrix.conjTranspose_mul` and an induction on `Subgroup.closure`), so that the definitions contain no `sorry`.

## C01 — Kirby–Taylor §2 records the factor two in π₄ through Rokhlin's theorem, not through the K3 surface

§11.1 (line 1247) says "Kirby–Taylor, §2, use the K3 surface". In §2 of the arXiv version (pp. 7–9), the factor two between π₄(G/O) and π₄(G/TOP) is credited to Rokhlin's theorem. The K3 surface appears only later, where they discuss realizing homotopy equivalences by diffeomorphisms. Would read "Kirby–Taylor, §2, by Rokhlin's theorem".

## C02 — The S¹ ∨ S¹ Check of §4.1 gives a reason that holds only for trivial w

Line 545 says "dimension 1 would force `H₁ = ℤ`". Duality gives H₁(X; ℤ) ≅ H⁰(X; ℤ^w), which is ℤ for trivial w and 0 for nontrivial w. The conclusion stands, since H₁(S¹ ∨ S¹) = ℤ². Would read "would force H₁ to be ℤ or 0, according as w is trivial or not".

## C03 — §1.5, one of the sampled targets, cites no source for the Alexander trick or the PL Poincaré conjecture

The rest of Layer 1 cites Rourke–Sanderson by chapter, but §1.5 (lines 223–245) has no locator at all. Would add the locators that its route relies on, for the Alexander trick and for the deduction of the PL Poincaré conjecture from the h-cobordism theorem.

## C04 — The module docstring gives one reason for every headline it leaves out, and that reason fits only some of them

Lines 13–15 say that the geometric layers "need classifying spaces that are themselves targets of the roadmap". That explains why π_i(G/PL) and the Postnikov stage are absent (they need BPL, BG and G/PL). It does not explain Wall's theorem (§8.4), realization and the π-π theorem (§§9.1–9.2), the exact sequence (§§10.2–10.3) or the classification of §13.2. Those lack other carriers: Poincaré complexes with duality over ℤ[π₁] twisted by w, normal maps, and structure sets. Would name each headline that is left out and what it lacks.

## C05 — §12.3's general computation is not in `Suggested.lean`, and the four r = 1 statements repeat the first Check of §12.1

The README and the description present L_n(ℤ[ℤ^r]) ≅ ⊕ L_(n−i)(ℤ)^(C(r, i)) as a result. The file states only r = 1 (lines 281–303), which is the first Check of §12.1. I treat the general formula as a corollary of the stated splitting, not a separate headline: iterate the splitting, using Wh(ℤ^r) = 0 and K̃₀(ℤ[ℤ^r]) = 0 from the suppliers. Its absence therefore does not block. Two options would fix it:
- state it for every r with the file's carriers, for example as an isomorphism with a product of copies of ℤ and `ZMod 2` indexed by subsets of `Fin r`; or
- say in the docstring that only r = 1 is stated, as a sanity check of the two splittings.

## C06 — The first Check of §3.1 cites HomotopySpheres §4C.2 for the values of J, but that section does not give them

HomotopySpheres §4C.2 only defines stable J, by passing to colimits. The fact that J₃ maps onto ℤ/24 with kernel 24ℤ is in HomotopySpheres §9.2, which imports it from StringOrientation S2.3. §3.1's *Needs:* line does not list §9.2. Would cite HomotopySpheres §9.2 in the Check (line 392) and in the *Needs:* line, marked as used by the Check only.

## C07 — FourManifolds does not cite this roadmap, so "FourManifolds consumes" says more than FourManifolds does

The Summary (line 59), Downstream consumers (line 1549) and the description all say that FourManifolds consumes the decorated L-groups, G/PL through dimension five and Shaneson's splitting. FourManifolds on main cites no section of SurgeryTheory, and FourManifolds stands earlier in the merge order. It records the inputs as gaps:
- the Laurent L-group splitting as `gap:laurent-l-group-splitting`, which it addresses to GeometricTopology;
- BG and the quadratic surgery groups as `gap:spherical-classifier-g-top`.

Would say "FourManifolds needs …, which it records as gaps; these sections state them".

## C08 — The description says the roadmap treats surgery "as a graduate monograph treats it"

The head does not follow any one monograph:
- Poincaré complexes (Layer 4) come before surgery below the middle dimension (Layer 6), which reverses the order of Wall's §§1–2.
- Layers 1–3, 5, 7 and 11 follow no single source.

The opening sentence of the description would read: "builds smooth and PL surgery theory, from PL topology to the classification of PL homotopy tori".

## N01 — The README contains process words and first-person attributions

"This supplier is pull request #7153" (line 1633), "whose text has not been checked for this roadmap" (line 1521), and "is mine" or "are mine" (lines 431, 686, 839, 1018, 1057, 1197, 1426). Would read "not taken from a source", or be dropped, and the supplier would be named without a pull-request number.

## N02 — None of the 40 declarations in `Suggested.lean` is named in the README

A reader of §§7.2, 7.3, 12.1 or 13.3 cannot find the formal statement. Would name `EvenLGroup`, `OddLGroup`, the two Shaneson theorems and the torus theorem at the targets they formalize.

## N03 — `Suggested.lean` imports another roadmap's module

`import TauCetiRoadmap.HomotopySpheres.Suggested` (line 4) is refused by the review tooling. Stating §7.6's values directly would remove the import and state the computation itself: `EvenLGroup ℤ 1 (Decoration.h ℤ) ≃+ ℤ`, `EvenLGroup ℤ (-1) (Decoration.h ℤ) ≃+ ZMod 2` and `Subsingleton (OddLGroup ℤ ε (Decoration.h ℤ))`.

## N04 — The opening of Layer 1 says the layer follows Rourke–Sanderson

"The route throughout is Rourke–Sanderson … cited by chapter" (line 120) reads as following a source. Would read "results taken from Rourke–Sanderson are cited by chapter".

## Questions for the author

- R02: in which convention does Wall's footnote to Theorem 5.2(v) write the correction term? I could not read Wall's book legally, so I could not check whether "as printed there" holds.
- §12.1, second Check: HermitianKTheoryOfPoincareCategories §7.3 states its splitting naturally along Q^gs → Q^s, and §12.1 itself calls it a splitting for symmetric and genuine symmetric structures. Which quadratic splitting is the Check comparing with? If §7.3 also covers the quadratic structure, would §12.1 say so? I could not settle from §7.3's text whether its Q includes the quadratic one.

## Verified sound

| statement | instances tried | values computed (README side / check) | result | change |
|---|---|---|---|---|
| §1.5 PL Poincaré, m ≥ 6 | m = 6; antipodal map of ∂(cross-polytope) | S⁶ minus two balls: simply connected h-cobordism of dim 6, Wh(1) = 0 ⇒ product; cone of x ↦ −x is x ↦ −x | holds; no locator | C03 |
| §2.1 tangent microbundle Check | ∂Δ³ = S² | TS² ⊕ ε = ε³ stably trivial; Euler number 2 ≠ 0, so nontrivial | holds | none |
| §3.1 π_*(BG) | i = 1, 2, 4; BSG | π₁BG = π₀G = {±1}; π₂ = π₁ˢ = ℤ/2, J iso; π₄ = ℤ/24, J₃ onto, ker 24ℤ; BSG simply connected | holds; J values cited to §4C.2 | C06 |
| §3.3 smoothing, p₁ | dim ≤ 5; S⁴, ℂP² | Γ_i = 0 (i ≤ 4) ⇒ PL/O 4-connected, BO → BPL 5-connected; H⁴(K⁽⁵⁾, K⁽⁴⁾) = 0 so p₁ well defined; p₁(S⁴) = 0, p₁(ℂP²) = 3h² | holds | none |
| §4.1 Poincaré complexes | ℝP², Klein bottle, S¹∨S¹, w trivial / not | H₂(ℝP²; ℤ^w) = ℤ, H₂(ℝP²; ℤ) = 0; S¹∨S¹: dim 1 forces H₁ = ℤ or 0, actual ℤ² | conclusion holds, reason partial | C02 |
| §4.3 Spivak Check | S⁴, clutching 24 ∈ π₃(O) | J(24) = 0 in ℤ/24 ⇒ fibre homotopy trivial; p₁ = ±48 ≠ 0 ⇒ nontrivial | holds | none |
| §5.3 compatibilities | X = Sᵐ, Y = point; pinch | restriction lands in [pt, G/CAT] = 0; pinch on π_m(G/CAT) is addition | holds | none |
| §7.2 `EvenLGroup` | R = ℤ; ψ = (1); hyperbolic; ε = −1 | ψ = (1): λ = 2 not a unit; H: λ = (0 I; εI 0), class in {1, [−1]} ⊆ X; ψ = (1 1; 0 1): μ = 1, 1, 1, Arf 1 | holds | none |
| §7.3 `OddLGroup` | boundary relation; X = h | lagrangian complementary to both ⇔ isomorphic to (H(F); F, graph θ); complementary pair is the first disjunct | holds | none |
| §7.4 transfer, conjugation | π = ℤ ⊇ mℤ with E₈; w(g) = −1 | entry ψ_ab t^(i−j) kept iff i = j (0 ≤ i, j < m) ⇒ m copies of E₈; c_g[ψ] = w(g)[gψḡ] = −[ψ], twice +1 | holds | none |
| §7.5 comparison | PID; 0-dim complex | projectives free ⇒ D^f = D^p, K̃₀ = 0, Ĥ(ℤ/2; 0) = 0 ⇒ L^h = L^p | holds | none |
| §9.1 realization | x = 0; E₈ on S⁷ | X × I realizes 0; plumbing boundary is a homotopy 7-sphere, PL standard by §1.5 (7 ≥ 6) | holds | none |
| §10.3 action of L | X = Sⁿ, n ≥ 6; identity cover | S(Sⁿ) = * ⇒ π_(n+1)(G/PL) → L_(n+1) onto, π_n → L_n injective; τ = p* = id | holds | none |
| §12.1 Shaneson (Lean) | π = 1; signs | L_n(ℤ[ℤ]) = ℤ, ℤ, ℤ/2, ℤ/2; degree 2k−1 has sign (−1)^(k−1) = −ε, as in the Lean | holds | none |
| §13.3 consequences | m = 2, k = 0; P = diag(2ⁿ, 1, …, 1); k = 3 | 2³ ≡ 0; x_A ↦ 0 iff 1 ∈ A; m⁰ = 1 | holds | none |
| Headline §8.4 (Wall) | n = 4, 5, 6 | vanishing suffices for 2k ≥ 5, i.e. k ≥ 3, and for 2k + 1 ≥ 5; README asks k ≥ 3 and n ≥ 5 | consistent | none |
| Headline §9.2 (π-π) | X = Dⁿ, n ≥ 6; closed S⁸ with E₈ | π₁(S^(n−1)) → π₁(Dⁿ) iso, boundary a homotopy sphere; on S⁸ the obstruction is 1 ≠ 0 | holds | none |
| Headline §11.1 π_i(G/PL) | i = 1…6; generator of π₄ | 0, ℤ/2, 0, ℤ, 0, ℤ/2; c = p₁(gen π₄BO) = ±2, σ₁ = ∓c ⇒ image 2ℤ | holds | C01 |
| Headline §11.2 Postnikov | ℂP², S⁴, S² | H⁵(K(ℤ/2,2); ℤ) = ℤ/4, primitives 0, 2; ℂP²: zero-square subgroup 0, Lemma 7 gives ℤ; S⁴: ℤ; S²: ℤ/2 | holds (Kirby–Taylor read) | none |
| §8.5 Check ℂP²#8(−ℂP²) | x = (3, 1, …, 1) | x² = 9 − 8 = 1; sign −7; p₁(ν_M) = 21 = p₁(f*21H); σ₁ = (−7−1)/8 = −1 = −(21+3)/24 | holds; source says 7H, giving p₁ = 7 | source issue |
| Headline §13.2 S_PL(Tⁿ×Dᵏ) | (n,k) = (5,0), (3,2), k ≥ 4 | (ℤ/2)^10; (ℤ/2)³; 0; cokernel ∏ over \|A\| = 3−k of ℤ/2ℤ (degree \|A\|+k+1 = 4) | holds | none |
| Headline 2ⁿ-cover (Lean) | n ≥ 5; `hstd` | p₂* = 2³ = 0 on H³(Tⁿ; ℤ/2); `hstd` fixes the standard PL atlas; fibres of size 2ⁿ | holds | none |
| §7.6 L(ℤ) (Lean) | k even, odd | ε = (−1)^k: ℤ, ℤ/2; HomotopySpheres `EvenWallGroup (2k)` ≃ ℤ, `(2k+1)` ≃ ℤ/2; odd groups trivial | consistent | N03 |
| §12.3 L(ℤ[ℤ^r]) | r = 2, n = 0 | L₀ ⊕ L₃² ⊕ L₂ = ℤ ⊕ ℤ/2; rational rank = #{A : n − r + \|A\| ≡ 0 mod 4} | holds | C05 |
| §2.5 / §8.1 kink | q = 2; q odd ≥ 3; q = 1 | q = 2: μ ∓1, χ_N ±2, λ(x,x) = 0; q odd: e(ν) = −e(ν) ⇒ χ_N = 0 always | false for odd q | R01 |
| §8.1 corrected μ(xa) | S₃, w = 1, k = 2, μ(x) = 0, χ_N = 1, a = (12)+(123) | correct ḡ_i g_j = (12)(123); README g_j g_i⁻¹ = (123)(12); distinct in Q₂ | false for nonabelian π | R02 |
| §1.1 Zeeman, trefoil | GeometricTopology §2.1 | same theorem, same chapter (Rourke–Sanderson Ch. 7), same trefoil cone | duplicate | R03 |
| Lean sorried laws | star laws; `k1Star`; `Decoration.s` | w(g⁻¹)w(g) = 1; (u⊕1)ᴴ = uᴴ⊕1, K₁ abelian; [g]* = [w(g)g⁻¹] ∈ s | true but sorried | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §§1.6, 11.3 | yes | yes | §1.6 read: PL charts, PL inverses |
| 1.2 | GeometricTopology §11.3 | yes | yes | heading: combinatorial triangulations |
| 1.3 | WhiteheadTorsionAndSCobordism §§2.1, 5.1, 5.2 | yes (#7153) | yes | torsion, handle complex, Whitney trick |
| 1.3 | CerfTheory §3.2a | yes | yes | ordered handle decompositions |
| 1.3 | AlgebraicTopology §4.3 | yes | yes | cellular chains, local coefficients |
| 1.4 | WhiteheadTorsionAndSCobordism §§1.1–1.3, 2.1–2.2, 3.1–3.3, 5.3–5.5 | yes | yes | §§1.1–1.3, 3.2, 5.5 read |
| 1.5 | AlgebraicTopology §§1.4, 8.3, 8.5 | yes | yes | van Kampen, Hurewicz, Whitehead |
| 1.5 | WhiteheadTorsionAndSCobordism §1.2 | yes | yes | Wh(1) = 0 read |
| 2.1 | GeometricTopology §§1.6, 11.3 | yes | yes | |
| 2.1 | HomotopySpheres §4A | yes | yes | stable O and BO |
| 2.1 | AlgebraicTopology §§4.7, 8.8 | yes | yes | realization, classifying spaces |
| 2.2 | TangentialBordism §5.1 | yes | yes | normal classifier |
| 2.3 | TangentialBordism §2.1 | yes | yes | relative transversality read |
| 2.4 | TangentialBordism §§5.1–5.5 | yes | yes | Pontryagin–Thom (headings) |
| 2.4 | AlgebraicTopology §6.3 | yes | yes | fundamental classes |
| 2.5 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 2.5 | TangentialBordism §2.1 | yes | yes | |
| 3.1 | HomotopySpheres §§3A.3, 4A, 4C.2 | yes | partly | §4C.2 defines J only; values in §9.2 (C06) |
| 3.1 | TangentialBordism §4.3 | yes | yes | Thom and Wu classes |
| 3.1 | AlgebraicTopology §§4.8, 8.8 | yes | yes | |
| 3.2 | GeneralizedCohomology §2.8 | yes | yes | Γ-spaces, group completion read |
| 3.2 | AlgebraicTopology §§4.4, 4.5, 4.8 | yes | yes | |
| 3.3 | GeometricTopology §§3.4, 11.3 | yes | yes | Smale and Cerf |
| 3.3 | CerfTheory §5.3 | yes | yes | Γ₄ = 0 read |
| 3.3 | HomotopySpheres §4A | yes | yes | |
| 3.3 | CharacteristicClasses §3.3 | yes | yes | Pontryagin classes |
| 3.3 | AlgebraicTopology §8.9 | yes | yes | obstruction theory |
| 3.4 | HomotopySpheres §§4A, 4C.2, 9.1–9.4 | yes | yes | §9.2: π₃ˢ = ℤ/24, ker J₃ = 24ℤ |
| 4.1 | AlgebraicTopology §§2.6, 4.3, 6.1–6.4, 8.18 | yes | yes | |
| 4.1 | WhiteheadTorsionAndSCobordism §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 4.2 | GeometricTopology §11.3 | yes | yes | |
| 4.2 | WhiteheadTorsionAndSCobordism §§3.1–3.2 | yes | yes | subdivision invariance read |
| 4.2 | AlgebraicTopology §6.4 | yes | yes | |
| 4.3 | AlgebraicTopology §§6.4, 8.3 | yes | yes | |
| 4.4 | AlgebraicTopology §§8.4, 8.18 | yes | yes | |
| 4.4 | WhiteheadTorsionAndSCobordism §2.2 | yes | yes | |
| 5.1 | HomotopySpheres §7A.1 | yes | yes | degree-one normal maps |
| 5.3 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | s-cobordism theorem |
| 6.1 | HomotopySpheres §7A.3 | yes | yes | below-middle surgery |
| 6.2 | HomotopySpheres §7A.4 | yes | yes | |
| 6.2 | AlgebraicTopology §§8.4, 8.18 | yes | yes | |
| 7.1 | WhiteheadTorsionAndSCobordism §§1.1, 5.5 | yes | yes | involution of Wh read |
| 7.3 | HermitianKTheoryOfPoincareCategories §4.5a | yes | yes | unbased projective formations read |
| 7.4 | GeneralAlgebraicKTheory §10.12a | yes | yes | |
| 7.5 | HermitianKTheoryOfPoincareCategories §§1.6, 3.1, 4.4, 4.5, 4.5a, 4.6, 4.12 | yes | yes | §§4.4–4.6, 4.12 read |
| 7.6 | HomotopySpheres §§7B.4, 7C.1–7C.3 | yes | yes | `EvenWallGroup`, `OddWallGroup` in its Lean |
| 8.5 | HomotopySpheres §§7C.2, 7C.3, 8.4 | yes | yes | |
| 8.5 | IndexTheory §7.2 | yes | yes | sign = ⟨p₁/3, [M]⟩ read |
| 8.5 | CharacteristicClasses §3.3 | yes | yes | |
| 8.5 | AlgebraicTopology §6.4 | yes | yes | |
| 9.2 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | |
| 10.1 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | |
| 10.3 | WhiteheadTorsionAndSCobordism §§2.1–2.2, 3.1 | yes | yes | transfer formula is this roadmap's own |
| 11.1 | IndexTheory §7.5 | yes | yes | Rokhlin |
| 11.1 | HomotopySpheres §§9.5, 9A.3 | yes | yes | p₁ = 2(h − j) read |
| 11.2 | AlgebraicTopology §§8.8c, 8.9, 8.20 | yes | yes | |
| 12.1 | WhiteheadTorsionAndSCobordism §1.3 | yes | yes | Bass–Heller–Swan read |
| 12.1 | GeneralAlgebraicKTheory §§10.5, 10.12a | yes | yes | |
| 12.1 | HermitianKTheoryOfPoincareCategories §7.3 | yes | yes | symmetric splitting read; question asked |
| 12.2 | WhiteheadTorsionAndSCobordism §3.2 | yes | yes | product formula, χ(S¹) = 0 read |
| 12.3 | WhiteheadTorsionAndSCobordism §1.3 | yes | yes | |
| 12.3 | GeneralAlgebraicKTheory §10.12a | yes | yes | |
| 13.1 | GeometricTopology §1.6 | yes | yes | |
| 13.1 | IndexTheory §7.5 | yes | yes | |
| 13.1 | AlgebraicTopology §§4.5, 5.4 | yes | yes | |
| 13.2 | AlgebraicTopology §5.4 | yes | yes | torus homology |
| 13.3 | AlgebraicTopology §5.3 | yes | yes | finite covers and transfer |

Downstream use: the 2ⁿ-fold covering theorem (README §13.3, `Suggested.lean`; consumed by TopologicalManifolds §3.5), 7 clauses: n ≥ 5 → hypothesis; standard PL torus → §13.1, hypothesis `hstd` with `TauCeti.PLGroupoid`; closed PL manifold M → Mathlib `ChartedSpace`, `CompactSpace`, `T2Space` with `TauCeti.PLGroupoid`; homotopy equivalence → Mathlib `ContinuousMap.HomotopyEquiv`; finite PL covering of degree 2ⁿ → Mathlib `IsCoveringMap`, `TauCeti.IsPLMap`; PL homeomorphism → Mathlib `Homeomorph`, `TauCeti.IsPLMap` both ways (GeometricTopology §1.6); homotopy f ∘ proj ≃ p₂ ∘ e → Mathlib `ContinuousMap.Homotopic`, §13.3.

Downstream use: the surgery exact sequence for a compact CAT manifold of dimension n ≥ 5 (§10.3; consumed by TopologicalManifolds), 8 clauses: X and CAT → Conventions, GeometricTopology §1.6, Mathlib `IsManifold`; π = π₁X → Mathlib `FundamentalGroup`; w = w₁X → AlgebraicTopology §6.3; L^s_(n+1), L^s_n → §§7.1–7.3; S^s_CAT(X, ∂X) → §10.1; [X/∂X, G/CAT] → §§3.2, 5.3; η and θ → §§5.3, 8.4; action → §§9.1, 10.3.

Downstream use: π_i(G/PL) ≅ L_i(ℤ) for i ≠ 4, and the degree-four factor two (§11.1; consumed by FourManifolds' needs and by TopologicalManifolds), 5 clauses: G/PL → §3.2 (BPL §2.1, BG §3.1); θ on π_i → §§5.3, 8.4 at X = Sⁱ; L_i(ℤ) → §7.6 with HomotopySpheres §§7B.4, 7C.1–7C.3; surjectivity → §9.1 with §1.5; injectivity → §10.3 with §1.5; degree four → §§3.4, 8.5, IndexTheory §7.5, HomotopySpheres §9A.3.

- Source locators checked against the text: 6. In Kirby–Taylor §2: display (6), Lemma 7, the normal map from ℂP²#8(−ℂP²), and the factor two through Rokhlin (with the K3 attribution of C01). In Haefliger–Poenaru: the classification theorem (for dim X > dim V).
- Library declarations opened at the pins: Tau Ceti `AlgebraicK1`, `AlgebraicK1.mk`, `AlgebraicK1.lift`, `AlgebraicK1.ofUnits` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stable.lean`), `IsPLMap` (`TauCeti/Geometry/Manifold/PLGroupoid/Map.lean`), `PLGroupoid` (`TauCeti/Geometry/Manifold/PLGroupoid/Basic.lean`) and `SphereSurgery` (`TauCeti/Topology/Surgery/Basic.lean`). Mathlib has no `StarRing` on `MonoidAlgebra`; `Int.instStarRing` is the instance the L(ℤ) statements use.
- Cross-roadmap citations resolved: 84 section ids in 11 roadmaps, every heading found on main or at #7153; the text of 25 of them read.
- Dependency check output: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`; there is no UPWARD or CYCLE line.
- Automatic checks, each looked at: the pull-request number (N01); the three sorried definitions (R04); the import of a roadmap module (N03); the 43 mentions of HomotopySpheres (left to the human reviewers). Nothing changes outside the folder.
- Elaboration: `lake env lean` exits 0 with 12 `sorry` warnings and nothing else. `#check @` of 15 declarations matched the README statements, with no binder lost. One-tactic probes (`simp`, `infer_instance`, `AddEquiv.refl`) failed on two theorems, so neither is padding.

Overlap check: read TopologicalManifolds (#7231), WhiteheadTorsionAndSCobordism (#7153), HomotopySpheres (main), FourManifolds (main) and GeometricTopology (main), and searched PositiveScalarCurvature (main). Shared objects and their owners:
- the microbundle carrier, BPL and G/PL: this roadmap (TopologicalManifolds cites §§2.1, 3.1 and 3.2);
- the Whitehead group and the smooth s-cobordism theorem: WhiteheadTorsionAndSCobordism (cited here);
- the Wall groups of ℤ and simply connected surgery: HomotopySpheres (cited here);
- the L-group splitting and BG: FourManifolds records them only as gaps;
- PL local flatness in codimension at least three: GeometricTopology §2.1, restated here (R03).

Source independence: 5 passages compared with 2 sources (4 with Kirby–Taylor, 1 with Haefliger–Poenaru); none shares more than standard terminology. The largest share is Wall1999, about 70 of about 120 locators. Its text could not be read, so the contents were compared with the Wall sections the README cites: independent. Layer 4 (Wall §2) precedes Layer 6 (Wall §1), and Layers 1–3, 5, 7 and 11 have no Wall chapter. The order obstruction → realization → exact sequence → computations is forced by the *Needs:* lines of §§9.1, 10.3, 12.3 and 13.1–13.2.

Research link: Layers 11–13 give the classification of PL homotopy tori (Hsiang–Shaneson 1970; Wall 1999, §15A) that Kirby–Siebenmann's torus trick and handle straightening use (Kirby–Siebenmann 1977, Essay V). The decorated L-groups, Shaneson's splitting and the five-type of G/PL are the inputs of four-dimensional surgery (Kirby–Taylor 2001, §2, read). This rests on the README's motivation and on Kirby–Taylor.

Scope: mainstream mathematics — Wall, Surgery on compact manifolds, AMS Math. Surveys Monogr. 69 (1999), and Ranicki, Algebraic and geometric surgery, Oxford (2002), carry the headline targets (venues from their DOI registrations); Kirby–Taylor, Ann. Math. Stud. 149 (2001), read on arXiv; Shaneson's Annals paper not opened; no cited work is the PR author's.

## Not verifiable

- Wall, *Surgery on compact manifolds* (AMS 1999). The DOI landing page refused access (paywall). Affected: every Wall locator in the sample (4.1, 4.3, 5.3, 7.2, 7.3, 7.4, 9.1, 10.3, 13.3), §13.2's misprint claim about p. 233, and the footnote behind R02.
- Ranicki, *Algebraic and geometric surgery* (OUP 2002) and *Algebraic L-theory and topological manifolds* (CUP 1992). Both are behind publisher paywalls, and the sources service refuses the author's former host. Affected: the locators of 7.2, 7.3 and 7.5, and the Ranicki locators in the docstrings of `Suggested.lean`.
- Ranicki, *Algebraic L-theory IV* (Comment. Math. Helv. 49). The publisher copy is paywalled and the e-periodica address was not found. Affected: 12.1.
- Milnor, *Microbundles I*; Kuiper–Lashof; Stasheff; Spivak. All are paywalled at their publishers. Affected: 2.1, 3.1 and 4.3.
- Not attempted, because the editions are behind paywalls: Hirsch–Mazur, Munkres (3.3); Shaneson, Ranicki's 1980 and 1981 texts and *Lower K- and L-theory* (7.4, 7.5, 12.1); Lück–Ranicki (7.4); Kirby–Siebenmann Essay V (13.3, which the README itself flags as unchecked); Rourke–Sanderson; Hsiang–Shaneson.

## Source issues

- **Error** in KirbyTaylor2001 at §2, p. 8 (arXiv v1): the source says seven copies of the Hopf bundle pull back to the normal bundle of ℂP²#8(−ℂP²) along the degree-one map of class (3, 1, …, 1); it should be 21 copies, since p₁(ν_M) = −3·sign M = 21 and the pullback of kH has p₁ = k; affects nothing (the README uses 21).

## For the human reviewers

- HomotopySpheres (on main, earlier in the merge order) supplies stems, BO, J, simply connected surgery and the Wall groups of ℤ: 43 mentions, plus an import in `Suggested.lean`. The review tooling refuses it as a supplier; does that apply here?
- Not tested: Wall's book, which carries the largest share of the locators, could not be read legally, so the wording and the arrangement were not checked against it.
