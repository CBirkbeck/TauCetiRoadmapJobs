<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8048663537 -->
Review (claude) of 12b470c

Verdict: accepted

**Source independence:** 16 passages compared with 9 sources (Lus03, BDT20, Ruh22, CS26, Ruh25, DWZ08, BW25, AG15, AGKRRV), none shared beyond what the mathematics forces (the clauses of Ruh22, Definitions 1.1, 1.6 and 1.8, and of CS26, Definition 2.7; the conditions (KD1) and (KD2) of BDT20, Definition 6.1, which are formulas; eight words and a formula defining the restricted local system prestack in AGKRRV, §1.4.2, which the filed entry also has); largest share DWZ08, 50 of 271 citations by key; contents compared with DWZ08: independent (only Layer 5 draws on it; several sections of the README fall in each of its Sections 3 and 4; §§5.11–5.12 are not in it; §5.9 stands before §5.10 against the source's order; the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025), Raskin and Yang (2024) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as the manifest's DOIs and the arXiv headers of the texts read give them, not opened at the publishers.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the third round's one finding (conservativity of the fibre functor of `QLisse(X)` without connectedness) and its three small corrections are repaired, the repaired passages of §§6.1 and 6.4 and of Conventions item 7 survive the adversarial pass, and no new finding came out of the fifteen sampled sections, the headline theorems or the supplier addition. `Suggested.lean` elaborates with `sorry` as its only warning and none of its four theorems closes under the one-tactic probe. There are two small corrections and three format notes, none blocking; the port applies them together with the two port-time notes of the third round.

## Repairs of the third round

| third-round remark | status | repaired passage |
|---|---|---|
| F01 (P2), fibre functor of `QLisse(X)` called conservative on every `X` | repaired | §6.1: "for `x ∈ X(k)` the `*`-fibre at `x` is a t-exact symmetric monoidal functor `QLisse(X) → Vect_e`; for `X` connected it is conservative (AGKRRV, §1.2.8, under the standing assumption of its Section 1 that `X` is connected)", with the negative Check on `pt ⊔ pt`. §7.5 assumes `X` connected where it uses the functor. |
| C01, `D(X)` of a scheme with no embedding into a smooth variety | repaired | §6.1: "For `X` affine, or more generally admitting a closed embedding into a smooth variety `V` …" and "An arbitrary `X` of finite type need not admit such an embedding (the affine line with a doubled origin …); for it, `D(X)` and `Shv(X)_constr` are the limits along `!`-pullback of those of the affine schemes of finite type mapping to `X`". |
| C02, a normalizing shift attributed to LNY24, §1.3.2 | repaired | §6.4: "This is the unnormalized functor; a normalization by a cohomological shift depending only on `(G, P)` is a convention that each use of the functor fixes. Li, Nadler and Yun use the functor in the Betti context … (§§1.3.2 and 5.1)". No shift is attributed to a source any more. |
| C03, the shift `[n]` on the lisse heart in all three contexts | repaired | §6.1: "`Lisse(X)^♥` is the category of topological local systems of finite rank in the Betti context and of `ℓ`-adic local systems in the étale context; in the de Rham context, for `X` smooth of dimension `n`, `Lisse(X)^♥[n]` is the category of `O`-coherent D-modules … in every context `Lisse(X)^♥[n]` is the category of lisse perverse sheaves", with the Check on `𝔸¹`. |
| N01, the six layer-and-title citations of the completed path algebra | settled for the port | They read "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra)" and become `RepresentationTheory/QuiverRepresentations §0.2` once the unit stands in that roadmap; the repair's reason (the id does not resolve before the port) holds. |
| N02, the inline reference in the added unit | settled for the port | The unit is carried alone; the References entry of the supplier is written at the port. The reason holds. |
| N03, two titles for Ruh25 | repaired | §3.7 gives the published title, and the References record that the arXiv version, whose numbering is cited, carries the shorter one. |
| N04, Conventions item 7 cited for `e` | repaired | Layer 6 opening: "fixed with the sheaf-theoretic context in §6.1"; Conventions item 7 now reads "linear over the field of coefficients `e` of §6.1 (`e = k` in the de Rham context)". |

The repaired patterns were looked for in the rest of the text: no other sentence calls a category of sheaves `k`-linear, no other functor is called conservative, and no other normalization is attributed to a source that does not state it.

## C01 — The homomorphism of §2.5 is written with a projection `π` that the section does not define

The second bullet of §2.5 says that for an associated `λ`, "`v ↦ π(φ(v))` is a surjective homomorphism `U(λ, −1) → 𝔤(λ, −1)` with kernel `U(λ, −2)`". Nothing in §§2.4–2.5 introduces `π`, so a reader cannot tell which map `𝔤 → 𝔤(λ, −1)` is meant, and §2.6 uses this homomorphism for the index `[U(λ, −1)^F : U(λ, −2)^F] = q^{dim 𝔤(λ,−1)}`. In BDT20, Lemma 6.5 (BDT20 lines 1000–1002), `π` is the natural projection of `𝔤` onto its weight space `𝔤(λ, −1)`.

Add the clause "where `π : 𝔤 → 𝔤(λ, −1)` is the projection along the other weight spaces of `λ`". In the same section `𝔤(λ, ≥ i)` is used for `⊕_{j ≥ i} 𝔤(λ, j)` without being introduced; one clause settles both.

## C02 — §3.7 cites Ruh25, Remark 9.2, for all of "a strong iAM-bijection is an iAM-bijection in the sense of §3.6", and the remark gives only one of the clauses

An iAM-bijection in §3.6 (Ruh22, Definition 1.8) has two conditions beside equivariance: the relation `(G ⋊ Γ_χ, G, χ) ≥_b (M ⋊ Γ_χ, M, Ψ(χ))` and `Ψ(Irr₀(b | ν)) ⊆ Irr₀(B | ν)` for every `ν ∈ Irr(Z(G))`. Ruh25, Remark 9.2 (Ruh25 lines 1337–1340), derives the first from the quotient triples and then calls a bijection with that relation alone an iAM-bijection; it says nothing about central characters. An implementer who follows the citation proves less than the bullet claims.

The bullet is true: under `≥_c` the scalars `P(z)` and `P′(z)` agree for `z ∈ Z(H) ⊆ C_{H⋊Γ_χ}(H)`, and they are the values at `z` of the central characters of `χ` and of `Ψ(χ)`, so both lie over the same `ν` (this is the argument the Examples of Layer 3 use for `SL₂(5)`, and Ruh22, Lemma 1.5). Say so in the bullet: "(cited: Ruh25, Remark 9.2, for the relation `≥_b`; the condition on central characters follows from `≥_c`, the scalars of `P` and `P′` agreeing on `Z(H)`)".

## N01 — §5.12 cites "BW25, Definition 4.3 and Remark 4.4" for the formula `d − rank(C + Cᵀ)`; in BW25 the definition is `dim J/J²` for the Jacobson radical of `Jac(f)` and the formula is the content of the remark. Say which is which ("Remark 4.4, which derives it from Definition 4.3"), so that a reader who opens the definition finds what the citation promises.

## N02 — In `natCard_arrows_reduced_eq_corank` the hypotheses `h₀` and `h₁` follow from `e`: a right-equivalence with a direct sum of a trivial and a reduced potential forces the components of degree `0` and `1` of `f` to vanish on a one-vertex quiver. They match the README's "of order at least two" and may stay; a word in the docstring would say they are there for readability.

## N03 — At the port, the two port-time notes of the third round apply: the six citations "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra)" become `RepresentationTheory/QuiverRepresentations §0.2`, and the Derksen–Weyman–Zelevinsky reference of the added unit takes that roadmap's citation form with an entry in its References.

## Questions for the author

- §1.6, product of families: is there a locator in Lus84, §4.2? The text is recorded as uncertified and was not read; the route in the README is self-contained.
- §5.7, uniqueness with loops: the route says the proofs of DWZ08, Propositions 4.9 and 4.10 with Lemmas 4.11 and 4.12, "are checked without condition (4.1)". I checked the invariance of the nondegenerate part of `W^{(2)}` and the loop count (table below), not those four proofs line by line; is there a written account?

## Verified sound

**Elaboration.** `lake env lean` on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`, run from the content repository: four warnings "declaration uses `sorry`" (lines 79, 182, 201, 222) and nothing else. No `set_option`, no sorried data, no `lemma`, no `#eval` or `#print`; six `TauCeti.*` imports, all present at the pin; 237 lines. The elaborated types of the 12 declarations were compared with the README statements: every binder the statements need is in the signatures (`[Finite V]`, `[∀ i j, Finite (A i j)]`, `[DecidableEq W]`, `(2 : k) ≠ 0 ∨ ∀ i, IsEmpty (A i i)`, `coeff 0 = 0`, `coeff 1` a sum of commutators, respectively `= 0` in the corank theorem). The file did not change in the last repair.

**One-tactic probe, all four theorems.** Each `sorry` replaced by `first | rfl | simp | infer_instance | (intros; trivial) | decide | exact?` on a copy: all four fail (two "`exact?` could not close the goal", two "unsolved goals"). No padding. The eight definitions and instances have real bodies and each is used by a theorem.

**Headline theorems** (from the Summary). (1) `τ(T_x T_y) = δ_{xy,1}` for every Coxeter system, ring and parameter: stated (`heckeCanonicalTrace_Tw_mul_Tw`). The generic degrees with their values: named in the module docstring as not statable; the reason holds at the pin (no semisimplicity statement under `TauCeti/GroupTheory/Coxeter/`, whose Hecke files are `Basic`, `Basis`, `Matrix`, `Operator`, `Reverse`). (2) Splitting, existence and uniqueness: stated. (3) Corank: the loop count is stated; the `𝔪/𝔪²` clause is named as not statable, and the reason holds (`TauCeti/RingTheory/GradedAlgebra/Completion.lean` mentions no topology). The 12 backticked names the README gives as this roadmap's own are all declared.

**Adversarial table** (the sampled targets, the headlines, the repaired passages, the targets of C01 and C02, the supplier addition).

| statement | instances | values computed | result |
|---|---|---|---|
| §1.2 trace (headline; sampled) | `A₁`; the coordinate on `T_s`; Schur elements | `τ(T_s²) = τ(cT_s + 1) = 1`; wrong coordinate has form `(0 1; 1 c)`; central element `1 + vT_s` acts by `1 + v²` on `1_v`, `1 + (−v⁻¹)T_s` by `1 + v⁻²` on `sgn_v` | holds; wrong model excluded |
| §1.3 generic degree (headline) | `S₃`; `B₂`; sign | `1 + 2(t + t²) + t³ = (1 + t)(1 + t + t²)`; `1 + 2·t(t+1)²/2 + 2·t(t²+1)/2 + t⁴ = (1 + t)(1 + t + t² + t³)`; `P_W(t⁻¹) = t^{−N}P_W(t)`, `D_sgn = t^N` | holds |
| §1.5 truncated induction | `B₂`, `Ind_{⟨s⟩}(sgn)` | constituents `sgn, ε, ρ` (those restricting to `sgn` on `⟨s⟩`), `a = 4, 1, 1` against `a(sgn_{⟨s⟩}) = 1`; `j = ρ + ε` | holds |
| §1.6 families (sampled) | `S₃`; `B₂`; full induction on `B₂` | `sgn` in no `j(E₁)` since `a = 3 > 1`; `ρ ∈ j(sgn_{⟨s⟩})`; classes `{1}, {ρ}, {sgn}`; `B₂`: `ρ ~ ε′`, `ρ ~ ε″`, classes `{1}, {sgn}, {ρ, ε′, ε″}`; with full induction `1 ~ ε′ ~ ρ ~ ε ~ sgn` | holds; truncation needed |
| §2.5 Kawanaka data (sampled; C01) | `GL_n`; (KD1) with `i = 1, 2` | `u ↦ u − 1` equivariant, `tr(xy)` nondegenerate; targets `𝔤(λ, ≥ i + 1)`, `𝔤(λ, ≥ 2i + 1)` as BDT20, Definition 6.1 | agrees with the source; `π` undefined (C01) |
| §2.6 GGGC (sampled) | `e = 0`; `e` regular in `GL₂(q)`; degree | `U(λ, −1) = 1`, regular character of degree `q(q − 1)²(q + 1)`; `|G|/q = (q − 1)²(q + 1)`; `Ind η` of degree `q^{dim 𝔤(λ,−1)} = q^{dim/2} ζ(1)` | holds; BDT20, (6.4), Definition 6.6 |
| §3.2 `≥`, `≥_c` (sampled) | `(C₂, C₂, 1)` and `(C₂, C₂, sgn)`; reflexivity | `C_A(X) = C₂ ≤ H`, factor sets trivial, `P(c) = 1 ≠ −1 = P′(c)` and `A = X` leaves no other choice | `≥` strictly weaker than `≥_c`; Ruh22, Definitions 1.1, 1.2 |
| §3.3 `≥_b` (sampled) | `ℓ ∤ |A|`; `(S₃, S₃, 1)`, `(S₃, S₃, sgn)`, `ℓ = 5` | `D = 1`, `C_A(1) = A ≤ H`, blocks singletons so `χ′ = χ`; `Z(S₃) = 1` gives `≥_c` | `≥_b` strictly finer; Ruh22, Definition 1.6 |
| §3.5 inductive McKay (sampled) | `A₅`, `ℓ = 2` and `5`; `(x, γ)` centralizing `X` | `1, 3, 3, 5` against `1, 1, 1, 3`; `1, 3, 3, 4` against `1, 1, 2, 2`; `γ = inn(x⁻¹)` fixes `S` iff `x ∈ N_X(S) ≤ N` | holds; CS26, Definition 2.7 |
| §3.7 strong iAM (sampled; C02) | `z ∈ Z(H)`; `SL₂(5)`, `ℓ = 5` | `P(z) = ν(z)`, `P′(z) = ν′(z)`, equal under `≥_c`, so `ν = ν′`; degrees `1,2,2,3,3,4,4,6` against `1,1,1,1,2,2,2,2` (`4 + 4·4 = 20`), four on each side nontrivial on `{±1}` | the bullet holds; the citation covers one clause (C02) |
| §4.1–4.2 roots, coroots, relation | `ℤ/2`; `S₂` on `ℂ²`; `y ↦ λy` | `s(α^∨) = α^∨ − (1 − λ⁻¹)α^∨ = λ⁻¹α^∨`; `[y, x] = t − 2cs`; `[y₁, x₁] = t − cs`, `[y₁, x₂] = cs`; `[λy, x] = λt − Σ λc(…)` | holds |
| §5.2 cyclic derivative (sampled) | `x²y`; `xy − yx`; `abc`; left derivative | `xy + yx`, `x²`; `y − y = 0`; `bc, ca, ab`; left derivative gives `y ≠ 0` on `xy − yx` | holds; DWZ08, (3.1), Proposition 3.3 |
| §5.3, §5.4 | `x^{n+1}`; `x² − x³`; `x²` and `x² + x³` | `(n + 1)xⁿ`; `x(2 − 3x)`, `2 − 3x` a unit; `φ(x²) = x²(1 + x)`; in characteristic 2, `P = k[[x]]` against `k[[x]]/(x²)` | holds |
| §5.7 splitting (headline) | `W = x² + xw`, `w = xy + y²`; `xy + x²y`; `±x²` over `ℝ`; no arrows | `φ(x²) ∼ x² − xw + w²/4`, `φ(xw) = xw + xw′ − w²/2 − ww′/2`, sum `x² + xw′ − w²/4 − ww′/2`, `w′ = −wy/2`; inverse series `x − x² + 2x³ − …`; degree-two part `c²x²`; `W = 0`, both summands empty | holds; both terms of `S_{1,l}` needed |
| §5.7 uniqueness of the trivial summand | form of `T ⊕ Rd` | `W^{(2)}` of the sum is the form of `T` on its arrows and `0` on the rest, so the form of `T` is the form of `W` modulo its radical, an isometry invariant | holds for `char k ≠ 2` |
| §5.9 nondegenerate (sampled) | Kronecker; 3-cycle with `W = 0` | sinks and sources only; premutation `[ba]a*b*` has no quadratic term, the 2-cycle stays | holds; DWZ08, Definition 7.2 |
| §5.10 rigid (sampled) | 3-cycle with `abc`; with `(abc)²`; "every cycle" against "every potential" | `(abc)ⁿ = (abc)^{n−1}a·bc`; `∂_a = 2bcabc`, `abc ∉ J + {U,U}`, `(abc)² ∼ a·bcabc ∈ J`, dimension `1`; `J + {U, U}` is closed (sum of two closed subspaces of a linearly compact space), so it holds all potentials once it holds all cycles | holds; DWZ08, Definition 6.10, (8.1), Proposition 8.1, Example 8.5 |
| §5.10 rigid reduced implies 2-acyclic | degree-two part of `J(W)` | spanned by degree-two parts of the `∂_c W`, paths from `h(c)` to `t(c)`, cyclic only for a loop `c` | holds without loops, as stated |
| §5.12 corank (headline; sampled) | `x² + y³`; `x²y`; `xy + yx` in characteristic `≠ 2` and `2`; `x²` in characteristic 2; a sum `T ⊕ Rd` | ranks `1`, `0`; `C + Cᵀ = (0 2; 2 0)`, rank `2` or `0`; one loop, corank `1`, no splitting exists; `∂(T + Rd)^{(2)}` spans the arrows of `T`, so `|C| = d − |B|` | holds in every characteristic |
| §6.1 fibre functor (F01) | `pt`; `pt ⊔ pt`; connected `X` | identity; `(0, e) ↦ 0`; a lisse object with a zero fibre has rank `0` | conservative exactly as now stated |
| §6.1 lisse hearts (C03) | Betti `𝔸¹`; `pt` | `e_X` in degree `0`, `e_X[1]` perverse; `L = F[1]` gives `F = L[−1]` with cohomology in degree `1`; `n = 0` on `pt` | split statement holds |
| §6.1 embedding (C01) | doubled-origin line; affine `X` | not separated, so closed in no separated variety; the limit over `S → X` has `X` initial | holds |
| §6.4 (C02) | `P = G`; `GL₂`, `B` | identity; fibres of `G̃_B → G`: 2 points, 1 point, `ℙ¹` | unnormalized functor, Checks unaffected |
| §7.1 spherical category (sampled) | `𝔾_m`; `G = 1` | `δ_m ⋆ δ_n = δ_{m+n}`; `Shv(pt)` | holds; AG15, §§12.2.1, 12.2.2, Corollary 12.5.5, §12.7 |
| §7.5 restricted local systems (sampled) | `H = 1`; `X = pt` | one symmetric monoidal functor from `Vect`; `QLisse(pt) = Vect`, `pt/H` | holds; AGKRRV, §1.4.2, Example 1.4.3; `H` connected as in AGKRRV, §1.4 |
| §7.8 `IndCoh` (sampled) | `pt ×_{𝔸¹} pt`; countable disjoint union of points | `Ext^*(e, e) = e[u]`, support `𝔸¹`; `Hom(c, ⊕δ_n) = ∏ e ≠ ⊕ e` | holds |
| unit `0.2` of RepresentationTheory/QuiverRepresentations | `x ↦ 1 + x` on `k[[x]]`; corner argument; `𝔪ⁿ` | `x − 1` is a unit with image `x`, not a unit; `f − λe_i` a unit of the corner with image in `𝔪′`; finitely many corners, finitely many paths of length `n` | holds |
| `natCard_arrows_reduced_eq_corank` (Lean) | `d = 0`; `B` empty | `0 = 0 − 0`; `f` reduced, span `0`, `|C| = d` | holds; natural subtraction harmless (`finrank ≤ d`) |

**Sources at their locators (the seeded sample).** §1.2: Lus03, §3.2, §10.3, Lemma 10.4 (a)–(b), §15, §20.1 (c), §§20.2–20.4 (Lus03 lines 882, 1950–1957, 2609, 3910–3960). §1.6: Lus14, §0.1 (Lus14 line 14); BDT20, §§1.2–1.3 (BDT20 lines 120–128, 205); Lus84, §4.2, not readable (uncertified). §2.5: BDT20, Theorem 4.1 and §4.1, Definition 4.2, Definition 6.1 with (KD1), (KD2), Remark 6.2, Lemma 6.3, Remark 6.4, Lemma 6.5 (BDT20 lines 629–639, 942–1011). §2.6: BDT20, (6.1)–(6.5), Definition 6.6 and the paragraph after it (BDT20 lines 989–1045). §3.2: Ruh22, §1.1, Definitions 1.1, 1.2, Theorem 1.3, Lemma 1.4 (Ruh22 lines 101–144); CS26, Definition 2.5, Lemma 2.6 (a)–(c) (CS26 lines 473–492). §3.3: Ruh22, Definition 1.6 (lines 151–158). §3.5: CS26, Definition 2.7 (lines 494–503). §3.7: Ruh25, Definition 9.1, Remark 9.2 (Ruh25 lines 1325–1340); Ruh22, Remark 1.7, Definitions 1.8, 1.9, 1.11 (lines 159–202). §5.2: DWZ08, Definition 3.1 with (3.1), Definition 3.2, Proposition 3.3, Lemmas 3.8, 3.9 (DWZ08 lines 374–403, 472, 490). §5.9: DWZ08, Definition 7.2 (lines 1421–1425). §5.10: DWZ08, Definition 6.10, Corollary 6.11, Proposition 8.1 with (8.1), Example 8.5 (lines 1370–1374, 1490–1535). §5.12: BW25, Definition 4.3, Remark 4.4, Theorem 4.5 (BW25 lines 873–893). §7.1: AG15, §§12.2.1, 12.2.2, Corollary 12.5.5, §12.7 (AG15 lines 4960–4995, 5191–5194, 5286). §7.5: AGKRRV, §1.4 opening, §1.4.2, Example 1.4.3, Main Theorem 1.4.5, §4.1.3, Lemma 4.1.4, Example 4.1.5, Proposition 4.1.8 (AGKRRV lines 1260–1291, 2406–2441). §7.8: AG15, Definitions 4.1.4, 4.1.5, Lemma 4.1.7, Theorem 4.2.6, Corollary 4.3.3, §8.1.5, §8.2.2, Corollary 8.2.8, §8.2.11, Corollary 8.2.12, Remark 8.2.13, §8.3.1, §§9.1.1, 9.2.1, Corollaries 9.2.7, 9.2.8, Proposition 10.6.6, §11.1.6 (located; §§8.2.11–8.2.13 and 9.2.7–9.2.8 read, AG15 lines 3595–3608, 4080, 4135–4137). All agree with the text except as C01, C02 and N01 say. The author flagged no locator as unverified.

**Library declarations at the pin.** Opened: `CoxeterMatrix.HeckeAlgebra.T_mul_self`, `.lift`, `.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`, `.Tw_mul_Tw` (`TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean`), `.basisTw` (`Hecke/Basis.lean`), `TauCeti.poincarePolynomial`, `TauCeti.eval_one_poincarePolynomial` (`Coxeter/Poincare.lean`), `CoxeterSystem.parabolic` (`Coxeter/Parabolic/Basic.lean`), `TauCeti.TypeAHeckeAlgebra.canonicalTrace`, `.canonicalTrace_Tw_mul_Tw` (`Algebra/TypeAHeckeAlgebra/CanonicalTrace.lean`), `TauCeti.irreducibleCharacters` (`CharacterTable/Table.lean`), `TauCeti.ClassFunction.characterPairing` (`CharacterTable/Pairing.lean`), `TauCeti.IsProjectiveRep` (`ProjectiveRepresentation/Basic.lean`), `TauCeti.IsProjectiveInertiaExtension` (`Induction/Clifford/Obstruction/Basic.lean`), `.tensorRep` (`Clifford/TensorFactorization.lean`), `TauCeti.gelfandGraev` (`CharacterTable/GLn/GelfandGraev.lean`), `TauCeti.pathAlgebra`, `.vertexIdempotent` (`Quiver/PathAlgebra/Basic.lean`), `.grade`, `.gradeBy_const_one` (`PathAlgebra/Grading.lean`), `.mapAlgHom`, `.mapAlgHom_mem_gradeBy` (`PathAlgebra/Map.lean`), `.cyclicDerivative`, `.cyclicDerivative_mul_comm`, `.cyclicDerivativeCyclicQuotient`, the cyclic identity (`PathAlgebra/Cyclic/Derivative.lean`), `TauCeti.pathSpan` (`Quiver/Radical.lean`), `TauCeti.commutatorSubmodule`, `TauCeti.cyclicQuotient`, `TauCeti.cyclicQuotientEquivOfComm` (`Algebra/Algebra/CyclicQuotient.lean`), `TauCeti.gradedCompletion`, `TauCeti.mem_gradedCompletion_iff`, `TauCeti.toGradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `TauCeti.ginzburgThreeDifferential` (`Algebra/Homology/Ginzburg/ThreeDimensional.lean`), `TauCeti.IceQuiver.mutation` (`Algebra/Cluster/IceQuiver/Mutation.lean`); Mathlib `CoxeterSystem.lengthParity`, `LinearMap.BilinForm.dualBasis`, `LinearMap.BilinForm.exists_orthogonal_basis`, `Representation.ind`, `RootPairing.pairing_same`, `SkewMonoidAlgebra`, `Matrix.rank`. All exist. `Representation.finrank_dvd_card` rests on the third round's reading. No canonical trace of `CoxeterMatrix.HeckeAlgebra` exists at the pin (only the type-`A` one), so the Lean headline of §1.2 restates nothing.

**Supplier citations.** Every cited section was resolved against the roadmap repository's main as it is now, its heading read; DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks at the heads of the open pull requests that add them, both earlier in the merge order. The last repair changed the text of §§6.1 and 6.4 and none of their *Needs:* lines; for those two sections the bodies of the cited sections were read again.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | |
| §2.1 | ReductiveGroups Layers 7, 7a, §7a.5; ReductiveGroupsPartII §RG2.5.1; DeligneLusztigTheory §1.2 | yes | yes | |
| §2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | |
| §2.2 | InductionRestriction Layer 5 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | |
| §2.4 | ReductiveGroups Layers 4, 7, 7b; NilpotentOrbits §§2.1, 2.2 | yes | yes | |
| §2.5 | ReductiveGroups Layer 4 | yes | yes | |
| §2.6 | ReductiveGroups §7i.1 | yes | yes | |
| §2.6 | InductionRestriction Layer 2 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §2.6 | FiniteReductiveGroups §2.1 | yes | yes | the roadmap is RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups |
| §3.1 | InductionRestriction §§7.2, 7.5 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §3.2 | InductionRestriction §7.5 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §3.3 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap is RepresentationTheory/ModularCharactersAndBlocks |
| §3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | |
| §3.5 | ModularCharactersAndBlocksPartII §1.1 and Layer 1 | yes | yes | |
| §3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | |
| §3.6 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap is RepresentationTheory/ModularCharactersAndBlocks |
| §3.7 | FiniteGroupInvariants §1.5; ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | |
| §4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | |
| §4.2 | McKaySkewGroup §§3.1, 3.2; ReflectionInvariantTheory Layers 2 and 3 | yes | yes | |
| §5.1 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N03; `0.2` is free in that layer on main |
| §5.3 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N03 |
| §5.4 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N03 |
| §5.6 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N03 |
| §5.7 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N03 |
| §5.2 | ZigzagPreprojective §6.1 | yes | yes | |
| §5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | |
| §5.8 | ClusterAlgebras §1.1 | yes | yes | |
| §6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2, 9.4; MixedHodgeModulesAndIrregularHodgeTheory §1.2; EnhancedDerivedSheaves §0.1, E5:presentability.1; GlobalShtukasAndFunctionFieldLanglands §1.4; EtaleDualityAndPerverseSheaves Layer 2 | yes | yes | bodies read: §8.1 quasi-coherent and coherent `D_Y`-modules on smooth separated `Y`; §9.1 the operations for maps of smooth separated schemes; §9.2 Kashiwara's equivalence for a closed immersion of smooth varieties; §9.4 holonomic means `dim Ch(M) ≤ n`; §1.2 `D^b_c(X, Λ)`, `Λ ∈ {ℚ, ℂ}`, separated `X`; §0.1 the enhanced derived category of module sheaves on a site; §1.4 constructible `ℓ`-adic complexes on stacks locally of finite type |
| §6.2 | QuasicoherentSheavesOnPrestacks §2.1 and Layer 7 (open head); SchemeAndStackFoundations §§1.19, 1.21; EnhancedDerivedSheaves E3.1, E5:presentability.2; GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| §6.3 | SpringerResolutionAndCharacteristicCycles §8.5; EtaleCohomologyFoundations §F.2.3; SchemeAndStackFoundations §§1.19, 1.22 | yes | yes | |
| §6.4 | ReductiveGroups Layers 7, 7b; SchemeAndStackFoundations §1.21; SpringerResolutionAndCharacteristicCycles §2.1; GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | §2.1 is the Lie-algebra resolution `g̃ → g`; §6.4 calls `G̃_B` its group version and cites it for nothing else |
| §6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3; FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands §1.7; GeometricRepresentationCategories §1.1; ReductiveGroups §6A.4 | yes | yes | |
| §7.1 | FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7; KloostermanSheavesAndBesselIsocrystals §1.3; GeometricSatakeAndFusion §2.4; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | the `𝔾_m` Check is in GlobalShtukasAndFunctionFieldLanglands §1.7 |
| §7.2 | ReductiveGroups Layer 7b; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.4 | NilpotentOrbits Layer 1; EndoscopicTransferAndUnitaryTraceComparison §3.1; GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes | |
| §7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 (open head); EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| §7.6 | QuasicoherentSheavesOnPrestacks §2.2; EnhancedDerivedSheaves E5:presentability.2; AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | |
| §7.7 | VirtualFundamentalClass §0.2; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2; EnhancedDerivedSheaves E5:presentability.1, E5:presentability.2; LanglandsParameterStacks §§1.16, 1.17 | yes | yes | |
| §7.9 | EnhancedDerivedSheaves E5:presentability.3; ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| §7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2, 7.4; EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |

For the sections no repair touched since the second round, "states what is used" rests on the headings read now and on the bodies as the earlier rounds read them.

**The supplier addition.** The unit `### 0.2 The completed path algebra` was reviewed as part of the work. Layer 0 of RepresentationTheory/QuiverRepresentations on main has the single unit `### 0.1`, followed by its Examples; `0.2` is free and mentioned nowhere in that README; the unit takes the heading form of `0.1`, has a `*Needs:*` line, no record line and no gap. It is stated for every finite quiver over a field. Its locators (DWZ08, Definition 2.2, (2.2), (2.3), §2 and Proposition 2.4) are ones this README gives. Its statements were recomputed (table above). No roadmap on main or at an open head states the completed path algebra of a quiver: the only other text with those words, AnabelianGeometryAndNonabelianChabauty, means a completed tensor algebra of a universal connection. The second planned statement, the Hessian corank, is §5.11 of this roadmap, with the sentence that says where it belongs; RightEquivalenceOfFormalPowerSeries is an open pull request outside the merge order.

**Dependency check.** Output: `depcheck: 121 roadmaps, 565 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary; QuasicoherentSheavesOnPrestacks` (each with its pull request and head) and `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. None of the roadmaps that may not be cited as suppliers is cited.

**Duplication audit.** By object, over main and the open heads: quivers with potential (DonaldsonThomasTheoryDictionary §4.2, the uncompleted Jacobi algebra, cited; ZigzagPreprojective §6.1, cited), Jacobian algebras (the other hits, in AlgebraicTopologyPartII, are the commutative Jacobian algebra of an isolated critical point, another object), character triples (two unrelated uses of the words), rational Cherednik algebras (named once in a reference of MacdonaldParkingFunctions; DAHAQuantumInvariants treats double affine Hecke algebras and defines no rational Cherednik algebra), Schur elements (one unrelated notion in PSHAlgebras), Lusztig families, `a`-invariants and truncated induction (no owner), Lusztig series (DeligneLusztigTheory §1.8 and RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §4.8 have the geometric series; the rational series are stated only here), Jordan decomposition and Kawanaka's characters (named only as outside the scope of RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups), Springer isomorphisms, the inductive conditions, the spherical Hecke category, constant term and Eisenstein functors, restricted local systems (no owner), nilpotent singular support (LanglandsParameterStacks §§1.16–1.17 on classical parameter stacks, cited in §7.8; ModularityAndLanglandsExtensions consumes it), `IndCoh` (LanglandsParameterStacks, cited), strong actions (the words in RepresentationTheory/SmoothBanachRepresentations mean something else). No second owner. The overlap computation lists no pull request that changes this roadmap, drops an id it cites or adds the id it adds. Ownership against the open pull requests was checked through the search of their heads.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, ModularCharactersAndBlocksPartII; the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups places Lusztig's Jordan decomposition and Kawanaka's characters outside its scope, and this roadmap owns them; the Alperin–McKay predicate is ModularCharactersAndBlocksPartII's and the inductive conditions this roadmap's.

Downstream use: the inductive McKay condition as Cabanes and Späth state it (the filed entry), 6 clauses: Sylow subgroup and `Aut(X)_S` → Mathlib `Sylow`, `MulAut`; `Irr_{ℓ′}` → §3.4; action on characters → ModularCharactersAndBlocksPartII §1.1; `X ⋊ Γ_χ` → Mathlib `SemidirectProduct`; `≥_c` → §3.2 on §3.1; equivariant bijection → §3.5.

Downstream use: "the reduced part of a quiver with potential is well defined" (the filed entries of Casals and Gao), 5 clauses: completed path algebra → the unit RepresentationTheory/QuiverRepresentations §0.2; cyclic equivalence → §5.1; right-equivalence and direct sum → §5.4; trivial and reduced → §§5.5, 5.6; existence and uniqueness → §5.7, written in Lean in the package's file with no hypothesis the README lacks.

Downstream use: "a category with a strong `G((t))`-action carries an action of `D(Gr_G)^{G[[t]]}` on its `G[[t]]`-invariants" (the filed entry of Raskin and Yang), 4 clauses: `D^*(G((t)))` and strong action → §6.5; invariants → §6.5 with §6.2; `D(Gr_G)^{G[[t]]}` → §7.1; the action → the target of §6.5 for `K = G[[t]]`, whose Levi decomposition §6.5 gives.

Filed text: 28 sections compared; departures: none. Three statements differ from their filed wording and each is a recorded correction in the reports of the earlier rounds: the reduced part (`corrected: F02`), zero singular support (`corrected: F03`) and convolution (`corrected: F01`). The filed locator GlobalShtukasAndFunctionFieldLanglands §1.5 in the convolution Check is carried as §1.7, a plain slip the earlier reports record (the `𝔾_m` Check stands in §1.7; §1.5 is on fusion). The filed Hessian citation is carried as §5.11. The last repair touched the filed entries on parabolic induction, the inductive Alperin–McKay condition, restricted local systems and nilpotent singular support only as its report says, and each still carries its filed statement. The filed text (board issue 41466) names no end goal, and the Summary names none.

Source independence: 16 passages compared with 9 sources (Lus03, BDT20, Ruh22, CS26, Ruh25, DWZ08, BW25, AG15, AGKRRV), none shared beyond what the mathematics forces (the clauses of Ruh22, Definitions 1.1, 1.6 and 1.8, and of CS26, Definition 2.7; the conditions (KD1) and (KD2) of BDT20, Definition 6.1, which are formulas; eight words and a formula defining the restricted local system prestack in AGKRRV, §1.4.2, which the filed entry also has); largest share DWZ08, 50 of 271 citations by key; contents compared with DWZ08: independent (only Layer 5 draws on it; several sections of the README fall in each of its Sections 3 and 4; §§5.11–5.12 are not in it; §5.9 stands before §5.10 against the source's order; the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025), Raskin and Yang (2024) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as the manifest's DOIs and the arXiv headers of the texts read give them, not opened at the publishers.

## Not verifiable

- Lus84 (§§4.1, 4.2), DM20 (§11.5, Definition 11.1.10), GM20 (Definition 1.5.17, Theorem 2.6.22) and Car85 (Chapter 4) are recorded as uncertified: the recursive definition of families and the general existence of Jordan decompositions were checked on instances only.
- The published versions of the sources: every text read is the arXiv version the manifest records.
- The sections outside the seeded sample that no repair touched since they were last read (§§2.1–2.4, 4.1–4.2, 5.8, 6.2, 6.3, 6.5, 7.2–7.4, 7.6, 7.7, 7.9, 7.10) were recomputed on their Checks where the table says so; their locators rest on the earlier rounds' readings.
- `Representation.finrank_dvd_card` was not reopened this round.
- Automatic checks set aside as false positives: the citation `QuiverRepresentations §0.2` reported as found nowhere is the unit this package adds.

## Source issues

- **Misprint** in AGKRRV at §H.1.2: the source says `F ∈ Shv(F)` and speaks of irreducible components of constructible sub-objects; it should be `F ∈ Shv(Y)` and the components of the singular supports of those sub-objects; affects nothing.

## For the human reviewers

- §5.7 states the splitting theorem with loops, over any field of characteristic other than 2 and any finite quiver, as this roadmap's own target; the refereed sources read state it without loops (DWZ08, Theorem 4.6) and for one vertex over `ℂ` (BW25, Theorem 4.5).
- §6.5 states as a target that `D(H/K)^K` is monoidal and acts on `C^K` for `K` with a Levi decomposition; no source read states it in this form (Ber17, Ber21, RY24 give the ingredients).
- AGKRRV, GLC1, EM10, DG16, Gec17 and FGV01 are listed in the References as arXiv preprints; the venues on the `Scope:` line come from the manifest's DOIs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "12b470cfc50d91c530c26606811995dac0ebf20b", "job": "REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
