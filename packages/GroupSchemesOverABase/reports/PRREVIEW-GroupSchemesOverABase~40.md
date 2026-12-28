# Review of GroupSchemesOverABase (pull request #9810 at 0da11d3)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 25 changed lines since `8c4420f`. I checked §5.6, its differential and lifting argument, its three Checks, both supplier sections, the field comparison and the consumer's use. Changes are needed because the new general-base theorem is statable at the pins but is absent from the supplier's Lean acceptance test. There are three small corrections and one format note, none blocking; no question is left for a human to decide.

## R01 (P2) — The new general-base multiplication theorem has no Lean signature

The acceptance test does not cover the theorem supplied to AbelianDualityAndLifting §2.3. In `TauCetiRoadmap/GroupSchemesOverABase/README.md`, §5.6, lines 1063–1065, the base is any scheme; `etale_zsmul_id` in `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean`, line 405, quantifies only over a field and `Spec k`. For example, it does not state the result for `𝔾_m` over `Spec(𝔽₃[ε]/ε²)`. This supplier already carries signatures for multiplication theorems, and the general statement needs no new carrier or definition. The following signature elaborates with only a `sorry` warning, with smoothness and invertibility retained by `#check @`:

```lean
theorem TauCetiRoadmap.GroupSchemesOverABase.etale_zsmul_id_of_isUnit
    (S : AlgebraicGeometry.Scheme.{u})
    (G : CategoryTheory.CommGrp (CategoryTheory.Over S))
    [AlgebraicGeometry.Smooth G.X.hom] (n : ℤ)
    (hn : IsUnit (n : S.presheaf.obj (Opposite.op ⊤))) :
    AlgebraicGeometry.Etale
      (n • CategoryTheory.CategoryStruct.id G).hom.hom.hom.left := by
  sorry
```

Append this theorem, or an equivalent signature, with a docstring identifying §5.6 and its arbitrary base, and name it in the new README section. Keep the existing field theorem. This is the missing signature identified as C01 in the previous review; it is blocking under the requirement that a supplier addition carry its statable signature, rather than a question of formatting.

## C01 — The differential compatibility in §5.6 would benefit from its one-line justification

