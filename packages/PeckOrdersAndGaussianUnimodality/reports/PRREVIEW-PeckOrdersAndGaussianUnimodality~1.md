# Review of PeckOrdersAndGaussianUnimodality (pull request #3326 at 162cb59)

**Verdict:** needs changes

**Summary.** Changes are needed, for three findings: the proof route of Stanley's criterion (2.2) rests on a chain lemma that 2.1 does not state, and the matching statement 2.1 does give is too weak for it (a seven-element order separates them); two definitions of `Suggested.lean` have `sorry` in their bodies; and the pull request edits the repository's top-level `README.md`. Every stated theorem, formula and Check that I recomputed is true, including the sl₂ coefficients of 4.3 and all the listed Gaussian coefficients. There are six small corrections and two format notes, none blocking; the one exact source locator (Stanley 1980, Lemma 1.1) could not be read legally and is left to the human reviewers.

## R01 (P2) — The strongly Sperner part of 2.2 uses disjoint chains across several levels, which 2.1 does not provide and which its consecutive-level matchings do not imply

An implementer who proves 2.1 as written and then follows the route of 2.2 ("the full rank of `U^{j−i}` from `V_i` to `V_j` … together with 2.1 applied to these maps", line 74) is stuck: 2.1 (lines 64–67) is stated only for `U : V_i → V_{i+1}`, its `j` in "Let `U` be order-raising and `i < j`" is never used, and so it does not apply to the maps `U^{j−i}`.

The consecutive matchings are genuinely too weak. Take levels `{a₁, a₂}`, `{b₁, b₂, b₃}`, `{c₁, c₂}` with covers `a₁ ⋖ b₁`, `a₂ ⋖ b₂`, `b₂ ⋖ c₂`, `b₃ ⋖ c₁` and `R = 2`. The rank numbers `2, 3, 2` are symmetric and unimodal; `a₁ ↦ b₁, a₂ ↦ b₂` and `c₁ ↦ b₃, c₂ ↦ b₂` are the two injections 2.1 produces (and `U` with `e_{a₁} ↦ e_{b₁}`, `e_{a₂} ↦ e_{b₂}`, `e_{b₂} ↦ e_{c₂}`, `e_{b₃} ↦ e_{c₁}`, `e_{b₁} ↦ 0` is injective `V₀ → V₁` and surjective `V₁ → V₂`). Yet `{a₁, a₂, b₁, b₃, c₁, c₂}` has 6 elements and no chain of 3, while the two largest levels hold `3 + 2 = 5`: the order is not Peck. What the route needs is the several-level statement: for `i < j`, if `U^{j−i} : V_i → V_j` is injective, there are `Nᵢ` pairwise disjoint saturated chains from level `i` to level `j` (and dually, `N_j` of them if it is surjective); the same minor-expansion argument applied to the product of the level matrices proves it. With it the route closes: for the `k` central levels choose `c + d = R` around them, take the `N_c` disjoint chains from level `c` to level `d`, and attach the outer levels by the consecutive matchings; each chain then meets a family with no `(k+1)`-chain in at most as many elements as it has in the central levels.

The smallest change: restate 2.1 for `i < j` and `U^{j−i}` with disjoint saturated chains as its conclusion (the consecutive case is `j = i + 1`), and the seven-element order above would serve as a negative-control Check.

## R02 (P2) — Two definitions of `Suggested.lean` have `sorry` in their bodies

`gradeOp` (lines 68–71) leaves `map_add'` and `map_smul'` as `sorry`, and the `GradeOrder ℕ (YoungBox m n)` instance (lines 122–125) leaves `grade_strictMono` and `covBy_grade` as `sorry`. Every later statement about `gradeOp`, `IsProctorStructure` and `YoungBox` mentions one of them, so the acceptance test rests on unproved definitions; the module docstring's "linearity and instance proofs are left as `sorry`" states the practice the file may not follow.

For `gradeOp` the fields close at the pin with `map_add' := by intros; ext; simp [mul_add]` and `map_smul' := by intros; ext; simp [mul_left_comm]` (elaborated on a copy). For the Young lattice, the cover description is itself target 4.1, so the instance cannot be proved in a line; the statements stay statable without it: 4.2 as `#{l : YoungBox m n | ∑ r, (l.1 r : ℕ) = j} = …`, and 4.3–4.4 with the binders `[GradeOrder ℕ (YoungBox m n)] (hg : ∀ l, grade ℕ l = ∑ r, (l.1 r : ℕ))` (this form elaborates on a copy). Proving the two instance fields in place is equally good.

