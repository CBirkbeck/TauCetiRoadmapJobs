# Review of RobustStabilityOfPolynomialFamilies (pull request #4789 at acc1f1f)

**Verdict:** accepted

**Summary.** Accepted: every statement was recomputed on degenerate and separating instances and every route was read as a proof, and no statement, Check or route step was found false; `Suggested.lean` elaborates with `sorry` as its only warning and agrees with the README. There are one small correction and three format notes, none blocking. The locators into Stefan–Welters–Elsinger were checked against the text; the locators into Bhattacharyya–Chapellat–Keel could not be checked, because the chapter files the README cites could not be read from a place classified as legal. That, the status of that host, and the scope are left to the human reviewers.

## C01 — The Conventions say that every theorem of Layers 2 and 3 other than convexity assumes ordered bounds, but the tube lemmas of 2.3 have no bounds at all

In the Conventions (line 61) the sentence "The theorems of Layers 2 and 3 other than convexity assume `lo k ≤ hi k` for `k ≤ n`" covers 2.3, whose two statements are about positive pairs and mention neither `lo`, `hi` nor `n`; in `Suggested.lean` the two tube lemmas indeed carry no such hypothesis. A reader matching the conventions to the statements looks for a hypothesis that is not there. Saying "The theorems of 2.1, 2.2, 2.4 and Layer 3 other than convexity" makes the sentence true.

## N01 — One sentence of the Scope describes a state of the library after the pin

"Tau Ceti's current main branch, past the pin, has Hermite–Biehler entire functions …" (Scope, lines 492–494) is dated by its own wording and cannot be checked at the pinned commit. If the warning about the name is wanted, it would read timelessly as "Hermite–Biehler entire functions in de Branges' sense are a different notion, which this roadmap does not use".

## N02 — The `*Needs:*` lines of 2.4 and 3.2 omit the bilinearity of the Wronskian that their routes use

Step 4 of 2.4 and the route of 3.2 expand the Wronskian by Mathlib's `Polynomial.wronskianBilin`, which the supplier contracts list for 2.4 and 3.2 but the two `*Needs:*` lines do not; 3.2 also reuses step 4 of 2.4 without listing it.

## N03 — Four declarations of `Suggested.lean` are routine support statements

