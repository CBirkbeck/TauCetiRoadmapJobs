# Review of BunGAndNewtonStrata (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The change rewrites six citations of VectorBundlesAndIsocrystals in §§1.20, 2.8, 3.10 and 4.8 from layer form to §4.2 and §6.1. At this head those two sections hold the cited subsections with the same text as on `main`, and each states what the citing section uses: the endomorphism sign of §1.20, the slope-zero equivalence behind FS Theorem III.2.4 in §2.8, and the rank-two classification in §4.8. No statement changes. Accepted, with two small corrections and one format note, none blocking. The first correction is that the description's sentence on citations does not hold for this folder; the second correction and the format note concern untouched text. Nothing is left for a human to decide.

## C01 — The description says that citations naming a single section now name it, but in this README 27 such citations of VectorBundlesAndIsocrystals keep the layer form

The description says "Citations elsewhere that name a single section's title or object now name that section". In this folder the change rewrites six citations, all of VectorBundlesAndIsocrystals Layers 4 and 6. Outside the supplier contracts it leaves 27 others in layer form, although each names a subsection of a section that is now numbered. Examples:

- line 82, Layer 0, "Ramified coefficient rings and coefficient changes": this is the heading of §0.1;
- line 1364, Layer 4, "Geometric classification of vector bundles": line 1612 now cites the same subsection as §4.2;
- lines 1580 and 1620, Layer 6, "Geometric family filtrations and cohomology": this is the heading of §6.1;
- the two lines of §1.20 that the change itself rewrites (619 and 625): Layer 1, "Arithmetic Brauer invariant and slope normalization" and "Division endomorphisms of a simple isocrystal", both in §1.2.

So a reader who trusts the description expects one form, but the README now uses both, side by side in one *Needs:* line. Every one of these citations still resolves, so either repair would do:

- qualify the sentence: "Some citations elsewhere that name a single section's title now name that section (in BunGAndNewtonStrata, those of VectorBundlesAndIsocrystals Layers 4 and 6 in §§1.20, 2.8, 3.10 and 4.8); the rest stay layer citations"; or
- rewrite the remaining 27 citations to §0.1, §1.1, §1.2, §2.1, §4.1, §4.2 and §6.1.

## C02 — Untouched text: in the References, the Kot97 entry links to a third party's copy, not the author's

The Kot97 link points to a teaching directory at Pisa (`people.dm.unipi.it/maffei/didattica/…/Kottwitz.pdf`), not to the author or the journal. That copy is not a legal place for the text, so readers are sent to a copy whose licence the project cannot vouch for. Instead, cite the article as published (Compositio Mathematica, 1997) by its DOI or its journal page. This pull request does not touch the entry, so the fix belongs in a separate pull request.

## N01 — Untouched text: the *Needs:* lines of §§1.46 and 1.47 leave out sections that their Checks cite

- §1.46: its Checks (lines 1039–1041) cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14. None of these is in its *Needs:* line (1045).
- §1.47: its text cites §1.42 (Check, line 1059) and EndoscopicTransferAndUnitaryTraceComparison §1.2. Neither is in its *Needs:* line (1064).

Either list them, or mark them "(Checks only)". This note carries over from the previous review, and this pull request does not touch either section.

## Previous findings

The previous review was written for the pull request that added §§1.46–1.49, which is now on `main`.

