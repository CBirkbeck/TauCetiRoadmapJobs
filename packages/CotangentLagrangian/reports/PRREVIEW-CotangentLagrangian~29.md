# Review of CotangentLagrangian (pull request #6794 at 4c201a8)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 48 changed lines since `bca30b5`. I checked the new §2.5 (linear Lagrangians, the Maslov index of a triple, its four-term identity and the group cocycle) and the added reference line. The mathematics of §2.5 is correct: the form, its symmetry, the Check, the four-term identity and the cocycle identity were all recomputed. It needs changes because of two duplications. The index it defines is the inertia index that WrappedFukayaCategoriesDictionary §9.4 already owns on `main`, and its opening paragraph defines again the linear predicates that Tau Ceti has and §2.3 of this README records. There are also two small corrections and four format notes; nothing is left for a human to decide.

## R01 (P2) — The Maslov index μ of §2.5 is the inertia index τ that WrappedFukayaCategoriesDictionary §9.4 already states on `main`, so the triple index now has two owners

An implementer would build the signature of a Lagrangian triple twice, with its invariance, alternation, vanishing, direct-sum and sign-reversal laws, under two names and with no stated comparison; the two consumers of this pull request would then use an index that the sheaf side of the library cannot recognise as its own. WrappedFukayaCategoriesDictionary §9.4 ("The inertia index of three Lagrangians", on `main`) defines τ(λ₁, λ₂, λ₃) as the signature of `σ(x₁,x₂) + σ(x₂,x₃) + σ(x₃,x₁)` on `λ₁ × λ₂ × λ₃`, and asks for invariance under symplectic isomorphisms, additivity under direct sums, sign change with σ, alternation and vanishing when two entries agree; it carries the four-term identity as a cited fact and compares τ with Tau Ceti's `LinearMap.BilinForm.lerayForm`. §2.5 asks for the same five laws for μ, the signature of `B(a,b) = ω(a₂,b₁)` on `(λ₁+λ₂)∩λ₃`. The two integers are equal: on the triple of the Check, `(ℝe₁, ℝe₂, ℝ(e₁+e₂))` with `ω(e₁,e₂) = 1`, §2.5 gives μ = −1 and §9.4's own Check gives τ = −1 (`q = ab − bc − ca`, eigenvalues of twice its matrix 2, −1, −1); and an exact rational computation on 4500 random triples of Lagrangians in ℚ², ℚ⁴ and ℚ⁶, most of them not pairwise transverse, gave μ = τ every time. §2.5 cites neither §9.4 nor the Leray form.

§2.5 cannot simply cite §9.4, because WrappedFukayaCategoriesDictionary takes §§1.2, 2.2 and 2.3 of this roadmap and the citation would close a cycle. The repair that keeps one owner is to state the new material where §9.4 can be cited: in ModularFunctorsAndAnomalyReconstruction itself, or as a section added at the end of Layer 9 of WrappedFukayaCategoriesDictionary. That section cites §9.4 for τ and its laws and states only what §9.4 lacks: the model on `(λ₁+λ₂)∩λ₃` with the equality μ = τ, a proof of the four-term identity (which §9.4 only cites), the group cocycle with its normalisation, the central extension and the change of base Lagrangian, and the rational-to-real comparison. The two consumers of this pull request then cite that section instead of §2.5.

## R02 (P2) — The opening paragraph of §2.5 asks to define symplectic orthogonals and Lagrangian subspaces, which Tau Ceti already has and §2.3 of this README already records

Read as written, the paragraph (lines 679–685) produces a further copy of definitions the library has, and the `*Needs:*` line, which names Mathlib only, confirms that reading: "define symplectic orthogonal subspaces and Lagrangians λ=λ⊥. Develop dimension, symplectic-isomorphism transport … lemmas." Over ℝ these are `TauCeti.SymplecticForm.orthogonal`, `TauCeti.SymplecticForm.IsLagrangian` and `TauCeti.SymplecticForm.IsLagrangian.two_mul_finrank` (`TauCeti/Geometry/Symplectic/Lagrangian/Basic.lean`), which §2.3 lists by name at lines 601–607. Over any field, ℚ included, Tau Ceti states the Lagrangian condition as `B.orthogonal L = L` for a nondegenerate reflexive `B : LinearMap.BilinForm K W`; `LinearMap.BilinForm.lerayForm` and its isometry invariance `LinearMap.BilinForm.lerayForm_map` (`TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.lean`) are stated for exactly that predicate, with triples that need not be transverse.

Smallest change: replace "define … and Lagrangians λ=λ⊥. Develop dimension, symplectic-isomorphism transport" by a citation of §2.3 and of these declarations, name them in the `*Needs:*` line, and keep as targets only what the library lacks (the orthogonal direct sum, the reversal of the form, and the comparison of a rational form with its real extension).

## C01 — The Source line of §2.5 gives no place in Gilmer–Masbaum, and that paper does not contain the four-term identity

