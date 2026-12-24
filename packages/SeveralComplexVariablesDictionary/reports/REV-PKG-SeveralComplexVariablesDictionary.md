<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44756#issuecomment-8036832694 -->
Review (claude) of 81ac4d5

Verdict: needs_changes

**Source independence:** 21 passages compared with 12 sources, none shared beyond definitions the mathematics forces; largest share GS26, 36 of 149 locators; contents compared with GS26: independent (§§1.1–1.10 draw on its §§3.3, 1.1, 3.1, 3.5–3.6, 3.2, 3.4, 4.1 in that order, with §§1.4–1.5 from PS04 and KS12).

**Research link:** the vocabulary states the main theorems of Gunningham–Safronov 2026, Kusakabe 2024, Bera–Verma 2024, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024; rests on the README's Downstream consumers and on those texts, read.

**Scope:** mainstream mathematics — Duke Math. J. (GS26, Kim25, KLMM26, SX25), Ann. of Math. (Kus24, FdBP24, KV14), Invent. Math. (BV24), IMRN (PS04), Astérisque (KS12), Adv. Math. (DS07); venues read from the filed DOIs and the texts' front matter, not from publishers' pages.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of ComplexComparisonPartII §C1.10 derives Grauert's theorem from Schwartz's finiteness theorem "as for a point", and that derivation does not go through

   An implementer who takes the route of `additions/proper-direct-image-coherence.md` at its word (the *Route* paragraph, lines 12–19, and the *Needs:* line after it) schedules Grauert's theorem behind §C1.5 and §C1.6 alone and is then stuck at the step the route calls routine. The route says that Schwartz's theorem (`schwartzFiniteness`, §C1.6), "applied over shrinking strongly 1-complete neighbourhoods in the base, gives the finite generation and the coherence". The supplier states `schwartzFiniteness` for a surjection of Fréchet spaces perturbed by a compact operator, with conclusion a closed image of finite codimension (ComplexComparisonPartII §C1.6), and `cartanSerreFiniteness` uses it on a compact space, where two finite covers `U'_α ⋐ U_α` of the same space compute the same cohomology. Over a base `W` that is not a point this fails at the first step: `f⁻¹(W)` is not compact, shrinking the cover forces shrinking `W` to `W' ⋐ W`, and the restriction of Čech complexes then computes `H^q(f⁻¹(W), F) → H^q(f⁻¹(W'), F)`, which is not an isomorphism; finite codimension of a `ℂ`-linear image says nothing about finite generation over `O_Y`. The unit's own source says as much: SY25, in the paragraph after Theorem 0.1 (SY25 line 74), records that the known proofs rest on nuclear spaces and homological algebra of Fréchet complexes, that is, on a relative finiteness theorem for complexes of Fréchet modules over the algebra of functions of the base, which neither §C1.5 nor §C1.6 states.

   The statement of the unit is correct and sourced (SY25 Theorem 0.1, read; GR84 Chapter 10, by locator). The smallest change is in the route: replace its last clause by a sentence saying that the passage from a point to a base is the relative finiteness theorem for complexes of Fréchet modules over `O(W)` for `W` a polydisc of the base (the content of GR84 Chapter 10), that this theorem is part of the present target and is not `schwartzFiniteness`, and that Shen–Yu's route avoids it. Tested on `Y` a point the corrected sentence reduces to `cartanSerreFiniteness`, as the unit already says.

