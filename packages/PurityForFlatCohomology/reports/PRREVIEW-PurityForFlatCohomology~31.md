# Review of PurityForFlatCohomology (pull request #7897 at 4c4c733)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `53d7dd4`. The supplier addition §5.11 covers σ-semilinear systems over a field with finite fixed field. It states three finiteness results: for equivariant maps, for saturated subspaces, and for chain covers. All three are true as stated. Each step of the routes holds, and the four Checks compute correctly (for example, `p + 3` saturated subspaces over `𝔽̄_p`). The openai/math proofs, ported to the pinned Mathlib, prove both new `Suggested.lean` theorems and clause (a) without `sorry`. There are four small corrections and three format notes, none blocking. Three corrections are about this change: the downstream-consumer list and the two lists of what `Suggested.lean` states omit the new section, and the description says nothing else in the folder changes. The fourth is an inherited supplier gap in untouched text. One licence question about the two declarations taken from openai/math is left for the human reviewers.

## C01 — The Downstream consumers list does not name ResolutionInPositiveCharacteristicPartV, which now imports §5.11

Someone who later changes §5.11 cannot tell from this roadmap that ResolutionInPositiveCharacteristicPartV §3.2 rests on its chain clause (c). The consumer cites it on the *Needs* line of its §3.2 and under `### From TauCetiRoadmap.PurityForFlatCohomology`. The list under `## Downstream consumers` (line 3478) names only FlatCohomologyOfHenselianAndCompleteRings. A supplier addition may add a line there, for example: "- ResolutionInPositiveCharacteristicPartV imports the semilinear systems of §5.11, through clause (c), in its §3.2."

## C02 — The overview and the module docstring of `Suggested.lean` both list what the file states, and neither names the two new theorems

The overview paragraph that begins at line 50 ("The headline theorems stated in `Suggested.lean` are …", ending with the three classical inputs at line 67) lists the file's theorems. So does the docstring paragraph that begins at line 28 of `Suggested.lean`. Neither mentions `finite_saturated_subspaces` or `exists_finite_cover_of_chains`, which now stand at the end of the file, so a reader of either list will not know they are there. A supplier addition may not change those lines, so this belongs to the roadmap's next revision. A clause would do, such as "and the finiteness of saturated subspaces and of chain covers of a semilinear system (§5.11)".

## C03 — The description says nothing else changes in the supplier folders, but each one's `Suggested.lean` gains declarations

The sentence "Supplier additions: … (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" leaves out two changes. `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean` gains `finite_saturated_subspaces` and `exists_finite_cover_of_chains` (23 lines), and DerivedDeRhamCohomology's `Suggested.lean` gains 55 lines. Text that would be right: "(new sections at the end of a layer, with their theorems appended to each folder's `Suggested.lean`, cited from this roadmap; nothing else in those folders changes)".

## C04 — Untouched text: README, Exact supplier contracts, `### From TauCetiRoadmap.PrismaticCohomologyPartII` (line 810): the supplier gap `gap:prismatic-dieudonne-perfectoid` inherited from `main` remains

Layers 5 and 6 use the prismatic Dieudonné classification over perfectoid rings. This contract still asks PrismaticCohomologyPartII to provide it, so those layers rest on a statement with no owner. A separate pull request would state it in PrismaticCohomologyPartII as a new section at the end of its Layer 4 and cite it from here. If the statement is special to this roadmap, it would be stated here instead.

## N01 — Two Checks of §5.11 hold only for sizes they do not state

The Check at line 2128 gives infinitely many saturated subspaces only when `dim E ≥ 2`. The Check at line 2130 gives infinitely many solutions only when `k` is infinite and `E, F ≠ 0`. Stating these sizes would make the two Checks real tests.

## N02 — "which it does not change" (line 2105) describes the edit rather than the mathematics

The sentence would read better as the relation itself. For example: for one bijective Frobenius-semilinear operator over an algebraically closed field, (b) follows from §5.6, since the saturated subspaces are the spans of `𝔽_p`-subspaces of fixed vectors; the first Check is this case.

## N03 — Untouched text: the overview table (Layer 3 row, line 28) and How to read the build (lines 847–848) do not mention §§3.8–3.9

