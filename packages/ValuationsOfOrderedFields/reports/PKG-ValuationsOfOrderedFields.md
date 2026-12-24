# PKG-ValuationsOfOrderedFields

Package of the accepted design of ValuationsOfOrderedFields. Files written:
`packages/ValuationsOfOrderedFields/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.AC"`,
`core = true`), `additions.json`, `additions/lfr2-overrings-convex-subgroups.{md,lean}`,
`additions/qfi2-maximal-subfields-coefficient-fields.{md,lean}`; `sources.toml` (one `cited_for`
correction). `design/plan.json` is unchanged: both `gaps` entries are realised as supplier units, and
neither turned out to be stated already.

## Headline theorems

| headline | README | status |
|---|---|---|
| Convex subrings of an ordered field correspond, as an order isomorphism under inclusion, to the convex subgroups of the natural value group (the coarsenings) | 2.2(a)–(b) | stated: `exists_orderIso_convexSubgroup_convexSubring` |
| Henselian valuation rings of every ordered field are convex | 3.2(d) | stated: `ordConnected_of_henselianLocalRing` |
| For an ordered real closed field: convex ⇔ henselian ⇔ formally real residue field ⇔ real closed residue field | 3.2(a) | stated: `tfae_ordConnected_henselian_isSemireal_isRealClosed` |
| Maximal subfields of a convex ring of an ordered real closed field are ordered fields of representatives, A = C ⊕ m, A the convex hull of C, C real closed and algebraically closed in K | 3.3(b) | stated: `maximal_subfield_isFieldOfRepresentatives`; the clause "π restricted to C is an isomorphism of *ordered* fields" is stated through the monotonicity of the retraction ρ, because Mathlib's `IsLocalRing.ResidueField` of a valuation subring carries no order (the unique order of 2.1(d) is a README target) |
| Ultrapowers of real closed fields are real closed, along every ultrafilter | 3.4 | stated: `isRealClosed_germ` |
| Ultrapowers of ordered fields along countably incomplete ultrafilters have property (S) | 4.2(b) | stated: `hasPropertyS_germ` (definition `HasPropertyS`) |
| Under (S), growth classes are dense | 4.2(c) | stated: `exists_growthLT_between` (definition `GrowthLE`) |

