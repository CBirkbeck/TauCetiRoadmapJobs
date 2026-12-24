# Review of GeometricCurrents (pull request #8626 at 70ef20c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 90 changed lines since `a20f907`. Accepted with no finding: the constancy theorem modulo p (§G4l, with its nonorientable case and its converse) and small fillings modulo p on a compact manifold (§G4m) are true as stated, end Layer G4 under the next free ids, give GeometricCalculusOfVariationsDictionary §§3.3–3.4 what it cites them for, and their five Checks compute correctly. There are two small corrections: the route of §G4m asks for an isometric embedding of M, which is Nash's theorem and owned by no roadmap, where a smooth embedding suffices; and the *Needs:* lines leave out inputs the routes use. There are also three format notes, one of them on untouched text. None blocks, and nothing is left for a human to decide.

## C01 — The route of §G4m embeds M isometrically in a Euclidean space, which is Nash's theorem and owned by no roadmap; a smooth embedding suffices

An implementer who follows the route is sent to Nash's isometric embedding theorem. No roadmap on main plans it (SobolevMapsBetweenManifolds lists it outside its scope), and the pinned libraries lack it. Nothing in the argument needs isometry. Mathlib's `exists_embedding_euclidean_of_compact` (`Mathlib/Geometry/Manifold/WhitneyEmbedding.lean`) gives a smooth closed embedding of the compact M with injective differential. Tau Ceti's `TauCeti.exists_contMDiffOn_nearestPoint_retraction_of_injective` (`TauCeti/Geometry/Manifold/TubularNeighborhood/NearestPoint.lean`, for compact M) gives the smooth nearest-point retraction on a neighbourhood of the image. On compact M the Riemannian metric and the metric the embedding induces are comparable, so masses change by a factor depending only on M and k, which C and ν absorb.

The smallest change is in the route of §G4m (line 1349): replace "a Euclidean space ℝᴸ containing M isometrically" by a Euclidean space into which M embeds smoothly by Mathlib's `exists_embedding_euclidean_of_compact`. Add one clause saying that this comparison of metrics changes masses by a bounded factor, and name the Tau Ceti retraction where the route says "the nearest-point retraction of a tubular neighbourhood".

## C02 — The *Needs:* lines of §§G4l and G4m leave out inputs that their routes and Checks use

