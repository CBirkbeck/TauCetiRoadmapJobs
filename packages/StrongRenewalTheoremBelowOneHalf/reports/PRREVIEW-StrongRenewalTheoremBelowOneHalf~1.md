# Review of StrongRenewalTheoremBelowOneHalf (pull request #6618 at 4299c99)

**Verdict:** accepted

**Summary.** Accepted: no finding. All fifteen statements were checked against Caravenna–Doney at their locators and their routes and Checks recomputed; the statements, the Lean signatures and the supplier citations agree, and the two places where the README departs from the source (the margin `γ′ > γ` in 3.2, the boundedness hypothesis of 6.2) are correct and needed. There are two small corrections (a Mathlib file pointer, a `*Needs:*` item the route of 5.1 does not use) and three format notes, none blocking. Two facts are left for the human reviewers.

## C01 — `ProbabilityTheory.iIndepFun.mgf_sum` is not in the Mathlib file the supplier contract names

A reader who opens the named file to see the hypotheses of the lemma finds nothing. Under "From Mathlib" (line 719) the README places `ProbabilityTheory.iIndepFun.mgf_sum` in `Mathlib/Probability/Moments/MGFAnalytic.lean`; at the pinned Mathlib it is declared in `Mathlib/Probability/Moments/Basic.lean`, the same file as `measure_ge_le_exp_mul_mgf`, and `MGFAnalytic.lean` has no declaration of that name. Naming `Basic.lean` for both repairs it.

## C02 — The `*Needs:*` line of 5.1 lists §4.2, which its route does not use

As written, the smoothed criterion looks blocked behind the sufficiency theorem of Layer 4, although it is elementary. The route of 5.1 (lines 484–492) uses the Fubini identity of its Check, the monotonicity of `A`, Potter's bound, and the estimate `F((x − 1, x]) = o(b₁(x))`, which it derives in place from `I₁⁺(δ; x + 1) ≥ F((x − 1, x])/2`; no step calls §4.2. Dropping §4.2 from the `*Needs:*` line of 5.1 (line 478) and from the Layer 5 Dependencies sentence (line 563) makes them say what the route needs; the same item on the line of 5.2 is harmless, since 5.2 needs §4.3.

## N01 — "a reviewer's remark there" in the Consumers paragraph

The Consumers paragraph of Scope (line 683) refers to "a reviewer's remark" in RenewalTheoryInInfiniteMean. A reader cannot find a remark by who made it; the passage meant is the bullet of RenewalTheoryInInfiniteMean §3.2 on Caravenna–Doney's Theorem 1.4, and citing it as such is timeless.

## N02 — The page numbers are those of arXiv v3

Every page checked (pp. 2–5, 10–16, 18–21, 37–39, 41–43) is the page printed in arXiv:1612.07635v3. The reference entry leads with the journal citation, so a clause such as "pages of the arXiv version" in the [CD] entry would tell a reader holding the journal file which numbering is meant.

## N03 — A Check comparing the nonlattice window with that of RenewalTheoryInInfiniteMean §4.2 would help

