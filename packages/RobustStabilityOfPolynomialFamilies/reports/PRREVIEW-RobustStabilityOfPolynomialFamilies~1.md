# Review of RobustStabilityOfPolynomialFamilies (pull request #4789 at acc1f1f)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed (the four and eight Kharitonov patterns, the rectangles for both signs of `ω`, the Wronskian sign, the segment lemma with a degree gap, both tube lemmas, the routes of 2.4 and 3.2) and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and three format notes, none blocking. For a human: the text of BCK, which carries most of the locators, could not be read through a place the sources service accepts, so its locators and the wording and arrangement against it are unchecked; the supplier RouthHurwitzAndStablePolynomials is itself still an open pull request and must merge first.

## C01 — 2.4 cites SW Theorem 1 without saying that the source has no hypothesis `n ≥ 1`

A reader who opens SW finds Theorem 1 stated for every order `n`, with only "`a⁻ₙ ≠ 0` or `a⁺ₙ ≠ 0`", and cannot tell from the locator in 2.4 (line 324, "SW Theorem 1, which allows `0 ∈ [lo n, hi n]`") whether `n ≥ 1` is a restriction of the roadmap or a repair of the source. It is a repair: for `n = 0`, `lo 0 = -1`, `hi 0 = 1` the source's statement fails (the family contains `0`, the Kharitonov polynomials are `±1`), which is the roadmap's own second Check of 2.4. Adding to the parenthesis "stated there for every `n`; it fails for `n = 0`, see the Checks" would make the locator exact.

## C02 — Complex Hurwitz stability is defined here although RouthHurwitzAndStablePolynomials says it owns Hurwitz stability of polynomials

`IsComplexHurwitzStable` (1.1, line 69) is a general notion, of which the supplier's real predicate is the special case (the Conventions say so, and `Iff.rfl` proves it). The supplier's scope paragraph claims "Hurwitz and Schur stability of polynomials" but its 1.1 defines the predicate for `ℝ[X]` only, so a reader of the two scope sections cannot tell which roadmap owns the complex notion. Since the supplier is still an open pull request, the definition rightly stays here; one sentence in "Scope and ownership" saying that it belongs with RouthHurwitzAndStablePolynomials Layer 1 and is stated here because that roadmap defines the real case only would settle it.

## N01 — Supplier sections on `*Needs:*` lines carry no `§`

`RouthHurwitzAndStablePolynomials 1.1` (lines 191, 379; also 201) and `RouthHurwitzAndStablePolynomials 3.1` (line 315) are written without a sign, and this roadmap has sections 1.1 and 3.1 of its own, so a tool reading the line can take the id for this roadmap's. Write `RouthHurwitzAndStablePolynomials §1.1`, `RouthHurwitzAndStablePolynomials §3.1`.

## N02 — "Tau Ceti's current main branch, past the pin" (line 492) dates the text

The sentence describes the library at the time of writing rather than at the pin. "A later Tau Ceti has …" or dropping "current" keeps the warning about the name `TauCeti.IsHermiteBiehler` without the date.

## N03 — The `*Needs:*` line of 3.1 and the Dependencies paragraph of Layer 3 disagree, and the module docstring describes a catalogue

Line 438 lists "2.1 (the same argument)"; line 478 says 3.1 uses the arguments of 2.1 and 2.2. If these are reused arguments rather than prerequisites, say so outside the `*Needs:*` line; otherwise list both. Separately, the module docstring of `Suggested.lean` says the file "states suggested forms of the roadmap's definitions and theorems"; the house form is that it states the headline theorems against the pinned APIs.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | RouthHurwitzAndStablePolynomials 1.1 | yes, at the head of its open pull request | yes: stable, positive leading coefficient ⇒ `0 < p.coeff k` for `k ≤ natDegree p` | used after the sign normalisation, as the route says |
| 2.3 | RouthHurwitzAndStablePolynomials 3.1 | yes | yes: the definition of `IsPositivePair`; the copy in `Suggested.lean` is identical character for character | |
| 2.4 | RouthHurwitzAndStablePolynomials 1.1 | yes | yes, same statement | the Checks also use its 2.4 (cubic and quartic criteria), found with the inequalities quoted |

Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. The section check is unavailable in this checkout and was not run.