Not in the Lean file, and not headlines: 3.3(a) (Zorn's lemma), 2.1(d) (the order on k_A, a
structure whose construction is the target), 3.2(b) (the Newton bound), 4.2(a) (saturation implies
(S), a bridge between Tau Ceti's `FirstOrder.Language.IsSaturated` and (S)). No headline is
unstatable at the pins.

`#check @` comparison: every declaration of `Suggested.lean` was put in one scratch file with
`#check @name` and elaborated once; each elaborated type carries all its binders explicitly (no
section `variable` is used), and each agrees with its README statement (in particular `hA` stays a
hypothesis of `maximal_subfield_isFieldOfRepresentatives`, and `isRealClosed_germ` assumes no order
on `K₀`, as README 3.4 now says). Nothing changed after the comparison.

## Elaboration

`lake env lean packages/ValuationsOfOrderedFields/Suggested.lean` from the content checkout: exactly
**7** warnings `declaration uses 'sorry'` (lines 61, 77, 86, 100, 117, 132, 144), no other message.
Imports: five Mathlib modules from `#min_imports` and `TauCeti.Algebra.Order.Group.ConvexSubgroup`
(object file present). No `set_option`, no sorry'd data; the two definitions have real bodies.

Supplier declarations, tested by appending each `.lean` unit to a scratch copy of the supplier's
`Suggested.lean`: LocalFieldsRamificationPartII 9 → 10 `sorry` warnings, QuadraticFormInvariantsPartII
19 → 20, no other message in either. The LocalFieldsRamificationPartII unit adds one import line
(`TauCeti.Algebra.Order.Group.ConvexSubgroup`); both declarations carry fully qualified names because
both supplier files close their namespace before the end.

## Supplier additions

| slug | supplier, layer | id | form | Lean |
|---|---|---|---|---|
| `lfr2-overrings-convex-subgroups` | LocalFieldsRamificationPartII, Layer 5: composition and finite height | 5.7 | bold label after `**5.6 Tame fields and composition.**` (the layer's last unit is a bold label continuing the numbering of `### 5.4`) | `exists_orderIso_convexSubgroup_overring` |
| `qfi2-maximal-subfields-coefficient-fields` | QuadraticFormInvariantsPartII, Layer 6: coefficient fields, real places and the dimension theorem | 6.6 | `###` heading after `### 6.5` | `bijective_residue_iff_maximal` |

Neither id is mentioned in its supplier's README on main (no occurrence of `5.7` in
LocalFieldsRamificationPartII, none of `6.6` in QuadraticFormInvariantsPartII), and `roadmaps resolve` confirms that
no open head of either supplier (LocalFieldsRamificationPartII at its two open heads,
QuadraticFormInvariantsPartII at its open head) has these ids; no other board package in this
checkout adds to either supplier. Checks: the worker's `additions.package_problems` on the package:
0 problems; `additions.write_package` on a scratch clone of content main: both units applied at the
end of their layers under the ids they carry, no renumbering; the full gate on that clone with this
roadmap's folder added (`gate … --base <content HEAD> --supplier-gaps add`): every counter 0, `OK`.
Each unit cites ADH only at locators this README gives (Lemmas 3.1.4 and 3.1.5, p. 98; §3.4,
p. 134; Proposition 3.3.8 with Lemma 3.3.9, pp. 117–118), inline, since the package form carries the
unit alone; it carries no record line and no gap wording.

Why a declaration for each: both suppliers' `Suggested.lean` carry signatures of their sections
(LocalFieldsRamificationPartII §5.3; QuadraticFormInvariantsPartII §6.1, the neighbouring section on
coefficient fields), and both statements are substantive (an order isomorphism; a characterisation),
not API restatements.

*Needs:* lines: the section check reads only this README on content main, where §5.7 and §6.6 do not
exist yet, so a `*Needs:*` line citing them is UNRESOLVED. As in earlier packages, the `*Needs:*`
lines of 2.2 and 3.3 name `LocalFieldsRamificationPartII Layer 5` and `QuadraticFormInvariantsPartII
Layer 6` (with the exact §5.1 and §6.1 beside them), and the exact ids §5.7 and §6.6 stand in the
layers' Dependencies, the proof routes, Scope and ownership, and the supplier contracts.

## Review notes of REV-DESIGN~2 applied

- **C01** (NonstandardExtensionsAndTransfer §0.13 states facts of 2.1 and 1.2(b)): a paragraph in
  Scope and ownership says that it states them in a section of its own, at this roadmap's generality,
  naming this roadmap as their place, and that this roadmap owns them; the comparison paragraph of 4.2
  says that its §4.7(c) obtains the polynomial sign conditions of 4.2(b) from countable saturation for
  internal sets, by the same diagonal choice. Both read at the head of its open pull request: §0.13
  (a)–(e) and §4.7(c) as the review describes. The dependency check shows no edge to it (it is later
  in the merge order, a consumer).
- **N01**: 1.1(c) now speaks of the group of units of `ValuationSubring.ValueGroup` (a group with
  zero), and the Mathlib contract says so.
- **N02**: 4.2(a) names the language (`FirstOrder.Language.ring` with `FirstOrder.Language.order`) and
  Tau Ceti's `FirstOrder.Language.IsSaturated` (ModelTheory/Saturation/Basic.lean), the notion of
  SaturationAndQuantifierElimination §0.1.

## Corrections to the design

- **3.4 generalised**: the design asked for an *ordered* real closed K₀; real closedness of the
  ultrapower needs no order (ADH Theorem 3.5.4(ii) is a condition on fields: euclidean, odd-degree
  roots). The statement is now for every real closed field, the route checks Mathlib's three
  conditions (semireal; x or −x a square, one of two covering sets lying in U; odd-degree roots
  coordinatewise), and the diagonal is an ordered embedding when K₀ is ordered. The filed clause of
  §10(b) (K₀ an ordered field) stays in 4.2(b) and follows from it. Needs adjusted (no
  `Filter.Germ.coe_nonneg`, `IsRealClosed.of_linearOrderedField`); the ADH parenthesis now says
  "first-order sentences in the language of rings".
- **Summary**: headline 1 rephrased as "the following are equivalent"; the neighbours paragraph no
  longer says "this roadmap adds there" (bookkeeping), and names MetricUltraproductsOfNormedRings.
- **Needs/Scope/contracts**: the parenthetical "(its section …, which this roadmap adds)" removed from
  the 2.2 and 3.3 *Needs:* lines; §5.7 and §6.6 cited by id elsewhere and described as ordinary
  supplier sections under `## Exact supplier contracts`; "planned to consume" in Downstream consumers
  became "build on".
- **Checks added**: 4.1, the cap at 2 in s_g (3/2 and 1/2 are separated without it); 3.4, formal
  reality does not suffice (the ultrapower of ℚ is formally real and not real closed).
- `sources.toml`: ADH `cited_for` no longer lists 1.2 (the README cites no ADH locator there).

## What the README could not support

- Mathlib's residue field of a valuation subring carries no order, so 3.3(b)'s ordered isomorphism is
  stated in Lean through ρ; the README says so beside the Lean name.
- The section check cannot see unapplied supplier units (above).

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

Removals: none beyond the design's (Mathlib's classes, natural valuation, finite elements, standard
part and balls, cited as before). Checked by object at the pins: Mathlib has no convex subgroups and
no convex valuation ring other than the finite elements (grep of `ConvexSubgroup`, `OrdConnected`
with valuation subrings); `IsRealClosed` of germs or hyperreals is a TODO in
FieldTheory/IsRealClosed/Basic.lean (line 30). Tau Ceti: `Valuation.coarsenByUnits`,
`ValuationSubring.convexKerMapOfLE`, `ValuationSubring.comapResidueOrderIso` (valuation subrings of
the residue field ↔ `Set.Iic A`, the composite correspondence, not convex subgroups) and
`unitsValueGroupEquivConvexKer`; none is the overring–convex-subgroup isomorphism, so the plan's
`lfr2-overrings-convex-subgroups` stays an addition; QuadraticFormInvariantsPartII §6.1 and
AxKochenErshov Layer 4 state existence of lifts only, so `qfi2-maximal-subfields-coefficient-fields`
stays an addition. No Tau Ceti declaration on finite elements, standard part or germs of real closed
fields.

