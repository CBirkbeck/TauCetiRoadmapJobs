# Review of ExpanderWalksAndCodes (pull request #3017 at 12749b4)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check of the three layers was recomputed (degenerate parameters included) and none fails; the locators into Hoory–Linial–Wigderson and Spielman agree with the texts, and the five supplier roadmaps, all on main now, state what is cited. There are three small corrections and three format notes, none blocking. Three of the five sources (Chung, Healy, Vadhan) could not be read legally here, so their locators are unverified; that, and whether the decoding theorem of 3.2 is within the project's rule on algorithms, are left to the human reviewers.

## C01 — The three-corrections Check of 3.2 gives the decoding radius of the repetition code of length 36 as 36; it is 18

In the last Check of 3.2 (line 565) the inner code is "the repetition code of length `36` (radius `36`)". The hypothesis on `g` is `2 d(w, c₀) < δ₀ D = 36`, that is `d < 18`, and the example depends on it: a left vertex with `18` errors out of `36` is left unchanged because `18` is not below the radius. The preceding Check writes "radius `4`" for `D = 8` in the same sense. With radius `36` every word would be corrected at once and the example would not need three corrections. Write "(radius `18`)". The rest of the Check is right: `E Eᵀ` has eigenvalues `0, 2, 128`, `σ₂ = 8√2 ≤ 12`, the weights are `36, 18, 0`, and `2 (3/4)ʲ < 1` first at `j = 3`.

## C02 — The scope section names no owner for the Ramanujan constructions and does not place 1.2 and 2.4 beside ExpanderGraphs, which are both on main

"Not treated here: constructions and existence of Ramanujan graphs, interlacing families, two-lifts and the Kesten–McKay law" (line 624) reads as if nobody owns these. RamanujanGraphs on main owns them (its Layers 1–3 and 5.2), and ExpanderGraphs on main has the two nearest neighbours of this roadmap's statements: its 3.1 (connected `(q + 1)`-regular Ramanujan graphs form an expander family, through `k − θ₂ ≥ (√q − 1)²`) beside 1.2 here, and its 2.3 (diameter bounded through the isoperimetric constant) beside Chung's bound in 2.4. The scope section of ExpanderGraphs already says that ExpanderWalksAndCodes owns 1.2 and 2.4, so there is no second owner; only this README is silent. Two bullets under "Left to other roadmaps" would do: RamanujanGraphs for interlacing families, `2`-lifts, existence of bipartite Ramanujan graphs and the Kesten–McKay law; ExpanderGraphs for edge expansion, the Cheeger inequality, Ramanujan families as expander families (3.1) and the diameter bound by the isoperimetric constant (2.3), with one clause each saying how 1.2 and 2.4 differ.

## C03 — The description presents the five suppliers as pull requests; all five are on main

The paragraph "**Builds on** (declared dependencies …)" links ExpanderConstructions, ExpanderCodes, GraphSpectra, SpectralGraphBounds and IharaZetaFunction by pull-request address. Each of the five is a roadmap on main, and the sections and declarations the README cites are there as cited (table under "Verified sound"). The description would be right with the suppliers named as roadmaps on main; it could also name ExpanderGraphs and RamanujanGraphs as the neighbours of C02.

## N01 — The K₉ Check of 3.2 reports a machine enumeration

"Over all `1 091 059` error patterns of weight at most `4` … two corrections always suffice" (line 557) is the theorem at `j = 1` for the two maps `g` named, so it adds a run of a program and no mathematics. The count itself is right (`∑_{k ≤ 4} C(72, k)`). The sentence could go, or say "by the theorem".

## N02 — "by another contributor" in the scope section is about authorship

Line 593, "From GraphSpectra, by another contributor, it uses …": who wrote a supplier is not part of the roadmap. "From GraphSpectra it uses …" says the same mathematics.

## N03 — The Check of 2.1 uses ExpanderConstructions 2.1, which the needs line of 2.1 does not list

