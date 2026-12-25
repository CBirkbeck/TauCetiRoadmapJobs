# PKG-ResolutionInPositiveCharacteristicPartVII

Package of the accepted design (review REV-DESIGN-ResolutionInPositiveCharacteristicPartVII~2,
accepted, 0 findings). Files written: `packages/ResolutionInPositiveCharacteristicPartVII/README.md`,
`Suggested.lean`, `metadata.toml`, `additions.json`, `additions/frobenius-chain-intersections.md`,
`additions/krasner-closed-subfield.md`; `sources.toml` updated (locator and `cited_for` follow the
README's numbering; the service-recorded fields are unchanged). `design/plan.json` is unchanged: no
`gaps` entry turned out to be stated elsewhere.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| Defect fields are empty (DE_p of ResolutionInPositiveCharacteristicPartIV §9.1) | 5.4 | not statable at the pins: a defect field (Part IV §7.1) bundles a metric ultrapower `F ⊆ Ω` along a nonprincipal ultrafilter (bounded sequences modulo null sequences, normed by the ultrafilter limit: MetricUltraproductsOfNormedRings Layer 3) and a diagonal datum (Part IV §6.3); neither exists in Mathlib or Tau Ceti at the pins, and the ultrapower is a construction whose normed-field structure is itself a theorem |
| The potent-arc theorem (PA_p of Part IV §9.2) | 6.1 | stated: `exists_isPotentArc_of_residue_rank_lt`, with the predicate `IsPotentArc` (Part IV §6.1) |
| Potent extensions of function fields | 6.4 | not statable: needs the graded ring `⊕_γ {v ≥ γ}/{v > γ}` of a valuation and its transcendence degree (Part III §1.2); the pins have no graded ring of a valuation (searched `Mathlib/RingTheory/Valuation` and Tau Ceti's valuation folder) |
| Abhyankar equality from the coarsening (`(AC)_k` of Part III §4.2) | 7.3 | not statable: needs Part III's log valuations into `Hyperreal`, the Abhyankar property (graded ring again), the scales `α_R`, `β_R` and formal and capped motions with costs and contraction (Part III §§1.1–1.4, 3.1, 4.1) |

The module docstring says the same.

## Corrections to the design

1. **Addition ids.** On main, DerivedDeRhamCohomology Layer 0 ends at §0.26, and the worker's check
   (`additions.accepted_ids`) accepts only `0.27` there; the design expected §0.30. The unit carries
   §0.27, and every citation follows. ResolutionInPositiveCharacteristicPartV's open roadmap pull
   request also adds a §0.27 to that layer: two adders of one id, the second to merge renumbers its
   addition and its citations. DefectOfValuedFields Layer 4 accepts 4.2–4.11; the unit carries §4.3,
   the design's id, which leaves §4.2 to the section ResolutionInPositiveCharacteristicPartVI plans
   there. Supplier READMEs at the newest main (`roadmaps show`, fcc23ef) are identical to the
   checkout read, so the ids stand.
2. **Part II's planned supplier sections cited by title and clause, without ids** (*p-bases of
   rings* in DerivedDeRhamCohomology Layer 0, *valuation p-bases* in DefectOfValuedFields Layer 2,
   *graded rings of valuations* in LocalFieldsRamificationPartII Layer 5). The design cited "§0.28",
   "§2.7", which would collide with the unit's §0.27 and with ids still unassigned; this also applies
   review note C01. Every clause cited ((a), (d), (f); (a), (b), (d); (b)) is stated in Part II's
   design at its current head (board branch FIX-DESIGN r3, 9de7b4f), read.
3. **Bare form on Needs lines and Dependencies paragraphs for Parts III, IV and VI**
   (`ResolutionInPositiveCharacteristicPartIV 3.1; ResolutionInPositiveCharacteristicPartIV 3.5`),
   prose keeping `§`. The signed form gives 88 lines "no roadmap has that name" (18 Part III, 61
   Part IV, 9 Part VI): the three are board designs, neither on main nor in an open pull request.
   The tool's own reader (`citereader.read_citations` within `statement_spans`, the sibling names
   known) reads the same edges from both forms: 54 = 54, of which 37 to the family, no difference in
   either direction. Restore the signs once these roadmaps have open pull requests.
4. **Review notes applied.** C01 (the Conventions list of supplier sections names no other part's
   ids); C02 (the sentence on height-one coarsenings, in the unit and the contract); N01 ("its
   §4.1"); N02 ("the roadmap DivisorClassesOnSurfacesOverFiniteFields"); N03 (7.3's status lists
   Part III §4.1(o), as route and Needs do, not §1.5).