Overlap check: read RouthHurwitzAndStablePolynomials (the only close roadmap, open); it lists "Kharitonov's theorem on interval polynomials" as not treated and owns real Hurwitz stability, Stodola's condition, positive pairs and Hermite–Biehler, all cited here; complex Hurwitz stability is the one shared notion (C02). A search of all open and merged roadmaps for Kharitonov, boundary crossing, zero exclusion, segment lemma and interval polynomials found no other owner.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 boundary crossing | `a > b`; `a = b`; `p t = 1 - t`, `n = 0`; SW Example 2 | empty interval: first alternative vacuous; `p 1 = 0` has every `ω i` as root; Example 2 root `1/(1-(2t-1)²) ≥ 1`, top coefficient `0` at `t = 0` | true; route steps 1–4 match the two Tau Ceti lemmas' hypotheses (`degree = d` near the point, resp. `natDegree ≤ d`, `F x₀ ≠ 0`) | none |
| 1.2 axis parts, Wronskian | `X+1`; `X²+X+1`; `X-1`; `1` | `W = 1`; `(1-x²)·1-(-2x)x = 1+x²`; `-1`; `0`; `Im 1/(x-w) = Im w/‖x-w‖²`, roots of `p(iX)` have `Im w > 0` | true; sign agrees with Mathlib `wronskian a b = a b' - a' b` | none |
| 1.3 segment lemma | Example 2.5; `X+1, -X-2`; `X+1, 1`; `X³+X²+2X+1` with `q = 1` (degree gap 3); `p = q` | `-2u²+3u-2`, disc `-7`; `det = ω ≠ 0` but `δ_(1/3) = X/3`; `det = -ω`; gap case: `det = 0` at `ω = √2`, `Re P Re Q = -1`, `Im P Im Q = 0`, and `δ_(1/2) = ½(X²+2)(X+1)` | true in both directions | none |
| 2.1 families, Kharitonov polynomials | residues `(m, m+1)`, `m = 0..3`; SW (2) | each pair of positions takes all four choices; SW order is `K₁, K₃, K₄, K₂` as stated | consistent; Lean sets `{2,3},{1,2},{0,3},{0,1}` match | none |
| 2.2 rectangle | termwise min/max; `n = 0`; `ω = -1` and unordered-bounds Checks | min of Re at `lo₀, hi₂`, of Im at `lo₁, hi₃` = `K₁`; max = `K₄`; `n = 0`: `[lo 0, hi 0] × {0}`; `Im K₄(-i) = -1 < 0` | true; both Checks true | none |
| 2.3 tube lemmas | `h = X+1, g₁ = X+2, g₂ = 2, g = X/2+2`; `g = (X²+4X+5)/2`; `a = 0`; `b = 0`; mixed degrees `a-1`, `a` | points `-4 < -1`; `g(-5) = 5 > 3`, no real root; constants: `g` bounded on a half-line hence constant; top coefficient `0` or of sign `s` in each case | true; squeeze bound and root counts check in all four degree cases | none |
| 2.4 Kharitonov with degree drop (headline) | SW Example 1; `n = 0`, `[-1,1]`; `n = 1`, top `{0}`; `n = 1`, `lo = (1,0)`, `hi = (2,1)`; `n = 1`, `lo = (-1,-1)`, `hi = (1,1)` | `120 < 1840`, `60 < 2000`, `5140 < 20976`, `3256 < 11400`; both negative controls give stable `K_j` and member `0`; `1, 1+X, 2, 2+X` stable and family stable; `K₂ = -1+X` unstable, member `0` unstable | true; steps 1–5 checked (`K_j ↦ -K_(5-j)`; signs via Stodola; step 5 Wronskian `φ·hi 1·H(ω)`) | none |
| 3.1 complex boxes, rectangles | `c_k iᵏ` for `k % 4 = 0..3`; `ω ≥ 0` and `ω ≤ 0`; real bounds | Re: `a, -b, -a, b`; Im: `b, a, -b, -a`; minimisers give `({2,3},{1,2})` and `({1,2},{2,3})`, maximisers the complements; all eight `(S,T)` recomputed and equal to the table and to the Lean file; real bounds give `K₁..K₄` and `K₂,K₁,K₄,K₃` | true | none |
| 3.2 eight-polynomial theorem (headline) | the Check with `lo = (-2-2i, -2)`, `hi = (-1-2i, -2+i)`; `n = 0` | positive four: `Re(c₀ conj c₁) = 2, 2, 2, 2`; negative: `4, 4, 0, …` with root `-i`; `n = 0`: nonzero constants | true; route checked (degree exactly `n`, axis parts shared pairwise as polynomials) | none |

