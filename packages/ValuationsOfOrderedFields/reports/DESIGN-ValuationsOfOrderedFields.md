# DESIGN-ValuationsOfOrderedFields: design report

Deliverables: `packages/ValuationsOfOrderedFields/design/README.md`,
`packages/ValuationsOfOrderedFields/design/plan.json` and `packages/ValuationsOfOrderedFields/sources.toml`.
The design has 4 layers and 11 sections (`### k.n`), with 38 Checks in the plan and 2 planned
supplier additions. It has no `needs-references.toml`, because every cited text was readable.

## What the design covers

The roadmap is the valuation theory that the order of an ordered field carries. It is written at
the generality of the filed text: every ordered field, or every real closed field, or every field
with property (S), as each section says. The layers come from the dependencies:

- **Layer 1, the natural valuation.**
  - 1.1: the natural value group Γ. Γ = {0} exactly for archimedean K, and Γ is divisible under
    n-th roots. Γ is identified with Mathlib's value group of the finite elements.
  - 1.2: the convexity of the finite elements and the infinitesimals, and the standard part as an
    ordered residue isomorphism onto ℝ.
- **Layer 2, convex valuation rings.** It needs Layer 1.
  - 2.1: convex subrings are valuation rings, they form a chain, and each has a unique ordered
    residue field.
  - 2.2: the convex rings are exactly the coarsenings of the natural valuation, with the residue
    fields of the coarsenings.
  - 2.3: the ring P_g at a scale, the balls O(R) ⊇ o(R), and the comparison relations as
    divisibility in P_g.
- **Layer 3, real closed fields.** It needs Layer 2 for convexity and ordered residue fields.
  - 3.1: divisible value groups.
  - 3.2: for real closed K, convex ⇔ henselian ⇔ the residue field is formally real ⇔ it is real
    closed. It includes a Newton step with a bound, and the generality of each implication.
  - 3.3: fields of representatives.
  - 3.4: ultrapowers of real closed fields are real closed, along every ultrafilter.
- **Layer 4, growth classes and countable saturation.** It needs P_g from 2.3, and real closedness
  of ultrapowers from 3.4.
  - 4.1: growth classes, which are the archimedean classes of Γ.
  - 4.2: property (S) follows from ℵ₁-saturation and holds for ultrapowers along countably
    incomplete ultrafilters; under (S) the growth classes are dense.

The layer grouping is the filer's, and the dependency lines force its order. Each filed section §k
is one section of the design, and its lettered clauses keep their letters (the exceptions are 1.1
and 3.1; see the table below). The consumers that cite the filed letters (§3(b), §5(a), …) find the
same letters in the section of the same title.

**Summary and end goal.** The filed "Why it matters" names the end goals and the roadmaps through
which they are reached. They are:

- the zeros of completed L-functions of elliptic curves over ℚ on Re s = 1
  (ZerosOfEllipticLFunctions);
- rank equal to order of vanishing (RankAndOrderOfVanishing);
- finiteness of Ш (TateShafarevichFiniteness).

They are reached through HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII. The
Summary's first two sentences say this in their own words. TateShafarevichFiniteness is on main.
ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open pull requests in the merge order. The
two intermediate roadmaps are board targets.

**Lean.** The design stage has no `Suggested.lean`, so the README backticks only library
declarations (Mathlib, Tau Ceti). Every proposed name of this roadmap appears only in plan.json.
Carriers decided for the package:

- Γ is the group of units of `Multiplicative (ArchimedeanClass K)ᵒᵈ`, and a convex subgroup is a
  `TauCeti.ConvexSubgroup` of it.
- The coarsening is `Valuation.coarsenByUnits`.
- The ordered residue field of a convex ring is built from `Quotient.instLinearOrder` over the
  convex classes, as Mathlib does for `ArchimedeanClass.FiniteResidueField`. It is a definition
  with a body, not sorried data.
