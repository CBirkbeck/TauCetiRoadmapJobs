# Review of TensorEndomorphismLocalizations (pull request #6764 at ac909ef)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: `Suggested.lean` states none of the roadmap's headline theorems and does not say which of them cannot be stated at the pins; its only declaration is the first isomorphism theorem for algebras, which mentions no object of the roadmap. The mathematics of all ten sections was recomputed and agrees with Galindo–Rowell–Ruan, Sections 2–3, on every instance tried; no false statement was found. There are six small corrections and four format notes, none blocking. Three points are left for the human reviewers (the main source is a preprint of December 2026, and how closely Layers 1–3 track its proof).

## R01 (P2) — The Lean file states the first isomorphism theorem for algebras in place of the roadmap's theorems, and names no headline as not statable

An implementer who takes `TauCetiRoadmap/TensorEndomorphismLocalizations/Suggested.lean` as the acceptance test would be done after proving a fact about arbitrary algebras `A`, `B`, `D` over a commutative ring: `image_factor_of_equal_kernel` (line 22) has no braided category, no object X, no space W, no operator R and no trace in its statement, and its docstring says the braid representations "specialize this statement". It is the factorisation of `g` through `A/ker f ≃ range f`: a trial proof starting from `Ideal.quotientKerAlgEquivOfSurjective` applied to `f.rangeRestrict` and `Ideal.Quotient.liftₐ` elaborates at the pin up to the three routine side goals. The module docstring (lines 4–11) calls the file a "prototype" and lists no headline.

The README's headlines are: the injective unital maps `Φₙ : End(Xⁿ) → End(Wⁿ)` with `Φₙ₊ₖ(u⊗v) = Φₙ(u)⊗Φₖ(v)` and the trace identity (§§2.1–2.2); that `(W, Φ₂(c_X,X))` is a localization with `dim W = a·D_A` (§3.1); the least dimension `(a/g)·D_A` (§3.2); the adjoint-preserving version (§4.1). The smallest repair is in the docstring: name each of these and the carrier it lacks at the pins. As far as I could check, these are: the tensor-power braid representation `Bₙ → Aut(Xⁿ)` (a target of BraidImageFiniteness §0.1, not in Tau Ceti at the pin), a Yang–Baxter interface (the pinned Mathlib has no `YangBaxterEquation`), and the copower `K⊙U`. Then either state on the pinned carriers what is statable, or state nothing. A candidate that uses only `TauCeti.frobeniusPerronDim` (in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`) and Mathlib's `BraidedCategory` is the arithmetic statement of §0.3: if `FPdim(X)²` is an integer, every simple summand of a tensor power of `X⊗X̄` has integer dimension. The algebra-kernel fact can stay in §0.1 as the README target it already is.

## C01 — The README's statements carry almost no locators, and the main source is cited by labels a reader cannot find

Only §0.3 gives a locator at a claim (EGNO Lemma 3.5.6, which I confirmed). The reference list cites Galindo–Rowell–Ruan by `def:localization`, `lem:unique-trace`, `thm:sufficiency` and `prop:least-dim`; these are labels of the TeX source and are printed nowhere in arXiv:2611.27972v2. The numbers printed there are: Definition 2.1 (localization, §0.1), §2.1 with EGNO Corollary 4.11.4 (positive powers, §0.2), Lemma 2.5 (uniqueness of the trace, §0.2), Lemma 2.3 (integrality of `⟨X⊗X̄⟩`, §0.3), Lemma 3.2 (§1.1), Lemma 3.3 (§1.2 and the unitary choice in §4.1), Theorem 3.1 with its equations (5) and (6) (§§2.1–3.1), Proposition 3.4 (§3.2). Galindo–Hong–Rowell is cited with no locator: the definition is its Definition 1.2 and the quotient formulation its Proposition 4.12. The EGNO list gives §§9.4–9.5, while integral and weakly integral categories are §9.6 (Definition 9.6.1), and §4.11 is missing.

Would you put these numbers at the claims and in the reference list?

## C02 — In §1.2 the index set of `K_i`, `L_i` is not stated, and "zero `K_i` blocks" do not occur

