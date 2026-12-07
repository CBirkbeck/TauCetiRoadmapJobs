# Review of CohomologyComparisonsPartII (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `ffd6ddd`. The two changed passages (the ownership sentence of the scope section and the `period-rings` supplier contract) replace the citation "PadicPeriodRings §§3,4.1–4.3" by the sections that hold the same content in the PadicPeriodRings layout of this pull request; every cited section exists at this head and the mapping is faithful, the Frobenius and monodromy conventions of the contract agree with the supplier's, and no statement, layer or Lean declaration changes. Accepted with no finding; one small correction and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The `period-rings` contract now consumes sections whose content its interface sentence does not use

The contract's interface asks for `A_cris`, `B_cris`, `B_st`, their embeddings into `B_dR`, filtrations, `t`, Frobenius, monodromy and the fundamental sequences, but its last sentence (README line 895) consumes "PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4". At this head §§5.2–5.4 are the maximal period rings `A_max`, `B_max` and their tensor embeddings, §§6.1–6.3 the invariant functors `D_cris`, `D_st`, `D_dR`, and §§7.2–7.3 regularity and crystallinity criteria; none of these occurs in the interface, and §7.2–7.3 bring the Tate–Sen layer with them. The list is a correct transcription of the former "§§3,4.1–4.3" (old §3 is now §§4.1–4.3; old §4.1 is §§3.1–3.3 and 5.1–5.6; old §4.2 is §§6.1–6.3; old §4.3 is §§7.1–7.4), so nothing is false, but an implementer of Layer 4 is told to wait for more than is used.

The supplier is now divided finely enough to say what is used: §§3.1–3.3, 4.1–4.3, 5.1, 5.5 and 7.4 cover the interface as written (with §5.6 if the topologies are wanted, and §7.1 for the constant embeddings). Narrowing the list in the contract, and in the matching ownership sentence at line 808 if desired, would do it.

## N01 — "EN §§2.2" has a doubled section sign before a single section

The change turns "EN §2.2" into "EN §§2.2" twice in the `period-rings` contract (README line 895); the locator is one section, EN §2.2, p. 7. Write "EN §2.2".

## N02 — Untouched text: the `period-rings` contract cites its sources by lines of a text extraction

README line 895 (and line 829) give "EN line 299–308" and "MathlibBDeRhamReview line 55, … line 79, … line 92", which a reader holding the paper or the Mathlib file cannot resolve. The published locator already stands beside the first (EN §2.2, p. 7); the declaration names `BDeRhamPlus`, `BDeRham` and the file would replace the second. The same style runs through the README on `main`; this is a remark for a separate pull request.

## Verified sound

### Previous findings

The previous review (of an earlier head, before the roadmap merged) accepted with no finding and recorded R01–R05 of its predecessor as repaired; the present change touches none of those passages (`Suggested.lean` still opens `module`, `import Mathlib`; §§2.1–2.2 are unchanged), so they stand as repaired.

### Adversarial table

