<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34286#issuecomment-7705774814 -->
Review (claude) of d4f8c93

Verdict: accepted

**Source independence:** 11 passages compared with 8 sources (Kaletha 2016 §3.4, Proposition 5.3, §5.4; Kaletha 2018 §4; Kottwitz §2.3 and §§1.3.3–1.3.6; Haines §4; Hansen–Kaletha–Weinstein §2.1; Mok §2.5; Fargues–Scholze Definition VIII.1.1; Arthur's outline §§1, 4), none shared beyond formulas, standard names and the clauses of two definitions that can be written one way only (at most about eleven consecutive words, in the relation defining `H¹_sc`); largest share `kaletha-rigid`, about 27 of about 110 source mentions; contents compared with `kaletha-rigid` (its §§1–5): independent, only §§1.6–1.8 of one layer running parallel to its §§3–4, an order the needs lines force (1.7 needs 1.6, 1.8 needs 1.7).

**Research link:** Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) and Hansen–Kaletha–Weinstein (2022) state the refined local Langlands and Kottwitz conjectures; Layer 7 is that of Arthur (2013), Mok (2015) and Jiang–Zhang (2020). Rests on the README's Downstream consumers and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: all five findings and all nine smaller remarks of the first round are repaired, and the adversarial pass over the repaired passages, the fifteen sampled targets and the three headline statements found no false or unsupported statement. The two statements planned for suppliers (ReductiveGroups §9D.10 and AutomorphicLFunctionsAndLocalFactors §AL.4.1.3) are sound as specified. There are eight small corrections and one format note, none blocking; the first two concern how the package stage writes the ReductiveGroups unit.

There are no findings.

## Repairs of the first round, checked one by one

- **F01 (extended pure inner twists and `B(G)_basic`) — repaired.** §1.3 now reads "isomorphisms are pairs `(f, g)` with `g ∈ G(F̆)`, `b₂ = g b₁ σ(g)⁻¹` and `f ∘ ψ₁ = ψ₂ ∘ Ad(g)` over `F̆`", with a new bullet on descent of f to F and the `G_m` over `ℚ₃` Check. Recomputed below (rows 1.3).
- **F02 (left kernel over `ℝ`, `H¹_sc` undefined) — repaired.** §1.8 defines `H¹_sc(u → W, Z → G)` and says "on `H¹(u → W, Z → G)` the left kernel of the pairing is the image of `H¹(F, G_sc)`: trivial, and the pairing perfect, when F is p-adic or G a torus"; the Summary now speaks of "the components of the preimage, in the centre of the dual of `G/Z`, of the Galois invariants of the centre of Ĝ". Read against Kaletha §3.4 and Proposition 5.3.
- **F03 (two `GLₙ` Checks) — repaired.** §4.1: "the groups (a) and (b) are trivial and `S♮_φ`, a quotient of `S_φ`, is connected. The group (d) need not be"; §5.3: "one of type (c) or (d) is determined by the character of §1.9 alone". Recomputed below.
- **F04 (types of parabolics) — repaired, differently from the suggestion and correctly.** §§2.2–2.3 cite FlagVarieties §§2.2, 3.1, 3.2 and state the Galois equivariance and the quasi-split statement here. The reason given for not adding to ReductiveGroups (FlagVarieties consumes ReductiveGroups Layers 7 and 7b) holds: I read the Dependencies of FlagVarieties Layers 2 and 3.
- **F05 (sign of a conjugate self-dual cuspidal representation) — repaired.** §7.2 cites Mok §2.5, (2.5.9), pp. 35–36, and Theorem 2.5.4(a), and the planned unit moves to AutomorphicLFunctionsAndLocalFactors, group AL.4.1, carrying the unramified Asai factors, the factorization, continuation, nonvanishing and the dichotomy. Recomputed below.
- **C01–C07, N01–N02 — repaired.** C01: "contains exactly one 𝔴-generic member and ι sends it to the trivial representation". C02: "§6, pp. 37–38" in §§2.3 and 6.1. C03: "whose `Ĝ(ℂ)`-coordinate is trivial on an open subgroup of inertia" (and the same slip in §§3.1, 3.3). C04: the partition sentence is now a remark of the definition. C05: "in the unitary case the set of characters χ of `𝔸_Eˣ/Eˣ` with `χ χ^c = 1`, which need not be quadratic". C06: the bijection is attributed to BunGAndNewtonStrata §1.11. C07: "after Gross–Reeder, §3.2, p. 15, who assume the maximal central torus of G anisotropic". N01: planned sections are cited by id. N02: present tense.
- **The question on `rec`.** SmoothRepresentationsOfLocalGroups SR.5.2 (*classical-llc-normalization*) says reciprocity sends a uniformizer to arithmetic Frobenius and transports geometric conventions by inversion; the Check of §7.3 now says so.

