<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44392#issuecomment-8044256506 -->
Review (claude) of 93656aa

Verdict: needs_changes

**Source independence:** 24 passages compared with 10 sources, none shared (longest common run six words, the definition of a log stratum in 5.4 against acgs-punctured-log-maps line 781, forced by the definition); largest share mihatsch-delta-forms-lubin-tate and acgs-punctured-log-maps, about 32 each of about 193 locators; contents compared with both: independent. Layers 7–8 against Mihatsch §§2–4 follow the chain 7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2 that the *Needs* lines force, and 8.3–8.4 come from other sources; against ACGS §§2–3 the design puts tropical maps (5.5) before puncturings (6.1), takes 6.5 from another source, and the order 6.1 → 6.2 → 6.3 → 6.4 → 6.6 is forced by the *Needs* lines.

**Research link:** The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Abramovich–Chen–Gross–Siebert (2020), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README "Downstream consumers" and the texts of the first four, which I read.

**Scope:** mainstream mathematics — toric, logarithmic and non-archimedean geometry; definitions carried by Forum Math. Pi 12–14 (2024–2026), J. Amer. Math. Soc. 18 (2005) and 39 (2026), Duke Math. J. 173 (2024), Trans. Amer. Math. Soc. (2015), Algebra Number Theory 11 (2017); venues read from the DOIs in the manifest and the filed text, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) In 4.1, `D(μ, ρ, v)` is defined as the product `μ_σ(m) μ_(σ′)(m′)`, and the product does depend on the choice of m

   Section 4.1 (line 723) puts `D(μ, ρ, v) = μ_σ(m) μ_(σ′)(m′)` and then states as a fact (line 730) that it does not depend on the choice of m. An implementer who writes this down gets a quantity that is not well defined, and with it the lifting condition of 4.1 and the change-of-vertex formula of 4.3, which are both stated through D.

   The witness: `B = ℝ²` with the unit squares, ρ the edge from `(0, 0)` to `(1, 0)`, σ the square above it and σ′ the one below, `τ = ρ`, `v = (0, 0)`, no monodromy, and `μ_σ(a, b) = μ_(σ′)(a, b) = 2^a` over `k = ℚ`. The two agree on `Λ_ρ = ℤ(1, 0)`, so `μ ∈ PM(ρ)`. Parallel transport through v is the identity in the chart at v, so `m′ = m`. For `m = (0, −1)` the product is `1 · 1 = 1`; for `m = (1, −1)`, which also maps to the generator of `Λ_σ/Λ_ρ` pointing to σ′, it is `2 · 2 = 4`. The quotient `μ_σ(m)/μ_(σ′)(m′)` is 1 for both, and in general a change of m by `a ∈ Λ_ρ` multiplies the product by `μ(a)²` and the quotient by 1. The quotient is also what makes the source's second assertion true, invariance under multiplying μ by a homomorphism `λ : Λ_v → k^×`: the product changes by `λ(m)²`. Gross–Siebert's original definition is a quotient (gross-siebert-log-degeneration-data-i line 4069–4071, Definition 3.25, `s_(h₋)/s_(h₊)`, and the computation of Remark 3.26 at line 4084–4087). In the two texts the design cites (gross-siebert-real-affine-complex line 832, Definition 1.20; chan-leung-ma-fukaya-conjecture line 723, Definition 2.15) the worker's text extraction prints numerator and denominator on one line with no bar, which is where the product comes from; I could not see the printed fraction, so the argument above rests on the computation and on Definition 3.25.

   The smallest change: write `D(μ, ρ, v) = μ_σ(m)/μ_(σ′)(m′)` in 4.1 (README and plan). Tested on the witness: 1 for both choices of m. The Check `D(1, ρ, v) = 1` holds either way and so does not tell the two apart; the instance above would. The direction of the formula `D(μ, ρ, v) = μ(m^ρ_(vv′))^(−1) D(μ, ρ, v′)` is worth recomputing once the quotient is in place: with it, `D(v′)/D(v) = μ_(σ′)(m′_v − m′_(v′))`, which is `μ(m^ρ_(vv′))` to the power `±1`, and I did not determine the sign.

