# Review of PurityForFlatCohomology (pull request #7897 at 7146d9a)
**Verdict:** accepted

**Summary.** An incremental re-review of the two lines added since `0fcf12c`: the entry under Downstream consumers naming ResolutionInPositiveCharacteristicPartV as the user of §5.11, which repairs the previous report's first small correction and is true of that roadmap at this head. The pull request's title and description were read against the head and describe the change correctly. No finding. Two small corrections (the lists of stated headlines do not name the two §5.11 theorems; one supplier gap inherited from `main` in untouched text) and four format notes, none blocking. One licence question is left for the human reviewers.

## C01 — The overview and the module docstring of `Suggested.lean` list what the file states, and neither names the two new theorems

The overview paragraph beginning "The headline theorems stated in `Suggested.lean` are …" (README line 50) and the docstring paragraph beginning "The stated headlines are …" (`Suggested.lean` line 28) each enumerate the file's theorems; `finite_saturated_subspaces` and `exists_finite_cover_of_chains` stand at its end and appear in neither. Those are old lines, which a supplier addition leaves as they are, so this is for the roadmap's next revision: a clause such as "and the finiteness of saturated subspaces and of chain covers of a semilinear system (§5.11)" would do.

## C02 — Untouched text: README, Exact supplier contracts, `### From TauCetiRoadmap.PrismaticCohomologyPartII` (line 810): the supplier gap `gap:prismatic-dieudonne-perfectoid` inherited from `main` remains

Layers 5 and 6 use the prismatic Dieudonné classification over perfectoid rings, and this contract still reads "What PrismaticCohomologyPartII must provide"; PrismaticCohomologyPartII on `main` names Anschütz–Le Bras only in its references and states no such section, so those layers rest on a statement no roadmap states. A separate pull request would state it in PrismaticCohomologyPartII as a new section at the end of its Layer 4 and cite it from here, or state it in this roadmap if it is special to it.

## N01 — Two Checks of §5.11 hold only for sizes they do not state

The Check at line 2128 (`σ = id`, `C = id`) gives infinitely many saturated subspaces only when `dim E ≥ 2`; the Check at line 2130 (`C = D = 0`) gives infinitely many solutions only when `k` is infinite and `E, F ≠ 0`. Naming the sizes would make each a test.

## N02 — "which it does not change" (line 2105) describes the edit, not the mathematics

The relation itself would read better: for one bijective Frobenius-semilinear operator over an algebraically closed field, the saturated subspaces are the spans of `𝔽_p`-subspaces of the fixed vectors of §5.6, which is the case of the first Check.

## N03 — Untouched text: the overview table (Layer 3 row, line 28) and How to read the build (lines 846–848) do not mention §§3.8–3.9

A few words in each for the animated henselization and the convergence along towers would do.

## N04 — The sentence that opens Downstream consumers still says "The roadmap below" (line 3480), and the list now has two

It is an old line, which a supplier addition leaves alone; the next revision of the roadmap would write "The roadmaps below import".

## Previous findings

The previous review read this pull request at `0fcf12c` and had no finding. Its remarks, at this head:

- C01 (consumer list) — repaired: "ResolutionInPositiveCharacteristicPartV imports the semilinear systems over a field with finite fixed field of §5.11, through the chain clause (c), in its §3.2." The repair leaves the list's opening sentence in the singular: N04.
- C02 (overview and docstring lists) — not repaired, and not repairable by a supplier addition. Written again as C01.
- C03 (inherited gap) — not repaired; untouched text. Written again as C02.
- N01–N03 — unchanged; written again.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Consumer entry (line 3491): "§5.11, through the chain clause (c), in its §3.2" | ResolutionInPositiveCharacteristicPartV §3.2 *Needs* line, route step 3, Dependencies of its Layer 3, its supplier contract | *Needs* cites §5.11; step 3 uses clause (c); Dependencies: "3.2 uses … §5.11"; contract: "Used in 3.2, through its chain clause (c)"; no other section of it cites §5.11 | true; names only the user and the section | none |
| §5.11(c), the statement the entry cites | `ι` empty; `E = 0`; consumer's use: `ι` finite (the frame's `C_e`), `σ` inverse Frobenius of perfect `k` | `S ⊆ {E}`; `P = {0}`; consumer's pieces `{f : C_i f ∈ piece(φ_i⁻¹(s))}` are of the form `{v : C_i v ∈ r(i)}` with `r(i)` in the chain | hypotheses cover the use, given the consumer's fixed field is finite | none |

