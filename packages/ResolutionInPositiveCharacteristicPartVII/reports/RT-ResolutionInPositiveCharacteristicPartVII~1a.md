<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45702#issuecomment-8078437645 -->
Red team round 1 pass a (claude) of 134233a

Verdict: needs_changes

**Source independence:** 13 passages compared with 1 source (the docstrings and statements of `IsPotentArc`, `IsLevel`, `InLevel`, `IsClose`, `Oscillation`, `GaussCylinder`, `HasMotionForFiniteTests`, `ResidueWitness`, `PreservesUnitBall`, `exists_rescaling`, the module docstring of BasisDescent.lean, `exists_potent_arc_of_residue_rank_lt` and `isAbhyankar_of_coarsening`, beside 1.2, 1.3, 3.1, 4.2, 4.3, 5.3, 6.1, 6.2, 7.1, 7.3 and the two docstrings of `Suggested.lean`), none shared in prose; largest share OAI26lib, the only source, with all 30 locator blocks; contents compared with OAI26lib's folder tree (a Lean library, it has no table of contents): independent (Layers 1, 2 and 6 each draw on three folders, the folder Arcs is divided among Layers 1 to 6, and the order of the layers is forced by the needs lines 2.5 → 1.2–1.4, 3.3 → 3.2, 5.2 → 3.3 and 2.6, 5.3 → 4.1–4.4, 6.1 → 5.4, 7.2 → 6.4). The Lean definition `IsPotentArc` has the library's name, binders and clauses (see the human reviewers' section).

**Research link:** 5.4, 6.1 and 7.3 are the statements from which the Lean development of OpenAI (2026; OAI26lib, AffineResolution.lean, Supported.lean) derives graded affine and log resolution in characteristic `p`; the README's Summary ties these to divisor classes on surfaces over finite fields (DivisorClassesOnSurfacesOverFiniteFields). Rests on the README and the source files read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance here: every headline and central notion is a declaration of the Lean library of github.com/openai/math (commit 25d68c0, unrefereed; 34 files read). Field: valued fields and algebraic geometry, mathematics. Lowest rung: Tau Ceti's p-bases, unit balls and spherical completeness.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Sections 1.2, 2.1, 4.4, 5.1, 6.2–6.4, 7.1–7.3 and 8.1 rest on ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartIII, which have no accepted text, and on three supplier sections that exist nowhere.

   An implementer of Layer 7, or of 6.3(iv) and 6.4, cannot open the definitions the statements are
   written in (log valuations with values in `𝕍`, the graded ring, the scales `α_R` and `β_R`, formal
   and capped motions, `(AC)_k`), and cannot open the clauses "(a), (d), (f) of *p-bases of rings*",
   "(a), (b), (d) of *valuation p-bases*" and "(b) of *graded rings of valuations*" that eight routes
   cite. What I found: neither roadmap is on main, in an open roadmap pull request, or in the merge
   order (`merge-order/ORDER.txt` has Parts I, V, IV, VI and VII at lines 468, 502, 520, 521 and 522, and
   no Part II or Part III); at this head `packages/ResolutionInPositiveCharacteristicPartII` and
   `packages/ResolutionInPositiveCharacteristicPartIII` hold a filed text and review reports and no
   design, both designs having been sent back for changes. DerivedDeRhamCohomology Layer 0 on main ends
   at §0.26, DefectOfValuedFields Layer 2 at §2.6 and LocalFieldsRamificationPartII Layer 5 has no
   section on graded rings, so the 11 by-title citations on `*Needs:*` lines (1.2, 2.1, 4.4, 5.1, 6.2,
   6.3, 6.4 twice, 7.1, 7.2 twice) name sections no supplier has. The titles are not stable either:
   the design of Part III as last submitted on the board (commit 3efe0c9, not in the tree at this head)
   adds the Layer 5 section itself, under the title "the graded ring of a valuation and Gauss
   valuations", with the inequality in its clause (c) and Gauss valuations elsewhere, and adds to
   DerivedDeRhamCohomology a different section ("p-bases of fields: Jacobians, Hasse–Schmidt lifts and
   transcendence bases"), while the README here attributes all three sections to Part II. The section
   check passes only because these citations are written as a layer with a description, and those of
   Part III without the section sign (C01).

   The smallest repair that makes every citation resolvable is one of two, and the first needs no
   re-planning: (a) hold this package behind the designs of Parts II and III; once both are accepted
   and stand before this roadmap in the merge order, make each by-title citation follow the id and
   title the section then has, and its adder; or (b) state here, as sections of this roadmap that say
   where they belong, the clauses actually used: lifting along a p-basis into power series and
   constancy on perfect subrings ((d)), p-independent families are algebraically independent over a
   perfect subfield ((a)), finite and separable algebraic extensions and p-bases ((f)); valuation
   independence of p-monomials and p-independence of symbols, the standard family, and the composite
   case; the Gauss valuation on `K[ℝ × ℕ]`. Option (b) cannot cover Layer 7, whose statements are
   written in Part III's vocabulary, so for 7.1–7.3 and 6.3(iv) only (a) applies. I checked the
   citations against the two submitted designs (Part II at commit 12a5ea0, Part III at 3efe0c9): the
   section numbers and the clauses used exist there with matching content, so the repair is a matter
   of ownership and order, not of mathematics.

2. **F02** (P2) Step 5 of the route of 7.3 uses a rescaling statement that no section of any roadmap states.

   The route takes "the rescaling of OAI26lib (S/FormalMotion/Rescaling.lean: exists_rescaling, the
   scaling in the route of ResolutionInPositiveCharacteristicPartIII §3.2, taken by statement)" to turn
   the formal motion `σ` of `K` given by 7.2 into a formal motion `τ` of `A` with `τ_j = q^j·σ_j`. A
   source's declaration is not a supplier, and the cited section does not state it: Part III §3.2, in
   its submitted design, states (i) shifts by `d^(2p)`, (ii) shifts by some `d ≠ 0` and (iii)
   algebraicity, and mentions the rescaling only inside its route, for the one lift `x_i ↦ x_i + T`.
   The declaration itself is general (OAI26lib, Rescaling.lean, `exists_rescaling`, line 171 of the
   fetched file): for `A` finitely generated over a perfect `k` with fraction field `K`, a p-basis `x`
   of `K` and a formal motion `σ` of `K` with `σ_j(x_i) = 0` for all `i` and all `j > d`, there are
   `q ≠ 0` in `K` and a formal motion `τ` of `A` with `τ_j(f) = q^j·σ_j(f)` for all `j` and `f`. The
   route of 7.3 needs exactly this general form, since the `σ` of 7.2 is not a shift. Repair: state it
   as a numbered clause (in 7.3, or as a section of its own before 7.3 saying that it belongs with
   Part III §3.2), with those hypotheses, cite it in step 5 and in the `*Needs:*` line, and keep "T2,
   taken by statement" as its status. Tested on the instance of Part III §3.2's Check: `A = k[t², t³]`,
   `p = 3`, `x = (t²)`, where `τ_3(t³) = −t⁻³ ∉ A` before rescaling and `q = t¹²` gives
   `q³·τ_3(t³) = −t³³ ∈ A`.

3. **F03** (P2) In the unit written for DerivedDeRhamCohomology (§0.27), the route of clause (1) justifies a step "by uniqueness in `K`", which is false: the family need not be p-independent in `K`.

   The unit goes into a roadmap on main, and an implementer who follows the sentence will try to prove
   uniqueness of p-expansions over `K^p`. Clause (1) assumes only that the family is a p-basis of each
   member of the directed family, and that does not make it p-independent in the ambient field:
   for `K = 𝔽_p(s)`, the one-member family `{L}` with `L = 𝔽_p(s^p)` and the family `x = (s^p)`, `x` is
   a p-basis of `L`, yet in `K` the element `s^p` has the two expansions `s^p·1` (coefficient `s` at the
   exponent `0`) and `1^p·x` (coefficient `1` at the exponent `1`). What the argument uses, and what is
   true, is uniqueness in the larger member: for members `L″ ⊆ L′`, an expansion with coefficients in
   `L″` is one with coefficients in `L′`, and `x` is p-independent in `L′`. Repair: in
   `additions/frobenius-chain-intersections.md`, route (1), replace "by uniqueness in `K`" by "by
   uniqueness in the larger member, of which the family is a p-basis". With that the instance above
   goes through (one member, nothing to compare), and so does the chain `𝔽_p(s^(p^j), t)` with
   `x = (t)`. Clause (2) is not affected: there `y` is assumed p-independent in `K`, and its route
   says so.

4. **F04** (P2) Krasner's lemma in closed-subfield form is carried in a wider form than filed, without the filed statement beside it.

   The filed text (board issue 40831, §14, Needs) states the addition for a nontrivially normed field
   `F`. The unit `additions/krasner-closed-subfield.md` states it for every absolute value, "the
   trivial absolute value allowed", and nowhere gives the filed case as a statement; the contract in
   the README (the DefectOfValuedFields contract, lines 1972–1983) says only that 6.3(iii) uses the nontrivially normed case. The wider
   statement is true (I recomputed the Newton estimate: with `ε = 1/(2K + 2)` one has `ε ≤ 1/2` and
   `K·ε < 1/2`, so the iterates halve their distance to `x`; for the trivial absolute value
   `|y − x| < ε ≤ 1/2` forces `y = x`), so nothing false is asserted; the departure is that a filed
   statement was strengthened and not kept. Repair: one sentence in the unit, after the statement,
   "In particular this holds for every nontrivially normed field `F`, the case that
   ResolutionInPositiveCharacteristicPartVII 6.3(iii) uses; under the trivial absolute value the
   statement reduces to the second Check." Nothing else in the unit changes.

**Summary.** Four findings (one P1, three P2), five small corrections, three format notes. The
mathematics I could recompute is sound: no stated result was refuted. The blocking points are about
ownership (two cited roadmaps and three cited supplier sections have no accepted text), one input of
the route of 7.3 that no section states, one false justification in the unit written for
DerivedDeRhamCohomology, and one filed statement widened without the filed form beside it.

## C01 — The `*Needs:*` lines and Dependencies paragraphs cite Parts III, IV and VI without the section sign, and the section check passes only in that form.

Every other supplier citation of the README carries the sign (`DefectOfValuedFields §1.1`), and the
prose does too (`ResolutionInPositiveCharacteristicPartIV §3.5(b)`). I ran the section check on a
copy with the sign restored on those lines (114 lines changed): it prints 88 lines of the form
"UNRESOLVED: … ResolutionInPositiveCharacteristicPartIV §3.1: no roadmap has that name" instead of
"0 finding(s)". For Parts IV and VI this is a matter of timing (both are accepted designs earlier in
the merge order, and I checked each cited section against them, table below); for Part III it is
R01. Restore the sign on these lines when the package is ported, once the three roadmaps have
folders the check can read.

## C02 — Several `*Needs:*` lines omit sections of this roadmap that the statement itself uses.

The statement of 3.3 speaks of a level over `D`, of `A_(k[X])(M)` and of Galois stability, defined
in 1.2 and 1.3, and its line lists only 3.2 among this roadmap's sections; 2.6 lists only 2.5 while
its statement uses rigidity and reflection of closeness (1.3); the route of 5.4, step 2, uses marked
embeddings (1.3) and its line lists 4.4 and 5.3. The edges exist transitively, so no order changes;
add 1.2 and 1.3 to the line of 3.3, and 1.3 to those of 2.6 and 5.4.

## C03 — The Check of 6.4 titled "Finite distortion is a real hypothesis" shows that the field has no p-basis of finite distortion, not that the conclusion fails without the hypothesis.

For `K = 𝔽_p(t, s)` with the `t`-adic norm the Check observes that `(t, s)` has infinite distortion
and that the value group `2^ℤ` is not dense. Since the statement, applied to any p-basis of finite
distortion, would make the norm dense (step 1), this proves that no p-basis of this `K` has finite
distortion; whether `K` has a potent extension is not decided. Title it for what it shows ("the
hypothesis cannot be met by `𝔽_p(t, s)`"), or add the missing half if it is known.

## C04 — The two Checks of 2.1 use that `(t; Ω)` is a coordinate basis, which needs `Z` complete, while 2.1 opens with `Z` only ultrametric of characteristic `p`.

ResolutionInPositiveCharacteristicPartIV §7.1, Checks, gives `(t; Ω)` as a coordinate basis "when
`Z` is complete of characteristic `p`" (through its §6.2(d)), and the second Check also uses that
`t` is a p-basis of `Ω`. Add "for `Z` complete" to both Checks.

## C05 — DefectOfValuedFields Layer 4 treats valued fields by their valuation subrings, and the unit added there speaks of "a field with an absolute value (a normed field, archimedean or not)" without naming the carrier.

A reader of that layer meets a statement about archimedean absolute values in a roadmap whose
conventions are `ValuationSubring`s of any height. The unit does say how the two meet (through a
coarsening of height one, when there is one). Name the carrier (Mathlib `NormedField`, with the
closed subfields of its topology), so that the statement reads as one of that layer.

## N01 — DerivedDeRhamCohomology §0.27 is added both by this package and by the open pull request of ResolutionInPositiveCharacteristicPartV (there "p-bases of local rings and regularity over a perfect field"): the second to merge renumbers its addition and its citations.

## N02 — DefectOfValuedFields Layer 4 on main ends at §4.1, and the unit carries §4.3, leaving §4.2 for a section that ResolutionInPositiveCharacteristicPartVI plans; if this package is ported first, the layer has a hole at §4.2. The next free id is §4.2.

## N03 — The docstring of `IsPotentArc` says the definition is "restated here because that roadmap has no module at the pins"; the README (Scope and ownership) already says whose the definition is, and the sentence will be out of date once Part IV is in the library.

## Verified sound

Counts: 2 declarations of `Suggested.lean` read (every line of the file), 30 README targets and the
2 supplier units read in full, 75 source locators verified (declaration names in 34 files of
OAI26lib, each opened), 60 Checks read of which 41 recomputed (listed in the table), 118 supplier
citations on `*Needs:*` lines checked (table below), 12 pinned declarations opened.

**Headline theorems.** Four: 5.4 (defect fields are empty), 6.1 (potent arcs), 6.4 (potent
extensions of function fields), 7.3 (Abhyankar equality from the coarsening). `Suggested.lean`
states 6.1 and names the other three in its module docstring with the missing carrier of each
(metric ultrapowers and diagonal data; the graded ring of a valuation; log valuations, scales and
capped motions). I agree that none of the three is statable at the pins without a stand-in: the
pinned Mathlib and Tau Ceti have no graded ring of a valuation and no metric ultrapower of a normed
field. No padding: the one definition is what the one theorem needs, and neither follows from a
library lemma. The elaborated type of `exists_isPotentArc_of_residue_rank_lt` equals the statement
of 6.1 binder by binder; the `CharP` binder on the residue field is needed because
`TauCeti.IsPIndependent` asks `ExpChar` of its field (`TauCeti/FieldTheory/Frobenius/PBasis.lean`,
the `variable` line before `IsPBasis`) and the pins have no such instance for
`IsLocalRing.ResidueField (Subring.unitClosedBall F)`. `IsPotentArc` agrees clause by clause with
ResolutionInPositiveCharacteristicPartIV §6.1.

**Dependency check.**

    depcheck: 138 roadmaps, 687 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The check does not know Parts II and III (R01).

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

On a copy with the section sign restored on the citations of Parts III, IV and VI the same check
gives 88 findings, all UNRESOLVED "no roadmap has that name" (C01).

**Supplier citations of the `*Needs:*` lines.** Parts IV and VI were read in their accepted designs
(`packages/ResolutionInPositiveCharacteristicPartIV/design/README.md`,
`packages/ResolutionInPositiveCharacteristicPartVI/design/README.md`), MetricUltraproductsOfNormedRings
at the head of its open pull request, the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes (design on the board, earlier in the merge order) | yes | (a)–(c); (b) asks both maps contractive, which holds in every use |
| 1.2 | LocalFieldsRamificationPartII §2.2 | yes (main) | yes | inertia subgroup, fixed field K^u |
| 1.2 | LocalFieldsRamificationPartII §2.3 | yes (main) | yes | unramified = inside K^u; correspondence over a henselian field |
| 1.2 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 1.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes (design on the board, earlier in the merge order) | yes | (a)–(c); (b) asks both maps contractive, which holds in every use |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes (design on the board, earlier in the merge order) | yes | frame norm, (b) isometric maps, (c) integral frames, (d) ratios |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes (design on the board, earlier in the merge order) | yes | (a)–(c); (b) asks both maps contractive, which holds in every use |
| 2.1 | DerivedDeRhamCohomology Layer 0 (*intersections and the Frobenius chain of a p-independent family*, the unit of this package) | yes, as the unit | yes | the clause used is in the unit |
| 2.1 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title, in the same parenthesis) | no: the supplier on main has no such section (R01) | no | R01 |
| 2.1 | DefectOfValuedFields §1.1 | yes (main) | yes | fundamental inequality: residue extension finite |
| 2.1 | DefectOfValuedFields §4.1 | yes (main) | yes | finite extensions of complete fields are complete |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes (design on the board, earlier in the merge order) | yes | diagonal data, (a)–(c) |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes (design on the board, earlier in the merge order) | yes | diagonal data, (a)–(c) |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes (design on the board, earlier in the merge order) | yes | frame norm, (b) isometric maps, (c) integral frames, (d) ratios |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 2.7 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes (design on the board, earlier in the merge order) | yes | diagonal data, (a)–(c) |
| 3.1 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes (design on the board, earlier in the merge order) | yes | frame norm, (b) isometric maps, (c) integral frames, (d) ratios |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.1 | yes (design on the board, earlier in the merge order) | yes | bounded series, reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.2 | yes (design on the board, earlier in the merge order) | yes | motions, dist from constants, trivial reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | yes (main) | yes | Galois-stable finite subgroups and their polynomials, q = p |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 5.1 | yes (design on the board, earlier in the merge order) | yes | (a) degree of a frame action |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes (design on the board, earlier in the merge order) | yes | Cartier data, (i), (ii) |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 7.1 | yes (design on the board, earlier in the merge order) | yes | J = m·n²·(p^m)^ρ, Λ = p^J(p, n, k, N(d+1)); at d = N this is B(Π) |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 10.4 | yes (design on the board, earlier in the merge order) | yes | (b), (c) |
| 4.1 | DerivedDeRhamCohomology Layer 0 (*intersections and the Frobenius chain of a p-independent family*, the unit of this package) | yes, as the unit | yes | the clause used is in the unit |
| 4.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 2.1 | yes (design on the board, earlier in the merge order) | yes | bounded series, reduction |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes (design on the board, earlier in the merge order) | yes | diagonal data, (a)–(c) |
| 4.4 | DefectOfValuedFields §1.1 | yes (main) | yes | fundamental inequality: residue extension finite |
| 4.4 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes (design on the board, earlier in the merge order) | yes | (a), (b) residue and orthonormal p-bases |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 5.4 | yes (design on the board, earlier in the merge order) | yes | (a) wound reduction under a contractive map |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes (design on the board, earlier in the merge order) | yes | Cartier data, (i), (ii) |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 5.4 | yes (design on the board, earlier in the merge order) | yes | (a) and (b), hypotheses matched in 4.4 |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes (design on the board, earlier in the merge order) | yes | wound reduction of the data |
| 5.1 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 2.2 | yes (design on the board, earlier in the merge order) | yes | motions, dist from constants, trivial reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 3.6 | yes (design on the board, earlier in the merge order) | yes | (b) largest contractive radius |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes (design on the board, earlier in the merge order) | yes | Cartier data, (i), (ii) |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 8.4 | yes (design on the board, earlier in the merge order) | yes | hypotheses matched in 5.1(ii) |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes (design on the board, earlier in the merge order) | yes | wound reduction of the data |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.4 | yes (design on the board, earlier in the merge order) | yes | (b), (c) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes (design on the board, earlier in the merge order) | yes | (a), (b) residue and orthonormal p-bases |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 5.5 | yes (design on the board, earlier in the merge order) | yes | the norm gap |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes (design on the board, earlier in the merge order) | yes | diagonal data, (a)–(c) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes (design on the board, earlier in the merge order) | yes | Cartier data, (i), (ii) |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 4.3 | yes (design on the board, earlier in the merge order) | yes | hypotheses matched one by one in 5.2 step 5 |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes (design on the board, earlier in the merge order) | yes | wound reduction of the data |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes (design on the board, earlier in the merge order) | yes | (a), (b) residue and orthonormal p-bases |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes (design on the board, earlier in the merge order) | yes | (a)–(c); (b) asks both maps contractive, which holds in every use |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes (design on the board, earlier in the merge order) | yes | diagonal data, (a)–(c) |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes (design on the board, earlier in the merge order) | yes | (a), (b) residue and orthonormal p-bases |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | yes (design on the board, earlier in the merge order) | yes | p-bases of distortion ≤ a in complete fields, members in a dense set |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes (design on the board, earlier in the merge order) | yes | (a)–(c); (b) asks both maps contractive, which holds in every use |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 6.2 | yes (design on the board, earlier in the merge order) | yes | (c), (d) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 9.1 | yes (design on the board, earlier in the merge order) | yes | DE_p, a named statement |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 3.4 | yes (design on the board, earlier in the merge order) | yes | (b) residue lift into a subring with all radii |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes (design on the board, earlier in the merge order) | yes | potent arcs, potent extensions |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.4 | yes (design on the board, earlier in the merge order) | yes | ambient field for a complete nontrivially normed field |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes (design on the board, earlier in the merge order) | yes | defect fields, coordinate bases, (a)–(c) |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | yes (design on the board, earlier in the merge order) | yes | PA_p, a named statement |
| 6.2 | MetricUltraproductsOfNormedRings §2.4 | yes (open pull request head) | yes | diagonal |
| 6.2 | MetricUltraproductsOfNormedRings §2.5 | yes (open pull request head) | yes | norm properties |
| 6.2 | MetricUltraproductsOfNormedRings §3.1 | yes (open pull request head) | yes | limits along an ultrafilter |
| 6.2 | MetricUltraproductsOfNormedRings §3.4 | yes (open pull request head) | yes | ultraproducts of normed fields |
| 6.2 | MetricUltraproductsOfNormedRings §5.5 | yes (open pull request head) | yes | (a) completeness along countably incomplete filters |
| 6.2 | MetricUltraproductsOfNormedRings §6.4 | yes (open pull request head) | yes | specialisation, (a), (b) |
| 6.2 | LocalFieldsRamificationPartII Layer 5 (*graded rings of valuations*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 6.3 | ResolutionInPositiveCharacteristicPartIII 1.2 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes (design on the board, earlier in the merge order) | yes | potent arcs, potent extensions |
| 6.3 | MetricUltraproductsOfNormedRings §6.4 | yes (open pull request head) | yes | specialisation, (a), (b) |
| 6.3 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 6.3 | DefectOfValuedFields Layer 4 (*Krasner's lemma in closed-subfield form*, the unit of this package) | yes, as the unit | yes | the clause used is in the unit |
| 6.4 | ResolutionInPositiveCharacteristicPartIII 1.2 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | yes (design on the board, earlier in the merge order) | yes | p-bases of distortion ≤ a in complete fields, members in a dense set |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes (design on the board, earlier in the merge order) | yes | potent arcs, potent extensions |
| 6.4 | DefectOfValuedFields Layer 2 (*valuation p-bases*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 6.4 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 7.1 | ResolutionInPositiveCharacteristicPartIII 1.1 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes (design on the board, earlier in the merge order) | yes | distortion, (b), (c) |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes (design on the board, earlier in the merge order) | yes | (a)–(c); (b) asks both maps contractive, which holds in every use |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes (design on the board, earlier in the merge order) | yes | potent arcs, potent extensions |
| 7.1 | MetricUltraproductsOfNormedRings §6.4 | yes (open pull request head) | yes | specialisation, (a), (b) |
| 7.1 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.1 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.2 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.4 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.1 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.3 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.1 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.3 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.2 | DefectOfValuedFields §8.1 | yes (main) | yes | value group and residue field finitely generated |
| 7.2 | LocalFieldsRamificationPartII §5.1 | yes (main) | yes | composites, used for comparison |
| 7.2 | DefectOfValuedFields Layer 2 (*valuation p-bases*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 7.2 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*, by title) | no: the supplier on main has no such section (R01) | no | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 1.4 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 2.4 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.1 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.2 | no: not on main, no open pull request, not in the merge order (R01) | no: the rescaling used in 7.3 is in its route only (R02) | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.3 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.1 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.2 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 8.1 | ResolutionInPositiveCharacteristicPartIII 4.2 | no: not on main, no open pull request, not in the merge order (R01) | not checkable against an accepted text; the design under repair has a section of this number and subject | R01 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.1 | yes (design on the board, earlier in the merge order) | yes | DE_p, a named statement |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | yes (design on the board, earlier in the merge order) | yes | PA_p, a named statement |

The two units' own needs: DerivedDeRhamCohomology §0.23 (main; p-bases of fields of any size: yes)
and four Tau Ceti declarations, all present in `TauCeti/FieldTheory/Frobenius/`
(`IsPIndependent`, `IsPBasis`, `isPIndependent_option_iff`, `isPBasis_empty_iff_perfectRing`); the
Krasner unit needs only Mathlib (`IsSeparable`, `minpoly`, `Polynomial.Separable`, `IsClosed`), and
its comparison names `IsKrasner` and `IsKrasner.of_completeSpace`, both in
`Mathlib/Analysis/Normed/Field/Krasner.lean`. Neither unit carries a record line, a gap or a source
locator the READMEs lack; `additions.json` names the layers as the suppliers write them.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) | `𝔽_p((t))`, `|t| = 1/2`, `Y = t + t²`, `u = 1/2`; `Y = 0`, `u = 1` | `|Y − t| = 1/4 = u·|t|`, `a²u = 1/2 < 1`; onto by the fixed point of `z ↦ y − (e(z) − z)`, constant `a·u`; for `Y = 0`, `a²u = 1` and no automorphism kills `t` | holds; bound needed | none |
| 1.1(b) | `g(y) = y(t + t²)`; `A = 0` | `g(y) − y = tⁿ((1+t)ⁿv(t+t²) − v(t))`, bracket in `t𝔽_p⟦t⟧`, so `d = 1/2`; `g(t) ≠ t`, and `t` has no p-th root; `|g(y) − f(y)| ≤ d^(p^m)|y| → 0` | holds; roots of all orders needed | none |
| 1.2 definition, (g) | `𝔽_(p²)((t))/𝔽_p((t))`; `u^p − u = t⁻¹` | `|ω^p − ω| = 1`; `|u| = 2^(1/p) > 1`, residue field `𝔽_p`, every integral `x` moved by `< 1` | level / not a level, as stated; (g) agrees with "inside `Kᵘ`" of LocalFieldsRamificationPartII §2.3 for henselian `D` | none |
| 1.2(e), (f) | quadratic level; `w_j` units with residue basis | `c + c^p = 1` solvable (trace onto); `|Σ_j w_j^p s_j| = max_j |s_j|`, so each term `≤ a·max_j|s_j|` | holds | none |
| 1.3(i)–(iii) | `σ(y) = y(2t)`, `p ≠ 2`; Frobenius of `𝔽_(p²)` | `|σ(t) − t| = |t|`, not close; `|γ(ω) − ω| = 1`, not in `A_Y(M)`; (ii) is 1.1(a) at `a = 1`, `u = c` | holds | none |
| 1.4(iv) | `𝔽_p(s)((t))`, `σ(s) = s(1+t)`, `Y = {t}`; general case | `σ^m(s) = s(1+t)^m ≠ s`; in general `δ(σ^p) ≤ δ(σ)^p`, `δ([σ,τ]) ≤ δ(σ)δ(τ)` and `δ = 0` or `δ^(p−1) ≥ 1/a`, so the group is nilpotent of p-power exponent | holds; marks needed | none |
| 1.4(v) | `S = ∅`; conjugation | `(γσγ⁻¹)(g)/g = γ(σ(g)/g)`, same norm | holds | none |
| 2.1(a)–(c) | chain `Ω ⊇ F ⊇ F ⊇ ⋯`; `F ⊆ Ω` | `D̂ = Ĉ·D` closed and finite over `Ĉ`; `κ_F` of p-rank `< n`, `κ_Ω` of p-rank `n` | holds; finiteness needed | C04 |
| 2.2 | `H = 1`; `H = Gal(M/D)` | `C = D` in both; an embedding over `C` is `hγ`, restricting to `h` | holds | none |
| 2.3 | Frobenius of `𝔽_(p²)((t))` over `𝔽_p((t))` | `y − s = Σ_j e_j(t)(y − e_j(y))`, norm `≤ |t|c^(p^m)|y|`; final constant `max(d, ε_m)^(1/p^m) < 1` | holds; close embeddings needed | none |
| 2.4 | no maps; p-sum error | `|σ(Σ a_e^p b^e) − Σ d_e^p σ(b)^e| ≤ r^p·max|a_e^p|` | consistent | none |
| 2.5, 2.6 | `r = 0`; rigid `D` | `M = D`, `H = 1`, `C = D`; with the empty frame the ratio bound is void | holds | C02 |
| 2.7(a)–(d) | `q = 1`; squares in `ℚ_3`; two diagonals of one sequence | `2` is a non-square modulo `3`; two diagonals differ by a diagonal of `0`, so agree for `Φ`-most `i` | holds; subfield hypothesis needed | none |
| 3.1(i), (ii) | `y = (1, 1+t)`, `σ : t ↦ t + t²`, `v = (−t⁻³(1+t), t⁻³)` | `v·y = 0`, `σ(v)·y = −t²/(t+t²)³`, norm `2` | holds; orthonormality needed | none |
| 3.1(iii) | a row `r` with `|r_j| > 1` | `b_j = Σ_γ γ(t) = 1`, `|Σ_l b_l(g·y)_l| ≤ |t/r_j| < 1` against `max_l|b_l| ≥ 1` | holds | none |
| 3.2 | `H = 1` | `S = A = C`, `ℓ = 0`, `P = T`, `Q` constant of degree `0 < 1` | definition satisfiable | none |
| 3.3 | `s = 1`, `N = 1`, `r = 0`; Part VI §7.1 at `d = N` | `q = 2`, `J = 2`, `B = p²`; `Λ = p^J(p, s, κ_D, N(N+1))` | the two bounds agree | none |
| 4.1, unit §0.27 | `𝔽_p(s,t)`, `y = (t)`; `y = ∅`; `𝔽_p(s) ⊇ 𝔽_p(s^p)` | `A_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)`; `s^(p^j)` alone is not a p-basis of a field of p-rank `2`; two expansions of `s^p` in `𝔽_p(s)` | statements hold; one route sentence false | R03 |
| 4.2 | Hahn field `𝔽_p(s)((t^ℝ))`, `y = ∅` | `A_j = 𝔽_p(s)^(p^j)((t^ℝ))`; residue of `s^(p^j)` not in `𝔽_p(s)^(p^(j+1))` | holds | none |
| 4.3(i) | Taylor shift on `𝔽_p(s)` | `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p`; coefficient of `τ(x^p)` at `p·i` is `τ(x)_i^p` | holds | none |
| 4.4(i) | `C = D`, `D′ = D`, `T = D̂` | `P = L^p(κ_T)` contains `κ_(D′)` then `κ_D̂`, so `P = L`; p-rank of `κ_T` at least `n` | holds | none |
| 4.4(ii), (iii) | hypotheses of Part VI §5.4(a), (b) | `C` spherically complete with all radii and infinite residue field; `H = C(y)` contains `k[X]`; for (iii) the empty residue p-basis makes Part IV §5.4(a) apply | matched | none |
| 5.1 | Hahn field, `σ(f) = f(s + T)` | contractive exactly for `r ≤ 1`; `τ(1/s) = Σ(−1)^m s^(−1−m)T^m`, not Tate; `dist(τ, C) = 1` | consistent with (i) | none |
| 5.2 | hypotheses of Part VI §4.3 | `b` p-independent of finite distortion and of length `|X|`, hence a p-basis of late `C_i` | matched | none |
| 5.3 | `d = 0`; `𝔽_p(X_0, Y)` | `X_0^(p^m) ∉ A_(m+1)`: a different monomial of the `p^(m+1)`-basis; `z ∈ B̂` | holds | none |
| 5.4 | `n = 0`; `κ_Ω` finite | empty family p-independent; a finite `κ_Ω` would give `κ_F` p-rank `n` | holds | none |
| 6.1, Lean | `n = 0`; Hahn field | `hres` false in both; `[F : F^p] = p`, residue field `𝔽_p(s)` | vacuous there, as stated | none |
| 6.2 | `|K^×| = 2^ℤ`; `δ_n` | `e^(1/2) ≈ 1.6487`, distance `0.351` to `2`; norms of two monomials agree for most `n` only if `(r, m) = 0` | holds | none |
| 6.3 | `p = 2`; `y = (α + λz, x)` | `τ(1,0) = τ(1/2,0)²`; `S ∋ α`, hence `z`, `K` and every `τ(r, j) = τ(r,0)z^j` | holds | none |
| 6.4 | `𝔽_p(t, s)`; trivial norm | graded ring `𝔽_p[τ, τ⁻¹]`, degree `1 < 2`; under the trivial norm `gr = K` of degree `n`, hypothesis fails | holds | C03 |
| 7.1 | constant map | all tests pass with `c = 0`, `d = 0`; no violation since `w(σ_j y) = −∞` | definition excludes the constant map | none |
| 7.2 | values in `ℤ·ε`; `v = −ε·ord_t f(φ, t)` | `α_ε∘v` trivial, `β_ε` fixes the values; `gr` of degree `1 < 2` | in scope | none |
| 7.3 | `|x| = 2`, `p = 3`, `N = 1` | volume bound `2R`, `C = 8`, loss `8R = 4·2R`; weights of `τ` at `c − v(q)` equal those of `σ` at `c` | holds given R02 | R02 |
| unit §4.3 | `ℚ ⊆ ℚ_7`, `√2`; trivial value; `ℂ`, `x = i`; `K = 0` | `3² ≡ 2`; `ε ≤ 1/2`; `|y − i| ≥ 1` for real `y`; `ε = 1/2` | holds | R04 |

**Sources.** Every declaration name the README cites was found in the file it is cited from (34
files of OAI26lib at commit 25d68c0, read from the repository; 75 names; `Unramified/Trace.lean` is
cited without a declaration and exists). Statements compared
with the declarations for 1.4(iv), 2.7(b)–(d), 3.3, 5.4, 6.1, 6.4 and 7.3: same hypotheses.

The filed text (board issue 40831) was compared section by section, with its preamble, its
conventions and the two additions written in the Needs of its §3 and §14: every statement and
status is carried, §1(a)(i)–(ii) as the citation of ResolutionInPositiveCharacteristicPartIV
§3.5(b)–(c), the two additions as the units, and the one departure is R04.

Filed text: 19 sections compared; departures: R04

## Not verifiable

- The statuses "proved in the collection's Lean development" (5.4, 6.1, 7.3, 8.1): the declarations
  exist at the cited files and their statements match, but nothing was built here, so that the terms
  are closed and free of `sorry` or added axioms was not confirmed. The statuses are as filed.
- The T2 outlines of 1.4(iv), 2.4, 3.1(iv), 3.2, 3.3, 4.2, 4.3(ii), 5.1(ii), 5.2, 6.3(v), 7.1 and
  7.2: I checked the hypotheses of every cited statement and recomputed the steps shown in the
  table; the outlines omit steps by design and I did not reconstruct them from the Lean proofs.
- The citations of ResolutionInPositiveCharacteristicPartII and
  ResolutionInPositiveCharacteristicPartIII against an accepted text: there is none (R01). I read
  the two submitted designs from the board's history instead.
- The record of 8.1(d) beyond the names: that each named term is applied where the record says was
  not traced through the Lean proofs, except `exists_rescaling` in `exists_shift` and
  `Saturation.exists_metricUltrapower` in the proof of the potent-arc theorem, which I read.

## Questions for the author

- 2.7(a) and (b) quantify over "every diagonal" of a sequence in the definition of diagonal
  stability (ResolutionInPositiveCharacteristicPartIV §6.3), while the routes produce one diagonal.
  Two diagonals of one sequence agree for `Φ`-most indices (their difference is a diagonal of `0`),
  so the routes are complete; would a clause saying so belong in Part IV §6.3, where the relation is
  defined?
- In 3.3, `r` is "the p-rank of `κ_D` (`0` if it is infinite)". For a complete coordinate basis the
  p-rank of `κ_D` is at most `|X|` (Part IV §3.2(a)), so the junk value is never taken; is the
  parenthesis kept only to match Part VI §7.1?

## Source issues

- none

Source independence: 13 passages compared with 1 source (the docstrings and statements of `IsPotentArc`, `IsLevel`, `InLevel`, `IsClose`, `Oscillation`, `GaussCylinder`, `HasMotionForFiniteTests`, `ResidueWitness`, `PreservesUnitBall`, `exists_rescaling`, the module docstring of BasisDescent.lean, `exists_potent_arc_of_residue_rank_lt` and `isAbhyankar_of_coarsening`, beside 1.2, 1.3, 3.1, 4.2, 4.3, 5.3, 6.1, 6.2, 7.1, 7.3 and the two docstrings of `Suggested.lean`), none shared in prose; largest share OAI26lib, the only source, with all 30 locator blocks; contents compared with OAI26lib's folder tree (a Lean library, it has no table of contents): independent (Layers 1, 2 and 6 each draw on three folders, the folder Arcs is divided among Layers 1 to 6, and the order of the layers is forced by the needs lines 2.5 → 1.2–1.4, 3.3 → 3.2, 5.2 → 3.3 and 2.6, 5.3 → 4.1–4.4, 6.1 → 5.4, 7.2 → 6.4). The Lean definition `IsPotentArc` has the library's name, binders and clauses (see the human reviewers' section).
Research link: 5.4, 6.1 and 7.3 are the statements from which the Lean development of OpenAI (2026; OAI26lib, AffineResolution.lean, Supported.lean) derives graded affine and log resolution in characteristic `p`; the README's Summary ties these to divisor classes on surfaces over finite fields (DivisorClassesOnSurfacesOverFiniteFields). Rests on the README and the source files read.
Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance here: every headline and central notion is a declaration of the Lean library of github.com/openai/math (commit 25d68c0, unrefereed; 34 files read). Field: valued fields and algebraic geometry, mathematics. Lowest rung: Tau Ceti's p-bases, unit balls and spherical completeness.

## For the human reviewers

- **Licence.** `Suggested.lean` line 56, `IsPotentArc`: same name, binders and five clauses in the same order as `IsPotentArc` in `lean/OAI/Analysis/Nonarchimedean/PotentArc.lean` of github.com/openai/math (Apache-2.0); a structure there, a conjunction here.
- **Licence.** `Suggested.lean` line 73 states the same theorem as `exists_potent_arc_of_residue_rank_lt` in `lean/OAI/AlgebraicGeometry/Resolution/Arcs/RationalPotency.lean` of that repository, with other binder names and Tau Ceti's carriers.
- **Merge order.** The roadmap stands at line 522 of `merge-order/ORDER.txt` and cites Parts II and III, which the order does not contain; where they are placed decides R01.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "134233a0459ab28bc0fb114f704c78abbd7ca8e9", "job": "RT-ResolutionInPositiveCharacteristicPartVII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