`convex_intervalFamily`, `boxVertex_mem_intervalFamily`, `convex_complexIntervalFamily` and `complexBoxVertex_mem_complexIntervalFamily` are not among the headlines the module docstring lists. None closes with one tactic (`simp` with the definitions unfolded, `aesop` and `fun_prop` all fail on them), so they are not padding in the strict sense; they would sit equally well in the README alone.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 boundary crossing | `a > b`; `a = b`; `n = 0`, `p t = 1 - t`; SW Example 2 on `[0,1]` | Empty/one-point interval: first alternative. `p 1 = 0`: root `ω i` at `t = 1`. Example 2: root `1/(1-(2t-1)²) ≥ 1`, top coefficient `0` at `t = 0` | True; hypothesis needed |
| 1.1 route | steps 1–4 against the two pinned lemmas | Degree `= n` near `a` and near `t* < b`; degree `≤ n`, `p t* ≠ 0` at `t*`: hypotheses of both lemmas met on the subtype | Sound |
| 1.2 axis parts | `X+1`; `X-1`; `X²+X+1`; `X+1+i`; `iX+i`; `1` | `(h,g)`: `(1,X)`, `(-1,X)`, `(1-X²,X)`, `(1,X+1)`, `(-X,1)`, `(1,0)` | Identity holds |
| 1.2 Wronskian positive | same six | `W = 1`, `-1` (unstable), `1+x²`, `1`, `1`, `0` (degree 0) | True; degree hypothesis needed |
| 1.3 segment lemma | BCK Ex. 2.5 cubics; `(X+1, -X-2)`; `(X+1, 1)`; `(1, (X+1)³)`; `p = q`; `(1, X²+X+1)` | Determinant `ω(-2u²+3u-2)`, discriminant `-7`; `δ_(1/3) = X/3`, determinant `ω`; `-ω`; at `ω = √3`: `P = 1`, `Q = -8`, all three conditions hold and `δ_s` unstable for `s > 8/9`; no `ω`; determinant `ω` | Both directions agree |
| 2.1 Kharitonov patterns | residues `(m, m+1)`, `m = 0..3` | `m=0`: `ll, lh, hl, hh`; `m=1`: `lh, hh, ll, hl`; `m=2`: `hh, hl, lh, ll`; `m=3`: `hl, ll, hh, lh` | All four choices each time |
| 2.2 rectangle | `n = 0`; `ω = -1`, `lo=(0,0)`, `hi=(0,1)`; `lo=(0,1)`, `hi=(1,0)`, `ω=0` | `[lo 0, hi 0] × {0}`; `Im K₄(-i) = -1 < 0`: empty rectangle, `X(-i) = -i`; empty family against `[0,1] × {0}` | True; both hypotheses needed |
| 2.3 right tube lemma | `h = X+1`, `g₁ = X+2`, `g₂ = 2`, `g = X/2+2`; `g = (X²+4X+5)/2` between `1` and `3` on `[-1,0]` only; `a = 0` | Points `-4 < -1`: pair. `g(-5) = 5 > 3`, no real root: not a pair. Constants of sign `s` | True; half-line needed |
| 2.3 left tube lemma | `b = 0`; `deg hᵢ ∈ {b, b+1}` mixed | `h(0)` sign `s`, `h(y_k)` sign `s(-1)^k`: `b` roots, one more below `y_b` when the top coefficient is nonzero | True |
| 2.3 definition | count of points assigned to `h`, `g` | `⌈N/2⌉ ≤ a`, `⌊N/2⌋ ≤ b`, sum `a+b`: equalities, so `a = b` or `b+1`, all roots listed | Definition determines the object |
| 2.4 Kharitonov | SW Ex. 1; `n=0`, `[-1,1]`; `n=1`, top `{0}`; `n=1`, `lo=(1,0)`, `hi=(2,1)`; `lo n < 0 < hi n` | `120<1840`, `60<2000`, `5140<20976`, `3256<11400`; `K = ±1` stable, `0` in family; `K = -1,-1,1,1`, `0` in family; `K = 1, 1+X, 2, 2+X` all stable; coefficients at `n-1` both positive and negative: impossible | True; `n ≥ 1` and top `≠ {0}` needed |
| 2.4 route | steps 1–5 | `K_j ↦ -K_(5-j)` (`{2,3}↔{0,1}`, `{1,2}↔{0,3}`); top coefficient `≥ (1-t) hi n`; constant case: Wronskian `= φ ·` positive, then `H(ω) ≥ lo 0 > 0` | Sound |
| 3.1 table | `Re`, `Im` of `c_k iᵏ`, `k = 0..3`, both signs of `ω` | `Re: a,-b,-a,b`; `Im: b,a,-b,-a`. Minimisers give `K₁⁺ = ({2,3},{1,2})`, `K₁⁻ = ({1,2},{2,3})`; all eight entries rederived | Table correct |
| 3.1 real bounds | `S` sets of both rows | `+`: `K₁,K₂,K₃,K₄`; `-`: `K₂,K₁,K₄,K₃` | As stated |
| 3.2 complex theorem | `n = 0`; Check with `lo=(-2-2i,-2)`, `hi=(-1-2i,-2+i)` | Nonzero constants both sides. `Re(c₀ conj c₁)`: positive four `2,2,2,2`; negative four `4,4,0,0`; root of `(-1-2i)+(-2+i)X` is `-i` | True; negative polynomials needed |
| Copied definitions | compared with the supplier at its head `f0f1abc` | `IsHurwitzStable`, `IsPositivePair`: bodies identical | No drift |
| C01 | 2.3 against the Conventions | No `lo`, `hi`, `n` in either tube lemma | Correction |

- Source locators checked against the text: 9, all in SW (Lemma 2, Example 2, Lemma 4, (2), Corollaries 1 and 2, Theorem 1, Example 1, §4); SW line 191 also names BCK Theorem 1.4 as the boundary crossing theorem.
- Library declarations opened at the pins: `Polynomial.eventually_rel_roots_norm_sub_lt` (`TauCeti/Analysis/Polynomial/ContinuityOfRoots/Basic.lean`), `TauCeti.eventually_exists_isRoot_norm_sub_lt` (`…/Approximation.lean`), and the 13 Mathlib names of the contracts by `#check`; `Polynomial.wronskian a b = a * derivative b - derivative a * b`.
- Cross-roadmap citations resolved: 5 of 5 in RouthHurwitzAndStablePolynomials at its open head (1.1 definition, 1.1 Stodola, 2.4 cubic and quartic, 3.1, 3.2); its convention `a₀ Xⁿ + ⋯ + aₙ` and its "Not treated: Kharitonov's theorem" confirmed.
- Elaboration: `Suggested.lean` gives 15 `sorry` warnings and nothing else; no `variable` block, so no binder can be lost; `IsHurwitzStable p ↔ IsComplexHurwitzStable (p.map (algebraMap ℝ ℂ))` holds by `Iff.rfl`.
- One-tactic probes: 8 attempts on 5 statements (the four of N03 and `eval_ofReal_mul_I`), none closes.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Changes outside the folder: none. Ownership against open pull requests: searched all open heads and main for Kharitonov, interval families, boundary crossing and complex Hurwitz stability; no other owner.
- Description against the head: 15 theorems, 12 definitions, supplier and sources as stated; no sentence contradicted.

