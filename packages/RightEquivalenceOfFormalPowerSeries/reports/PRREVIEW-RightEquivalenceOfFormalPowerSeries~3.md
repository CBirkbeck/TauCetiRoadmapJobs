# Review of RightEquivalenceOfFormalPowerSeries (pull request #4675 at f078015)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the formal inverse function theorem is now taken from FormalLagrangeInversion 3.1–3.2, and the two false sentences are corrected), and the statements added since (1.4, 1.5, 1.6, and 3.4 without `char K ≠ 2`) were recomputed and hold, as do (D1), (D2) and every Check. There are four small corrections and one format note, none blocking; three points are left for the human reviewers.

## C01 — Target 2.1 is stated for "any field" but cites only [BGM], whose standing assumption is an algebraically closed field

A reader who opens the source finds a narrower hypothesis than the target's (README line 250: "Let `K` be any field", then "Source: [BGM], Theorem 2.1(a), p. 4"). [BGM] says in the first sentence of its Introduction that `K` is algebraically closed throughout (BGM line 19). The statement is true as written: the route of 2.1 nowhere uses algebraic closedness (checked step by step: `𝔪^(N+p) = 𝔪^(M+p−2) 𝔪^(k+2)`, the order bound `o + 2(M+p−1) = N + 2p`, the limit), and Greuel, Theorem 1.10(1), p. 11, states the same bound for an arbitrary real valued field (Greuel line 368).

Add "Greuel, Theorem 1.10(1), p. 11, for an arbitrary field" to the source sentence of 2.1, or say that [BGM] assume `K` algebraically closed and that the proof does not use it. The Check of 3.4 already restricts its use of [BGM], Theorem 2.5(a) to an algebraically closed field.

## C02 — In the Examples of Layer 3 the sentence on `x² + y³` names no field, and it fails in characteristics 2 and 3

The sentences before and after it begin "Over `ℝ`", this one (lines 462–464) does not: "`x² + y³` (two variables) splits with `S = {x}`, `g = y³`; by 3.1 any `x² + c y³ + (higher terms in y)` with `c ≠ 0` has the residual part right equivalent to `c y³`". In characteristic 3, `y³ + y⁴` is not right equivalent to `y³` (`φ(y³) = φ(y)³` has only exponents divisible by 3); in characteristic 2, `H(x² + y³) = 0`, so the rank is `0` and not `|S| = 1`. Write "Over `ℝ`" (or "in characteristic not 2 or 3") in that sentence. The Examples of Layer 4 name characteristic `0` once, for `x⁴`; `J(x³ + y³) = (x², y²)` and `J(x³ − 3xy²) = (x² − y², xy)` later in the paragraph need it too, so "throughout this paragraph" after it would settle the same doubt there.

## C03 — The hypotheses `f ∈ 𝔪²` and `gᵢ ∈ 𝔪` of 4.1 are not used by its route

The route of 4.1 uses only `G(x, 0) = f` and the spanning hypothesis: the order-0 solution, the decomposition of `h_ν − h_ν(0)`, the congruence `∂ᵢG(Φ, t) ≡ ∂ᵢf` and the limit never use `hf` or `hg` (`Suggested.lean` lines 218–219). They are the hypotheses of Greuel, Theorem 2.4, where `𝔪/J(f)` and a basis of it are meant. Either drop them from `exists_inducing_of_span`, or say in 4.1 that they are kept to match the source and are not needed.

## C04 — One sentence of the pull request's description describes a credit the head no longer contains

"finding PaperLib's formal inverse function theorem and Tau Ceti main's identity-linear-part inverse, now credited": the README at this head credits PaperLib but has no sentence on an inverse function theorem of Tau Ceti main (the paragraph of 1.2 that named it is gone). The text that would be right: "finding PaperLib's formal inverse function theorem, now credited; the inverse function theorem is taken from FormalLagrangeInversion".

