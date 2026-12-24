<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44779#issuecomment-8043123844 -->
Red team round 1 pass b (claude) of f59c3b6

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (the routes of 2.1(a), 2.1(b), 2.2, 3.1, 3.2, 3.3 and 4.1, the Check of 4.2, three docstrings and the route of §6.6 against ADH at their locators and against OAI26lib's files), none shared beyond formulas; largest share ADH, 17 of 25 locators; contents compared with ADH (its §2.4, §3.1, §3.3, §3.4, §3.5, B.7 against Layers 1–4): independent, no layer maps onto a run of its sections and the order differs.

**Research link:** Layers 2–3 are the convex valuations of ordered and real closed fields of Aschenbrenner, van den Dries and van der Hoeven (2017, §3.5), a prerequisite of their theory of transseries; Layer 4 states in general the scales and their density that the OpenAI formal library (2026) proves for its hyperreal field. Rests on the README's sources, both opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for growth classes, property (S) and their density, carried only by OAI26lib (openai/math, files opened). The other headlines are in ADH (Princeton University Press, 2017; read as arXiv v7, publisher's page not opened). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's archimedean classes.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and two format notes, none blocking. Every
statement of the README, the nine declarations of `Suggested.lean` and the two supplier additions were
instantiated on the degenerate cases listed below; every locator into ADH and every file of OAI26lib the
README names was opened; every supplier section was opened on main or at its open head; every library
name was looked up at the pins. No Lean was run in this pass (read-only): the comparison of signatures
uses the worker's elaborated types.

## C01 — The README says that 2.2(a) and 2.2(b) "together are" the Lean statement, which states only the order isomorphism and the formula for O_Δ

A reader who matches prose to Lean (the sentence after 2.2(d), line 311, and the docstring's
"README 2.2(a)–(b)") expects the units {x ≠ 0 : v(x) ∈ Δ}, the maximal ideal m_Δ and the inverse
A ↦ v(A^×) to be in `exists_orderIso_convexSubgroup_convexSubring`. Its conclusion is: an order
isomorphism e from the convex subgroups onto the convex subrings with x ∈ e Δ exactly when v(x) ≥ δ for
some δ ∈ Δ. That pins e (so it is the right headline), and the two ends follow (Δ = 1 gives
{x : v(x) ≥ 0} = O_fin), but the units, m_Δ and the formula of the inverse are consequences an
implementer proves separately. Smallest change: "The order isomorphism of (b), with the formula of O_Δ,
is `exists_orderIso_convexSubgroup_convexSubring`", and "README 2.2(b)" in the docstring.

## C02 — Three roadmaps are spoken of in the present tense that a reader cannot open

In 2.3 (line 414) "ResolutionInPositiveCharacteristicPartIII, in its section on scales in a fixed
ultrapower of ℝ, defines O(R) ⊇ o(R) as in (b)", and the Summary and "Downstream consumers" name
HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII as roadmaps that "build on this one".
None of the three is on main, in the merge order or an open roadmap pull request: each is a filed target
on the board only (`packages/ResolutionInPositiveCharacteristicPartIII/` holds `filed.md`, `target.md` and
a report). I compared the comparison of 2.3 with that filed target (its §2, "Scales"): the definitions of
O(R) and o(R), both {0} at R = 0, and the linear splittings agree with what the README says, so nothing
stated is false. Smallest change: "the planned roadmap ResolutionInPositiveCharacteristicPartIII" at line
414, and "planned" in the sentence that opens "Downstream consumers" (as NonstandardExtensionsAndTransfer
says "the planned roadmap ValuationsOfOrderedFields" of this one).

## N01 — The `*Needs:*` lines of 2.2 and 3.3 name the two added sections only as "LocalFieldsRamificationPartII Layer 5" and "QuadraticFormInvariantsPartII Layer 6"

