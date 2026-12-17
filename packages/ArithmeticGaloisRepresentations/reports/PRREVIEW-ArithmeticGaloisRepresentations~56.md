# Review of ArithmeticGaloisRepresentations (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `3102341`. The new §1.19 sentence identifying the decomposition map of a finite discrete group with that of RepresentationTheory/ModularCharactersAndBlocks §2.4 was recomputed on four groups and read against that section on `main`, and each item of the rewritten *Needs:* line of §5.13a's function-field target was set against the clause that uses it; nothing false was found and no layer or item of `main` is lost. Accepted with two small corrections (the cited roadmap is downstream of this one and the sentence does not say so; the new *Needs:* line omits §1.2), no format notes, and nothing left for a human to decide. The previous review had no findings; its two small corrections are raised again, the head being the one it read.

## C01 — The new §1.19 sentence cites ModularCharactersAndBlocks §2.4 without saying that it is downstream of this roadmap

The sentence at line 1173 reads as a supplier citation, but ModularCharactersAndBlocks comes after this roadmap: its §2.4 needs ArithmeticGaloisDuality §R02.4.4 (in its *Needs:* line and its supplier contracts), and ArithmeticGaloisDuality consumes §§2.1 and 2.2 here. An implementer who took the comparison as a target of §1.19 would have to import a roadmap that imports this one.

The comparison itself is right: ModularCharactersAndBlocks admits every `p`-modular system, so `(E, O_E, k_E)` qualifies for every finite `E/ℚ_ℓ`, splitting or not, and its §1.2 proves the same independence of the lattice. The paragraph just above already writes "the downstream ArtinRepresentations §1.6"; the same word would do here: "… is the decomposition map of the downstream RepresentationTheory/ModularCharactersAndBlocks §2.4 …".

## C02 — The rewritten *Needs:* line of §5.13a's function-field target omits §1.2

The target asks that the predicate be preserved by direct sums, tensor products and duals. These operations on continuous representations are defined in §1.2 (*Operations*), and none of the four items of the new line (line 3850) provides them: the number-field target leaves stability under them to PadicHodgeTheory §3.8, and §2.8, §5.13 and ReductiveGroups Layer 1 treat other objects. Would "*Needs:* §§1.2, 2.8 and 5.13; the number-field target above; ReductiveGroups Layer 1" serve?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.19: for finite discrete `Γ`, `d` is ModularCharactersAndBlocks §2.4's map | `C₂`, `ℓ = 2`, `E = ℚ₂` | here: `sgn(g) = −1 ≡ 1 mod 2`, so `d[sgn] = d[1] = [1]`; there: reduction of the lattice `ℤ₂`, the same class | agree | none |
| same | `S₃`, `ℓ = 3`, `E = ℚ₃` | standard lattice: Brauer character `(2, 0)` on `1` and a transposition `= (1,1) + (1,−1)`, factors `1`, `sgn` on both sides | agree | none |
| same | `C₃`, `ℓ = 2`, `E = ℚ₂`, not splitting | simples of dimensions 1, 2 reduce to `𝔽₂`, `𝔽₄` (`X² + X + 1` irreducible over `𝔽₂`); `D = I₂` on both sides | agree; §2.4 admits non-splitting systems | none |
| same | `Γ = 1`; `V = 0` | `R_E(1) = ℤ` by dimension, `d = id` both sides; zero lattice gives `0` | agree | none |
| same, carriers | finite discrete `Γ` as a profinite group | every linear action on a finite-dimensional `V` is continuous, so the basis of `R_E(Γ)` is that of `modRepK0 E Γ` | holds | C01 (direction only) |
| §5.13a function-field, faithful clause | `G = 𝔾_m`, Kummer character of `T ↦ T^a`, `a ∣ q − 1`, on `ℙ¹` | `r` standard: ramified exactly at `0, ∞`; `r` trivial: unramified everywhere while `ρ` is not | faithfulness needed, and stated | none |
| §5.13a function-field, restriction clause | `K'/K_C` unramified at `x` | `I_w = I_x` for `w ∣ x`; §2.8's reflection along an unramified extension applies at all but finitely many `x` | holds; §2.8 is used | none |
| §5.13a function-field, *Needs:* line | each clause against its provider | `E`, topology of `G(E)` → number-field target; `G_{K_C,U}` → §5.13; group-valued predicates → §2.8; `r`, closed immersion → ReductiveGroups Layer 1; `⊕`, `⊗`, dual → §1.2, absent | one omission | C02 |
| §5.13a number-field target (cited by the changed line), KW (I) §5.1, p. 7 | preprint text | source: unramified outside a finite set, potentially semistable above `ℓ`; README: the same "last form" | verified | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.19, finite-group sentence (line 1173) | RepresentationTheory/ModularCharactersAndBlocks §2.4 (main) | yes | yes: `d : modRepK0 K G → modRepK0 k G` by reduction of stable lattices, for every `p`-modular system; lattice independence in its §1.2 | that roadmap needs ArithmeticGaloisDuality, a consumer of this one (C01) |
| §5.13a, function-field target (line 3850) | ReductiveGroups Layer 1 (main) | yes | yes: representations as comodules, the embedding theorem, faithful representations as closed immersions | already a supplier of the number-field target |
| §5.13a, number-field target (cited by the changed *Needs:* line; untouched) | PadicPeriodRings §§7.2–7.3 (main) | yes | yes: §7.3 defines the de Rham and semistable predicates by bijectivity of the comparison map for any `ℚ_p`-space with linear `G_K`-action, with no coefficient-field choice, and proves crystalline ⇒ semistable ⇒ de Rham; §7.2 classifies the `G_K`-stable lines of `B_dR` as `a·t^i` | the Checks use exactly these: `t` a unit of `B_cris`, and the stable-line form for `⟨χ_ℓ⟩^s` |
| §5.13a, number-field target (cited by the changed *Needs:* line; untouched) | NoncommutativeAndEquivariantIwasawa §F.6.3 (main) | yes | yes: `deRham_iff_potentiallySemistable` for every finite-dimensional continuous representation over every `p`-adic field, `p = 2` and all Hodge–Tate weights included | covers each completion `K_v`, `v ∣ ℓ`, of a number field |