## R03 (P2) — The pull request edits the top-level `README.md`

Besides the roadmap folder, the change adds one line to the list of roadmaps in the repository's `README.md` (after "Partial differential equations"). That list is regenerated after a merge and is not edited by hand; the description does not mention the edit. Drop that hunk from the pull request.

## C01 — The proof outline of 3.2 stops short of the theorem

"Induct on `j` to show that `e` is injective on eigenspaces with negative eigenvalue … and compare dimensions" (line 90) gives `dim M_{−k} ≤ dim M_{−k+2} ≤ …` and the mirror chain for `f`, but neither `dim M_{−k} = dim M_k` nor the injectivity of `e^k` on `M_{−k}`: the steps of `e^k` through weights `0, …, k − 2` are not injective in general. The formula does suffice, by downward induction on the weight: if `v ∈ M_{−k}` and `j ≤ k` is least with `eʲ v = 0`, then `0 = f eʲ v = eʲ f v − j (j − 1 − k) e^{j−1} v`; applying `e` gives `e^{j+1} f v = 0` with `f v ∈ M_{−k−2}`, so `f v = 0` by induction, hence `e^{j−1} v = 0`, a contradiction. So `eʲ` is injective on `M_{−k}` for all `j ≤ k`; the same for `(−h, f, e)` gives equal dimensions. Stating the outline in this form would make it reach the conclusion. (The formula itself is right: `j = 1` gives `ef − h`, `j = 2` gives `e²f − 2e(h + 1)`.)

## C02 — The cover description of `α × β` in 3.4 is Mathlib's `Prod.mk_covBy_mk_iff`

Line 94 lists "the description of covers in `α × β` (one coordinate covers, the other is equal)" as something to build. It is `Prod.mk_covBy_mk_iff` in `Mathlib/Order/Cover.lean`, line 624 at the pin. Cite it in the Mathlib contracts and keep only the `GradeOrder ℕ (α × β)` instance, which Mathlib does not have, as the target.

## C03 — The product theorem is a headline but is neither stated in `Suggested.lean` nor named there as unstated

The summary's "Such structures multiply" (3.4) and the chain structure (3.5) have no Lean counterpart, and the module docstring says only that the file "is not exhaustive". The missing carrier is the instance `GradeOrder ℕ (α × β)` with additive grade (absent from Mathlib at the pin; likewise for `Fin (t + 1)`). Either say so in the docstring, or state 3.4 with the product grading carried as a hypothesis, as in R02.

## C04 — The hypothesis `hR` of `isPeck_of_isProctorStructure` follows from the Proctor structure

If `x` has grade `g > R`, then `e_x` lies in the eigenspace of `H_R` for `2g − R > 0`, which 3.2 puts in bijection with the eigenspace for `R − 2g`, the span of level `R − g < 0`, which is zero. So a Proctor structure of total rank `R` forces `grade ≤ R`, as the README's 3.3 (which has no such hypothesis) implicitly uses. Dropping `hR` in Lean, or a sentence in 3.3 saying why the bound is automatic, would make the two agree.

## C05 — `IsPeck.card_le_of_isAntichain` is the case `k = 1` of the definition

An antichain has no chain of two elements, and the fourth clause of `IsPeck` at `k = 1` reads `#s ≤ N_{R/2}`, so the statement asks an implementer for almost nothing. If it is kept as a sanity check that the index `(R + 1 − j)/2` is right, its docstring could say so.

## C06 — Only one result carries a locator

Stanley's lemma is cited as [St80, Lemma 1.1]; Proctor's criterion (3.3), the product and chain structures (3.4, 3.5), the rank-generating function (4.2), the operators of 4.3 and Sylvester's theorem (4.5) name at most an author and a year, and "Chapters 4 and 6" stands for the whole of a book. A reader cannot check the hypotheses of 3.3 or the coefficients of 4.3 against [Pr82a] or [Pr82b] without a theorem or page number. Add one at each claim.

## N01 — Target headings

The targets are bold run-in titles ("**2.2 Stanley's criterion.**"); the house form is `### 2.2 Stanley's criterion`, which the tools that count and sample targets look for. The layers also have no `### Examples` and `### Dependencies` endings and no `*Needs:*` lines.