The Conventions compare `HasStrongRenewal` with RenewalTheoryInInfiniteMean §4.1 in the lattice case only. In the nonlattice case that roadmap states the limit for `[x, x + h]` and this one for `(x − h, x]`. The two agree once all `h > 0` are allowed (squeeze `(x − h, x]` between `[x − h + η, x]` and `[x − h, x]`), which is the situation of `IsRenewalWindow`; one sentence or a Check saying so would let a consumer pass between the two forms.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Fuk–Nagaev | `n = 1, t = 1, X ≡ x = y`; `n = 0`; `m = 0`; optimal `λ` | left `1`, right `e`; both `0`; both `0`; exponent `−(x/y) log(1+xy^(t−1)/(nm)) + x/y` | holds | none |
| 1.1 corollary | `y` small, `y` large | `m ≤ y^t`, `F̄(y) ≥ F̄(y₀)`; Karamata index `t−1−α > −1`, ratio `t/(t−α)` | holds | none |
| 1.2 truncated bound | `γ = 1/2`, `0.45`; `n = 0, x = 0`; `x = 0, n ≥ 1`; `n = 1`; odd `n` | exponent `2`, `3`; left `1`, right `0`; left `F({0})ⁿ`, right `C(nF̄(0))^k/aₙ > 0`; event empty; remainders `⌈n/2⌉`, `⌊n/2⌋` | holds for `n ≥ 1`, `x ≥ 0` | none |
| 1.2 induction | `γ ∈ [1/(k+1), 1/k)` | `γ′ = γ/(1−γ) ∈ [1/k, 1/(k−1))`; `ε = 1/(2(k+1))` gives exponent `k+1` | matches source Step 4 | none |
| 2.1 middle range | `α = 1/2`; substitution `θ = z^(−α)` | `g = z^(−3/2)e^(−π/(4z))/2`; `C(1/2) = 0.14876`, `C(1/100) = 0.31582`, limit `1/π = 0.31831` | Check true | none |
| 2.1 constant | general `α` | `α E[Y^(−α)] = α/(αΓ(α)Γ(1−α)) = sin(πα)/π`; source's `α∫z^(α−2)φ(1/z)` equals `α∫z^(−α)g` | agrees with (1.9) | none |
| 2.1 window | law on `2ℕ`, `h = 1`; coset `x₀ + vℤ` | odd `x`: mass `0`, even `x`: positive; count `⌊w⌋ − ⌊w − h/v⌋`, mean `h/v` | control true | none |
| 2.2 reformulation | Sibuya `α = 1/4, 1/2`, `n = 1, 2, 10⁵`; large-index part | `3/16`, `105/512`, `0.2250787`; `1/4`, `9/32`, `0.3183091`; `xF̄(x)L ≤ Kδ^(1−α)` | Check true, both directions hold | none |
| 3.1 big jumps | `α = 1/2`, `0.375`; `δx < 1` | `κ = 1`, `η = 0.2247`; `κ = 1`, `η = 0.0607`; `N(δx) ≥ 1`, term `n = 1` not small | hypothesis `δx ≥ 1` needed | none |
| 3.2 no big jump | `α = 1/2`, `1/4`; shift `x ↦ x − h` | bound `1`, `1/3`; `γ′(x−h) − γx ≥ 0` iff `x ≥ γ′h/(γ′−γ)`; `θ = (α−ε)(1/γ′+1) − 1 > 0` | margin `γ′ > γ` needed and sufficient | none |
| 4.1 necessity | index set from (N1); Sibuya | `(A(z/κ₂), A(z/κ₁)]`, sum `≥ c b₂(z)`; `F({n}) = αF̄(n)/(n−α)` exactly | holds | none |
| 4.2 sufficiency | `n` odd in the exponential bound; `h = 0`; cutoff `m > A(εz)` | `(1−F̄)^m ≤ e^(1/2)e^(−nF̄/2)`; sum `0`; nonzero only if `εz < δx` | holds, any `h` | none |
| 4.3 criterion | `α > 1/2`; `α ≤ 1/2` | both sides hold; equivalence by 2.2, 4.1, 4.2 at `ℓ = 0` | holds | none |
| 5.1 smoothed | inner integral on `[y, 2y]`; `y < 1` | `≥ b₂(y)/2` (README uses `/4`); finite `K₀`, `F((x−1,x]) ≤ 2I₁⁺(δ; x+1)` | holds; §4.2 not used | C02 |
| 5.2 windows | `F = (S+Q)/2`, `α = 1/4`, `x = 10^k`; `α = 1/2` | `1.9400`, `14.490`, `140.04` at `k = 2, 6, 10`; `y = 1` bound fails iff `γ > 1/4`; `γ < 0` trivial | Check true | none |
| 5.2 route | Karamata index; Potter for `b₂` | `γ−2+2α > −1`, limit `CKδ^(γ−1+2α)`; `b₂(x)/b₂(y) ≤ K(y/x)^(1−2α−2ε)` | holds | none |
| 5.3 class at 1/2 | `ℓ = log(e+x)`; `ℓ = 1/log(e+x)` | satisfies (sup at `x`); fails (`ℓ(1)/ℓ(x) → ∞`); limsup `≤ C²((1−2δ)^(−1/2) − 1)` | holds | none |
| 6.1 atoms | `εₙ ≡ 1`; normalisation | `F({x}) ≤ F̄(x−1) − F̄(x) = o(F̄(x))`, impossible; `F̄₁ ∼ 2/A`, `F̄₂ = o(1/A)`, atom `≥ c₂ε/(2A)`, `c₂ ≥ 2` | `εₙ → 0` needed | none |
| 6.2 failure at 1/2 | `A = 1/(s−1)` on `(1,2)`, `√s` elsewhere; ratio | condition fails yet 5.3 gives the theorem; `I₁⁺/b₁ ≥ c/εₙ → ∞` | boundedness needed | none |
| 6.3 sharpness | `α → 1/2`; piece masses | exponent `1 − 2(1+θ)(α+ε) > 0` needs `α < 1/2`; ratio `≤ 2^(−α/2)`; `I₁⁺/b₁ ≥ cζ̃^(positive)` | holds | none |
| `IsAsymptoticallyNegligible` | `J ≥ 0` unbounded in `x` | `ε`–`δ₀` form equals `lim limsup = 0`, no junk `limsup` | determines the notion | none |
| `IsRenewalWindow` | law on `2ℕ` at `h = 1`; atom at the span | span, not greatest: excluded; probe: `IsLatticeSpan.isGreatest_of_measure_singleton_pos` gives the window | determines the object | none |
| Normings (N1)–(N4) | `y ≥ 1`; `c = 4^(−1/α)`; `β = 0` | `aₙ ≤ y′` iff `n ≤ A(y′)`; `F̄(cy)/F̄(y) → 4`; tail sum `≤ KN/a_N` | hold | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | definition, copied verbatim |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.2 | yes | yes | index `≥ −1`, `xU(x)/∫₀ˣU → ρ+1` |
| 1.2 | RenewalTheoryInInfiniteMean §1.2 | yes | yes | stable limit, quantile norming, ratio fact |
| 1.2 | RenewalTheoryInInfiniteMean §3.1 | yes | yes | all `n`, `x ≥ x₀`; small `x` handled in the route |
| 1.2 | StableLocalLimitTheorems §4.1 | yes | yes | all `n`, all real `x`, every `h > 0` |
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | |
| 2.1 | RenewalTheoryInInfiniteMean §1.2 | yes | yes | Laplace transform `exp(−Γ(1−α)λ^α)` |
| 2.1 | StableLocalLimitTheorems §1.1 | yes | yes | `HasMaximalSpan μ c d` |
| 2.1 | StableLocalLimitTheorems §1.2 | yes | yes | positive scale |
| 2.1 | StableLocalLimitTheorems §2.1 | yes | yes | integer summands, any centering (used in case (iii)) |
| 2.1 | StableLocalLimitTheorems §3.1 | yes | yes | nonlattice = carried by no coset |
| 2.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | uniform convergence, measurable `U` |
| 2.2 | RenewalTheoryInInfiniteMean §1.2 | yes | yes | |
| 2.2 | StableLocalLimitTheorems §§1.4, 4.1 | yes | yes | Potter on `[x₀, ∞)`; (N2) extends it |
| 3.1 | RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §§1.4, 4.1 | yes | yes | |
| 3.2 | RenewalTheoryInInfiniteMean §§1.2, 3.1; StableLocalLimitTheorems §1.4 | yes | yes | §3.1 used only for `γ ≥ 1` |
| 4.1 | RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §§1.1, 2.1, 3.1, 4.1 | yes | yes | |
| 4.2 | RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §4.1 | yes | yes | |
| 5.1 | StableLocalLimitTheorems §1.4 | yes | yes | |
| 5.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.2; StableLocalLimitTheorems §1.4 | yes | yes | |
| 6.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4 | yes | yes | |
| 6.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | |
| 6.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4 | yes | yes | |
| Conventions, 2.2, 4.3, Scope | RenewalTheoryInInfiniteMean Conventions, §§3.2, 4.1, 4.2, Scope | yes | yes | both Scope quotations match its text |