- Ultrapowers are `Filter.Germ (U : Filter I) K₀`.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 Archimedean classes and the natural valuation | 1.1 | (a) cited: Mathlib (`ArchimedeanClass.mk_neg`, `ArchimedeanClass.mk_antitoneOn`, `ArchimedeanClass.mk_ratCast`), named in the section's preamble and in Scope; (b) → 1.1(a), (c) → 1.1(b), reworded (letters shifted because (a) is cited, not restated) |
| §2 Finite elements, infinitesimals, archimedean residue field, standard part | 1.2 | preamble (Mathlib facts) cited: Mathlib, named in the preamble and Scope; (a), (b) same letters, reworded; Comparison carried as prose, with MetricUltraproductsOfNormedRings §3(d) followed to its id §3.6 at the head of its open pull request |
| §3 Convex subrings are valuation rings; the induced order | 2.1 | (a)–(e) same letters, reworded |
| §4 Convex rings are the coarsenings of the natural valuation | 2.2 | (a)–(d) same letters, reworded; the route of (a)–(b) goes through the overring correspondence that the package adds to LocalFieldsRamificationPartII (§5.7), with the filed direct computation kept for the convexity of v(A^×) and inside §5.7 |
| §5 The ring at a scale, and the balls of the natural valuation | 2.3 | (a)–(d) same letters, reworded; the Comparison with ResolutionInPositiveCharacteristicPartIII §2 is carried in prose by name and the section's subject ("its section on scales in a fixed ultrapower of ℝ"), without the id: that roadmap is a board target with no design, and its own numbering is not yet fixed |
| §6 Real closed fields: intermediate value property (cited) and divisible value groups | 3.1 and Conventions | (a) cited: RealRootCountingAndIsolation §1.1, as filed (in Conventions and on the Needs lines of 3.2 and 3.3); the Tau Ceti form `Polynomial.exists_root_Ioo` is in Conventions and 3.2; (b) → 3.1, reworded (no letter, the section has one statement) |
| §7 Convex rings of real closed fields are henselian with real closed residue fields | 3.2 | (a)–(d) same letters, reworded; (d) is written as precise implications with the hypotheses each uses |
| §8 Fields of representatives | 3.3 | (a)–(e) same letters, reworded; the filed addition to QuadraticFormInvariantsPartII §6.1 (the §8 Needs line) is carried as a supplier addition, the new section QuadraticFormInvariantsPartII §6.6, written out under the supplier contracts, and cited by 3.3 |
| §9 Growth classes | 4.1 | (a)–(c) same letters, reworded; (c) is the comparison with the collection's scales, carried as a clause |
| §10 Countable saturation; ultrapowers; density | 4.2 | (a)–(c) same letters, reworded; MetricUltraproductsOfNormedRings "§6" and "§6(b)" followed to its Conventions ("Countably incomplete filters") and §5.1, and "§7" to §5.3, at the head of its open pull request; the "if K_0 is real closed, so is K" clause is kept and said to follow from 3.4 |
| Not in this roadmap | Scope and ownership, last paragraph | same, reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |

The filed status of every section is T1, meaning a complete route, and every section carries a
complete route; nothing is made conditional. The filed statements of what the collection's Lean
development proves are carried as "OAI26lib proves …", by file:

- 1.2: NSA/StdPart.lean;
- 2.3: Trop/Defs.lean, Trop/Basic.lean and NSA/Scale.lean;
- 3.3: NSA/Coefficient.lean and NSA/Residue.lean;
- 4.1(c): NSA/Scale.lean;
- 4.2: NSA/Between.lean.

The filed Needs line of §10 lists SaturationAndQuantifierElimination §0.4 and
MetricUltraproductsOfNormedRings "§7", which the filed text uses as comparisons. They are carried
in the comparison paragraph of 4.2, not on its Needs line. The same holds for the "(comparison)"
items of the §4 and §8 Needs lines: LocalFieldsRamificationPartII §5.1 is on 2.2's Needs line,
because (c) and (d) use its notions, while AxKochenErshov Layer 4 is in 3.3(d) prose only.

## Beyond the filed text

- 1.1(c): the identification of Γ with Mathlib's value group of the finite elements, reversing the
  order. It is the interface 2.2 uses.
- 3.4: ultrapowers of real closed fields are real closed along every ultrafilter, the general form
  of the second clause of filed §10(b). That route never uses countable incompleteness. Source: ADH,
  Theorem B.7.7 (Łoś), p. 646, with Theorem 3.5.4(ii), p. 147.
