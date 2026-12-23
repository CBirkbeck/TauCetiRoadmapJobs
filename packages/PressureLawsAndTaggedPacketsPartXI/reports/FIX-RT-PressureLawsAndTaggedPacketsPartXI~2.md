# FIX-RT-PressureLawsAndTaggedPacketsPartXI~2

Repair of red-team round 2. Both reviews accept the roadmap and raise no finding (no R or F item). Review a has corrections C01–C02 and note N01; review b has correction C01 and notes N01–N02. One overlap: a/C02 = b/C01 (5.14 omits 1.2). All are applied; none is disputed. Each gets a section below so that the round can be traced.

## RT-PressureLawsAndTaggedPacketsPartXI~2a/C01 (small correction) — applied

Verified against the supplier at its open head. The unit law gives e_(F,U)(1) = 0 when 0 ∉ U (§1.3). The lifted projection has ghost_j ∘ e^W_(F,U) = e_(F,p^jU) ∘ ghost_j, with ghost_j(wval g) = val(ghost_j ∘ g) (§1.4). p^jU is positive when U is (§1.1). So every lifted projection of a constant map to a positive cell is 0, which is what Vanish asks (§1.9). Route of 1.1(b): added "A constant map vanishes: … = ghost_j(c)·e_(G,p^jU)(1) = 0 by the unit law (§1.1; §§1.3 and 1.4); so constants carry every PowerTag". The Needs line already lists all three sections.

## RT-PressureLawsAndTaggedPacketsPartXI~2a/C02, RT-PressureLawsAndTaggedPacketsPartXI~2b/C01 (small correction) — applied

Verified. 5.14(c) quantifies over merges (1.2(b)), and its route takes the bid's clauses from 1.2(c). The filed §14 has "Needs: §§1–13" and "the bid's clauses from §§2(c), 6". 5.14's Needs line: "§§1.1, 1.3, …" → "§§1.1, 1.2, 1.3, …"; Layer 5 Dependencies: "5.14 needs 1.1, 1.3, …" → "5.14 needs 1.1, 1.2, 1.3, …". No cycle (1.2 needs only 0.15 and the supplier). Pattern: a mechanical scan of all fifteen sections (own ids used in statements and routes against their Needs lines) found no other omission.

## RT-PressureLawsAndTaggedPacketsPartXI~2a/N01 (format note) — applied

Neither section is a prerequisite of its target, so neither goes on a Needs line. (A Needs paragraph holds prerequisites only, and listing them would add false scheduling edges.) The note's second option is applied in each Check instead. In the third Check of 0.15, "(e = log #A, PressureLawsAndTaggedPackets §2.3)" → "(…, PressureLawsAndTaggedPackets §2.3, used by this Check only)". In the second Check of 5.13, "the high clause of AtWidth (4.12)" → "(4.12, used by this Check only)". The scan found no other Check citing an unlisted section.

## RT-PressureLawsAndTaggedPacketsPartXI~2b/N01 (format note) — applied

Route of 1.1(c): "for the lifted projections by its §1.4" → "… by PressureLawsAndTaggedPackets §1.4". Pattern: the same "its §" shorthand for the supplier stood in five more places, and each is now written out as "PressureLawsAndTaggedPackets §x":
- Conventions: "its §1.8", "its §1.10" and "its §1.5";
- route of 1.2: "its §1.8";
- route of 2.5(a): "its §1.6".

The README no longer contains "its §". The module docstring of `Suggested.lean` keeps "its §§1.7–1.8", "its §1.9" and "its §1.10" right after "PressureLawsAndTaggedPackets". No tool reads that text, and none of those ids is an id of this roadmap.

## RT-PressureLawsAndTaggedPacketsPartXI~2b/N02 (format note) — applied

