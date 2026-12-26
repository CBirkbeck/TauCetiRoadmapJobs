# Review of IntegerHullsAndChvatalGomoryCuts (pull request #4685 at cdabe17)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route, Check and worked example was recomputed and holds, including the README's own proofs of 3.2, of 3.3 for unbounded polyhedra and of 4.1, read line by line; the Lean file elaborates at the branch's pins with `sorry` as its only warning and no target closes with one tactic. There are two small corrections (the library commit that main now pins already proves 1.1, which this branch's older pin does not show; the `core` key is missing) and three format notes, none blocking. Four points are left for the human reviewers: the lag between the branch's pins and main's, the kind of sources cited, the stated relation to PaperLib, and one text that could not be read.

## C01 — At the Tau Ceti commit that main pins, 1.1 is already a library theorem; this branch pins an older commit where it is absent

The branch's `lake-manifest.json` is the one of its merge base and pins Tau Ceti at `2fd255d`; main's manifest pins `f98bd9c`. At `2fd255d` there is no `TauCeti/Geometry/Convex/Cone/Farkas.lean`, so the sentence "At the pins there is no affine Farkas lemma" (scope section, line 602) is true at this head and 1.1 is a proper target here. At `f98bd9c` that file has `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`: for `A *ᵥ x ≤ b`, `E *ᵥ x = d` with a solution, over any linearly ordered field, `c ⬝ᵥ x ≤ δ` is valid exactly when `c = y ᵥ* A + z ᵥ* E` and `y ⬝ᵥ b + z ⬝ᵥ d ≤ δ` for some `y ≥ 0` and `z`. With no equality rows this is `exists_nonneg_vecMul_eq_of_forall_le`. (The same file has `Matrix.exists_nonneg_mulVec_eq_iff`, the lemma 1.1's route takes from ConvexAnalysisAndDuality.)

Once the branch takes main's manifest, an implementer of 1.1 would be asked for a theorem the library has. The change then: list the declaration under "From Tau Ceti", let 3.1, 3.2 and 4.2 need it in place of 1.1, drop the 1.1 signature from `Suggested.lean`, and reword line 602 and the 1.1 entry of "This roadmap owns". Nothing else in the roadmap is affected: the same commit has no rational Minkowski–Weyl in matrix form, no integer hull, no Chvátal closure and no total dual integrality.

## C02 — `metadata.toml` lacks `core = true`

The file is the single line `topic = "math.OC"`. The roadmap builds polyhedral theory of integer programs, which is combinatorial optimization, one of the core areas of the repository's README ("Filing a roadmap"); ConvexAnalysisAndDuality, also `math.OC`, carries the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — The supplier section of 1.1 is written without a sign

On the `*Needs:*` line of 1.1 (line 88), in the Layer 1 Dependencies (line 213) and in the route of 1.1 (line 73) the citation reads `ConvexAnalysisAndDuality 1.4`; this roadmap has its own 1.4, and the house form is `ConvexAnalysisAndDuality §1.4`.

## N02 — The `*Needs:*` line of 1.3 names "the lattice of 1.2" in words

Line 137. What is needed is the pair `TauCeti.Toric.isIntegralLattice_of_basis`, `TauCeti.Toric.IsIntegralLattice.prod`, as on the line of 1.2; as written the line reads as a need of section 1.2, which 1.3 does not use.

## N03 — The paragraph on prior formalization describes states that move

"Tau Ceti's current main" (line 639), "We found no PaperLib statement" (line 651) and "a statement still open there" (line 664) will not mean the same to a reader a year from now. The commit hashes already given fix the PaperLib side; "Tau Ceti at a commit later than the pin" and "PaperLib at that commit states none of 1.4, 1.5, …" would be timeless.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `chvatalClosure ∅`, `recessionSet ∅`, hull of `∅` | `P = ∅`, also `n` empty | `c = 0, d = -1` gives `0 ≤ -1`: closure `∅`; recession set everything; `hull ∅ = {0}`, `∅ + S = ∅` | as stated | none |
| 1.1 Farkas for valid inequalities | one row `0·x ≤ -1`, `c = 1`; no rows; route cases `η > 0`, `η = 0` | empty `P`: `uA = 0 ≠ 1`; no rows: valid iff `c = 0, δ ≥ 0`; `x = -w/η` gives `c x > δ`; `x₀ - t w` unbounded | true; nonemptiness needed | none |
| 1.2 generators | empty `P`; no rows; strip | empty: no `tⱼ > 0`, `V = ∅`, both sides `∅`; `(x,1) = ∑ μⱼ(gⱼ,tⱼ)` gives `∑ μⱼtⱼ = 1` | true | none |
| 1.3 inequalities | `V = {(0,0),(0,1)}, R = {(1,0)}`; `V = ∅` | strip `x₀ ≥ 0, 0 ≤ x₁ ≤ 1`; `V = ∅`: `∅`, realised by row `0 ≤ -1` | true | none |
| 1.4 minimal Hilbert basis | cone `0 ≤ x₁ ≤ k x₀`; no rows in `ℤ²`; `n` empty; `G ⊄ S` | irreducibles `(1,0..k)`; `(p,q) = (1,j) + (p-1,q-j)`, `j = max(0, q-k(p-1))` stays in cone; no rows: none irreducible, hypothesis fails | true; `G ⊆ S` is in the Lean | none |
| 1.5 integer Farkas | `2x = 1`; `2x₀+3x₁ = 1`; no rows; no columns | `y = 1/2`: `yA = 1`, `yb = 1/2`; `(2,-1)` solves, `y ∈ ℤ`; no columns: both sides `b = 0` | true both directions | none |
| 2.1 integer hull theorem | `P = {1/2}`; half-strip `x₀ ≥ 0, |x₁| ≤ 1/2`; empty hull | `rec{1/2} = {0}`, `rec ∅ = ℝ`; hull of strip `{x₀ ≥ 0, x₁ = 0}`, same recession set | true; nonemptiness needed | none |
| 2.2 attainment | `-x ≤ 0, c = 1`; `{1/2}`; `2x₀+2x₁ ≤ 3, x ≥ 0, c = (1,0)` | no maximiser; no integral point; LP value `3/2`, integral value `1` at `(1,0)` | true | none |
| 2.3 irrational cone | points `(1, ⌊√2 k⌋/k)`; limit `(1, √2)` | in hull as `(1/k)(k,⌊√2k⌋) + (1-1/k)0`; limit has `√2x₀ - x₁ = 0`, forces `x = 0` | not closed | none |
| 3.1 closure is a polyhedron | `P = ∅`; no rows; triangle `k = 1`; rows `x ≤ 0, -x ≤ 0` | cuts `x₀+x₁ ≤ ⌊3/2⌋ = 1`, `x₀-x₁ ≤ 0`; closure vertices `(0,0),(1/2,1/2),(0,1)`; `⌊u⌋b + ⌊fb⌋ = ⌊ub⌋` | true; finitely many cuts though infinitely many `f` | none |
| 3.2 closures of faces | `[0,1]`, `a = 2, β = 1` (not valid); `a = 2, β = 2`; `F = ∅` | not valid: `∅` against `{1/2}`; valid: both `{1}`; `⌊δ + λβ⌋ = ⌊δ⌋ + λβ` for integer `λ ≥ -μ` | true; validity needed | none |
| 3.3 Chvátal–Schrijver | `[0,1/2]`; half-strip; line `2x₀+4x₁ = 1`; cone of 2.3; `ι` empty | `{0}` after one round; half-line after one; cuts `≤ 0` and `≤ -1`: `∅`; irrational cone never equal | true; route complete (Steps A, B, slicing, peeling checked) | none |
| 3.4 triangles | `k = 0, 1`; `c₀ ≤ 0`, `c₀ ≥ 1` | `k = 0`: line `x₀ = 0`; `(a-1)c₀ + c₁/2 ≤ max(0,c₁) ≤ ⌊d⌋`, or `≤ d - 1 < ⌊d⌋`; `(k-t,1/2)` off the segment for `t < k` | true; `k ≥ 1` needed | none |
| 4.1 integral optimal values | `{x ≤ 1/2}`; line `x₀ = 1/2`; no rows; empty `P`; no columns | max `1/2`, hull `{x ≤ 0}`; hull `∅`; only `c = 0` attains; both sides `∅` | true, also without vertices | none |
| 4.2 `IsTDI` and its theorem | `(1), b = 1/2`; `(2), b = 2`; `[0,1]`; half-plane `x₀ ≤ 1`; empty `P` | TDI, not integral; integral, `y = 1/2` only: not TDI; minima at `(0,c)`, `(-c,0)`; empty `P`: no minimum attained | definition is the literature's; `b` integral needed | none |
| C01: 1.1 against the library | `E` with no rows in the library lemma | equality terms vanish: `u ≥ 0, uA = c, ub ≤ δ`, the conclusion of 1.1 | present at main's pin, absent at the branch's | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConvexAnalysisAndDuality 1.4 | on main, `### 1.4 Linear alternatives` | yes: `A x = b, x ≥ 0` solvable iff no `y` with `Aᵀy ≥ 0`, `b·y < 0`, real matrices, finite index types | sign missing (N01) |
| 1.2 | ScatteringDiagrams §1.1 | on main, bullet "Rational Minkowski–Weyl" | yes: cones cut out by rational functionals with zero offsets are those generated by finitely many lattice vectors | normed space with integral lattice; `(n → ℝ) × ℝ` qualifies |
| 1.3 | ScatteringDiagrams §1.1 | same | yes: the converse direction of the same sentence | none |

- Downstream use: 3.3 (finitely many closures reach the integer hull), 4 clauses: polyhedron of an integer system → `intPolyhedron`; closure → `chvatalClosure`; iterate → Mathlib `Nat.iterate`; integer hull → `integerHull`. All in `Suggested.lean`.
- Downstream use: 4.2 (TDI with integral `b` gives `P = integerHull P`), 3 clauses: `IsTDI` → definition in 4.2; rational polyhedron → written out with `Matrix.map`; `integerHull` → Conventions. 2.1 (integer hull theorem), 3 clauses: `intPolyhedron`, `integerHull`, `recessionSet`, all defined here. Taken from the README's Summary; LatticePointEnumeration on main cites 1.4 as the owner of the minimal Hilbert basis.
- Source locators read at the text: Thomas2008 19 (Lemma 2.2 line 110, Theorems 2.3, 2.7, 3.3, 3.6, 8.2 line 709, Lemma 8.5 line 744, Remark 8.6, Example 9.2, Theorem 9.3, 10.11, 10.12, 10.13, 10.14 line 1410, 10.16, Example 11.4, Exercise 11.5, Corollary 13.3 line 1665, printed pages); Kaibel2010 5 (Theorems 21, 22 lines 489–499, §2.2 line 517, Theorem 25, attributions line 662); Gerards 2 (statement (5), Remark (i), p. 30).
- Library declarations opened at the branch's pins: Tau Ceti `Matrix.exists_isHermiteDecomposition`, `Matrix.IsHermiteDecomposition.rank_eq`, `Matrix.IsHermiteNormalForm.det_pos`, `TauCeti.Toric.isIntegralLattice_of_basis`, `TauCeti.Toric.IsIntegralLattice.prod`, `AddSubmonoid.FG.comap`, `TauCeti.exists_forall_dual_pos_iff`, `TauCeti.IsConvexPolyhedron`, `TauCeti.Toric.IsLatticeRational`; Mathlib 11 names of the contracts, all present; `IsRationalPolyhedron`, `integerHull`, `recessionCone`, a Farkas file: absent at these pins, as the README says.
- Cross-roadmap citations resolved on main: ScatteringDiagrams §1.1, ConvexAnalysisAndDuality §§1.3, 1.4, 5.3, IntegerPolyhedraAndTotalUnimodularity (conventions and scope section), TensorProductCombinatorics §1.3; the open HellyTypeTheoremsAndPiercing states Doignon–Bell–Scarf as the README says.

Overlap check: read IntegerPolyhedraAndTotalUnimodularity (main and its open revision), ConvexAnalysisAndDuality, FiniteLinearConstraintCertificates; nothing shared. The cone form of rational Minkowski–Weyl is ScatteringDiagrams', Farkas' lemma is ConvexAnalysisAndDuality's, and both are cited, not restated. Ownership against the other open pull requests was checked by search of their READMEs (integer hull, Chvátal, Gomory, Hilbert basis), not by reading each.

- Automatic checks: all passed. Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`, no UPWARD or CYCLE line. The section check is unavailable in this checkout. `Suggested.lean` elaborates, 14 `sorry` warnings and nothing else; the elaborated types were compared with the README statements (the definitions `integerHull` and `recessionSet` lose an unused `[Fintype n]`, which changes nothing); the one-tactic probe (`simp`, `rfl`, `infer_instance`) closes none of the 14 theorems.
- Pull request text against the head: title, the list of targets, "14 theorems … 7 definitions" and the four "Builds on" entries agree with the files; nothing to correct.
- Filed text: none found.

Source independence: 31 passages compared with 3 sources (26 locators and the routes of 1.4, 1.5, 2.1, 3.2, 4.1 against the sources' proofs), none shared; largest share Thomas2008, 13 of 19 locators in the layers; contents compared with Thomas2008 (Layer 1 draws on Chapters 2, 3, 9, 13, Layer 2 on 8, Layer 3 on 10–11, Layer 4 on 8 and 10): independent. Lee's notes could not be read.

Research link: 3.1 and 3.3 are Schrijver's theorem (1980) on Chvátal closures, the input from which Gerards (1990) derives the Cook–Gerards–Schrijver–Tardos (1986) bound on Chvátal rank; 2.1 is Meyer's theorem (1974); 4.2 is the Edmonds–Giles integrality theorem (1977). Rests on Gerards and Kaibel as read.

Scope: mainstream mathematics — Gerards, DIMACS Ser. Discrete Math. Theoret. Comput. Sci. 1 (AMS, 1990), read, states 3.1 and 3.3; Kaibel's and Thomas's texts, read, attribute 1.4, 1.5, 2.1, 4.2 to Meyer, Math. Programming 7 (1974) and Schrijver's book (Wiley, 1986), by theorem number. Combinatorial optimization; no cited author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- Lee, IE 631 Lecture 16, Theorems 16.2 and 16.3 (cited for 3.1): the sources service does not accept the host as an author's page, so the text was not read. 3.1 was checked by its own route and against Gerards, who states the polyhedrality and attributes it to Schrijver.
- The statements about PaperLib, formal-papers-2021, prove2me and pnp in the scope section: only `PaperLib/Optimization/IntegerProgramming/Basic.lean` was opened; the other credits were not checked.
- The section check: unavailable in this checkout.

## Source issues

- **Misprint** in Thomas2008 at the proof of Theorem 10.16, p. 45: the source says the integral alternative is given by a theorem whose number is left unresolved; it should be Corollary 13.3; affects nothing.
- **Misprint** in Thomas2008 at the proof of Lemma 8.5, step (6) ⇒ (3), p. 28: the source says the multiplier `y` may be shifted by an integer vector with as many entries as there are variables; it should be one entry per row of the subsystem; affects nothing.
- **Gap** in Thomas2008 at the proof of Corollary 13.3, p. 54: the source says linearly independent rows may be assumed once a rational solution exists; it should add that the integrality hypothesis restricts to a row basis and that denominators are cleared first; affects the proof.

## For the human reviewers

- Pins: the branch pins Tau Ceti `2fd255d`, main pins `f98bd9c`, whose `TauCeti/Geometry/Convex/Cone/Farkas.lean` proves 1.1 (C01). The review was made at the branch's pins, as instructed.
- Sources: 13 of the 19 locators in the layers go to Thomas's unpublished lecture notes, one to Lee's course notes, four to an arXiv survey; Schrijver's book (Wiley, 1986), which those texts cite for the same theorems, is not cited.
- Reuse: the README says PaperLib (google-deepmind/formal-papers, Apache-2.0) proves 1.1–1.3, 2.1, 3.1 and parts of 3.2, 3.3. Its `integerHull` has this file's name and shape, and its `Matrix.farkas_affine` the binder names `hne`, `c`, `δ`, `u` of 1.1, as an iff.
- Not tested: Lee's notes (one locator, for 3.1) could not be read legally; the README's remark that Lee's finiteness step fails for infinitely many multipliers was not checked against the text.
