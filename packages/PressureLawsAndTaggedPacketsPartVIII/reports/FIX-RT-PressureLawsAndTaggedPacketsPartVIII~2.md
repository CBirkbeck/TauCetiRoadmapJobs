# FIX-RT-PressureLawsAndTaggedPacketsPartVIII~2

Both red-team passes of round 2 (RT-PressureLawsAndTaggedPacketsPartVIII~2a and ~2b) accept the roadmap and raise no finding (no F or R item). Between them they raise one small correction and four format notes: ~2a N01–N02, ~2b C01 and N01–N02. No two of these overlap. I checked each one against the README, the cited sibling sections at their open heads and the definitions, and applied all five. Only `packages/PressureLawsAndTaggedPacketsPartVIII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-PressureLawsAndTaggedPacketsPartVIII~2b/C01 (small correction) — applied

Old → new (3.7, Check on Funded): "at (1/3, 1/3, 1/3) any m with sum k is allowed" → "at prec = ρ, where e^(−ρ) < 1/3, any m with sum k is allowed … at (1/3, 1/3, 1/3)", plus a sentence: at prec = 0 only m = (0, 0, 0) is allowed, so Funded forces k = 0.

Evidence: Funded(prec, …) of 3.7(a) is defined for every real prec, and its vanishing clause forces m_j = 0 whenever s_j ≤ e^(−prec).
- At prec = 0 that bound is e^0 = 1. Every share is interior, so each coordinate is at most 0.95 < 1. So m = (0, 0, 0) for every share, and Σm = k forces k = 0.
- At prec = ρ ≥ 32 the bound is e^(−32) ≈ 1.3·10⁻¹⁴ < 1/3, so the clause asks nothing at (1/3, 1/3, 1/3).

The added prec = 0 sentence is the negative control. It separates a reading of the vanishing clause at the roadmap's parameter from a reading at a small parameter.

Pattern: the Check's first sentence (s_2 = 0 forces m_2 = 0) holds for every prec, because 0 ≤ e^(−prec). The Check on Spare beside it already writes its parameter (Spare(ρ, v, x)). The roadmap uses Funded only at prec = ρ (3.7(c), 3.8(b)).

## RT-PressureLawsAndTaggedPacketsPartVIII~2a/N01 (format note) — applied

Old → new: the *Needs:* line of 3.8 "1.1, 2.3, 2.5, 3.6, 3.7; …" → "1.1, 2.3, 2.4, 2.5, 3.6, 3.7; …". The Layer 3 Dependencies sentence "3.8 needs 1.1, 2.3, 2.5, 3.6 and 3.7" was changed the same way.

Evidence: the route of 3.8(d) uses the step "Σ_t tri_w(E_t.x) = tri_w(v, v, v) by Total". That step unfolds the predicate Total, which 2.4(a) defines. 2.4 needs 1.1, 1.2 and 2.3, none of which needs 3.8, so the new edge creates no cycle. The section check confirms this below.

Pattern: I scanned the routes and definitions of 1.2, 2.3, 2.4, 3.6 and 3.7 for this roadmap's own predicates and clause ids (Total, Fence, Spec, Sound, Near, Fits, Replaces, Funded, Prepared, tri, Δ, Compatible, anchor). Each section's own ids appear on its *Needs:* line. 3.8 was the only one missing an id.

## RT-PressureLawsAndTaggedPacketsPartVIII~2a/N02 (format note) — applied

Old → new (Conventions, *The corner knife*): "at r = 1 its selector returns the product above 0.91 and 0 below 0.89" → "at a point p with r_p = 1 its selector returns s_p(xy), the product cut to the point, when the first factor x has a rate above 0.91, and 0 when that rate is below 0.89."

Evidence: the new sentence matches 1.1 and PressureLawsAndTaggedPacketsPartVI §2.7(c). The selector gives s_p(xy) when x has a rate a > hi(r_p) and 0 when a < lo(r_p). At the corner knife with r_p = 1, hi(1) = 0.91 and lo(1) = 0.89.

Pattern: the other statements of the selector are already exact: 1.1 (preamble), the Check "lo(1) = 0.89 and hi(1) = 0.91", and the contract for §2.7(b)–(e) under the supplier contracts.

## RT-PressureLawsAndTaggedPacketsPartVIII~2b/N01 (format note) — applied

Old → new (Conventions, *Letters*): "… and q a size parameter (2.4(b))." → "… and q a size parameter (2.4(b)), except in 3.7, where q is a point."

Evidence: q is a size parameter in 2.4(b), its route and the route of 2.5(d). It is a point in 3.7 only: the definition of Funded in 3.7(a) and the routes of 3.7(b) and (c). No other section uses q.

## RT-PressureLawsAndTaggedPacketsPartVIII~2b/N02 (format note) — applied

Old → new: in the *Needs:* lines of 2.4 and 2.5, "PressureLawsAndTaggedPacketsPartV §2.4" → "PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4". The Layer 2 Dependencies sentences for 2.4 and 2.5 were changed the same way.

Evidence: at the head of its open pull request (aa68aba), PressureLawsAndTaggedPacketsPartV §2.3(c) defines lines (i, r, s), −l and compatible lines. §2.3(e) defines points (i, r) with r > 0 and slice i at rate r, and "lies on". Stencils (2.4(a)) and triangles (2.5(a)) are lines, and Total (2.4(a)) quantifies over points. Both sections already cited §2.4 of the same roadmap, so no edge between roadmaps changes (depcheck: 503 edges, as before).

Pattern: the other six sections (1.1, 1.2, 2.3, 3.6, 3.7, 3.8) already cite PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes (aa68aba) | yes | (c) lines and −l, which stencils and rows are; (e) points, over which Total quantifies |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes (aa68aba) | yes | (c) lines on axes 0 and 1 for the stencils of a triangle, and compatible lines; (e) points |

The other citations on these lines are unchanged and were checked by both passes (PressureLawsAndTaggedPacketsPartV §2.4; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 and 3.13). The new own citation on the 3.8 line is 2.4, which this roadmap defines.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.7 Check: Funded at (1/3, 1/3, 1/3) | prec = ρ = 32; prec = 0; prec = log 3 | e^(−32) ≈ 1.3·10⁻¹⁴ < 1/3, so the clause is empty and any m with Σm = k works. At prec = 0, 1/3 ≤ 0.95 ≤ 1 = e^0, so m = (0, 0, 0) and k = 0. At prec = log 3, e^(−prec) = 1/3, so 1/3 ≤ 1/3 and m = 0 is forced | true at prec = ρ; at prec = 0 Funded forces k = 0 | prec written |
| 3.7 Check: s_2 = 0 forces m_2 = 0 | prec = 0, ρ, −5 | 0 ≤ e^0 = 1; 0 ≤ e^(−32); 0 ≤ e^5 | true for every prec | none |
| Conventions: corner-knife selector | r_p = 1; x of rate 0.95, 0.5, 0.9 | 0.95 > hi(1) = 0.91 gives s_p(xy); 0.5 < lo(1) = 0.89 gives 0; 0.9 ∈ [0.89, 0.91], where the sentence claims nothing, and neither does 1.1 | agrees with 1.1 and PressureLawsAndTaggedPacketsPartVI §2.7(c) | reworded |
| Conventions: q | every use of q in the README | size parameter in 2.4(b), its route and 2.5(d); a point in 3.7(a) (Funded) and the routes of 3.7(b), (c); nowhere else | the new clause is exact | clause added |
| 3.8 Needs: 2.4 | edge 3.8 → 2.4; reverse path | 2.4 needs 1.1, 1.2, 2.3; 2.3 needs 1.2; no path back to 3.8 | no cycle (section check: 0 findings) | 2.4 added |
| 2.4, 2.5 Needs: Part V §2.3 | the clauses used | §2.3(c) lines, −l, compatible; §2.3(e) points | cited section states the use | §2.3 added |

No statement of a layer, no Lean signature and no other Check changed. The only object whose text changed is the Check on Funded, and no theorem or worked example uses that Check, so nothing else needed recomputing.

## Checks

**Elaboration.** I ran `lake env lean packages/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean` from the content checkout. Exit 0. The only message is `Suggested.lean:93:8: warning: declaration uses 'sorry'` (`Compatible.close`). No `TauCeti.*` module is imported, so nothing needed building.

**Signatures.** I elaborated one scratch file with `#check @name` for all seven declarations (`Interior`, `gap`, `radius`, `accuracy`, `labelDet`, `Compatible`, `Compatible.close`). With the namespace prefix stripped, each elaborated type matches the worker's `signatures.md` exactly. For example, `Compatible.close` has binders `32 ≤ ρ`, the two `3 * radius ρ` bounds, `gap ρ ^ 2 ≤ |labelDet s t|` and two `Compatible ρ s t lam mu` hypotheses, and concludes `|u j - v j| ≤ Real.exp (-ρ)`. Nothing changed, as `Suggested.lean` was not edited.