The first Check of 2.1 compares the walk with `rotationPower` of ExpanderConstructions 2.1; the *Needs:* line of 2.1 and the Dependencies of Layer 2 name only 1.1–1.2 and 4.1. Add "ExpanderConstructions 2.1 (used by the Check only)".

## Questions for the author

- In 2.3, which constant does Healy's Theorem 1 state in the exponent? My recollection of the published version (Comput. Complexity 17, 2008) is `ε²(1 − λ)k/4`; the README states `/36` and attributes the route to Healy's Lemmas 15 and 16. I could not read ECCC TR06-058 revision 1 (the host is not one the sources service accepts, and the journal version is paywalled). If the source's constant is better than `36`, the citation should say that the theorem is cited for its form and that `36` is what the route written here gives; the statement with `36` is true either way (I rederived it from 1.1: `r = ε(1 − λ)/18`, sum-zero part at most `4r/(1 − λ)`, parallel factor at most `exp(r μ_i + 9r²/(1 − λ))`).
- In 2.4, "which gives `(k/A)ᵐ > n − 1` as the condition in the unnormalized form" (line 377): is `A` Chung's symbol, or a misreading of `λ` in a scanned copy? I could not open the paper (the AMS pages returned an error to the sources service). The README defines no `A` in 2.4, and in 2.1 `A` is the matrix `adjCount R`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 contraction `‖M x‖ ≤ λ(R)‖x‖`, `∑ x = 0` | `K₄`; `x = 𝟙`; non-involutive map on 2 vertices; `d = 0`; `n ≤ 1` | `K₄`: `M x = −x/3`, equality; `𝟙`: `4 > 4/9`; non-involutive: `λ = 0`, `M x = (a, a)`; `d = 0`: `M = 0` | true; both negative controls fail as stated | none |
| 1.2 `d λ(R) ≤ 2√q` (connected, not bipartite) | `n = 1`; `q = 0`; `2K₄`; `K₃,₃`; Petersen; Paley 13 | `2K₄`: `3 > 2.83`; `K₃,₃`: `3 > 2.83`; Petersen `2 ≤ 2.83`; Paley `A² + A − 3I = 3J`, `2.30 ≤ 4.47`; `q = 0` vacuous (`d ≥ 2 > 0`) | true; route's case `|θᵢ| = q + 1` gives `d ≤ 2√q ≤ q + 1 < d` | none |
| 1.2 `σ₂ ≤ 2√q` (connected bipartite) | `|U| ≤ 1`; star `K_(2,1)`; `2K₃,₃`; `3`-cube; `6`-cube with `U` by parity of 5 coordinates | `|U| ≤ 1`: `0`; star: `σ₂ = 0 = θ₂`; `2K₃,₃`: `3 > 2.83`; `3`-cube `1`; `6`-cube: two `Q₅`, `σ₂ = 5 > 4.47`, 32 edges inside sides | true; all three hypotheses needed | none |
| 2.1 walks, transfer count | `K₄`, `t = 2`; one marked time | `36` walks, `12` closed; `|B| dᵗ` from `𝟙ᵀA = d𝟙ᵀ` | true | N03 |
| 2.2 hitting, index sets | `t = 0`; `n = 0`; `d = 0`; `λ > 1`; complete graph with loops; Petersen outer cycle; `C₆`; `K = ∅`; non-involutive | `t = 0`: `|B| = |B|`; loops: `μ^|K| n^(t+1)` both; Petersen `20 ≤ 31.25`; `C₆`: `12 = 12`, with `1/2`: `9 < 12`; `K = ∅`: `12 > 3`; non-involutive `2 > 1` | true; `‖P_B Mʲ P_B‖ ≤ μ + λ(1 − μ)` rederived | none |
| 2.2 hitting, sequences | `t = 0`; complete graph with loops | `√(μ₀μ₀) n = |B 0|`; `∏ μ_i · n^(t+1) = ∏ |B i|` | true | none |
| 2.3 Chernoff bound | `t = 0`, `λ` arbitrary; `ε = 0`; `ε > 1`; `λ ≥ 1`; `ε = −1`; `C₆` parity functions; non-involutive | `t = 0`: `μ/(μ + ε) ≤ 1 − ε ≤ e^(−ε²/36)`; exponent `9kr²/(1 − λ) − rεk = −ε²(1 − λ)k/36`; `C₆`: `1/2 > e⁻¹` with `λ₂`; `4 > 4e^(−1/54)`; `2 > 2e^(−1/288)` | true with `36`; source constant not read | question |
| 2.4 Tanner's bound | `K₄` one vertex; `P = ∅`; `n = 0`; non-involutive | `3(1/9 + 2/9) = 1`; `P = ∅`: `1 ≤ 0` false; non-involutive `1 ≤ 1/2` false | true with `d ≥ 1`, involutive | none |
| 2.4 Chung's bound | `m = 0`; `n = 1`; `K₄`, `m = 1, 2`; Petersen | `m = 0` forces `n ≤ 1`; `K₄`: `m = 1` gives `1`, not `< 1`, no closed walk; `m = 2`: `(A²) ∈ {2, 3}`; Petersen `576 < 729` at `m = 6`, `288 > 243` at `5` | true; strictness needed | question |
| 3.1 sharp mixing lemma | `D = 0`; `n = 1`; double cover of `K₄`, `S = T` of size 2 | `D = 0`: `0 ≤ 0`; `K₄`: `|2 − 3| = 1 = 1·√(2·½·2·½)`; weak bound `2` | true; `e − Dst/n = xᵀBy` uses both row and column sums | none |
| 3.1 distance bound | `K₄` cover, even-weight code; `K₅` cover; `ε = 2`; `δ₀ = −2`; no right vertex | `(2/3)(1/3)·12/(2/3) = 4 =` least weight; `K₅`: `10/3` vs weight `4`; `ε = 2`: `−3 > −4`; `δ₀ = −2`: `4 > 1`; non-bijective `2 < 6` | true; `(1 − a)(1 − b) ≤ (1 − √(ab))²` | none |
| 3.2 decoding | `D = 0`; `δ₀ = 0`; `≤` radius on repetition code of length 2; `K₉` cover; the `n = 18`, `D = 36` matrix | `δ₀ = 0`: one step gives `1 ≠ c`; `K₉`: budget `72/18 = 4`, `j = 1`; `n = 18`: `E Eᵀ` eigenvalues `0, 2, 128`, weights `36, 18, 0`, `j = 3`; `σ₂(R⁻¹) = σ₂(R)` by transpose | true; radius in the last Check is `18` | C01 |
| Lean file against README | all 10 theorems, 11 definitions | elaborates, `sorry` the only warning; 6 one-tactic closers close none; 7 copied definitions identical to main's | agree in generality (`card U` for `n`, `#K − 1` with `K.Nonempty`) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ExpanderConstructions 1.1 (symmetry, row sums) | yes, main | yes | API item in prose, involutive `R` |
| 1.1 | ExpanderConstructions 1.2 (contraction) | yes, main | yes | API item, involutive `R` |
| 1.2 | ExpanderConstructions 1.3 `card_mul_secondEigenvalue_eq` | yes, main | yes | `n ≥ 2`, `adjCount R = G.adjMatrix ℝ` |
| 1.2 | ExpanderCodes 1.1, 1.3 `secondSingularValue_eq_adjEigenvalues` | yes, main | yes | `n ≥ 2`, no bijectivity needed |
| 1.2 | IharaZetaFunction 5.3 `IsRamanujan` | yes, main | yes | copied definition identical |
| 1.2 | GraphSpectra 3.2 `IsRegularOfDegree.largestEigenvalue_eq`, `Connected.perronFrobenius` | yes, main | yes | declared under its nested `SimpleGraph` namespace |
| 1.2 | GraphSpectra 3.7 `Connected.isBipartite_iff_smallestEigenvalue_eq` | yes, main | yes | connected, `k`-regular, Mathlib's `IsBipartite` |
| 1.2 | GraphSpectra 2.6 `adjSpectrum_petersenGraph`, `adjSpectrum_hypercube` | yes, main | yes | Checks only |
| 1.2 | SpectralGraphBounds 1.3 `abs_adjEigenvalues_le` | yes, main | yes | `[Nonempty V]` |
| 2.1 | ExpanderConstructions 1.1; 2.1 `rotationPower` | yes, main | yes | 2.1 used by a Check, not in the needs line (N03) |
| 2.3, Layer 1–2 Examples | ExpanderConstructions 4.1 `zigZagFamily_spec` | yes, main | yes | `λ ≤ 1/2` |
| 3.1 | ExpanderCodes 1.1 (`‖Bᵀx‖ ≤ σ₂‖x‖`), 2.1, 1.2, 3.1 | yes, main | yes | 1.2 and 3.1 for comparison |
| 3.1, Scope | SpectralGraphBounds 4.1 | yes, main | yes | has the factors `(1 − s/n)(1 − t/n)` for simple regular graphs |
| 3.2 | ExpanderCodes 3.2 `card_le_of_card_image_fst_le` | yes, main | yes | `[DecidableEq P]`, `[Nonempty P]`, bijective, `0 < δ₀` as the contract says |
| Conventions, Layer 3 Examples | ExpanderCodes 1.4, 4.1 | yes, main | yes | |
| Scope | SpectralGraphBounds 1.1, 5.2; MarkovChainMixing 6.4 | yes, main | yes | 6.4 is the Chebyshev route |

