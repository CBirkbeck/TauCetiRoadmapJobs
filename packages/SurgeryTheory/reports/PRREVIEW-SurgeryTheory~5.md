# Review of SurgeryTheory (pull request #7227 at 185a19a)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings; the previous review's findings are repaired, apart from the deferred `core = true` line. First, the PL Whitney trick of §1.3 is stated for arbitrary compact submanifolds, where the equivariant intersection number is not defined and the conclusion fails for a disconnected one, and it does not cover the self-intersection case that §8.1 cites it for. Second, a Check of §5.3 calls composition with a self homotopy equivalence a translation of `[X, G/CAT]`, which it is not in general. There is one small correction and no format note. Left to a human: how this roadmap should relate to HomotopySpheres, and that Wall's book could not be read.

## R01 (P2) — The PL Whitney trick of §1.3 lacks the hypotheses that make the equivariant intersection number defined, and is false for a disconnected submanifold

An implementer of §1.3 cannot state the hypothesis, and §8.1 cites the section for a case its statement does not contain. The statement (lines 335–339) takes "two locally flat compact PL submanifolds P and Q of dimensions p and q in general position, whose equivariant intersection number in `ℤ[π₁M]` vanishes". That number exists only when P and Q are connected, each lifts to the universal cover (the image of its `π₁` in `π₁M` is trivial, with a path to the base point), and the orientation data are fixed; for `P = S¹ × pt` in `S¹ × S⁴` it is not defined. With π trivial the statement is false as written: in `M = S³ × S³` take `P = (S³ × a) ⊔ (S³ × b)`, the second component with the reversed orientation, and `Q = c × S³`. The intersection number is `1 − 1 = 0`, but `[S³ × a]·[Q] = 1`, so no isotopy separates P from Q. Milnor's Theorem 6.6, which the section cites for the route, cancels one pair of points of opposite sign joined by a loop contractible in M; that is the hypothesis the equivariant number encodes for connected, simply connected P and Q.

§8.1 (lines 1144–1145) then uses "the Whitney trick of §1.3" to embed a class with `μ(x) = 0`, which is the removal of pairs of double points of one immersed sphere, not the separation of two submanifolds.

The smallest repair: in §1.3 require P and Q connected, with the images of `π₁P` and `π₁Q` in `π₁M` trivial and chosen lifts and orientations (or state it for a pair of intersection points with opposite signs and equal group elements, as Milnor does), and add the form for a pair of double points of a single immersed simply connected submanifold, which §8.1 uses.

## R02 (P2) — The second Check of §5.3 says composition with a self homotopy equivalence translates `[X, G/CAT]`; it is an affine map twisted by `(h⁻¹)*`

Lines 879–880: "composing with a self homotopy equivalence h of X that is not normally bordant to the identity translates `[X, G/CAT]` by `η(h)`". If f has bundle ξ over X, then `h ∘ f` has bundle `(h⁻¹)*ξ`, and `(h⁻¹)*ξ − ν_X = (h⁻¹)*(ξ − ν_X) + ((h⁻¹)*ν_X − ν_X)`, so the map is `x ↦ η(h) + (h⁻¹)*x`. It is a translation only when `h*` is the identity of `[X, G/CAT]`. It is not in general: for a self homotopy equivalence g of N with `η(g) ≠ 0`, put `X = N × N` and `h = swap ∘ (g × id)`. Then `η(h) = pr₂*η(g) ≠ 0`, and `x = pr₁*η(g)` goes to `η(h) + pr₂*y` with `y = (g⁻¹)*η(g)`; here `(h⁻¹)*x = pr₂*y` restricts to 0 on `N × pt`, while x restricts to `η(g) ≠ 0`. The last bullet of §13.3 uses the correct form, `p_P* h = (p_P × id)⁻¹ ∘ h` acting by `p_P*`.

The smallest repair: "composing with h sends the base point to `η(h)`, and in general acts by `x ↦ η(h) + (h⁻¹)*x`".

## C01 — §7.3 lists the relations of the odd L-group as isomorphism, sum and boundary, while `oddRelations` also sets the trivial formations to zero

