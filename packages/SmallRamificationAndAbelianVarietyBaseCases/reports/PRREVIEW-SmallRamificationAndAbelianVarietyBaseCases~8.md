# Review of SmallRamificationAndAbelianVarietyBaseCases (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `e4921d5`. Accepted, with no finding: the one added sentence, which says that ArithmeticGaloisRepresentations §1.7 defines the same notion of absolute irreducibility in Burnside's form together with its equivalence with irreducibility over the algebraic closure, is true of that section on `main`. The span criterion and this roadmap's matrix definition were recomputed on three two-dimensional examples and agree on each. Nothing blocks. There is one small correction (two sentences of the description that do not match the head) and three format notes, two of them carried over from the previous review and lying in untouched text. One licence question from earlier reviews is still open for a human.

## C01 — Two sentences of the description do not match the head

A reader who follows the description to check the change looks in the wrong place for this folder's edit and gets the wrong size for the whole diff. The B2 row puts the edit in “`SmallRamificationAndAbelianVarietyBaseCases` (§1 irreducibility paragraph)”, but this README's §1.x are the Layer 1 sections on discriminant bounds. The edited paragraph is in “Further Mathlib and Tau Ceti contracts” under “Exact supplier contracts” (README lines 214–219). The description also asks a human to read “the diff (64 insertions, 40 deletions)”, while the diff of this head against the merge base has 18 files, 60 insertions and 37 deletions. Suggested wording: “(the irreducibility paragraph of ‘Further Mathlib and Tau Ceti contracts’)” and “(60 insertions, 37 deletions)”.

## N01 — The added name `ContinuousRep.IsAbsolutelyIrreducible` (line 218) is in code font, but nothing declares it

Neither the pinned Mathlib and Tau Ceti nor ArithmeticGaloisRepresentations/Suggested.lean declares it, and that roadmap writes it in italics as a proposed name (its README line 627). A reader who searches for it after reading “defines” finds nothing. Italics, as the owner uses, or “a predicate it proposes, ContinuousRep.IsAbsolutelyIrreducible” would make the status clear.

## N02 — Untouched text: README lines 169, 2135, 2648 write `RankTwoOrdinaryEndpoints` in code font, but nothing declares it

This is carried over from the previous review. LocalGaloisDeformationRings on `main` has §0.3 under that title and no identifier with this name. Writing the title in prose would avoid suggesting that a declaration exists.

## N03 — Untouched text: three wording slips

“by §5.0d and §5.0d” (§5.11, line 2559) repeats one reference. “ClassicalArithmeticCompletion ClassicalArithmeticCompletion §5.1” (Dependencies of Layer 4, lines 1832–1833) repeats the name. The *Needs:* line of the quaternionic Jacobian target runs into the last Check bullet of §5.0c (line 2000). All three are carried over from the previous review.

## Previous findings