A reader cannot find "the finite-dimensional Maslov definition" by that name. In arXiv:0912.4706v3 the definition of Lagrangians and of μ is the first paragraph of §2 (p. 4); the sign change under odd permutations and the vanishing for a repeated Lagrangian are Lemma 2.1; the cocycle `μ(λ, gλ, (g∘f)λ)` is formula (2) of §3 and formula (14) of §8. The paper states neither the four-term identity nor direct-sum additivity: for associativity of gluing it refers, after formula (1), to Walker and to Turaev's book. So the central identity of §2.5 has no locator. With R01 repaired it has one already on `main` (Kashiwara–Schapira, Theorem A.3.2, as §9.4 cites it).

The same line names Andersen–Ueno, which the References of this README do not list. The convention it means is their Definition 2.5 and the paragraph after it (arXiv:math/0611087v1, §2), where the cocycle is `σ((f₁f₂)L, f₁L, L)`: the triple of §2.5 in reverse order, as the line says.

## C02 — Two laws of §2.5 are named but not stated: "orientation reversal" and "a symplectic group action"

An implementer has to guess both statements. "Orientation reversal" is a surface term; for a vector space the law is that the index computed with −ω is −μ(λ₁, λ₂, λ₃) (B becomes −B). "For a symplectic group action and fixed L" should say: a group G acting on V by linear maps preserving ω, with c : G × G → ℤ. With those words the identity `c(fg,h) + c(f,g) = c(g,h) + c(f,gh)` is exactly Mathlib's `groupCohomology.IsCocycle₂` for the trivial action, and it follows from the four-term identity with `(L₀, L₁, L₂, L₃) = (L, fL, fgL, fghL)` and invariance.

## N01 — The `*Needs:*` line of §2.5 names `QuadraticForm.sigPos` and `QuadraticForm.sigNeg`, which do not exist under those names at the pin

At the pinned Mathlib the declarations are `sigPos` and `sigNeg`, in the root namespace, in `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`; `QuadraticForm.sigPos` is an unknown constant. They are defined over any linearly ordered commutative ring and for degenerate forms, so μ can be written over ℚ directly and the radical quotient is not needed for the definition. The library names in the line would also be in code font, as elsewhere in the README.

## N02 — Layer 2's Dependencies, the scope paragraph and the guide to the layers do not mention §2.5

"Within the layer, §2.1 needs §2.0 and §2.4 needs §2.1; §2.2 and §2.3 need neither" (line 739) and "This roadmap owns …" (line 1265) list every other section of the layer. If §2.5 stays, a clause in each would place it.

## N03 — Untouched text: `Suggested.lean` uses a name the pinned Mathlib deprecates

`contMDiff_subtype_val` occurs at twelve places (lines 122–296); the pin asks for `contMDiff_subtypeVal`. The file still elaborates, and these are its only warnings besides `sorry`.

## N04 — Untouched text: two points of form in Layer 4

The anchor line before the Layer 4 heading (line 1001) is linked from no roadmap. In §4.1 (line 1029) the differential is written `η − r*η` where the target of the same section has `η − r*(i*η)`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.5: B(a,b) = ω(a₂,b₁) on (λ₁+λ₂)∩λ₃ is well defined | shift a₁, a₂ by c ∈ λ₁∩λ₂; shift b₁, b₂ likewise | ω(a₂−c, b₁) − ω(a₂, b₁) = −ω(c, b₁) = 0 (c, b₁ ∈ λ₁); ω(a₂, c) = 0 (both in λ₂) | true | none |
| §2.5: B is symmetric | a, b ∈ λ₃ | 0 = ω(a,b) = ω(a₁,b₂) + ω(a₂,b₁), so ω(a₂,b₁) = ω(b₂,a₁) | true | none |
| §2.5 Check: μ(ℝe₁, ℝe₂, ℝ(e₁+e₂)) = −1 | ω = xy′ − yx′; a = e₁+e₂ | B(a,a) = ω(e₂,e₁) = −1; opposite order ω(e₁,e₂) = +1 | true and separating | none |
| §2.5 Check: equal Lagrangians give 0 with W ≠ 0 | λ₁=λ₃; λ₂=λ₃; λ₁=λ₂ | W = λ₃ ≠ 0 with a₂ = 0; W = λ₃ with b₁ = 0; W = λ∩λ₃ with a₂ = 0: B = 0 each time | true | none |
| §2.5: odd permutation changes the sign | 4500 exact rational triples, n = 1, 2, 3 | μ(λ₂,λ₁,λ₃) = μ(λ₁,λ₃,λ₂) = −μ(λ₁,λ₂,λ₃) in all | true; GilmerMasbaum Lemma 2.1 | none |
| §2.5: four-term identity | 4500 exact rational quadruples, degenerate ones included; μ ranged over −3…3 | alternating sum = 0 in all | true | locator: C01 |
| §2.5: c(f,g) = μ(L, fL, fgL) is a normalised 2-cocycle | (L₀,…,L₃) = (L, fL, fgL, fghL) | four-term sum = c(g,h) − c(fg,h) + c(f,gh) − c(f,g); c(1,g) = μ(L,L,gL) = 0, c(g,1) = μ(L,gL,gL) = 0 | true; equals `IsCocycle₂` with trivial action | wording: C02 |
| §2.5: reversal of the form | ω ↦ −ω | B ↦ −B, μ ↦ −μ | true | wording: C02 |
| R01: μ against τ of WrappedFukayaCategoriesDictionary §9.4 | the Check triple; 4500 exact rational triples | −1 and −1; μ = τ in all 4500 | same invariant | R01 |
| R02: predicates of the first paragraph | Tau Ceti at the pin | `SymplecticForm.orthogonal`, `IsLagrangian`, `IsLagrangian.two_mul_finrank` over ℝ; `B.orthogonal L = L` with `lerayForm`, `lerayForm_map` over a field | already in the library | R02 |
| Reference line 1589 | arXiv:0912.4706v3 | title, authors and identifier agree with the paper's first page | true; names only what §2.5 cites | none |
| Source line: Andersen–Ueno's order | arXiv:math/0611087v1 Definition 2.5 and after | their cocycle σ((f₁f₂)L, f₁L, L); §2.5's μ(L, fL, fgL) | reversed triple, as stated | reference missing: C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | no other roadmap (its `*Needs:*` names Mathlib only) | — | — | the uncited owners are R01 and R02 |

