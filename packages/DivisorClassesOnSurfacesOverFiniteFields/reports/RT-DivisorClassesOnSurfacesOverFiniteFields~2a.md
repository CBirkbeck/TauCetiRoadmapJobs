<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42846#issuecomment-7961369464 -->
Red team round 2 pass a (claude) of a809a76

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (OAI26TCD: Definitions 2.1–2.6, Example 2.4, Theorem 2.7, Definition 2.18 and Theorem 2.20, Lemma 3.1 and Theorem 3.11, Theorem 5.1, §12.4, Lemma 13.1, Proposition 13.2 with its proof, Corollary 14.1, Theorems 1.1 and 1.2; MOR19: Theorem 1.4 with its proof, Corollary 1.5 with the start of its proof; GS20: §2 and Proposition 4.2 with its proof); no sentence shared; one Check is a source's example with the numbers changed (C04); §§7.3, 8.4 and 8.5 keep the clauses of Theorems 2.7, 3.11 and 5.1 in order, as the filed text has them; largest share OAI26TCD, 27 of 132 mentions of a source key; contents compared with OAI26TCD (Parts I–III, §§1–14): independent, Layers 1–5 (its §§13–14) stand before the joints (its §§2–12), and the order 7 → 8 → 9 is forced by the needs of §§8.2, 8.4, 8.5 and 9.1.

**Research link:** Layers 1–5 derive from the surface statement the results of Tate (1966), Milne (1975, 1986, 1988), Kato–Trihan (2003), Morrow (2019), Ambrosi (2018), Kahn (2023) and Geisser–Suzuki (2020); Layers 6–10 state the deduction and the statement files of OpenAI (2026). Rests on the README's References and on OAI26TCD, MOR19 and GS20 opened at their locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for Layers 6–10, carried by the unrefereed openai/math manuscript and statement files. Field: arithmetic geometry. Layers 1–5 rest on refereed sources (Séminaire Bourbaki 1966 and Compositio 1988 read on Numdam; others as the README gives them). No cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every finding and small correction of round 1 is repaired at this head, and no
repair introduced an error. Four small corrections and two format notes, none blocking. Read in full: the
README (2280 lines, 42 numbered sections in 10 layers), `Suggested.lean` (86 lines, no declaration), the two
units under `additions/` with `additions.json`, and the filed text (14 sections).

Source independence: 14 passages compared with 3 sources (OAI26TCD: Definitions 2.1–2.6, Example 2.4, Theorem 2.7, Definition 2.18 and Theorem 2.20, Lemma 3.1 and Theorem 3.11, Theorem 5.1, §12.4, Lemma 13.1, Proposition 13.2 with its proof, Corollary 14.1, Theorems 1.1 and 1.2; MOR19: Theorem 1.4 with its proof, Corollary 1.5 with the start of its proof; GS20: §2 and Proposition 4.2 with its proof); no sentence shared; one Check is a source's example with the numbers changed (C04); §§7.3, 8.4 and 8.5 keep the clauses of Theorems 2.7, 3.11 and 5.1 in order, as the filed text has them; largest share OAI26TCD, 27 of 132 mentions of a source key; contents compared with OAI26TCD (Parts I–III, §§1–14): independent, Layers 1–5 (its §§13–14) stand before the joints (its §§2–12), and the order 7 → 8 → 9 is forced by the needs of §§8.2, 8.4, 8.5 and 9.1.

Research link: Layers 1–5 derive from the surface statement the results of Tate (1966), Milne (1975, 1986, 1988), Kato–Trihan (2003), Morrow (2019), Ambrosi (2018), Kahn (2023) and Geisser–Suzuki (2020); Layers 6–10 state the deduction and the statement files of OpenAI (2026). Rests on the README's References and on OAI26TCD, MOR19 and GS20 opened at their locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for Layers 6–10, carried by the unrefereed openai/math manuscript and statement files. Field: arithmetic geometry. Layers 1–5 rest on refereed sources (Séminaire Bourbaki 1966 and Compositio 1988 read on Numdam; others as the README gives them). No cited author is the pull request's author.

## The findings of round 1 at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): §3.3 (c) for a root of unity outside `ℚ_ℓ` | repaired | §3.3 (c), lines 556–562: "the generalized eigenspace `W_n` of `Frobⁿ` on `HQ(X)` for the eigenvalue `1` is the `Frobⁿ`-fixed subspace, it is the `ℚ_ℓ`-span of the classes of line bundles on `X_(k_n)`, and Frob acts semisimply on it", then the consequence over `ℚ_ℓ(ζ)`. Recomputed on the new Check (lines 621–632): `T³ − 1`, `T² + T + 1` irreducible modulo `2`, `F(h₁ + ω²h₂ + ωh₃) = ωh₁ + h₂ + ω²h₃ = ω·(h₁ + ω²h₂ + ωh₃)`, `W_3 = ℚ_2³`. The route (lines 587–596) proves what is stated: `F` satisfies `Tⁿ − 1` on `W_n`, separable in characteristic `0`. |
| pass b, F01 (P2): §10.2 (b) left out the passage from module sheaves to abelian sheaves | repaired | §10.2 (b), lines 1591–1598: "two comparisons at each finite level", the first by "EtaleCohomologyFoundations §F.1, its finite-coefficient cohomology", the second by SchemeAndStackFoundations §2.26. §F.1 is on the needs line of §10.2 (line 1609), in the Dependencies of Layer 10 and in the supplier contracts; its paragraph "Finite-coefficient cohomology and coherent actions" says "Identify the underlying abelian `D⁺` cohomology and pullback with SchemeAndStackFoundations §2.1". |
| pass b, F02 (P2): the route of the unit §E.8 followed the manuscript's proof sentence by sentence | repaired | `additions/abelian-variety-in-jacobian.md`: the route is arranged under four labels, proves the surjectivity of `φ_L` from E.3 instead of the manuscript's argument with the projective linear group, and gives the Koszul degrees `H^(a+j−1)(K_j)`. Set beside OAI26TCD lines 3100–3116: the longest shared run is seven words ("one geometric point and zero tangent space"), which the mathematics forces. Recomputed: `a + j − 1 ≤ g − 1 < g` for `a ≤ 1`, `1 ≤ j ≤ g − 1`. |
| pass a, C01 | repaired | line 1844: "Prove (a) and (c). (b), the second joint of the formal route, is a named input: no statement here asserts it"; the scope sentence (line 2021) names "the joint §10.7 (b)" only, and the Summary excepts the first joint. |
| pass a, C02 | repaired | lines 1140–1142 name SpectralPointsOfPlacedTensors §1.2 for `E_xy(2)`; it is on the needs line of §6.1 (line 1149). |
| pass a, C03 and pass b, N01 | stands, nothing to repair | N02 below. |
| pass a, N01; N02 | repaired | line 1638; lines 857–859 cite DeligneWeightsAndPurity §0.10 (ii), whose heading is "The characteristic power series `det(1 − tF)` and traces of powers". |
| pass b, C01; C02 | repaired | lines 305–307 (finiteness over `k̄`, carried to `Y` by Hochschild–Serre); lines 822–825 with SchemeAndStackFoundations §0.13 on the needs line of §4.2. |
| pass b, N02 | repaired in the four places named; two further places of the same kind are N01 below. |
| pass b, N03 | repaired | the unit §2.26 writes `CategoryTheory.Sheaf.H.pullback`; the declaration is in Tau Ceti's `CategoryTheory/Sites/SheafCohomology/Pullback.lean`, namespace `CategoryTheory.Sheaf.H`. |