- C01 — repaired on `main`. §1.49 now reads "(Cartier's theorem, Tau Ceti `TauCeti.smoothCommHopfAlgProperty_of_charZero`)", and its *Needs:* line names the declaration.
- C02, C03, C04 — these concerned that pull request's description, so there is nothing here to repair.
- N01 — not repaired. It lies in untouched text that the change does not affect, and is raised again as N01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.20 sign against VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | `λ=1/3`, `1/2`, `3`, `0` | Supplier: `End_Φ(D(−d,h))≅D_{d/h}`; with `d=−a`, `A_{1/3}≅D_{−1/3}`, inv `2/3`; `1/2`: inv `1/2` either sign; `3`, `0`: `A=E`, inv `0` | agrees with §1.20 and its Remark |
| §1.20 Morita equivalence (seeded; FS Example III.4.4, pp. 101–102) | `h=2`; `E=E_b` | `Hom(E_b,E)` has `O`-rank `h²=4`, the rank of `A_λ⊗O`; `E=E_b` gives `A_λ⊗O`, free of rank one; FS's `Hom(E,E_b)` gives left modules | holds; README takes simple `D`, adds `m` copies |
| §1.19 (seeded; cited by the rewritten outline of §1.20) | basic `b`; FS Proposition III.4.2, Corollary III.4.3 | `G_b×X_S` is the pure inner twist by `E_b`; `Bun_G≃Bun_{G_b}`, `Bun_G^b≃Bun^1_{G_b}`; both on p. 101 | holds |
| §2.8 against VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | `GL₁`, `S=Spa C`; `O(1)⊕O(−1)`; `PGL₂`, basic, `κ=1` | `Aut(O)=H⁰(X_C,O)^×=E^×`; degree `0` but slopes `±1`, excluded; `PGL₂`: `ν=0`, `κ≠0`, outside `Bun^1` | holds; FS III.2.4's proof uses Corollary II.2.20, which §6.1 states |
| §2.8 against VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | openness of the `ν=0` locus | FS uses Theorem III.2.3 there; §6.1 states upper semicontinuity of HN polygons (FS II.2.19(i)) | covers the openness step |
| §3.10 against VectorBundlesAndIsocrystals §6.1 | `GL₂`, `E_b=O⊕O(1)`; basic `b` | `Aut(O⊕O(1))=(E^×)²⋉H⁰(O(1))`, `J_b(E)=(E^×)²`; basic: no positive part, `J̃_b=J_b(E)` | slope-zero piece gives the `J_b(E)`-torsor |
| §4.8 against VectorBundlesAndIsocrystals §4.2, “Geometric classification of vector bundles” | `0→O→E→O(1)→0` | `Hom(O(2),O(1))=Hom(O(2),O)=0`, so `μ_max≤1`; slopes `(1,0)` or `(1/2,1/2)`; nonsplit ⇒ `O(1/2)`; `Ext¹(O(1),O)=H¹(O(−1))≠0` | holds |
| Headline `wittGL_isocrystal_classes` (§0.6) | `n=0`; `n=1`, `b=p^m` | `GL_0` trivial: one class, the iff holds; `n=1`: `c=g p^m σ(g)⁻¹` exactly when the isocrystals are isomorphic | unchanged; consistent |
| Headline `wittGL_newton_classification` (§1.11) | `n=2`: `(1/2,1/2)`, `(1/2,0)`; `b=[[0,1],[p,0]]` | `2∣2` admissible; `2∤1` excluded; `Φ²=bσ(b)=p·I`, `r=2`, `a=(1,1)`, `s=(1/2,1/2)` | unchanged; consistent |
| §1.46 Check (N01) | `SL₂`, elliptic `T` | `π₁(SL₂)=0`, `X_*(T)_Γ=ℤ/2`; both classes of `B(T)` lie over `[1]` (§1.11) | true; §1.11 not in *Needs:* |
| §1.47 Check (N01) | `E=ℚ₃`, `E′=E(√3)`, norm-one `T` | `−1=√3/σ(√3)`, `v_{E′}(√3)=1`, so `κ(−1)=1∈ℤ/2` | true; §1.42 not in *Needs:* |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.20 (outline, *Needs:*) | VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | yes, at this head; same text as on `main` | yes: `End_Φ(D(−d,h))≅End(O(d/h))≅D_{d/h}` | sign matches `A_λ≅D_{−λ}` |
| §1.20 *Needs:* | ReductiveGroups Layer 7 (structure theory) | yes, §§7.1–7.4; text unchanged from `main` | nothing used: neither the statement nor the outline invokes a Layer 7 result (tori, root data, parabolics, Bruhat) | over-listed need, untouched item; §1.19, which §1.20 applies, does not list Layer 7 |
| §2.8 (outline, *Needs:*) | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | yes | yes: local systems match bundles whose geometric slopes are all 0 (FS Corollary II.2.20) | |
| §2.8 *Needs:* | VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | yes; the heading of §6.1 | yes: semicontinuity of HN polygons | covers the next item too |
| §2.8 *Needs:* | VStackSheavesAndLisseCategories §VS4.0 | yes; text unchanged from `main` | yes: `Bun_G` as a v-stack of exact tensor functors, its Newton and Kottwitz maps, and the locally closed strata indexed by `B(G)` | untouched item |
| §2.8 *Needs:* | ReductiveGroups Layer 7 (structure theory) | yes, §§7.1–7.4; text unchanged from `main` | nothing used: the outline invokes no Layer 7 result (tori, root data, parabolics, Bruhat) | over-listed need, untouched item |
| §2.8 *Needs:* | DiamondsAndVStacks Layer D3 (effective descent and morphisms of stacks) | yes, §§D3.1–D3.10; not changed by this pull request | yes: v-descent, and §D3.10's pro-étale torsors under a locally profinite group, here `G(E)`, behind `[*/G(E)]` | untouched item |
| §3.10 *Needs:* | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | yes | yes | |
| §3.10 *Needs:* | VStackSheavesAndLisseCategories §VS4.0 | yes; text unchanged from `main` | yes: `J̃_b`, its split projection to `J_b(E)` and connected kernel filtered by positive Banach–Colmez groups (FS III.5.1, III.5.3) | untouched item |
| §3.10 *Needs:* | DiamondsAndVStacks Layer D3 (effective descent and morphisms of stacks) | yes, §D3.10 | yes: §D3.10 makes a `J_b(E)`-torsor over a perfectoid `S` a perfectoid space, the representability the outline applies | untouched item |
| §4.8 *Needs:* | VectorBundlesAndIsocrystals §4.2, “Geometric classification of vector bundles” | yes | yes: rank-two bundles on `X_C` | |
| §4.8 *Needs:* | VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | yes | yes: relative HN filtration | |