## N01 — The Summary's real normal form in `n` variables (elliptic or hyperbolic umbilic plus a quadratic form) appears only as the last sentence of the route of 4.3; it is statable (it elaborates against the file with the conclusion of `classification_corank_two` and the two models of `real_umbilics`), and would be clearer as a stated corollary of 4.3 with its own sentence.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Previous R01 (two owners of the inverse function theorem) | README 1.2, Conventions, contracts; FormalLagrangeInversion 3.1, 3.2 at its head | "is FormalLagrangeInversion 3.2; what is proved here is the passage between such inverses and automorphisms"; names and hypotheses of the contract match | repaired | none |
| Previous R02 (two false sentences) | Summary bullet 4; Layer 1 Examples | both sentences now "A germ `f ∈ 𝔪²`"; "`J(f) = (2xy, x²) ⊆ (x)`" | repaired | none |
| Previous C01–C06, N01–N03 | head text | one-variable Tau Ceti cases cited; `h2`, `hf0` dropped; 1.5 and 1.6 added; description names FormalLagrangeInversion; limit uses `cᵢ` | repaired | C04 |
| (D1), (D2) | 300 random integer points `(a,b,c,d,p,q,r,s)`, exact arithmetic | `discr(C∘L) = det⁶ discr`; `4×4` det `= −3 discr`; minors `= discr·(−3c,6b,−9a,−9d,6c,−3b)` in the stated order | hold | none |
| 1.1 | `σ = ∅`; route | `xᵢ − c` unit for `c ≠ 0` forces constant term `0`; `φ(r) − ψ(r) ∈ 𝔪^k` | holds | none |
| 1.2 | `a = x + x²`; `a = x²`; `σ = ∅` | inverse `x − x² + 2x³`; linear part `0`; empty det `1`; `L(a)L(b) = L(x) = 1` | holds | none |
| 1.3 | `x²+y²`, `x³+y³`, `x²y`; `xᵖ` in char `p` | `μ = 1, 4, ⊤`; `J = 0` both sides; `(∂ᵢaⱼ)(0) = L(a)ᵀ` | holds | none |
| 1.4 | `1 + x + y` over `ℚ`; `1 + x` over `𝔽₂`; `m = 0` | `v = 1 + (x+y)/2 − (x+y)²/8`; squares have even exponents; excluded by `(m:K) ≠ 0`; `r_{e+1} ∈ 𝔪^(j+1)` | holds | none |
| 1.5 | `x⁴`; `I = ⊤`, `d = 0`; `σ = ∅`, `I = 0` | `μ = 3`, `𝔪³ = J`, `𝔪² ⊄ J`; `𝔪⁰ ⊆ ⊤`; length `1`, `𝔪 = 0` | holds | none |
| 1.6 | `τ = ∅`; `y ↦ y + y²` in `{x, y}` | constants, `φ = id`; `φ'(rename e pⱼ) = rename e (ψ⁻¹ψ xⱼ) = x_{e j}` | holds | none |
| 2.1 | `x³+y³` (`k=2,o=3`); `x⁴`; `x²`; `x²y`; `σ = ∅` | `3`-, `4`-, `2`-determined; `x⁴ ≁ x⁵`; no `k`; vacuous; `o ≤ k+1` so no truncated subtraction | holds; BGM Thm 2.1(a), Greuel Thm 1.10 agree | C01 |
| 2.1 corollary (finite `μ`) | composed 2.1 with 1.5 in Lean | `𝔪^(μ+2) = 𝔪²𝔪^μ ⊆ 𝔪²J(f)`; four-line proof elaborates | holds | none |
| 3.1 | `x²+x³` over `ℝ`, `𝔽₂` | `ρ(c xᵐ) = c xᵐvᵐ = f`; not equivalent over `𝔽₂` | holds | none |
| 3.2 | `x²+xy+y³`; `f = 0`; Step B | rank `2`, `g = 0`; `S = ∅`; `∂ᵢh₁ = τ(F)`, `k = xᵢu`, `u(0) = aᵢ`, `ρ(aᵢxᵢ²+h') = h₁` | holds | none |
| 3.3 | `S = ∅`; `S` all; route against Greuel Prop. 2.7(1) | trivial; `g₀ = g₁ = 0`; det of `(Fᵢ, φⱼ)` is `2^|S| det L(φ)` | holds | none |
| 3.4 | discriminants; char 2; char 3 with `x²y+xy²` | `108, −27, −4, 0`; minors mod 2 `discr·(c,0,a,d,0,b)`; `discr = 1`, `J ⊆ (x−y)` | holds without `char ≠ 2`; fails in char 3 as the Check says | none |
| 3.5 | models; `x³+3xy²+x⁴` | `⟨1,0,−3,0⟩`: `108 > 0`; `⟨1,0,0,1⟩`: `−27 < 0` (both by `norm_num`); example `−108` | holds | none |
| 4.1 | `σ = ∅`; `G = f`; `κ = ∅`; step `e → e+1` | `α = G`; trivial; residual `0` modulo `(t)^(e+2)`; `hf`, `hg` unused | holds | C03 |
| 4.2 | `x²+xy³`; `σ = ∅`; `x³`, `n = 1` | `μ = 5`, `a = 1`, `c = −1/4`; `μ = 1`, first case; `μ = 2`, `c x³` | holds | none |
| 4.3 | `x³+y³+z²`; `x²y+y⁴`; `x³+y³+z³`; `t = 2, 3` | corank `2`, `μ = 4`; `μ = 5`, discr `0`; `μ = 8`; bound `4, 7` | holds | N01 |
| Examples, Layers 3–4 | `y³+y⁴` in char 3; `x²+y³` in char 2; `𝔪/J` for `x⁴`, `x³+y³`, `x³−3xy²` | not equivalent to `y³`; Hessian `0`; spanned by `x,x²`; `x,y,xy`; `x,y,x²` | hold over the fields meant | C02 |