5. **Downstream consumers.** "Those roadmaps come earlier" was false (DivisorClassesOnSurfacesOver-
   FiniteFields is at 545 in the merge order, Parts II and III are not placed); reworded to "state
   implications from named statements".
6. **Krasner unit.** `ε = min(1, 1/(2K))` divided by zero when `K = 0`; now `ε = 1/(2K + 2)`. The
   route is Newton's method alone, so §4.1 moved from the unit's needs to a comparison in prose.
7. **Frobenius-chain unit.** Its route (3) proves the finite degree count itself, so the unit rests on
   §0.23 and Tau Ceti only, not on Part II's clause (f); route (2) gives integrality over `K_j^p`
   (each `y_i^p` lies in it) as the reason `K_j^p(y)` is a field, since `y` may be infinite (the
   design's "finite-dimensional" holds only for finite `y`).
8. **Overview** trimmed from 539 to 515 words; the Conventions gain *Formal statements*; the Mathlib
   and Tau Ceti contracts gain the names `Suggested.lean` and the units use.

## What the README could not support

- Parts II and III are designs that need changes on the board and are not in the merge order, yet
  this roadmap uses Part III's vocabulary throughout Layer 7 and 6.3–6.4, and three sections that
  Part II adds to suppliers. The design accepted these citations; the package keeps them (bare form
  on statements of dependency) and does not re-plan Part III's vocabulary here. The depcheck sees
  neither roadmap, so this roadmap must be placed after both when they are inserted (the worker's
  movable placement does it once they are in the merge order).
- Three of the four headlines are not statable at the pins (table above).

## Notions moved down from later roadmaps

None.

## Supplier additions (the plan's `gaps`)

| `gaps` slug | realised as | id | check |
|---|---|---|---|
| frobenius-chain-intersections | unit `additions/frobenius-chain-intersections.md`, DerivedDeRhamCohomology Layer 0 | §0.27 | `accepted_ids` = `['0.27']` |
| krasner-closed-subfield | unit `additions/krasner-closed-subfield.md`, DefectOfValuedFields Layer 4 | §4.3 | `accepted_ids` = 4.2–4.11 |
| diagonal-stable-subfields | this roadmap's 2.7, with the sentence that it belongs with ResolutionInPositiveCharacteristicPartIV Layer 6 (a board design, not on main) | 2.7 | record with this roadmap as supplier |

No `.lean` units: neither supplier's `Suggested.lean` carries per-section signatures (both state
layer headlines only), and `additions.package_problems` returns `[]`. Needs lines cite the units in
layer form (the section check reads suppliers on main without package additions); prose, Scope and
contracts cite `DerivedDeRhamCohomology §0.27` and `DefectOfValuedFields §4.3`.

## Duplication sweep

No removal. Checked by object:

- Frobenius chain and p-bases of intersections: `roadmaps grep` for "p-basis of (the|their)
  intersection", "intersection of … p-bas", "Frobenius chain", "largest perfect subfield": no
  statement on main or at the open heads (FieldOfNorms names the largest perfect subfield of one
  ring in a remark); Tau Ceti's `FieldTheory/Frobenius` has no intersection statement; Mathlib none.
- Closed-subfield Krasner: "closed subfield", "closed-subfield", "Newton … closed|subfield": no such
  statement (PadicDifferentialEquationsAndRigidCohomology §RD.0.33 is algebraic closedness of
  completions); Mathlib `IsKrasner` differs (complete base, conjugate bound).
- Potent arcs, marked embeddings in this sense, Gauss monomial families, reflection of closeness,
  residue witnesses: no other owner at the current index (the "marked embedding" and "residue
  witness" hits in AbelianSurfacesModularity, InductionRestrictionPartII, ReductiveGroupsPartIII,
  RelativeFarguesFontainePartII, TensorGroupActionsAndEquivariantization and
  DirichletPadicLFunctions are other notions). `IsPotentArc` restates Part IV §6.1 only so that 6.1
  can be stated; Scope says the definition is Part IV's.
- Ownership against open work: overlaps report lists no pull request changing this roadmap and no
  dropped id; Part VI plans DefectOfValuedFields §4.2 (different statement, compared in 6.3).

