# Review of ProfiniteCohomology (pull request #1813 at 4936ba9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `50e96f1`. The change adds one section, 11.9 (`cd_p G_K ≤ 1` for a field `K` of characteristic `p`), and one clause to the Serre entry of the References; the statement, its three-step route, its three Checks and every library declaration it names were checked at the pins, and the statement was elaborated against them. No finding. There are three small corrections (one of them on untouched text) and one question for the author, none blocking; nothing is left for a human beyond the final approval.

## C01 — The `*Needs:*` line of 11.9 omits three inputs its route uses, and lists one that only a Check uses

An implementer who schedules 11.9 from its `*Needs:*` line (line 3203) is not told of three things steps 1 and 3 rest on. Step 1 reads the stage of the system of 10.1 at an open normal subgroup as `Hⁱ(Gal(L/K), L)`: that is the dictionary of 9.4 (`(Kˢ)^{U_L} = L`, `G_K ⧸ U_L ≅ Gal(L/K)`, every level a finite Galois `L`), which the line does not list. Step 1 also names the normal basis theorem in prose only; it is Mathlib's `IsGalois.normalBasis` (`Mathlib/FieldTheory/Galois/NormalBasis.lean`). Step 3 writes `P = G_{K'}`: `InfiniteGalois.fixingSubgroup_fixedField` gives only the equality of subgroups `(fixedField P).fixingSubgroup = P`, while `H²(P, ℤ/p)` is computed from step 2 through an isomorphism of topological groups `G_{K'} ≃ₜ* P`, which is Tau Ceti's `TauCeti.absoluteGaloisGroupEquivFixingSubgroup` (`TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.lean`). All three exist, so nothing is unowned. In the other direction, §11.6 is used by the first Check only (`cd_p Ẑ = 1`), not by the statement or the route.

The smallest change: add §9.4, Mathlib `IsGalois.normalBasis` and Tau Ceti `TauCeti.absoluteGaloisGroupEquivFixingSubgroup` to the line, and either drop §11.6 from it or leave it and say after the line that it serves the first Check.

## C02 — 11.9 is statable at the pins and has no statement in `Suggested.lean`, whose docstring still says one family of open theorems remains

Layer 11 carries signatures in `Suggested.lean` (the universe comparisons of 11.2, the class module of 11.8), and its module docstring says that "One family of headline theorems remains", every other being proved at the pinned Tau Ceti. With 11.9 the README has a second target the libraries do not prove, and a reader of the Lean file does not learn of it. It is statable as it stands: this elaborates against the pinned Mathlib and Tau Ceti with `sorry` as the only warning,

```lean
theorem cohomologicalDimensionAt_absoluteGaloisGroup_le_one_of_charP (p : ℕ) [Fact p.Prime]
    (K : Type u) [Field K] [CharP K p] :
    TauCeti.cohomologicalDimensionAt.{u} p (Field.absoluteGaloisGroup K) ≤ 1 := by
  sorry
```

(the name is a suggestion). The summary of the README does not list 11.9 among the roadmap's headline theorems, so its absence is not a missing headline. The author would either add the statement under `## Layer 11`, with a sentence in the docstring, or leave the file as it is and change the docstring's sentence so that it does not read as a count of everything open.

## C03 — Untouched text: `README.md`, References, the entry for Serre's *Galois Cohomology*

The entry this change extends still opens "the compact exposition this layer structure follows". A roadmap's layers are its own, and the sentence says otherwise of Layers 0 to 13, whose order is in fact forced by their dependency lines. The pull request did not write that clause; for a separate pull request: "a compact exposition of the same material".

## Questions for the author

- 11.9 cites "II §2.2, Proposition 3 and Corollary 1". Serre's text could not be read here. As I recall that subsection, Proposition 3 is the bound `cd_p(G_K) ≤ 1` and its first corollary concerns the maximal pro-`p` quotient `G_K(p)` (that it is a free pro-`p` group), of which 11.9 states nothing. Is Corollary 1 meant as a locator for the stated bound, or should the citation be Proposition 3 alone (in 11.9, line 3178, and in the References)?

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 11.9 statement, `cd_p G_K ≤ 1` in characteristic `p` | `K = 𝔽_p`; `K` separably closed; `K = 𝔽_p((t))`; characteristic 0 (`ℚ_p`, excluded) | `cd_p Ẑ = 1 ≤ 1`; `cd_p 1 = 0`; `𝔽_p((t))`: `H²(G_K, ℤ/p) = coker ℘ on H¹(Kˢ) = 0`; `ℚ_p`: `cd_p = 2`, so hypothesis needed | true | none |
| 11.9 step 1, `Hⁱ(G_K, Kˢ) = 0`, `i ≥ 1` | `L = K` (trivial group); `L/K` quadratic, `Gal = C₂` | `Hⁱ(1, K) = 0`; `L ≅ K[C₂] = Coind_1^{C₂} K`, `Hⁱ(C₂, L) ≅ Hⁱ(1, K) = 0`; colimit of zeros is `0` | true | C01 (9.4, normal basis) |
| 11.9 step 2, `H²(G_K, ℤ/p) = 0` | `p = 2`, `K = 𝔽₂`: `℘(x) = x² + x` | `X² + X + a` has derivative `1`, separable, so `℘` onto `Kˢ`; kernel `{0,1}`; `H¹(Kˢ) = 0 → H²(ℤ/p) → H²(Kˢ) = 0` | true | none |
| 11.9 step 3, Sylow reduction | `K = 𝔽_p`: `G = Ẑ`, `P = ℤ_p` | `K'` = union of the `𝔽_{p^m}`, `p ∤ m`; `cd_p ℤ_p = 1 = cd_p Ẑ`; criterion at `n = 1` reads `H²(P, 𝔽_p) = 0` | true | C01 (topological iso) |
| 11.9 Check 1 against 11.6 | `K = 𝔽_p` | 11.6: `cd_p Ẑ = 1` (`TauCeti.zHat.cohomologicalDimensionAt_eq_one`); bound `≤ 1` attained | true | none |
| 11.9 Check 2 | `K = Kˢ` | `G_K = 1`, `cd_p 1 = 0` by 11.6's criterion | true | none |
| 11.9 Check 3 | `K = 𝔽_p((t))`, `ℓ ≠ p` | `cd_ℓ G_K = cd_ℓ(𝔽_p) + 1 = 2`; `H²(G_K, μ_ℓ) = Br(K)[ℓ] = ℤ/ℓ ≠ 0` | true; a statement "at every prime" would fail here | none |
| Lean statement of 11.9 (scratch) | `[Fact p.Prime]`, `[CharP K p]`, `K : Type u` | elaborates; `sorry` only warning; no extra instance or hypothesis needed | README generality = Lean | C02 |

- Downstream use: `cd_p G_K ≤ 1` for `K` of characteristic `p`, 4 clauses: prime `p` → `Fact p.Prime`; field of characteristic `p` → Mathlib `CharP K p`; `G_K` → Mathlib `Field.absoluteGaloisGroup` (9.1 comparison, `TauCeti.absoluteGaloisGroupRestrictEquiv`); `cd_p` → `TauCeti.cohomologicalDimensionAt` (11.1).
- Source locators checked against the text: 0 of 1 (Serre, II §2.2, not readable; below).
- Library declarations opened at the pins: 8. `TauCeti.additiveHilbert90` (`FieldTheory/GaloisCohomology/AdditiveHilbert90.lean`, degree one, `ForcedDiscrete (SeparableClosure K)`), `TauCeti.exists_isProPSylow` (`Topology/Algebra/Group/Profinite/Sylow/Existence.lean`), `TauCeti.IsProPSylow.cohomologicalDimensionAt_eq` (`Sylow/CohomologicalDimension.lean`), `TauCeti.IsProP.cohomologicalDimensionAt_le_iff_subsingleton_cohomFp` (`ProP/CohomologicalDimension.lean`: `cd_p G ≤ n ↔ Subsingleton (cohomFp p G (n+1))`), `TauCeti.absoluteGaloisGroupRestrictEquiv`, `TauCeti.absoluteGaloisGroupEquivFixingSubgroup`, Mathlib `InfiniteGalois.fixingSubgroup_fixedField`, `IsGalois.normalBasis`; each `#check`ed.
- Duplication: `TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/CohomologicalDimension.lean` has `cd_p` under algebraic extensions only, no characteristic-`p` bound; no roadmap on main or at an open head states the bound (LocalFieldsRamificationPartII and HigherLocalClassFieldTheoryFoundations at this head cite §11.9; EtaleDualityAndPerverseSheavesPartII uses the fact in a Check).
- Record: no layer or item removed, retitled or renumbered; 11.9 stands after 11.8, before the layer's Examples; the References entry gains a clause at its end.
- Cross-roadmap citations in the changed text: none (the `*Needs:*` line of 11.9 cites this roadmap's own §§9.1, 10.1, 10.3, 10.4, 11.6 and library declarations), so the table of supplier citations has no row. Own sections read: 9.1, 9.4, 10.1, 10.3, 10.4, 11.6.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 50e96f19c6b8 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed, the targeted build included; no change outside the pull request's own folders.
- Pull request text: its paragraph on `ProfiniteCohomology` §11.9 agrees with the head (one new section, no declaration, no supplier added or dropped).
- Overlap check: read ProfiniteProPGroups, LocalGaloisGroups, QuadraticFormInvariants, ArithmeticGaloisDuality, ClassFieldTheory; nothing shared (the Sylow equality `cd_p G = cd_p P` stays ProfiniteProPGroups', used here through the pinned Tau Ceti declaration; `cd_ℓ G_K = 2` for local fields stays ClassFieldTheory's). The other open pull request that changes this roadmap (StableSetsOfPrimes) merges cleanly with this head.

Source independence: changed passages only; 1 passage (11.9) and its route, 1 source (Serre, *Galois Cohomology*), whose text could not be read, so the wording was not compared with it; the route is the standard one and the text is in the README's own vocabulary and declaration names; no layer added, removed or reordered, so the arrangement was not compared.
Research link: Layers 9 to 12 are the Galois cohomology used by local class field theory and duality (Serre 1997; Neukirch–Schmidt–Wingberg 2008), per the README's summary; 11.9 is the input of Serre's section theorem in LocalFieldsRamificationPartII §3.5 and of Bloch–Kato's computation in HigherLocalClassFieldTheoryFoundations §2.2.
Scope: mainstream mathematics — the added statement is Serre, *Galois Cohomology* (Springer, 1997), II §2.2, a refereed monograph; publisher and year as the README's References and the sources manifest record them, the text itself not read; no notion of the contributor's own; one step above pinned Tau Ceti declarations.

## Not verifiable

- Serre, *Galois Cohomology*, II §2.2, Proposition 3 and Corollary 1 (11.9 and the References): the manifest records the book as uncertified and no legal copy was read; the statement was checked by computation and against the pinned libraries instead, and the locator is the subject of the question above.

## Source issues

- none

## For the human reviewers

- **Not tested.** The one source of the changed passage, Serre's *Galois Cohomology* (source id `SerreGC`), could not be read: the wording of 11.9 and its locator were not compared with it.