Line 165 defines `K_i = Hom(i,U)` and `L_i = ℂ^{d_i}` without saying which simples i runs over. Over the simples of the whole category `ℂ^{d_i}` is meaningless when `d_i` is not an integer (i = σ in Ising); over `Irr(A)`, which is what the dimension count `dim W = a·D_A` uses, `U ≃ aH` gives `dim K_i = a·d_i > 0` for every i, so the instruction on line 174 to treat "zero `K_i` blocks" refers to nothing. Say `i ∈ Irr(A)` on line 165, and drop the zero-block clause or say which construction (for instance a different index set) produces one.

## C03 — The third sentence of §0.1 is garbled and reads as building again what the first sentence imports

Lines 77–78: "Construct the categorical representation and its linear extension of the categorical representation." The first sentence of the section takes the representation `Bₙ → Aut(Xⁿ)` from BraidImageFiniteness §0.1, which does state it. What this roadmap adds is the linear extension: "Construct the linear extension `ℂ[Bₙ] → End(Xⁿ)` of that representation."

## C04 — The Yang–Baxter names in the Conventions do not exist at the pinned Mathlib

Lines 56–61 write `LinearMap.YangBaxterEquation`, `rTensorMid`, `lTensorMid` and `BraidedVectorSpace` in code font and say to supply them "wherever absent at the pin". A search of the pinned Mathlib finds none of the four, so all of them are absent, and a reader cannot tell a library name from a proposal. Say plainly that these are proposed names for an interface §0.1 builds, and replace "wherever absent" by the fact.

## C05 — §4.1 leaves open who proves that the braiding of a unitary fusion category is unitary

Lines 264–266 ask for a proof "if it is not already supplied", and the contracts repeat "where needed". I found no roadmap on main that states this theorem (CategoricalOperatorAlgebras speaks of unitary half-braidings in the centre, not of this result), so the condition resolves one way: state it as a target of §4.1, with its locator (Galindo, Theorem 3.2, confirmed), and say so in the scope section.

## C06 — The integral-summand lemma of §0.3 is a statement about fusion rings and the README does not say where it belongs

EGNO Lemma 3.5.6 is stated for a fusion ring, and BasedRingsAndFusionGradings §3.3 uses it in its proof of the square-class grading without stating it as a target. Stating it here is right while that roadmap is still a pull request; add the sentence that it belongs to BasedRingsAndFusionGradings, Layer 3, so that it is moved rather than proved twice.

## N01 — TeX subscripts and superscripts outside code spans

`⊕_{i∈Irr(A)}`, `1_{L_i}`, `M^{n+1}`, `W^{n−1}` and the like on lines 136, 165–167, 184–193: put each formula in a code span.

## N02 — A pull-request number and the word "active" in the Conventions

Line 57 links a Mathlib pull request by number and line 326 repeats the number; the text will be out of date when that pull request merges or closes. Describe the interface instead.

## N03 — The reference list repeats one truncated line three times

Lines 335–337 are the same half-entry for Galindo–Rowell–Ruan; keep one.

## N04 — Form of the Lean file