## C01 — Two routes use a theorem that a supplier section states and their needs lines do not list

A reader who follows the needs lines does not find what two steps rest on. In §5.1 (a) (line 968) "Stein
factorization gives connected geometric fibres": this is SchemeAndStackFoundations §4.9 (the theorem on
formal functions and Stein factorisation), which the needs line of §5.1 (line 976) does not list. In
§5.3 (line 1024) the independence of `vol` from `ω` uses "the product formula" for `K`, which
HeightsRationalPointsAndObstructions §0.9 (generalized global fields) proves and the needs line of §5.3
(line 1075) does not list. Add the two sections to those needs lines, to the Dependencies of Layer 5 and
to the two supplier entries. Both roadmaps are suppliers already, so no new edge of the merge order
arises.

## C02 — "J6 at `p`" leaves the prime `ℓ` free, and §9.1 (a) uses it at the prime that J7 produces

Layer 7 opens with "Fix primes `p` and `ℓ ≠ p`" (line 1269) and §7.3 then defines "the joint statement J6
at `p`" (line 1316) with `n = ℓ^t` inside it. §9.1 (a) assumes "J6 … at `p`" and applies it to the letters
that J7 gives for an odd prime `ℓ` of its own choosing (line 1469). Read with one fixed `ℓ`, the hypothesis
would not cover that prime, and the deduction would not go through; read for every `ℓ`, it does, and that is
how OAI26TCD states Theorem 2.7 (its `ℓ` is any prime other than `p`, fixed before Definition 2.2). Write in
§7.3 "J6 at `p` says, for every prime `ℓ ≠ p`: …". J8 (§8.5) already quantifies over its data.

## C03 — In the unit §E.8, Bertini's theorem is applied to members through `0`, where the cited section gives smoothness away from `0` only

The route says that the intersection of `g − 1` general members of `|H|` through `0` is "a smooth curve by
Bertini's theorem over the infinite field `k` (SchemeAndStackFoundations §4.13)"
(`additions/abelian-variety-in-jacobian.md`, lines 10–11). The system of members through `0` has the base
point `0`, and `bertini_smoothness` of §4.13 is for a linear system whose morphism is an immersion: it
applies on `A^∨ ∖ {0}`, where, for `H` a high enough multiple, the sections vanishing at `0` still separate
points and tangent vectors. At `0` smoothness is a separate, open and nonempty condition: `g − 1` general
sections vanishing at `0` have linearly independent differentials there, because those sections span the
cotangent space at `0`. One clause saying so closes the step. For `g = 2` on `E₁ × E₂` this is one section
through `0` with nonzero differential at `0`, which exists as soon as `H` separates tangent vectors at `0`.

## C04 — The first Check of §7.1 is Example 2.4 of the manuscript with the numbers divided by eight

The Check (lines 1291–1292) takes `π_j = diag(I_j, 0)` on `κ^16`, replaces `diag(π₅, π₆)` by `I₂ ⊗ π₈` and
finds the cost `(3 + 2)/32`. OAI26TCD, Example 2.4, p. 8 (OAI26TCD lines 397–403), takes the same `π_j` on a
space of dimension 128, replaces the blocks 37 and 38 by two copies of the block 40 and finds rank
`3 + 2 = 5`: the same notation, the same construction and the same two differences. An example is a
source's choice, not a fact. Either give the locator ("after OAI26TCD, Example 2.4") or use an instance
of the roadmap's own, for example: on `κ^8`, replacing `diag(π₃, π₇)` on `κ^16` by `I₂ ⊗ π₅` costs rank
distance `(2 + 2)/16 = 1/4` (ranks of `π₅ − π₃` and `π₇ − π₅`), and replacing it by `I₂ ⊗ π₃` costs
`(0 + 4)/16`, the same, as does every block `π_j` with `3 ≤ j ≤ 7`.

## N01 — In "Scope and ownership", bare section numbers of another roadmap coincide with sections of this one

Lines 1970–1974 write "§7.2 does not define", "§7.2's domain" and "through §7.2" for
MotivesAndAlgebraicCycles §7.2, while this roadmap has a §7.2 of its own (rank tests); line 2002 writes
"(§§1.1–1.3)" for SpectralPointsOfPlacedTensors §§1.1–1.3, while §§1.1–1.3 here are the Kummer classes.
Write the roadmap's name each time, as round 1 asked in four other sentences.

## N02 — Seven texts add a unit numbered 2.26 to SchemeAndStackFoundations

Three open pull requests (TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and its Part II) and
four board packages, this one included, each add a §2.26 there with a different subject. The second to
merge renumbers its addition and its citations (here lines 1597, 1918, 2018 and 2115, and `additions.json`).

## The pass: statements and computed values

