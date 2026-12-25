# FIX-RT-ResolutionInPositiveCharacteristicPartVII~1

Repair of red-team round 1 (passes a and b) of `packages/ResolutionInPositiveCharacteristicPartVII`.
Files changed: `README.md`, `Suggested.lean` (one docstring sentence), `sources.toml` (one
`cited_for` string), `additions/frobenius-chain-intersections.md`,
`additions/krasner-closed-subfield.md`. `design/plan.json`, `additions.json` and `metadata.toml` are
unchanged: no `gaps` entry turned out to be stated already, and the new statement (7.4) is a
section of this roadmap.

## RT-ResolutionInPositiveCharacteristicPartVII~1a/F01 (P1) — applied

Repair (a) of the finding, whose two conditions now hold. No citation needed to change. Each was
checked against the accepted designs and already names its adder, title and clauses. One clause
the routes used was missing: 6.3 now also cites clause (a) of *graded rings of valuations*
(b/C04).

Evidence that the conditions of (a) hold. On the board's main, both designs are accepted:
`packages/ResolutionInPositiveCharacteristicPartII/design/review.json` and the PartIII one both
read `"status": "accepted"`, 0 findings (commits 3cd402cea, REV-DESIGN-…PartII~3, and 1ae2e6b84,
REV-DESIGN-…PartIII~4). Main's `merge-order/ORDER.txt` lists Part III at line 503 and Part II at
line 504, before Part IV (522), Part VI (523) and this roadmap (524) (commits db1b1f8ec, b4d341ad0).
The branch under repair predates those commits; its `ORDER.txt` (lines 468, 502, 520–522) does not
list them yet (see *For the maintainer*).

Every citation checked against the accepted designs, read from main's `design/README.md` of each:

- **Part II, DerivedDeRhamCohomology Layer 0, *p-bases of rings*.** This is Part II's planned
  addition (expected §0.28, "Added at the end of Layer 0, as §0.28, *p-bases of rings*"). It
  states (a) algebraic independence over perfect subfields, (d) lifting into power series with a
  perfect subring sent to constants, and (f) the p-rank under finite extensions, separable algebraic
  extensions and separating transcendence bases. These are the clauses that 1.2, 2.1, 4.4, 5.1,
  6.3, 6.4, 7.1 and 7.2 use.
- **Part II, DefectOfValuedFields Layer 2, *valuation p-bases*** (expected §2.7). Clauses (a), (b)
  and (d), as 6.4 and 7.2 use them.
- **Part II, LocalFieldsRamificationPartII Layer 5, *graded rings of valuations*.** Part II's own
  README cites it by this title: ValuationsOfOrderedFields also adds a §5.7, so the section has no
  stable id. It states (a), the graded ring with initial forms and homogeneous pieces, and (b), Gauss
  valuations on monoid algebras with unique sums. 6.2(a) uses (b) for `K[ℝ × ℕ]`; 6.3(iv) uses (a).
- **Part III §§1.1, 1.2(a), (c), 1.4(d), 2.1, 2.2(i), 2.3(ii), 2.4(ii), 3.1(a), (b), 3.3(ii),
  (iii), 4.1(o), (i), (ii), 4.2, 4.3(iii), 4.4 and 5.4.** Every one exists in the accepted Part III
  design with the content used. For instance, 2.4(ii) gives the loss `N(p − 1)·b`, and 3.3(iii)
  gives the volume bound `N·b`.

The finding says the README gives Part III's sections to Part II. It does not. Part III's own
DerivedDeRhamCohomology addition (*p-bases of fields: Jacobians, Hasse–Schmidt lifts and
transcendence bases*) is a different section, and this roadmap does not cite it. Part III's
LocalFieldsRamificationPartII addition (*the graded ring of a valuation and Gauss valuations*) has
Gauss valuations only in one variable, with a weight (its clause (e)). That does not cover the
monoid algebra `K[ℝ × ℕ]` of 6.2(a), so Part II's section is the right one to cite.

Option (b) of the finding would restate here statements that Part II plans. That is ruled out by
"what another roadmap plans is imported, never planned again". It is not applied.

## RT-ResolutionInPositiveCharacteristicPartVII~1a/F02 (P2) — applied

