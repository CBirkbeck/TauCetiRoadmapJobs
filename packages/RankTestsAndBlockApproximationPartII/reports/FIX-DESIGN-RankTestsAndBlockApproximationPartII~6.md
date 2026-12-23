# FIX-DESIGN-RankTestsAndBlockApproximationPartII~6

This round repairs the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~5`, a review of `2623937`. The review has:
- one finding, F01 (P2), which re-raises F01;
- one small correction, C01, applied below under "Small corrections";
- no format notes.

Its "For the human reviewers" items (the scope of the finite-field headline, and the OAI26lib licence) are not findings. Nothing was changed for them.

All three editable files changed: `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

Old: the length test for freeness and the monomial ideals of truncated polynomial rings were this roadmap's own §§1.3–1.4, each with a "belongs in" sentence.

New: they are planned supplier additions, DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5. Each is a plan `gaps` entry holding its unit. 2.1, 2.3 and 2.4 cite them, and the supplier contracts state them in full. Statements, routes and Checks are kept.

### Why the finding is right

- **Neither statement is special to this roadmap.** The length test is stated for any commutative ring of finite length. The truncated ring A_e is stated for any finite σ and any e with every e_i ≥ 1. A text on either subject would state them this way. So the brief's exception for statements special to this roadmap does not apply.
- **Both suppliers are active roadmaps on main.** Both are under `TauCetiRoadmap/`, neither under `Completed/`, and neither is still in a pull request. So the exception for completed or open suppliers does not apply either.
- **The rule is therefore a supplier addition.** The design-stage rule says to plan such a statement as a `gap:<slug>` with a `gaps` entry naming its supplier and section, and to list it under the supplier contracts as a section the package adds. The package then writes each entry as a unit under `additions/`.

My objection last round was that the package lane's section check applies no addition, so citations of additions would stay UNRESOLVED there. That objection does not decide ownership:
- other board designs plan and cite additions this way, for example LanglandsParametersAndPacketsDictionary (ReductiveGroups §9D.10) and PresentableNCategories (EnhancedDerivedSheaves §E0.9);
- the check below shows that the citations resolve as soon as the units are in place.

### What changed, place by place

- **Layer 1.**
  - §§1.3 and 1.4 leave the layer. Their ids are not reused.
  - The layer's title, introduction, Examples and Dependencies are back to the two statements 1.1 and 1.2.
- **Layer 2.**
  - 2.1: the Module-structure bullet cites ZeroDimensionalIdeals §2.5; *Needs:* `ZeroDimensionalIdeals §2.5 (…); Mathlib …`.
  - 2.3: the route sentence of (a); *Needs:* `2.1, 2.2; DeformationAndDerivedPatchingAlgebra §7.11 (…); ZeroDimensionalIdeals §2.5 (…); Mathlib …`.
  - 2.4: the route bullet; *Needs:* `2.1, 2.3; ZeroDimensionalIdeals §2.5 (…)`.
  - The Layer 2 Dependencies paragraph.
- **Overview and Conventions.** The Summary's supplier sentence, "How to read the build", and the two "Reading the library" bullets.
- **Scope and ownership.**
  - Layer 1 owns two statements again.
  - A new paragraph names the two additions, each with its supplier, layer and id.
  - "The libraries" lists only what this roadmap's own sections use.
  - The sentence on nearby roadmaps also covers the two additions.
- **Supplier contracts.**
  - New subsections `From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra` (§7.11) and `From TauCetiRoadmap.ZeroDimensionalIdeals` (§2.5). Each gives the full statement, the route with its Mathlib declarations, every Check of the former §§1.3–1.4, and where it is used.
  - The five Mathlib bullets and the Tau Ceti `basisQuotient` bullet that only the units use moved into those subsections.
