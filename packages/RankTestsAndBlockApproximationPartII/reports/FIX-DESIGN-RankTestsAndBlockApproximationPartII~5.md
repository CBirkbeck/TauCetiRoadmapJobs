# FIX-DESIGN-RankTestsAndBlockApproximationPartII~5

This repairs the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~4`, a review of `4e7593e`. It has one finding, F01 (P2), which re-raises the F01 of the two earlier reviews. It lists no small corrections and no format notes. Its "For the human reviewers" items are not findings, and nothing was changed for them: the scope of the finite-field extension, the staging question, and the licence.

All three editable files changed: `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied differently

Old: 2.1, 2.3 and 2.4 needed DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5, planned additions absent from both suppliers, kept as plan `gaps`. New: both results are §1.3 (length test for freeness) and §1.4 (monomial ideals of truncated polynomial rings), ending Layer 1, each saying where it belongs; all citations point there; plan.json has no gaps.

### Why the repair differs from the one asked

The finding is right: an implementer cannot resolve the four citations at the suppliers, and the section check reports all four as UNRESOLVED. The repair the review asks for cannot be made here, and would not clear the defect:

- **The files cannot be written in this lane.** The review asks for `additions.json` and `additions/<slug>.md`. This repair may edit only `design/README.md`, `design/plan.json` and `sources.toml`.
- **The package lane would refuse the citations too.** That lane's section check (`package_section_check` in the worker's `lanes/package.py`, through `sections.check_overlay`) writes the package README into a clone of content main. It adds the READMEs of open-pull-request suppliers, but it applies no supplier addition. So `ZeroDimensionalIdeals §2.5` and `DeformationAndDerivedPatchingAlgebra §7.11` would still be UNRESOLVED there, and that check blocks. Meanwhile `additions.package_problems` requires the README to cite exactly `<Supplier> §<id>`. The two requirements cannot both be met, so a package written as planned would be refused on these lines.
- **The rules allow the other repair.** A gap finding "is repaired by writing the addition (or by stating the statement in this roadmap) and citing it". The package lane accepts a `gaps` entry realised as "a section of this roadmap". The plan now has no gaps entries at all, so the package records `{"additions": []}`.
- **The review's request to keep the settled supplier ownership is met.**
  - Each section ends its statement with a sentence naming where it belongs: DeformationAndDerivedPatchingAlgebra Layer 7 (beside the freeness criteria over local rings of its §7.5) and ZeroDimensionalIdeals Layer 2.
  - Scope and ownership repeats both sentences.
  - The mathematics is the unit text the three reviews checked, unchanged apart from the extra Checks below.

This is a reversal of where the first review's F03 put the two statements. F03 is satisfied in content: nothing is duplicated, and the owners are named. It cannot be satisfied in delivery, for the two reasons above.

### What changed, place by place

