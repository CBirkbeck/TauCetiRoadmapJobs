# Review of PurityForFlatCohomology (pull request #7897 at 0fcf12c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `53d7dd4`. The change is the supplier addition §5.11 (σ-semilinear systems over a field with finite fixed field) and its two theorems at the end of `Suggested.lean`; the folder is identical to the head the previous review read, and the newer commit changes only ResolutionInPositiveCharacteristicPartV. The three finiteness clauses, their routes and the four Checks were recomputed and hold; the file elaborates with `sorry` as its only warning, and neither new theorem closes in one tactic. No finding. Three small corrections (two about lists that do not name the new section, one inherited supplier gap in untouched text) and three format notes, none blocking. One licence question is left for the human reviewers.

## C01 — The Downstream consumers list does not name ResolutionInPositiveCharacteristicPartV, which now imports §5.11

A reader who later changes §5.11 cannot tell from this roadmap that ResolutionInPositiveCharacteristicPartV §3.2 rests on its chain clause (c): that roadmap cites it on the *Needs* line of its §3.2 and under `### From TauCetiRoadmap.PurityForFlatCohomology`, while the list under `## Downstream consumers` (README line 3478) names only FlatCohomologyOfHenselianAndCompleteRings. A supplier addition may add an entry there, for example "- ResolutionInPositiveCharacteristicPartV imports the semilinear systems of §5.11, through clause (c), in its §3.2."

## C02 — The overview and the module docstring of `Suggested.lean` list what the file states, and neither names the two new theorems

The overview paragraph beginning "The headline theorems stated in `Suggested.lean` are …" (README line 50) and the docstring paragraph beginning "The stated headlines are …" (`Suggested.lean` line 28) each enumerate the file's theorems; `finite_saturated_subspaces` and `exists_finite_cover_of_chains` now stand at its end and appear in neither. Those are old lines, which a supplier addition leaves as they are, so this is for the roadmap's next revision: a clause such as "and the finiteness of saturated subspaces and of chain covers of a semilinear system (§5.11)" would do.

## C03 — Untouched text: README, Exact supplier contracts, `### From TauCetiRoadmap.PrismaticCohomologyPartII` (line 810): the supplier gap `gap:prismatic-dieudonne-perfectoid` inherited from `main` remains

Layers 5 and 6 use the prismatic Dieudonné classification over perfectoid rings, and this contract still reads "What PrismaticCohomologyPartII must provide", so those layers rest on a statement no roadmap states. A separate pull request would state it in PrismaticCohomologyPartII as a new section at the end of its Layer 4 and cite it from here, or state it in this roadmap if it is special to it.

## N01 — Two Checks of §5.11 hold only for sizes they do not state

The Check at line 2128 (`σ = id`, `C = id`) gives infinitely many saturated subspaces only when `dim E ≥ 2`; the Check at line 2130 (`C = D = 0`) gives infinitely many solutions only when `k` is infinite and `E, F ≠ 0`. Naming the sizes would make each a test.

## N02 — "which it does not change" (line 2105) describes the edit, not the mathematics

The relation itself would read better: for one bijective Frobenius-semilinear operator over an algebraically closed field, the saturated subspaces are the spans of `𝔽_p`-subspaces of the fixed vectors of §5.6, which is the case of the first Check.

## N03 — Untouched text: the overview table (Layer 3 row, line 28) and How to read the build (lines 846–848) do not mention §§3.8–3.9

A few words in each for the animated henselization and the convergence along towers would do.

## Previous findings

The previous review read this pull request at `4c4c733` and had no finding. Its remarks, at this head:

