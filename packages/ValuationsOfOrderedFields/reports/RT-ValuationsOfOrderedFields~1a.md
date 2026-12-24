<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44779#issuecomment-8043054153 -->
Red team round 1 pass a (claude) of f59c3b6

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (ADH, OAI26lib), none shared beyond formulas and statements of a dozen words; largest share ADH, 11 of 19 source citations; contents compared with ADH: independent (Layer 1 draws on its §2.4 and §3.5, Layer 2 on §3.5 then §3.4 and §3.1, Layer 3 on §3.5, §3.3 and B.7, Layer 4 returns to §2.4: no run of its sections in order).

**Research link:** Layers 2–3 are the convex-valuation theory of ordered fields of Aschenbrenner, van den Dries and van der Hoeven (2017), §3.5, which their model theory of transseries rests on; Layer 4 is the scale calculus of the OpenAI formal library (2026) that the filed motivation's arithmetic programme uses. Rests on ADH §3.5 (read) and the README Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for property (S), growth classes and their density (OAI26lib NSA/Scale.lean, NSA/Between.lean, read; unrefereed). Other headlines: ADH, Princeton University Press 2017 (arXiv v7 read). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding; two small corrections and one format note, none blocking. Every line of
`packages/ValuationsOfOrderedFields/README.md` and `Suggested.lean`, both supplier units and their
declarations were read. Each statement was instantiated on degenerate cases (table below), every
library name was opened at the pins, every cross-roadmap citation at main or at the open head, and
every ADH and OAI26lib locator in the text of the source. No Lean was run in this pass.

Source independence: 13 passages compared with 2 sources (ADH, OAI26lib), none shared beyond formulas and statements of a dozen words; largest share ADH, 11 of 19 source citations; contents compared with ADH: independent (Layer 1 draws on its §2.4 and §3.5, Layer 2 on §3.5 then §3.4 and §3.1, Layer 3 on §3.5, §3.3 and B.7, Layer 4 returns to §2.4: no run of its sections in order).

Research link: Layers 2–3 are the convex-valuation theory of ordered fields of Aschenbrenner, van den Dries and van der Hoeven (2017), §3.5, which their model theory of transseries rests on; Layer 4 is the scale calculus of the OpenAI formal library (2026) that the filed motivation's arithmetic programme uses. Rests on ADH §3.5 (read) and the README Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for property (S), growth classes and their density (OAI26lib NSA/Scale.lean, NSA/Between.lean, read; unrefereed). Other headlines: ADH, Princeton University Press 2017 (arXiv v7 read). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

## Small corrections

## C01 — The `*Needs:*` lines of 2.2 and 3.3 name a whole layer of the supplier where one section is used

The proof route of 2.2 rests on LocalFieldsRamificationPartII §5.7 and that of 3.3 on
QuadraticFormInvariantsPartII §6.6 (the two sections this package adds), and the layers'
Dependencies paragraphs (README lines 448–449 and 669) say so by id. The `*Needs:*` lines
themselves (line 346, "LocalFieldsRamificationPartII §5.1 and LocalFieldsRamificationPartII Layer 5";
lines 603–604, "QuadraticFormInvariantsPartII §6.1 and QuadraticFormInvariantsPartII Layer 6") do not,
so a reader of the line that is meant to list the inputs cannot tell which unit of the layer is
used, and a citation that has no id cannot follow the unit if main takes the id first. The edge to
the supplier is right and nothing stated is false. Once the two units stand in their suppliers,
the lines would read "LocalFieldsRamificationPartII §§5.1 and 5.7" and
"QuadraticFormInvariantsPartII §§6.1 and 6.6", as the Dependencies paragraphs already do.

## C02 — `exists_growthLT_between` carries a hypothesis that follows from the other

In `Suggested.lean` (line 145) the theorem assumes both `hgh : GrowthLE g h` and
`hhg : ¬ GrowthLE h g`. The preorder is total: for any g, h either max(2, |g|) ≤ max(2, |h|)¹ or
max(2, |h|) ≤ max(2, |g|)¹, by linearity of the order, so `¬ GrowthLE h g` already gives
`GrowthLE g h` (with n = 1). The statement is true as typed and equals README 4.2(c); the first
hypothesis asks a user for a proof nobody needs. It could be dropped, or kept if the pair is
meant to spell out "[g] < [h]" literally.