Ownership against open pull requests: checked with `roadmaps grep` over main and the open heads
(convex subring, convex valuation, henselian/convex, maximal subfield, growth class, ultrapower/real
closed, overrings/convex subgroups, natural valuation) and over the board packages. Hits:
NonstandardExtensionsAndTransfer §0.13 (later in the merge order; both texts name this roadmap the
owner; C01 above); MetricUltraproductsOfNormedRings §3.6 (the finite part of an algebraic
ultraproduct of normed fields; compared in 1.2, not duplicated, and earlier in the order);
GaloisCharacterizationOfPadicallyClosedFields uses "henselian valuation rings are convex" as a step of
a route, not a target; the other hits ("growth class" in PadicDifferentialEquationsAndRigidCohomologyPartII,
OrnsteinUhlenbeckSemigroup, FinancialMathematics; "maximal subfield" of central simple algebras) are
homonyms. No declaration of `Suggested.lean` shares a fully qualified name with a roadmap I read.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `exists_orderIso_convexSubgroup_convexSubring` (2.2) | K = ℝ; K = ℝ(t); x = 0; the formula with ≥ | ℝ: units of `Multiplicative (ArchimedeanClass ℝ)ᵒᵈ` = {1}, one convex subgroup, one convex subring ℝ, and v x ≤ 1 holds for all reals; ℝ(t): subgroups {1}, all ↦ O_fin, K; v 0 = 0 ≤ δ; with ≥, Δ = ⊥ gives {x : mk x ≤ 0}, which holds t, misses 0 and 1/t: not a ring | true; direction pinned | none |
| `ordConnected_of_henselianLocalRing` (3.2(d)) | ℤ_(p) ⊆ ℚ; O = K; ℝ[[t]] ⊆ ℝ((t)) | X² + X + p: residue roots 0, −1 with derivative ±1, henselian would give rational roots with (r₀ − r₁)² = 1 − 4p < 0: not henselian, and p ∈ m, p ≥ 1: not convex; K: both; ℝ[[t]]: both | consistent | none |
| `tfae_…` (3.2(a)) | real algebraic numbers with O over ℤ_(p); O = K; O_fin of the real closure of ℚ(t) | first: −1 = (p − 1)·1² in 𝔽_p, all four false; K: all four true; O_fin: residue field the real algebraic numbers, all four true | consistent | none |
| `maximal_subfield_isFieldOfRepresentatives` (3.3(b)) | K = ℝ, A = ℝ; real closure of ℚ(t), A = O_fin, x = √2 + t; non-convex A over ℤ_(p) in the real algebraic numbers | C = ℝ, m = 0, ρ = id, all six clauses; C = real algebraic numbers, ρ(x) = √2, x − √2 = t ∈ m, √2 − 1 < x < √2 + 1, √t ∈ K transcendental over C; non-convex A contains no subfield (1/p ∉ A), the hypothesis is vacuous there | true | none |
| ρ monotone clause | x ≤ y, c > c′ | c − c′ ∈ C nonzero is a unit, (x − c) − (y − c′) ∈ m, so by 2.1(c) its absolute value is < c − c′ and x − y > 0, a contradiction | true | none |
| `isRealClosed_germ` (3.4, generalised) | principal U; ℚ, nonprincipal U; −1 as a sum of squares | ≅ K₀; [y]² = 2 forces y_i² = 2 for U-most i, none; −1 = Σ [y_k]² gives −1 = Σ y_(k,i)² on a member of U, which is nonempty | true without order | statement generalised |
| `HasPropertyS`, `hasPropertyS_germ` (4.2(b)) | ℝ; principal U; nonprincipal U on ℕ with n = id | p_n = X − n: each N solved by N + 1, no x above all n; principal U: n(i₀) ≥ N for all N impossible, so hU fails; n = id tends to ∞ | true; hU needed | none |
| `GrowthLE` (4.1) | g = h = 0; finite g; t ⪯ 0 in ℝ(t); 3/2, 1/2 with and without the cap | 2 ≤ 2¹ (n = 0 gives 2 ≤ 1, false); \|g\| ≤ m ≤ 2ⁿ ≤ s_hⁿ; t ≤ 2ⁿ never; uncapped 3/2 ≤ (1/2)ⁿ never, capped s = 2 both | least class = finite elements; cap needed | Check added |
| `exists_growthLT_between` (4.2(c)) | g = 2, h = (2ⁿ) in the hyperreals; ℝ(t) | t = s_g^(N+1) solves the first N of X − s_gⁿ, s_h − Xⁿ; a common solution has s_t = t, s_gⁿ < t, tⁿ < s_h; ℝ(t) lacks (S) | true; (S) needed | none |
| 1.1(c) (N01) | ℝ(t), x = t | t ∉ O_fin, so the valuation of t in the value group exceeds 1, while v(t) < 0 | order reverses; units of the group with zero | wording |
| LocalFieldsRamificationPartII §5.7 and its Lean form | V = K; ℤ_(p) ⊆ ℚ; ℚ_p((t)) composite; p^(2ℤ) | one subgroup, one overring, v x ≤ 1 always; {1} ↦ ℤ_(p), all ↦ ℚ; {0}, {0} × ℤ, ℤ² ↦ composite, ℚ_p[[t]], ℚ_p((t)), units of ℚ_p[[t]] valued (0, k); even powers give S = ℚ = S_Γ | true; convexity needed | none |
| §5.7 bullet on `Valuation.coarsenByUnits` | v x ≤ δ ∈ Δ with v x > 1 | 1 ≤ v x ≤ δ puts v x in Δ by convexity; `coarsenMapOfValueGroup_le_iff` gives coarsened value ≤ 1 iff v x ≤ 1 or v x ∈ Δ | same ring | none |
| QuadraticFormInvariantsPartII §6.6 and its Lean form | ℚ((t)); ℚ(x) localised at x² − 2; 𝔽_p(s)((t)), p = 2 | ℚ only, bijective and maximal; nonconstant h has q(h) ≠ 0 in m with 1/q(h) ∉ O, so only ℚ, maximal and not onto ℚ(√2); g(s² + t) has residue g(s²) ≠ 0, y² = s² + t impossible as squares are series in t² | true; henselian and residue characteristic 0 needed | none |
| 3.4 Check (formal reality not enough) | ultrapower of ℚ, nonprincipal | formally real by the first step; no square root of 2 | true | Check added |