The proof routes and the Dependencies paragraphs name §5.7 and §6.6. On the needs lines, add the
section's title in parentheses ("Layer 5 (its section on overrings and convex subgroups)"), or the id
once the supplier carries it, so that the line names one section and not a layer.

## N02 — 3.1 ends "In particular Γ is divisible, as 1.1(b) also gives", and its `*Needs:*` line lists no section of Layer 1

The clause uses 1.1(c) (Γ is the value group of O_fin). Add "1.1 (for the last sentence only)" to the
line, or mark the sentence as a remark.

## Running tables

### Suggested.lean and the additions (11 declarations; no section `variable`, every binder explicit)

| declaration | context read from the elaborated type | instances tried, values on each side | result |
|---|---|---|---|
| `exists_orderIso_convexSubgroup_convexSubring` | `K` field, `LinearOrder`, `IsStrictOrderedRing`; Δ in `TauCeti.ConvexSubgroup (Multiplicative (ArchimedeanClass K)ᵒᵈ)ˣ` | orientation: in `Multiplicative (…)ᵒᵈ`, `v x ≤ δ` is `mk x ≥ δ` additively. K archimedean: one unit, one Δ; right side {x : mk x ≥ 0} = K; one convex subring. ℝ(t): Δ = ⊥ gives O_fin, Δ = ⊤ gives K; two on each side. ℝ(t, w): three on each side. Monotone in Δ on both sides | true; = README 2.2(b) with the formula of O_Δ (C01) |
| `ordConnected_of_henselianLocalRing` | any ordered field, `O : ValuationSubring K`, `[HenselianLocalRing O]` | O = K: henselian, convex. ℤ_(p) ⊆ ℚ: p ≥ 1 in the maximal ideal, not convex, not henselian (X² + X + p has discriminant 1 − 4p < 0, residue roots 0, −1 simple). Residue characteristic 2: X(X + 1) still has two simple residue roots | true; = 3.2(d), (ii) ⇒ (i) |
| `tfae_ordConnected_henselian_isSemireal_isRealClosed` | ordered, `[IsRealClosed K]` | O = K: all four hold. Real algebraic numbers over ℤ_(p): p ≥ 1 in m (not convex), residue characteristic p (not semireal, not real closed), not henselian by the row above: all four fail. Without real closedness the three counterexamples of the README's Checks: ℚ(s) (convex, not henselian), ℚ (convex, k = ℚ not real closed), ℝ(x) with ℝ[x]_(x) (k = ℝ real closed, x ≥ 1 in m) | true; = 3.2(a) |
| `maximal_subfield_isFieldOfRepresentatives` | ordered, real closed, `hA` convex, `hC : Maximal (· ⊆ A) C` | A = K: C = K, `A.nonunits` = {0} (its carrier is {x : valuation x < 1}, so 0 lies in it and `x − c = 0` is allowed), all six parts hold. Third part recomputed: x ≤ y, c > c′ gives 0 < c − c′ ≤ (y − c′) − (x − c) ∈ m, so c − c′ ∈ m by convexity of m, against c − c′ a unit. Real closure of ℝ(t), A = O_fin, C = ℝ: ρ = st, st(x) − 1 < x < st(x) + 1 | true; = 3.3(b), order stated through ρ |
| `isRealClosed_germ` | `U : Ultrafilter I`, `[Field K₀] [IsRealClosed K₀]`, no order | I empty: no ultrafilter. Principal U: the germ field is K₀. ℚ in place of K₀: no √2 in the ultrapower (hypothesis needed). The three fields of Mathlib's `IsRealClosed` (semireal, x or −x a square, odd degree) each pass coordinatewise | true; = 3.4 |
| `HasPropertyS` | `K` with `Field`, `LinearOrder` | real body. ℝ fails it (x − n > 0); a constant sequence p_n = −1 has no finite solution, so the implication is vacuous there | = 4.2 |
| `hasPropertyS_germ` | `hU : ∃ n : I → ℕ, Tendsto n U atTop`, K₀ ordered field | principal U: no n tends to infinity, hypothesis fails, and ℝ fails (S): needed. Hyperfilter on ℕ, n = id | true; = 4.2(b) |
| `GrowthLE` | `K` with `Field`, `LinearOrder` | `max 2 |g| ≤ max 2 |h| ^ n`: n = 0 gives 2 ≤ 1, false, so n ≥ 1 in effect; g = 3/2, h = 1/2: 2 ≤ 2¹ true (the cap) | = 4.1 |
| `exists_growthLT_between` | ordered, `hK`, `g ⪯ h`, `¬ h ⪯ g` | ℝ(t), g = 2, h = t: no t′ between and (S) fails (hypothesis needed). Witness check: t = s_g^(N+1) gives s_gⁿ < t for n ≤ N and tⁿ = s_g^(n(N+1)) < s_h | true; = 4.2(c) |
| addition `…LocalFieldsRamificationPartII.exists_orderIso_convexSubgroup_overring` | `V : ValuationSubring K`, any field | V = K: one unit of the value group, `Set.Ici K` = {K}. ℤ_(p) ⊆ ℚ: Γ ≅ ℤ, Δ = 1 gives {|x| ≤ 1} = ℤ_(p), Δ = ⊤ gives ℚ. Composite on ℚ_p((t)): three and three | true; = §5.7 |
| addition `…QuadraticFormInvariantsPartII.bijective_residue_iff_maximal` | `[HenselianLocalRing O] [CharZero (ResidueField O)]`, `hC : C ⊆ O` | O = K: residue map is the identity, bijective on C iff C = K iff C maximal. ℚ((t)): C = ℚ, both sides true. 𝔽_p(s)((t)): maximal C ⊇ 𝔽_p(s^p + t) not onto (excluded by `CharZero`). ℚ[x] localised at x² − 2: ℚ maximal, not onto ℚ(√2) (excluded by henselianity) | true; = §6.6 |