The previous review had no finding. Its two format notes are in text that this change does not touch, and neither is repaired: `RankTwoOrdinaryEndpoints` still appears at lines 169, 2135 and 2648 (N02 above), and the three slips still stand at lines 2559, 1832–1833 and 2000 (N03 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Added sentence: ArithmeticGaloisRepresentations §1.7 defines “the same notion” | `A = (0,1;1,1)` over `𝔽₂` (order 3) | Span criterion: `A² = A + I`, so the span of `{I, A, A²}` has dimension 2, less than 4. Matrix definition: `X²+X+1` splits over `𝔽₄`, giving a stable line | Both say not absolutely irreducible |
| Same | `GL₂(𝔽₂) ≅ S₃` (the `X₀(11)[2]` Check) | Span: `I`, the swap and the two transvections give `E₁₂`, `E₂₁`, `E₂₂`, `E₁₁`, dimension 4. Over `𝔽̄₂` the transvections have the distinct eigenlines `⟨e₁⟩` and `⟨e₂⟩`, so there is no stable line | Both say absolutely irreducible |
| Same | Trivial rank-two representation; rotation `J` of `ℤ/4` on `ℚ²` | Trivial: span `{I}` has dimension 1, and every line is stable. `J`: span `{I, J}` has dimension 2, and over `ℚ̄` the eigenlines of `±i` are stable | Both say not absolutely irreducible, on both sides |
| “in Burnside's form” | ArithmeticGaloisRepresentations README on `main`, line 627 | “the `k`-span of `ρ(Γ)` is `End_k(V)`”, for `V ≠ 0` | Agrees. The `V ≠ 0` clause has no effect here: `Fin 2 → F̄` is nonzero and `IsSimpleOrder` needs `⊥ ≠ ⊤` |
| “with its equivalence with irreducibility over the algebraic closure” | Same section, lines 628–630 | “equivalently `V ⊗_k k̄` is irreducible”, and the API includes the comparison with `k̄ ⊗ V`. For `V = F²` the `F̄`-span of the matrices has the same dimension as their `F`-span | Agrees |
| Affected sentence: extend the matrices to `AlgebraicClosure F`, then apply `Representation.IsIrreducible` | Suggested.lean lines 107–113 | `GeneralLinearGroup.map (algebraMap F (AlgebraicClosure F))`, then `toLin`, then `Units.coeHom`, then `IsIrreducible` | Agrees with the prose |
| Affected: §2.0 (line 842), “ArithmeticGaloisRepresentations §§1.1–1.7 … own these general interfaces” | Added sentence | Both name §1.7 as the general owner, and this roadmap keeps the `GL₂` specialisation | Consistent |
| Headline `tate_no_levelOne_char_two` | `F = 𝔽₂`, `ρ` trivial; `ρ` = `X₀(11)[2]` | Trivial: unramified everywhere and not absolutely irreducible, so the conclusion holds. `S₃`: absolutely irreducible but ramified at 11, so the hypothesis fails | No conflict |
| Headline `serre_no_levelOne_char_three` | `F = 𝔽₃`, `ρ` trivial | `det ρ(c) = 1 ≠ −1`, so `ρ` is not odd and not absolutely irreducible. `¬ IsLevelOneResidual 3 ρ` holds | No conflict |
| Lead: AlgebraicModularFormsAndSerreWeights R15.4 (line 168), reported as not found | That roadmap on `main`, line 1670 | “R15.1–R15.5 for Layers 1–5”, so R15.4 is Layer 4, “The local Serre weight” | The citation resolves |

- Source locators checked against the text: none. The change adds and alters no locator, the README marks no locator as unverified, and none of the 15 sampled targets lies in changed or affected text.
- Library declarations opened at the pin: Mathlib `Representation.IsIrreducible` (`Mathlib/RepresentationTheory/Irreducible.lean:29`), `Matrix.GeneralLinearGroup.toLin` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:121`) and `Matrix.GeneralLinearGroup.map` (same file, line 188). No `IsAbsolutelyIrreducible` exists in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 3. ArithmeticGaloisRepresentations §1.7 is on `main` (heading at line 588, definition at lines 627–633) and is the same at the merge base. AlgebraicModularFormsAndSerreWeights R15.4 is resolved in the table. The predicate keeps the same short name in this roadmap and in IntegralHeckeAndGaloisDeterminants, in different namespaces, so the fully qualified names do not clash.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The added sentence is a cross-reference to a roadmap on `main`, not a *Needs:* edge.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings (lines 61, 72, 98, 143, 148, 153, 188, 209, 233, 236, 239, 242, 245) and nothing else. The file is unchanged.
- Signatures: the three predicates reported as losing `[Finite F]` and `[DiscreteTopology F]` (`IsUnramifiedAt`, `IsOdd`, `IsLevelOneResidual`) have bodies that do not need them. The three theorems that use the predicates keep both binders in their elaborated types.
- Scope of the change: the folder holds `README.md`, `Suggested.lean` and `metadata.toml`, and only `README.md` changes (3 insertions, 1 deletion). The other changed files are all in folders this pull request owns. No heading, layer, item or Lean declaration is removed or renumbered.
- Pull request text: the title and description checked against the head. Two sentences are wrong (C01). The rest of the B2 row is true here: it says the paragraph now names the predicate of ArithmeticGaloisRepresentations §1.7, and that no predicate is removed and no bridge is added.

Overlap check: read ArithmeticGaloisRepresentations (§1.7 and its scope), SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems and ClassicalSerreModularity (on `main`), and AbelianSurfacesModularity (open). The only object the change touches is absolute irreducibility. ArithmeticGaloisRepresentations §1.7 owns the general predicate. This roadmap's `IsAbsolutelyIrreducible` is the `GL₂`-matrix specialisation its headline statements need, and §2.0 already defers the general interfaces to §1.7. The other roadmaps use the notion and do not hand it to or from this roadmap. Nothing else is shared with the changed text, and no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. One passage, the added sentence, was compared; it cites no external source, only ArithmeticGaloisRepresentations §1.7, with which it shares the three-word standard phrase “in Burnside's form”. The source with the largest share of locators is schoof, about 33 of roughly 170 locators. No layer is added, removed or reordered, so the arrangement was not compared again: independent.

Research link: Layers 2–5 prove the base cases of Tate (1994), Serre, Fontaine (1985) and Schoof (2005), and Snowden's weight-two realisation (2009). Khare–Wintenberger (2009) and Dieulefait–Pacetti rest their proofs of Serre's modularity conjecture on these. This line rests on README §§2.5, 5.12 and 6.1 and on the previous review's reading of dieulefait-pacetti.

## Not verifiable

- None in the changed or affected text. The sampled targets lie outside it and were not reread this round.

## Source issues

- none

## For the human reviewers

- Licence, still open from the previous reviews and not affected by this change: schoof was read from the author's page, a copy carrying the publisher's download stamp, and Fontaine's paper from the author-hosted publisher scan that the README links. Whether these hosts are legal author copies is for a human to confirm.
