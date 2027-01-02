# Repair round 2 of the design of ControlledMatricesAndLicensedPresentations

Review settled: REV-DESIGN-ControlledMatricesAndLicensedPresentations (one finding F01, five small corrections C01–C05, two format notes N01–N02). Files changed: `packages/ControlledMatricesAndLicensedPresentations/design/README.md` and `packages/ControlledMatricesAndLicensedPresentations/design/plan.json`. `sources.toml` is unchanged (no source added or dropped).

## F01 (P2) — applied

Verified. This roadmap has its own sections 1.1, 1.2 and 1.3, so a bare `1.1` after the supplier's name on a line of needs is read as this roadmap's id and the supplier edge is lost. The supplier's design (GrowthBoundsAndRankEstimatesForDepthMatrices, board head d9bbf43) has `### 1.1 Uniform growth classes`, `### 1.2 Scaled bounds` and `### 1.3 Finite fibres and finite covers`, and they state what 4.9 and 4.10 use (1.1(a), (b)(ii), (iv), (v); 1.2(b), (c); 1.3(a), (b), (d)).

Old → new: *Needs:* of 4.9 and 4.10 and the Layer 4 Dependencies `GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, … 1.2, … 1.3` → `GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3`; the Conventions bullet "Citations of other roadmaps" now says a supplier section is cited by name, `§` and number.

Same pattern repaired elsewhere: the Conventions bullet "Growth vocabulary" ("its sections 1.1 and 1.2"), the opening paragraph of 4.9 ("its 1.1(a) and (b)", "its 1.2", "its 1.3(a) and (d)"), the Route of 4.9 ("1.1(b)(ii)", "1.2(b) and 1.2(c)", "its 1.3(a) and 1.3(d)") and the first Check of 4.10 ("its 1.2(b)", "1.2(c)", "its 1.3(a)", "its 1.3(b)"). Each now names the supplier before a signed id. In `plan.json` the eight prerequisites `roadmap:GrowthBoundsAndRankEstimatesForDepthMatrices 1.x` of 4.9.a–d and 4.10 now read `… §1.x`, the form the other plans on the board use.

With the signed form, the section check now reads the supplier and prints four `UNRESOLVED` lines (below). As the review says, they are true. The supplier is a design under review on the board, not yet on main, in the merge order or in an open roadmap pull request. The filed text names it as this roadmap's supplier (filed §§9–10, "GB §§1–3"). What settles those lines is the order in which the two designs are accepted and merged (the supplier first), which no edit of this package can decide. The citation itself is now correct.

## Small corrections and format notes

All applied, none disputed:

- **C01** (Summary, second headline): the swap, associativity and unit comparisons are now said to be isomorphisms "whenever the products concerned are defined". The conditions are named in a parenthesis: (D, C) multiplies into E for the swap; the four pairs for the associativity; E compatible with C or D along the identity for the units. These are the conditions 2.6(c) already states.
- **C02** (first Check of 1.1): now "Over a nonempty index set, …". A sentence adds the empty index set, where the one shape family satisfies the property. Same fix in `plan.json`, test `not_size_control_card_le_one`.
- **C03** (first Check of 2.4): now "From C to itself (D = C), T = 0 … lies in C …". The review's counterexample is added: D allows only shape families of bounded cardinality over an infinite I, so zero families of unbounded shape are not D-good. Same fix in `plan.json`, test `zero_transform`.
- **C04** (3.8(a)): "(a deduction from Mathlib `Matrix.submatrix_map`)" → "(Mathlib `Matrix.submatrix_map`; apart from the reindexing of columns by bijections, a deduction)". This is the filed §8(a) status. Witness: OAI26lib, Log/Entrywise.lean at commit a2bbc6f has `Entrywise.reCol`, which takes `ha : Entrywise φ a a'`, equivalences `r : k ≃ n` and `r' : k' ≃ n'` with `k = k'` and `r ≍ r'`, and gives the relation for the column-reindexed matrices. Rows are not reindexed there, and the file has no `sorry` or axiom. Same clause added to the statement of `plan.json` target 3.8.a.
- **C05** (present tense for roadmaps that do not exist yet): verified. ControlledMatricesAndLicensedPresentationsPartII is a filed target with no package on the board, no open pull request, and it is not on main. The same holds for LeadingTermsOfLFunctionsOfAbelianVarieties and the family roadmaps named. Reworded as planned ("the planned … is to treat/call/use …") in the Summary (first and last paragraphs), the Conventions bullet "Names in the later part", both Downstream-consumer bullets, and the Scope sentence. The Scope sentence now reads "outside this roadmap and planned as ControlledMatricesAndLicensedPresentationsPartII". Names kept as filed. In `plan.json`, the summary and the Part II consumer entry were reworded the same way.
- **N01**: made the plan agree with the README. `CategoryTheory.Idempotents.functorExtension₂` was removed from the prerequisites of 2.4.b, and `Matrix.reindex_finProdFinEquiv_kroneckerMap_swap` from those of 2.6.c. Neither route uses them. The README keeps them in the supplier contracts as the nearest form and the special cases.
- **N02** (1.3(d)): "F(n_X + n_Y) is a biproduct of F(n_X) and F(n_Y) and F(0) a zero object in Q(C)" → "n_X + n_Y is a biproduct of n_X and n_Y, and 0 a zero object, in Q(C)". Same slip repaired in the rest of 1.3(d) ("up to the isomorphism of n_X + n_Y with the chosen biproduct n_X ⊞ n_Y of Q(C)") and in its Route ("The comparison n_X + n_Y ≅ n_X ⊞ n_Y in Q(C) …").

