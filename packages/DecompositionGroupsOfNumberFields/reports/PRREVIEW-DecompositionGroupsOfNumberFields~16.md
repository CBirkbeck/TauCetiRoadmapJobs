# Review of DecompositionGroupsOfNumberFields (pull request #6839 at 8062793)
**Verdict:** accepted

**Summary.** Accepted: the 79 changed lines are correct. The new Check of §1.4 (a complex conjugation in `G(ℚ̄/ℚ)`) is a true counterexample where the old one (`H = 1`) was none; the rewritten §2.2 names declarations that exist at the pinned Tau Ceti with the statements it gives them; and the Frobenius-lift criterion of §4.2 is now a citation of LocalAnabelianGeometry §2.2, which states it at this head. No finding. Two small corrections (one carried, one on the pull request's description) and one carried format note; none blocks. The questions for the humans are those of the previous review.

## C01 — In `existsUnique_le_stabilizer` the uniqueness is only among primes over `p` in whose decomposition group `H` has finite index; §3.2 states it among all primes `P` with `H ≤ G_P`

Unchanged at this head. The statement is `∃! P, H ≤ stabilizer P ∧ P over p ∧ finite index`, so its uniqueness half says only that a prime `Q` satisfying all three conjuncts equals `P`. §3.2 says "there is a unique `P ∈ Primes Ω` with `H ≤ G_P(Ω/k)`", and §§3.3 and 4.1 use that form. Nothing false is stated, and the stronger form follows from `stabilizer_inf_stabilizer_eq_bot`, but a reader matching the Lean to §3.2 does not get the sentence of §3.2.

A form that says it: `∃ P, (H ≤ stabilizer P ∧ P over p ∧ finite index) ∧ ∀ Q, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) Q.1 → Q = P`.

## C02 — The description says no other roadmap is edited; at this head the pull request adds the Frobenius-lift criterion to LocalAnabelianGeometry §2.2

Two sentences of the description no longer hold. "No other roadmap is edited." and "until #6684 merges the diff also shows its commits, which change only `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`": the branch now also changes `TauCetiRoadmap/LocalAnabelianGeometry/` (a paragraph **Frobenius lifts** and a Check in §2.2, the declaration `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` in its `Suggested.lean`, lines in its scope and supplier lists) and adds `goals/fingerprint-changes/LocalAnabelianGeometry-505b9344.toml`, which records the change of §2.2 as `strengthened`. A reader of the description does not learn that a roadmap on main gains a target.

Text that would be right, under **Roadmaps touched**: "`LocalAnabelianGeometry` (on main): §2.2 gains the criterion that `σ ∈ G_K` is an arithmetic Frobenius lift if and only if `χ^{(ℓ)}(σ) = q` for every prime `ℓ ≠ p`, with its Lean statement and a fingerprint record (`strengthened`); DecompositionGroupsOfNumberFields §4.2 cites it." and, in the stacking sentence, "which change `TauCetiRoadmap/DecompositionGroupsOfNumberFields/` and `TauCetiRoadmap/LocalAnabelianGeometry/`".

## N01 — The sentence of the Check of §4.2 on NSW uses `ψ`, `W` and `V` without saying what they are

Unchanged: in "its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`" the letters are those of Ishii's note (`V` the wild inertia subgroup of `G_{ℚ_p}`, `W` the free pro-`p` operator group of NSW 7.5.14 mapping onto it). A clause naming `V` and `W` would let the sentence be read without the note.

## Questions for the author

- Saïdi–Tamagawa, Lemma 1.8, was read in arXiv v2. Is the lemma numbered 1.8 in the journal version as well? (The journal text is not readable here.)

## Previous findings

The previous review, of `ae39318`, had no finding. Its two other remarks:

- C01 — not repaired: `∃! P …, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 ∧ P.1.val.under ℚ = Rat.AbsoluteValue.padic p ∧ (H.subgroupOf …).FiniteIndex`; `Suggested.lean` is unchanged; written again as C01.
- N01 — not repaired: "its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`; the official errata record this"; written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4 Check (new): "Infinite" is needed | `Ω = ℚ̄`, `k = ℚ`, `H = ⟨c⟩` of order 2, `P` over any `ℓ` (2 and odd) | `G_P ≅ G_{ℚ_ℓ}` (§0.5); an involution would have a real closed fixed field ⊇ `ℚ_ℓ`; `−1` is a sum of 4 squares in `ℚ_2`, of ≤ 2 in `ℚ_ℓ`, `ℓ` odd; so `H ∩ G_P = 1`, index 2, `H ≰ G_P` | true; the old instance `H = 1 ≤ G_P` refuted nothing | none |
| 2.2 `H²(G_κ, μ_ℓ) ≅ ℤ/ℓ` | `ℓ = p` and `ℓ ≠ p` | `h2MuEquivZMod_mixed`: `[CharZero F]`, `n ≠ 0`, `Nonempty (H²(μ_n) ≃+ ZMod n)`; `h2KummerToUnits_injective`, `_range` need `n` a unit, true in characteristic 0 | covers `ℓ = p`; names and namespaces as written | none |
| 2.2 `dim H¹(G_κ, 𝔽_ℓ) = 1 + δ + [κ:ℚ_p]·[ℓ = p]` | `κ = ℚ_p`: `p` odd, `p = 2`; `ℓ ≠ p` with and without `μ_ℓ` | `eulerCharacteristic_mixed`: `#H¹ = #H⁰·#H²·p^{[F:ℚ_p]·v_p(#A)}`; `A = 𝔽_ℓ`: `ℓ·ℓ^δ·p^{n[ℓ=p]}`; `ℚ_p`, `p` odd: 2; `ℚ_2`: 3; `χ = 1−2+0 = 1−3+1 = −1` | formula and both Checks agree | none |
| 2.2 restriction is multiplication by the degree | unramified `U` of index `ℓ` | `invMap_brRes`: `inv_L(res x) = [L:K]·inv_K(x)`; on `ℓ⁻¹ℤ/ℤ` multiplication by `ℓ` is 0 | agrees with the second Check | none |
| 3.2 step 4, `cd_p H = 2` | `ℓ = p` | `cohomologicalDimensionAt_absoluteGaloisGroup_eq_two [CharZero K] (ℓ)`: every prime, residue characteristic included; ClassFieldTheory §6.1 names it | citation and locator correct | none |
| 4.2 Frobenius lifts via LocalAnabelianGeometry §2.2 | `g ↦ a ∈ Ẑ`; `κ = ℚ_5`, `ℓ = 2` alone | `χ_ℓ(g) = q^a`; `a ↦ (q^a)_ℓ`, `Ẑ → ∏_{ℓ≠p} ℤ_ℓ^×` injective (prime-to-`p` roots of unity generate `κ^ur`), so `q^a = q` for all `ℓ` forces `a = 1`; one `ℓ` fails (closure of `5^ℤ` in `ℤ_2^×` pro-2) | criterion true; `α` preserves `p`, `q`, `χ_ℓ` (§§2.1–2.2), hence the lifts | none |
| Lean `existsUnique_le_stabilizer` | uniqueness clause unfolded | unique among `Q` with all three conjuncts; §3.2: among all `Q` with `H ≤ G_Q` | weaker than README, not false | C01 |

The rows for the untouched statements stand as in the previous review, of `ae39318`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ClassFieldTheory §5.1 | yes, on main (*5.1 Mathematical interface*) | yes: `invMap_brRes`, `h2MuEquivZMod_mixed`, local duality, `eulerCharacteristic_mixed` from `localEulerCharacteristic_eq_localCardNorm` | ClassFieldTheory is not changed by this pull request |
| 3.2 | ClassFieldTheory §6.1 | yes, on main (*6.1 Mathematical interface*) | yes: `cd_ℓ G_K = 2`, by the declaration named | new on the *Needs:* line |
| 3.2 | LocalAnabelianGeometry §2.1 | yes | yes | unchanged |
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes; the Frobenius criterion of §2.2 at this pull request's head | yes: iff for every prime `ℓ ≠ p`, `K` a finite extension of `ℚ_p`; Lean statement present | the paragraph is this pull request's own addition to that roadmap |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, on main | yes | unchanged; `GaloisRep.localEmbeddingMap` is that roadmap's README target, not a library name |
| 4.2 | LocalGaloisGroups Layer 0; LocalFieldsRamification | yes, on main under `Completed/` | yes | unchanged |

- Folder diff since `ae39318`: 79 lines, `README.md` and `metadata.toml` (`core = true`, correct for a number-theory roadmap). No section, layer, target, source or Lean declaration added or removed.
- Library declarations opened at the pin: 9 (`h2MuEquivZMod_mixed` in `NumberTheory/ClassFieldTheory/Brauer/RootsOfUnity.lean`; `eulerCharacteristic_mixed`, `localEulerCharacteristic_eq_localCardNorm` in `…/Local/EulerCharacteristic/Theorem.lean`; `h2KummerToUnits_injective`, `h2KummerToUnits_range` in `FieldTheory/GaloisCohomology/BrauerTorsion.lean`; `invMap_brRes`; `dualityMap2_kummerCoeff_bijective`; `cohomologicalDimensionAt_absoluteGaloisGroup_eq_two`; `IsArithFrobeniusLift.coe_localCyclotomicCharacter`).
- Cross-roadmap citations resolved: the 6 rows above. Source locators: the changed passages cite no external source anew.
- Dependency check: `depcheck: 67 roadmaps, 241 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems); the file is unchanged.
- Outside the pull request's three roadmap folders and its fingerprint record: no change. The branch merges with main without conflict; no README line exceeds 100 characters.
- The pull request's title and description read against this head: C02; nothing else contradicted.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometry (§2.2 and its scope at this head), GaloisCharacterizationOfPadicallyClosedFields, StableSetsOfPrimes, NeukirchUchida; the Frobenius-lift criterion is owned by LocalAnabelianGeometry §2.2 and cited in §4.2 here; GaloisCharacterizationOfPadicallyClosedFields leaves fields with local Galois group to §3.4 here; the trivial centre of `G_k` stays with AnabelianGeometryAndNonabelianChabauty §3.9, as §1.3 says; nothing else shared.

Source independence: changed passages only: 3 passages compared (the Check of §1.4, §2.2, the Frobenius bullet of §4.2), which cite Tau Ceti and two roadmaps and no external source; none shared; largest share NSW, as in the previous review, its text and contents not readable. No layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), used by NeukirchUchida in this pull request and, per the README, by the m-step solvable forms of Saïdi–Tamagawa 2022; rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Filed text

Filed text: none found.

## Not verifiable

- NSW 12.1.10 (the statement of §1.4, whose Check changed) and every other NSW locator: no legal copy could be read.
- Hoshi–Nishio 2022, Lemma 2.4; Saïdi–Tamagawa 2022, journal version; Jarden–Ritter 1979; Uchida 1977; the repository `adamtopaz/NeukirchUchida`: as in the previous reviews, not read.

## Source issues

- **Error** in NSW at VII §5, pp. 422–423: the source says a certain homomorphism of a free operator group induces automorphisms giving a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that it induces no such automorphisms, so the construction fails; affects a stated result; corrected in print at the authors' errata, entry "p. 422–423 (noticed by S. Ishii)".

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- `Suggested.lean` of NeukirchUchida, in the same pull request, imports this folder's `Suggested` module for `IsSolvablyClosed`; whether a roadmap's Lean file may be imported by another is a project decision.
- The Check of §4.2 reports that a construction in NSW VII §5, pp. 422–423, does not work, citing [Ishii 2026], a two-page unrefereed note on its author's page, and the book's errata on A. Schmidt's page (read in the previous review; the entry confirms it). No target rests on it.
