# TARGET-ArithmeticGaussianGeometries

**Verdict:** `design`. **Name:** ArithmeticGaussianGeometries, kept. **Base:** none.

The brief is `packages/ArithmeticGaussianGeometries/target.md`. It has:

- four targets, T1–T4, which are the filed §§1–4;
- a table that translates every supplier citation;
- seven generality decisions, G1–G7.

The manifest is `packages/ArithmeticGaussianGeometries/sources.toml`, with the one key AAC26. Nothing was requested from the operator: no `needs-references.toml` was written.

## What I read

- **The full issue.** The brief quotes the filed text truncated, so I read the whole job issue #37071 in TauCetiProject/TauCetiRoadmapJobs. That covered §3(e)–(g) with the route, §4 with its Checks, "Not in this roadmap", "Why it matters" and "Known sources".
- **Part II and the family's other open targets.** I read the Part II issue (#37072) and the other targets of the family on the board: #37110, #37111, #37138, #37139, #37161, #37162, #37238–#37240, #37662–#37664, and the remaining targets listed in the brief.
- **Supplier READMEs at their pull-request heads**, through `roadmaps show`:
  - ContinuousRankLatticesAndFiltrations #6941 and its Part II #7002;
  - LatticeSystemsWithRealScalingAndPlaces #7030;
  - RealisationOfMatrixRankFunctionals #7014;
  - EntropyProfilesAndGaussianModels #7099 and its Part II #7129.
