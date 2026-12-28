# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at cac7212)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises from the 62 changed lines. The scalar-Hom construction and its universal property now have a single owner, TensorGroupActionsAndEquivariantization §5.1, stated there for an arbitrary extension of fields, and §2.1 consumes it. There is one small correction, to the pull request's description, and no format note; it does not block. The CatLib permission question remains for a human to decide.

## C01 — The description still reports the fingerprint record as two editorial entries

A reader of the description is told two different things about the record. Its last-but-two paragraph says that `check_fingerprint_changes.py --base origin/main` "reports 2 editorial, 0 strengthened, 0 unclassified, 0 problems", while the paragraph above it says, correctly, that the entry of TensorGroupActionsAndEquivariantization §5.1 "is `strengthened`". At this head `goals/fingerprint-changes/TensorGroupActionsAndEquivariantization-a36f7da7.toml` classifies §5.1 as `strengthened` and §5.5 as `editorial`, so the count is 1 editorial, 1 strengthened. The same paragraph names the head `831061e` of the BasedRingsAndFusionGradings pull request, which has since moved (to `158e1d9`). The text that would be right: "reports 1 editorial, 1 strengthened, 0 unclassified, 0 problems", with the supplier's head given as it is now, or not at all.

## Previous findings

- R01 — repaired: §2.1, lines 163–168, takes `C_K` from TensorGroupActionsAndEquivariantization §5.1, "That section owns the construction"; the *Needs* line, the Scope paragraph (lines 381–385), a new supplier-contract subsection and the Summary agree, and §5.1 at this head states it for arbitrary `L/K`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1 with supplier §5.1: universal property for an arbitrary extension | D = Vect_fd(K), L = K(x) transcendental (infinite), and L/K purely inseparable of degree 2 | Hom ⊗ L = M_{n,m}(L); completion = Vect_fd(L). L-linear functors to E ↔ objects of E; K-linear functors Vect_fd(K) → E ↔ objects of E. Both sides agree. | Holds with no finiteness or separability. | none |
| §2.1 "no split unit is assumed" | D = Vect_fd(ℂ) over ℝ, L = ℂ | End(1) ⊗ L = ℂ ⊗_ℝ ℂ = ℂ × ℂ; completion = Vect(ℂ)². L-functors to E: pairs (X₁,X₂). ℝ-functors D → E: X with ℂ×ℂ acting, split by the two idempotents into (X₁,X₂). 2 = 2 components. | Holds; uses that E is idempotent complete, which §5.1 requires. | none |
| §2.1 induced monoidal structure | f=2, g=3 in End(1), a=i, b=1−i, K=ℝ, L=ℂ | (f⊗a)⊗(g⊗b) = (f⊗g)⊗ab = 6⊗(1+i); extension of composite 6i(1−i) = 6+6i equals composite of extensions (2i)(3−3i) = 6+6i. | Bilinear tensor product and composition extend for commutative L. | none |
| §2.1 "perfectness enters only the semisimplicity assertions" | E = 𝔽₂(s) over k = 𝔽₂(s²), C = Vect_fd(E) over k, K = E | E ⊗ₖ E = E[ε]/(ε²), ε ≠ 0, ε² = 0: C_K exists and has the universal property, and is not semisimple. | Construction stands; semisimplicity fails exactly as the sentence says. | none |
| Conventions "additive and idempotent completion" against §5.1 "idempotent completion" | C finite semisimple (abelian, so additive) | Hom-extended category already has finite sums: additive completion adds nothing; the two descriptions give the same category. | Consistent. | none |
| §2.2 comparison with §5.5(c) (text unchanged; supplier sentence changed) | k = ℝ, L = ℂ, S with End(S) = ℂ; and End(S) = ℍ | L ⊗ₖ End(S) = ℂ × ℂ: |O| = 2, m = 1, dim 2 = 2·1². ℂ ⊗ ℍ = M₂(ℂ): |O| = 1, m = 2, dim 4 = 1·2². | `dimₖ End(S) = |O| m²` holds; the supplier's rewritten notation `L ⊗_K End(Ŝ)` names the same algebra. | none |

Rows for untouched statements stand as in the previous review, of 77eb0e8. No Lean statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | TensorGroupActionsAndEquivariantization §5.1 | yes, at this head (the pull request changes it; on main in its finite Galois form) | yes | D_L as idempotent completion of the Hom-extended category, the restriction-of-scalars universal property, monoidal, braided and rigid transport, each for an arbitrary extension of fields. |
| 2.1 | TemperleyLieb §§7.1, 8.1 | yes, main | yes | Envelope and monoidal extension along `Mat_` and `Karoubi`; used for the Deligne product. |
| 2.1 | RepresentationTheory/SemisimpleAlgebras Layer 2 | yes, main | yes | Finite semisimple algebra models; unchanged. |
| 2.1 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | yes | Proof pattern only; unchanged. |

- Sources: 1 locator reopened for the changed §2.1, EG §3.1 in arXiv v2, pp. 4–5 (EG lines 134–148): a perfect base field, an arbitrary field extension, the Karoubian envelope of the Hom-extended category, compatibility with tensor and braided structure. It supports §2.1 and the supplier's arbitrary-extension statement. Other seeded targets lie outside the changed passages and stand as previously checked.
- Supplier at this head: TensorGroupActionsAndEquivariantization §5.1 read in full (lines 893–945) and §5.5's added sentence; both name this roadmap in prose only, on no *Needs* line. Its record classifies §5.1 as `strengthened` and §5.5 as `editorial`; no unit of this folder changes fingerprint.
- Cross-roadmap citations: 4 prerequisite citations of the changed section resolved above; TemperleyLieb §§7.1 and 8.1 headings confirmed on main.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Dependency check rerun: `depcheck: 168 roadmaps, 1151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check rerun: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; BasedRingsAndFusionGradings read at the head of the pull request that adds it, 158e1d9.
- Lean: `Suggested.lean` is unchanged since 77eb0e8 and elaborates with six `sorry` warnings and nothing else.
- Outside the folder: only TensorGroupActionsAndEquivariantization's README and its fingerprint record change; `core = true` is present.
- Filed text: none found.

Overlap check: read TensorGroupActionsAndEquivariantization and TannakianCategories; the scalar-Hom construction and its universal property are owned by TensorGroupActionsAndEquivariantization §5.1, the module-object model by TannakianCategories §4.1, and this roadmap owns the perfect-field algebra model, Deligne product and tower comparisons. The lists of closest roadmaps (FusionArithmeticAndLifting, MultitensorFusionGraphs, BasedRingsAndFusionGradings, BraidedFusionWittAndCores, TypeAFusionReconstruction, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, PivotalSpherical) are unchanged in what they share, as in the previous review.

Source independence: changed passages only: 5 passages compared with 1 source (EG §3.1) and 1 roadmap specification (TensorGroupActionsAndEquivariantization §5.1); none shared. EG has the largest share, 12 of 18 source-citation groups. Arrangement not compared again: no layer was added, removed or reordered.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on EG as read here and both texts as read for the earlier reviews.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- CatLib at commit 828e6f1: not reopened; source comparison and redistribution permission remain unverified.
- EG journal pagination: the text read is arXiv v2, which the README names for its page numbers.
- The description's accounts of hosted checks and of earlier author responses were not independently verified.

## Source issues

- none

## For the human reviewers

- Licence: the README's [CatLib] reference names Ce Shen's file at 828e6f1, acknowledges overlapping carriers and the unit-support functional, and says redistribution permission is unverified. Its source and licence could not be independently inspected.