2. **F02** (P2) In 5.3 the condition `M_C|_U ≅ π^*M_W ⊕ ⊕_i x_(i,*)ℕ` is written for the log structures, and no proper curve with a marked point satisfies it

   Section 5.3 (line 953) defines a pre-stable marked log curve by an isomorphism of `M_C|_U` with `π^*M_W ⊕ ⊕_i x_(i,*)ℕ`. The Conventions distinguish `M` from the characteristic monoid `M̄ = M/O^×`, so this is read as a statement about the log structures, and then it fails for the first Check of the same section. Take `C = ℙ¹` over the trivial log point with one marked point 0 and its divisorial log structure. Here `U = C` and `π^*M_W = O_C^×`. An isomorphism `M_C ≅ O_C^× ⊕ x_*ℕ` of sheaves of monoids induces the identity on the quotients by units, so the global section `(1, 1)` of the right-hand side would give a global section of `M_C` with image 1 in `M̄_(C,0)`: a regular function on `ℙ¹` vanishing to order one at 0 and invertible elsewhere. There is none, and the same holds on every proper curve with a marked point.

   The source's condition is on the ghost sheaves, `M̄_C|_U ≅ π^*M̄_W ⊕ ⊕_i x_(i,*)ℕ_W` (gross-siebert-log-gw line 234, Definition 1.3, whose Conventions at line 138–139 introduce the bar; the extraction drops overlines, as it does in Definition 1.5 at line 247, where the morphism is said to be one of sheaves of monoids on the level of ghost sheaves). With bars the `ℙ¹` example passes: `M̄_C = x_*ℕ`. Section 6.1 already writes the log structure itself correctly, as `M_(C,0) ⊕_(O^×) P`.

   The smallest change: put the bars in line 953 and in the statement of the plan's target 5.3.

3. **F03** (P2) In 6.5 the hypotheses given as "the standing hypotheses of GS13, §1" for the pull-back from a basic stable log map leave out the first of them

   The earlier round asked that each fact of Layer 6 cited from a source carry the source's hypotheses. For 6.4 and 6.6 this is done in full. In 6.5 (lines 1226–1229) the statement "every stable log map is the pull-back of a basic one" is given for log structures on the Zariski site and X quasi-projective over S, and these are called the standing hypotheses of the source. The source's Conventions begin one sentence earlier: it works with schemes of finite type over a field of characteristic 0 (gross-siebert-log-gw line 134–135), then adds the Zariski and quasi-projectivity conditions (line 140–143). So the bullet still offers Proposition 1.24 for, say, S of finite type over `𝔽_p` with a Zariski log structure, where the source proves nothing.

   The smallest change: add "for schemes of finite type over a field of characteristic 0" to the bullet of 6.5 and to the same sentence in the plan's target 6.5.

**Summary.** The eight findings of the first round are repaired, seven fully and one in part, and the repairs themselves check out against the sources and by computation. The design still needs changes: three findings, each a one-line repair. In 4.1 the quantity `D(μ, ρ, v)` is written as a product, for which the stated independence of the choice of m is false (P1); in 5.3 the defining isomorphism of a log curve is written for the log structures instead of their characteristic sheaves, which excludes every proper marked curve (P2); in 6.5 the hypotheses given for the pull-back from a basic stable log map are not all of the source's (P2, the unrepaired part of the earlier finding on Layer 6). There are four small corrections and no format notes, none blocking.

