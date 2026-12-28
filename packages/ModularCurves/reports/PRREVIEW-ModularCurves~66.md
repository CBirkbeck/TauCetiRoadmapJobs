# Review of ModularCurves (pull request #9831 at e6e2587)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `8c4420f`. I read the rewritten spreading-out paragraph of §0.5, its new Check and its *Needs* line against the pinned Tau Ceti and Mathlib, and the description against the head. The agreement-locus form and the Check are correct. The enlargement form is not: it leaves out that the `S_i` are quasi-compact, a hypothesis the Mathlib lemma it cites carries, and below I give a cofiltered system on which it fails (R01, the one finding). There are three format notes, one of them on untouched text, none blocking. The only open point for a human is the standing one: Katz–Mazur could not be read.

## R01 (P2) — The enlargement form of §0.5 leaves out that the `S_i` are quasi-compact, and is false without it

As written, the enlargement form (README lines 653–656) promises a stage `S_j` over which the two morphisms agree, and in "the situation of the first form" a factorisation of `S_j ⟶ S_i` through the agreement locus. Over a base that is not quasi-compact neither need exist. The text says "For a cofiltered limit `S = lim S_i` with affine transition maps, two morphisms over some `S_i` to a target locally of finite type which agree over `S` agree over some `S_j`". The lemma it cites, Mathlib's `Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType` (`Mathlib/AlgebraicGeometry/AffineTransitionLimit.lean`), has the instance `[∀ i, CompactSpace (D.obj i)]` beside `[IsCofiltered I]`, the affine transition maps and `[LocallyOfFiniteType f]`, where the target `f : X ⟶ B` lies over the base of the system and both maps are `B`-morphisms. I confirmed this signature with `#check` at the pin. SchemeAndStackFoundations §0.9 also states the same limit descent with every `S_i` quasi-compact and quasi-separated.

Here is a system on which the form fails. Index by `ℕ`, with `j ⟶ i` for `j ≥ i`. Let `S_i = ⊔_{n ≥ 0} Spec R_{i,n}`, where `R_{i,n} = ℤ[x]` for `i < n` and `R_{i,n} = ℤ` for `i ≥ n`. The transition maps act componentwise, by the identity or by `x ↦ 0`; they are affine. Let `a, b : S_0 ⟶ 𝔸¹_ℤ` be given by `a = x` on each component `n ≥ 1` (and `0` on `n = 0`), and `b = 0`. On the limit, the part over component `n` of `S_0` maps through `S_n`, where `x` has become `0`, so `a` and `b` agree over `S`. But on `S_j` the component `j + 1` still has ring `ℤ[x]`, where `a = x ≠ 0 = b`. The target `𝔸¹_ℤ` is of finite type, and only quasi-compactness of the `S_i` fails. The same data, with `X = S_0`, `f` the identity (finite locally free), `Y = 𝔸¹` and `Z = Spec ℤ`, refute the second sentence too: no `S_j ⟶ S_0` factors through the agreement locus, which is the vanishing locus of `x` on the components `n ≥ 1`.

The smallest repair is to add "of quasi-compact schemes" after `lim S_i`. You could also name the base in the same sentence ("over a base `B`, two `B`-morphisms from some `S_i` to a `B`-scheme locally of finite type over `B`"). That is the form of the Mathlib lemma, and the form the first-form application needs, since there the models `Y_i` lie over `S_i`. The description's bullet on enlargement and the note of the §0.5 entry in the fingerprint record would change with it.

## N01 — The contracts bullet that lists `IdealSheafData.weilRestriction` does not name §0.5 among its users

The bullet *Quotients and Hom-schemes over an affine base* (README line 5653) is labelled §§0.2, 0.3, 0.6, 0.10. It lists `IdealSheafData.weilRestriction` with `weilRestriction_le_ker_iff`, which §0.5 now uses as well. Adding §0.5 to the label would keep the contracts' index complete.

## N02 — Two steps of the agreement-locus form are pinned Tau Ceti declarations named only in prose

That the equaliser of maps agreeing after a separated morphism is closed is Tau Ceti's `isClosedImmersion_equalizer_ι` (`TauCeti/AlgebraicGeometry/Morphisms/Separated.lean`). That a finite locally free morphism has projective sections over affine opens is `Scheme.Hom.projective_app` (`TauCeti/AlgebraicGeometry/Morphisms/Finite/Basic.lean`). The base change clause is `weilRestriction_comap`. Naming these beside `weilRestriction_le_ker_iff`, in the bullet or on the *Needs* line, would let a reader find each step.