- C01 (consumer list): not repaired; the list still names one consumer. Written again as C01.
- C02 (overview and docstring lists): not repaired, and not repairable by a supplier addition. Written again as C02.
- C03 (description said nothing else changes in the supplier folders): repaired. The description now reads "PurityForFlatCohomology §5.11 (two theorems appended to its `Suggested.lean`), each a new section at the end of a layer, cited from this roadmap; no other line of those folders changes", which the diff bears out (44 lines in the README, all inside §5.11; 23 at the end of `Suggested.lean`).
- C04 (inherited gap): untouched text; written again as C03.
- N01–N03: unchanged; written again.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.11 "saturated" | `𝔽̄_p²`, `C = (x^p, y^p)`, line `(1, a)`; line `(0, 1)`; `0`; `E` | preimage of `(1, a)` is `(1, a^(1/p))`: saturated iff `a^p = a`; `(0,1)`, `0`, `E` saturated | determines its object | none |
| §5.11(a) statement | `E = F = 𝔽̄_p`, `C = D = Frob`; `C = D = 0`; `ι` empty | `c·id` solves iff `c^p = c`: `p` maps; zero operators: all maps; empty `ι` forces `F = 0`: one map | holds; kernel hypothesis needed | none |
| §5.11(a) route | `f = Σ c_l f_l` | `Σ (σ(c_l) − c_l)·D_i f_l(v) = 0 = D_i(Σ (c_l − σ⁻¹ c_l) f_l(v))`; joint kernel 0 and independence give `σ(c_l) = c_l` | correct | none |
| §5.11(b) statement | Check 1; `E = 0`; `ι` empty; `ℚ²`, `σ = C = id` | `p + 3`; 1; 1 (`W = E`); infinitely many, fixed field `ℚ` infinite | holds; hypothesis needed | none |
| §5.11(b) route | `W ⊄ U`, `U` maximal proper stable; `W = E` | `W + U` stable and `⊋ U`, so `E`; `{v ∈ U : C_i v ∈ W ∩ U} = W ∩ U`; `W = ker(E → U/(W ∩ U))`; `W = E` gives `W ∩ U = U`, zero map | correct | none |
| §5.11(c) statement | `ι` empty; `E = 0`; `S` empty | `S ⊆ {E}`; `P = {0}`; `S ⊆ P` trivially | holds | none |
| §5.11(c) route | product `∏ W_j` in `E^(1 + dim E)` | `{u : C_i u_j ∈ W_ρ(i,j)}` = `∏ W_j` with `E` in unused factors; records: used factors and `ρ`, finitely many as `ι` finite | correct | none |
| Check 1 | `p = 2, 3` | `p + 1` lines over `𝔽_p`, plus `0` and `E`: 5 and 6 | true | none |
| Checks 2–4 | `σ = C = id`; `C = D = 0`; `ι` empty | every subspace saturated; every map solves; only `E` | true (sizes: N01) | N01 |
| `finite_saturated_subspaces` against (b) | elaborated type; one-tactic probe | `∀ v, v ∈ W ↔ ∀ i, C i v ∈ W`, no `Finite ι`, as README; `simp`, `Set.toFinite _`, `infer_instance` fail | same generality, not padding | none |
| `exists_finite_cover_of_chains` against (c) | elaborated type; one-tactic probe | `∃ P` before `∀ S`, `[Finite ι]`, `r i ∈ S`, as README; `simp`, `aesop` fail | same generality, not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ResolutionInPositiveCharacteristicPartV §3.2 | PurityForFlatCohomology §5.11 | yes, at this head | yes: clause (c), with `ι` finite and the finite set chosen before the chain | §5.11 itself cites no roadmap; its *Needs* line names Mathlib only |

- Downstream use: ResolutionInPositiveCharacteristicPartV §3.2 through §5.11(c), 4 clauses: σ an automorphism with finite fixed field → §5.11's standing hypothesis; finitely many σ-semilinear `C_i` on a finite-dimensional space → (c) with `ι` finite; the pieces form a chain each of the stated preimage form → the hypothesis on `S`; one finite set independent of the chain → `∃ P` before `∀ S`.
- Sources: §5.11 cites no source locator and its route gives the derivation, recomputed above (3 clauses, 3 routes, 4 Checks). No target of the seeded sample lies in the changed passages; the README flags no locator as unverified.
- Library: no declaration of the pinned Mathlib or Tau Ceti carries the names of clauses (a)–(c), and no Tau Ceti file mentions saturated subspaces or semilinear systems. A search of `main` and of the open heads for the object finds only this pull request (the other hits, in BelyiMaps and LubinTateFormalModulesAndQuasiCanonicalLifts, are unrelated uses of "finite fixed field").
- Cross-roadmap: the consumer's 7 citations of §5.11 (its lines 14, 45, 484, 494, 538, 1244, 1293) resolve to the section and to clause (c).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 17 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 131 roadmaps, 634 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 53d7dd4294cb`. Automatic checks: all passed. Record: 0 deletions, no layer or id removed or retitled, no fingerprint changed, `core = true` present, nothing changed outside the three folders of the pull request.
- Filed text: none found.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity, SchemeAndStackFoundations; nothing shared (none states semilinear systems or saturated subspaces; §5.11 is owned here and imported by ResolutionInPositiveCharacteristicPartV). The two other open pull requests that change this folder merge cleanly with this one, and the description gives the order.

Source independence: changed passages only; the folder's text is identical to the head the previous review read, where 6 passages (the setting, clauses (a)–(c), the route, the two docstrings) were compared with 1 source (openai/math `lean/OAI/LinearAlgebra/Semilinear.lean`), none shared beyond the forced hypothesis clause; not compared again this round. Largest share CS24, 137 of about 277 locators; contents not compared (no layer added, removed or reordered).

Research link: the headlines are Česnavičius–Scholze (2024), purity for flat cohomology of complete intersections and regular local rings, and Česnavičius (2019), purity for the Brauer group. The added §5.11 is the semilinear finiteness ResolutionInPositiveCharacteristicPartV §3.2 uses for spanning sets along Cartier frames. Rests on the README summary and the consumer's §3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests for the added §5.11. Its three clauses are `finite_equivariant_maps`, `finite_saturated_subspaces` and `exists_finite_cover_of_chains` of openai/math `lean/OAI/LinearAlgebra/Semilinear.lean` at 25d68c0. Field: linear algebra. The repository belongs to OpenAI; no author name matches.

## Not verifiable

- The openai/math file was not opened again this round: the `Scope:` line and the licence bullet carry the previous review's reading of it, the folder being unchanged since.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: `finite_saturated_subspaces` and `exists_finite_cover_of_chains` (`TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean`, lines 465 and 476) carry the names and statements of openai/math `lean/OAI/LinearAlgebra/Semilinear.lean`, which the previous review found to have no licence header.