## C01 — The plan for ReductiveGroups §9D.10 names a consumer of ReductiveGroups among its inputs

In `packages/LanglandsParametersAndPacketsDictionary/design/plan.json`, the entry for inner twists over an arbitrary field says the general statement "uses … EndoscopicTransferAndUnitaryTraceComparison §1.1 for nonabelian H¹". That roadmap consumes ReductiveGroups (its §§1.3 and 1.6 need ReductiveGroups Layers 2, 4, 6, 7 and 8), so a unit of ReductiveGroups whose needs line cited it would make the two roadmaps cite each other: the same reversal of supply for which the first round's suggestion on parabolic types was rightly set aside.

The unit does not need it. ReductiveGroups §9D.8 already proves the equivalence of étale forms with torsors under the automorphism sheaf, with its inner and outer interface and "the resulting nonabelian H¹ classification", from SchemeAndStackFoundations §§1.13–1.16 (torsor classes, contracted products and twisting; a Check there describes cocycles over a field). When the unit is written, let its needs line cite ReductiveGroups §§9D.3–9D.5 and 9D.8 and those sections of SchemeAndStackFoundations, with `H¹(F, G_ad)` the set of torsor classes; the comparison with the Galois cocycles of EndoscopicTransferAndUnitaryTraceComparison §1.1 stays in §1.2 of this roadmap, which already cites that section. The supplier contract in the README (lines 1122–1125) stands as written.

## C02 — Two pull requests add a §9D.10 to ReductiveGroups

Open pull request #3027 adds `### 9D.10 Unitary groups of Hermitian spaces` to ReductiveGroups (`TauCetiRoadmap/ReductiveGroups/README.md`, line 6269 at its head, cited there by GeometryOfNumbersAndQuadraticArithmetic 2.4.7 and ReductiveGroupsPartII). This package plans §9D.10 for inner twists, which is the next free id on main (the last unit there is 9D.9, and main mentions no 9D.10). The second to merge renumbers its addition and its citations. Nothing in this design depends on that pull request: its §9D.10 is a different subject.

## C03 — The descent step in the proof route of §2.3 stops at the perfect closure in characteristic p

In the first bullet of §2.3 (lines 547–552) the type and the standard parabolic `P_J` live over `F̄`, and the route says "the defining ideal of `P_J` is Galois-stable when J is, and `P_J` descends to F". Over a local field of characteristic p the field fixed by the automorphisms of `F̄` over F is the perfect closure, so Galois stability of an ideal of `F̄[G']` gives a subgroup over `F^{perf}`, not over F. The statement itself is true and the roadmap claims it in every characteristic.

The missing sentence: `P_J` is already defined over `F^sep`, because the maximal F-torus `T ⊂ B` splits there and with it the root subgroups; then Galois descent from `F^sep` applies, which is what the supplier contract for ModularCurves §0.5 (line 1137) already says. Alternatively take a Γ-invariant cocharacter λ of T vanishing exactly on J (the sum over the orbit of one such) and use `P_G(λ)` of ReductiveGroups §7.3, with no descent at all.

## C04 — The simple pole of the partial `L^S(s, μ × μ^∨)` at `s = 1` is AL.3.6.3, not AL.3.6.1

The supplier contract (lines 1154–1158) attributes "the simple pole of `L^S(s, μ × μ^∨)` at `s = 1`" to AutomorphicLFunctionsAndLocalFactors §AL.3.6.1. That section states the simple pole of the completed `Λ(s, π × π^∨)` and the convergence of the partial product on `Re(s) > 1`. The passage to the partial function at the point `s = 1` needs the removed factors regular and nonzero there, which is §AL.3.6.3 ("no zeros on `Re(s) ≥ 1`; its poles there … are simple", under the hypothesis that the removed finite factors are nonzero and regular on the boundary). Cite §AL.3.6.3 beside §AL.3.6.1 in the contract and in the unit's needs line.

## C05 — "An L-embedding of sign κ" in §7.2 is used without definition

