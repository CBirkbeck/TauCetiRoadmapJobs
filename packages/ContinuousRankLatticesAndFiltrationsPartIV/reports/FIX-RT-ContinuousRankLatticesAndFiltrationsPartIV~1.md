# FIX-RT-ContinuousRankLatticesAndFiltrationsPartIV~1: repair of red-team round 1

Neither review raises a finding: both report no P1 and no P2. Review a has three small corrections (C01–C03) and three format notes (N01–N03). Review b has two small corrections (C01, C02) and three format notes (N01–N03). Where the two overlap, I settled the item once: a/C02 = b/C01, a/N02 = b/N03 and a/N03 = b/N02. I applied every correction. I applied every format note except a/N01, which I dispute; its section follows. I checked each applied item against the suppliers, the source and the pins, and record each one briefly below.

## RT-ContinuousRankLatticesAndFiltrationsPartIV~1a/N01 (note) — disputed

The note asks for each section's needs line to list the supplier sections that its Checks cite. A Check is a test, not part of the statement or the route. The binding rule on needs lines is that "a target's *Needs:* line lists what its statement and its route need, item by item, so that an implementer who proves it another way is not blocked". Every sentence of a needs paragraph is read as a prerequisite and scheduled. Adding Check-only items would create edges the mathematics does not have:

- 1.1, 1.4, 3.1, 3.2, 4.1, 4.2, 4.3 and 5.2 would wait on ContinuousRankLatticesAndFiltrations §1.4(b), the measure algebra.
- 3.3 would be scheduled after this roadmap's 5.3, and so after 4.1, 4.2 and 5.1, only because one Check of 3.3 names the weighted subsets of 5.3.

Each Check already cites its supplier section inline (for example "(ContinuousRankLatticesAndFiltrations §1.4(b))"), so a reader can find it. The supplier contracts already list §1.4(b) as "used in 5.3 and in Checks". No change.

## Small corrections and format notes applied

- **a/C01 (applied).** ContinuousRankLatticesAndFiltrationsPartIII §4.2(a), at the head of its pull request, states that in a metric lattice whose metric is complete, a monotone net with val bounded converges to the least upper bound or the greatest lower bound of its terms. Route 1.1(a) used to rebuild this limit from ContinuousRankLatticesAndFiltrations §1.3(b) and PartIII §2.2(a). It now reads: L with rd is a complete metric lattice (ContinuousRankLatticesAndFiltrations §1.3(c)); the s_b form a decreasing net with val ≥ 0 as b increases to a, and an increasing net with val ≤ val(⊤) as b decreases to a; so they converge to g = ⨅_(b<a) s_b and to ⨆_(b>a) s_b (PartIII §4.2(a)). Other changes:
  - `ContinuousRankLatticesAndFiltrationsPartIII 4.2` is added to the needs line of 1.1 and to the Layer 1 Dependencies.
  - A §4.2(a) entry is added under "From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII".
  - The §1.3 contract now names the completeness of rd.

  The statement of 1.1(a) stays as the form that 1.1(b)–(d) use.
- **a/C02 = b/C01 (applied).** `hw : ∀ i, 0 < w i` is dropped from `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le`, and `w` becomes an explicit binder, since `hw` no longer determines it. The docstring now says that positive weights make the subsets a continuous rank lattice and that the equivalence holds for every w. The README's Lean sentence of 5.3 now matches the new generality. It says that the converse in the route of (a) uses only conditions (1)–(4) of ContinuousRankLatticesAndFiltrations §3.1, which do not involve val. It also says the two integrability conditions hold for x^X whatever w is, and that positivity is what makes L a continuous rank lattice, which the rest of (a) uses.
- **a/C03 (applied).** `isGreatest_and_isLeast_supConv` is deleted from `Suggested.lean`, and README 4.3(b) keeps its statement and Checks. The two halves follow quickly:
  - *Least half.* It follows by unfolding `supConv`, for every x and every antitone y, using the density of ℝ for left-continuity.
  - *Greatest half.* Take a′ = a in `supConv_eq_iInf_sup` to get the inclusion. For maximality, write z_c = z_(a + (c − a)) ≤ x_a ⊔ y_(c−a) for every a.

  Other changes:
  - The "Lean:" pointer of 4.3(b) is removed.
  - In the Conventions, "4.3(b)" leaves the list of stated sections, and the list of other sections names the extremal properties of 4.3(b) as following in a few lines from 4.2.
  - The module docstring says the same.
  - `IsGreatest` and `IsLeast`, which no declaration uses any more, leave the Mathlib contract line.