2. **F02** (P2) The first and third "Prove" bullets of ComplexComparisonPartII §C-1.6 need the complex manifold finite-dimensional, and the unit does not say so

   The unit (`additions/holomorphic-vector-fields-submersions.md`, opening sentence and the bullets after "Prove:") takes `Y` to be "a Mathlib manifold modelled on `𝓘(ℂ, E)`" with no condition on `E`, and the supplier's conventions make manifolds finite-dimensional only "in C1, C5 and C7" (ComplexComparisonPartII, Conventions, "Manifolds and analytic cohomology"), not in Layer C-1. The carrier admits every complex normed space: `TauCeti.holomorphicStructureSheaf` (Tau Ceti, `Geometry/Manifold/Complex/StructureSheaf/Basic.lean`) is declared for `{E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]`.

   At that generality the first bullet is false. Take `Y = E = c₀` and `v = (1, 1, 1, …) ∈ ℓ^∞ = E** ∖ E`. Then `f ↦ (x ↦ v(Df(x)))` sends holomorphic functions to holomorphic functions (`Df : U → E* = ℓ¹` is holomorphic and `v` is continuous linear on `ℓ¹`), is `ℂ`-linear, commutes with restriction and satisfies Leibniz, so it is a derivation of `O_Y`; if it were `f ↦ df(V)` for a section `V` of the tangent bundle, evaluating on linear `f = ℓ ∈ ℓ¹` would give `v(ℓ) = ℓ(V(x))` for all `ℓ`, that is `v = V(x) ∈ c₀`. The map of the bullet is therefore not onto. The third bullet (a submersion in Mathlib's sense is locally a product with an open `D ⊆ ℂᵏ`) likewise needs finite-dimensional fibres.

   The smallest change: begin the unit "On a finite-dimensional complex manifold `Y`", as the supplier's §C0.3 and §C1.1 do. Nothing changes for this roadmap, whose Conventions 1 already take `finrank ℂ E = n`; on `E = c₀` the corrected unit asserts nothing.

**Summary.** The roadmap's own text is sound: the 31 sections carry the filed definitions, the sampled locators agree with the sources, every supplier citation resolves, and `Suggested.lean` elaborates with `sorry` as its only warning and no padding. Changes are needed in two of the three units the package adds to ComplexComparisonPartII: the route of the direct image theorem (§C1.10) claims a derivation from Schwartz's theorem that does not hold, and the unit on holomorphic vector fields (§C-1.6) states a bijection that fails on infinite-dimensional manifolds, which its carrier admits. There are also seven small corrections and one format note, none blocking.

## C01 — Four *Needs:* lines cite a whole layer of ComplexComparisonPartII where the text uses one section

§§2.1, 2.2 and 2.6 (README lines 622, 650, 743) cite "ComplexComparisonPartII Layer C-1", and §4.6 (lines 1305–1306) cites "Layer C0 (the resolution of complex analytic germs)" and "Layer C1 (Grauert's direct image theorem)", while the body, the Dependencies paragraphs and the supplier contracts cite §C-1.6, §C0.8 and §C1.10. Read mechanically, §4.6 waits for all of Layers C0 and C1. Once the three units stand in the supplier, these lines should read `ComplexComparisonPartII §C-1.6`, `§C0.8` and `§C1.10`.

## C02 — SY25 and GR84 stand in the References but no section of the README cites them, and the unit §C1.10 cites them by locators the README does not give

The References list SY25 and GR84; a search of Layers 1–4 finds neither key, so a reader cannot tell what they are cited for, and the added unit cites "Theorem 0.1" and "Chapter 10" on its own. I read SY25 Theorem 0.1 (SY25 lines 66–72): it states the coherence of `R^p f_* F` for a proper holomorphic map and names GR84 Chapter 10. Add "(SY25 Theorem 0.1; GR84 Chapter 10)" to the Finiteness bullet of §4.6 (line 1272), where Grauert's theorem is used.

## C03 — The sentence of PP16 on analytic germs stands after Definition 2.41, not after Theorem 2.40

§4.6 (line 1274), the unit §C0.8 and the manifest cite "PP16 Theorem 2.40 and the paragraph after it" for the extension of Hironaka's proof to complex analytic germs. The paragraph after Theorem 2.40 introduces blow-ups; the sentence in question follows Definition 2.41 and the remark on blowing up subspaces (PP16 line 716). Cite "Theorem 2.40 and the paragraph after Definition 2.41".

## C04 — The unit §C-1.6 attributes the Oka property to Kusakabe's Definition 2.1

Kus24 Definition 2.1 defines `π`-sprays over a holomorphic submersion between complex spaces (Kus24 lines 163–171); the Oka property of a submersion is stated in the paragraph after Definition 2.2 (lines 176–186), as README §2.6 correctly says. In the unit, write "Definition 2.1, the paragraph after Definition 2.2 and Definition 3.1".

## C05 — Two entries of the ComplexManifolds contract name the wrong consuming sections

"From TauCetiRoadmap.ComplexManifolds" (lines 1437–1438) says §1.1 is used in §2.2 and §7.1 in §2.4; the *Needs:* lines use §1.1 in §2.1 (line 624) and §7.1 in §2.3 (line 674). Write "§2.1" and "§§1.1, 1.2, 2.3".

## C06 — The third Check of §3.5 refers to "the third bullet" for the invariance under homeomorphisms, which is the fourth

Line 973: the bullets are peak points, `A(D)` a uniform algebra, `∂A(D) ⊆ ∂D`, and the homeomorphism statement. Write "as the fourth bullet says".

## C07 — The last downstream consumer cites a section that cannot be opened

Lines 1339–1341 cite "the Remark of its §1.2" of EntireCurvesAndGeneralType. That roadmap is not on main and is not an open pull request (its Parts II–IV are); on the board it has a target and a design review, and no README. Either word the bullet like the others ("a roadmap on entire curves would compare…") or cite the section once the roadmap has one.

## N01 — In §3.1 (line 825) `isGreatest_kobayashiPseudodist` is said to "also record the first bullet"; it records the three pseudodistance laws, not the finiteness on connected components. Say "the pseudodistance laws of the first bullet".

## Supplier citations

Every section is new, so every citation was opened: on main, or at the open head for DonaldsonThomasTheoryDictionary.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 2; §§4.2, 4.6 | ComplexComparisonPartII §C-1.1 | yes | yes | `ComplexAnalyticSpace`, local models, fibre products |
| §§1.1, 1.2 | ComplexComparisonPartII §C-1.3 | yes | yes | analytification |
| §1.1 | ComplexComparisonPartII §C5.1 | yes | yes | algebraic differential operators and their analytic comparison |
| §§1.7, 4.6 | ComplexComparisonPartII §C0.1 | yes | yes | coherent analytic modules |
| §4.6 | ComplexComparisonPartII §C0.5 | yes | yes | exchange map (a Check) |
| §4.6 | ComplexComparisonPartII §C0.6 | yes | yes | heading "Fibre-dimension loci"; it holds the irreducible components and the normalization, on Hausdorff second-countable spaces |
| §4.6 | ComplexComparisonPartII §C1.9 | yes | yes | proper GAGA (a Check) |
| §§2.1, 2.2, 2.6 | ComplexComparisonPartII §C-1.6 | added by this package | yes, after R02 | next free id (layer ends at C-1.5) |
| §4.6 | ComplexComparisonPartII §C0.8 | added by this package | yes | next free id (layer ends at C0.7) |
| §4.6 | ComplexComparisonPartII §C1.10 | added by this package | statement yes; route R01 | next free id (layer ends at C1.9) |
| Conventions 3, 9; §§1.1, 1.2, 2.1, 2.3 | ComplexManifolds §§1.1, 7.1, 7.3, 7.5, Milestones 2 and 7 | yes | yes | |
| §§1.1, 1.2, 3.6, 4.1, 4.2, 4.5, 4.6 | ComplexKahlerGeometry §§1.2, 1.3, 3.4, 4.1 | yes | yes | |
| Conventions 3; §§1.2, 1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | contact manifolds of dimension `2n − 1`, symplectization `(TV/H)^∨ ∖ 0`; `P*X` only as a Check there |
| §§1.1, 1.7 | SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4, 9.7 | yes | yes | comparison and its Check only |
| Conventions 4; §1.2 | SchemeAndStackFoundations §5.4 | yes | yes | `relativeProj (gradedSymmetricAlgebra E^∨)` |
| §§2.5, 2.6 | RealAnalyticGeometry §3.1 | yes | yes | Oka–Weil for `O(X)`-convex compacts |
| §§3.2, 3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | Cartan's uniqueness theorem for bounded domains |
| §4.2 | ContactGeometry §1.2 | yes | yes | under `SymplecticGeometry/` on main |
| §§4.1, 4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes (open head) | yes | Milnor fibre, homotopy type, local constancy on the critical locus |
| §4.3 | AlgebraicTopology §7.1 | yes | yes | `TauCeti.eulerChar` |
| §4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | regular centres disjoint from the preimage of `Reg(X)`, quasi-excellent `ℚ`-schemes |
| §4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | rational singularities (a Check) |
| Unit §C0.8 | ComplexComparisonPartII §§C-1.1, C-1.2, C0.2, C0.6; ComplexKahlerGeometry §1.2; ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | the latter roadmap is on main, earlier in the order, and does not consume ComplexComparisonPartII's Layer C0 |
| Unit §C1.10 | ComplexComparisonPartII §§C-1.1, C0.1, C1.5, C1.6; SchemeAndStackFoundations §2.1 | yes | for the statement; not for the route (R01) | the non-Hausdorff example is in the Examples of Layer C1 |
| Unit §C-1.6 | ComplexComparisonPartII §C-1.1; ComplexKahlerGeometry §1.2 | yes | yes | |

Dependency check: `depcheck: 118 roadmaps, 532 edges, 0 problem(s)`. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)`; `sections: 0 finding(s) against 8900bdf6697c`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions 3, 5 | `{ξ, x}`; `∂_x ∘ x` | `∂_ξξ·∂_x x − 0 = 1`; `ξx + ∂_ξξ·∂_x x = xξ + 1` | match `[∂_x, x] = 1` | none |
| §1.1 adjoint | `x∂_x` on `ℂ`; half-densities | `(x∂_x)* = −∂_x x = −x∂_x − 1`; Lie derivative of `x∂_x` on `f (dx)^{1/2}` is `x∂_x + ½`, adjoint `−x∂_x − 1 + ½ = −(x∂_x + ½)` | `v* = −v` holds | none |
| §1.2 contact form | chart `η = 1, ξ = −p`; `n = 1`; `n = 0`; one-jet embedding | `θ = dy − p dx`, `θ ∧ dθ = dy ∧ dx ∧ dp`; `P*ℂ ≅ ℂ`; empty; covector `pτ dx − τ dt = −τ(dt − p dx)` agrees with GS26 Example 1.3 | true | none |
| §1.2 bijection Legendrian ↔ conic Lagrangian | `Λ = ∅`; conic Lagrangian `L` | `∅ ↔ ∅`; `λ(v) = ω(e, v) = 0` for the Euler field `e` tangent to `L`, and `λ|_L = 0 ⇒ ω|_L = 0` | both directions | none |
| §1.3 invertibility | `∂_x`, `x` on `Ṫ*ℂ` | `ξ ∘ ξ⁻¹ = 1`; `σ_0(x) = x`, inverse `1/x` on `x ≠ 0` only | as PS04 §5 | none |
| §1.4 growth condition | `Σ (j!)² ξ^{−j}`; `Σ ξ^{−j}/j!`; PS04 (5.3) | `(j!)² R^{−j} ≤ C^{j+1} j!` fails as `j! R^{−j}/C^{j+1} → ∞`; `r^{−j}/j! ≤ max(1, 1/r)^{j+1} j!`; `C^{−j}(−j)!` for `j < 0` is the same class of sequences | true | none |
| §1.5 algebroids | `Y` a point; `a_ijk = 1` | one isomorphism class, nonempty; the datum is a descent datum | as KS12 §2.1, (2.1.2), Proposition 2.1.3 (paracompact) | none |
| §1.7 holonomic `D`-modules | `D_X`, `n ≥ 1`; `𝒪_X`; `D/D(∂_x − 1)`; `n = 0` | support `P*X`, dimension `2n − 1 ≠ n − 1`; `ξ₁` invertible where `ξ₁ ≠ 0`, microlocalization `0`; same, so regular in the analytic sense while irregular at `∞` (pole of order 2 in `w = 1/x`); `P*X = ∅` | the zero-section part of `Ch(M)` has dimension `≤ n` always, so the microlocal definition is the usual one | none |
| §1.9 order of `E/E·x` | `u`, `∂_x u`; lift without subprincipal term | `∂_x x u = 0`, subprincipal `1 − ½ = ½`, `H_{xξ} = x∂_x − ξ∂_ξ`, transport `−ξ∂_ξ − ½ + ½` kills constants times `(dξ)^{1/2}`; `θ′u = u − u/2 = u/2`; `x∂_x² u = −2∂_x u`, `θ′∂_x u = (3/2)∂_x u`; `−x∂_x u = u` | order `1/2` mod `ℤ`, `λ + m` rule holds | none |
| §1.10 zero section | `f(x) u^a τ^j`; `Σ ℏ^k ∂_x^{2k}`; `Σ (k!)² ℏ^k ∂_x^k` | `= f ℏ^{abs(a) − j} ∂_x^a`, so `ord P_k ≤ k + m`; symbol `u^{2k} τ^k`, order unbounded; `p̃_0 = Σ (k!)² u^k` diverges | the image is a proper subalgebra of `D_X((ℏ))` for `n ≥ 1`; GS26 Example 4.2 says isomorphism (Source issues) | none |
| §2.3–2.4 sprays | `z + v` on `ℂⁿ`; zero bundle; bounded domain | fibre differential `id`; onto only if `dim Y = 0`; bounded entire map constant, differential `0` | true | none |
| §2.5 Oka | `Δ`, `K = D̄(0, ½)`; `Y = ∅`; `dim Y = 0` | `max(abs(½ − c), abs(½ + c)) ≥ ½`; vacuous for `K ≠ ∅`; constant on connected `K` | true; agrees with Kus24 Definition 1.1 for `Y ≠ ∅` | none |
| §2.6 `Y → pt` | both directions | restriction of entire approximants; `f ∘ r` with `r` the nearest-point retraction onto `K + B̄_η`, holomorphic on its interior | equivalent to §2.5, as Kus24 §2 says | none |
| §2.7 shift | `f₁ = z − 1`, others `id`; `z/(n + 1)` | basins `{1} = f₁⁻¹({0})`, `f₁({0}) = {−1}`; `F_n = z/(n + 1)!`, `G_n = 2z/(n + 2)!` | preimage, not image | none |
| §2.8 uniform basins | `(1 − 1/(n + 1)) z`; `Lz` | `sup n/(n + 1) = 1`, product `1/(N + 1) → 0`; singular values in `[A, B]` | `F_n⁻¹(B) ⊆ F_{n+1}⁻¹(B)` since `B‖F_n z‖ < r` | none |
| §3.1 and its three Lean theorems | `ρ(0, ½)`; `z²`; bidisc `(0, 0), (½, ⅓)`; `n = 0`; two points; no `IsManifold` | `artanh ½ = 0.5493`; `artanh ¼ = 0.2554`; `max(0.5493, 0.3466)`; `⨆ ∅ = 0`; `⊤`; constant discs, concatenation and `MDifferentiable.comp` need no smooth atlas | true as stated in Lean | none |
| §3.3 irreducibility | `Δ`, `Δ²`, `𝔹²` | isotropy `U(2)` connected non-abelian against a torus extended by `ℤ/2` | true; MilSVI p. 10 and Theorem 1.25, p. 20 read | none |
| §3.4 Cayley transform | `W = i(1 + Z)(1 − Z)⁻¹` | `(W − W*)/(2i) = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹` recomputed | positive definite iff `‖Z‖ < 1` | none |
| §3.5 Shilov and both Lean theorems | `K = ∅`; constants on two points; `ℂ⁰`; peak function on `T × {abs(z₂) = ½}` | no boundary; `{x} ∩ {y} = ∅`; `∂D = ∅`, Shilov boundary `{0}`; `abs(4ā₂z₂) ≤ 1` with equality at `z₂ = a₂` | hypotheses of Lean and README agree | C06 |
| §3.6 bracket sign | `ρ = Re z₂ + abs(z₁)²`; general | `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, `∂ρ = 1`; `d(∂ρ)(L, L̄) = −∂ρ([L, L̄])` and `d∂ρ = −∂∂̄ρ` | sign `+`; SX25 (2.1) has `−` | none |
| §3.7 Kohn type | `Re z₂ + abs(z₁)^{2k}`; `k = 2` with `(Re z₁)T`; Levi-flat | `[L, L̄] = 2k² abs(z₁)^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`, type `2k`; `[x₁T, L + L̄] = −T` gives `3 ≠ 4`; `[z̄₁∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}` | recursion on modules of fields | none |
| §4.2 `conicStructure` | `N = 0`; `k = 0`; `V = {0}`; `x² + y² + z²`, `ε = 1` | both sides `{0}`; closed ball; `{0}` with the vertex; `abs(a) = abs(b) = 1/√2`, `a ⊥ b` | true (Sea19 Theorem 3.2 (2)) | none |
| §4.3 `milnorFibre_finiteCWType` | `f` constant; `z₀`; `z^k` | empty space (the empty finite CW complex); ball; `k` points for `abs(δ) < ε^k` | true; `∃ε₀ ∀ε ∃δ₀ ∀δ` | none |
| §4.5 | `x`, `x²` on `ℂ`; cusp, node | `x = Φ(x)²` two-to-one against injective; `1` and `2` link components | true (FdBP24 §1.3) | none |
| §4.6 | `A₁`; cubic cone; blow-up of a point | `H¹(ℙ¹, 𝒪(2k)) = 0`; `H¹(E, 𝒪_E) = ℂ`, `H¹(E, L^k) = 0` for `deg L = 3`; `b_*𝒪 = 𝒪`, `R¹b_*𝒪 = 0` | `p_g = 0, 1`; independence route sound | C02, C03 |
| Unit §C-1.6 | `E = c₀`, `v ∈ ℓ^∞ ∖ c₀`; `𝔰𝔩₂` brackets; cusp | derivation not of the form `df(V)`; `∂_z`, `z²∂_z`, `2z∂_z`; `6(y² − x³)`, `−3x²` | first bullet false in infinite dimension | R02 |
| Unit §C0.8 | cusp, node, blow-up of a smooth point | `v² = x`; two disjoint lines; not biholomorphic over the regular locus | true; route sound | C03 |
| Unit §C1.10 | `P¹`, `𝒪(−2)`; `z²`; `ℂ^× ⊂ ℂ`; two `P¹` glued; route over `W` | `h¹ = 1`; rank 2; `z` invertible, Nakayama; Mayer–Vietoris `ℂ² → 𝒪(ℂ) → H¹ → 0`; `f⁻¹(W)` not compact | statement true, route not | R01 |