§7.2 (line 956) speaks of `U_{E/F}(N)` "with an L-embedding of sign κ", and §7.3 then says `ψ_v` "factors through `ᴸG_v`"; neither says which embedding of `ᴸU_{E/F}(N)` into the L-group of `Res_{E/F} GL_N` is meant or what κ is. The parity rule `(−1)^{N−1}κ` is right (it is Mok's Theorem 2.5.4(a) with `η = (−1)^{N−1}κ`, recomputed below), so no statement is affected, but a reader cannot state the unitary case of §7.3 from the text. One sentence suffices: `κ ∈ {±1}`, and the embedding is the one attached to a Hecke character of `𝔸_Eˣ/Eˣ` restricting to `𝔸_Fˣ` as `ω_{E/F}^{(1−κ)/2}`, as in the datum that Mok's Definition 2.4.5 presupposes.

## C06 — In §7.3 the unitary localization is not said to be a parameter over `E ⊗ F_v`

"`ψ_v ∈ Ψ⁺(GL_N)` and it is self-dual (resp. conjugate self-dual)" (lines 1000–1001) is clear for the orthogonal and symplectic cases. In the unitary case μ lives on `GL_m(𝔸_E)` and v is a place of F, so `ψ_v` is a parameter of `GL_N` over `E ⊗_F F_v`: one parameter of `L_{E_w}` at an inert or ramified place, a pair `(φ_w, φ_w̄)` with `φ_w̄ ≅ φ_w^∨` at a split place. Say so; Mok, §2.3, p. 18, which the section cites, treats both.

## C07 — The standard embedding of §6.2 is a map from `ᴸG` for non-split `SO_{2n}`, and `s_ψ` is on p. 12 of the outline

§6.2 (lines 900–903) composes with "the standard representation `Ĝ → GL_N(ℂ)`". For split groups this is right; for the quasi-split `SO_{2n}` of a nontrivial η the Ĝ-coordinate of a parameter is a cocycle, and the map to compose with is `ᴸG → O_{2n}(ℂ) ⊂ GL_{2n}(ℂ)`, as in Arthur's outline, §4, p. 10. Write "`ᴸG → GL_N(ℂ)`, through Ĝ when G is split". In the same citation, the element `s_ψ` is defined on p. 12 of the outline (in Theorem 1′), not p. 10: cite "§4, pp. 10–12".

## C08 — The first Check of §5.2 holds for every assignment

"For `GLₙ` with a bijective assignment every packet is a singleton" (line 821) says that an injective function has singleton fibres, so it cannot tell a right definition of the packet from a wrong one. One that could fail: for `SL₂` and the Klein-four parameter the fibre over `SL₂(F)` has four elements, so an assignment is not injective on a single group; the Check of §5.3 already has the numbers.

## N01 — Two works named in the text are missing from the References

Lust–Stevens and Jiang–Zhang are named under Downstream consumers and recorded in the manifest, but the References list has neither.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 `ᴸG` and finite forms | `GLₙ`; `U(1)` of `ℂ/ℝ` | trivial `μ̂`: direct product; `j` acts by `z ↦ z⁻¹`, `(1, j)(z, 1)(1, j)⁻¹ = (z⁻¹, 1) ≠ (z, 1)`; kernel of `ᴸG_{K'} → ᴸG_K` is `Gal(K'/K)`, finite | holds | none |
| 0.4 semisimple elements | `([[1,1],[0,1]], Fr)`; `(1, w)`; `logNormUnipotent` | split case `K = F`: image is `g`, unipotent part ≠ 1; `(1, w)` has finite order in `ᴸG_K`; unipotent of finite order over `ℂ` is 1, so independence of K | holds | none |
| 1.3 f descends to F | general | `σ(ψ₂ Ad(g) ψ₁⁻¹) = ψ₂ Ad(b₂ σ(g) b₁⁻¹) ψ₁⁻¹ = ψ₂ Ad(g) ψ₁⁻¹` from `b₂ σ(g) = g b₁`; `(A ⊗_F F̆)^σ = A` | holds | none |
| 1.3 classes ↔ `B(G)_basic` | `G_m/ℚ₃`, `b = 1, 4`; `GL₂/ℚ_p`, `b = [[1,1],[0,1]]` | `g/σ(g) = 4` solvable in `O_F̆ˣ`, not in `F_n` (`4ⁿ ≠ 1`); the unipotent b is basic (class of 1) but admits no ψ in characteristic 0 (`bⁿ` never central), and its class still has the triple with `b = 1`: the bijection is unaffected | holds | none |
| 1.3 automorphisms | `(f, g)` with `g b σ(g)⁻¹ = b` | `σ(ψ(g)) = ψ(b σ(g) b⁻¹) = ψ(g)`, so `ψ(g) ∈ G'(F)`; agrees with `J_b` of BunGAndNewtonStrata §1.13 (`g b = b σ(g)`) and with Hansen–Kaletha–Weinstein p. 9 | holds | none |
| 1.4 archimedean `B(F, G)` | `G_m/ℝ`; `U(1)`; `GL₂/ℝ`; `F = ℂ` | `x(j) σ(x(j)) = |x(j)|² > 0` must be `(−1)^m`: m even, classes `ℤ` via `m/2`; `X_*(T)_Γ = ℤ/2`; `J² = −I = ν(−1)`; `B(ℂ, G) = Hom(G_m, G)/conj`, basic = central cocharacters | holds | none |
| 1.5 archimedean extended pure | `ℍˣ`; Newton point 0 | stabilizer of b is `J_b(F)` (Kottwitz §2.6); ν trivial ⇒ x factors through Γ | holds | none |
| 1.6 `H²(Γ, u)` (headline 2) | level `(E, n)`; `ℝ`; `ℂ` | invariants of the augmentation-zero part of `ℤ/n[Γ_{E/F}]`: `c·Σg` with `[E:F]c = 0`, order `(n, [E:F])`; limit `ℤ̂`; `ℝ`: `(n, 2) = 2`; `ℂ`: Γ trivial | holds | none |
| 1.8 fibre of `H¹ → H¹_sc` | `SU(2)/ℝ`, `Z = 1` | 2 classes, `G_sc = G`, `Z(PGL₂(ℂ)) = 1`: both pair trivially, kernel = image of `H¹(ℝ, G_sc)` | holds | none |
| 1.8 image over `ℝ` | `SL₂/ℝ`, `Z = μ₂`; `U(1)`, `Z = 1`; a torus, `Z = 1` | `Z(Ĝ̄)⁺ = μ₂`, `N(z) = z² = 1`: 3 classes onto 2 characters; `Z(Ĝ)^Γ = {±1}` against `ℤ/2`; `π₀(Ŝ^Γ)^D = (X_*(S)_Γ)_tor = ker N / I X_* = H¹(ℝ, S)`, and `N(Ŝ) ⊂ (Ŝ^Γ)°` so the norm condition is empty on `π₀` | holds, consistent with "bijective for tori" | none |
| 1.9 characters | `GL₂` slope ½; `PGL₂` | BunGAndNewtonStrata §1.11: κ is the sum of slopes, `= 1`; identity character of `ℂˣ`; `Z(Ĝ)^Γ = μ₂` | holds | none |
| 2.1 parabolics of `ᴸG` | `P̂_J ⋊ W_F`; Levi | `(g, w)` normalizes `P̂_J` iff `g ∈ N(P̂_J) = P̂_J` (J stable); `N_P(u M̂_J u⁻¹) = u ᴸM_J u⁻¹` surjects onto `W_F` | holds | none |
| 2.2 standard representatives | `GL₂`; `U(3)` | `g μ̂(w)(P̂_J) g⁻¹ = P̂_J` ⇒ types equal ⇒ `μ̂(w)J = J`; stable subsets `∅`, `{α₁, α₂}` | holds | none |
| 2.3 Galois action on types, quasi-split case | `U(3)`, `D^×`; characteristic p | `t(σQ) = μ(σ) t(Q)`; `D^×`: split rank of the centre only, no proper F-parabolic; over `𝔽_q((t))` the fixed field of `Aut(F̄/F)` is the perfect closure | statement holds; route needs `F^sep` | C03 |
| 2.4 relevance | `D^×`: torus-valued φ, irreducible φ; `H = 1` | `T̂ × W_F` is a Levi of `B̂ × W_F`, not relevant; no proper Levi; trivial H relevant only for quasi-split `G'` | holds | none |
| 3.2 Weil–Deligne bijection (headline 1) | `q = 3`, `n = 2`; principal `GLₙ` | `Ad(diag(√3, 1/√3)) E₁₂ = 3E₁₂`; `ω^i ‖·‖^{−(n−1)/2} = ‖·‖^{i−(n−1)/2}`, the multiset of `ν_n(d(w))` | holds | none |
| 4.1 (c) `S♮_φ` | general | the preimage P of `S_φ ∩ Ĝ_der` in `Ĝ_sc` maps continuously to cocycles in the finite kernel, so `P° ⊂` fixed points: Kaletha's subgroup is `(S_φ ∩ Ĝ_der)°`; if `S_φ/Z(Ĝ)^Γ` is finite, `(Z(Ĝ)^Γ)° ∩ Ĝ_der` is finite, so `S♮_φ = S_φ` | holds | none |
| 4.1 Checks | `SL₂` Klein four; `GL₂`, `Z = μ₂`; `PGL₃`, `SL₃` | centralizer of V in `SO₃` is V; preimage in `SL₂(ℂ)` is `Q₈`; `GL₂/μ₂ ≅ PGL₂ × G_m`, kernel of `(g, t) ↦ gt` is `±(1, 1)`, `S⁺_φ = μ₂ × ℂˣ`; `μ₃` and 1 | holds | none |
| 4.2 essentially tempered ⇔ twist tempered (headline 3) | `GL₁`; `GL₂`, `χ‖·‖^{±s}` | `Ĝ_ad = 1`, twist by `|χ|⁻¹` unitary; ratio `‖·‖^{2s}` unbounded in `PGL₂`, unchanged by central twists | holds both ways | none |
| 5.2 assignments and packets | automorphisms of t; `D^×` | conjugation by `G_t(F)` fixes isomorphism classes, so `Π_φ(t)` depends on the class; torus-valued φ not `D^×`-relevant, fibre empty | holds; first Check tests nothing | C08 |
| 5.3 `GLₙ` enhancements | `φ = ⊕ m_i φ_i`, `dim φ_i = d_i`; `GL₂` irreducible | `det` on `S_φ = ∏GL_{m_i}` is `∏ det^{d_i}`; `S♮_φ` a one-dimensional torus onto which the scalars surject; `S♮_φ = ℂˣ`, `λ_b` = identity; `π₀(S⁺_φ) = μ₂` | holds | none |
| 6.1 `φ_ψ` | `GLₙ`, ψ = `ν_n` on the second `SL₂` | `ψ(w)` and `ψ(1, d(w))` commute and are semisimple; `⊕ ‖·‖^{(n−1)/2−j}`, symmetric under the Weyl element | holds | none |
| 6.2 standard embedding | `SO₂`, `χ² ≠ 1`; `O_{2n+1} = SO_{2n+1} × {±1}`; non-split `SO_{2n}` | χ, `χ⁻¹` distinct in commutative Ĝ, one `O₂`-class; `GL`-conjugate ⇒ `O`-conjugate ⇒ `SO`-conjugate in odd dimension; non-split: map is from `ᴸG` | holds for split G | C07 |
| 7.1 formal parameters | `N = 1` unitary; `μ ⊞ μ^∨ ⊞ 1` | `(χ^c)^∨ = χ ⇔ χχ^c = 1`; involution swaps two constituents | holds | none |
| 7.2 `Ψ(G)` | `SO_{2n+1}`; `Sp_{2n}`; `SO₃`; determinant for `Ĝ = Sp` | `1 ⊠ ν_{2n}`: orthogonal·`(−1)^{2n−1}` = symplectic; `det = ω_μ ω_μ⁻¹ = 1`; `2(χ ⊠ ν₁)` in, `χ ⊞ χ'` out; symplectic type forces `det = 1` (μ symplectic: `ω_μ = 1`; μ orthogonal, b even: `ω_μ^b = 1`) | holds | C05 |
| 7.2 unitary parity | Mok's condition | `η_i = κ_i(−1)^{m_i−1}`, `κ_i = κ(−1)^{N−m_i−b_i+1}` ⇒ `η_i(−1)^{b_i−1} = κ(−1)^{N−1}` | holds | none |
| 7.2 sign, `m = 1` | χ with `χχ^c = 1` | `χ(N y) = 1` ⇒ `χ|_{𝔸_Fˣ} ∈ {1, ω_{E/F}}`; `As⁺` factor: split `χ_w χ_w̄(ϖ) = χ|(ϖ_v)`, inert `χ_w(ϖ_v)`; pole iff `χ| = 1` | holds | none |
| §AL.4.1.3 factors and factorization | split; inert, Frobenius `(A, 1) ⋊ σ` | inert: `e_i ⊗ e_j ↦ α_j e_j ⊗ e_i`, eigenvalue `α_i` on `e_i ⊗ e_i`, `X² − α_iα_j` on each pair: `∏(1 − α_iX) ∏_{i<j}(1 − α_iα_jX²)`; product of the two signs `∏_{i,j}(1 − α_iα_jX²)`, the factor of `μ_w × μ_w^c` with `q_w = q_v²` | holds | none |
| §AL.4.1.3 dichotomy and independence of S | orders at `s = 1` | simple pole of the product, both factors nonzero ⇒ orders `(1, 0)` or `(0, 1)`; Satake bound `|α| < q_w^{1/2}`: `|α_i/q_v| < 1`, `|α_iα_j/q_v²| < 1`, `|a_ib_j/q_v| < 1`, local factors finite and nonzero at 1 | holds | C04 |
| 7.3 localization | Hecke character; complementary series | uniformizer ↦ arithmetic Frobenius in SR.5.2; `‖·‖^β ⊕ ‖·‖^{−β}` unbounded | holds | C06 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.7, Layer 1, Scope, contracts | ReductiveGroups §9D.10 | planned | — | the unit this package adds; 9D.9 is the last unit of Layer 9D on main and main mentions no 9D.10 (C01, C02) |
| 1.1, 2.3 | ReductiveGroups §§7.1, 7.2, 7.3 | yes | yes | headings and scope read; `P_G(λ)` in §7.3 |
| 1.1, 1.8, 1.9, 2.2, 2.3, 4.1 | ReductiveGroupsPartII §§RG2.5.1, RG2.5.2 | yes | yes | `galoisActionOnPoints_finite`, `galoisAction_unitary`, `WeilLGroup` present |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*) | yes | yes | `H¹(L, H) = 1` for connected reductive H, L henselian or complete with algebraically closed residue field, every characteristic |
| 1.3, 1.9 | BunGAndNewtonStrata §§0.6, 1.11, 1.12, 1.13, 1.18, 1.44 | yes | yes | §1.11: `B(G)_basic ≅ π₁(G)_Γ`, κ the sum of slopes for `GLₙ`; §1.13: `g b = b σ(g)` |
| 1.2, 1.7, 1.8, 1.9 | EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.2, 1.9, 1.11 | yes | yes | headings read this round; text resolved in the first round |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | resolved in the first round |
| 2.2 | FlagVarieties §3.1 | yes | yes | type as the unique standard label, invariant under conjugation, over an algebraically closed field in every characteristic; J lists the roots of the Levi |
| 2.2 | FlagVarieties §3.2 | yes | yes | `g P_J g⁻¹ = P_J ⇒ g ∈ P_J(k)` |
| 2.3 | FlagVarieties §2.2 | yes | yes | smooth closed subgroups containing B are the `P_J` |
| 2.3 | ModularCurves §0.5 | yes | yes | descent of schemes affine over `S'` along an affine flat morphism, which covers closed subgroups (C03 on the field to descend from) |
| 3.1, 3.3 | LanglandsParameterStacks §§0.1, 0.2 | yes | yes | resolved in the first round |
| 4.1, 5.3 | ModularityAndLanglandsExtensions §3.13; ExceptionalThetaCorrespondencesForG2 §0.8 | yes | yes | resolved in the first round |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | resolved in the first round |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2; AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes | |
| 7.2, Layer 7, Scope, contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | planned | — | the unit this package adds; AL.4.1.2 is the last unit of group AL.4.1 on main; no AL.4.1.3 on main or at any open head |
| contracts | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2 | yes | yes | `L(s, t, r)` for any finite-dimensional r of the unramified L-group; partial products `L^S(s, π, r)` |
| contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | partly | states the pole of the completed function; the partial statement at `s = 1` is §AL.3.6.3 (C04) |
| contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | `q^{−1/2} < |α_i| < q^{1/2}` |
| 7.2 | ModularityAndLanglandsExtensions §§3.4, 3.8 | yes | yes | resolved in the first round |
| 7.2, 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d, 11.0e, 11.0g, 11.0h | yes | yes | §11.0e: "the prescribed sign", which §AL.4.1.3 now defines |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | uniformizer ↦ arithmetic Frobenius |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | resolved in the first round |