Downstream use: the criterion (4.3; Caravenna–Doney Theorem 1.4, named as not treated in the Scope of RenewalTheoryInInfiniteMean), 7 clauses: probability law on `ℝ≥0` → Mathlib; tail → `tailFn` (copy of RenewalTheoryInInfiniteMean, Conventions); regular variation → `IsRegularlyVarying` (copy of InfinitelyDivisibleLawsAndTriangularArrays §6.1); window → `IsRenewalWindow` on Tau Ceti's `IsLatticeSpan`, `IsLattice`; renewal measure → Tau Ceti `renewalMeasure`; limit → `HasStrongRenewal`; condition → `bigJumpIntegral` with `IsAsymptoticallyNegligible`. Stated in `Suggested.lean`.

Downstream use: the truncated local bound (1.2; Caravenna–Doney (1.4)–(1.5), the second item of that Scope), 5 clauses: independent identically distributed gaps → Mathlib `iIndepFun`, `IdentDistrib`; quantile norming → hypothesis, existence in RenewalTheoryInInfiniteMean §1.2; truncation event → written out; exponent → `⌈γ⁻¹⌉₊`; uniformity in `n ≥ 1`, `x ≥ 0` → quantifier order of the statement. Stated in `Suggested.lean`.

Headline theorems: 1.2, 4.3, 5.2, 5.3, 6.2, 6.3 (Summary); all six, and the nine supporting results, are stated in `Suggested.lean`; none is declared not statable.

