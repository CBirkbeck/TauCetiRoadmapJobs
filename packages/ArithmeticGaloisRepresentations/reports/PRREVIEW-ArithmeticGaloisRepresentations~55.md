# Review of ArithmeticGaloisRepresentations (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `3102341`. The new §1.19 sentence identifying the decomposition map of a finite discrete group with that of RepresentationTheory/ModularCharactersAndBlocks §2.4 was recomputed on four groups and against that section on `main`, and each item of the rewritten *Needs:* line of §5.13a's function-field target was set against the clause that uses it; nothing false was found and no layer or item of `main` is lost. Accepted with two small corrections (the cited roadmap is downstream of this one and the sentence does not say so; the new *Needs:* line still omits §1.2), no format notes, and nothing left for a human to decide.

## C01 — The new §1.19 sentence cites ModularCharactersAndBlocks §2.4 without saying that it is downstream of this roadmap

The sentence at line 1173 reads as a supplier citation, but ModularCharactersAndBlocks comes after this roadmap. Its §2.4 needs ArithmeticGaloisDuality's surjectivity of the decomposition map (in its *Needs:* line and its supplier contracts), and ArithmeticGaloisDuality consumes §§2.1, 2.2, 5.13 and 7.6 here (it is in this README's list of downstream consumers). So an implementer who took the comparison as a target of §1.19 would have to import a roadmap that imports this one.

The comparison itself is right. ModularCharactersAndBlocks admits every `p`-modular system, so `(E, O_E, k_E)` qualifies for every finite `E/ℚ_ℓ`, splitting or not, and `R_E(Γ)` is that roadmap's `modRepK0 E Γ` through `[T] ↦ [T]` (Deligne 1973, 1.1, p. 507). The paragraph just above already writes "the downstream ArtinRepresentations §1.6", and the same word would do here: "… is the decomposition map of the downstream RepresentationTheory/ModularCharactersAndBlocks §2.4 …".

## C02 — The rewritten *Needs:* line of §5.13a's function-field target still omits §1.2

The target asks that the predicate be preserved by direct sums, tensor products and duals. These operations on continuous representations are defined in §1.2 (*Operations*), and none of the four items of the new line (line 3850) provides them: the number-field target leaves stability under these operations to PadicHodgeTheory §3.8, and §2.8, §5.13 and ReductiveGroups Layer 1 treat other objects. Would "*Needs:* §§1.2, 2.8 and 5.13; the number-field target above; ReductiveGroups Layer 1" serve?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.19: for finite discrete `Γ`, `d` is ModularCharactersAndBlocks §2.4's map | `C₂`, `ℓ = 2`, `E = ℚ₂` | here: `sgn` on `ℤ₂` is `−1 ≡ 1`, so `d[sgn] = d[1] = [1]`; there: its Check gives `D = [[1],[1]]` | agree | none |
| same | `S₃`, `ℓ = 3`, `E = ℚ₃` | here: standard lattice reduces with factors `1`, `sgn`; there: `(2,0) = (1,1) + (1,−1)` on `1` and a transposition, row `(1,1)` | agree | none |
| same | `C₃`, `ℓ = 2`, `E = ℚ₂`, not splitting | simples of dimensions 1, 2 reduce to `𝔽₂` and `𝔽₄` (`X² + X + 1` irreducible over `𝔽₂`); both give `D = I₂` | agree; the generalities match | none |
| same | `Γ = 1`; `V = 0` | `R_E(1) = ℤ` by dimension, `d = id` on both sides; the zero lattice gives `0` on both | agree | none |
| same, carriers | finite discrete `Γ` as a profinite group | every linear action on finite-dimensional `V` is jointly continuous, so `R_E(Γ)` has the basis of `modRepK0 E Γ` | holds | C01 (direction only) |
| §5.13a function-field, faithful clause | `G = 𝔾_m`, `ρ` the Kummer character of `T ↦ T^a`, `a ∣ q − 1`, on `ℙ¹` | `r` standard: `ker(r∘ρ) = ker ρ`, ramified exactly at `0, ∞`; `r` trivial: `r∘ρ` unramified everywhere | faithfulness needed, and stated | none |
| §5.13a function-field, restriction clause | `K'/K_C` unramified at `x` | `I_w ⊆ G_{K'}` for each `w ∣ x`; §2.8's reflection along an unramified extension applies | holds; §2.8 is used | none |
| §5.13a function-field, *Needs:* line | each clause against its provider | `E`, `G(E)` topology → number-field target; `G_{K_C,U}` → §5.13; predicates → §2.8; `r`, closed immersion → ReductiveGroups Layer 1; `⊕`, `⊗`, dual → §1.2, absent | one omission | C02 |
| §5.13a function-field Check (same target) | `K_C = 𝔽_q(t)`, `Frob_q ↦ u ∈ ℤ_ℓ^×` | constant extension: ramification set empty, so geometric for every `u`, transcendental included | holds | none |
| §5.13a number-field target, KW (I) §5.1, p. 7 | preprint text | source: unramified outside a finite set, potentially semistable above `ℓ`; README: the same "last form"; §5.1 on printed p. 7 | verified | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.19, finite-group sentence (line 1173) | RepresentationTheory/ModularCharactersAndBlocks §2.4 (main) | yes | yes: `d : modRepK0 K G → modRepK0 k G` by reducing stable lattices, for every `p`-modular system | that roadmap consumes ArithmeticGaloisDuality, a consumer of this one (C01) |
| §5.13a, function-field target (line 3850) | ReductiveGroups Layer 1 (main) | yes | yes: rational representations as comodules, faithful iff closed immersion, embedding into `GLₙ` | already a supplier (contracts; Layer 5 Dependencies) |
| §5.13a, number-field target (*Needs:* line 3832, untouched; cited by the changed line 3850 as "the number-field target above") | PadicPeriodRings §§7.2–7.3 (main) | yes | yes: §7.3 defines the de Rham predicate by bijectivity of `α_dR,V` for any `ℚ_p`-space with linear `G_K`-action, with no coefficient-field or finiteness hypothesis; §7.2 classifies stable period lines `b = a·t^i` | base `K` complete discretely valued, mixed characteristic, perfect residue field, so it covers every `K_v`, `v ∣ ℓ`; the Checks' `ℚ_ℓ(n)` and `⟨χ_ℓ⟩^s` arguments use exactly these |
| §5.13a, number-field target (*Needs:* line 3832, untouched; cited by the changed line 3850 as "the number-field target above") | NoncommutativeAndEquivariantIwasawa §F.6.3 (main) | yes | yes: `deRham_iff_potentiallySemistable` for every finite-dimensional continuous representation over a finite coefficient field `L/ℚ_p`, every `p`-adic field `K`, `p = 2` and all Hodge–Tate weights included | for `E = ℚ̄_ℓ` the use needs descent to a finite `L`, given by §1.5 (in the same *Needs:* line) and PadicPeriodRings §7.3's scalar extension |