- **plan.json.**
  - Targets 1.3 and 1.4 are removed. The Layer 1 title and the summary are back to the planned-addition form.
  - The prerequisites of 2.1, 2.3 and 2.4 are now `gap:length-test-for-freeness` and `gap:monomial-ideals-of-truncated-polynomial-rings`.
  - The two supplier rows are restored.
  - The two `gaps` entries hold `supplier`, `section`, `needs` and the unit text in `detail`. The units gained the two Checks that were added last round: residue degree 1 in the algebra form, and e_i ≥ 1 for locality.
- **sources.toml.** In the `cited_for` list of OAI26lib, "1.3" and "1.4" are replaced by "Exact supplier contracts", where its locators Full.head, Full.info, Full.stair and Full.tail now stand.

### Same pattern elsewhere

I searched for `1.3`, `1.4`, the two supplier names, "four" and "Layer 1" in the README and the plan. Every mention is repaired:
- the overview and "How to read the build";
- Conventions;
- 2.1, 2.3 and 2.4, and the Layer 2 Dependencies;
- Scope and ownership, and the supplier contracts;
- in the plan: the Layer 1 title, the summary, the prerequisites, the suppliers and the gaps.

No other statement of this roadmap belongs to another roadmap on main. 1.1 and 1.2 are linear algebra that no roadmap states. 6.1 is a statement of Part I, which is a board design and not on main.

### The units, checked by the worker's own addition check

I built a scratch package: this README, the plan, an `additions.json` with two records, and the two units cut from the plan's `detail`. I ran it against a shared clone of content main `a47988c`.
- **`additions.package_problems`: none.**
  - Both units apply at the ends of their layers.
  - The ids 7.11 and 2.5 are the ones the worker gives: DeformationAndDerivedPatchingAlgebra Layer 7 ends at §7.10, and ZeroDimensionalIdeals Layer 2 ends at §2.4.
  - The README cites `<Supplier> §<id>` for both.
- **No reason to skip either id.** DeformationAndDerivedPatchingAlgebra mentions "§7.11" once, in "Boxer–Calegari–Gee–Pilloni, §7.11", which cites a source. ZeroDimensionalIdeals mentions 2.5 only as Sturmfels's "Proposition 2.5" and "display (2.5)".
- **`additions.write_package`.** Both READMEs are written, and no id is remapped (`ids: {}`).
- **The section check with the units in place.** I added Part I's board README and this README to the clone and committed. `gate --sections` in place then gives `sections: 0 finding(s)`. Negative control: with main's two supplier READMEs restored, exactly the four lines below come back.
- **No second adder.**
  - The only open change to DeformationAndDerivedPatchingAlgebra is #3027. Its Layer 7 also ends at §7.10, with Layer 8 next.
  - ZeroDimensionalIdeals has no open change (`roadmaps overlaps`).
  - No board package records or plans an addition to either layer.
  - `roadmaps grep` finds no `ZeroDimensionalIdeals §2.5` or `DeformationAndDerivedPatchingAlgebra §7.11` on main or at any open head.
- **Ownership, rechecked.** `roadmaps grep` over main and the 425 open heads finds no other owner of either statement:
  - searching for annihilators of monomial ideals and for opposite monomials finds only an unrelated Koszul annihilator in PadicHodgeTheory;
  - searching for length bounds and numerical freeness criteria finds only the Wiles–Lenstra–Diamond and Böckle criteria and other unrelated hits.

## Small corrections

C01 is applied.

In plan.json, the three entries were:
- 5.5 "identity";
- 5.5 "small subsets";
- 6.5 "identity".

All three move from `tests` to a new list `boundaryCases` on their targets. Each now ends with the README's sentence that every candidate passes it, so it does not test the construction. They stay in the README as boundary cases.

**Same pattern.** The README Check of 5.6, "N = 1 says little", is passed by every pair of frames: their tuples both have dimension rP², and for δ ≥ 1 any two tuples of equal dimension are δ-near (RankTestsAndBlockApproximation §1.2). It is now a `**Boundary case.**` paragraph after the Checks of 5.6, with the same sentence, and its plan entry moves to `boundaryCases`.