The namespace is `TauCeti.TensorEndomorphismLocalizationPrototype` rather than `TauCetiRoadmap.TensorEndomorphismLocalizations`; the module docstring has no title line; the README never mentions `image_factor_of_equal_kernel`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 kernels are algebra kernels (Check) | B₂ ≃ ℤ, σ↦ζ and σ↦ζ², ζ³=1 primitive | group kernels 3ℤ and 3ℤ; σ−ζ ↦ 0 and ζ²−ζ ≠ 0 | Check true | none |
| §0.1 Check X = 1 | W = ℂ, R = 1 | both representations trivial; kernel = augmentation ideal, quotient ℂ | true | none |
| §0.1 kernel equality ⇔ injective map on the image | first isomorphism theorem; GHR Prop. 4.12 (GHR line 551) | `A/ker f ≃ range f`, `g` factors, injective iff kernels equal | true | C03 |
| §0.2 uniqueness of the normalized trace | Ising X = σ (period 2, h = 2); Fibonacci τ | H = σ² = 1+ψ, G = [[1,1],[1,1]] primitive, Perron vector (1,1) = (d₁,d_ψ); GRR Lemma 2.5 (line 364) | true; positivity on idempotents needed | C01 |
| §0.2 `Tr_FP(u⊗v) = Tr_FP(u)·Tr_FP(v)` | minimal idempotents e_S, e_T | d(S⊗T) = d_S·d_T; bilinear and tracial in each slot | true | none |
| §0.3 integral summands | Fibonacci: a+bφ ∈ ℤ forces b = 0; Ising: 1+ψ dim 2, summands 1, 1 | conjugates satisfy \|g(d_i)\| ≤ d_i, sum fixed ⇒ d_i rational; EGNO Lemma 3.5.6 (line 3318) | true | C06 |
| §0.3 `H⊗U ≃ d_U·H` | A = {1,ψ}, U = ψ | H = 1+ψ, H⊗ψ = ψ+1 = 1·H | true | none |
| §1.1 `[N:Y] = d_Y·d_X`, divisibility by `a·s` | Ising σ (a=1, s=2); pointed X | N = (1+ψ)⊗σ = 2σ, d_σ·d_σ = 2, as = 2, M = σ; pointed: N = M = X̄ | true | none |
| §1.1 `M⊗X ≃ aH`, `M⊗U ≃ d_U·M` | Ising | σ⊗σ = 1+ψ = H; σ⊗ψ = σ | true | none |
| §1.2 `dim W = a·D_A`, π injective | Ising; pointed | K₁, K_ψ of dim 1, L of dim 1, W of dim 2 = 1·2; pointed W = ℂ | true | C02 |
| §2.1 block identity, source and target of αₙ | n = 1, k = 1 | `W²⊙M → W⊙(M²⊗X) → M⊗(W⊙M)⊗X → M³⊗X²`; equals the recursive step; GRR (5) (line 465) | true | none |
| §2.2 trace identity | n = 1, u = 1_X; Ising n = 2, e onto 1 | w/w = 1 = d_X/d_X; Tr Φ₂(e) = 4·1/2 = 2 | true | none |
| §3.1 multiplicities `wⁿ·d_i/d_Xⁿ` | Ising n=1 (i=σ), n=2 (i=1, ψ) | 2·√2/√2 = 2; 4·1/2 = 2, 2: total 4 = dim W² | integers, consistent | none |
| §3.1 Check pointed and Ising | d_X = 1; d_X = √2 | A = Vec, D_A = 1, w = 1, R scalar; D_A = 2, w = 2 | Check true | none |
| §3.2 `g ∣ a`, classification, least dimension | Ising P = σ; P = c·M₀ | unit occurs a times in g·(M₀⊗X); `a²s·P ≃ k·a·s·g·M₀` ⇒ P = (kg/a)·M₀; dim = (ca/g)·D_A, least at c = 1 | true; GRR Prop. 3.4 (line 523) | none |
| §4.1 adjoints, R unitary | Galindo Thm 3.2 (line 134); GRR Lemma 3.3 | braiding of a unitary fusion category is unitary; αₙ unitary ⇒ Φₙ(u†) = Φₙ(u)† | true | C05 |
| `image_factor_of_equal_kernel` | zero ring A; f = g; kernels unequal | φ = 0 map on the zero algebra; φ = inclusion; hypothesis fails | true, not a headline | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | BraidImageFiniteness §0.1 | yes, at the head of its open pull request | yes: `Bₙ → Aut(Tₙ(X))`, reparenthesisation, braided-functor transport | group level only; the linear extension is built here |
| §0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5 | yes, on main | yes: finite models, exact tensoring and duality, positive multiplicative FP character | — |
| §0.2 | BasedRingsAndFusionGradings §§1.1–1.2, 3.1–3.2 | yes, at the head of its open pull request | yes: unique positive character, algebraic integrality, faithful and universal gradings | the route of GRR Lemma 2.5 needs no grading |
| §0.3 | BasedRingsAndFusionGradings §§1.2, 3.3 | yes | yes: algebraic integers, square classes and weak integrality | C06 |
| §4.1 | CategoricalOperatorAlgebras CA1a, CA2a | yes, on main | yes: dagger and C*-categories, unitary tensor structure and duality | braiding unitarity is not there (C05) |