## Format notes

## N01 — Scope and ownership cites other roadmaps' sections by a bare sign after the name

In the list "Stated by other roadmaps and cited" (lines 838–858) the sections stand in
parentheses after the roadmap's name: "RealRootCountingAndIsolation (§1.1)",
"LocalFieldsRamificationPartII (§5.1) … the same roadmap (§5.7)", "(§3.6)", "(§5.3)". This roadmap
has a section 1.1 of its own. The `*Needs:*` lines and Dependencies paragraphs use the full form
(`RealRootCountingAndIsolation §1.1`); the same form here would leave no id to be read as this
roadmap's own.

## Tables of the pass

### Declarations of `Suggested.lean` and of the supplier units

All nine declarations carry their binders in their own signature (no `variable`); the elaborated
types recorded for the file agree with the README statements named.

| declaration | context | README | instances tried, values on each side | result |
|---|---|---|---|---|
| `exists_orderIso_convexSubgroup_convexSubring` | ordered field K | 2.2(a)–(b) | Δ = ⊥: v(x) ≤ 1 in the multiplicative form is mk x ≥ 0, the finite elements. Δ = ⊤: every x ≠ 0 has v(x) ≤ v(x), and v(0) = 0 ≤ δ, so K. K = ℝ: unit group trivial, one subgroup, one convex subring. ℝ(t, w): three convex subgroups {0} ⊂ {0}×ℤ ⊂ ℤ², three rings O_fin ⊂ P_t ⊂ K. The membership clause determines e. | true as typed, same as README |
| `ordConnected_of_henselianLocalRing` | ordered field K, O henselian | 3.2(d) | O = K: m = 0, convex. ℤ_(p) ⊆ ℚ: not convex (p ≥ 1 in m) and not henselian (X² + X + p would need 1 − 4p > 0). Residue characteristic 2 is harmless: the residue roots 0 and −1 of X² + X have derivative ±1. | true |
| `tfae_ordConnected_henselian_isSemireal_isRealClosed` | ordered real closed K | 3.2(a) | O = K: all four true. Real algebraic numbers with O over ℤ_(p): not convex, residue characteristic p so −1 is a sum of squares, all four false. O_fin of the real closure of ℚ(t): residue field the real algebraic numbers, all four true. | true |
| `maximal_subfield_isFieldOfRepresentatives` | ordered real closed K, A convex, C maximal | 3.3(b) | A = K: C = K, `nonunits` = {0}, all six clauses hold trivially. Monotone clause: if c > c′ then c − c′ is a positive unit and (y − c′) − (x − c) = (y − x) + (c − c′) ≥ c − c′ lies in m, against convexity of m. `∃! c ∈ C, …` elaborates to ∃! c, c ∈ C ∧ …. | true |
| `isRealClosed_germ` | any ultrafilter, K₀ real closed, no order | 3.4 | Principal U: the germs are K₀. ℚ along a nonprincipal U: semireal but no √2, so the hypothesis is needed. | true |
| `HasPropertyS` | def, `[Field K] [LinearOrder K]` | 4.2 | ℝ with p_n = X − n: hypothesis holds (x = N + 1), conclusion fails. Real body. | as README |
| `hasPropertyS_germ` | U with n : I → ℕ tending to ∞ | 4.2(b) | Principal U at i₀: n(i₀) ≥ N for all N is impossible, so `hU` fails and the false instance ℝ is excluded. | true |
| `GrowthLE` | def | 4.1 | `max 2 |h| ^ n` is (max 2 |h|) ^ n (application binds tighter than `^`). g = h = 0: 2 ≤ 2¹. g = 3/2, h = 1/2: 2 ≤ 2¹ both ways. t ⪯ 2 in ℝ(t): t ≤ 2ⁿ never. | as README |
| `exists_growthLT_between` | ordered K with (S) | 4.2(c) | t = s_g^(N+1) solves the first N of X − s_gⁿ > 0 and s_h − Xⁿ > 0; a common solution has t > s_g ≥ 2, s_t = t. ℝ(t) has [2] < [t] with nothing between and fails (S). | true (C02) |
| `…LocalFieldsRamificationPartII.exists_orderIso_convexSubgroup_overring` | supplier unit 5.7 | unit text | V = K: one subgroup, one overring. ℤ_(p) ⊆ ℚ: {1} ↦ ℤ_(p), whole group ↦ ℚ. The even powers of |p| give ℚ as well, so convexity is needed for injectivity. Convex Δ and 1 < |x| ≤ δ give |x| ∈ Δ, so S_Δ is the ring of the coarsening. | true |
| `…QuadraticFormInvariantsPartII.bijective_residue_iff_maximal` | supplier unit 6.6 | unit text | O = K of characteristic 0: C = K both sides. ℚ((t)): only ℚ, bijective and maximal. ℚ[x] localised at x² − 2: ℚ maximal, not onto ℚ(√2), O not henselian. 𝔽_p(s)[[t]]: a maximal field containing s^p + t has no element of residue s, since y^p = s^p + t has no solution among series in t^p. | true; both hypotheses needed |

