# Review of PhiGammaModulesAndIwasawaCohomology (pull request #3027 at ff48142)

**Verdict:** accepted

**Summary.** An incremental re-review of the 113 lines changed since `9b33c79`. The change takes the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` out of §6.0 into a new §6.4a after Berger's comparison, puts the one statement of §6.4 that uses §6.2 into a new §6.4b, and states §6.4 (1)–(2) over `F = W(k)[1/p]` with `k` perfect; this wider base is the standing hypothesis of both of Berger's papers, checked in their texts, and the Needs lines of Layer 6 now have no cycle. Both small corrections of the previous review are repaired. No finding. Accepted, with one small correction and three format notes, none blocking; one fact about the record of §6.0 is noted for the human reviewers.

## C01 — The heading of §6.0 changes its words and no anchor line keeps the old one

On `main` the heading is "6.0 Wach modules and filtered crystalline reduction"; at this head it is "6.0 Wach modules" (line 2493), so a link to the old heading's anchor no longer lands on the section. No roadmap on `main` or at an open head links to that anchor today (searched for `wach-modules-and-filtered`), so nothing breaks now. A line `<a id="60-wach-modules-and-filtered-crystalline-reduction"></a>` before the heading would keep the old anchor.

## N01 — The overview (lines 55–56) cites §§6.4–6.6 by number, the only section numbers in the guide to the layers

"Layer 6 also compares Wach modules with `D_cris` over the open disc and proves Wach's crystallinity criterion" would say the same. Form only; carried from the previous review.

## N02 — Untouched text: the reference key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With Wach-1996 beside it a reader may take the 2004 paper for joint work; a key such as Berger-2004 would avoid this, if the author wishes. Carried from the previous review.

## N03 — §6.4 still compares with §6.2 in two parentheses, though its Needs line no longer lists §6.2

The opening paragraph ("for `F = ℚ_p`, `E⊗B_rig,F^+` is the ring `B_rig,E^+` of §6.2", line 2695) and the statement ("for `F = ℚ_p` each weight of §6.2 occurs `[E:ℚ_p]` times", line 2702) are remarks that nothing in (1)–(2) uses. They could move to §6.4b, which is where the comparison with §6.2 now lives, or be marked as remarks only.

## Previous findings

The previous review (at `9b33c79`) had no finding. Its remarks at this head:

- C01 (§7.7 cites RigidAnalyticGeometry §§6.1–6.3 for coherent sheaves) — repaired, both Needs lines: "RigidAnalyticGeometry §§6.1–6.3 G-topologies, sheaves and rigid spaces; AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves."
- C02 (the description does not name §1.1a) — repaired: "the `*Needs:*` lines of §§1.1a and 7.7 cite AdicSpacesPartIII §§R3.2–R3.4 for coherent sheaves, not RigidAnalyticGeometry §§6.1–6.3, and its supplier contracts name Tau Ceti's `LinearMap.dualTransferEquiv`."
- N01 — not repaired (N01 above). N02 — untouched text, stands as N02 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4 (1)–(2) now for `F = W(k)[1/p]`, `k` perfect (was finite unramified `F/ℚ_p`) | the standing hypotheses and statements of Berger-Wach-2004 (arXiv v2) and Berger-diffeq (arXiv v3) | Limites: `k` perfect, `F = Frac W(k)` (lines 47, 120); inclusion and `Γ_F`-invariants for positive crystalline `V` of `G_F` (Prop. 2.5 there, line 291); divisors `∏(φ^{n−1}(q)/p)^{r_j} = (t/π)^{r_j}` (Prop. 2.7, Cor. 3.4). Diffeq: `k` perfect (line 57) | the wider base is the sources' own | none |
| §6.4, elementary divisors of `B_rig,F^+` over the wider `F` | `F` complete, discretely valued | Limites §1.4 (line 215–219) asserts Bézout and elementary divisors for `B_rig,F^+` under `k` perfect; a discretely valued complete `F` is spherically complete, as Lazard's theorem needs | holds | none |
| §6.4a filtered comparison (moved from §6.0, text unchanged) and its Check | `V = ℚ_p(−1)`, `n = πe_{−1}`; trivial lattice | `φ(n) = φ(π)e_{−1} = q·n`, so `Fil¹N = N` and `Fil¹(N/π) = N/π`; weight `1`, `Fil¹D_cris = D_cris`: equal. `γ(n) = (γ(π)/π)χ(γ)^{−1}n ≡ n mod π`. Trivial: `φ(1) = 1`, jump `0` only | agree | none |
| §6.4 Check "`t` must be inverted", now citing §6.4a's Checks | `V = ℚ_p(−1)` | `d = te_{−1} = (t/π)·πe_{−1}`, `t/π = ∏φ^{s−1}(q)/p`, exponent `1` = weight `1`; the cited Check has `n = πe_{−1}` | pointer resolves | none |
| §6.4b (split from §6.4's API) | `F = ℚ_p`, `p` odd | statement and Needs (§6.2 definitions, §6.4 ring, §6.0 module) as the removed API bullet and Needs clause had them | same statement | none |
| Layer 6 build order from the Needs lines | every Needs line of 6.0–6.6 read | edges: 6.4→6.0; 6.4a→6.0, 6.4; 6.1→6.0, 6.4a; 6.2→6.0, 6.1, 6.4a; 6.3→6.0, 6.2; 6.4b→6.2, 6.4, 6.0; 6.5→6.4, 6.0; 6.6→6.0, 6.4a. Order 6.0, 6.4, 6.4a, 6.1, 6.2, 6.3, 6.4b, 6.5, 6.6 | acyclic (before: 6.0→6.4→6.2→6.0) | none |
| §7.7 Needs (two lines) | sections opened at this head | AdicSpacesPartIII R3.2 "glueing squares and Kiehl's theorem", R3.3 "operations, coherent ideals and finite algebras", R3.4 "quasi-Stein spaces"; RigidAnalyticGeometry 6.1–6.3 G-sites, classical presentation, relative compactness | resolve; gloss matches | none |

The rows for the statements the change does not touch stand as in the previous review, of `9b33c79`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.0 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes | yes: de Rham and crystalline period rings (Layers 3, 5), period functors (6.1–6.3), regularity and comparison predicates (7.1–7.4) | clause unchanged; the line lost its §6.4 item |
| §6.4 | PadicPeriodRings, the same sections | yes | yes, as above | clause unchanged; the line lost its §6.2 item |
| §6.4a | PadicPeriodRings, the same sections | yes | yes, as above | new section, `main`'s clause of §6.0 |
| §6.6 | PadicPeriodRings, the same sections | yes | yes: crystalline representations (7.3) | clause unchanged; §6.4a added for the filtration |
| §7.7 | RigidAnalyticGeometry §§6.1–6.3 | yes | yes: G-sites and sheaves, the classical presentation, relative compactness | gloss changed by this head |
| §7.7 | AdicSpacesPartIII §§R3.2–R3.4 | yes | yes: Kiehl's theorem and coherent sheaves, operations, quasi-Stein spaces | added by this head |

- The change: 113 lines of the README (Layer 6 and the two Needs lines of §7.7); `Suggested.lean` is unchanged. Statement text moved from §6.0 to §6.4a and from §6.4 to §6.4b was compared with the removed lines: no sentence, API bullet or Check was lost.
- Source locators checked against the text: 5 (Berger-Wach-2004 standing hypothesis, the inclusion, the elementary divisors, §1.4 on `B_rig,F^+`; Berger-diffeq standing hypothesis). The arXiv text numbers its statements 2.5, 2.7, 3.4 where the README gives the published II.2.1, II.3.1, III.2.1; the published numbers are unchanged by the diff and were not re-read.
- Cross-roadmap citations resolved: 6 rows above. Citers of §6.0 across the tree (CongruenceModulesOfThetaLifts, WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, AutomorphicGaloisRepresentations, ModularIwasawaMainConjectures, PadicHodgeRegulators, PadicHodgeTheory) read: every one that uses the filtered comparison cites §6.4a at this head; the others use the Wach module, its uniqueness, height or twist, which stay in §6.0.
- Record: Layer 6 keeps its id and title; §6.0 keeps its id; no layer or section removed or renumbered.
- Pull request text: the description states the split (§6.4a, §6.4b, the retitled §6.0, the base `F = W(k)[1/p]` of §6.4, and the citing sections); nothing the head contradicts.
- Outside the folder: every file the pull request changes lies in a roadmap folder that is the pull request's own, or in a family index of one.
- Automatic checks: all passed for this folder. Dependency check output: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning; the file is unchanged, so the one-tactic probe was not repeated.

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, AInfCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (the change adds no object; §§6.4a and 6.4b restate text this roadmap already had). The one other open pull request that touches this roadmap (marking the core roadmaps) merges cleanly with this head.

Source independence: changed passages only; 3 passages (the opening of §6.4, §6.4a, §6.4b) compared with 2 sources (Berger-Wach-2004, Berger-diffeq), none shared; largest share KPX, 90 of about 120 keyed mentions; contents not compared again: the change adds two sections inside Layer 6 and adds, removes or reorders no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao; Layer 6's Wach modules (Wach 1996, Berger 2004) underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). Rests on the README's References and on Berger's and Wach's texts as read.

## Not verifiable

- The published numbering of Berger-Wach-2004 (Propositions II.2.1, II.3.1, III.2.1, Theorem III.4.4): the text read is the arXiv version, numbered differently; the statements were found there, the published numbers were not re-read this round.
- The source locators of the sampled sections outside the change (0.2, 1.0b, 1.0c, 1.2, 3.2, 3.4a, 4.2, 5.6, 6.3, 7.2a, 7.3, 7.4, 7.5, 7.8) were not re-read.

Automatic checks set aside as false positives: a rerun of the checks on the whole pull request reports the other roadmap folders it changes as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- §6.0 on `main` is "Wach modules and filtered crystalline reduction"; this head keeps §6.0 for the Wach modules and states the filtered comparison, with its API bullet and two Checks unchanged, as the new §6.4a. Nothing is deleted; §6.0 points to §6.4a.
- The decision on published theorems leaving the family's roadmaps was applied: §§6.4–6.6 and 6.4a here state what the `Corollary of` lines of WachLatticesOverTheCyclotomicTower 6.4 and 6.5 cite.