- Downstream use: Kharitonov's theorem (2.4), 6 clauses: Hurwitz stability → RouthHurwitzAndStablePolynomials 1.1 (copied definition); interval family → 2.1; Kharitonov polynomials → 2.1; `n ≥ 1` → statement; ordered bounds → statement; top interval not `{0}` → statement. All in `Suggested.lean`.
- Downstream use: the eight-polynomial theorem (3.2), 5 clauses: complex stability → 1.1; complex family and the eight vertices → 3.1; ordered bounds and leading box without `0` → statement. All in `Suggested.lean`.
- Source locators checked against the text: 9 in SW (Lemma 2, Lemma 4, Corollaries 1 and 2, Theorem 1, Examples 1 and 2, display (2), Section 4; SW lines 113–122, 139–141, 153–170, 193–234, 285–321, 329–358, 361–399); 0 in BCK.
- Library declarations opened at the pins: 16, all found with the stated hypotheses (`Polynomial.eventually_rel_roots_norm_sub_lt` in `TauCeti/Analysis/Polynomial/ContinuityOfRoots/Basic.lean`, `TauCeti.eventually_exists_isRoot_norm_sub_lt` in `…/Approximation.lean`, `Polynomial.wronskian`, `wronskianBilin`, `wronskian_add_left`, `Splits.eval_eq_prod_roots`, `Splits.eval_derivative`, `IsAlgClosed.splits`, `Complex.mem_reProdIm`, `Polynomial.degreeLE`, `intermediate_value_Icc`, `Polynomial.card_roots'`, `isEquivalent_atBot_lead`, `eventually_atBot_not_isRoot`, `Convex`, `Complex.reProdIm`). No declaration on Hurwitz stability or Kharitonov exists in either pinned library.
- Cross-roadmap citations resolved: 6 (supplier 1.1 definition and Stodola, 2.4 cubic and quartic, 3.1, 3.2), at the head of the supplier's open pull request.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; no `set_option`, no sorry'd data; all 12 definitions have bodies. One-tactic probes (`simp` with the definitions) on the two convexity statements, the two vertex-membership statements and `eval_ofReal_mul_I` did not close; `IsHurwitzStable p ↔ IsComplexHurwitzStable (p.map _)` is `Iff.rfl`, as the Conventions say, and is not a declaration of the file. Elaborated signatures compared with the README: no lost binder, generality equal.
- External formalisation: the PaperLib file named in the README was opened; `rotRealPart`, `rotImagPartNeg`, `wronskian_rot_eval_pos` (hypothesis `0 < natDegree`) and `isComplexHurwitzStable_iff_hermiteBiehler` are there as described.
- Automatic checks: all passed at this head; the pull request changes nothing outside the folder; `metadata.toml` has `topic = "math.OC"` and no `core` key, as for a control-theory roadmap.
- Filed text: none found.
- Pull request text: 15 theorems, 12 definitions, the supplier dependency and the list of targets agree with the head.