§7.3 (lines 991–992, 1000–1001) defines boundary formations as "those admitting a lagrangian complementary to both". The third clause of `oddRelations` in `Suggested.lean` has a further disjunct: the two lagrangians are themselves simply complementary, the formation `(H_ε(F); F, F*)`. This is not a boundary in the README's sense: over ℤ in rank one a common complement is spanned by `(a, b)` with a and b units, and `μ(a, b) = ab ≠ 0` in `ℤ/{x − εx}` for either sign. The Lean follows Ranicki's stable isomorphism, which adds trivial formations. Would add to §7.3 that formations with complementary lagrangians are also set to zero, so that the prose and the formal relations agree.

## Questions for the author

- §1.3 (line 342) cites "Rourke–Sanderson, Chapter 7, for the PL version" of the Whitney trick, and §1.4 cites Chapter 6 for the h-cobordism theorem, whose proof uses it. Is the Whitney lemma not in Chapter 5 (general position and applications) of that book? I could not read the book from a legal place.

## Verified sound

Previous review (at 7826c00), finding by finding:

- R01 (stems 4–6 unowned) — repaired: §3.4 now cites "StableHomotopyKTheory §7.36; Ravenel … the table after Definition 1.1.6, p. 3, and Theorem 3.2.11 with Corollary 3.2.12"; §7.36 is in this pull request and states the three values.
- R02 (one-point compactification of germs) — repaired: the route uses "`PL₀(n)` … the simplicial group of PL homeomorphisms of `ℝⁿ` fixing the origin", compared with the germ group through Kuiper–Lashof.
- C01 — repaired: "the scalar matrix `gI`, acting on `ℤ[π]^r` by `x ↦ xg`".
- C02 — not repaired: deferred (D01).
- C03 — repaired: the Alexander trick cites Lurie, Lecture 22, Theorem 3; the PL Poincaré conjecture is derived in the section from §1.4.
- N01 — repaired: the Dependencies paragraphs cite §§0.1–0.4.
- Question on `T³`, `T⁴` — answered: "of `T³` or of `T⁴`, that is, in at least one of the dimensions four and five".

