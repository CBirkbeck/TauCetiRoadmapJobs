# Review of EquivariantGlNLinkHomology (pull request #7156 at cd2ae56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `84200f8`. The one added clause, in the opening of Layer 7, says that GeometricTopology §6.6 owns the axioms of a slice-torus invariant, their consequences and the Milnor conjecture they imply. Section 6.6 at this head states exactly those, in the normalization (`ν ≤ 2g_s`, `ν(T(p, q)) = (p − 1)(q − 1)`) that Layer 7 already uses (§7.2 gives the right-handed trefoil the value `2`). No other passage is affected, and the dependency check, the automatic checks and the elaboration are clean. Accepted with no findings, no small corrections and one format note; nothing is left for a human to decide. The open GlNLinkHomologyFunctoriality roadmap also proves the Milnor deduction, in its own §9.3. Since GeometricTopology is on main, that roadmap is the one that should change to cite §6.6. This folder needs no change for it.

## N01 — The ownership section does not name GeometricTopology, although the new clause of Layer 7 gives it the slice-torus axioms

The "Owned elsewhere" list in Scope and ownership (bullets from line 948) gives the concordance statements about the Layer 7 invariants to downstream roadmaps, but it does not say that GeometricTopology §6.6 owns the axioms and the Milnor deduction. So the new ownership claim appears only in the opening of Layer 7 (lines 863–868). A reader of the ownership list would find it there if one clause were added to the bullet at line 957, for example: "the axioms of slice-torus invariants and the Milnor conjecture they imply are GeometricTopology §6.6's".

## Previous findings

The previous review had no findings, no small corrections and no format notes. There is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Added clause: §6.6 holds "the axioms of a slice-torus invariant" | `T(2, 3)`, `T(1, q)`, `2τ` | (torus) `(2−1)(3−1) = 2 = 2g(T(2,3))`; `T(1,q)` is the unknot, value `0`; `2τ(T(2,3)) = 2 ≤ 2g_s = 2` | §6.6 states (slice) and (torus) in this normalization | none |
| Added clause: "the Milnor conjecture they imply" (§6.6 theorem, for `ν ≤ 2g_s` with `ν(T(p,q)) ≥ (p−1)(q−1)`) | `T(2, 5)`, `T(3, 4)`, `T(1, q)` | `T(2,5)`: `4 ≤ ν ≤ 2g_s ≤ 2g = 4`, so `g_s = 2`; `T(3,4)`: `6`, so `g_s = 3`; `T(1,q)`: `0 = 0` | `g_s = (p−1)(q−1)/2` in each case | none |
| Same theorem, negative control `ν = −σ` (the Check in §6.6) | `T(3, 7)`, `T(3, 4)` | `T(3,7)`: 10 of the 12 exponents `i/3 + j/7` lie in `(1/2, 3/2)`, `−σ = 8 < 12`; `T(3,4)`: all 6 inside, `−σ = 6` | hypothesis fails at `(3,7)` and holds at `(3,4)`, as §6.6 says | none |
| Added clause: "their consequences" (positive braids, crossing change, slice-Bennequin) | `σ₁³`, `σ₁σ₁σ₁⁻¹`, `σ₁⁻³`, `10₁₃₉` | `1+3−2 = 2`; crossing change `2 − 0 = 2 ∈ [0, 2]`; `σ₁⁻³`: bound `−4 ≤ −2`; `10₁₃₉`: `1+10−3 = 8 = 2·4` | all agree | none |
| Layer 7 normalization against §6.6 (§7.2: `s̃_{P,α}` is `0` on the unknot and `2` on the right-handed trefoil) | right-handed trefoil, unknot | §7.2: `2`, `0`; §6.6 torus values `(2−1)(3−1) = 2` and `0` for `T(1,q)`; Lewark–Lobb's value `−½·2 = −1` | same normalization, so the pointer is coherent | none |
| §7.1 `j_r` (sampled target in the changed layer) | unknot at `N = 2, 3`; right-handed trefoil at `N = 2` | unknot `(−1, 1)`, `(−2, 0, 2)`, mirror lists equal; trefoil `(1, 3)`; GlNLinkHomologyFunctoriality §9.3 with `s_2 = 2` gives `(1, 3)` | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 7 opening (added clause) | GeometricTopology §6.6 | yes, at this head ("Slice-torus invariants and the Milnor conjecture"), added by this pull request to a roadmap on main | yes: the definition with (slice) and (torus), the conditional Milnor theorem, and Livingston's and Lewark's consequences | an ownership pointer, not a *Needs:* item; GeometricTopology cites nothing of this roadmap, so there is no cycle |
| Layer 7 opening (untouched clause of the changed sentence) | GlNLinkHomologyFunctoriality | yes, at its open head: Layer 9, §§9.2–9.5 | yes: the slice-genus bounds of `j_r`, `s_N`, `s_2 = s`, and the slice-torus properties of `s̃`, `s^(m)` and `ℷ_N` | a downstream consumer, not a supplier |

