# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `dbc05b1`, together with a check of the pull request's title and description against this head. The folder's six citations of PadicPeriodRings were read again against that roadmap as the pull request now leaves it (it gained the algebraic-closure lift and Colmez's density theorem in §3.1 since `dbc05b1`); each cited section still states what it is cited for, and the title and description contradict nothing at this head. No finding; one small correction, carried from the previous review (the general completed field and the vanishing of twisted invariants are proved in PadicPeriodRings §§1.1–1.2 and 1.9, which §0.5 reaches only through §§2.1 and 2.8); no format note. Two decisions of the human reviewers were applied; nothing else is left for a human to decide.

## C01 — The completed field, its Galois action and the vanishing of twisted invariants are constructed and proved in PadicPeriodRings §§1.1–1.2 and 1.9, which §0.5 cites only through §§2.1 and 2.8

An implementer who follows the *Needs:* line of §0.5 (line 157) is sent to PadicPeriodRings §2.8, whose own prerequisites are the whole of §§2.1–2.7 and the perfectoid inputs of the character criterion, although the p-adic application uses only the cyclotomic twists. At this head PadicPeriodRings §1.1 constructs `C_K` and its jointly continuous action for every complete discretely valued `K` with perfect residue field, §1.2 proves `C_K^{G_K}=K`, and §1.9 proves `tateSen_H0` in that generality; §2.1 opens "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2", and §2.8 says "the new assertion here is the character criterion". The citations remain true (§2.8 item 1 restates `H⁰(G_K, C)=K` and `H⁰(G_K, C(i))=0` for `i≠0` in full), so no stated result is affected.

The smallest change: in the sentence of §0.5 (line 143), its *Needs:* line (line 157), the Dependencies bullet (line 167) and the two lines of the supplier contract (lines 2080 and 2082), cite "PadicPeriodRings §§1.1–1.2 and 1.9" for the completed field, its action, `C^Gamma=K0` and the vanishing of nonzero twists, in place of or beside "§§2.1, 2.8"; §§3.1–3.3 and 7.1 stay as they are.

## Previous findings

- none: the previous report, of `dbc05b1`, raised no finding. Its small correction C01 is not repaired (the folder is unchanged: line 143 still reads "PadicPeriodRings §§2.1, 2.8 give C^Gamma=K0 and the vanishing of every nonzero cyclotomic twist") and is written again above as C01.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §0.5 p-adic application, first clause (line 143): `C^Gamma=K0`, nonzero twists vanish | PadicPeriodRings §2.8 item 1, §2.1, §§1.2, 1.9 at this head; `i=0`, `i=1` | §2.8: `H⁰(G_K,C)=K`, `H⁰(G_K,C(i))=0` for `i≠0`; §1.9 Check `i=1`: no nonzero `x` with `g(x)=χ(g)⁻¹x`, so 0 | Agrees; indirect (C01) |
| §0.5 second clause (line 143): `gamma(t)=chi_cyc(gamma)t`, fixed embedding `K0→R` | PadicPeriodRings §§3.3, 3.1, 7.1 at this head (§3.1 changed since `dbc05b1`) | §3.3: `g(t)=χ(g)t`; §3.1: unique constant embedding `K→B_dR^+` lifting `K→C_K`, still stated, now extended to `K̄`; §7.1: it is `G_K`-fixed | Agrees |
| Twist convention of §0.5 against the supplier | `m=1`, `m=0`, `m=−1` | README: `c↦chi(gamma)^m gamma(c)`; supplier Conventions: `g·x=χ(g)^i g(x)`; `i=0` gives `K`, `i=±1` give 0 | Same convention |
| Supplier contract (lines 2080, 2082) and *Needs:* (157, 167) | six cited sections against the facts consumed | completion and action (§§1.1, 2.1), `tateSen_H0` (§§1.9, 2.8), de Rham action (§3.1), topology (§3.2), uniformizer and graded twists (§3.3), fixed embedding (§§3.1, 7.1) | Agrees; C01 |
| Description: "eight layers and 42 numbered sections" | headings of `TauCetiRoadmap/PadicPeriodRings/README.md` at this head | Layers 0–7; sections per layer 6+9+8+3+3+6+3+4 = 42; the eight layer titles equal the description's list | Agrees |
| Description: correspondence rows this folder uses | old §2, §4.1, §4.3 at the merge base `0898baf` against the folder's 5 changed lines | old §2 → Layer 1 and §§2.1–2.8; §4.1 de Rham → §§3.1–3.3; §4.3 fixed fields → §7.1; folder cites §§2.1, 2.8, 3.1–3.3, 7.1 | Agrees |
| Description: "The five changed Lean files" | `.lean` files changed against the merge base | 5: PadicPeriodRings, BreuilKisinModules, WachLatticesOverTheCyclotomicTower, CrystallineRepresentationsAndKisinModules, PadicComparisonForFunctorCohomology; none in this folder | Agrees |

