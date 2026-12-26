# Review of GeometricCurrents (pull request #8626 at 70ef20c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 90 changed lines since `a20f907`. Accepted with no finding: the constancy theorem modulo p (§G4l, with its nonorientable case and its converse) and small fillings modulo p on a compact manifold (§G4m) were recomputed and are true as stated, their five Checks compute correctly, they end Layer G4 under the next free ids, and they state what GeometricCalculusOfVariationsDictionary §§3.3–3.4 cite them for. The head is the one the previous review read, so its two small corrections and three format notes stand: the route of §G4m asks for an isometric embedding of M (Nash's theorem, owned by no roadmap) where a smooth embedding suffices, and the *Needs:* lines leave out inputs the routes and a Check use. None blocks, and nothing is left for a human to decide.

## C01 — The route of §G4m embeds M isometrically in a Euclidean space, which is Nash's theorem and owned by no roadmap; a smooth embedding suffices

An implementer who follows the route is sent to Nash's isometric embedding theorem, which the pinned libraries lack and no roadmap plans (SobolevMapsBetweenManifolds lists it outside its scope). The argument does not need isometry. Mathlib's `exists_embedding_euclidean_of_compact` (`Mathlib/Geometry/Manifold/WhitneyEmbedding.lean`) gives a smooth closed embedding of the compact M with injective differential, and Tau Ceti's `TauCeti.exists_contMDiffOn_nearestPoint_retraction_of_injective` (`TauCeti/Geometry/Manifold/TubularNeighborhood/NearestPoint.lean`) gives the smooth nearest-point retraction on a neighbourhood of its image. On compact M the Riemannian metric and the one the embedding induces are comparable, so masses of k- and (k + 1)-currents change by factors depending only on M and k, which C and ν absorb.

The smallest change is in the route of §G4m (line 1349): replace "a Euclidean space ℝᴸ containing M isometrically" by a Euclidean space into which M embeds smoothly, add a clause that the two metrics on M are comparable so that masses change by a bounded factor, and name the Tau Ceti retraction where the route says "the nearest-point retraction of a tubular neighbourhood".

## C02 — The *Needs:* lines of §§G4l and G4m leave out inputs that their routes and a Check use

