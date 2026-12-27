# FIX-RT-RestrictionToSynchronizedIntervalsPartV~1

Repair of red-team round 1 (passes a and b). Pass a raised no finding (C01, C02, N01, N02); pass b raised one finding (F01, P2) and C01–C04, N01, N02. Every finding and note has a section below. Files changed: `packages/RestrictionToSynchronizedIntervalsPartV/README.md`, `packages/RestrictionToSynchronizedIntervalsPartV/Suggested.lean` (module docstring only). `additions.json`, `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-RestrictionToSynchronizedIntervalsPartV~1b/F01 (P2) — applied

Change: 2.6(a) "share(p, a, a·num p) = 1" → "… = 1 for a > 0". Check "The full shell needs a > 0" added to 2.6. Conventions, Junk values: x/0 = 0 and log 0 = 0 in ℝˢ, so share(p, a, b) = 0 when a = 0 or b = 0.

Evidence: share(p, a, b) = log(b/a)/log p, with the internal logarithm (OAI26lib RC/VF/Spiral.lean, share: `hlog (b/a) / p.log`, OAI26lib line 25 of the Spiral extraction). At a = 0, b/a = 0/0 = 0 and log 0 = 0 (Mathlib's conventions, transferred to ℝˢ), so share(p, 0, 0) = 0 ≠ 1. The library carries the hypothesis: SliceOK.share_shell takes `0 < a` (same file, line 65), as SliceOK.shell does (line 38). For a < 0 the quotient is num p and the share is 1, so a > 0 is sufficient, not necessary; the README states it for a > 0, the library's form. Pattern search: every other clause of the README that evaluates a share or a shell already has a > 0 or SliceOK in its hypotheses (2.6(a) shell and slide clauses, 2.8(c) heat(a, a) = 0 "for a > 0", the arc ends of the Conventions witness and of the first Check of 2.8, which sit under SliceOK). No other occurrence needed a change.

## RT-RestrictionToSynchronizedIntervalsPartV~1a/C01 (small correction) — applied

Change: residue form of 2.6(b): "if num p is moderate at G, slope ∈ R and f(a, b) ≤ …" → "if num p is moderate at G, slope ∈ R, f(a, c) ≤ f(a, b) + f(b, c) whenever SliceOK(p, a, c) and a ≤ b ≤ c, and f(a, b) ≤ …".

Evidence: OAI26lib ER/Rebase/Spiral.lean, spiral_res, takes the argument `subadd` (extraction line 23). The third Check of 2.6 (f = 0 on short arcs, 1 otherwise, p = 3, slope 1/2) satisfies the old residue form's hypotheses and violates its conclusion (f(1, 3) = 1 > 1/2); it fails the new subadditivity hypothesis at (1, 2, 3). The one consumer of the residue form, the route of 2.8(e), already supplies subadditivity ("subadditive by (c)").

## RT-RestrictionToSynchronizedIntervalsPartV~1a/C02 (small correction) — applied

Change: Comparison of 1.2: "desc is the map of subquotient presentations of SpectralSequencesAndConvergence §1.1 (…), and the first clause of (b) is that section's pair of inclusions" → "desc is the induced map of Tau Ceti `TauCeti.SubquotientPresentation.mapInduced` (SpectralSequencesAndConvergence §1.2 uses such maps), and the inclusions f(U) ≤ V and f(L) ≤ K of (b) and (d) are its two hypotheses".

Evidence: SpectralSequencesAndConvergence §1.1 on main defines presentations and the order isomorphism onto [B, Z] only; the map induced on presentations appears in §1.2 (item "Naturality"). At the pinned Tau Ceti, TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean: `mapInduced` (line 868) takes `hZ : (Subobject.exists f).obj P.Z ≤ P'.Z` and `hB : (Subobject.exists f).obj P.B ≤ P'.B`, i.e. f(U) ≤ V and f(L) ≤ K; `mapInduced_unique` (882) and `mapInduced_comp` (914) exist. The filed citation of SpectralSequencesAndConvergence §1.1 (filed §2, Classification: presentations and the order isomorphism) stays where it was carried, in the Comparison of 1.1, which is accurate.

## RT-RestrictionToSynchronizedIntervalsPartV~1a/N01, RT-RestrictionToSynchronizedIntervalsPartV~1b/N01 (format note) — applied

Change: Conventions, "The family's filed texts cite" → "The other parts of the family cite"; table header → "Short numbers by which the family cites it"; Scope, "the short references of the family's filed texts" → "the short numbers by which the parts of the family cite each other".

Evidence: no other occurrence of "filed" remains in the README (searched).

## RT-RestrictionToSynchronizedIntervalsPartV~1a/N02, RT-RestrictionToSynchronizedIntervalsPartV~1b/C03 (format note, small correction) — disputed

Change: none (the notes apply at the port, when the five suppliers have a README the section check reads).

Evidence: both notes ask for the signed ids of HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII on the *Needs:* lines once those roadmaps have a README the section check can read, and both say so. Today none of the five is on main or in an open pull request: the worker's citation list for this round reports each as "no roadmap … on main or in an open pull request", and pass b reports that the signed form makes the section check print `UNRESOLVED: … no roadmap has that name`. The Dependencies paragraphs carry every id with its sign, which both passes checked section by section, and the Conventions sentence explains the form. Nothing in this package can make the signed form pass now; the change belongs to the port.

## RT-RestrictionToSynchronizedIntervalsPartV~1b/C01 (small correction) — applied

Change: Summary, cold balance: the surjectivity hypothesis is now quantified "for every G-small legal family (s_i) of pairwise apart live slots … at every width x whose residue … equals the residue sum", and the conclusion "for every such family and every width x". The `Suggested.lean` docstring states this headline with the same hypotheses and quantifier.

Evidence: 1.5(b) quantifies the surjectivity over every width and every legal family, and its third case applies it to the thinned family (t_i); OAI26lib ER/Rebase/Shrink.lean, Plates.cold_balance, quantifies `balanced` over all families. Recomputed (unit = 1, res μ = 0.3, 0.5, res x = 0.5): c = 0.625, thinned sum 0.5, rank 0.5 = min(0.5, 0.8), using the hypothesis at (t_i), not at (s_i).

## RT-RestrictionToSynchronizedIntervalsPartV~1b/C02 (small correction) — applied

Change: route of 2.9(e): after DigitPage (12), added DigitPage (7), v fixed by the projector arc(p, x, s.a)(s.b) (DigitPage (3); RestrictionSpacesOfStations §3.11), so cut(p, x, b)(v) ∈ Im_(res h)(Vy(b, p)); v, w′ ∈ bind(U, p, x) by 2.8(f), 2.7(b), (a); ey(w′) ∈ E by RestrictionSpacesOfStations §2.8(e). 2.9 needs RestrictionSpacesOfStations §3.11.

Evidence: OAI26lib ER/Rebase/PrefixSplit.lean, Sync.prefix_split (extraction lines 49–61): `u.arc` for v ∈ bind, rewriting by `ey_prefix_eq`, `cut_arc` and `(arc_on …).proj s.b).fixed vArc`, then `apply_mem_rollIm` twice. RestrictionSpacesOfStationsPartII §3.14 at its open head: (7) "x ≲ y, a > 0 and every b: cut(p, y, x)∘arc(p, y, a)(b) = arc(p, x, a)(b)∘cut(p, y, x)", here at y = s.t·log p, x = b (b ≲ x holds in the case h > 0), a = s.a > 0. RestrictionSpacesOfStations §3.11(b): P(x)∘P(y) = P(min(x, y)), so each value of a radial view is a projector.

## RT-RestrictionToSynchronizedIntervalsPartV~1b/C04 (small correction) — applied

Change: Downstream consumers, Part VII: "1.3(a), (c) and (d)" → "1.3 with (a)–(d)"; "2.6(d)" → "2.6(a), (c) and (d)"; "2.9 with (b)–(e)" → "2.9 with its Definition and (a)–(e)".

Evidence: Part VII's filed text (board, Owned elsewhere) names "Part V §§1(a)–(c), 2(a)–(d), 3(a)–(d), 4(a)–(b), 6(c)–(d)" and "§9 (Definition and (a)–(e))"; its package on the board cites 1.3(b) (products of frames) and 2.6(a) (the share is moderate) in its routes. Pattern: the 2.9 entry was widened the same way to the filed "Definition and (a)–(e)".

## RT-RestrictionToSynchronizedIntervalsPartV~1b/N02 (format note) — applied

Change: the sentence after the supplier-id table now ends "…, and the first Check of 2.10 uses HyperfiniteLengthCategories §4.13 (overspill)."

Evidence: HyperfiniteLengthCategories §4.13 ("Countable saturation, overspill, extension of sequences") is in that roadmap's accepted board design and in this README's supplier contracts.

## Checks

Elaboration (`lake env lean packages/RestrictionToSynchronizedIntervalsPartV/Suggested.lean`, run from the content checkout): exit 0, no output. The file declares nothing, so there is no `#check @name` comparison to make (done: nothing to compare; no binder changed).

