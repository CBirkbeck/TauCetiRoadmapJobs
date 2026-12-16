# Review of CrystallineCohomology (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `b8ec3cd`. Accepted: no finding. All 61 lines came in with the merge of main (the weak formal scheme definitions and Checks of *Rigid cohomology of smooth strata* and *Log rigid Hyodo–Kato cohomology*, and their citations of AdicSpacesPartIV §§F1.5, F1.8–F1.10, F1.17–F1.18); the pull request's own change to this folder is the 30 lines the previous review read. The merged passages cite sections that exist and state what is used, and their four computed statements hold. One small correction (the conflict with another open pull request, carried over) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The rewritten sentence of the projective-bundle route still conflicts with the rewrite of the same sentence in the open pull request #4856, and no order is stated

Both pull requests replace the parenthesis "(the de Rham cohomology of projective space over any ring in (a) of *Proper smooth tests and a crystalline torsion surface*)" in the proof sketch of the *Crystalline projective-bundle formula* (`TauCetiRoadmap/CrystallineCohomology/README.md`, lines 3611–3614), each with its own wording: this head cites Stacks Lemma 50.11.4 over `Γ(T,O_T)`; #4856 at `bb3305f` writes "which holds over every base ring" with the Hodge groups spelled out. A trial merge of the two heads reports one content conflict in this README, at that hunk (and conflicts in four READMEs of other folders). Both wordings are true; whichever merges second is rebased and keeps one of them. A line in the description saying which goes first (this one, with #4856 dropping its version of the sentence, would be natural, since the Stacks citation is the more exact) would settle it.

## N01 — Untouched text: other *Needs:* items still cite "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality* …)" by a title that is not a heading of that roadmap

For example at lines 7502–7503 and 7548. The replacement the Ekedahl trace received (§2.19, with §2.20 where Serre duality is meant) would make them resolvable. For a separate pull request; this one did not write them.

## Previous findings

The previous review (of `b8ec3cd`) had no finding (no R01). Its other remarks, for the record:

