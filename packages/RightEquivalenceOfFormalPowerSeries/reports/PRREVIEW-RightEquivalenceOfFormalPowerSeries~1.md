# Review of RightEquivalenceOfFormalPowerSeries (pull request #4675 at 839fb32)

**Verdict:** needs changes

**Summary.** Needs changes, for two findings. The formal inverse function theorem of 1.2 and its linear-part matrix are already owned, in greater generality, by the open roadmap FormalLagrangeInversion (pull request #4333), so the object has two owners; and two sentences outside the layers assert more than is true (the Summary's normal-form bullet without `f ∈ 𝔪²`, and `J(x²y)` in characteristic 2). All twelve statements, the identities (D1) and (D2) and every Check were recomputed and hold as stated in the layers. There are six small corrections and three format notes, none blocking; three points are left for the human reviewers.

## R01 (P2) — The formal inverse function theorem of 1.2 and the matrix `linearPart` are owned by the open roadmap FormalLagrangeInversion, which states them over any commutative ring

Two roadmaps would each build the same theorem, and an implementer of either cannot tell which statement the library is to carry. FormalLagrangeInversion (pull request #4333, opened before this one) owns in its Layer 3 "`jacobianAtZero`, the inverse and implicit function theorems" (its Scope and ownership, README line 855). Its 3.1 defines `jacobianAtZero g` as the matrix `[xⱼ] gᵢ` with the chain rule at `0`; its `Suggested.lean` body is `Matrix.of fun i j ↦ coeff (Finsupp.single j 1) (g i)`, the same as `linearPart` here (`Suggested.lean` line 45). Its 3.2 (README line 280, `existsUnique_subst_inverse_iff`) says: over a commutative ring, a family with zero constant coefficients in finitely many variables has a two-sided compositional inverse, then unique, exactly when its Jacobian at `0` is invertible. Target 1.2 here (README lines 105–107) is that theorem over a field, rephrased as the existence of an automorphism, and its route re-proves it. Its 3.3 is the one-unknown formal implicit function theorem that the "Implicit function" step of 3.2 here rebuilds from 1.2. The Scope paragraph on prior formalization and the pull request's description do not mention that roadmap.

The smallest change: cite FormalLagrangeInversion 3.1 and 3.2 in 1.2 (it is a new roadmap in an open pull request, so it may be a supplier), and keep as this roadmap's own target only what that roadmap does not state: over a field, a substitution with a two-sided compositional inverse is a `K`-algebra automorphism of `K⟦x⟧`, and conversely by 1.1. Say in Conventions that the linear part is that roadmap's Jacobian at the origin (the local definition may stay in `Suggested.lean` so that 1.2 is statable), add a `### From FormalLagrangeInversion` contract, and where the route of 3.2 needs one unknown, cite its 3.3.

## R02 (P2) — Two sentences outside the layers are false as written: the Summary's normal-form bullet lacks `f ∈ 𝔪²`, and `J(x²y) = (xy, x²)` fails in characteristic 2

A reader who takes the Summary as the statement of 4.2 gets a false theorem. The fourth headline bullet (README lines 23–25) says "A germ of corank at most one with finite Milnor number `μ` is right equivalent to `∑ aᵢxᵢ²` or to …", with no condition on `f`, while 4.2 and 4.3 assume `f ∈ 𝔪²`. For `f = 1 + x²` in one variable over `ℚ`: `H(f) = (2)`, corank `0`, `J(f) = (x)`, `μ = 1`; but every `φ(a x²)` has constant term `0` (1.1), so `f` is right equivalent to no `a x²`. The other three bullets carry `f ∈ 𝔪²`; add it to this one (both sentences of the bullet).

In the Examples of Layer 1 (line 160), "For `f = x²y`, `J(f) = (xy, x²)`" is stated for the standing field `K`; in characteristic 2, `∂ₓf = 2xy = 0` and `J(f) = (x²)`. The conclusion `J(f) ⊆ (x)`, `μ = ⊤` holds in every characteristic. Write `J(f) = (2xy, x²) ⊆ (x)`.

## C01 — Pinned Tau Ceti already has the one-variable cases of 1.1 and 1.2 and the root lemma of 3.1; they are not cited, and "neither pin has it" holds only in several variables

At the pin, `PowerSeries.algHom_eq_substAlgHom` (`TauCeti/RingTheory/PowerSeries/Substitution.lean`) proves that an algebra map `σ` of one-variable series with `σ X` substitutable is the substitution of `σ X`; `TauCeti.FormalCoordinate.substAlgEquiv_ofAlgEquiv` and `TauCeti.FormalCoordinate.substAlgEquivMulEquiv` (`TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`) identify the automorphisms of `K⟦X⟧` over a field with the series of zero constant term and nonzero linear coefficient, which is 1.1 and 1.2 for `n = 1`; and `PowerSeries.exists_pow_eq_of_constantCoeff_eq_pow` (`TauCeti/RingTheory/PowerSeries/Hensel.lean`) is the root lemma of 3.1 in one variable under the same hypothesis `(n : K) ≠ 0`. Since 3.1 lives on `MvPowerSeries Unit K`, which is `PowerSeries K`, its route is then two citations and a line.

Add these to "From Tau Ceti", say in 1.1, 1.2 and 3.1 that the one-variable case is in the library, and narrow the sentence of Scope (line 519) to "neither pin has it in several variables". The root lemma in several variables, which 3.2 uses, would be clearer as its own item than inside the route of 3.1.

## C02 — The hypothesis `char K ≠ 2` of 3.4 is not needed

By (D2), the six `5 × 5` minors are `discr P` times `−3c, 6b, −9a, −9d, 6c, −3b`; modulo 2 these are `discr P` times `c, 0, a, d, 0, b`, not all zero when `discr P ≠ 0`. So `𝔪⁴ ⊆ 𝔪² J(C)` holds in characteristic 2 as well and 2.1 gives the conclusion; the Check of 2.1 on `x³ + y³` ("characteristic not `3`") is already an instance in characteristic 2. Characteristic 3 is needed by this route: all six minors vanish, and for `C = x²y + xy²` (`discr = 1`) one gets `J(C) = (y(y − x), x(x − y)) ⊆ (x − y)`, so no `k` satisfies 2.1. Drop `h2` from `isRightEquiv_cubicPart` and "2" from the statement and route of 3.4, or say why it is kept.

## C03 — In `isDetermined_of_pow_le_mul_jacobianIdeal`, `hf0 : f ≠ 0` follows from `ho : f.order = o`

A finite order already excludes `f = 0` (`MvPowerSeries.order_eq_top_iff`), so one of the two hypotheses can go, or the docstring can say that `hf0` is kept for readability.

## C04 — The corollary "finite `μ` implies `(2μ + 2 − o)`-determined" in 2.1 rests on a bound that no target, supplier or pinned declaration provides, and "see Scope" leads nowhere

In 2.1 (lines 176–179) the bound `𝔪^μ ⊆ J(f)` is "not a target here, see Scope", but the list "Not treated here" does not name it; it appears only as something PaperLib proves, which "no route here uses". The corollary is the form in which the criterion is usually applied, and it is statable now (a statement with hypotheses `f ∈ 𝔪²`, `f.order = o`, `milnorNumber f = μ` and conclusion `IsDetermined (2 * μ + 2 - o) f` elaborates against the file). Either make the bound a short target of Layer 1 (the chain `𝔪^i + J(f)` and Nakayama; Greuel, p. 13) with the corollary under 2.1, or list the bound under "Not treated here" and say the corollary is conditional on it.

## C05 — The passage between series free of `S` and `K⟦xⱼ : j ∉ S⟧`, and the extension of an automorphism by the identity, are used by four routes and one statement but are nowhere a target

Conventions say the series free of `S` are "identified with" `K⟦xⱼ : j ∉ S⟧`; 3.3 restates its conclusion through that identification; the routes of 4.2 and 4.3 apply 3.1 (stated on `MvPowerSeries Unit K`) and 3.4 (stated on `MvPowerSeries (Fin 2) K`) "in `B`" inside `K⟦x_σ⟧` and extend "by the identity on `S` (1.2)"; the Summary's real statement in `n` variables needs the same step to combine 4.3 with 3.5. An implementer has to invent this interface. State it once as an item (for an injection `e` of variables, `rename e` identifies `K⟦x_τ⟧` with the series free of the complement of its range, and an automorphism of `K⟦x_τ⟧` extends to one of `K⟦x_σ⟧` fixing the other variables and commuting with `rename e`), and list it in the `*Needs:*` lines of 3.2, 3.3, 4.2 and 4.3.

## C06 — The pull request's description does not name FormalLagrangeInversion and says the pins lack the inverse function theorem without qualification

"nothing in pinned Mathlib, the roadmaps on main or the intentions board" leaves out the open roadmaps, where FormalLagrangeInversion states the theorem of 1.2 (R01); "neither pin has it" is true in several variables only (C01). Once R01 is repaired the description should say: "Target 1.2 cites FormalLagrangeInversion 3.1–3.2 (open pull request) for the compositional inverse and adds the passage to automorphisms; this roadmap is placed after it in the merge order. Pinned Tau Ceti has the one-variable case (`TauCeti.FormalCoordinate.substAlgEquivMulEquiv`)."

## N01 — The paragraph of 1.2 on "Tau Ceti main after the pin" (lines 134–138) narrates a state of the library that the pin does not show; "once the pin includes it, that step is a citation" will be out of date. Cite the declarations when the pin has them, or drop the paragraph.

## N02 — The module docstring of `Suggested.lean` does not say that `README.md` is the roadmap and that every headline theorem is stated; it could say both in one sentence.

## N03 — The route of 2.1 uses `bᵢ` both for the coefficients of one step and for the limit `xᵢ + bᵢ`; another letter for the limit would avoid the clash.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| (D1), (D2) | 200 random integer points `(a,b,c,d,L)`; minors in the stated order | `discr(C∘L) = det⁶·discr`; `4×4` det `= −3·discr`; minors `= discr·(−3c,6b,−9a,−9d,6c,−3b)` | hold | none |
| 1.1 | `σ = ∅`; `n = 1`; route without continuity | `φ(xᵢ) − c` unit for `c ≠ 0` forces constant term `0`; `φ(r) − ψ(r) ∈ 𝔪^k` | holds | C01 |
| 1.2 | `a = x + x²`; `a = x²`; `σ = ∅` | inverse `x − x² + 2x³ − 5x⁴`; linear part `0`, not surjective; empty det `1` | holds | R01, C01 |
| 1.3 | `x² + y²`, `x³ + y³`, `x²y`; `f = xᵖ` in char `p` | `μ = 1, 4, ⊤`; `J = 0` both sides; `(∂ᵢaⱼ)(0) = L(a)ᵀ` | holds | R02 (example) |
| 2.1 | `x³+y³` (`k=2,o=3`); `x⁴` (`k=3`); `x²` char ≠ 2; `x²y`; `σ = ∅`; orders 0, 1 | `3`-, `4`-, `2`-determined; `x⁴ ≁ x⁵`; no `k`; `o ≤ k+1` so no truncation; `o + 2M = N + 2` | holds; BGM Thm 2.1(a) agrees | C03, C04 |
| 3.1 | `x² + x³` over `ℝ`, over `𝔽₂`; `m = 0` | equivalent to `x²`; not (odd exponent); `m = 0` excluded by `(m:K) ≠ 0` | holds | C01 |
| 3.2 | `x² + xy + y³`; `f = 0`; Step B line by line | rank `2`, `g = 0`; `S = ∅`; `∂ᵢh₁ = τ(F)`, `k = xᵢu`, `u(0) = aᵢ` | holds | R01, C05 |
| 3.3 | route against Greuel Prop. 2.7(1) | degree-2 part `∑aᵢlᵢ² = q`; det of `(Fᵢ, φⱼ)` is `2^|S| det L(φ)` | holds | C05 |
| 3.4 | `x³−3xy²`, `x³+y³`, `x²y+y³`, `x²y`; char 2; char 3 | discr `108, −27, −4, 0`; minors mod 2 `discr·(c,0,a,d,0,b)`; mod 3 all `0` | holds; char 2 not needed | C02 |
| 3.5 | models; `x³ + 3xy² + x⁴` | `⟨1,0,−3,0⟩` discr `108 > 0` (three real lines); `⟨1,0,0,1⟩` `−27 < 0`; example `−108` | holds, signs agree with `Cubic.discr` | none |
| 4.1 | `σ = ∅`; `G = f`; `κ = ∅`; step `e → e+1` | `Φ = id, α = G`; trivial; residual after step `= 0` modulo `(t)^(e+2)` | holds; tangent space is `J(f)`, not `𝔪J(f)`, as `Φ` need not fix `0` | none |
| 4.2 | `x² + xy³`; `σ = ∅`; `x³` (`n = 1`); `1 + x²` | `μ = 5`, `a = 1`, `c = −1/4`; `μ = 1`, first case; `μ = 2`, `c x³`; fails without `f ∈ 𝔪²` | layer statement holds | R02 |
| 4.3 | `x³+y³+z²`; `x²y+y⁴`; `x³+y³+z³`; `t = 2, 3` | corank `2`, `μ = 4`; `μ = 5`, discr `0`; `μ = 8`; bound `1 + t(t+1)/2 = 4, 7` | holds | C05 |
| Layer 4 examples | `x⁴`, `x³`, `x³+y³`, `x³−3xy²` | `𝔪/J` spanned by `x,x²`; `x`; `x,y,xy`; `x,y,x²` | hold | none |

- Source locators checked against the text: 15 (BGM: Theorem 2.1(a) p. 4, proof pp. 4–6, Lemma 2.2 pp. 6–7, Remark 2.3(a), Corollary 2.4, Theorem 2.5; Greuel: Definitions 1.1–1.2, p. 6, p. 13, footnote 7 p. 25, Theorem 1.14, Theorem 2.4 pp. 20–21, Theorem 2.6(1) pp. 22 and 26, Proposition 2.7(1) pp. 22–24). All agree with the README.
- Library declarations opened at the pins: 17 in Mathlib (all of "From Mathlib", with `Cubic.discr` and `Cubic.discr_eq_prod_three_roots` in `Mathlib/Algebra/CubicDiscriminant.lean`), 6 in Tau Ceti (`MvPowerSeries.pderiv_subst`, `TauCeti.exists_parametric_morse_normal_form`, and the four of C01). No Milnor number, Jacobian ideal of a series, right equivalence or determinacy at either pin.
- Cross-roadmap citations resolved: none are made; the three roadmaps named in Scope exist on main.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else. Elaborated signatures compared with the README: no binder lost, generality equal.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`) on a copy: none of the 12 theorems closes; no padding.
- Downstream use: BGM determinacy criterion, 4 clauses: `f ≠ 0, f ∈ 𝔪²` → Mathlib `IsLocalRing.maximalIdeal`; order → `MvPowerSeries.order`; `𝔪^(k+2) ⊆ 𝔪²J(f)` → `jacobianIdeal`; conclusion → `IsDetermined`, `IsRightEquiv`.
- Downstream use: splitting lemma with uniqueness, 5 clauses: `char ≠ 2` → `ringChar`; rank → `hessian`; free of `S` → `IsFreeOf`; equivalence → `IsRightEquiv`; "in the remaining variables" → 3.3's automorphism fixing `S` (identification: C05). Normal forms with `μ ≤ 4`, 4 clauses: corank → `corank`; `μ` → `milnorNumber`; cubic and discriminant → `cubicForm`, `Cubic.discr`; transport from `Fin 2` → C05.

Overlap check: read FormalLagrangeInversion, HadamardProductsAndDFiniteSeries (the two closest open roadmaps; no roadmap on main is listed as close), and on main KhovanovHomology §7.5, AlgebraicTopologyPartII and LefschetzPencilsAndVanishingCycles where the same words occur; the formal inverse function theorem and the linear-part matrix are shared with FormalLagrangeInversion, owner FormalLagrangeInversion 3.1–3.2 (R01); nothing else shared (the Milnor numbers of AlgebraicTopologyPartII are those of complex polynomials, the determinacy of KhovanovHomology is smooth).

Source independence: 15 locators and 6 further passages (the definition of determinacy, the routes of 2.1, 3.3 and 4.1, the docstring of `exists_inducing_of_span`, the Summary's splitting lemma) compared with 2 sources, none shared beyond formula-forced runs of about six words; the routes of 3.3 and 4.1 keep the notation and step order of Greuel's proofs in the roadmap's own sentences; largest share Greuel, 9 of 15 locators; contents compared with Greuel: independent (its §1 covers Layers 1–2 among much else, its §2 has unfoldings before the splitting lemma, the normal forms of Layers 3–4 are not a section of it).

Research link: Layer 2 is the determinacy bound of Boubakri, Greuel and Markwig (2012); Layers 3–4 are the splitting lemma and unfolding theorem as in Greuel (2026, after Greuel and Pfister 2025), prerequisites of the classification of right simple singularities in positive characteristic (Greuel §4). Rests on the two sources read.

## Not verifiable

- The PaperLib declarations and file names listed in Scope (google-deepmind/formal-papers at `91adefe`): the repository was not opened; no statement here depends on them.
- The claim in 1.2 that Tau Ceti main has `TauCeti/RingTheory/MvPowerSeries/ImplicitFunction.lean`: the pinned Tau Ceti has no such file, and a later state was not read.
- The existence proof of the splitting lemma in Greuel and Pfister (cited by Greuel, p. 26): not read; the README gives its own proof and does not rely on it.
- LeanSearch near-matches: the service did not answer; the pins were searched by object instead.

## Source issues

- **Misprint** in Greuel at Corollary 2.8(1), printed page 23: the source says the residual part is unique up to right equivalence in the ring of the variables from index `2l+1` on; it should be from index `k+1` on, as `l` belongs to the characteristic-2 case; affects nothing.

## For the human reviewers

- Scope: the source with most locators, Greuel, arXiv:2602.02042v2 (February 2026), is a survey preprint; the other source (Boubakri, Greuel, Markwig, Rev. Mat. Complut. 2012) is refereed. Whether the subject is in scope is yours to decide.
- Licence: the README credits PaperLib (google-deepmind/formal-papers, Apache-2.0) with a formalised formal inverse function theorem; that repository was not opened, so `Suggested.lean` was not compared with it. The names the README lists differ from this file's.
- Wording: the routes of 3.3 and 4.1 follow Greuel's proofs (Proposition 2.7, Theorem 2.4) step by step with his notation, in different sentences; judged an idea, not an expression, and marked "Route (Greuel)".
