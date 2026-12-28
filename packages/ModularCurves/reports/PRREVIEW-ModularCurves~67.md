# Review of ModularCurves (pull request #9831 at c8edfcd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `8c4420f`. I read the rewritten spreading-out paragraph of §0.5 (both forms of the agreement of two morphisms, the Check, the *Needs* line) and the supplier-contracts bullet against the pinned Tau Ceti and Mathlib, and the description against the head. The previous finding is repaired: the enlargement form now carries the quasi-compact `S_i`, the base `B` and the `B`-morphisms of the Mathlib lemma it cites, and its second sentence is a correct application of the first to the schemes `X ×_{S_i} S_j`. Accepted, with no finding and one format note on untouched text, not blocking. The only point for a human is the standing one: Katz–Mazur could not be read.

## N01 — Untouched text: line 135 of the module docstring of `TauCetiRoadmap/ModularCurves/Suggested.lean` is 147 characters long

Still present from the two previous reviews; a repair of this review leaves it alone. Breaking the line after "KM 4.7.0 (Layer 3.5)," restores the file's 100-column limit (lines 137, 158, 159, 376 and 409 are a few characters over as well).

<details><summary>What was checked</summary>

- Automatic checks: all pass at this head. The dependency check finds no upward supplier and no cycle (161 roadmaps, 1093 citation edges, 0 problems); the section check finds nothing against the merge base. `Suggested.lean`, which the change does not touch, elaborates with exit code 0; its 31 warnings are all `declaration uses sorry`.
- Earlier points: R01 repaired, N01 and N02 repaired, N03 not repaired (untouched text; N01 above).
- The record: 11 layers at the merge base and at the head; no heading, layer or item removed or renumbered; no Lean declaration changed. The fingerprint record classifies §0.5 as `strengthened`, the check reads it so, and that is the right kind.
- The title and description against the head: every sentence about the folder agrees with it, including the enlargement bullet (quasi-compact schemes over a base) and the contracts bullet.
- Not verifiable: Katz–Mazur (no changed passage cites it).

Automatic checks set aside as false positives: none.

</details>

## Previous findings

- R01 (the enlargement form omitted quasi-compactness of the `S_i`): repaired. The head reads "the limit of a cofiltered system of quasi-compact schemes over a base `B`, with affine transition maps, and let `Y ⟶ B` be locally of finite type. Two `B`-morphisms `S_i ⟶ Y` which agree over `S` agree over some `S_j`". These are the hypotheses of Mathlib's `Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType` (`[∀ i, CompactSpace (D.obj i)]`, `[LocallyOfFiniteType f]`, `[IsCofiltered I]`, affine transition maps, `a` and `b` over the base). The counterexample of the previous report (`S_i` an infinite disjoint union) is excluded. The second sentence now has its own hypotheses (`Y ⟶ Z` locally of finite type, agreement on `X ×_{S_i} S`) and its argument.
- N01 (the contracts bullet did not name §0.5): repaired; the label reads "§§0.2, 0.3, 0.5, 0.6, 0.10".
- N02 (two steps named only in prose): repaired; `isClosedImmersion_equalizer_ι`, `Scheme.Hom.projective_app` and `weilRestriction_comap` are named in the form, on the *Needs* line and in the contracts bullet, with their files.
- N03 (line 135 of `Suggested.lean`): not repaired; untouched text, N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.5 agreement locus, rank 0 | `X = ∅` | `Γ(X) = 0` projective; `a = b` on every `X_T`; locus `= S` | holds | none |
| §0.5 agreement locus, rank 2 | `X = S ⊔ S`, `a = (g₁,g₂)`, `b = (h₁,h₂)` into `𝔸¹_S` | locus `V(g₁−h₁, g₂−h₂)`, closed, stable under base change | holds | none |
| §0.5 agreement locus, separatedness needed | `S = X = 𝔸¹_k`, two inclusions into the line with doubled origin | agreement on `T` iff `T` misses the origin: open, not closed | hypothesis needed and stated | none |
| §0.5 agreement locus, Lean hypotheses | `weilRestriction_le_ker_iff`, `weilRestriction_comap`, `projective_app`, `isClosedImmersion_equalizer_ι` opened | `[IsAffineHom g]` with projective `Γ(Y, g⁻¹U)`; finite, flat, lfp ⇒ projective; `[IsSeparated f]`, `u ≫ f = v ≫ f` | matches README generality | none |
| §0.5 enlargement, first sentence | `R_j = ℤ[x_j, x_{j+1}, …]`, `R_i ⟶ R_j` killing `x_i..x_{j−1}`; `a = x_0`, `b = 0` on `S_0` | colimit ring `ℤ`: `a = b = 0` on `S`; on `S_1`: `x_0 ↦ 0`, equal | holds (`j = 1`) | none |
| §0.5 enlargement, non-quasi-compact system | `S_i = ⊔ₙ Spec R_{i,n}` of the previous report | fails there (`a = x ≠ 0` on component `j+1`), but `S_i` not quasi-compact: excluded by the head | hypothesis now stated | repaired |
| §0.5 enlargement, second sentence | system `X_j = X ×_{S_i} S_j` over `j ⟶ i` | cofiltered (slice of cofiltered); transitions affine (base change); `X_j` quasi-compact (`f` affine, `S_j` qc); limit `X ×_{S_i} S`; `a,b` are `Z`-maps to `Y`, lft over `Z` | lemma applies; `a = b` on `X_j` ⇔ `S_j` factors through the locus | none |
| §0.5 enlargement, second sentence, instance | same `R_j`; `X = S_0`, `f = id`, `Y = 𝔸¹`, `Z = Spec ℤ` | locus `V(x_0) ⊂ S_0`; `S_1 ⟶ S_0` has `x_0 ↦ 0`, factors | holds | none |
| §0.5 Check, the condition | `T = Spec 𝔽₂`, `Spec ℤ/4`, `Spec ℚ` | `X_T = ∅, ∅, Spec ℚ`; agree, agree, not; `2` nilpotent, nilpotent, not | matches | none |
| §0.5 Check, non-representability | representing scheme `Spec A`, `2ᵐ = 0` | `A ⟶ ℤ/2ᵐ⁺¹` would send `2ᵐ ↦ 2ᵐ ≠ 0`; `m = 0`: `1 ↦ 1 ≠ 0` | contradiction valid | none |
| Fingerprint of §0.5, `strengthened` | merge base against head | one sentence replaced by two statements with other hypotheses, and a Check | not a rewording; kind correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 (changed) | no other roadmap | n/a | n/a | the *Needs* line names §0.2 and Mathlib and Tau Ceti declarations, each opened at the pin |