Source independence: 24 passages compared with 10 sources, none shared (longest common run six words, the definition of a log stratum in 5.4 against acgs-punctured-log-maps line 781, forced by the definition); largest share mihatsch-delta-forms-lubin-tate and acgs-punctured-log-maps, about 32 each of about 193 locators; contents compared with both: independent. Layers 7–8 against Mihatsch §§2–4 follow the chain 7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2 that the *Needs* lines force, and 8.3–8.4 come from other sources; against ACGS §§2–3 the design puts tropical maps (5.5) before puncturings (6.1), takes 6.5 from another source, and the order 6.1 → 6.2 → 6.3 → 6.4 → 6.6 is forced by the *Needs* lines.

Research link: The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Abramovich–Chen–Gross–Siebert (2020), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README "Downstream consumers" and the texts of the first four, which I read.

Scope: mainstream mathematics — toric, logarithmic and non-archimedean geometry; definitions carried by Forum Math. Pi 12–14 (2024–2026), J. Amer. Math. Soc. 18 (2005) and 39 (2026), Duke Math. J. 173 (2024), Trans. Amer. Math. Soc. (2015), Algebra Number Theory 11 (2017); venues read from the DOIs in the manifest and the filed text, publisher pages not opened.

## C01 — In 5.5, restricting a family of tropical maps to a face of ω contracts the edges whose length vanishes there

The definition (line 1021) takes edge lengths in `Hom(ω ∩ N_ω, ℕ) ∖ {0}`, as the source does (acgs-punctured-log-maps line 904–906). The sentence "Restriction to a face of ω gives a family over the face" (line 1041) is then not literally true: in the second Check, `ω = ℝ_(≥0)` and `ℓ_E(s) = s`, the restriction to the face `{0}` has `ℓ_E = 0`, which the definition excludes. The Check itself says what happens ("the edge is contracted"). Say in line 1041 that the restriction is a family for the graph with those edges contracted (and a punctured leg whose length vanishes on the face removed or treated likewise).

## C02 — The locator "§2.1.4" in 5.4 is a section of another paper

Section 5.4 (line 993) cites *Intrinsic mirror symmetry*, "Basic Setup 1.3 and §2.1.4". Basic Setup 1.3 refers to §2.1.4 of the earlier paper of Abramovich–Chen–Gross–Siebert on decomposition, and to §2.2.4 of the paper itself for a review (gross-siebert-intrinsic-mirror line 300–304); §2.1.4 of *Intrinsic mirror symmetry* is about fs fibre products (line 1113). Write "Basic Setup 1.3 and §2.2.4", in the README and in the manifest's locator for that key.

## C03 — 8.1 quantifies over "all skeletons `Σ ⊆ X`" but defines only the skeleton of a system of toric coordinates

Line 1481–1484 defines the skeleton of f, and line 1484–1487 then asks for a polyhedral current on every skeleton in X with `ω_Σ = ω_(Σ′)|_Σ` for `Σ ⊆ Σ′`. In the source a skeleton in X is a locally closed subset that is locally a closed piecewise linear subspace of some skeleton `Σ(U, f)`, and it carries no natural tropical-space structure (mihatsch-delta-forms-lubin-tate line 2774–2782); the skeleton of f is a subset of X, the n-dimensional locus of the points of maximal tropical dimension (line 2096–2098), where the README's "points of maximal local dimension of the tropicalization" can be read as a subset of `ℝ^r`. Add the definition of a skeleton in X and say that the skeleton of f lies in X.

## C04 — The planned section on stacky fans is said to be cited in 1.1–1.3, but 1.3 does not cite it

The supplier contract (line 1777) and the plan's entry for the planned section name 1.1, 1.2 and 1.3 as its users. The *Needs* lines of 1.1 and 1.2 cite it; that of 1.3 (line 272) and the plan's prerequisites for 1.3 do not, although 1.3 speaks of the stacky fan `(Σ̂, β)`. Either add it to 1.3's *Needs* line and prerequisites, or say "1.1–1.2, and 1.3 through 1.1".