### README statements

| statement | instances tried, values computed | result | change |
|---|---|---|---|
| Conventions, order of v | ℝ(t): |1| ≤ 1·t so mk t ≤ mk 1; t ≤ n never, so v(t) < 0; ADH orders classes by |a| ≤ n|b| and reverses (ADH line 4629) | agrees with `ArchimedeanClass.mk_le_mk` | none |
| 1.1(a)–(c) | ℝ: Γ = {0}. ℚ(t): Γ = ℤ·v(t), t not a square. (c): t ∉ O_fin, so 1 ≤ t in `ValueGroup` (1/t ∈ O_fin) while v(t) < 0 | true; order reverses | none |
| 1.2(a)–(b) | ℝ(t): st(t)·st(1/t) = 0·0, st(1) = 1. ℚ(t): k_fin = ℚ, st not onto ℝ | true on O_fin only, as stated | none |
| 2.1(a)–(e) | ℤ ⊆ ℚ: [0, 1] ⊄ ℤ, not convex. O = K in (b): m = 0, all six hold. ℤ_(p): π(0) ≤ π(1) ≤ π(p) = 0 forces 1 = 0 in 𝔽_p. A = K in (d): the one order is that of K | true | none |
| 2.2(a)–(d) | Δ = 0: k_Δ = k_fin, natural value group 0. Δ = Γ: k_Δ = K. ℝ(t, w), Δ = {0}×ℤ: k_Δ = ℝ(t̄), value group ℤ. 2ℤ·v(t) in ℝ(t): formula gives K, v(K^×) = Γ | true; convexity needed | none |
| 2.3(a)–(d) | g = 0: s = 2, P = O_fin. R = 0: O(0) = o(0) = {0}, not a ring, v(0) = ⊤ ≠ 0. y = 0 in (d): x ≼ 0 iff x = 0; x ≺ 0 never. x = 0, y ≠ 0: 0 ≺ y and 0 ∈ m_g. Finite g: closed balls O(2^(−n)) = O_fin, open balls give m_fin | true | none |
| 3.1 | O = K: trivial group. Real algebraic numbers over ℤ_(p): value group ℚ | true | none |
| 3.2(b) | f(a ± eδ): f(a) ± 2|f(a)| ∓ at most |f(a)|/2, signs + and −; Check: b − a = t/(b + a) < t/(2√2) < t/√2 | true, bound strict when f(a) ≠ 0 | none |
| 3.2(d) | ℚ(s) with s − √2 infinitesimal: X² − 2 has a simple residue root, no root. ℚ, O = ℚ. ℝ(x), O = ℝ[x]_(x): k = ℝ, x ≥ 1 in m | the three failures hold | none |
| 3.3(a)–(e) | ℚ(s) ↪ ℝ((t)): valuation is (s² − 2)-adic, residue field ℚ(√2), ℚ algebraically closed in ℚ(s). Real closure of ℝ(t): ℚ(r + t) ⊆ O_fin, C′ ≠ ℝ. ℚ((t)): only subfield of ℚ[[t]] is ℚ | true | none |
| 3.4 | as `isRealClosed_germ` | true | none |
| 4.1(a)–(b) | Archimedean K: one class. ℝ(t): two. ℝ(t, w): three, matching ⊤, mk(0, 1), mk(1, 0). Surjectivity in (b): γ ≠ 0, v(y) = −|γ| < 0 forces |y| ≥ 2 | true | none |
| 4.1(c) | Scale.lean: setoid "x ≼_y 1 and y ≼_x 1", `BelowHorizon`, `v` = 2 at ⊥ else max 2 |out|, `G ≤ H` iff `G.v ≼[H.v] 1` (OAI26lib NSA/Scale.lean lines 27–28, 49, 73–75, 113) | as described | none |
| 4.2(a)–(c) | Interleaved X − a_n, b_n − X solved by (a_N + b_N)/2. Hyperreals: k·log₂ n < ⌈log₂ n⌉·log₂ n and k·⌈log₂ n⌉·log₂ n < n for large n | true | none |

