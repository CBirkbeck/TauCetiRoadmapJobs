# Review of CohomologyComparisonsPartII (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6ea8844` (0 lines), so this round re-resolved its PadicPeriodRings citations against that roadmap as this head now divides it, and read the pull request's title and description against the folder's change. Every cited section (§§3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 7.1, 7.4) still exists and still states what the `period-rings` contract consumes; the description's account of the consumer repairs agrees with the two changed lines of this folder. Accepted with no finding, no small correction and one format note (carried, on untouched text); the human reviewers' decision on the PadicPeriodRings numbering was applied.

## N01 — Untouched text: the `period-rings` contract cites its sources by lines of a text extraction

README line 895 (and line 829) give "EN line 299–308" and "MathlibBDeRhamReview line 55, … line 79, … line 92", which a reader holding the paper or the Mathlib file cannot resolve. The published locator already stands beside the first (EN §2.2, p. 7); the declaration names `BDeRhamPlus`, `BDeRham` and their file would replace the second. The same style runs through the README on `main`; this is a remark for a separate pull request.

## Previous findings

The previous report (of `6ea8844`) had no finding (no R01, …); its one other remark is accounted for here.

- N01 (format note) — not repaired (untouched text): "(MathlibBDeRhamReview line 55, MathlibBDeRhamReview line 79, MathlibBDeRhamReview line 92)" and "EN line 299–308" remain at line 895; written again as N01 above.

## Verified sound

| Statement | Instance tried | Values computed on each side | Result |
|---|---|---|---|
| Scope sentence (line 808) and contract `period-rings` (line 895): PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 7.1, 7.4 | Each of the 11 ids against the PadicPeriodRings README at this head, which changed by 285 lines since `6ea8844` | 3.1–3.3 `B_dR^+`, topology, `t`, graded; 4.1–4.3 PD envelope, universal property, `A_cris`; 5.1 `B_cris`, φ, embedding; 5.5 `B_st`, N; 5.6 topologies; 7.1 fixed fields; 7.4 sequence | All 11 ids exist with these subjects; headings of 3.x, 4.x, 5.1, 5.5, 5.6, 7.1, 7.4 unchanged since `6ea8844`. |
| Contract clauses against the cited sections | Clause by clause | `A_cris`: 4.3, 5.1. `B_cris`, φ(t)=pt, injective `B_cris→B_dR`, pulled-back filtration: 5.1. `B_st`, monodromy, branch-dependent `B_st→B_dR`: 5.5. `t`, Tate twist: 3.3, 4.3. Rational sequence: 7.4 | Every clause has a provider; the integral Fontaine–Messing sequences remain the declared gap. |
| Nφ=pφN on `B_st` (supplier §5.5: `N_p(u)=−1`, `φ(u)=pu`, `N=eN_p`) | u; u²; N=eN_p with e=2 | u: N_pφ(u)=N_p(pu)=−p; pφN_p(u)=pφ(−1)=−p. u²: −2p²u on both sides. e=2: −2p on both sides | Holds; a wrong `φ(u)=u` gives −1 against −p. |
| Lattices of the two period maps: ℤ_p(r) for 0≤r≤p−2, `L_EN(r)` for r≥0 (EN §2.2, p. 7) | p=2; p=3, r=4; p=5, r=7 | p=2: only r=0. p=3, r=4: a=2, b=0, p^a·a!=18. p=5, r=7: a=1, b=3, p^a·a!=5. EN line 299 (range), EN line 306 (lattice) | Agrees with the source. |
| Old citation on `main`, "§§3,4.1–4.3", against the description's migration table | Old §3 and old §§4.1–4.3 translated by subject | Old §3 → new 4.1–4.3; old 4.1 → 3.1–3.3, 5.1–5.6; old 4.2 → 6.1–6.3; old 4.3 → 7.1–7.4. Head keeps 11 of these, drops 5.2–5.4, 6.1–6.3, 7.2–7.3 | Narrowing only; `A_max`, `B_max`, `D_cris`, `D_st`, `D_dR` occur 0 times in this folder. |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6ea8844`.

- Source locators checked against the text: 2 (EN §2.2 heading at EN line 276; the two period maps at EN line 299–308). The seeded sample targets all lie outside the changed and affected passages (the folder did not change).
- Library declarations opened: none; no library citation changed, and `Suggested.lean` declares nothing (no signature to compare, no padding probe to run).
- Cross-roadmap citations resolved: 11 section ids of PadicPeriodRings at this head (this pull request's own revision of that roadmap), with the text of each cited section read.
- Record against the merge base `e13c39f`: 4 lines of the README changed (2 insertions, 2 deletions), both citation lists; no layer or heading removed, renamed or added; 0 Lean declarations changed.
- Automatic checks: the worker's run passed on this head. Dependency check rerun: `depcheck: 45 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; one `import Mathlib`, no `set_option`, no `sorry`.
- Pull request text: title and description read against this folder's change and the head. "eight layers with 42 numbered sections" (counted: 6+9+8+3+3+6+3+4=42), the eight layer titles, "Based on upstream main e13c39f" (the merge base) and "References are narrowed where the consumed input is clear" all agree with the head; the migration table translates this folder's old citation as the head has it. No sentence contradicted for this folder; the 48 files the pull request changes all lie in the roadmap folders it owns.
- Declared gaps: `period-rings` keeps its slug, supplier and `needs` sentence. The two open tree-wide citation and sectioning pull requests conflict with this one only in other folders, whose reviews cover the order.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, PadicHodgeTheory (the third list is empty) and PadicPeriodRings; the field period rings and the rational fundamental sequence are owned by PadicPeriodRings and cited here; nothing shared.

Source independence: changed passages only; the folder has no changed passage since `6ea8844`, so 0 new passages were compared; largest share AM, 93 of 382 line locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the README's purpose is the classical rigid and logarithmic syntomic comparison theorems: Besser (2000) rigid syntomic regulators, Fontaine–Messing period maps as in Ertl–Nizioł (2016) and Colmez–Nizioł (2015), Nekovář–Nizioł (2013), and the Asakura–Miyatani (2020) relative filtered Frobenius category; rests on the README's sources.

## Not verifiable

- Whether the positive-Taylor Hyodo–Kato monodromy of §5.1 here equals `e·N_p` or its negative in the supplier's normalisation was not computed: no changed line touches it and the relation Nφ=pφN is insensitive to the sign.
- The description's counts for the whole pull request (977 roadmaps validated, 2,326 external citations resolved, 406 open pull requests audited) were not recomputed; they do not concern this folder.
- BesserII remains settled as uncertified; no changed line uses it.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone reports the pull request's 47 files in its other roadmap folders as changes outside the folder; they are the pull request's own folders, each with its own review. The lead that "HuberKings §2.2" (README line 216) names no roadmap is a source key, not a roadmap citation.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the PadicPeriodRings numbering was applied: this folder's two citations were checked by subject against the new sections (README lines 808 and 895), not against the numbers of main.