### README targets (11 sections)

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions, order of v | ℝ(t), t above ℝ | 1 ≤ 1·t so mk t ≤ mk 1; t ≤ n fails for all n, so mk t < 0; mk(1/t) = −mk t > 0 | agrees with `ArchimedeanClass.mk_le_mk` at the pin (mk a ≤ mk b iff |b| ≤ n|a|) |
| 1.1(a) | ℝ; ℚ(t) | Γ = {0}; v(t) ≠ 0 | iff in both directions |
| 1.1(b) | ℚ(t); real closure of ℚ(t) | Γ = ℤ·v(t) not divisible, t not a square; Γ = ℚ·v(t) | hypothesis needed and sufficient |
| 1.1(c) | ℝ(t) | t ∉ O_fin: class of t above 1 in `ValueGroup` (x ≤ y iff x/y ∈ O_fin), v(t) < 0 | order reverses |
| 1.2(a), (b) | ℝ(t); ℚ(t) | st(p/q) = limit at ∞; st(t)·st(1/t) = 0 ≠ 1 = st(1); on ℚ(t) image of st is ℚ | (b) restricted to O_fin and to an embedded ℝ: correct |
| 2.1(a)–(e) | ℚ, ℤ_(p); A = K; ℝ(t) | only convex ring of ℚ is ℚ; p ∈ m, p ≥ 1; A = K: k_A = K, the unique order is K's; π(1/t) = 0 with 1/t > 0 | each iff in both directions; converse of (d) by π(0) ≤ π(1) ≤ π(a) = 0 |
| 2.2(a)–(d) | archimedean K; ℝ(t); ℝ(t, w) with Γ ≅ ℤ² lexicographic | 1, 2, 3 convex subgroups and rings; (−1, 0) < (0, −n); for Δ = {0} × ℤ, k_Δ = ℝ(t̄) with value group ℤ = Δ; 2ℤ·v(t) gives O = K (injectivity needs convexity) | correct |
| 2.3(a)–(d) | g = 0; g = 3/2; g = t in ℝ(t); R = 0; y = 0 in (d) | s_0 = 2, P_0 = O_fin; v(s_g) = min(v(g), 0); O(0) = o(0) = {0}, not a ring and v(0) = ⊤ ≠ 0; x ≺_g 0 false for all x, matching "y ≠ 0"; x = 0, y ≠ 0: 0 ≺_g y true and 0 ∈ m_g | correct |
| 3.1 | ℚ with ℤ_(p); real algebraic numbers over ℤ_(p) | ℤ not divisible; value 1/n of the n-th root of p | correct |
| 3.2(a)–(d) | as in the Lean rows; the bound of (b) at f = X² − (2 + t), a = √2 | δ = t/√2; b − a = t/(b + a) < t/(2√2) < t/√2; signs: f(a + eδ) ≥ |f(a)|/2 > 0, f(a − eδ) ≤ −|f(a)|/2 < 0 | correct |
| 3.3(a)–(e) | A = K; ℚ(s) ⊆ ℝ((t)); real closure of ℝ(t) with r + t; ℚ((t)) | C = K; only maximal subfield ℚ, not onto ℚ(√2); two maximal subfields ℝ and C′ ∋ r + t; ℚ maximal, onto, not real closed | correct, (e) at its stated generality |
| 3.4 | principal U; ℚ | K₀ itself; ultrapower of ℚ semireal, no √2 | correct |
| 4.1(a)–(c) | archimedean K; ℝ(t); ℝ(t, w); 3/2 against 1/2 | 1, 2, 3 classes; classes of ℤ²: ⊤, (0, 1), (1, 0), order reversed; with the cap both are in [2] | correct |
| 4.2(a)–(c) | ℝ; ℝ(t); hyperreals with (n), (2ⁿ), (n^⌈log₂ n⌉); H finite | ℝ fails (S); nothing between [2] and [t]; k·log₂ n < ⌈log₂ n⌉·log₂ n and k⌈log₂ n⌉log₂ n < n for large n; the set below [H] is empty | correct |
| §5.7 (addition) | ℚ_p((t)) composite; V = K; even powers of |p| | units of ℚ_p[[t]] have values (0, k); one and one; S_Δ = ℚ for the non-convex subgroup | correct |
| §6.6 (addition) | ℚ((t)); ℚ(s)((t)); ℚ[x] at x² − 2; 𝔽_p(s)((t)) | recomputed: q(h) is a nonzero element of the maximal ideal for nonconstant h; y^p = s^p + t impossible, p-th powers being series in t^p | correct, both hypotheses needed |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | main, `### 5.1 Composed valuations and coarsening chains` | yes: composites, residue field of a composite, exact sequence with convex kernel (a `TauCeti.ConvexSubgroup`), U ⊆ V recovered as a composite | used in 2.2(c), (d) |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (§5.7 in the route) | the addition `additions/lfr2-overrings-convex-subgroups.md`; main has no 5.7 and Layer 5 ends at the bold label 5.6 | yes: overrings ↔ convex subgroups, inverse formula, maximal ideal, the two ends | id and bold-label form are the next free ones; N01 |
| 3.2 | RealRootCountingAndIsolation §1.1 | main, `### 1.1 The intermediate value property` | yes: real closed iff intermediate value property, in the form f(a)f(b) < 0; uniqueness of the order as a prose target | README notes the change of form |
| 3.3 | RealRootCountingAndIsolation §1.1 | same | yes | |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | main, `### 6.1 Coefficient fields` | yes: section of the residue map for henselian valuation rings of residue characteristic zero; every coefficient field relatively algebraically closed in K | |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (§6.6 in the route) | the addition `additions/qfi2-maximal-subfields-coefficient-fields.md`; main's Layer 6 ends at `### 6.5` | yes: coefficient field iff maximal subfield, every subfield in one | N01 |
| 4.2 | SaturationAndQuantifierElimination §0.1 | main, `### 0.1 Definition` | yes: for κ ≥ ℵ₀ a finitely satisfiable partial type over fewer than κ parameters is realised | |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | open head, `### 5.1 A diagonal choice`; earlier in the merge order | yes: l, n → ∞, nonempty X_i, P_m(i) decreasing and nonempty for l-most i for each m | same hypotheses as used |