- Downstream use: agreement locus, 6 clauses: `f` affine with projective sections → `IsAffineHom` and the hypothesis of `weilRestriction_le_ker_iff`; finite locally free ⇒ projective → `Scheme.Hom.projective_app`; closed equaliser → `isClosedImmersion_equalizer_ι`; the closed subscheme → `IdealSheafData.weilRestriction`, `weilRestriction_le_ker_iff`; base change → `weilRestriction_comap`; factorisation through `V(I)` iff `I ≤ ker` → Mathlib ideal-sheaf API.
- Downstream use: enlargement, 5 clauses: cofiltered → `IsCofiltered I`; affine transitions → `IsAffineHom (D.map f)`; quasi-compact `S_i` → `CompactSpace (D.obj i)`; `Y ⟶ B` locally of finite type, `B`-morphisms → `LocallyOfFiniteType f`, `ha`, `hb`; agreement on the limit → `hab`.
- Source locators checked against the text: 0. The sampled §0.5 falls in the change, but the changed passages cite no source; its two Stacks tags stand in untouched, unaffected lines.
- Library declarations opened at the pin: `IdealSheafData.weilRestriction`, `weilRestriction_le_ker_iff`, `weilRestriction_comap` (`TauCeti/AlgebraicGeometry/IdealSheaf/WeilRestriction.lean`); `isClosedImmersion_equalizer_ι` (`TauCeti/AlgebraicGeometry/Morphisms/Separated.lean`); `Scheme.Hom.projective_app` (`TauCeti/AlgebraicGeometry/Morphisms/Finite/Basic.lean`); `Scheme.exists_hom_comp_eq_comp_of_locallyOfFiniteType` with its section variables (`Mathlib/AlgebraicGeometry/AffineTransitionLimit.lean`).
- Record: 11 layers at the merge base and at the head; 0 headings and 0 Lean declarations changed; nothing changed outside the folder but the pull request's own fingerprint record.
- Overlaps: open pull requests #5447 and #6810 also change this folder; both merge cleanly with this head. No id dropped, none added twice.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 31 `declaration uses sorry` warnings, 0 errors, no `set_option`. Dependency check: 0 problems. Section check: 0 findings.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations, JacobianChallenge, GroupSchemesOverABase; SchemeAndStackFoundations §0.9 owns the limit descent of finitely presented schemes and morphisms, §0.5 here cites Mathlib's lemma and Tau Ceti's Weil restriction and takes no ownership; nothing newly shared.

Source independence: changed passages only. The 4 changed passages (the two forms, the Check, the *Needs* line with the contracts bullet) were compared with the docstrings of the 3 Tau Ceti files and the Mathlib file they name; none shared beyond declaration names and formulas. Largest share of locators: KM (Katz–Mazur 1985), whose text could not be read. Contents not compared: no layer added, removed or reordered.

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