## Adversarial pass (statements written or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsPotentArc` | constant arc `a(f) = f` on `𝔽_p((t))`; Taylor shift `f(s + T)` on trivially normed `𝔽_p(s)`; `r ≤ 0` | constant: `a_m(f) = 0` for `m ≥ 1`, so at `c = 0` the potency clause needs `0 < 0`: fails; Taylor: `a(1/s) = Σ (−1)^m s^(−1−m) T^m`, `‖a_m(1/s)‖ = 1` for all `m`, not tending to `0`: fails; `0 < r` excludes `r ≤ 0` | the two plausible wrong models are excluded | none |
| `exists_isPotentArc_of_residue_rank_lt` | `n = 0`; Hahn field `𝔽_p(s)((t^ℝ))`, `n = 1`; `F = 𝔽_p((t))` for the binder | `n = 0`: `hres` asks a non-p-independent empty family, false by `TauCeti.isPIndependent_empty`: vacuous; Hahn: `s̄` p-independent in `κ = 𝔽_p(s)`, `hres` false; `κ_(𝔽_p((t))) = 𝔽_p`, characteristic `p`: binder satisfiable | holds; `#check @` type equals the README statement | none |
| context of the Lean statement | instances synthesised | `ExpChar F p` by `expChar_prime`; `ExpChar k p` for `k : Subfield F`; `IsLocalRing (Subring.unitClosedBall F)` by `TauCeti.isLocalRing_unitClosedBall`; `ExpChar κ_F p` not synthesised | residue characteristic made a binder, documented in the docstring and in 6.1 | binder added |
| DDR §0.27 (1) | `K = 𝔽_p(s, t)`, chain `K_j = 𝔽_p(s^(p^j), t)`, `y = (t)`; empty index family | intersection `𝔽_p(t)` has p-basis `(t)`; empty family: intersection `K`, of p-rank `2`, `(t)` not a p-basis | "nonempty" needed and stated | none |
| DDR §0.27 (2) | `y = (t)` in `𝔽_p(s, t)`; `y = (t^p)` in `𝔽_p(t)`; `p = 2`, `y = ∅`, `𝔽_2(t)` | `K_1 = 𝔽_p(s^p, t^p)(t) = 𝔽_p(s^p, t)`; `y = (t^p)`: `K_1 = K^p`, `B = 𝔽_p ∌ t^p`, so p-independence of `y` is needed; `p = 2`: `K_j = 𝔽_2(t^(2^j))`, `B = 𝔽_2` | holds; hypothesis needed | route: integrality instead of finite dimension |
| DDR §0.27 (3) | `r = 2`, `y = (t)`, `a = s^(p^j)`; `y = ∅` | `[K : K_j] = p^j`, `[K_j : K_j^p] = p²`, `[K_j : K_(j+1)] = p` so `a ∉ K_(j+1)`, `(a, t)` a p-basis; `y = ∅`: `a` alone gives `p < p²` monomials, not a p-basis | holds; member count needed (Check) | Check `test_frobenius_chain_codimension_two` added |
| DVF §4.3 Newton route | `F = ℂ`, `B = ℚ`, `x = i`, `P = X² + 1`, `b = −X/2`, `c = 1` | `b·P′ + P = 1` at three points (`1+0j`); `N(i + h) − i = (3i/2)h² + h³/2`, `K = 2`, `ε = 1/6`; from distance `0.16`: `0.16 → 3.8e−2 → 2.2e−3 → 7.6e−6`, halving each step | holds | `ε = 1/(2K + 2)` |
| DVF §4.3 Checks | `ℚ ⊆ ℚ_7`, `x = √2`; trivial absolute value; `K = 0` | `3² = 9 ≡ 2 (mod 7)`, `2·3 = 6 ≢ 0`: Hensel gives `√2 ∈ ℚ_7`, `ℚ` not closed; trivial: `ε ≤ 1/2` forces `y = x`; `K = 0`: `ε = 1/2`, no division by zero | holds | Check *an archimedean absolute value* added |
| DVF §4.3 height sentence (C02) | a valuation with a height-one coarsening | the coarsening's absolute value defines the valuation topology, so the closed subfields agree | consistent | sentence added |
| 7.3 status (N03) | route steps 2–6 | cites Part III §§1.4(d), 2.4(ii), 3.3(iii), 4.1(i), 4.1(ii), 4.1(o) and 3.1(b); §1.5 nowhere | status now §§1.4, 2.4(ii), 3.3(iii), 4.1(o), 4.1(ii) | changed |
| clauses of Part II's sections, at 9de7b4f | 1.2(f), 2.1(b)(c), 4.4(i), 6.3(iii): clause (f); 5.1(i), 7.1, 7.2: (d); 6.3(iv), 6.4: (a); 6.4: valuation p-bases (a); 7.2: (b), (d); 6.2(a): graded rings (b) | (f) separable algebraic extensions carry p-bases, finite extensions keep the p-rank; (d) prescribed power-series lifts on a p-basis, perfect subrings to constants; (a) for rings, so for `gr(K)`; graded rings (b) for monoids with unique sums, `ℝ × ℕ` torsion-free cancellative | each use covered | citations by title |
| Part IV/VI ids | 101 citations extracted by script | every heading present in the board designs (Part IV, VI at board main); every lettered clause found in its section | resolve | none |

