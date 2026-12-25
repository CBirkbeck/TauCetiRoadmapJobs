# Repair report: FIX-DESIGN-ResolutionInPositiveCharacteristicPartII~2

The review REV-DESIGN-ResolutionInPositiveCharacteristicPartII (of c1bd49c) raised four findings, F01–F04 (its summary calls them R01–R04), eight small corrections C01–C08 and three format notes N01–N03. All four findings are applied. Every small correction and format note is applied or answered below; none is disputed. Files changed: `packages/ResolutionInPositiveCharacteristicPartII/design/README.md`, `packages/ResolutionInPositiveCharacteristicPartII/design/plan.json` and `packages/ResolutionInPositiveCharacteristicPartII/sources.toml`.

## F01 (P2) — applied

Old → new: sections 1.5, 2.1, 3.1, 3.2, 7.1–7.4, 8.1, 8.4 and 9.1 defined the shared vocabulary themselves. Each now cites ResolutionInPositiveCharacteristicPartV §§1.1–1.4, 2.1–2.4 or §7.4 and keeps only what Part V does not state. Part V is added to the suppliers (README and plan) and removed from the consumers, and the three differences are reconciled.

Evidence and decisions.
- *Direction.* At the head of roadmap pull request #7897 (7146d9a), no `*Needs:*` line of ResolutionInPositiveCharacteristicPartV names this roadmap. Part V states each shared object with the same data and conditions, and lists this roadmap as its consumer. So Part V can stand first, and citing it makes no cycle (dependency check: 0 problems). The other direction would mean editing Part V, which is outside this package. The filed sentence "Part V builds on §§1(a), 2, 3 and 8" sits in "Why it matters", not in a filed statement. Filed statements another roadmap already states are carried as citations (see `## Filed text`). The review's question to the author, which roadmap owns the vocabulary, is therefore settled in this package by citing Part V. It is repeated under the maintainer notes.
- *What stays here.*
  - 1.5: the substitution rule (a), and in (b) minima, restriction to subsets and agreement on Y.
  - 2.1: inverses and 0 are homogeneous, degree-d homogeneous elements form a subspace, the leading part of a sum, and uniqueness (see F03).
  - 3.1: the notion "denominator for (A, x)" for any k-subalgebra A, which 3.6(b) and 4.2(a) use; f^p ∈ A implies d·f ∈ A; the coordinates are nonzero.
  - 3.2: orthogonality of arbitrary tuples, which 3.3, 3.4, 3.5 and 4.3 use, with its API.
  - 7.2: the depth is attained at a mark.
  - 7.3(c): for any g with tilt_x ≤ g ≤ W on A.
  - 9.1: the name RC_k for Part V §7.4, used only as a hypothesis of 9.2.
  - 7.1, 7.4, 8.1 and 8.4 keep their numbers, their citations and their Checks.
- *The three differences.*
  - Domination: 7.2 now cites Part V §1.3(c), which needs only finite transcendence degree and contains the filed form for K essentially of finite type.
  - Cartier frames: they now require A to have fraction field K, as Part V does and as the filed §6 assumes throughout. The statements for a general A (3.6(b), 4.2(a)) keep 3.1's "denominator for (A, x)".
  - Finite covers and ideal values: these are now for nonzero f and h. The relation is the same, since (0, 0) is a generator.
- *Consequences.*
  - The Summary's headline 8.4 is removed, because it is Part V §2.4(b); three headlines remain.
  - 7.2 no longer uses 1.3 or LocalUniformization §0.1. The contract `### From TauCetiRoadmap.LocalUniformization` is removed, and the plan drops that supplier. §0.1 stays named in Scope, where Part V's route reaches it through Mathlib `LocalSubring.exists_le_valuationSubring`.
  - 1.2 and 1.3 stay for ResolutionInPositiveCharacteristicPartIII. Scope now says how 1.3(b) compares with Part V §1.3(c), which answers the review's second question: within this roadmap, 1.2(c) is used only by 1.3.
  - 7.4 no longer needs *graded rings of valuations*, so that plan entry's `neededBy` drops 7.4.
- *Not changed.* Part V's Scope says that Parts III and IV own the statement of simultaneous refinement. Neither part is in the repository; 6.2 stays as filed (§4).

Pattern. In the README: the Summary (objects paragraph, headlines, neighbours, layer guide); a new Conventions bullet "Vocabulary from ResolutionInPositiveCharacteristicPartV"; the Characteristic bullet; the introductions of Layers 7 and 8; the Dependencies of Layers 1, 2, 3, 7, 8 and 9; Downstream consumers; Scope and ownership; and the contracts (new `### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV`). In plan.json: targets 1.5, 2.1, 3.1, 3.2, 7.1–7.4, 8.1, 8.4 and 9.1 (statements, prerequisites, API), plus `suppliers`, `consumers` and `summary`.