- Source locators checked against the text: 13 (GRR Definition 2.1, Lemmas 2.3, 2.5, 3.2, 3.3, Theorem 3.1, equations (5), (6), Proposition 3.4; EGNO Lemma 3.5.6 and contents of §§3.3, 3.5, 4.5, 4.14, 9.4–9.6; Galindo Theorem 3.2; GHR Proposition 4.12).
- Library declarations opened at the pin: `TauCeti.BraidGroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`), `TauCeti.frobeniusPerronDim` and `TauCeti.SplitK0.frobeniusPerronChar` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), `Ideal.quotientKerAlgEquivOfSurjective`; no `YangBaxterEquation`, `BraidedVectorSpace` or `rTensorMid` in the pinned Mathlib.
- Cross-roadmap citations resolved: 5 rows above, all found; AccessibleTensorTowersAndCompactReconstruction (open) cites §§0.1, 0.2, 3.1, 4.1 of this roadmap and owns none of them.
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. The 21 local edges of the Needs lines were recounted and are acyclic.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; the elaborated type of its one declaration keeps all seven instance binders. One-tactic probe: `simp` makes no progress; the statement follows from the first isomorphism theorem in a few lines.
- Automatic checks: two failed, both about form and both real (N01, N02).
- Overlap check: read AccessibleTensorTowersAndCompactReconstruction, WeaklyGroupTheoreticalBraidImages, BraidImageFiniteness, BasedRingsAndFusionGradings, FiniteTensorAndExactModuleCategories; the tensor-power braid representation is owned by BraidImageFiniteness and cited; the FP character by FiniteTensorAndExactModuleCategories and cited; localization necessity by AccessibleTensorTowersAndCompactReconstruction, which cites this roadmap; nothing else shared.
- Downstream use: the sufficiency theorem (GRR Theorem 3.1; consumed by AccessibleTensorTowersAndCompactReconstruction §§7.1–7.2), 9 clauses: braided fusion category → Conventions, Mathlib, FiniteTensorAndExactModuleCategories §§0.1–0.2; FPdim → its §0.5; a√s → §0.3; A = ⟨X⊗X̄⟩ → §§0.2–0.3; W → §1.2; Φₙ injective unital → §2.1; tensor and trace identities → §2.2; braid representation and kernels → BraidImageFiniteness §0.1 with §§0.1, 3.1; unitary case → §4.1 with CategoricalOperatorAlgebras CA1a, CA2a.
- Downstream use: uniqueness of the normalized positive trace (consumed by AccessibleTensorTowersAndCompactReconstruction §0.2), 4 clauses: tower End(Xⁿ) with u ↦ u⊗1_X → §0.2; normalized, tracial → §0.2; nonnegative on idempotents → §0.2; value d_S/d_Xⁿ on minimal idempotents → Conventions and §0.2. In Lean: neither statement is in `Suggested.lean` (R01).

Source independence: 13 passages compared with 4 sources, none shared beyond five consecutive words ("is a rational algebraic integer"); largest share EGNO, 7 of 13 locators, then GRR, 5; contents compared with GRR Sections 2–3 (the text the plan rests on) and EGNO: ten sections against seven subsections, not one to one (§§2.1 and 2.5 merge into 0.2, §3.3 splits into 2.1, 2.2, 3.1, the unitary clauses are gathered in Layer 4), the order of Layers 1–3 forced by the Needs lines 1.2→1.1, 2.1→1.2, 2.2→2.1, 3.1→2.2, 3.2→3.1; notation and the step order inside §§1.1–2.1 are the source's (see the human reviewers' section).

Research link: Sections 0.1–4.1 are the sufficiency half (Theorem 3.1 and Proposition 3.4) of the Rowell–Wang localization conjecture as proved by Galindo, Rowell and Ruan (arXiv, 2026); the open roadmap AccessibleTensorTowersAndCompactReconstruction uses them for the necessity half. Rests on the source read and on the README.

## Not verifiable

- The Mathlib pull request the Conventions describe (its `YangBaxterEquation` shape and that its `BraidedVectorSpace` does not ask for invertibility): not at the pin, and not read.
- Rowell–Wang (the conjecture and their Theorem 4.5), which GRR cites and the README does not: not read.

## Source issues

- none

## For the human reviewers

- Scope: the headline theorems are stated only in arXiv:2611.27972v2 (Galindo–Rowell–Ruan, v2 dated 15 December 2026), an unrefereed preprint; the supporting sources (EGNO 2015, Galindo 2014, Galindo–Hong–Rowell 2013) are published.
- Licence: §§1.1, 1.2 and 2.1 follow the proofs of GRR Lemmas 3.2, 3.3 and Theorem 3.1 step by step with the source's letters (N, M, H, U, K_i, L_i, π, η, δ, αₙ, βₙ, Φₙ); no sentence is shared. The preprint's arXiv licence was not read.
- Licence: the README (line 348) and the Lean docstring (line 10) end with "Prepared aided by Muse Spark and Codex."