- Source locators checked against the text: 5. GilmerMasbaum §2 first paragraph (lines 166–172), Lemma 2.1 (lines 174–175), formula (1) and the associativity remark (lines 212–227), formula (2) (lines 302–305), formula (14) (line 680); AndersenUeno Definition 2.5 and the cocycle after it (lines 295–306).
- Library declarations opened at the pins: 9. Mathlib `sigPos`, `sigNeg` (`LinearAlgebra/QuadraticForm/Signature.lean`), `groupCohomology.IsCocycle₂` (`RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`); Tau Ceti `SymplecticForm`, `SymplecticForm.orthogonal`, `SymplecticForm.IsLagrangian`, `SymplecticForm.IsLagrangian.two_mul_finrank`, `LinearMap.BilinForm.lerayForm`, `LinearMap.BilinForm.lerayForm_map`. All were elaborated with `#check` in a probe file.
- Cross-roadmap citations resolved: none in §2.5. WrappedFukayaCategoriesDictionary §9.4 was read on `main`, with its `*Needs:*` lines citing CotangentLagrangian §§1.2, 2.2 and 2.3.
- Placement and record: §2.5 follows §2.4, the layer's last unit, before Examples, as a heading of the same level with the next free id; no old line changed; the 4 layers and every item of the merge base stand. The section carries no record line and no gap.
- Automatic checks: the targeted build passes. Dependency check: `depcheck: 41 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside this folder the pull request changes only the folders named as its own.
- Elaboration: `lake env lean` on `Suggested.lean` gives 8 `declaration uses sorry` warnings and 12 deprecation warnings (N03), no error. The Lean file is unchanged, so the binder comparison and the one-tactic probe were not repeated.
- Headlines and the pull request's text: the change touches no headline and no Lean declaration. The description's sentence on this folder ("§2.5: the actual finite-dimensional Maslov form/signature, four-term identity and normalized integer cocycle") agrees with the head.
- Previous review: it was of another pull request's change to this folder and had no findings, so there is nothing to repair. Two of its format notes are in untouched text and still hold (N04).

Overlap check: read ContactGeometry, IntegrableSystems and HamiltonianReduction on `main` and the open HamiltonianSystems and SymplecticGeometry: nothing shared with §2.5. A search by object of `main` and every open head found the triple index in WrappedFukayaCategoriesDictionary §9.4 (owner on `main`; R01) and the Leray form of a triple in MetaplecticAutomorphicForms §2.4 with Tau Ceti's `lerayForm` (owner of the Leray cocycle; cited by §9.4, not restated by §2.5).

Source independence: changed passages only: 3 passages compared with 2 sources (the definition of Lagrangians and of the form, and the cocycle, with GilmerMasbaum §§2–3 and 8; the convention sentence with AndersenUeno §2), none shared beyond the formula, which can be written one way only. Largest share CannasDaSilvaLSG, named on 17 of the 21 lines that cite a source (Gotay 2, Gilmer–Masbaum 2). Contents not compared: the change adds a section, not a layer.

Research link: Layer 4 is Weinstein's Lagrangian neighbourhood theorem (1971) and Gotay's coisotropic embedding theorem (1982), consumed by FukayaTheory and HeegaardFloer. The new §2.5 is the Maslov index of Walker and Turaev as used by Gilmer–Masbaum (2011) for extended mapping class groups and TQFT. This rests on the README's sources and on GilmerMasbaum §§1–3.

Downstream use: not run again; this is a review of the change, and the change touches no headline statement.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