The entry itself is sound as a planned addition, as the earlier round found: it is general, ConeComplexesAndSubdivisions is on main with "Layer 2: Subdivisions and lattice alterations" ending at §2.4, no roadmap on main or open and neither library states stacky fans, and the README lists it under its supplier as a section the package adds.

## Questions for the author

- In the second Check of 3.3, `κ = 1` for the focus-focus base still rests on reading the composite of chart changes as transport of tangent vectors along the loop; the earlier question stands, and the repair report says the source does not settle it. It matters only for the sign of the witness, not for a statement.

## Earlier findings

| Earlier finding | Status | Repaired passage |
|---|---|---|
| F01 convexity | repaired | Conventions: "convex when it is `ConvexOn` the whole support"; 3.4: "φ is convex at v exactly when `φ_v` is `ConvexOn` `|Σ_v|`" and the additive form with its route; 4.4 cites 3.4 |
| F02 positivity in 3.6 | repaired | "If `(B, P)` is positive (3.5), `Δ_ρ(τ)` is a face of `Δ(ρ)`"; the hexagon Check |
| F03 simple `Σ(X)` | repaired | 5.5: "Call Σ *simple* when every cone of Σ maps injectively to `|Σ|`", framed types; 6.4: the cone with `ι_qη(V_η) − ι_qη′(V_(η′)) = ℓ_q u_q` |
| F04 relative Artin fan | repaired | 5.2: "The *relative Artin fan* of `X → B`, for that square, is the fibre product `𝒳 = B ×_(𝒜_B) 𝒜_X`"; 6.6 cites it |
| F05 hypotheses of Layer 6 | partly repaired | 6.4 and 6.6 carry the full hypotheses of ACGS §1.7 and §3; 6.5 omits one of GS13's (R03) |
| F06 Nicaise–Xu | repaired | 8.4: "`Sk(X_K)` is the whole skeleton `Sk(𝒳)` of the model … the union of the `Sk(X_K, ω_i)`", with the curve setting and semi-ampleness |
| F07 coarse space over every ring | repaired | 1.3: "Prove that for every ring R the morphism `𝒳(Σ) → X(Σ, R)` … is a coarse moduli space … whose formation commutes with every base change" |
| F08 puncture conditions | repaired | 6.4 gives the reason; the repair report's row reads `corrected: F08` with the filed wording |
| C01–C07, N01–N03 | applied | `Λ_(σ∩σ′)` in 4.1; "`x₀` is a nonzerodivisor … and `R ≠ 0`" in 2.2; Geraschenko–Satriano's sense of strict in the planned section; `1 + x⁻¹ + y⁻¹ = 0` in 8.2; `m ∈ |Σ_v|` in 4.4; B-saturated modules in 2.1; the node `xy = 0` in 5.3; 5.4 opens from ConeComplexesAndSubdivisions §6.1; Cox "§3, the construction before Proposition 3.1"; LogCalabiYauPairs §2.2 listed |