- The supplier addition LocalFieldsRamificationPartII §5.7. For a valuation subring V of any field,
  the overrings of V correspond to the convex subgroups of Γ_V. This is the general form of filed
  §4(a)–(b), which 2.2 now derives from it at V = O_fin. Source: ADH, Lemmas 3.1.4 and 3.1.5, p. 98,
  and §3.4, p. 134.
- Classical citations added where the filed text has "Source: no text":
  - 2.2: ADH §3.4, p. 134 (coarsening, its ring, maximal ideal and induced valuation on the residue
    field) and p. 149 (coarsenings of convex valuations are convex).
  - 4.1: ADH §2.4, p. 85 (convex subgroups correspond to cuts of archimedean classes; principal
    convex subgroups).
- Checks added:
  - the convention witness and the order reversal of 1.1(c);
  - the junk value of st and the need for f in 1.2;
  - the converse non-example 𝔽_p and the condition x ∉ m_A in 2.1(d);
  - the non-convex subgroup 2ℤ·v(t) in 2.2;
  - the relations ≼_t and ≼_2 in 2.3;
  - the real algebraic numbers over ℤ_(p) in 3.1;
  - the three Checks of 3.4;
  - the three archimedean classes of ℤ² in 4.1;
  - the principal ultrafilter in 4.2;
  - the Checks of the two supplier additions.
- Lean carriers named in Conventions, Examples sections in each layer, and the Downstream consumers
  section (the four board targets that cite this roadmap).

## Doubts about the filed text

None about the mathematics. Every filed route was followed by hand; the values are in the
adversarial table below. One reading is recorded here:

- Filed §7(d) says that the route of (i) ⇒ (ii) "uses of K only the intermediate value property".
  By RealRootCountingAndIsolation §1.1 that property is equivalent to real closedness, so this is a
  remark about the route, not a wider class of fields. The design keeps it as a remark in 3.2(d).
  The two genuine weakenings of filed §7(d) are stated as implications: (ii) ⇒ (i) ⇒ (iii) and
  (iv) ⇒ (iii) for every ordered field, and (iii) ⇒ (i) when positive elements are squares.

The filed citations of MetricUltraproductsOfNormedRings use the filer's numbering. The design
follows each to the id the text has at the head of that roadmap's pull request:

- §3(d) → §3.6;
- §6 → the Conventions item "Countably incomplete filters";
- §6(b) → §5.1;
- §7 → §5.3.

This follows the same text, not a different roadmap.

## Suppliers, ids and the merge order

| Supplier | Where | Sections cited | Checked |
|---|---|---|---|
| RealRootCountingAndIsolation | main | §1.1 (Needs of 3.2, 3.3) | heading and statement read on main; no open pull request changes it |
| SaturationAndQuantifierElimination | main | §0.1 (Needs of 4.2); §0.4 (comparison) | read on main; no open pull request changes it |
| LocalFieldsRamificationPartII | main | §5.1 (Needs of 2.2); §5.7 (added) | read on main; open revisions #1813 and #7662 keep §5.1 unchanged and end Layer 5 at 5.6 |
| QuadraticFormInvariantsPartII | main | §6.1 (Needs of 3.3); §6.6 (added) | read on main; open revision #7211 keeps §6.1 unchanged and ends Layer 6 at 6.5 |
| MetricUltraproductsOfNormedRings | open pull request #7675 (head 7fcc237), in the merge order | §5.1 and Conventions (4.2); §§3.6, 5.3 (comparisons) | read at the head with `roadmaps show`; `roadmaps overlaps` reports no revision and no dropped id |

Merge order. The design cites one roadmap that is not on main, MetricUltraproductsOfNormedRings,
which is earlier in the merge order. The dependency check places this roadmap right after it, so
that pull request must merge first. The comparison-only roadmaps (AxKochenErshov Layer 4,
Completed/RealAlgebraicGeometry Layer 1, UniformQuantifierEliminationForRealClosedFields) are on
main and are named in prose only. ResolutionInPositiveCharacteristicPartIII and the other consumers
appear only under Downstream consumers or in prose without supply words; the dependency tool reads
them as declared consumers.

## Ownership and overlaps