The rows for the untouched statements stand as in the previous review, of `dbc05b1`.

- Folder change since `dbc05b1`: 0 lines. Against the merge base `0898baf`: 10 lines of `README.md` (5 in, 5 out), all section numbers of PadicPeriodRings; no heading, layer, item or Lean declaration removed, added or renumbered. No target of the seeded sample falls in a changed passage.
- Cross-roadmap citations resolved: 5 lines (143, 157, 167, 2080, 2082), 6 cited sections (§§2.1, 2.8, 3.1, 3.2, 3.3, 7.1) read in `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, plus §§1.1, 1.2, 1.9 and the Conventions. That README changed by 30 lines since `dbc05b1` (§3.1 gains the lift of `K̄` and the density theorem with their checks; §§5.1, 5.5, 7.2 wording); no cited statement was removed.
- Source locators read against the text: none new (no changed passage carries one).
- Library declarations opened: none needed; `tateSen_H0` is declared in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 50 roadmaps, 213 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; single `import Mathlib`, no `set_option`, no declaration, so there is nothing for the one-tactic probe or a `#check` comparison.
- Changes outside the folder: every other changed file lies in a roadmap folder that is the pull request's own; nothing changes outside `TauCetiRoadmap/`.
- Pull request text, read against this head: the title and description are about PadicPeriodRings and say that consumer citations are migrated by subject, which is this folder's whole change. Checked and found true: eight layers, 42 sections and the layer titles; merge base `0898baf`; five changed Lean files; §2.1 comparison with Mathlib's carrier and the `Frac W(𝔽_p(s)^perf)` test; §5.6 Colmez example; §7.2 citing Brinon–Conrad Proposition 9.1.6; §3.1 holding the lift of `K̄` and the density theorem, VectorBundlesAndIsocrystalsPartII §0.8 citing §3.1, CstConjectureForDaggerVarieties reaching density through §0.9; FiniteFlatGroupsAndIntegralPadicHodgeTheory and PadicHodgeTheory citing §§7.2–7.3; NoncommutativeAndEquivariantIwasawa §F.6 for the companion sequence; PadicPeriodRings contracts present in IdelicReciprocityCountsAndCyclotomicClassGroups and CstConjectureForDaggerVarieties; the other open revision named with the order. No sentence contradicted; nothing a reader of this folder must know is left unstated (no section, headline, declaration or supplier of this folder is added or removed).

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared (no object is added or moved since `dbc05b1`).

Source independence: changed passages only; the folder has no changed passage since `dbc05b1`, so 0 passages compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap formalises the admissible pairs and p-adic Hodge structures of Howe–Klevdal (2023), parts I and II, towards the transcendence of the de Rham lattice and the bi-analytic Ax–Lindemann theorem; this rests on the README's summary and sources HKI and HKII.

## Not verifiable

- The description's validation counts (1,001 roadmaps validated, 2,359 parsed citations resolving) are the author's record of runs; for this folder every citation of PadicPeriodRings was read at this head.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: the folder's citations were checked by subject under the new numbering, and no remark was raised for the renumbering itself.
- The decision of 2026-12-08 moving the algebraic-closure lift and Colmez's density theorem to PadicPeriodRings §3.1 was applied: this folder cites neither the lift of `K̄`, the density theorem nor VectorBundlesAndIsocrystalsPartII §0.8, and its citation of §3.1 (the constant embedding of `K`) still resolves.
