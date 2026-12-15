# Review of ExpanderWalksAndCodes (pull request #3017 at d70a9b1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check was recomputed at this head, with the degenerate parameters; none fails. The Tau Ceti declarations that replace the former copies exist at the pin with the hypotheses the README gives, and the suppliers on main state what is cited. There are three small corrections and three format notes, none blocking; two of the corrections and two of the notes were raised by the previous review and are still open. Healy's and Chung's texts could not be read legally, so their locators are unverified; that, and whether 3.2 falls under the rule on algorithms, are left to the human reviewers.

## C01 — The three-corrections Check of 3.2 still gives the radius of the repetition code of length 36 as 36; it is 18

In the last Check of 3.2 (line 575) the inner code is "the repetition code of length `36` (radius `36`)". The hypothesis on `g` is `2 d(w, c₀) < δ₀ D = 36`, that is `d < 18`, and the preceding Check writes "radius `4`" for `D = 8` in that sense. The example depends on the value: the two left vertices with `18` errors out of `36` are left unchanged by the first correction only because `18` is not below the radius. Simulating the Check with the strict radius `18` and `g` the identity outside it gives the weights `36, 18, 0` that the Check states; with `36` the map `g` is not even defined on those words. Write "(radius `18`)". (Raised by the previous review; unchanged at this head.)

## C02 — The scope section still lists the constructions of Ramanujan graphs as "not treated" although RamanujanGraphs on main owns them, and does not place 1.2 and 2.4 beside ExpanderGraphs

"Not treated here: constructions and existence of Ramanujan graphs, interlacing families, two-lifts and the Kesten–McKay law" (line 637) tells a reader that nobody states these. RamanujanGraphs on main does (its Layers 1–3 and 5.2). ExpanderGraphs on main has the two nearest neighbours of this roadmap's statements: its 3.1 (Ramanujan graphs are expanders) beside 1.2 here, and its 2.3 (diameter through the isoperimetric constant) beside Chung's bound in 2.4; its own scope section already says that ExpanderWalksAndCodes owns 1.2 and 2.4, so there is one owner for each object and only this README is silent. Two bullets under "Left to other roadmaps" would do, one for each roadmap, with a clause saying how 1.2 and 2.4 differ; the four items then leave the "Not treated" list. (Raised by the previous review; unchanged at this head.)

## C03 — In 2.4, the condition quoted from Chung, `(k/A)ᵐ > n − 1`, uses two symbols the README does not define there, and `A` is a matrix everywhere else

The sentence "which gives `(k/A)ᵐ > n − 1` as the condition in the unnormalized form" (line 384) cannot be read against the rest of the section: `k` is a tuple of ports in the same sentence (`k : Fin m → P`), and `A` is the matrix `adjCount R` in 2.1 and in the route of Chung's bound three paragraphs below. The condition meant is `(d/θ)ᵐ > n − 1` with `θ = d λ` the largest absolute value of an adjacency eigenvalue other than `d`, which is `(n − 1)λᵐ < 1`. Write it with the README's own letters, or say what the two letters stand for in the source. I could not open Chung's paper, so I do not know which symbols it prints.

## N01 — The K₉ Check of 3.2 still reports a machine enumeration

"Over all `1 091 059` error patterns of weight at most `4` … two corrections always suffice" (line 567) is the theorem at `j = 1` for the two maps named; it records a run of a program and adds no mathematics. The count is right (`1 + 72 + 2556 + 59640 + 1028790`). The sentence could go, or say "by the theorem".

## N02 — "by another contributor" in the scope section is about authorship

Line 607, "From GraphSpectra, by another contributor, it uses …": who wrote a supplier is not part of the roadmap. "From GraphSpectra it uses …" says the same.

## N03 — Three dependency lines do not match what their sections use

The statement of Chung's bound in 2.4 uses `walk` and its identification with `TauCeti.rotationPower` from 2.1, and the needs line of 2.4 lists only §1.1. The Examples of Layer 1 cite ExpanderConstructions 4.1, which the Dependencies of Layer 1 omit, while the Dependencies of Layer 2 list 4.1 for "an Example" that Layer 2 does not have (only the Check of 2.3 uses it).