`Suggested.lean`, module docstring, swap-balance item: "and price at most `ht_x + liquid_y(ticket)` after the refund" → "and `r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket)`, where `r` is the price of its reveal, `ρ` the rate of the rig's refundable mail and `r(S_i)` the prices of its shots `S_i`". This is now 3.8(c)'s Expense clause, and it matches the Summary. Only the docstring changed; no declaration did.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) route: a constant map vanishes | point model of PressureLawsAndTaggedPackets §1.3 (e = id if 0 ∈ U, else 0); constant value c = a Teichmüller lift ϖ; U = slab_G((1, 2)), j = −1, 0, 1 | p^jU ⊆ {p^j < q₁ < 2p^j}, and p^j > 0 for every j ∈ ℤ, so 0 ∉ p^jU and e(1) = 0. ghost_j(proj) = ghost_j(ϖ)·0 = 0 for all j, so proj = 0 | holds | sentence added |
| same, negative control | U = M_G (not positive) | e_(G,M_G)(1) = 1, so ghost_0(proj) = ghost_0(ϖ) = p ≠ 0 | constants do not vanish there; this is why Vanish quantifies over positive cells only | none (the sentence says "positive cell") |
| same, empty cell | U = ∅ (positive vacuously) | e_∅ = 0 directly | holds | none |
| 1.1(b) statement against the new route | f ≡ c₀ ∈ O_K, any g : O_K → A_inf | g∘f ≡ g(c₀) is constant, so Vanish_x(f) holds; then the first sentence of (b) gives PowerTag(κ, b, m, x, f) | "contain the constants" follows | none |
| 5.14 Needs with 1.2 | the section check, before and after | 1.2 needs 0.15 and the supplier only; 5.14 already needed 1.3, which needs 1.2 | no cycle, no new order constraint; 0 findings | 1.2 added |
| swap-balance docstring | 3.8(c) Expense; Y constant, X injective | r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket), the same terms in README 3.8(c) and in the Summary | equal | docstring reworded |
| Check citations | 0.15 Check 3; 5.13 Check 2 | fresh desk: e = log #A, from PressureLawsAndTaggedPackets §2.3; the zero batch's fuel lies in [w/L − R_K/2 − 1, w/L], against AtWidth's high clause | the Checks' values are unchanged | annotation only |

## Checks

- `lake env lean packages/PressureLawsAndTaggedPacketsPartXI/Suggested.lean` (run from the content checkout): the file elaborates. The only messages are the two `declaration uses 'sorry'` warnings, at lines 117 and 129 (`programme_coarse` and `programme_sharp`).
- `#check @name` for all ten declarations, in one scratch file, elaborated once. The ten elaborated types are identical, line for line, to the worker's list of signatures. No binder was lost, and each type still matches README 4.12(a)–(b). Only the module docstring changed.
- Dependency check:

      depcheck: 96 roadmaps, 413 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
      sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: no Lean names found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (head of its open pull request) | yes | t·U is a cell for t > 0, and slabs are positive cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | unit law: e_(F,U)(1) = 0 when 0 ∉ U; ℂ_p-linearity; cut law |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | ghost_j ∘ e^W_(F,U) = e_(F,p^jU) ∘ ghost_j; ghost_j(wval g) = val(ghost_j ∘ g) |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | proj_(F,U) and Tag_w (unchanged) |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | Vanish_x: every positive cell, every g (unchanged) |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule (unchanged) |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes | yes | the flow laws (citation written out) |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes | yes | t ≤ u gives t ≤ u + reveals(0) (citation written out) |
| 5.14 | §1.2 (own) | yes | yes | merges (1.2(b)), holding along merges (1.2(c)) |

The other citations of 1.2, 2.5 and 5.14 are unchanged; both reviews checked them at this head (78 rows each).

## For the maintainer

- No Lean name and no section id changed, so other roadmaps cite nothing that has changed. There is no supplier addition (`additions.json` stays empty), the plan is unchanged, and `sources.toml` and `metadata.toml` are untouched.
- Ownership against open pull requests: the changed text adds no construction.

## Filed text

| Filed | Here | Carried |
| --- | --- | --- |
| §1 | 1.1 | reworded, as before; the route of (b) now also says why constants carry every PowerTag (filed "contain the constants" unchanged); the route of (c) writes out the supplier's §1.4 |
| §2 | 1.2 | reworded, as before; the route writes out the supplier's §1.8 |
| §5 | 2.5 | same statement; the route writes out the supplier's §1.6 |
| §13 | 5.13 | same; a Check annotated |
| §14 | 5.14 | reworded, as before; Needs line adds §1.2, as the filed "Needs: §§1–13" and "the bid's clauses from §§2(c), 6" have it |
| Notation and conventions | Conventions | reworded, as before; three "its §" citations written out |

The Layer 0 Check annotation touches no filed section: 0.15 carries filed citations of the family's Part IV, as recorded in the package report.

## Beyond the filed text

- The one-sentence reason in the route of 1.1(b) that a constant map vanishes, from the supplier's unit law.
