# Review of TransferMatrixMethod (pull request #3904 at f01ad0d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result (2.1–2.3, 3.1, 3.2, 4.1–4.4) and every Check was recomputed by exact brute force on the literal definitions of `Suggested.lean` and none failed; the Noonan–Zeilberger locators were read and agree. There are two small corrections (two definitions that are Mathlib's Kleene star and language power under other names; a roadmap on main that already states Newton's recurrence over every commutative ring) and no format note, none blocking. One thing is left to the humans: Stanley's text, which carries 17 of the 21 page locators, could not be read through the project's sources service, so its locators and the arrangement against its contents were not checked.

## C01 — `freeHull B` and `productsOf B k` are Mathlib's Kleene star and `k`-th power of the language `B`, and the README does not say so

An implementer of Layer 4 who takes the two definitions as new objects rebuilds an API that the pinned Mathlib has, and a reader cannot tell that `B*` here is the library's notion. In `Mathlib/Computability/Language.lean`, `Language α` is `Set (List α)`, `Language.mem_kstar` reads `x ∈ l∗ ↔ ∃ L, x = L.flatten ∧ ∀ y ∈ L, y ∈ l`, and `Language.mem_pow` reads `x ∈ l ^ n ↔ ∃ S, x = S.flatten ∧ S.length = n ∧ ∀ y ∈ S, y ∈ l`; these are the bodies of `freeHull` (`Suggested.lean`, line 164) and `productsOf` (line 194) up to the order of the conjuncts. I checked both equivalences at the pin (`u ∈ freeHull B ↔ u ∈ KStar.kstar B` and `u ∈ productsOf B k ↔ u ∈ B ^ k`, each by one `rw` with the Mathlib lemma and a reordering). Mathlib also has `Language.kstar_eq_iSup_pow` (`B* = ⋃ₖ Bᵏ`) and `Language.one_add_self_mul_kstar_eq_kstar`, which are the set-level steps of the routes of 4.1 and 4.3. Likewise `conjugateHull C` is `{v | ∃ u ∈ C, u ~r v}` with Mathlib's `List.IsRotated`.

The smallest change: say in 4.1 and 4.3 that the two sets are Mathlib's `KStar.kstar` and power of `B` read as a `Language α` (or define them so), and list `Language.mem_kstar`, `Language.mem_pow` and `List.IsRotated` under "From Mathlib". No statement changes.

## C02 — The Scope says Newton's identity over every commutative ring is found only outside Tau Ceti's roadmaps, but RepresentationTheory/SchurWeyl §7.8 on main states it

In "Not owned here" (README, lines 551–555) the sentence "Over every commutative ring it is proved in coefficient form in cslib-frontier (below)" follows a citation of DeligneWeightsAndPurity §0.10 (ii) for the field case only, so a reader concludes that no roadmap owns the general form and that the remark "combined with 2.1 it gives the generating function of the cyclic counts" has no supplier over a ring. SchurWeyl §7.8 ("Matrix trace specialisation of Newton's identities") on main proves `r c_r(A) = −∑_(j=1)^r c_(r−j)(A) tr(A^j)` for `A` over any commutative ring and every `r > 0`, with `c_r` the coefficients of `Matrix.charpolyRev A`, and its `Suggested.lean` states it as `matrixTraceNewton`; that is the coefficient form of `−X Q′/Q = ∑ tr(Aⁿ) Xⁿ` at the generality of Layer 2.