The other `degenerate` entries all test something:
- the zero code and rank 0 test that the definitions admit rank 0;
- the empty products test that (product) agrees with (dim);
- one copy (3.5, 6.3) and reflexive descent (6.2) are instances of a stated property;
- 1.2 "zero maps" separates existence from uniqueness;
- 6.4 "codes that are not good" says what the definition does not constrain.

The plan now has 28 targets, 60 tests and 2 gaps (2 for suppliers):
- 73 tests before;
- minus 9 that went with targets 1.3 and 1.4;
- minus 4 boundary cases.

## Adversarial pass on the new and changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11 bound and equality | A = k[ε]/(ε²), length 2: M = k (n = 1), A × k (n = 2), A² (n = 2) | 1 < 1·2; 3 < 2·2; 4 = 2·2 with the unit vectors a basis. Kernels of A^n → M have lengths 1 (the ideal (ε)), 1 (0 × (ε)) and 0 | equality exactly when the kernel is 0, that is, for a basis | moved into the unit |
| §7.11 finite length | A = ℤ, M = ℤ × ℤ/2, generators (1,0), (0,1) | ∞ = 2·∞, but 2·(0,1) = 0, so the family is not a basis | the hypothesis is needed; Check kept | none |
| §7.11 degenerate | n = 0; the zero ring | M = 0, both sides 0, empty family a basis; zero ring: length 0, M = 0, 0 = n·0 | holds both ways | none |
| §7.11 local form | A = k[ε]/(ε²): M = k, A × k, A², 0 | ρ = 1, 2, 2, 0; 1 < 2, 3 < 4, 4 = 4, 0 = 0; free exactly for A² and 0 | equality exactly for free M | none |
| §7.11 algebra form | A_(2,2) over k; 𝔽₄ over 𝔽₂ | length of A_(2,2) over itself 4 = dim_k 4, residue degree 1. 𝔽₄: length 1 over itself, dimension 2 = 1·[𝔽₄ : 𝔽₂] (`IsLocalRing.length_restrictScalars`, Mathlib `RingTheory/LocalRing/Length.lean:55`) | residue degree 1 is needed; the Check is in the unit | Check added to the unit |
| §2.5 basis and locality | σ empty; e = (2, 2); e = (2, 0) | box {()}, dim 1 = empty product; dim 4 = 2·2, (x, y)³ = 0; e = (2, 0): 1 lies in the ideal, A_e = 0, box empty, dim 0 = 2·0, not local | e_i ≥ 1 is needed for locality only | Check added to the unit |
| §2.5 annihilator and test | e = (2, 2): 𝔞 = (x, y), (x), 0, A_e | N = {(0,0)}: a·x = a₀x + a₂xy and a·y = a₀y + a₁xy vanish exactly when a₀ = a₁ = a₂ = 0, so Ann = K·xy. N = {(0,0),(0,1)}: Ann = span{xy, x} = (x). N = box: Ann = A_e. N = ∅: Ann = 0. Quotient dimensions 1, 2, 4, 0 = #N | reflected monomials, both directions | none |
| §2.5 reflection step | general 𝔞 generated by monomials, g = Σ g_b x^b, x^c ∈ 𝔞 | g·x^c = Σ g_b x^(b+c), with distinct surviving terms. So g kills 𝔞 exactly when g_b = 0 whenever some x^c ∈ 𝔞 has c ≤ e − 1 − b, that is, whenever x^(e−1−b) ∈ 𝔞 | the route's claim holds | none |
| §2.5 monomial hypothesis | (x − y) in A_(2,2), over ℚ and in characteristic 2 | (x − y)·a = a₀x − a₀y + (a₂ − a₁)xy, so the ideal is span{x − y, xy}. Ann: g₀ = 0, g₁ = g₂, so Ann = span{x + y, xy}, dimension 2, with monomial span K·xy of dimension 1. In characteristic 2, Ann equals the ideal and still has the monomial xy only | the hypothesis is needed | none |
| §2.5 free modules | F = A_(2,2)², 𝔞 = (x) | 𝔞F = (x)², of dimension 2·2 = 4; quotient 2·#N = 2·2 = 4; the test is x·v = xy·v = 0 componentwise | as stated | none |
| 2.1 cites §2.5 with e = (m, B) | m = 0 or B = 0; m = B = 2 | A_(0,B) = 0 and the laws force J = 0, as 2.1 says; locality is used only for m, B ≥ 1. A_(2,2) is local with 𝔪J = xJ + tJ | the cited case has every e_i ≥ 1 wherever locality is used | citation |
| 2.3(a) cites §7.11 and §2.5 | J = A_(2,2), r = 1; J = k | A_(2,2): length 4 = mB, ρ = 1, 4 = 1·4, so J is free. J = k: dim 1 ≠ rmB = 4, and length 1 < 1·4 | consistent with the Checks of 2.3 | citation |
| 2.4 cites §2.5 | A_(2,2), r = 1: κ = (1, 0), κ = (0, 1); n = 1 | I_κ = (t, x), N = {(0,0)}, quotient 1 = 1 + 0, test x^(1,1) = xt. I_κ = (1, xt) = A, N = ∅, quotient 0 = hull sum (0 + 0). I′_1 = (x, t), quotient 1·1·1 | the Checks of 2.4 agree with §2.5 | citation |
| 5.6 boundary case | N = 1, any two frames of good codes of rank r | both tuples have dimension rP² (5.4(c)). With S = 0 the codimension is rP² ≤ 1·rP², so they are 1-near. A wrong operator family op′ = op + id passes too | passes every candidate, so it tests nothing; the Check of 5.6 on the bound for b stays | relabelled as a boundary case |
| C01 plan entries | 5.5 with u = p = id; 5.5 with W_s = {0}; 6.5 with φ = id; also op′ = op + id | op(λ)v = op(λ)v; 0 = 0; E(A) is 0-near itself, hence (1/N)-near, for every E | none tests the construction | moved to `boundaryCases` |

