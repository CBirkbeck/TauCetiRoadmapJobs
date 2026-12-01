# Review of SmallRamificationAndAbelianVarietyBaseCases (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `e4921d5`. Accepted, with no finding: the one added sentence, that ArithmeticGaloisRepresentations §1.7 defines the same notion of absolute irreducibility in Burnside's form with its equivalence with irreducibility over the algebraic closure, was read against that section on `main` and is true of it, and the span criterion and this roadmap's matrix definition were recomputed on four two-dimensional examples and agree on each. This folder is unchanged since the previous review; the new commit touches another folder only. There is one small correction (sentences of the description that the head does not bear out) and three format notes, two of them in untouched text. One licence question from earlier reviews remains for a human.

## C01 — Three statements of the description do not match the head

A reader who checks the change from the description looks in the wrong place for this folder's edit and expects a different diff. (a) The B2 row places the edit in “`SmallRamificationAndAbelianVarietyBaseCases` (§1 irreducibility paragraph)”; in this README §1.x are the discriminant-bound sections of Layer 1, and the edited paragraph is in “Further Mathlib and Tau Ceti contracts” under “Exact supplier contracts” (README lines 214–219). (b) The description asks a human to read “the diff (77 insertions, 52 deletions)”; the diff of this head against the merge base is 18 files, 64 insertions, 40 deletions. (c) It says “It changes one `Suggested.lean`, that of `LinearFormsInLogarithms`”; the diff of this head contains 18 `README.md` files and no `.lean` file, and `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean` line 289 still declares `NumberField.one_le_norm_embedding_mul_house_pow` (this last point concerns another folder and is recorded here only because the sentence describes the whole pull request).

Suggested wording: “(the irreducibility paragraph of ‘Further Mathlib and Tau Ceti contracts’)”, “(64 insertions, 40 deletions)”, and either the E1 sentences brought in line with the head or the Lean change restored.

## N01 — The added name `ContinuousRep.IsAbsolutelyIrreducible` (README line 218) is in code font, but nothing declares it

Neither the pinned Mathlib and Tau Ceti nor `TauCetiRoadmap/ArithmeticGaloisRepresentations/Suggested.lean` declares it; that roadmap writes it in italics as a proposed name (its README line 627). A reader who searches for it after reading “defines” finds nothing. Italics, as the owner uses, or “a predicate it proposes, ContinuousRep.IsAbsolutelyIrreducible”, would make the status clear.

## N02 — Untouched text: README lines 169, 2135, 2648 write `RankTwoOrdinaryEndpoints` in code font, but nothing declares it

LocalGaloisDeformationRings on `main` has §0.3 under that title and no identifier of that name. Writing the title in prose would avoid suggesting a declaration.

## N03 — Untouched text: three wording slips

“by §5.0d and §5.0d” (§5.11, line 2559) repeats one reference; “ClassicalArithmeticCompletion ClassicalArithmeticCompletion §5.1” (Dependencies of Layer 4) repeats the name; the *Needs:* line of the quaternionic Jacobian target runs into the last Check bullet of §5.0c (line 2000).

## Previous findings

