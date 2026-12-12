# Review of PELModuli (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `8703658`. The only change is the *Needs:* line of M2.5, which now also cites SchemeAndStackFoundations §4.3 ("deformation functors and their tangent spaces"); read against that section on main, the citation is correct: §4.3 defines the tangent space `F(k[ε])` and the deformation-functor condition that M2.5's use of Schlessinger's theorem (§4.4) requires, in the coefficient setting M2.5 fixes. The description states the change exactly and gives the order in which this folder merges with the other open pull requests that touch the same line. There are no findings and no small corrections; one format note in text this pull request did not write, and one fact about a reference link for the human reviewers.

## Previous findings

- No finding was open. The earlier small correction C01 (the name `ArtinLocalAlg` in M2.5 and M2.6 found nowhere) no longer holds: the pinned Tau Ceti declares `TauCeti.Deformation.ArtinLocalAlg` in `TauCeti/RingTheory/Deformation/ArtinLocalAlg.lean`, with the definition of SchemeAndStackFoundations §4.2's `C_Λ` (Artinian local, surjective augmentation; Stacks 06GC). What remains of it is N01.

## N01 — Untouched text: README, M2.5 and M2.6 (lines 2050, 2073, 2087, 2095): `ArtinLocalAlg` is the pinned Tau Ceti's name, not one SchemeAndStackFoundations §4.2 uses

§4.2 calls the category `C_Λ`; the name is Tau Ceti's `TauCeti.Deformation.ArtinLocalAlg`, which realises it. Writing "§4.2's Artinian coefficient category `C_Λ` (Tau Ceti `TauCeti.Deformation.ArtinLocalAlg`)" at the first occurrence would let a reader find it. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| M2.5 *Needs:* cites §4.3 for deformation functors and tangent spaces (line 2073) | `Def_{E₀}`, `E₀/𝔽_p`, `Λ = ℤ_p`; complex abelian surface; zero abelian scheme over `ℚ(t)` | M2.5 tangent dimensions `g²` = 1, 4 (polarized `g(g+1)/2` = 3), 0; §4.3: `T_F = F(k[ε])`, `T(h_{Λ[[t]]}) = k¹`, `T(h_k) = 0` | agree | none |
| §4.4 `schlessinger_prorepresentable`, as M2.5 uses it, needs §4.3's `IsDeformationFunctor` (RS) and `H3` | `Def_{A₀}`, `dim A₀ = g`; `h_{k[[t]]}/(t ↦ −t)`, `char k ≠ 2` | `Def_{A₀}`: RS holds, `dim H¹(A₀, T) = g² < ∞`; the quotient satisfies H1, fails H2, so is not prorepresentable | §4.3 is a real input | none |
| M2.5's coefficients against §4.3's classical setting (`Λ` complete Noetherian local, `Λ → k` surjective) | `Λ = W(k)`, `k` perfect; `Λ = k`, characteristic 0; `ℤ_p` with `k = 𝔽_{p²}` | first two surjective onto `k`; `ℤ_p → 𝔽_{p²}` is not, and M2.5 base-changes the coefficients first (its last sentence before *Needs:*) | consistent | none |
| The gloss on line 2073 against the supplier's headings | SchemeAndStackFoundations on main, §§4.2, 4.3, 4.4, 4.6 | 4.2 "The Artinian coefficient category"; 4.3 H1–H4, RS, `tangentSpace`; 4.4 Schlessinger's theorem; 4.6 smooth schemes and line bundles (obstruction in `H²(X, T_X) ⊗ I`) | four of four match | none |
| `ArtinLocalAlg` at the pin | `ℤ/p²` over `ℤ_p → 𝔽_p`; `ℤ_p`; `k[x]/(x²) × k` | `IsArtinLocalAug`: Artinian ∧ local ∧ augmentation surjective: true; false (not Artinian); false (not local); same as §4.2's Checks | same object | N01 |
| Affected text: M2 Dependencies (line 2532) | the range it lists | "SchemeAndStackFoundations Layers 0–4" contains §4.3 | consistent | none |
| Description: "PELModuli M2.5 (adds SchemeAndStackFoundations §4.3)"; "PELModuli and ShimuraVarieties are changed in these lines only" | the folder's diff since `8703658` | 1 line removed, 1 added, line 2073 only: "4.3" and its gloss | exact | none |
| `detPoly_classifies` (headline, unchanged) | `C = k × k` on `k` by each projection; `C = 𝔽_p`, `M = 𝔽_p^p`, `N = 0`; `M = N = 0` | `x₁` vs `x₂`: differ, not isomorphic; `x^p` vs `1`: differ, not isomorphic; `1 = 1`, isomorphic | both directions agree | none |
| `detPoly_classifies_charZero` (headline, unchanged) | `k = C = ℚ`, `M = ℚ²`, `N = ℚ` | traces `2a` vs `a`: differ, not isomorphic | sound | none |
| `compatibleComplexStructures_conjugacy` (headline, unchanged) | `V = ℝ²`, `ω = e₁∧e₂`, `J` rotation by +90°, `J′ = −J` | `ω(e₁, Je₁) = 1 > 0`; for `−J` it is `−1`: not compatible, so no claim `J ∼ −J` | sound | none |

