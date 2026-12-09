# Review of GeneralEllipticBoundaryProblems (pull request #4870 at 972f774)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the changed passages contain no false statement. The Agranovich–Vishik locators were read again in the paper and are right; the Wloka–Rowley–Lawruk chapters now agree with the publisher's contents, though the chapters themselves could not be opened (one question for the author). There are two format notes, none blocking. The humans who approve should know that the two Agmon–Douglis–Nirenberg papers, which carry the largest share of the locators, still could not be read.

## N01 — Two sentences say what Tau Ceti proves "after the pin"

The route of §5.3 (lines 703–704) and the PseudoholomorphicCurveAnalysis contract (lines 1438–1439) say "The pinned Tau Ceti does not state this index; Tau Ceti proves it after the pin". The first half is true at the pin (no declaration on the rotating-line index exists there); the second half dates the text and becomes wrong at the next change of pin. The first half alone would do.

## N02 — Docstrings in `Suggested.lean` still point at the Checks

The README now names the Bitsadze, disc-kernel and parameter-ellipticity statements in the items of §1.1, §5.3 and §6.1, while their docstrings and the module docstring still read "§1.1's Checks", "§5.3's Checks" and "§6.1's Checks". Pointing at the items ("§6.1, Examples") would let a reader match each statement to the sentence that names it.

## Questions for the author

- §5.1 (line 587) cites Wloka–Rowley–Lawruk, Chapters 9 and 11, for the Fredholm property, its independence of the spaces and its necessity, in `W^{l,p}` and in Hölder spaces. The publisher's contents give Chapter 9 as "Elliptic systems on bounded domains in ℝⁿ" and Chapter 11 as "Applications to the index", which fits; the chapters could not be opened. Does the book state the result outside the `L²` Sobolev scale, and is there a theorem number for the main equivalence? If the book is `L²` only, the sentence could say that it is cited for `p = 2` and that the other spaces follow by the routes given.

## Previous findings

- R01 — repaired: §6.1 cites "Agranovich–Vishik, Section 4, Conditions I and II"; §6.2 cites Theorems 4.1, 5.1 and Section 6, no. 4, "for `p = 2`"; §1.2 and §5.1 cite Wloka–Rowley–Lawruk Chapters 9, 10 and 11. The Agranovich–Vishik locators were read in the paper; the book's chapters only by title (question above).
- C01 — repaired: the theorem `IsParameterEllipticOn.isLopatinskiiShapiroAt` is gone, and the module docstring says that the consequence at `λ = 0` is the second clause of the definition at `z = 0`.
- N01 — repaired, except for the wording of N01 above: no pull-request link and no commit hash of a supplier remains; the two later Tau Ceti declarations are no longer named.
- N02 — repaired: no Check names a Lean declaration; the names stand in the items of §1.1, §5.3 and §6.1.
- Question on "Part I" and "Part II" of Agmon–Douglis–Nirenberg 1959 — settled: §3.1 and §4.1 now cite the 1964 paper's Sections 9 and 10 "and the 1959 paper for one equation".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1, new sentence: proper ellipticity fails in the plane (Bitsadze) | `ξ > 0`, `ξ < 0`, `ξ = 0`; real `τ` | `(τ − iξ)²/4 = 0` only at `τ = ξ = 0`; double root `iξ`: `m⁺ = 2`, `0`, `0`; never `1` | true; agrees with both Lean statements | none |
| §5.3, kernel sentence moved to the item, `w = 0`, `β = e₁` | `u = y`, `u = x`, `u = x² − y²` | `u_x = 0`, `1`, `2x`; `u_x` harmonic, zero on `∂D`, so `u = a + cy` | true | none |
| §5.3, kernel for `b = z^w`, `w ≥ 1` | `f = 2∂_z u = Σ a_n zⁿ`; `w = 0` control `u = y` | `β·∇u = Re(z^w f)`; frequencies `n + w ≥ 1` force `a_n = 0`; at `w = 0`, `f = −i`, `Re f = 0`: `hw` needed | true | none |
| §6.1, new Examples item: Dirichlet and oblique | `z = 0`, `ξ′ = 0`, `z ∉ (0, ∞)`, `E` trivial | `τ² + |ξ′|² − z = 0` for real `τ` only if `z ≥ 0`; `iβ₀s = −⟨β′, ξ′⟩` with `Re s > 0` impossible | true for every set missing `(0, ∞)` | none |
| §6.1, Examples item: tangential problem | `ξ′ = 0`, `z ≠ 0` non-real, `z > 0` | boundary symbol `0`; `M⁺` of dimension `1` (or `0` for `z > 0`) mapped by `0` to `ℂ`: no solution for `c = 1` | true in every dimension, as the Lean statement says | none |
| §6.1 definition, locator | Agranovich–Vishik §4, no. 1 | Conditions I and II for a bounded domain on printed p. 75; Condition II first given for the half-space in §3 | locator right | none |
| §6.2, locators | Theorem 4.1, Theorem 5.1, §6 no. 4 | estimate in `H_l = W₂^{(l)}` (p. 76); inverse for large parameter (p. 85); index zero under I and II on a ray (p. 96) | locators right; "for `p = 2`" right | none |
| §1.2, §5.1, References: Wloka–Rowley–Lawruk | publisher's contents | Ch. 9 "Elliptic systems on bounded domains in ℝⁿ", Ch. 10 "Understanding the L-condition", Ch. 11 "Applications to the index" | consistent by title; chapters unread | question |