## Questions for the author

- §3.3, third Check: the step "each one-dimensional factor is biholomorphic to `Δ`" is credited to MilSVI Theorem 1.25, which classifies irreducible hermitian symmetric domains. It also needs that a bounded symmetric domain in the sense of §3.2 is one of those. Is the passage through MilSVI Theorem 1.3 and the remarks after it intended?

## Verified sound

- **Lean.** The file elaborates from the content checkout with seven warnings, all `declaration uses 'sorry'`, and nothing else. No `set_option`, no sorry'd data; the five definitions have real bodies. The twelve declared names are the twelve the README attributes to the roadmap. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) closes none of the seven theorems: no padding.
- **Headline theorems.** Kashiwara's theorem, the symbol calculus of `Ê_X`, local quantized contact transformations, the WKB algebroid: not statable, named in the module docstring with the missing carriers (no holomorphic cotangent bundle, contact structure, microdifferential sheaf or linear stack at the pins; confirmed by search). Kobayashi (three theorems), Shilov (two), conic structure, finite CW type: stated. Independence of the diffeomorphism types, the fibration theorem, the geometric genus: not statable, named with reasons.
- **Library names.** The 14 Tau Ceti names and the 21 Mathlib names of the README and the units exist at the pins (each searched in the pinned sources), among them `TauCeti.hyperbolicDist` (`artanh` of the pseudo-hyperbolic expression, metric `abs(dz)/(1 − abs(z)²)`), `TauCeti.FiniteCWType`, `TauCeti.eulerChar`, `TauCeti.manifoldLeviForm`, `Module.IsCoherent`, `TauCeti.IsCoherentRing`, `CategoryTheory.Pseudofunctor.IsStack`, `Manifold.IsSubmersion`, `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`.
- **Sources.** All 15 sampled targets were read at their locators: GS26 (Example 1.3, §3.1, Definitions 3.2–3.3, Remark 3.4, §3.2, Definition 3.6, §3.3, Definitions 3.8–3.9, 3.12–3.13, §3.6, §4.1, Remark 4.3), PS04 ((5.1), (5.3), (5.4), Definition 5.2, Lemma 5.3, Theorem 6.1, Definition 8.1, (8.3)–(8.5), Lemma 8.5, Theorem 9.1), KS12 (§1.1, Remark 1.6.9, §2.1, Example 2.1.2, (2.1.2), Proposition 2.1.3, (2.1.4)), DS07 (Definition 4.1, Remark 4.2, (4.3)), Kus24 (Definitions 1.1, 2.1, 2.2, 3.1 and the paragraphs cited), FL11 (CAP, Definitions 3.4, 5.1, 6.3), FK22 Definition 1.2, BV24 (1.1), AAF16 §1, MilSVI (p. 10, Theorem 1.25 p. 20), SX25 (2.1)–(2.2), FdBP24 §1.3, PP16 (Definitions 2.19, 2.32, 2.38, 2.41, 3.23, 3.31, Theorems 2.20, 2.40, Proposition 3.12), KLMM26 §2.2.1; and for the headlines Dem20 §1.A, CJ21 §2, Sea19 Theorems 3.1–3.2, 4.1–4.2, §6, Kim25 §2.1, KV14 §§2, 4, SY25 Theorem 0.1. No flagged-unverified locator was found. The manifest records all 26 cited works and holds no path.
- **Duplication.** By object, on main and at the open heads: no roadmap defines the Kobayashi pseudodistance (BallQuotientsAndComplexHyperbolicLattices and EntireCurvesAndGeneralTypePartIV mention it), a Shilov boundary of a function algebra (the adic Shilov points are another object; BanachAlgebras has only the Šilov idempotent theorem), Oka manifolds, sprays, microdifferential operators (SheafConvolutionOnAbelianVarieties uses them through a contract), Milnor fibrations, Grauert's analytic direct image theorem, or the resolution of analytic germs. No `Suggested.lean` declares any of the twelve names.
- Overlap check: read SymplecticContactAndFloerTopologyDictionary, BallQuotientsAndComplexHyperbolicLattices, SingularHermitianMetricsAndL2Methods, ComplexComparisonPartII, MixedHodgeModulesAndIrregularHodgeTheory, SteinFunctionAlgebras, WrappedFukayaCategoriesDictionary, RealAnalyticGeometry; complex contact manifolds: WrappedFukayaCategoriesDictionary §10.3 (cited); Oka–Weil: RealAnalyticGeometry §3.1 (cited); Cartan's theorem and the ball: BallQuotientsAndComplexHyperbolicLattices (cited); the Kashiwara–Malgrange filtration: MixedHodgeModulesAndIrregularHodgeTheory §4.2 (named in the scope); nothing else shared.
- Downstream use: BV24 Theorem 1.1 (a uniform non-autonomous basin is biholomorphic to `ℂᵏ`), 4 clauses: automorphisms of `ℂᵏ` fixing `0` → Mathlib; the bounds `A‖z‖ ≤ ‖fₙ(z)‖ ≤ B‖z‖` → §2.8; the basin → §2.7; biholomorphic to `ℂᵏ` → Mathlib. Written in 12 lines against `EuclideanSpace ℂ (Fin k)`, `Differentiable ℂ` and `Filter.Tendsto`; it elaborates and needed no hypothesis the README lacks.
- Downstream use: Kus24 Theorem 1.2 (`Y ∖ K` is Oka for `Y` Stein with the density property and `K` compact `O(Y)`-convex), 4 clauses: Stein → SteinFunctionAlgebras §0.2; density property → §2.2 with ComplexComparisonPartII §C-1.6 and §2.1; `O(Y)`-convex compact → RealAnalyticGeometry §3.1; Oka → §2.5.
- Downstream use: Kim25 (proper holomorphic maps `D_{p,q} → D_{p′,q′}` carrying Shilov boundary to Shilov boundary), 3 clauses: `D_{p,q}` → §3.2; Shilov boundary of `A(D)` → §3.5; proper holomorphic map → Mathlib.
- **Supplier additions.** Ids §C-1.6, §C0.8, §C1.10 are the next free ones and the supplier's README mentions none of them; each unit has the form of the last unit of its layer, a *Needs:* line, no record line, no gap wording. Moving Grauert's theorem from Layer C0 to Layer C1 is right: it rests on §§C1.5–C1.6.
- **Principles.** No shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm, no process residue or machine path. `metadata.toml`: `math.CV`, `core = true`.
- Filed text: 29 sections compared (the 29 filed definitions of board issue 41464, with its rules and its "Builds on" list); departures: none.
- Source independence: 21 passages compared with 12 sources, none shared beyond definitions the mathematics forces; largest share GS26, 36 of 149 locators; contents compared with GS26: independent (§§1.1–1.10 draw on its §§3.3, 1.1, 3.1, 3.5–3.6, 3.2, 3.4, 4.1 in that order, with §§1.4–1.5 from PS04 and KS12).
- Research link: the vocabulary states the main theorems of Gunningham–Safronov 2026, Kusakabe 2024, Bera–Verma 2024, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024; rests on the README's Downstream consumers and on those texts, read.
- Scope: mainstream mathematics — Duke Math. J. (GS26, Kim25, KLMM26, SX25), Ann. of Math. (Kus24, FdBP24, KV14), Invent. Math. (BV24), IMRN (PS04), Astérisque (KS12), Adv. Math. (DS07); venues read from the filed DOIs and the texts' front matter, not from publishers' pages.