- **RealisationOfMatrixRankFunctionalsPartII.** It has no roadmap PR yet. I read its accepted board design, `packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md`. Its package job #37773 is claimed.
- **Filed → design tables.** These came from the suppliers' DESIGN and PKG reports:
  - CRL and CRL2 from their DESIGN reports;
  - RMRF from its design README, "Numbering used by the planned consumers";
  - EPGM and EPGM2 from their PKG reports, "Numbering moved from the design";
  - RMRF2 from its DESIGN report, "Numbering for the consumers";
  - LSRSP: its DESIGN report has only a coarse table, so I refined it section by section against the filed LSRSP text (issue #36869, §§3–6) and the LSRSP README.

## Consolidation (step 0)

I compared the target, by mathematical object, with every open target and design on the board. None of them would plan the same theory.

- **ArithmeticGaussianGeometriesPartII (#37072)** is this target's own continuation (§§5–9). Its "Owned elsewhere" names §§1–4 as owned here. It is a consumer, not an overlap.
- **ArakelovDegreesOnArithmeticGaussianGeometries (#37110)** calls the prime defect bound its condition (A14), "stated in ArithmeticGaussianGeometries §4". It cites T4 and does not restate it. Its Part II (#37111) reaches this roadmap only through #37072.
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662)** defines its (P1) as "a saturated realisation in the sense of ArithmeticGaussianGeometries §2 with 𝓞_L in place of ℤ". It is a consumer, and it motivates G3.
- **No overlap with these.** PrimePowerFiltrationSystems, HeightsOfFilteredBinaryForms, RankDimensionComparisonAndPrimeVanishing and PolynomialsInWittCoordinates work on the residue side or on heights. GaussianModelsFromPlanarPrices and its Part II build binary models from prices. The Artin, ZeroFree, Effective*, PrimeVanishing and EntireCurves targets are other subjects.

## Ownership (step 1)

- **`roadmaps grep`**, over main and every open head. The patterns were: saturated realisation, prime defect, ArithmeticGaussianGeometries, local data, asymptotic step, pure subspace, does not increase rd, decreasing family, row allocation, two step subspaces, extension lemma, permanent.
  - The only hits in the family are statements that leave this material here: EPGM2 README line 1211 at #7129, LSRSP README line 1260 at #7030, and the EPGM2 lines that state PD.
  - "local data", "asymptotic step" and "decreasing family" hit unrelated roadmaps (BelyiMaps, YangMills, AdicSpaces and others).
  - "does not increase rd" and "two step subspaces" have no match at all.
- **The libraries.** Neither Tau Ceti nor Mathlib at the pins has submodule systems, closed systems, saturated realisations, row allocations or rank lattices. Mathlib has `Matrix.permanent`, used only by an illustrative Check.
- **In-family boundaries, checked by object:**
  - *CRL Layer 1* (1.1–1.4) has no extension lemma, so T1(a) is new.
  - *LSRSP Layer 5* has the parts but not the statement that pure subspaces form a continuous rank lattice. 5.1 gives closed bounds of monotone families but not their purity, and 5.3–5.4 give purity of meets, the saturation and the modularity of lr∘sat. So T1(b) is new.
  - *LSRSP 11.2(a)* is the one-coordinate case of T1(c), through a realisation of a total-rank-1 lattice. T1(c) takes families in P_T(ι) directly, so it is new; LSRSP 11.2(a) becomes a Check (G7).
  - *EPGM2 7.2* uses asymptotic steps and two-sided bounds for J in steps 3 and 5 of its outlined route, and states neither. So T3(b)–(d) duplicate no statement. Under G2, f = J makes them available to that route.
  - *RMRF2* owns the closed realisations' uniqueness (6.3), the 𝒢-action (6.4) and the scalar condition at ℓ (7.2), and plans all three for this roadmap. EPGM2 6.4 owns their existence. All are imported.
- **`roadmaps overlaps`** for LSRSP, EPGM2, EPGM, CRL, CRL2 and RMRF (index of 2026-12-18T02:06:32Z): no open PR changes them, and no PR drops a cited id.

## Why design and not part-ii

The target does not continue a single base in that base's direction. It joins three supplier strands into a new object: the integral structure of a Gaussian model at every prime. The strands are:

- closed systems with purity and saturation (LSRSP);
- closed realisations of column functionals (EPGM2 Layer 6, RMRF2);
- represented and power-invariant Gaussian models (EPGM2).

EPGM2 and RMRF2 both assign this material to "ArithmeticGaussianGeometries and its Part II" by that name. The filed Part II (#37072) is this roadmap's Part II. The name is used by no roadmap on main, no open roadmap PR and no package other than this job's empty folder.

## Generality decisions and how they were checked

- **G1, normal represented models.** The filed route says that (a)–(f) use of Z only that it is represented with (normal) for all pairs, together with star. I checked each use:
  - (a) needs (normal) for J on two-column tests (EPGM2 8.1(a), EPGM 10.2);
  - (b) and (c) use pair and closed realisations;
  - (e) uses EPGM2 6.4, RMRF2 6.4 and 7.2, the step generation of M (EPGM2 9.1) and the action of EPGM2 8.5;
  - T4 uses (star) and T3(b), (e).

  Only (g) uses power invariance, and only of the functional (EPGM2 11.3).
- **G2, J-dominated functionals with bounded defect.** (star) for one prime gives log ℓ·(J − Δ_ℓ)(s) ≤ E(s.v, w) + ε ≤ Σ_j log Σ_i abs(v_ji) + ε (EPGM 8.2, API). That is a defect bound that depends only on the matrix. This is the only way the filed routes of (a) and (c) use (star):
  - (a): in the cube argument, c_J − 2B ≤ c_f gives ∫_0^ξ c_J − 2Bξ/k ≤ ∫_0^∞ c_f, and k → ∞;
  - (c): D_ξ s has the matrix of s.

  The source agrees. In AAC26 (SRI/NormIdentity.lean), line 27 fixes the hypotheses of the asymptotic-step lemmas: a closed realisation of an arbitrary column functional, CA, and pair. Prime-specific inputs appear only in the assembly files: SRI/Local.lean lines 35–48 and CLM/InrBoundEqStep.lean lines 23–35, where the prime enters through pair for Δ_ℓ and the rank identity.

  The brief keeps a fallback for the two-sided bounds of (c), which are T2 and lie in files the filed target does not name.
- **G3, saturated realisations over a domain.** The source fixes M over ℚ, T over ℤ and integer matrices: AAC26 (SRI/ClosedSubPurePureData.lean) lines 22–30. The routes use:
  - rank–nullity in M for every matrix (CRL 10.2, any ring);
  - LSRSP 5.3–5.4 and 8.1 (any ring, LSRSP's G1);
  - RMRF 2.3 and 3.1 (any ring).

  One step is specific to fractions: the generated family of M uses K-matrices, and multiplying k and p by a common nonzero d ∈ A changes neither ker k nor the K-subspace p(X ∩ ker k). FPSB (#37662) needs A = 𝓞_L, K = L.
- **G4, join form.** ArithmeticGaussianGeometriesPartII cites the extension lemma "in its form for joins". (L^op, −val) satisfies axioms (i)–(iv) of CRL 1.1, and its rd equals rd, so the join form is the meet form on order duals. The source states the meet form only: AAC26 (FH/AppEqRel.lean) lines 31–58.
- **G5, uniqueness in T2(b).** A saturated realisation is fixed on the generated family:
  - by its values at the generators;
  - by r(tS) = sat(t·r(S)), r(S + S′) = sat(r S + r S′) and r(S ∩ S′) = r S ∩ r S′;
  - by r(t⁻¹B) = o^ι ∩ t⁻¹r(B), from (R3) with r(W^ι) = o^ι;
  - by (R2).

  It is then fixed everywhere by T1(a), since r is rd-nonexpanding.
- **G6, G7.** These follow LSRSP's own generality and ownership.

## Checks recomputed

- **T4 Check 1.** At ℓ, rel(o, scale_k o) = k splits along r(U) + scale_k o as rel(o, r(U) + scale_k o) + k·u, using purity and axiom (iv). So the term at ℓ is (1 − u)·v_ℓ(q). E((1 q), (u, 1 − u)) = η(u) + (1 − u)·log abs(q) − (1 − u)·log(1 − u), so the slack is exactly the binary entropy.
- **T4 Check 2.** For v = [[2, 1], [1, 3]]: det 5 and permanent 7. The allocation is w = [[6/7, 1/7], [1/7, 6/7]]. Then Σ w·log abs(v) = (6/7)·log 6 ≈ 1.536 and H(w) ≈ 0.820, with total ≈ 2.356 ≥ log 7 ≈ 1.946 ≥ log 5 ≈ 1.609. For v = [[1, 1], [1, −1]]: w ≡ 1/2 gives 0 + log 4 ≥ log 2.
- **T3(a) Check.** G(0, ϑ) = max(−ϑ, 0), so ϑ + G(0, ϑ) = max(ϑ, 0).
- **T2(a).** rel(r(S), trunc_φ r(S′)) ≤ rel(r(S), trunc_φ r(S ∩ S′)) = φ·(rank S − rank(S ∩ S′)) = φ·rel(S, S′), using monotonicity in the second argument and CRL 10.2.
- **T1(b).** The rank–nullity identity for pure S is LSRSP 5.4(c) with sat(S) = S and S ∩ ker t pure (LSRSP 5.3(d) with B = 0).

## Dependency check

I ran `depgraph.supplier_edges` from the worker's Python on each supplier README: the six heads, plus RMRF2's board design README. None has a supplier-statement line naming ArithmeticGaussianGeometries or its Part II. The EPGM2 Scope line that mentions this roadmap (line 1211 at #7129) contains no supply word. So no false cycle is expected when the design cites its suppliers. The brief asks the design to declare its consumers under `## Downstream consumers` and to keep "supplier" out of Scope lines that name consumers.

## Sources

AAC26 is the readable edition of the Alpöge–Anonymous–Claude proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, licensed Apache-2.0. It is fetched as author-page with the authors Andrew V. Sutherland and Levent Alpöge.

- I fetched the 14 cited files that were not cached through the service: HpurePure.lean into the package manifest, and the other 13 into scratch manifests.
- The other 10 cited files were already cached at the same commit.
- All 24 files exist, and none contains `sorry` or an axiom.
- No book or paper is cited, and no text is missing.

## Untrusted text

The issue text and the supplier READMEs contain no instruction addressed to the worker. Nothing suspicious was found.
