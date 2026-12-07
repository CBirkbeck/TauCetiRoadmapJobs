# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. The five changed lines re-point this roadmap's citations of PadicPeriodRings to the new section numbers; each was read against PadicPeriodRings as this pull request leaves it, and the §0.5 source locators against HKI. One finding: the sentence of §0.5 that states the p-adic application was renumbered in its first half only, so its second half now cites the divided-power envelope sections for the cyclotomic action on `t` and the fixed embedding. One small correction, not blocking; nothing is left for a human to decide.

## R01 (P2) — The p-adic application of §0.5 cites PadicPeriodRings §§4.1 and 4.3 for `gamma(t)=chi_cyc(gamma)t` and the fixed embedding, and after this pull request those sections are the principal divided-power envelope

An implementer who follows the citation finds neither fact, and these are exactly the two hypotheses of the fixed-point assertion (`gamma(t)=chi(gamma)t` and the Γ-fixed restriction of the coefficient section) that the application has to discharge. In §0.5 (`README.md` line 143) the changed sentence reads "PadicPeriodRings §§2.1–2.8 gives C^Gamma=K0 and the vanishing of every nonzero cyclotomic twist; §§4.1 and 4.3 give gamma(t)=chi_cyc(gamma)t and the fixed embedding K0→R." The second clause still has the numbering of `main`, where §4.1 was the period carriers and §4.3 the fixed fields. At this head PadicPeriodRings §4.1 is "The principal algebraic divided-power envelope" and §4.3 is "Completion and the integral logarithmic period" (the convergence of `log[ε]` in `A_cris`); neither states the Galois action on `t` in `B_dR+` nor an embedding `K→B_dR+`. The facts are now in §3.3 (`g(t)=χ(g)t`, `t` a uniformizer), §3.1 (construction of the constant embedding `K→B_dR+` lifting `K→C_K`) and §7.1 (that embedding is `G_K`-fixed). The supplier-contract paragraph of the same roadmap (line 2080) already cites these correctly.

Smallest change: replace "§§4.1 and 4.3 give" by "§3.3 gives gamma(t)=chi_cyc(gamma)t, and §§3.1 and 7.1 give the fixed embedding K0→R".

## C01 — The *Needs:* line of §0.5, the Layer 0 Dependencies bullet and the "Consumed sections" line list PadicPeriodRings §§5.1–5.6 and 7.2–7.4, which §0.5 does not use