- C01 (conflict with #4856 in the projective-bundle sentence) — not repaired: the sentence is unchanged, #4856 still rewrites it, and the description states no order. Written again as C01 above.
- N01 (untouched *Needs:* items citing Layer 2 by italic titles) — not repaired, untouched. Written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.6, *Rigid cohomology of smooth strata* (statement and *Needs:*) | AdicSpacesPartIV §F1.5 (*weak-completion-universal-property*) | yes: `### F1.5 weak completions and algebras of Monsky–Washnitzer type` | yes: defines weakly complete finitely generated algebras `O_K⟨Y⟩†/J`; (a) unique extension `O_K⟨Y⟩† → S†`; (b) unique `S† → B` | over any complete DVR; used over A₀ |
| same | AdicSpacesPartIV §F1.7 (*Dagger spaces*) | yes: `### F1.7 dagger spaces, coherent modules and strict neighbourhoods` | yes (*dagger-space*) | item unchanged |
| same | AdicSpacesPartIV §§F1.8–F1.10 | yes: `### F1.8 the dagger–rigid comparison`, `### F1.9 differentials and the overconvergent de Rham complex`, `### F1.10 supports, compact support and duality` | yes: F1.9 *dagger-differentials* gives `Ω¹ = ⊕ A dX_i/(df_k)` and the integral `Ω¹_{S†/O_K}` with `⊗ K` comparison | F1.9 states the integral module for `S†`; the README writes the same formula for `A₀⟨Y⟩†/J` explicitly |
| same and *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §§F1.17–F1.18 | yes: `### F1.17 weak formal schemes`, `### F1.18 dagger generic fibres of weak formal schemes` | yes: `Spwf`, reductions `𝔛_m`, flat = no π-torsion, étale = every `𝔛_m → 𝔜_m` étale, closed immersions; `𝔛_K`, `sp`, dagger tubes | F1.17 has no smooth or flat morphisms and no fibre products: the README now defines them itself |
| *Log rigid Hyodo–Kato cohomology* (*Needs:*) | AdicSpacesPartIII Layer R2 (*Specialisation, tubes and rig-points*) | yes (item unchanged; F1.18 cites its §§R2.3–R2.4 for the same objects) | yes | unchanged item of a changed line |
| Exact supplier contracts, AdicSpacesPartIV entry; CR.6 Dependencies | §§F1.5, F1.7–F1.11, F1.17–F1.18, Layer R4 | yes, headings as above and `### F1.11 finiteness`, `## Layer R4: étale and pro-étale sites` | yes: the entry's description of each section agrees with its heading and content | AdicSpacesPartIV is on main and is not changed by this pull request |
| CR.6.4 (*Rigid cohomology of smooth strata*, statement and *Needs:*) | AdicSpacesPartIV §§F1.5, F1.7–F1.10, F1.17–F1.18 | yes: the headings quoted in the rows above, on main | yes: weak completions with their universal property, dagger spaces, dagger differentials, weak formal schemes and their dagger generic fibres and tubes | the changed passage; F1.11 is named only as not used |
| CR.6.4 (tube and Witt-model targets, *Needs:* and proof sketches) | AdicSpacesPartIV Layer R4 (*The étale site on the analytic carriers*) | yes: `## Layer R4: étale and pro-étale sites`, `### R4.1 the étale site on the analytic carriers` (*etale-site-on-analytic-carriers*) | yes: the étale site of a locally noetherian analytic adic space, which covers the adic tubes | untouched item of the changed section |
| CR.6.4 (tube targets and *Rigid cohomology of smooth strata*, *Needs:*) | AdicSpacesPartIII Layer R2 (*Generic fibres*; *Specialisation, tubes and rig-points*) | yes: `## Layer R2: formal schemes, generic fibres and Hasse domains`, `### R2.3 generic fibres`, `### R2.4 specialisation, tubes and rig-points` | yes: generic fibres of formal schemes, the specialisation map and tubes of locally closed subsets | untouched items; the changed *Needs:* line keeps "Layer R2 (tubes)" |
| CR.6.4 (PD-envelope comparison of the convergent complexes, *Needs:*) | DerivedDeRhamCohomology §PD.6 (*Universal base-compatible divided power envelope*) | yes: `### PD.6 Divided power envelopes`, bold item of that title | yes: the envelope of an ideal of an algebra over a divided power ring, compatible with the base divided powers, with its universal property | untouched item |
| CR.6.4 (weight-residue square of the Witt models, *Needs:*) | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*; *Derived sheaf tensor*) | yes: `## Layer E1: Unbounded derived sheaves and presentability`, `### E1.3 The enhanced derived category` (*enhancedDerived*), item *Derived sheaf tensor* (*derivedTensor*) | yes: `D∞(O)` of a ringed site and its total tensor by K-flat replacement | untouched items |
| CR.6.4 (*Rigid cohomology of smooth strata*, *Needs:*) | EnhancedDerivedSheaves Layer E2 (descent) | yes: `## Layer E2: Repleteness, inverse limits, Postnikov convergence and descent`, `### E2.6 Hypercovers and descent` | yes: pullback along a hypercover is an equivalence onto cartesian objects, used for the descent step of finiteness | untouched item of the changed line; cited by layer, not by section |
| CR.6.4 (weight-residue square, *Needs:*) | SchemeAndStackFoundations Layer 2 | yes: `## Layer 2: sites and scheme cohomology` at this head | yes, at layer level: sheaf cohomology and direct images on sites (§2.1), cohomology with supports (§2.7) | untouched item, cited by layer only; this pull request changes no heading of Layer 2 of the supplier |
| CR.6.4 (*Rigid cohomology of smooth strata*, *Needs:*) | SchemeAndStackFoundations Layer 4 (alterations) | yes: `## Layer 4: deformations, formal schemes, models and alterations`, `### 4.16 Alterations`, `### 4.19 de Jong's alteration theorem over a field` at this head | yes: `IsAlteration` and the alteration theorem over a field, the input of the finiteness route | untouched item of the changed line |
| CR.6.5 (*Log rigid Hyodo–Kato cohomology*, statement and *Needs:*) | AdicSpacesPartIV §§F1.5, F1.7, F1.17 | yes: headings as in the rows above | yes: weak formal schemes `Spwf` (F1.17) carry the log structure of the chart `ℕ^r → O_Z`; weak completions (F1.5) and dagger spaces (F1.7) as stated there | the changed passage |
| CR.6.5 (*Log rigid Hyodo–Kato cohomology*, *Needs:*) | AdicSpacesPartIII Layer R2 (*Specialisation, tubes and rig-points*) | yes: `### R2.4 specialisation, tubes and rig-points` | yes: specialisation and tubes | unchanged item of a changed line |