`Suggested.lean` declares nothing (eight imports, one module docstring, an empty namespace), so the table
of its declarations has no row; the claims of its docstring about the pins are in the last row.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Frobenius | `H²(ℙ¹_k̄, ℤ/n) = H²(μ_n) ⊗ μ_n^(−1)` under `(id × Spec g)^*` | `c₁(O(1))` fixed; a section `ζ` of `μ_n` pulls back to `g(ζ)`; so `g` acts by `χ(g)^(−1)`, which is `q` for the inverse of `x ↦ x^q` | geometric Frobenius acts by `q` on untwisted `H²`, by `1` on `H²(1)`, as the Check of §1.1 says | none |
| §1.1–§1.4 | `ℙ¹`; `Spec k′`; `ℙ¹_(𝔽_(q²))` over `𝔽_q`; a curve with points of degrees 2 and 3; Enriques, `ℓ = 2` | `ℤ_ℓ`; `0`; `ℚ_ℓ²` with the swap, fixed line `(1, 1) = cl O(1)`, norm of a class `y` fixed by Frob is `[k″:k]·y`; degree `3 − 2 = 1`; torsion `ℤ/2 = cl(ω_X)` | hold | none |
| §2.1 (b) | `ℙ²`; `ℙ¹ × ℙ¹`; `E × E` ordinary; `ℙ²_(𝔽_(q²))` over `𝔽_q`; `(F − 1)²u = 0` | `1 − qT`; `(1 − qT)²`; eigenvalues `q` four times, `α²`, `ᾱ²`, and `α² = q = αᾱ` would force `α = ᾱ`; factor `1 − q^(2−2s)`, simple zero of the denominator at `s = 1`, `ρ = 1`; `⟨(F − 1)u, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0` | holds in both directions; `P_2(Y/𝔽_q, T) = P_2(Y/k′, T^f)` keeps the multiplicity | none |
| §2.2 | `ℙ²`; `Spec 𝔽_q`; the limit of `0 → Br/ℓⁿ → H³(μ_(ℓⁿ)) → H³(𝔾_m)[ℓⁿ] → 0` | `0`; `0`; torsion of `H³(Y, ℤ_ℓ(1))` is `Br{ℓ}` once that is finite; at `p`, rank `ρ` on both ends forces `T_p = 0` | holds | none |
| §2.3 | `ℙ²`; `E × E′`, traces `a ≠ b` | `1 = 1`; `Res = ∏_i g(α_i) = (a − b)²·α₁α₂ = q(a − b)²` with `g(α_i) = (a − b)α_i`; `∏(q − α_iβ_j) = q²·Res`; left side `(a − b)²/q`; `α = 0 − 1 + 2 = 1`; `#Br = (a − b)²`. The hypothesis holds by §2.1 (b): `α_iβ_j = q` iff `β_j = ᾱ_i`, impossible for `a ≠ b`, so the multiplicity of `q` is `2 = ρ` | holds; exponent of `q` in the denominator | none |
| §2.4 | `ℙ¹`; `Spec k`; `Spec k ⊔ Spec k`, `n = 1` | `F h = p h`; `k^×/(k^×)^(pⁿ) = 0`; `H¹ = (ℤ/p)²`, pairing `a₁b₁ + a₂b₂` | holds | none |
| §3.1 | `d = 3`: `μ(S) ≤ μ(X)` against injectivity | equality of the two generalized eigenspaces; divisor classes of `S` have `F = p`, so lie in it and lift | holds; the smooth ample section of a geometrically connected threefold is geometrically connected, as §2.4 (d) needs | none |
| §3.2 | `[x : y] ↦ [x² : y²]`, `ℓ = 2` | trace ∘ pullback `= 2` on `ℤ_2` | holds with `ℚ_ℓ` only, as stated | none |
| §3.3 (b) | `𝔾_m`; the chain `E → HZ^Γ` with finite kernel `K` | `E = ℤ_ℓ`, `P = 0`; `E/(P + K) ≅ HZ^Γ/M` torsion, `E/P` torsion-free, so `E = P` | holds for smooth proper | none |
| §3.3 (c) | quadric with swapped rulings; restriction of scalars from `𝔽_(q³)`, `ℓ = 2`; a Jordan block at `ζ` | `±1`, `(1, ±1)`; `ω`-eigenvector `h₁ + ω²h₂ + ωh₃`; excluded by `Fⁿ = 1` on `W_n` | holds | none (repaired) |
| §3.4 | `e = 2`; `ℙ³`; `ℙ² ⊔ ℙ¹` | `η⁰ = id`; `H⁴(2) = ℚ_ℓ·[line]`; one-cycles give `ℚ_ℓ ⊕ 0` | holds; pure dimension needed | none |
| §3.5 | conics `x² + y² − 2z²`, `x² + 2y² − 3z²` over `𝔽₅`; cyclic cover: a prime divisor `D̃` with ramification `e`, residue degree `f`; theta divisor, genus 3 | points `(±1, ±1, 1)`: `1 + 1 − 2 = 0`, `1 + 2 − 3 = 0`, four points, Bézout `4`; `φ^*φ_*D̃ = ef·Σ D̃′ = Σ_g g^*D̃`; `h⁰(Θ) = 1`, `n = 3` or `4` | holds | none |
| §4.2–§4.5 | `A = 0`; `E₀ ⊗ 𝔽_q(t)`; `q = 2`, trace `1` | `Ш = 0`, `L = 1`; `(1 − α/q)(1 − ᾱ/q) = (q + 1 − a)/q = N₀/q`, `L(A, 1) = q/N₀²`; `1/2`; formula `q/N₀² = #Ш·q/N₀²` | holds; `q^χ`, not `q^(−χ)`; agrees with GS20, Propositions 4.3, 4.4 and Corollary 4.5 as read | none |
| §5.1–§5.2 | `E₀ × ℙ¹`; `g = 1`; the kernel of `H¹(K, A) → H¹(K, J)` | `Br = 0`; `Γ = A^∨`; a quotient of `(J/A)(K)`, finitely generated and torsion | holds | C01 |
| §5.3 | `O`, `O(−2∞)` on `ℙ¹`; `U = ℙ¹`, `𝔸¹`, `𝔾_m`; `tω₀`; good reduction | `q^(−1)` twice (`q^(−1)·1`, `q·q^(−2)`); `vol = q`, `N₀`, `N₀²/q`; `qN₀` against `N₀` (`4` against `2`); `q^g·∏(1 − α_i/q) = ∏(ᾱ_i − 1) = #A(κ)` | holds; `P_v(q_v^(−1)) ≠ 0` since the roots have absolute value `1` or `q_v^(1/2)` | C01 |
| §6.1–§6.3 | two points; three points; unit square; `m = 0`; `w_aa`; `π = 0` | `a = ‖x − y‖`; `a, a, 0`; `V₁ = 2`, `Φ = √2`, `2^(√2/2) ≈ 1.633`; packet `(1, z)`; `π(1) = 2π(1) = 0`; fails the wire law only | hold; (i) and (ii) read against ArithmeticTensorPricesPartII §8.4 at its head | none |
| §7.1–§7.3 | `diag(π₅, π₆)`; `π_j ⊗ π_k`; `n = 27` | `5/32`; `jk/256`; 24 charged values | hold; agree with Definitions 2.1–2.6 and Theorem 2.7 | C02, C04 |
| §8.1–§8.5 | `1 + xE₂₁ + xyE₁₂`; `H² = 2H₁·H₂`; `ker(a ↦ aβ_t)` | `u₁₁` invisible on the reduced branches; `2`; order `n/ord(β_t) ≤ 1/c` | agree with Theorems 3.11 and 5.1 | none |
| §9.1 | `q = 4`, `A = C = 1`; `t = 1, 2, 3` | `R < q·t^13`, `qAR < q²A·t^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2C·t^(−11) ≤ t^(−10)` for `t ≥ 2C`; `s = 1, 4, 16`; `d² = t^28` letters, `P ≍ t^54`: polynomial in `t` | holds, read with J6 for every `ℓ` | C02 |
| §10.1–§10.3 | `O(1)` on `ℙ¹`; `Proj` over the empty set of variables; empty `X` | `g_(∞η) = x₀/x₁`, order `1` at `∞`, degree `log q`; the empty scheme; `0 = 0` | hold; direction consistent with `e_j = g_ij·e_i` of §10.2 (b) | none |
| §10.4–§10.5 | `A = Spec K`; `(num, den) = (0, 1)`; a model of `(A × D, L)` | all data trivial, formula `1`; excluded by `L(s) ≠ 0`; with `L = M₁ ⊗ M₂^(−1)`, `M_i` very ample, the closure in `ℙ^a_X × ℙ^b_X` carries `O(1, −1)`; `P_v(t) = P_v(A, t/q_v)`, Euler product `∏ P_v(A, q_v^(−s))^(−1)` | hold; `L` read as `0` at the zeros of `den` is still meromorphic | none |
| §10.6 | `X` smooth, `a = O_X`; a curve | `I = O_X`, `Y = X`, empty family of equations with product `1`; normalisation | holds | none |
| §10.7–§10.8 | `A = Spec K`; the dual: classes trivial on `{0} × T` | `Ш = 0`; such classes are `Pic_(A/K)(T)`, so `f` is unique | no clause false | none |
| unit §E.8 | `g = 1`; `g = 2`, `M = O`, `j = 1`; `E₁ × E₂` | `Γ = A^∨`; `H⁰(O(−H)) = H¹(O(−H)) = 0`; `h⁰ ≥ 5`, `Γ² ≥ 10`, genus `≥ 6` | statement and Checks hold | C03 |
| unit §2.26 | degree `0`; a separably closed field | lifts of global sections; `0` in positive degrees on both sides | holds; not stated in SchemeAndStackFoundations (§2.9a and §2.10 define lifts, no comparison of cohomology) | none |
| `Suggested.lean`, docstring | each name and each "lacks" | the eight imported modules exist; `muEtale`, `GmEtale`, `kummerSequence`, `Pseudofunctor.IsGerbe`, `decompositionSubgroup`, `inertiaSubgroup`, `CoordTensor`, `asymptoticSpectrum` found; no local surjectivity of the power map in `Sites/Etale/MultiplicativeGroup.lean`, no dual in `AlgebraicGeometry/AbelianVariety`, no geometric price | no statable headline is missing; nothing is padding | none |