## N02 — Mathlib's `YoungDiagram`

Mathlib has `YoungDiagram` (`Mathlib/Combinatorics/Young/YoungDiagram.lean`, line 67 at the pin), ungraded and unbounded. A clause in the conventions saying why `L(m, n)` is taken as antitone maps `Fin m → Fin (n + 1)` and not as a subtype of it would save a reader the question.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsPeck`, index `(R+1−j)/2` | `R = 2r`: `j = 1,2,3,4`; `R = 2r+1`: `j = 1,2,3`; `k = 0`; `k = R+1` | `r, r−1, r−1, r−2`; `r, r, r−1`; empty sum forces `s = ∅`; sum is `#α` | sound | none |
| 1.1 Check, two-element chain | `R = 1`, `k = 1, 2` | bounds `N₀ = 1`, `N₀ + N₀ = 2` | true | none |
| 1.1 Check, levels `2,1,2` | `R = 2`, `i = 0, j = 1` | `N₀ = 2 > N₁ = 1` | true (not Peck) | none |
| 1.2 Sperner | clause 4 at `k = 1` | `#s ≤ N_{(R+1−1)/2} = N_{R/2}` | true, near-definitional | C05 |
| 2.1 matchings | levels `2,3,2` order of R01 | both injections exist; 6-element family, no 3-chain, bound 5 | true but too weak for 2.2 | R01 |
| 2.2 Stanley's criterion (headline) | one point `R = 0`; one point grade 0, `R = 1`; two isolated points grades 0, 2; minimal element at grade 1 | holds; hypothesis fails (`V₀ ≠ 0 → V₁ = 0`); fails (`U = 0`); holds, Peck | true with `hR`; route incomplete | R01 |
| 2.2 Check | `U e_∅ = e_{0}`, `R = 1`, `i = 0` | `U¹ : V₀ → V₁` bijective | true | none |
| 3.1 relations | `U e_x` on grade `g+1` | `(2(g+1)−R) − (2g−R) = 2`; for `D`: `−2` | true | none |
| 3.1 `IsSl2Triple` | Mathlib fields at `Sl2.lean:38–42` | `h ≠ 0`, `⁅e,f⁆ = h`, `⁅h,e⁆ = 2•e`, `⁅h,f⁆ = −(2•f)` | matches, with `H_R ≠ 0` caveat stated | none |
| 3.2 bijectivity (headline) | `k = 0`; trivial module; formula at `j = 1, 2` | identity on `M₀`; `M_{±k} = 0` for `k > 0`; `ef − h`, `e²f − 2e(h+1)` | true; outline incomplete | C01 |
| 3.3 Proctor's criterion (headline) | one point of grade 5; element of grade `g > R` | forces `R = 10`, Peck of rank 10; impossible (level `R − g` empty) | true; `hR` redundant | C04 |
| 3.4 products | commutator on `e_{(a,b)}` | `(2 grade a − R) + (2 grade b − S)` | true | C02, C03 |
| 3.5 chains and Check | general `v`; `t = 2` | `v(t−v+1) − (v+1)(t−v) = 2v − t`; weights `2, 2`; `−2, 0, 2` | true | none |
| 4.2 rank-generating function (headline) | `[4 2]`; `L(3,4)` sizes 4, 5, 6; recursion `N = m+n, K = m` | `1,1,2,1,1`; `4, 4, 5`, total 35 = `C(7,3)`; `λ_m = 0` or shift by `m` | true | R02 (instance) |
| 4.3 sl₂ structure (headline) | `m = 1`; `L(2,2)` at `∅`; general diagonal; corners outside the box | `c(n−c+1)`; `U e_∅ = 4 e_{(1)}`, commutator `−4`; `mn·1 + (n−m)·0 − 2|λ|`; weights `(n−n)` and `(m−m)` vanish | true | none |
| 4.3 off-diagonal cancellation | `A` right of or below `B`, both orders | neither order admits the pair; all others occur in both with equal coefficient | true | none |
| 4.4 `L(m,n)` Peck (headline) | from 4.3, 3.3 | total rank `mn`, grade bound holds | true | R02 (instance) |
| 4.5 Sylvester (headline) | `[6 3]`; `[8 4]` | `1,1,2,3,3,3,3,2,1,1` (sum 20); `1,1,2,3,5,5,7,7,8,7,7,5,5,3,2,1,1` (sum 70, sizes 4–8 counted: 5,5,7,7,8) | true | none |
| `gaussianPolynomial` stand-in | `(2,1)` by `simp` | `1 + X` | same recursion as the supplier's §3.2 | none |
| `gradeOp`, YoungBox instance | fields | `sorry` at lines 70, 71, 124, 125 | defect | R02 |