The repaired patterns were looked for elsewhere: a source's standing hypotheses dropped (found once more, R03); a notion compared with a supplier's under another meaning (none: ConeComplexesAndSubdivisions §4.1 and its Conventions read again, "convex over a complex is `ConvexOn` on every cone" against "absolutely convex"); an object used and not defined (C03).

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1, `D(μ, ρ, v)` | edge of the unit squares, `μ = 2^a` on both sides, `m = (0,−1)` and `(1,−1)` | product 1 and 4; quotient 1 and 1; under `λ`: product times `λ(m)²`, quotient times 1 | product not well defined | R01 |
| 4.1, `PM(v)` (repair C01) | vertex of `B = ℝ` | `Λ_(σ∩σ′) = 0`, so `(k^×)²`, the automorphisms of `k[x,y]/(xy)` | true | none |
| 5.3, defining isomorphism | `ℙ¹` marked at 0 over the trivial log point | with `M`: needs a function with divisor `[0]`, none; with `M̄`: `x_*ℕ = x_*ℕ` | false as written | R02 |
| 5.3, node Check | `ℕ → k`, `1 ↦ 0`; `Q = 0` | `t = 0`, curve `xy = 0`, stalk `ℕ ⊕_ℕ ℕ² = ℕ²`; `ρ_q ≠ 0` impossible in 0 | true | none |
| 6.5, Proposition 1.24 | S over `𝔽_p`; `z ↦ z^d` on `ℙ¹` | outside the source's Conventions; `f^♭(1) = d` | hypothesis missing | R03 |
| Conventions and 3.4, convexity | `min(0,x)`, `max(0,x)` on the fan of `ℙ¹` | `min(0,0) = 0 > −½`; `max(0,0) = 0 ≤ ½` | new wording rejects `min` | none |
| 3.4, additive form | `max(0,a) + max(0,b)` on the fan of `ℙ¹ × ℙ¹` | `(1,0), (0,1)`: `1 + 1 = 2 = φ(1,1)`, common cone; `(1,0), (−1,1)`: `1 + 1 = 2 ≠ 1 = φ(0,1)`, none | true | none |
| 3.6, hexagon Check | differences of the `a_i`; corner cones; normal fans | `(1,0), (−1,−1), (0,1), (−1,0), (1,1), (0,−1)`, so `κ = (1,−1,1,1,−1,1)`; `−a₁ = (−1,0)`, `−a₂ = (0,1)`, `−a₄ = (1,0)`, `−a₅ = (0,−1)` are edge directions at their vertices; `e₃ + (−a,−1) = (−a,0) ∈ K`; rays of the hexagon's normal fan `(0,−1), (1,−1), (1,0), (0,1), (−1,1), (−1,0)`, the diamond's `(±1,±1)`, and `(1,1)` is inside cone((1,0),(0,1)) | valid | none |
| 1.3, coarse space route | zero cone of `ℙ(1,2)`; `N = ℤ ⊕ ℤ/2`, `b = (2,1), (−3,0)`, σ the first ray | `J = {2}`: `K = 1`, `R[x₂^(±1)]`; `J = {1}`: `K = μ₂`, `R[x₁^(±2)]`; weights `(6,4)`: `𝔾_m → 𝔾_m`, `t ↦ t⁴`, `K = μ₄` of order `[N : N_σ] = 4`, acting on `x₁` with weight 2, invariants `R[x₁²]`, and `f(b₁) = 2f` | true | none |
| 1.3, injectivity in the route | `f ∈ N^*` with `f(b_i) = 0` on a basis of `N_ℚ` | `f = 0`; cokernel `ℤ^I/N^*` finite | true | none |
| 1.1, strict and general case | `N = 0`, `L = ℤ`; `ℤ → ℤ ⊕ ℤ/2` | `coker(0 → ℤ) = ℤ`, `G = 𝔾_m`; `H⁰ = 0`, `H¹ = ℤ/2`, image of `L^*` zero | true | none |
| 2.1, B-saturated module | `S/I` | `H⁰_B(S/I) = (I : B^∞)/I` | consistent with the ideal case | none |
| 4.3, `κ_ρ : X_ρ → ℙ^(r_ρ)` | `Δ(ρ)` a point; an elementary simplex that is not unimodular | `ℙ⁰`; `r + 1` lattice points, all vertices, so `r + 1` generating sections | true | none |
| 4.3, Checks | no monodromy; `xy = t(1 + w)` | `m^ρ = 0` and the lifting condition give `f_v′ρ = f_vρ = 1`; value 1 at `w = 0`, zero at `w = −1` | true | none |
| 4.4, `C_v` over the support | boundary vertex, `φ_v = 0` on `ℝ_(≥0)`; `φ_v = max(0, m)` | `P_v = ℕ²`, `k[P_v]/(q) = k[x]`; rays `(−1,0), (1,1)`, `q = xy`, `φ(1) + φ(−1) = 1 > 0` | true | none |
| 5.1, Checks | `[𝔸¹/𝔾_m]`; identity of `𝔸¹` to the trivial log structure | maps from X are sections of `M̄_X`; `O^× → M_div` not an isomorphism at 0 | true | none |
| 5.2, relative Artin fan | node over the standard log point; `B = Spec(Q → k)` | fibre of `(x,y) ↦ xy` over 0 modulo the kernel of `(s,t) ↦ st`: `[V(xy)/𝔾_m]`, weights `(1,−1)`; identity of Q gives a strict map to `𝒜_Q` | true | none |
| 5.2, Artin cone as a toric stack | `(σ_P, L_P → 0)` | `coker(0 → L^*) = L^*`, `G_β = T_(L_P)` | true | none |
| 5.4, Checks | `(𝔸¹, 0)`; nodal cubic | one ray; two arrows from the ray to the quadrant, the quadrant has only the identity | true | none |
| 5.5, simple and framed types | nodal cubic, vertex on the ray at a, edge of slope `(1,1)` | second vertex at `(a + ℓ, ℓ)` or `(ℓ, a + ℓ)`: two types with one `(G, g, σ, u)` | true | none |
| 5.5, restriction to a face | `ℓ_E(s) = s` on the face `{0}` | `ℓ_E = 0`, excluded by the definition | wording | C01 |
| 6.1, Checks | trivial log point; `⟨ℕ², (1,−1)⟩` | a unit m cannot have `α(m) = 0`; contained in `ℕ ⊕ ℤ`, contains `ℕ ⊕ ℕ`, `α(1,−1) = 0` | true | none |
| 6.3 | `z ↦ z^k`; mark off the boundary | `f^♭(1) = k`; `M̄ = 0`, order 0 | true | none |
| 6.4, basic monoid | one node, trivial target; framed form with one arrow | `Q_τ = ℕ`, `ℕ²` not basic; reduces to the simple form | true | none |
| 7.3, sign | `[α]`; half-line | `(d′[α])(η) = (−1)^(2(deg α + 1)) ∫ d′α ∧ η`; `−∫₀^∞ g′ = g(0)` | true | none |
| 8.2, last Check | `1 + x + y = 0` with `−log` | rays `e₁`, `e₂`, `−e₁ − e₂`; inverting the coordinates gives L | true | none |
| 8.3 and Summary, weights | `t^a ω`; `ω^⊗r` | `μ_E + a N_E`, weight `+ a`; weight times r | true | none |
| 8.4, Nicaise–Xu | Tate curve `I_n` | `Sk(𝒳)` the whole cycle, `wt_Ω` constant | true | none |
| Summary, fan ring | two rays of ℝ | `R[x,y]/(xy) → R[x] × R[y]` injective | true | none |