**Dependency check** (output):

```
depcheck: 110 roadmaps, 503 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 2e250342be22 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures listed in the brief:** none were listed.

## For the maintainer

- No Lean name, section id or clause letter changed. The roadmap that cites this one (PressureLawsAndTaggedPacketsPartIX) is unaffected.
- The supplier heads are the ones both passes read: PressureLawsAndTaggedPacketsPartV at aa68aba and PressureLawsAndTaggedPacketsPartVI at 513bead.
- The worker's citation lead (PressureLawsAndTaggedPacketsPartVII §1.1, in Scope and ownership) is the citation both passes found in that roadmap's accepted design on the board. This round does not touch it.
- No supplier addition was made or needed (`additions.json` stays `{"additions": []}`), and `design/plan.json` declares no gaps.
- Neither review contains text that tries to instruct the worker.

## Beyond the filed text

Beyond the filed Needs lines, three citations are added: PressureLawsAndTaggedPacketsPartV §2.3 (filed numbering: Part V §3) on the Needs lines of 2.4 and 2.5, and 2.4 (filed §4) on the Needs line of 3.8. The rest of this round rewords a convention, a letter and a Check's scope.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Notation and conventions | Conventions | same; the selector sentence of the corner knife and the list of letters were reworded (the filed notation has neither sentence) |
| §4(a)–(b) | 2.4(a)–(b) | same; only the Needs line gained PressureLawsAndTaggedPacketsPartV §2.3, the filed Part V §4 citation kept |
| §5(a)–(d) | 2.5(a)–(d) | same; only the Needs line gained PressureLawsAndTaggedPacketsPartV §2.3, the filed Part V §4 citation kept |
| §7(a)–(c) | 3.7(a)–(c) | same; only a Check's sentence (the parameter prec) changed |
| §8(a)–(c) | 3.8(a)–(c) | same; only the Needs line gained 2.4 (the filed route's "by Total"), the filed citations kept |