- Source locators checked against the text: 0 of 1 (Stanley 1980, Lemma 1.1, not readable legally).
- Library declarations opened at the pin: `IsSl2Triple` (`Mathlib/Algebra/Lie/Sl2.lean:38`), `IsSl2Triple.HasPrimitiveVectorWith` (`Sl2.lean:79`), `LieRing.ofAssociativeRing` and `LieRing.of_associative_ring_bracket` (`Mathlib/Algebra/Lie/OfAssociative.lean:47, 54`), `Prod.mk_covBy_mk_iff` (`Mathlib/Order/Cover.lean:624`), `Finset.instGradeMinOrder_nat` (`Mathlib/Data/Finset/Grade.lean:166`), `YoungDiagram` (`Mathlib/Combinatorics/Young/YoungDiagram.lean:67`). No Gaussian polynomial, Peck or Sperner-for-graded-orders object in Mathlib or Tau Ceti at the pins; no `GradeOrder ℕ` instance on `Fin n` or on products in Mathlib.
- Cross-roadmap citations resolved: *Arithmetic statistics, Part IV* §3.2 on main (Gaussian polynomial in `ℕ[t]`, the successor recursion, `[n k] = [n n−k]`, value `Nat.choose n k` at 1: all present; its `Suggested.lean` declares no Gaussian polynomial, so the local definition clashes with nothing); *Quantum enveloping algebras* on main (Laurent Gaussians, Layer 0); *Symmetric chain decompositions* at its open head (scope leaves the linear-algebraic proofs and `L(m, n)` to others).
- Dependency check: `depcheck: 3 roadmaps, 12 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet in the merge order and is placed after *Arithmetic statistics, Part IV*.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` warnings only (12); the 18 elaborated signatures were compared with the README; the only binder a definition loses is an unused `[DecidableEq α]` or `[Fintype α]`, and nothing changes.
- One-tactic probe, by reading: no sorried theorem closes in one tactic; 1.2 is the `k = 1` clause of the definition (C05).
- Overlap check: read SymmetricChainDecompositions, ArithmeticStatisticsPartIV, QuantumEnvelopingAlgebras; nothing shared (the Gaussian polynomial is owned by ArithmeticStatisticsPartIV §3.2 and cited; SymmetricChainDecompositions states the three Peck properties as conclusions about its own decompositions and declares no Peck predicate, no grading on `α × β` or `Fin (t + 1)`, and no `L(m, n)`).
- Pull request text: accurate against the head except that it does not mention the top-level `README.md` edit (R03) and that "not compiled locally" is now settled: the file elaborates.

Source independence: 0 passages compared with 0 sources (no cited text could be read legally); largest share St80, 1 of 1 exact locators; contents not compared with St80, whose text and table of contents were not read; the four layers follow the dependency order definition → criterion → sl₂ criterion → application, which the `2.2 → 3.3 → 4.4 → 4.5` chain forces.

Research link: The headline targets are Stanley's linear-algebraic Sperner criterion (Stanley, 1980) and Proctor's sl₂ criterion (Proctor, 1982), with Sylvester's 1878 unimodality theorem as application; hard-Lefschetz applications to Weyl-group posets and the Erdős–Moser problem are named as out of scope. Rests on the README's references and scope section.

## Not verifiable

- [St80, Lemma 1.1] (the only exact locator): the journal copy is behind a paywall and no copy on a host accepted as legal was found; the statement of 2.2 was checked mathematically instead, not against the text.
- [Pr82a], [Pr82b], Sylvester 1878, Stanley's and Engel's books: cited without locators; not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with every exact locator, Stanley 1980 (SIAM J. Algebraic Discrete Methods 1), could not be read; wording and arrangement were not compared with it or with any other cited source.
- **Licence.** The description says the roadmap and `Suggested.lean` were drafted with an AI model under the author's direction; no public formalisation resembling the Lean statements was found in the pinned libraries or the roadmaps searched.