## Verified sound

- Dependency check: `candidate: ToricLogarithmicAndTropicalGeometryDictionary is not in the merge order yet; checked as if placed after NormalizedLinksAndModelFunctions (the intake inserts it when its design is accepted)`; `depcheck: 119 roadmaps, 543 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary …; NormalizedLinksAndModelFunctions …`; `sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Sampled targets, locators opened in the cached texts: 1.1 (Geraschenko–Satriano, Remarks 1.2 and 2.3, Definitions 2.4, 2.5, 2.14–2.16, Examples 2.6 and 2.12, Definitions 3.1–3.2); 1.3 (their Definition 4.1, Remarks 4.2–4.3, 2.17–2.18, Definition 5.1); 3.4 (GS I, Definitions 1.43–1.48, Example 1.53, Remark 1.59; Chan–Leung–Ma, Definitions 2.5–2.6); 4.1 (GS-F (1.4), Definitions 1.18 and 1.20; Chan–Leung–Ma §2.3, Definitions 2.13 and 2.15, (2.6), Condition 2.16); 4.3 (Chan–Leung–Ma (2.7)–(2.13), Theorem 2.20); 4.4 (their `C_v`, `P_v`, (2.16)–(2.17); GS-F, before Construction 1.17); 5.1 (Abramovich–Wise §1.5, Proposition 2.2.1; GS13 §1.1); 5.3 (GS13, Theorem 1.1, Remarks 1.2 and 1.4, Definitions 1.3 and 1.5); 5.4 (ACGS §2.2.1 and (2.5); *Intrinsic mirror symmetry*, Basic Setup 1.3); 6.1 (ACGS, Definitions 2.1, 2.11, 2.13, Examples 2.12); 6.3 (Definition 2.18 and the remark after it, (2.13), §2.4); 6.5 (GS13, Definitions 1.6 and 1.20, Proposition 1.24; Abramovich–Chen §2.3, Definition 3.15, §4, and Kim §§4.1–4.5, 5.2, headings only); 7.3 (Mihatsch, Definition 2.29, (2.29)–(2.31); Gubler–Künnemann, Definition 3.2, Remark 2.4); 8.1 (Mihatsch, Definitions 3.4, 3.8, 4.2, Theorems 3.5 and 4.5, Proposition 4.7); 8.4 (Nicaise–Xu (2.2.1)–(2.3.4), (3.1.2), Theorem 3.3.3; Mustaţă–Nicaise, Definition 4.6.2, Proposition 4.6.3, (4.6.4), Example 4.5.6, headings). Also for the repairs: ACGS §1.7, Definitions 2.22, 2.31, 2.33, 2.61, Propositions 2.32, 2.34, 2.35, 2.59, 2.64, §2.6.4, the head of §3, Definition 3.8, Theorem 3.10. Remarks arising: R01 (4.1), R02 (5.3), R03 (6.5), C01, C02, C03.
- Supplier sections opened on main: ConeComplexesAndSubdivisions Conventions, Layer 2 (§§2.1–2.4, no stacky fans, §2.5 free), §§4.1 and 6.1; WeightedBlowUps §0.3 (its last item is the coarse space for finite M, "whose formation commutes with every base change", which is what 1.3 uses); GroupSchemesOverABase §1.4 (kernel of `D(φ)`, faithful flatness for injective φ). All suppliers of the *Needs* lines are on main or earlier in the merge order: MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions are in the order, the others are folders on main; LogCalabiYauPairs, cited in prose, is on main.
- Library declarations opened at the pins: `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom` (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`), `TauCeti.Toric.Fan.nsmulHom` (`…/Fan/Power.lean`), `TauCeti.AlgebraicGeometry.PointedPrestableFamily` (`TauCeti/AlgebraicGeometry/Curves/PointedPrestable/Basic.lean`; its markings are pairwise disjoint and in the smooth locus, which a log curve provides), `…PrestableMap.pullbackFunctor` (`…/Curves/StableMaps/Category.lean`); Mathlib `ConvexOn` (`Mathlib/Analysis/Convex/Function.lean`), `AlgebraicGeometry.Scheme.GlueData` (`Mathlib/AlgebraicGeometry/Gluing.lean`), `TestFunction`, `Distribution` (`Mathlib/Analysis/Distribution/`), `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable` (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`).
- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm; one planned addition (C04), with its plan entry and its listing under the supplier. No machine path, pull-request number or process word in the README, the plan or the manifest; 26 works cited, 26 manifest entries.
- Duplication by object, on main and at the open heads: stacky fans, toric stacks, Artin fans, virtual resolutions, integral tropical manifolds, open gluing data, stable log maps, superforms and δ-forms match nothing; "essential skeleton" occurs only in a reference of ToroidalEmbeddings; "punctured" is the homonym of SymplecticFieldTheory and EmbeddedContactHomologyDictionary that the Scope names; weight functions and the Kontsevich–Soibelman skeleton are named by NormalizedLinksAndModelFunctions as work for its consumers.
- Overlap check: read ToroidalEmbeddings, ToroidalSemistableReduction, ConeComplexesAndSubdivisions, WeightedBlowUps (main) and NormalizedLinksAndModelFunctions (open); nothing shared. No open pull request changes this roadmap, and none drops an id it cites.
- Downstream use: virtual resolutions of length at most `dim X` for finitely generated B-saturated graded modules on a smooth projective toric variety (Hanlon–Hicks–Lazarev, Corollary C; from "Downstream consumers"), 6 clauses: toric variety → WeilConjectures §6.2; Cox ring, grading, irrelevant ideal → 2.1; finitely generated graded module → 2.1; B-saturated module → 2.1; virtual resolution → 2.2; length → 2.2.
- Downstream use: the stacks `M(X/B, β)` and `𝔐(𝒳/B, β)` (ACGS, Definition 3.8), 7 clauses: fs log target → CrystallineCohomology CR.5:log-algebra.1–2 and 5.1; punctured curve → 6.1, resting on the log curve of 5.3 (R02); punctured map, pre-stable, stable → 6.2 and Tau Ceti `PrestableMap.IsStableMap`; global contact orders → 6.3; type → 5.5; basic → 6.4; relative Artin fan → 5.2.
- Downstream use: `∫_X ω` for a compactly supported δ-form of bidegree `(n, n)` on a good boundaryless analytic space (Mihatsch, Definition 4.10), 5 clauses: analytic space and tropicalization → TropicalAndBerkovichArithmetic §§0.22, 4.1; skeleton in X → 8.1 (C03); δ-form → 7.4, 8.1; polyhedral current and its integral → 7.2, 8.2; independence of choices → cited in 8.2.
- Filed text: 27 sections compared (the scope paragraph and 26 definitions, the rules as one; board issue 41468); departures: none. The rows `corrected: F06` and `corrected: F08` of the repair report were checked against those findings and against Nicaise–Xu, Theorem 3.3.3 and ACGS (2.16); the filed coarse-space property of the toric Deligne–Mumford stack is now carried over every ring. R01 concerns a formula the filed text does not give, and R02 and R03 sentences it does not contain. The sentence of C01 is in the filed entry "Tropical map" with the same Check; the correction makes it precise.

## Not verifiable

- olsson-log-geometry-stacks (5.1, 5.2): recorded as uncertified; its locators were not opened.
- The printed form of Definition 1.20 of gross-siebert-real-affine-complex and of Definition 2.15 of chan-leung-ma-fukaya-conjecture: the text extraction shows no fraction bar (R01 rests on the computation and on GS I, Definition 3.25).
- Not opened this round, outside the sample and untouched by the repairs: the locators of gubler-forms-currents and chambert-loir-ducros-formes in 7.1 and 8.1, lagerberg-super-currents, jensen-yu-stable-intersections, and mustata-nicaise-weight-functions in 8.3 beyond its headings.
- Elaboration: not available in this lane; a design has no Lean file.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in acgs-punctured-log-maps at (2.29) and (2.31), §2.6: the source says the node equation once as the second branch minus the first and once as the first minus the second, both equal to `ℓ_q u_q`; it should be one order, that of (2.16); affects nothing.

## For the human reviewers

- **Licence.** mustata-nicaise-weight-functions is recorded in the manifest with licence class `operator-local`: the text was read from a copy an operator holds, not from an open repository.
- The filed supplier AlgebraicGromovWittenTheory §3.1 is an open pull request outside the merge order; the design cites the pinned Tau Ceti stable maps (`TauCeti.AlgebraicGeometry.PrestableMap`) in its place, in 6.2, 6.5 and 6.6.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "93656aaf61441e98d5dcfdec51e715f45c3896e4", "job": "REV-DESIGN-ToricLogarithmicAndTropicalGeometryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
