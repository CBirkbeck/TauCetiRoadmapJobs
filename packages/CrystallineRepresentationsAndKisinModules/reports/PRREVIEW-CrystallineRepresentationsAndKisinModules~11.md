# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 1baa1ad)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 30 lines changed since `9b3fcb6`, all in 7.5: the exact sequence of 7.5 (b) is now one of `ℤ_p`-modules, of `R`-modules only when `R` preserves the lattice, with a proof of the `R`-linearity and a counterexample for `R = ℚ_p`. The new statement, its proof route and the counterexample were recomputed and are correct, and the rank formula agrees with 4.2 (a) on `ℚ_p` and `ℚ_p(1)`. Accepted, with one small correction and one format note carried over from the previous review (untouched text), neither blocking. One point is left for the human reviewers: Fontaine's three papers were not opened.

## C01 — The paragraph "In standard terms" of 4.1 cites PadicHodgeRegulators §1.1 for stability under corestriction, which that section does not state

In 4.1 the paragraph still ends (lines 917–918) "(d) describes the image of `H¹_f(K, T)` modulo `p^m` and its stability under corestriction (PadicHodgeRegulators §1.1)". On main, §1.1 of that roadmap is "The Bloch–Kato local conditions H¹_e, H¹_f, H¹_g"; corestriction is its §1.7, "Twists, restriction and corestriction for the Bloch–Kato maps". Citing "§§1.1, 1.7" there makes the pointer resolve.

## N01 — The row of the notation table for `ι` (line 96) gives the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4; "(Layer 7 only)" in that row would remove the clash.

## Previous findings

The previous review had no finding (R); its small correction and format note are accounted for here.

- C01 (r10) — not repaired: lines 917–918 still cite PadicHodgeRegulators §1.1 for corestriction. C01 above.
- N01 (r10) — not repaired: line 96 unchanged. N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 7.5 (b): the sequence `0 → B¹ → Z_f(T) → H¹_f(K, T) → 0` is one of `ℤ_p`-modules, of `R`-modules when `R` preserves `T` | `R = ℚ_p`, `T = ℤ_p(1)`; `R = ℤ_p`; `R = O_E`, `T` an `O_E`-lattice | `R = ℚ_p`: `pT ≠ T`, so `R` does not preserve `T`; `ℤ_p` and `O_E` preserve `T` (lattice as defined at the head of Layer 7) | `B¹(G_K, ℤ_p(1)) ≅ T/T^{G_K} = ℤ_p`, not divisible, so no `ℚ_p`-structure; the earlier "of `R`-modules" failed here | correct as changed |
| 7.5 route: `r ∈ R` preserves `Z_f(T)`, `H¹_f(K, V)`, `H¹_f(K, T)` | `1 ⊗ c(g) = g(y) − y`, `r` commuting with `G_K`, `rT ⊆ T` | `(1 ⊗ r)(g(y) − y) = g((1 ⊗ r)y) − (1 ⊗ r)y`, and `rc` has values in `T` | `H¹_f(K, V)` is the kernel of the `R`-linear `H¹(K, V) → H¹(K, B_cris ⊗ V)`; `H¹_f(K, T)` its preimage under an `R`-linear map | holds; uses `rT ⊆ T` exactly once |
| 7.5 (b): `rk_{ℤ_p} Z_f(T) = rk_{ℤ_p} T − dim_{ℚ_p} H⁰ + dim_{ℚ_p} H¹_f` | `K = ℚ_p`: `T = ℤ_p`, `T = ℤ_p(1)`; general `K`, `T = ℤ_p(1)` | `1 − 1 + 1 = 1`; `1 − 0 + 1 = 2`; `1 − 0 + [K : ℚ_p]` | 4.2 (a): `1 + 1·0 = 1`; `1 + 1·1 = 2` (jump `−1`); `1 + [K : ℚ_p]·1`; PadicHodgeRegulators §1.5 Check: `dim H¹_f(K, ℚ_p(1)) = [K : ℚ_p]` | agrees |
| 7.5, closing remark: `B¹(G_K, T) ≅ T/T^{G_K} = T` for `T = ℤ_p(1)` | any finite `K/ℚ_p` | `χ` has infinite image on `G_K`, so `T^{G_K} = 0`; `x ↦ (g ↦ gx − x)` has kernel `T^{G_K}` | — | true |
| "by the definition of a lattice, for `R` the ring of integers of `E`" | the definition at the head of Layer 7 | "stable under `R` when `R` is the ring of integers of `E`" | 3.1, "In standard terms": lattices over `ℤ_p` or over the integers of `E` | consistent |

The rows for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Source locators: none in the changed passages (7.5 is the roadmap's own formulation); the seeded sample falls in no changed passage.
- Library declarations opened at the pin: none (no Lean statement touched; `Suggested.lean` unchanged).
- Cross-roadmap citations resolved: 5 (PadicHodgeRegulators §§1.1, 1.5, 1.7 and SelmerIwasawaCohomology §4.9 on main; SelmerBoundsForAnticyclotomicTwists' two citations of §7.5 (a), (b) at this head, neither relying on an `R`-module structure of the sequence).
- Automatic checks: all passed on this head. Direction check output: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; the file has no declaration, so there is no signature to compare with `#check @` and nothing for the one-tactic probe.
- Record: no heading added, removed or renamed since `9b3fcb6`; Layers 1–7 keep their ids and titles.
- Outside the folder: since `9b3fcb6` the pull request changed the READMEs of five other folders of the family, each named as the pull request's own; nothing elsewhere.
- Title and description: no sentence about this roadmap is contradicted by the head; the change (the module structure of the sequence in 7.5 (b)) is below the level the description states (its line on 7.5 concerns (a), unchanged). The copy read is cut inside the list of suppliers.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts, SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory as in the previous review; the change adds no object. Shared objects: Colmez's `A_max`, `B_max` — owner PadicHodgeTheory §0.5, cited by 7.1; Fontaine's `A_cris`, `B_cris`, `D_cris`, `B_dR` — owner PadicPeriodRings §§1.5, 3, 4.1–4.3, cited; `H¹_f` — owner SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §1.1, cited by 7.5; `Z_f(T)` and its comparison with `H¹_f` — owner this roadmap (3.1, 4.1, 7.5).

Source independence: changed passages only. 4 passages compared (the route's sentence on `R`, the sentence defining "preserves", 7.5 (b), the closing remark) with 0 sources: they carry no source locator and are the roadmap's own formulation; none shared with the supplier sections read (PadicHodgeRegulators §§1.1, 1.5). Largest share of the README's attributions: Fontaine's three 1994 papers, 13 of 44 Origin lines, not opened. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` recipe (Astérisque 223, 1994), Colmez's `B_max` (1998; the equivalence is Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). Rests on the README's References and on Caruso's text.

## Not verifiable

- Colmez (1998), Fontaine (1994, three papers), Berger (2004), Liu (2007): not opened; no changed passage cites them.
- The part of the pull request's description after the cut in the copy read.
- The description's sentence on the umbrella's counts and its merge order with another pull request: about tooling outside this folder, not checked.

## Source issues

- none

## For the human reviewers

- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the README's attributions (13 of 44 Origin lines) and were not opened.
