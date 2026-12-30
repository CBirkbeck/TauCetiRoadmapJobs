# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: the 54 lines the folder gained since the previous review all came in with the merge of `main` (a progress report, the regenerated status page and two entries of the `Suggested.lean` docstring), so the pull request's own change to this folder, 18 lines of the README, is as the previous review read it, and the title and description still describe it. No finding. One small correction and one format note are carried, both on text this pull request did not write and neither blocking; nothing is left for the human reviewers to decide.

## C01 — Untouched text: the README's exact supplier contracts retain twelve inherited gaps

In `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, under “Exact supplier contracts”, twelve paragraphs still ask a supplier for a statement it does not have: relative crystalline constants, flattening descent, formal DVR point detection, punctured-disc patching, cutting tensors, parahoric purity, component reduction, ordinary-Levi fixers, scheme local-model representatives, Hodge immersions, the perfect-residue period-torsor comparison and the rational absolute-Hodge comparison. All twelve are in the README at the merge base; this pull request introduces none.

In a separate pull request, state each result in its supplier at the end of the appropriate layer and cite it, or state it here if it is special to this roadmap.

## N01 — Untouched text: README source locators still refer to extraction line numbers

The README carries such locators throughout, for example “KZ25 line 1183” in §2.0, with the explanation of them in the References preamble. A reader holding the published papers cannot resolve them. In a separate correction, drop these and that explanation; the theorem, section and printed-page locators beside them stay.

## Previous findings

The previous review, of `5ec944d`, had no R finding. Its other remarks:

- C01 — not repaired: the twelve inherited supplier requests remain under “Exact supplier contracts”; untouched text, carried as C01 above.
- N01 — not repaired: the extraction locators and their References explanation remain; untouched text, carried as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 Check on decaying Witt coordinates, which the new progress report cites | R=k[ε]/ε², 𝔞=(ε); x=(ε,ε,ε,…) and y=(ε,0,0,…) | 𝔞²=0, so “tends to 0 𝔞-adically” means eventually 0: x has no zero tail, excluded; y has, allowed | agrees with the README's Check and with the report's “finitely many nonzero coordinates” | none |
| `Suggested.lean` docstring: height-one Breuil–Kisin modules are at the pin | `TauCeti.KisinModule.heightLE σ E 1` | `heightLE` is defined in `TauCeti/Algebra/Category/KisinModule/Basic.lean` as the property `M.frobenius.HasHeightLE E h`; no realization functor there | the entry is true: modules present, comparison and realization missing | none |
| `Suggested.lean` docstring: frames and displays are at the pin, Zink rings are not | `TauCeti.DisplayFrame`, `TauCeti.DisplayFrame.Display` | both are structures in `TauCeti/RingTheory/DisplayFrame/` (`Basic.lean`, `Display.lean`); no Zink ring declaration found in the pinned Tau Ceti | the entry is true; the headline stays not statable | none |

No statement of the README changed since `5ec944d`; the rows for all other statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0 | VectorBundlesAndIsocrystals §1.1 | yes | yes | unchanged since the previous review |
| §4.3 | VectorBundlesAndIsocrystals §6.7 | yes | yes | unchanged since the previous review |
| §5.1 | VectorBundlesAndIsocrystals §6.7 | yes | yes: torsors for a smooth affine connected group | unchanged since the previous review |
| §5.1 | PadicHodgeTheory §3.5 | yes | yes: unramified representations among crystalline ones | unchanged since the previous review |
| §5.1 | SchemeAndStackFoundations §0.6 | yes | yes: extension across a depth-two point | unchanged since the previous review |

- Changed passages since `5ec944d`: 54 lines, in the progress report, the status page and the `Suggested.lean` docstring; all three files are identical to `main`'s at this head, and the README is byte-for-byte as at `5ec944d`. No section, target, source or Lean declaration added or removed.
- The folder's difference from `main` is the README's 18 lines (9 in, 9 out), which the description's entry for this roadmap describes: the three-step route of §5.1, the perfect-residue range of §4.1 and the citation of PadicHodgeTheory §3.5.
- Description's counts recomputed at this head: 107 files against `main` = 91 READMEs + 15 `Suggested.lean` + the record file; the repository's fingerprint check reports 2470 sections of 86 roadmaps, 2422 editorial and 48 strengthened, none unclassified, as the description says.
- Library declarations opened at the pin: 3 (`TauCeti.KisinModule.heightLE`, `TauCeti.DisplayFrame`, `TauCeti.DisplayFrame.Display`).
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check (twelve inherited gaps, none new); none set aside. `core = true` is set.
- Dependency check: `depcheck: 169 roadmaps, 1177 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean` exited 0 with no output; the file has no named declaration, so there is no signature or one-tactic probe to make. Seeded sample: every sampled target lies in README text unchanged since `5ec944d`; none was re-read.
- Filed text: none found.

Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, PadicHodgeTheory; nothing shared. The boundaries stand as in the previous review; no cited id is dropped by an open pull request, and the one other open pull request changing this folder merges cleanly.

Source independence: changed passages only; the changed lines are a progress report and docstring entries that cite no source, so 0 passages compared. KPZ26 has the largest share of the locators, as counted in the earlier rounds; no layer added, removed or reordered, so the earlier arrangement check stands.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025); rests on the README's summary and references and on KP18 §3.3 and KZ25 §3.3 as read in the earlier rounds.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Kisin–Pappas–Zhou, Forum of Mathematics, Pi 14 (2026), Kisin–Pappas, Publ. Math. IHÉS 128 (2018), Lau, Algebra & Number Theory 8 (2014), each read from the article's own first page; Kisin, J. Amer. Math. Soc. 30 (2017), from the README only. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report for this folder was not available to this review; the kinds the record file gives were not assessed (only its totals were recomputed).
- Kisin17's journal venue: the author's version read in the earlier rounds does not print it.

## Source issues

- none

## For the human reviewers

- none