Source independence: 8 passages compared with 1 source (SW), none shared; largest share BCK, 22 of 32 source mentions; contents compared with SW Sections 2–4: independent; BCK's text and table of contents could not be read, so neither wording nor arrangement was compared with it.

Research link: Kharitonov (1978) for interval polynomials and its complex extension; the degree-drop case as in Hernandez–Dormido (1996) and Stefan–Welters–Elsinger (2025), whose Wronskian proof the routes follow; rests on the README's citations and on SW, which was read.

Scope: mainstream mathematics — Kharitonov, Differ. Uravn. 14(11), 1978 (journal page read); Bhattacharyya–Chapellat–Keel, Prentice Hall PTR, 1995 (library record); Hernandez–Dormido, IEEE Trans. Automat. Control 41(7), 1996 (SW's bibliography). SW is an unpublished arXiv preprint; no cited author matches the pull request's author.

## Not verifiable

- Every BCK locator (Theorems 1.4, 1.6, 1.8, 5.1, 5.2, 6.1; Property 1.2; Lemmas 1.1, 2.3, 2.4, 2.8, 5.1, 5.2; (2.44), (2.47), (5.2), (5.9)–(5.10), (5.17)–(5.20); Example 2.5; §§2.5–2.6, 5.2, 5.5, 5.8; Figure 5.3) and the statements about what BCK assumes ("for `p, q` of equal degree", "stable polynomials of equal degree", "its proof there is sketched"): the sources service does not accept the chapter host as an author's page, and no other legal copy was found. The mathematics of 1.3, 2.3, 3.1 and 3.2 was checked independently of the source.
- The RealRooted declarations and the body of PaperLib's `IsComplexHurwitzStable` and `interlacingWronskian` (other files than the one opened).
- That a later Tau Ceti has `TauCeti.IsHermiteBiehler`: not at the pin, where the name is absent, as the README says.
- The section check: unavailable in this checkout.

## Source issues

- **Error** in SW at Theorem 1 and Corollary 1, printed pages 4 and 7: the source says the theorem holds for every order `n`, and that for `n = 0` stable Kharitonov polynomials with positive upper bound force a positive lower bound; it should be assumed that `n ≥ 1` (for `n = 0` with bounds `-1, 1` the family contains the zero polynomial); affects a stated result.
- **Misprint** in SW at Corollary 1, printed page 7: the source says the lower bounds `a⁻ⱼ` are positive "for all i"; it should be for all `j = 0, …, n - 1`; affects nothing.
- **Misprint** in SW at reference [2], printed page 10: the source says the 1929 Proc. R. Soc. paper on stability of small motions is by Alexander and Jolly; it should be Frazer and Duncan, as its own footnote 4 on page 5 says; affects nothing.

## For the human reviewers

- Not tested: BCK carries 22 of the README's 32 source mentions and its text could not be read; wording and arrangement were compared with SW only. The README gives the chapters at a Texas A&M address under `spb/books/robustcontrol/`.
- Licence: `axisRe`, `axisIm` and `wronskian_axisRe_axisIm_pos` restate, in another shape, `rotRealPart`, `rotImagPartNeg` and `wronskian_rot_eval_pos` of google-deepmind/formal-papers (`PaperLib/Analysis/Complex/FrankRouthHurwitz/HermiteBiehler.lean`, Apache-2.0); the README says so at lines 508–526.
- The supplier RouthHurwitzAndStablePolynomials is an open pull request by the same author and is not yet in the merge order; this roadmap cannot merge before it.
- Not tested: the README says 1.3 and 2.3 weaken the hypotheses of BCK's lemmas; the README's proofs were checked, BCK's own hypotheses were not read.