Neither place mentions the animated henselization (§3.8) or the convergence along towers (§3.9). A few words in each would do.

## Previous findings

The previous report was of pull request #5331 at `b4576c7`; that pull request merged on 2026-12-11. It had no finding (R). Its two remaining remarks both lie in text that this pull request does not touch.

- Its C01 asked about three inherited supplier gaps. It is partly repaired on `main`. `gap:ci-defect-additivity` and `gap:regular-tower-tilt` are gone. Line 810 still reads "What PrismaticCohomologyPartII must provide (gap:prismatic-dieudonne-perfectoid)": written again as C04.
- Its N01 noted that the overview omits §§3.8–3.9. It is not repaired: the Layer 3 row still reads "supports, nilpotent invariance, consequences of `p`-adic continuity, excision along finitely generated ideals, descent modulo `p`". Written again as N03.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.11, "saturated" (`W = {v : C_i v ∈ W ∀ i}`) | `𝔽̄_p²`, `C = (x^p, y^p)`; line `(1, a)`, `a ∉ 𝔽_p`; OAI's definition (stable, jointly injective quotient) | preimage of the line through `(1, a)` is the line through `(1, a^(1/p))`, not saturated; equivalence with OAI's definition proved both ways | definition determines its object | none |
| §5.11(a), equivariant maps finite | `E = F = 𝔽̄_p`, `C = D = Frobenius`; `C = D = 0`; `ι` empty | `f = c·id` solves iff `c^p = c`: `p` maps; zero operators: every map; empty `ι`: `F = 0`, one map | holds; hypothesis needed | none |
| §5.11(a), route | `f = Σ c_l f_l` | `Σ (σ(c_l) − c_l) D_i f_l(v) = 0 = D_i(Σ (c_l − σ⁻¹c_l) f_l(v))`, so `a_l = c_l − σ⁻¹(c_l)` vanishes | route correct | none |
| §5.11(b), saturated subspaces finite | Check 1 instance; `E = 0`; `ι` empty; `ℚ²`, `σ = id`, `C = id` | `p + 3`; `{0}`; `{E}`; every subspace saturated, but there the fixed field `ℚ` is infinite | holds; hypothesis needed | none |
| §5.11(b), route | `W ⊄ U`, `U` maximal proper stable | `W + U` stable, `⊋ U`, so `= E`; `W ∩ U` saturated in `U`; `W = ker(E → U/(W ∩ U))`, equivariant | route correct | none |
| §5.11(c), chain cover, `ι` finite | `ι` empty; `E = 0`; `dim E = 2` chain `0 ⊂ L ⊂ E` | `S ⊆ {E}`; `P = {0}`; at most `dim E + 1 = 3` members | holds | none |
| §5.11(c), route | product `∏ W_j`, `E` in unused factors | `{u : C_i u_j ∈ W_ρ(i,j)}` = `∏ W_j`; finitely many records since `ι` is finite | route correct | none |
| Check 1 (`p + 3` saturated subspaces) | `p = 2, 3` | `p + 1` lines over `𝔽_p` plus `0` and `E`: 5 and 6 | true | none |
| Checks 2–4 | `σ = id`, `C = id`; `C = D = 0`; `ι` empty | every subspace saturated; every map a solution; only `E` saturated | true (sizes in N01) | N01 |
| `finite_saturated_subspaces` against (b) | ported OAI proof at the pinned Mathlib; one-tactic probe | proved from surjectivity of `σ`; `simp`, `Set.toFinite _` and `infer_instance` fail | same generality, not padding | none |
| `exists_finite_cover_of_chains` against (c) | ported OAI proof; `r : ι → S` changed to `r` with `∀ i, r i ∈ S` | proved; `∃ P` comes before `∀ S`, `[Finite ι]` as in README | same generality | none |
| §5.6 relation (line 2105) | one bijective `F` over `𝔽̄_p` | saturated iff `F(W) = W` iff `W` spanned by an `𝔽_p`-subspace of `M^(F=1)` (Katz) | consistent with Check 1 | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ResolutionInPositiveCharacteristicPartV §3.2 | PurityForFlatCohomology §5.11 | yes, added at this head | yes: clause (c), with `ι` finite nonempty and `P` chosen before `h`, `Γ`, `φ_i` | §5.11 itself cites no roadmap |