## Questions for the author

- In 2.3, which constant does Healy's Theorem 1 print in the exponent? The README states `/36` and attributes the route to Healy's Lemmas 15 and 16. I could not read ECCC TR06-058 revision 1 (its host is not one the sources service can classify, and the journal version is paywalled). If the source's constant differs from `36`, the citation should say that the theorem is cited for its form and that `36` is what the route written here gives. The statement with `36` is true either way: I rederived it from 1.1 (sum-zero part at most `2r/(1 − √λ) ≤ 4r/(1 − λ)`, parallel factor at most `1 + rμ_i + r² + 8r²/(1 − λ)`, exponent `9kr²/(1 − λ) − rεk = −ε²(1 − λ)k/36` at `r = ε(1 − λ)/18`).

## Verified sound

Previous review (at 12749b4, accepted, no finding): C01 not repaired (line 575, "radius `36`"); C02 not repaired (line 637); C03 repaired (the description now reads "Builds on (roadmaps on main and the Tau Ceti library …)"); N01 not repaired (line 567); N02 not repaired (line 607); N03 moot (2.1 now uses `TauCeti.rotationPower` in its text and lists it in its needs line).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 contraction (Tau Ceti `norm_toLp_normAdj_mulVec_le`) | `K₄`; `x = 𝟙`; non-involutive map on 2 vertices | `K₄`: `Mx = −x/3`, equality; `𝟙`: `4 > 4/9`; non-involutive: `xᵀMx = a² − a² = 0`, `Mx = (a, a)` | true; pin lemma has `hR` involutive and `∑ x = 0` | none |
| 1.2 `d λ(R) ≤ 2√q` | `n = 1`; `q = 0`; `2K₄`; `K₃,₃`; Petersen; Paley 13 | `2K₄`: `3 > 2.83`; `K₃,₃`: `3 > 2.83`; Petersen `2 ≤ 2.83`; Paley: `A² + A − 3I = 3J` from srg(13,6,2,3), `2.30 ≤ 4.47`; `q = 0`: `d ≥ 2`, vacuous | true; case `|θᵢ| = q + 1 < d` gives `d ≤ 2√q ≤ q + 1` | none |
| 1.2 `σ₂ ≤ 2√q` | `|U| ≤ 1`; `q = 0` (one edge); `2K₃,₃`; `3`-cube; `6`-cube split by parity of 5 coordinates | `|U| ≤ 1`: `0`; `2K₃,₃`: spectrum count `2 + 8 + 2 = 12`, `3 > 2.83`; `3`-cube `1`; `6`-cube: two `Q₅`, `5 > 4.47`, 32 edges inside the sides | true; each hypothesis needed | none |
| 2.1 `walk`, transfer count | `K₄`, `t = 2`; last vertex against `rotationPower` | `36` walks, `12` closed (`(A²)_vv = 3`); last vertex equals first component of `rotationPower`, proved by induction and elaborated | true | none |
| 2.2 hitting, index sets | `t = 0`; `λ > 1`; complete graph with loops; Petersen outer cycle; `C₆`; `K = ∅`; non-involutive | loops: `μ^|K| n^(t+1)` both sides; Petersen `20 ≤ 31.25`; `C₆`: `12 = 12`, with `1/2`: `9 < 12`; `K = ∅`: `12 > 3`; non-involutive `2 > 1` | true; `λ ≤ μ + λ(1 − μ)` iff `λ ≤ 1` | none |
| 2.2 hitting, sequences | `t = 0`; complete graph with loops | `√(μ₀μ₀) n = |B 0|`; `∏ μ_i · n^(t+1) = ∏ |B i|`; `‖𝟙_(B 0)‖‖𝟙_(B t)‖ = n√(μ₀μ_t)` | true | none |
| 2.3 Chernoff bound | `ε = 0`; `ε > 1`; `λ ≥ 1`; `ε = −1` on `K₄`; `C₆` parity functions; non-involutive | exponent `9kr²/(1 − λ) − rεk = −ε²(1 − λ)k/36`; `4 > 4e^(−1/54)`; `1/2 > e⁻¹`; `2 > 2e^(−1/288)`; Petersen `ε²k/108` | true with `36`; Healy's constant not read | question |
| 2.4 Tanner's bound | `K₄` one vertex; `P = ∅`; `λ > 1`; non-involutive | `3(1/9 + 2/9) = 1`; `P = ∅`: `1 ≤ 0` false; non-involutive `1 ≤ 1/2` false; right side increasing in `λ²` since `1 − s/n ≥ 0` | true with ports, involutive | none |
| 2.4 Chung's bound | `m = 0`; `n = 1`; `K₄`, `m = 1, 2`; Petersen; `λ = 2` | `m = 0` forces `n ≤ 1`; `K₄`: `m = 1` gives `1`, not `< 1`; `m = 2`: `(A²) ∈ {2, 3}`; Petersen `288 > 243`, `576 < 729`; `‖e_v − u‖² = 1 − 1/n` | true; strictness needed | C03, N03 |
| 3.1 sharp mixing lemma | `D = 0` with `|U| ≠ |V|`; double cover of `K₄`, `S = T` of size 2 | `D = 0`: matrix `0`, `σ₂ = 0`, `0 ≤ 0`; `K₄`: `|2 − 3| = 1 = 1·√(2·½·2·½)`; weak bound `2` | true | none |
| 3.1 distance bound | `K₄` cover (the `3`-cube), even-weight code; `K₅` cover; `ε = 2`; `δ₀ = −2`; no right vertex | `(2/3)(1/3)·12/(2/3) = 4 =` girth; cycle space dimension `12 − 8 + 1 = 5`; `K₅`: `10/3`, `5/2`, least weight `4`; `−3 > −4`; `4 > 1`; `2 < 6` | true | none |
| 3.2 decoding | `D = 0`; `δ₀ = 0`; `≤` radius on length 2; `K₉` cover; the `n = 18`, `D = 36` matrix | `K₉`: budget `72/18 = 4`, `j = 1`; `n = 18`: row and column sums `36`, `E Eᵀ(E Eᵀ − 2)(E Eᵀ − 128) = 0` exactly, trace `140`; simulated weights `36, 18, 0` with radius `18`; `(27/64)·2 < 1 < (9/16)·2` | true; the Check's "radius `36`" is `18` | C01 |
| Lean file against README | 10 theorems, 8 definitions | elaborates, `sorry` the only warning (10); one-tactic probe closes none; 4 copied definitions identical to main's | same generality (`card U` for `n`, `#K − 1` with `K.Nonempty`, `[Nonempty P]` for `d ≥ 1`) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ExpanderConstructions 1.2 (contraction, API item) | yes, main | yes | realised by Tau Ceti `norm_toLp_normAdj_mulVec_le` at the pin |
| 1.2 | ExpanderConstructions 1.3 `card_mul_secondEigenvalue_eq` | yes, main | yes | `n ≥ 2`, `adjCount R = G.adjMatrix ℝ`, `R` not assumed involutive |
| 1.2 | ExpanderCodes 1.1; 1.3 `secondSingularValue_eq_adjEigenvalues` | yes, main | yes | `card U ≥ 2`, no bijectivity; the route treats `card U ≤ 1` apart |
| 1.2 | IharaZetaFunction 5.3 `IsRamanujan` | yes, main | yes | copied definition identical |
| 1.2 | GraphSpectra 3.7 `Connected.isBipartite_iff_smallestEigenvalue_eq` | yes, main | yes | declared in that file's nested `SimpleGraph` namespace; `[Nonempty V]`, connected, `k`-regular |
| 1.2 Checks | GraphSpectra 2.6 `adjSpectrum_petersenGraph`, `adjSpectrum_hypercube` | yes, main | yes | Checks only |
| Layer 1 Examples, 2.3 Check | ExpanderConstructions 4.1 `zigZagFamily_spec` | yes, main | yes | `λ(H) ≤ 1/4` gives `λ(G_n) ≤ 1/2` |
| 3.1 | ExpanderCodes 1.1 (`‖Bᵀx‖ ≤ σ₂‖x‖`, prose), 1.2, 2.1, 3.1 | yes, main | yes | 1.2 and 3.1 for comparison; 1.2 has `√(|S||T|)` |
| 3.1, Scope | SpectralGraphBounds 4.1 | yes, main | yes | has the factors `(1 − s/n)(1 − t/n)` for simple regular graphs |
| 3.2 | ExpanderCodes 3.2 `card_le_of_card_image_fst_le` | yes, main | yes | bijective, `D ≥ 1`, `δ₀ > 0`, `ε ≤ δ₀/3`, `|S| ≤ δ₀n/9`; `T` defined with "at least `δ₀D/2`" |
| Conventions, Layer 3 Examples | ExpanderCodes 1.4, 4.1 | yes, main | yes | 1.4 needs `R` involutive |
| Scope | SpectralGraphBounds 1.1, 1.3, 5.2; GraphSpectra 3.2; MarkovChainMixing 6.4 | yes, main | yes | comparison only |

