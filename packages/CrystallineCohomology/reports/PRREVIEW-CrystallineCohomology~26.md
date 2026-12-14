# Review of CrystallineCohomology (pull request #4856 at a2703e5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a3c0f35`, so this round read the pull request's title and description, as they stand now, against the folder's change and this head. The part of the description quoted for this review says nothing about this roadmap that the head contradicts: the counts add up (149 = 128 + 21), the file counts are right (51 README files, eight Lean files), and what it says of ShimuraVarietiesPartII §0.6 and of the supplier additions holds for this folder. Accepted; no finding, no small correction, one format note carried over from the previous review, and nothing is left for a human to decide.

## N01 — One *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In the *Needs:* line of *Proper smooth crystalline Gysin maps* (Layer CR.3:duality, lines 7544–7546) the item reads "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)". The two italic titles are not headings of that roadmap, so a reader searches a long layer for them. The statements are in its §2.18 and §2.19; citing §§2.18–2.19 here would match the way Layers CR.2 and CR.3 already cite §2.18.

## Previous findings

The previous review, of `a3c0f35`, had no finding and no small correction. Its one format note is unchanged at this head and is written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.7.4 (*Needs:* and the Layer CR.7 Dependencies sentence; the pull request's addition, unchanged this round) | AdicSpacesPartIII Layer R2 (generic fibres) | yes: `## Layer R2: formal schemes, generic fibres and Hasse domains` in `TauCetiRoadmap/AdicSpacesPartIII/README.md` | yes: the rigid generic fibre of `Spf R`, the open unit polydisc for `R ≅ W[[t₁,…,t_n]]` | a supplier at the merge base already (supplier contracts and Layers CR.5–CR.6 cite it); the addition adds no supplier |

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.7.4, Check that the horizontal basis needs Frobenius (the statement the description's claims about this folder rest on) | R = W[[t]], ∇e = p·t^(p²−1)e⊗dt; p = 2 | f′ = −p t^(p²−1) f gives f = exp(−t^(p²)/p); converges iff \|t\|^(p²) < p^(−1)·p^(−1/(p−1)), so radius p^(−1/(p(p−1))); p = 2: 2^(−1/2) / README: same | holds |
| CR.7.4, radius reached by Frobenius pullback | Taylor radius r₀ = p^(−1/(p−1)); φ: t ↦ t^p, N steps | preimage of the disc of radius r₀ under φ^N has radius r₀^(1/p^N) = p^(−1/(p^N(p−1))) → 1 / README: same | holds |
| CR.7.4, constant family | X = X₀′ ×_W Spf R | ∇ = 1⊗d, horizontal sections constant, τ_(s,s′) = id; β_s both the comparison for X₀′, composite id / README Check: same | holds |

The rows for the other statements stand as in the previous review, of `a3c0f35`; no statement changed.

- Folder change since `a3c0f35`: 0 lines. Against the merge base `66d1f26`: 98 insertions and 2 deletions in `TauCetiRoadmap/CrystallineCohomology/README.md` (§CR.7.4 at the end of Layer CR.7, one sentence appended to the layer's Dependencies, one to Downstream consumers, one reference entry); 7 layer ids kept, none removed or retitled; no Lean declaration added, removed or restated. `CR.7.4` occurs nowhere in the README at the merge base or on `main`.
- Pull request text against this head (the quoted part; the description is cut in its paragraph on ArithmeticLocallySymmetricSpaces, and what follows the cut, the table of new units included, was outside this check): title and opening "149" = 128 citations + 21 consumer statements; "51 README files and eight Lean files": the diff against the merge base has 59 files, 51 README files and 8 `Suggested.lean` files, none of the Lean files this folder's; "each at the end of its layer …, with an identifier the README did not use" and "No existing statement of a supplier is moved or renumbered" hold for this folder; "In ShimuraVarietiesPartII, §0.6 states `gap:cr-isocrystal-tensor-descent` (CrystallineCohomology), … Corollary A.7": on `main` that roadmap declares this contract on §CR.7.1, at the head its §0.6 states the theorem itself and cites §CR.7.1 only for the log crystal, and its §0.5 cites §§CR.7.3 and CR.7.4. No sentence about this roadmap is contradicted.
- Citations resolved: 1 row above; `TauCetiRoadmap/ShimuraVarietiesPartII/README.md` (*Needs:* of §0.5 and the contract `### From TauCetiRoadmap.CrystallineCohomology`) is the only other README citing §CR.7.4, and its paraphrase matches the unit.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No id this README cites is dropped by an open pull request or defined only by an open revision; this pull request drops no id of this roadmap; the other open revision of this README merges cleanly with this head.
- Supplier order: `depcheck: 28 roadmaps, 121 edges, 0 problem(s)`; no upward or cyclic edge. Automatic checks: all passed (the bare `import Mathlib` is a note, not a remark). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged since `a3c0f35`, so the one-tactic probe was not repeated.
- Sources: no passage changed, so no locator was opened; the 15 seeded sample targets all lie in text unchanged since the reviews that read them.
- Source independence: 0 passages compared with 0 sources (changed passages only: the folder did not change); largest share and contents as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

## Not verifiable

- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews; not reopened).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).
- The description's table of new units and everything after the cut of the quoted description: not part of the text given to this review.

## Source issues

- none

## For the human reviewers

- none
