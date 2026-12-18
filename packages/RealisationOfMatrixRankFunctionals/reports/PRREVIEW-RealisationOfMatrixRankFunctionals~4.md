# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at dda98bc)

**Verdict:** accepted

**Summary.** Accepted with no findings: this is an incremental re-review of the 130 lines changed since e4af498, all of which put a section sign before a citation of ContinuousRankLatticesAndFiltrations and change no statement. Every such citation resolves to a section of that roadmap at its open head that states what is used, and none of the signs landed on one of this roadmap's own sections 9.1–9.4. Two format notes, neither blocking (one carried over). The licence of three structures that match the source field by field is left to the human reviewers.

## N01 — At R = ℤ the existentially bound module structure of the realisation theorems is not the canonical one

Carried from the previous two reviews; the text is unchanged. The Downstream consumers use 9.4 at R = ℤ. A consequence of `IsShiftPreorderFunctional.exists_rel_colSpan_eq` written with the result type `∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℤ W) …` fails to elaborate as soon as it mentions `Submodule.pi`: Lean finds `AddCommGroup.toIntModule` where the bound instance is expected. The same statement over a general `R` elaborates. No statement changes; a line in the Conventions saying that consumers at ℤ should keep `R` general, or transport along the uniqueness of ℤ-module structures, would spare them the search.

## N02 — A few supplier sections are still cited by a bare number

After this change the first citation in each passage carries the roadmap's name and a section sign, but some later ones in the same passage are bare: "(10.2)" in the Conventions (line 27), "the correspondence of 12.3" in the API and route of 4.1–4.2 (lines 345, 364, 365), "(10.1)" in the route of 6.3 (line 558), "11.5(a) … and 11.3" in the route of 8.3 (line 918). None is ambiguous, since this roadmap has no Layer 10, 11 or 12; writing "§12.3 there" would make them uniform with the rest. Optional.

## Previous findings

The previous review had no findings (R) and no small corrections; its one format note is accounted for here.

- N01 — not repaired: no line on R = ℤ in the Conventions; carried above as a format note.

## Verified sound

The diff changes no statement; the rows are for statements the changed text cites.

| statement | instances tried | computed | other side (README, Lean or supplier) | result |
|---|---|---|---|---|
| 3.1 rank formula, by rank–nullity of ContinuousRankLatticesAndFiltrations §10.2 | field system, U = K, n = 2, k = (1 1), p = (1 0); k = 0, p = 0; char 2 with k = (1 1), p = (1 1) | w(U) = p(ker k) = K, rank 1; 0; ker k = K·(1,1), p of it = 0, rank 0 | rank[k; p] − rank k = 2 − 1 = 1; 0 − 0 = 0; 1 − 1 = 0 | agrees |
| Conventions: rel(A, B) = rank(A) − rank(A ∩ B) = rank(A + B) − rank(B), cited to §10.1 and 10.2 | field system, K², A = K·e₁, B = K·e₂; A = B; B = 0 | 1 − 0 = 1; 1 − 1 = 0; rank A | 2 − 1 = 1; 1 − 1 = 0; rank A − 0; supplier 10.2 states the first equality and modularity gives the second | agrees |
| 5.1 Check: ℓ ≡ 0 gives rel ≡ 0, measured and not strict (§10.1, Checks) | field system of K, W = K ≠ 0 | rel(K, 0) = 0 while K ⊄ 0 | supplier Check of 10.1: rel ≡ 0 is not strict unless W = 0 | agrees |
| 9.4 route: §11.5(b) does not apply | masses of M_j: rel(U_j(o_ψ), U_j(o_φ)) = φ − ψ for ψ ≤ φ ≤ n_j, n_j unbounded on every member of 𝒰 | mass ≥ n_j − ψ, unbounded | supplier 11.5(b) assumes mass bounded on a member of 𝒰; its Check: unbounded masses give a quotient not of finite mass | agrees |

The rows for every other statement stand as in the previous review, of e4af498.