## N03 — Untouched text: line 135 of the module docstring of `TauCetiRoadmap/ModularCurves/Suggested.lean` is 147 characters long

This is the previous review's N01, still present. Breaking the line after "KM 4.7.0 (Layer 3.5)," restores the file's 100-column limit.

<details><summary>What was checked</summary>

- Automatic checks: all pass at this head. The dependency check, which makes sure every supplier comes before its consumers in the merge order and that no two roadmaps cite each other, finds no upward supplier and no cycle among 165 roadmaps and 1110 citation edges. The section check, which makes sure every section's needs resolve to existing sections without a cycle, finds nothing against the merge base. `Suggested.lean`, which the change does not touch, elaborates with exit code 0; its 31 warnings are all `declaration uses sorry`.
- Earlier points: the previous report had no finding. Its C01 was about another pull request's description and does not apply here. Its N01 is not repaired and is untouched text (N03).
- The record: the README at the merge base and at the head both have 11 layers. No heading, layer or item is removed or renumbered, and no Lean declaration changes. The fingerprint record classifies §0.5 as `strengthened`, and the check reads it that way.
- The title and description against the head: every sentence about the folder agrees with it. The enlargement bullet repeats the omission of R01.
- Not verifiable: Katz–Mazur (no changed passage cites it).

Automatic checks set aside as false positives: none.

</details>

## Previous findings

- (none: the previous report had no finding)
- C01 of the previous report: about the description of the pull request that report read; not applicable to this pull request.
- N01 of the previous report: not repaired. Line 135 of `Suggested.lean` is still 147 characters. It is untouched text, and is written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.5 agreement locus, rank 0 | `X = ∅` | `Γ(X) = 0` is projective; `a = b` on every `X_T`; locus `= S`, `weilRestriction_bot` gives ideal `⊥` | holds | none |
| §0.5 agreement locus, rank 2 | `X = S ⊔ S`, `a = (g₁,g₂)`, `b = (h₁,h₂)` into `𝔸¹_S` | locus `V(g₁−h₁, g₂−h₂)`, closed, stable under base change | holds | none |
| §0.5 agreement locus, separatedness needed | `S = X = 𝔸¹_k`, `a, b` the two inclusions into the line with doubled origin | agreement on `T` iff `T` misses the origin: open, not closed | hypothesis needed and stated | none |
| §0.5 agreement locus, projectivity needed | `Spec ℤ[1/2] ⟶ Spec ℤ` | `ℤ[1/2]` is flat but not free over the PID `ℤ`, so not projective; excluded | agrees with the Check | none |
| §0.5 agreement locus, Lean hypotheses | `weilRestriction_le_ker_iff`, `weilRestriction_comap`, `projective_app` by `#check` | `[IsAffineHom g]` with projective `Γ(Y, g⁻¹U)` for all affine `U`; finite, flat, lfp gives projectivity | matches README generality | none (N02) |
| §0.5 enlargement, no quasi-compactness | `S_i = ⊔ₙ Spec R_{i,n}`, `R_{i,n} = ℤ[x]` (`i<n`), `ℤ` (`i≥n`); `a = x` on `n≥1`, `b = 0` | equal on the limit (`x ↦ 0` over every component); on `S_j` component `j+1`: `a = x ≠ 0` | false as written | R01 |
| §0.5 enlargement, Mathlib form | `#check @Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType` | needs `CompactSpace (D.obj i)` for every `i`, `LocallyOfFiniteType f`, `IsCofiltered I`, affine transitions, `a, b` over base | true with quasi-compact `S_i` | R01 |
| §0.5 enlargement ⇒ factorisation through the locus | same system, `X = S_0`, `f = id`, `Y = 𝔸¹`, `Z = Spec ℤ` | locus `V(x on n ≥ 1)`; no `S_j ⟶ S_0` kills `x` on component `j+1` | false as written | R01 |
| §0.5 Check, the agreement condition | `T = Spec 𝔽₂`, `Spec ℤ/4`, `Spec ℚ` | `X_T = ∅`, `∅`, `Spec ℚ`; agree, agree, not; `2` nilpotent, nilpotent, not | matches "2 locally nilpotent" | none |
| §0.5 Check, non-representability | representing `Z`: one point (two field points meet in a common extension), so `Z = Spec A`, `2ᵐ = 0` | `A ⟶ ℤ/2ᵐ⁺¹` sends `2ᵐ ↦ 2ᵐ ≠ 0` | contradiction valid; `m = 0` gives `1 ↦ 1 ≠ 0` | none |
| Fingerprint of §0.5, `strengthened` | merge base against head | one sentence replaced by two narrower statements and a Check | not a rewording; kind correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 (changed) | no other roadmap | n/a | n/a | the *Needs* line names §0.2 and Mathlib and Tau Ceti declarations, each opened at the pin |