- Change set: one clause added to the opening paragraph of Layer 7 (README lines 863–868). No heading, layer, item, Check or Lean declaration was removed or renumbered. `Suggested.lean` is unchanged. The only files changed outside the folder belong to CombinatorialHeegaardFloer and GeometricTopology, which are this pull request's own folders.
- Affected passages read: the Summary (lines 54–60, Lobb's `s_N` as "a further proof of the Milnor conjecture"), the "Owned elsewhere" bullet (line 957) and Downstream consumers. None of them contradicts the clause: `s_N` reaches the conjecture by applying §6.6.
- Library and suppliers: GeometricTopology §6.6 at this head was read in full, including the Tau Ceti carriers its *Needs:* names (`TauCeti.torusKnot`, `TauCeti.sliceGenus`, `TauCeti.cobordismDistance`). This folder uses none of them.
- Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: all passed. One note about a bare `import Mathlib` is not a remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. The signature listing shows 8 declarations with no lost section binder, unchanged since the merge base.
- Open pull requests: the SoergelBimodules pull request changes this README only in the Lewark triply graded bullet of the excluded theories (line 970). It merges cleanly with this one and does not touch Layer 7.
- Pull request text: the description's sentence about this folder ("EquivariantGlNLinkHomology's Layer 7 points there for the axioms") agrees with the head. The clause also points there for the consequences and the Milnor conjecture. The description adds or drops no supplier of this roadmap and removes no section or declaration.

Overlap check: read GlNLinkHomologyFunctoriality (open; Layer 9, Scope and ownership) and EquivariantKhovanovHomology (open; §7.5 and Scope and ownership); Foams as in the previous reviews. Nothing this roadmap owns is shared. GlNLinkHomologyFunctoriality defines slice-torus invariants in its Layer 9 opening and proves the Milnor deduction in its §9.3 (`sliceGenus_torusKnot_of_isSliceTorusBound`). That is the object this change gives to GeometricTopology §6.6. Its owner is GeometricTopology, which is on main, and citing §6.6 is a revision of the open roadmap, not of this folder.

Source independence: changed passages only; 1 passage compared (the added clause). It cites no source and follows no source's wording; the only terms it shares with the literature are "slice-torus invariant" and "Milnor conjecture". The largest share of locators, as recorded at the merge base, belongs to Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb (2016), about a dozen distinct locators each. No layer was added, removed or reordered, so the comparison of contents stands: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019). These are inputs to the sl(N) slice-genus bounds and to slice-torus invariants (Livingston 2004, Lewark 2014), whose axioms GeometricTopology §6.6 now holds. Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). This rests on the README and its sources.

Scope: mainstream mathematics — headline targets carried by Ehrig–Tubbenhauer–Wedrich, Proc. London Math. Soc. 117 (2018); Rose–Wedrich, Geom. Topol. 20 (2016); Lewark–Lobb, Proc. London Math. Soc. 112 (2016), venues read from the arXiv journal references; no cited author is the pull request's author; the change adds no target or source.

## Not verifiable

- Lewark (arXiv:1310.3100v3), the Definition in §1, and Livingston (Geom. Topol. 8, 2004), Theorem 1, which GeometricTopology §6.6 cites for its normalization. This folder's clause cites neither, and they were not opened this round. The clause is checked against §6.6 as written.
- The seeded sample outside Layer 7 (§§1.1–6.1) lies in untouched text that the change does not affect. It was checked in the review that accepted the roadmap and was not reopened.

## Source issues

- none

## For the human reviewers

- none
