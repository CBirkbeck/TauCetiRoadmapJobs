# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3533 at 24641b7)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 56 lines changed since `0773b4c`. The one finding of the previous review is repaired: 8.4 has its statements (a)–(c) again and 7.1 defines the level algebras, each recomputed and true, with the Hecke algebra of 1.4 still the only interface on which Layers 1–7 are stated. The two small corrections and two format notes of that review are repaired as well. One small correction remains, none blocking; one line records for the human reviewers that their decision on Hecke algebras was applied.

## C01 — "How to read" still says that 8.4 has no statement of its own, and 8.4 (a) is now stated beyond 1.4 (b)

The sentence "8.1 and 8.4 are indexes of 1.1 and of 1.4 and 7.1, with no statement of their own" (line 144; "8.4 is an index" again in the opening of Layer 8, line 2115) was written for the head at which 8.4 was one paragraph. At this head 8.4 (a) is stated for an arbitrary subgroup `K` of a group `G`, where 1.4 (b) assumes a Hecke pair; 8.4 (a) says so itself ("whose arguments for these statements use only that `K` is a subgroup"). The statement is true at that generality: on the finitely supported functions on `G/K`, `π(a)1_K = a ⋆ 1_K`, and `π(a)v = ∑_{gK}(a ⋆ 1_K)(g)π(g)v` is `K`-fixed when `a ⋆ 1_K` is left `K`-invariant; neither step uses commensurability. But an implementer told that 8.4 states nothing of its own would look in 1.4 (b) for a statement that 1.4 (b) makes only for Hecke pairs.

Either sentence would do: in line 144, "8.1 and 8.4 restate, under their letters, results of 1.1 and of 1.4 and 7.1, 8.4 (a) for an arbitrary subgroup by the same arguments"; or a clause in 1.4 (b) saying that the equivalence of its first two conditions and `π(a)v = π(a ⋆ 1_K)v` hold for every subgroup `K`.

## Previous findings

- R01 — repaired: 8.4 states (a)–(c) on `𝔄(G, K)`, each naming 1.4 (a), (b) or 7.1; 7.1 defines the level algebra of `ρ` for `K` and the universal level algebra as their intersection. No new problem beyond C01.
- C01 — repaired: the *Needs* line of 1.4 opens with "AutomorphicFormsOnReductiveGroups §0.6 (Hecke operators on invariants)"; the supplier contract lists §0.6 for "(1.4, 8.4)".
- C02 — repaired: the description's row now reads "1.1, 4.3, 4.4: AdelicAlgebraicGroups (8.2: §2.3, a further section of it); 1.4: AutomorphicFormsOnReductiveGroups".
- N01 — repaired: the docstring of `FramedSpace.landherr` says "The last identity is a consequence of `x′ = a⁻¹xg`, and holds for every `γ ∈ GL_n(E)`".
- N02 — repaired: 7.1 reads "maps the forms of level `K` to forms right invariant under `gKg⁻¹` (5.1)".

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 7.1, universal level algebra equals `𝔄(G, K)` of 1.4 (b) for a Hecke pair | definition against the first condition of 1.4 (b); `S₃`, `K = ⟨(12)⟩` | intersection over all `ρ` is "`π(a)W^K ⊂ W^K` for every `π`"; `a = (123)`: `(123)K = {(123), (13)}`, translate by `(12)` contains `(23)`: not in `𝔄` | same algebra | none |
| 8.4 (a), `a ∈ 𝔄(G, K)` iff `a ⋆ 1_K` left `K`-invariant, any subgroup | `S₃`, `K = ⟨(12)⟩`, `a = (123) + (132)`; `G = Sym(ℕ)`, `K = Stab(0)` (no Hecke pair), `a = g`, `g(0) = 1` | cosets `{(123),(13)} ⊔ {(132),(23)} = G ∖ K`, invariant, `a ∈ 𝔄`; `π(g)δ_0 = δ_1` not `K`-fixed, `1_{gK}` not invariant: both sides false | true, both directions | C01 |
| 8.4 (a), elements acting by `0` | `a = (12) − 1` | `a ⋆ 1_K = 1_K − 1_K = 0`; `π(a)v = π(12)v − v = 0` on `W^K`; conversely `π(a)1_K = a ⋆ 1_K` | true | none |
| 8.4 (b), surjective unital homomorphism with kernel `𝔍_K` | `a = b ∈ G`, `a′ ∈ 𝔄`, `h′ = a′ ⋆ 1_K` | `(ba′) ⋆ 1_K = h′(b⁻¹·)`; `(1_{bK} ∗ h′)(y) = ∑_{zK} 1_{bK}(z)h′(z⁻¹y) = h′(b⁻¹y)`; `1 ⋆ 1_K = 1_K`; `𝔍_K ⊂ 𝔄` since `0` is invariant | true | none |
| 8.4 (b), convolution operator, `vol(K) = 1` | `f = 1_{bK}`, `v ∈ W^K` | `∫ 1_{bK}(g)π(g)v dg = vol(K)·π(b)v = π(b)v` | true | none |
| 8.4 (c), operators of the level algebra of `𝒜(V, e)` | `φ = a ⋆ 1_K`, `π(a)` preserving `𝒜(V, e, K)` | `π(a)F = π(φ)F`; `e_K∘π(φ) = π(φ^♭)` and `e_K = 1` on the image, so `π(a) = π(φ^♭)`; 7.7, 7.10 and 7.12, 7.13 name the algebras as (c) says | true | none |
| 7.1, right translation by `g` | `F` right `K`-invariant, `k′ ∈ gKg⁻¹` | `(R_gF)(xk′) = F(xg·g⁻¹k′g) = F(xg)` | invariant under `gKg⁻¹` | none |
| `FramedSpace.landherr`, sentence added to the docstring | `x′ = a⁻¹xg`, `γ ∈ GL_n(E)` | `g(x′⁻¹γx′)g⁻¹ = g·g⁻¹x⁻¹a·γ·a⁻¹xg·g⁻¹ = x⁻¹(aγa⁻¹)x` | true without `γ*J′γ = J′` | none |

