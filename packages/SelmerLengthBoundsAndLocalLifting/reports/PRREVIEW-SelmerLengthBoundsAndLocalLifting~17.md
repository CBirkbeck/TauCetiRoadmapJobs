# Review of SelmerLengthBoundsAndLocalLifting (pull request #4656 at 18b4017)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SelmerLengthBoundsAndLocalLifting/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `a7a9df2`. The previous review raised no finding and three small corrections; all three are repaired at this head: the surjectivity of `φ − 1` on `Fil⁰ B_cris` is now attributed to the companion sequence of NoncommutativeAndEquivariantIwasawa §F.6 together with PadicPeriodRings §7.4, the *Needs:* lines, the Dependencies paragraph and the supplier contract give the same PadicPeriodRings ranges, and the description states the order against #3027. The repairs introduce no new problem (the new supplier is on `main`, earlier in the merge order, and states the sequence cited). The folder is accepted with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review (of `a7a9df2`) raised no finding (no R-numbered point). Its three small corrections:
- C01 — repaired: 4.10f (b) now reads "the fundamental exact sequence of PadicPeriodRings §7.4 and the surjectivity of `φ − 1` on `Fil⁰`, obtained using the companion sequence of NoncommutativeAndEquivariantIwasawa §F.6"; §F.6 is added to the *Needs:* line of 4.10f, the Layer 4 Dependencies and the supplier contracts.
- C02 — repaired: 4.9c, 4.9d, the sentence on Tate's theorems, the Dependencies and the contract all say `§§1.6–1.9, 3.1–3.3`; the `B_cris` range is `§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4` in the *Needs:* lines, the Dependencies and the contract.
- C03 — repaired: the description now says "#3027 also changes SelmerLengthBoundsAndLocalLifting, …. Prefer landing this renumbering first, then rebasing the overlapping PRs onto main and retaining these section numbers."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.10f (b): `φ − 1 : Fil⁰ B_cris → B_cris` is surjective, from the companion sequence (§F.6) | target `(a, 0) ∈ B_cris ⊕ B_dR`; kernel elements `1`, `t` | exactness gives `(x, y)`, `(1−φ)x = a`, `x − y = 0`, so `x = y ∈ B_cris ∩ B_dR^+ = Fil⁰`; `(φ−1)1 = 0`; `(φ−1)t = (p−1)t ≠ 0` | holds; kernel `ℚ_p` | none |
| Contract: §F.6 has "the companion period sequence with last map `((1−φ)x,x−y)`" | NoncommutativeAndEquivariantIwasawa §F.6 at this head and on `main` | both: companion `0→ℚ_p→B_cris⊕B_dR^+→B_cris⊕B_dR→0`, diagonal first map, last map `((1−φ)x,x−y)` | as cited | none |
| 4.10f (b): fundamental exact sequence in PadicPeriodRings §7.4 | §7.4 at this head; elements `1`, `t` | §7.4: `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ B_dR → 0`; `1` in the kernel; `φ(t) = pt`, so `t ∉ B_cris^{φ=1}` | as cited | none |
| 4.9c, 4.9d *Needs:* `PadicPeriodRings §§1.6–1.9, 3.1–3.3` | headings at this head; `j = 0`, `j = 1` in §1.9 | §1.6 normalized traces, §1.7 cochain approximation, §1.8 cocycle correction, §1.9 Tate cohomology (`H⁰ = K` for `j = 0`, `0` for `j = 1`); §§3.1–3.3 `B_dR^+` | route's inputs all in range | none |
| Agreement of the PadicPeriodRings ranges across the README | the 12 citations at this head | `§§1.6–1.9(, 3.1–3.3)` five times; `§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4` five times; `§7.4` twice; 0 occurrences of `§§1.3–1.9` | consistent | none |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved at this head: the 12 PadicPeriodRings citations (the 20 section headings 1.6–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 exist in `TauCetiRoadmap/PadicPeriodRings/README.md`) and the 4 citations of NoncommutativeAndEquivariantIwasawa §F.6 (heading and sequence present in `TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md`, at this head and on `main`).
- Supplier order: NoncommutativeAndEquivariantIwasawa is on `main` and earlier in the merge order; PadicPeriodRings' own scope section assigns the additional fundamental sequences to §F.6, so there is one owner. Dependency check output: `depcheck: 50 roadmaps, 228 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 0 headings removed, 1 added (`### From TauCetiRoadmap.NoncommutativeAndEquivariantIwasawa`); no layer or item removed or renumbered; `Suggested.lean` unchanged; the family's index files unchanged; no change outside the folders the pull request owns.
- Automatic checks: every check passed; none set aside.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (it imports only Mathlib and declares nothing, so there is no signature to compare and no one-tactic probe to run).
- Source locators: the diff adds or changes none. Of the seeded sample only 4.10c, 4.10e and 4.10f are near changed text, and there only cross-roadmap section numbers changed; 3.22–3.26, 4.9a, 4.9b, 4.10a, 4.10b, 4.10d, 4.10g are untouched.
- Description against the head: it names the new attribution to NoncommutativeAndEquivariantIwasawa §F.6 and the order against #3027; "eight layers with 42 numbered sections" stands as checked in the previous review; no sentence is contradicted by this head.
- Downstream use: not rerun (incremental re-review; the change alters no statement).

Overlap check: read WachLatticesOverTheCyclotomicTower, CongruenceModulesOfThetaLifts and LengthBoundsInPadicFamilies (main); nothing shared. The change adds no object; the companion sequence it now cites is owned by NoncommutativeAndEquivariantIwasawa §F.6. The open copies of these three in #3027 and #4629 were not available as files.

Source independence: changed passages only; 6 passages compared with 0 sources (the changed text is cross-roadmap section numbers and one supplier contract, and cites no source), none shared; largest share FormalProof (not opened; no changed passage cites it); arrangement not compared (no layer added, removed or reordered).

Research link: Layers 3 and 4 are the Selmer-theoretic and `p`-adic Hodge inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions, building on Bloch–Kato 1990, Bertolini–Darmon 1994, Fontaine–Laffaille 1982 and Wach lattices and prismatic `F`-crystals (Pham 2023, Abhinandan 2024b). Rests on the README's statement of purpose and References.

## Not verifiable

- Whether the formal proof's files use the surjectivity of `φ − 1` in the form 4.10f (b) gives: the repository was not opened in this round; the check rests on the README's sentence and the two supplier READMEs.

## Source issues

- none

## For the human reviewers

- none