The design's other statements were not changed; their adversarial rows are in the design report and in
REV-DESIGN~2, and I recomputed none of them differently.

## Dependency check

    depcheck: 118 roadmaps, 529 edges, 0 problem(s)

No UPWARD, CYCLE or moved line (ValuationsOfOrderedFields is in the merge order directly after its
last supplier, MetricUltraproductsOfNormedRings).

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 69ced0bc03bb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Full gate on the scratch clone with both units applied: `set_option=0 … readme-ids-missing=0 …
depcheck=0 gaps=0 metadata=0 … outside-folder=0 … section-check=0 OK`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | yes, main | yes: composites, residue field of a composite, exact sequence with convex kernel | |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (§5.7) | the unit of this package, applied at the end of Layer 5 | yes: overrings ↔ convex subgroups with the explicit inverse | Needs line names the layer |
| 3.2 | RealRootCountingAndIsolation §1.1 | yes, main | yes: real closed ⇔ intermediate value property; unique order | |
| 3.3 | RealRootCountingAndIsolation §1.1 | yes, main | yes, for the "equivalently" clause | |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | yes, main | yes: coefficient fields, algebraic closedness in K | |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (§6.6) | the unit of this package, applied at the end of Layer 6 | yes: maximal ⇔ coefficient field, henselian, residue characteristic 0 | Needs line names the layer |
| 4.2 | SaturationAndQuantifierElimination §0.1 | yes, main | yes: finitely satisfiable partial types over fewer than κ parameters are realised, κ ≥ ℵ₀ | |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | yes, head of its open pull request, earlier in the merge order | yes: the diagonal choice for any filter with n → ∞ | |
| LocalFieldsRamificationPartII §5.7 | LocalFieldsRamificationPartII §5.1 | yes | yes: `convexKerMapOfLE` | own section of the supplier |
| QuadraticFormInvariantsPartII §6.6 | QuadraticFormInvariantsPartII 6.1 | yes | yes: the notion of coefficient field | own section of the supplier |