| statement | instances tried | values computed (README side / check) | result | change |
|---|---|---|---|---|
| §0.1 Whitehead group | `π = 1`; `π = ℤ/2`; `π = ℤ^r` | `K₁(ℤ) = ±1`, Wh = 0; `[t] ≠ 0` in `K̃₁`, 0 in Wh; BHS Thm 2 corollary `K₁(ℤ[T]) = T ⊕ ±1` | holds; locators read | none |
| §0.2 chain torsion | `R --a--> R`; `ℤ --2--> ℤ` | `(d + γ)_odd = d`, `τ = [a]`, as Lück (2.7); homology `ℤ/2`, not contractible | holds | none |
| §0.3 CW torsion | `f × id_(S¹)`; `f × id_(S²)`; composition | `χ = 0` gives 0; `2 i_*τ(f)`; `g_*τ(f) + τ(g)` as Lück Thm 2.1(3)–(4) | holds | none |
| §0.4 smooth s-cobordism | product; cancelling pair, `π = ℤ/2` | `τ = 0`; `[±t]` zero in Wh, nonzero in `K̃₁`; `dim W ≥ 6` matches Lück 1.1, Kervaire | holds | none |
| §1.3 PL Whitney trick (sample) | `S³ × S³`, P two spheres with opposite orientations; `S¹ × pt ⊂ S¹ × S⁴` | number `1 − 1 = 0` but `[S³ × a]·[Q] = 1`; number undefined | false as stated | R01 |
| §1.5 Alexander trick (sample) | `|x| = t`; `t = 1`; `m = 6` | `t·h(x/t) = x`; `h₁ = h`; Lurie Thm 3 read; `Wh(1) = 0` | holds | none |
| §2.5 immersions | `S¹ ⊂ ℝ²`; stabilization of Stiefel manifolds | index `1 > m − 2 = 0`; `V_(m,v) → V_(m+1,v+1)` is `(m−1)`-connected, so index `≤ m − 2` | holds | none |
| §3.1 BG and J (sample) | `i = 2, 4`; `n ≥ 2` | `π₂(BG) = ℤ/2`, J iso; `π₄ = ℤ/24`, kernel `24ℤ`; `π₁(BG_n) = ℤ/2` | holds; Stasheff not read | none |
| §3.2 loop-space route | homeomorphism of `Δᵏ × ℝⁿ` over `Δᵏ` | proper, so extends over `Δᵏ × Sⁿ` continuously at ∞; H-spaces are simple | holds | none |
| §3.3 smoothing, PL `p₁` | fibre 4-connected; `ℂP²` | iso on `π_i`, `i ≤ 4`, onto `π₅`; lift over 5-skeleton; `p₁ = 3h²` | holds | none |
| §3.4 `π_i(G/O)` | exact sequence, `i = 1, …, 6` | 0, ℤ/2, 0, `24ℤ ≅ ℤ`, 0, ℤ/2; Ravenel Cor. 3.2.12 table: 0, 0, ℤ/2 at 2 | holds | none |
| §4.3 Spivak (sample) | `S^n`; clutching 24 over `S⁴` | trivial, α the identity; `J(24) = 0` in `ℤ/24` | holds; sources not read | none |
| §5.3 normal invariants (sample) | `X = N × N`, `h = swap ∘ (g × id)` | `h ∘ f` has bundle `(h⁻¹)*ξ`; map is `η(h) + (h⁻¹)*x`; `pr₂*y ≠ pr₁*η(g)` | Check false | R02 |
| §6.1 surgery (sample) | circle in 5-manifold; `S¹ × pt ⊂ S¹ × S⁴` | `# S² × S³` for the disc framing; `S⁵`; bound `r ≤ m − 2` | holds; Wall not read | none |
| §7.3 formations (sample) | `(H; F, F)`; `(H_ε(ℤ); ℤ ⊕ 0, 0 ⊕ ℤ)` | common complement `F*`: boundary; `μ(a, b) = ab ≠ 0`: no common complement, Lean sets it to zero | prose and Lean differ | C01 |
| §7.4 conjugation, transfer | `A = gI`; `ℤ ⊇ mℤ`, `E₈` | `gψḡ = w(g) gψg⁻¹`; projection kills `t^(j−i)`, `i ≠ j`: m copies of `E₈` | holds | none |
| §7.6 `L_n(ℤ)` (Lean) | `ε = −1`, `ψ = (1 1; 0 1)` | `λ = (0 1; −1 0)`; `μ = x₁² + x₁x₂ + x₂²` is 1 on three classes, Arf 1 | holds | none |
| Headline §8.4 (Wall) | `n = 4, 5`; identity; trivial covering | sufficiency only `n ≥ 5`; `σ = 0`; transfer identity | holds | none |
| §8.5 formulas (sample) | `ℂP² # 8(−ℂP²) → ℂP²`, class `(3, 1, …, 1)` | square `9 − 8 = 1`; `p₁(ν_M) = 21`; `(−7 − 1)/8 = −1 = −(21 + 3)/24` | holds | none |
| Headline §9.1 realization | `x = 0`; `m = 5, 6` | `X × I`; `k = 3` in both parities | holds | none |
| Headline §9.2 π-π (sample) | `Dⁿ`, `n ≥ 6`; closed `S⁸` | hypotheses hold; `E₈` map has obstruction 1 | holds; Wall not read | none |
| Headline §10.3 exact sequence (sample) | `X = Sⁿ`, `n ≥ 6` | structure set a point: `π_(n+1) → L_(n+1)` onto, `π_n → L_n` injective | holds | none |
| §10.4 homomorphism (sample) | `ℍP²` | `L₂ = (7p₂ − p₁²)/45` not additive in `p₁` | holds | none |
| Headline §11.1 `π_i(G/PL)` (sample) | `i = 4`; `i = 6` | `p₁ = ∓2`, `c | 2`, `σ₁ = ∓c`, Rokhlin: `c = ±2`; `π₃(SO(3)) → 2π₃(O)`, Arf 1 | holds | none |
| Headline §11.2 Postnikov (sample) | `ℂP²`, `S⁴`, `S²` | Kirby–Taylor display (6), Lemma 7 read: ℤ; ℤ; ℤ/2; `H⁵(K(ℤ/2, 2); ℤ) = ℤ/4` | holds | none |
| Headline §12.1 Shaneson (Lean) | `π = 1`; signs | ℤ, ℤ, ℤ/2, ℤ/2; degree `2k − 1` has sign `−ε` as in the Lean | holds | none |
| §12.2 geometric splitting (sample) | `E₈ × S¹` | `(0, 1)` in `L₉(ℤ) ⊕ L₈(ℤ)`; torsion 0 since `χ(S¹) = 0` | holds | none |
| Headline §12.3 `L_n(ℤ[ℤ^r])` (Lean) | `r = 0`; `r = 2`, `n = 0` | ℤ; `ℤ ⊕ 0² ⊕ ℤ/2`; `Int` remainder nonnegative | holds | none |
| Headline §13.2 classification | `(n, k) = (5, 0), (3, 2)`, `k ≥ 4` | `(ℤ/2)^10`; `(ℤ/2)³`; 0; cokernel only where `|A| + k + 1 = 4` | holds | none |
| Headline §13.3 covering theorem (Lean) | `k = 0`; `P = diag(2ⁿ, 1, …, 1)` | 3-minors of `2I` are 8; kills `x_A` iff `1 ∈ A`; `f ∘ proj = p₂ ∘ f̃ ≃ p₂ ∘ e` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicKTheory §§1.3, 2.1, 2.3 | yes | yes | read: `kOneMap` functorial, `[gug⁻¹] = [u]`, `K₁(ℤ) ≅ ℤˣ` |
| 0.1 | GeneralAlgebraicKTheory §§10.5, 10.12a | yes | yes | read: `K_j(R[t,t⁻¹])` with Nil terms, every j; Laurent invariance of regular `K₀` |
| 0.2 | AlgebraicKTheory §§1.1–1.3, 2.1 | yes | yes | headings and §2.1 read |
| 0.3 | AlgebraicTopology §§4.1–4.3, 4.5, 5.8, 7.1–7.3 | yes | yes | cellular chains with local coefficients, pointed covers, Euler characteristic product |
| 0.4 | CerfTheory §§1.2, 1.3, 3.1, 3.2, 3.2a, 3.5 | yes | yes | §3.5 read: realization and handle moves |
| 0.4 | GeometricTopology §§1.3, 1.5, 3.3, 11.3 | yes | yes | §3.3 read; §11.3 smooth triangulations |
| 0.4 | AlgebraicTopology §§4.1–4.3 | yes | yes | headings read on main: cellular chain groups, differentials, chain-level comparison with local coefficients |
| 1.1, 1.2 | GeometricTopology §§1.6, 2.1, 11.3 | yes | yes | supplier text unchanged since it was read at 7826c00 |
| 1.3 | CerfTheory §3.2a; AlgebraicTopology §4.3 | yes | yes | unchanged since read |
| 1.5 | AlgebraicTopology §§1.4, 8.3, 8.5 | yes | yes | unchanged since read |
| 2.1 | GeometricTopology §§1.6, 11.3; TopologicalKTheory §T1.6a; AlgebraicTopology §§4.7, 8.8 | yes | yes | unchanged since read |
| 2.2–2.5 | TangentialBordism §§2.1, 5.1–5.5; AlgebraicTopology §6.3; GeometricTopology §1.5 | yes | yes | unchanged since read |
| 2.4 | TangentialBordism §§5.1–5.5 | yes | yes | read on main: normal classifier and collapse through the framed and ordinary comparisons (the smooth Pontryagin–Thom case) |
| 2.4 | AlgebraicTopology §6.3 | yes | yes | read on main: homological orientation and fundamental classes, used for the degree |
| 3.1 | TopologicalKTheory §§T1.6a, T7.1; GeneralizedCohomology §2.5; StableHomotopyKTheory §7.1; StringOrientation §2.3; TangentialBordism §4.3; AlgebraicTopology §§4.8, 8.8 | yes | yes | unchanged since read |
| 3.2 | GeneralizedCohomology §2.8; AlgebraicTopology §§4.4, 4.5, 4.8 | yes | yes | unchanged since read |
| 3.3 | GeometricTopology §§3.4, 11.3; CerfTheory §5.3; TopologicalKTheory §T1.6a; CharacteristicClasses §3.3; AlgebraicTopology §8.9 | yes | yes | unchanged since read |
| 3.4 | TopologicalKTheory §T7.1; StableHomotopyKTheory §7.1; StringOrientation §2.3 | yes | yes | unchanged since read |
| 3.4 | StableHomotopyKTheory §7.36 | yes, added by this pull request | yes | read: `π₄S = π₅S = 0`, `π₆S ≅ ℤ/2` as a target |
| 4.1–4.4 | AlgebraicTopology §§2.6, 4.3, 6.1–6.4, 8.3, 8.4, 8.18; GeometricTopology §11.3 | yes | yes | unchanged since read |
| 4.2 | AlgebraicTopology §6.4 | yes | yes | read on main: `IsFundamentalClass`, Poincaré–Lefschetz duality for compact manifolds |
| 4.2 | GeometricTopology §11.3 | yes | yes | read on main: Cairns–Whitehead triangulation, unique up to PL homeomorphism |
| 6.1, 6.2 | GeometricTopology §1.3; AlgebraicTopology §§8.4, 8.18 | yes | yes | unchanged since read |
| 7.3, 7.5 | HermitianKTheoryOfPoincareCategories §§1.6, 3.1, 4.4, 4.5, 4.5a, 4.6, 4.12 | yes | yes | unchanged since read |
| 7.4 | GeneralAlgebraicKTheory §10.12a | yes | yes | read this round |
| 7.6 | GeometryOfNumbersAndQuadraticArithmetic §6.8 | yes | yes | unchanged since read |
| 8.5 | IndexTheory §7.2; CharacteristicClasses §3.3; AlgebraicTopology §6.4 | yes | yes | unchanged since read |
| 11.1 | IndexTheory §7.5; GeneralizedCohomology §§4.5, 5.0; TopologicalKTheory §T7.1; CharacteristicClasses §7.5 | yes | yes | unchanged since read |
| 11.2 | AlgebraicTopology §§8.8c, 8.9, 8.20 | yes | yes | unchanged since read |
| 12.1, 12.3 | GeneralAlgebraicKTheory §§10.5, 10.12a | yes | yes | read this round |
| 13.1–13.3 | GeometricTopology §1.6; IndexTheory §7.5; AlgebraicTopology §§4.5, 5.3, 5.4 | yes | yes | unchanged since read |
| 13.2 | AlgebraicTopology §5.4 | yes | yes | read on main: homology of a product of circles as exterior powers, natural, over every commutative ring |

