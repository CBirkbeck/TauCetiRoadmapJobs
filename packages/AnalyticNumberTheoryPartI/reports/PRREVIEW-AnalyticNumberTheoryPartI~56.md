# Review of AnalyticNumberTheoryPartI (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `3102341`. The head is the one the previous review read, so its one small correction and one format note (both on untouched text) stand as they were; it had no findings to repair. I recomputed the corrected conductor clause of §2.7 and its route sentence on four quadratic extensions, against ClassFieldTheory §§11.3 and 13.1 as this pull request leaves them, and read the eight sections and the roadmaps that cite §2.7. The new wording is true where the old "conductor `D_(E/F)`" was false (for `ℚ(i)/ℚ`). No findings: accepted, with one small correction and one format note, neither blocking, and nothing left for a human to decide.

## C01 — Untouched text: two places still write `f_η=D_(E/F)` for what §2.7 now calls the finite part of the conductor

§2.7 now says that the conductor of `η` has finite part `D_(E/F)` and an infinite part. The ClassFieldTheory supplier contract (README line 3493, "for quadratic `E/F`, `f_η=D_(E/F)`") and the *Needs:* line of §2.31 (line 1801, "the quadratic conductor `f_η=D_(E/F)`") still equate the conductor with `D_(E/F)`. A reader who takes `f_η` there for the conductor of ClassFieldTheory §13.1, the `abelianConductor`, which carries the real places, gets a false equation: for `ℚ(i)/ℚ` that conductor is `(4)·∞` while `D=(4)`. Writing "the finite part `f_η` of the conductor of `η` is `D_(E/F)`" in both places would match §2.7 and §2.22, which already says "finite conductor `𝔣_η`". This is for a separate pull request; a repair of this review leaves it alone.

## N01 — Untouched text: the ClassFieldTheory supplier contract (line 3493) does not name §11.3, which §§2.7, 2.17a and 2.22 cite for `η_{E/F}`

## Verified sound

Previous review (same head): no findings; C01 and N01 above are its remarks, on text this pull request does not touch, and are carried unchanged.