| Statement | Instance tried | Values computed on each side | Result |
|---|---|---|---|
| Scope sentence, line 808: "PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 own coefficient period rings, embeddings and fundamental identities" | Each cited id against the PadicPeriodRings README at this head and at `ffd6ddd` | Head: 3.1–3.3 de Rham rings; 4.1–4.3 principal PD envelope and `A_cris`; 5.1–5.6 crystalline, maximal, `B_st`, topologies; 6.1–6.3 functors; 7.1–7.4 fixed fields to fundamental sequence. Base §3 = envelope, §4.1 carriers, §4.2 functors, §4.3 fixed fields | All 19 ids exist; old → new mapping faithful; that roadmap's scope section claims the same ownership (Layers 3–7). |
| Contract `period-rings`: φ(t)=pt and Nφ=pφN on `B_st` | Supplier §5.5 at head: `B_st=B_cris[u]`, N_p(u)=−1, φ(u)=pu; tested on u and u² | u: Nφ(u)=N(pu)=−p; pφN(u)=pφ(−1)=−p. u²: Nφ(u²)=N(p²u²)=−2p²u; pφN(u²)=pφ(−2u)=−2p²u. §5.1: φ(t)=pt | Relation holds for N_p and for N=eN_p (it is homogeneous in N, so it does not fix the sign; unchanged text). |
| Contract `period-rings`: embeddings into `B_dR`, induced filtrations, Frobenius on `A_cris` | Supplier §§5.1, 5.5 at head | §5.1: `A_cris→B_dR^+`, injective `B_cris→B_dR`, filtration by pullback, Witt Frobenius on `A_cris` with φ(ξ)∈(p,ξᵖ); §5.5: `B_st→B_dR` after a branch of log | Each clause of the interface has a section among those cited; the integral Fontaine–Messing sequences are the declared gap. |
| Contract `period-rings`: lattices ℤ_p(r) for 0≤r≤p−2 and L_EN(r) for r≥0 (EN §2.2, p. 7) | p=2; p=3, r=4; p=2, r=2 | p=2: range is r=0 only. p=3, r=4: a=2, p^a·a!=18. p=2, r=2: a=2, p^a·a!=8. EN line 299 (0≤r≤p−2), line 306 (denominator p^a·a!, r=(p−1)a+b), printed page 7 at line 273 | Agrees with §4.1 here (1/18, 1/8) and with the source. |
| §4.2 period morphisms (affected: *Needs* the contract) | Source at EN line 299–308, 326–329 | α_r for 0≤r≤p−2 into the ordinary twist; α̃_r for all r≥0 into the modified twist; composite with S′→S | Statement unchanged and consistent with the contract as cited. |

- Source locators checked against the text: 3 (EN §2.2 at line 276; the two period maps at line 299–308; printed page 7 at line 273). The other seeded sample targets lie outside the changed and affected passages.
- Library declarations opened: none; the change adds no library citation and `Suggested.lean` declares nothing (no signature to compare, no padding probe to run).
- Cross-roadmap citations resolved: 19 section ids of PadicPeriodRings at this head (the pull request's own revision of that roadmap), plus the four base ids they replace; `Suggested.lean` cites no PadicPeriodRings section.
- Record against the merge base: no layer or heading removed, renamed or added; 0 Lean declarations changed.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 48 roadmaps, 216 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on `main` and earlier in the merge order.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; one `import Mathlib`, no `set_option`, no `sorry`.
- Pull request text against this folder's change: "updates the affected citations across the roadmaps" describes it; no sentence contradicted. Every file changed outside the folder lies in a roadmap folder the pull request owns. The two open pull requests that cite sections tree-wide leave this README's PadicPeriodRings citations as on `main` and conflict with this one only in other folders, whose reviews cover the order.
- Declared gaps: `period-rings` keeps its slug, supplier and `needs` sentence word for word; only its section list changed.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, PadicHodgeTheory (the third list is empty) and PadicPeriodRings; the field period rings, their functors and the rational fundamental sequence are owned by PadicPeriodRings and cited here; nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (EN), none shared (both are section lists and an unchanged interface sentence); largest share AM, 93 of 382 line locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the README's purpose is the classical rigid and logarithmic syntomic comparison theorems: Besser (2000) rigid syntomic regulators, Fontaine–Messing period maps as in Ertl–Nizioł (2016) and Colmez–Nizioł (2015), Nekovář–Nizioł (2013), and the Asakura–Miyatani (2020) relative filtered Frobenius category; rests on the README's sources.

## Not verifiable

- Whether the positive-Taylor Hyodo–Kato monodromy of §5.1 here equals `e·N_p` or its negative in the supplier's normalisation was not computed: the changed lines do not touch it and the contract's relation Nφ=pφN is insensitive to the sign.
- BesserII remains settled as uncertified; no changed line uses it.

## Source issues

- none

## For the human reviewers

- none