## Checks

Dependency check, after the edits:

    candidate: ControlledMatricesAndLicensedPresentations is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1120 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check, after the edits:

    UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:277: GrowthBoundsAndRankEstimatesForDepthMatrices §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:277: GrowthBoundsAndRankEstimatesForDepthMatrices §1.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:307: GrowthBoundsAndRankEstimatesForDepthMatrices §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:307: GrowthBoundsAndRankEstimatesForDepthMatrices §1.3: no roadmap has that name
    sections: 4 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These four lines are what F01 asked to make visible. They state a true fact: the supplier is a design package on the board and not yet a roadmap of the content repository. They are not a defect of the citation. Before the edit the same README gave `sections: 0 finding(s)` only because the unsigned ids were read as this roadmap's own. The lines clear when GrowthBoundsAndRankEstimatesForDepthMatrices is accepted and merged before this roadmap. That is a merge-order decision outside this package.

Supplier citations of the changed sections, checked against the supplier's design at board head d9bbf43:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.9 | GrowthBoundsAndRankEstimatesForDepthMatrices §1.1 | yes (design) | yes: allowances, the four classes, (b)(ii) reindexing, (iv) closure, (v) change of parameter | |
| 4.9 | GrowthBoundsAndRankEstimatesForDepthMatrices §1.2 | yes (design) | yes: moderate size at a scale, (b) closure with reindexing, (c) change of parameter and scale | |
| 4.9 | GrowthBoundsAndRankEstimatesForDepthMatrices §1.3 | yes (design) | yes: (a) fibre sums at scale T, (d) finite covers | |
| 4.10 | GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3 | yes (design) | yes; (b) fibre products at scale T used by a Check | |

