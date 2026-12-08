# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `34a16fd`, together with a check of the pull request's title and description against this head. The folder's six citations of PadicPeriodRings were read again against that roadmap as this pull request now leaves it (it changed since `34a16fd`): each cited section still states the fact it is cited for, with the same hypotheses and the same twist convention. No finding; one small correction (the supplier now builds the general completed field and proves the fixed-point and twist-vanishing statements in §§1.1–1.2 and 1.9, which the citations reach only indirectly); no format note. One decision of the human reviewers was applied.

## C01 — The completed field, its Galois action and the vanishing of twisted invariants are now constructed and proved in PadicPeriodRings §§1.1–1.2 and 1.9, which §0.5 cites only through §§2.1 and 2.8

An implementer who follows the *Needs:* line of §0.5 (line 157) is sent to PadicPeriodRings §2.8, whose own prerequisites are the whole of §§2.1–2.7 and the perfectoid inputs of the character criterion, although the p-adic application uses only the cyclotomic twists. Since the head the previous review read, PadicPeriodRings moved the general-base construction: at this head §1.1 constructs the completion `C_K` and its jointly continuous action for every complete discretely valued `K` with perfect residue field, §1.2 proves `C_K^{G_K}=K`, and §1.9 proves `tateSen_H0` in that generality; §2.1 now opens "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2" and adds functoriality and the comparison with Mathlib's carrier, and §2.8 says its new assertion is the character criterion. The citations are still true (§2.8 restates `H⁰(G_K, C)=K` and `H⁰(G_K, C(i))=0` for `i≠0` in full), so nothing stated is wrong.

The smallest change: in the sentence of §0.5 (line 143), its *Needs:* line (line 157), the Dependencies bullet (line 167) and the two lines of the supplier contract (lines 2080 and 2082), cite "PadicPeriodRings §§1.1–1.2 and 1.9" for the completed field, its action, `C^Gamma=K0` and the vanishing of nonzero twists, in place of or beside "§§2.1, 2.8"; §§3.1–3.3 and 7.1 stay as they are.

## Previous findings

- none: the previous report, of `34a16fd`, raised no finding, no small correction and no format note (its own account of earlier points, R01 and C01 of `a7a9df2`, stands: both repaired, and the repaired lines are unchanged at this head).

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §0.5 p-adic application, first clause (line 143): `C^Gamma=K0`, nonzero twists vanish | PadicPeriodRings §2.8 item 1 at this head, `i=0`, `i≠0`; §2.1; §§1.2, 1.9 | §2.8: `H⁰(G_K,C)=K`, `H⁰(G_K,C(i))=0` for `i≠0`, general perfect residue field; §2.1 refers to §§1.1–1.2; §1.2: `C_K^{G_K}=K` | Agrees; indirect (C01) |
| §0.5 second clause (line 143): `gamma(t)=chi_cyc(gamma)t`, fixed embedding `K0→R` | PadicPeriodRings §3.3, §3.1, §7.1 at this head | §3.3: `t=log[ε]` uniformizer, `g(t)=χ(g)t`; §3.1: constant embedding `K→B_dR^+` lifting `K→C_K`, unique; §7.1: it is `G_K`-fixed, composite with theta is `K→C_K` | Agrees |
| Twist convention of §0.5 against the supplier | `m=1`, `m=0`, `m=−1` | README: `c↦chi(gamma)^m gamma(c)`; supplier Conventions: `g·x=χ(g)^i g(x)`; `i=0` gives `K`, `i=±1` give 0 (§1.9 Check: `t∉C_K`) | Same convention |
| Generality of the base field | residue field finite, `F̄_p`, `𝔽_p(s)^perf`; `p=2` | README: complete discretely valued, characteristic zero, perfect residue field; supplier Conventions: the same, `p=2` included; README's `K0` is the supplier's `K`, not its `W(k)[1/p]` | Agrees |
| Supplier contract (lines 2080, 2082) and *Needs:* (157, 167) | six cited sections against the facts consumed | consumed: completion and action, `tateSen_H0`, de Rham action (§3.1), uniformizer and graded twists (§3.3), topology (§3.2), fixed embedding (§§3.1, 7.1); `tateSen_H0` named in §§1.9 and 2.8 | Agrees; C01 |
| Description: "eight layers with 42 numbered sections" | headings of `TauCetiRoadmap/PadicPeriodRings/README.md` at this head | Layers 0–7; sections per layer 6+9+8+3+3+6+3+4 = 42; the eight layer titles equal the description's list | Agrees |
| Description: migration rows used by this folder | old §2, §4.1, §4.3 of the merge base against the folder's 5 changed lines | old §2 → Layer 1 and §§2.1–2.8; §4.1 de Rham → §§3.1–3.3; §4.3 fixed fields → §7.1; folder cites §§2.1, 2.8, 3.1–3.3, 7.1 | Agrees |

The rows for the untouched statements stand as in the previous review, of `34a16fd`.

- Folder change since `34a16fd`: 0 lines (checked with the diff of the two heads). Against the merge base `e13c39f`: 10 lines of `README.md`, all section numbers of PadicPeriodRings; no heading, layer, item or Lean declaration removed, added or renumbered. No target of the seeded sample falls in a changed passage.
- Cross-roadmap citations resolved: 5 lines (143, 157, 167, 2080, 2082), 6 cited sections (§§2.1, 2.8, 3.1, 3.2, 3.3, 7.1) read in `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, plus §§1.1, 1.2, 1.9 and the Conventions; that README changed by 270 lines since `34a16fd`.
- Source locators read against the text: none new (no changed passage carries one).
- Library declarations opened: none needed; `tateSen_H0` is declared in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 45 roadmaps, 173 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; single `import Mathlib`, no `set_option`, no declaration, so there is nothing for the one-tactic probe or a `#check` comparison.
- Changes outside the folder: all 47 other changed files lie in the roadmap folders that are the pull request's own; nothing changes outside `TauCetiRoadmap/`.
- Pull request text, read against this head: the title and description are about PadicPeriodRings and say that affected consumer citations were updated, which is this folder's whole change. Checked and found true: eight layers and 42 sections; the layer titles; five numbered top-level sections on the merge base; merge base `e13c39f`; all `.lean` changes of the pull request are inside comments and docstrings; §2.1 comparison with Mathlib's carrier and the `Frac W(𝔽_p(s)^perf)` test; §5.6 Colmez §III.2; PadicHodgeTheory citing PadicPeriodRings §§7.2 and 7.3; SelmerLengthBoundsAndLocalLifting citing NoncommutativeAndEquivariantIwasawa §F.6; the last repair changing two READMEs. No sentence contradicted; nothing a reader of this folder must know is left unstated. The other open revision that conflicts with this pull request is named in the description with the order (it retains the new numbers when it merges after); it does not conflict in this folder.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared (no object is added or moved since `34a16fd`).

Source independence: changed passages only; the folder has no changed passage since `34a16fd`, so 0 passages compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap formalises the admissible pairs and p-adic Hodge structures of Howe–Klevdal (2023), parts I and II, towards the transcendence of the de Rham lattice and the bi-analytic Ax–Lindemann theorem; this rests on the README's summary and sources HKI and HKII.

## Not verifiable

- The description's account of how the pull request was validated (the snapshot of open pull requests audited, the count of roadmaps and of parsed citations that resolve) is history; for this folder every citation of PadicPeriodRings was read at this head.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: the folder's citations were checked by subject under the new numbering, and no remark was raised for the renumbering itself.