| statement | instances | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.7 conductor clause | `F=ℚ`, `E=ℚ(i)` | `D=(4)`; `Cl_(4)(ℚ)=(ℤ/4)ˣ/{±1}=1`, so no nontrivial character without `∞`; `χ₋₄(−1)=−1`; conductor `(4)·∞` | new wording true; old "conductor `D_(E/F)`" false | none |
| §2.7 conductor clause | `F=ℚ`, `E=ℚ(√5)` | `D=(5)`, both places stay real; `(ℤ/5)ˣ/{±1}≅ℤ/2`, `χ₅(2)=−1`, `χ₅(−1)=+1`; no infinite part | true | none |
| §2.7 conductor clause, mixed signature | `F=ℚ(√2)`, `E=F(⁴√2)` | `√2↦+1.414`: `E_v=ℝ×ℝ`, `η_v=1`; `√2↦−1.414`: `E_v=ℂ`, `η_v=sign` | exactly one real place in the conductor, as "that become complex" says | none |
| §2.7 conductor clause, CM | `E/F` CM | every real place complexifies; ClassFieldTheory §11.3 item 5: `η_w` the sign at every real `w` | agrees | none |
| §2.7 factorization (identity unchanged) | `ℚ(√5)/ℚ`: `p=5, 11, 2` | `ζ_E`: `1−T`, `(1−T)²`, `1−T²`; `ζ·L`: `(1−T)·1`, `(1−T)(1−T)` (`4²≡5 mod 11`), `(1−T)(1+T)` | agree | none |
| §2.7 route: "finite conductor `D_(E/F)`" from ClassFieldTheory Layer 13 | `Gal={1,η}`, `ℚ(i)/ℚ` | §13.1 product half: `v_2(relDiscr)=0+2`; the `η`-term is the 2-exponent of `abelianConductor ℚ ℚ(i)`; `v_2(4)=2` | finite part `=D_(E/F)` | none |
| §2.22a (cites §2.7; uses the infinite part) | `ℚ(i)/ℚ` | `g=1`: one `Γ_ℝ(s+1)`; `Q=D_F·N(𝔣_η)=1·4=4=|D_E|/|D_F|` | consistent with the new clause | none |
| Contract line `f_η=D_(E/F)`, `D_F N(f_η)=D_E/D_F` (C01) | `ℚ(i)/ℚ` | finite part `(4)=D`; `1·4=4/1`; §13.1 conductor `(4)·∞≠(4)` | true as finite part only | C01 |
| ExplicitNumberFields §0.4 (consumer of §2.7) | `K=ℚ(i)` | consumer: conductor `4·∞`, infinite part every real place of `K⁺`; §2.7 for CM: every real place | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | ClassFieldTheory §11.3 | yes, at this head and on `main` | yes: `η_{E/F}` as Galois and idele class character, a finite-order `HeckeCharacter F` with local components `η_v` (item 2); item 4 gives finite part `(D)` and the real place iff `D<0` over `ℚ` | its closing paragraph describes §2.7 in the same words as the new clause |
| §2.7 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap`, `globalArtinMap_ideal` for the Artin–Hecke reading | unchanged |
| §2.7 | ClassFieldTheory §13.1 | yes | yes: `count_relDiscr_eq_finsum_abelianConductor_exponent` (finite parts multiply to the discriminant), `abelianConductor_eq_lcm` (real places) | the "finite conductor" of the route |
| §2.7 | GlobalNumberFields Layer 9 | yes (Completed) | yes: `HeckeCharacter`, conductor a modulus with finite and infinite part | unchanged |
| §2.7 | §2.18a | own section | ramified induction formula, one-dimensional comparison | unchanged |

- Source locators: the changed lines add or alter none. The seeded sample (§§0.18, 0.31, 1.6, 2.1c, 2.10, 2.12, 2.18, 2.19, 2.33, 2.36, 2.41, 3.7, 3.8, 3.13, 3.32) has no target among the changed or affected passages (§2.7 and the sections citing it: §§2.16, 2.17, 2.22, 2.22a, 2.30, 2.31, 2.39, 2.48), so none was due.
- Record: 4 layers at the merge base, none removed or retitled; no heading and no Lean declaration added or removed; §2.7 keeps its id and subject.
- Cross-roadmap citations resolved: ClassFieldTheory §§11.1, 11.3, 13.1 at this head (the pull request's own change to §11.3 rewords its sentence on §2.7 to "finite part the relative discriminant", matching), GlobalNumberFields Layer 9, and the consumers ExplicitNumberFields §0.4, AnalyticNumberTheoryPartII, RieszSumsOverPrimesAndExceptionalZeros, GeometryOfNumbersAndQuadraticArithmetic (they use the factorization, which is unchanged).
- Library: the changed lines name no declaration. The eight Lean names the citation tool could not find are this roadmap's own, declared in `Suggested.lean`, which the pull request does not touch.
- Automatic checks: all passed (one form note, bare `import Mathlib`, needs no remark).
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 63 warnings, all `declaration uses 'sorry'`.
- Dependency check: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the pull request's ten listed folders.
- Pull request text: its row for this roadmap ("AnalyticNumberTheoryPartI | §2.7") is what the head shows. `main` has since changed five other passages of this README; a trial merge of this head with `main` is clean.

Downstream use: not repeated (a review of a change; §2.7's consumers are in the table above).

Overlap check: read ZerosOfLFunctions, SieveMethodsAndPrimePatterns, RieszSumsOverPrimesAndExceptionalZeros (on `main`), AnalyticNumberTheoryPartII and ExplicitNumberFields. The one object the change touches, the conductor of `η_{E/F}`, is owned by ClassFieldTheory (§11.3 the character, §13.1 conductor–discriminant) and consumed here; the others consume §2.7; nothing is shared. The other open pull requests that change this folder drop no id this README cites, and none conflicts in this folder.

Source independence: changed passages only; 2 changed sentences compared with ClassFieldTheory §§11.3 and 13.1 (the only texts they draw on), none shared beyond notation; the change adds no locator, so no source has a share; Neukirch [98], the source §2.7 cites, could not be read; contents not compared (no layer added, removed or reordered).

Research link: §2.7's factorization gives `L(1,η)=κ_E/κ_F` (§2.17a), the quadratic case of the lower bound on `L(1,ρ)` used by Tsimerman (2018) in the proof of André–Oort for `A_g`; rests on the README's §§2.17a, 2.22 and its source `tsimerman2018`.

Scope: mainstream mathematics — a correction a review asked for, adding no section, target or source; §2.7 is the Artin factorization of a quadratic Dedekind zeta function (Neukirch, Algebraic Number Theory, Springer 1999, as the README cites it; venue not re-read, the text being unreadable here).

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1) and the corollary on `ζ_L` (cited by §2.7, locator unchanged by this pull request): no legal copy in the sources cache or among the operator's local texts.

## Source issues

- none

## For the human reviewers

- none