In §G4l the route passes from "jumps that are not multiples of p have total Hᵐ⁻¹-measure at most ‖A‖(K)" to "each residue set {φ ≡ r mod p} then has perimeter less than ε". That step bounds a perimeter by Hᵐ⁻¹ of the essential boundary and uses the structure of the reduced boundaries of the integer superlevel sets of φ. These are GeometricMeasureTheory §§5.3 and 5.4 (the bound is Tau Ceti's `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter`, the integer layers `TauCeti.variationMeasure_intCast_apply_eq_tsum`). The *Needs:* line (line 1320) cites only §§3.1–3.3 and Layer 4, which state neither. In §G4m the route pushes the filling forward under the retraction with the Lip^(k+1) mass bound, which is G2's, and the second Check uses §G4l ("which differ by [[S¹]] as G4l says"); the *Needs:* line (line 1361) names neither.

Adding "GeometricMeasureTheory §§5.3 and 5.4" to the first line and "G2, G4l" to the second (G4l marked as used by the Check only, if preferred) would show these inputs to a reader and to the scheduler. None creates a cycle: GeometricMeasureTheory is already a supplier, and G2 and G4l precede G4m.

## N01 — In the Checks of §G4l the letter c names both the arc of G4f and the integer of the theorem

The first Check writes "its boundary in M is −2[[c]]" and then "2c ≡ 0 mod 3 forces c ≡ 0"; the second writes "−4[[c]]" and then "the case c = p/2" (lines 1325–1333). Calling the integer "the constant of the theorem" in these Checks would remove the clash.

## N02 — The References list has no entry for three works that the new sections cite

De Pauw–Hardt (J. Math. Anal. Appl. 418, 2014), De Lellis–Hirsch–Marchese–Spolaor–Stuvard (*Fine structure of the singular set of area-minimizing hypersurfaces modulo p*) and Almgren (Topology 1, 1962) are cited in §§G4l–G4m and not listed under References; the Marques–Neves entry names only §2.1, not the Section 3.1 that §G4m cites. A supplier addition may append these entries.

## N03 — Untouched text: the *Needs:* line of G6.2 names its GeometricMeasureTheory inputs only in prose

In `TauCetiRoadmap/GeometricCurrents/README.md`, G6.2 (line 1537), "GMT finite-perimeter structure and coarea" stands for sections of GeometricMeasureTheory (its Layers 4 and 5); writing them with the roadmap's full name and section signs would let a reader and the scheduling tools find them. This is on text the pull request does not touch and is for a separate pull request.

## Previous findings

The previous review, made at this same head, had no finding. Its remarks are unchanged at this head and are carried: C01 ("ℝᴸ containing M isometrically", not repaired), C02 (the two *Needs:* lines, not repaired), N01–N03 (not repaired). None blocked then or blocks now.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| §G4l, top-degree congruence | R = θ[[B]], top degree so B = 0 in decompositions | F_K^(p,loc)(θ[[B]]) = ∫_K dist(θ, pℤ) / zero iff θ ≡ 0 mod p a.e. | class = multiplicity mod p a.e. | none |
| §G4l, oriented case | U = S², p = 3; U = (0,1), p = 2 | classes c[[U]]: 3; 2 / H₂(S²; ℤ/3): 3; locally constant mod 2: 2 | agrees | none |
| §G4l, nonorientable case | ℝP², p = 2, 3, 4 | 2, 1, 2 classes / H₂(ℝP²; ℤ/p) = ℤ/gcd(2,p): 2, 1, 2 | agrees | none |
| §G4l, independence of orientation | flip on A; p = 4, c = 2 and c = 1 | 2c[[A]] = 4[[A]] ≡ 0 / 2[[A]]: reduced multiplicity 2 ≠ 0 | c = 1 excluded by 2c ≡ 0 | none |
| §G4l, connectedness | two disjoint discs, c₁ ≠ c₂ | cycle mod p / not c[[U]] | hypothesis needed, present | none |
| §G4l, converse | section of the orientation line bundle, zero set Σ | det TΣ ⊗ L ≅ L, so Σ orientable; both sides induce the same orientation: ∂ = ±2c[[Σ]] | ≡ 0 iff 2c ≡ 0 | none |
| §G4l route, boundary of φ[[B]] | ∂R − p(A′ + ∂B′) = A + ∂B₁ | ∂(R − B₁ − pB′) = pA′ + A, finite mass on B ⋐ U | φ ∈ BV(B), integer valued | none |
| §G4l route, residue sets | jump a → b at x | x on the essential boundary of a residue set iff a ≢ b mod p; then A has nonzero multiplicity at x | perimeter < ε; uses GeometricMeasureTheory §§5.3–5.4 | C02 |
| §G4l route, m = 1 and m ≥ 2 | perimeter < ε < 1 in an interval; relative isoperimetric on a ball | perimeter is an integer, so 0 / min(\|E\|, \|B∖E\|) ≤ (Cε)^(m/(m−1)), p residue sets | one residue fills B | none |
| §G4l route, θ ≡ φ off {β₁ ≠ 0} | integer β₁ | \|{β₁ ≠ 0} ∩ B\| ≤ ‖B₁‖(K) < ε | holds | none |
| §G4l Check 1 | open Möbius band, p = 2, 3 | ∂ = −2[[arc]]: 0 mod 2; dist(2, 3ℤ) = 1 mod 3; 2c ≡ 0 mod 3 gives c ≡ 0 | true | N01 |
| §G4l Check 2 | p = 4, 2T | multiplicity 2 ∈ (−2, 2]; M⁴ = 2·area; ∂ = −4[[arc]] ≡ 0 | true, c = p/2 | N01 |
| §G4m, decomposition | T₀ − pQ = A + ∂B | M(A) + M(B) < 2F^p(T); ∂A ≡ ∂T = 0; class of B integral mod p since ∂B ≡ T − A | holds | none |
| §G4m, k = 0 | ν ≤ 1/2; δ_x on connected M | M(A) < 1 forces A = 0, S = B, C = 2 / δ_x: augmentation 1 forces M(A) ≥ 1, F^p ≥ 1 > ν | consistent; Check 1 true | none |
| §G4m, k ≥ 1 | S = filling of A + B | M^p(S) ≤ C′M^p(A)^((k+1)/k) + M(B) ≤ C′M(A) + M(B) < 2 max(C′, 1) F^p(T) | linear bound | none |
| §G4m, the power | k = 1, x = M^p(A) | x² ≤ x on [0, 1]; x = 2: 4 > 2 | restriction to mass ≤ 1 needed, present | none |
| §G4m, open and closed | F^p(T − ∂U₀) < ν | T = ∂(U₀ + S); a limit of boundaries is within ν of one | holds | none |
| §G4m Check 2 | S¹, p = 2, d < 1 | F² ≤ d (short arc); mass < 1 forces A = 0, odd set bounded by {x, y}: ≥ min(d, 2π − d) = d; 2π − d > Cd iff (C + 1)d < 2π | true | C02 |
| §G4m Check 3 | flat torus, γ, p = 2 | F² ≤ 1 (A = γ); π♯A ≡ [[ℝ/ℤ]] gives M(A) ≥ 1; ∂π♯S = 0 ≢ [[ℝ/ℤ]] | true; ν ≤ 1 | none |
| §G4m route, embedding | isometric / smooth | Nash: no owner / Mathlib Whitney and Tau Ceti retraction, metrics comparable on compact M | statement unaffected | C01 |
| G4e mass modulo p (seeded sample, cited by both sections) | m = 3, p = 2; m = 2, p = 4; m = 5, p = 4 | dist(m, pℤ) = 1, 2, 1 / reduced multiplicity in (−p/2, p/2]: 1, 2, 1 | agrees with MarcheseStuvard2018 (3.6)–(3.7) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §G4l | GeometricMeasureTheory §3.1 | yes, on main | yes: Du as a vector measure for u of locally bounded variation | none |
| §G4l | GeometricMeasureTheory §3.2 | yes, on main | yes: operations on BV(Ω) | none |
| §G4l | GeometricMeasureTheory §3.3 | yes, on main | yes: \|Du\|(I) is the essential variation; atoms are the jumps | the case m = 1 |
| §G4l | GeometricMeasureTheory Layer 4 | yes, on main | yes: scalar coarea and the relative isoperimetric inequality on balls for n ≥ 2 (stated in the layer's opening, with no section of its own) | none |
| §G4l | (not cited) reduced-boundary structure and the essential-boundary bound | GeometricMeasureTheory §§5.3–5.4, on main | would provide the residue-set step | C02 |
| GeometricCalculusOfVariationsDictionary §3.3 | GeometricCurrents §§G4l and G4m | yes, at this head | yes: U = M, p = 2, with the converse; k = n, p = 2 | consumer |
| GeometricCalculusOfVariationsDictionary §3.4 | GeometricCurrents §G4m | yes, at this head | yes: B_n open and closed in Z_n | consumer |

Downstream use: GeometricCalculusOfVariationsDictionary §3.3, ∂ : 𝐈_(n+1)(M; ℤ/2) → B_n(M; ℤ/2) is a two-sheeted covering, 5 clauses: ∂[[M]] ≡ 0 → §G4l converse; fibre {U, U + [[M]]} → §G4l with U = M, p = 2; continuity and surjectivity → §G4h; local section → §G4m with k = n; [[M]] excluded from small fillings → §G4e.
Downstream use: GeometricCalculusOfVariationsDictionary §3.4, B_n(M; ℤ/2) open and closed in Z_n(M; ℤ/2), 2 clauses: flat topology → §G4h; cycle near a boundary is a boundary → §G4m.

- Source locators checked against the text: 3. DeLellisHirschMarcheseSpolaorStuvard (arXiv 2201.10204v2) §12.4, lines 2337–2346 (constancy lemma modulo p cited as its [10, Theorem 7.6], loop argument giving 2θ) and line 2418 (De Pauw–Hardt, J. Math. Anal. Appl. 418 (2014)); MarquesNeves2017 §3.1 and Lemma 3.2, lines 425–454 (ν from its [2, Theorem 2.4], isoperimetric choices with a linear bound) and line 1350 (Almgren, Topology 1962); MarcheseStuvard2018 (3.1), (3.3), (3.6)–(3.7), lines 158–232. Each locator of the new sections is one the consumer's README gives.
- Library declarations opened at the pin: Mathlib `exists_embedding_euclidean_of_compact`; Tau Ceti `TauCeti.exists_contMDiffOn_nearestPoint_retraction_of_injective`, `TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter`, `TauCeti.variationMeasure_intCast_apply_eq_tsum`, `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter`. Tau Ceti has no constancy or filling modulo p.
- Cross-roadmap citations resolved: GeometricMeasureTheory §§3.1–3.3, Layer 4, §§5.3–5.4 on main; GeometricCalculusOfVariationsDictionary §§3.3, 3.4 and its supplier contract at this head; a search of main and the open heads finds constancy and small fillings modulo p stated nowhere else.
- Automatic checks: `depcheck: 157 roadmaps, 814 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line); `sections: 0 finding(s) against a20f90748540`; all the worker's checks passed; nothing changed outside the two folders of the pull request.
- Elaboration: `Suggested.lean` is unchanged; `sorry` warnings at lines 61, 78, 103, 131 only. No declaration added, so no probe or signature comparison was due.
- Record: 90 insertions, 0 deletions; no heading, layer or item removed or retitled; G4l and G4m follow G4k; no fingerprint changes; no hidden characters, HTML or links in the added lines; no list line added; `metadata.toml` (`core = true`) unchanged; the three other open pull requests touching the folder merge cleanly and add no G4l or G4m.
- Title and description against this head: the sentence on §§G4l–G4m and "nothing else in those folders changes" hold. Seeded sample: "Mass modulo p" and the Checks of the new sections checked; "Lipschitz chains", "Volume and mass", "Filling volume", "C^r-regular" and the acceptance theorem lie in untouched, unaffected text.
- Filed text: none found.

Overlap check: read Varifolds, GeometricMeasureTheory and CalibratedGeometry (main), MinimalConesAndBernsteinProblem (open) and GeometricCalculusOfVariationsDictionary (this pull request); nothing shared. GeometricMeasureTheory owns the BV and perimeter inputs, which are cited; G1 and G2 of this roadmap own real and integral constancy, of which §G4l is not a consequence.

Source independence: changed passages only; 6 passages (statement, route and Checks of §§G4l and G4m) compared with 3 sources (the fine-structure paper §12.4, MarquesNeves2017 §3.1 and Lemma 3.2, MarcheseStuvard2018 §3), none shared beyond standard terms; the 4 locators the change adds go to 4 sources, one each; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §G4l is the constancy lemma modulo p that De Lellis–Hirsch–Marchese–Spolaor–Stuvard apply on nonorientable components (Section 12.4). §G4m is the isoperimetric choice of Almgren–Pitts min-max (Marques–Neves 2017, §3.1 and Lemma 3.2), through which GeometricCalculusOfVariationsDictionary builds its boundary double cover. Rests on those cached texts and the README.

Scope: mainstream mathematics — the added sections are the constancy theorem modulo p (De Pauw–Hardt, J. Math. Anal. Appl. 418 (2014), Theorem 7.6) and Almgren's isoperimetric lemma (Topology 1 (1962), Theorem 2.4); venues read in the bibliographies of the cached De Lellis–Hirsch–Marchese–Spolaor–Stuvard and Marques–Neves texts; no cited author is the pull request's author.

## Not verifiable

- De Pauw–Hardt 2014, Theorem 7.6: the text is not in the sources cache and is behind the publisher's paywall; checked only through the fine-structure paper's §12.4, which cites it as the constancy lemma modulo p.
- Almgren 1962, Theorem 2.4: likewise not readable; checked only through MarquesNeves2017 §3.1, which cites it for the constant of the isoperimetric choice.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