The other statements are the accepted design's, whose two rounds of adversarial tables carry
computed values; their texts changed only in citation form.

## Elaboration

`lake env lean` of `packages/ResolutionInPositiveCharacteristicPartVII/Suggested.lean`, run from the
content checkout, with the header from `#min_imports` (`Mathlib.RingTheory.PowerSeries.Basic`,
`TauCeti.Analysis.Normed.Ring.UnitBall`, `TauCeti.FieldTheory.Frobenius.PBasis`): exit 0, exactly one
message:

    Suggested.lean:73:8: warning: declaration uses `sorry`

No other message. The first run with `import Mathlib` gave the same warning and the `#min_imports`
suggestion. `#check @IsPotentArc` and `#check @exists_isPotentArc_of_residue_rank_lt` in one scratch
file: every binder appears in the declaration's own signature (no section variables are used), and
the elaborated types match the README (6.1 and Conventions); nothing changed after the check.
Library names of the README and units: 42 checked with `#check` at the pins, no error; five more in
Tau Ceti modules without object files here were confirmed by declaration in the pinned source
(`TauCeti.SphericallyCompleteSpace`, `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`,
`TauCeti.upperUnitriangularGroup`, `AddSubgroup.additivePolynomial`, `PowerSeries.HasGaussNorm.subring`).

## Dependency check

    depcheck: 138 roadmaps, 687 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line (same totals as the design).

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 3a190ea520ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Other checks

- `roadmaps resolve` (main fcc23ef, 508 open heads): four leads, the first citation of each
  board-only sibling (Parts II, III, IV, VI); no Lean name found nowhere.
- Worker scans (read-only): `readme_identifiers_missing` `[]`; `scan_process_residue` `[]` (README
  and units); `scan_private_paths` `[]` (all files); `lean_text_hits` all empty; dropped names `[]`;
  `additions.package_problems` `[]`.
- Open roadmaps cited, read at their heads: ResolutionInPositiveCharacteristicPartV §7.4,
  ResolutionInPositiveCharacteristic §§2.3, 4.2, 7.2, MetricUltraproductsOfNormedRings §§2.4, 2.5,
  3.1, 3.4, 5.5, 6.4, DivisorClassesOnSurfacesOverFiniteFields (consumer, prose only): all present.

## Sources

