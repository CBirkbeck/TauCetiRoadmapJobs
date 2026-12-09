# Review of IntegralLattices (pull request #1411 at 97e9c63)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1379 changed lines since `29845f9`. Every statement, Check and citation the change adds or alters was recomputed or opened (the dyadic classification of 3D with its four Checks, the indefinite reduction of B5, N0, N1, 4B, 5A, 6F, the Conway–Sloane dictionary of 7C, the new opening overview), and no stated result or sentence of mathematics was found false, so the folder is accepted. There are five small corrections, three of them about the pull request's description, which was written while #617 was still open, and no format note. Two points are left for the human reviewers.

`README.md` and `Suggested.lean` mean the files in `TauCetiRoadmap/IntegralLattices/`.

## C01 — The description treats #617 as an open pull request that merges first; it is on `main`, and against `main` two suppliers are dropped, not five

A reader of the description expects a rebase after #617 and looks for five removed suppliers. `main` already contains #617's text of this folder: the README at the merge base reads "The arithmetic dependencies are `GlobalQuadraticForms`, `RestrictedProducts`, `OrthogonalSpinGroups` and `RepresentationTheory/RootSystems`", and says that what is used of Quadratic Form Invariants, Class Field Theory and Global Number Fields is consumed from Tau Ceti. The generated dependency block of the description itself marks #617 as done.

The paragraph "**Order with #617.**" would read: "#617 is on main, and this branch contains main. The changes listed above are the whole difference from main." In "**Dependencies.**", the sentence "Against main, five roadmap suppliers are dropped: …" would read: "Against main, two roadmap suppliers are dropped: Root Systems and `RepresentationTheory/LieGroups`, for the reasons above." In the paragraph **IntegralLattices**, "It contains #617's changes to this folder and revises some of them: …" would read "It revises: …", and "Beyond #617 it makes the following changes" would read "In detail:". The first sentence of the summary block ("Most former integral-lattice targets are proved in Tau Ceti and consumed by declaration, …") describes what `main` already does; what this revision adds to that is 6F, the native halves of 3D, 3E, 5A, B3, and 6C and 6G without Root Systems.

## C02 — The description does not say that the opening of the README is rewritten and its sections reordered

The description lists "the opening and scope paragraphs" among passages revised, which does not tell a reader that the text before the first layer is replaced. Against `main`, the head replaces the one-paragraph Summary by a seven-paragraph overview (lines 3–54); removes from the opening the numbered list "The principal results of this roadmap are", the paragraph "Where this roadmap stops" (its content remains in the ownership table of §*Scope and ownership*) and the list "Suggested homes, which follow Mathlib's directory conventions", which appears nowhere at the head; and moves §*Scope and ownership* and §*Exact supplier contracts* from before the layers to after them (now lines 3452 and 3637).

Add one bullet: "The opening Summary is rewritten as an overview for a reader new to the subject; the list of principal results, the paragraph on where the roadmap stops and the list of suggested homes are removed from it (the first two are restated in the overview and in §*Scope and ownership*; the suggested homes are dropped); §*Scope and ownership* and §*Exact supplier contracts* move after the layers, unchanged apart from the revisions listed."

## C03 — The new overview says Nikulin's uniqueness and surjectivity theorems "belong to" a roadmap that exists nowhere

In the overview, lines 45–46: "Nikulin's uniqueness and surjectivity theorems belong to `IntegralLatticesPartII`, which builds on both." A reader who looks for that roadmap finds nothing: there is no folder of that name on `main`, no open roadmap pull request carries one, and the merge order does not list it. The sentence would be true as: "Nikulin's uniqueness and surjectivity theorems are outside this roadmap; they are planned for a Part II that would build on both."

## C04 — Untouched text: `README.md`, §*Scope and ownership*, the ownership table, and the other places that assign results to `IntegralLatticesPartII` and `IndefiniteThetaAndSiegelWeil`

The same present-tense ownership stands on `main` at lines 2077, 2289, 2688, 3405, 3438, 3446, 3514 and in the ownership table (`IntegralLatticesPartII`), and in Layer 8 (`IndefiniteThetaAndSiegelWeil`); neither roadmap is on `main`, in an open pull request or in the merge order. This is for a separate pull request: say in each place that the result is outside this roadmap and planned, and what the planned roadmap needs (Layers 1, 3, 4 and 5 here and OrthogonalTamagawaAndLatticeMass §0.3, as line 3446 already lists).

## C05 — Four other open pull requests change this README and conflict with this head; the description states no order with them

