# Review of EtaleDualityAndPerverseSheavesPartII (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `05dde72`. Accepted with no finding: the changed Scope sentence, which drops flattening from what AdicCoefficientsAndComparisonsPartII owns, is true at this head; I checked it, each other object it lists, and the untouched passages that rely on the altered adic §0.6 (the flattening step of §0.3 against ILO14 II 3.2.1 and 3.2.3, and the supplier contract). The head is the one the previous review read, so its remarks stand: two small corrections (the README now names no owner for the flattening that §0.3 uses; four supplier gaps inherited from `main` remain in untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — After the change the README names no owner for the flattening that §0.3 uses, and §0.3 still takes it from the adic roadmap

The changed sentence in Scope and ownership (line 1541) correctly drops flattening from AdicCoefficientsAndComparisonsPartII, but no other line now names its owner, so a reader who asks who supplies the flattening step of §0.3 finds the adic roadmap disclaiming it and nobody claiming it. The step is still cited to the adic roadmap: the route of §0.3 (line 123) reads "Flatten Y → X by an admissible blow-up (Raynaud–Gruson; AdicCoefficientsAndComparisonsPartII §§PA.0.2–PA.0.8, PA.0.11)", its *Needs:* line (line 125) and Layer 0's Dependencies (line 261) cite the same range, and the adic contract (line 1618) still says to use those sections "for … flattening". At this head adic §0.6 opens "Flattening by admissible blow-ups over a quasi-compact quasi-separated base is SchemeAndStackFoundations §4.12a" and takes both parts from there; the adic Scope no longer claims "finite-type flattening beyond the proper case". The SchemeAndStackFoundations bullet on line 1539 lists §§0.12–0.16, 0.20–0.21, 2.12, 2.15–2.16 and 4.16–4.20, and no line of this README cites §4.12 or §4.12a.

The smallest repair is one clause at the end of line 1541: flattening by admissible blow-ups, used in §0.3, is SchemeAndStackFoundations §4.12a, which AdicCoefficientsAndComparisonsPartII §0.6 takes from there. A fuller one cites SchemeAndStackFoundations §4.12a in the route and *Needs:* of §0.3 and in Layer 0's Dependencies, adds it to line 1539 and to that supplier's contract, and drops "flattening" from line 1618. §4.12a rather than §4.12 is the right section: the proof of Théorème 3.2.1 (ILO14 II, p. 29) flattens the maps X_i → U_i → X, which are of finite type and not proper, while §4.12 states the proper case over a noetherian integral base.

## C02 — Untouched text: four supplier contracts in `## Exact supplier contracts` (README lines 1598, 1602, 1614, 1632) still declare gaps

These lines, unchanged from `main`, read "What … must provide (gap:…)": henselian quasi-excellence and catenarity (SchemeAndStackFoundations §0.21), Elkik's finite-algebra equivalence (SchemeAndStackFoundations §0.14), equicharacteristic Cohen coefficients (DeformationAndDerivedPatchingAlgebra §1.10) and generic constructibility over a noetherian base (EtaleCohomologyFoundations §F.3). The repair, for a separate pull request, is to state each in its supplier as a new section at the end of the layer holding the cited section and to cite it here, or to state it in this roadmap if it is special to it.

## N01 — The changed line cites the adic sections in a form the same README writes otherwise elsewhere

Line 1541 keeps "§§PA.0.2–PA.0.8, PA.0.11, PA.1.2–PA.1.4, PA.4.1–PA.4.8 and PA.5.1–PA.5.4", while the adic headings carry `0.2`, `1.2`, `4.1`, … and the *Needs:* lines of this README (for example line 125) already write §§0.2–0.8, §0.11. The description of the pull request itself says the `PA.` form is not resolved by the repository's reader. Writing line 1541 as the *Needs:* lines do would make it resolve.

## N02 — Untouched text: about 110 README lines cite sources by a line number of a text extraction

For example "ILO14 lines 10337, 10557" (line 1650) and the Conventions (line 25). A reader holding the published text cannot use them; each one I opened already has the theorem, section or printed page beside it, so the "line N" clauses can go, in a separate pull request.

## Verified sound