Downstream use: the `2ⁿ`-fold covering theorem for PL homotopy tori (named by the consumer TopologicalManifolds), 6 clauses: standard PL torus → §13.1; closed PL manifold → GeometricTopology §1.6, `TauCeti.PLGroupoid`; homotopy equivalence → Mathlib `ContinuousMap.HomotopyEquiv`; `n ≥ 5` → §13.2; covering of degree `2ⁿ` → Mathlib `IsCoveringMap`, §13.3; PL homeomorphism homotopic to the lift → §§13.2–13.3, `TauCeti.IsPLMap`. Stated in `Suggested.lean` and elaborates.

Downstream use: the surgery exact sequence for a closed CAT manifold of dimension `n ≥ 5` (Summary), 6 clauses: `L^s_n(ℤ[π]^w)` → §§7.1–7.3; structure set → §10.1; `[X, G/CAT]` → §§3.2, 5.3; θ → §8.4; action of `L_(n+1)` → §§9.1, 10.3; exactness → §§10.2–10.3. Not statable: no Poincaré complex, structure set or `G/CAT` carrier at the pins, as the module docstring says.

Downstream use: Shaneson's splitting and `L_n(ℤ[ℤ^r])` (named for FourManifolds), 4 clauses: twisted group ring → §7.1; decorations s, h → §7.1; even and odd groups → §§7.2–7.3; splitting → §§12.1, 12.3. Stated in `Suggested.lean`.

