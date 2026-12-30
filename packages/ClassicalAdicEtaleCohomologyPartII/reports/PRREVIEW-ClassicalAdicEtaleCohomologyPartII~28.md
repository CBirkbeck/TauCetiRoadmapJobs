# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: since the last review the folder changed only by the progress and status files that a merge of `main` brought in; the README and `Suggested.lean` are unchanged, and no finding remains. There are three small corrections, all in text inherited from `main` and meant for a separate pull request, and no format notes. The fingerprint classifications could not be verified; nothing is left for a human to decide.

## C01 — Untouched text: README supplier contracts, lines 1224–1334, retain ten inherited supplier gaps

The contracts in `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/README.md` still request inputs rather than cite their statements: valuation-formal-proper-mapping, finite-formal-quotients and polystable-uniformization-zigzag from AdicSpacesPartIII; finite-branched-covers and proper-generic-smoothness from AdicSpacesPartV; valuation-upper-shriek, valuation-duality-amplitude and valuation-canonical-reflexivity from SchemeAndStackFoundations; general-nearby-coherence and integral-toric-field-extension from PadicHodgeTheory. The ten contract lines are identical at the merge base and at this head.

A separate pull request would state each input in its supplier's appropriate layer and cite its section, or state it here if it is special to this roadmap. This pull request is not asked to change these inherited contracts.

## C02 — Untouched text: README citation lists at lines 494, 1110 and 1170 lack plural section signs

The Dependencies of Layer 2 and Layer 7 and the *Needs:* of §7.4 keep lists of another roadmap's sections after a singular or bare opener (“AInfCohomology §AI.0:integral.1, AI.1 and §AI.4.1”, “AdicSpacesPartV RZ.5 …, RZ.2, RZ.4 and RZ.0”, “AdicSpacesPartV RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5”), so the tools that read these lines can lose the later ids. All three lines are identical at the merge base.

In a separate pull request, write “AInfCohomology §§AI.0:integral.1, AI.1 and AI.4.1”, “AdicSpacesPartV §§RZ.5, RZ.2, RZ.4 and RZ.0” and “AdicSpacesPartV §§RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5”, keeping the surrounding explanations.

## C03 — Untouched text: §3.7 of the README and `monomial_root_duality` in `Suggested.lean` (line 89) do not name the library theorem that now proves the acceptance statement

The pinned Tau Ceti has `TauCeti.MonomialRootAlgebra.monomial_root_duality` in `TauCeti/RingTheory/MvPolynomial/Quotient/Root/Ext.lean`: for a prime p and a nonempty finite coordinate set σ it gives an A-linear τ on the m-th Frobenius root stage of A = 𝔽_p[tᵢ]/(∏ tᵢ) with the same monomial formula, a bijective multiplication adjoint, and vanishing of Ext^k into A for k > 0. With σ = `Fin (n + 1)` that is the three clauses of the roadmap's sorried theorem, on the library's carriers instead of the file's own `monomialRootAlgebra` and `monomialRootModule`. A reader of §3.7 cannot tell that this item is realised, and the Lean file still asks an implementer for it. I compared the two statements by reading them; I did not elaborate a transfer between the two carriers.

In a separate pull request: add to §3.7, after its statement, a line `*In Tau Ceti:* TauCeti.MonomialRootAlgebra.monomial_root_duality` (in code font), keep the statement, and take the restatement and the supporting definitions that serve only it out of `Suggested.lean`, whose docstring would then say that the characteristic-p theorem is in the library. Neither file is changed by this pull request, which is not asked to do this.

## Previous findings