A maintainer who merges either side first leaves the other with conflicts nobody planned for. Test merges of this head with the heads of #4355 (`fe123d4`), #4396 (`107171a`), #4628 (`501b050`) and #4629 (`8098471`) each report a content conflict in `TauCetiRoadmap/IntegralLattices/README.md`. All four are tree-wide revisions of section ids and section divisions. The description would say which side rebases, for instance: "#4355, #4396, #4628 and #4629 also change this README; this pull request merges first and they rebase on it" (or the reverse, if that is what is agreed).

## Previous findings

- R01 of the review of `60aa3a4` (the description's list of passages revising #617 omitted §*How to read the build* and the introduction of Layer 7): repaired. The description now reads "the supplier contracts, §*How to read the build*, 1H, 3D, 3E, B3, B5, N0, N1, 4B, the introductions of Layers 5 and 7, 5A, …". The whole comparison with #617 is now out of date for another reason (C01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3D, O'Meara 93:28 as stated (fundamental type; three conditions for `1 ≤ k ≤ t−1`; `𝔣_k` odd and even case) | `beli2010` lines 493–505, 255, 302, 398–400 | Same hypotheses and conditions; odd case `𝔰_k²𝔣_k = a_k a_{k+1}𝒪`; even case four terms with `2𝔭^{(u_k+u_{k+1})/2 + r_k}` | pass | none |
| 3D Check 1, `⟨1⟩⊥⟨56⟩` vs `⟨7⟩⊥⟨8⟩` | the pair | det `56` both; `(7,8)₂ = (7,2)₂ = +1`; `𝔤_2 = 8ℤ₂` both; `u = 0, 3`, `𝔣_1 = 8ℤ₂`; `1/7 ≡ 7 (mod 8)` not a square; `x²+56y² mod 8 ∈ {0,1,4}` | pass | none |
| 3D Check 2, `⟨1⟩⊥⟨16⟩` vs `⟨5⟩⊥⟨80⟩`, and rescaling by 2 | the pair; `⟨2⟩⊥⟨32⟩` | `400/16 = 25`; `(5,5)₂ = +1`; `𝔴 = 2ℤ₂, 32ℤ₂`; `𝔣_1 = 0+32+32+8 = 8ℤ₂`; `1/5 ≡ 5 (mod 8)`; rescaled `𝔰²𝔣 = 32ℤ₂`, `𝔣 = 8ℤ₂` | pass | none |
| 3D Check 3, strict inclusions | `⟨1⟩⊥⟨2⟩ ≅ ⟨3⟩⊥⟨6⟩` | norms `3`, `4+2 = 6`, pairing `−2+2 = 0`, basis determinant `3`; `𝔣_1 = 2ℤ₂ = 4a_2𝔴_2⁻¹ = 4a_1𝔴_1⁻¹`; `(3,2)₂ = −1` | pass | none |
| 3D Check 4, even case holding | `⟨1⟩⊥⟨4⟩`, `⟨5⟩⊥⟨20⟩` | `𝔣_1 = 0+8+8+4 = 4ℤ₂`; `1/5 ≡ 1 (mod 4)`; `4ℤ₂ ⊊ 2ℤ₂` twice; `5x²+4y² = 1` at `y = ½` | pass | none |
| 3D, native moves and determinant comparison as described | pinned statements | `IsSquare (a b a' b') ∧ (8 ∣ a'−a ∨ 8 ∣ a'−(a+2ᵏb))`; `k ≥ 3`: `IsSquare (a a') ∧ IsSquare (b b')`; `c²d = (1+2πt)d'` with `2 ∣ π` | pass | none |
| 3E, moves give isometries; converse and canonical form are the targets | `allcock-gal-mark2016` lines 552, 621, 672, 686, 760, 808, 849, 864, 917 | Lemmas 4.2, 4.3, Theorem 4.4 (pp. 12–15), 5.1 (p. 16), 5.2 (pp. 17–18), 6.1 (p. 19), 6.2, 6.3 (p. 20), 6.4 (p. 21): each says what is cited | pass | none |
| B3, `#C[2] = 2^{t−1}` with `t = μ` for fundamental `Δ` | `Δ = 12, 8, −4, 5` | `t = 2,1,1,1`; `μ = 2,1,1,1`; pinned theorem: `2^((ramifiedPrimes K).ncard − 1)` | pass | none |
| B5, reduced forms, `ρ`, cycles ↔ proper classes | `Δ = 12`, `Δ = 8`; substitution | `Δ=12`: four reduced forms, `ρ(1,2,−2) = (−2,2,1)`, `ρ(−2,2,1) = (1,2,−2)`, 2 cycles = narrow class number 2; `Δ=8`: 2 forms, 1 cycle; `f(−Y, X+sY) = cX²+(2cs−b)XY+…`, determinant 1 | pass | none |
| B5 negative control, Lagrange reduced forms | `Δ = 12` | Lagrange reduced: `(±1,0,∓3)` only; `ρ(1,0,−3) = (−3,0,1)`, `0 ≤ 3 ≤ 1` fails | pass | none |
| B2 Check, sign transport | `−x²−y²` | twist gives `x²+y²`, determinant 1, `Δ = −4`, `|O| = 8` on both | pass | none |
| N0, improper element on the norm form; rank 0 | `⟨1⟩` at 2; `U` at 2; `⟨3⟩` at 3; rank 0 | pinned lemma asks `‖Q v‖ = 1` and integral polar form; `Q(e) = 1`; `U`: norms `2xy`, `v = e−f`, norm `−2`, `s_v(e) = f`; index 1 | pass | none |
| N1 Checks | `⟨1⟩⊕⟨−1⟩`, `⟨1⟩³`, `⟨1⟩⊕⟨1⟩` at 3 | split torus: every class, order 4; `−1` nonsquare mod 3, norms from `ℚ₃(i)`: even valuation, order 2, equal to `ℤ₃ˣ(ℚ₃ˣ)²` | pass | none |
| 4B Check, `LocallyCarries` | 5-neighbour of `ℤ²` | `det σ = −9/25 − 16/25 = −1`; columns orthonormal (`−12/25+12/25 = 0`); `σ·diag(1,−1)`: determinant `+1`; identity fixes `(3/5,−4/5) ∉ L_5` | pass | none |
| 5A, direction genus ⇒ discriminant form is native | pinned names | `SameGenus.nonempty_isometry_discriminantQuadraticModule`, `…BilinearModule`, `SameGenus.isEven_iff` exist; `E₈²`, `D₁₆⁺`: `(16,0,0)` both | pass | none |
| 6F (native) | coordinate model | pinned: `Isometry typeE₈RootLattice (checkerboardPlusLattice 8 _)`; `x ∈ D₈ ∨ x − h ∈ D₈`; `∑h = 4`; `∑(h+e₁) = 5`; `β(h, h+e₁) = 5/2` | pass | none |
| 7C, `m_p(L) = p^{v(n+1)/2}·α_p(L)⁻¹` at odd `p` | `⟨3⟩`, `⟨1,3⟩`, `⟨1,9⟩`, `⟨1,1,3⟩` at 3; general exponent | `E = 1,1,2,1`; `α = 6, 12, 36, 16`; `m = 1/2, √3/4, 3/4, 9/16` on both sides; `E = (v(n+1) − ∑_{j<j'}(j'−j)n_jn_{j'})/2` from `∑N_{>j} = v`, `∑N_{>j}² = ∑min(j,j')n_jn_{j'}` | pass | none |
| Overview: genus of `4x²+2xy+6y²` | `2(2x²+xy+3y²)` | discriminant `−23`, `h = 3` proper classes, 2 classes (two forms opposite) | pass | none |
| Overview: Nikulin 1.12.4 | `(0,0;8,0)`, `(1,0;1,1)`, `(1,1;1,1)`, `(1,0;1,0)` | true/true, true/true (`⟨2a⟩ ↪ U`), false/false (`4 ≤ 2` fails; `U(2)`), false/false (`1 ≢ 0`) | pass | none |
| Overview: indefinite unimodular classification | `U` vs `⟨1⟩⊕⟨−1⟩`; `(9,1)` even | same signature, parities differ; `U ⊕ E₈`: `min = 1`, `|t₊−t₋|/8 = 1` | pass | none |
| Layer 8: Theta Series reads 6D only | Theta Series on main | its §8.5 "consumes its 6D"; no citation of 1G, 1H, 1I, Layer 3 or Layer 5 of this roadmap as a supplier | pass | none |
| The record against the merge base | 11 layers; items 6F, 7C, 8S | no layer or heading removed or retitled; 6F keeps its statement and names its declarations; 8S keeps its id and subject, its table loses the rows 1G and 1H/1I, whose statements stay in Layer 1 | pass | none |

- Source locators checked against the text: 15. `beli2010`: §3 with 93:28 (p. 13), Lemma 2.10 (p. 7), Lemma 2.12 (p. 8), Lemma 2.15 (p. 10), Lemma 3.6 (p. 15), printed pages read from the running numbers. `allcock-gal-mark2016`: the ten locators of 3E listed in the table.
- Library declarations: 56 cited names located at the pins (all found), 14 statements opened and compared, among them `BinaryDiagonal.lean` (three moves), `JordanSplitting/Determinant.lean`, `Integral/SpinorNorm.lean`, `Defect/Basic.lean`, `Localization/Stabilizer.lean`, `LocalDensity/Diagonal.lean`, `AmbiguousClassNumber.lean`, `RingClass/Field.lean`, `D8Plus/Isometry.lean`, `TypeD/Plus.lean`; the twelve file paths of the new supplier rows exist.
- Cross-roadmap citations resolved on main: Global Quadratic Forms `exists_globalForm_of_isAdmissible` and `hasseMinkowski_equivalent`; Differential Geometry 12.1 and 12.4 (which lists IntegralLattices as consumer of exactly these); Theta Series §8.5; OrthogonalTamagawaAndLatticeMass's citations of §§3C, 3I, 4B, 7C, 7E, all of which keep their ids.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No file outside the two roadmap folders changes against `main`. The worker's automatic checks all pass.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 15 warnings, all "declaration uses `sorry`". Against `main` the file changes only in two docstrings; no declaration is added, removed or restated, and the worker's 36 elaborated signatures show no lost binder. The dyadic classification of 3D is named in the module docstring as not statable (no carrier for norm groups, weights and `𝔣_k`), which holds at the pin.
- Overlap check: read OrthogonalTamagawaAndLatticeMass, Rank24LatticeConstructions, ThetaSeries; shared: the determinant `−1` reflection of a local stabilizer, stated here over `ℤ_p` (N0, on main before this change) and cited by OrthogonalTamagawaAndLatticeMass from GeometryOfNumbersAndQuadraticArithmetic 2.4.6 over a discrete valuation ring; nothing else. No other roadmap states O'Meara 93:28, the cycles of indefinite reduced forms or the Conway–Sloane dictionary. No cited id is dropped by an open pull request and none is defined only by an open revision; this pull request drops no id.
- Source independence: changed passages only: 6 passages compared with 2 sources (`beli2010`, `allcock-gal-mark2016`), none shared beyond formulas and one seven-word list of invariants in a theorem statement; largest share Nikulin 1979 (57 mentions, about 37 numbered locators; `omeara1963` 51 mentions), whose text is not in the cache; contents not compared, since the change adds, removes and reorders no layer.
- Downstream use: the dyadic classification of 3D, 6 clauses: lattices over the integers of a dyadic local field → 3B and `LinearMap.BilinForm.IsJordanSplitting`; scale and norm → `LinearMap.BilinForm.scaleIdeal`, `normIdeal`; quadratic defect → `TauCeti.quadraticDefect`; one quadratic space and the representation conditions → `QuadraticForm.equivalent_iff_finrank_eq_and_discr_eq_and_localHasse_eq`; norm groups, weights → defined in 3D; `𝔣_k` → defined in 3D. Not statable in Lean at the pin, as the module docstring says.
- Research link: Layer 5 states the existence and primitive-embedding theorems of Nikulin (1979); 3D is O'Meara's dyadic classification (1963) as restated by Beli (2009), and 3E the 2-adic symbol calculus of Conway–Sloane as corrected by Allcock–Gal–Mark (2015); Layers 4 and 7 feed the mass formula of OrthogonalTamagawaAndLatticeMass. Rests on the README's References and scope.

## Not verifiable

- `omeara1963` §63A, §93A, 93:16, 93:26, 93:28 (3D): uncertified; the statement was checked against Beli's restatement and by computation.
- `cohen1993` §5.6 (B5, in the seeded sample): uncertified; the reduction step and both Checks were recomputed.
- Cox, *Primes of the form x² + ny²* (B2–B5, B7 of the seeded sample) and Cassels, *Rational Quadratic Forms* (B4, B6): not in the cache; the passages of B1, B4, B6, B7 and B8 that cite them are untouched by the change.
- `conway-sloane-mass1988` §12 and equation (6) (7C, B8): waived; the dictionary was checked by computation on four lattices.
- Nikulin 1979, Theorems 1.10.1 and 1.12.4 (the overview): not in the cache; the overview's statements agree with 5B and 5G of the README, which are unchanged.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of the locators is Nikulin 1979 (57 mentions in `TauCetiRoadmap/IntegralLattices/README.md`), then `omeara1963` (51); neither text could be read, so wording and arrangement were not compared against them.
- **Scope.** B3's count of ambiguous classes for non-maximal orders of positive discriminant is proved in the README with no refereed locator (Cox covers negative discriminants only); this text is on `main` and the change touches only its fundamental-discriminant citations.
