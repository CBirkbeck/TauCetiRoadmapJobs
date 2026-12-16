# Repair report: FIX-RT-SpectralPointsOfPlacedTensors~1

Two red-team passes of the same head: pass a (needs changes, one P2 finding, two small corrections, one
format note) and pass b (accepted, four small corrections, two format notes). Pass a's F01 and pass b's
C01 are the same remark, and so are pass a's C01 and pass b's C02; each pair is settled once below.
Every item has its own section.

## RT-SpectralPointsOfPlacedTensors~1a/F01, RT-SpectralPointsOfPlacedTensors~1b/C01 (P2) — applied

`firstIntrinsicVolume`: the eleven-line Lagrange body → `TauCeti.intrinsicVolume 1` of the image of the hull under `(stdOrthonormalBasis ℝ (span S)).repr`; Tau Ceti import added, three unused Mathlib imports dropped. README 8.1 now names `TauCeti.intrinsicVolume` and `TauCeti.steinerPolynomial`; Needs line, Layer 8 Dependencies, Summary and "From Tau Ceti" list them; Mathlib volume entry reworded.

## RT-SpectralPointsOfPlacedTensors~1a/C01, RT-SpectralPointsOfPlacedTensors~1b/C02 (small correction) — applied

README 8.3, third Check: "*Non-example without (i).*" → "*Without (i), on a finite configuration.*", plus a closing sentence: on a finite configuration the other four laws do not give the hull invariance of step 1, and no extension to the closed triangle is claimed. The arithmetic (1 + 1/√3 ≈ 1.577 against W = 3/2) is unchanged.

## RT-SpectralPointsOfPlacedTensors~1a/C02 (small correction) — applied

True: with no party the restrictions form one point, which is Zariski closed, so T = S; with one party ⟨2⟩ ≤ ⟨1⟩ and the spectrum is empty. The remark lets the author keep `hι`. It is kept, matching the Conventions' "at least two parties" and README 3.3, so README and Lean keep the same generality. No edit.

## RT-SpectralPointsOfPlacedTensors~1a/N01 (format note) — applied

The docstring of `firstIntrinsicVolume` now writes the Steiner variable as r (`r^(d−1)`, `r ↦ vol(K + r B)`, `r = 0, …, d`), as README 8.1 does. The new "From Tau Ceti" entry also uses r.

## RT-SpectralPointsOfPlacedTensors~1b/C03 (small correction) — applied

Module docstring: added that the bound of README 3.4 for general degenerations, README 3.5 (both consequences of border restriction) and rules (R1)–(R9) (the calculus behind (R10) and 6.5) are not restated. README Conventions, "Formal statements": the same sentence. Nothing is added to the Lean file.

## RT-SpectralPointsOfPlacedTensors~1b/C04 (small correction) — applied

"CVZ23 Remarks 1.2 and 1.3 (pp. 6–7)" → "CVZ23 Remark 1.2 (pp. 6–7)" in README 3.4 (whose gloss now adds "border rank through degeneration"), in the docstring of `le_borderRank`, and in the CVZ23 `locator` in `sources.toml`. Checked against CVZ23 lines 272–287 (Remark 1.2, pp. 6–7) and line 288 (Remark 1.3 is about field extensions).

## RT-SpectralPointsOfPlacedTensors~1b/N01 (format note) — applied

README 3.5 *Needs:* "1.2, 1.4, 3.4." → "1.2, 1.4, 3.4; AsymptoticSpectra 3.3 (`mmTensor`)."; Layer 3 Dependencies: "3.5 uses 1.2, 1.4, 3.4 and AsymptoticSpectra 3.3." Pattern scan of every `*Needs:*` line against its section's supplier mentions: the other hits are Checks (2.2, 5.1, citing AsymptoticSpectra 3.2) or are carried as the Tau Ceti carrier (2.1).

## RT-SpectralPointsOfPlacedTensors~1b/N02 (format note) — applied

