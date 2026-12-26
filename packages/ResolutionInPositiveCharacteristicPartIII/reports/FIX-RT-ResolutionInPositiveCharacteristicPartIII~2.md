# FIX-RT-ResolutionInPositiveCharacteristicPartIII~2

Repair of red-team round 2 (passes a and b) of `packages/ResolutionInPositiveCharacteristicPartIII`. Both passes accept and raise no finding. Pass a has three small corrections and two format notes, and pass b has three small corrections and one format note. Three pairs overlap, so each pair is settled once below. Every item is applied, except the shared-id remark: no edit of this package can settle it.

## RT-ResolutionInPositiveCharacteristicPartIII~2a/C01, RT-ResolutionInPositiveCharacteristicPartIII~2b/C01 (small correction) — not actionable in this package: two adders of one id; a unit must carry the next free id of its supplier on main (0.27, 5.7), and the second to merge renumbers its addition and its citations

No edit. On main, DerivedDeRhamCohomology Layer 0 ends at 0.26 and LocalFieldsRamificationPartII Layer 5 at 5.6, and the worker's check refuses any other id. The *Needs:* lines cite the units by layer and title, so they survive a renumbering. The port renumbers the prose ids and the unit docstrings.

## RT-ResolutionInPositiveCharacteristicPartIII~2a/C02 (small correction) — applied

5.4: the *Needs:* line `§§1.5, …` becomes `§§1.1, 1.5, …`, and its Dependencies sentence changes the same way (route step 2 uses 1.1(c)). 1.3: the Check *The trivial ring* now says that only it uses 1.2, and the Layer 1 Dependencies paragraph says so too. A scan of every section found no other omission.

## RT-ResolutionInPositiveCharacteristicPartIII~2a/C03, RT-ResolutionInPositiveCharacteristicPartIII~2b/C02 (small correction) — applied

Conventions, *Assumed*: the prime-characteristic list now reads "2.1, 2.2 (its definitions and (ii)), 2.4, 3.3 and 5.2, with p = char k in 2.2 and 5.2". The same pattern held for 4.1, which is now 4.1(o)–(ii). The definition of capped motions joins the sections that assume nothing, since `CappedMotion` has no characteristic hypothesis.

## RT-ResolutionInPositiveCharacteristicPartIII~2b/C03 (small correction) — applied

1.1, Check *Coarsening*: "the localisation of k(t)[s] at s" becomes "k(t)[s]_(s), the localisation of k(t)[s] at the prime ideal (s)". This is the ring of −ord_s on k(t)(s). Inverting s instead would put 1/s, of value +1, in the ring. No other "localisation" phrase in the package is ambiguous.

## RT-ResolutionInPositiveCharacteristicPartIII~2a/N01, RT-ResolutionInPositiveCharacteristicPartIII~2b/N01 (format note) — applied

Layer 3 Dependencies: "3.6 needs 1.2 and that section" becomes "3.6 needs 1.2 and LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations)". This is how the *Needs:* line of 3.6 writes it. No other *Needs:* line or Dependencies paragraph names a supplier by a pronoun.

## RT-ResolutionInPositiveCharacteristicPartIII~2a/N02 (format note) — applied

4.2 gets a new last Check, *Step 5 of (a) uses the hypothesis on R*. At R = ε, β(ε²) = 0 ≠ ε² and β₀(ε²) = 0 (1.4(b)). The hypothesis excludes v(s) = −ε, v(t) = −ε² on k(s, t). For that v, β₀∘v has values in ℤ·ε, so β₀ is not injective on ℤ·ε + ℤ·ε².

## Evidence for the items above

- **Shared ids (C01).** At the pinned main (d16eb71), `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` has its last Layer 0 heading at `### 0.26`, and `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md` has its last Layer 5 label at `**5.6 Tame fields and composition.**`. Three open heads add their own sections under the same ids:
  - ResolutionInPositiveCharacteristicPartV's head (7146d9a) adds `### 0.27 p-bases of local rings and regularity over a perfect field`;
  - ResolutionInPositiveCharacteristicPartVII's head adds `### 0.27 Intersections and the Frobenius chain of a p-independent family`;
  - ValuationsOfOrderedFields' head adds `**5.7 Overrings and convex subgroups.**`.

  The brief gives a unit the next free id of the supplier on main and says that the worker's check refuses another. The overlap report gives the same remark for both ids: "the second to merge renumbers its addition and its citations".