- Downstream use: agreement locus (first form), 6 clauses: `f` affine with projective sections → `IsAffineHom` and the hypothesis of `weilRestriction_le_ker_iff`; finite locally free ⇒ projective → Tau Ceti `Scheme.Hom.projective_app`; the equaliser is closed → Tau Ceti `isClosedImmersion_equalizer_ι`; the representing closed subscheme → `IdealSheafData.weilRestriction`, `weilRestriction_le_ker_iff`; base change → `weilRestriction_comap`; factorisation through `V(I)` iff `I ≤ ker` → Mathlib ideal-sheaf API.
- Downstream use: enlargement, 5 clauses: cofiltered → `IsCofiltered I`; affine transitions → `IsAffineHom (D.map f)`; quasi-compact `S_i` → no provider in the README (R01; Mathlib's `CompactSpace (D.obj i)`); target locally of finite type over a base → `LocallyOfFiniteType f`, with no base named in the README; agreement on the limit → `hab`.
- Source locators checked against the text: 0. No target of the seeded sample falls in the changed passages, and those passages cite no source.
- Library declarations opened at the pin: `IdealSheafData.weilRestriction`, `weilRestriction_le_ker_iff`, `weilRestriction_comap`, `isWeilRestriction_weilRestriction` (`TauCeti/AlgebraicGeometry/IdealSheaf/WeilRestriction.lean`); `isClosedImmersion_equalizer_ι` (`TauCeti/AlgebraicGeometry/Morphisms/Separated.lean`); `Scheme.Hom.projective_app` (`TauCeti/AlgebraicGeometry/Morphisms/Finite/Basic.lean`); `Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType` and its section variables (`Mathlib/AlgebraicGeometry/AffineTransitionLimit.lean`). All five elaborate under `#check`.
- Affected text: on main, ReductiveGroups, GeometricFreyMazur, BunGAndNewtonStrata, PurityForFlatCohomology, AdicSpacesPartIII, LanglandsParametersAndPacketsDictionary and ModularCurvesPartII cite ModularCurves §0.5 or Layer 0.5. They cite it for descent or for the whole layer; none cites the agreement locus. Inside the README only §0.5 mentions it.
- Record: 11 layers at the merge base and at the head; 0 headings and 0 Lean declarations changed.
- Overlaps: open pull requests #5447 and #6810 also change this folder. Both merge cleanly with this head and keep the old §0.5 sentence. No id is dropped and none is added twice.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 31 `declaration uses sorry` warnings, 0 errors, no `set_option`; the headline list and the Lean file are untouched by the change.
- Filed text: none found.

Overlap check: I read SchemeAndStackFoundations, JacobianChallenge and GroupSchemesOverABase on main, and searched the open heads, including the five SchemeAndStackFoundations revisions, for the agreement locus. SchemeAndStackFoundations §0.9 owns the limit descent of finitely presented schemes and morphisms. §0.5's enlargement form cites Mathlib's lemma and takes no ownership. The Weil restriction of closed subschemes is Tau Ceti's. Nothing is newly shared.

Source independence: changed passages only. The 4 changed passages (the two forms, the Check and the *Needs* line) were compared with the docstrings of the Tau Ceti and Mathlib files they name, and share no wording beyond declaration names and formulas. The largest share of locators is KM (Katz–Mazur 1985), whose text could not be read. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layers 0–9 build the moduli theory of Katz–Mazur (1985). Layer 10's compactified curves, cusps and Shimura covering are the inputs of Mazur, *Modular curves and the Eisenstein ideal* (Publ. Math. IHÉS 47, 1977), II §§1–2. This rests on the README's summary and references.

Scope: mainstream mathematics — the headline targets are Katz–Mazur's theorems (Annals of Mathematics Studies 108, Princeton University Press, 1985), with Deligne–Rapoport (LNM 349, Springer, 1973) and Conrad (J. Inst. Math. Jussieu 6, 2007). Venues are as the README records them, not rechecked against publisher pages. The change is a correction and adds no target; no cited author matches the pull request's author.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985): no legal copy among the held texts. No changed passage cites it.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators, could not be read legally. The changed passages do not cite it, but the roadmap's wording and arrangement have not been compared with it.
