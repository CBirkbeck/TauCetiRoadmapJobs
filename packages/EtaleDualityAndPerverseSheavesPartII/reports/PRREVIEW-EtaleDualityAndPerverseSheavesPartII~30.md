# Review of EtaleDualityAndPerverseSheavesPartII (pull request #6668 at b9f91cb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `8768789`, with the pull request's title and description read against this head. Accepted with no finding: the Scope entry now names SchemeAndStackFoundations §4.12a as the owner of the flattening that the route of §0.3 uses, which is true at this head and settles the earlier small correction; the title and every sentence of the description agree with the head. One small correction (four supplier gaps inherited from `main`, in untouched text) and two format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts in `## Exact supplier contracts` (README lines 1598, 1602, 1614, 1632) still declare gaps

These lines, unchanged from `main`, read "What … must provide (gap:…)": henselian quasi-excellence and catenarity (SchemeAndStackFoundations §0.21), Elkik's finite-algebra equivalence (SchemeAndStackFoundations §0.14), equicharacteristic Cohen coefficients (DeformationAndDerivedPatchingAlgebra §1.10) and generic constructibility over a noetherian base (EtaleCohomologyFoundations §F.3). The repair, for a separate pull request, is to state each in its supplier as a new section at the end of the layer holding the cited section and to cite it here, or to state it in this roadmap if it is special to it.

## N01 — The changed Scope entry cites the adic sections in two forms within one bullet

Line 1541 keeps "§§PA.0.2–PA.0.8, PA.0.11, PA.1.2–PA.1.4, PA.4.1–PA.4.8 and PA.5.1–PA.5.4" and, in the sentence added, writes "AdicCoefficientsAndComparisonsPartII §0.6". The adic headings carry `0.2`, `0.6`, `1.2`, …, so the new sentence has the form that resolves; writing the range the same way would make the whole bullet resolve.

## N02 — Untouched text: about 110 README lines cite sources by a line number of a text extraction

For example "ILO14 lines 10337, 10557" (line 1650) and the Conventions (line 25). A reader holding the published text cannot use them; each one opened in the earlier review already has the theorem, section or printed page beside it, so the "line N" clauses can go, in a separate pull request.

## Previous findings

The previous report, of `8768789`, had no finding (no R01). Its small corrections and format notes:

- C01 (no owner named for the flattening of §0.3) — repaired: "SchemeAndStackFoundations §4.12a owns flattening by admissible blow-ups, which the route of Section 0.3 uses; AdicCoefficientsAndComparisonsPartII §0.6 takes it from there." (line 1541). The smallest repair offered was taken; the route of §0.3 (line 123) still cites the adic range, which reaches §4.12a through adic §0.6.
- C02 (four inherited gaps) — not repaired: untouched; stands as C01 above.
- N01 (the `PA.` form on line 1541) — not repaired: the range is unchanged; stands as N01.
- N02 (extraction line numbers) — not repaired: untouched; stands as N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Line 1541 (changed): "SchemeAndStackFoundations §4.12a owns flattening by admissible blow-ups" | §4.12a at this head; §4.12 beside it | §4.12a states (i) finite-type quasi-separated f, (ii) modules, over qcqs S with quasi-compact open U (Stacks 081R, 0815); §4.12 says it is "the Noetherian integral, proper case of §4.12a" | True |
| Line 1541: "which the route of Section 0.3 uses" | Route of §0.3, line 123; X = 𝔸²_k, Y = Bl₀𝔸² | Route: "Flatten Y → X by an admissible blow-up". Instance: fibre over 0 is ℙ¹, not flat; U = 𝔸²∖0 quasi-compact; blow up 0, strict transform ≅ S′, flat of degree 1 | True; §4.12a (i) hypotheses met (noetherian X is qcqs, every open quasi-compact) |
| Line 1541: "AdicCoefficientsAndComparisonsPartII §0.6 takes it from there" | Adic §0.6 and its *Needs:* at this head | §0.6: "is SchemeAndStackFoundations §4.12a, and this roadmap takes both of its statements from there"; *Needs:* "SchemeAndStackFoundations §4.12a" only | True |
| §4.12a (i), degenerate case U = S | f flat, locally f.p., finite type, quasi-separated | Only admissible blow-up is the identity (V(J) = ∅ gives J = O_S); conclusion: f of finite presentation; holds since f is quasi-compact and quasi-separated | Consistent |
| §4.12a (ii), torsion module | S = X = 𝔸¹, U = 𝔾_m, F = k[t]/(t) | F_U = 0 flat; F not flat; strict transform along blow-up of (t) is F / t-power torsion = 0, flat | Consistent; strict, not total, transform |

