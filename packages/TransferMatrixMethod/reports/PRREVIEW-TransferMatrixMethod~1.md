# Review of TransferMatrixMethod (pull request #3904 at f01ad0d)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine stated results (2.1–2.3, 3.1, 3.2, 4.1–4.4) and every Check were recomputed by exact brute force on the literal definitions of `Suggested.lean`, with random integer letter weights, and none failed; the negative controls fail as the README says; the Noonan–Zeilberger locators were read and agree. There are five small corrections (three definitions that are Mathlib's Kleene star, language power and rotation relation under other names; a roadmap on main that states Newton's recurrence over every commutative ring; a roadmap on main that copies two of this roadmap's definitions and is not named; a finiteness hypothesis 4.2 does not use; the missing `core` key) and three format notes, none blocking. Left to the humans: Stanley's text, which carries 24 of the README's 33 page locators, could not be read through the project's sources service, so its locators, wording and table of contents were not compared.

## C01 — `freeHull B`, `productsOf B k` and `conjugateHull C` are Mathlib's Kleene star, language power and rotation relation, and the README does not say so

An implementer of Layer 4 who takes these as new objects rebuilds an API the pinned Mathlib has, and a reader cannot tell that `B*` here is the library's notion. In `Mathlib/Computability/Language.lean`, `Language α` is `Set (List α)`; `Language.mem_kstar` reads `x ∈ l∗ ↔ ∃ L, x = L.flatten ∧ ∀ y ∈ L, y ∈ l` (proved by `Iff.rfl`) and `Language.mem_pow` reads `x ∈ l ^ n ↔ ∃ S, x = S.flatten ∧ S.length = n ∧ ∀ y ∈ S, y ∈ l`. These are the bodies of `freeHull` (`Suggested.lean`, line 164) and `productsOf` (line 194) up to the order of the conjuncts and the side of the equation. The same file has `Language.kstar_eq_iSup_pow` (`B* = ⋃ₖ Bᵏ`), the set-level step of the routes of 4.1 and 4.3. `conjugateHull C` (line 190) is `{v | ∃ u ∈ C, u ~r v}` with `List.IsRotated` (`Mathlib/Data/List/Rotate.lean`: `∃ n, l.rotate n = l'`).

The smallest change: say in 4.1 and 4.3 that the three sets are Mathlib's `KStar.kstar B`, `B ^ k` (for `B` read as a `Language α`) and the `List.IsRotated`-closure of `C`, or define them so, and list `Language.mem_kstar`, `Language.mem_pow` and `List.IsRotated` under "From Mathlib". No statement changes.

## C02 — The Scope gives only an outside repository for Newton's identity over a commutative ring, but RepresentationTheory/SchurWeyl §7.8 on main states it

In "Not owned here" (README, lines 551–555) the field case is cited to DeligneWeightsAndPurity §0.10 (ii) and the sentence "Over every commutative ring it is proved in coefficient form in cslib-frontier (below)" follows, so a reader concludes that no roadmap owns the form that Layer 2 needs to turn 2.1 into `−X Q′/Q` with weights in a ring. RepresentationTheory/SchurWeyl §7.8 ("Matrix trace specialisation of Newton's identities") on main states `r c_r(A) = −∑_{j=1}^{r} c_(r−j)(A) tr(Aʲ)` for a matrix over any commutative ring and every `r > 0`, with `c_r` the coefficients of `Matrix.charpolyRev A` (its `matrixTraceNewton`). That is the coefficient form of the identity at the generality of 2.1.

The smallest change: add to that bullet that RepresentationTheory/SchurWeyl §7.8 states the recurrence over every commutative ring. The same clause would be right in the description's "Boundaries".

## C03 — PlaneTreesAndDissections on main states `freeHull` and `IsVeryPure` in full and applies 4.3, and the Scope does not name it

A reader of "Scope and ownership" learns of five neighbours but not of the one roadmap on main that uses Layer 4. PlaneTreesAndDissections writes out both definitions (its Conventions and §1.2; its `Suggested.lean` declares them in its own namespace with the same bodies), says that TransferMatrixMethod owns the criterion 4.2 and the series of §§4.1–4.4, proves that tree words are very pure, and combines its §1.3 with "TransferMatrixMethod §4.3" for the count of plane forests by type. So this roadmap is the owner and that one holds a copy; the Scope here should say it, so that the two definitions are kept in step.

The smallest change: one bullet in "Not owned here" (or a sentence under "Owned here"): PlaneTreesAndDissections restates the two definitions of 4.1–4.2 over an arbitrary alphabet, proves that tree words satisfy them, and applies 4.3; nothing of it is restated here. SymbolicMethodAndCombinatorialClasses and PatternRacesAndPenneysGame on main also name this roadmap as the owner of 4.1, 4.3–4.4 and of `overlapPoly`; they need no change here.

## C04 — `isVeryPure_iff` assumes a finite alphabet with decidable equality, which neither its statement nor its route uses

The elaborated type of `isVeryPure_iff` is `∀ {α} [Fintype α] [DecidableEq α] (B : Set (List α)), …`: the section's instance binders are attached although `freeHull`, `IsVeryPure` and Mathlib's `IsUniquelyDecodable` need none, and the route of 4.2 sums nothing. The copy of the definitions in PlaneTreesAndDissections is over an arbitrary alphabet, and its tree words live over `ℕ`, where the criterion as stated here cannot be applied. The statement holds without the hypothesis (the route of 4.2 is word-by-word).

The smallest change: state `isVeryPure_iff` outside the `variable` block that carries `[Fintype α] [DecidableEq α]` (or in a section with `{α : Type*}` only), and say in 4.2 that the alphabet is arbitrary there; 4.1, 4.3 and 4.4 keep the finite alphabet their series need.

## C05 — `metadata.toml` has the topic `math.CO` and no `core = true`

Enumerative combinatorics is one of the core areas, and its neighbours on main (PlaneTreesAndDissections, CombinatoricsOfWords, GraphSpectra) carry the key. Without it the roadmap is passed over by workers that choose among core roadmaps. Add the line `core = true` after the topic.

## N01 — Sections 1.1 and 1.2 have no `*Needs:*` line

Layer 1's Dependencies say "Mathlib and Tau Ceti only"; a line on each section (1.1: Tau Ceti `Matrix.coeff_adjugate_one_sub_X_smul_apply`, `Matrix.natDegree_charpolyRev_le`; 1.2: Mathlib `PowerSeries.mk`) lets them be scheduled like the others.

## N02 — "divided by `w(u)`" in step 2 of the route of 2.2 (line 188)

The weights lie in a commutative ring and `w(u)` may be `0` or a zero divisor; "the sum of the weights `w(b_(m+1)) ⋯ w(bₙ)` of the letters after the prefix" says the same without a division.

## N03 — The Layer 2 example titled "Cyclic and linear counts with weights" (line 244) gives only the linear counts

For `w(0) = 2`, `w(1) = 3` the cyclic counts are `tr(Aⁿ) = 2, 16, 44` for `n = 1, 2, 3`; add them or shorten the title.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 walk generating function (cited) | `A = (1 1; 1 0)`; Tau Ceti declaration opened | `det(1−XA) = 1−X−X²`, `adj₁₁ = 1`; declaration: coeff `m` of adjugate entry `= (∑_{k<m+1} c_k • A^(m−k)) i j` | agrees with README | N01 |
| 1.2 `wordSeries` | all words, weights 2, 3; empty alphabet; `[] ∈ C` or not | `1, 5, 25`; `1, 0, 0`; constant coefficient `1` or `0` | intended sum | N01 |
| 2.1 cyclic trace | Ex. 4.7.6; no cyclic `11`; `[] ∈ F`; empty alphabet `m = 0, 1, 2`; `n < m`; 339 random weighted `(F, m)`, 1–3 letters, words of length ≤ 3 (empty word included), `n ≤ 6` | `2, 6, 11, 26, 57` both sides; `1, 3, 4, 7, 11, 18`; `0 = 0`; `0 = 0`; equal in 339 of 339 | true; control `F = {101}`, `m = 1`: `tr A³ = 8` against 5 words | none |
| 2.2 transfer-matrix count | Ex. 4.7.7, `m = 2`; `m = 0`; same 339 cases, `m ≤ n ≤ 6` | `1, 3, 8, 17, 37, 81, 177, 388, 849`; `[[] avoids F]·aⁿ`; equal in 339 of 339 | true; `n < m` control `2` against `4` | N02 |
| 2.3 rationality, `deg P < m + \|α\|^m` | `11` plain and weights 2, 3; Ex. 4.7.6; empty alphabet; same 339 cases | `P = 1+X`, `Q = 1−X−X²`; `P = 1+3X`, `Q = 1−2X−6X²`; `P = 1+X`, `Q = 1−2X−X²+X³`; `P = 1` or `0`, `Q = 1`; coefficients vanish from `m+p` on in all | true | N03 |
| 3.1 cluster theorem | `{11}`; `{SEX, XE}`; nested `{a, aa}`; 120 random sets of ≤ 3 nonempty words of length ≤ 3 over 1–3 letters (nested, one-letter), `n ≤ 6` | `C = −X²+X³−X⁴…`; `C = −X²−X³+X⁴`, `f = 1, 3, 8, 20, 50, 125`; `C = −X`, `f = 1, 1, 1…`; product `= 1` in 120 of 120 | true; control `F = {[]}`: left side `0` | none |
| 3.2 linear system | `{11}` weights 2, 3; 84 random reduced sets; `{a, aa}` | `f = 1, 5, 16, 62, 220`; both conjuncts in 84 of 84; `{a, aa}`: first conjunct holds, second fails (`−1` against `0` at `X²`) | true; fails on 30 of 36 non-reduced sets | none |
| 4.1 `B*(1 − B) = 1` | `{0,10}`, `{a,ab}`, `{aa}`, `{abc,ca,b}`, `∅` (also empty alphabet), `α`; every set of ≤ 3 words of length ≤ 3 over 1 and 2 letters, through length 7 | product `= 1` whenever factorisation is unique through length 7 | true; control `{a, aa}` fails | C01 |
| 4.2 `isVeryPure_iff` | same sets | (UCF, second condition) = (T,T), (T,T), (F,F), (F,F), (T,T), (T,T); equal on every uniquely decodable set of the sweep | true; `{a, aa}` gives (F,T): unique decodability is used | C03, C04 |
| 4.3 `n f_k(n) = k g_k(n)` | `{0,10}` `n = 4, k = 3`; all `k, n ≤ 7` on the 84 very pure sets of the sweep; `k = 0`; `n = 0` | `4·3 = 3·4`; equal in 84 of 84; `0 = 0` | true; control `{aa}`: `2·1 ≠ 1·1` | C01 |
| 4.4 `B̃ = X B* B′`, `X (B*)′ = B* B̃` | `{0,10}`; `{a,ab}` weights 2, 3; `α`; `∅`; the 84 very pure sets | `B̃ = 1, 3, 4, 7, 11, 18`; `g(4) = 184` both sides; both identities in 84 of 84 | true; control `{aa}`: `2` against `g(2) = 1` | none |
| `IsCyclicFactor` (definition) | `11` in `1`; `[]` in `[]`; `101` in `011` | yes (elaborated, `decide`); no; yes (wraps) | README's convention | none |
| C02: Newton's recurrence | RepresentationTheory/SchurWeyl §7.8 and `matrixTraceNewton` on main | `r·c_r = −∑_{j<r} c_(r−j−1) tr(A^(j+1))`, `[CommRing R]`, `0 < r` | a roadmap on main has the general form | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none | no `*Needs:*` line cites another roadmap | n/a | n/a | suppliers are Mathlib, Tau Ceti and this roadmap's own sections |

- Downstream use: forest count by type in PlaneTreesAndDissections §1.3 through 4.3, 4 clauses: finite alphabet → its `finTreeWords M` over `Fin M`; very purity → its `isVeryPure_finTreeWords`, same body as `IsVeryPure` here; one indeterminate per letter → `R` any commutative ring; `n f = k g` → `natCast_mul_coeff_productsOf`.
- Downstream use: rationality 2.3 (README Summary), 5 clauses: weights in a commutative ring → Conventions; lengths `≤ m+1` → `hF`; transfer matrix → `factorMatrix` (2.1); `det(1 − X A)` → Mathlib `Matrix.charpolyRev`; avoider series → `wordSeries`, `Avoids`.
- Downstream use: cluster theorem 3.1 (README Summary), 4 clauses: `[] ∉ F` → hypothesis; avoider series → 1.2, 2.1; letter term → Mathlib `PowerSeries.C`, `X`; cluster series → `IsCluster`, `clusterSeries`. All three are stated in `Suggested.lean`.
- Source locators checked against the text: 6 of Noonan–Zeilberger (setting and weight, p. 4, NoonanZeilberger lines 147–165; `a(n) = 1, 3, 8, 20`, line 149; clusters, p. 6, lines 250–257; cluster theorem, p. 7, line 282; set and linear equations, pp. 8–9, lines 338–358; `PIPI`/`CACA`, p. 9, lines 370–378). Stanley: 0 (see Not verifiable).
- Library declarations opened at the pin: 18 (Tau Ceti `Matrix.coeff_adjugate_one_sub_X_smul_apply`, `Matrix.natDegree_charpolyRev_le`, `Matrix.charpolyRev_eq_reflect`, `Matrix.charpolyRev_isEmpty` in `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`, `PowerSeries.logOf_eq_mk_iff`; Mathlib `Matrix.charpolyRev`, `Matrix.eval_charpolyRev`, `Matrix.aeval_self_charpoly`, `Polynomial.coeff_reflect`, `PowerSeries.trunc`, `PowerSeries.coeff_mul`, `InformationTheory.IsUniquelyDecodable`, `.epsilon_notMem`, `List.rotate_append_length_eq`, `List.rotate_rotate`, `List.length_rotate`, `Finset.sum_powerset_neg_one_pow_card`, `Language.mem_kstar`/`mem_pow`, `List.IsRotated`). Each exists and says what the README uses. Tau Ceti has no declaration on factor avoidance, clusters or very purity.
- Cross-roadmap mentions resolved on main: 12 (DeligneWeightsAndPurity §0.10 (ii), a field; IharaZetaFunction's use of it; GraphSpectra 1.3; PeriodicNonnegativeMatrices; PeriodicPointsOfHyperbolicToralAutomorphisms; DirectedMatrixTreeAndBEST; CombinatoricsOfWords; EntropyAndSourceCoding; and, naming this roadmap, PlaneTreesAndDissections, SymbolicMethodAndCombinatorialClasses, PatternRacesAndPenneysGame, NoncommutativeRationalAndAlgebraicSeries). None is a supplier.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (9 theorems); no `set_option`, no sorried data. Elaborated types compared with the README: theorems keep every stated hypothesis; definitions drop only unused instance binders (C04 for the converse). One-tactic probe (`rfl`, `simp_all`, `infer_instance`): none of the 9 closes.
- Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout and was not run. The pull request changes nothing outside the folder. Automatic checks: all passed at this head; none set aside.
- Pull request text against the head: title and description agree with the folder (a new roadmap, 9 theorems, 14 definitions, no supplier roadmap); the one omission is C02.
- Filed text: none found.

Overlap check: read PlaneTreesAndDissections, NoncommutativeRationalAndAlgebraicSeries, EntropyAndSourceCoding (main and open), CombinatoricsOfWords (main and open); `freeHull` and `IsVeryPure` are shared with PlaneTreesAndDissections, owner TransferMatrixMethod by that roadmap's own Scope (C03); nothing else shared.

Source independence: 7 passages compared with 1 source (Noonan–Zeilberger: setting, marked words, cluster definition, peeling step, theorem, overlap polynomial and linear system, examples), none shared; largest share Stanley, 24 of 33 page locators; Stanley's text and table of contents could not be read, so wording and arrangement against it were not compared.

Research link: Layer 3 is the cluster theorem of Goulden–Jackson (1979) as presented by Noonan–Zeilberger (1999), who extend it; Layers 2 and 4 are Stanley, Enumerative Combinatorics 1, §4.7; PlaneTreesAndDissections §1.3 on main uses 4.3 for Stanley's proof of the count of plane forests by type. Rests on the README, the Noonan–Zeilberger text and main.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1, 2nd ed., Cambridge University Press 2012 (library catalogues); Noonan–Zeilberger, J. Difference Equations and Applications 5 (1999) 355–377 (arXiv listing, an author's page). Combinatorics; no cited author or repository owner matches the pull request's author; Mathlib and Tau Ceti carriers.

## Filed text

Filed text: none found.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, 2nd ed.: every locator of 1.1, 2.1–2.3 and 4.1–4.4 (Theorem 4.7.2, Corollary 4.7.3, Examples 4.7.6, 4.7.7, 4.7.15, Propositions 4.7.8, 4.7.11–4.7.13, Lemma 4.7.14, (UCF), (4.41), Lemma 2.3.4, pp. 573–586). The sources service refused the README's URL (it could not show the page to be the author's) and found no other legal copy by citation; no text is held locally; I looked nowhere else. The statements themselves were verified by computation, independently of the source.
- That Stanley leaves the proof of Proposition 4.7.12 to the reader, that his cyclic statement is "suitably interpreted for small n", and that the page numbers are those of the version of 15 July 2011: same reason.
- Goulden–Jackson 1979 (cited as the origin only): not opened.
- The related formal work outside the project (cslib-frontier, atlas-lean, rwst/lean-code, the ancillary files of arXiv:2609.30817v2): not opened; no target rests on it.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's text carries 24 of the README's 33 page locators and could not be read through the sources service; its locators, wording and table of contents (§4.7) were not compared with the README.
- Licence: the README cites Stanley from `math.mit.edu/~rstan/ec/ec1.pdf` (References, line 639); the sources service could not classify that page as the author's.