`Suggested.lean`: none at the design stage, so no `#check` pass and no elaboration were run.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, external products with the added conditions | quaternions, C = D = E the zero ideal on all families over ℍ, X = Y = F(1), arrows (i), (j) | swap needs (D, C) → E, i.e. commuting entries; (i) ⊗ (j) = (k), (j) ⊗ (i) = (−k), so without it the swap fails | conditions match 2.6(c) and its third Check | C01 |
| 1.1 Check 1 | I = ∅; I = {∗} | I = ∅: one shape family, property holds vacuously, 0 + 0 = 0; I = {∗}: 1 + 1 has 2 elements | true as restated | C02 |
| 2.4 Check 1, D = C | C any ideal, m allowed | T(a) = 0 good; 0 ∈ C; 0 − (0 − 0) = 0 ∈ C; P(T)X = (n_X, 0) with [0] = 1 = 0 | transform; zero objects | C03 |
| 2.4 Check 1, D ≠ C | I = ℕ; C: all shapes, all families good, zero ideal; D: shapes with sup_i card m_i < ∞, all families of such shapes good, zero ideal; m_i = {0, …, i} | D-allowed contains 0, 1 and is closed under +; 0 ∈ M(m, m) is C-good, but m is not D-allowed, so T(0) is not D-good | T = 0 is no transform from C to D | C03 |
| 3.8(a), columns reindexed by a bijection | a = [[1, 2]] over ℤ, φ : ℤ → 𝔽₂, r the transposition of the two columns | a∘r = [[2, 1]] ↦ [[0, 1]]; φ(a) = [[1, 0]], φ(a)∘r = [[0, 1]] | related, as `Entrywise.reCol` states | C04 (status only) |
| 1.3(d), biproduct in Q(C) | n_X = n_Y = 1 over ℤ, all families good, zero ideal | inclusions (1, 0)ᵀ, (0, 1)ᵀ, projections (1, 0), (0, 1): p₁i₁ = 1, p₁i₂ = 0, p₂i₁ = 0, i₁p₁ + i₂p₂ = diag(1, 1); End(0) = {empty matrix} so 1 = 0 | 1 + 1 is a biproduct and 0 a zero object in Q(C) | N02 |
| 1.3(d), bicone comparison | X = (1, (1)), Y = (1, (0)) | e = diag(1, 0) on 1 + 1; under 1 + 1 ≅ 1 ⊞ 1 it is biprod.map((1), (0)) = diag(1, 0) | block sum of the bicone | N02 |
| 4.9, 4.10 citations | supplier design, §§1.1–1.3 | 1.2 criterion: ℓ(f) ≤ sc(T)·P ⇔ \|f\| ≤ exp(sc(T)·P) up to log 2; 4.9 Check v = −2, T = 3: u_b = 3·3 = 9 | citations resolve to the design's sections | F01 |

## Beyond the filed text

- 1.1, first Check: the sentence on the empty index set (C02).
- 2.4, first Check: the counterexample for different size controls (C03).
- Conventions, "Citations of other roadmaps": reworded to the signed form (F01).
- The word "planned" for ControlledMatricesAndLicensedPresentationsPartII, LeadingTermsOfLFunctionsOfAbelianVarieties and the family roadmaps (C05). The filed text names these roadmaps; it does not say whether they exist yet.

## Doubts about the filed text

- Filed §3(d) has the same slip N02 corrects: "F(n_X + n_Y) is a biproduct and F(0) zero in Q(C)", and "up to F(n_X + n_Y) ≅ the chosen biproduct" in its Route. The objects of Q(C) are shape families and F(m) is an object of P(C). The mathematics is unchanged: read through 1.2(b), F(m) is the image of m in the envelope. The correction is recorded below.

## For the maintainer

- The only supplier roadmap, GrowthBoundsAndRankEstimatesForDepthMatrices, is still a design on the board (its latest design review asked for changes). This roadmap's citations now name it visibly, so the section check shows the four `UNRESOLVED` lines until it is accepted and placed before this roadmap.
- No name that another roadmap cites was changed. No section id changed. No `gaps` entry was added or removed; `gaps` stays empty.
- Ownership against open pull requests was not re-checked: this round adds no new object.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3(d) | 1.3(d) and its Route | corrected: REV-DESIGN-ControlledMatricesAndLicensedPresentations/N02. Filed: "F(n_X + n_Y) is a biproduct and F(0) zero in Q(C)"; now: "n_X + n_Y is a biproduct of n_X and n_Y, and 0 a zero object, in Q(C)"; likewise the comparison n_X + n_Y ≅ n_X ⊞ n_Y in Q(C) |
| §8(a) | 3.8(a) | reworded. The filed status "apart from reindexing of columns by bijections, this is a deduction" is now carried as filed (C04) |
| §9 (needs: GB §§1(a,b), 2, 3(a,d)) | 4.9 | cited: GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3. The filed GB §§1–3 follow that text to the ids its design gives, now written with `§` (F01) |
| §10 (needs: GB §§1(b), 2(a–c), 3(a,d)) | 4.10 | cited: GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3, as for §9 (F01) |
| Scope (the two parts) | `## Scope and ownership`, Summary | reworded: Part II described as planned (C05) |
| Why it matters (end goal, consumers) | Summary, `## Downstream consumers` | reworded: the end-goal roadmap and the consumers described as planned; names as filed (C05) |
