# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4656 at 34a16fd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `a7a9df2`. The one finding of the previous review (the p-adic application of §0.5 citing the divided-power envelope sections of PadicPeriodRings for the cyclotomic action on `t` and the fixed embedding) is repaired, and so is its small correction; the four changed lines were each read against PadicPeriodRings as this pull request leaves it, and the repair introduces no new problem. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: line 143 now reads "§3.3 gives gamma(t)=chi_cyc(gamma)t, and §§3.1 and 7.1 give the fixed embedding K0→R"; PadicPeriodRings §3.3, §3.1 and §7.1 at this head state exactly these facts.
- C01 — repaired: the *Needs:* line of §0.5 (line 157), the Layer 0 Dependencies bullet (line 167) and the "Consumed sections" line (line 2082) all read "PadicPeriodRings §§2.1, 2.8, 3.1–3.3 and 7.1", matching the contract paragraph at line 2080.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §0.5 p-adic application, first clause (line 143) | PadicPeriodRings §2.1, §2.8 at this head; `i=0`, `i≠0` | §2.1: `C_K` with continuous `G_K`-action, Ax–Sen–Tate fixed points; §2.8 `tateSen_H0`: `C(i)^{G_K}=K` for `i=0`, `0` otherwise; README: `C^Gamma=K0`, nonzero twists vanish | Agrees |
| §0.5 p-adic application, second clause (line 143) | PadicPeriodRings §3.3, §3.1, §7.1 at this head | §3.3: `t=log[ε]` uniformizer, `g(t)=χ(g)t`; §3.1: constant embedding `K→B_dR^+` lifting `K→C_K`; §7.1: that embedding is `G_K`-fixed, composite with theta is `K→C_K` | Agrees (R01 repaired) |
| *Needs:* of §0.5, Dependencies, Consumed sections (lines 157, 167, 2082) | each cited section against the sentences of §0.5 and line 2080 | Used: completed field and action (§2.1), `tateSen_H0` (§2.8), de Rham ring, topology, `t` and graded twists (§§3.1–3.3), fixed embedding (§7.1); listed: the same six sections | Agrees (C01 repaired) |
| §0.5 fixed-point hypothesis against the supplier | `m≠0` and `m=0`, `C(χ^m)` | README requires `C(chi^m)^Gamma=0` for `m≠0`; §2.8 gives `0` for `i≠0` and `K` for `i=0`, the latter matching `kGamma=K0` | Agrees |
| §0.5 locator, HKI Proposition 3.1.7(2) and Example 3.1.10 | HKI line 1043–1051, HKI line 1083–1087 | 3.1.7(2): `K=C^G`, `G` acts on `K·t` by an infinite-order character, invariants are `Fl(K)`; 3.1.10: `C` the completion of `K̄`, `G=Gal(K̄/K)`; README adds the twisted-invariant hypothesis and says so | Agrees |

The rows for the untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators read against the text: 2 (HKI Proposition 3.1.7, Example 3.1.10); no target of the seeded sample falls in the changed passages (all four are in or cite §0.5).
- Cross-roadmap citations resolved: 4 changed lines, 6 cited sections (§§2.1, 2.8, 3.1, 3.2, 3.3, 7.1), each read in `TauCetiRoadmap/PadicPeriodRings/README.md` at this head; that README changed since `a7a9df2` (generator-free crystalline and maximal carriers in Layers 4–5), and none of the six cited sections lost the cited fact.
- Library declarations opened: none needed; `tateSen_H0` is declared in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` and named in PadicPeriodRings §2.8.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 53 roadmaps, 253 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; the file is unchanged since `a7a9df2`, has the single `import Mathlib`, no `set_option` and no declaration, so there is nothing for the one-tactic probe or a `#check` comparison.
- Record against the merge base: the folder's change is 10 lines of `README.md` (section numbers of one supplier); no heading, layer, item or declaration removed, added or renumbered. Nothing changes outside `TauCetiRoadmap/`; the other changed folders are the pull request's own.
- Pull request text: the title and description are about PadicPeriodRings and say that the affected consumer citations were updated; this folder's change is exactly that. The description names the other open revision it conflicts with and states the order; that revision does not conflict in this folder.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared (the change adds no object; the first two cite this roadmap as a consumer or source, the third's admissible pairs are the weakly admissible `(b, μ)`).

Source independence: changed passages only; 4 passages compared with 1 source (HKI at Proposition 3.1.7 and Example 3.1.10), none shared, the changed text being section numbers of a supplier; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap formalises the admissible pairs and p-adic Hodge structures of Howe–Klevdal (2023), parts I and II, towards the transcendence of the de Rham lattice and the bi-analytic Ax–Lindemann theorem; this rests on the README's summary and sources HKI and HKII.

## Not verifiable

- The description's account of how the pull request was validated (the count of parsed consumer citations that resolve) is history; for this folder every citation of PadicPeriodRings was read at this head and supplies the stated fact.

## Source issues

- none

## For the human reviewers

- none