Only OAI26lib (certified; no fetch this round). The README's classical inputs are cited through
Mathlib declarations and supplier sections that carry the literature (Galois theory, traces,
Lagrange interpolation, the contraction principle; unramified extensions in
LocalFieldsRamificationPartII; Krasner over henselian fields in DefectOfValuedFields §4.1; metric
ultrapowers in MetricUltraproductsOfNormedRings; p-bases in DerivedDeRhamCohomology §0.23). New with
OAI26lib, in my reading: levels and marked embeddings, the finiteness of groups of close
automorphisms (1.4), reflection of closeness (2.3), Galois-stable fixed fields in this setting (2.5,
2.6), diagonal stability (2.4, 2.7), unit balls and traces (3.1), averaging and the order bound (3.2,
3.3), residue witnesses and oscillations (4.2, 4.3), the descent of full residue rank (4.4), the
shift, rigid bases and the induction (5.1–5.4), the potent-arc theorem (6.1), Gauss monomial families
and their reductions (6.2, 6.3), potent extensions of function fields (6.4), motions for finite tests
and at the first non-Abhyankar scale (7.1, 7.2), and the Abhyankar step (7.3). The two units are
elementary in substance (p-bases; Newton's method) and are stated in this form here.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Scope, statuses, conventions, notation | Summary, Conventions | reworded; status words carried; (H) carried |
| Statuses paragraph, (VI.1)–(VI.5) | Conventions (*given Part VI*); 3.3, 4.4, 5.1, 5.2 | citations follow filed Part VI §§15, 16, 12, 7(ii)–(iii), 5 to its design's §§10.3, 10.4, 8.4, 5.4(a)–(b), 4.3; bare form on statements of dependency |
| Owned elsewhere | Scope and ownership; contracts | reworded; A-DDR, A-DVF, A-LFR follow Part II's sections to their titles (*p-bases of rings*, *valuation p-bases*, *graded rings of valuations*), cited by clause |
| §1(a)(i), (ii) | cited: ResolutionInPositiveCharacteristicPartIV §3.5(b), (c), in 1.1 | cited; (i) asks there that `g` be contractive, which follows here |
| §1(a)(ii) automorphism clause, (iii) | 1.1(a), (b) | reworded |
| §1(b) | 1.2 | reworded; the comparison with unramified extensions is statement (g); A-DDR (f) by title |
| §2 | 1.3, 1.4 | reworded |
| §3(o)–(vi) | 2.1–2.6 | reworded; A-DDR (f) by title |
| §3 Needs: addition to DDR §0.23 | DerivedDeRhamCohomology §0.27, unit `frobenius-chain-intersections` | same statement (clause (3) "finite p-rank `r`" glossed as `[K : K^p] = p^r`); id §0.27, the only one main accepts |
| §4 | 3.1 | reworded |
| §5 | 3.2 | same, with the label clause "(0 if it is not integral)" |
| §6 | 3.3 | reworded; `B(Π)` identified with Part VI §7.1's `Λ` at `d = N` |
| §7 | 4.1, 4.2 | reworded; "Frobenius tower" renamed Frobenius chain; unit §0.27 cited |
| §8 | 4.3 | reworded |
| §9 | 4.4 | reworded |
| §10 | 5.1 | reworded |
| §11 | 5.2 | reworded |
| §12(i), (ii), Check | 5.3, 5.4 | reworded; Check carried |
| §13 | 6.1 | reworded; stated in the Lean file |
| §14 | 6.2, 6.3 | reworded; "Gauss cylinder" renamed Gauss monomial family; A-LFR (b) by title |
| §14 Needs: addition to DVF §4.1 | DefectOfValuedFields §4.3, unit `krasner-closed-subfield` | reworded and widened: filed for a nontrivially normed `F`, stated for every absolute value (the filed case follows; under the trivial one the statement is the Check `y = x`); the README contract says 6.3(iii) uses the nontrivially normed case |
| §14 Needs: Part VI §7's addition (comparison) | prose comparison in 6.3 | moved to prose (a comparison is no need) |
| §15 | 6.4 | reworded; A-DVF (a), A-DDR (a) by title |
| §16 | 7.1 | reworded |
| §17 | 7.2 | reworded; A-DVF (b), (d), A-DDR (d) by title |
| §18 | 7.3 | reworded, in the words of Part III §4.2; status line as N03 |
| §19(a)–(c) | 8.1 | reworded |
| §19(d) | 8.1, the record | reworded, as record |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

No row is `corrected:`: no earlier repair report carries one.

## Beyond the filed text

- The Lean file: `IsPotentArc` (Part IV §6.1 restated) and the statement of 6.1.
- In the units: the Checks `test_frobenius_chain_codimension_two` and *an archimedean absolute value*;
  the explicit `ε = 1/(2K + 2)`.
- From the design: 1.2(g) and 6.2(a) as statements; 2.7; every Check; the written-out routes of 2.3
  and 4.4(i); the degree count of the §0.27 unit's route (3).

## Doubts about the filed text

- Statuses "proved in the collection's Lean development" (§§12, 13, 18, 19): the declarations exist
  at the filed lines (read as text); nothing was built, so closedness is not confirmed. The statuses
  stand.
- Through 8.1's record the family claims log resolution over every perfect field of positive
  characteristic in every dimension; the refereed literature has it up to dimension three. Nothing is
  weakened for that.
- §2's remark that the Lean omits ultrametricity for one clause has no effect: a normed field of
  characteristic `p` is ultrametric.

## For the maintainers

- **Merge order.** This roadmap is at 522, after Part VI, but cites Parts II and III, which are not
  placed (designs needing changes). It must stay behind both; once they are inserted, the worker's
  movable placement moves it after them.
- **DerivedDeRhamCohomology §0.27** is added both by ResolutionInPositiveCharacteristicPartV's open
  pull request and by this package: the second to merge renumbers its addition and its citations.
- **Signs.** Restore `§` on the bare citations of Parts III, IV and VI when they have open pull
  requests (identical edges either way, shown above).

## Untrusted text

The sibling designs, supplier READMEs and review reports contained no instruction addressed to the
agent. Nothing suspicious was found.