- Source locators read against the text: 2 (Khare–Wintenberger (I) §5.1, p. 7, preprint pagination as the References entry says, khare-wintenberger-2009-i lines 254–258; Deligne 1973, 1.1, p. 507, deligne-1973-constantes lines 137–145). The rest of the seeded sample falls in untouched, unaffected text.
- Cross-roadmap sections opened on `main`: ModularCharactersAndBlocks Conventions, §§1.1, 1.2, 2.4 and its supplier contracts; ArithmeticGaloisDuality's decomposition-map item and its supplier list; ReductiveGroups Layers 0–1; PadicHodgeTheory §3.8 at this head.
- Record: the merge base has 7 layers and this head keeps all, with the same titles; no heading, item or Lean declaration removed; `Suggested.lean` unchanged.
- Other open pull requests changing this roadmap: #6712 carries a README and `Suggested.lean` identical to this head's; #5417 merges cleanly.
- Dependency check: `depcheck: 41 roadmaps, 153 edges, 0 problem(s)`.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised.
- Elaboration of `Suggested.lean` with `lake env lean`: 20 `sorry` warnings and no other message.
- Downstream-use check: not run (a review of the change; no headline statement changed).

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties and RepresentationTheory/ModularCharactersAndBlocks; none states a decomposition map of continuous representations of a profinite group or a function-field geometricity predicate (`IsGeometricOfCurve` occurs only here); the finite-group decomposition map is owned by ModularCharactersAndBlocks §2.4, which §1.19 compares with and does not restate.

Source independence: changed passages only; 2 passages compared with 2 sources (the §1.19 sentence with Deligne 1973, 1.1; the §5.13a *Needs:* line and its target with Khare–Wintenberger (I), §5.1), none shared; largest share Clozel–Harris–Taylor 2008, about 25 of some 300 source mentions; contents not compared (the change adds, removes or reorders no layer).

Research link: the roadmap builds the language of Serre's modularity conjecture (Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021); §5.13a's predicate is Khare–Wintenberger (I) §5.1's geometric representations. Rests on the README's summary and on KW (I) §5.1, read.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973); venues read from the bibliographies of Boxer–Calegari–Gee–Pilloni 2021 and other cited papers, and from Deligne's title page. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