The rows of the previous review for untouched statements stand as in the previous review, of `8768789`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, line 1541 (changed) | SchemeAndStackFoundations §4.12a | yes, at this head (added by this pull request) | yes: flattening by U-admissible blow-ups of finite-type morphisms and of modules over a qcqs base | owner of the step §0.3 uses |
| Scope, line 1541 (changed) | AdicCoefficientsAndComparisonsPartII §0.6 | yes, at this head | yes: it takes both statements from §4.12a and its *Needs:* cites §4.12a alone | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§0.2–0.8, 0.11, 1.2–1.4, 4.1–4.8, 5.1–5.4 | yes | yes, as in the previous review; the list of owned objects is unchanged | written with the `PA.` prefix: N01 |

- Source locators checked against the text: 0 new; the changed sentence is ownership bookkeeping and cites no source. The seeded targets (0.5, 1.1, 1.6, 2.1, 2.4, 4.1, 4.2, 5.2, 5.4, 5.8, 6.6, 6.8, 6.9, 7.2, 8.1) lie in text the change neither touches nor affects; the flattening step of §0.3 was read against ILO14 II 3.2.1 and 3.2.3 in the previous review.
- Cross-roadmap citations resolved: 3 (table above), with SchemeAndStackFoundations §4.12 and §4.12a, adic §0.6, §1.6 and Scope, and CrystallineCohomologyPartII §1.5 opened at this head for the description.
- Title and description against the head, sentence by sentence: the diffstat is four READMEs and no Lean file ("No Lean file changes": true); §4.12a has parts (i), (ii), the strict transform along a blow-up, its agreement with §4.11's, the deduction of §4.12's case, a route citing Stacks 04II, 080A, 080F, 080G, 080I, and five Checks; §4.12 gains one pointing sentence; adic §0.6 keeps its heading and cites §4.12a alone; adic §1.6 cites §4.12 and Stacks 052A; the adic Scope no longer has "finite-type flattening beyond the proper case"; CrystallineCohomologyPartII no longer names the adic roadmap; the sentence about this folder matches line 1541. No sentence is contradicted and no change of this folder is unstated.
- Automatic checks rerun at this head: every text check is at 0; the only flags are the three other folders of the pull request (set aside below) and the note of four inherited gaps (C01).
- Dependency check (`--movable --pr 6668`), full output: `depcheck: 40 roadmaps, 160 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` gave only nine "declaration uses `sorry`" warnings (lines 94, 117, 210, 254, 291, 311, 326, 349, 371). The file is unchanged since the merge base, so no signature was recompared and no padding probe rerun.
- Record: the README at the merge base has 9 layers and the head keeps all; no heading and no Lean declaration is removed. The other open pull request that changes this roadmap merges cleanly with this one.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisonsPartII; the one shared object the change concerns, flattening of schemes by admissible blow-ups, is owned by SchemeAndStackFoundations (§4.12, and §4.12a added by this pull request); adic §0.6 only points to it, and this roadmap now says so.

Source independence: changed passages only; 1 passage compared with 0 sources (the sentence added to line 1541 is ownership bookkeeping citing no source), none shared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4–6 build Gabber's uniformization, finiteness, affine Lefschetz and duality theorems for quasi-excellent schemes (Illusie, Laszlo and Orgogozo, 2014); Layers 7–8 give the local Lefschetz and tilting inputs of Česnavičius and Scholze (2024) on purity for flat cohomology. Rests on the README Summary and on ILO14 II.

## Not verifiable

- None for the change: it cites no source.

Automatic checks set aside as false positives: a hand run of the checks, which is not told which folders are the pull request's own, reports the changes to AdicCoefficientsAndComparisonsPartII, CrystallineCohomologyPartII and SchemeAndStackFoundations as changes outside this folder; all three are the pull request's own, each with its own review, and nothing else outside the folder changes.

## Source issues

- none

## For the human reviewers

- none