- **b/C02 (applied).** I searched the pinned Tau Ceti for `lovaszExtension`, "Lovász extension", "Choquet" and the Matroid and Optimization folders, and found no Lovász extension. "From Tau Ceti" now says: "The pinned Tau Ceti has no Lovász extension, so the companion Lean file restates `lovaszExtension` from MatroidOptimization." The Conventions list of restated definitions adds "which the pinned Tau Ceti does not have".
- **a/N02 = b/N03 (applied).** The README now uses "triangle defect" throughout: the Conventions (Square defect and Sources bullets), 4.1 and 4.2 (twice), and the docstrings of `integrable_and_integral_triangleDefect` and `rankDist_add_rankDist_supConv`. "Triangle defect" matches the Summary and the Lean name, so no Lean name changes.
- **b/N01 (applied, and the pattern repaired).** Section signs that cited another roadmap without its name now carry the name. In the Conventions "Filtrations" bullet these are §3.2, §3.3, §4.2, §4.3, §5.1, §7.1, Layer 8 and §7.2(b), all now "ContinuousRankLatticesAndFiltrations §…". The same pattern elsewhere:
  - the "Formal statements" bullet: "the formula of its §5.1";
  - the opening of Layer 5: "its §8.1, so §8.1";
  - the Scope paragraph on shift lattices: "its §1.5(a)" and "its completeness theorem §2.2(a)". This roadmap has its own §2.2, so the last one could have been read as a citation of it.

  Citations inside list items that open with the roadmap's name (Scope, "Stated elsewhere") and under "### From …" headings are unambiguous and stay as they are.
- **a/N03 = b/N02 (applied).** I fetched Cornut, arXiv 1703.08047v2, through the sources service under the new key `Cor18`, an open repository, certified. I checked its numbering in that text: 2.2.3 at Cor18 lines 229–245, 2.2.4 at lines 246–264, 2.2.9 at lines 308–343, 2.2.10 with Lemma 3 at lines 344–397, 2.3.1 at lines 398–444, and 2.3.7 at lines 545–563. Its setting is a bounded modular lattice of finite length with a rank function (2.1.3, lines 110–118). It states none of the meet-of-joins formula, the sorting inequality, the convergence theorems or the square defect. "Classical comparison" sentences are added after the source notes of four sections:
  - **2.3:** the levelwise lattice of ℝ-filtrations (2.2.9), and the distance of the pairing ⟨f, g⟩, which is M(f, g) (2.3.1, 2.3.7). The pairing's mass at (γ_i, δ_j) is r_(i,j) − r_(i+1,j) − r_(i,j+1) + r_(i+1,j+1) with r = rank(x_i ∧ y_j). That is the mass of ν_(x,y) given by ContinuousRankLatticesAndFiltrations §4.2.
  - **4.2:** the sum as the join of meets ⨆_(a+b=c)(f_a ⊓ g_b), with no regularisation, and its non-associativity (2.2.3, 2.2.9).
  - **5.1:** the formula of (a) as the extension of a deg with deg(⊥) = 0 (2.2.10, the proof of Lemma 3).
  - **5.3:** the bijection between ℝ-filtrations of a finite Boolean lattice and functions on its atoms, compatible with dilations and sums (2.2.4).

  The Conventions "Sources" bullet adds "Cor18 is a classical comparison for lattices of finite length". `References` gains a Cor18 entry citing arXiv v2, whose numbering is used. `sources.toml` gains the Cor18 entry: venue Confluentes Math. 10 (2018), no. 2, 3–49, doi 10.5802/cml.49, as the service's metadata gives it; I did not compare the published numbering. I added nothing at 3.3: Cornut's Proposition 7 (completeness) is the subject of ContinuousRankLatticesAndFiltrations §6.2, not of 3.3.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) route via PartIII §4.2(a) | chain [0, 1], s = 1 (a < 0), 1/2 (a = 0), 0 (a > 0), at a = 0; L a point | net b < 0 is constant 1, limit 1 = ⨅_(b<0) s_b; net b > 0 is constant 0, limit 0 = ⨆_(b>0) s_b; s_0 = 1/2 differs from both, as the Check of (d) says; a point: every net is constant | holds; index sets Iio a and Ioi a (reversed order) are nonempty and directed, val ∈ [0, val(⊤)] | route rewritten |