- **Layer 1.**
  - New sections: §1.3 (statement, local form, algebra form, route, ownership sentence, locator, *Needs:*, Checks) and §1.4 (statement, route, ownership sentence naming Tau Ceti's `MonomialOrder.IsGroebnerBasis.basisQuotient` for the first basis, locator, *Needs:*, Checks).
  - Two new Checks, both discriminating: in §1.3, residue degree 1 is needed (𝔽₄ over 𝔽₂: length 1, dimension 2); in §1.4, e_i ≥ 1 is needed for locality.
  - The layer title gains "lengths and monomial ideals". Its introduction, Examples and Dependencies are updated to cover the new sections.
- **Layer 2.**
  - 2.1: the Module-structure bullet, and *Needs:* `1.4; Mathlib …`.
  - 2.3: the route (a) sentence, and *Needs:* `1.3, 1.4, 2.1, 2.2; Mathlib …`.
  - 2.4: the route bullet, and *Needs:* `1.4, 2.1, 2.3`.
  - The Layer 2 Dependencies paragraph.
- **Overview and Conventions.**
  - The Summary's supplier sentence, and "How to read the build" (Layer 1 now proves four facts).
  - Conventions, "Reading the library": the "no counterpart" bullets now cite 1.3 and 1.4, and the last bullet no longer mentions supplier additions.
- **Scope and ownership.**
  - Layer 1 now owns four statements; 1.3 and 1.4 each carry a "belongs" sentence.
  - The paragraph "It adds two general statements to roadmaps on main …" is removed.
  - "The libraries" names length, Nakayama's lemma, the monomial membership test and Tau Ceti's standard-monomial bases.
- **Supplier contracts.**
  - The subsections `From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra` and `From TauCetiRoadmap.ZeroDimensionalIdeals` are removed, since neither roadmap is a supplier any more. Their statements, routes and Checks are now §§1.3–1.4.
  - From Mathlib gains the nine declarations, each with what it says.
  - From Tau Ceti gains `MonomialOrder.IsGroebnerBasis.basisQuotient`.
- **plan.json.**
  - The summary, and the Layer 1 title.
  - New targets 1.3 and 1.4, with the original design's proposed names, locators, Mathlib prerequisites and API, and 4 and 5 tests.
  - The prerequisites of 2.1, 2.3 and 2.4: `gap:` → `target:1.3` / `target:1.4`.
  - The DeformationAndDerivedPatchingAlgebra and ZeroDimensionalIdeals supplier rows are removed, and `gaps` is now `[]`.
- **sources.toml.** OAI26lib `cited_for` gains "1.3" and "1.4" for the two locators.

**Same pattern elsewhere.** Every other mention of the two additions was found with a search for `§7.11`, `§2.5`, the two supplier names and "adds", and repaired: the overview, Conventions, the three sections, the Layer 2 Dependencies, Scope, the contracts and the plan. No other planned addition exists.

### Locators and declarations, checked at the pins

- **OAI26lib Extraction/Corner.lean.**
  - `Full.head` (line 86 of the cached Extraction/Corner.lean): `finrank (Sq 1) = r` with a bijective synthesis, under `Full`, which includes `0 < m * B`. This is the A_(m,B) case of 1.3, by a count of dimensions.
  - `Full.info`, `Full.stair`, `Full.tail` (lines 130, 185, 205): the two-variable staircase and tail cases of 1.4.
- **Mathlib at `9a422c5`.**
  - `RingTheory/Length.lean`: `Module.length_eq_zero_iff` line 47, `Module.length_eq_add_of_exact` line 168, `Module.length_pi` line 245 (`length (ι → M) = ENat.card ι * length M`), `Module.length_of_free_of_finite` line 271 (`length M = finrank M * length R`), `Module.length_eq_finrank` line 292.
  - `RingTheory/LocalRing/Module.lean:68`: `IsLocalRing.map_mkQ_eq_top`.
  - `RingTheory/LocalRing/Length.lean:55`: `IsLocalRing.length_restrictScalars`, `length A M = length B M * length (ResidueField A) (ResidueField B)` for a local `A → B` with a scalar tower.
  - `RingTheory/MvPolynomial/Ideal.lean:44`: `MvPolynomial.mem_ideal_span_monomial_image`.
  - `RingTheory/MvPolynomial/Basic.lean:201`: `MvPolynomial.basisMonomials`.
- **Tau Ceti at `f98bd9c`.** `RingTheory/MvPolynomial/Groebner/NormalForm.lean:183`: `MonomialOrder.IsGroebnerBasis.basisQuotient`, the standard-monomial basis. It has no annihilator statement.

### Ownership, rechecked

`roadmaps grep` on main and the 423 open heads, for annihilators of monomial ideals, opposite or reflected monomials, and length bounds with equality for bases, finds no statement of 1.3 or 1.4. Its only hits are unrelated: a Koszul annihilator in PadicHodgeTheory, and Selmer length bounds. DeformationAndDerivedPatchingAlgebra §7.5 ("Infinite rank local freeness and complete flat models") and ZeroDimensionalIdeals Layer 2 (ending at §2.4, "Joint eigenvectors") on main still state neither. So this roadmap is the only one stating them, and each section names the roadmap and layer where it belongs.

## Adversarial pass on the new and changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 bound and equality | A = k[ε]/(ε²), length 2: M = k (n = 1), A × k (n = 2), A² (n = 2) | 1 < 1·2; 3 < 2·2; 4 = 2·2, unit vectors a basis; the presentation kernels have lengths 1, 1, 0 | equality exactly for a basis | new section |
| 1.3 finite length | A = ℤ, M = ℤ × ℤ/2, n = 2 | length ∞ = 2·∞, but (0, 1) has annihilator 2ℤ ≠ 0, so the generators are not a basis | the hypothesis is needed | Check kept |
| 1.3 degenerate | n = 0; A = 0 | M = 0: 0 = 0·length(A), and the empty family is a basis; zero ring: length(A) = 0, M = 0, 0 = n·0, and every family is a basis of 0 | holds in both directions | Check kept |
| 1.3 local form | A = k[ε]/(ε²): M = k, A × k, A², 0 | ρ = 1, 2, 2, 0; bounds 1 < 2, 3 < 4, 4 = 4, 0 = 0; free exactly for A² and 0 | equality exactly for free M | new section |
| 1.3 algebra form | A_(2,2) over k; 𝔽₄ over 𝔽₂ | A_(2,2): length 4 = dim 4, residue degree 1; 𝔽₄: length_𝔽₄(𝔽₄) = 1, but dim over 𝔽₂ = 2 = 1·[𝔽₄ : 𝔽₂] (`IsLocalRing.length_restrictScalars`) | residue degree 1 is needed | new Check |
| 1.4 basis and locality | σ empty; e = (2, 2); e = (2, 0) | empty: A_e = K, box {()}, dim 1 = empty product, maximal ideal 0; (2, 2): dim 4 = 2·2, maximal ideal (x, y) with (x, y)³ = 0; (2, 0): X_2⁰ = 1 lies in the ideal, A_e = 0 (box empty, dim 0 = 2·0), not local | e_i ≥ 1 is needed for locality only | new Check |
| 1.4 annihilator, test, free modules | brute force over ℚ: every monomial ideal (upward-closed box set) for e = (), (1), (2), (3), (2,2), (2,3), (3,3), (2,2,2), (3,2,2); F = A_e² | 117 ideals (2, 2, 3, 4, 6, 10, 20, 20, 50). In each: dim Ann(𝔞), from the multiplication matrices, = #{x^(e−1−a) : a ∈ N(𝔞)}, the same monomials; common kernel of the x^(e−1−a) = 𝔞 (dimension and monomials); on A_e², kernel 2·dim 𝔞 and quotient 2·#N(𝔞) | all three claims hold in each case, three variables included | new section |
| 1.4 examples | e = (2, 2): 𝔞 = (x, y), (x), 0, A_e | N = {(0,0)}: Ann = K·xy; N = {(0,0),(0,1)}: Ann = span{x, xy} = (x); N = box: Ann = A_e; N = ∅: Ann = 0 | agree with the brute force | Checks |
| 1.4 monomial hypothesis | (x − y) in A_(2,2), over ℚ and in characteristic 2 | (x − y) = span{x − y, xy}, rank 2; Ann: g(x − y) = g₀x − g₀y + (g₂ − g₁)xy = 0 ⇔ g₀ = 0, g₁ = g₂, so Ann = span{x + y, xy}, dim 2, of which the monomial span is K·xy, dim 1 | no set of monomials spans it | Check kept |
| 1.4 route, reflection step | a = (0, 0), x^c = x in (x) ⊂ A_(2,2) | c₁ = 1 > 0 = a₁; x^(e−1−a)·x = xy·x = x²y = 0. Coefficient of 1 in f = f₀ + f₁x + …: the coefficient of xy in xy·f is f₀ | as stated | none |
| 2.1 uses 1.4 with e = (m, B) | m = 0 or B = 0; m = B = 2 | A_(0,B) = 0 and the laws force J = 0 (2.1 already says so; locality is used only for m, B ≥ 1); A_(2,2) is local with 𝔪J = xJ + tJ | the cited case meets e_i ≥ 1 wherever locality is used | citation |
| 2.3 uses 1.3 | A_(2,2), r = 1, J = A_(2,2) | length_A(A) = 4 = mB by the algebra form; ρ = dim J/𝔪J = 1; 4 ≤ 1·4, equality, so J is free, as 2.3(a) finds by counting | consistent | citation |
| 2.4 uses 1.4 | A_(2,2), r = 1: κ = (1, 0); κ = (0, 1); n = 1 | I_κ = (t, x), N = {(0,0)}, quotient 1, test x^(1,1) = xt; I_κ = (1, x) = A, N = ∅, quotient 0 = hull sum; I′_1 = (x, t), quotient 1·1·1 | the Checks of 2.4 agree with 1.4 | citation |
| plan 1.3, 1.4 | statement and tests against README | same hypotheses (finite length; local; residue iso; K field, σ finite, e_i ≥ 1, monomial 𝔞, F free of rank ρ); 4 and 5 tests, the same as the README Checks | agree | new targets |

The Checks of the other layers do not use the objects of 1.3 and 1.4 beyond 2.1–2.4, which are recomputed above.

## Supplier citations of the changed sections

No changed section cites another roadmap on a *Needs:* line or in a Dependencies paragraph. The two supplier names now stand only in ownership prose.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | DeformationAndDerivedPatchingAlgebra Layer 7 (prose: where 1.3 belongs) | yes, on main, `## Layer 7: Finite complexes, signed duality and coefficient towers`, with §7.5 | not a need | ownership sentence only |
| 1.4 | ZeroDimensionalIdeals Layer 2 (prose: where 1.4 belongs) | yes, on main, `## Layer 2: multiplication maps and Stickelberger's theorem`, ending with §2.4 | not a need | ownership sentence only |
| 2.1, 2.3, 2.4 | (none: 1.3 and 1.4 are own sections) | n/a | n/a | the earlier supplier citations are removed |

## Checks

The dependency check (`gate --candidate`), after the edits:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 59 roadmaps, 206 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

The section check (`gate --sections`), after the edits:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:383: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:402: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:402: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:621: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:641: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:664: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:687: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:721: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:721: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:747: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:747: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:782: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:782: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:804: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:804: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **The four F01 lines are gone.** The README before this repair gave 19 lines; the four `ZeroDimensionalIdeals §2.5` and `DeformationAndDerivedPatchingAlgebra §7.11` lines (old README 137, 177, 177, 203) no longer appear.
- **The 15 remaining lines are Part I.** They are the same 15 the review set aside, at line numbers moved by the new sections. Part I is a board design, earlier in the merge order, and neither on main nor in an open pull request. Its §§1.1–1.3 exist at `packages/RankTestsAndBlockApproximation/design/README.md`. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears.

Other local checks, run with the worker's own modules:
- plan validation (`validate_plan`): no problem. Summary: 6 layers, 30 targets, 73 tests, 0 gaps.
- the residue, LaTeX, pull-request-number, private-path, layer-id and target-id scans of the README: no hit.
- `depgraph.sign_problems` on the whole README and on the changed lines: no problem.
- the manifest check of `sources.toml`: no problem.

`roadmaps resolve` lists one lead, README line 26, `RankTestsAndBlockApproximation §§1.1`. This is the same Part I case. `roadmaps overlaps` (scratch) lists nothing for this roadmap.

Not run:
- **Lean.** This is a design: there is no `Suggested.lean` and no `#check @name` comparison. Neither 1.3 nor 1.4 is a headline, and the Conventions' list of Lean headlines is unchanged.
- **Sources.** Nothing new was fetched. The two locators are OAI26lib files already in the manifest, read in the cached extraction of Extraction/Corner.lean at commit 25d68c0. No `needs-references.toml` was written.

## For the maintainer

- **F01 is settled in this repo, not by a staging decision.** Both results now live here under the ids 1.3 and 1.4, and each names where it belongs.
  - If the tooling later applies package additions in its section check, the move to DeformationAndDerivedPatchingAlgebra Layer 7 and ZeroDimensionalIdeals Layer 2 can be made at the port. Their next free ids on main are still §7.11 and §2.5.
  - A review that asks to move them back now answers to the evidence above: the package lane requires `<Supplier> §<id>` citations of an addition, and its section check, which applies no addition, refuses exactly those citations.
- **The package will still meet the 15 Part I lines.** Part I has no open pull request, so the package lane's section check cannot read it. Earlier packages with a supplier that is only a board design passed it with the bare form `RankTestsAndBlockApproximation 1.1` (full name, no sign) on *Needs:* lines and in Dependencies paragraphs. Otherwise Part I must reach an open pull request first. This round does not change those lines: the review set them aside, and they are outside F01.
- **No addition files.** The plan has no `gaps`, so the package records `{"additions": []}`.
- **Nothing other roadmaps cite changed.** The Layer 1 title changed, but this design is not on main and its headings carry no anchors. No section was renumbered: 1.3 and 1.4 are new ids at the end of Layer 1.
