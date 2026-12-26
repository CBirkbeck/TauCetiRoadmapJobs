# Review of ProjectiveConfigurationTheorems (pull request #9337 at 82f4fb3)
**Verdict:** accepted

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the added 1.4: it cites no source and no refereed text found states its inclusions (one web search this round; Hutchinson–Czédli, Algebra Universalis 8, 1978, read in the previous review, state a different Fano identity). OpenAI's unrefereed library (`Reef/Two.lean`, read this round) proves the case of subobjects with injective doubling, not the general form for subgroup families; decision 1 names that development. Field: mathematics; not the author's own. A maintainer has decided the pull request is in scope.

**Summary.** A review of the change against `main`: 53 changed lines since `f248789`. Possibly out of scope: the added §1.4 cites no refereed source; only its consumer's case is in an unrefereed formal library. Accepted, with no finding: the head is the one the previous review read, and 1.4 was checked again independently, with both inclusions proved in Lean in a separate file, its three Checks and three examples recomputed by hand, and the outside library's proof of the consumer's case opened and compared. There are two small corrections and three format notes, none blocking; one correction and one note concern untouched text. The scope of the addition is recorded for the human reviewers; a maintainer has already decided it.

## C01 — Untouched text: README Summary, lines 8–10: the promise of a Check for each non-degeneracy hypothesis is not met by 4.1

The Summary says "for each, a Check gives a configuration that satisfies the others and violates the conclusion". No Check of 4.1 drops the affine independence of the triangle, so a reader cannot see that hypothesis is needed. An instance that would serve: `P₀, P₁, P₂ = (0, 0), (1, 0), (2, 0)` in `ℚ²` with `r = (1/2, 1/2, 1/2)` gives three collinear points, while `∏ rᵢ = 1/8` and `−∏ (1 − rᵢ) = −1/8`. A separate pull request would add that Check, or restrict the sentence to the sections it holds for. This pull request did not write the sentence and need not change it.

## C02 — The description says nothing else changes in the supplier's folder, but its `Suggested.lean` gains a declaration

The supplier paragraph reads "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". The change also appends the theorem `TauCetiRoadmap.ProjectiveConfigurationTheorems.fano_le_of_halving` (15 lines) to `TauCetiRoadmap/ProjectiveConfigurationTheorems/Suggested.lean`, which a reader of that sentence would not look for. Text that would be right: "one new section, §1.4, at the end of Layer 1, with its signature `fano_le_of_halving` appended to that roadmap's `Suggested.lean`; nothing else in that folder changes."

## N01 — Layer 1's Dependencies (line 256) do not say what 1.4 uses

The line names 1.1, 1.2 and 1.3 only. A sentence appended to it, "1.4 uses Mathlib only; its Checks use 1.3.", would complete it.

## N02 — The displayed inclusions of 1.4 (lines 215–216) read meets before sums without saying so

`X + A ∩ B ∩ D` means `X + (A ∩ B ∩ D)` and `X ∩ A + B ∩ D` means `(X ∩ A) + (B ∩ D)`, as the Lean statement and the route have it; read left to right the second inclusion would be another statement. A clause "∩ binds before +", or parentheses in the display, would fix the reading.

## N03 — Untouched text: README 1.1, line 97: the parenthesis on Schultz's Theorem IV.5 omits its dimension hypothesis