Prose comparisons opened as well: MetricUltraproductsOfNormedRings Conventions, §3.6 and §5.3;
SaturationAndQuantifierElimination §0.4; AxKochenErshov Layer 4 (first item);
NonstandardExtensionsAndTransfer §0.13 and §4.7(c) at its open head;
Completed/RealAlgebraicGeometry Layer 1 ("Polynomial signs over real closed fields");
UniformQuantifierEliminationForRealClosedFields (ordered real closed fields). Each says what the README
says of it.

### Checks run

Dependency check:

    depcheck: 119 roadmaps, 536 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against ffc5f9e23e96 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 9 of `Suggested.lean` and 2 of the additions, each against its elaborated type as
  the worker recorded it; no binder lost, no `set_option`, no sorry'd data, `theorem` throughout, imports
  by module. No Lean was run in this pass.
- Headline theorems of the Summary: convex subrings as coarsenings (stated); henselian ⇒ convex and the
  four equivalent conditions (both stated); fields of representatives (stated, order through ρ, as the
  module docstring says); real closed ultrapowers, (S) for ultrapowers, density of growth classes (all
  stated). 3.3(a) is Zorn's lemma and is rightly absent. Padding: none found (no declaration follows from
  one library lemma: the pins have no convex subring other than the finite elements, no real closedness
  of germs, no overring correspondence).
