# Review of CrystallineCohomology (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `36dba3e`. Accepted: the one changed line, the *Needs:* line of *Componentwise branch purity*, now names the Tau Ceti declaration that states the stalk form of unramifiedness in place of a retired section of PurityOfBranchLocus, and the declaration exists at the pin and states exactly what the proof sketch uses. Two small corrections (one on two sentences the change leaves behind, one on untouched text) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — Two sentences of this README still cite PurityOfBranchLocus §0.1, which the changed *Needs:* line no longer does

The pull request replaces "PurityOfBranchLocus §0.1 (stalk form of unramifiedness)" in the *Needs:* line of *Componentwise branch purity* (line 8303) by the declaration `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap`, because PurityOfBranchLocus has no §0.1 heading any more. The same dependency is stated twice elsewhere in the README with the old number: the supplier entry "**PurityOfBranchLocus**, §§0.1 and 2.1–2.2: §0.1's `Scheme.Hom.unramifiedAt_iff_stalkMap`" (line 474) and the Dependencies sentence "Its componentwise branch-purity adapter uses PurityOfBranchLocus §§0.1 and 2.2" (line 631). Neither is broken: PurityOfBranchLocus keeps a table of former sections that sends §0.1 to this declaration. But a reader now finds three statements of one dependency in two forms, and the description says retired sections are replaced by the native declarations. The smallest change is to write, in both places, "Tau Ceti `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap` and PurityOfBranchLocus §2.2" (§§2.1–2.2 at line 474); or to leave them and rely on the table.

## C02 — Untouched text (`TauCetiRoadmap/CrystallineCohomology/README.md`, *Crystalline projective-bundle formula*, line 3607): the route cites (a) of the projective-space computation "over any ring", which (a) does not state

The proof sketch attributes the freeness of `H^*(ℙ^r_T,Ω^•)` over `Γ(T,O_T)`, for an arbitrary affine PD thickening T, to "the de Rham cohomology of projective space over any ring in (a) of *Proper smooth tests and a crystalline torsion surface*". That target computes the de Rham ring only over `W_n(k)`. The argument of (a) is valid over every ring, so nothing is false; "by the argument of (a), which holds over every base ring" would be exact. This is a remark for a separate pull request: this one did not write the passage.

## N01 — Untouched text (`TauCetiRoadmap/CrystallineCohomology/README.md`, *Needs:* lines of Layer CR.3:duality, lines 7436–7440): a layer of SchemeAndStackFoundations is named where its sections could be

"SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …)" names italic titles that are not headings of that roadmap; its §§2.18–2.19 hold the statements. For a separate pull request.

## Previous findings

The previous review of this folder read another pull request (its §CR.7.4 addition is not part of this head) and had no finding. Its small correction (the route of the projective-bundle formula) and its format note concern text that this head has unchanged from `main`; they are C02 and N01 above, as remarks on untouched text.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.5:log-algebra.4, *Componentwise branch purity* (*Needs:*) | Tau Ceti `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap` | yes: `TauCeti/AlgebraicGeometry/Morphisms/StalkMap.lean`, in `namespace Scheme.Hom` under `AlgebraicGeometry` | yes: for `f` locally of finite type, an open neighbourhood on which `f` is formally unramified exists iff `(f.stalkMap x).hom.FormallyUnramified` | a finite `f` is locally of finite type, so the hypothesis is met |
| CR.5:log-algebra.4, *Componentwise branch purity* (*Needs:*) | PurityOfBranchLocus §2.2 | yes: `### 2.2 The global corollary` (on main; the pull request does not change that folder) | yes: X, Y integral, X normal, Y regular, f finite dominant generically étale; étale iff stalk maps formally unramified at all points with stalk dimension 1 | the adapter applies it per component |
| CR.5:log-algebra.4, *Componentwise branch purity* (*Needs:*) | SchemeAndStackFoundations §0.30 | yes: `### 0.30 Normal schemes, codimension-one points under finite morphisms, ramification at a point` | yes: `IsNormalScheme`, regular ⇒ normal | the pull request's change to that folder does not touch §0.30 |
| CR.5:log-algebra.4, absolute Abhyankar statement (*Needs:*, untouched text) | LocalPurity §§2.1–2.2 | yes: `### 2.1 Purity for regular local rings`, `### 2.2 Spreading out and extension across points where purity holds` (on main; the pull request does not change that folder) | yes: §2.1 gives purity for regular local `A` of dimension ≥ 2; §2.2 gives spreading out from a local scheme and extension of finite étale covers of a Noetherian scheme across points where purity holds | used at points of codimension ≥ 2 of the regular `X′`, so the dimension hypothesis is met |
| CR.5:log-algebra.4, absolute Abhyankar statement (*Needs:*, untouched text) | PurityOfBranchLocus §2.2 (through *Componentwise branch purity*) | yes: `### 2.2 The global corollary` | yes: same statement as the row above for §2.2 | applied to each normal integral component of the normalization, which dominates `X′` and is generically étale |
| CR.5:log-algebra.4, absolute Abhyankar statement (*Needs:*, untouched text) | AbhyankarLemma §§0.1–0.3, 1.1, 3.3–3.4 | yes: `### 0.1`, `### 0.2`, `### 0.3`, `### 1.1`, `### 3.3`, `### 3.4` at this head (the pull request changes one line of that folder, in none of these statements) | yes: §0.1 unramified, tame and totally ramified extensions of a DVR; §0.2 Kummer extensions; §0.3 Abhyankar for DVRs; §1.1 tame covers in codimension one; §3.3 regular-divisor Abhyankar; §3.4 the normalization | hypotheses (locally Noetherian `X`, regular divisor, tame in codimension one) cover the use per branch of the strict normal crossings divisor |

