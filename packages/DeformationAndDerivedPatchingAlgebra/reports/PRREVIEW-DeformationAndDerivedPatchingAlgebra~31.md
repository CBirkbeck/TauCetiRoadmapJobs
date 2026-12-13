# Review of DeformationAndDerivedPatchingAlgebra (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `382c87f`. Accepted: the three changed lines are the two sentences on the global dimension of a regular local ring, now worded exactly as the heads of #5277 and #5289 word them (so the three pull requests merge without a conflict in this README, which settles the previous small correction), and `main`'s relabelling of one Dependencies citation; each is true and each citation resolves. There is no finding and no small correction; two format notes are carried, and nothing is left for a human to decide.

## N01 — §2.5's `*Needs:*` line points at supplier contracts "above" that the contracts section does not list

Line 420 still reads "the exact SchemeAndStackFoundations §§4.3–4.4 contracts above (hulls, smooth morphisms of deformation functors)". "Exact supplier contracts" stands after the layers, and what §2.5 consumes is in the paragraph before the line. It would read true as "the SchemeAndStackFoundations §§4.3–4.4 comparisons of the preceding paragraph". The line is the same on `main`.

## N02 — The same supplier sections carry two labels in this README

The Dependencies of Layer 5 now say "PadicMeasuresIwasawaAlgebras Layer 1", while §3.10's `Needs:` (line 706) and the contracts (line 1974) keep "PadicMeasuresIwasawaAlgebras L1"; likewise "GroebnerGeometry Layer 4" beside "GroebnerGeometry G4" (five lines), "`ModularCurves` §7.4" and "§0.9" beside "§§4D and 7D", and "SchemeAndStackFoundations Layer 5" beside "SF.2" and "SF.5" (lines 1390, 1972), which no table of former labels in SchemeAndStackFoundations explains. One spelling per supplier would spare a reader the comparison. These lines are the same on `main`.

## Previous findings

- The previous review (of `382c87f`) had no finding.
- C01 (previous) — repaired: §3.2 and the PurityOfBranchLocus contract entry now read word for word as at the heads of #5277 (`4321b8e`) and #5289 (`faf2a9e`); a three-way merge of this README with each, from the merge base, is clean.
- N01 (previous) — not repaired: line 420 unchanged; carried as N01 above.
- N02 (previous) — not repaired: the mixed labels stand (one more line now says "Layer 1"); carried as N02 above.

## Verified sound

The diff changes no target of the roadmap; the rows are for the three changed sentences.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| Contracts, PurityOfBranchLocus entry: over regular local `A` of dimension `d`, a nonzero finite `M` of depth `e` has a finite free resolution of length `d−e` | `A=k[[x,y]]`: `M=k`, `A/(x)`, `A`; DVR with `M=k`; `A` a field; control `A=k[[t²,t³]]`, `M=k` (not regular) | `pd M` = 2 (Koszul), 1 (`0→A→A`), 0; 1; 0; control: infinite | `d−e` = 2−0, 2−1, 2−2; 1−0; 0−0; control: `depth A−depth M=1−0=1` | equal in every regular case; the control shows the global-dimension bound (finiteness of `pd`) is needed, as the sentence says |
| The same sentence's inputs: `gldim A=d`, `depth A=d`, Auslander–Buchsbaum | `A=k[[x,y]]`, `M=k` | `pd M+depth M=2+0` | `depth A=2=dim A` | pinned `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`, `TauCeti.IsRegularLocalRing.depth_eq_ringKrullDim`, `ModuleCat.projectiveDimension_add_depth_eq_ringKrullDim` state these; no input is unowned |
| §3.2: the regular-local finite-module bound is the named declaration (global dimension equal to `dim A`) | `A=k[[x]]`, `M=k[[x]]/(x²)`; `A=k[[x,y]]`, `M=k`; `A=k[x]/(x²)` (not regular), `M=k` | `pd M` = 1; 2; infinite | `dim A` = 1; 2; 0 | bound holds, attained by `k`; fails without regularity, so the hypothesis is used. The declaration is an equality whose `≤` half is the bound |
| Layer 5 Dependencies: PadicMeasuresIwasawaAlgebras Layer 1 for finite group-ring quotients | `Γ=ℤ_p`, level `n=0`, `1` | `ℤ_p[[Γ]]→ℤ_p[Γ/p^nΓ]`: rank 1 (augmentation); rank `p` | supplier §§1.1, 1.7: finite projections `π_q` to `A →₀ R`, comparison with `lim_U ℤ_p[Γ/U]` | the layer exists under that heading and states the finite quotients and their compatibility |