Supplier citations of the changed passages, each opened in ContinuousRankLatticesAndFiltrations at the head of its open pull request (6bd1b31):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems over a commutative ring; its Check on central entries |
| Conventions | ContinuousRankLatticesAndFiltrations §10.1 (and 10.2) | yes | yes | measured, complete, strict, finite-mass, rank, mass; rel as a difference of ranks in 10.2 |
| Conventions, formal statements | ContinuousRankLatticesAndFiltrations §§9.1, 10.1 | yes | yes | `IsSubmoduleSystem`, `IsMeasuredSystem` named there |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | Sub(ι), closure under images |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | column image v·U, products |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms commute with images and sums |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sum A ⊕ B |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.4, 9.4(b) | yes | yes | generated family; least system; ℤ/4 Check has the same three subgroups |
| 2.3 | ContinuousRankLatticesAndFiltrations §9.4, 9.4(a) | yes | yes | normal form p(∏U_j ∩ ker k) and its route |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity in every measured system |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | rank distance rd |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | the four contraction inequalities |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) a continuous rank lattice with rel the relative size, so rd = rel + rel |
| 3.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products A^ι |
| 4.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | sub-quotient for B ⊆ A in Sub(κ), strict complete, rel(A, B) < ∞, finite mass not assumed |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 4.2 | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | images ↔ tS + B^ι′, preimages ↔ t⁻¹S′ ∩ A^ι |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv); the Check on rel ≡ 0 |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.4, 9.4(a), 9.4(b) | yes | yes | U_j ∈ 𝒰 ∪ {W} covers the coordinates carrying G |
| 5.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations §11.2 | yes | yes | module of the quotient in the universe of R and W, stated there |
| 5.4 | ContinuousRankLatticesAndFiltrations §11.3 | yes | yes | separation of a complete measured system |
| 5.4 | ContinuousRankLatticesAndFiltrations §11.5 | yes | yes | product system with module ∏W_i; hypothesis on complete factors |
| 5.4 | ContinuousRankLatticesAndFiltrations §11.6 | yes | yes | completion by an ultrapower over ℕ |
| 6.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | monotonicity of rel in its first argument |
| 6.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity without finite mass; rank of direct sums |
| 6.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 6.6 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 6.6 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 6.6 | ContinuousRankLatticesAndFiltrations §11.6 | yes | yes | rel-preserving morphism into a strict complete system |
| 8.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iv) as written there |
| 8.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 8.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | (iv); rel(pA, pD) ≤ rel(A, D) |
| 8.3 | ContinuousRankLatticesAndFiltrations §11.3 | yes | yes | |
| 8.3 | ContinuousRankLatticesAndFiltrations §11.5, 11.5(a) | yes | yes | every factor complete meets the hypothesis |
| 8.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 9.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 9.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations §11.3 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations §11.5, 11.5(a), 11.5(b) | yes | yes | (b) needs bounded mass; cited as not applying |
| 9.5 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (iii) and (iv) with t the identity |
| Downstream consumers | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | not a supplier use |

- The diff: 65 lines changed, each by inserting § or §§ before a section number that follows the name ContinuousRankLatticesAndFiltrations; read word by word, no other token changes. No sign precedes one of this roadmap's own sections (9.1–9.5 are cited bare, as before).
- Source locators checked against the text: none changed; the seeded sample falls in no changed statement.
- Library declarations opened at the pin: none needed by the change.
- Cross-roadmap citations resolved: 55 rows above, 12 distinct sections of the supplier (1.2, 9.1–9.4, 10.1–10.3, 11.2, 11.3, 11.5, 11.6, 12.3), all present at its head, which has not changed since the previous review. The five Lean names flagged as found nowhere are this roadmap's own theorem names, declared in `Suggested.lean`.
- Title and description against the head: unchanged and still right; the folder is added (README, `Suggested.lean`, `metadata.toml`), nothing outside the folder changes, the one open supplier is ContinuousRankLatticesAndFiltrations as stated.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: seven `sorry` warnings and nothing else.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id.

Overlap check: read ContinuousRankLatticesAndFiltrations (open; no roadmap on main and none by results is listed; the diff adds no object, so the other open neighbours stand as read before); nothing shared. It owns systems, quotients, ultraproducts, completions and sub-quotients, and this roadmap cites them.

Source independence: changed passages only: the 65 changed lines differ from the previous head by section signs alone, so no passage of prose is new to compare; largest share AAC26, 38 of 41 locator lines; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: 6.4 identifies the one-label functionals with N((1)) = 1 with the Sylvester matrix rank functions of Malcolmson (Li 2021, Definition 2.2, Theorem 2.4), and 8.3 is compared with bivariant Sylvester module rank functions (Li 2021, Theorem 3.3). Rests on README 6.4 and 8.3 and on Li21 §§2–3 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests for 6.6, 8.2, 8.3, 9.4, carried by AAC26 (repository AndrewVSutherland/alpoge-anon-claude, over ℚ and ℤ; the general commutative ring is the roadmap's). Field: ring theory. No cited author matches the pull request's. 6.4 meets Li, J. Lond. Math. Soc. (2) 103 (2021).

## Not verifiable

- Nothing in the changed passages. As in the previous reviews: AAC26 files outside the earlier samples were not opened, and the published numbering of Li21 was not compared with arXiv v2, which the README says it uses.

## Source issues

- none

## For the human reviewers

- Licence: `IsOneSidedFunctional`, `IsTwoSidedFunctional` and `IsShiftPreorderFunctional` agree field by field (renamed, over a general commutative ring) with three structures of AAC26: files PreorderMatrixRowFromRowsData.lean, TagPreorder.lean and ShiftPreorder.lean of repository AndrewVSutherland/alpoge-anon-claude at 91ea0fd.
- Licence: the manifest records AAC26 as Apache-2.0 and classes its copy as an author's page; the repository's licence file was not opened in this review.