- Source locators checked against the text: 9 in Hoory–Linial–Wigderson (§2.4 p. 455, HLW line 834; Thm 3.6, Lemmas 3.7–3.8 p. 462, lines 1187–1203; Thms 3.10, 3.11 p. 463, lines 1246–1257; remark p. 464, line 1264; Thms 4.14, 4.15 p. 477, lines 2023, 2047; proof p. 478, line 2051) and 5 in Spielman (Thm 29.4.1 pp. 239–240, Spielman line 9455; §29.5 p. 240, line 9485; Lemma 29.5.1 pp. 240–241, line 9501; Lemma 29.5.2, Thm 29.5.3 p. 241, lines 9522, 9531). All agree.
- Library declarations opened at the branch's pins: 15 Mathlib names (among them `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`, `Analysis/InnerProductSpace/Rayleigh.lean`; `LinearMap.singularValues_of_finrank_le`; `Real.exp_bound'`; `SimpleGraph.IsBipartite`) and 4 Tau Ceti names (`LinearMap.singularValues_adjoint` and the two eigenbasis lemmas in `Analysis/InnerProductSpace/SingularValues.lean`; `TauCeti.LinearCode`). The 4 Tau Ceti names also exist at the pin of main, which is newer than the branch's.
- Cross-roadmap citations resolved: 16 rows above, all on main; the four GraphSpectra names reported as found nowhere are declared inside that file's `SimpleGraph` namespace.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. The branch merges with main without conflict; no file outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10). `#check` types compared with the README: the five definitions whose types lack `Fintype`/`DecidableEq` binders (`tannerCode`, `walk`, the three corrections) do not need them. One-tactic probe (`simp`, `rfl`, `simp_all`, `positivity`, `aesop`, `norm_num` with the definitions unfolded): no theorem closes.
- Headline theorems (README summary): hitting, Healy's bound, decoding, Ramanujan constants, with the sequence form, the distance bound, Tanner's and Chung's bounds; all ten are stated in `Suggested.lean`, none through a stand-in.
- Downstream use: hitting bound, 6 clauses: rotation map and `λ(R)` → ExpanderConstructions 1.1–1.2 (copied); involutive → hypothesis; walk → 2.1; density, index set → Mathlib `Finset`; bound → 2.2. Downstream use: decoding, 7 clauses: bijection `R`, `σ₂` → ExpanderCodes 1.1; Tanner code → ExpanderCodes 2.1; inner code → Tau Ceti `TauCeti.LinearCode`; local map `g` with strict radius → 3.2; corrections → 3.2 definitions; distance → Mathlib `hammingDist`; iteration count → 3.2. Downstream use: Ramanujan constant, 5 clauses: `IsRamanujan` → IharaZetaFunction 5.3; connected, not bipartite → Mathlib; realization by `R` → ExpanderConstructions 1.3; `d λ(R)` → ExpanderConstructions 1.2; bound → 1.2. Each is in `Suggested.lean` and elaborates as written.
- Overlap check: read ExpanderCodes, RamanujanGraphs, ExpanderConstructions, ExpanderGraphs, SpectralGraphBounds, GraphSpectra (and ExpanderGraphsPartII, MarkovChainMixing); nothing shared. Ramanujan property → spectral parameter of rotation maps, walks, Tanner's and Chung's bounds, sharp bipartite mixing, decoding: this roadmap (ExpanderGraphs' scope says so for 1.2 and 2.4); weak bipartite mixing, distance `δ₀(δ₀ − ε)`, edge-set lemma: ExpanderCodes; Ramanujan families as expander families: ExpanderGraphs 3.1; existence, lifts, Kesten–McKay: RamanujanGraphs. No second copy on main.

Source independence: 14 passages compared with 2 sources (Hoory–Linial–Wigderson, Spielman), none shared; largest share Hoory–Linial–Wigderson, 9 of about 27 locators; contents compared with Hoory–Linial–Wigderson: independent (its §2.4, §3.1–3.2 and §4.6 feed parts of Layers 1 and 2 in another grouping, Layer 3 comes from Spielman Ch. 29); Chung, Healy and Vadhan could not be read.

Research link: Layer 2 states the hitting and Chernoff bounds for expander walks of Ajtai–Komlós–Szemerédi and Healy (2006) and Chung's diameter bound (1989); Layer 3 the distance and decoding of Zémor-type Tanner codes as presented by Spielman (2025 draft); rests on the README's references and on Hoory–Linial–Wigderson (2006) §3 and Spielman Ch. 29 as read.

## Not verifiable

- Chung, *Diameters and eigenvalues*, Theorem 1, p. 188 (2.4): the AMS pages refused the sources service; no other legal copy found.
- Healy, ECCC TR06-058 revision 1, Theorem 1, (1)–(3), Lemmas 15–16, Remark 17 (2.3): the ECCC host is not accepted by the sources service; the journal version is paywalled.
- Vadhan, *Pseudorandomness*, Theorem 4.17, Claim 4.21, pp. 93–98 (2.2): the author's page was refused by the sources service (its address was not recognised as the author's).
- The mathematics of 2.2, 2.3 and 2.4 was rederived from 1.1 without these texts; only the locators and the attributions are unverified.