### Dependency check

    depcheck: 119 roadmaps, 536 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. NonstandardExtensionsAndTransfer, later in the merge order, is
named only as a consumer and in comparisons.

### Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against ffc5f9e23e96 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | yes, main | yes: composite V ∘ R, its residue field, exact sequence with convex kernel | |
| 2.2 | LocalFieldsRamificationPartII Layer 5 | yes, main; what is used is the unit 5.7 this package adds at its end (last unit on main is the bold label 5.6; no 5.7 on main or at an open head) | yes, in the unit: overrings ↔ convex subgroups with inverse and maximal ideal | C01 |
| 3.2 | RealRootCountingAndIsolation §1.1 | yes, main | yes: real closed ⇔ intermediate value property; the unique order | |
| 3.3 | RealRootCountingAndIsolation §1.1 | yes, main | yes | |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | yes, main | yes: section of the residue map, coefficient field, algebraically closed in K | |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 | yes, main; what is used is the unit 6.6 this package adds after `### 6.5` (no 6.6 on main or at an open head) | yes, in the unit: maximal ⇔ coefficient field | C01 |
| 4.2 | SaturationAndQuantifierElimination §0.1 | yes, main | yes: finitely satisfiable partial types over fewer than κ parameters are realised, κ ≥ ℵ₀ | |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | yes, open head, earlier in the merge order | yes: diagonal choice for a filter with n → ∞ | |
| unit 5.7 | LocalFieldsRamificationPartII §5.1 | yes, main | yes: the convex kernel | supplier's own |
| unit 6.6 | QuadraticFormInvariantsPartII 6.1 | yes, main | yes: coefficient fields | supplier's own |

## Verified sound

- Declarations read: 9 of `Suggested.lean` and 2 of the supplier units. Padding probe: none of the
  seven theorems follows by one tactic or one library lemma; the two definitions are needed to
  state 4.2(b) and 4.2(c). Headlines of the Summary (the equivalence of 3.2(a) with 3.2(d), fields
  of representatives 3.3(b), density 4.2(c) with ultrapowers 4.2(b) and 3.4, the correspondence
  2.2) are all stated; none is forced through a stand-in. 3.3(b)'s order clause is stated through
  the retraction because `IsLocalRing.ResidueField` of a valuation subring has no order at the pin.
- Targets read: 35 lettered statements in 11 sections, and both supplier units.
- Checks and examples tested: 40 Checks and 6 examples of the README, 7 Checks of the units; none
  false, none vacuous.