In §G4l, the step that bounds the perimeter of each residue set {φ ≡ r mod p} by the Hᵐ⁻¹-measure of the jumps not divisible by p rests on two facts. The first is the structure of the reduced boundaries of the integer superlevel sets of φ. The second is the bound of a perimeter by Hᵐ⁻¹ of the essential boundary. These are GeometricMeasureTheory §§5.3 and 5.4 (with Tau Ceti's `TauCeti.variationMeasure_intCast_apply_eq_tsum` for the layer decomposition). GeometricMeasureTheory §§3.1–3.3 and Layer 4, which the *Needs:* line cites (line 1320), state neither. In §G4m, the route pushes the filling forward by the retraction with the Lip^(k+1) mass bound, which is G2's. Its second Check uses §G4l ("which differ by [[S¹]] as G4l says"). The *Needs:* line (line 1361) names neither.

Adding "GeometricMeasureTheory §§5.3 and 5.4" to the first line and "G2, G4l" to the second would let a reader and the scheduler see these inputs. None of them creates a cycle: GeometricMeasureTheory is already a supplier of this roadmap, and G2 and G4l precede G4m.

## N01 — In the Checks of §G4l the letter c names both the arc of G4f and the integer multiplicity of the theorem

The first Check writes "its boundary in M is −2[[c]]" and then "2c ≡ 0 mod 3 forces c ≡ 0". The second writes "−4[[c]]" and then "the case c = p/2" (lines 1325–1333). Calling the integer "the constant of the theorem" in these two Checks would remove the clash.

## N02 — The References list has no entry for three works that the new sections cite

De Pauw–Hardt (J. Math. Anal. Appl. 418, 2014), De Lellis–Hirsch–Marchese–Spolaor–Stuvard (*Fine structure of the singular set of area-minimizing hypersurfaces modulo p*) and Almgren (Topology 1, 1962) are cited inline in §§G4l–G4m but are not listed under References. The Marques–Neves entry names only §2.1 (G4h), not the Section 3.1 that §G4m cites. A supplier addition may append these entries.

## N03 — Untouched text: the *Needs:* line of G6.2 names its GeometricMeasureTheory inputs only in prose

In README.md, G6.2 (line 1537), "GMT finite-perimeter structure and coarea" stands for GeometricMeasureTheory §§5.3 and 6.1 and Layer 4. Writing it as "GeometricMeasureTheory §§5.3 and 6.1 and GeometricMeasureTheory Layer 4" would let a reader and the scheduling tools find these inputs. This repeats a note of the previous review of this folder, on text this pull request does not touch. It is for a separate pull request.

## Previous findings

The previous review of this folder (made at the head of another pull request) had no finding. Its N01, on a Borel-set clause for a Tau Ceti perimeter theorem in G6.2, concerns a sentence that only that pull request adds; the sentence is absent at this head. Its N02 is in untouched text here and is carried as N03.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| §G4l, oriented case | U = S², closed, p = 3 | classes c[[S²]], c mod 3: 3 / H₂(S²; ℤ/3) = ℤ/3: 3 | agrees | none |
| §G4l, nonorientable case | U = ℝP², p = 2, 3, 4 | {0, [[U]]}, {0}, {0, 2[[U, ξ]]}: 2, 1, 2 / H₂(ℝP²; ℤ/p) = ℤ/gcd(2, p): 2, 1, 2 | agrees | none |
| §G4l, independence of the orientation | flip on A; p = 4 with c = 2, and c = 1 | 2c[[A]] = 4[[A]] ≡ 0 / for c = 1, 2[[A]] has reduced multiplicity 2 ≠ 0 | c = 1 rightly excluded, since 2c ≢ 0 mod 4 | none |
| §G4l, connectedness | U = two disjoint discs | c₁[[D₁]] + c₂[[D₂]] with c₁ ≠ c₂ is a cycle / not of the form c[[U]] | hypothesis needed | none |
| §G4l, converse | open Möbius band, c = 1 | ∂ = −2[[arc]]: reduced multiplicity 0 for p = 2; dist(2, 3ℤ) = 1 for p = 3 | cycle mod 2 only | none |
| §G4l route, jumps not divisible by p | m = 1, U = (0, 1), p = 3; φ = χ₍₁/₂,₁₎ or 3χ₍₁/₂,₁₎ | ∂ = δ₁/₂: jump measure 1 ≤ ‖A‖ = 1 / ∂ = 3δ₁/₂ = pδ: A = 0, one residue fills U | consistent | none |
| §G4l route, θ ≡ φ mod p off {β₁ ≠ 0} | integer multiplicity β₁ of B₁ | Lebesgue measure of {β₁ ≠ 0} ≤ ∫\|β₁\| = ‖B₁‖(B) < ε | holds | none |
| §G4l route, perimeter of residue sets | a jump from a to b at x | x lies on the boundary of a residue set iff a ≢ b mod p; otherwise every residue set has density 0 or 1 at x | true; uses GeometricMeasureTheory §§5.3–5.4 | C02 |
| §G4l Check 1 | Möbius band of G4f, p = 2 and 3 | orientation reverses across the arc; ∂ = −2[[arc]] ≡ 0 mod 2, not mod 3; 2c ≡ 0 mod 3 forces c ≡ 0 | true | N01 |
| §G4l Check 2 | p = 4, 2T | multiplicity 2 ∈ (−2, 2]; M⁴ = 2·area; ∂(2T) = 4·(−[[arc]]) ≡ 0 | true; the case c = p/2 | N01 |
| §G4m, k = 0 | δ_x on a connected compact M | augmentation 1 mod p forces M(A) ≥ 1, so F^p(δ_x) ≥ 1 > ν / δ_x ∉ B₀ | consistent | none |
| §G4m Check 1 | k = 0 | M^p(B) ≤ M(B) < 2F / C = 2 | true | none |
| §G4m Check 2 | S¹, p = 2, arc distance d < 1 | F² = d (M(A) < 1 forces A = 0; odd arc); fillings d, 2π − d; 2π − d ≤ 2d iff d ≥ 2π/3 | true | none |
| §G4m Check 3 | flat torus, k = 1, p = 2 | F²([[γ]]) ≤ 1 (A = γ) and ≥ M²(π♯A) = 1; π♯ of a 2-current is 0, so [[γ]] is no boundary | true; forces ν ≤ 1 | none |
| §G4m, codimension one | unit S², p = 2, latitude at polar angle t | length 2π sin t; small cap 2π(1 − cos t) ≈ πt² ≤ C·2πt; other cap ≈ 4π fails | the small filling is unique, as the consumer's §3.3 needs | none |
| §G4m route, the power (k+1)/k | k = 1, M^p(A) = x | x² ≤ x on [0, 1]; x = 2 gives 4 > 2 | the restriction to mass modulo p ≤ 1 is needed | none |
| §G4m route, the embedding | isometric against smooth | Nash: no owner / Whitney (Mathlib) and Tau Ceti retraction; metrics comparable on compact M, so masses change by a bounded factor | statement unaffected | C01 |
| G4e mass modulo p (seeded sample) | m = 3, p = 2; m = 2, p = 4; m = 5, p = 4 | dist(m, pℤ) = 1, 2, 1 / reduced multiplicities in (−p/2, p/2]: 1, 2, 1 (MarcheseStuvard2018 (3.6)–(3.7)) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §G4l | GeometricMeasureTheory §3.1 | yes, on main | yes: Du as a vector measure for u of locally bounded variation | none |
| §G4l | GeometricMeasureTheory §3.2 | yes, on main | yes: cutoffs and lattice operations on BV(Ω) | none |
| §G4l | GeometricMeasureTheory §3.3 | yes, on main | yes: in one dimension \|Du\|(I) is the essential variation, so a set of perimeter < 1 in an interval is null or full | the case m = 1 |
| §G4l | GeometricMeasureTheory Layer 4 | yes, on main | yes: scalar coarea, and the relative isoperimetric inequality for n ≥ 2 (Tau Ceti `TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter`) | none |
| §G4l | (not cited) reduced boundaries and the essential-boundary bound | GeometricMeasureTheory §§5.3–5.4, on main | would provide the residue-set step | C02 |
| GeometricCalculusOfVariationsDictionary §3.3 | GeometricCurrents §§G4l and G4m | yes, at this head | yes: U = M, p = 2; k = n < dim M, p = 2 | consumer, not a supplier |
| GeometricCalculusOfVariationsDictionary §3.4 | GeometricCurrents §G4m | yes, at this head | yes: B_n is open and closed in Z_n | consumer |

Downstream use: GeometricCalculusOfVariationsDictionary §3.3, ∂ : 𝐈_(n+1)(M; ℤ/2) → B_n(M; ℤ/2) is a two-sheeted covering, 5 clauses: ∂[[M]] ≡ 0, orientable or not → §G4l converse; fibre {U, U + [[M]]} → §G4l with U = M and p = 2, with §G4f's agreement of local and global congruence for finite mass and compact support; continuity and surjectivity of ∂ → §G4h; continuous local section → §G4m with k = n; [[M]] excluded from small fillings → §G4e (M²([[M]]) = vol M).
Downstream use: GeometricCalculusOfVariationsDictionary §3.4, B_n(M; ℤ/2) is the path component of 0 and is open and closed in Z_n(M; ℤ/2), 2 clauses: flat topology → §G4h; a cycle at small flat distance from a boundary is a boundary → §G4m.

- Source locators checked against the text:
  - DeLellisHirschMarcheseSpolaorStuvard2026 §12.4 (lines 2337–2346): the constancy lemma modulo p cited as [10, Theorem 7.6]; the loop, and the orientable hypersurface whose complement in a tube is orientable, give 2θ.
  - MarquesNeves2017 §3.1 and Lemma 3.2 (lines 425–454): ν_M from [2, Theorem 2.4], and isoperimetric choices with M(A_j) < ρF.
  - The seeded "Mass modulo p" against MarcheseStuvard2018 §3.1 (3.1), §3.2 (3.3) and §3.3 (3.6)–(3.7) (lines 155–233).
- Library declarations opened at the pin:
  - Mathlib `exists_embedding_euclidean_of_compact`.
  - Tau Ceti `TauCeti.exists_contMDiffOn_nearestPoint_retraction_of_injective` (compact M, finite-dimensional target), `TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter`, `TauCeti.totalVariationOn_eq_lintegral_perimeter`, `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter`, `TauCeti.variationMeasure_intCast_apply_eq_tsum` and `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter`.
  - Tau Ceti has no constancy or filling modulo p (its current constancy and flat-chain files searched).
- Cross-roadmap citations resolved:
  - GeometricMeasureTheory §§3.1–3.3, Layer 4 and §§5.3–5.4 on main.
  - GeometricCalculusOfVariationsDictionary §§3.3, 3.4 and its supplier contract for §§G4l–G4m at this head.
  - SobolevMapsBetweenManifolds on main lists Nash's theorem outside its scope.
  - Neither the main checkout, the open heads nor Tau Ceti states constancy or small fillings modulo p elsewhere.
- Automatic checks:
  - Dependency check: `depcheck: 114 roadmaps, 531 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
  - Section check: `sections: 0 finding(s) against a20f90748540`.
  - All the worker's checks passed. My own run of the full gate flagged only the three files of the pull request's own GeometricCalculusOfVariationsDictionary folder as changes outside this folder.
- Elaboration: `Suggested.lean` is unchanged and gives only the four `sorry` warnings (lines 61, 78, 103, 131). No declaration was added, so no one-tactic probe or signature comparison was due.
- Record:
  - The change is 90 insertions and 0 deletions; no heading, layer or item is removed or retitled against `a20f907`.
  - G4l and G4m are the next free ids after G4k, and no unit's fingerprint changes.
  - The diff has no hidden characters, and `metadata.toml` (with `core = true`) is unchanged.
  - The three other open pull requests that touch this folder merge cleanly with this one and add no G4l or G4m.
- Title and description, read against this head: the sentence on §G4l and §G4m (end of Layer G4; constancy, oriented and nonorientable, with its converse; small fillings with a linear mass bound) matches, and "nothing else in those folders changes" holds. Seeded sample: "Mass modulo p" and the five Checks of the new sections were checked. "Lipschitz chains", "Volume and mass" and "Filling volume" (G3a), "C^r-regular" (G4k) and the acceptance theorem lie in untouched, unaffected text.
- Filed text: none found.

Overlap check: read Varifolds, GeometricMeasureTheory and CalibratedGeometry (main), MinimalConesAndBernsteinProblem (open) and GeometricCalculusOfVariationsDictionary (this pull request). Nothing is shared. Constancy and small fillings modulo p are stated only here. Varifolds leaves Almgren–Pitts min-max outside its scope. GeometricMeasureTheory owns the BV and perimeter inputs, which are cited. CalibratedGeometry's constancy is the integral one. MinimalConesAndBernsteinProblem works with perimeter, not with currents modulo p.

Source independence: changed passages only; 6 passages (the statement, route and Checks of §§G4l and G4m) compared with 3 sources (DeLellisHirschMarcheseSpolaorStuvard2026 §12.4, MarquesNeves2017 §3.1 and Lemma 3.2, MarcheseStuvard2018 §§3.1–3.3), none shared beyond standard terms; the 4 locators the change adds go to 4 sources, one each; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §G4l is the constancy lemma modulo p that De Lellis–Hirsch–Marchese–Spolaor–Stuvard apply on nonorientable components (Section 12.4). §G4m is the isoperimetric choice of Almgren–Pitts min-max (Marques–Neves 2017, §3.1 and Lemma 3.2), through which GeometricCalculusOfVariationsDictionary builds its boundary double cover and sweepouts. This rests on those cached texts and the README.

Scope: mainstream mathematics — the added sections are the constancy theorem modulo p (De Pauw–Hardt, J. Math. Anal. Appl. 418 (2014), Theorem 7.6) and Almgren's isoperimetric lemma (Topology 1 (1962), Theorem 2.4); venues read in the bibliographies of the cached De Lellis–Hirsch–Marchese–Spolaor–Stuvard and Marques–Neves texts; no cited author is the pull request's author.

## Not verifiable

- De Pauw–Hardt 2014, Theorem 7.6: paywalled (Elsevier, DOI 10.1016/j.jmaa.2014.04.024); the sources service found no legal copy. DeLellisHirschMarcheseSpolaorStuvard2026 §12.4 cites it as the constancy lemma modulo p.
- Almgren 1962, Theorem 2.4: paywalled (Elsevier, DOI 10.1016/0040-9383(62)90016-2); the sources service found no legal copy. MarquesNeves2017 §3.1 cites it for the constant ν_M of the isoperimetric choice.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
