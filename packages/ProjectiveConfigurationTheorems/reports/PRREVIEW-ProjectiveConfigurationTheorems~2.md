# Review of ProjectiveConfigurationTheorems (pull request #9337 at 82f4fb3)
**Verdict:** accepted

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the added 1.4: it cites no source, and no refereed text read states its inclusion. Hutchinson–Czédli (Algebra Universalis 8, 1978, pp. 274 and 279, read on Czédli's own page) state Wille's Fano identity, which holds exactly when the ring has characteristic 2 or is trivial, and a test whose abstract names 2-invertibility. The case the consumer uses is in OpenAI's unrefereed library, which decision 1 covers for ExtractionOfGaussianFlagsPartIV, not for this section's general form. Field: mathematics; not the author's own.

**Summary.** A review of the change against `main`: 53 changed lines since `f248789`. Possibly out of scope: the added §1.4 cites no source, no refereed text read states it, and its consumer's case rests on an unrefereed library. Accepted, with no finding. Both inclusions of 1.4 were proved in Lean in a separate file, enumerated over `𝔽₃³`, `𝔽₅²`, `ℤ/9 × ℤ/3` and `ℤ/15` with no failure and over `𝔽₂³` with 168 failures of each, as its Checks predict, and all three Checks were recomputed. There are two small corrections and three format notes, none blocking; one correction and one note are in untouched text, carried over from the previous review. The maintainers have the scope of the addition to decide.

## C01 — Untouched text: README Summary, lines 8–10: the promise of a Check for each non-degeneracy hypothesis is still wider than the Checks of 3.2 and 4.1

The previous review raised this, and this head does not repair it. The sentence "for each, a Check gives a configuration that satisfies the others and violates the conclusion" holds for 1.1, 1.2, 1.3 and 3.1. But 3.2 has only the double-line Check, which drops every non-collinearity condition at once. And no Check of 4.1 drops the affine independence of the triangle. A separate pull request would either restrict the sentence to those sections or add the two Checks. For 4.1, `P₀, P₁, P₂ = (0, 0), (1, 0), (2, 0)` with `r = (1/2, 1/2, 1/2)` gives collinear points with `∏ rᵢ = 1/8 ≠ −1/8`. For 3.2, replacing the tangent at `[1:0:1]` by the secant `[1:1:−1]` keeps every other hypothesis, and the diagonals are then not concurrent.

## C02 — The description says nothing else changes in the supplier's folder, but its `Suggested.lean` gains a declaration

The supplier paragraph of the description reads "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". The change also appends `TauCetiRoadmap.ProjectiveConfigurationTheorems.fano_le_of_halving` to `TauCetiRoadmap/ProjectiveConfigurationTheorems/Suggested.lean` (15 lines). A reader of the description would not look for it. Correct text would be: "one new section, §1.4, at the end of Layer 1, with its signature `fano_le_of_halving` appended to that roadmap's `Suggested.lean`; nothing else in that folder changes."

## N01 — Layer 1's Dependencies (line 256) do not say what 1.4 uses

The line names 1.1, 1.2 and 1.3 only. Appending the sentence "1.4 uses Mathlib only; its Checks use 1.3." to that line would say what 1.4 uses, and a supplier addition may append a sentence there.

## N02 — The displayed inclusions of 1.4 (lines 215–216) read meets before sums, but the README does not say so

`X + A ∩ B ∩ D` means `X + (A ∩ B ∩ D)`, and `(X ∩ A + B ∩ D)` means `(X ∩ A) + (B ∩ D)`. This matches the Lean statement and the route, but read left to right the second inclusion would be false. A clause such as "∩ binds before +", or parentheses in the display, would fix the reading.

## N03 — Untouched text: README 1.1, line 97: the parenthesis on Schultz's Theorem IV.5 omits its dimension hypothesis

The previous review raised this, and this head does not repair it. Theorem IV.5 (p. 71) is stated in dimension at least three. A separate pull request could add "in dimension at least three" after "(with the centre off the vertices".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 first inclusion (`fano_le_of_halving`, left) | Separate Lean proof; all subgroup quadruples of `𝔽₃³` (28 subgroups), `𝔽₅²`, `ℤ/9 × ℤ/3`, `ℤ/15`; `𝔽₂³`; `𝓛 = ∅`; `M = 0`; `X = A` | proof elaborates; 614656, 4096, 10000, 256 quadruples, 0 failures; `𝔽₂³`: 168 of 65536 fail; `∅`, `M = 0` vacuous; `X = A`: RHS ⊇ `(X+B)∩(X+D)` ⊇ `X` | holds | none |
| 1.4 dual inclusion (right) | Same instances; route: `y = 2x − a − b − d` | 0 failures in odd groups; 168 in `𝔽₂³`; `y = w+z−a ∈ A`, `v+z−b ∈ B`, `v+w−d ∈ D` checked | holds; is the order dual of the first | none |
| 1.4 Check "halving cannot be dropped" | `ℤ³` and `𝔽₂³`, coordinate lines, `X = ⟨(1,1,1)⟩` | `(X+A)∩(B+D) = ⟨(0,1,1)⟩` etc.; sum has index det 2 (even sum); contains `(2,2,2)`, not `(1,1,1)` | true | none |
| 1.4 Check "dual fails over `𝔽₂`" | planes `xᵢ = 0`, `X: x₁+x₂+x₃ = 0`; over `ℚ` | sums `x₂=x₃`, `x₁=x₃`, `x₁=x₂` meet in `⟨(1,1,1)⟩`, `1+1+1 = 1 ≠ 0`; over `ℚ` sums `x₂+x₃=0` etc. meet in 0 | true | none |
| 1.4 Check "agreement with 1.3" | quadrangle `e₁, e₂, e₃, (1,1,1)` | meets `[1:1:0]`, `[1:0:1]`, `[0:1:1]`, det `−2`: span `K³` iff `2 ≠ 0` | true | none |
| 1.4 examples of families | ring with `2` a unit; division ring `2 ≠ 0`; odd-order group | `x = 2⁻¹(2x)`; odd order: `2s' = 2x` gives `2(x−s') = 0`, so `x = s'` | true | none |
| 1.4 Lean vs README | `#check @fano_le_of_halving`; precedence probe | binders `AddCommGroup M`, `Set (AddSubgroup M)`, three closures, four memberships; `X ⊔ A ⊓ B ⊓ D = X ⊔ ((A ⊓ B) ⊓ D)` by `rfl` | same generality | N02 (prose only) |
| 1.4 padding probe | `simp`, `aesop` on the statement | `simp` made no progress; `aesop` failed | not padding | none |
| 1.3 (cited by 1.4's Checks) | `#check`; Check quadrangle | 4 non-collinearity, 6 meet hypotheses, `↔ 2 = 0`; det `−2` | agrees with 1.4 | none |
| 1.1 Desargues (untouched) | `ℚ` Check | `det[(1,−1,0),(1,0,−1),(0,1,−1)] = 0` | holds | none |
| 1.2 Pappus (untouched) | `ℚ` Check | `det[(0,1,1),(3,6,8),(3,2,4)] = 0` | holds | none |
| 2.1–2.3 (untouched) | `𝔽₂` example of Layer 2 | `[1:1:0]·[1:1:1] = 1+1 = 0` | holds | none |
| 3.1 Pascal (untouched) | `ℚ` Check | `8x−5y+z` at `[1:2:2]`, `[1:3:7]`, `[0:1:5]`: 0, 0, 0 | holds | none |
| 3.2 Brianchon (untouched) | first vertex | `(1,0,−1)×(3,4,−5) = (4,2,4) = [2:1:2]` | holds | C01 (Summary) |
| 4.1 Menelaus (untouched) | `r = (−1,−1,4/3)` | `∏ r = 4/3`, `−∏(1−r) = −(2·2·(−1/3)) = 4/3` | holds | C01 (Summary) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.11 (ExtractionOfGaussianFlagsPartIV) | ProjectiveConfigurationTheorems §1.4 | yes: README 1.4, `fano_le_of_halving` | yes: `Sub V` is closed under ∩ and + and, by its 4.11(a), halving; both inequalities match | the consumer's citation; 1.4 itself cites no other roadmap |

- Previous review (pull request #3406): no findings. Its C01 (Summary, "for each, a Check gives a configuration…") and N01 (line 97, "(with the centre off the vertices)") are not repaired. Both are untouched, raised again as C01 and N03.
- Locators: 1.4 has none. Hutchinson–Czédli read at pp. 269, 274 and 279. The sampled targets other than 1.4 lie in untouched text; their Schultz locators were read in the previous review.
- Library: `AddSubgroup.mem_sup` (`Mathlib/Algebra/Group/Subgroup/Lattice.lean`, additive form of `Subgroup.mem_sup`, for commutative groups). A grep of the pinned Mathlib and Tau Ceti finds no lattice Fano statement.
- Automatic checks: all passed. Dependency check: `depcheck: 155 roadmaps, 833 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD block)`. No change outside the two folders; `metadata.toml` has `core = true`.
- Elaboration: `Suggested.lean` has 9 warnings, all `sorry`. The new declaration's elaborated type matches the README. A separate Lean proof of both inclusions elaborates.
- Headline theorems: the eight of the Summary plus 1.4 are stated (9 theorems).
- Downstream use: ExtractionOfGaussianFlagsPartIV 4.11(b), Fano and its dual in `Sub V` when doubling is injective, 5 clauses. Abelian group → Mathlib `AddCommGroup` (elements at ⊤, HyperfiniteLengthCategoriesPartIII §3.9(b)). Closure under ∩ and + → `AddSubgroup` lattice, same section. Halving → consumer 4.11(a). First inclusion → 1.4 `.1`. Dual → 1.4 `.2`.
- Filed text: none found.

Overlap check: the three closest-roadmap lists are empty. ExtractionOfGaussianFlagsPartIV was read: its Fano(X, A, B, D) and `stop_of_fano` take the inequality as a hypothesis and cite 1.4. Main and every open head were searched for "Fano", "halving" and "Arguesian". #6810's copy of this README equals main's. Nothing is shared: 1.4 is owned here.

Source independence: changed passages only. 7 passages of 1.4 (statement, examples, three Checks, route, Lean docstring) were compared with 1 source (Hutchinson–Czédli, pp. 274 and 279); none shared. 1.4 adds no locator, so the largest share stays Schultz (about 11 of 20). No layer was added, removed or reordered, so the contents were not compared.

Research link: 1.4 is used by ExtractionOfGaussianFlagsPartIV 4.11(b) on the OpenAI collection's route to the finiteness of Tate–Shafarevich groups (OAI26TSF §13.2.5, 2026, unrefereed). Lattice identities in submodule lattices that detect characteristic 2 and 2-invertibility are Hutchinson–Czédli (1978). This rests on the consumer README and that paper.

## Not verifiable

- OAI26lib `Reef/Two.lean` (`Two.fano`, `Two.dual`), which the consumer names as the library proof, was not opened. `fano_le_of_halving` was not compared with it.
- Hartshorne (cited in untouched text): there is no legal copy, as in the previous review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Scope.** 1.4 (README lines 209–245) cites no source. Hutchinson–Czédli, Algebra Universalis 8 (1978), pp. 274 and 279, state only Wille's characteristic-2 Fano identity. The consumer's case is OAI26lib `Reef/Two.lean` (unrefereed). Decision 1 names that development, not this section's general form.
- **Licence.** `fano_le_of_halving` was not compared with OAI26lib `Reef/Two.lean` (`Two.fano`, `Two.dual`), which the consumer README names as proving the case `Sub V`. The names differ.
