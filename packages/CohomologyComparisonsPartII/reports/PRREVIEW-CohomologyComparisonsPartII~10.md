# Review of CohomologyComparisonsPartII (pull request #4656 at 6ea8844)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `a7a9df2`: the scope sentence and the `period-rings` supplier contract now consume PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 7.1 and 7.4 only, and the doubled section sign in the EN locator is gone. Each cited section exists at this head and together they cover every clause of the contract's interface sentence; no statement, layer or Lean declaration changes. Accepted with no finding; no small correction and one format note (carried, on untouched text), not blocking; nothing is left for a human to decide.

## N01 — Untouched text: the `period-rings` contract cites its sources by lines of a text extraction

README line 895 (and line 829) give "EN line 299–308" and "MathlibBDeRhamReview line 55, … line 79, … line 92", which a reader holding the paper or the Mathlib file cannot resolve. The published locator already stands beside the first (EN §2.2, p. 7); the declaration names `BDeRhamPlus`, `BDeRham` and their file would replace the second. The same style runs through the README on `main`; this is a remark for a separate pull request.

## Previous findings

The previous report (of `a7a9df2`) had no finding (no R01, …); its other remarks are accounted for here.

- C01 (small correction) — repaired: "Consume PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 7.1 and 7.4, with the integral Fontaine–Messing coefficient sequences"; the scope sentence at line 808 carries the same list.
- N01 (format note) — repaired: both occurrences now read "EN §2.2"; no "§§2.2" remains in the README.
- N02 (format note) — not repaired (untouched text): written again as N01 above.

## Verified sound

| Statement | Instance tried | Values computed on each side | Result |
|---|---|---|---|
| Scope sentence, line 808: PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 7.1, 7.4 "own coefficient period rings, embeddings and fundamental identities" | Each of the 11 ids against the PadicPeriodRings README at this head | 3.1–3.3 de Rham rings, topology, `t`; 4.1–4.3 principal PD envelope, completion; 5.1 `A_cris`, `B_cris`, φ, embeddings; 5.5 `B_st`; 5.6 topologies; 7.1 fixed fields; 7.4 fundamental sequence | All ids exist; each named kind of object has a section in the list. |
| Contract `period-rings`, interface clauses against the narrowed list | Clause by clause | `A_cris`: 4.3, 5.1. `B_cris`, Frobenius, φ(t)=pt, `B_cris→B_dR`, pulled-back filtration: 5.1. `B_st`, N, `B_st→B_dR`: 5.5. `t`, Tate twist: 3.3, 5.1. Rational fundamental sequence: 7.4 | Every clause has a provider among the cited sections; the integral Fontaine–Messing sequences remain the declared gap. |
| Contract `period-rings`: Nφ=pφN on `B_st` (supplier §5.5: N_p(u)=−1, φ(u)=pu) | u and u² | u: Nφ(u)=N(pu)=−p; pφN(u)=pφ(−1)=−p. u²: N(p²u²)=−2p²u; pφ(−2u)=−2p²u | Holds; §5.5 at this head is unchanged in these formulas. |
| Dropped sections §§5.2–5.4, 6.1–6.3, 7.2–7.3 | Search of README and `Suggested.lean` for `A_max`, `B_max`, `D_cris`, `D_st`, `D_dR` | 0 occurrences of any of them in either file | Nothing in this roadmap uses what the dropped sections own. |
| Locator "EN §2.2, p. 7" with lattices ℤ_p(r) for 0≤r≤p−2 and L_EN(r) for r≥0 | p=2; p=3, r=4 | p=2: only r=0. p=3, r=4: a=2, b=0, denominator p^a·a!=18. EN line 276 (§2.2), line 273 (printed page 7), line 299 (range), line 306 (lattice) | Agrees with the source. |

The rows of the previous review for untouched statements stand as in that review, of `a7a9df2`.

- Source locators checked against the text: 3 (EN §2.2 heading at EN line 276; printed page 7 at EN line 273; the two period maps at EN line 299–308). The seeded sample targets all lie outside the changed and affected passages.
- Library declarations opened: none; the change adds no library citation, and `Suggested.lean` declares nothing (no signature to compare, no padding probe to run).
- Cross-roadmap citations resolved: 11 section ids of PadicPeriodRings at this head (this pull request's own revision of that roadmap); its changes since `a7a9df2` (canonical names `ACris`, `BCrisPlus`, `BCris` in §5.1, envelope wording in Layer 4) keep every cited id and its subject.
- Record against the merge base: no layer or heading removed, renamed or added; 0 Lean declarations changed.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 48 roadmaps, 216 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; one `import Mathlib`, no `set_option`, no `sorry`.
- Pull request text: the description's sentence that this roadmap's "reviewed coefficient prerequisites were narrowed and the EN §2.2 locators corrected" describes the change at this head; no sentence contradicted. No file changes outside the roadmap folders the pull request owns. The two open tree-wide citation and sectioning pull requests conflict with this one only in other folders, whose reviews cover the order.
- Declared gaps: `period-rings` keeps its slug, supplier and `needs` sentence; only the section list and the section sign changed.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, PadicHodgeTheory (the third list is empty) and PadicPeriodRings; the field period rings and the rational fundamental sequence are owned by PadicPeriodRings and cited here; nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (EN), none shared (both are section lists beside an unchanged interface sentence); largest share AM, 93 of 382 line locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the README's purpose is the classical rigid and logarithmic syntomic comparison theorems: Besser (2000) rigid syntomic regulators, Fontaine–Messing period maps as in Ertl–Nizioł (2016) and Colmez–Nizioł (2015), Nekovář–Nizioł (2013), and the Asakura–Miyatani (2020) relative filtered Frobenius category; rests on the README's sources.

## Not verifiable

- Whether the positive-Taylor Hyodo–Kato monodromy of §5.1 here equals `e·N_p` or its negative in the supplier's normalisation was not computed: the changed lines do not touch it and the relation Nφ=pφN is insensitive to the sign.
- BesserII remains settled as uncertified; no changed line uses it.

## Source issues

- none

## For the human reviewers

- none