## Source issues

- **Error** in Spielman at §29.5, p. 240: the source says the local decoder returns a codeword whenever the word is within `δ₀d/2` of it, inclusive; it should be strictly less than `δ₀d/2`, since two codewords at distance `δ₀d` have a common word at exactly that distance from both; affects a stated result.
- **Gap** in Spielman at Lemma 29.5.2 and Theorem 29.5.3, p. 241: the source says the shrinking lemma for a `V`-step after a `U`-step gives convergence of the alternation; it should also give the `U`-step after a `V`-step, by Lemma 29.5.1 with the sides exchanged; affects the proof.
- **Misprint** in Spielman at Theorem 29.5.3, proof, p. 241: the source says each vertex of `S` meets at least `δd/2` edges in error; it should be `δ₀d/2`; affects nothing.

## For the human reviewers

- Scope: 3.2 states the convergence of an alternating decoder as a theorem on iterated maps (`README.md` 3.2, lines 501–513); ExpanderCodes on main lists "decoding procedures" as outside its scope. Whether this is within the rule against algorithms is yours.
- Licence: Spielman's book is cited from an unpublished draft (April 2, 2025) on the author's page; Healy is cited from an ECCC revision, a host the sources service does not classify.
- Not tested: the texts of Chung, Healy and Vadhan could not be read, so wording and locators in 2.2 (Vadhan), 2.3 and 2.4 (Chung) were not compared with them; the source with the largest share, Hoory–Linial–Wigderson, was read.
