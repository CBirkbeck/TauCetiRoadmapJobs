# FIX-DESIGN-RankTestsAndBlockApproximationPartII~11

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~10`, a review of `4bae171`. The review has:
- one finding, F01 (P2), which re-raises F01;
- no small corrections;
- no format notes.

Its "For the human reviewers" items are not findings, and nothing was changed for them. They are the scope of the finite-field extraction headline of §6.4, and the staging conflict behind F01. This repair removes the staging conflict, as explained below.

Files changed: `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied differently

**Old:** 2.1, 2.3 and 2.4 cited ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11. These were planned additions that were never delivered.

**New:** neither is needed, and both are withdrawn.
- 2.3(a) is a dimension count.
- 2.4 is computed in synthesis coordinates from 2.3.
- 2.1 derives the box basis and locality of A_(m,B) from Tau Ceti `MonomialOrder.IsGroebnerBasis.basisQuotient` and Mathlib.

The plan has no gaps.

### Why this repair, and why it is not the round-5 repair again

The finding is right: the four citations name sections that no supplier has, and the section check reported them as UNRESOLVED. Ten rounds tried the two placements:
- the addition files, which this lane may not write;
- this roadmap's own §§1.3–1.4, stating the general theorems. Review 5 refused that because the general statements belong to active owners on main.

This round asks instead what the corners actually use. The answer is that neither general theorem is used.

- **The length test is not a prerequisite of 2.3.**
  - 2.3(a)'s route already proved bijectivity by counting dimensions:
    - syn_f is onto (2.2);
    - its source has dimension mB·dim J/𝔪J ≤ rmB = dim J;
    - so the dimensions are equal and syn_f is bijective.
  - The sentence "This is the length test for freeness of DeformationAndDerivedPatchingAlgebra §7.11 …" was a comparison, not a step of the route. It is deleted, and the need goes with it.
  - The one step the old route left implicit, "J is a free A_(m,B)-module", is now written out:
    - lift a basis of J/𝔪J to g_1, …, g_r;
    - in the box basis of A_(m,B), syn_f is the map A_(m,B)^r → J, (a_l) ↦ Σ a_l g_l;
    - so that map is bijective and (g_l) is a basis.
  - The count now also cites Mathlib `LinearMap.finrank_le_finrank_of_surjective`.
- **The annihilator and free-module statements are not prerequisites of 2.4.**
  - The README already gave a second route, "The library argues instead from 2.3 alone". It is now the route, written in full:
    - fix a section f of sq_1, so that syn_f is bijective by 2.3(a), and let Ω_κ be the positions (i, j) with j < κ̂(i);
    - stair_κ(J) is syn_f of the families that vanish on Ω_κ (both inclusions are given);
    - so the quotient is V^(Ω_κ), of dimension r·Σ κ̂(i);
    - the opposite-monomial test is 2.3(b) in one direction, and antitonicity of κ̂ in the other;
    - tails are the staircase of κ_n = (n, …, n, 0, …, 0).
  - The ring-theoretic reading (I_κ·J and I′_n·J) is kept as a closing remark. It is derived from the computation and is not a need.
  - This is also the library's own argument (OAI26lib, Extraction/Corner.lean, Full.info), so the locator is unchanged.
- **The only fact about the ring itself is special to this roadmap, and the library already gives it.**
  - 2.1 now states, as a bullet "The ring A_(m,B)" with a two-sentence route:
    - the classes x^i t^j with i < m and j < B form a k-basis of A_(m,B) = k[X, T]/(X^m, T^B);
    - for m, B ≥ 1, A_(m,B) is local with maximal ideal (x, t), and (x, t)^(m+B−1) = 0.
  - The basis is Tau Ceti's standard-monomial basis:
    - `MonomialOrder.isGroebnerBasis_self` and `MonomialOrder.IsGroebnerBasis.basisQuotient`, indexed by `MonomialOrder.standardMonomials`;
    - Mathlib `MvPolynomial.mem_ideal_span_monomial_image` and `MonomialOrder.degree_mem_support` show that these standard monomials are the box.
  - Locality uses Mathlib `IsNilpotent.isUnit_add_left_of_commute`, `IsNilpotent.not_isUnit` and `IsLocalRing.of_nonunits_add`.
  - This is a computation on this roadmap's own two-variable ring. It is not the general theorem on A_e for arbitrary σ and e, with annihilators and free modules, that review 5 assigned to ZeroDimensionalIdeals. That theorem is no longer stated or used anywhere here.