- Downstream use: ResolutionInPositiveCharacteristicPartV §3.2 through §5.11(c), 5 clauses. σ an automorphism with finite fixed field → §5.11's standing hypothesis. Finite-dimensional `V` with finitely many σ-semilinear `C_i` → (c) with `[Finite ι]`. The pieces `{h ∈ s}` form a chain → chains of subspaces, since lower sets of a linear order are nested. Each piece equals `{f : C_i f ∈ piece(φ_i⁻¹ s)}`, using `φ_i(⊥) = ⊥` and `ι` nonempty → `r(i) ∈ S`. One set chosen before `h` → `∃ P` before `∀ S`.
- Sources: §5.11 cites no source locator, and its routes give the derivation in full. The carrier was read whole: OAI26lib `LinearAlgebra/Semilinear.lean` (openai/math at 25d68c0), with `finite_equivariant_maps`, `finite_saturated_subspaces` and `exists_finite_cover_of_chains`. Its import by `Resolution/Simultaneous/CartierFrame/Adaptation.lean` was confirmed: that file imports the module and applies `exists_finite_cover_of_chains`. None of the seeded sample's targets falls in the changed passages, and the README flags no locator as unverified.
- Lean probe: the OAI proofs elaborate at the pinned Mathlib with one change (the induction alternative `h` is now `ind`). They prove the two `Suggested.lean` statements and clause (a), stated with "joint kernel 0", with no `sorry` and no other warning.
- Library declarations opened: Tau Ceti `RepresentationTheory/PeriodRing/FixedBasis.lean` and `RepresentationTheory/Intertwining/Semilinear.lean`; neither states §5.11. A search of Mathlib and Tau Ceti for the objects (saturated subspaces, finite fixed field, jointly injective semilinear families) found nothing.
- Cross-roadmap: the consumer's citations of §5.11 (lines 45, 484, 494, 538, 1244, 1293) resolve. A search of main and of the open heads found no other statement of saturated subspaces or semilinear systems: the hits are PDE "semilinear systems" and an unrelated "finite fixed field" in BelyiMaps.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 17 `sorry` warnings and nothing else. The elaborated types of the two new theorems match README (b) and (c).
- Dependency check: `depcheck: 80 roadmaps, 305 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 53d7dd4294cb`. Automatic checks: all passed. Record: 0 deletions, no layer or id removed, no fingerprint changed, `core = true` present. The newer pull-request head `0fcf12c` changes only ResolutionInPositiveCharacteristicPartV.
- Filed text: none found.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity and SchemeAndStackFoundations; none states semilinear systems or saturated subspaces; §5.11 is owned here and imported by ResolutionInPositiveCharacteristicPartV; nothing shared.

Source independence: changed passages only; 6 passages (the setting, clauses (a)–(c), the route, the two Lean docstrings) compared with 1 source (openai/math `LinearAlgebra/Semilinear.lean`). The only shared runs of 8 or more words are the forced hypothesis clause "let σ be an automorphism of a field k". The routes are the README's own: a different coefficient argument in (a), and padding by `E` in (c). Largest share CS24, 137 of about 277 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: the roadmap's headlines are Česnavičius–Scholze (2024), purity for flat cohomology of complete intersections and regular local rings, and Česnavičius (2019), purity for the Brauer group. The added §5.11 is the semilinear finiteness that ResolutionInPositiveCharacteristicPartV §3.2 uses for spanning sets along Cartier frames, after OAI26lib (2026). Rests on the README summary and the consumer's §3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests for the added §5.11. Its three clauses are `finite_equivariant_maps`, `finite_saturated_subspaces` and `exists_finite_cover_of_chains` of openai/math `lean/OAI/LinearAlgebra/Semilinear.lean` at 25d68c0. Field: linear algebra. The repository belongs to OpenAI; no author name matches.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: `finite_saturated_subspaces` and `exists_finite_cover_of_chains` (`TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean`, lines 465 and 476) carry the names and statements of openai/math `lean/OAI/LinearAlgebra/Semilinear.lean` at 25d68c0. That file has no licence header.