The rows of the previous review, of `0fcf12c`, stand for the untouched statements (§5.11 (a)–(c), their routes and Checks, the two Lean theorems).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ResolutionInPositiveCharacteristicPartV §3.2 | PurityForFlatCohomology §5.11 | yes, at this head | yes: clause (c), `ι` finite, the finite set chosen before the chain | the changed passage is a consumer entry; §5.11 itself cites no roadmap |

- Changed passage: 2 lines, inside the list under `## Downstream consumers`, after its last entry and before `## Worked examples`; no old line changed (2 insertions, 0 deletions since `0fcf12c`; 69 insertions, 0 deletions since the merge base `53d7dd4`). It carries no statement, proof, instruction or gap.
- Cross-roadmap: the consumer's 7 mentions of this roadmap (its lines 14, 45, 484, 494, 538, 1244, 1291) resolve to §5.11 and, where a clause is named, to clause (c).
- Pull request text: title and description read against the head. "PurityForFlatCohomology §5.11 (two theorems appended to its `Suggested.lean`)": 2 theorems added. "also gains one entry under its downstream consumers …; no other line of those folders changes": 46 README lines here (44 in §5.11, 2 in the list), 23 at the end of `Suggested.lean`; DerivedDeRhamCohomology one README hunk (§0.27) and 4 definitions with 3 theorems, as stated. Nothing contradicted, nothing unstated.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0; every message is a `sorry` warning.
- Dependency check: `depcheck: 131 roadmaps, 640 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 53d7dd4294cb`. Automatic checks: all passed. Nothing changed outside the three folders of the pull request; no fingerprint of this folder changed; no layer or id removed or retitled.
- Seeded sample and sources: no target of the sample and no source locator lies in the changed passage; the README flags no locator as unverified.
- Filed text: none found.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity, SchemeAndStackFoundations; nothing shared (none states semilinear systems or saturated subspaces; §5.11 is owned here and imported by ResolutionInPositiveCharacteristicPartV). The two other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only; the one added sentence was compared with the consumer's own wording and with no source (it cites none), nothing shared beyond the section's title. Largest share CS24, 137 of about 277 locators; contents not compared (no layer added, removed or reordered).

Research link: the headlines are Česnavičius–Scholze (2024), purity for flat cohomology of complete intersections and regular local rings, and Česnavičius (2019), purity for the Brauer group. The added §5.11 is the semilinear finiteness ResolutionInPositiveCharacteristicPartV §3.2 uses for spanning sets along Cartier frames. Rests on the README summary and the consumer's §3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests for the added §5.11. Its three clauses are `finite_equivariant_maps`, `finite_saturated_subspaces` and `exists_finite_cover_of_chains` of openai/math `lean/OAI/LinearAlgebra/Semilinear.lean` at 25d68c0. Field: linear algebra. The repository belongs to OpenAI; no author name matches.

## Not verifiable

- The openai/math file was not opened this round: the `Scope:` line and the licence bullet carry the earlier reviews' reading of it, the diff adding no section, target or source.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: `finite_saturated_subspaces` and `exists_finite_cover_of_chains` (`TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean`, lines 465 and 476) carry the names and statements of openai/math `lean/OAI/LinearAlgebra/Semilinear.lean`, which an earlier review found to have no licence header.
