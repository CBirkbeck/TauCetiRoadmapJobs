# Review of CrystallineCohomology (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `07d4593`, and this round read the pull request's title and description against this head; every sentence they have about this folder holds, and the one small correction of the previous review (the description's sentence on the route of §CR.3.6) is repaired. No finding and no small correction; two format notes carried from the previous review, neither blocking; nothing is left for a human to decide.

## N01 — Two *Needs:* lines still name a layer of SchemeAndStackFoundations where they could name the sections

The *Needs:* lines of *Proper smooth tests and a crystalline torsion surface* (lines 3289–3290) and of the later target of Layer CR.3:duality (lines 7503–7506) read "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*: …)", "(*Proper coherent trace*)", "(*Proper coherent Serre duality*)"; these italic titles are not headings of that roadmap, whose statements are in §§2.18–2.20, as the trace target's line already cites them.

## N02 — The Hodge-cohomology clause of the §CR.3.6 route follows a citation of Lemma 50.11.4, and is Lemma 50.11.3

In lines 3613–3615 the clause "H^j(ℙ^r_T,Ω^i) vanishes for i≠j and is free of rank one on the i-th power of the Hodge class" follows the link to Stacks, Lemma 50.11.4 (tag 0FMJ), which states the de Rham groups; the Hodge groups are Lemma 50.11.3 (tag 0FMI). Adding "Lemma 50.11.3" before the clause would point at the right statement.

## Previous findings

The previous review, of `07d4593`, had no finding. Its other remarks:

- C01 — repaired: the description now reads "In CrystallineCohomology the route of §CR.3.6 keeps main's citation of Stacks, Lemma 50.11.4, for the de Rham cohomology of projective space over the affine base ring `Γ(T,O_T)`, and adds after it the Hodge-cohomology statement".
- N01 — not repaired: lines 3289–3290 and 7503–7506 unchanged; written again as N01.
- N02 — not repaired: lines 3613–3615 unchanged; written again as N02.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.7.4 (*Needs:*; Layer CR.7 Dependencies) | AdicSpacesPartIII Layer R2 (generic fibres) | yes: `## Layer R2: formal schemes, generic fibres and Hasse domains`, `### R2.3 generic fibres` | yes: the rigid generic fibre of Spf R | on main; unchanged since `07d4593`, the one cross-roadmap citation of the unit the description lists as new |

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.7.4, second Check (Taylor series do not reach the unit disc), which the description's "§CR.7.4" names | R=W[[t]], ∇e=p·t^(p²−1)e⊗dt; p=2 | horizontal f·e: f′=−p t^(p²−1) f, f=exp(−t^(p²)/p); exp converges for \|x\|<p^(−1/(p−1)), so \|t\|^(p²)<p^(−p/(p−1)), radius p^(−1/(p(p−1))); p=2: 2^(−1/2) / README: same | holds |
| §CR.3.6 route as the description states it, Hodge cohomology of `ℙ^r_T` | r=0; r=1 | r=0: `H^0(O)=A`. r=1: `H^0(O)=A`, `H^1(Ω¹)=A` on the class of O(1), `H^1(O)=H^0(Ω¹)=0` / description: zero for i≠j, rank one for i=j≤r | holds |

The rows for the other statements stand as in the previous review, of `07d4593`.

- Change since `07d4593`: none in the folder (0 lines). Against main the folder differs by 102 insertions and 4 deletions in `README.md`: §CR.7.4 with its list lines and reference entry, the Hodge clause of the §CR.3.6 route, and the F1.9 wording; one heading added, none removed, no layer removed or retitled, no Lean declaration changed.
- Pull request text against this head (the whole description was read, also past the cut of the quoted copy), 7 statements about this folder: the list of new units has "CrystallineCohomology: §CR.7.4" (heading at line 12004); the §CR.3.6 sentence agrees with lines 3611–3615; "*Rigid cohomology of smooth strata* applies AdicSpacesPartIV F1.9 over A₀" agrees with lines 11509–11510; "CrystallineCohomology … (ShimuraCompactifications, … §CR.5.3 …, for §7.36)" agrees with `### CR.5.3` here and the *Needs:* line and contract entry there; ShimuraVarietiesPartII §0.5 cites §§CR.7.3 and CR.7.4, as the consumer line added here says; "Also changed by #5417" names the one other open pull request that changes the folder, and the heads merge cleanly; "Every cited roadmap is on main" holds for this folder. The counts "106 new units in 27 supplier roadmaps" (27 lines in the list of new units) and "51 README files and fifteen Lean files" (51 and 15 in the diff against the merge base) hold. The title describes the pull request, not this folder alone; nothing in it is contradicted.
- Source locators checked: none new; of the 15 seeded sample targets none lies in a changed passage, there being none.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id dropped or defined only by an open revision; no conflicting head; this head merges with main without conflict.
- Supplier order: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`; no upward or cyclic edge; no supplier gap declared.
- Automatic checks: all passed (the bare `import Mathlib` is a note). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged, signatures as before. Files outside the folder (diff against the merge base): each lies in a roadmap folder the pull request names as its own.

Source independence: changed passages only; no passage changed since `07d4593`, so none compared; largest share and contents as in the earlier reviews; no layer added, removed or reordered.

Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Illusie, Ann. Sci. ÉNS (4) 12 (1979), Hyodo–Kato, Astérisque 223 (1994), Gros, Mém. SMF 21 (1985) (Numdam identifiers), Ekedahl, Ark. Mat. 22 (1984) (text read). No cited author matches the pull request's author; this change adds no target; Tau Ceti already has Dieudonné complexes.

## Not verifiable

- Whether (a) of *Proper smooth tests and a crystalline torsion surface* is proved from the Stacks lemmas alone, as "also used in (a)" suggests: its route was not re-read in this re-review.
- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).

Automatic checks set aside as false positives: none failed at this head.

## Source issues

- none

## For the human reviewers

- none