So there is no supplier gap left to deliver, and no general statement of another roadmap's subject is stated here. The README and the plan record no planned addition, and the package will record `{"additions": []}`.

### What changed, place by place

The other mentions were found by searching for `§7.11`, `§2.5`, the two supplier names, "length", "annihilat", "adds to" and `gap:`. Every one was repaired:
- **Overview.** The supplier sentence now reads: Tau Ceti's standard-monomial bases give the box basis of A_(m,B). "How to read the build" now says freeness is a count of dimensions and staircases are computed in the coordinates that freeness gives.
- **Conventions.**
  - The definition of module length is removed: nothing uses length any more.
  - "Reading the library" no longer lists the two additions, and its last bullet no longer mentions "sections this roadmap adds to its suppliers".
- **2.1.**
  - Module structure: A_(m,B) is defined as k[X, T]/(X^m, T^B), and the action factors through the quotient (Mathlib `Ideal.Quotient.liftₐ`).
  - New bullet "The ring A_(m,B)", with the basis and locality routes above.
  - *Needs:* now lists the Tau Ceti and Mathlib declarations.
  - Two new Checks:
    - "The box is strict": A_(2,3) has dimension 6, not 12;
    - "m, B ≥ 1 is needed for locality": A_(0,B) = 0.
- **2.3.** The length-test sentence is removed. The freeness step and `LinearMap.finrank_le_finrank_of_surjective` are added. *Needs:* `2.1, 2.2; Mathlib …`.
- **2.4.** The route is rewritten in synthesis coordinates. *Needs:* `2.1, 2.3`.
- **Layer 2.** Examples now include A_(2,3) and A_(0,B). Dependencies no longer cite the suppliers.
- **Scope and ownership.**
  - The paragraph on the two additions is replaced by one paragraph: Layer 2 rests on no general theory of lengths or monomial ideals, and gives the three reasons.
  - "The libraries" now names Mathlib's monomial membership test and its unit and local-ring criteria, and Tau Ceti's standard-monomial basis.
  - The sentence on roadmaps with nearby words no longer mentions the additions.
- **Exact supplier contracts.**
  - The subsections `From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra` and `From TauCetiRoadmap.ZeroDimensionalIdeals` are removed.
  - From Mathlib gains six bullets: `LinearMap.finrank_le_finrank_of_surjective`, `Ideal.Quotient.liftₐ`, `MvPolynomial.mem_ideal_span_monomial_image`, `MonomialOrder.degree_mem_support`, the two `IsNilpotent` lemmas, and `IsLocalRing.of_nonunits_add`.
  - From Tau Ceti gains `MonomialOrder.isGroebnerBasis_self`, `MonomialOrder.standardMonomials` and `MonomialOrder.IsGroebnerBasis.basisQuotient`.
- **plan.json.**
  - The summary.
  - 2.1: the statement adds the box basis and locality; the prerequisites change from the `gap:` entry to three `tauceti:` and six more `mathlib:` entries; two tests are added.
  - 2.3: two `gap:` prerequisites removed, `mathlib:LinearMap.finrank_le_finrank_of_surjective` added.
  - 2.4: the `gap:` prerequisite removed.
  - The two supplier rows are removed, and `gaps` is `[]`.
- **sources.toml.** OAI26lib's `cited_for` loses "Exact supplier contracts". The OAI26lib locators that stood there (Full.head, Full.info, Full.stair, Full.tail) remain cited at 2.3 and 2.4.

No section id changed. The statements of 2.1–2.4 are unchanged, apart from the added ring bullet in 2.1. No headline changed.

## Adversarial pass on the new and changed text