The previous review had no finding. Its small correction on the description is not repaired: the B2 row still reads “§1 irreducibility paragraph”, and the diff size was edited but again does not match the head (C01). Its format notes stand unchanged (N01–N03): this folder's files are identical to the head it read.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Added sentence: ArithmeticGaloisRepresentations §1.7 defines “the same notion” | `A = (0,1;1,1)` over `𝔽₂`, cyclic of order 3 | Span: `A² = (1,1;1,0) = A + I`, so span `{I, A, A²}` has dimension 2 < 4. Matrix definition: characteristic polynomial `X²+X+1` splits over `𝔽₄`, a stable line exists | Both: not absolutely irreducible |
| Same | `GL₂(𝔽₂) ≅ S₃` (non-abelian) | Span: `I + (1,1;0,1) = E₁₂`, `I + (1,0;1,1) = E₂₁`, `A + E₁₂ + E₂₁ = E₂₂`, `I + E₂₂ = E₁₁`: dimension 4. Over `𝔽̄₂` the two transvections fix only `⟨e₁⟩`, `⟨e₂⟩` respectively: no stable line | Both: absolutely irreducible |
| Same | Trivial rank-two representation | Span `{I}` has dimension 1; every line is stable | Both: not absolutely irreducible |
| Same | Rotation `J` of `ℤ/4` on `ℚ²` (irreducible, not absolutely) | Span `{I, J}`, `J² = −I`: dimension 2 < 4. Over `ℚ̄` the eigenlines for `±i` are stable; over `ℚ` none is | Both: not absolutely irreducible; separates the notion from plain irreducibility |
| “in Burnside's form” | ArithmeticGaloisRepresentations README on `main`, lines 627–628 | Defined for `V ≠ 0`: the `k`-span of `ρ(Γ)` is `End_k(V)` | Agrees; `V ≠ 0` is automatic for `Fin 2 → F̄` |
| “with its equivalence with irreducibility over the algebraic closure” | Same section, lines 628–631 | States the equivalence with `V ⊗_k k̄` irreducible and lists the comparison with `k̄ ⊗ V` in its API | Agrees |
| Affected sentence: extend matrices to the algebraic closure, then apply `Representation.IsIrreducible` | `Suggested.lean` lines 107–113 | `GeneralLinearGroup.map (algebraMap F (AlgebraicClosure F))`, then `toLin`, then `Units.coeHom`, then `IsIrreducible` | Prose and Lean agree |
| Affected: §2.0 (line 843), ArithmeticGaloisRepresentations §§1.1–1.7 “own these general interfaces” | Added sentence | Both name §1.7 as the general owner; this roadmap keeps the `GL₂` specialisation | Consistent |
| Headline `tate_no_levelOne_char_two` | `F = 𝔽₂`: `ρ` trivial; `ρ` with image `S₃` from `X₀(11)[2]` | Trivial: unramified everywhere, span dimension 1, conclusion holds. `S₃`: absolutely irreducible but ramified at 11, hypothesis fails | No conflict |
| Headline `serre_no_levelOne_char_three` | `F = 𝔽₃`, `ρ` trivial | `det ρ(c) = 1 ≠ −1 = 2`; not odd, not absolutely irreducible; `¬ IsLevelOneResidual 3 ρ` holds | No conflict |
| Lead: AlgebraicModularFormsAndSerreWeights R15.4 (README line 168) reported as found nowhere | That roadmap on `main`, line 1670 | “R15.1–R15.5 for Layers 1–5”: R15.4 is Layer 4 | Citation resolves |

- Source locators checked against the text: none. The change adds or alters no locator, the README flags none as unverified, and none of the 15 sampled targets lies in changed or affected text.
- Library declarations opened at the pin: Mathlib `Representation.IsIrreducible` (`Mathlib/RepresentationTheory/Irreducible.lean:29`), `Matrix.GeneralLinearGroup.toLin` and `.map` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:121`, `:188`). `IsAbsolutelyIrreducible` occurs nowhere in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 2. ArithmeticGaloisRepresentations §1.7 (heading at line 588, definition at 627–633 on `main`; that folder is identical at the merge base and on `main`), and R15.4 as in the table.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings (lines 61, 72, 98, 143, 148, 153, 188, 209, 233, 236, 239, 242, 245) and nothing else. The file is unchanged by the pull request.
- Signatures: the three declarations reported as losing `[Finite F]` and `[DiscreteTopology F]` are the predicates `IsUnramifiedAt`, `IsOdd`, `IsLevelOneResidual`, whose bodies need neither; the three theorems using them carry `[CharP F p]` and `ρ : ResidualRep F` with both binders in scope and in their types. Nothing changed.
- Record: no heading, layer, item or Lean declaration removed, retitled or renumbered; the folder's only changed file is `README.md` (3 insertions, 1 deletion). All other changed files lie in folders that are this pull request's own.
- Pull request text: title and description read against the head; three statements do not match (C01). The rest of the B2 row holds here: the paragraph names the predicate of §1.7, no predicate is removed, no bridge is added.

Overlap check: read ArithmeticGaloisRepresentations (§1.7 and its scope), SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, ClassicalSerreModularity (on `main`) and AbelianSurfacesModularity (open). The only object the change touches is absolute irreducibility: ArithmeticGaloisRepresentations §1.7 owns the general predicate; this roadmap's `IsAbsolutelyIrreducible` is the `GL₂`-matrix specialisation its headlines need, and §2.0 already defers the general interfaces to §1.7. Nothing else shared with the changed text; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage (the added sentence) compared with 1 text, ArithmeticGaloisRepresentations §1.7, sharing only the standard three-word phrase “in Burnside's form”; it cites no external source. Largest share of locators: schoof, about 33 of roughly 170 (count carried from the previous review; no locator changed). No layer added, removed or reordered, so the arrangement was not compared again: independent.

Research link: Layers 2–5 prove the base cases of Tate (1994), Serre, Fontaine (1985) and Schoof (2005) and Snowden's weight-two realisation (2009), on which Khare–Wintenberger (2009) and Dieulefait–Pacetti rest their proofs of Serre's modularity conjecture; rests on README §§2.5, 5.12 and 6.1.

## Not verifiable

- None in the changed or affected text. The sampled targets lie outside it and were not reread.

## Source issues

- none

## For the human reviewers

- Licence, open from earlier reviews and unaffected by this change: schoof was read from the author's page in a copy bearing the publisher's download stamp, and Fontaine's paper from the scan the README links. Whether these hosts are legal copies is for a human.