Dependency check:

```
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.9 | RestrictionSpacesOfStations §3.11 | yes, open head of the roadmap | yes | (b) P(x)∘P(y) = P(min(x, y)), so the values of a radial view are projectors (the arc is one, RestrictionSpacesOfStationsPartII §3.14(3)) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes, open head of the roadmap | yes | (e) maps commute with rolls, so f(Im_t X) ≤ Im_t Y (already on the needs line) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head of the roadmap | yes | DigitPage (3), (7), (12) (already on the needs line) |
| 1.2 (Comparison) | SpectralSequencesAndConvergence §1.2 | yes, on main | yes | "Naturality": the map induced on presentations; comparison only, no input |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6(a) share(p, a, a·num p) = 1 for a > 0 | a = 1, p = 3; a = √3, p = 3; a = 0; a = −1 | log 3/log 3 = 1; log(3√3/√3)/log 3 = 1; log(0/0)/log p = 0; log(num p)/log p = 1 | holds for a > 0; fails at a = 0 only | hypothesis added; Check added |
| Junk value share(p, a, b) = 0 for a = 0 or b = 0 | (p, a, b) = (3, 0, 2), (3, 2, 0), (3, 0, 0) | log(2/0) = log 0 = 0; log(0/2) = log 0 = 0; log 0 = 0 | holds | Conventions sentence added |
| 2.6(b) residue form with subadditivity | f = [b > 2a], p = 3, slope 1/2; f = slope·res share; f = 0, slope ≥ 0 | f(1, 3) = 1 > 0 + 0 (excluded by the new hypothesis); equality in subadditivity and in the bound, conclusion with equality; 0 ≤ slope·res share | the counterexample is excluded; the true cases pass | none further |
| 1.2 Comparison (mapInduced) | k² → k², r = s presenting k as ⟨e₁⟩/0, f(e₁) = f(e₂) = e₁ | f(U) = ⟨e₁⟩ ≤ V = ⟨e₁⟩ (hZ), f(L) = 0 ≤ K = 0 (hB); induced map id = f′ of the first Check of 1.2 | agrees | none further |
| Summary cold balance (quantifier) | I empty; I one point at x = μ_s and x = 0; two slots res μ = 0.3, 0.5 with res x = 0.5, 1.2 | 0 = unit·min(res x, 0); unit·res μ_s and 0; thinned c = 0.625 gives rank 0.5, c = 2/3 gives res y = 0.8 and rank 0.8 | holds; the hypothesis is used at a second family | none further |
| 2.9(e) route steps | case h ≤ 0 (E = ⊤); case h > 0 with b ≲ x; DigitPage (7) at (y, x, a, b) = (s.t·log p, b, s.a, s.b) | Im_(res h) = Im_0 = ⊤ when res h ≤ 0; s.a > 0 and b ≤ b + h·s.b ≲ x, so (7) applies; P∘P = P(min(s.b, s.b)) = P | each step's hypotheses hold | none further |
| Part VII consumer list | filed Owned-elsewhere list; Part VII package citations | §§1(a)–(c), 2(a)–(d), 3(a)–(d), 4(a)–(b), 6(c)–(d), 7, 8(f), 9 (Definition, (a)–(e)), 10(c)–(d); package cites 1.3(b), 2.6(a) | the new list covers both | none further |

## Pattern search

- Hypothesis a > 0 on shells and shares: all occurrences checked (see F01); only 2.6(a) lacked it.
- Residue form used elsewhere: only in the route of 2.8(e), which already supplies subadditivity.
- SpectralSequencesAndConvergence citations: the Comparison of 1.1 (§1.1, presentations and the order isomorphism) is accurate and stays; the "Compared only" paragraph of the Scope ("which SpectralSequencesAndConvergence §1.1 plans", for `TauCeti.SubquotientPresentation`) is accurate and stays.
- "filed" in the README: none left.

## Beyond the filed text

- The hypothesis a > 0 on share(p, a, a·num p) = 1 (a correction, row below), the Check "The full shell needs a > 0", and the junk values x/0 = 0 and log 0 = 0 in ℝˢ in the Conventions.
- The explicit subadditivity hypothesis of the residue form of 2.6(b) (a correction, row below).
- The steps DigitPage (7), the projector fixing v, and the carrying of Im_(res h) in the route of 2.9(e) (the library's own steps), with RestrictionSpacesOfStations §3.11 on the needs line of 2.9.

## Maintainer notes

- No name another roadmap cites changed; no section was added, removed or renumbered.
- RestrictionToSynchronizedIntervalsPartVII cites 2.6(a) and 2.9(e); both still exist with their ids. Its routes use 2.6(a) for the moderacy of a share on an arc, unaffected by the new hypothesis a > 0 (an arc has a > 0).
- The five suppliers that are board designs only (see the N02/C03 section) still need their ids moved onto the needs lines at the port.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §6(a) (the clause "share(p, a, a·num p) = 1") | 2.6(a) | corrected: RT-RestrictionToSynchronizedIntervalsPartV~1b/F01 — filed "share(p, a, a·num p) = 1" (no hypothesis), now "share(p, a, a·num p) = 1 for a > 0"; false at a = 0 |
| §6(b) (residue form) | 2.6(b) | corrected: RT-RestrictionToSynchronizedIntervalsPartV~1a/C01 — filed "for num p moderate at G and slope ∈ R_G, f(a, b) ≤ slope·res share(p, a, b) on arcs with b ≤ 2a gives it on all arcs", now with the subadditivity hypothesis stated in the residue form; false without it (third Check of 2.6) |
| §9 (route of (e)) | 2.9(e), route | reworded: library steps added, statement unchanged |
| Scope (Part VII's use of Part V) | Downstream consumers | reworded: the clause list now follows Part VII's filed list |