README 3.4 has a new sentence: for a flattening rank across a cut (a spectral point by AsymptoticSpectra 3.2), the bound is BilinearComplexityAndBorderRank 2.2 (`flatRank_le_borderRank`, which also allows the empty and full party sets), and 3.4 extends it to every spectral point. Added to "From TauCetiRoadmap.BilinearComplexityAndBorderRank" as "nothing rests on it".

## Details of the F01 repair

- The pinned definition: `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean` defines
  `TauCeti.steinerPolynomial` (line 92) and `TauCeti.intrinsicVolume` (line 109). Its variables are
  `[FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]`, and it uses the volume
  `measureSpaceOfInnerProductSpace`.
- Form chosen: pass a's form, the image in `EuclideanSpace ℝ (Fin d)`. Pass b proposed
  `intrinsicVolume 1` on the subspace `span ℝ S` itself. That needs a `MeasurableSpace` and a
  `BorelSpace` on the span, and the roadmap's E (a bare real inner product space) provides neither. The
  `EuclideanSpace` image needs no extra binder, and it is the (V, e) that README 8.1 already describes.
- Agreement with the old body, proved in Lean in a scratch file (not in the package): `theorem agree :
  firstIntrinsicVolume S = oldW S` elaborates, where `oldW` is the removed body. The proof uses
  `TauCeti.intrinsicVolume_def`, `TauCeti.steinerPolynomial_def`, `finrank_euclideanSpace_fin`,
  `TauCeti.unitBallVolume_def`, and closed against open unit ball: Mathlib
  `Measure.addHaar_closedBall_eq_addHaar_ball` when the space is nontrivial, and the case `Fin 0`, where
  both balls are the whole space. So every value and Check of 8.1 and 8.3 is unchanged.
- Elaborated type, from `#check @firstIntrinsicVolume`: `{E} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  → Finset E → ℝ`, the same as before.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `firstIntrinsicVolume` (8.1), new body | S = {0}; S = {a}, a ≠ 0; S = {0, e}, ‖e‖ = 1; unit square | d = 0: guard `1 ≤ 0` false, value 0; d = 1: parallel volume 2r, coefficient of r⁰ is 0, value 0; 1 + 2r, coefficient 1, divided by ω₀ = 1 (`unitBallVolume_zero`), value 1; 1 + 4r + πr², coefficient 4, divided by ω₁ = 2, value 2 (half the perimeter, as in the Check) | agrees with the old body (Lean proof above) and with the 8.1 Checks | body replaced |
| 8.1 prose: e(conv S) against the Lean `e '' {v ∣ v ∈ conv S}` | S ⊆ span S | conv S ⊆ span S, so the subtype set is all of conv S | same set | none |
| 8.3 Check, relabelled | {a, b, c, p}, p the centre | tree length on {a, b, c} is 3/2 = W, on {a, b, c, p} it is 1 + 1/√3 ≈ 1.5774; p ∈ conv{a, b, c}, so hull invariance (step 1) fails, as the new sentence says | true | label and sentence |
| 3.4 comparison with BilinearComplexityAndBorderRank 2.2 | W; zero tensor; S = ∅ | flattening rank of W across one party 2 ≤ border rank 2; 0 ≤ 0; flattening rank across ∅ of a nonzero T is 1 ≤ R̲(T), but that function takes the value 1 at ⟨2⟩, so it is not a spectral point (hence "also allows") | true | sentence added |
| 3.5 *Needs:* | statement uses `mmTensor K h` | AsymptoticSpectra 3.3 defines `mmTensor F n` with coordinate 1 exactly at ((i, j), (j, k), (k, i)) | cited section states it | Needs, Dependencies |
| Lean docstring and Conventions "not restated" | 3.4 general; 3.5; (R1)–(R9) | 3.4's route reduces degeneration to 3.3 through 3.1(d) over `RatFunc K`; 3.5's route step 2 applies 3.4; 6.4 needs 6.1–6.3 and 6.5 needs 6.2–6.4 | the sentence is accurate | sentence added |
| `le_borderRank` locator | CVZ23 Remarks 1.2, 1.3 | Remark 1.2 (CVZ23 lines 272–287, printed pp. 6–7): degeneration over F(ε), its asymptotic coincidence with restriction, border rank through degeneration; Remark 1.3 (line 288): field extension, citing Str88 Theorem 3.10 | Remark 1.2 alone | locator fixed in 3 places |
| `le_of_mem_zeroLocus_restrictions`, `hι` (C02) | card ι = 0; card ι = 1 | 0: `kroneckerPi` of the empty family is the 1×1 identity, so the set is {S_E}, which is closed, so T_E = S_E and T = S; 1: (1, 1)ᵀ·⟨1⟩ = ⟨2⟩, so F(⟨2⟩) = 2 ≤ 1 and no spectral point exists | true without `hι` | kept (uniformity) |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | AsymptoticSpectra 3.2 | yes (main) | yes | `flatRank_mem_asymptoticSpectrum`, for S nonempty with S ≠ univ |
| 3.4 | BilinearComplexityAndBorderRank 2.2 | yes (main) | yes | `flatRank_le_borderRank` with `[Nonempty ι]`, for every S; comparison only |
| 3.5 | AsymptoticSpectra 3.3 | yes (main) | yes | `mmTensor`; indices (i, j), (j, k), (k, i) |
| 8.1 | IntegralGeometryOfConvexBodies 1.2 | yes (main) | yes | `steinerPolynomial`, `intrinsicVolume`: the same interpolation definition on `Eucl d`; `steiner_formula` |