## Sources

No new source. ADH locators used by the new text were checked in the cached arXiv v7 text: Lemmas
3.1.4 and 3.1.5 (ADH line 5296, 5301; printed p. 98), Proposition 3.3.8 and Lemma 3.3.9 (ADH lines
6494, 6497; p. 117, proof p. 118 at ADH line 6509), §3.4 (ADH lines 7421–7437, p. 134), Theorem 3.5.4
(ADH line 8037, p. 147; a condition on fields), Lemma 3.5.14 (ADH line 8168, p. 149), Theorem 3.5.16
and Corollary 3.5.17 (ADH lines 8186, 8209, p. 150), Theorem B.7.7 (ADH line 33834, p. 646).

OAI26lib: the six files the review could not open were fetched into a scratch manifest only (the
package keeps its one key, whose version note already names them; line numbers below are those of
the worker's extraction of each file): NSA/StdPart.lean (`sts x = sSup {a | up a ≤ x}` for a
strictly monotone ring embedding of ℝ, instances for the hyperreal field and the residue fields at
scales; OAI26lib, NSA/StdPart.lean, lines 171, 25–39), NSA/Scale.lean (the setoid "x ≼_y 1 and
y ≼_x 1", `v = 2` at the least class and `max 2 |representative|` otherwise, `G ≤ H ↔ v_G ≼_(v_H) 1`,
moderate and tiny elements; lines 27–28, 73–75, 113, 143–148), NSA/Between.lean (saturation with
`2 ≤ t`, `vⁿ < t`, `tⁿ < b`, dense and without a largest element; lines 21–54), NSA/Residue.lean (the
residue field at a scale as the coefficient subfield with the induced order and `res`; lines 33–56),
Trop/Defs.lean (the four relations; lines 25–44), Trop/Basic.lean (`scale g = max 2 |g|`; line 18).
Each agrees with what the README says of it. No `needs-references.toml` request.