Dependency check:

    candidate: LanglandsParametersAndPacketsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)
    depcheck: 24 roadmaps, 108 edges, 0 problem(s)

No UPWARD or CYCLE line. Every supplier is on main; none is on the list of roadmaps not to be cited.

Overlap check: read LocalLanglandsCorrespondenceForG2, ExcursionOperatorsAndSpectralActionPartII, EndoscopicTransferAndUnitaryTraceComparison (and, by object, FlagVarieties, AutomorphicLFunctionsAndLocalFactors, ReductiveGroups, BunGAndNewtonStrata); the type of a parabolic over an algebraically closed field: owner FlagVarieties §3.1, cited; inner twists in characteristic 0: owner EndoscopicTransferAndUnitaryTraceComparison §1.6, the general-field form planned for ReductiveGroups §9D.10; signed Asai L-functions: no owner on main, planned for AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (an open revision of that roadmap defines local signed Asai factors under another id and is not a dependency); nothing else shared.

Source independence: 11 passages compared with 8 sources (Kaletha 2016 §3.4, Proposition 5.3, §5.4; Kaletha 2018 §4; Kottwitz §2.3 and §§1.3.3–1.3.6; Haines §4; Hansen–Kaletha–Weinstein §2.1; Mok §2.5; Fargues–Scholze Definition VIII.1.1; Arthur's outline §§1, 4), none shared beyond formulas, standard names and the clauses of two definitions that can be written one way only (at most about eleven consecutive words, in the relation defining `H¹_sc`); largest share `kaletha-rigid`, about 27 of about 110 source mentions; contents compared with `kaletha-rigid` (its §§1–5): independent, only §§1.6–1.8 of one layer running parallel to its §§3–4, an order the needs lines force (1.7 needs 1.6, 1.8 needs 1.7).

Research link: Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) and Hansen–Kaletha–Weinstein (2022) state the refined local Langlands and Kottwitz conjectures; Layer 7 is that of Arthur (2013), Mok (2015) and Jiang–Zhang (2020). Rests on the README's Downstream consumers and on the sources read.

