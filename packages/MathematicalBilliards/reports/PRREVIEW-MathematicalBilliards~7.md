# Review of MathematicalBilliards (pull request #6303 at cbb6e21)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `ca3a4ca`, with the pull request's title and description read against this head. It is accepted with no finding: the two sentences comparing translation and half-translation surfaces (§10.2, §10.6) are now true as stated, the ten new sections say that they cite no source, and the description names the two new suppliers and the further targets of Layer 10. There are two small corrections, neither blocking (one on the description, one on untouched text), and no format note. One point is left for the human reviewers, as before: the flat-surface sections could not be compared with MasurTabachnikov2002.

## C01 — The description's list of well-definedness targets omits those of §10.8

The description says that theorems a definition needs in order to be well defined "are stated as targets, listed under the open points", and for this roadmap the open points name §10.12 and, in the last item, §§10.10, 10.12, 10.13 and 10.6. The head also asks, in §10.8, for proofs that two developing coordinates differ by a locally constant function, that `hol(γ)` does not depend on the subdivision or the coordinates chosen, and that `hol` vanishes on boundaries and on the chains of `Σ_X`, which is what makes `hol_X : H₁(X, Σ_X; ℤ) → ℂ` a definition. Adding to the last open point "and, in §10.8, the independence of the holonomy of a path from the choices made and its descent to `H₁(X, Σ_X; ℤ)`" would make the list match the head.

## C02 — Untouched text: 37 lines of the README carry source locators that end in line numbers of a text extraction

Locators such as "ChaikaForni2026, Section 2, p. 5, lines 168–176" (§§10.1, 10.2) and "BialyMironov2022, Section 2, p. 4, lines 182–185" (§3.2) give positions in an extraction that only the project holds; neither paper prints line numbers, so a reader with the paper cannot use them. This stands as in the previous review and is not this pull request's text: in a separate change, drop the "lines N–M" parts and keep the section, theorem and printed page.

## Previous findings

