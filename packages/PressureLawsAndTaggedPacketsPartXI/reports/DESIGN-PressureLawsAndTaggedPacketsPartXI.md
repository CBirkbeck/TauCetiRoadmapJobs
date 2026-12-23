# DESIGN-PressureLawsAndTaggedPacketsPartXI

## What the design covers

PressureLawsAndTaggedPacketsPartXI (base PressureLawsAndTaggedPackets, verdict part-ii) is the working layer beneath the coarse step of PressureLawsAndTaggedPacketsPartXII. The design restates all fourteen filed sections in five layers, at README ids equal to the filed numbers (triage G1): 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11–4.12, 5.13–5.14. Every filed clause letter is kept, and the definitions sit inside their lettered clauses, because Part XII cites clauses such as 3.8(b) (rigs) and 4.12(a) (definitions).

Files written: `packages/PressureLawsAndTaggedPacketsPartXI/design/README.md`, `design/plan.json` (28 targets, `gaps: []`), `sources.toml` (`cited_for` moved to README ids; nothing else changed) and this report. No Suggested.lean is a deliverable of this stage. The README backticks no name of its own; library names appear in plain type, and Mathlib names in backticks, each checked at the pin (list under Ownership).

Decisions:

1. **Suppliers that are not yet pull requests.**
   - PressureLawsAndTaggedPackets (Part I) is content PR #7656 (head 4300cfd, ORDER.txt line 62). The section check reads it at that head and every Part I citation resolves.
   - PressureLawsAndTaggedPacketsPartIV is a submitted board design (board PR #43523, head ee1f66d). Its README has 1.1 (clauses (o), (a)–(f)) and 4.8(c) exactly as the triage expects.
   - PressureLawsAndTaggedPacketsPartV is a triaged target only. Its triage (G3) fixes the ids 1.1 (decks) and 1.2 (rank, entropy, Ruzsa).
   - The README cites the two later parts with signs, as the submitted designs of Parts VI, VII and VIII do for Part V. Restating their statements would make a second owner of the flow calculus, the box count and the Ruzsa inequality. The cost is 7 UNRESOLVED lines of the section check (output below), which no edit of this README can clear while neither part is a content pull request.
   - A simulated content tree (a clone of content main with Part IV's board README and a stub Part V carrying headings 1.1 and 1.2) gives 0 findings. A control with a bogus id `PressureLawsAndTaggedPacketsPartIV §4.97` is caught ("not in the README"). So the ids themselves are right.
   - plan.json records them as `roadmap:` prerequisites and supplier rows, not as gaps: nothing is missing from those roadmaps, they are only not yet ordered.
2. **Definitions without choice (G6).**
   - Reveals, merges and products are predicates (1.2(a), (b)), and existence is a clause under Grading.
   - combine is ent of the two-desk context (3.8(a)), with "= H_z(join) for every merge z" as a clause.
   - The rounding map of 4.11 is a parameter ("a rounding map for K"), and its existence comes from the fundamental domain of PressureLawsAndTaggedPackets §2.12.
   - Chests and lots are sets defined by predicates.
3. **General forms (G5, G7).**
   - 5.13(c′)/(c″): the floor from Caps(κ, m, T) for any real T, without Laws or a Galois hypothesis, and from Laws + Rebates via PressureLawsAndTaggedPackets §2.13.
   - 5.14(e′)/(e″): the seed law from Caps at the kite's order and at order 1, and from Rebates.
   - 1.2(c′): Holds from Carries + Dom, and its consequences, under Grading.
   - The filed forms stay as targets and are said to follow.
   - Checked in the library:
     - `Wing.floor` (SP/Floor.lean) obtains its bound from `Destruction.caps` alone (OAI26lib, SP/Floor.lean extraction lines 44–55).
     - `Kite.seed` (SP/Seed.lean) uses Destruction only through `Wing.bounds` at `k.base.m` and at `1` (SP/Seed.lean lines 64–78).
     - `Wing.bounds` uses only `Wing.floor` and `Fly.nonneg`.
     - SP/SeedExchange.lean and SP/SeedRig.lean never mention Destruction.
4. **§2(d) and the interpolation lemma (G4; Part X's triage).**
   - The separation lemma stays at 1.2(d)(iii), as filed, with status T2.
   - Finite interpolation is stated as its own clause 1.2(d)(ii), at full generality (any field, any finite set), with a complete T1 route. Part X's triage asked for that clause.
   - Mathlib has no such lemma at the pin: its Stone–Weierstrass, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`, is for ℝ- or ℂ-valued functions on compact spaces. `roadmaps grep` finds no owner.
5. **§6(b) equip (G3).**
   - 2.6(b) keeps the two clauses of equip.
   - The sentence "these make … a rig" became the clause 3.8(b′), so 2.6 never cites 3.8.
6. **Notation (G8).** The renamings and their reasons:
   - maps π, ϖ;
   - wing price and rate p_t, q_t;
   - the bid's (w, L) become (ν, B);
   - the kite parameter r becomes τ;
   - the lag parameter Λ becomes Θ;
   - the free depth h becomes η;
   - the stained batch p becomes x′;
   - the field L of §1(a) becomes K′.

   Pairs keep the names h and l, with coordinates x and d, as the library and Part XII's triage write them. The Conventions list the homonyms: Mark (Part V §2.3), tape (Part II), shot (Part IV §2.2), Hard/Soft (Part I §2.10), merge/pair, digit, Exchange, Gap.
7. **Statuses** as filed:
   - T1 everywhere except the separation (1.2(d)(iii)), the descent (4.11(b)), the sharp clause of 4.12(b) and 5.14(c)–(e), which are T2;
   - 4.12(b) is "proved in the collection's Lean development" (`LP/Solution.lean`, `solution`);
   - the new general forms carry the status of their routes: (c′), (c″) T1; (e′), (e″) T2.

End goal in the Summary: as filed ("Why it matters"), namely ZerosOfEllipticLFunctions (#7622, ORDER 564), RankAndOrderOfVanishing (#7620, ORDER 61) and TateShafarevichFiniteness (on main), reached through PressureLawsAndTaggedPacketsPartXII.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) tag closure | α infinite; α finite; n = 0; j = id | constant multiple and change of field use the finite sum over α (library `Tag.mul_const`, `Tag.map` assume `[Finite α]`); order 0 always holds (Part I 1.5) | holds with "α finite" on both clauses | G7 wording applied |
| 1.1(b) passage to c ⊆ b | c = b; c strictly inside b; m = 0 | non-strict c ⊆ b: a band inside c is inside b (`hj.trans_superset`) | holds | only the non-strict case stated as new; Part I 1.9 cited for strict |
| 1.1(c) overlap | b = (1,2): l = (1,1.5), r = (1.45,2); gap pair (1,1.4),(1.5,2) | j = (1.35,1.55) inside b, inside neither gap half | overlap needed | Check added |
| 1.1(d) split | b = (1,2), t = 1.45 and 1.499; y = 10, 0, −10 | ℓ_l + ℓ_r = 0.7270 (t = 1.45), 0.6938 (t = 1.499) vs ℓ_b = 0.6931; ratios 1.5, 1.379; 16ℓ_r = 5.145 ≥ 0.693; y = 10: 5.230 ≤ 5.5; y = −10: −5.230 ≤ −4.5; y = 0: 0 ≤ 0.5 | holds (μ_l + μ_r > μ_b always, so negative y is free) | none |
| 1.2(a) reveals | f constant; f = id | e_k = e_x − 0; e_k = e_x − e_x = 0 | consistent | none |
| 1.2(b) merges | y on one point (e = 0) | e_z = e_x + 0; H_z(f∘pr₁) = H_x(f) via Part IV 1.1(f) with g constant | holds | none |
| 1.2(c) Holds under Grading | library `Holds.of_dom` | uses only `Dom.le_ent` (flow laws, contained in Grading) | holds under Grading | (c′) added |
| 1.2(d)(ii) interpolation | k = ℚ vs ring ℤ on two points; α empty; α one point | ℤ-subring generated by (1,1), (0,2) misses (0,1); over ℚ, (0,1) = ½(0,2) | the field hypothesis is needed | Check added |
| 1.2(d)(iii) separation | point model of Part I 1.3 | every positive-cell and negative-cell projection is 0 | forward, all maps vanish | Check added |
| 1.2(d)(v) zero entropy | library `H_zero_of_vanish` | vanishing at one place suffices; number fields have finite places | holds | route rewritten (image desk, quiet law) |
| 1.3(a) Out | entrywise vs row-wise "values" | library `Out.support`: each entry of y's signal is an entry of f | entrywise | reworded (Doubts) |
| 1.3(d) harvest | batch with ht = 0, e > 0, m ≥ 1 | excess = −(mμ/n_K)e < 0 | such a batch cannot be Tagged under Harvest | none |
| 1.3(e) lane identities | 3 lanes, desk e = 6, ht = 3 | e = 2, h = 1, 3·excess = 3 − 6mμ/n_K; mixed reading 1 − 6mμ/n_K | identities hold | Check added |
| 1.4(b) chest count | ℚ at w = log 100; w = 0 (excluded) | #chest = 101, log(101/100) = 0.00995 ≤ 4r/100 ∈ [0.04, 0.08]; radius reading 201, log 2.01 = 0.698 | holds; scale witness | Check added |
| 1.4(b) route | 4r ≤ e^w | (e^w − 2r)(1 + 4r/e^w) = e^w + 2r − 8r²/e^w ≥ e^w iff e^w ≥ 4r | holds | none |
| 1.4(c) Cubic sums | X = Y = 1, e^u = e^v = 2 | 2 ≤ e^w/2 needs e^w ≥ 4 = e^u + e^v (tight) | holds | none |
| 2.5(a) cold costs | t = 0, any d ≥ 0 | cold_x(exact(d,f)) = d·H_x(f) (≤ by (a), ≥ by 1.2(a)) | linear in depth | Check added |
| 2.6(a) refundable | Refundable(id, 0, ρ), ρ > 0, fresh desk on 2 points | e_k = 0, income = log 2, ht_k + ρ log 2 ≤ 0 impossible | fails, as it must | Check added |
| 2.7(c) docks | b = (1,2), one index, ε = 1 | δ = 1/2, c = (1, 3.297), ℓ_c = 1.193; b ⊆ c; 2a_c = 2 < 3.297 | holds | Check added |
| 3.8(a) combine, Ruzsa | Y constant | combine = H_x(X); Ruzsa = Part V 1.2(e) "ent(x) + ent(z + w) ≤ ent(x + z) + ent(flip x + w)" with x := deck of (y, Y) | holds | Check added |
| 3.9 bid theorem | I empty, E = 0, Δ = 0; q = D | losses ≥ 0 with sum ≤ 0 ⇒ M = u·income; q = D: Σp_i loss_i ≤ D(Δ + E) | holds; the payout is re-derived in full (θ·mailLoss ≤ B·mailLoss uses mailLoss ≥ 0) | Check added |
| 3.10(a) wings | b = (1,3/2), a = 1, m = 3, L = 4 | p = 1/3, q = 1/4, μ_high = 1/12, a·m·μ_high = 1/4; ℓ_b = 0.4055 ≤ 0.6667 ≤ 1.622; (L/m)p = 4/9 > p | holds; rate-direction witness | Check added |
| 3.10(a) fuel bounds | L ≥ 1, ℓ_b ≤ log 1.7, R_K ≥ 0 | mℓ_b/(n_K L) ≤ 1 | holds | none |
| 4.11(a) register | ℚ, n = 10, k = 2, f = (3,7), nearest-integer rounding; n = 2, k = 1 | roll (0,3,37); mirrors 0.37, 3.7; digits 0, −1; decode recovers f; closeness 0.7, 0.37 ≤ 14/18 = 0.778; with n^(k−i): mirror_1 = 370 | holds; direction witness | Check added |
| 4.11(a) closeness induction | going down | (e^w/(2(n−1)) + e^w/2)/n = e^w/(2(n−1)) | exact | none |
| 4.11(b) radix | w = 10, v = 5, r = 2; w = v = 10 | n = 154, log n = 5.037 ≤ 5.067; e^w/153 + 4 = 147.96 ≤ 148.41; w = v: n = 3, log 3 = 1.099 ≤ 2.0004 | holds | Check added |
| 4.12(a) Exchange | t = 0, k = φ = 0, h′ = h, l′ = l | needs d_h ≤ d_l (copy clause) | definition as filed | none |
| 4.12(c) envelope | A = {(0,3),(2,−1)}, s = 0, 1/4, 1, 3 | B = 0, 1, 2, 2; with x + sd at s = 3: −1 | nonneg, nondecreasing; d + 1 witness | Check added |
| 4.12(c) exchange inequality | general; z = s = 1/2, Θ = 1 | t-terms: zst − st + (1−z)st = 0; extra (3−z)sk ≤ 3sk; w(1) − w(1/2) = 9.119 ≥ 5.449 | holds | Check added |
| 4.12(c) width lemma | z = 1/2, X = Θ = 1; general z ≤ 1/2 | Y = 101, Y/z² = 404; recomputed margin excess zX(98 − 100z) + zΘ(68 − 72z) − z = 39.5 at z = 1/2 (filed 39) | holds; the filed bound zΘ(65 − 70z) is weaker and still positive | none |
| 4.12(b) coarse | C = 1 | D = 528 = 101 + 408 + 5 + 14; step at y: C·t·(e^(−C) + e^(−y) + 1/M) + Ct + Cy ≤ 2.5Ct ≤ 5Ct; step at 10t: 3C(10t)⁴e^(−y) ≤ 3C | holds | Check added |
| 4.12(b) sharp | p = 1 | 4p + 2e^(−G) ≤ 4.67p ≤ 16p log 3 = 17.58p | holds | none |
| 5.13(a) low deficit | g = 10 | (1 + log 2π)/2 = 1.419 > 0; 5e^(−10) = 2.3·10^(−4); deficit ≤ g + 1 − 1.419 + 0.0002 ≤ g + 2 | holds | none |
| 5.13(a) feeG identity | general band | feeG_b(v) − μ_b(vol_K(v) − ℓ_b)/n_K = μ_b((R_K − log 2π − γ)/2 + wt_K ℓ_b) + edge = target_K(b) | exact | none |
| 5.13(b) band costs | refBand over ℚ and ℚ(i); every band | edge 0.3183 ≤ 0.3498; target_ℚ 0.0509 ≤ 1.4648; target_ℚ(i) 0.0988 ≤ 1.5803; edge bound reduces to log z ≤ z − 1 (no ratio needed) | holds; the edge bound holds for every band | stated for every band, filed case kept |
| 5.13(c′) floor | T = 0; T > 0; T < 0 | deficit ≥ −Te^(−w)/L: 0; → 0; positive | holds for every real T | (c′) added |
| 5.14(a) kite | base on (1,3/2), m = L = 1, τ = 1/30000 | p(wing 2) − p = 9.63·10^(−5) ≤ 5.33·10^(−4); p(wing 1) − p(wing ½) = 2.41·10^(−5) ≤ 1.33·10^(−4); fit: 1.5002 ≤ 1.7·0.9998 = 1.6997 | holds | Check added |
| 5.14(b) gap | same kite, u = 0, v = 2 | ε = 6.67·10^(−5); q_s + ε − q_t = 1.63·10^(−4) ≤ 9ε = 6.0·10^(−4) | holds | none |
| 5.14(e) starting, lag | p = 1/3 over ℚ; p → 0 | starting = 7.324 ∈ [0,30]; p log(3/p) ≤ log 3 = 1.099 on (0,1]; lag(ℚ,1) = 262.4 ≥ 12 log 9 = 26.4 | holds | Check added |

Context (item 2): every layer and clause states its standing hypotheses, so no clause relies on an unstated one:
- Layers 2, 3 and 5 assume Laws;
- 1.2 and 1.3 assume Grading clause by clause;
- the floor and 5.13(b) hold without Laws;
- WAPI, Harvest, Gaussian, SeedGate and K Galois are named in each clause that uses them.

Generality (item 3): K is any number field, Galois only where tags are transported or Harvest is used. The caps forms drop the Galois hypothesis.

Vacuity (item 6): every theorem's data are tied to the construction: a swap of x into g, a bid of g, a reveal of X on x, a batch flying for t.

Imported lemmas (item 8): every route step is one of:
- a section here;
- a section of PressureLawsAndTaggedPackets (at #7656);
- PressureLawsAndTaggedPacketsPartIV §§1.1, 4.8 (at its board head);
- PressureLawsAndTaggedPacketsPartV §§1.1, 1.2 (by its triage);
- a Mathlib declaration checked at the pin.

The steps taken from inside library proofs were checked in the files: the zero batch (Floor.lean, `Wing.zero`), the radix choice (Shift.lean, `radix`), `Kite.ell` (Fold.lean) and the seeder bid fields (SeedRig.lean, `bid`).

## Notions moved down from later roadmaps

None. No section needs anything from PressureLawsAndTaggedPacketsPartVI–XII.

## Proposed Part IIs

None.

## Gaps

None in plan.json (`gaps: []`). The only open dependencies are sequencing ones: PressureLawsAndTaggedPacketsPartIV (§§1.1, 4.8) and PressureLawsAndTaggedPacketsPartV (§§1.1, 1.2) are not yet content pull requests or in the merge order (Decision 1).

## Sources

- OAI26RHE (certified, author-page): checked in the cached extraction.
  - 3.6.9 "Comparing packets at different widths and orders" and Definition 3.127, p. 261 (OAI26RHE lines 13320, 13360). The printed page equals the page marker: "262" heads the page at line 13366.
  - 3.6.10 and Lemma 3.130, p. 264 (lines 13459, 13464).
  - The descent paragraph of 3.6.9 (line 13355) divides the side by an integer ceiling with standard lowest digits, as the README's comparison says.
- OAI26lib (certified, author-page; key file SP/Seed.lean). The 45 files named in the README were read through the sources service at commit 25d68c0, into a scratch manifest; the package manifest keeps its single key.
- Sources that could not be read: RC/Sharp/LP/Seed.lean, which the service refuses ("unrecognised file").
  - The width lemma and Seed's consequences there are cited by path only.
  - Their route was checked by hand in the adversarial pass (the slack argument, the grid points in [0, (1 + z)z²], the contradiction constant).
- No references request was filed; `needs-references.toml` does not exist.
- Classical facts and citations: the README's References hold only the texts it was written from (OAI26RHE, OAI26lib). The statements new with them are all of 1.1–5.14 except the following:
  - the elementary inequalities, which are Mathlib's (`Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`);
  - the lattice-point count and the Ruzsa inequality, which enter through PressureLawsAndTaggedPacketsPartIV §4.8 and PressureLawsAndTaggedPacketsPartV §1.2, whose designs carry the classical citations;
  - finite interpolation over a field (1.2(d)(ii)), a classical fact for which the README gives a complete elementary proof and cites the library's `mem_of_sep` as its locator. No standard text was fetched for it.

## Ownership

- `roadmaps overlaps PressureLawsAndTaggedPacketsPartXI`: "No roadmap PressureLawsAndTaggedPacketsPartXI on main or in an open roadmap pull request".
- `roadmaps grep` (README text at main and all 446 open heads) found no match for any of the following:
  - "Sharp/Protocols", "Sharp/LP", "mem_of_sep", "vanish_of_sep", "forward world";
  - "subalgebra … on a finite", "weighted-sum scalari".
- Near hits that are different objects:
  - "lower envelope": potential theory (AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, CapacityAndFinePotentialTheory) and PadicExtensionFamilies;
  - "radix": radix-2 FFT in StructuredBlockOperators;
  - "Ruzsa": the covering lemma for measures (AlmostPeriodicityAndBohrSets, NilsequenceEquidistribution);
  - subalgebras separating points over a DVR (LengthBoundsInPadicFamilies), a different statement that needs no field;
  - Stone–Weierstrass applications (SchattenClassesAndSchurMultipliers, CompactGroups).
- ParetoEfficiencyAndScalarization (#4756) is cited in the Classification of 4.12 as a comparison only.
- Pinned Tau Ceti: no desks, flows, chests, wings or LP regions (grep for `structure Desk`, `def chest`, `structure Wing`, `structure Kite`, `AtWidth`, `def Reach`). The hits were TauCeti/Probability/Kernel/Reachability.lean and graph walks, which are unrelated.
- Mathlib names checked at the pin (file):
  - `Ideal.pow_right_mono` (RingTheory/Ideal/Operations.lean:360);
  - `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean:309) and `Real.one_sub_inv_le_log_of_pos` (:314);
  - `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean:659);
  - `Nat.le_ceil` (Algebra/Order/Floor/Semiring.lean:179, namespace Nat);
  - `csInf_le` and `le_csInf` (Order/ConditionallyCompleteLattice/Basic.lean, by `to_dual`);
  - `Real.eulerMascheroniConstant` (NumberTheory/Harmonic/EulerMascheroni.lean:134);
  - `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean:98);
  - `NumberField.discr` (NumberTheory/NumberField/Discriminant/Defs.lean:40);
  - `IsGalois` (FieldTheory/Galois/Basic.lean:54);
  - `Filter.Frequently` (Order/Filter/Defs.lean:289).
- Sibling designs checked against this one:
  - Part X's triage places the separation lemma here (its G2) and asks for interpolation as a clause; both are done.
  - Part XII's triage (G2) cites the ids listed under Downstream consumers. All of them exist with those clause letters, including 3.8(b), 4.12(a) and 4.11(b).

## Dependency check

```
candidate: PressureLawsAndTaggedPacketsPartXI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 342 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Part IV and Part V, the other real suppliers, are not in the merge order. The roadmap belongs after them, and before PressureLawsAndTaggedPacketsPartX (which cites 1.2(d)) and PressureLawsAndTaggedPacketsPartXII.

## Section check

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:109: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:172: PressureLawsAndTaggedPacketsPartIV §4.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:206: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:228: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:292: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:292: PressureLawsAndTaggedPacketsPartV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:292: PressureLawsAndTaggedPacketsPartV §1.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 7 finding(s) against 1b31cc686ac7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All seven lines are the two suppliers that are not yet pull requests (Decision 1). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The simulation with Part IV's board README and a stub Part V gives `sections: 0 finding(s)`.

`roadmaps resolve` lists only `PressureLawsAndTaggedPacketsPartV §2.3` and `PressureLawsAndTaggedPacketsPartIV §2.2` (prose homonym notes). It reports one lead per roadmap, and both roadmaps are expected to be missing.

## Filed text

| Filed | Here | Carried |
| --- | --- | --- |
| Scope paragraph | Summary; Downstream consumers; Scope and ownership | reworded. Part XII is named without § ids (it has no README). "Part I §9(b)" → PressureLawsAndTaggedPackets §2.11 (triage G2) |
| The analytic input | Scope and ownership, "The analytic input" | reworded. "Part I §15(b), proved there without hypothesis" follows to Mathlib `Chebyshev.tendsto_theta_div_atTop` (Part I at #7656 has no §15; its Scope names that declaration). "Part I §16(d)" → §5.8 |
| Statuses | Conventions, "Sources and status" | same |
| Owned elsewhere | Scope and ownership ("cites and does not restate"); Exact supplier contracts | reworded, with Part I ids per triage G2 (§1(b)→1.3, §1(c)→1.4, §1(d)→1.5, §2→1.6–1.8, §3→1.9–1.11, §4→2.1, §5→2.2–2.5, §6(a)→2.6, §7→2.8, §8→2.9, §9→2.11, §10→2.12); Part IV §§1, 8(c) → 1.1, 4.8(c); Part V §§1–2 → 1.1, 1.2. The Part IV and Part V citations are refused by the section check (not yet pull requests), and are recorded as supplier sequencing (Gaps, Decision 1) |
| Notation and conventions | Conventions | reworded; letters renamed per triage G8 (list in Decision 6); library names kept |
| §1 | 1.1 | reworded (α finite on both clauses of (a), G7; field L → K′) |
| §2 | 1.2 | reworded. Definitions inside (a)–(d). Added (c′) (Grading), (d)(ii) (interpolation). (d) itemised (i)–(v). The separation stays T2. The remark "the route of Part V §6(a) takes the same lemma" became the consumer line for PressureLawsAndTaggedPacketsPartX (triage G3) |
| §3 | 1.3 | reworded ("each value … is a value of f" read entrywise; Doubts) |
| §4 | 1.4 | same |
| §5 | 2.5 | same (shot desk unnamed) |
| §6 | 2.6 | reworded. The "rig in the sense of §8(b)" sentence moved to 3.8(b′) (triage G3) |
| §7 | 2.7 | same |
| §8 | 3.8 | reworded (pair(x, y) → "every merge"; h → η); (b′) added |
| §9 | 3.9 | reworded (bid's w, L → ν, B) |
| §10 | 3.10 | reworded (p → p_t; the stain's p → x′; bid L′ → B) |
| §11 | 4.11 | reworded (approx a parameter, existence a clause, G6) |
| §12 | 4.12 | reworded (Λ → Θ). The Classification stays, with the ParetoEfficiencyAndScalarization comparison added |
| §13 | 5.13 | same; (c′), (c″) added (G5); the edge bound stated for every band with the filed case kept |
| §14 | 5.14 | reworded (r → τ); (e′), (e″) added (G5) |
| Why it matters | Summary (end goal), Scope and ownership | reworded |
| Known sources | References; Locators; Compared only | reworded; lines of build/main.tex not used (printed numbers only, G9) |

## Beyond the filed text

- Finite interpolation over a field, 1.2(d)(ii).
- Holding under Grading, 1.2(c′).
- The equipped rig, as a clause of 3.8, (b′).
- The floor and the seed law from caps and from the rebates: 5.13(c′), (c″), 5.14(e′), (e″).
- The edge bound for every band, 5.13(b).
- Existence of rounding maps, 4.11(a).
- Reveals and merges as predicates, with existence clauses: 1.2(a), (b).
- combine = H_z for every merge, 3.8(a).
- The Checks of every section.
- Comparisons: ParetoEfficiencyAndScalarization (4.12), and the manuscript's descent of widths (Compared only).
- The homonym list (Conventions).

## Doubts about the filed text

- §3(a): the filing says "each value of y's signal is a value of f". y's lanes J and f's lanes I differ, so values (maps J → O_K and I → O_K) cannot be compared. The library's `Out.support` says that each entry of y's signal is an entry of f, and the README states that. §3(c)'s row-wise claim for image batches is kept as filed.
- The analytic input: "Part I §16(d), whose step on zeros Part I records and does not follow". Part I at #7656 states destruction (5.8) with a route through 5.2, 5.4–5.7 and 3.8. The README keeps the filed point without that characterisation: an unconditional use rests on §5.8, and this roadmap gives no route to its step on zeros.
- §12(c), the width lemma: the filed bound zX(98 − 100z) + zΘ(65 − 70z) on the margin excess is weaker than the one computed here, zX(98 − 100z) + zΘ(68 − 72z) − z. Both are positive for z ≤ 1/2, so the statement is unaffected. The file LP/Seed.lean, where the library proves the lemma, cannot be opened through the sources service, so its filed locators are unchecked.
- None of the filed statements was found false.