Theorem IV.5 is stated for a projective incidence space of dimension at least three (Schultz line 3007); the parenthesis says only "(with the centre off the vertices)". A separate pull request could add "in dimension at least three".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 first inclusion (`fano_le_of_halving`, left) | Own Lean proof on the statement as written; `𝓛 = ∅`; `M = 0`; `X = A` | proof elaborates, no error: `2x = (b+d) + (d+a) + (a+b)`, each term in its meet; `∅`, `M = 0` vacuous or trivial; `X = A`: RHS ⊇ `(X+B) ∩ (D+X)` ⊇ `X` | holds | none |
| 1.4 dual inclusion (right) | Same Lean proof; route `y = 2x − a − b − d` | elaborates: `y = w+z−a ∈ A`, `= v+z−b ∈ B`, `= v+w−d ∈ D`; `2x = (a+b+d) + y` | holds | none |
| 1.4 Check "halving cannot be dropped" | `ℤ³`, `𝔽₂³`; coordinate lines, `X = ⟨(1,1,1)⟩` | `(X+A) ∩ (B+D) = ⟨(0,1,1)⟩` and rotations; `det = 2`, so the sum is the even-sum subgroup; contains `(2,2,2)`, not `(1,1,1)` | true | none |
| 1.4 Check "dual fails over `𝔽₂`" | planes `xᵢ = 0`, `X: x₁+x₂+x₃ = 0`; `𝔽₂` and `ℚ` | `X∩A + B∩D = {x₂+x₃ = 0}`; over `𝔽₂` the three meet in `⟨(1,1,1)⟩`, sum `3 = 1 ≠ 0`; over `ℚ` in `0` | true | none |
| 1.4 Check "agreement with 1.3" | `e₁, e₂, e₃, (1,1,1)` | meets `[0:1:1]`, `[1:0:1]`, `[1:1:0]`, det `2` up to sign: span `K³` iff `2 ≠ 0` | true | none |
| 1.4 examples of families | `2` a unit; division ring, `2 ≠ 0`; odd order `n` | `x = 2⁻¹(2x)`; `x = ((n+1)/2)·(2x)` | true | none |
| 1.4 Lean against README | read the signature; precedence by `rfl` | `AddCommGroup M`, `Set (AddSubgroup M)`, three closure hypotheses, four memberships; `X ⊔ A ⊓ B ⊓ D = X ⊔ ((A ⊓ B) ⊓ D)` | same generality | N02 (prose) |
| 1.4 padding | read against the library; own proof | proof needs about 35 lines and both closure hypotheses; no library lemma states it | not padding | none |
| 1.4 against OpenAI `Reef/Two.lean` (`Two.fano`, `Two.dual`) | file read at commit 25d68c0 | library: subobjects `V.Sub`, hypothesis `Two V`; here: `Set (AddSubgroup M)` with halving; names, binders, carriers differ; same proof idea | not a copy | none |
| 1.3 (cited by 1.4's Checks) | its Check quadrangle | det `−2`; collinear iff `2 = 0` | agrees with 1.4 | none |
| 4.1 Menelaus (untouched; C01) | degenerate triangle `(0,0), (1,0), (2,0)`, `r = (1/2,1/2,1/2)`; Check `r = (−1,−1,4/3)` | collinear with `1/8 ≠ −1/8`; Check: `4/3 = −(2·2·(−1/3))` | statement holds; hypothesis needed | C01 |
| 1.1 Desargues source (untouched; N03) | Schultz Theorem IV.5 | "dimension at least three", centre off both triples | README parenthesis incomplete | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.11 (ExtractionOfGaussianFlagsPartIV) | ProjectiveConfigurationTheorems §1.4 | yes: README 1.4, `fano_le_of_halving` | yes: a set of subgroups closed under ∩, + and (by its 4.11(a)) halving; both inequalities match | the consumer's citation; 1.4 itself cites no other roadmap |

- Previous review (same head): no findings. Its C01, C02, N01, N02, N03 are not repaired, the head being unchanged; each is raised again after a fresh check (C01 narrowed to 4.1).
- Locators: 1.4 has none; its statement follows from its route, which the Lean proof confirms. Schultz Theorem IV.5 read at its statement (1 locator). The sampled sections other than 1.4 are untouched text.
- Library: `AddSubgroup.mem_sup` and `AddSubgroup.add_mem_sup` used in the proof at the pin (`Mathlib/Algebra/Group/Subgroup/Lattice.lean`). No lattice Fano statement in the pinned Mathlib; the pinned Tau Ceti's hits for "Fano" are Fano's inequality in information theory and a reference title.
- Cross-roadmap citations: 1 resolved (the consumer's). Main's roadmaps hold no other statement of the Fano inequality or of halving-closed subgroup families.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 952 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD block)`. No change outside the two folders; `metadata.toml` has `core = true`.
- Elaboration: `Suggested.lean` gives 9 warnings, all `sorry`; no `set_option`, no sorried data. The new declaration uses no section variable, so no binder can be lost.
- Placement: 1.4 follows 1.3 and precedes Layer 1's Examples; old lines unchanged (0 deletions); no record line; the Lean declaration is appended after the namespace's end under its full name.
- Downstream use: ExtractionOfGaussianFlagsPartIV 4.11(b), Fano and its dual in `Sub V` under injective doubling, 5 clauses: abelian group → Mathlib `AddCommGroup`; subgroups closed under ∩ and + → `AddSubgroup` lattice with the consumer's cited section; halving → consumer 4.11(a); first inclusion → 1.4, first part; dual → 1.4, second part.

Overlap check: the three closest-roadmap lists are empty; read ExtractionOfGaussianFlagsPartIV, whose `stop_of_fano` takes the Fano inequality as a hypothesis and whose 4.11 cites 1.4; nothing shared. The other open pull request that changes this roadmap (#6810) merges cleanly with this one.

Source independence: changed passages only. 6 passages of 1.4 (statement, examples, three Checks, route) and the Lean docstring compared with 1 source (OpenAI `Reef/Two.lean`, which has one docstring line and no prose); none shared. 1.4 adds no locator, so the largest share stays Schultz. No layer added, removed or reordered: contents not compared.

Research link: 1.4 is used by ExtractionOfGaussianFlagsPartIV 4.11(b), on the OpenAI collection's route to finiteness of Tate–Shafarevich groups (OAI26TSF §13.2.5, 2026, unrefereed), per the consumer README. The roadmap's own headlines are the classical configuration theorems (Schultz; Hartshorne), per its README.

## Not verifiable

- Hartshorne (cited in untouched text): no legal copy, as in the earlier reviews.
- A refereed statement of 1.4's inclusions: one web search found none; Herrmann–Huhn and the wider literature on identities of submodule lattices were not read.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Scope.** 1.4 (README lines 209–245) cites no source. OpenAI `Reef/Two.lean` (unrefereed) proves the case of subobject lattices under injective doubling; the general form for subgroup families closed under halving is this roadmap's. Decision 1 names that development; a maintainer has decided the pull request is in scope.
