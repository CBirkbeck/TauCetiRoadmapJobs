<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45702#issuecomment-8078543432 -->
Red team round 1 pass b (claude) of 134233a

Verdict: needs_changes

**Source independence:** 19 passages compared with 1 source (the docstrings and statements of OAI26lib beside the README's definitions and statements and the two docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists; largest share OAI26lib, all of the source locators; contents compared with OAI26lib: independent (the source is a set of Lean files with no table of contents; the eight layers regroup 29 files by dependency, and the order of Layers 1–7 is forced by the *Needs:* lines of 2.5, 3.3, 5.2, 5.3, 6.1, 6.4 and 7.2).

**Research link:** the four headlines are statements of the formal library of the OpenAI Math Release (OpenAI, 2026); they close the named inputs of Parts III and IV of this family, behind the log resolution statement that DivisorClassesOnSurfacesOverFiniteFields names for its function-field theorem. Rests on the README's Summary and on OAI26lib, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, folder lean/OAI at 25d68c0, unrefereed; all four headline declarations opened there). Field: valuation theory and algebraic geometry, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of clause (1) of the unit added to DerivedDeRhamCohomology appeals to uniqueness of p-expansions in `K`, which fails for the families the clause is about

   An implementer who follows the route of `additions/frobenius-chain-intersections.md` (the paragraph "Route. (1)", its second sentence) is told that the coefficients of an element in two members agree "by uniqueness in `K`". Clause (1) assumes only that the family is a p-basis of every member; it need not be p-independent in the ambient `K`, and then expansions over `K^p` are not unique. Instance: `K = 𝔽_p(s)`, the one-member family `L = 𝔽_p(s^p)`, `y = (s^p)`, a p-basis of `L`. In `K` the element `s^p` is both `1^p·y` and `s^p·y^0`, two p-expansions in `y` with coefficients in `K`. The statement of clause (1) is true, and the argument works with the uniqueness that is available: for members `L_j ⊆ L_i`, the expansion of `x` with coefficients in `L_j` is also one with coefficients in `L_i`, where `y` is p-independent. The text filed for this unit (board issue 40831, §3, Needs) says only "by uniqueness"; "in `K`" was added. Smallest repair: replace "by uniqueness in `K`" by "by uniqueness in the larger member, where the family is p-independent". On the instance: in `L`, `s^p = c_0^p + c_1^p·s^p` with `c_e ∈ L` forces `c_0 = 0`, `c_1 = 1`. (In clause (2) the same phrase is right: there `y` is p-independent in `K` by hypothesis.)

**Summary.** One finding (P2), in the route of the unit the package adds to DerivedDeRhamCohomology; five small corrections and three format notes, none blocking. The 30 README sections, the two Lean declarations and the two added units were read whole; every statement was tested on instances, every sibling citation was opened, and 67 declarations of the cited formal library were found in the 29 files they are cited from.

Source independence: 19 passages compared with 1 source (the docstrings and statements of OAI26lib beside the README's definitions and statements and the two docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists; largest share OAI26lib, all of the source locators; contents compared with OAI26lib: independent (the source is a set of Lean files with no table of contents; the eight layers regroup 29 files by dependency, and the order of Layers 1–7 is forced by the *Needs:* lines of 2.5, 3.3, 5.2, 5.3, 6.1, 6.4 and 7.2).
Research link: the four headlines are statements of the formal library of the OpenAI Math Release (OpenAI, 2026); they close the named inputs of Parts III and IV of this family, behind the log resolution statement that DivisorClassesOnSurfacesOverFiniteFields names for its function-field theorem. Rests on the README's Summary and on OAI26lib, read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, folder lean/OAI at 25d68c0, unrefereed; all four headline declarations opened there). Field: valuation theory and algebraic geometry, mathematics. No cited author matches the pull request's author.

## C01 — DerivedDeRhamCohomology §0.27 is added both by this package and by the open pull request of ResolutionInPositiveCharacteristicPartV

`additions.json` gives the Frobenius-chain unit the id 0.27 in Layer 0, and the README cites `DerivedDeRhamCohomology §0.27` in the Conventions, in 2.1 and 4.1, in Scope and in the contracts. At the head of the open pull request of ResolutionInPositiveCharacteristicPartV, `### 0.27` of that layer is "p-bases of local rings and regularity over a perfect field" (its `additions.json` on the board says the same). The second to merge renumbers its addition and its citations; Part V is earlier in the merge order, so that is this package.

## C02 — The *Needs:* lines cite the two added sections as a whole layer with a title, not as the sections the prose names

In 2.1, 4.1 and 6.3 the dependency lines read "DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain …)" and "DefectOfValuedFields Layer 4 (Krasner's lemma in closed-subfield form …)", while the routes, Scope and the contracts cite `DerivedDeRhamCohomology §0.27` and `DefectOfValuedFields §4.3`. Layer 0 of DerivedDeRhamCohomology receives sections from three other parts of this family as well, so a reader of the dependency lines alone, and whatever follows the id when it is renumbered (C01), has a layer and not a section. Cite the two units by supplier and id on the *Needs:* lines and in the Dependencies paragraphs, as the prose does. (The three sections that Part II plans have no ids yet; their titles are the only handle, and that is no remark.)

## C03 — Several *Needs:* lines omit the section whose definitions the statement uses

2.2 ("Galois stable over `D`"), 2.3 ("close", "reflects closeness") and 2.4 ("close maps") are stated in the vocabulary of 1.3 and list only Mathlib or Part IV; 3.3, 5.1, 5.2 and 2.6 assume (H) and complete or admissible coordinate bases without listing ResolutionInPositiveCharacteristicPartIV 7.1, which 4.4 and 5.3 do list. No cycle arises (1.3 needs 1.1 and 1.2 only). Add 1.3 to the lines of 2.2–2.4 and Part IV 7.1 to those of 2.6, 3.3, 5.1 and 5.2, and to the Dependencies paragraphs.

## C04 — The *Needs:* line of 6.3 drops clause (a) of *graded rings of valuations*, which the filed text lists

The filed text (board issue 40831, §14, Needs) lists both clauses (a) and (b) of the section Part II adds to LocalFieldsRamificationPartII Layer 5. The package keeps (b), in 6.2(a), and reaches the graded ring of 6.3(iv) only through ResolutionInPositiveCharacteristicPartIII 1.2. Step 3 of the route of 6.3 uses the graded ring itself (residues of `F` generated by the image of `gr(K)[X]`), which is clause (a). Add "LocalFieldsRamificationPartII Layer 5 (graded rings of valuations …), clause (a)" to the *Needs:* line of 6.3 and to the contract entry.

## C05 — The second Check of 6.2 states an equality that orthogonality alone does not give

"By orthogonality `|Σ_j a_j z^j| = max_j |a_j|`": orthogonality gives `≥` for each term, and the reverse inequality is the ultrametric inequality in `F`, which the definition of a Gauss monomial family does not assume (6.2(a) says "if `F` is ultrametric"). The residue field in the title of the Check also presupposes it. Add "for ultrametric `F`".

## N01 — On *Needs:* lines and in Dependencies paragraphs the sections of Parts III, IV and VI are written without the section sign (`ResolutionInPositiveCharacteristicPartIV 3.1`), while the prose, and every other supplier, carries it; this roadmap has sections 3.1, 3.2, … of its own. Write `ResolutionInPositiveCharacteristicPartIV §3.1` there as elsewhere.

## N02 — The needs line of the unit for DerivedDeRhamCohomology cites "§0.23"; the units of that layer cite their own layer's sections as "Layer 0: p-bases and the dimension of differentials". Follow the layer's form.

## N03 — In the second Check of 5.1, "a unit multiple of `T`" reads as a multiple of norm one; the `c ∈ k` of 5.1(ii) is only nonzero. "A nonzero multiple" says what is meant.

## Verified sound

Filed text: 19 sections compared (§§1–19, with the preamble: scope, statuses, conventions, owned elsewhere, notation); departures: none of the grade of a finding (C04 is the one filed citation not carried; R01 is a phrase added to a filed route).

Counts: 2 Lean declarations read and compared with their elaborated types; 30 README sections and 2 added units read whole; 67 source locators (declaration names of OAI26lib) found in the 29 files they are cited from; 56 Checks of the README and 6 of the units read, recomputed wherever they compute a value; those that quote a sibling's Check were opened there; 112 sibling citations on *Needs:* lines checked (table below), and the prose citations of ResolutionInPositiveCharacteristicPartII §§6.2, 8.3, 9.1, 9.2, ResolutionInPositiveCharacteristicPartIII §§4.3, 4.4, 5.4, ResolutionInPositiveCharacteristicPartV §7.4, ResolutionInPositiveCharacteristic §§2.3, 4.2, 7.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.51, RestrictedPowerSeries §1.1 and DefectOfValuedFields §2.5 opened; 29 library names of the README and units found at the pins (18 of Mathlib, 11 of Tau Ceti).

- **Lean against README.** `IsPotentArc` is the predicate of ResolutionInPositiveCharacteristicPartIV §6.1 clause by clause (radius positive, constant term, weights bounded, weights tending to 0, displacement). `exists_isPotentArc_of_residue_rank_lt` has every hypothesis of README 6.1 in its own signature: complete, ultrametric, `CharP F p`, `k` perfect with all radii, `x : Fin n → F` a p-basis, density of `Subfield.closure (k ∪ range x)`, no p-independent `Fin n`-family in the residue field of `Subring.unitClosedBall F`. The extra binder `[CharP κ p]` is satisfiable for every such `F` (the residue field is a nonzero quotient of a ring of characteristic `p`) and is explained in the docstring and in 6.1. The statement agrees with the source's (`hdefect : ¬ ∃ a : Fin n → ResidueRing F, IsPIndependent p a`). No padding, no `sorry` in data, no `set_option`, `theorem` only.
- **Headlines.** Four (5.4, 6.1, 6.4, 7.3). 6.1 is stated. 5.4 needs a metric ultrapower and a diagonal datum; 6.4 the graded ring of a valuation (no such object under `Mathlib/RingTheory/Valuation` or in Tau Ceti at the pins; replacing its transcendence degree by rational rank plus residue transcendence degree would be another form of the result); 7.3 log valuations into `Hyperreal`, scales and capped motions. The module docstring names each with what it lacks.
- **Siblings.** At this head the merge-order file does not list Parts II and III and their folders hold no design; on the board's main both have accepted designs and stand before this roadmap in the order (Part III, Part II, …, Part IV, Part VI, this one). All citations of Parts II, III, IV and VI were read against those accepted designs: every section and every lettered clause cited exists and states what is used.
- **Additions.** DefectOfValuedFields §4.3: with `N(w) = w − b(w)P(w)` and `bP′ + cP = 1`, `N(x) = x` and `N′(x) = c(x)P(x) = 0`, so `N(x + h) − x = h²Q(h)`; for `|h| ≤ 1`, `|N(x + h) − x| ≤ K|h|²`; `ε = 1/(2K + 2) ≤ 1/2` and `Kε < 1/2` give halving, the iterates stay in `S`, and `S` is closed. Its three Checks hold (`3² = 9 ≡ 2 mod 7`; the closed subfields of `ℂ` containing `ℚ` are `ℝ` and `ℂ`). Not stated in Mathlib (`IsKrasner` asks a complete ultrametric base and bounds by conjugates) or in DefectOfValuedFields §4.1. DerivedDeRhamCohomology §0.27: clauses (1)–(3) hold, with the routes of (2) and (3) as written and that of (1) as repaired in R01; its three Checks hold. Neither unit carries a record line or a gap.
- **Ownership.** No fully qualified name of `Suggested.lean` is declared by a roadmap that can be read; `IsPotentArc` is Part IV's notion, restated in this roadmap's namespace so that 6.1 can be stated, and Scope says so. 2.7 is stated here with the sentence that it belongs with Part IV Layer 6, which is not on main.

Dependency check:

    depcheck: 138 roadmaps, 687 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check cannot see Parts II, III, IV and VI (they are neither on main nor open pull requests), so its silence says nothing of the 88 citations of Parts III, IV and VI or of the 10 of Part II's planned sections; those were opened by hand.

### Declarations and targets

| item | context | instances and values | result |
|---|---|---|---|
| `IsPotentArc` (def, real body) | `E Ω` normed fields, `Algebra E Ω`, `r : ℝ`, `a : E →+* PowerSeries Ω`; no section variables | constant arc: `a_m = 0` for `m ≥ 1`, displacement clause at `c = 0` asks `0 < 0`: not potent; Taylor shift on trivially normed `𝔽_p(s)`: `‖a_m(1/s)‖ = 1` for all `m`, weights do not tend to 0: not potent; `r ≤ 0` excluded by the first clause | determines Part IV §6.1's object |
| `exists_isPotentArc_of_residue_rank_lt` | all binders in the signature | `n = 0`: `hres` asks the empty family not to be p-independent, false, so vacuous as README says; Hahn field `𝔽_p(s)((t^ℝ))`, `n = 1`: `s̄ ∉ κ^p`, `hres` false; `κ` of `𝔽_p((t))` is `𝔽_p`, binder satisfiable | as README 6.1 and as the source |
| 1.1(a) | `E` complete, `a²u < 1` | `a ≥ 1` so `au ≤ a²u < 1`; contraction `z ↦ y − (e(z) − z)` has constant `au`; `Y = (0)`, `u = 1`: `a²u = 1`, no automorphism sends `t` to 0 | holds |
| 1.1(b) | `A` any normed commutative ring | `|g(y) − f(y)| ≤ d^(p^m)|y| → 0`; `t ↦ t + t²` on `𝔽_p((t))`: `|g(y) − y| ≤ |y|/2`, `g(t) ≠ t`, `t` has no p-th root | holds; roots needed |
| 1.2(a)–(g) | `Z` ultrametric, algebraically closed, `D` complete | `𝔽_(p²)((t))/𝔽_p((t))`: `|ω^p − ω| = 1`; Artin–Schreier `u^p − u = 1/t`: `|u| = |t|^(−1/p) > 1`, inertia everything; trivially normed `D`: every finite Galois extension is a level and is unramified; (e): trace of a lift is `1 + δ`, `|δ| < 1`; (f): the `w_j^p` are an orthonormal `D`-basis of `M`, so a term over `M` has norm `max_j |d_(ej)^p x^e| ≤ a·max_j |s_j|` | holds |
| 1.3(i)–(iii) | characteristic `p` | `σ(y)(t) = y(2t)`, `p ≠ 2`: isometric, `|σ(t) − t| = |t|`, not close; (ii) with `u = c`, `a = 1`: `a²u = c < 1`; (iii): `σ ∈ Gal(M/D)`, `σ ≠ 1` would move an integral `x` by 1 > `c` | holds |
| 1.4(iv), (v) | | `𝔽_p(s)((t))`, `σ(s) = s(1 + t)`: `σ^m(s) = s(1 + t)^m ≠ s` (`(1 + t)^p = 1 + t^p`), infinite group fixing `{t}`; p-rank 2 | holds; marks needed |
| 2.1(a)–(c) | | (a) by §0.27(1) on a decreasing sequence; (b) `D̂ = Ĉ·D` closed as finite over complete `Ĉ`; `Ω` over `F`: full rank above, not below, extension infinite | holds |
| 2.2 | `Z` algebraically closed | `H = Gal(M/D)`: `C = D`; `G = H·Gal(M/D)` has fixed field `C` inside `D`; `hγ` restricts to `h` | holds |
| 2.3 | | `y − s = Σ_j e_j(t)(y − e_j(y))`, `|y − s| ≤ |t|c^(p^m)|y|`, `|s| ≤ |y|`; `|τ(x) − x| ≤ max(d, ε_m)^(p^(−m))|x|`; Frobenius of `𝔽_(p²)((t))` moves `ω` by 1 | holds |
| 2.4, 2.5, 2.6 | | no maps: fixed field `D`; `r = 0`: `M = D`, `H = 1`, `C = D`; transitivity of reflection through `τ|C_i` | consistent |
| 2.7(a)–(d) | diagonal datum | `q = 1`: `C = D`; `2` is not a square in `ℚ_3` (residue 2 a non-square mod 3); uniqueness of diagonals up to `Φ`-most indices from the norm clause applied to the difference | consistent |
| 3.1(i)–(iv) | | Check: `v = (−t⁻³(1 + t), t⁻³)`, `v·y = 0`, `σ(v)·y = −t²/(t + t²)³`, norm `(1/4)/(1/8) = 2` | holds; orthonormality needed |
| 3.2 | | `H = 1`: `S = A = C`, `P = T`, `Q` constant of degree `0 < 1`; `ℓ` injective into `(κ_M, +)` forces `H` elementary abelian | consistent |
| 3.3 | | `q = N(N + 1) = N(d + 1)` at `d = N`; `J = q·s²·(p^q)^r`; `s = N = 1`, `r = 0`: `J = 2`, `B = p²`; equals Part VI §7.1's `Λ` | holds |
| 4.1 | | `𝔽_p(s, t)`, `y = (t)`: `A_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)`; `y = ∅`: `s^(p^j)` alone has `p < p²` monomials | holds |
| 4.2 | | Hahn field, `y = ∅`: residue of `A^(p^(j+1))` is `𝔽_p(s^(p^(j+1)))`, which misses `s^(p^j)` | holds |
| 4.3(i) | | each term of `(τ(x)τ(y))_i`, `0 < i < p^n`, has an index in `(0, p^n)`; Taylor shift: `τ(s^p) = s^p + T^p`, `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p` | holds |
| 4.4(i) | | `L = κ_D̂·κ_(D′)·κ_T` finite over `κ_D̂`; `L^p(κ_T) = L` by the two hypotheses; `C = D`, `D′ = D`, `T = D̂`: both hypotheses hold | holds |
| 5.1(i) | | radius bound `|x_i|/|y_i|`; Hahn field at `|c| = 1`: `τ(1/s)` has coefficients of norm 1, `|τ_1(s)| = |s|` | consistent |
| 5.2, 5.3 | (H) | hypotheses of Part VI §4.3 and §5.4(a) matched; `X_0^(p^j) ∈ A_j ∖ A_(j+1)` by `[A_j : A_j^p(Y)] = p` and uniqueness of p-expansions in `Y`; `|u − a| = |z| = 1` | consistent |
| 5.4 | | `n = 0`: no defect field; `κ_Ω` finite would give `κ_F` p-rank `n`; rigidity of `Ω` with `a·c < 1` | holds given 5.3, 4.4(iii) |
| 6.1 | | clauses of a defect field checked one by one for `(e(k), E, Ω, e(x), μ)` | holds given 5.4 |
| 6.2 | | `|K^×| = 2^ℤ`: `e^(1/2) ≈ 1.649`, distance to `2^ℤ ∪ {0}` is `2 − 1.649 = 0.351 > 0.35`; `round(n(r + r′)) = round(nr) + round(nr′)` for `ℓ`-most `n` needs the recurrence | holds; C05 |
| 6.3(ii)–(v) | | scales closed under p-th roots; `S ∋ α` for `|λ| < ε` of §4.3 with `B = k(x)`; `trdeg κ_F ≤ trdeg gr(K) + 1 < n + 1` | consistent |
| 6.4 | | step 1: term `> |sum|` and `≤ r|sum|` gives `1 < |w| ≤ r`; `𝔽_p(t, s)`: graded ring of transcendence degree 1 < 2, value group `2^ℤ` | holds given 6.1–6.3 |
| 7.1 | | constant map: every test passes, `w(σ_j y) = −∞` for `j > 0`, no violation | definition not vacuous |
| 7.2, 7.3 | | values in `ℝ·R ⊆ O(R)`: `α_R ∘ v` trivial; `−ε·ord_t f(φ, t)`: rational rank 1, residue `k`, `1 + 0 < 2`; `|x| = 2`, `p = 3`, `N = 1`: `C = 4·2·1 = 8 = |x|(p − 1)·(|x|·N)` | holds given 7.2 |
| 8.1 | | each cited section of Parts II, III, V and the base opened | a record |

### Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design on the board | yes | (a)–(c); (b) asks g contractive, which follows from the bound here |
| 1.2 | LocalFieldsRamificationPartII §2.2 | yes, main | yes | fixed field of the inertia group is K^u |
| 1.2 | LocalFieldsRamificationPartII §2.3 | yes, main | yes | unramified extensions; over henselian K they match finite separable residue extensions; its Check lists F_(p^r)((t)) |
| 1.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 1.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design on the board | yes | (a)–(c); (b) asks g contractive, which follows from the bound here |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes, accepted design on the board | yes | frame norm; clauses (b), (c), (d) used in 1.4, 3.1 |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design on the board | yes | (a)–(c); (b) asks g contractive, which follows from the bound here |
| 2.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain of a p-independent family) | unit of this package (not on main); at the open head of ResolutionInPositiveCharacteristicPartV §0.27 is another section | yes | clauses (1)–(3); see R01 for its route and C01 for the id |
| 2.1 | DefectOfValuedFields §1.1 | yes, main | yes | fundamental inequality: finite residue extension |
| 2.1 | DefectOfValuedFields §4.1 | yes, main | yes | finite extension of a complete field is complete (asks a nontrivial valuation; the trivial case is immediate) |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design on the board | yes | diagonal data; (a)–(c) |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design on the board | yes | diagonal data; (a)–(c) |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes, accepted design on the board | yes | frame norm; clauses (b), (c), (d) used in 1.4, 3.1 |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 2.7 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design on the board | yes | diagonal data; (a)–(c) |
| 3.1 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes, accepted design on the board | yes | frame norm; clauses (b), (c), (d) used in 1.4, 3.1 |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.1 | yes, accepted design on the board | yes | bounded series and reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.2 | yes, accepted design on the board | yes | motions; distance < 1 gives trivial reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | yes, main | yes | Galois-stable finite F_q-subspaces are kernels; q = p |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 5.1 | yes, accepted design on the board | yes | (a): degree N of a frame action |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design on the board | yes | (i), (ii); Y orthonormal over D is part of the definition |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 7.1 | yes, accepted design on the board | yes | J(p, n, k, m) = m·n²·(p^m)^ρ and Λ = p^J(p, n, k, N(d+1)); at d = N this is B(Π) |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 10.4 | yes, accepted design on the board | yes | (b), (c) with the bound Λ(p, U, κ_D, d) |
| 4.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain of a p-independent family) | unit of this package (not on main); at the open head of ResolutionInPositiveCharacteristicPartV §0.27 is another section | yes | clauses (1)–(3); see R01 for its route and C01 for the id |
| 4.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 2.1 | yes, accepted design on the board | yes | bounded series and reduction |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design on the board | yes | diagonal data; (a)–(c) |
| 4.4 | DefectOfValuedFields §1.1 | yes, main | yes | fundamental inequality: finite residue extension |
| 4.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design on the board | yes | (b): spherically complete with all radii |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 5.4 | yes, accepted design on the board | yes | (a), with the empty residue p-basis in 4.4(iii) |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design on the board | yes | (i), (ii); Y orthonormal over D is part of the definition |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 5.4 | yes, accepted design on the board | yes | (a), (b); hypotheses of (a) are those of 4.4(ii) |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes, accepted design on the board | yes | data of Cartier data have wound reduction |
| 5.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 2.2 | yes, accepted design on the board | yes | motions; distance < 1 gives trivial reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 3.6 | yes, accepted design on the board | yes | (b) and the Check on translations |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design on the board | yes | (i), (ii); Y orthonormal over D is part of the definition |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 8.4 | yes, accepted design on the board | yes | factorisation of a transported frame |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes, accepted design on the board | yes | data of Cartier data have wound reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.4 | yes, accepted design on the board | yes | (b), (c) with the bound Λ(p, U, κ_D, d) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design on the board | yes | (b): spherically complete with all radii |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 5.5 | yes, accepted design on the board | yes | norm gap; asks infinite residue field, which C_1 has |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design on the board | yes | diagonal data; (a)–(c) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design on the board | yes | (i), (ii); Y orthonormal over D is part of the definition |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 4.3 | yes, accepted design on the board | yes | hypotheses matched one by one against step 5 of 5.2 |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes, accepted design on the board | yes | data of Cartier data have wound reduction |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design on the board | yes | (b): spherically complete with all radii |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design on the board | yes | (a)–(c); (b) asks g contractive, which follows from the bound here |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design on the board | yes | diagonal data; (a)–(c) |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design on the board | yes | (b): spherically complete with all radii |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | yes, accepted design on the board | yes | p-bases of distortion at most a, members in a dense set |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design on the board | yes | (a)–(c); (b) asks g contractive, which follows from the bound here |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 6.2 | yes, accepted design on the board | yes | (c), (d) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 9.1 | yes, accepted design on the board | yes | DE_p, same quantifiers as 5.4 |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 3.4 | yes, accepted design on the board | yes | (b): residue p-basis lifted into the ring generated by k and x |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design on the board | yes | potent arcs, potent extensions; the Lean predicate agrees clause by clause |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.4 | yes, accepted design on the board | yes | asks F nontrivially normed, supplied in step 1 of 6.1 |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design on the board | yes | defect fields, coordinate bases; (b); Checks |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | yes, accepted design on the board | yes | PA_p, same hypotheses as 6.1 |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5 and 6.4 | yes, open head (all six headings) | yes | diagonal, norm properties, ultrafilter limits, fields, spherical completeness of reduced products, specialisation |
| 6.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clause (b), Gauss valuations on monoid algebras |
| 6.3 | ResolutionInPositiveCharacteristicPartIII 1.2 | yes, accepted design on the board | yes | graded ring, Abhyankar; (a), (c); Check on −ord_t f(φ, t) |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design on the board | yes | potent arcs, potent extensions; the Lean predicate agrees clause by clause |
| 6.3 | MetricUltraproductsOfNormedRings §6.4 | yes, open head | yes | specialisation of polynomial norms, (a) |
| 6.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 6.3 | DefectOfValuedFields Layer 4 (Krasner's lemma in closed-subfield form) | unit of this package (not on main) | yes | route checked; C02 for the form of the citation |
| 6.4 | ResolutionInPositiveCharacteristicPartIII 1.2 | yes, accepted design on the board | yes | graded ring, Abhyankar; (a), (c); Check on −ord_t f(φ, t) |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | yes, accepted design on the board | yes | p-bases of distortion at most a, members in a dense set |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design on the board | yes | potent arcs, potent extensions; the Lean predicate agrees clause by clause |
| 6.4 | DefectOfValuedFields Layer 2 (valuation p-bases) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (b), (d) read there |
| 6.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 7.1 | ResolutionInPositiveCharacteristicPartIII 1.1 | yes, accepted design on the board | yes | log valuations for any ordered group, real values included |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design on the board | yes | distortion; (b), (c); Checks on (t) and on F_p(t, s) |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design on the board | yes | (a)–(c); (b) asks g contractive, which follows from the bound here |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design on the board | yes | potent arcs, potent extensions; the Lean predicate agrees clause by clause |
| 7.1 | MetricUltraproductsOfNormedRings §6.4 | yes, open head | yes | specialisation of polynomial norms, (a) |
| 7.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.1 | yes, accepted design on the board | yes | log valuations for any ordered group, real values included |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.2 | yes, accepted design on the board | yes | graded ring, Abhyankar; (a), (c); Check on −ord_t f(φ, t) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.4 | yes, accepted design on the board | yes | α_R, β_R; (d) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.1 | yes, accepted design on the board | yes | Cartier coefficients, orthogonal p-monomials |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.3 | yes, accepted design on the board | yes | (ii): Abhyankar iff an orthogonal p-basis |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.1 | yes, accepted design on the board | yes | formal motions; (b) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.3 | yes, accepted design on the board | yes | (ii), (iii): volume bound N·b |
| 7.2 | DefectOfValuedFields §8.1 | yes, main | yes | without transcendence defect: value group and residue field finitely generated |
| 7.2 | LocalFieldsRamificationPartII §5.1 | yes, main | yes | composed valuations (comparison in 7.2) |
| 7.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (b), (d) read there |
| 7.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII (not on main) | yes | clauses (a), (d), (f) read there |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 1.4 | yes, accepted design on the board | yes | α_R, β_R; (d) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 2.4 | yes, accepted design on the board | yes | (ii): loss at most N(p − 1)·b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.1 | yes, accepted design on the board | yes | formal motions; (b) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.2 | yes, accepted design on the board | yes | shifts along a p-basis; the rescaling is in its route |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.3 | yes, accepted design on the board | yes | (ii), (iii): volume bound N·b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.1 | yes, accepted design on the board | yes | (o), (i), (ii) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.2 | yes, accepted design on the board | yes | (AC)_k, the hypotheses of 7.3 word for word |
| 8.1 | ResolutionInPositiveCharacteristicPartIII 4.2 | yes, accepted design on the board | yes | (AC)_k, the hypotheses of 7.3 word for word |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.1 | yes, accepted design on the board | yes | DE_p, same quantifiers as 5.4 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | yes, accepted design on the board | yes | PA_p, same hypotheses as 6.1 |

## Not verifiable

- That the cited declarations of OAI26lib are closed terms (the statuses "proved in the collection's Lean development" of 5.4, 6.1, 7.3 and 8.1): the files were read as text and nothing was built. The statuses are carried as filed.
- The T2 routes (1.4, 2.4, 2.7, 3.1(iii)–(iv), 3.2, 3.3, 4.2, 4.3(ii), 4.4(ii)–(iii), 5.1–5.3, 6.2(i), 6.3, 7.1, 7.2): the outlines were checked for consistency of hypotheses and against the source's statements, not as proofs.
- The truth of the potent-arc theorem and of the emptiness of defect fields beyond the degenerate cases: no refereed source states them.
- Whether the bare form of the Part III, IV and VI citations is read as an edge by the content repository's tools once those roadmaps are on main (N01).

## Source issues

- none

## For the human reviewers

- **Licence.** `IsPotentArc` in `Suggested.lean` has the name, binders and clauses of the structure of the same name in github.com/openai/math, `lean/OAI/Analysis/Nonarchimedean/PotentArc.lean`; the theorem follows `…/Resolution/Arcs/RationalPotency.lean` hypothesis by hypothesis. The repository's licence is Apache-2.0 with an unfilled copyright line.
- **Not tested.** No file of OAI26lib was compiled; "proved in the collection's Lean development" (5.4, 6.1, 7.3, 8.1) rests on the filed text and on reading the declarations as text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "134233a0459ab28bc0fb114f704c78abbd7ca8e9", "job": "RT-ResolutionInPositiveCharacteristicPartVII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