The words “compatible with the homomorphism `[n]`” in `TauCetiRoadmap/GroupSchemesOverABase/README.md`, lines 1070–1071, can be read as attributing naturality to the statement of SchemeAndStackFoundations §3.8, which states only the canonical isomorphism. The compatibility follows from its construction: in the proof of [Stacks Lemma 39.6.3 (047I)](https://stacks.math.columbia.edu/tag/047I), the isomorphism comes from `(g,h) ↦ (gh,h)` and the unit section, both respected by homomorphisms. One clause would make the justification explicit: “This identification commutes with `[n]`, since `[n]` respects the multiplication and unit used to construct it.” This clarifies a valid step; it introduces no additional mathematical prerequisite.

## C02 — Untouched text: the README's layer guide and the Lean headline list stop before §4.10

The guide in `TauCetiRoadmap/GroupSchemesOverABase/README.md`, line 54, says Layer 4 “ends with Perrin's approximation”, although §4.10 follows it. The headline list in `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean`, lines 17–33, likewise ends at §4.9 despite the three §4.10 declarations at lines 395, 405 and 416. In a separate pull request, extend the guide and that list to mention multiplication by an invertible integer and its three existing declarations. These lines are unchanged and unaffected by the addition.

## C03 — Untouched text: the supplier citations in Layer 6 and §7.4 use ambiguous section lists

In `TauCetiRoadmap/GroupSchemesOverABase/README.md`, lines 1166–1167 and 1237, the lists include “ReductiveGroups §8.1, 9B and Layer 9D”, “SchubertGeometry S3 and S7”, “EquivariantIntersectionTheory 1.1 and 1.3” and “ReductiveGroups §8.2, 9B”. The unsigned trailing ids are ambiguous to the dependency reader; this roadmap itself has §§1.1 and 1.3. A separate pull request should spell these as `ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D`, `SchubertGeometry §§S3 and S7`, `EquivariantIntersectionTheory §§1.1 and 1.3`, and `ReductiveGroups §§8.2, 9B`. None of these lines is changed or affected here.

## N01 — The bookkeeping lists do not yet mention §5.6

Appending §5.6's use of SchemeAndStackFoundations §§3.8 and 4.1 to the Layer 5 Dependencies and supplier entry (`TauCetiRoadmap/GroupSchemesOverABase/README.md`, lines 1094 and 1589), and AbelianDualityAndLifting §2.3 to the downstream consumers, would keep those lists complete.

## Previous review

There were no previous P1/P2 findings. Each earlier remark was checked against this head:

- C01, “§5.6 can be stated at the pins”: not repaired; the missing declaration is R01 above. The module docstring still says “4.4 and Layer 5”; the appended declaration's docstring can identify §5.6 as the statable exception without changing an old line.
- C02, “compatible with the homomorphism `[n]`”: not textually repaired; the construction verifies the compatibility, retained as the clarification C01.
- C03, “ends with Perrin's approximation”: not repaired, and unchanged text; C02 above.
- C04, “ReductiveGroups §8.2, 9B”: not repaired, and unchanged text; C03 above.
- N01, “The roadmap's own lists were not extended”: not repaired; N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6, arbitrary smooth commutative group | `𝔾_a/ℤ[1/2]`, `n=2` | `[2](t)=2t`; inverse `t/2`; differential `2`, a unit | étale | R01: add signature |
| §5.6, nonreduced base | `𝔾_m/𝔽₃[ε]/ε²`, `n=2,-2` | `t↦t²`, derivative `2t`; `t↦t⁻²`, derivative `−2t⁻³`; both units | no reducedness needed | none |
| §5.6, empty and trivial cases | `S=∅, n=0`; trivial group over any `S`; `n=±1` | empty-base map is identity; trivial-group map is identity; `[1]=id`, `[−1]=inversion` | all étale | none |
| §5.6, no quasi-compactness or connectedness | constant `ℤ_S`, `n=2`, `S=Spec ℤ[1/2]` | component `j` maps identically to component `2j`; odd components have empty preimage | étale, not surjective; `G/S` not quasi-compact | none |
| Route, locally finite presentation | map of two locally finitely presented `S`-schemes | graph factors through a locally finitely presented diagonal; projection is its base change | `[n]` locally finitely presented | none |
| Route, cotangent multiplication | `n=0,1,2,−1` | `m* v=(v,v)`; induced maps on `ω` are `0,1,2,−1` | `n·id`, invertible when `n` is | none |
| Route, compatibility of invariant forms | `𝔾_m`, `η=dt/t`; general homomorphism `h` | `[n]*η=nη`; `(h×h)τ_G=τ_H(h×h)` and `h e_G=e_H` | naturality follows from construction | C01 |
| Route, torsors of lifts | `𝔾_a`, `T'=Spec ℤ[1/2,ε]/ε²`, `a=3` | lifts `3+bε` map to `6+2bε`; inverse on differences is `c↦c/2` | bijection, unique compatible lift | none |
| Route, formal étale criterion | preceding lift problem | each target lift has exactly one source lift; local finite presentation supplies the other condition | formally étale and étale | none |
| Check 1, multiplicative group | `n=2` over `ℤ[1/2]`; general integer `n` | kernel `tⁿ=1` is `μ_n`; derivative `nt^(n−1)` is a unit | true, including negative `n` | none |
| Check 2, noninvertible integer | `[p]` on `𝔾_a/𝔽_p` | map `t↦0`; differential `0`; distinct lifts `0,ε` both map to `0` | not formally unramified, hence not étale | none |
| Check 3, disconnected fibres | constant `ℤ/2` over `ℤ[1/2]` | `2·0=2·1=0`; two identity maps onto an open component; other component missed | étale, not surjective | none |
| §4.10 comparison cited by §5.6 | `S=Spec k`, field `k` | `Γ(S,O)=k`; integer unit iff nonzero; same multiplication and smoothness binders | field case agrees | none |
| §5.6 signature | arbitrary `S`, `CommGrp (Over S)` | elaborated type retains `Smooth G.X.hom`, `n:ℤ`, `IsUnit ↑n`; conclusion is native `Etale` | statable without new definitions | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | SchemeAndStackFoundations §3.8 | yes, on main and at this head | canonical `Ω¹_(G/S) ≅ π*e*Ω¹_(G/S)` for every group scheme | naturality follows from its construction; C01 |
| 5.6 | SchemeAndStackFoundations §4.1 | yes, on main and at this head | torsors of smooth lifts, nonempty for affine thickenings; locally finitely presented formally étale maps are étale | both hypotheses used correctly |

- Sources: 7 locators read—Conrad, printed p. 269; Stacks 047I, 04FG, 02H5, 02HM, 06B5 and 0D0E; no direct source locator is added, and no seeded locator lies in the changed passage.
- Library: opened Mathlib `AlgebraicGeometry/Morphisms/Smooth.lean:58`, `Etale.lean:37`; Tau Ceti `CategoryTheory/Monoidal/Cartesian/CommGrp.lean:151,158`, `AlgebraicGeometry/GroupScheme/Etale.lean:43,51`, `AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Etale.lean:45`; the last two provide a kernel criterion and the elliptic case, not §5.6.
- Suppliers and consumer: 2 changed-section supplier citations resolved on main and at this head; §4.10's field comparison resolved; AbelianDualityAndLifting §2.3 and its supplier contract use exactly §5.6's general statement.
- Automatic checks: all passed, including targeted build, dependency check, section check and supplier-gap check; independent runs returned `depcheck: 168 roadmaps, 1156 edges, 0 problem(s)` and `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: the unchanged `Suggested.lean` elaborates with 28 `sorry` warnings and no errors; its copy with R01's signature elaborates with 29, and `#check @` confirms the new signature and field comparison retain their hypotheses; no new admitted declaration was added by the PR to test for padding.
- Record: deleting only the 25-line addition recovers the merge-base README exactly; no old heading, unit, tag or fingerprint changed, no list or contents line was added, `Suggested.lean` is unchanged, `core = true` is present, and no change lies outside the five named folders.
- PR text: “multiplication by an invertible integer in GroupSchemesOverABase” and “new sections at the end of a layer” accurately describe this folder; no theorem or signature was removed, and no supplier was added or dropped.
- Filed text: none found.

Downstream use: AbelianDualityAndLifting §2.3, étale multiplication, 5 clauses: arbitrary scheme → Mathlib `Scheme`; smooth commutative group → `CommGrp (Over S)` and `Smooth`; integer invertible on the base → `IsUnit` in global sections; multiplication → Tau Ceti `CommGrp.zsmul_hom_hom_hom`; étaleness → §5.6 with native `Etale`. R01 supplies the missing acceptance signature, at precisely this generality.

Overlap check: read ReductiveGroups (main and #2450, #3027, #4629, #5447, #6810), PurityForFlatCohomology and ReductiveGroupsPartIII (main); none owns §5.6. ReductiveGroups owns reductive structure and split models; GroupSchemesOverABase owns the general relative multiplicative-type theory used by PurityForFlatCohomology and the split Steinberg result distinguished by ReductiveGroupsPartIII. The object search also found NeronModelsAndSemistableAbelianVarieties §5.8 in #9835: it proves a henselian-local torsion comparison and uses the narrower henselian-base multiplication argument, not the arbitrary-base theorem. FunctionFieldLeadingTerms #9842 cites the consumer's étale-multiplication clause. The relative group-scheme theorem belongs to this existing supplier. The description orders #8589 before this PR and requires preservation of earlier text on rebase; that head's §4.10 is a different addition, whereas this head cites main's field multiplication theorem. #6810 has no competing §5.6.

Source independence: changed passages only; 3 passages (statement, route, Checks) compared with 3 source texts (conrad-rgs, Stacks Groupoid Schemes and More on Morphisms), with no copied expression beyond forced mathematical terminology. Largest share: none, since the addition has 0 direct source locators and cites supplier sections. Arrangement not compared: no layer was added, removed or reordered.

Research link: §5.6 extends the field multiplication theorem to the relative group-scheme theory of Demazure–Grothendieck (SGA 3, 1970). Conrad (2014), p. 269, uses its differential calculation in reductive structure theory. The README and AbelianDualityAndLifting §2.3 identify its further use in isogeny theory.

Scope: mainstream mathematics — §5.6 is the relative form of the field theorem 4.10. Its key step is in Conrad, *Reductive group schemes* (Société mathématique de France, 2014; the copyright line read on the author's copy). The roadmap rests on SGA 3 (Springer LNM 151–153, 1970, as its references give it). No cited author matches the pull request's author.

## Not verifiable

- none within the changed and affected passages; the remaining seeded targets and unchanged headline theorems were not reopened in this review of a change.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