- Source locators checked against the text: 3 in Vadhan (Theorem 4.17 p. 93, Vadhan line 495; Claim 4.21 p. 97, line 624; last display p. 98, lines 646–651, which has the factor `µ` and the exponent `t − 1`); 9 in Hoory–Linial–Wigderson (§2.4 p. 455, HLW line 836; Theorem 3.6, Lemmas 3.7–3.8 p. 462, lines 1187–1203; Theorems 3.10, 3.11 p. 463, lines 1246–1250; remark p. 464, line 1264; Theorems 4.14, 4.15 p. 477, lines 2023, 2047; proof p. 478); 5 in Spielman (Theorem 29.4.1 pp. 239–240, Spielman line 9455; §29.5 p. 240, line 9485; Lemma 29.5.1, line 9501; Lemma 29.5.2 and Theorem 29.5.3 p. 241, lines 9522, 9531). All agree.
- Library declarations opened at the pins: 21 Tau Ceti names (`RotationMap/Basic.lean`, `Spectral.lean`, `Power.lean`; `SimpleGraph/AdjMatrix/Eigenvalues.lean`, `PerronFrobenius.lean`; `InformationTheory/Coding/Basic.lean`; `Analysis/InnerProductSpace/SingularValues.lean`), each with the hypotheses the contracts give; 20 Mathlib names in the files the contracts name (`Real.exp_bound'` at `n = 2` gives `1 + x + 3x²/4`). The pinned Tau Ceti has no biadjacency matrix, Tanner code, Ramanujan property, hitting or Chernoff bound for rotation maps.
- Cross-roadmap citations resolved: 12 rows above, all on main.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. `#check` types compared with the README: the five definitions whose types lack `Fintype`/`DecidableEq` binders (`tannerCode`, `walk`, the three corrections) do not use them. One-tactic probe (`simp`, `rfl`, `simp_all`, `norm_num`, the same after unfolding the copied definitions): no theorem closes.
- Headline theorems (README summary): hitting, Healy's bound, decoding, the Ramanujan constants, with the sequence form, the distance bound, Tanner's and Chung's bounds and the sharp mixing lemma; all ten are in `Suggested.lean`, none through a stand-in.
- Downstream use: hitting bound, 6 clauses: rotation map, `λ(R)` → Tau Ceti `TauCeti.secondEigenvalue`; involutive → hypothesis; walk → 2.1; density, set of times → Mathlib `Finset`; `λ(R) ≤ λ` → hypothesis; bound → 2.2. Downstream use: decoding, 7 clauses: bijection, `σ₂` → ExpanderCodes 1.1 (copied); Tanner code → ExpanderCodes 2.1 (copied); inner code → Tau Ceti `TauCeti.LinearCode`; map `g` with strict radius → 3.2; corrections → 3.2; distance → Mathlib `hammingDist`; number of steps → 3.2. Downstream use: Ramanujan constant, 5 clauses: `IsRamanujan` → IharaZetaFunction 5.3 (copied); connected, not bipartite → Mathlib; realization → Tau Ceti `TauCeti.adjCount`; `d λ(R)` → Tau Ceti; bound → 1.2. Each elaborates as written.
- Overlap check: read ExpanderCodes, ExpanderConstructions, ExpanderGraphs, RamanujanGraphs; nothing shared. Decoding: this roadmap (ExpanderCodes lists it outside its scope); 1.2 and 2.4: this roadmap (ExpanderGraphs' scope says so); weak bipartite mixing, distance `δ₀(δ₀ − ε)`, edge-set lemma: ExpanderCodes; existence, lifts, Kesten–McKay: RamanujanGraphs (C02). Ownership against the open pull requests was searched by object (hitting, Chernoff, Tanner, Chung): no other owner.

Source independence: 13 passages compared with 3 sources (Vadhan, Hoory–Linial–Wigderson, Spielman), none shared; largest share Hoory–Linial–Wigderson, 9 of about 27 locators; contents compared with Hoory–Linial–Wigderson: independent (its §2.4, §§3.1–3.2 and §4.6 feed parts of Layers 1 and 2 in another grouping, Layer 3 comes from Spielman Ch. 29); Healy (7 locators) and Chung could not be read.

Research link: Layer 2 states the hitting and Chernoff bounds for expander walks (Ajtai–Komlós–Szemerédi; Healy 2006) and Chung's diameter bound (1989); Layer 3 the distance and decoding of Zémor-type Tanner codes as in Spielman's 2025 draft; rests on the README's references and on Vadhan Ch. 4, Hoory–Linial–Wigderson §3 and Spielman Ch. 29 as read.

## Not verifiable

- Chung, *Diameters and eigenvalues*, Theorem 1, p. 188, and its proof pp. 188–189 (2.4): the AMS pages refuse the sources service (HTTP 403), by DOI and by direct address; no other legal copy found.
- Healy, ECCC TR06-058 revision 1, Theorem 1 p. 3 and p. 13, (1)–(3) p. 14, Lemmas 15–16, Remark 17 (2.1, 2.3): the ECCC host is in no licence class of the sources service; the journal version is paywalled.
- The mathematics of 2.3 and 2.4 was rederived from 1.1 without these texts; only the locators and attributions are unverified.

## Source issues

- **Error** in Spielman at §29.5, p. 240: the source says the local decoder returns a codeword whenever the word is within `δ₀d/2` of it, inclusive; it should be strictly less than `δ₀d/2`, since two codewords at distance `δ₀d` share a word at that distance from both; affects a stated result.
- **Gap** in Spielman at Lemma 29.5.2 and Theorem 29.5.3, p. 241: the source says the shrinking lemma for a `V`-step after a `U`-step gives convergence of the alternation; it should also treat the `U`-step after a `V`-step, by Lemma 29.5.1 with the sides exchanged; affects the proof.
- **Misprint** in Spielman at Theorem 29.5.3, proof, p. 241: the source says each vertex of `S` meets at least `δd/2` edges in error; it should be `δ₀d/2`; affects nothing.

## For the human reviewers

- Scope: 3.2 states the convergence of an alternating decoder as a theorem on iterated maps (`TauCetiRoadmap/ExpanderWalksAndCodes/README.md`, lines 511–523); ExpanderCodes on main lists decoding procedures outside its scope. Whether this is within the rule against algorithms is yours.
- Licence: Spielman's book is cited from an unpublished draft (April 2, 2025) on the author's page; Healy is cited from an ECCC revision, on a host the sources service does not classify.
- Not tested: Healy (7 locators, the second largest share) and Chung could not be read, so the wording and locators of 2.3 and of Chung's bound in 2.4 were not compared with them; the source with the largest share, Hoory–Linial–Wigderson, was read.
