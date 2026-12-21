# Review of DecompositionGroupsOfNumberFields (pull request #6684 at 653ac2e)
**Verdict:** accepted

**Summary.** Accepted: the 79 changed lines introduce no blocking defect. The revised finite-subgroup counterexample, local cohomology derivation and supplier citations agree with the mathematics and pinned declarations checked. There are no small corrections and one carried-over format note. The earlier source-access and provenance limitations remain for human review.

## N01 — The Check of §4.2 leaves its source-specific notation unexplained

In `TauCetiRoadmap/DecompositionGroupsOfNumberFields/README.md`, lines 611–612, “its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`” requires the reader to consult Ishii's notation (§Notation and Theorem 1.3, pp. 1–2). The sentence could instead say “the automorphism constructed on the free operator group does not descend to the asserted local Galois quotient.”

## Previous findings

- C01 — not repaired: §4.2, line 609, retains Hoshi–Nishio Lemma 2.4. Its text remains settled as uncertified; this is a verification limitation below, not evidence of an incorrect locator or a requested correction.
- N01 — not repaired: §4.2, lines 611–612, still uses `ψ`, `W` and `V` without explanation; retained as N01.

There were no previous P1 or P2 findings.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.4 finite-subgroup Check | `Ω = ℚ̄`, `H = ⟨c⟩ ≅ C₂`; finite prime | `H ∩ G_P = 1`; index `2`; `c ∉ G_P`, hence containment is false | finite index does not suffice without infinitude | replaces the ineffective trivial-subgroup example |
| §1.4 nonreal local field argument | `ℚ₂`, `ℚ₃`; Hensel square roots | `2²+1²+1²+(√−7)² = −1`; `1²+(√−2)² = −1`; real closed fields admit neither | dyadic and odd examples support the contradiction | none |
| §2.2 Kummer invariant | `κ = ℚ₂`, `ℓ = 2,3` | `Br(κ)[2]={0,1/2}`, `Br(κ)[3]={0,1/3,2/3}`; normalized images are `ℤ/2`, `ℤ/3` | coefficient twist retained, including `ℓ=p` | none |
| §2.2 restriction | unramified extensions of degrees `3,2`, `ℓ=3` | `1/3 ↦ 0,2/3`; on `ℤ/3`, `1 ↦ 0,2` | degree multiplier agrees | none |
| §2.2 constant-coefficient duality | `κ=ℚ₃,ℚ₂`, `ℓ=p` | `dim H²=δ=0,1`; `#μ₃(ℚ₃)=1`, `#μ₂(ℚ₂)=2` | distinguishes constant coefficients from `μ_ℓ` | none |
| §2.2 dimension, Euler characteristic and cardinality | `(κ,ℓ)=(ℚ₃,3),(ℚ₂,2),(ℚ₅,3),(ℚ₅,2)` | `dim H¹=2,3,1,2`; `χ=−1,−1,0,0`; both cardinality formulas give `9,8,3,4` | all four cases agree | none |
| §3.2 cohomological-dimension input | `G_{ℚ₂}`, `G_{ℚ₃}`, cohomological prime `2` | `cd₂=2` in both cases; `H²(−,μ₂)≅ℤ/2≠0`, and higher `2`-primary cohomology vanishes | ClassFieldTheory §6.1 applies | explicit supplier section added |
| §4.2 Frobenius criterion | `κ=ℚ₅`; Frobenius, its square, identity; `ℓ=3` | unramified exponents `1,2,0`; characters `5,25,1`; only exponent `1` has the prescribed value | arithmetic normalization agrees | cites LocalAnabelianGeometry §2.2 |
| §4.2 preservation under isomorphism | `χ'_ℓ ∘ α=χ_ℓ`, `q'=q`; `q=5` | `χ'_ℓ(αg)=χ_ℓ(g)=5=q'`; applying `α⁻¹` gives the converse | Frobenius sets correspond in both directions | none |
| cited supplier's finite-character warning | `κ=ℚ₅`; unramified exponent `1+e₃`, with `e₃` supported at `3` | `χ₂=5`, but exponent modulo `3` is `2≠1`; action on `μ₃₁` is `ζ↦ζ²⁵≠ζ⁵` | one character is insufficient | none |

Untouched statement rows stand as in the previous review, of `e814744`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ClassFieldTheory §5.1 | yes, main, README lines 661–718 | yes | normalized Kummer invariant, duality and finite-module Euler characteristic |
| 3.2 | ClassFieldTheory §6.1 | yes, main, README lines 762–795 | yes | `cd_ℓ G_K=2` in characteristic zero |
| 3.2 | LocalAnabelianGeometry §2.1 | yes, main and this head | yes | recovery of `p` and local degree from abelianization |
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, this pull request, README lines 383–485 | yes | numerical invariants, cyclotomic characters, inertia; Frobenius criterion at lines 427–441 |
| 4.2 | ArithmeticGaloisRepresentations §2.1 | yes, main, README lines 1463–1473 | yes | local embedding onto the decomposition group carries Frobenius lifts |
| 4.2 | LocalGaloisGroups Layer 0 | yes, main, Completed/LocalGaloisGroups/README.md lines 233–255 | yes | local cyclotomic character |
| 4.2 | Completed/LocalFieldsRamification | yes, main, README lines 263–267, 577 | yes | arithmetic Frobenius lifts and inertia |

