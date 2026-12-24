# FIX-RT-GeometricCalculusOfVariationsDictionary~2

Repair of red-team round 2. Pass a ("accepted") raised C01, N01 and N02; pass b ("needs_changes")
raised one finding, F01 (P2), and C01–C03 and N01–N03. a/C01 and b/C03 ask for the same sentence
and are settled once. Every item is applied; none is disputed.

## RT-GeometricCalculusOfVariationsDictionary~2b/F01 (P2) — applied

§G4m (`additions/mod-p-small-fillings.md`): "every T ∈ B_k(M; ℤ/p)" → "every cycle
T ∈ Z_k(M; ℤ/p) … in particular T ∈ B_k(M; ℤ/p)", hence B_k open and closed in Z_k; ν ≤ 1/2 for
k = 0; a torus Check. 3.4 cites §G4m (and MarquesNeves2018 Section 5) for that step, in its
*Needs:*, the Layer 3 Dependencies and the §G4m contract.

Witness: MarquesNeves2017 line 425–433 and MarquesNeves2018 line 1420–1426 apply the lemma to
cycles; the route of §G4m uses only ∂A ≡ ∂T = 0, never T ∈ B_k. Same pattern searched: 3.3 applies
§G4m to boundaries T − T₀, which stay covered.

## RT-GeometricCalculusOfVariationsDictionary~2a/C01, RT-GeometricCalculusOfVariationsDictionary~2b/C03 (small correction) — applied

2.3, new sentence: De Lellis–Spadaro state the condition on a bounded Lipschitz Ω itself; their
minimality on Ω gives that of 2.3 (the gluing run on Ω), and u is Dir-minimizing in the sense of
2.3 exactly when it minimizes in theirs on each bounded Lipschitz Ω′ ⋐ Ω. The converse on Ω itself
is not claimed.

## RT-GeometricCalculusOfVariationsDictionary~2a/N01 (format note) — applied

5.3: "(DeFilippisMingione2025 (1.11)₃,₄)" → "(DeFilippisMingione2025 (1.11)₃,₄, with ν = 1 and
N = 1)", as 5.2 says for (1.11)₂. DeFilippisMingione2025 line 137 has the lower bound with constant
1 and z, ξ ∈ ℝⁿ.

## RT-GeometricCalculusOfVariationsDictionary~2a/N02 (format note) — applied

Docstring of `hasDerivAt_integral_comp_innerVariation`: "of class `C¹` on `n × N` matrices" →
"of class `C¹` on the linear maps `ℝⁿ → ℝ^N` (the matrices `ℝ^(N×n)`)", the carrier
`EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin N)` of the signature. Signature unchanged.

## RT-GeometricCalculusOfVariationsDictionary~2b/C01 (small correction) — applied

Module docstring, item README 1.8: "the pushforward … which are not normal currents" → it lacks
the graph current as a defined object (the locally finite sum over a decomposition and its
independence); each term is `Distribution.exists_isIntegerRectifiable_of_bilipschitz`. 1.8 gains a
sentence naming it (with Mathlib `LipschitzOnWith.extend_real`), on its *Needs:* line and under
"From Tau Ceti"; "From Mathlib" notes 1.8.

## RT-GeometricCalculusOfVariationsDictionary~2b/C02 (small correction) — applied

1.3, decomposition bullet: "there are a countable partition of M into bounded measurable sets M_k
and Lipschitz f_i^k …" → "M splits into countably many disjoint bounded measurable pieces M_k, on
each of which f = Σ_i [[f_i^k]] for maps f_i^k with Lip(f_i^k) ≤ Lip(f), any two of which either
agree everywhere on M_k or differ at every point".

## RT-GeometricCalculusOfVariationsDictionary~2b/N01 (format note) — applied

6.2 *Needs:* gains "HarmonicMapsDictionary §4.3 (the stress–energy tensor, for the last Check)";
the Layer 6 Dependencies list gains it, and its sentence that the Check is the only use stays.
RiemannianGeometry/MinimalSurfaces §2.1, likewise used by a Check, was already on the line. A scratch
probe (§4.3 → §4.97) gives `UNRESOLVED`, so the edge is read.

## RT-GeometricCalculusOfVariationsDictionary~2b/N02 (format note) — applied differently

§G4l *Needs:* "GeometricMeasureTheory Layers 3 and 4" → "GeometricMeasureTheory §§3.1–3.3 (…, and
the one-dimensional case used for m = 1) and GeometricMeasureTheory Layer 4 (…)". §3.3 is kept
beside the suggested §§3.1–3.2: the route's case m = 1 (a set of perimeter below 1 in an interval
is null or full) is the essential variation of GeometricMeasureTheory §3.3.