New section 7.4, *Rescaling a formal motion into a finitely generated algebra*, at the end of Layer
7. Its hypotheses are those of `exists_rescaling`: `k` perfect, `x` a finite p-basis of `K`, `A`
finitely generated with fraction field `K`, `σ` a formal motion of `K`, and `σ_j(x_i) = 0` for
`j > d`. It concludes `q ≠ 0` and a formal motion `τ` of `A` with `τ_j = q^j·σ_j`. It has a route
outline, three Checks, and the status T2, taken by statement. 7.3's step 5, *Needs:*, status and
Dependencies now cite 7.4 in place of Part III §3.2.

Also changed: Scope gets a sentence saying where 7.4 belongs (with Part III Layer 3, beside §3.2), in
the form of the existing sentence for 2.7. Also updated: the Part III and Mathlib contracts (§2.2(i);
`PowerSeries.rescale`, `PerfectField`, `Algebra.FiniteType`, `IsFractionRing`), *How to read the
build*, the Layer 7 Examples and the downstream list.

Evidence: Part III §3.2 (accepted design) states only (i) shifts by `d^(2p)`, (ii) shifts by some
`d ≠ 0` and (iii) algebraicity. The rescaling appears only in its route and status ("taken by
statement"). The declaration was read: OAI26lib, `S/FormalMotion/Rescaling.lean`, `exists_rescaling`
(OAI26lib, that file at commit 25d68c0, line 171), with `[Finite ι]` and `[PerfectField k]` in scope (lines 105, 168). The route
of 7.4 follows the proof (lines 108–189). It uses the library's `IsDenominator` (`CartierFrame/
Denominators.lean`, OAI26lib at 25d68c0, line 39), which is Part III §2.2's denominator. It also uses
`IsDenominator.sq_mul_coeff_mem` (line 56), derived in step 3 of 7.4 as `C_e(a^p·f) = a·C_e(f)`.
Part III is a board design, not on main, so the statement is stated here (the rule for a supplier
that is not on main).

## RT-ResolutionInPositiveCharacteristicPartVII~1a/F03, RT-ResolutionInPositiveCharacteristicPartVII~1b/F01 (P2) — applied

`additions/frobenius-chain-intersections.md`, route (1): "by uniqueness in `K`" → "by uniqueness in
`L′`, of which the family is a p-basis", for members `L″ ⊆ L′`, with the directedness step written
out. The Check `test_intersection_not_independent_in_ambient` is added: `K = 𝔽_p(s)`,
`L = 𝔽_p(s^p)`, `y = (s^p)`.

The same pattern in the first sentence of route (1) is repaired too. "p-th powers of a subfield lie
in `K^p`" → p-independence comes from a member, since the p-th powers of the intersection lie in
those of the member. That sentence was true as written but appealed to `K`, where the family need
not be p-independent.

Other places checked: route (2), "`y` being p-independent in `K`", is right, because (2) assumes it.
2.1(a) and the README's contract for §0.27 state no route. No other "uniqueness" in the README
concerns p-expansions.

## RT-ResolutionInPositiveCharacteristicPartVII~1a/F04 (P2) — applied

In `additions/krasner-closed-subfield.md`, after the general statement: "In particular this holds
for every nontrivially normed field `F` (Mathlib `NontriviallyNormedField`)". This carries the filed
statement beside the general one, which it follows from.

The README contract for DefectOfValuedFields §4.3 now says the same and names 6.3(iii) as the use.
The unit itself names no consumer, to keep the supplier's style; this is the one difference from the
suggested sentence. The carrier is also named (a/C05, below).

## Small corrections and format notes

Applied:

- a/C02, b/C03: *Needs:* lines and Dependencies paragraphs:
  - 1.3 added to 2.2, 2.3, 2.4, 2.6 and 5.4;
  - 1.2 and 1.3 added to 3.3;
  - ResolutionInPositiveCharacteristicPartIV 7.1 added to 2.6, 3.3, 5.1 and 5.2.

  No cycle: 1.3 needs only 1.1 and 1.2.
- a/C03: the Check of 6.4 is retitled *The distortion hypothesis cannot be met by `𝔽_p(t, s)`*. It
  now says every p-basis of that field has infinite distortion, and that the statement says nothing
  of this `K`. The Layer 6 Examples line was changed to match.
- a/C04: "For `Z` complete" added to both Checks of 2.1.
- a/C05: the Krasner unit names its carrier: Mathlib `NormedField`, with the topology of its norm.
  The README contract follows.
- b/C04: 6.3 cites clause (a) of *graded rings of valuations* (route step 3, *Needs:*, Dependencies,
  contract). This is the clause the filed §14 Needs lists.
- b/C05: the second Check of 6.2 now reads "For ultrametric `F`", with the ultrametric inequality
  named.
- a/N03: in the module docstring of `Suggested.lean`, "restated here because that roadmap has no
  module at the pins" → "whose definition is that of ResolutionInPositiveCharacteristicPartIV §6.1".
- b/N03: in the Check of 5.1, "a unit multiple of `T`" → "a nonzero multiple `c·T`, `c ∈ k`".

Not applied (remarks):

- b/C01, a/N01 (DerivedDeRhamCohomology §0.27 is also added by Part V's open pull request #7897):
  these are remarks, "the second to merge renumbers its addition and its citations". They decide
  nothing else. The worker's `accepted_ids` admits only `0.27` there.

## RT-ResolutionInPositiveCharacteristicPartVII~1a/C01, RT-ResolutionInPositiveCharacteristicPartVII~1b/N01 (small correction, format note) — disputed

Both ask for the section sign on the citations of Parts III, IV and VI on the *Needs:* lines. a/C01
itself says to do it at the port. I tested the sign on a scratch copy: signing one citation in the
*Needs:* line of 7.3 gave 18 lines of
`UNRESOLVED: … ResolutionInPositiveCharacteristicPartIII §3.1: no roadmap has that name` (the
reader carries the sign along the line). Signing all of them gives the 88 lines a/C01 reports.
Those roadmaps are board designs, neither on main nor in an open pull request. The bare form stays
until they have folders the section check can read; then the signs are restored, as a/C01 says.

## RT-ResolutionInPositiveCharacteristicPartVII~1b/C02 (small correction) — disputed

This asks to cite the two units as `DerivedDeRhamCohomology §0.27` and `DefectOfValuedFields §4.3`
on the *Needs:* lines. On a scratch copy that form gives:

    UNRESOLVED: …README.md:848: DerivedDeRhamCohomology §0.27: not in the README
    UNRESOLVED: …README.md:1416: DefectOfValuedFields §4.3: mentioned in the README, never defined
    sections: 2 finding(s)

The section check reads the suppliers on main, where the units are not yet applied. The
layer-and-title form is the form the brief gives for a section not yet in the supplier. The prose,
Scope and contracts carry the ids.

## RT-ResolutionInPositiveCharacteristicPartVII~1a/N02 (format note) — disputed

This proposes §4.2 for the Krasner unit. DefectOfValuedFields Layer 4 accepts 4.2–4.11 (the
worker's `accepted_ids`), and ResolutionInPositiveCharacteristicPartVI, earlier in the merge order,
plans §4.2 there (a different statement, compared in 6.3). Taking §4.2 would give two adders one id.
§4.3 is the design's id, and the brief names it ("new §4.3, after the §4.2 that
ResolutionInPositiveCharacteristicPartVI adds").

## RT-ResolutionInPositiveCharacteristicPartVII~1b/N02 (format note) — disputed

This asks the needs line of the §0.27 unit to follow "the layer's form" instead of "§0.23". Layer 0
of DerivedDeRhamCohomology on main uses both forms. Its last unit, §0.26, writes
"*Needs:* §0.18; §0.19; §0.22; …". The unit takes the form of the last unit, as the rule for
additions asks.

## Checks

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartVII/Suggested.lean`
(from the content checkout):

    Suggested.lean:73:8: warning: declaration uses `sorry`

No other message. A scratch copy with `#check @IsPotentArc` and
`#check @exists_isPotentArc_of_residue_rank_lt` printed both types unchanged. `IsPotentArc` takes
`{E Ω} [NormedField E] [NormedField Ω] [Algebra E Ω] (r : ℝ) (a : E →+* PowerSeries Ω)`. The theorem
carries every binder of README 6.1 (`Fact p.Prime`, `IsUltrametricDist F`, `CompleteSpace F`,
`CharP F p`, `PerfectRing k p`, `hk`, `hx`, `hdense`, the residue-field `CharP` binder, `hres`). Only
a docstring sentence changed.

**Dependency check.**

    depcheck: 138 roadmaps, 691 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations** (`roadmaps resolve`): the same four leads as before (Parts II, III, IV and VI are not
on main or in an open pull request); each was checked by hand against its accepted design. No Lean
name was found nowhere.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | admissible coordinate bases |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design | yes | complete coordinate bases |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design | yes | complete coordinate bases in (ii) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design | yes | admissible coordinate bases |
| 6.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, Part II's addition) | yes, planned in Part II's accepted design | yes | clause (a): initial forms, homogeneous pieces |
| 7.3 | 7.4 (replaces ResolutionInPositiveCharacteristicPartIII 3.2) | this roadmap | yes | the rescaling |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 2.1 | yes, accepted design | yes | Cartier coefficients, `C_e(a^p·f) = a·C_e(f)` |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 2.2 | yes, accepted design | yes | denominators; 2.2(i) existence |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 3.1 | yes, accepted design | yes | formal motions; Leibniz rule 3.1(a) |

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.4 | `k(t)`, `A = k[t]`, `x = (t)`, Taylor shift `t ↦ t + T` (`d = 1`) | `b = 1`, `a = 1`, `q = 1`; `σ_j(k[t]) ⊆ k[t]` | holds | none |
| 7.4 | `A = k[t², t³]`, `p = 3`, `x = (t²)`, `σ(t²) = t² + T` | `σ(t) = t − T/t + T²/t³ + …`, `σ_3(t³) = −t^(−3) ∉ A`; `b = 1` (`σ(t⁴) = t⁴ + 2t²T + T²`), `a = t²`, `q = (a²)³ = t^12`, `q³·σ_3(t³) = −t^33 ∈ A` | holds; rescaling needed | Check |
| 7.4, cutoff | `σ(t) = t + Σ t^(−j²)T^j` on `k(t)`, `A = k[t]` | `ord_t(q^j σ_j t) = j·ord_t(q) − j² < 0` for `j > ord_t(q)` | no `q` exists; hypothesis needed | Check |
| 7.4, `q ≠ 0` | `q = 0` | `τ_j = 0` for `j > 0`, preserves every `A` | statement empty without it | Check |
| 7.4, `x` empty | `K` finite over perfect `k`, `A = K` | `σ(g^(p^m)) = σ(g)^(p^m)` kills degrees `1, …, p^m − 1`, so `σ` constant; `q = 1` | holds | none |
| 7.4, `p = 2` | step 3 | `a^(p−2) = 1`, `q = (b·a²)²` | holds | none |
| 7.4 step 4 | the term `r = 0` | `c^p·q^j·σ_j(x^e) = (a²c)^p·q^(j−1)·b^(p−1)·(b·σ_j(x^e))`, in `b·A` as `p − 1 ≥ 1` | holds | none |
| 7.3 step 5 | weights | `v(q^j σ_j f) + j(c − v(q)) = v(σ_j f) + j·c` | holds | none |
| §0.27 (1), route | `K = 𝔽_p(s)`, `L = 𝔽_p(s^p)`, `y = (s^p)` | in `K`: `s^p = 1^p·y = s^p·y^0`; in `L`: only `1^p·y` | old step false, new true | route, Check |
| §0.27 (1), route | `K = 𝔽_p(s^(p^(−∞)), t)`, members `K ⊇ 𝔽_p(t)`, `y = (t)` | `t^(p+1) = t^p·t`, coefficient `t` in both members | holds | none |
| §4.3 unit | `F = ℚ_7`, `B = ℚ`, `x = √2`, `P = X² − 2` | `b = X/4`, `c = −1/2`; `N(w) = (3/2)w − w³/4`; `N(x + h) − x = h²(−3x/4 − h/4)`, `K = 2`, `ε = 1/6` | holds | none |
| §4.3, nontrivially normed case | `NontriviallyNormedField` extends `NormedField` | instance of the general statement | holds | sentence |
| 6.3(iv) step 3 | `|a − a′| < e^d` | `|(a − a′)·τ(−d, 0)| < 1`: same residue; `τ(−d,0)τ(−d′,0) = τ(−d−d′,0)`: multiplicative | holds | clause (a) cited |
| 6.4 Check | `𝔽_p(t, s)`, `|t| = 1/2` | `gr = 𝔽_p[τ^(±1)]`, trdeg `1 < 2`; value group `2^ℤ` discrete, so no p-basis of finite distortion | Check retitled | a/C03 |
| 6.2 Check | ultrametric vs not | orthogonality gives `≥` each term; ultrametric gives `≤ max` | equality needs ultrametric | a/C05 → b/C05 |
| 5.1 Check | `c ∈ k ∖ 0` | `|c|` arbitrary, not `1` | "nonzero multiple" | b/N03 |

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| §3 Needs: addition to DDR §0.23 | DerivedDeRhamCohomology §0.27 unit, route (1) | reworded; the route's "by uniqueness" made precise (in the larger member), closer to the filed route than the package's "in `K`" |
| §14 | 6.2 Check, 6.3 route (iv) | reworded; A-LFR (a), filed in §14's Needs, now cited (it was not carried) |
| §14 Needs: addition to DVF §4.1 | DefectOfValuedFields §4.3 unit | the filed statement (nontrivially normed `F`) now stands beside the general one, said to follow from it |
| §15 | 6.4 Check | same statement; a Check retitled |
| §18 | 7.3, 7.4 | statement same; the rescaling the filed route takes by statement is the new section 7.4, with the filed status "taken by statement" |
| §3 (2.1–2.6), §6 (3.3), §§10–12 (5.1, 5.2, 5.4) | *Needs:* lines | needs completed; statements unchanged |

## Beyond the filed text

- 7.4 as a section of its own (the filed text has the rescaling only as a route step, taken by
  statement), with three Checks.
- The Check `test_intersection_not_independent_in_ambient` in the §0.27 unit.

## Doubts about the filed text

- None new. The statuses "proved in the collection's Lean development" (5.4, 6.1, 7.3, 8.1) stay as
  filed; nothing of OAI26lib was built.

## For the maintainer

- **Merge order on this branch.** This branch's `merge-order/ORDER.txt` predates the insertion of
  Parts III and II (main: lines 503 and 504, before this roadmap at 524). The dependency check
  passes because it does not see the bare citations of Parts II and III. The board pull request
  needs main merged in, so that the order it carries has both suppliers before this roadmap.
- **Two plans of one graded-ring section.** Parts II and III both plan a section at the end of
  LocalFieldsRamificationPartII Layer 5 on the graded ring of a valuation and Gauss valuations, and
  both plan a DerivedDeRhamCohomology Layer 0 section with the expected id §0.28. This roadmap cites
  Part II's graded-ring section, whose clause (b) (monoid algebras) is the one 6.2(a) needs. When
  those packages are written, the one later in the order should cite the other; if the clause
  letters change, 6.2(a) and 6.3(iv) follow.
- **7.4 and Part III §3.2.** If Part III comes to state the rescaling as a clause of its §3.2, 7.4 is
  replaced here by the citation.
- **Overlap lead.** `overlaps.md` lists "DerivedDeRhamCohomology §0.27 … only an open revision
  defines" (#7897). That is a different §0.27 (Part V's). This roadmap's §0.27 is its own unit; the
  second adder to merge renumbers.
- No name another roadmap cites changed. No Lean name changed.
- Ownership of 7.4, checked by object:
  - `roadmaps grep -i 'rescal[a-z]* (a |the )?formal motion|formal motion.{0,80}rescal|exists_rescaling'`
    gives "no match on main or in any open roadmap pull request".
  - In the board packages, only this roadmap's README and design match.
  - Part II §4.2 (accepted design) states only the shift by `d^(2p)` of a coordinate lying in `A`,
    and algebraicity.
  - Part III §3.2 has the rescaling only in its route.

  No other owner states the general rescaling.
