# Review of ResolutionInPositiveCharacteristicPartVI (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** Accepted: no finding. The only change since the previous review is that the section this pull request adds to SchemeAndStackFoundations is now §0.36 (main's §§0.32–0.35 merged first), and all nine citations of it in the README follow; the section, its clause (b) and its three signatures are at that id and both Lean files elaborate. There are two small corrections, both about the description, and one format note, none blocking; one licence question is left for the human reviewers.

## C01 — The description still calls the SchemeAndStackFoundations addition §0.32 in one sentence

A reader of the description who looks up §0.32 of SchemeAndStackFoundations finds *Flat monomorphisms induce isomorphisms of local rings*, not the idempotent statements. The sentence is "SchemeAndStackFoundations also gains the three signatures of its new §0.32 in `Suggested.lean`"; at this head the section is `### 0.36 Idempotents of tensor products over a field and geometric connectedness` (README of SchemeAndStackFoundations, line 2843), its Lean block is headed `§0.36`, and the description's own later paragraph says §0.36. Write "its new §0.36" there.

## C02 — The description names one of the two ids another open pull request also adds

The paragraph on ids says that AdicSpacesPartII §R0.23 is also added by another open pull request, and of SchemeAndStackFoundations only that the section is §0.36 since the merge of main. The open pull request that adds AdicSpacesPartII §R0.23 (*pseudoaffinoid algebras over a complete discrete valuation ring*) also adds a SchemeAndStackFoundations §0.36 (*G-rings under strict henselization*), so the same sentence applies to both ids. Would add: "SchemeAndStackFoundations §0.36 is also added by that pull request; the second to merge renumbers."

## N01 — A *Needs:* line in the ProfiniteCohomologyPartII addition has no blank line before it

In the addition to ProfiniteCohomologyPartII (§1.7, line 479), the *Needs:* line follows the route with no blank line, so it renders inside the route's paragraph.

## Deferred findings

- D02 — stands (the colliding ids are now AdicSpacesPartII §R0.23 and SchemeAndStackFoundations §0.36).

## Previous findings

- R01 — repaired: as in the previous review; the diff against the base still has no file of DerivedDeRhamCohomology.
- C01 (colliding supplier ids) — not repaired: deferred (D02).
- N01 (the *Needs:* line of ProfiniteCohomologyPartII §1.7) — not repaired: N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 2.2, citing SchemeAndStackFoundations §0.36(b): every idempotent of `S ⊗_K T` lies in `S_s ⊗_K T` | `K = ℚ`, `S = T = ℚ(i)`, `e = (1⊗1 − i⊗i)/2`; `K = 𝔽_p(t)`, `S = T = K(t^(1/p))` | first: `(i⊗i)² = (−1)⊗(−1) = 1⊗1`, so `e² = (2·1⊗1 − 2 i⊗i)/4 = e`; `S_s = S`, so `e ∈ S_s ⊗ T`. Second: `S ⊗ T ≅ S[X]/(X − t^(1/p))^p` local, idempotents `0, 1 ∈ K ⊗ T`, `S_s = K` | true on both; (b) is the clause 2.2 uses | none |
| SchemeAndStackFoundations §0.36(c), named by the README's contract entry | `S = K[x]/(x²)`, `T` arbitrary | `a + bx`, `b ≠ 0`, has minimal polynomial `(X − a)²`, inseparable, so `S_s = K`; in `T[x]/(x²)`, `(a + bx)² = a² + 2abx` forces `a² = a`, `b(2a − 1) = 0`, and `(2a − 1)² = 1`, so `b = 0`: idempotents are the `1 ⊗ t` | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `00fcf61`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | SchemeAndStackFoundations §0.36 | this pull request, README line 2843, clause (b) | yes | the heading, the three labelled clauses and the Lean block are at §0.36; main's §§0.32–0.35 are other subjects |

- Folder: 18 changed lines since `00fcf61`, all in the README: nine replacements of `SchemeAndStackFoundations §0.32` by `§0.36` (Layer 2 opening, 2.2 four times, the Layer 2 dependencies, the scope list, two contract entries, the reference entry). No `0.32` remains in the README. No section, target, source or statement added.
- Supplier additions after the merge of main, each heading read at this head and unique in its README: AdicSpacesPartII §R0.23, DefectOfValuedFields §4.2, ProfiniteCohomologyPartII §1.7, TropicalAndBerkovichArithmetic §0.33, SchemeAndStackFoundations §0.36. The diff against the base outside the roadmap folder and these five folders is empty.
- Seeded sample: none of the sampled targets lies in a changed passage (2.2 is not sampled), so no source locator was opened again.
- Lean: `Suggested.lean` unchanged, elaborates with `sorry` the only warning (four theorems). `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` at this head (main's additions plus the three signatures of §0.36) elaborates with `sorry` the only warning.
- Automatic checks, run again: every check passed, including the supplier-gap check. Dependency check: `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ResolutionInPositiveCharacteristicPartIV (#9179 at 28f9b8d) and MetricUltraproductsOfNormedRings (#7675 at bab5dad) read at their open heads. `metadata.toml`: `math.AG`, `core = true`. No unit of the folder changes fingerprint.
- Pull request text read against this head: the title and the remaining sentences hold (five supplier folders with one new section each; nothing added to DerivedDeRhamCohomology; the three open suppliers); the two exceptions are C01 and C02.
- Filed text: one passage compared (the citation of the idempotent statement in 2.2, which follows the section to the id it has now); departures: none.
- Overlap check: read SchemeAndStackFoundations and AdicSpacesPartII at the head of the other pull request that adds §0.36 and §R0.23 (different subjects, same ids: D02), and ResolutionInPositiveCharacteristicPartIV as in the previous review; nothing shared beyond what the previous review records.

Source independence: changed passages only; the nine changed lines are section numbers, so 0 passages of prose compared; largest share OAI26lib, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs, in OpenAI's formal library (2026), to the routes to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields. Rests on the README's Summary and the OAI26lib files I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, lean/OAI, unrefereed), the only source of the headlines. Field: mathematics (valued fields and frames in characteristic `p`). No cited author or owner matches CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, p-bases and product seminorm.

## Not verifiable

- The description's sentence on the number of review rounds behind the port: a statement about process that the files do not record.

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `Suggested.lean` carry the names, and in Tau Ceti's carriers the statements, of public theorems of openai/math (`lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean`, `AlgebraicFrames.lean`). The README records that repository as Apache-2.0.