The rows for every other statement stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | PurityOfBranchLocus §0.3 | yes: the §0.3 row of its table of former sections and the declaration table after it | yes | 00O7 resolves to `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`, 00OC to `TauCeti.isRegularLocalRing_tfae`, 090V to the Auslander–Buchsbaum formula |
| 3.2 | EnhancedDerivedSheaves §E1.6 | yes: `### E1.6 Perfect 𝔽_p-algebras`, with its table of names resolving to pinned declarations | yes | the regular global-dimension chain; this part of the sentence is unchanged |
| Layer 5 Dependencies | PadicMeasuresIwasawaAlgebras Layer 1 | yes: `## Layer 1: completed group rings and convolution` | yes | finite projections (§1.1) and the comparison with the completed group algebra (§1.7) |
| Exact supplier contracts | PurityOfBranchLocus §0.3 | yes, as above | yes | finite free and minimal resolutions (0CXF, 00MT), 090V, 00NT, 00O7, 00OC, each with its pinned declaration |
| Exact supplier contracts | SchemeAndStackFoundations §0.17 | yes | yes | depth; unchanged clause of the changed line |

- Library declarations opened at the pin: 5 (`TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` and `TauCeti.isRegularLocalRing_tfae` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; `TauCeti.IsRegularLocalRing.depth_eq_ringKrullDim` in `…/RegularLocalRing/CohenMacaulay.lean`; `ModuleCat.projectiveDimension_add_depth_eq_ringKrullDim` in `…/RegularLocalRing/AuslanderBuchsbaum/Basic.lean`; `free_of_isCohenMacaulay` in `…/RegularLocalRing/Free.lean`).
- Cross-roadmap citations resolved: 5 in 4 supplier READMEs on `main` (table above).
- Seeded sample: none of the fifteen targets lies in a changed line or cites one.
- Against the other open pull requests: lines 522 and 1967 are identical to the same lines at the heads of #5277 and #5289; line 1194 is identical to `main`'s. Three-way merges of this README with both heads are clean.
- README record: the 9 layers and every `##` heading of the merge base are kept; one `###` heading (§3.12a) is added, as before. `Suggested.lean` is unchanged since `382c87f`.
- Changes outside the folder: every changed path lies in a roadmap folder or family index the pull request owns; nothing else differs from the merge base with `main`.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; no declaration changed, so the one-tactic probe has nothing new to test. Pull request text: its sentence on this folder (§3.12a from a Tau Ceti determinant formula) agrees with the head; the three changed lines add nothing a reader must be told.

Overlap check: read DirectSummandsAndBigCohenMacaulay, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebraPartII (as in the previous review; the change adds no object); nothing shared by the changed lines, which only cite PurityOfBranchLocus (owner of the regular-local homological statements, realised in Tau Ceti), PadicMeasuresIwasawaAlgebras and SchemeAndStackFoundations.

Source independence: 3 passages compared (changed passages only: the three changed sentences) with 3 supplier sections and 4 pinned docstrings; none shared beyond declaration names, Stacks tags and the formula `pd M+depth M=depth A`. Largest share of the change's locators: none added. Arrangement not compared: no layer is added, removed or reordered.

Research link: The roadmap is the commutative algebra of Taylor–Wiles–Kisin and derived patching (Kisin; Khare–Wintenberger 2009; Calegari–Geraghty 2018), used in modularity lifting (Boxer–Calegari–Gee–Pilloni 2021; Allen et al. 2023); §3.12a is the order function of Stacks §10.121, consumed by ReducibilityIdealsAndUltrafilterPatching 3.17. Rests on the README's summary and References.

## Not verifiable

- Whether the tree-wide revisions by another author that the previous review listed as conflicting with this pull request touch this README was not recomputed; the two conflicts known to lie in it, with #5277 and #5289, are gone.

## Source issues

- none

## For the human reviewers

- none