- Source locators checked against the text: 16 (BGM: Theorem 2.1(a) p. 4, proof pp. 4–6, Lemma 2.2 pp. 6–7, Remark 2.3(a), Corollary 2.4, Theorem 2.5(a); Greuel: Definitions 1.1–1.2, p. 6, Theorem 1.10, p. 13, Theorem 1.14, Theorem 2.4 pp. 20–21, Theorem 2.6(1) pp. 22 and 26, Proposition 2.7(1) pp. 22–24, footnote 7 p. 25). All agree, with C01.
- Library declarations opened at the pins: 25 in Mathlib (all of "From Mathlib", `Cubic.discr` in `Mathlib/Algebra/CubicDiscriminant.lean` with the README's formula), 8 in Tau Ceti (all of "From Tau Ceti" and `TauCeti.exists_parametric_morse_normal_form`). No Milnor number, Jacobian ideal of a series, right equivalence, determinacy, several-variable root lemma or colength bound at either pin.
- Cross-roadmap citations resolved: 4, all into FormalLagrangeInversion at its open head (`jacobianAtZero`, `jacobianAtZero_X`, `jacobianAtZero_subst`, `existsUnique_subst_inverse_iff`); definition body, binders and hypotheses agree with the contract.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else. `#check @name` for all 26 declarations compared with the README: no binder lost, generality equal.
- One-tactic probe (`rfl`, `simp`, `trivial`, `infer_instance`) on a copy: none of the 16 theorems closes; no padding.
- Downstream use: BGM determinacy criterion, 4 clauses: `f ∈ 𝔪²` → Mathlib `IsLocalRing.maximalIdeal`; order → `MvPowerSeries.order`; `𝔪^(k+2) ⊆ 𝔪²J(f)` → `jacobianIdeal`; conclusion → `IsDetermined`, `IsRightEquiv`. Splitting lemma with uniqueness, 5 clauses: `char ≠ 2` → `ringChar`; rank → `hessian`; free of `S` → `IsFreeOf`; equivalence → `IsRightEquiv`; "in the remaining variables" → 1.6 and the automorphism of 3.3.
- Downstream use: normal forms with `μ ≤ 4` over `ℝ`, 5 clauses: corank → `corank`; `μ` → `milnorNumber`; cubic and discriminant → `cubicForm`, `Cubic.discr`; transport from `Fin 2` → 1.6; real models → 3.5 (scratch statement elaborates; N01).

Overlap check: read FormalLagrangeInversion, LambertWFunction, HadamardProductsAndDFiniteSeries, BellPolynomialsAndRiordanArrays (open) and FormalLaurentPuiseux (main); the Jacobian at the origin and the formal inverse function theorem are shared with FormalLagrangeInversion, owner FormalLagrangeInversion 3.1–3.2, cited here; the one-variable automorphisms of `K⟦t⟧` are FormalLaurentPuiseux 1.4, cited here through the pinned Tau Ceti declarations; nothing else shared (the Milnor numbers of AlgebraicTopologyPartII are those of complex polynomials, the determinacy of KhovanovHomology 7.5 is smooth, the roots of FormalLagrangeInversion 1.3 are in one variable over `ℚ`-algebras).

Source independence: 16 locators and 5 further passages (the definition of determinacy, the routes of 2.1, 3.3 and 4.1, the docstring of `exists_inducing_of_span`) compared with 2 sources, none shared beyond formula-forced runs of about six words; the routes of 3.3 and 4.1 keep the notation and step order of Greuel's proofs in the roadmap's own sentences; largest share Greuel, 9 of 16 locators; contents compared with Greuel: independent (its §1 covers Layers 1–2 among much else, its §2 has unfoldings before the splitting lemma, the normal forms of Layers 3–4 are not a section of it).

Research link: Layer 2 is the determinacy bound of Boubakri, Greuel and Markwig (2012); Layers 3–4 are the splitting lemma and unfolding theorem as in Greuel (2026), prerequisites of the classification of right simple singularities in positive characteristic (Greuel §4). Rests on the two sources read.

## Not verifiable

- The PaperLib declarations and file names listed in Scope (google-deepmind/formal-papers at `91adefe`): the repository was not opened; no statement here depends on them.
- The existence proof of the splitting lemma in the article Greuel refers to (p. 26): not read; the README gives its own proof and does not rely on it.
- LeanSearch near-matches: the service did not answer; the pins were searched by object instead.

## Source issues

- **Misprint** in Greuel at Corollary 2.8(1), printed page 23: the source says the residual part is unique up to right equivalence in the ring of the variables from index `2l+1` on; it should be from index `k+1` on, as `l` belongs to the characteristic-2 case; affects nothing.

## For the human reviewers

- Scope: the source with most locators, Greuel, arXiv:2602.02042v2 (February 2026), is a survey preprint; the other source (Boubakri, Greuel, Markwig, Rev. Mat. Complut. 2012) is refereed. Whether the subject is in scope is yours to decide.
- Licence: the README credits PaperLib (google-deepmind/formal-papers, Apache-2.0) with related formalisations; that repository was not opened, so `Suggested.lean` was not compared with it. The names the README lists differ from this file's.
- Wording: the routes of 3.3 and 4.1 follow Greuel's proofs (Proposition 2.7, Theorem 2.4) step by step with his notation, in different sentences; judged an idea, not an expression.