| statement | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| Pushout `(B ⊗_C B′)† = A₀⟨Y,Y′⟩†/(J,J′,b−b′)` with reductions `B/π^m ⊗_(C/π^m) B′/π^m` | general; `C=A₀`; `B′=C` | mod `π^m`: `(A₀/π^m)[Y,Y′]/(J,J′,b−b′) = B/π^m ⊗_(C/π^m) B′/π^m`. `C=A₀`: relations `b−b′` vanish, `A₀⟨Y,Y′⟩†/(J,J′)`. `B′=C`: gives B / README: same | holds; maps out are fixed by images of Y, Y′ (F1.5 (a), π-adic separatedness) |
| "over `Spwf(A₀)` flatness is F1.17's absence of π-torsion" | `A=A₀`; `A=k`; `A=A₀⟨t,x⟩†/(tx)` | `A₀/π^m` flat over itself, no torsion. `k`: `k` over `A₀/π²` not flat, π-torsion. `(tx)`: torsion-free, reductions `(A₀/π^m)[t,x]/(tx)` free / both notions agree | holds (local flatness criterion and faithful flatness of `Â` over A) |
| Check: `Spwf(A₀⟨t,x⟩†/(tx))` flat over `Spwf(A₀)`, not over S† | reduction mod π | `k[t,x]/(tx)` over `k[t]`: `t·x=0`, `x≠0`, torsion over a PID, not flat / README: same | holds |
| Check: `x−π` on `Spwf(A₀⟨x,y⟩†)`, `t=xy` | on `D(x̄ȳ)`; at the origin | `x(1−πyT) = x−πxyT = x−π` with `xyT=1`; unit since x unit and π in the Jacobson radical. Origin: image `−π≠0` mod `(x,y)`, lies in `(π,x,y)` / so not `u·x^a y^b` | holds: `N_Z ≠ O_Z ∩ j_*O^×` |
| `R† = A₀⟨Y,T⟩†/𝔞̃`, reductions those of R | `R=B[T]` (𝔞=0); `R=B[T]/(fT−1)` | 𝔞=0: 𝔞̃ = J-extension, `R†/π^m=(B/π^m)[T]`. `fT−1`: `A₀⟨Y,T⟩†/(J,fT−1)=B_f^†`, reductions `(B/π^m)[1/f]` / F1.17: same `A_f^†` | holds; agrees with F1.17's localisation |

Rows for the untouched statements stand as in the previous review, of `b8ec3cd`.

- Change read: 52 insertions, 9 deletions in `README.md`, in six passages (a supplier entry, two statements, two *Needs:* lines, two Checks, a Dependencies line). They are main's text, brought in by the merge; against main this folder differs by the same 30 lines as at `b8ec3cd`. No heading, layer or Lean declaration changed; 7 layers at the merge base and at the head.
- Cross-roadmap citations resolved: 6 rows above, in AdicSpacesPartIV and AdicSpacesPartIII as they are at this head. Internal targets named by the new text exist: *Étale log structures*, *Associated log structures*, *Divisorial log structures* (Layer CR.5:log-algebra), *Log de Rham complexes* (Layer CR.5).
- Source locators: none added or changed by the diff (the Große-Klönne locators of the two targets are untouched).
- Supplier order: `depcheck: 36 roadmaps, 135 edges, 0 problem(s)`; no upward or cyclic edge; this pull request adds or drops no supplier of this roadmap.
- Automatic checks: every check passed. Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged and its three signatures are as in the previous review.
- Seeded sample: none of the 15 targets lies in a changed passage. Pull request text: "20 roadmaps" = this folder and 19 others; "The goal lists are generated by the main-branch sync" agrees with the head, which changes nothing outside the 20 folders; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id is dropped or defined only by an open revision; #4856 conflicts in this README (C01); #5417 merges cleanly.
- Source independence: changed passages only; 0 passages compared with sources, since the diff adds no source locator and the added text is definitions and computations in the roadmap's own terms; largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the roadmap builds Berthelot's crystalline cohomology, the saturated de Rham–Witt complex of Bhatt–Lurie–Mathew (*Revisiting the de Rham–Witt complex*) and the Hyodo–Kato log-crystalline comparison used in semistable p-adic Hodge theory; rests on the README's Summary and references.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- none