## RT-GeometricCalculusOfVariationsDictionary~2b/N03 (format note) — applied

New source MarquesNeves2018 (arXiv 1803.04273, fetched; open repository), the paper Zhou2020 cites
for the double cover (Zhou2020 line 439, reference [29] at line 1818). 3.3 cites its Section 5;
3.4 cites the proof of its Claim 5.2. New `## References` entry; `sources.toml` entry with
`cited_for` 3.3 and 3.4.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §G4m for cycles, k = 0 | M = S¹, p = 2: T = δ_x; T = δ_x + δ_y at arc distance d < 1/2; M two circles, T = δ_x − δ_y across them | δ_x: every decomposition has M²(A) ≥ 1 (augmentation odd), F = 1 ≥ ν, not covered, and δ_x ∉ B_0 (G4h Check); δ_x + δ_y: F = d, S = shorter arc, M(S) = d ≤ 2d; across components: augmentation ≡ 1 on one component, F ≥ 1 ≥ ν | holds with ν ≤ 1/2, as the route now says | ν ≤ 1/2 |
| §G4m for cycles, k = 1 | flat torus ℝ²/ℤ², p = 2, γ = (ℝ/ℤ) × {0} | π(x, y) = x: π_♯∂B = ∂π_♯B = 0, π_♯A ≡ [[ℝ/ℤ]], M(A) ≥ M²(π_♯A) = 1, so F²([[γ]]) = 1 (A = [[γ]], B = 0); γ ≡ ∂S would give [[ℝ/ℤ]] ≡ 0 | the theorem holds only with ν ≤ 1 there; γ is no counterexample | new Check |
| §G4m, F = 0 and k = dim M − 1, p = 2 | T = 0; MarquesNeves2018 line 1422–1424 | S = 0; the source's ε_M, ν_M are this ν, C for T ∈ Z_n | holds | none |
| B_k open and closed in Z_k | T² with k = 1, p = 2: T₀ = 0, T = [[γ]] | F²(T − T₀) = 1; T ∉ B_1, consistent with ν ≤ 1; closedness: T in the closure has T₀ ∈ B_k with F(T − T₀) < ν, and T − T₀ ∈ Z_k (∂ additive) bounds, so T = ∂(U₀ + S) | holds | new sentence in §G4m |
| 3.4, openness of B_n in Z_n | S² (Z₁ = B₁); T² (Z₁ ⊋ B₁) | S²: B₁ = Z₁, open and closed; T²: S¹ × {0} at flat distance 1 from B₁ by the projection argument above | holds, now with a supplier | citation |
| 2.3, source's global minimality ⇒ local | Q = 1, Ω = B₁ ⊆ ℝ², u harmonic in W^(1,2)(B₁); Ω′ ⋐ Ω, v with the trace of u on ∂Ω′ | w = v on Ω′, u on Ω ∖ Ω′, trace of u on ∂Ω; Dir(u, Ω) ≤ Dir(w, Ω) and Dir(u, Ω) = Dir(u, Ω′) + Dir(u, Ω ∖ Ω′), ∂Ω′ null, give Dir(u, Ω′) ≤ Dir(v, Ω′) | holds; the restriction clause is the source's definition on Ω′ verbatim in content | new sentence |
| 1.8, each term at the pin | f = [[x]] + [[−x]] on (−1, 1), pieces (−1, 0), {0}, (0, 1) | graph map g(x) = (x, x) on (0, 1): Lipschitz √2, antilipschitz 1, volume 1 < ∞; T ω = ∫_(0,1) ω(x, x)(1, 1) dx, the segment to (1, 1), mass √2; four segments, 4√2, as the Check | hypotheses of `Distribution.exists_isIntegerRectifiable_of_bilipschitz` (global `LipschitzWith`, `MeasurableSet`, `AntilipschitzWith` on the restriction, `volume s ≠ ∞`) met | new sentence |
| 1.3, decomposition (rewording) | f = [[x]] + [[−x]] on (−1, 1) | pieces (−1, 0), {0}, (0, 1); on {0} the sheets agree, elsewhere never meet | same content as DeLellisSpadaro2015 Lemma 1.1 (a)–(b) | wording |
| 5.3 locator note | DeFilippisMingione2025 line 136–141 | lower bound H_μ^((p−2)/2)\|ξ\|² with constant 1, z, ξ ∈ ℝⁿ | holds | wording |
| 6.2 docstring carrier | n = 2, N = 1 | `EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 1)`, the 1 × 2 matrices ℝ^(N×n) | holds | wording |
| 3.3, MarquesNeves2018 Section 5 | v2 line 1397–1400, 1411–1448 | ∂ a 2-cover by constancy; Claim 5.2 lifts paths through the isoperimetric filling of small cycles; base written Z_n(M; ℤ/2), as in Zhou2020 line 151 | holds; 3.3 states B_n, and says both texts write Z_n | citation |
| §G4l *Needs:* | GeometricMeasureTheory §§3.1–3.3, Layer 4 at main | §3.1 Du as a vector measure; §3.2 lattice and truncation; §3.3 essential variation on an interval: a non-null, non-full set has \|D1_E\|(I) ≥ 1; Layer 4 opening: scalar coarea and the relative isoperimetric inequality | holds | needs line |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.8 | GeometricCurrents §§G2, G6.1; GeometricMeasureTheory §2.2 | main | yes | unchanged |
| 3.4 | GeometricCurrents §§G4e, G4h | main | yes: Z_k, B_k, flat metric F_M^p, ∂ continuous | unchanged |
| 3.4 | GeometricCurrents Layer G4 (its section G4m) | unit of this package (`additions.json`, id G4m) | yes: small cycles bound, B_k open and closed in Z_k | new; the id form waits for the unit on main, as in 3.3 |
| 3.4 | AlgebraicTopology §6.2; PolyhedralAndCubicalComplexesDictionary §4.2 | main; open head (earlier in the order) | yes | unchanged |
| 6.2 | RiemannianGeometry/MinimalSurfaces §2.1; GeometricMeasureTheory §2.2 | main | yes | unchanged |
| 6.2 | HarmonicMapsDictionary §4.3 | open head of the pull request that adds it (earlier in the order) | yes: S_u = ½\|du\|²g − u*h, for the last Check | new on the needs line |
| §G4l (addition) | GeometricMeasureTheory §§3.1–3.3 and Layer 4 | main | yes | narrowed |
| §G4m (addition) | GeometricCurrents' own G4a, G4c, G4e, G4f, G4g, G4h | main | yes: G4h defines Z_k(M; G) = {∂T = 0} | statement widened |

