# Review of SolitaryWavesAndBlowUp (pull request #6303 at e6477c1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `98088af`, and a check of the pull request's title and description against this head. Accepted: no finding. The change moves the fact about Ohta's group `T(s)` out of the general §6.4 into §6.2, with its two locators, which I read in Ohta's paper and which are right; the description now lists the targets of §6.4 among its open points and says nothing about this folder that the head contradicts. One small correction (about untouched text) and two format notes remain from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the contracts with Mathlib and Tau Ceti name revisions that are no longer the pins, and three Tau Ceti names in them do not exist at the pin

`## Exact supplier contracts`, "From Mathlib" opens with "At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`" (README line 2471), and "From Tau Ceti" names `2fd255d` (line 2518). The manifest pins `9a422c5` and `f98bd9c`, which the items for §6.4 name correctly, so each block names two revisions. At `f98bd9c` three names of the Tau Ceti contracts are declared nowhere:
- `ODE.exists_contDiffAt_localFlow` (lines 835 and 2565); the pin has `ODE.exists_contDiffOn_localFlow` in `Analysis/ODE/LocalFlow.lean`;
- `TauCeti.W1p.isCompactOperator_valueL_restrictL` (lines 149 and 2528); the pin has `TauCeti.W1p.isCompactOperator_value_restrictL` in `Analysis/Sobolev/W1p/LocalCompactness.lean`;
- `TauCeti.isCompact_closure_toWeakSpace` (line 2531); the pin has `TauCeti.isCompact_closure_toWeakSpace_of_isBounded` in `Analysis/Normed/Module/DoubleDual.lean`.

The three replacements are candidates by name, as the previous review said: their statements were not compared with the uses. A separate pull request would update both headers and the three names.

## N01 — `IsLyapunovStableSet` (README line 1393) is in code font but is declared in neither `Suggested.lean`, Tau Ceti nor Mathlib, so a reader who searches for it finds nothing. Write it in prose as a proposed name, or drop the parenthesis.

## N02 — §6.4 gives no source for its three notions. Its first notion generalises Ohta's definition of a stable bound state (arXiv:1010.1511, §2, p. 4), which §6.2 already cites; no section of this roadmap uses the form with comparison solutions, so that form would gain from a pointer to the work that uses it.

## Previous findings

The review of `98088af` had no finding (no R item). Its other remarks at this head:

- C01 (the `T(s)` sentence stood in §6.4) — repaired: §6.2, lines 1274–1277, now reads "The `T(s)` are isometries of `X` (Ohta, §2, p. 3) and, by Ohta's (2.4), p. 4, map solutions to solutions, so by the statement on symmetries of §6.4 …"; §6.4's item ends at "for `t ∈ I`."
- C02 (the description did not list the targets of §6.4) — repaired: the description's first open point now names "SolitaryWavesAndBlowUp §6.4 (the implications between the three forms of stability, the invariance of a stable set, and the reduction … which §6.2 uses)".
- C03 (stale pinned revisions and three absent Tau Ceti names, untouched text) — not repaired: C01 above.
- N01, N02 — not repaired: N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.2, the sentence on `T(s)` (changed) | Ohta §2: unitarity p. 3; (2.3), (2.4) p. 4 | `‖T(s)u‖_X = ‖u‖_X` printed on p. 3; `d/dt T(s)u = T̃(s)J̃𝓔′(u) = J̃T̃(s)𝓔′(u) = J̃𝓔′(T(s)u)` by (2.4), same interval `I` | both clauses true, both locators right | none |
| §6.2 stability = §6.4 stability of the orbit | Ohta's Definition p. 4; unique local solution of the setting; `X₀ = X`, `dist₀ = dist = ‖·‖_X` | Ohta: `‖u₀ − φ‖_X < δ` ⇒ global and `inf_s ‖u(t) − T(s)φ‖_X < ε`; right side of the symmetries statement: some solution on `[0, ∞)`, every solution within `ε`; equal by uniqueness | true | none |
| §6.4 symmetries (sentence removed) | hypotheses for the group of the `T(s)`: preserve `X₀ = X`, isometries, solutions on `I` to solutions on `I` | ⇒: `dist₀(x, 𝒜) ≤ dist₀(x, φ)`; ⇐: `dist₀(g⁻¹x, φ) = dist₀(x, gφ) < δ`, `dist(u(t), 𝒜) = dist(g⁻¹u(t), 𝒜)` | statement unchanged and general; the paragraph "for §6.2 see the statement on symmetries below" still points to it | none |

