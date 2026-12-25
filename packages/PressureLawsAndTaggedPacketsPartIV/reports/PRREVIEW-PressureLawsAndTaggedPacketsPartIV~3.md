# Review of PressureLawsAndTaggedPacketsPartIV (pull request #8422 at 9924448)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since 3406cbf found the five small corrections of the previous review repaired, and no repair introduced a problem. The new route of 3.4(a) applies the Mathlib prime-gap lemma correctly, the new Boundaries bullet says what PressureLawsAndTaggedPackets says at its open head, and the title and description agree with this head. No finding, no small correction and no format note; the human reviewers have the same one licence fact to read.

## Previous findings

The review of 3406cbf had no finding; its five small corrections are accounted for here.

- C01 — repaired: Boundaries now has "there a PressureLawsAndTaggedPacketsPartII would prove the instances of the pressure laws, harvest, rebates and Gaussian coupons … they are 2.12, 3.6, 3.7 and 4.9 here"; it matches Part I's Downstream consumers and Scope and ownership.
- C02 — repaired: the route of 3.4(a) reads "The prime is Mathlib `Nat.eventually_exists_prime_mem_Ioc` … at X = e^(t+x) and 0 < ε < e^(y−x) − 1"; the lemma is on the Needs line and under From Mathlib for 3.4(a) and 3.5(b).
- C03 — repaired: Layer 5 Dependencies reads "its clause (e) is the one that needs ArithmeticTensorProductFormula §1.1 and LowRankRandomizedAndTensorApproximation §§3.1 and 3.6".
- C04 — repaired: the description says "outside the roadmap folder the diff changes only the `README.md` and `Suggested.lean` of the two supplier folders named above", and the Supplier additions paragraph names the Lean statements and the consumer paragraph.
- C05 — repaired: the summary block reads "three results the manuscript's Lean library reaches from named inputs".

## Verified sound

| statement | instances tried | values computed (README side / other side) | result |
| --- | --- | --- | --- |
| 3.4(a), second clause, by the new route | t + x = log 10, y − x = log 2, ε = 0.9; x = y | lemma: prime in (10, 19], p = 11; log 11 = 2.397895 in (2.302585, 2.995732); (1 + ε)X < e^(t+y) gives the strict upper bound; x = y leaves no ε, and the clause asks x < y | true |
| 3.5(b), which cites 3.4(a) | window of log p of half-length δ/D about t/D | (t/D − δ/D, t/D + δ/D) is the clause at x = −δ/D, y = δ/D, base t/D → ∞; ε < e^(2δ/D) − 1 | true |
| Layer 5 Dependencies, clause (e) of 5.10 | the route of (e) and the statement of (e) | (e) uses the width w of ArithmeticTensorProductFormula §1.1 and LowRankRandomizedAndTensorApproximation §3.6 (with its 3.1) times √(2π); no other supplier section enters (e) | true |
| Boundaries bullet on Part I's grouping | Part I at its open head 4300cfd | Downstream consumers: "planned PressureLawsAndTaggedPacketsPartII" for pressure laws (2.5), harvest (2.6), rebates (2.7), Gaussian coupons (2.8); Scope and ownership repeats it | true |

The rows for the untouched statements stand as in the previous review, of 3406cbf.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2, 2.4 | yes (open head 4300cfd) | yes | scenes and cells; Λ; Angular |
| 5.10 | ArithmeticTensorProductFormula §1.1 | yes (open head ad5954d) | yes | the Gaussian width |
| 5.10 | ArithmeticTensorProductFormulaPartII §1.4 | yes (open head 9ef0e35) | yes | densities |
| 5.10 | StandardDistributions §§10.4, 11.1 | yes (main) | yes | chi law; multivariate t |
| 5.10 | LowRankRandomizedAndTensorApproximation §§3.1, 3.6 | yes (3.6 added by this pull request) | yes | width; cone increment, also on a finite-dimensional inner product space |
| 5.11 | PressureLawsAndTaggedPackets §§1.1, 1.5, 2.1, 2.4 | yes | yes | cells; worlds; world rules; Angular |
| 5.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head 2c122f3) | yes | branch kernels, the tag rule and WAPI |

- Library declarations opened at the pin: Mathlib `Nat.eventually_exists_prime_mem_Ioc` in `Mathlib/NumberTheory/LSeries/WeakPNT.lean`: for 0 < ε, eventually in real x, a prime p with p in `Set.Ioc x ((1 + ε) * x)`; it is proved there from `Chebyshev.tendsto_theta_div_atTop`.
- Cross-roadmap citations resolved: the 7 rows above; the 3.4 Needs line cites Mathlib only.
- Automatic checks: all passed. Dependency check `depcheck: 127 roadmaps, 596 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 5006ff29e224`; `Suggested.lean` (unchanged since 3406cbf) elaborates with five `sorry` warnings and nothing else; no supplier gap; no change outside this folder and the two supplier folders.
- Pull request text: title and description read against the head, sentence by sentence; the summary block agrees with the README's Summary (end goal, chain through PressureLawsAndTaggedPackets, planned Parts V and X); the two supplier additions and the consumer paragraph in LowRankRandomizedAndTensorApproximation are stated; nothing contradicted, nothing left out.
- Overlap check: read PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartII and ArithmeticTensorPrices; ownership as in the previous review (PartXI owns §0.15, PartXII §0.4(b), both cited; the instances of the interfaces are this roadmap's, and the new Boundaries bullet records Part I's other grouping); nothing else shared.
- Filed text: 2 sections compared (3.4 and 5.10, changed passages only); departures: none (the statement of 3.4 is unchanged; only its route and Needs line name the Mathlib lemma).

Source independence: changed passages only; 3 passages compared with 2 sources (OAI26RHE, OAI26lib), none shared: the changed text cites Mathlib and other roadmaps, no source; largest share OAI26lib, about 173 of 181 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are the instances of the interface classes that OpenAI (2026), OAI26RHE §§3.4, 3.5 and 3.9 with its Lean library, use toward the packet estimate (Theorem 3.24) and the Riemann hypothesis for elliptic curves over ℚ; rests on the README's Summary and on OAI26RHE pp. 122, 209, 231 and 288–291, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: openai/math at 25d68c0, unrefereed, carries every headline (`exists_laws`, `harvest`, `rebates`, `gaussian_of_place`, `analyticStep`, `sectorChamber`, `weight_eq_mass` opened). Field: number theory. Source author OpenAI; no match with the pull request's author.

## Not verifiable

- The description's count of earlier review and red-team rounds was not checked against anything; it describes the process, not the change.

## Source issues

- none

## For the human reviewers

- Licence: `exists_colour_period_cover` restates `cover` and `IsPeriodSource` the structure `Source` of openai/math, lean/OAI/NumberTheory/RankCircuits/DeskTheory/Sweep.lean; `Mom`, `dir` and `angular` share names with EllipticRank/Apex/Wind/Sector.lean and Angular.lean. The repository's LICENSE is Apache-2.0.
