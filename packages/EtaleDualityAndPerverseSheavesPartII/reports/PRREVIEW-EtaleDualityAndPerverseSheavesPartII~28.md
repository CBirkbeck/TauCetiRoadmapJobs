# Review of EtaleDualityAndPerverseSheavesPartII (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `05dde72`. Accepted with no finding: the changed Scope sentence, which drops flattening from what AdicCoefficientsAndComparisonsPartII owns, is true at this head, and I checked it, every other object it lists, and the untouched passages that cite the altered adic §0.6 (the flattening step of §0.3 against ILO14 II 3.2.1 and 3.2.3, and the supplier contract). There are two small corrections, none blocking: no owner of the flattening that §0.3 uses is now named anywhere in the README, and four supplier gaps inherited from `main` remain in untouched text; there are also two format notes. Nothing is left for a human to decide.

## C01 — After the change the README names no owner for the flattening that §0.3 uses, and §0.3 still takes it from the adic roadmap

The changed sentence on line 1541 correctly drops flattening from AdicCoefficientsAndComparisonsPartII. But nothing else in the README now names an owner for it. A reader who checks who supplies the flattening step of §0.3 finds the adic roadmap disclaiming it, and no other owner in Scope and ownership or in the supplier contracts. The step is still cited to the adic roadmap: the route of §0.3 (line 123) reads "Flatten Y → X by an admissible blow-up (Raynaud–Gruson; AdicCoefficientsAndComparisonsPartII §§PA.0.2–PA.0.8, PA.0.11)". Its *Needs:* line (line 125) and Layer 0's Dependencies (line 261) cite the same range, and the adic contract (line 1618) still says to use those sections "for … flattening". At this head, adic §0.6 says the theorem is SchemeAndStackFoundations §4.12a and only takes it from there, and the adic Scope and ownership no longer claims "finite-type flattening". The SchemeAndStackFoundations bullet on line 1539 lists §§0.12–0.16, 0.20–0.21, 2.12, 2.15–2.16 and 4.16–4.20, and no line of the README cites §4.12 or §4.12a. So the statement is reached only through adic §0.6, which just points to SchemeAndStackFoundations §4.12a.

The smallest repair is to cite SchemeAndStackFoundations §4.12a in the route and *Needs:* of §0.3 and in Layer 0's Dependencies, add §4.12a to the SchemeAndStackFoundations ranges on line 1539 and to its contract, and drop "flattening" from line 1618. §4.12a is the right section rather than §4.12. §4.12 covers the step as the route writes it: Y → X_red is proper, and the base is noetherian and integral. But the source's proof of Théorème 3.2.1 (ILO14 II, p. 29) flattens maps X_i → U_i → X, and these are of finite type but not proper. A shorter alternative is one clause at the end of line 1541 saying that flattening, used in §0.3, is SchemeAndStackFoundations §4.12a, which AdicCoefficientsAndComparisonsPartII §0.6 takes from there.

## C02 — Untouched text: four supplier contracts inherited from `main` still declare gaps

In `## Exact supplier contracts`, lines 1598, 1602, 1614 and 1632 still read "What … must provide (gap:…)". They cover henselian quasi-excellence and catenarity (SchemeAndStackFoundations §0.21), Elkik's finite-algebra equivalence (§0.14), equicharacteristic Cohen coefficients (DeformationAndDerivedPatchingAlgebra §1.10), and generic constructibility over a noetherian base (EtaleCohomologyFoundations §F.3). The repair is to state each one in its supplier as a new section at the end of the layer that holds the cited section, and cite it here; or to state it here if it is special to this roadmap. This belongs in a separate pull request.

## N01 — The changed line cites the adic sections in a form the same README has dropped elsewhere

Line 1541 keeps "§§PA.0.2–PA.0.8, PA.0.11, PA.1.2–PA.1.4, PA.4.1–PA.4.8 and PA.5.1–PA.5.4". The headings carry `0.2`, `1.2`, `4.1` and so on. The pull request's description says the repository's reader does not resolve the `PA.` form, and the *Needs:* lines of this README (67, 125, 187, 465, 483, 499, 1107) already write §§0.2–0.8, §0.11 and so on. Writing line 1541 the same way would make it match.

## N02 — Untouched text: about 110 lines cite sources by extraction line number

Examples are line 1650 ("ILO14 lines 10337, 10557") and the Conventions on line 25. Each one I read already gives the theorem, section or printed page beside it, so the "line N" clauses could be dropped in a separate pull request.

## Verified sound