The roadmap's references are a book (ADH, the classical source for every fact it is cited for) and a
formal library cited only in comparisons; no statement rests on the library alone.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope | Summary, Conventions, Layers 1–4 | reworded |
| What the statuses mean (T1; §6(a) cited) | every section has a complete route; §6(a) in Conventions and 3.2(d), 3.3 | same; §6(a) cited: RealRootCountingAndIsolation §1.1 |
| Relation to the tree | Summary (neighbours), Scope and ownership, supplier contracts | reworded; the sentence "no roadmap of the tree has a section on convex valuation rings" is not carried (a sweeping claim the brief forbids) |
| Owned elsewhere and not restated | Exact supplier contracts | same |
| Notation and conventions | Conventions | reworded |
| §1 | 1.1 | (a) cited: Mathlib `ArchimedeanClass.mk_antitoneOn`, `ArchimedeanClass.mk_ratCast` (stated in the opening of 1.1); (b) = 1.1(a); (c) = 1.1(b); Check same |
| §2 | 1.2 | same; MetricUltraproductsOfNormedRings §3(d) followed to its §3.6 |
| §3 | 2.1 | same |
| §4 | 2.2 | same; route through LocalFieldsRamificationPartII §5.7 |
| §5 | 2.3 | same; ResolutionInPositiveCharacteristicPartIII §2 named by its section on scales |
| §6 | (a) Conventions; (b) 3.1 | (a) cited: RealRootCountingAndIsolation §1.1; (b) moved, for real closed fields with no order |
| §7 | 3.2 | same; (d) reworded (the square-root hypothesis of (iii) ⇒ (i) stated as a hypothesis) |
| §8 | 3.3 | same; the addition its Needs line writes to QuadraticFormInvariantsPartII §6.1 is the unit §6.6 at the end of that roadmap's Layer 6 |
| §9 | 4.1 | same |
| §10 | 4.2; real closedness of ultrapowers also 3.4 | same; the clause "if K₀ is real closed, so is K" stays in 4.2(b) and follows from 3.4, which is stated for every real closed field; MetricUltraproductsOfNormedRings §6 and §7 followed to its Conventions with §5.1 and its §5.3 |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References, `sources.toml` | same |

## Beyond the filed text

- 1.1(c) (the natural value group as the value group of O_fin, order-reversing) and 3.4 as a target of
  its own, generalised to real closed fields without order.
- `Suggested.lean` with seven headline statements and the definitions `HasPropertyS`, `GrowthLE`.
- The two supplier sections (statements, API bullets, Checks, Lean declarations).
- Checks added by the design and the two above; Downstream consumers; the paragraphs on
  NonstandardExtensionsAndTransfer §0.13 and §4.7(c).

## Doubts about the filed text

None. No filed status names a formal development for this roadmap's own statements (the formal
library appears only in comparisons, all opened, above).