Overlap check: read RenewalTheoryInInfiniteMean, StableLocalLimitTheorems, CondensationInRandomTrees, RandomWalksConditionedToStayPositive, InfinitelyDivisibleLawsAndTriangularArrays; nothing shared. RenewalTheoryInInfiniteMean and StableLocalLimitTheorems both list the strong renewal theorem below one half and the truncated local bounds as not treated; CondensationInRandomTrees Layer 2 is a local estimate for finite mean; the middle range (2.1) is inside routes of RenewalTheoryInInfiniteMean §§4.1–4.2, not a target there.

Dependency check output: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: 15 passages (the routes of 1.2, 3.1, 3.2, 4.1, 4.2, 5.1, 5.2, 5.3, 6.1, 6.2, 6.3, the Conventions on windows and negligibility, two docstrings) compared with 1 source, none shared beyond formulas; largest share Caravenna–Doney, 20 of 22 locators in the body (Nagaev and Chi are cited through it); contents compared with Caravenna–Doney: independent (Layer 2 and Layer 3 split its §4, Layer 4 merges §5.1 and §6, §§5.2, 7, 8 are absent, Layer 5 reverses §9.1–9.3, the second half of §9.1 is in Layer 6; the order 1.2 → 3.2 → 4.2 → 4.3 → 5.x, 6.x is forced by the `*Needs:*` lines).

Research link: Caravenna–Doney (2019) settle when the strong renewal theorem holds for `α ≤ 1/2`, open since Garsia–Lamperti (1962); the roadmap states their Theorems 1.1, 1.4, 1.5 and Propositions 1.6, 1.7, 1.11 for renewal processes. Rests on the source read (its abstract and §1.2) and the README Summary.

- Source locators checked against the text: 24 (all 15 sampled targets, the Conventions' (1.7), (1.9), Definition 1.3, (2.2), Remark 1.8, (1.15), (1.21), Theorems 1.12, 1.18, Proposition 1.16); all agree with arXiv v3.
- Library declarations located at the pins: 18 (11 Tau Ceti, 7 Mathlib); all exist; one file pointer wrong (C01).
- Cross-roadmap citations resolved on main: 36 items in 13 `*Needs:*` lines, plus the Conventions and Scope references; all found and state what is used.
- Copied definitions compared: `IsRegularlyVarying` and `tailFn` are character for character those of the two supplier `Suggested.lean` files.
- Elaboration: `Suggested.lean` elaborates; 15 `sorry` warnings and nothing else; no `set_option`, no sorry'd data.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp` with the definitions unfolded) on a copy of the file: closes none of the 15 theorems.
- Automatic checks: all passed; nothing outside the folder is changed.
- Pull request text read against the head: 15 theorems, 8 definitions, two imports, the three suppliers and their authors (first commits on main) all as stated.

## Not verifiable

- Nagaev (1979), Theorem 1.1: not read (paywalled journal); the inequality is proved in the README, so nothing rests on it.
- Chi (2015), Lemma 3.4 and Appendix: not read; the middle range and the reformulation are proved in the README.
- Doney (1997), Vatutin–Topchii (2014), Garsia–Lamperti (1962): not read; cited for attribution only, through Caravenna–Doney p. 5 and the abstract, which do attribute them so.
- The pagination of the Electron. J. Probab. version: only arXiv v3 was read.
- Semantic search of the libraries for each docstring was not available; the pins were searched by object instead (no Fuk–Nagaev inequality, no regular variation of functions, no strong renewal statement in either).

## Source issues

- **Misprint** in CaravennaDoney at §9.2, proof of Proposition 1.7, p. 38 (arXiv v3): the source says the constant from Karamata's theorem is `C` divided by `2α − 1 − γ`; it should be `C` divided by `2α − 1 + γ`, the index of the integrand plus one; affects nothing.
- **Gap** in CaravennaDoney at §9.2, necessity part, p. 38 (arXiv v3): the source says it bounds `I₁⁺` below by restricting the integral (1.13) to `z` in `[0, y)`; it should be restricted to `[1, y)`, the mass of `(x − 1, x]` being bounded separately by (6.5); affects the proof.

## For the human reviewers

- **Licence / reuse.** The README's "Prior formalization" paragraph names six public repositories for comparison. They were not opened in this review, so agreement of any `Suggested.lean` statement with one of them was not tested.
- **Sources.** One source was read by the author and by this review (Caravenna–Doney, arXiv v3); the five other references are cited through it, and the two results taken from them (Nagaev's inequality, Chi's middle range) are proved in the README.