- Source locators read against the text: 2 (Khare–Wintenberger (I) §5.1, khare-wintenberger-2009-i lines 254–258; Deligne 1973, 1.1, p. 507, deligne-1973-constantes lines 135–145). The rest of the seeded sample lies in untouched, unaffected text.
- Cross-roadmap sections opened on `main`: ModularCharactersAndBlocks Conventions, §§1.2, 2.4; ArithmeticGaloisDuality's citations of this roadmap; ReductiveGroups Layer 1; PadicPeriodRings §§7.2–7.3; NoncommutativeAndEquivariantIwasawa §F.6.3; PadicHodgeTheory §3.8 at this head (its citation of §5.13a agrees with the text here). In-folder sections opened: §§1.2, 1.19, 2.8, 5.13, 5.13a.
- Record: the merge base has 7 layers and this head keeps all with the same titles; no heading, item or Lean declaration removed; `Suggested.lean` unchanged.
- Pull request text: the row "§1.19 decomposition map for a finite group; the *Needs* line of §5.13a" describes the change exactly; nothing to correct for this folder.
- Other open pull requests changing this roadmap: two, both merging cleanly with this head.
- Dependency check: `depcheck: 39 roadmaps, 140 edges, 0 problem(s)`.
- Automatic checks: all passed; the bare `import Mathlib` is not raised.
- Elaboration of `Suggested.lean` with `lake env lean`: 20 `sorry` warnings and no other message. Downstream-use check not run (a review of the change; no headline statement changed).

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties and RepresentationTheory/ModularCharactersAndBlocks; the finite-group decomposition map is owned by ModularCharactersAndBlocks §2.4, which §1.19 compares with and does not restate; nothing else shared.

Source independence: changed passages only; 2 passages compared with 2 sources (the §1.19 sentence with Deligne 1973, 1.1; the §5.13a target and its *Needs:* line with Khare–Wintenberger (I), §5.1), none shared; largest share Clozel–Harris–Taylor 2008 as in the previous full count; contents not compared (the change adds, removes or reorders no layer).

Research link: the roadmap builds the language of Serre's modularity conjecture (Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021); §5.13a's predicate is Khare–Wintenberger (I) §5.1's geometric representations. Rests on the README's summary and on KW (I) §5.1, read.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973), from its page heads. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