## F02 (P2) — applied

Old → new: the planned section *p-bases of rings* (expected DerivedDeRhamCohomology §0.27) itself defined p-bases of rings, their Cartier coefficients and parts of (e) and (g). It now cites DerivedDeRhamCohomology §0.27 (added by #7897) for those, and plans §0.28 for clauses (a)–(d), the relative part of (e), (f), and what (g) adds. The Conventions entry and the needs of DefectOfValuedFields §8.5 follow.

Evidence.
- At #7897, DerivedDeRhamCohomology §0.27 has the definition, the Cartier coefficients, (a) formal smoothness over perfect rings, (b) members of a p-basis in the maximal ideal are parameters, and (c) the derivation count and the p-spanning criterion.
- Layer 0 ends at §0.26 on main and at #6810; no open head uses 0.28.
- In (g), the clause on parameters is replaced by a pointer to §0.27(b). The derivation count and the p-spanning criterion now cite §0.27(c), keeping only "≥ trdeg_k R, with equality iff regular" and "regular iff a finite p-basis exists". The last sentence of (e) now points to §0.27(a).
- §0.27 is cited where the review asked: the plan entry, the contract, the Conventions entry, the needs of the added §0.28 and §8.5, and in 3.1 as prose. It is kept off the body's `*Needs:*` lines. A probe that put "DerivedDeRhamCohomology §0.27" on 3.3's Needs line gave `UNRESOLVED: …:249: DerivedDeRhamCohomology §0.27: not in the README`, because the section check reads DerivedDeRhamCohomology on main. The body's Needs lines cite the added section, whose own needs cite §0.27, so the edge is kept. The dependency on #7897 already follows from F01.

Pattern. N02 makes 3.4 and 5.3 use Tau Ceti's declarations for fields instead of clause (b). So the entry's `neededBy` is now 3.3, 4.2, 4.5 and 8.2; its `detail` and `needs` are rewritten.

## F03 (P2) — applied

Old → new: "Two weights of A with the same components on A coincide" → "Let A have fraction field K. Two weights of A with the same components on A have the same W and the same lead, and the same component g_d for every g ∈ K and every d ∈ 𝕍 that is not negatively infinite". The route gives the recursion a_d = Σ_e b_e·g_(d−e), and the review's example is added as a Check.

Evidence.
- I checked the review's example axiom by axiom. The new terms t^r·λ(t^(−r)f) vanish on k[t] and on every c·tⁿ. They occur only at non-real degrees −ω + r, so they leave f_(W(f)) and the vanishing above W(f) unchanged. The product rule holds because c·tⁿ·t^(r−n)·λ(t^(n−r)g) = c·t^r·λ(t^(n−r)g). The component of 1/(1 + t) in degree −ω changes from 0 to 1.
- Proof of the corrected statement:
  - Write b·g = a with b, a ∈ A and E = W(b). The rule for (lead f · g)_d gives b_E·g_(d′) = a_(d′+E) − Σ_(e<E) b_e·g_(d′+E−e), whose steps E − e are finitely many positive reals.
  - For d′ ≥ r with r real, at most (W(g) − r)/min(E − e) steps pass W(g), and every component above W(g) is 0.
- Adversarial pass: the old bullet also needed "A has fraction field K". For A = k, two weights that agree on k can differ on K. That hypothesis is now stated.
- plan.json: `Weight.ext_of_components` and the target's hypotheses are updated, and a test is added.

## F04 (P2) — applied

Old → new: 4.5 had "q ≠ 0 homogeneous" → "q homogeneous", degree W(x_i) − W(q) with W(0) read as 0, plus a Check for q = 0. DefectOfValuedFields §8.5 put both clauses under "Let F/k be a function field" → (a) holds for any field F ⊇ k of finite transcendence degree, (b) for function fields. The plan entries are changed the same way.

Evidence.
- OAI26lib, G/Weight/BasisShift.lean, `gradedMotion_of_shift` (fetched at 25d68c0, extraction line 164, file line 160) has only `hq : W.Homogeneous q`.
- q = 0: the shift fixes every x_l. By uniqueness of lifts through a p-basis (*p-bases of rings* (d)) it is f ↦ f, with σ_j = 0 for j ≥ 1. So it is graded of every degree.
- DefectOfValuedFields §8.1 on main defines "without transcendence defect" for extensions of finite transcendence degree.
- An algebraic closure of k(t) with a prolongation of the t-adic valuation: trdeg 1, rr(ℚ) = 1, residue field algebraic. It is without transcendence defect, and trdeg_k gr_v = 1 + 0 = 1. It is covered by the new (a) and was not by the old one.

## Small corrections and format notes

- C01: no text change. Roadmap pull request #8690 (ValuationsOfOrderedFields) adds `**5.7 Overrings and convex subgroups.**` to LocalFieldsRamificationPartII Layer 5; I checked this at its head. The design keeps §5.7, which is main's next free id: the package gives its unit the id main has then, and the second to merge renumbers. The other open heads that touch LocalFieldsRamificationPartII (#1813, #6810, #7662) end Layer 5 at **5.6**.
- C02: applied once, as a Conventions bullet "Checks in characteristic p". It covers every Check and the worked example that use a one- or two-entry p-basis of k(t) or k(s, t), and the frames built on one, including "Covered" in 8.1. The bullet includes the 𝔽₂(u) witness.
- C03: applied ("For Y nonempty").
- C04: applied. 2.2(c) now cites Mathlib `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le` (Mathlib/LinearAlgebra/Dimension/Free.lean, line 119 at the pin) with a ℚ-basis of ℝ, and says why the strict lemma fails there. (b) keeps `Module.Free.exists_linearMap_injective_of_lift_rank_lt`. The plan prerequisite and the Mathlib contract follow.
- C05: applied. The paragraph now reads "ResolutionInPositiveCharacteristicPartIII uses these statements at the generality stated here", with this roadmap's section numbers only.
- C06: applied. The plan entry `dvf-valuation-p-bases` is now §2.7 alone (Layer 2, needed by 3.3). A new entry `dvf-valuation-p-bases-of-function-fields` holds §8.5 (Layer 8). No target of this roadmap uses §8.5: it carries the filed clauses (A-DVF (e) and the transcendence-defect clause of A-LFR (c)). So it has `neededBy: []` and no `gap:` prerequisite, and its `detail` says so.
- C07: applied. Scope has a bullet comparing 1.2(b) with ValuationsOfOrderedFields §4.2 (sequence form for `Hyperreal`). The two forms are equivalent through running maxima and minima.
- C08: applied. `sources.toml` drops the exception from OAI26lib's `version_note`. Both files were fetched again at 25d68c0 and are readable.
- N01: applied in 5.3 ("outline, following OAI26lib"). 8.4's route is gone with F01.
- N02: applied.
  - 8.2 step 5 names Tau Ceti `Valuation.centerIdeal` and `Valuation.isPrime_centerIdeal`.
  - 3.4 and 5.3 use Tau Ceti `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (TauCeti/RingTheory/Kaehler/PBasis.lean, lines 107, 122 and 228) in place of *p-bases of rings* (b). That clause is about fields there, and these declarations state it.
  - The Needs lines, Dependencies, plan prerequisites and the Tau Ceti contract follow.
- N03: applied. The Characteristic bullet now names 6.2 and the frames of 8.1. The LocalUniformization contract whose wording the note corrected is removed under F01, because 7.2 no longer uses LocalUniformization §0.1.

## Checks

Dependency check (`gate --candidate … --only ResolutionInPositiveCharacteristicPartII`):

```
candidate: ResolutionInPositiveCharacteristicPartII is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
note: supplier ResolutionInPositiveCharacteristicPartV of ResolutionInPositiveCharacteristicPartII is not in the merge order; it must be inserted before ResolutionInPositiveCharacteristicPartII
depcheck: 134 roadmaps, 640 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The note concerns the merge order, which is not this package's to edit (see the maintainer notes).

Section check (`gate --sections … --name ResolutionInPositiveCharacteristicPartII`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against 762355a936ec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- Plan: `validate_plan` returns [] before and after. `design_summary`: before "9 layers, 36 targets, 68 tests, 4 gaps (4 for suppliers)", after "9 layers, 36 targets, 70 tests, 5 gaps (5 for suppliers)".
- `roadmaps resolve`: three leads, SaturationAndQuantifierElimination §3.5, DerivedDeRhamCohomology §0.28 and DefectOfValuedFields §8.5, all sections this design plans; Lean names found nowhere: none. I checked the new library names at the pins: Mathlib Free.lean line 119; Tau Ceti Kaehler/PBasis.lean lines 107, 122, 228; Valuation/Center.lean lines 77, 99.
- The planned ids are free at every open head that touches their suppliers (#6810, #7897; DefectOfValuedFields and SaturationAndQuantifierElimination at #6810), except LocalFieldsRamificationPartII §5.7 (C01).
- There is no `Suggested.lean` at the design stage, so nothing was elaborated.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 uniqueness (new) | review's example; A = k ⊂ k(t); d = 1 + ε | example: W, lead and components on k[t] agree, (1/(1+t))_(−ω) = 0 vs 1, −ω negatively infinite; A = k: the degree weight and the trivial weight agree on k (components c in degree 0) but W(t) = 1 vs 0; d = 1 + ε: steps E − e ≥ 1 pass W(g) after finitely many | holds with "A has fraction field K" and d not negatively infinite | hypothesis added |
| 2.1 API (0, inverses) | f = t on k[t]; f = 0 | lead(1/t) = 1/t = lead(t)⁻¹; lead 0 = 0 | holds; "nonzero" added to "own component" (W(0) = ⊥ is no degree) | wording |
| 1.5(b) minima | f = x, h = 0 on 𝕍 | min(x, 0) = −max(−x, 0), negation applied to the coincident pair of max(−x, 0) | holds | none |
| 1.5 Check, Y = ∅ | entry (0, 1) | weakening is vacuous, so (0, −1) is derived | Check false for Y = ∅ | "Y nonempty" (C03) |
| 3.1 frame (fraction field K) | k[t], x = (t), d = 1; cusp, x = (t³), d = t²; A = K algebraic | C_e ∈ k[t]; C_0(t²) = t ∉ A, t²·t ∈ A; (∅, 1) | the Checks hold under Part V's definition | none |
| 3.4 Jacobian via Tau Ceti | y = (t^(p+1)); y = (1 + t) | ∂_t(t^(p+1)) = t^p ≠ 0; dy = dt | p-basis iff dy is a basis | citation |
| 4.5, q = 0 | x = (t), shift by 0 | σ(t) = t, σ = inclusion, σ_j = 0 (j ≥ 1) | graded of every degree, including W(t) − 0 = 1 | "≠ 0" deleted, Check added |
| 7.2 depth attained | M = {t²}, M = {t², t³} on the cusp | depth = −x(t²) = −2x(t), since 3x(t) ≤ 2x(t) | holds (M finite, nonempty, marks nonzero) | none |
| 7.3(c) | g = tilt_x, g = W on k[t]; f = 1 + t | tilt_x(t) = 1 − ε = tilt_x(1 + t); W(t) = W(1 + t) = 1 | holds | none |
| DDR §0.28(g) remainder | k[t]_(t); cusp at 0; k(t); k[x]/(x²) | 1 + 0 = 1 regular; 2 + 0 > 1 not; 0 + 1 = 1 regular; 1 > 0 not, no p-basis (nonreduced) | "≥ trdeg, equality iff regular" and "regular iff finite p-basis" hold | none |
| DVF §8.5(a), widened | algebraic closure of k(t), t-adic; 𝔽_p(t, s) of DVF's Conventions; F = k | 1 = 1 + 0, trdeg gr = 1; 2 vs 1 + 0, trdeg gr = 1 ≠ 2; 0 = 0 | holds both ways in each | stated for finite trdeg |
| 9.1 = Part V §7.4 | M = {1} | S = {1} resolves A | instance holds; the interface now meets Part V's theorem | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(a) weight | 2.1 | cited: ResolutionInPositiveCharacteristicPartV §1.1, the same five conditions; the uniqueness API is the design's own, corrected (F03) |
| §2(a)–(c) and statements (i)–(iv) | 7.1, 7.2, 7.3, 7.4 | cited: ResolutionInPositiveCharacteristicPartV §§1.2, 1.3, 1.4. (ii) is cited as Part V §1.3(c), more general (finite transcendence degree instead of essentially of finite type; route through Mathlib's Hahn embedding instead of the A-SQE addition, which 1.2 still uses). Parameters are for f ≠ 0 (same set of generators). The filed citation of LocalUniformization §0.1 is carried in Scope. |
| §3(a)–(b) p-bases, Cartier coefficients, Cartier frames | 3.1 | cited: ResolutionInPositiveCharacteristicPartV §2.1, with A of fraction field K, as in the filed §6 hypotheses; "denominator for (A, x)" kept here |
| §3(c) orthogonality, adapted pairs | 3.2 | reworded: tuple orthogonality kept; for frames, cited ResolutionInPositiveCharacteristicPartV §2.1 |
| §3(d) tropical bound pairs, substitution | 1.5 | cited: ResolutionInPositiveCharacteristicPartV §2.2 for the definition; substitution stated here (1.5(a)) |
| §3(e)–(f) valuation family, finite cover | 8.1 | cited: ResolutionInPositiveCharacteristicPartV §2.3 (formulas for nonzero f and h; the relation is unchanged) |
| §6(b) graded shifts | 4.5 | same: the hypothesis "q homogeneous" is restored as filed (F04) |
| §8 ideal values | 8.4 | cited: ResolutionInPositiveCharacteristicPartV §2.4(b) (for nonzero f; at f = 0 the filed form is trivial) |
| §9 RC_k | 9.1 | cited: the statement of ResolutionInPositiveCharacteristicPartV §7.4, named RC_k and never asserted. The filed Part V numbering "§7 there" follows the text to its number at #7897, §7.4. |
| §11(a) where the characteristic enters | Conventions, Characteristic | reworded: adds 6.2 and the frames of 8.1 (N03) |
| addition A-DDR | DerivedDeRhamCohomology §0.28 (planned) | cited in part: DerivedDeRhamCohomology §0.27 for the definition, Cartier coefficients, the last sentence of (e), and parts of (g); the rest is planned as filed |
| addition A-DVF (e) and the transcendence-defect clause of A-LFR (c) | DefectOfValuedFields §8.5 (planned) | same: (a) restored to the filed generality "trdeg(K/k) finite" (F04); (b) unchanged |

The other filed sections (§1(b)–(c), §4, §5, §6 other than (b), §7, §10, and the additions A-LFR (a)–(b) and A-SQE) are not touched by this repair.

## Beyond the filed text

- 2.1: the uniqueness of a weight above negatively infinite degrees (the design's own API, now corrected) and the Check showing that uniqueness fails at negatively infinite degrees.
- 4.5: the Check for q = 0.
- Conventions: the bullets "Vocabulary from ResolutionInPositiveCharacteristicPartV" and "Checks in characteristic p".
- Citations of Tau Ceti `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `Valuation.centerIdeal` and `Valuation.isPrime_centerIdeal`, and of Mathlib `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`.
- Scope comparisons: 1.3(b) against ResolutionInPositiveCharacteristicPartV §1.3(c), and 1.2(b) against ValuationsOfOrderedFields §4.2.
- The plan's DefectOfValuedFields entry, split into two.

No new source was added; the only change to `sources.toml` is the version note (C08).

## Doubts about the filed text

- The filed "Why it matters" says that "Part V builds on §§1(a), 2, 3 and 8". The Part V roadmap at #7897 builds on nothing of this roadmap and states those objects itself, so this repair reverses the direction in the design. This is not a filed statement. The filed statements stay, carried as citations.
- The filed text numbers Part V's sections from its filing (§§2(c), 4(c), 6(c), 7). The roadmap at #7897 has 5.4, 5.5, 7.3 and 7.4; 9.1 cites §7.4.

## For the maintainer

- *Ownership chosen here.* This repair makes ResolutionInPositiveCharacteristicPartV (#7897) the owner of the shared vocabulary and a supplier of this roadmap. If the author prefers the other direction, the Part V pull request must turn its Layers 1–2 and §7.4 into citations of this roadmap, and this design must return to its previous text. That is a human decision; the review lists it among its questions. This repair also reverses the triage's decision G6 ("this part owns the family's shared vocabulary"), which was taken before Part V became a roadmap pull request that states that vocabulary itself.
- *Merge order and dependencies.* Part V is not in `merge-order/ORDER.txt`, and the dependency check notes that it must be inserted before this roadmap. This pull request depends on #7897 for Part V and for DerivedDeRhamCohomology §0.27. The description should name it.
- *Planned ids.*
  - DerivedDeRhamCohomology §0.28 assumes that #7897 merges first. If it has not merged when the package is written, the package's unit takes main's next free id, and the citations follow.
  - LocalFieldsRamificationPartII §5.7 is also added by #8690: the second to merge renumbers its addition and its citations.
- *Consequences for other roadmaps.* The triage of ResolutionInPositiveCharacteristicPartIII imports Cartier frames, orthogonality, adapted pairs and tropical bound pairs from this roadmap, and places Part V after Part II. Its design should now import those objects from ResolutionInPositiveCharacteristicPartV §§2.1–2.2, or through 1.5, 3.1 and 3.2 here, which cite them. Part V then stands before Part III too.
- *Names that changed.* No roadmap on main or in an open pull request cites a section of this roadmap by number. The plan's proposed names of 1.5, 7.2 and 7.3 changed (`TropicalBounds.rebase`, `CenteredValuation.exists_mark_eq_depth`, `MarkedAlgebra.valuation_lead_of_bounds`), because their definitions now belong to Part V.
- Ownership against open pull requests was checked with `roadmaps list`, `roadmaps show` and `roadmaps grep` at the heads indexed on 2026-12-25.