The Checks of Layers 3–6 use A_(m,B) only through 2.1–2.4, which are recomputed above.

## Supplier citations of the changed sections

The Part I rows were checked in `packages/RankTestsAndBlockApproximation/design/README.md`: §1.1 is at line 36, §1.2 at line 56 and §1.3 at line 78. For the planned additions, "found" means the unit applies at that id on main, by the worker's own check.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | planned addition; it applies at the end of Layer 2 on main `a47988c` (`package_problems`: none) | yes: A_e, its box basis, and locality for every e_i ≥ 1 | e = (m, B), with m, B ≥ 1 wherever locality is used |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | planned addition; it applies at the end of Layer 7 on main `a47988c` | yes: the local form, and lengths equal to dimensions for residue degree 1 | the case A_(m,B), of length mB |
| 2.3 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: the box basis, for freeness of J | mB > 0 gives every e_i ≥ 1 |
| 2.4 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: 𝔞F for F free, its opposite-monomial test, and dim F/𝔞F = ρ·#N(𝔞) | I_κ and I′_n are generated by monomials |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes (board design, earlier in the merge order), line 56 | yes: "for δ ≥ 1 any two tuples of equal dimension are δ-near, with S = 0" | used in the boundary case only |

## Checks

**Dependency check** (`gate --candidate`), after the edits:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 214 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. DeformationAndDerivedPatchingAlgebra and ZeroDimensionalIdeals are on main, so neither edge can be upward.

**Section check** (`gate --sections`), after the edits:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:137: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:203: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:632: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Lines 137, 177 (two) and 203 are the two planned additions**, cited by the ids their units take. They resolve once the units are in the suppliers. In the scratch clone with both units applied and Part I's README present, the same check gives `sections: 0 finding(s)`. The negative control above shows these lines come back when the units are removed.
- **The other 15 lines are Part I.** They are the lines the review set aside. Part I is a board design, earlier in the merge order, neither on main nor in an open pull request.
- No CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears.

