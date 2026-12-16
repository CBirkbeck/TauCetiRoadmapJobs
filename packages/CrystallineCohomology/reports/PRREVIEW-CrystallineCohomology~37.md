# Review of CrystallineCohomology (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 111 lines that changed since `05a3627` found no finding. All of those lines are §CR.3.6 (the crystalline projective-bundle formula) and the sentences that announce it, which reached the branch by merging main; the pull request's own change to this folder is still §CR.7.4 and its three list lines, unchanged. The statement, Checks and source locators of §CR.3.6 hold, and the title and description agree with the head. One small correction and one format note (carried over), neither blocking; nothing is left for a human to decide.

## C01 — The route of §CR.3.6 cites (a) of the projective-space computation for de Rham cohomology "over any ring", which (a) does not state

In the proof sketch of the *Crystalline projective-bundle formula* (line 3606) the freeness of `H^*(ℙ^r_T,Ω^•)` over `Γ(T,O_T)` on `1,h,…,h^r`, for an arbitrary affine PD thickening T on which p is nilpotent, is attributed to "the de Rham cohomology of projective space over any ring in (a) of *Proper smooth tests and a crystalline torsion surface*". That target states `H^*_crys(P^d_k/W)=W[h]/(h^(d+1))` for a perfect field k, and its sketch computes the de Rham ring only over `W_n(k)` (lines 3424–3427). An implementer who follows the pointer finds the statement over `W_n` and not the one the localisation argument needs. The argument of (a) (`H^q(ℙ^d,Ω^p)` vanishes for `p≠q` and is free of rank one on the power of the Hodge class for `p=q≤d`) is valid over every ring, so nothing is false; the smallest repair is to say "by the argument of (a), which holds over every base ring", or to add the general-base statement to the API of (a). The passage came with the merge of main and is not part of this pull request's own change to the folder.

## N01 — Two *Needs:* lines name a layer of SchemeAndStackFoundations where they could name the sections

In the *Needs:* lines of Layer CR.3:duality (lines 7436–7440 and 7639–7641) the items read "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)". The italic titles are not headings of that roadmap, so a reader searches a long layer for them. The statements are in its §2.18 and §2.19; citing §§2.18–2.19 would match the way line 3239 already cites §2.18.

## Previous findings

The previous review, of `05a3627`, had no finding and no small correction. Its one format note concerns text that is unchanged at this head and is written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.3.6 (*Needs:*, Layer CR.3 Dependencies, supplier list) | SchemeAndStackFoundations §5.4 | yes: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E` for E locally free of rank e+1, `O(1)`, `pullback` (`ℙ(f^*E)=X′×_X ℙ(E)`), `projectiveBundle_dual_convention` | `projectiveBundle E := relativeProj(Sym E^∨)`, so rank-one quotients of E are `ℙ(E^∨)`, as CR.3.6 says |
| CR.3.6 (*Needs:*) | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: `## Layer E1`, §E1.4 | yes: enhanced pushforward for a morphism of ringed topoi | already a supplier of Layer CR.3 |
| CR.7.4 (*Needs:*; this pull request's addition, unchanged since `05a3627`) | AdicSpacesPartIII Layer R2 | yes, as in the previous review | yes | no new edge |

Consumers named by the new downstream sentence, resolved at this head (all three roadmaps are on main): MotivesAndAlgebraicCycles §2.9 (lines 513, 521, 527 cite §CR.3.6), CrystallineCohomologyPartII §4.7 (lines 1030, 1042), CohomologyComparisons §6.8 (lines 1257, 1271).

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.3.6 (2), the decomposition | r=0; r=1 over a curve of genus g; X=Spec k | r=0: P=X, one summand, identity. Ruled surface: ranks `H^j(C)+H^(j−2)(C)` = 1, 2g, 1+1, 2g, 1 / README Check: 1, 2g, 2, 2g, 1. X=Spec k: `⊕W_n·h^i`, i≤r / (a) | holds |
| CR.3.6 proof sketch, local step | (U,T,δ) with U affine | T is affine (nil ideal), p locally nilpotent on a quasi-compact T hence nilpotent, so the smooth-lift comparison (1) applies to `ℙ^r_T` / README: same | holds |
| CR.3.6 API, trivial bundle | E=O^(r+1), S=Spec W_n | ξ=pr^*h and `h^(r+1)∈H^(2r+2)(ℙ^r_k/W_n)=0`, so `ξ^(r+1)=0` / README: same | holds |
| CR.3.6 Check over W_1 | S=Spec k, PD ideal (p)=0, X smooth | X is its own smooth lift; crystalline = de Rham, ξ ↦ dlog cocycle by (4) of the Chern-class target / README: de Rham bundle formula | holds |
| CR.3.6 (4), level W | X proper smooth, P proper smooth | both sides perfect with `⊗^L W_n` the level-n complexes ((3) of perfectness); ξ compatible system by (6) / README: same | holds |
| CR.3.6, both conventions | SchemeAndStackFoundations §5.4 | `projectiveBundle E` = lines in E; quotients of E = `projectiveBundle(E^∨)` / README: `ℙ(E^∨)` | holds |
| Description, counts | live body at this head | 132+42=174 (title 174); list of new units: 27 roadmaps, sum 106; diff against merge base: 51 `README.md`, 12 `Suggested.lean`, 63 files | holds |

The rows for the other statements stand as in the previous review, of `05a3627`.

- Change since `05a3627`: 105 insertions and 6 deletions in the README, all §CR.3.6 and its announcements (layer table, Summary, layer opening, supplier list, Layer CR.3 Dependencies, downstream consumers). The README at this head differs from main's only by this pull request's 98 insertions and 2 deletions (§CR.7.4), so §CR.3.6 is main's text. No layer added, removed or retitled; no Lean declaration changed.
- Source locators opened (3, Gros 1985 from Numdam): I (5.1.3)–(5.1.4) on printed pp. 23–24, with (5.1.3) taken from Berthelot–Illusie Thm. 2.5 (Gros line 693–702); III (2.1.2) on printed p. 65 (line 1960–1962); "projective bundle of the dual", printed p. 66 (line 1964). All as cited.
- In-roadmap references of §CR.3.6 opened (6): the items (4), (5), (6) of the first Chern class, (3) of perfectness, (1) of the smooth-lift comparison, (a) and (b) of the tests, the localisation clause of *Morphisms and comparisons of crystalline sites* (open subschemes only, as §CR.3.6 says), *Crystalline cup products* (S affine).
- Pull request text, read against this head: "CrystallineCohomology: §CR.7.4" is the one heading the pull request adds here; ShimuraVarietiesPartII and ShimuraCompactifications sentences as in the previous review; the shared-folders line names the three other open pull requests that change this folder; "Every cited roadmap is on main" holds for this folder.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id dropped or defined only by an open revision; none of the conflicts with other open heads is in this folder.
- Supplier order: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`; no upward or cyclic edge; no supplier gap declared.
- Automatic checks: all passed (the bare `import Mathlib` is a note). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; file unchanged, signatures as before.
- Files outside the folder (diff against the merge base): 63 files, each a `README.md` or `Suggested.lean` of one of the 51 roadmap folders the pull request names as its own. Of the 15 seeded sample targets none lies in the changed passages.
- Source independence: 3 passages compared with 1 source (changed passages only), none shared; largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Illusie, *Classes de Chern en cohomologie cristalline*, Thm. 2.5, which Gros quotes for the isomorphism (1) of §CR.3.6: not opened; the README cites it only through Gros.
- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).

Automatic checks set aside as false positives: run for this folder alone, the check of changes outside the folder lists the pull request's other roadmap folders, which are its own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