- Changed mathematical passages checked: §§1.4, 2.2, 3.2 and 4.2, their supplier-contract repetitions and provenance pointer; the seeded sample meets the change in §1.4. No new external source locator; NSW 12.1.10 remains unread. Ishii2026 Theorem 1.3, p. 2, was reopened for N01.
- Pinned library inputs opened: 10 cited declarations in 8 files, including `TauCeti/FieldTheory/GaloisCohomology/BrauerTorsion.lean:254`, `TauCeti/NumberTheory/ClassFieldTheory/Brauer/RootsOfUnity.lean:149`, `Brauer/Invariant.lean:269`, `Local/Duality/FiniteModule.lean:253`, `Local/EulerCharacteristic/Theorem.lean:47` and `:100`, `Local/CohomologicalDimension/AbsoluteGaloisGroup.lean:104` (the last four relative to `TauCeti/NumberTheory/ClassFieldTheory/`); Frobenius inputs in `TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean:396` and `Cyclotomic.lean:61`.
- Supplier citations resolved: 7 rows above; the absent-library-name lead `GaloisRep.localEmbeddingMap` is explicitly a README target at its cited owner, not a claimed implementation.
- Independent targeted build, elaboration of `Suggested.lean` and the scratch copy with all 10 `#check @name` commands succeeded; only the eight admitted-theorem warnings occurred, and no required binder was lost. Lean declarations and headline coverage are unchanged.
- Dependency output: `depcheck: 68 roadmaps, 248 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Worker automatic checks at this head: all passed, including the targeted build and supplier-gap check. The standalone rerun had only the two scope-related failures set aside below. The PR description names the supplier change and matches this head; no changes outside the two declared folders and the fingerprint record. `core = true` is appropriate.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups and LocalAnabelianGeometryPartII on main, and NeukirchUchida (#6839), StableSetsOfPrimes (#7247), GaloisCharacterizationOfPadicallyClosedFields (#7662) and TwoStepNilpotentGaloisGroups (#7666) at their open heads. LocalAnabelianGeometry owns the Frobenius criterion and unfiltered local invariants; ClassFieldTheory owns the shared local cohomology inputs. NeukirchUchida consumes the global decomposition-group results; the other scopes add no competing owner of the changed targets. The other open pull request changing this folder, #6839, merges cleanly with this head.

Source independence: changed passages only: 6 explanatory passages compared with 2 supplier READMEs and 8 pinned library files; shared formulas and standard terminology, no copied expository passage identified. Largest external-source share remains NSW, 16 of 32 locators as recorded previously; its text and contents remain unavailable. No layer was added, removed or reordered, so the earlier arrangement assessment stands.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), the input of the global theorem (the open roadmap NeukirchUchida) and of its m-step solvable form (Saïdi–Tamagawa 2022, read as arXiv v2); rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- NSW 12.1.10 and VII §5, pp. 422–423: no legally readable book text supplied; the prior limitation remains, including comparison of wording with the book.
- Hoshi–Nishio 2022, Lemma 2.4: settled as uncertified; no legal full text was read and no new request is made.
- Saïdi–Tamagawa's journal version, Jarden–Ritter 1979, Uchida 1977 and `adamtopaz/NeukirchUchida`: prior verification limitations retained; none supplies a changed mathematical claim.

Automatic checks set aside as false positives: the standalone restriction on changes outside the reviewed folder treats the LocalAnabelianGeometry revision as unauthorized. That restriction prevents unrelated edits, but LocalAnabelianGeometry is explicitly part of this pull request and has its own review. The worker’s scoped checks had no failures.

## Source issues

- **Error** in NSW at VII §5, pp. 422–423: the source says a free-operator-group automorphism descends and yields a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that the proposed automorphism fails to preserve the relation kernel, so this construction does not descend; affects the proof; corrected in print at the authors' errata, entry “p. 422–423”. Retained from the previous review; Ishii2026 Theorem 1.3, p. 2, confirms the reported obstruction, but the book itself was not read.

## For the human reviewers

- Provenance in `TauCetiRoadmap/DecompositionGroupsOfNumberFields/README.md`, lines 765–779, attributes agreement to use `adamtopaz/NeukirchUchida` and an Apache-2.0 licence. The repository was not read and its Lean statements were not compared.
- NSW supplies the largest share of external locators, 16 of 32. Its text and contents were unavailable, so comparison of wording and arrangement with it remains incomplete.
- Ishii2026 is an unrefereed note on its author's page, cited in the Check of §4.2; the previously read official errata confirm its point. LocalAnabelianGeometry on main now also records the correction.