Earlier findings: the previous review, of this same head, had no finding. Its two small corrections and two format notes are not repaired (no commit since) and stand as C01, C02, N01, N02. `main` has moved from `05dde72` to `ecfde0d` without touching this folder's README or the three supplier READMEs (only generated progress files of CrystallineCohomologyPartII changed).

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Line 1541 (changed): objects the adic roadmap owns | Each listed object against the adic README at head | Max dominance §0.2; alterations §0.3; degrees §0.4; snc §0.8; surfaces §0.11; RZ 1.2–1.4; log §§4.1–4.8; stable §§5.1–5.4: all present | True |
| Line 1541: flattening removed | Adic §0.6 and Scope, merge base against head | Base: §0.6 states Stacks 081R/0815, Scope claims "finite-type flattening". Head: §0.6 "is SchemeAndStackFoundations §4.12a"; claim gone | Removal matches the move |
| §0.3 flattening step (affected) | X = 𝔸²_k, Y = Bl₀𝔸² → X | Fibre over 0 is ℙ¹, others points: not flat. Blow up 0: strict transform ≅ X′, finite flat of degree 1 | Form (2) reached |
| §0.3, nonreduced irreducible X | X = Spec k[x,ε]/(ε²), X_red = 𝔸¹ | Integral Y proper dominant over Dedekind X_red is torsion-free, so flat; trivial blow-up | Flattening is over X_red, integral |
| §0.3 source steps | ILO14 II 3.2.1 proof, 3.2.3 sketch | 3.2.1 general case (p. 29): flattens X_i → U_i → X after a modification (Raynaud–Gruson I 5.2.2). 3.2.3 (p. 31): "by flattening" reduces to the exchange | Finite-type, non-proper: §4.12a (i) is the owner: C01 |
| Contract line 1618, "for … flattening" | Adic §0.6 at head | Takes (i), (ii) of SchemeAndStackFoundations §4.12a; "No noetherian, integral or properness hypothesis" | Reachable; owner unnamed: C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, line 1541 (changed) | AdicCoefficientsAndComparisonsPartII §§0.2–0.8 | yes, at this head | yes: maximal dominance, alterations and degrees, snc supports; §0.6 now points to SchemeAndStackFoundations §4.12a | flattening rightly dropped |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §0.11 | yes | yes, resolution of quasi-excellent surfaces | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§1.2–1.4 | yes (bold-label units) | yes, Riemann–Zariski spaces | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§4.1–4.8 | yes | yes, log regular pairs and modifications | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§5.1–5.4 | yes (with 5.2a, 5.2b) | yes, stable modifications | — |
| §0.3 route and Needs, lines 123, 125 (affected) | AdicCoefficientsAndComparisonsPartII §§0.2–0.8 for flattening | yes | only through §0.6, which points to SchemeAndStackFoundations §4.12a | C01 |

- Source locators checked against the text: 2 (ILO14 II Théorème 3.2.1 with its proof, `ILO-final-II` lines 301–345, printed pp. 28–29; Théorème 3.2.3 with its sketch, lines 389–404, printed p. 31). The seeded targets (0.8, 1.2, 2.3, 3.3–3.6, 4.1, 4.2, 5.1, 5.3, 5.4, 6.5, 6.12, 8.2) lie in text the change neither touches nor affects.
- Cross-roadmap citations resolved: 6 (table above), plus SchemeAndStackFoundations §4.12 and §4.12a at this head.
- Automatic checks rerun at this head: every text check is at 0; the only flags are the three other folders of the pull request (set aside below) and the note of four inherited gaps (C02).
- Dependency check (`--movable --pr 6668`), full output: `depcheck: 38 roadmaps, 145 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` exited with only nine "declaration uses `sorry`" warnings (lines 94, 117, 210, 254, 291, 311, 326, 349, 371). The file is unchanged since the merge base, so no signature was recompared.
- Record: the README at the merge base has 9 layers and the head keeps all; no heading and no Lean declaration is removed.
- Title and description: the sentence about this folder ("one sentence that named the adic roadmap as the owner of flattening is corrected") is true at this head; no supplier is added or dropped here. The other open pull request that changes this roadmap merges cleanly with this one.

Downstream use: not required in a review of the change. For the affected §0.3 (2), 4 clauses: irreducible quasi-excellent X → Conventions and SchemeAndStackFoundations §0.21; proper Y → X of degree prime to ℓ → §0.3 (1); flattening → SchemeAndStackFoundations §4.12a (reached only through adic §0.6: C01); Nisnevich exchange → ILO II 3.2.1–3.2.3 with SchemeAndStackFoundations §§0.12–0.16.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisonsPartII; the one shared object the change concerns, flattening of schemes by admissible blow-ups, is owned by SchemeAndStackFoundations (§4.12, and §4.12a added by this pull request); adic §0.6 only points to it.

Source independence: changed passages only; 2 passages compared with 1 source (line 1541, which is ownership bookkeeping citing no source, and the affected route sentence of §0.3 against ILO14 II 3.2.1 and 3.2.3), none shared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4–6 build Gabber's uniformization, finiteness, affine Lefschetz and duality theorems for quasi-excellent schemes (Illusie, Laszlo and Orgogozo, 2014); Layers 7–8 give the local Lefschetz and tilting inputs of Česnavičius and Scholze (2024) on purity for flat cohomology. Rests on the README Summary and on ILO14 II.

## Not verifiable

- None for the change: the one source passage it affects (ILO14 II 3.2.1, 3.2.3) was read.

Automatic checks set aside as false positives: a hand run of the checks, which is not told which folders are the pull request's own, reports the changes to AdicCoefficientsAndComparisonsPartII, CrystallineCohomologyPartII and SchemeAndStackFoundations as changes outside this folder; all three are the pull request's own, each with its own review, and nothing else outside the folder changes.

## Source issues

- none

## For the human reviewers

- none