The rows for the statements the change does not touch stand as in the previous review, of `0773b4c`.

- Changed passages read in full: the *Needs* line of 1.4, the two bullets of 7.1, all of 8.4, the supplier-contract line, the docstring of `FramedSpace.landherr`; with them 1.4 (a), (b) and its proof route, and the closing remarks of 7.7, 7.10, 7.12, 7.13 that 8.4 (c) names.
- Record against the merge base `c5393aa`: 8.4 has the title, the letters (a)–(c) and the *Needs* line of `main`; 7.1 has the definition of the two level algebras and the remark on the name in SmoothRepresentationsOfLocalGroups; the proof route of 8.4 on `main` stands in the proof route of 1.4. 8 layers, no section number changed.
- Cross-roadmap citations resolved on `main` (2): AutomorphicFormsOnReductiveGroups §0.6 "Hecke operators on invariants" (the operator `a ↦ ∑_i ρ(b_i)a` of a double coset and its composition law); SmoothRepresentationsOfLocalGroups §SR.1.2 "Level algebras and the double-coset ring". Both are earlier in the merge order.
- Seeded sample: of its targets only 1.4 and 7.1 have changed lines, and those lines carry no locator into a published source. The README flags no locator as unverified.
- Pull request's text: the paragraph "Hecke algebras" ("8.4 keeps its statements (a)–(c) on these algebras, each naming the section of 1.4 or 7.1 that proves it"), the list of what does not change ("8.1 (a), (b), 8.4 (a)–(c)") and the supplier table agree with this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 96). The change is one sentence of a docstring; one `import Mathlib`, one Tau Ceti module, no `set_option`, no sorried data.
- Automatic checks: all pass. Dependency check: `depcheck: 45 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside `TauCetiRoadmap/ShortGRH/`.
- Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, GaloisRepresentationsOfUnitaryEigenforms (scopes as in the previous review; the change adds no object). The Hecke ring of a pair: Mathlib and Tau Ceti; its action on invariants: AutomorphicFormsOnReductiveGroups §0.6; the convolution algebra: SmoothRepresentationsOfLocalGroups §SR.1.2; the presentation `𝔄/𝔍_K`: this roadmap. Nothing has two owners.

Source independence: changed passages only. 5 passages compared (the bullet of 7.1 on level algebras, 8.4 (a), (b), (c), the sentence of the docstring) with 0 published sources, whose texts are not held, and with AutomorphicFormsOnReductiveGroups §0.6, SmoothRepresentationsOfLocalGroups §SR.1.2 and this roadmap's 8.4 on `main`: nothing shared beyond formulas and standard names. Largest share of locators: `[ShortProof]`, as before. Arrangement not compared: no layer is added, removed or reordered.

Research link: 1.4 is the Hecke ring of a pair (Shimura 1971, ch. 3); 3.3 (a), stated in Lean, is Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969) for locally standard spaces; 4.3 and 4.4 rest on reduction theory of adele groups (Borel 1963) and Weil's convergence criterion (Weil 1965). Rests on the README's Origin lines.

## Not verifiable

- "Shimura (1971), ch. 3" in the Origin of 1.4: no legal copy of the book is held; untouched by this change.
- The other published locators of the seeded sample stand in text the change does not touch and were not read.
- The `[ShortProof]` declarations of 7.1 (`New.levelAlgebra`, `New.levelAction`, `New.universalLevelAlgebra`) are not in the pinned libraries and were not opened.

## Source issues

- none

## For the human reviewers

- The decision on Hecke algebras was applied: 7.1 and 8.4 again name the level algebras, as subalgebras of representatives in `ℂ[G]` with `𝔄(G, K)/𝔍_K ≅ ℋ(G, K; ℂ)`; every statement of Layers 1–7 stays on `ℋ(G_f, K)` (README 7.1, 8.4).