The rows for the untouched statements stand as in the previous review, of `98088af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2 | NonlinearSchrodingerEquations §5.1–§5.2 | main: "5.1 Subcritical powers", "5.2 Unconditional uniqueness" | yes (for the Check on radial solutions) | citation unchanged by the 10 lines |
| §6.2 | VariationalMethods §1.1 | main: "1.1 Energies, admissible sets and scalar restriction" | yes | citation unchanged |
| §6.4 | (no other roadmap in its *Needs:*) | — | — | Mathlib and Tau Ceti names only, unchanged |

- Source locators checked against the text: 2, both in the changed sentence of §6.2 (Ohta, arXiv:1010.1511v2: unitarity of `T(s)` at Ohta2011 line 103–105, printed p. 3; (2.4) at line 118, printed p. 4), with the Definition of stability (lines 131–136, p. 4) and the well-posedness Assumption (lines 125–128) for the identification.
- Seeded sample: none of the fifteen targets lies in the changed passages (§6.2 and §6.4 are not among them); not rechecked.
- Library declarations: the change names none; no declaration of `Suggested.lean` changed.
- Cross-roadmap citations resolved: 2 on main (table above); PoincareBendixson §2.8 at this head still cites §6.4 for the stability of a set, which the change leaves as it was.
- Title and description against the head, for this folder: "61 sections in eight roadmaps" (the table's rows sum to 6 + 10 + 14 + 10 + 2 + 7 + 1 + 11 = 61); "6.4 stability of invariant sets" is the one heading the folder gains; "§§6.2 and 9.3 gain a sentence … and need §6.4" holds (both *Needs:* lines list §6.4); §§6.2 and 9.3 are among the 17 sections that gain a need; the open point on §6.4 lists its three targets; the overview, Examples, Dependencies, Scope and contract lines are covered by the bookkeeping sentence; no layer, heading or Lean declaration is removed. No sentence about this folder is contradicted by the head, and no change of the folder is left unstated.
- Automatic checks: all passed on this head; nothing set aside. Dependency check: `depcheck: 32 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 27 warnings, all `declaration uses 'sorry'`, no error. The change does not touch the file.
- Overlap check: read NonlinearSchrodingerEquations, CriticalDispersiveScattering, SemilinearWaveEquations; nothing shared (as in the previous review; the 10 lines move no ownership). The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage (the new sentence of §6.2) compared with 1 source, Ohta 2011 §2, pp. 3–4, nothing shared beyond the formula's content; the change adds two locators, both to Ohta; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §6.4 is the general form of the orbital stability that Layers 6 and 9 prove for Schrödinger ground states (Cazenave–Lions 1982, Weinstein 1986), abstract bound states (Grillakis–Shatah–Strauss 1987, Ohta 2011) and Klein–Gordon standing waves (Shatah 1983); it rests on the README's sources and on Ohta's §2, which I read.

## Not verifiable

- The seeded sample's locators (none in the changed text) were not read in this re-review.
- The description is longer than the quoted part; I read its full text for the sentences that name this folder, and did not check its statements about the other eleven folders or its tree-wide counts.
- The paper the description names for §6.4 (Drivas–Elgindi–Jeong, arXiv v3) is not cited by the README and was not read.

## Source issues

- none

## For the human reviewers

- none
