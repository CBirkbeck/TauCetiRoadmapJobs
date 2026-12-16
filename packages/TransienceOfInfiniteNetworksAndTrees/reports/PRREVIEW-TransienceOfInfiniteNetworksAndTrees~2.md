# Review of TransienceOfInfiniteNetworksAndTrees (pull request #6616 at 51ff668)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the Summary's "least energy" for Dirichlet's principle at infinity) is repaired, and its four small corrections are applied; the new locators (Lyons–Peres, proof of Theorem 2.11, p. 39; Exercises 2.82 and 2.93; Chapter 17) agree with the text. This was an incremental re-review of the 90 lines changed since e1eed94; no finding, no small correction and no format note remains. Two points are left to the human reviewers, as before.

## Previous findings

- R01 — repaired: the Summary now reads "`1/R(a ↔ ∞)` is the infimum of the energies of the finitely supported potentials equal to `1` at `a`", as §1.3 and `inv_resistanceToInfty` state.
- C01 — repaired: §1.3 cites "Lyons–Peres Exercise 2.93, p. 68; proved in the route"; the References list the exercise with its page.
- C02 — repaired: "Not treated here" cites Lyons–Peres Chapter 17; the References give "Chapter 17 (from p. 559)", the page printed on the chapter's opening.
- C03 — repaired: `harmonicAt_voltage` is listed with `EffectiveResistance.lean`; only `exists_mem_le_of_harmonicAt` stays with `Harmonic.lean`.
- C04 — repaired: §1.5, the scope paragraph, "How to read the build", the prior-formalization bullet and the Lean docstrings say §1.5 owns Thomson's bound on the pinned networks, first formalized in PaperLib; nine `sorry` targets.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary / 1.3 Dirichlet at infinity (wording changed) | half-line `c(k,k+1)=2^k`, `f=2^(−k)` cut at `n`; ℤ tent of width `n` | `E=1/2+2^(−n)>1/2=1/R`; `2/n>0=1/R`; infimum `1/2`, `0`, never attained | "infimum" true; agrees with `⨅` in Lean | none |
| 1.5 Thomson's bound at infinity (text and docstring changed, statement unchanged) | half-line flow `θ≡1`; ℤ flow `1/2` each way; binary tree `3/4,1/4` then halving; finite type | `E=∑2^(−k)=2=R`; `E=∞`, `R=sup (n+1)/2=∞`; `E=5/4≥R=1`; no unit flow (outflows sum to `0`) | true; source proves it for connected networks and finite energy, as the new locator says | none |
| supplier contract: `harmonicAt_voltage` | pinned file opened | declared in `TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.lean` with `x ∉ {a, z}`; `exists_mem_le_of_harmonicAt` in `Harmonic.lean` | pointer right | none |

The rows for the untouched statements stand as in the previous review, of `e1eed94`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (rewrapped paragraph) | BranchingNumberAndTreePercolation §§1.1–1.3, 2.1 | yes, on main (`### 1.1 Rays`, `### 1.2`, `### 1.3`, `### 2.1 The branching number`) | yes: `IsRay`, `IsCutset`, `IsFlow`, `strength`, `branchingNumber` declared there | the supplier is on main at this round |

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees; nothing shared (as in the previous review: the tree definitions are owned by BranchingNumberAndTreePercolation and copied with a citation; the change moves no ownership between roadmaps, it only states that §1.5 owns Thomson's bound at infinity, which no roadmap on main or open states).

Dependency check output: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)` (no UPWARD, no CYCLE).

- Source locators checked against the text: 5 changed or added (Lyons–Peres proof of Theorem 2.11 on printed p. 39, LyonsPeres lines 2588–2592; Exercise 2.82 on p. 67, line 4053; Exercise 2.93 on p. 68, line 4104; Chapter 17 opening on printed p. 559, line 28602; §16.1 pointer removed); all right.
- Library declarations opened at the pin: 3 (`harmonicAt_voltage`, `sum_cond_mul_voltage_sub_eq_one`, `exists_mem_le_of_harmonicAt`), all in the files the README now names.
- Cross-roadmap citations resolved: 1 row above (the changed passages add none).
- Elaboration: `Suggested.lean` elaborates at this head; the only warnings are the nine `sorry` declarations; no `set_option`, no sorry'd data. The diff changes two docstrings and no signature, so the elaborated types stand as compared in the previous review.
- Stale wording: no "new target", "not owned", "credited to PaperLib and not" or "least energy of a finitely supported" left in the README or the Lean file ("least energy" remains only for the unique flow of 1.5 and the pinned finite Dirichlet principle, both attained minima).
- Automatic checks: all passed on this head; no change outside the folder against the merge base with main.
- Pull request text read against the head: no sentence contradicted (it already says that this roadmap owns the Thomson bound, cites Exercise 2.93 and Chapter 17, counts nine `sorry` targets and one proved theorem, and names BranchingNumberAndTreePercolation as on main).

Source independence: changed passages only: 4 passages compared with 1 source (the Thomson paragraph of §1.5 and its docstring, the §1.3 locator sentence, the References entry), none shared beyond standard names; largest share LyonsPeres, all of the locators (22 of 22 in the previous count; the change replaces two and adds one, all to the same book); the diff adds, removes and reorders no layer, so the arrangement stands as compared in the previous review: independent.

Research link: Layers 1–2 are the electrical criteria for transience of Nash-Williams (1959) and T. Lyons (1983), Layer 3 is R. Lyons's (1990) theorem that the branching number is critical for the biased walk, as presented in Lyons–Peres (2016), §§2.2, 2.5, 3.2; rests on the README's references and on the Lyons–Peres text read.

## Not verifiable

- The "Prior formalization" survey (PaperLib, formal-papers-2022 and -2026, atlas-lean, Lattice-Probability, lean-formalizations, with commits and declaration names), including the changed sentence that Thomson's bound at infinity was first formalized in PaperLib: outside repositories were not opened in this review.
- R. Lyons (1990), T. Lyons (1983), Nash-Williams (1959): cited only as origins through Lyons–Peres; not read (no locator depends on them).
- Page and exercise numbers were checked in the authors' corrected version that the README cites, not in the 2016 printing.

## Source issues

- **Misprint** in LyonsPeres at the table of contents, entry for Chapter 17 (authors' corrected version): the source says Chapter 17 begins on page 561; it should be page 559, the number printed on the chapter's opening page; affects nothing.

## For the human reviewers

- Licence: the README credits the first formalization of Thomson's bound of §1.5 to google-deepmind/formal-papers (PaperLib) and says its own definitions differ; the Lean was not compared with that repository here (`TauCetiRoadmap/TransienceOfInfiniteNetworksAndTrees/README.md`, "Prior formalization").
- Scope: every locator is to one book (Lyons–Peres, authors' corrected version on an author's page, © Cambridge University Press); the three original papers are cited without being read.