- Source locators read in FS (arXiv v4):
  - Example III.4.4, pp. 101–102 (FS lines 3853–3863);
  - Proposition III.4.2 and Corollary III.4.3, p. 101 (lines 3833–3852);
  - Theorem III.2.4 with its proof, pp. 91–92 (lines 3470–3492).
- Seeded sample: §1.20 lies in the change, and so does §1.19 through §1.20's rewritten outline; both are in the table. The other 13 targets are untouched text that the change does not affect.
- Cross-roadmap citations: the 6 rewritten citations resolve at this head, and no section of VectorBundlesAndIsocrystals cites BunGAndNewtonStrata. The ids this README cites in the other folders this pull request changes all exist at this head:
  - ReductiveGroups Layers 1, 6A and 7 and §10B;
  - VStackSheavesAndLisseCategories §§VS0.1, VS0.2, VS1.3 and VS4.0;
  - RelativeFarguesFontaine §§1.2, 1.15, 4.7, 4.12, 4.13, 7.0, 7.2 and 7.7;
  - GeometricSatakeAndFusion GS0;
  - IgusaVarietiesAndTorsionConcentration §§0.1, 0.2, 3.4 and 3.5.
- Record: no heading, layer or id is removed or retitled, and `Suggested.lean` is unchanged since the merge base.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else.
- Description against the head:
  - "it changes 87 READMEs" agrees: 87 README files change against `main`.
  - BunGAndNewtonStrata is rightly absent from the list of sectioned roadmaps.
  - One sentence does not hold for this folder (C01).

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; nothing shared. The change adds no object. The slope-zero equivalence and the classification it cites belong to VectorBundlesAndIsocrystals, and the scope section of AdmissiblePairsAndPadicHodgeStructures says the same.

Source independence: changed passages only. 2 passages compared (the rewritten outlines of §§1.20 and 2.8) with 1 source (FS: Example III.4.4 and the proof of Theorem III.2.4). The longest shared run is the standard term "E-local systems". The four rewritten *Needs:* lines carry only citations. The largest share of the README's source lines is FS, 30 of 81. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas and ExcursionOperatorsAndSpectralAction consume them. This rests on the README's summary and on FS Chapter III as read here.

## Not verifiable

- FS page numbers in the version the References list (the PDF on the author's page): not compared. In arXiv v4 the cited items fall on the pages the README gives (pp. 91–92 and 101–102).

## Source issues

- **Misprint** in FS at the proof of Proposition III.3.6, p. 100 (arXiv v4): the sentence on point (2) has a stray "is" before "can be"; it should say that point (2) reduces similarly; affects nothing.

## For the human reviewers

- none