The new library names were checked at the pins: `TauCeti.intrinsicVolume` and `TauCeti.steinerPolynomial`
(Tau Ceti file above, olean built), and `measureSpaceOfInnerProductSpace` (Mathlib
`MeasureTheory/Measure/Haar/OfBasis.lean`, line 310). `roadmaps resolve` on the edited README reports no
cross-roadmap citation and no Lean name found nowhere. It did not check names outside TauCetiRoadmap, so
those were checked by hand.

## Checks run

- Elaboration: `lake env lean packages/SpectralPointsOfPlacedTensors/Suggested.lean`, run from the content
  checkout, exits 0 with nine `declaration uses 'sorry'` warnings (the nine theorems) and nothing else. The
  olean of `TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume` was already built.
- Imports: I ran `#min_imports` on a scratch copy. Header now: Mathlib `Analysis.InnerProductSpace.PiL2`,
  `Analysis.SpecialFunctions.Log.Base`, `RingTheory.Nullstellensatz`; Tau Ceti
  `Algebra.Order.AsymptoticSpectrum.Spectrum`, `…StrassenPreorder`,
  `Geometry.Euclidean.IntegralGeometry.IntrinsicVolume`, `LinearAlgebra.CoordTensor.BorderRank`. Removed:
  `Analysis.Normed.Lp.MeasurableSpace`, `LinearAlgebra.Lagrange`, `MeasureTheory.Measure.Haar.OfBasis`.
- Binders: I put `#check @name` for all 22 declarations in one scratch file and elaborated it once. Each
  type matches its README statement. The only change from the worker's signatures list is the body of
  `firstIntrinsicVolume`; its type is unchanged. `pad` still lacks `[Field K]`: its body uses no field
  structure, so the definition is only more general (both passes say the same).
- Dependency check (command of the brief):

      depcheck: 37 roadmaps, 141 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The new citations are of suppliers already cited.
- Scratch gate (package copied into a scratch repository, `gate . SpectralPointsOfPlacedTensors --base
  HEAD~1`): every counter is 0, `OK`.

## For the maintainer

- No supplier addition (`additions.json` stays empty), no gap, and `plan.json` is unchanged. This round
  adds no target. Ownership against open pull requests needed no new check: no new construction is
  stated. The one change of substance replaces a hand-written definition by the pinned Tau Ceti one.
- No name that other roadmaps cite changed. `firstIntrinsicVolume` keeps its name and type.
- Not changed, because they are not findings: pass a's "Questions for the author". The question whether
  3.5 is a headline is answered by the C03 sentence: it is a consequence of border restriction and is not
  restated. The "For the human reviewers" sections of both passes were not acted on.