Downstream use: Kharitonov's theorem (2.4, from the Summary), 6 clauses: interval family → 2.1; Kharitonov polynomials → 2.1; Hurwitz stability → RouthHurwitzAndStablePolynomials 1.1 (copied definition); `n ≥ 1`, ordered bounds, top interval `≠ {0}` → hypotheses of 2.4; proof inputs → 1.1 (pinned Tau Ceti), 1.2 (Mathlib Wronskian), 2.2, supplier 1.1 Stodola; Lean → `forall_mem_intervalFamily_isHurwitzStable_iff`, elaborates.

Downstream use: eight-polynomial theorem (3.2, from the Summary), 5 clauses: complex family and its eight vertices → 3.1; complex stability → 1.1; ordered bounds, leading box without `0` → hypotheses of 3.2; proof inputs → 1.1, 1.2, 3.1; Lean → `forall_mem_complexIntervalFamily_isComplexHurwitzStable_iff`, elaborates.

Overlap check: read RouthHurwitzAndStablePolynomials (the only roadmap on the three lists); shared objects are `IsHurwitzStable` and `IsPositivePair`, owner RouthHurwitzAndStablePolynomials, copied and cited here; Kharitonov's theorem is owned here and listed there as not treated.

Source independence: 14 passages compared with 1 source (SW), none shared beyond formulas; largest share BCK, 22 of 32 source mentions, whose text and table of contents could not be read; contents compared with SW §§2–4: independent (the layers merge and reorder its preliminaries and add 1.3, 2.3 and Layer 3).

Research link: 2.4 is Kharitonov's theorem (1978) in the degree-drop form proved by Stefan, Welters and Elsinger (2025) by a Wronskian argument; their introduction places it in the theory of stable polynomials and Hermite–Biehler-type results. Rests on SW §1, not on the README.

## Not verifiable

- Every BCK locator (Theorems 1.4, 1.6, 1.8, 5.1, 5.2, 6.1; Lemmas 1.1, 2.3, 2.4, 2.8, 5.1, 5.2; Property 1.2; Example 2.5; (5.2), (5.9)–(5.10), (5.17)–(5.20); §§2.5–2.6, 5.5, 5.8): the chapter files the README cites were not accepted as an author's page, and no other legal copy was looked for. The statements of 1.3, 2.3, 3.1 and 3.2, which cite BCK alone, were checked as mathematics from the routes written in the README.
- The claims about PaperLib and RealRooted in the Scope (declaration names, commits, sign conventions): the repositories were not opened.
- The claim about Tau Ceti past the pin (`TauCeti.IsHermiteBiehler`): not checkable at the pin.

## Source issues

- **Error** in SW at Corollary 1 and Theorem 1, printed pages 7 and 4: the source says that for order zero, stable Kharitonov polynomials and positive upper bound force a positive lower bound, and that the theorem holds for every order; it should be restricted to order at least one, since for the interval `[-1, 1]` the Kharitonov constants are stable and the family contains zero; affects a stated result.

## For the human reviewers

- **Licence.** The References (README lines 575–577) cite BCK through chapter files on a Texas A&M faculty host whose path is the initials `spb`; the host could not be classified as the first author's page.
- **Not tested.** BCK has the largest share of the locators (22 of 32 mentions); neither the wording nor the arrangement of the roadmap was compared with it.
- **Scope.** The two sources are a 1995 textbook and an arXiv preprint (2502.14754v1); the degree-drop form of 2.4 is located only in the preprint, which attributes it to Mori–Kokame (1992) and Hernandez–Dormido (1996), not read.
- **Licence.** The README (Scope, line 521) says `IsComplexHurwitzStable` shares its name with a declaration of google-deepmind/formal-papers (Apache-2.0) and differs in its body; the repository was not opened.
