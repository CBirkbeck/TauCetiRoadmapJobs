# Review of DufloMoore (pull request #5334 at 66b79fc)
Folder: `TauCetiRoadmap/RepresentationTheory/DufloMoore/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The orthogonality identity, the slot and window order, the direction and exponent of the modular factor, the uniqueness argument and the scalar case were recomputed and agree between the README, its three Checks, `Suggested.lean` and the pinned Tau Ceti declarations. There are two small corrections (no statement carries a locator into the one reference; two Lean theorems are stated under fewer hypotheses than the README gives them) and three format notes, none blocking. The Duflo–Moore paper could not be read from a legal place, so its numbering, hypotheses and wording are left to the human reviewers.

## C01 — No statement carries a locator: the only citation is the whole paper

A reader who wants to compare the hypotheses of §2.1 (one square-integrable coefficient, regular left Haar measure, no countability assumption on the group) or the weight of the covariance in §2.2 with the source has 35 pages to search, and the README's convention `(R_g)_*μ = δ(g)μ` is the inverse of the classical modular function, so the comparison is not immediate. The References section gives the article and its page range, 209–243, and §§2.1–2.3 and Layer 1 give no theorem number or page.

Add, at the claim in §2.1 and in §2.2, the theorem number and printed page of the Duflo–Moore statement used, with a clause saying how the source's operator and modular function correspond to `C` and `δ` here. For §2.3 the unimodular statement already has a locator in the repository: Goodman–de la Harpe–Jones §3.3, pp. 142–148, as cited by VonNeumannAlgebras Layer 9 and by the pinned `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree`. I could not read the Duflo–Moore text, so I name no number for it.

## C02 — `covariance` and `scalar_of_hasFormalDegree` are stated without irreducibility, which the README makes a standing hypothesis

The README says "All layers use the hypotheses in the summary", so §2.2 and §2.3 read as statements about an irreducible unitary representation, while in `Suggested.lean` `covariance` assumes unitarity and strong continuity only, and `scalar_of_hasFormalDegree` assumes neither irreducibility nor unitarity. An implementer cannot tell which generality is meant.

Both Lean statements are true as written. For `covariance`: right translation by `g` scales the squared L² norm of a coefficient by `δ(g)`, so the domain is invariant and `δ(g)^(−1/2) π(g)⁻¹ C π(g)` is a positive self-adjoint operator with the same domain and the same form `⟨C v, C u⟩`; the uniqueness argument of §2.1 uses only these, not Schur's lemma. For the scalar theorem: the pinned `HasFormalDegree.integral_conj_inner_mul_inner` gives `⟨C v, C u⟩ = ⟨v, u⟩ / d` on all of H, so `C² = d⁻¹`. Also `[Nontrivial H]` in `covariance` is not needed: for `H = 0` the claim is `(0, 0) ∈ C.graph`. Either say in §2.2 and §2.3 that these two results hold for any operator with the four properties of §2.1, without irreducibility, or say in the two docstrings that the Lean form is the more general one.

## N01 — TeX delimiters and macros throughout the README

The Conventions, Layer 1 and §§2.1–2.3 write mathematics between dollar signs, in a `~~~math` block (§2.1) and a double-dollar display (§2.2), with `\int`, `\overline`, `\qquad`, `^{1/2}`, `x^{-1}`, `\sqrt n`. The house style is Unicode, with inline code spans or indented code blocks for formulas, as the other roadmaps of the family do.

## N02 — The Lean file and the README cannot be matched by name

The README names none of `IsDufloMoore`, `existsUnique_dufloMoore`, `covariance`, `scalar_of_hasFormalDegree`; `existsUnique_dufloMoore` and `scalar_of_hasFormalDegree` have no docstring; the module docstring does not say that the file states the headline theorems and that all of them are statable. The supplier contracts abbreviate module names (`Continuous.GraphSpace` for `TauCeti.RepresentationTheory.Continuous.GraphSpace`, and likewise the four others), so a search for them as written finds nothing.

## N03 — The one-coefficient criterion of Layer 1 would sharpen the acceptance test

`existsUnique_dufloMoore` assumes one square-integrable coefficient of `u` but its conclusion does not say that `u` itself lies in the domain. The criterion is statable at the pins (hypotheses as in `existsUnique_dufloMoore` without `u ≠ 0`, conclusion `u ∈ π.squareIntegrableVectors μ`; it elaborates), and it is the step the pinned library lacks: `squareIntegrableVectors_eq_top` there needs an inversion-invariant measure. Stating it would be a natural fourth theorem.

## Questions for the author

- Does the Duflo–Moore theorem you cite assume a separable (second countable) group? The README states §2.1 for every locally compact group with a regular left Haar measure. The route given (closed graph by almost-everywhere subsequences, Schur, polar decomposition, the regular-Haar right-translation formula) uses no countability, so the statement stands on the route; if the source is narrower, §2.1 should say that the general case is by this route. I could not read the paper.
- VonNeumannAlgebras V10.ClosedOperators states the polar decomposition "to arbitrary densely defined closed operators T" without saying whether T may map between two Hilbert spaces; §2.1 applies it to a map from the representation space to L². Is the two-space form what that unit is meant to supply? Its statement (T*T positive self-adjoint, `D(T) = D((T*T)^(1/2))`, partial isometry between the closures of the ranges) reads without restriction, and Mathlib's `LinearPMap.adjoint` is between two spaces, so I raise nothing; a clause in the contract saying which form is used would settle it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `W_u a(x)=⟨π(x)u,a⟩`, slots | u ↦ iu, a ↦ ia | `⟨π(x)iu,a⟩ = −i W`, `⟨π(x)u,ia⟩ = i W`: conjugate-linear in u, linear in a | agrees | none |
| Conventions: `(R_g)_*μ=δ(g)μ` against Mathlib | pinned `map_right_mul_eq_modularCharacter_smul_of_regular` | `map (· * g) μ = modularCharacter g • μ`, regular Haar | same convention | none |
| Layer 1 criterion (seeded target of 2.1's domain) | fixed u, signal map a ↦ W_u a | `W_u(π(g)a)(x) = W_u a(g⁻¹x)`: intertwines with left translation; first graph projection P, `PP* = c`, `c ≠ 0` so P onto | sound | none |
| Layer 1 invariance and density | window π(g)u | `W_{π(g)u}a(x) = W_u a(xg)`, squared norm `δ(g)‖W_u a‖²` finite | sound | none |
| 2.1 orthogonality (seeded) | trivial group, mass 1, C = 1, u=1, v=i, a=b=1 | left `conj(1)·⟨i,1⟩ = −i`; right `⟨Cv,Cu⟩ = ⟨i,1⟩ = −i`; swapped windows give `i` | agrees with Check | none |
| 2.1 sesquilinearity | u ↦ iu; v ↦ iv | left: `i`, `−i`; right `⟨Cv,Cu⟩`: `i`, `−i` | agrees | none |
| 2.1 against Lean `IsDufloMoore.orthogonality` | same instance | `conj ⟪π g u,a⟫ * ⟪π g v,b⟫ = ⟪C v,C u⟫ * ⟪a,b⟫`: −i = −i | README = Lean | none |
| 2.1 against pinned Schur orthogonality | HasFormalDegree d, C = d^(−1/2) | pin: `⟪v₂,v₁⟫⟪w₁,w₂⟫/d` with v₁=u, v₂=v; here `⟨Cv,Cu⟩⟨a,b⟩ = ⟨v,u⟩⟨a,b⟩/d` | same order | none |
| 2.1 uniqueness | C₁, C₂ with equal domain and form | closed form `⟨C v,C u⟩` on common domain determines `C²`; positive root unique; mass c on trivial group gives `C = √c` only | sound | none |
| 2.1 definition determines object | wrong models C², C⁻¹, non-dense domain | C² gives `d⁻²` not `d⁻¹` in 2.3; Mathlib: a self-adjoint `LinearPMap` has dense domain, so junk adjoint excluded | excluded | none |
| 2.2 covariance (seeded) | affine group, g = (2,0) | `(a,b)(2,0) = (2a,b)`; pushforward of `a⁻² da db` is `2 a⁻² da db`; `‖Cπ(g)u‖² = 2‖Cu‖²`; factors √2, 1/√2 | agrees with Check and SpecialFunctionsGroupModels §0.2 | none |
| 2.2 inverse covariance | y = Cu | `π(g)y = δ^(−1/2) Cπ(g)u`, so `C⁻¹π(g)y = δ^(−1/2) π(g)C⁻¹y` | agrees | none |
| 2.2 injectivity, dense range | Cu = 0 | `W_u e = 0` a.e., continuous, Haar positive on opens: u ⊥ orbit of e, u = 0 | sound | none |
| 2.2 right Haar formula | substitution x ↦ x⁻¹ | `∫ f(x⁻¹) d(μ.inv) = ∫ f dμ`; scratch statement elaborates and reduces to this | true | none |
| 2.2 Lean `covariance` without irreducibility | H = 0; general H | H = 0: `(0,0) ∈ graph`; general: conjugate has same domain and form, equals C | true as stated | C02 |
| 2.3 scalar (seeded) | compact group, dim n, probability Haar | `∫|⟨π(g)u,v⟩|² = 1/n` for unit vectors, d = n, `C = 1/√n`, `⟨Cv,Cu⟩ = ⟨v,u⟩/n` | agrees with Check | none |
| 2.3 slot interchange | pinned `exists_hasFormalDegree` | its hypothesis fixes w₀ in the second slot; admissibility fixes u in the first; `lintegral_enorm_inner_sq_comm` needs inversion invariance | as README says | none |
| 2.3 Lean without unitarity | C everywhere defined | `⟨C²v,u⟩ = ⟨v,u⟩/d`, `(C − d^(−1/2))(C + d^(−1/2)) = 0`, second factor invertible | true as stated | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1, supplier contracts | VonNeumannAlgebras V10.ClosedOperators | yes, on main, Layer 10 | yes: positivity of T*T, `D(T)=D((T*T)^(1/2))`, polar partial isometry with initial space the closure of range of the modulus | two-space form not explicit (question) |
| Summary, 2.3, Scope | VonNeumannAlgebras Layer 9 | yes, on main | yes: formal degree relative to Haar measure, Schur orthogonality, dimension formula | realised at the pin by `ContRepresentation.HasFormalDegree` |
| 2.2 Check | SpecialFunctionsGroupModels §0.2 | yes, on main, anchor resolves | yes: `ax+b` law, left density `a⁻² da db`, `map (· * (2,0)) μ_L = 2 μ_L` | used by the Check only |

- Headline theorems: existence and uniqueness with domain (2.1), modular covariance (2.2), scalar agreement (2.3); all three stated in `Suggested.lean`, none through a stand-in.
- Downstream use: Duflo–Moore orthogonality for a square-integrable irreducible unitary representation (README summary), 8 clauses: locally compact group and regular left Haar measure → Mathlib; strongly continuous, irreducible, unitary π → Tau Ceti `ContRepresentation`, `IsTopologicallyIrreducible`, `IsUnitary`; one L² coefficient → Mathlib `MemLp`; admissible windows → Tau Ceti `squareIntegrableVectors`; positive self-adjoint C with domain → Mathlib `LinearPMap`, `IsSelfAdjoint`, §2.1 through V10.ClosedOperators; mixed orthogonality → §2.1; covariance → §2.2 with `Measure.modularCharacter` and the pinned regular-Haar translation formula; scalar case → §2.3 with `HasFormalDegree`.
- Source locators checked against the text: 0 (the README gives none; the one reference could not be read).
- Library declarations opened at the pin: 14 (Tau Ceti: `squareIntegrableVectors`, `coeffLp`, `continuous_coeffLp`, `squareIntegrableVectors_eq_top`, `exists_hasFormalDegree`, `lintegral_enorm_inner_sq_comm`, `HasFormalDegree`, `HasFormalDegree.integral_conj_inner_mul_inner`, `exists_eq_smul_one`, `leftRegular`, `LinearPMap.IsEquivariant`, `LinearPMap.conj`, `map_right_mul_eq_modularCharacter_smul_of_regular`; Mathlib: `LinearPMap.adjoint` with its dense-domain remark).
- Cross-roadmap citations resolved: 3 of 3 (table above).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; VonNeumannAlgebras is earlier in the merge order and on main.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. Elaborated types compared with the README statements: no section binder lost; difference recorded in C02.
- One-tactic probe on a scratch copy (`simp`, `rfl`, `infer_instance`, `aesop`, `exact` with a field): none of the three theorems closes; no padding.
- Other changes of the pull request: the family index `TauCetiRoadmap/RepresentationTheory/README.md` only (an entry and the scope bullet on unitary representations), which the description states. The description and title agree with the head.
- Overlap check: read TimeFrequencyAnalysis (the only roadmap listed as close) and VonNeumannAlgebras Layer 9; TimeFrequencyAnalysis owns the Moyal identity for the Schrödinger representation on phase space, a different object; the scalar formal degree is owned by VonNeumannAlgebras Layer 9 and cited here; nothing shared. The 30 open roadmap heads provided hold no statement on admissible vectors, square-integrable representations or formal degrees.
- Source independence: 0 passages compared with 0 sources; largest share Duflo–Moore 1976, the only reference, 0 locators; contents not compared: the text and its table of contents could not be read.
- Research link: the headline is the orthogonality theorem of Duflo and Moore (1976) for square-integrable representations of nonunimodular groups; its unimodular case is the formal degree behind the lattice dimension formula of VonNeumannAlgebras Layer 9 (Goodman–de la Harpe–Jones §3.3). Rests on the README; the paper was not read.

## Not verifiable

- Duflo–Moore, J. Funct. Anal. 21 (1976), 209–243: the DOI resolves only to the publisher's paywalled page; no open copy was looked for elsewhere. Its theorem numbers, standing hypotheses and conventions were not checked; the statements were verified by computation and against the pinned library instead.

## Source issues

- none

## For the human reviewers

- Not tested: the roadmap's only reference, Duflo–Moore 1976, could not be read (publisher paywall), so neither its wording nor its arrangement was compared with the README; the README has two layers and cites no section of it.
- Scope: the family index replaces "Finite and compact groups only, on the unitary side" by a bullet admitting square-integrable representations of locally compact groups (`TauCetiRoadmap/RepresentationTheory/README.md`, the scope list); widening the family's scope is yours to approve.