**Other checks run with the worker's own modules:**
- **Plan validation** (`validate_plan`): no problem. The summary line is "design of RankTestsAndBlockApproximationPartII: 6 layers, 28 targets, 60 tests, 2 gaps (2 for suppliers)".
- **Text scans** of the README: no hit from the LaTeX, TeX residue, pull-request number, process residue, layer-id and target-id scans. No machine path is in any of the three files.
- **`depgraph.sign_problems`**: none, on the whole README and on the changed lines.
- **`roadmaps resolve`**: one lead, line 26, `RankTestsAndBlockApproximation §§1.1`. This is the same Part I case.
- **Library names.** The resolver does not check Lean names outside TauCetiRoadmap on this host, so each name the README now cites was checked by hand at the pins:
  - Mathlib `RingTheory/Length.lean`: `Module.length_eq_zero_iff` (line 47), `Module.length_eq_add_of_exact` (168), `Module.length_pi` (245), `Module.length_of_free_of_finite` (271), `Module.length_eq_finrank` (292);
  - Mathlib `RingTheory/LocalRing/Module.lean:68`: `IsLocalRing.map_mkQ_eq_top`, in `namespace IsLocalRing`;
  - Mathlib `RingTheory/LocalRing/Length.lean:55`: `IsLocalRing.length_restrictScalars`;
  - Mathlib `RingTheory/MvPolynomial/Ideal.lean:44`: `MvPolynomial.mem_ideal_span_monomial_image`;
  - Mathlib `RingTheory/MvPolynomial/Basic.lean:201`: `MvPolynomial.basisMonomials`;
  - Tau Ceti `RingTheory/MvPolynomial/Groebner/NormalForm.lean:183`: `MonomialOrder.IsGroebnerBasis.basisQuotient`, which needs a Gröbner basis whose leading coefficients are units.

**Not run:**
- **Lean.** This is a design, so there is no `Suggested.lean` and no `#check @name` comparison. Neither addition is a headline. The Conventions' list of formal statements (1.1, 2.4, 4.1–4.4, 6.4, 6.5) is unchanged.
- **Sources.** Nothing new was fetched, and no `needs-references.toml` was written. The units cite no source. They derive their statements from the Mathlib declarations on their needs lines, and the derivation is in their routes.

## For the maintainer

- **The package writes two supplier additions.** From the plan's `gaps` it writes:
  - `additions/length-test-for-freeness.md` (DeformationAndDerivedPatchingAlgebra, Layer 7, id 7.11);
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md` (ZeroDimensionalIdeals, Layer 2, id 2.5);
  - the two records of `additions.json`.

  Each unit is the text after "Unit, as the package writes it" in its `detail`, and the worker's check accepts both at main `a47988c`. The ZeroDimensionalIdeals unit also needs one theorem in that roadmap's `Suggested.lean`, which states a headline per section; the `detail` says so.
- **The package's section check will still report the four addition lines.** That check (`package_section_check`, through `sections.check_overlay`) applies no supplier addition. A package that cites its additions as `<Supplier> §<id>`, as `additions.package_problems` requires, therefore meets those four lines until the units are on main. The same holds for every board package with additions. This is a tooling matter, and this repair changes nothing for it.
- **Part I's 15 lines remain**, as before.
- **Names other roadmaps cite.** Nothing other roadmaps cite changed. This design is not on main, and no roadmap cites its former §§1.3–1.4. Those ids are now unused and are not reused.
- **Settled ownership.** This round returns to the ownership of the first review's F03 and of the accepted planning rule. If a later review asks for these statements to be stated here again, the evidence above answers it: both statements are general, and both suppliers are active roadmaps on main.