## Supplier citations

Every heading was located this round in the cited roadmap, on main or at the head of its open pull
request. Where the note describes a statement, that statement was read this round; where it gives the
heading, the heading was read against the use, and the body as the two passes of round 1 record it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EtaleCohomologyFoundations §0.9 | yes, on main | yes | heading "0.9 Algebraic cycle classes and the projective bundle formula" |
| 1.1 | EtaleCohomologyFoundations §F.3 | yes, on main | yes | heading "F.3 Finiteness, Artin vanishing and generic acyclicity" |
| 1.1 | EtaleCohomologyFoundations §F.4.2 | yes, on main | yes | heading "F.4.2 Classical realization and finite-level cohomology limits" |
| 1.1 | EtaleCohomologyFoundations §F.4.4 | yes, on main | yes | heading "F.4.4 Integral finiteness, perfectness and derived reduction" |
| 1.1 | EtaleCohomologyFoundations §F.4.5 | yes, on main | yes | heading "F.4.5 Rational realization and finite-dimensional cohomology" |
| 1.1 | EtaleCohomologyFoundations §F.4.6 | yes, on main | yes | heading "F.4.6 Continuous actions and finite-level operation comparison" |
| 1.1 | SchemeAndStackFoundations §3.4 | yes, on main | yes | heading "3.4 Picard groups: divisor classes, excision, Picard groupoids" |
| 1.2 | MotivesAndAlgebraicCycles §2.4 | yes, on main | yes | heading "2.4 Künneth components and cycle maps from Chern classes" |
| 1.2 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | heading "2.7 Étale realization and all-degree comparison" |
| 1.2 | MotivesAndAlgebraicCycles §7.2 | yes, on main | yes | the target "rational divisor Tate implies integral divisor Tate" over a finite field read |
| 1.2 | SchemeAndStackFoundations §3.4 | yes, on main | yes | heading "3.4 Picard groups: divisor classes, excision, Picard groupoids" |
| 1.2 | SchemeAndStackFoundations §5.1 | yes, on main | yes | heading "5.1 Rational equivalence, Chow groups and the divisor class comparison" |
| 1.2 | PurityForFlatCohomology §7.4 | yes, on main | yes | heading "7.4 Regular local rings are factorial" |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes, on main | yes | heading "F.3 Finiteness, Artin vanishing and generic acyclicity" |
| 1.2 | EtaleCohomologyFoundations §F.4.2 | yes, on main | yes | heading "F.4.2 Classical realization and finite-level cohomology limits" |
| 1.2 | EtaleCohomologyFoundations §F.4.4 | yes, on main | yes | heading "F.4.4 Integral finiteness, perfectness and derived reduction" |
| 1.2 | EtaleCohomologyFoundations §F.4.6 | yes, on main | yes | heading "F.4.6 Continuous actions and finite-level operation comparison" |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes, on main | yes | the target "rational divisor Tate implies integral divisor Tate" over a finite field read |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes, on main | yes | heading "0.11 Algebraic smooth trace and curve duality" |
| 1.4 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | heading "2.7 Étale realization and all-degree comparison" |
| 1.4 | FunctionFieldArithmetic §0.2 | yes, on main | yes | `exists_divisor_degree_eq_one` read; needs `k` integrally closed in `F`, as the Conventions have |
| 2.1 | MotivesAndAlgebraicCycles §2.2 | yes, on main | yes | heading "2.2 Classical Weil cohomology" |
| 2.1 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | heading "2.7 Étale realization and all-degree comparison" |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes, on main | yes | heading "1.2 Numerical Néron–Severi theorem for proper schemes over a field" |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, on main | yes | (b) read |
| 2.1 | WeilConjectures §1.4 | yes, on main | yes | heading "1.4 The cohomological determinant comparison" |
| 2.1 | WeilConjectures §3.2 | yes, on main | yes | heading "3.2 The projective Weil factors" |
| 2.2 | SchemeAndStackFoundations §2.11 | yes, on main | yes | heading "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward" |
| 2.2 | SchemeAndStackFoundations §2.15 | yes, on main | yes | heading "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre" |
| 2.2 | SchemeAndStackFoundations §2.22 | yes, on main | yes | heading "2.22 Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme" |
| 2.2 | EtaleCohomologyFoundations §F.3 | yes, on main | yes | heading "F.3 Finiteness, Artin vanishing and generic acyclicity" |
| 2.3 | MotivesAndAlgebraicCycles §0.4 | yes, on main | yes | heading "0.4 Algebraic equivalence over the ground field" |
| 2.3 | SchemeAndStackFoundations §2.11 | yes, on main | yes | heading "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward" |
| 2.3 | SchemeAndStackFoundations §5.10 | yes, on main | yes | heading "5.10 Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equivalence, H" |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes | heading "RG2.3.7 Lang's theorem and lifting" |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, on main | yes | (b) read |
| 2.3 | WeilConjectures §3.2 | yes, on main | yes | heading "3.2 The projective Weil factors" |
| 2.4 | CrystallineCohomology §CR.4.7 | yes, on main | yes | heading "CR.4.7 The crystalline comparison, Frobenius, slopes and the Nygaard filtration" |
| 2.4 | CrystallineCohomology §CR.4.8 | yes, on main | yes | heading "CR.4.8 Logarithmic Hodge–Witt sheaves" |
| 2.4 | SchemeAndStackFoundations §2.10 | yes, on main | yes | heading "2.10 Comparison morphisms between the topologies of a scheme" |
| 2.4 | SchemeAndStackFoundations §2.11 | yes, on main | yes | heading "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward" |
| 2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, on main | yes | heading "RD.7.7 Crystalline, rigid and `ℓ`-adic Weil factors agree for smooth projective variet" |
| 2.4 | MotivesAndAlgebraicCycles §2.9 | yes, on main | yes | heading "2.9 Crystalline realization" |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.4 | yes, on main | yes | heading "3.4 Existence of Lefschetz pencils" |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.5 | yes, on main | yes | heading "3.5 Characteristic two, low dimension and finite fields" |
| 3.1 | LefschetzPencilsAndVanishingCycles §5.11 | yes, on main | yes | gcd lemma read; nondegeneracy of the vanishing part is its hypothesis |
| 3.1 | DeligneWeightsAndPurity §9.12 | yes, on main | yes | heading "9.12. Invariant and vanishing cohomology of a hyperplane section are orthogonal comple" |
| 3.1 | EtaleCohomologyFoundations §F.7 | yes, on main | yes | heading "F.7 Projective bundles, blow-ups and weak Lefschetz" |
| 3.1 | CrystallineCohomology §CR.3.5 | yes, on main | yes | heading "CR.3.5 Computations and tests" |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, on main | yes | heading "RD.7.7 Crystalline, rigid and `ℓ`-adic Weil factors agree for smooth projective variet" |
| 3.1 | MotivesAndAlgebraicCycles §2.9 | yes, on main | yes | heading "2.9 Crystalline realization" |
| 3.2 | MotivesAndAlgebraicCycles §7.2 | yes, on main | yes | the target "rational divisor Tate implies integral divisor Tate" over a finite field read |
| 3.2 | SchemeAndStackFoundations §0.9 | yes, on main | yes | heading "0.9 Limits of schemes, Noetherian approximation and spreading out" |
| 3.2 | SchemeAndStackFoundations §3.5 | yes, on main | yes | heading "3.5 Norms of invertible sheaves" |
| 3.2 | SchemeAndStackFoundations §4.12 | yes, on main | yes | heading "4.12 Generic flatness, flattening, domination and Chow's lemma" |
| 3.2 | SchemeAndStackFoundations §4.13 | yes, on main | yes | heading "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" |
| 3.2 | SchemeAndStackFoundations §4.16 | yes, on main | yes | heading "4.16 Alterations" |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, on main | yes | heading "4.19 de Jong's alteration theorem over a field" |
| 3.2 | EtaleCohomologyFoundations §0.8 | yes, on main | yes | heading "0.8 Algebraic proper supports and finite traces" |
| 3.2 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | heading "F.0.4 Étale topological invariance" |
| 3.2 | EtaleCohomologyFoundations §F.6 | yes, on main | yes | heading "F.6 Smooth purity, Gysin maps and cycle classes" |
| 3.2 | EtaleCohomologyFoundations §G.2 | yes, on main | yes | heading "G.2 Nagata compactification over a qcqs base" |
| 3.2 | DeligneWeightsAndPurity §7.12 | yes, on main | yes | heading "7.12. Weight bounds for `H^i_c` and `H^i` over a finite field, and purity of the image" |
| 3.2 | DeligneWeightsAndPurity §8.3 | yes, on main | yes | heading "8.3. Generic mixedness of `R^i f_*` over a base of finite type over `ℤ[1/ℓ]`" |
| 3.2 | DeligneWeightsAndPurity §9.6 | yes, on main | yes | heading "9.6. The hard Lefschetz theorem" |
| 3.3 | EtaleCohomologyFoundations §0.9 | yes, on main | yes | heading "0.9 Algebraic cycle classes and the projective bundle formula" |
| 3.3 | EtaleCohomologyFoundations §F.4.2 | yes, on main | yes | heading "F.4.2 Classical realization and finite-level cohomology limits" |
| 3.3 | EtaleCohomologyFoundations §F.4.4 | yes, on main | yes | heading "F.4.4 Integral finiteness, perfectness and derived reduction" |
| 3.3 | EtaleCohomologyFoundations §F.4.6 | yes, on main | yes | heading "F.4.6 Continuous actions and finite-level operation comparison" |
| 3.3 | SchemeAndStackFoundations §2.11 | yes, on main | yes | heading "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward" |
| 3.3 | SchemeAndStackFoundations §2.15 | yes, on main | yes | heading "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre" |
| 3.3 | DeligneWeightsAndPurity §7.15 | yes, on main | yes | (ii) read |
| 3.4 | DeligneWeightsAndPurity §9.6 | yes, on main | yes | heading "9.6. The hard Lefschetz theorem" |
| 3.4 | EtaleCohomologyFoundations §F.0.4 | yes, on main | yes | heading "F.0.4 Étale topological invariance" |
| 3.4 | MotivesAndAlgebraicCycles §2.7 | yes, on main | yes | heading "2.7 Étale realization and all-degree comparison" |
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes, on main | yes | heading "2.9 Crystalline realization" |
| 3.5 | CrystallineCohomology §CR.3.2 | yes, on main | yes | heading "CR.3.2 Base change and perfectness" |
| 3.5 | CrystallineCohomology §CR.3.3 | yes, on main | yes | heading "CR.3.3 Products, Chern classes and the Leray spectral sequence" |
| 3.5 | CrystallineCohomology §CR.3.4 | yes, on main | yes | heading "CR.3.4 Frobenius" |
| 3.5 | EtaleCohomologyFoundations §F.7 | yes, on main | yes | heading "F.7 Projective bundles, blow-ups and weak Lefschetz" |
| 3.5 | SchemeAndStackFoundations §0.12 | yes, on main | yes | heading "0.12 Étale neighbourhoods and the henselization of a pair" |
| 3.5 | SchemeAndStackFoundations §0.14 | yes, on main | yes | heading "0.14 Henselian pairs: characterisations, permanence, finite étale algebras, Elkik" |
| 3.5 | SchemeAndStackFoundations §0.15 | yes, on main | yes | heading "0.15 Néron–Popescu desingularization" |
| 3.5 | SchemeAndStackFoundations §3.5 | yes, on main | yes | heading "3.5 Norms of invertible sheaves" |
| 3.5 | SchemeAndStackFoundations §4.13 | yes, on main | yes | heading "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" |
| 3.5 | SchemeAndStackFoundations §4.19 | yes, on main | yes | heading "4.19 de Jong's alteration theorem over a field" |
| 3.5 | SchemeAndStackFoundations §5.1 | yes, on main | yes | heading "5.1 Rational equivalence, Chow groups and the divisor class comparison" |
| 3.5 | SchemeAndStackFoundations §5.7 | yes, on main | yes | `chow_blowup_formula` located inside the section |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a | yes, on main | yes | read: `AbelianVariety.Points A L` for an abelian variety over an arbitrary field and a field extension `L/K`, functorial in `L` and in homomorphisms |
| 4.1 | JacobianChallenge §E.3 | yes, on main | yes | read: the dual abelian variety from the rigidified Picard functor, for every abelian variety over a field, with its Poincaré bundle |
| 4.1 | JacobianChallenge §E.4 | yes, on main | yes | read: `f^∨`, base change `(A^∨)_K ≅ (A_K)^∨` for all field extensions, biduality |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, on main | yes | heading "1.1 The Néron mapping property" |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | read: `SpreadAbelian` and `DedekindGluing` over a connected Dedekind base, which the curve `B` is |
| 4.2 | SchemeAndStackFoundations §0.13 | yes, on main | yes | *henselization_recognition* located |
| 4.2 | SchemeAndStackFoundations §0.14 | yes, on main | yes | heading "0.14 Henselian pairs: characterisations, permanence, finite étale algebras, Elkik" |
| 4.2 | SchemeAndStackFoundations §0.15 | yes, on main | yes | heading "0.15 Néron–Popescu desingularization" |
| 4.2 | SchemeAndStackFoundations §0.31 | yes, on main | yes | read: *IsGRing.henselization_adicCompletion*, `R` of finite type over `ℤ` |
| 4.2 | SchemeAndStackFoundations §2.10 | yes, on main | yes | heading "2.10 Comparison morphisms between the topologies of a scheme" |
| 4.2 | SchemeAndStackFoundations §2.15 | yes, on main | yes | heading "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre" |
| 4.3 | ArithmeticGaloisRepresentations §6.3 | yes, on main | yes | heading "6.3 The Tate curve and local Euler factors" |
| 4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes, on main | yes | heading "5.6 The local Euler polynomial at bad places" |
| 4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, on main | yes | heading "IG.0.T3 Rational constructible trace formula for all powers" |
| 4.3 | DeligneWeightsAndPurity §0.10 | yes, on main | yes | heading "0.10. The characteristic power series `det(1 − tF)` and traces of powers" |
| 4.3 | EtaleCohomologyFoundations §F.4.5 | yes, on main | yes | heading "F.4.5 Rational realization and finite-dimensional cohomology" |
| 4.4 | HeightsRationalPointsAndObstructions §0.10 | yes, on main | yes | heading "0.10 Polarized function fields" |
| 4.4 | HeightsRationalPointsAndObstructions §0.19 | yes, on main | yes | heading "0.19 Néron–Tate heights" |
| 4.4 | HeightsRationalPointsAndObstructions §0.21 | yes, on main | yes | heading "0.21 The symmetric bilinear form" |
| 4.4 | HeightsRationalPointsAndObstructions §1.10 | yes, on main | yes | heading "1.10 Lang–Néron" |
| 4.4 | HeightsRationalPointsAndObstructions §1.11 | yes, on main | yes | read: positive definite on the trace quotient |
| 4.4 | JacobianChallenge §E.3 | yes, on main | yes | read: translation-invariant ⇔ algebraically trivial; `dim A^∨ = dim A` |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | heading "1.9 Spreading out and the Dedekind local-to-global construction" |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, on main | yes | heading "1.11 The invariant-differential lattice" |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes | heading "2.2 The component group" |
| 4.5 | SchemeAndStackFoundations §2.6 | yes, on main | yes | heading "2.6 Quasi-coherent cohomology" |
| 5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | yes, on main | yes | heading "0.11 Universal resolvability of quasi-excellent surfaces" |
| 5.1 | JacobianChallenge §D.8 | yes, on main | yes | heading "D.8 The Jacobian over any field" |
| 5.1 | SchemeAndStackFoundations §2.1 | yes, on main | yes | heading "2.1 Pullback and higher direct images on sites" |
| 5.1 | SchemeAndStackFoundations §2.2 | yes, on main | yes | heading "2.2 Leray and Čech spectral sequences" |
| 5.1 | SchemeAndStackFoundations §2.22 | yes, on main | yes | heading "2.22 Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme" |
| 5.1 | SchemeAndStackFoundations §4.13 | yes, on main | yes | heading "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" |
| 5.2 | JacobianChallenge §E.3 | yes, on main | yes | read: translation-invariant ⇔ algebraically trivial; `dim A^∨ = dim A` |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes, on main | yes | heading "A6.3 Images of homomorphisms over the original field" |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes, on main | yes | heading "A6.5 Poincaré complete reducibility" |
| 5.2 | JacobianChallenge Layer E (the unit §E.8 this package adds) | in `additions/`; main's Layer E ends at §E.7 | yes | reviewed as part of the package |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, on main | yes | heading "1.11 The invariant-differential lattice" |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes | heading "2.2 The component group" |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes, on main | yes | heading "2.3 The Chevalley decomposition of the identity fibre" |
| 5.3 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes | heading "RG2.3.7 Lang's theorem and lifting" |
| 5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | heading "2.6 Quasi-coherent cohomology" |
| 5.3 | SchemeAndStackFoundations §2.7 | yes, on main | yes | heading "2.7 Cohomology with supports and local cohomology" |
| 6.1 | AsymptoticSpectra §1.2 | yes, on main | yes | heading "1.2 The duality theorem" |
| 6.1 | AsymptoticSpectra §3.1 | yes, on main | yes | heading "3.1 Restriction and tensor rank" |
| 6.1 | SpectralPointsOfPlacedTensors §1.2 | yes, open head | yes | read: `E_ab(q) = Δ_{a,b}(q)` |
| 6.2 | ArithmeticTensorPrices §8.5 | yes, on main | yes | heading "8.5 Geometric prices" |
| 6.2 | ArithmeticTensorPrices §9.2 | yes, on main | yes | (b) read: wire value `W({a,b})·log₂ q` |
| 6.2 | ArithmeticTensorPrices §9.3 | yes, on main | yes | (b), (c) read: `F = W(S)·log₂ Φ_S`, Euclidean wire pseudometric |
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes, open head | yes | read |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes, open head | yes | read: `E_ab(q) = Δ_{a,b}(q)` |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes, open head | yes | read |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | definitions and laws read clause by clause against §6.3 (i), (ii); `m ≥ 1` there |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main | yes | heading "4.1 Gerbes and relative locality" |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, on main | yes | heading "4.2 Bandings and band-preserving equivalences" |
| 8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, on main | yes | heading "4.3 Neutralizations and derived classification" |
| 8.3 | SchemeAndStackFoundations §1.21 | yes, on main | yes | heading "1.21 Quotient stacks, line bundles with a section, root stacks"; `rootStack n (L, s)` for a line bundle with a section read |
| 9.1 | ArithmeticTensorPrices §8.5 | yes, on main | yes | heading "8.5 Geometric prices" |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, on main | yes | heading "0.9 Algebraic cycle classes and the projective bundle formula" |
| 10.2 | EtaleCohomologyFoundations §F.1 | yes, on main | yes | paragraph on finite-coefficient cohomology read: underlying abelian `D⁺` cohomology and pullback identified with SchemeAndStackFoundations §2.1 |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, on main | yes | heading "2.1 Pullback and higher direct images on sites" |
| 10.2 | SchemeAndStackFoundations Layer 2 (the unit §2.26 this package adds) | in `additions/`; main's Layer 2 ends at §2.25 | yes | reviewed as part of the package; with EtaleCohomologyFoundations §F.1 it now covers both steps of §10.2 (b) |
| 10.3 | ArithmeticTensorPrices §8.5 | yes, on main | yes | heading "8.5 Geometric prices" |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, on main | yes | heading "1.1 The Néron mapping property" |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, on main | yes | heading "2.2 The component group" |
| 10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | heading "1.9 Spreading out and the Dedekind local-to-global construction"; used for existence of a Néron model over the curve |
| 10.6 | SchemeAndStackFoundations §4.13 | yes, on main | yes | heading "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" |
| 10.6 | StableReduction §4.1 | yes, on main | yes | heading "4.1 Blowups as projective morphisms" |
| 10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, on main | yes | heading "1.9 Spreading out and the Dedekind local-to-global construction" |
| E.8 (unit) | JacobianChallenge D.8, E.1, E.2, E.3, E.4, E.5 | yes, on main | yes | E.3, E.4, E.5 read: translation-invariance, `dim A^∨`, biduality, `φ_L` as a homomorphism |
| E.8 (unit) | SchemeAndStackFoundations §2.6 | yes, on main | yes | heading "2.6 Quasi-coherent cohomology" |
| E.8 (unit) | SchemeAndStackFoundations §2.20 | yes, on main | yes | heading "2.20 Relative dualising complexes and modules, Serre duality, curve comparison" |
| E.8 (unit) | SchemeAndStackFoundations §4.13 | yes, on main | yes away from the base point | C03 |
| 2.26 (unit) | SchemeAndStackFoundations §2.1, §2.2, §2.5 | yes, on main | yes | §2.2 has the Čech-to-cohomology spectral sequence; §2.5 flasque sheaves |