## Verified sound

- Sampled targets (15): 0.3, 0.4, 1.3, 1.4, 1.5, 1.8, 1.9, 2.1, 2.4, 4.1, 5.2, 6.1, 6.2, 7.2, 7.3, each read against its locators except those into Borel (waived). Locators confirmed this round: Kaletha 2016 §2 p. 9 (Weil form of the L-group), remark after Corollary 3.8 p. 15, §3.4 pp. 15–16, §4.1 from p. 16, Theorem 4.8 p. 24, Lemma 4.9 p. 25, Lemma 4.10 and Theorem 4.11 p. 26, Fact 5.1 p. 28, Proposition 5.3 p. 33, Corollary 5.4 p. 34, §5.4 and diagram (5.7) p. 41, §5.5 p. 44, proof of Lemma 5.7 p. 45; Kaletha 2018 (3.6) p. 6, extended pure inner twists p. 12, `S♮_φ` p. 13; Kottwitz §1.3.3 p. 3, §1.3.6 and Proposition 10.4 pp. 50–51, §§2.3–2.7 pp. 8–9, Definition 10.2 p. 48, §11.5 p. 53, §13.4 p. 66; Haines §4 p. 9 (Weil–Deligne group, relevance, Conjecture 4.0.1, (4.0.4)); Hansen–Kaletha–Weinstein §§2.1–2.2 p. 9, §2.3 p. 12; Mok Definitions 2.4.3 and 2.4.5 p. 23, (2.5.9) p. 35, Theorem 2.5.4(a) p. 36; Fargues–Scholze Definition VIII.1.1 p. 278; Arthur's outline §1 pp. 2–4, §4 p. 10 (see C07 for `s_ψ`); Gan–Gross–Prasad §3 p. 7, §4 p. 13, §8 p. 26, §9 p. 30. No locator was flagged by the author as unverified.
- Pinned Tau Ceti declarations opened: `TauCeti.HopfAlgebra.Point.jordanDecomposition` and `TauCeti.HopfAlgebra.Point.isSemisimple_isUnipotent_unique` (`TauCeti/Algebra/AlgebraicGroup/Representation/JordanDecomposition/Basic.lean`); `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv` (`TauCeti/Algebra/AlgebraicGroup/SpecialLinear/Basic.lean`); `TauCeti.ClassFieldTheory.weilToAbsolute`, `weilDegree_eq_ofAdd_one_iff` (degree 1 exactly for arithmetic Frobenius lifts), `ker_weilDegree` (`…/WeilGroup/Basic.lean`), `weilDegreeAbelianization_weilArtinMap`, `localWeilArtinEquiv`, `WeilGroupReal.includeComplex`, `WeilGroupReal.normHom`, `WeilGroupComplex`, `WeilGroupReal.logNormUnipotent`, `IsBoundedParameter`; `TauCeti.WeilDeligneParameter.IsFrobeniusSemisimple`, `TauCeti.LocalWeilDeligneParameter`; `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.isTopologicalGroup`; Mathlib `TopologicalAbelianization`. None missing.
- Principles: no route-specific shortcut (rigid inner twists are restricted to characteristic 0 because the source is, and the scope says who would own the rest), no re-planned roadmap, one direction of supply, no algorithm, no copied passage, no gap token or contract left to a supplier in the README, no machine path, pull-request number or process narrative. The organisation is the roadmap's own: no layer is named after a source's chapter.
- Headline theorems (3): the Weil–Deligne bijection of §3.2, `H¹(Γ, u) = 0` and `H²(Γ, u)` of §1.6, and the criterion of §4.2; each is stated in its layer with the hypotheses of the Summary and holds on the instances of the table. The design stage has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.
- `S♮_φ` of §4.1(c), defined with the fixed points in `Ĝ_sc` as in Kaletha 2018, equals `S_φ/(S_φ ∩ Ĝ_der)°` (row 4.1 (c)); an implementer may use either form.
- Downstream use: Kaletha's refined correspondence for rigid inner twists (diagram (5.7)), 9 clauses: quasi-split `G*` → ReductiveGroups §9D.10 (planned unit); finite central Z and `H¹(u → W, Z → G)` → §1.7; Whittaker datum → §5.1; tempered φ → §§3.1, 4.2; `S⁺_φ` and `π₀(Z(Ĝ̄)⁺)` → §4.1(d); `Π_φ` → §5.2; `ι_𝔴` with the generic member → §5.3(d); bottom arrow → §1.8; central character → §1.9.
- Downstream use: the Kottwitz conjecture of Hansen–Kaletha–Weinstein (objects of their §2.1), 6 clauses: basic b and `G_b` → §1.3 with BunGAndNewtonStrata §§1.13, 1.18; `λ_b` → §1.9; discrete φ and `S_φ` → §4.1; `Irr(S_φ, λ)` → §5.3(c) with `S♮_φ = S_φ`; `Π_φ(G)`, `Π_φ(G_b)` → §5.2; `δ_{π,ρ}` → theirs, not this roadmap's.
- Downstream use: Arthur parameters of cuspidal automorphic modules (Jiang–Zhang §3.1), 5 clauses: `Ψ₂(G)` → §7.2; simple constituents and their types → §7.1, ModularityAndLanglandsExtensions §3.4, AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (planned unit); `ψ_v ∈ Ψ⁺` → §§7.3, 6.1 (C05, C06 for the unitary case); local `S_ψ`, `s_ψ` → §6.2; global packets and `ε_ψ` → EndoscopicTransferAndUnitaryTraceComparison §§11.0e, 11.0h.

