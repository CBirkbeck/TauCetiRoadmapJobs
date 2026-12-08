# Review of RouthHurwitzAndStablePolynomials (pull request #4688 at f0f1abc)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. Every theorem was recomputed on degenerate and small cases (degrees 0 and 1, the zero polynomial, roots on the imaginary axis, the empty matrix), and the two determinant identities were tested exactly. There are two small corrections and four format notes, none blocking. Most locators point into Gantmacher's book and one into Meinsma's article, neither of which could be read from a legal copy, so those locators are unverified; that, the two links to third-party copies in the References, and the declared overlap with public Lean formalisations are left to the human reviewers.

## C01 — The identity of 1.3 holds for every `k`, so the hypothesis `k < n` restricts it for no reason

An implementer who needs `Δ_(k+1)(p) = a₁ Δ_k(routhReduce p)` at `k ≥ n` (for instance to say that both sides vanish beyond the degree) cannot get it from the statement of 1.3 (README line 146) or from `hurwitzDeterminant_routhReduce` (`Suggested.lean`, the hypothesis `hk` on line 95), although the route given, a row operation followed by an expansion along the first column, never uses `k < n`. Exact rational arithmetic on 2,411 random polynomials of degree 1 to 6 with `a₀ a₁ ≠ 0` gave equality for every `k` from `0` to `n + 3`, with no failure. The hypothesis `n ≥ 1` is needed: for the constant `5`, `Δ₁ = 0` while `a₁ Δ₀ = 5`.

The smallest change would be to drop `k < n` in both places; if it is kept on purpose, a clause saying that it is not needed would do.

## C02 — Holtz's Theorem 1 does not state the positive-pair form for which 3.2 cites it

A reader who opens Holtz at Theorem 1 (cited in 3.2, README line 337) finds another condition: the polynomials `p(−x²)` and `x q(−x²)` have simple real interlacing roots, together with a sign condition at one point of the right half-plane. The form used here (simple negative interlacing roots, the largest a root of the even part, and a sign condition) appears as the reformulation that opens the proof of Theorem 2, with `p(0) q(0) > 0` where the roadmap has the product of the leading coefficients; the two agree for such root patterns. Holtz also has no hypothesis on the degree.

Citing "Holtz, Theorem 1, in the form given at the start of the proof of Theorem 2" would make the locator exact.

## N01 — Some `*Needs:*` lines and the supplier contracts do not match

1.3 uses `routhReduce` of 1.2 (the Dependencies paragraph of Layer 1 says so) but its `*Needs:*` line lists only Mathlib. Six Mathlib declarations in `*Needs:*` lines are absent from "From Mathlib": `Matrix.det_succ_row_zero` (2.3), `List.signVariations_cons_cons_of_ne_zero` (2.2), `Matrix.inv_def`, `RingHom.map_adjugate`, `RingHom.map_det`, `Matrix.exists_mulVec_eq_zero_iff` (5.2). All six exist at the pin.

## N02 — The Lean section comment for Layer 2 has another title

`Suggested.lean` line 100 reads "Layer 2: Hurwitz determinants"; the README's Layer 2 is "the Routh–Hurwitz theorem".

## N03 — One sentence of Scope describes a moving state

"Tau Ceti's current main branch, past the pin, has common interlacing …" (README lines 520–523) will not stay true as written. Neither `TauCeti.CommonlyInterlaced` nor `TauCeti.IsHermiteBiehler` occurs at the pinned Tau Ceti. The sentence would be timeless as "the positive pairs of Layer 3 are neither common interlacing of real-rooted families nor the Hermite–Biehler class of entire functions".

## N04 — The module docstring names eight headlines; the file states seventeen theorems