- **5.4 and 1.1 (C02).** Route step 2 of 5.4 says that a test u ≥ v_x on A with u = v_x on L is trivial on k by 1.1(c). That is a step of the route, so §1.1 belongs on the *Needs:* line. 1.1 needs Mathlib only, so this adds no cycle. In 1.3, 1.2(c) appears only in the last Check. Route steps 1–3 cite 1.1 and ResolutionInPositiveCharacteristicPartV §1.3 alone. So 1.3's *Needs:* line stays, as the brief asks (a *Needs:* line lists what the statement and the route need), and the Check and the Dependencies paragraph say what the Check uses. I scanned every section (scratch script: in-roadmap ids in the text minus ids on the *Needs:* line, with supplier `§` runs removed). Besides these two places, it found only forward mentions: "as in 1.6" in 1.3 and "as in 5.2" in 2.2. These are remarks, not needs. A second scan found that every roadmap named in a section but missing from its *Needs:* line is marked as a comparison or a consumer.
- **The characteristic list (C03).** 2.2 opens with "Let k be a field with p = `ringChar k` prime". Its definitions use the Cartier coefficients of 2.1, and its clause (ii) (a·d·C_e(f) ∈ A) needs no perfectness. The filed §5(b) says "Let p = char k" for the same definitions. In `Suggested.lean`, `CappedMotion` (line 289) has the binders `{k K} [Field k] [Field K] [Algebra k K] (A) (M)` and no characteristic, and the 4.1 definition has none in the README either. Clauses (o)–(ii) are stated under "for k perfect of characteristic p > 0".
- **The coarsening (C03 of pass b).** Take v(s) = (−1, 0) and v(t) = (0, −1), lexicographic. The projection u is −ord_s on k(t)(s), and k(t)^× has value 0. Then u(1/t) = 0 ≤ 0, while v(1/t) = (0, 1) > 0, and u(1/s) = 1 > 0. So O_u = k(t)[s]_(s), which does not contain 1/s.

## Checks

Elaboration of `Suggested.lean` (`lake env lean`, from the content checkout, 8 s). There are no errors, only the four `declaration uses 'sorry'` warnings, at lines 100, 168, 369 and 456 (the four headlines). `Suggested.lean` is unchanged in this round.

`#check @name` for all 31 declarations: I elaborated them once in a scratch copy of the file. After whitespace normalisation, the output equals the elaborated types recorded in the worker's `signatures.md`. No binder was lost or added.

Dependency check, on the edited README:

```
depcheck: 140 roadmaps, 683 edges, 0 problem(s)
```

The roadmap and edge counts varied between runs on this worker (139/690 to 142/713) for the edited README and for a copy of the README before this round alike, while the board checkout changed underneath. The last two runs, one on each, both gave `142 roadmaps, 713 edges, 0 problem(s)`. No run gave an UPWARD, CYCLE or `moved:` line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against d16eb7115d11 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Worker checks, run locally:

- `depgraph.sign_problems` on the changed *Needs:* line and Dependencies paragraphs: 0, both against the README before this round and in total;
- `additions.package_problems`: 0;
- the scan of *Needs:* lines against the routes, run again: only the 1.3 Check (now explained in the Check and in the Dependencies paragraph) and the two forward remarks remain.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, *Assumed* | 2.2 definitions; 2.2(ii); `CartierFrame` binders; `CappedMotion` binders; 4.1(o) | C_e needs char p, so frames and denominators need it; (ii) is a·(d·C_e(f)) ∈ A with no perfectness; `[Fact p.Prime] [ExpChar K p]` on frames; no characteristic on capped motions; (o) is 1.5(a) | list now complete and exact | 2.2 added, 4.1 split |
| 1.1 Check, coarsening | v(s) = (−1, 0), v(t) = (0, −1); u = first coordinate | u(1/t) = 0, v(1/t) = (0, 1) > 0; u(1/s) = 1 > 0, so 1/s ∉ O_u = k(t)[s]_(s); k(t)[s, s⁻¹] ∋ 1/s | the ring is the local ring at (s) | wording |
| 1.3 Check, trivial ring | O = K, v = 0 on K^× | gr_v K = K in degree 0, trdeg 0 + trdeg_k K = n: Abhyankar by 1.2(c); route steps 1–3 cite 1.1 and ResolutionInPositiveCharacteristicPartV §1.3 only | true; 1.2 used by the Check alone | sentence added |
| 5.4 route step 2 | c ∈ k^×, u ≥ v_x on A ⊇ k, v_x trivial on k | 0 = v_x(c) ≤ u(c) and 0 = v_x(c⁻¹) ≤ u(c⁻¹) = −u(c), so u(c) = 0 | true; uses 1.1(c) | §1.1 on *Needs:* |
| 4.2 new Check | R = ε, any C, C₀; v(s) = −ε, v(t) = −ε² | β₀(−ε) = 0 + st(−ε/ε)·ε = −ε; m·ε² < ε for all m, so ε² ∈ o(ε) and β₀(−ε²) = 0 = β(−ε²) ≠ −ε²; v′(s) = −ε, v′(t) = 0; ker β₀ on ℤε + ℤε² is ℤε² | true; hypothesis on R is what step 5 uses | Check added |
| 4.2 new Check against the Check before it | value group ℤ·1, C ∋ 1, C₀ ∋ 1 + ε² | β₀(m) = m·(1 + ε²), injective on ℤ·1 | consistent: there the hypothesis holds | none |
| Layer 3 Dependencies, 3.6 | *Needs:* line of 3.6 | same supplier, layer and title | agrees | wording |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | head of its open pull request, 7146d9a (`### 2.1 Cartier frames`, `### 2.2 Common-maximum formulas`) | yes: frames, orthogonality and adapted pairs; tropical bound pairs and common-maximum formulas | citation unchanged; the line gained §1.1 |
| 3.6 (Layer 3 Dependencies) | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations) | the unit 5.7 of this package, after `**5.6**` on main | yes: clause (a), the graded map of symbols | the sentence now names it, as the *Needs:* line does |
| 1.3 (Layer 1 Dependencies) | ResolutionInPositiveCharacteristicPartV §1.3 | same head (`### 1.3 Centred valuations and domination`) | yes: clause (c), domination | citation unchanged |

## Notes for the maintainer

- **Shared supplier ids.** These are as in round 1, now with a third adder: ResolutionInPositiveCharacteristicPartVII's head also adds a DerivedDeRhamCohomology §0.27. ResolutionInPositiveCharacteristicPartV is a supplier of this roadmap and merges first, so this roadmap's DerivedDeRhamCohomology unit will be renumbered at the port. The port must then update the id in the Conventions, 2.4, 3.2, 4.1, Scope, the contracts and the unit's Lean docstrings ("README 0.27(a)–(c)"). The *Needs:* lines cite by layer and title and need no change.
- No name that other roadmaps cite changed. No section, layer or Lean declaration was renamed or renumbered. `Suggested.lean`, the units, `additions.json`, `sources.toml`, `metadata.toml` and `design/plan.json` are unchanged.
- Ownership against open pull requests: the round adds no construction, so nothing new needed checking.

## Beyond the filed text

- 4.2: the Check *Step 5 of (a) uses the hypothesis on R*.
- 1.3: the sentence that only the Check on the trivial ring uses 1.2, and its echo in the Layer 1 Dependencies paragraph.
- Conventions: "the definition of capped motions in 4.1" in the list of sections that assume nothing on the characteristic.

## Doubts about the filed text

None beyond those of the package report.

## Filed text

| filed section | where | status |
|---|---|---|
| §17(a) | Conventions, *Where the characteristic and perfectness enter*, *Assumed* | reworded. The definitions of 2.2 (filed §5(b), "Let p = char k") and 2.2(ii) join the prime-characteristic list. The definition of capped motions (filed §11, which names no characteristic) joins the list that assumes nothing, and its clauses keep perfectness. No statement changes |
| §1(b) | 1.1, Check *Coarsening* | same; the Check's ring is named exactly |
| §1, Check | 1.3, Check *The trivial ring* | same; one sentence says that only the Check uses 1.2 |
| §10 | 3.6 (Layer 3 Dependencies) | same; the supplier is named in full |
| §12 | 4.2 | corrected: RT-ResolutionInPositiveCharacteristicPartIII~1a/F01, RT-ResolutionInPositiveCharacteristicPartIII~1b/F01 (filed: one fixed complement; now: every complement, with 4.2(a)). This round adds a Check only |
| §18 | 5.4 | same; the *Needs:* line gains §1.1 |