Former citation, for the record: PurityOfBranchLocus has no §0.1 heading; its table of former sections maps §0.1 to `unramifiedAt_iff_stalkMap` and five sibling declarations in the same file, so the new citation names the same statement as the old one.

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| *Componentwise branch purity*, statement the changed line serves | `⨿ Spec L_i → Spec K`, L_i/K finite separable; `Spec k[x,y]/(y²−1) → Spec k[x]`, char ≠ 2 | no codimension-one points, each component étale: étale / README Check: étale. Two copies of `𝔸¹`, each an isomorphism: étale / Check: étale | holds |
| same, generic étaleness needed | `K=𝔽_p(t)`, `L=K[u]/(u^p−t)`, all p incl. 2 | `Ω¹_(L/K)=L·du≠0` (d(u^p−t)=0 over K), not étale; codimension-one condition empty / Check: same; hypothesis fails so no contradiction | holds |
| same, unramifiedness needed | `k[x]→k[t]`, `x↦t²`, char 0 | `Ω=k[t]dt/(2t dt)=k[t]/(t)·dt≠0` at t=0, stalk dimension 1 / Check: same | holds |
| same, dominance of every component | `𝔸¹ ⊔ Spec k → 𝔸¹` | fibre degree 1 off 0 and 2 at 0: not flat; second component not dominant / Check: same | holds |
| `unramifiedAt_iff_stalkMap` as used in the sketch | f finite, x of codimension one | finite ⇒ `LocallyOfFiniteType`; left side is "unramified at x" (Stacks 02G4), right side is the hypothesis form of §2.2 / README sketch: "unramifiedness at a point is formal unramifiedness of the stalk map" | holds |
| Description, counts | folders changed by the pull request | this folder + 19 others = 20 / description: "20 roadmaps"; "adds no roadmap targets and introduces no new mathematical statements": the diff here changes one *Needs:* item | holds |

- Change read: 1 insertion, 1 deletion, both the *Needs:* line at line 8303. No heading, layer, statement, Check or Lean declaration changed; the README at the merge base and the head have the same 7 layers.
- Library declarations opened at the pin: 1 (`unramifiedAt_iff_stalkMap`, `TauCeti/AlgebraicGeometry/Morphisms/StalkMap.lean`), with its use in `Morphisms/RamificationLocus.lean`.
- Cross-roadmap citations resolved: 2 (PurityOfBranchLocus §2.2 and its former-section table; SchemeAndStackFoundations §0.30), plus the two unchanged sentences of C01.
- Supplier order: `depcheck: 37 roadmaps, 147 edges, 0 problem(s)`; no upward or cyclic edge; the change removes no supplier and adds none (PurityOfBranchLocus stays through §2.2).
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged and its three signatures are as on `main`.
- Seeded sample: none of the 15 targets lies in the changed passage or in a passage it affects. Source locators opened this round: 0 (the changed line cites a library declaration; the Stacks links of the paragraph are unchanged).
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id is dropped or defined only by an open revision; the conflict of this pull request with another open one lies in two other folders, not this one.
- Files outside the folder: 19 other roadmap READMEs, each the pull request's own, and three generated lists under `goals/` (see the line on checks set aside).
- Source independence: 1 passage compared (changed passages only) with 0 sources: the changed *Needs:* line cites a library declaration and no source text; largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the roadmap builds Berthelot's crystalline cohomology, the saturated de Rham–Witt complex of Bhatt–Lurie–Mathew (*Revisiting the de Rham–Witt complex*) and the Hyodo–Kato log-crystalline comparison used in semistable p-adic Hodge theory; rests on the README's Summary and references.

## Not verifiable

- Stacks Lemma 28.7.7 (033N) and Lemma 58.21.4 (0BMB), cited in the paragraph of the changed line: not re-opened this round; the change does not touch them.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are lists the repository's goals script generates from the READMEs and its check fails when they differ from what the READMEs give, so a pull request that repairs citations must regenerate them. None of their changed lines is about a section of this roadmap.

## Source issues

- none

## For the human reviewers

- none