- none: the previous report (of `ca3a4ca`) had no finding. Its small corrections at this head:
- C01 (translation surfaces "exactly" the half-translation surfaces with a translation atlas) — repaired: both sentences now read "after replacing the cone chart `φ` at each `p` by `ηφ` for a suitable `η` with `η^{n_p} = 1`".
- C02 (description silent on the new suppliers) — repaired: the description's "MathematicalBilliards, suppliers" item names ComplexManifolds §§7.2, 7.5, ComplexKahlerGeometry §4.1 and GeometricTopology §1.7.
- C03 (description understates Layer 10's theorems) — repaired: the last open point lists the targets of §§10.10, 10.12, 10.13 and 10.6; §10.8 is still unlisted (C01 above).
- C04 (new sections give no source) — repaired: each of §§4.5, 5.7, 10.6–10.13 ends its first paragraph with "This section cites no source: its formulation, and the arguments it gives, are the roadmap's own."
- C05 (line numbers of an extraction in locators) — not repaired, untouched text: C02 above.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result | Change |
|---|---|---|---|---|---|
| §10.6 API item 1 and §10.2 sentence, as changed | `ℂ/(ℤ + iℤ)` marked at `0`, `φ = −z`, `n = 2`; general `n = 2k`; odd `n`; `Σ = ∅` | `η = −1`: `η² = 1`, `ηφ = z`, `(ηφ)¹/1 = z` in the translation atlas | `(ηφ)^k/k = η^k φ^k/k`, `η^k = ±1` iff `η^{2k} = 1`; `η = e^{iπ/k}` gives `−1` | true with the clause; odd `n` excluded by monodromy `(−1)^n`; `Σ = ∅` vacuous | none |
| `ηφ` is again a cone chart of the same half-translation structure | `n = 2k`, `η^n = 1` | `(2/n)(ηφ)^{n/2} = η^k (2/n)φ^{n/2} = ±` branch | `z ↦ −z` lies in the half-translation groupoid; rotated disc is the same disc | the half-translation surface is unchanged | none |
| Route of §10.6 item 1 against the new clause | `ε = −1` | route takes `η^{k_p} = −1` | then `η^{n_p} = (−1)² = 1` | route and statement agree | none |
| "This section cites no source" (ten sections) | search of §§4.5, 5.7, 10.6–10.13 for every source key of the References, arXiv ids, numbered theorems | no source key on any line of the ten sections | the only source keys nearby are on the §10.2 line, an older section | sentence true in each | none |
| Description: counts | table of new sections | 6 + 10 + 14 + 10 + 2 + 7 + 1 + 11 = 61; this roadmap: 4.5, 5.7, 10.6–10.13 = 10 | 12 headings added here: those 10 and two `### From` contracts | title and table agree with the head | none |
| Description: changed old text of this roadmap | the 14 lines removed against the merge base | §10.1 Check; §10.2 line; Layer 11 Dependencies "Layers 7–9; §§10.2–10.4" | overview, Dependencies of Layers 5 and 10, Examples, Scope, contracts: the bookkeeping item | every changed old line is accounted for | none |
| Description: targets under the open points | "Prove" sentences of §§10.6–10.13 | §§10.6, 10.10, 10.12, 10.13 listed | §10.8: three well-definedness proofs unlisted | incomplete | C01 |

The rows for the untouched statements stand as in the previous review, of `ca3a4ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.12 | ComplexManifolds §7.2 | yes, on main | yes: bundle operations, tensor products of holomorphic bundles | supplier |
| §10.12 | ComplexManifolds §7.5 | yes, on main | yes: holomorphic cotangent and canonical bundles | supplier |
| §10.12 | ComplexKahlerGeometry §4.1 | yes, on main | yes: holomorphic bundles and their sections | supplier |
| §10.11 | GeometricTopology §1.7 | yes, on main | yes: compact smooth surfaces, genus | supplier already listed |
| §10.12 | ArithmeticDynamics §3.16 | yes, at this head | yes: rational quadratic differentials on the plane | prose |
| §4.5 | ArithmeticDynamics §2.28a | yes, at this head | yes: Fatou components and wandering domains | prose contrast |
| §5.7 | DGFloer §6.0, item *First integrals* | yes, on main | yes: `df(X) = 0` and constancy along integral curves | prose |
| §5.7 | SymplecticGeometry/IntegrableSystems Convention 4 | yes, at this head (reworded since `ca3a4ca`) | yes: `{g, f} = 0`, `TauCeti.SmoothTwoForm.IsFirstIntegral` | prose; the convention no longer points back here, so no cycle |
| §10.8 | TeichmullerGeometry §0.4 | yes, on main | yes: markings | prose |
| §10.13 | DifferentialGeometry 2.4 | yes, on main | yes: orientation double cover | prose contrast |

- Change since `ca3a4ca`: one file, 12 lines replaced; two statements changed (§10.2, §10.6), ten sentences added; no heading, id, `*Needs:*` line or Lean declaration changed. The seeded sample falls in the changed passages at §§5.7, 10.12 and 10.13 only through the added sentence, which was checked there.
- Library declarations opened at the pin: `TauCeti.SmoothTwoForm.IsFirstIntegral` and `TauCeti.SmoothTwoForm.IsNondegenerate.isFirstIntegral_iff_forall_isMIntegralCurveOn` in `TauCeti/Geometry/Symplectic/Hamiltonian/Integrable.lean`, which the reworded Convention 4 of IntegrableSystems names.
- Cross-roadmap citations resolved: 10, in 8 roadmaps (table above); none broken.
- Source locators checked against the text: none fall on a changed passage; the changed sentences cite no source.
- Automatic checks: all passed on this head; the note on the bare `import Mathlib` is unchanged text. Nothing changed outside the pull request's own folders. Dependency check output: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): exit 0, nine `sorry` warnings and nothing else.
- Description: the title, the table row, the two MathematicalBilliards items, the bookkeeping item, the IntegrableSystems sentence and the open points on §§10.6, 10.10, 10.12, 10.13 were each compared with the head; one omission (C01).

Overlap check: read CircleHomeomorphismsAndDenjoy, IntegrableSystems, ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism, TeichmullerGeometry, HardSphereDynamicsAndKineticLimits; nothing shared (as in the previous review; the change adds no object). One other open pull request changes this folder and merges cleanly with this one.

Source independence: changed passages only; 12 added sentences and clauses compared with 3 sources (ChaikaForni2026, Herman1983, BialyMironov2022), none shared; largest share BialyMironov2022, 16 of 86 locators; arrangement not compared, no layer being added, removed or reordered. MasurTabachnikov2002 could not be read.

Research link: §§10.8–10.10 define the holonomy, saddle connections and cylinders that Chaika–Forni (2020) use for weak mixing of polygonal billiards, and the README's Downstream consumers name a roadmap on Kerckhoff–Masur–Smillie (1986) as a consumer of Layers 10–11; this rests on the README and on ChaikaForni2026.

## Not verifiable

- MasurTabachnikov2002 (settled as uncertified): not readable, so the wording and the standard statements of §§10.6–10.12 were not compared with it.
- The description's account of how the text was checked (second readers, repair rounds, the counts of the tree-wide graph of needs): not checkable against the head.
- The description as quoted for this review is cut inside its generated merge-order block; what follows the cut was not read.

Automatic checks set aside as false positives: when the checks are rerun without being told which other roadmap folders belong to this pull request, the check for changes outside the folder flags those folders; they are the pull request's own, each with its own review.

## Source issues

- none

## For the human reviewers

- Not tested: §§4.5, 5.7 and 10.6–10.13 now state that they cite no source; their wording was compared only with ChaikaForni2026, Herman1983 and BialyMironov2022. MasurTabachnikov2002, the text closest to §§10.6–10.12, is uncertified and was not read.