## Verified sound

- **Read in full:** README (2280 lines; 42 numbered sections; 73 Check bullets), `Suggested.lean` (86 lines,
  0 declarations), both units and `additions.json`, the filed text.
- **Headline theorems** (Summary): divisors and one-cycles (§§3.3, 3.4), one surface (§§2.1–2.3),
  Birch–Swinnerton-Dyer (§§5.2, 5.4), the surface statement (§9.1), the statement-file forms (§§10.3, 10.5,
  10.8). None is statable at the pins; the module docstring names each with the carrier it lacks, and
  nothing is stated in their place.
- **Checks:** all 73 bullets of the README and the 4 of the units recomputed where they compute (table
  above); none false, none vacuous.
- **Supplier citations:** 156 items of needs lines and 5 rows for the units; of the 156, 149 are on main, 5 at open heads
  (SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII) and 2 are the package's own units. All suppliers
  are on main or earlier in the merge order.
- **Library names at the pins**, 34, all found in the files the README names, among them
  `ContinuousCohomology.tateShafarevich` (it restricts one module along `G_(K_v) → G_K`, as §4.2 defines),
  `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, `AlgebraicGeometry.Scheme.ord`,
  `AlgebraicGeometry.Scheme.AffineEtale`, `TauCeti.Place.degree`, `TauCeti.IsFunctionField`,
  `TauCeti.subsingleton_brauerGroup_of_finite`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
  `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor`,
  `CategoryTheory.Sheaf.H.pullback`.
- **Locators opened this round**, 24: OAI26TCD (Main Theorem and Theorem 1.1, p. 1; Theorem 1.2 and (1.1),
  p. 2; Definitions 2.1–2.3, p. 8; 2.5, 2.6 and Theorem 2.7, p. 9; Definition 2.18 and Theorem 2.20, p. 15;
  Lemma 3.1, p. 18; Theorem 3.11, p. 21; Theorem 5.1, p. 25; §12.4, p. 61; Lemma 13.1 and Proposition 13.2,
  pp. 62–63; Corollary 14.1); MOR19 (Theorem 0.2, Theorem 1.4 and its proof, Corollary 1.5, Corollary 3.4);
  GS20 (the definition of `vol`, Conjectures 2.1 and 2.2, Propositions 4.2–4.4, Corollary 4.5). All at the
  place cited and supporting the claim.
- **Units:** each stands at the end of its layer in the form of the last unit there (`### E.7`, `### 2.25`),
  with the next free id; neither supplier names §E.8 or §2.26 today; no record line, no gap. The sources of
  §E.8 are cited with locators the README gives (§5.2).
