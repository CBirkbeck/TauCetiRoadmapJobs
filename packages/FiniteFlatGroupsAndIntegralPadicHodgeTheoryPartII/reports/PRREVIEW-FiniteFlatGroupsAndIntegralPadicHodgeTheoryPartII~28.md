# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the pull request's title and description, read against this head, describe the folder's change correctly; the sentence the previous review asked for on §4.1 and §5.1 is now there. No finding. One small correction and one format note are carried, both on text this pull request did not write and neither blocking; nothing is left for the human reviewers to decide.

## C01 — Untouched text: the README's exact supplier contracts retain twelve inherited gaps

In `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, under “Exact supplier contracts” (lines 1611–1667), twelve paragraphs still ask a supplier for a statement it does not have: relative crystalline constants, flattening descent, formal DVR point detection, punctured-disc patching, cutting tensors, parahoric purity, component reduction, ordinary-Levi fixers, scheme local-model representatives, Hodge immersions, the perfect-residue period-torsor comparison and the rational absolute-Hodge comparison. All twelve are in the README at the merge base; this pull request introduces none.

In a separate pull request, state each result in its supplier at the end of the appropriate layer and cite it, or state it here if it is special to this roadmap.

## N01 — Untouched text: README source locators still refer to extraction line numbers

There are 197 such locators in the README, for example “KZ25 line 1183” in §2.0, with the explanation of them in the References preamble. A reader holding the published papers cannot resolve them. In a separate correction, drop these and that explanation; the theorem, section and printed-page locators beside them stay.

## Previous findings

The previous review, of `5ec944d`, had no R finding. Its other remarks:

- C01 — not repaired: the twelve inherited supplier requests remain under “Exact supplier contracts”; untouched text, carried as C01 above.
- C02 — repaired: the description now reads “Section 4.1 now states punctured-disc exactness for every perfect residue field; §5.1 cites PadicHodgeTheory §3.5 for the finite-inertia criterion.”
- N01 — not repaired: the extraction locators and their References explanation remain; untouched text, carried as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.1, first case: Γ_K acts trivially on the components of G | k algebraically closed, finite quotient C₂; control k=𝔽₃, unramified quadratic character | k closed: Γ_K=I_K, crystalline with finite image ⇒ unramified ⇒ image {1}. k=𝔽₃: inertia image {1}, Frobenius ↦ −1, image C₂≠1 | agrees with the text, which uses k algebraically closed; the control shows the hypothesis is needed | none |
| §4.1 as cited by §5.1: exactness on U only | 𝔖=W(k)[[u]], complex a↦(−ua,pa), (x,y)↦px+uy | composite −upa+pua=0; cokernel 𝔖/(p,u)=k on Spec 𝔖, 0 on U=D(p)∪D(u) | exact on U, not on Spec 𝔖, as §4.1 says | none |

No statement changed since `5ec944d`; the rows for all other statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0 | VectorBundlesAndIsocrystals §1.1 | yes, heading “1.1 Coefficient category and rational blocks” | yes: its subsection “Finite isocrystals over the completed maximal unramified coefficient field” | title quoted is the subsection's |
| §4.3 | VectorBundlesAndIsocrystals §6.7 | yes, heading “6.7 The integral boundary and group torsors” | yes: its subsection “Integral group torsors and Frobenius” | title quoted is the subsection's |
| §5.1 | VectorBundlesAndIsocrystals §6.7 | yes, as above | yes: torsors for a smooth affine connected group against exact tensor functors | applied to G° |
| §5.1 | PadicHodgeTheory §3.5 | yes, heading “3.5 Crystalline and semistable classification” | yes: unramified representations among crystalline ones | as in the previous review |
| §5.1 | SchemeAndStackFoundations §0.6 | yes, heading “0.6 Reflexive sheaves, reflexive hulls and Hartogs” | yes: extension across a depth-two point | (p,u) regular in 𝔖 |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.16 and R07.4.25; ReductiveGroupsPartII §§RG2.3.3, RG2.3.5 and RG2.3.7; SchemeAndStackFoundations §§1.15 and 2.3 | unchanged since the previous review | as recorded there | not reopened |

- Changed passages since `5ec944d`: none (0 lines). No section, target, source or Lean declaration added or removed.
- Pull request text against the folder's 18 changed lines since the merge base: the entry for this roadmap names the three-step route of §5.1 with §4.1, VectorBundlesAndIsocrystals §6.7 and the purity contract, the perfect-residue range of §4.1 and the citation of PadicHodgeTheory §3.5; the remaining lines are citations of VectorBundlesAndIsocrystals §§1.1 and 6.7 by section, which the description's opening paragraph covers. No heading, layer or declaration removed; no supplier added or dropped.
- Description's counts recomputed: 107 files changed against `main` = 91 READMEs + 15 `Suggested.lean` + the record file; the record holds 2421 editorial and 48 strengthened entries in 86 roadmaps, as stated.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check (twelve inherited gaps, none new); none set aside. `core = true` is set.
- Dependency check: `depcheck: 166 roadmaps, 1126 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean` exited 0 with no output; the file has no named declaration, so there is no signature or one-tactic probe to make.
- Seeded sample: every sampled target lies in text unchanged since `5ec944d`; none was re-read.
- Filed text: none found.

Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, PadicHodgeTheory; nothing shared. The boundaries stand as in the previous review; no cited id is dropped by an open pull request, and the one other open pull request changing this folder merges cleanly.

Source independence: changed passages only; none changed, so 0 passages compared. KPZ26 has the largest share of the locators, as counted in the previous review; no layer added, removed or reordered, so the previous arrangement check stands.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025); rests on the README's summary and references and on KP18 §3.3 and KZ25 §3.3 as read here.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Kisin–Pappas–Zhou, Forum of Mathematics, Pi 14 (2026), Kisin–Pappas, Publ. Math. IHÉS 128 (2018), Lau, Algebra & Number Theory 8 (2014), each read from the article's own first page; Kisin, J. Amer. Math. Soc. 30 (2017), from the README only. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made at this head (it conflicts with the branch it merges into); the kinds the record file gives were not assessed.
- Kisin17's journal venue: the author's version read in the earlier rounds does not print it.

## Source issues

- none

## For the human reviewers

- none