The other nine (Stodola's condition, the determinant identity of 1.3, the two Stieltjes reductions, the three low-degree criteria, the Möbius transfer, the matrix Stodola condition) are intermediate targets. None closes by one tactic, so none is padding; a clause in the docstring saying that they are stated as intermediate targets would tell a reader which are the acceptance tests.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Stodola | `X²+3X+2`; `−X−1`; constant `c>0`; `X²+1` | coefficients 1,3,2 all >0; `a₀=−1` excluded by hypothesis; `c>0`; `X²+1` positive coefficients, roots `±i`, not stable | true; converse rightly not claimed | none |
| 1.2 Routh step | `a₀X+a₁`; `X³+2X²+3X+1`; `(X+1)(X²+1)`; `(X−1)(X²+1)`; `(X+1)(X²+1)²`; `X²+1` | `q=a₁`; `q=2X²+(5/2)X+1`; `q=X²+1`, left 1=0+1; `q=−X²−1`, right 1=0+1; `q=(X²+1)²`, axis multiset kept; `a₁=0` returns `p`, degree 2 | true; route checked step by step (axis roots independent of `t`, root sum `−a₁/((1−t)a₀)`) | none |
| 1.3 `Δ_(k+1)(p)=a₁Δ_k(q)` | `X³+2X²+3X+1`; 2,411 random rational cases, `k=0..n+3`; constant 5 | 5=2·(5/2) twice, Δ₁=2·1; 0 failures for `k<n` and 0 for `n≤k≤n+3`; constant: 0 against 5 | true; `k<n` unused, `n≥1` needed | C01 |
| 2.1 Routh–Hurwitz | `X²+3X+2`; `X³+X²+X+1`; `X⁴+X³+X²+X+1`; constant `c>0` | Δ=3,6 stable; Δ=1,0,0 roots `±i`; Δ=1,0,−1,−1 two right roots; no condition, stable | true in both directions | none |
| 2.2 Routh's count | `X³−X²+2X+1`; `2X³+X²+X+1`; zero polynomial; `X⁴+…+1` | Δ=−1,−3,−3, list 1,−1,3,1, 2 changes, 2 right roots; Δ=1,−1,−1, list 2,1,−1,1, 2 and 2; list `[0]`, 0=0; excluded, Δ₂=0 | true | none |
| 2.3 Orlando | `n=0,1,2`; 60 exact cases for each `n≤6`, with repeated, zero and opposite roots | `n=0`: 1=1 twice; `n=1`: Δ₀=1, Δ₁=−a₀z₁; `n=2`: Δ₁=−a₀(z₁+z₂); all exact cases equal | true, including `n−1` truncated at `n=0` | none |
| 2.3 route, `Δₙ(F)=Δₙ₋₁(f)f(−w)` | signs and index shifts by hand | row combination gives `(−1)ⁿf(−w)` in column `n`, cofactor sign `(−1)ⁿ`; remaining block `a₀Δₙ₋₁(f)`; exponent `n(n−1)/2+n=n(n+1)/2` | consistent | none |
| 2.4 low degrees | `(X²+X+1)²`; fifth cyclotomic; `X³+X²+X+1`; quartic with `a₂,a₃<0` | 8<12 stable; 2>1 not stable; `a₀a₃=a₁a₂` fails strictly; `a₃Δ₂=Δ₃+a₁²a₄>0` forces Δ₂<0, so `a₂>0` is needed | true | none |
| 3.1 positive pair | `(X+2,3)`; `(2X+1,X+3)`; `(1,0)`; `(X+1,X+1)` | N=1 root −2 of `h`; N=2 roots −3 (`g`), −1/2 (`h`); product 0; equal roots not strictly increasing | definition fixes the pattern; degree count `⌈N/2⌉,⌊N/2⌋` forced | none |
| 3.1 reductions | `h=aX+b`, `g` constant; `b=0`; `g=0`; `h=g=1`; `h=g` | `ag>0∧ab>0` on both sides; root 0 not negative against `r=0`; `c=0` and product 0; pair positive but `(1,0)` not, hence `deg h≥1`; both false | true | none |
| 3.2 Hermite–Biehler | degree 1; `X²+1`; `X²−3X+2`; `X³+2X²+3X+1`; constant | both sides `a₀a₁>0`; `g=0` not a pair, not stable; product −3<0, not stable; pair with roots −3, −1/2, stable; constant stable, `(a₀,0)` not a pair | true; route's parity bookkeeping checked for even and odd `n` | C02 (locator) |
| 4.1 Möbius transfer | `X−1/2`; `X+2`; `X−1`; 0; constant; `X²+bX+c` | `X/2+3/2` root −3; `3X−1` root 1/3; transform 2 but `p(1)=0`; both sides false; both true; `(1+b+c)X²+2(1−c)X+(1−b+c)`, giving `|c|<1`, `|b|<1+c` | true | none |
| 4.2 Schur–Cohn | `X−1/2`; `X−2`; `X²+i/2`; `a₀X+b`; constant | `G=(3/4)X`; `2<1` fails; `G=(3/4)X²`; `G=(|a₀|²−|b|²)X`, constant transform; excluded | true; transform nonzero when `|p(0)|<|a₀|` | none |
| 5.1 matrix forms | empty matrix; `(a)`; rotation generator | charpoly 1, spectrum empty, no condition; `Δ₁=−a`; `X²+1`, `Δ₁=0` | true | none |
| 5.2 Cayley | `(1/2)`; `(2)`; `(1)`; empty | `B=(−3)`; `B=(3)`; `A−1` singular; determinant 1, both sides hold | true; `(1−μ)Av=−(1+μ)v` rechecked | none |
| Copied `IsHurwitz`, `IsSchurStable` | bodies beside LinearSystemsAndControl `Suggested.lean` | identical bodies; fully qualified names differ by namespace | agrees | none |

- Downstream use: Routh–Hurwitz criterion (README Summary), 5 clauses: real polynomial → Mathlib `Polynomial ℝ`; `a₀>0` → `Polynomial.leadingCoeff`; stability → 1.1; `Δ_k` → 1.3; range `1..n` → `Polynomial.natDegree`.
- Downstream use: matrix criterion for LinearSystemsAndControl's Hurwitz matrices (README Summary and Scope), 4 clauses: real matrix → Mathlib; Hurwitz → LinearSystemsAndControl 5.1 (copied); characteristic polynomial → `Matrix.charpoly`; `Δ_k` → 1.3.
- Downstream use: Schur–Cohn reduction (README Summary), 5 clauses: complex polynomial → Mathlib; degree ≥ 1 → `natDegree`; disc stability → 4.1; `|p(0)|<|a₀|` → Mathlib; transform → 4.2 with `Polynomial.reverse`, `Polynomial.divX`.
- Source locators checked against the text: 3 of 15 (Holtz2003 lines 55–58 and 98–99 for Theorem 1; AmeurHelmerTellander2020 lines 536–540 for Lemma 3.2, and line 166 of Holtz2003 for Theorem 4); 11 in Gantmacher and 1 in Meinsma not readable.
- Library declarations opened at the pin: 24 Mathlib and Tau Ceti names of the `*Needs:*` lines and contracts, all present (for instance `Matrix.charpoly_map` in `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`, `TauCeti.rouche_add` in `TauCeti/Analysis/Complex/Conformal/Rouche.lean`, both continuity-of-roots theorems in `TauCeti/Analysis/Polynomial/ContinuityOfRoots/Basic.lean`); pins equal those of the manifest. No Hurwitz, Routh, Schur–Cohn or Hermite–Biehler object at the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: LinearSystemsAndControl 5.1, 5.2, 5.4 and its scope sentence on Routh–Hurwitz tests; LinearQuadraticControl (copies `IsSchurStable`); LyapunovStabilityOfODEs (indirect method); LinearMultistepMethods (leaves the criteria out of scope): all as cited, on main.
- Dependency check output: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `exact?`) closed none of the 17. Elaborated signatures compared with the README statements: no section binder lost, nothing changed.
- No change outside the roadmap folder. Pull-request title and description agree with the head (17 theorems, one supplier on main, a new roadmap).
- Overlap check: read OscillationMatricesAndSmallVibrations (the only roadmap in the three lists) and LinearSystemsAndControl; nothing shared beyond `IsHurwitz` and `IsSchurStable`, owned by LinearSystemsAndControl 5.1 and cited.
- Source independence: 8 passages compared with 2 sources (Holtz2003, AmeurHelmerTellander2020), none shared; largest share Gantmacher, 11 of 15 locators; contents not compared with Gantmacher: its text and table of contents could not be read.
- Research link: Ameur, Helmer and Tellander (2020, §3) use the Schur–Cohn test of Layer 4 to discard non-univalent solutions in the uniqueness problem for quadrature domains; Holtz (2003) derives total nonnegativity of the Hurwitz matrix from the theorems of Layers 2 and 3. Rests on the two texts read.