- **Ownership:** no roadmap on main or open states the Artin–Tate formula or the theorem of Kato and Trihan
  (searched by object); NeronModelsAndSemistableAbelianVarieties §3.10 has the isogeny form
  `JacobianIsogenyFactor`, as the scope section says. The five roadmaps named under "Downstream consumers"
  name this roadmap at their heads, at the sections given.
- **The dependency check** printed `depcheck: 80 roadmaps, 313 edges, 0 problem(s)`. **The section check**
  printed `sections: citations of roadmaps not on main read against the head of the open pull request that
  adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at
  571f6d5)` and `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
  UNSECTIONED (a roadmap new to main) block)`.
- **Policy:** the pull request changes the package folder only; no `lemma`, `set_option`, pull-request
  number, machine path, extraction line number, `gap:` token or "must provide" line in the README, the Lean
  file or the units.

Filed text: 14 sections compared; departures: none

- Where they stand (board issue 40539): §§1–3 are §§10.1, 10.2 and 10.4; §4 is §§6.1–6.3; §5 is §10.6;
  §§6–8 are §§7.1–8.5; §9 is §§1.4 and 9.1 with its lemma as the unit §2.26; §10 is §1.2; §11 is §10.3 (c);
  §12 is §10.7; §13 is §10.8; §14 is §§2.1–2.3, 3.3, 3.4 and Layer 5. §14 (c) is carried as corrected by
  round 1 (pass a, F01). Statuses are as filed or stronger: §12 (a), filed without a route, is proved
  through the added §10.7 (c).

