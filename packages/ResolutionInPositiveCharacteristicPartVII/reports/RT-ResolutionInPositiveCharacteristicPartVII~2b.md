<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45702#issuecomment-8080737669 -->
Red team round 2 pass b (claude) of 59c4eda

Verdict: accepted

**Source independence:** 14 passages compared with 1 source (the docstrings and signatures of `IsPotentArc`, `SpecializesPolynomialNorms`, `exists_potent_arc_of_residue_rank_lt`, `automorphisms.finite_closure`, `automorphisms.exists_finite_galoisStable`, `ReflectsCloseness.of_embeddings`, `pow_image`, `DiagonalStable.iInf_pMonomialBound`, `GaussCylinder`, `mem_of_separable_of_close`, `exists_dense_pBasis`, `hasPotentExtension_of_graded_trdeg_lt`, `exists_rescaling`, `isAbhyankar_of_coarsening`, beside 1.4, 2.3, 2.7, 6.1–6.4, 7.3, 7.4, the Krasner unit and the two docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists; largest share OAI26lib, the only source, all 31 locator blocks; contents compared with OAI26lib: independent (a Lean library has no table of contents; the eight layers regroup 35 files of four folders, and the order of Layers 1–7 is forced by the *Needs:* lines of 2.5, 3.3, 5.2, 5.3, 5.4, 6.1, 6.4 and 7.2).

**Research link:** 5.4, 6.1, 6.4 and 7.3 are declarations of the formal library of the OpenAI Math Release (OpenAI, 2026), where they carry the named inputs of Parts III and IV of this family behind graded affine and log resolution in characteristic `p`; the README's Summary ties log resolution to DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and on the 35 source files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, folder lean/OAI at commit 25d68c0, unrefereed; the four headline declarations opened there). Field: valued fields and algebraic geometry, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every finding of round 1 (four of pass a, one of pass b, the latter the same as
pass a's third) is repaired at this head, and the repairs introduced no error: the new section 7.4
and the two edited units were recomputed. The full pass was run again on the 31 README sections, the
two Lean declarations and the two supplier units; no stated result, Check, route step or citation
was refuted. Accepted; three small corrections and three format notes, none blocking.

Source independence: 14 passages compared with 1 source (the docstrings and signatures of `IsPotentArc`, `SpecializesPolynomialNorms`, `exists_potent_arc_of_residue_rank_lt`, `automorphisms.finite_closure`, `automorphisms.exists_finite_galoisStable`, `ReflectsCloseness.of_embeddings`, `pow_image`, `DiagonalStable.iInf_pMonomialBound`, `GaussCylinder`, `mem_of_separable_of_close`, `exists_dense_pBasis`, `hasPotentExtension_of_graded_trdeg_lt`, `exists_rescaling`, `isAbhyankar_of_coarsening`, beside 1.4, 2.3, 2.7, 6.1–6.4, 7.3, 7.4, the Krasner unit and the two docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists; largest share OAI26lib, the only source, all 31 locator blocks; contents compared with OAI26lib: independent (a Lean library has no table of contents; the eight layers regroup 35 files of four folders, and the order of Layers 1–7 is forced by the *Needs:* lines of 2.5, 3.3, 5.2, 5.3, 5.4, 6.1, 6.4 and 7.2).
Research link: 5.4, 6.1, 6.4 and 7.3 are declarations of the formal library of the OpenAI Math Release (OpenAI, 2026), where they carry the named inputs of Parts III and IV of this family behind graded affine and log resolution in characteristic `p`; the README's Summary ties log resolution to DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and on the 35 source files read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, folder lean/OAI at commit 25d68c0, unrefereed; the four headline declarations opened there). Field: valued fields and algebraic geometry, mathematics. No cited author matches the pull request's author.

## Round 1, finding by finding

- **Pass a, F01 (P1), Parts II and III and three planned supplier sections had no accepted text: repaired.**
  On the board's main branch both designs are accepted with no finding, and the merge-order file
  lists Part III and Part II before Part IV, Part VI and this roadmap (its lines 503, 504, 522, 523,
  524). I read both accepted designs and checked every citation of them again: Part II plans
  *p-bases of rings* with the clauses used here ((a) "A p-independent family is algebraically
  independent over every perfect subfield", (d) lifting into power series with "a perfect subring
  goes to constants", (f) finite and separable extensions and separating transcendence bases),
  *valuation p-bases* with (a), (b), (d), and *graded rings of valuations* with (a) and (b) (monoid
  algebras with unique sums, which covers `K[ℝ × ℕ]`); Part III has §§1.1, 1.2, 1.4, 2.1–2.4, 3.1,
  3.3, 4.1 and 4.2 with the clauses 7.2–7.4 use. The tree at this head does not yet contain those
  two designs or those two lines of the merge-order file (C01); that is the branch, not the text.
- **Pass a, F02 (P2), the rescaling of step 5 of 7.3 was stated nowhere: repaired.** Section 7.4
  now states it: "there are `q ∈ K`, `q ≠ 0`, and a formal motion `τ` of `A` with
  `τ_j(f) = q^j·σ_j(f)` for every `j ≥ 0` and every `f ∈ K`", with the hypotheses of the source's
  `exists_rescaling` (perfect `k`, finite p-basis, `A` finitely generated with fraction field `K`,
  the cutoff `d`), and step 5 of 7.3, its *Needs:* line and its status cite 7.4. The new route was
  recomputed (table below): no error.
- **Pass a, F03 and pass b, F01 (P2), "by uniqueness in `K`" in route (1) of the unit for
  DerivedDeRhamCohomology: repaired.** The unit now reads "so by uniqueness in `L′`, of which the
  family is a p-basis, its coefficients in `L′` are those in `L″`", says that the family "need not
  be p-independent in `K`", and carries the refuting instance as a Check (`K = 𝔽_p(s)`,
  `L = 𝔽_p(s^p)`, `y = (s^p)`: in `K`, `s^p = 1^p·y = s^p·y^0`).
- **Pass a, F04 (P2), the filed nontrivially normed form of Krasner's lemma was not kept beside the
  wider one: repaired.** The unit now has "In particular this holds for every nontrivially normed
  field `F` (Mathlib `NontriviallyNormedField`)", and the README's contract names it as "the case
  used in 6.3(iii)".
- **Small corrections and notes of round 1.** Applied, each checked at this head: the *Needs:*
  lines of 2.2, 2.3, 2.4, 2.6, 5.4 list 1.3, that of 3.3 lists 1.2 and 1.3, those of 2.6, 3.3, 5.1,
  5.2 list ResolutionInPositiveCharacteristicPartIV 7.1; the Check of 6.4 is titled for what it
  shows; both Checks of 2.1 say "For `Z` complete"; the Krasner unit names its carrier; 6.3 cites
  clause (a) of *graded rings of valuations*; the second Check of 6.2 says "For ultrametric `F`";
  the docstring sentence and the "nonzero multiple" of 5.1 are as asked. Declined with a reason that
  holds: the section sign on the citations of Parts III, IV and VI (N02 below); the ids on the
  *Needs:* lines for the two added units; §4.2 for the Krasner unit (Part VI plans that id); the
  form of the needs line of the §0.27 unit (the last unit of that layer on main, §0.26, writes
  "*Needs:* §0.18; §0.19; §0.22; …", the form the unit takes).

## C01 — At this head the merge-order file and the tree do not yet contain Parts II and III, on which eleven sections rest.

A reader of the branch alone finds `packages/ResolutionInPositiveCharacteristicPartII` and
`packages/ResolutionInPositiveCharacteristicPartIII` without a design, and
`merge-order/ORDER.txt` with Parts I, V, IV, VI and VII only (its lines 468, 502, 520, 521, 522), so
neither the dependency check nor a reader can follow the citations of 1.2, 2.1, 4.4, 5.1, 6.2–6.4 and
7.1–7.4. On the board's main branch both designs are accepted and both lines are there. Nothing in
the README changes; the branch takes the board's main before the package is ported, so that the
order it carries has both suppliers before this roadmap.

## C02 — The first Check of 2.1 holds by hypothesis, so it cannot tell clause (a) from a false statement.

The Check takes the chain `Ω ⊇ F ⊇ F ⊇ ⋯` and observes that its intersection `F` is a coordinate
basis with `t`; but `(t; F)` is a member of the chain, so the conclusion is one of the hypotheses
(2.1, Checks, line 427). A chain whose intersection is not a member tests the clause: the one of
the unit's Check, `𝔽_p(s^(p^j), t)` with `y = (t)` and intersection `𝔽_p(t)`, is such a chain for
clause (1) of DerivedDeRhamCohomology §0.27, on which 2.1(a) rests. Would the Check point there, or
be marked as a consistency remark?

## C03 — The module docstring of `Suggested.lean` writes the graded ring in the other convention than the section it cites.

The docstring says that 6.4 "needs the graded ring `⊕_γ {v ≥ γ}/{v > γ}` of the valuation of a
normed field" and cites ResolutionInPositiveCharacteristicPartIII §1.2, whose graded ring is
`⊕_γ {v ≤ γ}/{v < γ}` for the log valuation, the convention of README 6.3(iv) and 6.4
(`log|·|`). The two are the same ring for `v` and `−v`, but a reader who opens the cited section
finds the inequalities reversed. Either write the log form, or add "for `v = −log|·|`".

## N01 — DerivedDeRhamCohomology §0.27 is added both by this package and by the open pull request of ResolutionInPositiveCharacteristicPartV (there "p-bases of local rings and regularity over a perfect field"): the second to merge renumbers its addition and its citations.

## N02 — On *Needs:* lines and in Dependencies paragraphs the sections of Parts III, IV and VI are written without the section sign, while the prose carries it. The reason given for leaving them is sound while those roadmaps have no folder, and no edge is lost meanwhile: with this roadmap placed above Part IV in a copy of the merge-order file, the dependency check reports the edges to Parts IV and VI from exactly those lines. Restore the sign when the three roadmaps have folders.

## N03 — In 2.1, Checks, the second bullet (line 432) runs two sentences together on one overlong line ("`F ⊆ Ω` does not, `F̂ = F` and `κ_F` having fewer than `n` …"); "`F ⊆ Ω` does not: `F̂ = F`, and `κ_F` has fewer than `n` p-independent elements by the clause (defect)" reads at once.

## Verified sound

Filed text: 19 sections compared (§§1–19 of board issue 40831, with its preamble, "Why it matters" and "Known sources"); departures: none. Each filed statement is carried with its hypotheses and status (§1 → 1.1, 1.2; §2 → 1.3, 1.4; §3 → 2.1–2.6; §4 → 3.1; §5 → 3.2; §6 → 3.3; §7 → 4.1, 4.2; §8 → 4.3; §9 → 4.4; §10 → 5.1; §11 → 5.2; §12 → 5.3, 5.4; §13 → 6.1; §14 → 6.2, 6.3; §15 → 6.4; §16 → 7.1; §17 → 7.2; §18 → 7.3, with the rescaling its route takes by statement now 7.4; §19 → 8.1); the two filed additions are the two units, the Krasner one with the filed nontrivially normed case beside the general statement; the filed end goal is the first paragraph of the Summary. What the package adds beyond the filed text (1.2(g), 2.7 and 7.4 as sections, 6.2(a), the Checks, the archimedean and trivial cases of the Krasner unit) was reviewed with the rest and is true.

Counts: 2 Lean declarations read and compared with their elaborated types; 31 README sections and 2
added units read whole; 74 declaration names of OAI26lib found in the 35 files they are cited from
(all fetched and read at commit 25d68c0), and the hypotheses of 14 of them compared with the README
statement; 59 Checks of the README and 7 of the units read, recomputed wherever they compute a
value; 125 sibling citations on *Needs:* lines checked (table below), and the prose citations of
ResolutionInPositiveCharacteristicPartII §§6.2, 8.3, 9.1, 9.2,
ResolutionInPositiveCharacteristicPartIII §§4.3, 4.4, 5.4,
ResolutionInPositiveCharacteristicPartV §7.4, ResolutionInPositiveCharacteristic §§2.3, 4.2, 7.2,
PadicDifferentialEquationsAndRigidCohomology §RD.0.51, RestrictedPowerSeries §1.1 and
DefectOfValuedFields §2.5 found under those numbers; 25 Mathlib names and 12 Tau Ceti names of the
README and the units found at the pins.

- **Lean against README.** `IsPotentArc` is the predicate of
  ResolutionInPositiveCharacteristicPartIV §6.1 clause by clause. The elaborated type of
  `exists_isPotentArc_of_residue_rank_lt` carries every hypothesis of README 6.1 in its own
  signature (`Fact p.Prime`, `IsUltrametricDist F`, `CompleteSpace F`, `CharP F p`,
  `PerfectRing k p`, all radii, `TauCeti.IsPBasis p x`, density of
  `Subfield.closure (k ∪ range x)`, the residue-field `CharP` binder, no p-independent
  `Fin n`-family of residues); no section variable exists to lose. It agrees with the source's
  statement (there `¬ ∃ a : Fin n → ResidueRing F, IsPIndependent p a` and
  `IntermediateField.adjoin k (range x)`). No instance of `CharP` for the residue field of
  `Subring.unitClosedBall` exists at the pins, as the docstring says. No padding, no `sorry` in
  data, no `set_option`, `theorem` only.
- **Headlines.** Four (5.4, 6.1, 6.4, 7.3). 6.1 is stated; the docstring names the other three with
  the carrier each lacks (metric ultrapower and diagonal datum; the graded ring of a valuation; log
  valuations in `Hyperreal`, scales, capped motions). None of these carriers is at the pins.
- **Additions.** DefectOfValuedFields §4.3 and DerivedDeRhamCohomology §0.27: statements and routes
  recomputed (table); neither is stated in Mathlib (`IsKrasner`, with `IsKrasner.of_completeSpace`,
  asks a complete base and bounds by conjugates), Tau Ceti, the supplier or another roadmap; neither
  carries a record line, a gap or a source the READMEs do not give. Layer 0 of
  DerivedDeRhamCohomology on main ends at §0.26 and Layer 4 of DefectOfValuedFields at §4.1, both
  before their `### Examples`; the units take the heading form of those last units.
- **Ownership.** No fully qualified name of `Suggested.lean` is declared by a roadmap that can be
  read. 2.7 and 7.4 say where they belong (Part IV Layer 6, Part III Layer 3), neither owner being on
  main. Ownership against the open pull requests was checked through their heads.

Dependency check:

    depcheck: 140 roadmaps, 697 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check cannot read Parts II, III, IV and VI (designs on the board, neither on main nor
open pull requests); their citations were opened by hand.

### Declarations and targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsPotentArc` (def, real body; binders `E Ω`, `NormedField` each, `Algebra E Ω`, `r`, `a`) | constant map `a(f) = f`; `r = 0`; Taylor shift on trivially normed `𝔽_p(s)` | constant: displacement clause at `c = 0` asks `0 < 0`, fails; `r = 0`: first clause fails; Taylor: `‖a_m(1/s)‖·1^m = 1` for all `m`, does not tend to `0` | determines Part IV §6.1's object | none |
| `exists_isPotentArc_of_residue_rank_lt` (all binders in the signature) | `n = 0`; Hahn field `𝔽_p(s)((t^ℝ))`, `n = 1` | `n = 0`: `hres` at the empty family is false (it is p-independent), statement empty as README says; Hahn: residue field `𝔽_p(s)`, `s̄ ∉ κ^p`, `hres` false | as README 6.1 and the source | none |
| 1.1(a) | `a ≥ 1`; `Y = (0)`, `u = 1` in `𝔽_p((t))` | `a·u ≤ a²u < 1`; `z ↦ y − (e(z) − z)` contracts by `a·u`; `a²u = 1` and no automorphism has `t ↦ 0` | holds | none |
| 1.1(b) | `g(y)(t) = y(t + t²)` on `𝔽_p((t))`, `|t| = 1/2`; `A = 0` | `g(tⁿv) − tⁿv = tⁿ((1+t)ⁿ v(t+t²) − v(t))`, bracket in `t·𝔽_p⟦t⟧`: bound `1/2`; `g(t) ≠ t`; in general `|g(y) − f(y)| ≤ d^(p^m)·|y| → 0` | holds; roots of every order needed | none |
| 1.2 | `𝔽_(p²)((t))/𝔽_p((t))`; Artin–Schreier `u^p − u = t⁻¹`; trivially normed `D` | `|ω^p − ω| = 1`; `|u| = |t|^(−1/p) > 1`, every integral `x` moved by `< 1`; trivial norm: every finite Galois extension is a level and is unramified; trivial inertia gives `Gal(M/D) ≅ Aut(κ_M/κ_D)`, so `[κ_M : κ_D]_sep = [M : D]` and (e), (f) follow | holds | none |
| 1.3 | `σ(y)(t) = y(2t)`, `p ≠ 2`; Frobenius of `𝔽_(p²)` | `|σ(t) − t| = |t|`: isometric, not close; (ii) with `u = c`, `a = 1`: `a²u = c < 1`; Frobenius moves `ω` by `1` | holds | none |
| 1.4 | `𝔽_p(s)((t))`, `σ(s) = s(1 + t)`, `Y = {t}` | `σ^m(s) = s(1 + t)^m ≠ s` for `m ≥ 1`; p-rank `2`; conjugates `γσγ⁻¹` stay `c`-close and keep `|σ(g)/g| ≤ 1` | holds; marks needed | none |
| 2.1 | `Ω ⊇ F`; `C = D` | `F̂ = F`, `κ_F` below rank `n`, `κ_Ω` of rank `n`: full rank above only, extension infinite; `D̂ = Ĉ·D` closed | holds | C02, N03 |
| 2.2 | `H = 1`; `H = Gal(M/D)` | both give `C = D`; `G = H·Gal(M/D)` has fixed field `C ⊆ D`; `hγ` restricts to `h` on `D` | holds | none |
| 2.3 | Frobenius of `𝔽_(p²)((t))` over `𝔽_p((t))` | `y − s = Σ_j e_j(t)(y − e_j(y))`, `|y − s| ≤ |t|·c^(p^m)·|y|`, `|s| ≤ |y|`, bound `max(d, ε_m)^(p^(−m)) < 1`; Frobenius is a `C`-embedding that is not close | holds | none |
| 2.4–2.6 | no maps; `r = 0`; rigid `D` | fixed field `D`; `M = D`, `H = 1`, `C = D`; hypotheses of 2.6 fail at `C = D` | consistent | none |
| 2.7 | `q = 1`; squares of `ℚ_3` | `C = D`; `2` is not a square modulo `3`, so `1 + 1` is not a square; the source asks `q ≠ 0`, as "`q ≥ 1`" | holds | none |
| 3.1 | `y = (1, 1 + t)`, `σ : t ↦ t + t²`, `v = (−t⁻³(1 + t), t⁻³)` | `v·y = 0`; `σ(v)·y = −t²/(t + t²)³`, norm `(1/4)/(1/8) = 2`; (iii): `b_j = Σ_γ γ(t) = 1` against `|Σ_l b_l (g·y)_l| < 1` | holds; orthonormality needed | none |
| 3.2 | `H = 1` | `S = A = C`, `ℓ = 0`, `P = T`, `Q` constant of degree `0 < 1`; `ℓ(στ) − ℓ(σ) − ℓ(τ)` is the residue of `σ(τa − a) − (τa − a)`, of norm `≤ c < 1` | consistent | none |
| 3.3 | `s = N = 1`, `r = 0` | `q = 2`, `J = 2·1·(p²)⁰ = 2`, `B = p²`; `q = N(d + 1)` at `d = N`, so `B(Π) = Λ(p, U, κ_D, N)` of Part VI §7.1 | holds | none |
| 4.1 | `𝔽_p(s, t)`, `y = (t)` and `y = ∅` | `A_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)` (a larger subfield has transcendence degree `2`, so p-rank `2`); `y = ∅`: `s^(p^j)` gives `p < p²` monomials | holds | none |
| 4.2 | Hahn field `𝔽_p(s)((t^ℝ))`, `y = ∅` | `[A : A^p] = [𝔽_p(s) : 𝔽_p(s^p)] = p`; residues of `A^(p^(j+1))` are `𝔽_p(s^(p^(j+1)))`, missing `s^(p^j)`; empty `g`: bound reads `|c^p| ≤ r·|c^p|` | holds | none |
| 4.3 | Taylor shift on `𝔽_p(s)`; constant motion | `τ(s^p) = s^p + T^p`: `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p`; each term of `(τ(x)τ(y))_i`, `0 < i < p^n`, has an index in `(0, p^n)` or is `x_0·y_i`, `x_i·y_0` | holds | none |
| 4.4 | `C = D`, `D′ = D`, `T = D̂`; `n = 0` | both hypotheses hold as `κ_D ⊆ κ_D̂`; `L^p(κ_T) = L` gives p-rank `κ_T ≥ n`; no defect field of p-degree `0` | holds | none |
| 5.1 | Hahn field, `x = (s)`, `y = (1)`, `|c| = 1` | `τ(1/s) = Σ (−1)^m s^(−1−m) T^m`, all coefficients of norm `1`: not Tate; `|τ_1(s)| = |s|`: distance `1` | consistent with (i) | none |
| 5.2, 5.3 | `D` rigid; `d = 0` | hypothesis of 5.2 empty, `C = D`; `d = 0`: conclusion contradicts 4.4(iii), so no rigid admissible basis with one coordinate; `z ∈ B̂` as `X_0^(p^m) ∈ k[t]`, `a ∈ B` | consistent | none |
| 5.4 | `n = 0`; `κ_Ω` finite | no defect field; finite `κ_Ω` would give `κ_F` p-rank `n`, against (defect); rigidity of `Ω` from `a·c < 1` | holds given 5.3, 4.4(iii) | none |
| 6.1 | `n = 0`; Hahn field | hypothesis false in both; each clause of a defect field checked for `(e(k), E, Ω, e(x), μ)` | holds given 5.4 | none |
| 6.2 | `|K^×| = 2^ℤ`; multiplicativity; orthogonality | `e^(1/2) ≈ 1.6487`, at distance `0.351 > 0.35` from `2^ℤ ∪ {0}`; `round(n(r + r′)) = round(nr) + round(nr′)` for `ℓ`-most `n`; `|a_n|^(k_n) = c` needs `n·s − round(n·s) + s(1 + δ_n) = m″`, whose left side tends to `s` and equals `s + s·δ_n ≠ s` when `s = m″ ≠ 0` | holds; `δ_n > 0` is what separates the norms | none |
| 6.3 | `p = 2`; Krasner with `B = k(x)` | `τ(1, 0) = τ(1/2, 0)²`; `S ∋ α + λz`, `|λ| < ε`, so `α, z ∈ S`; `trdeg κ_F ≤ trdeg gr(K) + 1 < n + 1` | consistent | none |
| 6.4 | `𝔽_p(t, s)`; `k(t)`, `|t| = 1/2` | graded ring of transcendence degree `1 < 2`, value group `2^ℤ` not dense, so no p-basis of finite distortion; `k(t)`: `(t)` has distortion `1` and `trdeg gr = 1 = n`, outside the statement; step 1: `1 < |w| ≤ r` | holds given 6.1–6.3 | none |
| 7.1 | constant map, `c = 0`, `d = 0` | every test passes (`w(0) = −∞`), no violation | definition not vacuous | none |
| 7.2 | values in `ℝ·R`; `−ε·ord_t f(φ, t)` | `α_R ∘ v` trivial; rational rank `1`, residue field `k`: `1 + 0 < 2`, not Abhyankar | consistent | none |
| 7.3 | `|x| = 2`, `p = 3`, `N = 1`; weights | volume bound `2R`, `C = 4·2·1 = 8 = |x|(p − 1)·(|x|·N)`; `v(q^j σ_j f) + j(c − v(q)) = v(σ_j f) + j·c`; margin `N·R = C·R = B` of Part III §4.1(i) | holds given 7.2, 7.4 | none |
| 7.4 | `A = k[t², t³]`, `p = 3`, `x = (t²)`; `σ(t) = t + Σ t^(−j²)T^j`; `p = 2`; term `s = 0` of step 4 | `σ(t) = t − T/t + T²/t³ + …`, `σ_3(t³) = −t⁻³`; Cartier coefficients of `t^n` (`n ≠ 1`) are `t^m`, `m ≥ 0`, so `a = t²`; `b = 1`; `q = t^12`, `q³σ_3(t³) = −t^33`; order `j·ord(q) − j² < 0` for large `j`; `a^p f = a^(p−2)·a²f` with `p − 2 ≥ 0`; `τ_(r/p)(c)^p·x^e ∈ b^(p−1)·(b·x^e)·A ⊆ b·A` | holds | none |
| 8.1 | each cited section | found under its number in Parts II, III, V and the base roadmap | a record | none |
| §0.27 unit | `K = 𝔽_p(s)`, `L = 𝔽_p(s^p)`; `𝔽_p(s, t)`; `r = 0` | (1): coefficients agree in the larger member; (2): `K_(j+1) = (K^(p^j)(y))^p(y) = K^(p^(j+1))(y)`; (3): `[L : L^p] = [K : K^p]` for finite `K/L`; `r = 0`: `K` perfect, `K_j ∖ K_(j+1)` empty, last clause empty | holds | none |
| §4.3 unit | `ℚ ⊂ ℚ_7`, `x = √2`; trivial norm; `ℂ`, `x = i` | `N′(x) = 1 − b(x)P′(x) = c(x)P(x) = 0`; `ε = 1/(2K + 2) ≤ 1/2`, `K·ε < 1/2`: distances halve; `3² ≡ 2 (7)`; trivial: `|y − x| < 1` forces `y = x`; closed subfields of `ℂ` over `ℚ` are `ℝ`, `ℂ`, and `|y − i| ≥ 1` on `ℝ` | holds | none |

### Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design in the board package at this head | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 1.2 | LocalFieldsRamificationPartII §2.2 | yes, main | yes | the ramification tower: inertia subgroup and K^u |
| 1.2 | LocalFieldsRamificationPartII §2.3 | yes, main | yes | unramified extensions; over a henselian field they match finite separable residue extensions |
| 1.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 1.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design in the board package at this head | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes, accepted design in the board package at this head | yes | frame norm; (b) isometric maps keep it, (c) integral frames, (d) ratios form groups |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design in the board package at this head | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 2.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain of a p-independent family) | unit in `additions/` of this package, to be applied at the end of that layer | yes | §0.27: clause (1) in 2.1(a), clauses (2) and (3) in 4.1 |
| 2.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 2.1 | DefectOfValuedFields §1.1 | yes, main | yes | fundamental inequality: residue degree at most the degree |
| 2.1 | DefectOfValuedFields §4.1 | yes, main | yes | finite extensions of complete fields are complete (last bullet) |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design in the board package at this head | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design in the board package at this head | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes, accepted design in the board package at this head | yes | frame norm; (b) isometric maps keep it, (c) integral frames, (d) ratios form groups |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 2.6 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 2.7 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design in the board package at this head | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 3.1 | ResolutionInPositiveCharacteristicPartIV 1.2 | yes, accepted design in the board package at this head | yes | frame norm; (b) isometric maps keep it, (c) integral frames, (d) ratios form groups |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.1 | yes, accepted design in the board package at this head | yes | bounded series, Tate series, coefficientwise reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.2 | yes, accepted design in the board package at this head | yes | motions, distance from the constants, dist < 1 gives trivial reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | yes, main | yes | finite Galois-stable subspaces are kernels of additive polynomials over the base |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 5.1 | yes, accepted design in the board package at this head | yes | frame actions and their degree N, (a) |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design in the board package at this head | yes | Cartier data; (i) covering a finite subset of k[t], (ii) integral coordinates; asks Z complete, as (H) gives |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 7.1 | yes, accepted design in the board package at this head | yes | jet count J(p, n, k, m) = m·n²·(p^m)^ρ and Λ(p, U, k, d) = p^J(p, n, k, N(d+1)) |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 10.4 | yes, accepted design in the board package at this head | yes | (b) dist < 1 and a Tate substitution, (c) the degree bound at d |
| 4.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain of a p-independent family) | unit in `additions/` of this package, to be applied at the end of that layer | yes | §0.27: clause (1) in 2.1(a), clauses (2) and (3) in 4.1 |
| 4.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 2.1 | yes, accepted design in the board package at this head | yes | bounded series, Tate series, coefficientwise reduction |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design in the board package at this head | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 4.4 | DefectOfValuedFields §1.1 | yes, main | yes | fundamental inequality: residue degree at most the degree |
| 4.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design in the board package at this head | yes | (b) residue p-rank of a spherically complete field with all radii; orthonormal p-bases |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 5.4 | yes, accepted design in the board package at this head | yes | (a) wound reduction under a contractive map keeping a residue p-basis p-independent |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design in the board package at this head | yes | Cartier data; (i) covering a finite subset of k[t], (ii) integral coordinates; asks Z complete, as (H) gives |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 5.4 | yes, accepted design in the board package at this head | yes | (a) algebraic frames over a subfield, (b) over an algebraically closed ambient field |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes, accepted design in the board package at this head | yes | the data of Cartier data have wound reduction |
| 5.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 2.2 | yes, accepted design in the board package at this head | yes | motions, distance from the constants, dist < 1 gives trivial reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 3.6 | yes, accepted design in the board package at this head | yes | (b) largest contractive radius and the boundary rescaling; asks F complete with all radii, which 5.1(i) has through P |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design in the board package at this head | yes | Cartier data; (i) covering a finite subset of k[t], (ii) integral coordinates; asks Z complete, as (H) gives |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 8.4 | yes, accepted design in the board package at this head | yes | factorisation of a transported frame; hypotheses matched by the shift of 5.1(ii) |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes, accepted design in the board package at this head | yes | the data of Cartier data have wound reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.4 | yes, accepted design in the board package at this head | yes | (b) dist < 1 and a Tate substitution, (c) the degree bound at d |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design in the board package at this head | yes | (b) residue p-rank of a spherically complete field with all radii; orthonormal p-bases |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 5.5 | yes, accepted design in the board package at this head | yes | (a) the norm gap Δ > 1 |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design in the board package at this head | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 8.3 | yes, accepted design in the board package at this head | yes | Cartier data; (i) covering a finite subset of k[t], (ii) integral coordinates; asks Z complete, as (H) gives |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 4.3 | yes, accepted design in the board package at this head | yes | no strictly decreasing chain under a frame gap; hypotheses matched in step 5 of 5.2 |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 10.3 | yes, accepted design in the board package at this head | yes | the data of Cartier data have wound reduction |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design in the board package at this head | yes | (b) residue p-rank of a spherically complete field with all radii; orthonormal p-bases |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design in the board package at this head | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | yes, accepted design in the board package at this head | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | yes, accepted design in the board package at this head | yes | (b) residue p-rank of a spherically complete field with all radii; orthonormal p-bases |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | yes, accepted design in the board package at this head | yes | p-bases of distortion at most a > 1 in complete fields, members in a dense subset |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design in the board package at this head | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 6.2 | yes, accepted design in the board package at this head | yes | metric ultrapowers; (c) distortion kept, (d) p-bases kept when E is complete |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 9.1 | yes, accepted design in the board package at this head | yes | DE_p as a named statement, word for word that of 5.4 |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 3.4 | yes, accepted design in the board package at this head | yes | (b) residue p-basis lifted into the ring generated by k and a generating set |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design in the board package at this head | yes | potent arcs (five clauses), potent extensions, specialisation of polynomial norms |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.4 | yes, accepted design in the board package at this head | yes | ambient Z for a complete nontrivially normed ultrametric F |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | yes, accepted design in the board package at this head | yes | defect fields, D̂, coordinate bases, full residue rank, complete and admissible; (a)–(c) |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | yes, accepted design in the board package at this head | yes | PA_p as a named statement, word for word that of 6.1 |
| 6.2 | MetricUltraproductsOfNormedRings §2.4 | yes, head of its open pull request | yes | the diagonal and maps into reduced products |
| 6.2 | MetricUltraproductsOfNormedRings §2.5 | yes, head of its open pull request | yes | norm properties along every filter |
| 6.2 | MetricUltraproductsOfNormedRings §3.1 | yes, head of its open pull request | yes | norms as limits along an ultrafilter |
| 6.2 | MetricUltraproductsOfNormedRings §3.4 | yes, head of its open pull request | yes | ultraproducts of normed fields are fields |
| 6.2 | MetricUltraproductsOfNormedRings §5.5 | yes, head of its open pull request | yes | (a) completeness along countably incomplete filters |
| 6.2 | MetricUltraproductsOfNormedRings §6.4 | yes, head of its open pull request | yes | specialisation of polynomial norms; (a) subfields of an ultrapower containing the diagonal |
| 6.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (b) read there |
| 6.3 | ResolutionInPositiveCharacteristicPartIII 1.2 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | graded ring in the log convention, Abhyankar; (a), (c) |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design in the board package at this head | yes | potent arcs (five clauses), potent extensions, specialisation of polynomial norms |
| 6.3 | MetricUltraproductsOfNormedRings §6.4 | yes, head of its open pull request | yes | specialisation of polynomial norms; (a) subfields of an ultrapower containing the diagonal |
| 6.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (b) read there |
| 6.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 6.3 | DefectOfValuedFields Layer 4 (Krasner's lemma in closed-subfield form) | unit in `additions/` of this package, to be applied at the end of that layer | yes | §4.3: one ε for every closed subfield, used in 6.3(iii) |
| 6.4 | ResolutionInPositiveCharacteristicPartIII 1.2 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | graded ring in the log convention, Abhyankar; (a), (c) |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | yes, accepted design in the board package at this head | yes | p-bases of distortion at most a > 1 in complete fields, members in a dense subset |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design in the board package at this head | yes | potent arcs (five clauses), potent extensions, specialisation of polynomial norms |
| 6.4 | DefectOfValuedFields Layer 2 (valuation p-bases) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (b), (d) read there |
| 6.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 7.1 | ResolutionInPositiveCharacteristicPartIII 1.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | log valuations, values, triviality on k, coarsenings |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | yes, accepted design in the board package at this head | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | yes, accepted design in the board package at this head | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | yes, accepted design in the board package at this head | yes | potent arcs (five clauses), potent extensions, specialisation of polynomial norms |
| 7.1 | MetricUltraproductsOfNormedRings §6.4 | yes, head of its open pull request | yes | specialisation of polynomial norms; (a) subfields of an ultrapower containing the diagonal |
| 7.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | log valuations, values, triviality on k, coarsenings |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.2 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | graded ring in the log convention, Abhyankar; (a), (c) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.4 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | O(R), o(R), α_R, β_R; (d) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | Cartier coefficients, orthogonal p-monomials |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.3 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | Abhyankar exactly when some finite p-basis is orthogonal |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | formal motions; (a) Leibniz rule, (b) contraction at smaller costs |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.3 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | (ii) contraction of shifts, (iii) volume bound N·b |
| 7.2 | DefectOfValuedFields §8.1 | yes, main | yes | without transcendence defect: value group and residue field finitely generated |
| 7.2 | LocalFieldsRamificationPartII §5.1 | yes, main | yes | composed valuations (comparison in 7.2) |
| 7.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (b), (d) read there |
| 7.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned addition in the accepted design of ResolutionInPositiveCharacteristicPartII on the board's main branch (not on main, not in the tree at this head) | yes | clauses (a), (d), (f) read there |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 1.4 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | O(R), o(R), α_R, β_R; (d) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 2.4 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | (ii) loss N(p − 1)·b from a volume bound b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | formal motions; (a) Leibniz rule, (b) contraction at smaller costs |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.3 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | (ii) contraction of shifts, (iii) volume bound N·b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | capped motions; (o) costs under φ, (i) finite tests, (ii) shift caps |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.2 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | (AC)_k as a named statement, word for word that of 7.3 |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 2.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | Cartier coefficients, orthogonal p-monomials |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 2.2 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | denominators; (i) existence for A finitely generated over perfect k with fraction field K |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 3.1 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | formal motions; (a) Leibniz rule, (b) contraction at smaller costs |
| 8.1 | ResolutionInPositiveCharacteristicPartIII 4.2 | yes, accepted design on the board's main branch (not in the tree at this head) | yes | (AC)_k as a named statement, word for word that of 7.3 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.1 | yes, accepted design in the board package at this head | yes | DE_p as a named statement, word for word that of 5.4 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | yes, accepted design in the board package at this head | yes | PA_p as a named statement, word for word that of 6.1 |

## Not verifiable

- The routes marked T2 "outline, along OAI26lib" (1.4(iv), 2.4, 3.1(iii)–(iv), 3.2, 3.3, 4.2, 4.3(ii),
  4.4(ii)–(iii), 5.1(ii), 5.2, 5.3, 6.2(i), 6.3, 7.1, 7.2): the statements and their hypotheses were
  compared with the declarations, and the steps I could compute were computed, but the proofs in the
  source were not built or followed line by line. Nothing of OAI26lib was compiled.
- The statuses "proved in the collection's Lean development" (5.4, 6.1, 7.3, 8.1) are carried as
  filed; the declarations exist with the stated hypotheses, and their proofs are closed terms in the
  text read, but no build was run.
- Parts II and III were read in their accepted designs on the board's main branch, and Parts IV and
  VI in the designs at this head: designs can still change when they are packaged, and clause
  letters with them.
- `Suggested.lean` was not elaborated in this pass (read-only); the two signatures were compared from their elaborated
  types as given to this pass for this head.

## Source issues

- none

## For the human reviewers

- **Licence.** `IsPotentArc` in `packages/ResolutionInPositiveCharacteristicPartVII/Suggested.lean` has the name, binders and five clauses of the structure `IsPotentArc` of github.com/openai/math, `lean/OAI/Analysis/Nonarchimedean/PotentArc.lean`; the repository's licence is Apache-2.0 and the file carries no copyright line.
- **Licence.** `sources.toml` records OAI26lib with the licence class "author-page" (the publisher's own repository, by an operator's answer); the 34 further files read for this pass came from the same repository at the same commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "59c4eda5a65f338be6bfd07df561fd2d6e2cbca5", "job": "RT-ResolutionInPositiveCharacteristicPartVII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