## Not verifiable

- Gantmacher, vol. II, ch. XV: the locators of 1.1 (§13, pp. 220–221, (82)), 1.3 (§6, p. 191), 2.1 (§6, (35), (36), p. 194), 2.2 (Theorem 4, (34), p. 194), 2.3 (§7, (39), (40), pp. 196–197, footnote 30), 2.4 (§13, p. 221), 3.1 (§14, Definition 3, p. 227; Lemma, p. 229), 3.2 (Theorem 13, p. 228), 5.1 (§1, §6) and Scope (§§10–13): no legal copy was found; the scan linked in the References is a user upload and was not used.
- Meinsma, Theorem 2.1, pp. 237–238 (1.2): the article is behind a paywall (recorded as uncertified); the copy linked in the References is on a third party's course page and was not used. The statement of 1.2 was checked as mathematics instead.
- The Scope paragraphs on prior formalisations (PaperLib, RealRooted, powerlib-personal, atlas-lean, MonetaryEconomics): the repositories were not opened, so the declaration names, commits and the claims of what they lack are unchecked.
- The claim about Tau Ceti's main branch past the pin (`TauCeti.CommonlyInterlaced`, `TauCeti.IsHermiteBiehler`): only the pin was searched.

## Source issues

- none

## For the human reviewers

- **Licence.** The References link a scan of Gantmacher's book on archive.org (a user upload) and a copy of Meinsma's article on a university course page (README lines 635–639); neither host is the author's or the publisher's.
- **Licence.** The README (lines 525–596) says the roadmap restates results that google-deepmind `formal-papers` (PaperLib, Apache-2.0) and four other public repositories prove in Lean, and that no declaration was copied; those repositories were not opened in this review.
- **Not tested.** Gantmacher has 11 of the 15 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it.
- **Scope.** The headline theorems are classical (Routh, Hurwitz, Hermite, Biehler, Schur, Cohn); the sources are a 1959 textbook, two refereed articles (1995, 2003) and one arXiv preprint (2020).