## Beyond the filed text

Layers 2–5 with their routes; §§1.3, 3.5, 6.3 (i)–(ii), 10.5, 10.7 (c); the comparison of §10.4 with
Layer 4; the two units.

## Not verifiable

- KT03 (uncertified) and GAB83 (waived): not read; §5.3 (a) and the theorem of Gabber in §2.2 rest on them.
- OAI26CC (FunctionFieldBSD.lean) and OAI26lib beyond what round 1 read: the definitions of §10.4, (P_L),
  (R), (R₀) and §10.7 (a), (b) were compared with the filed text, with which they agree, not with the Lean.
- The printed pages of Corollary 14.1 (pp. 74–76) and the locators into MIL75, MIL86, MIL88, TAT66, KAH23,
  AMB18, CTS09, GEI21 and MILJV were not reopened this round; round 1 (pass a) records them as verified.
- No Lean was run. Whether SchemeAndStackFoundations expects a signature for the unit §2.26 was not
  settled: its Lean file states some sections of Layer 2 and not others (not §2.25), and whether
  `CategoryTheory.Sheaf.H` elaborates for `AddCommGrpCat.{u}`-valued sheaves on the small étale site at the
  pins could not be checked without a build.

## Questions for the author

- §2.2 states Gabber's theorem "as part of this section" with no route. Is it meant as a result taken from
  its source, as the theorem of Kato and Trihan is in §5.3 (a)? If so, saying "it is a published theorem,
  used as stated" beside it would settle how an implementer reads it.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, p. 8: the source says a line through the divisor in its own linear system gives a pencil of hyperplane sections; it should be a pencil in a multiple, an ample divisor possibly being the only member of its system; affects the proof.

## For the human reviewers

- **Licence.** §7.1, first Check (README lines 1291–1292), adapts Example 2.4 of OAI26TCD (p. 8) with rescaled numbers (C04); the filed text reports an Apache 2.0 licence with an unfilled copyright line for that repository.
- **Licence.** §§8.4 and 8.5 and §§10.1 and 10.4 restate, clause by clause and in prose, Theorems 3.11 and 5.1 of OAI26TCD and the definitions of the two statement files of OAI26CC, as the filed text does.
- **Licence.** The unit for JacobianChallenge cites the unrefereed OAI26TCD (Proposition 13.2 and its proof, p. 62) in a roadmap whose other sources are published.
- **Not tested.** FunctionFieldBSD.lean and the OAI26lib files were not read this round: §§10.4, 10.6 and 10.7 were compared with the filed text only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a809a76edcd9333fb43abe510fe7ea8c6517cd9d", "job": "RT-DivisorClassesOnSurfacesOverFiniteFields~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