- No R-numbered findings: the review of `5ec944d` accepted this folder.
- C01 — not repaired: the ten supplier contracts still say “must provide”; unchanged from main, carried as C01, not blocking.
- C02 — not repaired: the three citation lists at lines 494, 1110 and 1170 are unchanged from main; carried as C02, not blocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.7 `monomial_root_duality` (touched by C03; cited by the progress text) | p=2, n=0, m=1: A=𝔽₂[t]/(t)=𝔽₂; e=0 and e=2 | e=0: τ(1)=class of t⁰=1. e=2: left τ(class t²)=τ(0)=0; right 2∣2 gives class of t¹=0. Adjoint 𝔽₂→Hom(𝔽₂,𝔽₂), 1↦id: bijective | consistent; library form with σ=Fin 1 gives the same values | none (C03) |
| §3.3 normalized-monomial product, cited by the new progress text | one block, two coordinates, a=(1,0), b=(0,1) | Left: X₀·X₁=ϖ in R[X₀,X₁]/(X₀X₁−ϖ). Right: a+b=(1,1), min 1, normalized exponent (0,0): ϖ¹·1=ϖ | agree | none |
| Compactification input cited by §§0.3 and 1.1: AdicCoefficientsAndComparisons §L2.5 | Y=Spec 𝔽₂; B=C=Y⊔Y; u=id, v=fold | Equalizer ring (𝔽₂×𝔽₂)/(0×𝔽₂)=𝔽₂; both composites send 0↦0; inverse image of the interior = source interior | equalizing inclusion strict, finitely presented | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, at this head (headings L2.4 and L2.5, keeping the labels `L2/fp-compactification-limit` and `L2/fp-strict-cofiltered`) | yes: descent of finitely presented compactifications over a limit; strict cofilteredness over every qcqs base | changed by this pull request before `5ec944d`; unchanged since |
| 1.1 | AdicCoefficientsAndComparisons §§L2.4, L2.5 | yes, as above | yes | as above |

- Incremental change: 41 lines, all in `PROGRESS.md` and `STATUS.md`, brought by a merge of `main`; README and `Suggested.lean` byte-identical to `5ec944d`. Merge-base change: five README line replacements; no section, layer, target, source, supplier or Lean declaration added or removed.
- Source sample: 0 locators newly applicable; no seeded target lies in a changed passage.
- Library declarations opened: 1 (`TauCeti.MonomialRootAlgebra.monomial_root_duality`, with its `variable` line: `[Fintype σ] [Nonempty σ] [Fact p.Prime]`); it is present at the earlier pin too. The Tau Ceti pin moved with the merge.
- Cross-roadmap citations resolved: 2 (the rows above); overlap data list no dropped or revision-only id.
- Automatic checks: all passed at this head, no new supplier gap. `depcheck: 169 roadmaps, 1179 edges, 0 problem(s)`. `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration with `lake env lean` at the new pin: one warning, `declaration uses sorry` at `Suggested.lean` line 89.
- Pull request text: its sentence “In the other changed READMEs only citations change, or names and numbers that belong to one” covers this folder; against `main` the head changes 91 READMEs, 15 `Suggested.lean` files and one classification file, as it says. Files changed outside the listed folders: none.
- Metadata: `core = true`. Filed text: none found.

Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; nothing shared (classical sites and coefficients, single-block semistable towers, and rigid Zariski geometry and resolution respectively; no changed passage bears on these boundaries). The other pull request that changes this folder (#6810) merges cleanly with this one. The two ids this pull request adds to other folders that another pull request adds too (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8) are in those folders' reviews; the description says that the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. Largest locator share remains Z as recorded previously; no layer was added, removed or reordered, so the arrangement comparison stands.

Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

Scope: mainstream mathematics — arithmetic geometry; the duality headlines are Zavyalov, Annals of Mathematics 201 (2025), 647–773 (journal page read); base change is Bhatt–Hansen, read as arXiv:2101.09759v2, journal not verified; no cited author is the pull request's author; rests on ClassicalAdicEtaleCohomology on main.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the worker's fingerprint report could not be made, so the kinds in the pull request's record file were neither inferred nor checked.
- H remains settled as uncertified; its text and the printed page of Proposition 2.18 were not read.
- BH's journal venue remains unverified, as in the previous review.
- C03 rests on reading the two statements side by side; the transfer between the library's carriers and the file's own was not elaborated.

## Source issues

- none

## For the human reviewers

- none