The brute-force rows come from a short script of mine over 𝔽₂ and 𝔽₃. It enumerates m, B ∈ {1, 2, 3} and r ∈ {1, 2} (over 𝔽₃ only when rmB ≤ 12), every κ : [m] → {0, …, B + 1} and every n ≤ max(m, B) + 2, with two random sections of sq_1 per case. That makes 2,694 cases in all.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1 box basis | A_(2,3) = k[X,T]/(X²,T³) | standard exponents: (1,2) is standard, since every nonzero p ∈ I has support exponents with i ≥ 2 or j ≥ 3, so its leading exponent cannot lie below (1,2); (2,0) is not, since X² ∈ I. The box has 6 exponents; counting up to (m, B) gives 3·4 = 12. xt² ≠ 0 and x² = 0 | basis of 6 = mB | new Check |
| 2.1 box basis, degenerate | m = 0 | X⁰ = 1 ∈ I, whose leading exponent 0 lies below every c, so there are no standard monomials; the box [0] × [B] is empty; A_(0,B) = 0 | holds | new Check |
| 2.1 locality | A_(2,2), A_(2,3), A_(3,2) over 𝔽₂; A_(2,2) over 𝔽₃; A_(1,1) | units / elements: 8/16, 32/64, 32/64, 54/81, 1/2; in each, units = elements with nonzero constant term; non-units closed under addition: yes in all; (x,t)^(m+B−1) = 0 and (x,t)^(m+B−2) ≠ 0 in all | local, maximal ideal (x, t) | new bullet |
| 2.1 locality needs m, B ≥ 1 | m = 0 | A_(0,B) is the zero ring, which is not local | hypothesis needed | new Check |
| 2.3(a) count | J = A_(m,B)^r with a random section, all cases above | source dimension mB·r = dim J in each case; rank of syn_f = rmB in every case (0 failures) | bijective | route sentence |
| 2.3(a) freeness step | the same cases | the vectors x^i t^j g_l (i < m, j < B, l < r) are the images of the box-basis vectors of A_(m,B)^r under (a_l) ↦ Σ a_l g_l; their rank is rmB = dim J in every case | (g_l) is an A_(m,B)-basis | new route bullet |
| 2.3(a) worked | A_(2,2)², r = 2 | dim J = 8, dim J/𝔪J ≤ 2, source dimension 4·dim J/𝔪J ≥ 8, so dim J/𝔪J = 2 | holds | none |
| 2.3(b) | every position p, all cases | the coordinate z_(p,l) vanishes on the kernel of (opposite monomial of p) ∘ syn_f: 0 failures | holds | none |
| 2.4(a) route: stair_κ = syn_f(families vanishing on Ω_κ) | every κ, all cases | equal subspaces in every case; codimension = r·Σ κ̂(i) in every case | holds | new route |
| 2.4(a) test | every κ, all cases | dimension of the common kernel of the opposite monomials at Ω_κ = dim stair_κ, and stair_κ lies in that kernel, in every case | holds both ways | new route |
| 2.4(a) stair_κ = stair_κ̂ | every κ, all cases | equal subspaces in every case | holds | new route |
| 2.4(a) negative control | Ω from min(B, κ(i)) instead of κ̂ | 1,026 failures of 2,694 (e.g. 10 of 52 for A_(2,2), r = 1); κ = (0,1) in A_(2,2): raw gives codimension 1, hull (0,0) gives 0 = true value | the hull is needed; the checker detects the wrong variant | Check kept |
| 2.4(b) via κ_n | every n ≤ max(m,B)+2, all cases | tail_n = stair_(κ_n) in every case; codimension r·min(n,m)·min(n,B); kernel test at [min(n,m)] × [min(n,B)] matches. A_(3,3), r = 1: codimensions 0, 1, 4, 9, 9, 9 for n = 0, …, 5 | holds | new route |
| 2.4(b) κ_n worked | A_(3,3), n = 2; A_(2,3), n = 3 | κ_2 = (2,2,0), hull (2,2,0), Ω = [2]×[2], codimension 4 = n²; κ_3 = (3,3), hull (3,3), Ω = [2]×[3], codimension 6 = m·n, as in the Check "Tails beyond the window" | holds | none |
| 2.4 Checks rechecked | κ = (1,0) in A_(2,2) | Ω = {(0,0)}, the opposite monomial x^1 t^1 = xt kills exactly the elements with no constant term, codimension 1 | Check stands | none |
| 2.4 closing remark | J = A_(m,B), f(1) = 1, r = 1 | stair_κ(A) = I_κ is spanned by the box monomials at positions outside Ω_κ (same computation, r = 1) | holds | rewritten |
| Scope sentence | the whole README | no remaining use of length, of annihilators of general monomial ideals, or of either supplier section | true | new paragraph |

Every new cited declaration was checked at the pins, by file and namespace:

| declaration | file | namespace |
|---|---|---|
| `MonomialOrder.isGroebnerBasis_self` | Tau Ceti `RingTheory/MvPolynomial/Groebner/Basic.lean:284` | `MonomialOrder` (opened at line 76) |
| `MonomialOrder.standardMonomials` | Tau Ceti `Groebner/NormalForm.lean:69` | `MonomialOrder` (line 57) |
| `MonomialOrder.IsGroebnerBasis.basisQuotient` | Tau Ceti `Groebner/NormalForm.lean:183` | needs a Gröbner basis whose nonzero members have unit leading coefficient, which holds over a field |
| `Ideal.Quotient.liftₐ` | Mathlib `RingTheory/Ideal/Quotient/Operations.lean:486` | `Ideal` (line 121) |
| `MvPolynomial.mem_ideal_span_monomial_image` | Mathlib `RingTheory/MvPolynomial/Ideal.lean:44` | membership iff every support exponent is above some generator exponent |
| `MonomialOrder.degree_mem_support` | Mathlib `RingTheory/MvPolynomial/MonomialOrder.lean:290` | `MonomialOrder` (line 97) |
| `IsNilpotent.isUnit_add_left_of_commute` | Mathlib `RingTheory/Nilpotent/Basic.lean:80` | |
| `IsNilpotent.not_isUnit` | Mathlib `RingTheory/Nilpotent/Basic.lean:98` | needs `[Nontrivial R]` |
| `IsLocalRing.of_nonunits_add` | Mathlib `RingTheory/LocalRing/Basic.lean:37` | `IsLocalRing`; needs `[Nontrivial R]` |
| `LinearMap.finrank_le_finrank_of_surjective` | Mathlib `LinearAlgebra/Dimension/StrongRankCondition.lean:544` | needs `[Module.Finite R M]` on the source |

`roadmaps resolve` reports no Lean name found nowhere. It did not check names outside TauCetiRoadmap, because there are no pinned Lake packages on that host, so I made the grep check above instead.

## Supplier citations of the changed sections

The changed sections 2.1, 2.3 and 2.4 cite no other roadmap now. The roadmap's remaining cross-roadmap citations are those of Part I, and they are unchanged:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | none (Tau Ceti and Mathlib only) | — | — | was ZeroDimensionalIdeals §2.5 |
| 2.3 | none (Mathlib only) | — | — | was DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5 |
| 2.4 | none | — | — | was ZeroDimensionalIdeals §2.5 |

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 65 roadmaps, 231 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line.

**Section check** (`gate --sections`):

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:333: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:352: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:352: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:571: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:591: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:614: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:638: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:672: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:672: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:698: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:698: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:733: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:733: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:755: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:755: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Fixed:** the four lines that cited ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11 (formerly README lines 137, 177 twice, and 203) are gone, down from 19 lines.
- **False positives:** the 15 remaining lines all cite Part I, RankTestsAndBlockApproximation.
  - Part I is a board design (`packages/RankTestsAndBlockApproximation/design/README.md`, with §§1.1, 1.2 and 1.3 at lines 36, 56 and 78), and it is at line 513 of the merge order, so it is a permitted supplier.
  - The review set these 15 lines aside as false positives.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Not run.**
- *Lean.* This is a design and has no `Suggested.lean`, so no `#check @name` comparison was made and nothing was elaborated. The declarations the README cites were checked at the pins by file, line and namespace, in the table above.
- *Sources.* Nothing was fetched and no `needs-references.toml` was written: the repair needs no new source.

**Ownership against open pull requests.**
- `roadmaps grep` over main and the 406 open heads, for two-variable truncated polynomial rings, box monomials and the box of exponents, finds only one-variable truncations: k[t]/(t^N), A[x]/(x^e) and ℚ_p[x]/(x^e), in K-theory, group-scheme and p-adic roadmaps. None states the basis or the locality of k[x, t]/(x^m, t^B).
- The general standard-monomial basis is Tau Ceti's, which GroebnerGeometry §1.2 records without restating. This roadmap cites the Tau Ceti declarations directly.
- `roadmaps grep --fixed` for `ZeroDimensionalIdeals §2.5` and for `DeformationAndDerivedPatchingAlgebra §7.11` gives "no match on main or in any open roadmap pull request", and no board package or `additions.json` names either id or either slug.

## For the maintainer

- **The staging conflict is gone.**
  - The design plans no supplier addition: plan `gaps` is `[]`, and the README cites no section that a supplier lacks. So the package stage writes `{"additions": []}`.
  - The planned DeformationAndDerivedPatchingAlgebra §7.11 (the length test for freeness) and ZeroDimensionalIdeals §2.5 (monomial ideals of truncated polynomial rings) are withdrawn. Nothing on main, in an open pull request or on the board cites them.
  - Either could still be added to its roadmap on its own merits. This roadmap does not need them.
- **Not findings, unchanged.** The review's scope question about the finite-field extraction headline of §6.4 is for the maintainers.
- **Names other roadmaps cite.** None changed. No section, heading or id was renamed or renumbered.