- Library names opened at the pins: all names of the `*Needs:*` lines and supplier contracts
  (Mathlib `ArchimedeanClass.*` in Algebra/Order/Archimedean/Class.lean,
  Algebra/Order/Ring/Archimedean.lean, Algebra/Order/Ring/StandardPart.lean and
  Algebra/Order/Module/Archimedean.lean; `IsRealClosed.*`; `Filter.Germ.*`; `HenselianLocalRing`;
  `ValuationSubring.*`; Tau Ceti `Polynomial.exists_root_Ioo`, `TauCeti.ConvexSubgroup.*`,
  `Valuation.coarsenByUnits`, `ValuationSubring.convexKerMapOfLE`,
  `FirstOrder.Language.IsSaturated`). `FiniteElement` is defined as the type of
  `(addValuation K).toValuation.valuationSubring`, `stdPart` is 0 off the finite elements, and
  Mathlib's FieldTheory/IsRealClosed/Basic.lean lists the hyperreals as not done: as the README says.
- Duplication by object: neither pinned library has the overring–convex-subgroup isomorphism, the
  maximal-subfield characterisation, convex valuation rings other than the finite elements, or
  real closedness of germs. No roadmap on main or at an open head states them;
  GaloisCharacterizationOfPadicallyClosedFields uses "henselian valuation rings are convex" inside
  a route only. No declaration shares a fully qualified name with a roadmap I read.
- Sibling citations checked: 14 (the eight of the table; SaturationAndQuantifierElimination §0.4;
  MetricUltraproductsOfNormedRings Conventions, §3.6 and §5.3; NonstandardExtensionsAndTransfer
  §0.13 and §4.7(c); also AxKochenErshov Layer 4, the Conventions of
  UniformQuantifierEliminationForRealClosedFields and Layer 1 of Completed/RealAlgebraicGeometry).
- Locators verified: 15 of ADH (§2.4 pp. 83–85 at ADH lines 4610–4720; Lemmas 3.1.4, 3.1.5 p. 98
  at ADH lines 5296, 5301; Proposition 3.3.8, Lemma 3.3.9 p. 117, proof p. 118 at ADH lines 6494,
  6497, 6509; §3.4 p. 134 at ADH lines 7421–7440; Theorem 3.5.4, Proposition 3.5.7 p. 147; Lemmas
  3.5.10, 3.5.11 p. 148; remarks, Example and Lemma 3.5.14 p. 149; Theorem 3.5.16, Corollary 3.5.17
  p. 150; Theorem B.7.7 p. 646) and the 7 files of OAI26lib (NSA/Coefficient.lean from the cache;
  the other six fetched from the authors' repository at the recorded commit). Each supports what
  it is cited for.
- Supplier units: each stands at the end of its layer in the form of the layer's last unit with
  the next free id, is stated at the supplier's generality (any valuation subring; any henselian
  valuation ring of residue characteristic zero), cites ADH only at locators the README's
  References give, carries its route, and has no record line and no gap wording.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number or machine path in
  the README, the Lean file or the units; the pull request changes only the package folder.
- Fidelity to the filed text: §§1–10 are carried in 1.1–4.2; §6(a) as the citation of
  RealRootCountingAndIsolation §1.1; the citations of MetricUltraproductsOfNormedRings follow that
  text to its §3.6, its Conventions with §5.1, and its §5.3; the addition of §8 to
  QuadraticFormInvariantsPartII is the unit 6.6.

Filed text: 10 sections compared; departures: none

## Not verifiable

- Elaboration of `Suggested.lean` and of the two supplier declarations appended to their
  suppliers' files: this pass runs no Lean. I compared the recorded elaborated types with the
  README and read the imports.
- The Princeton edition of ADH: page numbers are those of arXiv v7, as the README says; the
  series and volume were not read on a publisher's page.
- ResolutionInPositiveCharacteristicPartIII, HyperfiniteLengthCategoriesPartII and
  GlobalAndLocalRegistersPartII exist on the board as filed texts only, so the sentences about
  them (the comparison in 2.3, Downstream consumers) were checked against those filed texts, not
  against a roadmap.

## Source issues

- none

## For the human reviewers

- **Licence.** README 2.3 defines the four comparison relations and s_g with the same mathematical
  content as OAI26lib Trop/Defs.lean (lines 25–41) and Trop/Basic.lean (line 18); no Lean line or
  declaration name is taken over. I did not read that repository's LICENSE file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f59c3b6aa60f41c70e2d475783823c63fd8e09c1", "job": "RT-ValuationsOfOrderedFields~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