| 5.3(a) without positivity | α = ∅; α = {1} with w = 0; α = {1, 2} with w = (1, −1), X = (0, 2); family constantly ⊤ | ∅: Set α has one point, the empty X is unique, both sides true; w = 0: val ≡ 0, both sides true for x^X; w = (1, −1): a·val(x^X_a) = −a on (0, 2], 0 for a > 2; a·(val(⊤) − val(x^X_a)) = 0 for a ≤ 0; constant ⊤: ⨅ = ⊤ ≠ ∅, no X; both sides false | equivalence independent of w | `hw` dropped |
| 4.3(b) from 4.2 (deleted from Lean) | x = y = const_0 against const_1 and const_(−1); X uniform, Y = −X with z_0 = ⊥ | const_1 at 1 is ⊤ but x_a ⊔ y_(1−a) = ⊥ for 0 < a < 1, so it fails the greatest half; const_(−1) at 0 is ⊥ but x_0 ⊓ y_0 = ⊤, so it fails the lower inclusion; z_0 = ⊥ < ⊤ = (x ∗ y)_0, so z fails left-continuity only | README Checks unchanged and consistent | Lean declaration removed |
| Cor18 2.3 comparison: pairing = M | 1_(ℓ₁), 1_(ℓ₂) in K², normalised dimension | ⟨f, f⟩ = 1·1·(1/2) = 1/2 = M(1_ℓ, 1_ℓ) = ‖1_ℓ‖²; ⟨1_(ℓ₁), 1_(ℓ₂)⟩ = 0 (ℓ₁ ∧ ℓ₂ = 0); d² = 1/2 + 1/2 − 0 = 1, as the Check of 2.3 finds | agrees | comparison added |
| Cor18 4.2 comparison: join of meets | 1_(ℓ₁) + 1_(ℓ₂) | c ∈ (0, 1]: terms ℓ₁ (a = c) and ℓ₂ (a = 0), join K²; c ∈ (1, 2]: every term ℓ₁ ∧ ℓ₂ or 0, join 0; so const_1, as the Check of 4.2 finds from the meet of joins | agrees | comparison added |
| Cor18 5.1 comparison | flag of 𝔽₂², levels 1 < 4 | γ₁·deg(1_X) + (γ₂ − γ₁)·deg(f(γ₂)) = 1·2 + 3·1 = 5, the Check of 5.1 | agrees | comparison added |
| Cor18 5.3 comparison | α = {1, 2}, X = (−1, 3) | atoms {1}, {2}; f(γ) = ⋁{atoms x : f♯(x) ≥ γ} = {i : X_i ≥ γ}: α for γ ≤ −1, {2} on (−1, 3], ∅ after, the family of the first Check of 5.3 | agrees | comparison added |
| Supplier contract PartIII §4.2(a) | as stated at the head of its pull request | "every increasing net in L with val bounded above converges … to the least upper bound …; dually …", for a metric lattice whose metric is complete | states what 1.1 uses | entry added |

## Checks

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean`, run from the content checkout, gives 11 warnings "declaration uses `sorry`", one for each of the 11 theorems left, and no error.
- **Binder check.** I put `#check @…` for all 24 declarations (13 definitions, 11 theorems) at the end of a scratch copy and elaborated it once, with no error. Each theorem carries its binders in its own signature, and the file has no `variable`. Compared with the README, the elaborated types match. The only type that changed is `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le`, which is now `∀ {α} [Fintype α] (w : α → ℝ) (x : ℝ → Set α), IsSquareIntegrableFiltration (fun A => ∑ i, A.indicator w i) x ↔ ∃! X, x = fun a => {i | a ≤ X i}`. That is the README's new generality.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 59 roadmaps, 208 edges, 0 problem(s)

  No UPWARD and no CYCLE line.
- **Section check** (`gate --sections`):

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  The new need `ContinuousRankLatticesAndFiltrationsPartIII 4.2` has the roadmap's name directly before the id. The content repository's citation reader (`gen_umbrella.py`, "bare" form) reads that as PartIII's §4.2, and drops an unsigned id only when it continues a list. Had the id been read as this roadmap's own 4.2, the path 1.1 → 4.2 → 1.2 → 1.1 would have shown as a CYCLE.
- **Citation resolve** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere.

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes (head of its pull request) | yes | (a): monotone nets with bounded val converge to their least upper bound or greatest lower bound in a metric lattice whose metric is complete |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes (head of its pull request) | yes | (c): rd is complete; (d): the complete-lattice structure in which ⨅ and ⨆ are taken |

## For the maintainer

- **Suppliers.** No supplier addition (`additions.json` stays `{"additions": []}`), and `design/plan.json` is unchanged. The new citation is of ContinuousRankLatticesAndFiltrationsPartIII, which is already a supplier, is earlier in the merge order, and is read at the head of its pull request.
- **Lean names.**
  - `isGreatest_and_isLeast_supConv` no longer exists. No other roadmap or package cites it: `roadmaps grep --fixed` finds no match on main or in any open roadmap pull request, and no other board package mentions it.
  - `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` now takes `w` explicitly and has no positivity hypothesis.
- **Ownership.** I checked ownership against the open roadmap pull requests through the sibling checkouts the brief lists (ContinuousRankLatticesAndFiltrations, PartII, PartIII and LatticeSystemsWithRealScalingAndPlaces) and through `roadmaps resolve`. This round introduces no new owned object.
- **Sources.** A new source, Cor18 (arXiv 1703.08047v2), is certified as an open repository. `needs-references.toml` was not needed. The service rewrote the LSABC26 entry of `sources.toml` only by moving its `version_note` line; the content is unchanged.