## Checks run

- `lake env lean packages/GeometricCalculusOfVariationsDictionary/Suggested.lean` (from the content
  checkout): exit 0, only the 8 expected `declaration uses 'sorry'` warnings (lines 101, 110, 133,
  172, 183, 221, 240, 266).
- `#check @name` for all 18 declarations, appended to a scratch copy and elaborated once: exit 0;
  every elaborated type is identical to the recorded signatures and to the README statements (only
  docstrings changed; no binder lost or changed).
- Supplier-addition check (`additions.package_problems` with the accepted plan): `0 problems`.
- Dependency check: `depcheck: 119 roadmaps, 537 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253);
  PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)` and `sections: 0 finding(s) against
  52f2ee7acee3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main)
  block)`.
- Added lines scanned for code spans split over a line end, `_{`, and process words: none.

## For the maintainer

- GeometricCurrents §G4m (the unit) now states the filling for every cycle of small flat norm,
  with B_k(M; ℤ/p) open and closed in Z_k(M; ℤ/p); its id, title and slug are unchanged, and no
  roadmap outside this package cites it yet. §G4l changed only its *Needs:* line.
- No Lean name, section id or addition id changed.
- `sources.toml`: new entry MarquesNeves2018 (arXiv 1803.04273v2, open repository, certified;
  Zhou2020 cites v1, Section 5, and the numbering cited is that of v2, the version read). No
  `needs-references.toml`.

## Beyond the filed text

- 2.3: the sentence relating De Lellis–Spadaro's minimality on Ω to the local form.
- 1.8: the sentence that each term of the graph current is an integer-rectifiable current at the
  pins.
- 3.3 and 3.4: the citations of MarquesNeves2018 Section 5.
- §G4m (addition): the cycle form, the openness and closedness of B_k in Z_k, the bound ν ≤ 1/2 for
  k = 0 and the torus Check.

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Q-valued function | 1.3 | same (only the decomposition bullet, which is not a filed clause, is reworded) |
| Graph current of a Q-valued function | 1.8 | reworded, as in the package; a sentence on the terms at the pins added |
| Dir-minimizing Q-valued map | 2.3 | same; a comparison with the source's global form added |
| Cohomological sweepout | 3.3 and 3.4 | reworded, as in the package (Z_n(M; ℤ/2)_0 read as B_n(M; ℤ/2)); 3.4's openness step now cites GeometricCurrents §G4m |
| (p,q)-ellipticity condition | 5.3 | same (locator note only) |
| Stationary point under inner variations | 6.2 | reworded, as in the package, with Check 1 corrected: N01 of the fourth design review (unchanged here); HarmonicMapsDictionary §4.3 on the *Needs:* line |
| Rules for this roadmap | whole roadmap | same (the two notions GeometricCurrents lacked are its new §§G4l–G4m; §G4m now in its form for cycles) |