The smallest change: add "RepresentationTheory/SchurWeyl §7.8 states the recurrence over every commutative ring" to that bullet (the same clause would be right in the pull request's description, under Boundaries).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 walk generating function (cited, not a target) | `A = (1 1; 1 0)`; Tau Ceti `Matrix.coeff_adjugate_one_sub_X_smul_apply` opened | `det(1−XA) = 1−X−X²`, `adj₁₁ = 1`; declaration states coeff `m` of adjugate entry `= (∑_{k≤m} c_k • A^(m−k)) i j` | agrees with README | none |
| 1.2 `wordSeries` | all words on 2 letters, weights 2,3; `C = ∅`; empty alphabet | coefficients `1, 5, 25, 125`; `0`; `1, 0, 0` (only `[]`) | definition is the intended sum | none |
| 2.1 cyclic trace | Ex. 4.7.6; no cyclic `11`; `[] ∈ F`; empty alphabet `m = 0, 1`; 120 random weighted `(F, m)`, 1–3 letters, `n ≤ 7` | both sides `2, 6, 11, 26, 57, 129, 289`; `1, 3, 4, 7, 11, 18`; `0 = 0`; `0 = 0`; equal in all 120 | true; control `F = {101}`, `m = 1`: `tr A³ = 8` against 5 words | none |
| 2.2 transfer-matrix count | Ex. 4.7.7 `m = 2`; `[] ∈ F`; empty alphabet; same 120 random cases, `m ≤ n ≤ 7` | both sides `8, 17, 37, 81, 177, 388, 849` for `n = 2..8`; `0 = 0`; equal in all 120 | true; `n < m` control: `2` against `4` | none |
| 2.3 rationality, `deg P < m + \|α\|^m` | `11` unweighted and weights 2,3; Ex. 4.7.6; Ex. 4.7.7; empty alphabet; 120 random | `P = 1+X`; `P = 1+3X`, `Q = 1−2X−6X²`; `P = 1+X`; `P` of degree 6 `< 11`; `P = 1` or `0`; coefficients vanish from `m + p` on in all 120, bound attained (degree `m+p−1`) in 40 | true, bound sharp | none |
| 3.1 cluster theorem | `{11}`; `{SEX, XE}`; nested `{a, aa}`; `F = ∅`; `[] ∈ F`; 150 random sets (nested and one-letter words included), `n ≤ 6` | `C = −X²+X³−…`, `f = 1,2,3,5,8`; `C = −X²−X³+X⁴`, `f = 1,3,8,20,50,125,313`; `C = −X`, `f = 1/(1−X)`; `C = 0`; product `= 1` in all 150 | true; `F = {[]}` control: left side `0` | none |
| 3.2 linear system | `{11}` weights 2,3; `{PIPI, CACA}` on 4 letters; 100 random reduced sets | `C = −9X²+27X³−81X⁴`; `C[PIPI] = −X⁴+X⁶−X⁸`; both conjuncts hold in 100 of 100 | true; `{a, aa}`: second equation gives `−1` at `X²`, actual `0`; fails on 38 of 50 non-reduced sets | none |
| 4.1 `B*(1 − B) = 1` | `{0,10}`; `∅`; `α`; 251 random sets with unique factorisation through length 8 | `B* = 1,1,2,3,5,8,13`; `1·1 = 1`; `1/(1−sX)`; holds in 251 of 251 | true; control `{a, aa}`: fails | none |
| 4.2 `isVeryPure_iff` | `{0,10}`, `{a,ab}`, `{aa}`, `{abc,ca,b}`; 251 random | (UCF, second condition) = (T,T), (T,T), (F,F), (F,F); equal in 251 of 251 | true; without unique decodability `{a,aa}` gives (F,T), so the hypothesis is used | none |
| 4.3 `n f_k(n) = k g_k(n)` | `{0,10}` `n=4,k=3`; all `k ≤ 9`, `n ≤ 8` on 185 random very pure sets; `B = ∅`; `k = 0`, `n = 0` | `4·3 = 3·4`; equal in 185 of 185; `0 = 0` | true; control `{aa}`: `2·1 ≠ 1·1` | none |
| 4.4 `B̃ = X B* B′`, `X (B*)′ = B* B̃` | `{0,10}`; `{a,ab}` weights 2,3; `α` weights 2,−5; `∅`; 185 random very pure sets | `B̃ = 1,3,4,7,11,18`; `g(4) = 184` both sides; `B̃ = (−3)ⁿ`; `0 = 0`; both identities in 185 of 185 | true; control `{aa}`: `2` against `g(2) = 1` | none |
| `IsCyclicFactor`, `IsCluster` (definitions) | `101` in `011`, `110` (wraps), `11` in `1` (longer than word), `[]` in `[]`; `{(0,0),(1,1)}` on `aa` | cyclic factor: yes, yes, yes, no; not a cluster (boundary 1 uncovered) | the definitions give the README's counts above | none |
| C01: `freeHull`, `productsOf` against Mathlib | elaborated at the pin | `u ∈ freeHull B ↔ u ∈ KStar.kstar B` and `u ∈ productsOf B k ↔ u ∈ B ^ k` both close by `Language.mem_kstar` / `Language.mem_pow` | same sets | C01 |
| C02: Newton's recurrence | SchurWeyl §7.8 and its `matrixTraceNewton` on main; cslib-frontier file at `2fa0fb67` | both state `r c_r = −∑ c_(r−j) tr(A^j)` over `[CommRing R]` | a roadmap on main has the general form | C02 |

- Downstream use: rationality 2.3 (README Summary), 5 clauses: finite alphabet and weights in a commutative ring → Conventions; `F` with lengths `≤ m+1` → hypothesis `hF`; transfer matrix → `factorMatrix` (2.1); `det(1 − X A)` → Mathlib `Matrix.charpolyRev`; avoider series → `wordSeries`, `Avoids` (1.2, 2.1).
- Downstream use: cluster theorem 3.1 (README Summary), 4 clauses: `[] ∉ F` → hypothesis; avoider series → 1.2, 2.1; letter sum `(∑ w a) X` → Mathlib `PowerSeries.C`, `X`; cluster series → `IsCluster`, `clusterSeries` (3.1).
- Downstream use: conjugates of a very pure submonoid 4.4 (README Summary), 4 clauses: very purity → `IsVeryPure` (4.2) over Mathlib `InformationTheory.IsUniquelyDecodable`; `B*` → `freeHull` (4.1); cyclic shifts → `conjugateHull` (4.3); derivative → Mathlib `PowerSeries.derivative`. All three are stated in `Suggested.lean`.
- Source locators checked against the text: 5 of Noonan–Zeilberger (hypotheses and weight, p. 4, NoonanZeilberger lines 147–165; example `a(n) = 1, 3, 8, 20`, lines 149–150; cluster theorem, p. 7, line 282; set and linear equations, pp. 8–9, lines 338–358; `PIPI`/`CACA`, p. 9, lines 370–378). Stanley: 0 of 17 (see Not verifiable).
- Library declarations opened at the pin: 17 (Tau Ceti `Matrix.coeff_adjugate_one_sub_X_smul_apply`, `Matrix.natDegree_charpolyRev_le`, `Matrix.charpolyRev_eq_reflect` in `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`, `PowerSeries.logOf_eq_mk_iff` in `TauCeti/RingTheory/PowerSeries/Log.lean`; Mathlib `Matrix.charpolyRev`, `Matrix.eval_charpolyRev`, `Matrix.aeval_self_charpoly`, `Polynomial.coeff_reflect`, `PowerSeries.trunc`, `InformationTheory.IsUniquelyDecodable` and `.epsilon_notMem`, `List.rotate_append_length_eq`, `List.rotate_rotate`, `List.length_rotate`, `Finset.sum_powerset_neg_one_pow_card`, `SimpleGraph.adjMatrix_pow_apply_eq_card_walk`, `Language.mem_kstar`/`mem_pow`). All exist with the stated content.
- Cross-roadmap citations resolved on main: 8 (DeligneWeightsAndPurity §0.10 (ii); IharaZetaFunction's use of it; GraphSpectra 1.3; PeriodicNonnegativeMatrices; PeriodicPointsOfHyperbolicToralAutomorphisms; DirectedMatrixTreeAndBEST; CombinatoricsOfWords; EntropyAndSourceCoding). Each says what the README attributes to it. No supplier citation of another roadmap.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (9 theorems). `#check @name` on the declarations: the theorems keep `[CommRing R] [Fintype α] [DecidableEq α]` and every hypothesis of the README; the `Prop`-valued definitions drop only the instance binders they do not use. One-tactic probe (`rfl`, `simp`, `simp_all` with the definitions unfolded): none of the 9 closes.
- Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed at this head; none set aside.
- Overlap check: read CombinatoricsOfWords, EntropyAndSourceCoding, DirectedMatrixTreeAndBEST (main), RiffleShufflesAndFiniteFieldPolynomials, DeletionCorrectingCodes (open); nothing shared. Unique decodability is Mathlib's (used, not restated); Lyndon words, necklaces and de Bruijn sequences stay with CombinatoricsOfWords and DirectedMatrixTreeAndBEST. Ownership against the open pull requests was searched by object (very pure, cluster method, factor avoidance, `charpolyRev`): no second owner.

Source independence: 6 passages compared with 1 source (Noonan–Zeilberger: cluster definition, peeling step, theorem, overlap polynomial, linear system, example), none shared; largest share Stanley, 17 of 21 page locators; Stanley's text and contents could not be read, so wording and arrangement against it were not compared.

Research link: Layer 3 is the cluster theorem of Goulden and Jackson (1979) in the form of Noonan and Zeilberger (1999), who extend it; Layers 2 and 4 are the results of Stanley, Enumerative Combinatorics 1, §4.7, as the README cites them. Rests on the README's references and the Noonan–Zeilberger text.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, 2nd ed.: all locators of 1.1, 2.1–2.3 and 4.1–4.4 (Theorem 4.7.2, Corollary 4.7.3, Examples 4.7.6, 4.7.7, 4.7.15, Propositions 4.7.8, 4.7.11–4.7.13, Lemma 4.7.14, (UCF), (4.41), pp. 573–586). The sources service refused the README's URL (it could not show the page to be the author's) and found no other legal copy by citation; I looked nowhere else. The statements themselves were verified by computation, independently of the source.
- That Stanley leaves the proof of Proposition 4.7.12 to the reader, and that his cyclic statement is "suitably interpreted for small n": same reason.
- Related formal work in atlas-lean (three files) and rwst/lean-code: not opened. Opened and confirmed: the cslib-frontier file at `2fa0fb67` (`Matrix.charpolyRev_newton`, `Matrix.derivative_det_adjugate`, over `[CommRing R]`) and the existence, authors and ancillary Lean files of arXiv:2609.30817v2.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's text carries 17 of the README's 21 page locators and could not be read through the sources service; its locators, wording and table of contents (§4.7) were not compared with the README.
- Licence: the README cites Stanley from `math.mit.edu/~rstan/ec/ec1.pdf` (References, line 639); the sources service could not classify that host as the author's page.
- Scope: Layers 2 and 4 are textbook results (Stanley §4.7); the one research article cited for a target is Noonan–Zeilberger 1999 (Layer 3). The README names no downstream consumer.