Earlier findings: the previous review had no finding. Its small correction (the inherited gaps) and two format notes (extraction line numbers) are not repaired. They lie in text this change leaves untouched, and stand here as C02 and N02. Its question about Illusie's trait hypotheses concerns §5.5, which the change does not affect. `main` has not changed this folder or the three supplier folders since `05dde72`.

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Line 1541 (changed): objects owned by the adic roadmap | Each listed object against adic at head | Max dominance §0.2; alterations §0.3; degrees §0.4; snc §0.8; surfaces §0.11; RZ §§1.2–1.4; log §§4.1–4.8; stable §§5.1–5.4: all present | True |
| Line 1541: flattening removed | Adic §0.6 and Scope, merge base vs head | Base: §0.6 stated Stacks 081R/0815 itself, Scope claimed it. Head: §0.6 "is SchemeAndStackFoundations §4.12a", Scope claim gone | Removal matches the move |
| §0.3 flattening step (affected) | X = 𝔸²_k, Y = Bl₀𝔸² → X | Fibre over 0 is ℙ¹, so not flat; U = X∖{0}; blowing up the origin gives strict transform ≅ X′, finite flat of degree 1 | Form (2) reached; §4.12's hypotheses hold |
| §0.3, nonreduced irreducible X | X = Spec k[x,ε]/(ε²), X_red = 𝔸¹ | Integral Y proper and dominant over a Dedekind base is torsion-free, hence flat; identity blow-up | Flattening over X_red, which is integral |
| §0.3 source steps | ILO14 II 3.2.1 proof, 3.2.3 sketch | 3.2.3 (pp. 30–31): flattens proper Y → X. 3.2.1 (p. 29): flattens X_i → U_i → X, finite type, not proper | Needs §4.12a (i), not only §4.12: C01 |
| Contract line 1618, "for … flattening" | Adic §0.6 at head | Restates (i) and (ii) of SchemeAndStackFoundations §4.12a, with no noetherian, integral or properness hypothesis | Reachable, owner unnamed: C01 |
| §6.4 (seeded; cites adic §§0.2–0.8) | Its route and Needs | Uses excellent-surface resolution (§0.11), affine Lefschetz and purity; no flattening | Not affected by the change |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, line 1541 (changed) | AdicCoefficientsAndComparisonsPartII §§0.2–0.8 | yes, at this head | yes: maximal dominance, alterations and degrees, snc supports; §0.6 now points to SchemeAndStackFoundations §4.12a | flattening rightly dropped |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §0.11 | yes | yes, resolution of quasi-excellent surfaces | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§1.2–1.4 | yes (bold-label units) | yes, Riemann–Zariski spaces | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§4.1–4.8 | yes | yes, log regular pairs and modifications | — |
| Scope, line 1541 | AdicCoefficientsAndComparisonsPartII §§5.1–5.4 | yes (with 5.2a, 5.2b) | yes, stable modifications | — |
| §0.3 route and Needs, lines 123, 125 (affected) | AdicCoefficientsAndComparisonsPartII §§0.2–0.8 for flattening | yes | only through §0.6, which points to SchemeAndStackFoundations §4.12a | C01 |

- Source locators checked against the text: 2 (ILO14 II Théorème 3.2.1 with its proof, printed p. 29; Théorème 3.2.3 with its sketch, pp. 30–31). The other seeded targets lie in text the change neither touches nor affects.
- Library: the pinned Mathlib and Tau Ceti have no flattening by blow-up and no strict transform (searched for `flattening`, `strictTransform`, `Raynaud`).
- Cross-roadmap citations resolved: 6 (table above), plus SchemeAndStackFoundations §§4.12 and 4.12a at this head.
- Automatic checks rerun at this head: everything passes except the three flags on the pull request's own supplier folders (set aside below). The four inherited gaps are C02.
- Dependency check (`--movable --pr 6668`), full output: `depcheck: 37 roadmaps, 153 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` exited 0. The only warnings are nine "declaration uses `sorry`" (lines 94, 117, 210, 254, 291, 311, 326, 349, 371). The file is unchanged since the merge base.
- Record: the README at the merge base has 9 layers, and the head keeps all of them. No heading and no Lean declaration is removed.
- Title and description: the sentence about this folder ("one sentence that named the adic roadmap as the owner of flattening is corrected") is true at this head. No supplier is added or dropped here. The other open pull request that changes this roadmap merges cleanly with this one.

Downstream use: not required in a review of the change. For the affected §0.3 (2), 4 clauses: irreducible quasi-excellent X → Conventions and SchemeAndStackFoundations §0.21; proper Y → X of degree prime to ℓ → §0.3 (1); flattening of Y → X_red → SchemeAndStackFoundations §4.12a (now reached only through adic §0.6: C01); Nisnevich exchange → ILO II 3.2.1–3.2.3 with SchemeAndStackFoundations §§0.12–0.16.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles and AdicCoefficientsAndComparisonsPartII. For the object the change moves, flattening of schemes by admissible blow-ups, the owner is SchemeAndStackFoundations (§4.12, and §4.12a added here). Adic §0.6 only points to it, and ClassicalAdicEtaleCohomology cites SchemeAndStackFoundations §4.12. AdicSpacesPartIII's flattening is the rigid-analytic theorem, a different object. Nothing else the change touches is shared.

Source independence: changed passages only. 2 passages compared with 1 source: line 1541, which is ownership bookkeeping and cites no source, and the affected route sentence of §0.3 against ILO14 II 3.2.1 and 3.2.3. Nothing is shared beyond the word for flattening. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2, 4–6 build Gabber's finiteness, affine Lefschetz and duality theorems for quasi-excellent and excellent schemes (Illusie, Laszlo and Orgogozo, 2014). Layers 7–8 give the local Lefschetz and tilting results that Česnavičius and Scholze (2024) use for purity of flat cohomology. Rests on the README Summary and on ILO14 II.

## Not verifiable

- None for the change: the one source passage it affects (ILO14 II 3.2.1, 3.2.3) was read.

Automatic checks set aside as false positives: a hand run of the checks, which does not know which folders are the pull request's own, flags AdicCoefficientsAndComparisonsPartII, CrystallineCohomologyPartII and SchemeAndStackFoundations as changes outside this folder. All three are the pull request's own, each with a review of its own, and nothing else outside them changes.

## Source issues

- none

## For the human reviewers

- none