The three lines (157, 167, 2082) now read "§§2.1–2.8; §§3.1–3.3, 5.1–5.6; §§7.1–7.4", while the contract paragraph directly above the last of them consumes only §§2.1, 2.8, 3.1–3.3 and 7.1, and that is all the statement and route of §0.5 use: the completed field and its action, `tateSen_H0`, the de Rham ring with `t`, and the fixed constant embedding. §§5.1–5.6 are the crystalline, maximal and semistable rings and §§7.2–7.4 are regularity, crystallinity criteria and the fundamental exact sequence. They come from mapping the old §4.1 and §4.3 wholesale. As written, an implementer of §0.5 appears blocked behind the crystalline layer (§7.1's own prerequisite on §§5.1–5.6 is PadicPeriodRings' business, for its `B_cris` fixed field, not this roadmap's). Would the three lines read "PadicPeriodRings §§2.1, 2.8, 3.1–3.3 and 7.1", matching the contract paragraph?

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §0.5 p-adic application, first clause (line 143) | PadicPeriodRings §2.1, §2.8 at this head; `K=Q_p`, `p=2,3` | §2.1: completion `C_K` with continuous `G_K`-action; §2.8 item 1: `H⁰(G_K,C)=K`, `H⁰(G_K,C(i))=0` for `i≠0`; README: `C^Gamma=K0`, twists vanish | Agrees |
| §0.5 p-adic application, second clause (line 143) | PadicPeriodRings §4.1, §4.3, §3.1, §3.3, §7.1 at this head | §4.1: PD envelope `D⊂A[1/p]`; §4.3: `A_cris`, `log[ε]` converges; `g(t)=χ(g)t` is in §3.3; `K→B_dR+` in §3.1, fixed in §7.1 | R01 |
| Contract paragraph (line 2080) | §§2.1, 2.8; §§3.1–3.3; §§3.1, 7.1; `tateSen_H0` | §2.8 names `tateSen_H0`, declared in PadicPeriodRings `Suggested.lean`; §3.1 action, §3.3 uniformizer and `grⁱ≃C_K(i)`; §7.1 fixed embedding with composite `K→C_K` | Agrees |
| *Needs:* of §0.5, Dependencies, Consumed sections (lines 157, 167, 2082) | each cited range against the head's headings | §§2.1–2.8, 3.1–3.3, 5.1–5.6, 7.1–7.4 all exist; §§5.1–5.6 and 7.2–7.4 used by no sentence of §0.5 | C01 |
| §0.5 Check, Tate lattice (untouched, cites the changed supplier) | `L=t^aR`, `K0=Q_p` | `g(t^a)=χ(g)^a t^a`, a unit multiple, so `t^aR` is invariant; `t^(i+a)R∩R` maps nontrivially to `C` iff `i+a≤0`: jump `−a` on both sides | Holds |
| §0.5 fixed-point hypothesis against the supplier | `m≠0`, `C(χ^m)` | README requires `C(chi^m)^Gamma=0`; §2.8 gives `H⁰(G_K,C(m))=0`; `m=0` gives `K`, matching `kGamma=K0` | Agrees |
| §0.5 locators, HKI Proposition 3.1.7 and Example 3.1.10 | HKI lines 1043–1051, 1083–1087; printed pp. 22–23 | 3.1.7(1): adjoint weights ≤1 gives a bijection; (2): invariants are `Fl(K)` under an infinite-order character; 3.1.10: `C` the completion of `K̄`, `G=Gal(K̄/K)` | Agrees |

- Previous review (of the pull request that added the roadmap): no finding, so nothing to check for repair.
- Source locators read against the text: 2 (HKI Proposition 3.1.7, Example 3.1.10); of the seeded sample only §0.5 falls in changed or affected text.
- Cross-roadmap citations resolved: 5 changed lines, 9 section ranges, each against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head and at the merge base.
- Library declarations opened: none needed; `tateSen_H0` read in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 50 roadmaps, 243 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. PadicPeriodRings is on main and earlier in the merge order.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; the file is unchanged, declares nothing, has the single `import Mathlib` and no `set_option`, so there is nothing for the one-tactic probe or a `#check` comparison.
- Record against the merge base: 0 headings removed or added, no layer or item removed or renumbered, no declaration changed. No change outside `TauCetiRoadmap/`; the other changed folders are the pull request's own.
- Pull request text: the title and description are about PadicPeriodRings and say the affected consumer citations were updated; that agrees with this folder's change. The other open revision that conflicts with this pull request does not change these five lines (it keeps the numbering of `main` there).
- Downstream use: not repeated (a review of a change; no statement of the roadmap changes).

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared (the change adds no object; the first two cite this roadmap as a consumer or source, the third's admissible pairs are the weakly admissible `(b, μ)`).

Source independence: changed passages only; 5 passages compared with 1 source (HKI at Proposition 3.1.7 and Example 3.1.10), none shared, the changed text being section numbers; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap formalises the admissible pairs and p-adic Hodge structures of Howe–Klevdal (2023), parts I and II, towards the transcendence of the de Rham lattice and the bi-analytic Ax–Lindemann theorem; this rests on the README's summary and sources HKI and HKII.

## Not verifiable

- The description's account of how the pull request was validated ("Checked parsed consumer citations … all resolve") is history; for this folder the head shows one citation that resolves to a section of another subject (R01).

## Source issues

- none

## For the human reviewers

- none