- Ownership against open work was checked with `roadmaps grep` over main and all 472 open roadmap
  pull requests at their heads (scratch `grep-own.txt`), with these patterns:
  - convex (valuation) (sub)rings of;
  - ordered residue field;
  - ultrapowers or ultraproducts of real closed fields;
  - growth class;
  - natural valuation, or coarsening of the natural valuation;
  - overrings and convex subgroups;
  - maximal subfields of a valuation ring.

  The results:
  - "convex ring" is RandomClosedSetsAndBooleanModels's polyconvex sets.
  - "ordered residue field" is a provenance line in PositivstellensatzAndHilbertSeventeenth.
  - "growth class" means classes of growth of functions in FinancialMathematics,
    OrnsteinUhlenbeckSemigroup, SieveMethodsAndPrimePatterns and others, unrelated objects.
  - "natural valuation" hits PadicPeriodRings and AdicSpacesPartIV in other senses.
  - Nothing on overrings versus convex subgroups.
  - Nothing on maximal subfields of valuation rings; the "maximal subfield" hits are maximal
    subfields of division algebras.
  - Nothing on real closed ultrapowers.

  The triage's checks of the board targets and designs stand. NonstandardExtensionsAndTransfer,
  HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII are consumers that leave convex
  rings, ordered residue fields and the ring at a scale to this roadmap.
  ResolutionInPositiveCharacteristicPartIII is a neighbour that cites the balls.
- The pinned libraries were checked by object.
  - Mathlib has no convex valuation ring other than the finite elements, no coarsening of the
    natural valuation and no real closedness of ultrapowers (its FieldTheory/IsRealClosed/Basic.lean
    header lists the hyperreals as not done).
  - Tau Ceti has convex subgroups, `Valuation.coarsenByUnits`, `ValuationSubring.convexKerMapOfLE`
    and the composite API. It has no bijection between overrings and convex subgroups and nothing on
    ordered fields with valuations.