Supplier citations of the changed section (M2.5, its *Needs:* line):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M2.5 | SchemeAndStackFoundations §4.2 | yes, on main | yes: `C_Λ`, Artinian local `Λ`-algebras over `k`, maps over `k` | name: N01 |
| M2.5 | SchemeAndStackFoundations §4.3 | yes, on main | yes: `PredeformationFunctor`, `tangentSpace`, `H1`–`H4`, `RS`, `IsDeformationFunctor`, classical coefficient setting | the added citation |
| M2.5 | SchemeAndStackFoundations §4.4 | yes, on main | yes: `schlessinger_prorepresentable`, deformation functor with finite tangent space | needs §4.3 |
| M2.5 | SchemeAndStackFoundations §4.6 | yes, on main | yes: `deformations_of_smooth_schemes`, line bundles | — |
| M2.5 | AbelianSchemesAndArithmeticModuli A4.7 | yes, on main | yes: Grothendieck–Messing for abelian schemes | unchanged text |
| M2.5 | AlgebraicModuliForArithmeticGeometry Layer 8 | yes, at this head (Layer 8 untouched by the pull request) | yes: §8.3 `FramedDeformation`, completed local comparisons | unchanged text |
| M2.5 | ModularCurves §7D | yes, on main as §7.4, with a table mapping Layer 7D to Layer 7.4 | yes: universal deformation over `W(k)[[T]]` | unchanged text |

- Diff: one README line (2073) changed; no Lean change. The pull request's other changes all lie in the roadmap folders named as its own.
- Supplier sections read: SchemeAndStackFoundations §§4.2, 4.3, 4.4, 4.6 (that folder is not changed by this pull request), ModularCurves §7.4, AlgebraicModuliForArithmeticGeometry §8.3, AbelianSchemesAndArithmeticModuli A4.7 heading: 7 citations resolved.
- Library declarations opened at the pin: `TauCeti.Deformation.IsArtinLocalAug`, `TauCeti.Deformation.ArtinLocalAlg` (`TauCeti/RingTheory/Deformation/ArtinLocalAlg.lean`).
- Automatic checks: all pass at 61d121e. Dependency check output: `depcheck: 37 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PELModuli/Suggested.lean` gives three warnings, all `declaration uses sorry` (lines 62, 70, 80). The elaborated types of the four declarations were compared with the README statements: every binder present, nothing changed.
- Seeded sample: the six targets lie outside the changed and affected passages; the README flags no locator as unverified; the changed line carries no source locator.
- Overlaps: other open pull requests (#4355 and those built on it) change the same line of M2.5, replacing `ModularCurves §7D` by `§7.4`; the two changes conflict textually and not in content, and the description fixes the order for this folder (#4355, then this pull request, then #4628, then #5417). No id cited here is dropped by an open pull request; this pull request drops no id. Record: 7 layers at the merge base, none removed or retitled.
- Description: the sentences naming PELModuli read against the diff; the live description was read, since the quoted copy is cut short.

Overlap check: read AbelianSchemesAndArithmeticModuli, IgusaVarietiesAndTorsionConcentration, ShimuraCompactifications (on main; the open list repeats AbelianSchemesAndArithmeticModuli); the deformation-functor theory the changed line cites has one owner, SchemeAndStackFoundations Layer 4 on main; nothing shared.

Source independence: changed passages only; 1 passage compared (the added gloss on line 2073, set beside SchemeAndStackFoundations §4.3, a roadmap and not a source), none shared; largest share Lan's thesis (Kottwitz next), not recounted; contents not compared, since the diff adds, removes or reorders no layer.

Research link: M2's representability and deformation theory of PEL moduli problems are those of Kottwitz (1992, §5) and Lan (2008/2013, Ch. 1–2), the integral models on which current work on unitary and Siegel Shimura varieties is built. Rests on the README's summary and References.

## Not verifiable

- None. The changed line has no source locator, and the seeded targets lie outside the changed and affected passages, so no source text was needed.

## Source issues

- none

## For the human reviewers

- **Licence (text not changed by this pull request).** README References, line 4295: the link for Kottwitz, J. Amer. Math. Soc. 5 (1992), points to a copy in another mathematician's course-reference folder on an IMJ-PRG host, neither the publisher's page nor the author's.