- Targets read: 11 sections with 35 lettered statements, and the 2 added sections.
- Library names: 72 names of the README (the needs lines and the contracts) and the additions looked up at the pins, all present with the
  stated meaning, among them `ArchimedeanClass.mk_antitoneOn` and `ArchimedeanClass.archimedean_of_mk_eq_mk`
  (made by `to_additive`), `FiniteArchimedeanClass.closedBall` and `ball` (over an archimedean scalar
  ring, as the contracts say), `ArchimedeanClass.ballAddSubgroup` (⊥ at ⊤), `ArchimedeanClass.FiniteElement`
  (the type of the valuation subring of `addValuation`), `ArchimedeanClass.stdPart` (0 off the finite
  elements), `TauCeti.ConvexSubgroup.mem_closure_singleton`, `Valuation.coarsenByUnits`,
  `ValuationSubring.convexKerMapOfLE`, `FirstOrder.Language.IsSaturated` (complete one-types),
  `Polynomial.exists_root_Ioo`. `ValuationSubring.nonunits` has carrier {x : valuation x < 1}, so it
  contains 0, as 3.3's Lean statement needs.
- Locators verified: 17 into ADH (§2.4 pp. 83–84 and p. 85; Lemmas 3.1.4, 3.1.5 p. 98; Proposition 3.3.8,
  Lemma 3.3.9 p. 117, proof p. 118; §3.4 p. 134; Theorem 3.5.4, Proposition 3.5.7 p. 147; Lemmas 3.5.10,
  3.5.11 p. 148; the remarks, the Example and Lemma 3.5.14 p. 149; Theorem 3.5.16, Corollary 3.5.17
  p. 150; Theorem B.7.7 p. 646), printed pages read from the running heads; 7 files of OAI26lib
  (Trop/Defs.lean, Trop/Basic.lean, NSA/StdPart.lean, NSA/Scale.lean, NSA/Coefficient.lean,
  NSA/Residue.lean, NSA/Between.lean), each containing what the README says of it.