- **Shared planned id.** The submitted designs of ResolutionInPositiveCharacteristicPartII and
  PartIII (board, not roadmap pull requests) also plan an addition LocalFieldsRamificationPartII
  §5.7 (their "A-LFR", on Abhyankar's inequality and graded algebras). Its content differs from this
  roadmap's §5.7, overrings and convex subgroups. Each package takes main's next free id, and the
  worker renumbers whichever addition ports second, so nothing is changed here.
- No open pull request changes a section this README cites. None drops an id it cites
  (`roadmaps overlaps` on each supplier).

## Gaps (planned supplier additions)

Both are written out in the README under "Exact supplier contracts" as sections the package adds.
plan.json carries them as `gap:` entries, with the unit text in `detail`. On Needs lines they are
cited in the title form, "Supplier Layer N (its section on …, which this roadmap adds)"; routes,
Dependencies, Scope and contracts use the id.

- `gap:lfr2-overrings-convex-subgroups`, for LocalFieldsRamificationPartII Layer 5, new §5.7
  "Overrings and convex subgroups". Needed by 2.2. It is general: any valuation subring of any
  field. The supplier is on main and earlier in the merge order. Its section §5.1 already owns
  composites and the convex kernel.
- `gap:qfi2-maximal-subfields-coefficient-fields`, for QuadraticFormInvariantsPartII Layer 6, new
  §6.6 "Maximal subfields of henselian valuation rings". Needed by 3.3. It is the filer's own
  addition (the §8 Needs line), stated for any henselian valuation ring of residue characteristic
  zero. The supplier is on main and earlier in the merge order.

## Notions moved down from later roadmaps

None. Every supplier is on main or earlier in the merge order. No notion this roadmap needs is
owned by a later roadmap. Real closedness of ultrapowers (3.4) is claimed by no roadmap; the
nearest later target, NonstandardExtensionsAndTransfer, states Łoś's theorem for many-sorted
structures and does not claim it.

## Proposed Part IIs

ValuationsOfOrderedFieldsPartII would cover what the filed text excludes ("Not in this roadmap"):

- the orders compatible with a given valuation and their parametrisation (Baer–Krull);
- real places;
- the convex valuation ring of the real closure of a valued ordered field (ADH, Corollary 3.5.18);
- the characterisation of real closed valued fields by henselianity, real closed residue field and
  divisible value group (ADH, Corollary 3.5.19).

That part would start where 3.2 and 3.3 stop. It is a proposal for a later filing, not planned
here.

## Sources

- **ADH** (arXiv:1509.02588v7, certified, open repository) was read in the worker's cache. Printed
  page = file page − 18; the running heads were checked at these pages (ADH line numbers of the
  extraction):
  - p. 83 (line 4556), p. 85 (line 4662), p. 98 (line 5280), p. 117 (line 6458), p. 118
    (line 6508), p. 134 (line 7421);
  - p. 147 (line 8034), p. 148 (line 8083), p. 149 (line 8130), p. 150 (line 8175), p. 646
    (line 33833).

  The statements are at these lines:
  - Lemma 3.1.4: line 5296; Lemma 3.1.5: line 5301;
  - §2.4 convex subgroups: line 4698; Proposition 3.3.8: line 6494; Lemma 3.3.9: line 6497;
  - §3.4 "Coarsening and specialization": line 7425;
  - Theorem 3.5.4: line 8037; Proposition 3.5.7: line 8058; Lemma 3.5.10: line 8110;
    Lemma 3.5.11: line 8118;
  - the convex-valuation remarks: line 8131; the Example: line 8144; Lemma 3.5.14: line 8168;
  - Theorem 3.5.16: line 8186; Corollary 3.5.17: line 8209; Theorem B.7.7: line 33834.

  The manifest's locator, version note and `cited_for` are updated to the design's section ids and
  the two additions.
- **OAI26lib** (openai/math at 25d68c0, author page, certified) is cited only as the locator of
  the collection's forms in comparisons, never as the source of a fact. `cited_for` is updated.
- The Mathlib and Tau Ceti declarations are cited at the pins: Mathlib 9a422c5, Tau Ceti f98bd9c.
  The supplier contracts list each declaration with its file.
- Sources that could not be read: none. No `needs-references.toml` was written.
- The text the roadmap was written from (the filed target) is not a source. ADH is a published
  book. The statements the filed text calls "written here" are new with this roadmap at the
  generality stated, with no printed source: 1.1(c), 1.2(b), 2.1(c)–(e), 2.3, 3.2(b) and (d),
  3.3(c) and (e), 4.1(a)–(b) and 4.2. Their classical ingredients are cited to ADH.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Convention: Mathlib's order on v | ℝ(t), t above ℝ | t ≤ n·1 for no n, so v(t) < v(1) = 0; v(1/t) = −v(t) > 0 | holds; ADH's order is the reverse | witness Check in Conventions and 1.1 |
| 1.1(a) Γ = {0} iff archimedean | ℝ; ℚ(t) | ℝ: every nonzero x has mk x = 0; ℚ(t): v(t) < 0 | holds both ways | Check added |
| 1.1(b) divisibility under n-th roots | ℚ(t) (fails the hypothesis); real closure of ℚ(t) | ℚ(t): v(p(t)) = deg(p)·v(t), Γ = ℤ·v(t), v(t)/2 not in Γ; real closure: Γ = ℚ·v(t) | holds; hypothesis needed | none |
| 1.1(c) Γ = value group of O_fin, order reversed | ℝ(t) | t ∉ O_fin, so its class is above 1 in Mathlib's value group, while v(t) < 0 | reversal confirmed | stated as order-reversing |
| 1.2(a) O_fin, m_fin convex; O_fin = conv(ℚ) | ℝ(t) | O_fin = {p/q : deg p ≤ deg q}, the set of x with abs(x) ≤ n for some n | holds | none |
| 1.2(b) st ring map onto ℝ given f | ℝ(t) with f the inclusion; ℚ(t) without f | ℝ(t): st(p/q) = ratio of leading coefficients or 0; st(t)·st(1/t) = 0 ≠ 1 = st(1); ℚ(t): image ℚ | holds on O_fin only, onto only with f | two Checks added |
| 2.1(a) convex iff [0,1] ⊆ A iff O_fin ⊆ A | ℚ (O_fin = ℚ); ℤ_(p) ⊆ ℚ | ℤ_(p) does not contain 1/p ∈ [0,1] for p ≥ 2: not convex; ℚ: the only convex ring | holds | none |
| 2.1(b) six characterisations | ℤ_(p): p ∈ m and p ≥ 1, so (iii) fails; (iv) fails since 1/p ∉ ℤ_(p); (v) fails since p ∉ m_fin; ℝ(x) localised at x: x ∈ m with x ≥ 1 | each of (i)–(vi) fails together on both | consistent | none |
| 2.1(c) chain | ℝ(t) | convex rings O_fin ⊊ ℝ(t); any convex A ≠ O_fin contains b with deg p > deg q, so contains t, so is everything | holds | Check added |
| 2.1(d) unique order; converse | ℝ(t), A = O_fin; ℤ_(p) | π(1/t) = 0 although 1/t > 0; π(1 + 1/t) = 1; for 𝔽_p, π(0) ≤ π(1) ≤ π(p) = 0 forces π(1) = 0 | holds; the condition x ∉ m_A is needed; the converse is sharp | two Checks added |
| 2.1(e) restriction to subfields | F = ℚ ⊆ O_fin of ℝ(t) | F ∩ m = {0}; π restricted to ℚ is the inclusion ℚ → ℝ | holds | none |
| 2.2(a), (b) Δ ↦ O_Δ order isomorphism | ℝ(t, w) lexicographic: Γ = ℤ² with v(t) = (0,−1), v(w) = (−1,0); archimedean K; Δ = 2ℤ·v(t) not convex | ℤ²: convex subgroups {0}, {0}×ℤ, ℤ² give O_fin, P_t, K; archimedean: one of each; 2ℤ·v(t) gives K = O_Γ, so not injective without convexity | holds; convexity needed | non-convex Check added |
| 2.2(c) coarsening v_Δ | ℝ(t, w), Δ = {0}×ℤ | v_Δ(t) = 0 + Δ, v_Δ(w) = (−1,0) + Δ < 0; ring = elements with first coordinate of v at least 0 = P_t | holds | none |
| 2.2(d) k_Δ, its finite part, value group Δ | ℝ(t, w), Δ = {0}×ℤ | k_Δ = ℝ(t̄), finite part = image of O_fin, natural value group ℤ = Δ; ℝ → k_Δ not onto (t̄ is not in the image) | holds | none |
| 2.3(a) P_g smallest convex ring containing g | g = 0; g = t in ℝ(t); g = 1/t in the real closure of ℚ(t) | s_0 = 2, P_0 = O_fin; P_t = K, m_t = {0}; v(s_g) = min(v(g), 0): v(t) < 0 gives v(s_t) = v(t), and v(1/2) = 0 gives v(s) = 0 | holds | none |
| 2.3(a) P_g ⊆ P_h gives m_h ⊆ m_g | s_g ≤ s_h^k, k ≥ 1 (k = 0 impossible as s_g ≥ 2 > 1) | abs(x) < s_h^(−kn) ≤ s_g^(−n) since s_g^n ≤ s_h^(kn) | holds | none |
| 2.3(b) balls; ring iff v(R) = 0 | R = 0; R = t in ℝ(t); R = 1 | O(0) = o(0) = {0} = Mathlib's junk value at ⊤; t² ∉ O(t), since v(t²) = 2v(t) < v(t); O(1) = O_fin | holds | none |
| 2.3(c) unions of closed balls, intersections of open balls | finite g | every O(s_g^(−n)) = O(2^(−n)) = O_fin, whose intersection O_fin ≠ m_g; the open balls o(2^(−n)) = m_fin have intersection m_fin | open balls needed | Check kept |
| 2.3(d) relations as divisibility | g = t, g = 2 in ℝ(t); y = 0 | 1 ≼_t t⁵ and t⁵ ≼_t 1; t ≼_2 1 fails; x ≼_g 0 iff x = 0 iff x ∈ 0·P_g; x ≺_g 0 never, and y ≠ 0 is in the statement | holds, including y = 0 | Check added |
| 3.1 divisible value groups of real closed fields | ℚ with ℤ_(p); real algebraic numbers over ℤ_(p); K itself with the trivial ring | ℤ_(p): ℤ, not divisible; real algebraic numbers: ℚ (the real n-th root of p has value 1/n); trivial: {1} | holds; hypothesis needed | Checks |
| 3.2(a) convex ⇔ henselian ⇔ formally real ⇔ real closed | O = K (trivial); real algebraic numbers over ℤ_(p); O_fin of the real closure of ℚ(t) | trivial: all four hold (`Field.henselian`); over ℤ_(p): all four fail (residue characteristic p); O_fin: residue field = real algebraic numbers, all four hold | consistent | none |
| 3.2(b) Newton step with bound | real closure of ℚ(t), f = X² − (2 + t), a = √2; f(a) = 0; O = K | f(a) = −t, f′(a) = 2√2, b − a = t/(b + a) < t/(2√2) < t/√2 = 2·abs(f(a)/f′(a)); f(a) = 0 gives b = a; O = K: m = 0, b = a | holds; strict inequality when f(a) ≠ 0 | none |
| 3.2(b) route constants | δ = 2·abs(f(a))/abs(u); abs(cδ) < abs(u)/4 | f(a + eδ) ≥ f(a) + 2·abs(f(a)) − abs(f(a))/2 ≥ abs(f(a))/2 > 0; f(a − eδ) ≤ −abs(f(a))/2 < 0 | signs correct | none |
| 3.2(d) generality | ℚ(s), s − √2 infinitesimal; ℚ with O = ℚ; ℝ(x) localised at x | ℚ(s): convex, X² − 2 has a residue root and no root, so not henselian; ℚ: formally real, not real closed; ℝ(x): k = ℝ real closed, x ∈ m with x ≥ 1, not convex, not henselian | each excluded implication fails for every ordered field | none |
| 3.2(d) (iii) ⇒ (i) for euclidean K | a ∈ m with a ≥ 1, so a ≠ 1 | a − 1 = y² > 0 and π(y)² = π(a) − 1 = −1 | holds | route says "integrally closed" |
| 3.3(a)–(b) maximal subfields are ordered lifts | real closure of ℚ(t); real closure of ℝ(t) | ℚ(t): the real algebraic numbers are the unique maximal subfield (any maximal C is algebraically closed, so contains them, and they map onto k); ℝ(t): ℝ and C′ ⊇ ℚ(r + t) are both maximal and both ≅ ℝ | holds; uniqueness fails in general | the Layer 3 example states the unique case |
| 3.3(b) needs real closedness or henselianity | ℚ(s) with s ↦ √2 + t | residue field ℚ(√2); a subfield of O_fin is algebraic over ℚ, so it is ℚ; ℚ does not map onto ℚ(√2) | fails without the hypothesis | Check |
| 3.3(c) f(ℝ) is the only maximal containing f(ℝ) | any ordered K with f | π(f(ℝ)) = k_fin and π is injective on subfields of O_fin, so C = f(ℝ) | holds without real closedness | none |
| 3.3(e) henselian convex, not real closed | ℚ((t)) | ℚ[[t]] henselian; the only subfield is ℚ, which maps onto k = ℚ and is not real closed | holds as stated | Check |
| 3.4 ultrapowers of real closed fields | hyperfilter on ℕ and ℝ; principal ultrafilter; ℚ along a nonprincipal ultrafilter | Hyperreal real closed; pure i₀ gives K₀; [y]² = 2 would need y_i² = 2 in ℚ for U-most i | holds; hypothesis needed | three Checks added |
| 4.1(a) growth classes as P_g | archimedean K; ℝ(t); ℝ(t, w) | one class; [2] < [t] with s_2^n = 2^n < t for all n; three classes [2] < [t] < [w] | holds | none |
| 4.1(b) order-reversing bijection onto archimedean classes of Γ | ℝ(t, w): Γ = ℤ² lexicographic | classes of ℤ²: ⊤ (from 0), class of (0,1), class of (1,0); [2] ↦ ⊤, [t] ↦ class of (0,−1), [w] ↦ class of (−1,0); [t] < [w] while the class of (0,1) is above that of (1,0) | order reverses | Check added |
| 4.2(a) ℵ₁-saturated ⇒ (S); countable cuts | the conditions X − n; the cut a_n = 0, b_n = 1/(n+1) | an element above ℕ, as the first N conditions are met by x = N + 1; a positive infinitesimal, as the first N + 1 conditions of the cut are met by (a_N + b_N)/2 = 1/(2N + 2) | holds | none |
| 4.2(b) ultrapowers have (S) | ℝ along pure 0; ℝ along a nonprincipal ultrafilter on ℕ | pure 0: ℝ, which fails (S) on X − n; nonprincipal: the diagonal choice of MetricUltraproductsOfNormedRings §5.1 with n = id | countable incompleteness needed | Check added |
| 4.2(c) density of growth classes | ℝ(t) (no (S)); hyperreals with g = (n), h = (2ⁿ) | ℝ(t): nothing between [2] and [t]; t = (n^⌈log₂ n⌉): k·log₂ n < ⌈log₂ n⌉·log₂ n and k·⌈log₂ n⌉·log₂ n < n for large n; t = s_g^(N+1) solves the first N conditions | holds; (S) needed | none |
| 4.2(c) degenerate H | H finite; H = t in the hyperreals | finite H: [H] = [2] is least, the set below is empty; infinite H: [2] < [H] | holds | none |
| LFR II §5.7 overrings ↔ convex subgroups | composite on ℚ_p((t)) (ℤ × ℤ lexicographic); V = K; the non-convex subgroup p^(2ℤ) for ℤ_(p) | three convex subgroups ↔ composite ⊂ ℚ_p[[t]] ⊂ ℚ_p((t)), the units of ℚ_p[[t]] having values (0, k); V = K: one of each; p^(2ℤ) gives ℚ, as the whole group does | holds; convexity needed | Checks in the contract |
| QFI II §6.6 maximal subfields = coefficient fields | ℚ((t)); ℚ(s)((t)); ℚ[x] localised at x² − 2; ℤ_p | ℚ the only subfield of ℚ[[t]]; ℚ(s) and ℚ(s + t) both maximal; only ℚ, not onto ℚ(√2) (henselianity needed); no subfield of ℚ_p inside ℤ_p (residue characteristic 0 needed) | holds; both hypotheses needed | Checks in the contract |

Context and vacuity. Every statement quantifies over data tied to the construction: a convex ring
A, a valuation subring O, a convex subgroup Δ, a maximal subfield C, an ultrafilter U. No statement
is over arbitrary unrelated data, and each section's standing hypotheses are in its opening
sentence. Some sections state a hypothesis on K (real closed in 3.1–3.3, real closed K₀ in 3.4, (S)
in 4.2(c), countably incomplete U in 4.2(b)); in each, that hypothesis is in the sentence of the
statement.

Duplication by object. These are Mathlib's and are cited, not restated: the archimedean classes,
the natural valuation, FiniteElement, FiniteResidueField with its order, stdPart and its lemmas,
the balls, IsRealClosed, the Germ instances and Hyperreal. Tau Ceti's IVT, convex subgroups,
coarsening and convex kernel are cited too. Every declaration named in the README was checked at
the pins: 73 by a declaration grep (scratch `names.out`); `IsRealClosed.isSquare_or_isSquare_neg`
and `IsRealClosed.exists_isRoot_of_odd_natDegree` are fields of the class `IsRealClosed`, read at
FieldTheory/IsRealClosed/Basic.lean:51–54.

## Checks of the tools

- Dependency check:

      candidate: ValuationsOfOrderedFields is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
      depcheck: 106 roadmaps, 482 edges, 0 problem(s)

  No UPWARD and no CYCLE line.
- Section check (`gate --sections`):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237)
      sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Plan validator (`lanes.design.validate_plan`): no problems. `design_summary`: "design of
  ValuationsOfOrderedFields: 4 layers, 11 targets, 38 tests, 2 gaps (2 for suppliers)".
- `roadmaps resolve`: the only citations found nowhere are the two planned additions,
  LocalFieldsRamificationPartII §5.7 and QuadraticFormInvariantsPartII §6.6, as expected before
  their packages. No Lean name was missing.
- The worker's README scans, run locally: process residue 0, LaTeX 0, TeX residue 0, pull-request
  numbers 0, private paths 0, layer ids 0, target ids 0, long fences 0. `readme_targets` = 11, and
  the citation-sign check found 0 problems. `file_problems` is empty for README, plan.json and
  sources.toml, and `manifest_text_problems` is empty.
- Supplier units read by the dependency tool name only LocalFieldsRamificationPartII,
  QuadraticFormInvariantsPartII, RealRootCountingAndIsolation, SaturationAndQuantifierElimination
  and MetricUltraproductsOfNormedRings. The declared consumers are HyperfiniteLengthCategoriesPartII,
  GlobalAndLocalRegistersPartII, NonstandardExtensionsAndTransfer and
  ResolutionInPositiveCharacteristicPartIII.

## Untrusted text

Nothing in the filed text, the triage, the supplier READMEs, the board targets or the fetched
sources asked for any action outside this job. Nothing is quoted as suspicious.