## Not verifiable

- Borel, *Automorphic L-functions* (§§3, 8, 10): waived in the manifest; the statements of §§0.4, 2.1–2.4 and 4.2 that cite it were checked mathematically and against Haines §4, not against the text.
- Arthur, *The endoscopic classification*, §1.4 of the monograph: cited by locator alone; the outline was read.
- Arthur, *Unipotent automorphic representations*, §4, pp. 24–26: not reopened this round; confirmed in the first round. §6 was reopened (the clause that relevance is not imposed).
- Ownership against open pull requests: searched by object with the roadmaps search for a §9D.10 of ReductiveGroups, an AL.4.1.3 and Asai L-functions; what was found is in C02 and the overlap line.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing of `H¹(u → W, Z → G)` with `π₀(Z(Ĝ̄)⁺)` is trivial for every local field of characteristic zero; it should be asserted on `H¹_sc`, or for p-adic F or tori only; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4.1, p. 13: the source says the quotient of `S_φ` by the image of the identity component of its fixed points in `Ĝ_sc` differs slightly from `S_φ/(S_φ ∩ Ĝ_der)°`; it should say the two subgroups coincide, the preimage's identity component being fixed; affects nothing.

## For the human reviewers

- **Licence.** `gross-reeder` is read from the first author's page and `arthur-endoscopic-classification` from the author's outline on the Clay Institute's collected-works site; both are recorded as author pages in `packages/LanglandsParametersAndPacketsDictionary/sources.toml`.
- **Not tested.** `borel-corvallis` (waived) carries about 18 of the README's source mentions; wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d4f8c93a8098a41dec834022b2d7f985e78881cd", "job": "REV-DESIGN-LanglandsParametersAndPacketsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