The rows for the untouched statements stand as in the previous review, of `89524f1`.

- Source locators checked against the text: 5 (Agranovich–Vishik §4 Conditions I and II, Theorem 4.1, Theorem 5.1, §6 no. 4, and the introduction's statement that the spaces are `H_l = W₂^{(l)}`), read in the Russian original on Math-Net.Ru, all right; 3 chapter titles of Wloka–Rowley–Lawruk on the publisher's page.
- Library at the pin: no declaration on the rotating-line index in the pinned Tau Ceti (searched by name); the 22 `#check` lines elaborate.
- Cross-roadmap citations: none unresolved; the citations of EllipticSystemsAndElasticity and FunctionSpacesOnDomainsAndBoundaries are now by name and section, with no link.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; 9 definitions and 20 theorems, as the description says. The diff removes one theorem and changes no other statement.
- Pull request's text: title and description read against this head; the counts (9 definitions, 20 theorems, 22 `#check` lines), the declaration list and the account of the repair agree with it.
- Overlap check: read EllipticSystemsAndElasticity, FunctionSpacesOnDomainsAndBoundaries, PDE; nothing shared. EllipticSystemsAndElasticity's Scope leaves the Lopatinskii–Shapiro condition, Agmon–Douglis–Nirenberg theory and Cattabriga's theorem outside, and no other roadmap, open or on main, names them; PDE's Scope leaves Neumann regularity up to the boundary outside.
- Source independence: changed passages only; 4 passages (the definition of §6.1, the lead sentences of §6.2 and §5.1, the new Examples item) compared with 1 source (Agranovich–Vishik, Russian original), none shared; largest share Agmon–Douglis–Nirenberg 1964 with the 1959 paper, 15 of about 45 locators, contents not readable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.
- Research link: Layers 1–5 are the estimates and Fredholm theory of Agmon–Douglis–Nirenberg (1959, 1964); Layer 6 is Agmon (1962) and Agranovich–Vishik (1964), the input to analytic semigroups; §9.2 is Cattabriga (1961), used throughout Navier–Stokes theory (Galdi 2011). README sources, and the texts of Cattabriga and Agranovich–Vishik.

## Not verifiable

- Agmon–Douglis–Nirenberg 1959 and 1964, Agmon 1962: behind the publisher's paywall, no open copy; Sections 2, 9 and 10 cited in the changed passages of §3.1, §4.1, §6.1 and §6.2 were not checked.
- Wloka–Rowley–Lawruk: only the publisher's contents page was read, not Chapters 9, 10 and 11.
- Wendland, Chapter 4, and Gilbarg–Trudinger §6.7 (§5.3): books with no legal open copy.

Automatic checks set aside as false positives: the section comment above the block of `#check` lines in `Suggested.lean` was read as a header with no declaration under it; the lines under it pin library declarations, which is what such a block is for.

## Source issues

- none

## For the human reviewers

- **Not tested.** The two Agmon–Douglis–Nirenberg papers carry 15 of about 45 locators and could not be read: wording and arrangement were not compared with them.
- **Scope.** PDE's Scope on main says regularity up to the boundary for the Neumann and mixed problems "belongs to a later PDE part"; Layer 8 here takes the Neumann case. No other roadmap, open or on main, plans it.