## Not verifiable

- BG77, GR84 and SKK73 are recorded as uncertified and were not opened; what rests on them (the agreement of types in `ℂ²`, Chapter 10 of GR84, the preparation theorems) is cited by locator, with KV14 and SY25, which I read, naming the same places.
- EntireCurvesAndGeneralType has no README I could open (C07).
- DonaldsonThomasTheoryDictionary was read at its open head, not on main.
- Automatic checks set aside as false positives: the two citations reported as found nowhere (ComplexComparisonPartII §C0.8 and §C1.10) are the units this package adds.

## Source issues

- **Error** in GS26 at Example 4.2, p. 36: the source says the restriction of the formal WKB operators to the zero section is isomorphic to `D_X((ℏ))`; it should be a proper subalgebra, with operator orders bounded by `k + m` in degree `ℏ^k`; affects nothing.
- **Misprint** in GS26 at Proposition 4.5, p. 36: the source attributes the quantized transformation commuting with `∂_t` to PS04 Lemma 8.5; it should be PS04 Lemma 8.7, Lemma 8.5 being the centre of the WKB algebra; affects nothing.
- **Misprint** in SX25 at (2.1), p. 3: the source says the Levi form equals minus `∂ρ` of the bracket; it should be plus, as `d∂ρ = −∂∂̄ρ`; affects nothing.
- **Misprint** in Dem20 at (1.1′), §1.A: the source sums the Poincaré distances from index 1 for a chain indexed from 0; it should sum from 0; affects nothing.

## For the human reviewers

- Shilov's theorem, a headline, is cited from CJ21 §2, an arXiv text that recalls it with a reference to Shilov's original; the README cites no refereed text for it.
- Journal data of the sources were not checked on publishers' pages.
- MilSVI (author's notes) and PP16 (lecture notes) carry definitions of §§3.2–3.3 and 4.6; both read from the author's page and the manifest's record.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "81ac4d55fc358870f0cb16cb6b1b6a56c533047e", "job": "REV-PKG-SeveralComplexVariablesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