- Checks tested: 40 of the README and 7 of the additions, recomputed; none false, none vacuous.
- Sibling citations checked: 8 on `*Needs:*` lines (table above) and 8 prose comparisons.
- Ownership: searched main and the open heads by object (overrings and convex subgroups; convex subrings
  of ordered fields; real closed ultrapowers; maximal subfields as coefficient fields; the Lean names).
  The only second statement is NonstandardExtensionsAndTransfer §0.13, which the README records and
  which names this roadmap as the owner; the design round settled it. No declaration shares a fully
  qualified name with another roadmap (`Group.GrowthLE` of GrowthOfGroups is a different name and object).
- Additions: 5.7 is the next free id of LocalFieldsRamificationPartII Layer 5 in the form of its last unit
  (a bold label), 6.6 the next of QuadraticFormInvariantsPartII Layer 6 (a `###` heading); neither id is
  mentioned in its supplier on main; both statements are general, carry a needs line and no record line,
  and cite ADH only at locators this README gives.
- Policy: no machine path, pull-request number, process narrative or `lemma` in the README, the Lean
  file or the additions; the change is the package folder and its two additions.
- Filed text: 10 sections compared (with Scope, conventions, the list of what is not treated and the end
  goal); departures: none. §6(a) is carried as the citation RealRootCountingAndIsolation §1.1; the
  addition the filed §8 writes for QuadraticFormInvariantsPartII §6.1 is the unit §6.6; the filed
  citations MetricUltraproductsOfNormedRings §§3(d), 6, 7 follow that text to §3.6, Conventions with §5.1,
  and §5.3 at its open head.

Source independence: 12 passages compared with 2 sources (the routes of 2.1(a), 2.1(b), 2.2, 3.1, 3.2, 3.3 and 4.1, the Check of 4.2, three docstrings and the route of §6.6 against ADH at their locators and against OAI26lib's files), none shared beyond formulas; largest share ADH, 17 of 25 locators; contents compared with ADH (its §2.4, §3.1, §3.3, §3.4, §3.5, B.7 against Layers 1–4): independent, no layer maps onto a run of its sections and the order differs.

Research link: Layers 2–3 are the convex valuations of ordered and real closed fields of Aschenbrenner, van den Dries and van der Hoeven (2017, §3.5), a prerequisite of their theory of transseries; Layer 4 states in general the scales and their density that the OpenAI formal library (2026) proves for its hyperreal field. Rests on the README's sources, both opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for growth classes, property (S) and their density, carried only by OAI26lib (openai/math, files opened). The other headlines are in ADH (Princeton University Press, 2017; read as arXiv v7, publisher's page not opened). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's archimedean classes.

## Not verifiable

- That the two addition files elaborate inside their suppliers' `Suggested.lean`: no Lean is run in a
  red-team pass. Read against the pins, every name they use exists, and each supplier's file imports
  Mathlib.
- The venue of ADH at the publisher's own page: I read the arXiv copy (its acknowledgements name
  Princeton University Press); the series number is the README's.
- NonstandardExtensionsAndTransfer, ResolutionInPositiveCharacteristicPartIII and the two consumers as
  they will be when merged: read at an open head, or as filed targets only.

## Source issues

- none

## For the human reviewers

- NonstandardExtensionsAndTransfer (open roadmap pull request, later in the merge order) states in its §0.13 the facts of 2.1(a)–(d) and 1.2(b) itself and calls this roadmap their place; nothing there cites this roadmap yet.
- HyperfiniteLengthCategoriesPartII, GlobalAndLocalRegistersPartII and ResolutionInPositiveCharacteristicPartIII, named as consumers or compared in 2.3, exist only as filed targets on the board (C02).
- OAI26lib is machine-written and not refereed (`sources.toml` says so, Apache-2.0); no declaration of `Suggested.lean` agrees in name and statement with one of its seven files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f59c3b6aa60f41c70e2d475783823c63fd8e09c1", "job": "RT-ValuationsOfOrderedFields~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
