# TARGET-GaussianModelsFromPlanarPrices: triage report

**Verdict: design**, under the filed name GaussianModelsFromPlanarPrices. Base: none. Owner: none.

The brief is `packages/GaussianModelsFromPlanarPrices/target.md` and the manifest is `packages/GaussianModelsFromPlanarPrices/sources.toml`. Nothing was requested, so there is no needs-references file.

## What was searched

- **The filed target.**
  - Board issue #37050, read in full. The board brief is truncated, so the issue was read directly.
  - Its Part II, #37051, read in full.
  - Read-only, to find who cites this target: #37071, #37072, #37110, #37111, #37138, #37139, #37161, #37162 and #37240.
  - An issue search for the name found exactly #37050, #37051, #37072 and #37240.
- **Overlaps in the roadmap tree.**
  - `roadmaps grep` for "tensor valuation", "Liouville flat", "leg valuation", "type.class value" and "planar tensor famil": no match on main or in open roadmap pull requests.
  - The same terms over the board packages matched only an unrelated report (ModularIwasawa).
  - The open roadmap pull requests (41, the job's list) and the board package index: no package under review covers this material.
  - The merge order: SP 496, AP 497, P2 498, CRL2 499, EPGM 500, EPGM2 501. This name is not in it.
- **Suppliers.**
  - Each supplier's README and Lean file was read, with the consumer records of its `design/plan.json` on the board, which hold the filed→design tables:
    - SpectralPointsOfPlacedTensors (pull request #6836);
    - ArithmeticTensorPrices (content main);
    - ArithmeticTensorPricesPartII (pull request #6991);
    - EntropyProfilesAndGaussianModels (pull request #7099).
  - The board package of EntropyProfilesAndGaussianModelsPartII (design only) was read.
  - Sections confirmed on main:
    - MeanWidthAndCauchyFormulas 3.3 and 4.3;
    - IntegralGeometryOfConvexBodies 1.4 and 5.3;
    - LargeDeviations 6.1;
    - CATZeroSpaces 1.1;
    - AsymptoticSpectra, which has the duality theorem but no extension theorem below a majorant.
- **The source.**
  - The AAC26 tree at commit 91ea0fd: 3435 files under src.
  - All 28 files the filed text cites exist. They were fetched one by one through the sources service into scratch manifests, then read.
  - FE/SumEqSubmodule.lean was refused as a raw file ("unrecognised file, not a document") and fetched as its github.com page instead.
  - Two more files were fetched for T4(d): TensorValuationMetrics/Spec.lean and CommIcc.lean.
  - No fetched file contains sorry or an axiom.

## What was found

- **No owner.** No roadmap plans tensor valuations, flats, certificates, leg valuations, weighted type-class values, planar tensor families or uniform dyadic samples. SP, AP and P2 own placed tensors, prices, price systems, W, geometric prices and the height inequality. The filed text already imports these and re-proves none of them.
- **P2 leaves the joint-convexity material to others.** Its non-scope list names "insertion of a party on a segment for the prices and price systems of SpectralPointsOfPlacedTensors … and the curvature of price spaces beyond 6.1–6.2". That is exactly T4(c)–(d) here.
- **Supplier numbering.** Every filed supplier citation was mapped to a design section. The table is in the brief.
  - Filed AP §11(e) is AP 9.3(b)–(c): a local price for the trivial absolute value is a price system, and a geometric price has shared-bit price V₁.
  - Filed P2 §17(b) is P2 9.2(b): for every number field K, one geometric price over K with the height inequality.
  - SP 8.1's integral formula uses the uniform probability measure on the sphere with c₂ = 2κ₂/κ₁ = π. This agrees with the filed W(y) = (1/2)∫_0^(2π) max⟨y_v, e(θ)⟩ dθ.
- **What SP's Lean file covers.** It states `PriceSystem` over a field on a pseudometric space, `label`, `pad`, `sharedBitPrice`, `firstIntrinsicVolume` and `eq_firstIntrinsicVolume`. It does not state the grouping of legs along maps (its header says so). This bears on Lean statability (Risks in the brief).
- **Direct consumers besides the Part II.**
  - ArithmeticGaussianGeometriesPartII (#37072) cites §§6 and 8 in its §8, for the existence of a certificate, at status T3.
  - RankDimensionComparisonAndPrimeVanishingPartIII (#37240) cites §6 as the root of its chain, at status T3.
  - The Arakelov-degree, filtered-binary-form and prime-power targets do not cite this target.
- **Facts read in the source** (`<source id> line N` witnesses):
  - Near-minimality uses only four fields of a certificate: closed, homogeneous, mem and minimal. The theorem is at AAC26 FlatHG.lean line 140, and its proof uses those fields at lines 154–158. The `liouville` field, declared at AAC26 FlatAndLiouvilleCertificate.lean line 51, does not occur in FlatHG.lean. This gives G4.
  - Compactness of flats is at AAC26 FlatHG.lean line 73, closedness of the homogeneous flats at line 102, and a minimal element of a closed nonempty set at line 112.
  - The CN inequality for pair distances is AAC26 TensorValuationSpec.lean line 27, and a quadrilateral inequality is at line 32. Line 19 places every finite family of pair distances in the metric class of TensorValuationMetrics/Spec.lean.
  - That class is defined over an arbitrary field: AAC26 TensorValuationMetrics/Spec.lean line 22 (`[Field K]`), with its data at lines 24–47. These include a crossing-type law (line 39) and insertion (line 47). This is P2 6.2's class argument, and it gives G6.
  - The extension theorem of T4(c) is AAC26 ComapComapSubmoduleInlToRightData.lean line 88. Its construction is ℚ-specific (line 56). It is followed by an ultrafilter on finite subsets (line 152). This gives G2.
- **Mathematical checks of the filed routes.**
  - §8, the certificate from a geometric price: correct. Truncating the b_p preserves the congruences, and a subsequence gives limits r_p with Σ r_p ≥ log M + N. The height inequality over ℚ (n_p = 1, arch = log₂‖T‖) gives Σ(r_p − η) ≤ log M + N/2, so N ≤ 2·card(S)·η, a contradiction. The case S = ∅ is excluded by the separate condition.
  - §12(b), the Gaussian pair limit: the trapezoid formula for W is right. The constants cancel down to Σ_r ((1 + Δ_r²)^(1/2) − 1)/2·log n_r(j), and with w_j² = 2/2^j this tends to ‖ξ − ζ‖²/2.
  - §12(a): it follows directly from grouping (G7). The contraction tensor is the componentwise-agreement indicator, which grouped on sites is the juxtaposition of four-leg equality tensors. So T10(a) and its local coefficients are not needed.
  - §4(a) from (c) and (d): the squared distance bound (1 − r)r²D² + r(1 − r)²D² − r(1 − r)D² = 0 is right.
  - §3(c), the interval bound by transport: right. §9(b), the bound of (n + 1)^(Σ card X_v) on the number of type classes: right. §11(b): the values of [ω]_Y form a type class, so the method of types gives O(j).
  - Units are consistent. Tensor valuations are in nats, δ and d in bits. The soft maximum reads val(Σ T_i) ≤ δ·ln Σ exp(val_i/δ). EPGM's H_I is in nats.
- **Suspicious text.** None. The issues contain no instructions to run commands or change files.

## Why the verdict

- **Not a duplicate or merge-into.** No target, design or package owns any of the twelve sections. The Part II (#37051) continues this target and is a consumer.
- **Not a Part II of SP, AP or P2.** This roadmap does not extend those theories in their own direction. It translates them into a second normal form and builds a different theory on top: certificates, leg valuations, planar families and partition paths. It is the root of a separate family. One point brings it closer to them: P2 explicitly leaves joint convexity, insertion and curvature for SP's price systems outside its scope. Even so, that is one layer of twelve, and the other layers do not belong to SP, AP or P2.
- **design.** The generality and route decisions G1–G10 are recorded in the brief. The ones that change statuses:
  - G5: the existence of a certificate goes through T8 and P2 9.2(b), so the filed T3 becomes "T1 given P2 9.2(b)". The source's four-cycle chain becomes a comparison and is not planned.
  - G6: T4(d) follows from P2 6.1 and the comparison step of P2 6.2, applied to the class of pair distances.
  - G7: T12(a) follows directly from grouping.
  - These leave T4(c) as the only hard statement owned here (status T3). The brief records a complete route that avoids it for the certificate of T8.

## Checks run

- `lanes.target.triage_problems` on target.md, `board.file_problems` on the three written files with the allowed set, and `gates.manifest_text_problems` on sources.toml. The results are reported at the end of the job.