Overlap check: read TopologicalManifolds (open), WhiteheadTorsionAndSCobordism (open), HomotopySpheres and FourManifolds (main); the microbundle carrier, `BPL`, `BG`, `G/PL` are owned here and cited by TopologicalManifolds as SurgeryTheory §§2.1, 3.1, 3.2; the Whitehead group, torsion and the smooth s-cobordism theorem are stated here as Layer 0 and said to belong in WhiteheadTorsionAndSCobordism, which is not on main; normal maps and surgery below the middle dimension for simply connected targets are also in HomotopySpheres Layer 7 (see the human reviewers' section).

Source independence: 8 passages compared with 5 sources (Lück 4, Bass–Heller–Swan 1, Kirby–Taylor 2, Lurie 1), none shared beyond formulas and standard terms; largest share Wall1999, 67 of about 125 locators; its text and table of contents could not be read, so the contents were compared with the Wall section numbers the README cites: independent (Layer 4 ↔ §2 precedes Layer 6 ↔ §1; Layers 0–3, 5, 7 and 11 have no Wall chapter; the order of Layers 8–13 is forced by the *Needs:* lines of §§9.1, 10.3, 12.3 and 13.1–13.2).

Research link: Layers 11–13 give the classification of PL homotopy tori (Hsiang–Shaneson 1970; Wall 1999, §15A) that Kirby–Siebenmann's handle straightening uses (1977, Essay V); the decorated L-groups, Shaneson's splitting and the five-type of `G/PL` are inputs of four-dimensional surgery (Kirby–Taylor 2001, §2, read). Rests on the README and on Kirby–Taylor.

Scope: mainstream mathematics — Wall, Surgery on compact manifolds (Academic Press 1970, per Lück's bibliography, read; second edition AMS 1999, not opened) carries the headline targets; Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964), and Kervaire, Comment. Math. Helv. 40 (1965), read; no cited work is the pull request author's.

- Source locators checked against the text: 21 (Lück 13, Bass–Heller–Swan 3, Kervaire 1, Lurie 1, Ravenel 2, Kirby–Taylor 3 passages); all agree.
- Library declarations opened at the pin: `TauCeti.IsPLMap` (unfolds to `ChartedSpace.LiftProp`), `TauCeti.cwComplexPreimage` (`TauCeti/Topology/CWComplex/Classical/Covering.lean`), `TauCeti/Topology/Surgery/Basic.lean`, `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stable.lean`; no Whitehead group, L-group, microbundle or Poincaré complex at either pin.
- Cross-roadmap citations: all resolve; the Layer 0 citations and §7.36 were read this round, and the other supplier folders are unchanged since they were read at 7826c00.
- Dependency check: `depcheck: 55 roadmaps, 195 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, nothing else. No theorem closes with `infer_instance`, `simp` or `rfl`; the elaborated types of the eight theorems match the README. Five matrix helpers do not carry the involution, which they do not use.
- The automatic checks all passed on this head.
- The description was read against the head: no sentence is contradicted.

## Deferred findings

- D01 — stands

## Not verifiable

- Wall, *Surgery on compact manifolds* (AMS 1999): no legal copy readable. Affected in the sample: 5.3 (Lemma 10.6), 6.1 (Theorems 1.1, 1.3), 8.5 (Proposition 13B.8), 9.2 (Theorem 3.3), 10.3 (Theorems 10.5, 10.8), 10.4 (Proposition 10.7), 11.1 (p. 232), 12.2 (Proposition 13B.8); also 1.4 (p. 236), 2.4, 2.5 and the footnote cited in §8.1.
- Ranicki, *Algebraic and geometric surgery*: the copy found is not on a page the sources service accepts as the author's. Affected: 7.3 (Definitions 12.1, 12.23, Propositions 12.3, 12.19, 12.21), 7.2, 8.2, 8.3.
- Milnor, *Lectures on the h-cobordism theorem*, and Rourke–Sanderson, *Introduction to piecewise-linear topology*: not readable from a legal place. Affected: 1.1–1.4.
- Stasheff (Topology 2), Spivak (Topology 6), Wall, *Poincaré complexes I*: publisher pages only. Affected: 3.1, 4.3.

## Source issues

- **Error** in KirbyTaylor2001 at §2, p. 8 (arXiv v1): the source says seven copies of the Hopf bundle pull back to the normal bundle of `ℂP² # 8(−ℂP²)` along the degree-one map of class (3, 1, …, 1); it should be 21 copies, since `p₁(ν_M) = 21` and the pullback of `kH` has `p₁ = k`; affects nothing.
- **Misprint** in Lurie2009 at Lecture 22, Theorem 3: the source says two PL homeomorphisms of the disc agreeing on the boundary make the first PL isotopic to the identity; it should be PL isotopic to the second; affects nothing.

## For the human reviewers

- HomotopySpheres on main (Layer 7, 7A.1–7A.3) states degree-one normal maps, surgery kernels and surgery below the middle dimension; this roadmap states them for arbitrary fundamental group (§§4.4, 5.1, 6.1–6.2) and may not cite HomotopySpheres. Which is the owner?
- Not tested: Wall's book, which carries 67 of about 125 locators, could not be read legally, so wording and arrangement were not checked against its text.
