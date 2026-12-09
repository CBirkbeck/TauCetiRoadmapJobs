# Review of ModularDataClassificationCertificates (pull request #4815 at d89e6f6)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The exhaustiveness theorems of Layer 3 are stated for numerical data satisfying Propositions II.1 and II.4, but the source proves completeness of its lists only for modular data of a modular tensor category, and its integral branch uses categorical nonexistence arguments and equations that are not among those conditions; 2.1 asks to prove the thirteen items of II.4 for numerical data while also making them a hypothesis; and 1.3 rests on the categorical balancing formula, which the cited supplier sections do not state. The previous round's findings are otherwise repaired: the layers now state theorems, and the conventions, the eight rank-two members and the integral reductions are correct. There are five small corrections and three format notes, and the scope is left to the human reviewers.

## R01 (P2) — The source does not prove that every FullAdmissible datum of rank 3–12 is in Appendix G: its completeness is for modular data of modular tensor categories

3.2 asks to prove "every FullAdmissible rank-r datum raw-equivalent to a member", where FullAdmissible is a purely numerical predicate (items 1–10 of Proposition II.1 and the lift conditions of II.4), and the summary stresses that nothing categorical is assumed. An implementer who follows the source will not reach that statement, because the source's argument leaves the numerical class at two places.

First, Ng–Rowell–Wen v2 claims completeness only for "modular data from modular tensor categories" (abstract; §I.C), and Propositions II.1 and II.4 are stated as necessary conditions on the data of an MTC. Second, for integral data of rank 8 and above the paper abandons the representation-theoretic search (§VI.C, first paragraph) and filters candidate dimension lists by the results of §VI.A: the universal grading and its trivial component, modularization, solvability of categories of dimension `p^a q^b` (item 5), Lemma VI.1 (the centralizer dimension formula for a subcategory of a modular category) and Proposition VI.2. The cases left in Table VII (p. 47, whose caption says the lists "may not correspond to modular data") are then removed in §VI.B by arguments of the form "suppose C is such an MTC", citing existence results for categories. The twists are obtained from the congruences (152)–(153), which are not among II.1 items 1–10 or II.4 items 1–13 either. So for instance the rank-7 dimension list `[1,1,1,1],[2],[2],[2]` of global dimension 16 is excluded because no such *category* exists; the source does not show that no FullAdmissible datum has these dimensions. The README itself draws this line for Proposition 5.2 of the second paper in 2.2, but not for the first paper.

The smallest repair is to state for which class the exhaustive direction is claimed. Options: (a) keep the numerical class and state exhaustiveness only where a numerical argument is cited — the non-integral data, and positive integral data through the second paper's ring-level classification, with its Definition 2.11 conditions (including the Anderson–Moore–Vafa equations) added to the predicate for that subclass; (b) add to FullAdmissible, as named clauses, the further necessary conditions the source uses and can be phrased numerically, and say which Table VII cases then still need an argument nobody has; (c) state the exhaustive direction for the modular data of a modular tensor category, with the categorical inputs as hypotheses. The other two conclusions (each member is FullAdmissible; distinct members are inequivalent) are unaffected. The sentence in 2.2 "The integral modular-data targets are the FullAdmissible class of Layer 3 … using the source's exact modular-data lists" needs the same qualification. The rank-two statement of 3.1 is not affected: it follows by hand from much less (see C01).

## R02 (P2) — 2.1 asks to prove the thirteen items of Proposition II.4 and the Cauchy restriction for numerical data, and in the same paragraph makes them a definition

2.1 says, for each admissible datum, "Prove its items 1–13", then "Define `LiftConditions` as existence of these twelve lifts satisfying those thirteen source clauses", then "Prove the Cauchy prime restriction of II.1 item 7 for this class". Under the first reading (the items follow from NRWAdmissible) the target is not supported: the source states II.4 for the data of an MTC and attributes the proofs to the congruence-subgroup and Galois-symmetry theorems for modular categories (its refs. [82], [93]); nothing in this roadmap or its supplier provides them (BraidedFusionAndModularData §3.2 says explicitly that it asserts no congruence-kernel theorem). Under the second reading (the items are the predicate) there is nothing to prove, and the Cauchy statement is clause 7 of NRWAdmissible by definition. An implementer cannot tell which is meant.

What does follow from items 1–10 can be stated as the theorem: with `ρ_α(s) = ζ₄^(−α)·S/D` and `ρ_α(t) = ζ₁₂^α·exp(−2πic/24)·T`, one has `ρ_α(s)² = (−1)^α C`, `ρ_α(s)⁴ = 1`, `(ρ_α(s)ρ_α(t))³ = ρ_α(s)²` (using `p⁺ = D·exp(2πic/8)` and `(ST)³ = p⁺S²`), unitarity and symmetry, and `N | ord(ρ_α(t))` because `T₀₀ = 1`. Would you state that as the target, make the remaining clauses (finite level and the congruence property, `n | 12N`, the conductor clause, the signed-permutation Galois identities, items 3–9) the definition of `LiftConditions`, and drop "Prove" for item 7? Note the sign: equations (16)–(17) of the source print `ζ₄^α` for `s`, which for odd α gives `(ρ(s)ρ(t))³ = C ≠ −C = ρ(s)²`; its own (39) has `exp(−2πiα/4)`, which is the one that works (see Source issues). The README should write the formula out rather than refer to (17).

## R03 (P2) — 1.3 needs the categorical balancing formula, and the cited sections of BraidedFusionAndModularData do not state it

`S_raw = conj(S_cat)` for data with the same dimensions, fusion coefficients and twists can only be proved by comparing two balancing identities: the raw one (item 10 here) and the categorical one, `S_cat,ij = θ_i⁻¹θ_j⁻¹ Σ_k N_ij^k θ_k d_k` (EGNO, Proposition 8.13.8, for a pre-modular category). The *Needs* line cites "BraidedFusionAndModularData §§2.2, 3.1–3.2 for categorical balancing, trace S, twists and Gauss sums". At that roadmap's head, §2.2 is the Verlinde formula, §3.1 the Gauss sums and §3.2 the relation `(ST)³ = τ⁻S²`; none states the balancing formula (§3.1 only lists "ribbon balancing" among its own needs), and the trace matrix is defined in its Conventions and §1.1, not in the cited sections. I found the formula in no other roadmap, on main or open. With it the statement is correct: conjugating, for unitary θ, real d and integer N, gives exactly item 10, and conjugating `(S_cat T_cat)³ = τ⁻S_cat²` gives `(S_raw T_raw)³ = p⁺S_raw²`.

Repair: state the categorical balancing formula as a target of 1.3 for a ribbon fusion category, with its locator and with *Needs:* BraidedFusionAndModularData §1.1 (the trace matrix) and the ribbon twist of PivotalSpherical Layer 10; or make it an explicit hypothesis of the comparison. Add §1.1 to the citation in either case.

## C01 — The Lean file's classification statement is the rank-one boundary case; the rank-two classification is statable now

`rank_one_classification` asks an implementer for almost nothing: at `r = 1` every clause of `CoreConditions` except `S 0 0 = 1` and `twists 0 = 1` holds automatically, and `Equiv.Perm (Fin 1)` is a subsingleton. If it is kept as a sanity check, the docstring could say so.

The eight-member rank-two theorem does not need FullAdmissible. With `S = [[1,d],[d,x]]`, unitarity gives `x = −1`; an integer Verlinde witness gives `d − 1/d = n ∈ ℕ` and `N₁₁⁰ = 1`; balancing gives `θ² + n·d·θ + 1 = 0`; and `θ^N = 1` with `N > 0` forces `2cos = −n·d` to have all conjugates in `[−2,2]`, which fails for `n ≥ 2` (the conjugate is `−n(n+√(n²+4))/2 < −2`). That leaves exactly the eight pairs of 3.1. So the statement "`(∃ N > 0, CoreConditions N a)` and integer witnesses with `SourceBalancing` iff `a` is one of the eight" can be written with the definitions already in the file; I checked that such a statement elaborates against the pins (a `rankTwoDatum d h` built with `!![1, d; d, -1]` and an eight-element set). It would be a real acceptance test and would pin the twist convention, which rank one cannot. The module docstring's sentence that the rank-two table needs carriers the file lacks would then change.

## C02 — Proposition 5.4 in 2.2 needs `i ≠ 0`

"let `Z′ᵢ = {j≠0 | dⱼ < dᵢ²}`. Prove `gcd{dⱼ | j∈Z′ᵢ} = 1`" does not say which `i`. For the unit, `Z′₀` is empty and the gcd is 0. The source takes a non-unit index (ABPP2023, Proposition 5.4: "Take i > 1" in its 1-based labels). Add "for `i ≠ 0`".

## C03 — Not all of equations (9)–(12) are labelled conjectures or observations by the source

1.2 says the source labels (9)–(12) "conjectures/observations". That is right for (9) (conjectured in a cited reference), (10) and (12) (observed on the lists), but the source says of (11) that a cited reference "showed" it. The exclusion from the predicate is fine; the reason should read "(9), (10) and (12) are conjectures or observations, and (11) is a cited result not used here".

## C04 — "owned here" in the *Needs* line of 2.1 overlaps the presentation of `SL₂(ℤ)` that BraidedFusionAndModularData §3.2 proves

2.1 lists "SL₂(ℤ) representations, congruence quotients and cyclotomic Galois actions, owned here". To pass from the two matrices to a representation one needs the presentation `⟨s,t | (st)³ = s², s⁴ = 1⟩`, and BraidedFusionAndModularData §3.2 states that presentation as its own target. Cite it for the presentation and say what this roadmap owns beyond it (the level, the reduction to `SL₂(ℤ/n)`, the diagonal Galois matrices `D_ρ(σ)`).

## C05 — The title still says "Exact certificates"

The pull request's title, "Roadmap: Exact certificates for modular-data classification", describes the earlier text; the README is now titled "low-rank modular-data classification" and plans no certificates. A title such as "Roadmap: low-rank modular-data classification" would match. (The folder name carries the same word; whether to rename it is yours to decide.)

## N01 — Text that narrates the drafting

The last lines of the README ("sol 6.1 for the original roadmap campaign, AI-assisted review repair", "These are unproved roadmap targets; no kernel-verified classification is claimed"), "reported provenance" in 2.2, and the "Native: …" sentences describe how the text was produced or what the Lean file lacks; the credits belong in the description, and the Lean file's docstring already says what is not stated.

## N02 — Names in code font, and one missing docstring

`NRWAdmissible`, `LiftConditions` and `FullAdmissible` are in code font but declared nowhere; write them as proposed names in prose. `rawEquivalent_equivalence` has no docstring.

## N03 — Locators

"PDF208–209" in 3.1: the printed page numbers are 208–209, so "pp. 208–209" serves. In 2.2, "§§6.1–6.3" of the second paper describe the Normaliz solver and support no statement of the section; "§4 Proposition 4.1, §5 (Lemma 5.3, Propositions 5.2, 5.4), §1 and §7 for the count" is the locator. In the Conventions, "are distinct integers" would read better as "are distinct notions" (they can coincide).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `(ST)³ = p⁺S²`, `T = diag(θ)` | semion; ℤ/3; ℤ/3 with θ inverted | semion: both sides `(2+2i)·1`; ℤ/3: error 0, `p⁺ = i√3`; inverted: error 5.196 | true, convention pinned | none |
| Conventions: Verlinde, balancing | ℤ/3; eight rank-two members | ℤ/3 `N₁₁ = (0,0,1)`, balancing error 0; inverted twists error 1.732 | true | none |
| 1.2 `verlinde_associative` | hand proof; `r = 1` | unit: `D⁻²(S·conj S)_jk = δ_jk`, `D² ≥ 1`; both sides `D⁻²Σ S_li S_lj S_lk conj(S_lm)/d_l²`; needs no real `d` | true | none |
| 1.2 `rawEquivalent_equivalence` | id, `σ⁻¹`, `τσ` | symm: `a.dual(σ⁻¹i) = σ⁻¹(b.dual i)`; proved in a probe | true | N02 |
| 1.2 NRWAdmissible vs II.1 | items 1–10 read at pp. 7–8 | nine bullets cover ten items; (11) is "showed", not conjecture | agrees | C03 |
| 1.3 `S_raw = conj(S_cat)` | ℤ/3; EGNO 8.13.8 | raw `S₁₁ = ω`, categorical `ω²`; conj of `τ⁻` relation gives `p⁺` relation | true given balancing | R03 |
| 2.1 lifts | α odd; `T₀₀ = 1` | `ζ₄^α`: `(ρsρt)³ = C`, `ρs² = (−1)^α C`, fails α odd; `ζ₄^(−α)` works; `N | n` | split prove/define | R02 |
| 2.2 squared Egyptian fractions | `r = 1`; `q` squarefree | `d² | q s²` gives `d | s`; `r = 1`: `q = k = 1`, `0 ≤ 0`; `sᵢ ≥ 2` gives `≤ (r−k)/4` | true, agrees with Prop. 4.1 | none |
| 2.2 Lemma 5.3, Prop. 5.4 | `i = 0`; `dᵢ > 1` | `dᵢ² = 1 + Σ N dⱼ`; `i = 0`: `Z′₀ = ∅`, gcd 0 | true for `i ≠ 0` | C02 |
| 3.1 rank one, `rank_one_classification` | `N = 0`, any `N` | all clauses reduce to `S₀₀ = 1`, `θ₀ = 1`; `1 = 1·1` thrice | true, boundary case | C01 |
| 3.1 rank two, eight members | 8 members; `(φ,1/5)`, `(1−φ,2/5)`, `(1,1/2)`, `(−φ,2/5)` | members: relation and balancing error 0, `N₁₁¹ ∈ {0,1}`; controls: errors 9.03, 1.84, 2.0; `−φ`: `N₁₁¹ = −1` | true; matches App. G (1,1)–(3,2) | C01 |
| 3.2 ranks 3–11, exhaustiveness | source §I.C, §VI.A–C, Table VII | source: MTC data only; integral rank ≥ 8 via categorical filters and (152) | unsupported for numerical class | R01 |
| 3.2 rank 12, ExceptionalFree | abstract; App. B–D | exceptional representations have spins in fifths (level 5) and halves/sevenths (level 14) | hypothesis conservative | R01 |

Downstream use: "every FullAdmissible datum of rank r is raw-equivalent to exactly one member of the list" (summary, 3.1–3.2), 5 clauses: carrier → `NumericalInput`; FullAdmissible → 1.2 (II.1 items 1–10) and 2.1 (`LiftConditions`, reading unsettled: R02); raw-equivalent → `RawEquivalent`; list → 3.1 table, Appendix G by section for r ≥ 3; exhaustive → no provider for the numerical class at integral ranks ≥ 8 (R01). In Lean: rank two is statable with the file's definitions (C01); ranks ≥ 3 need the tables and are named in the docstring.

Previous findings: R01 (certificates instead of theorems) repaired — 1.3 to Layer 3 now state theorems with locators. R02 (classification never stated) partly repaired — predicate, equivalence, lists and the rank-12 hypothesis are now given; the exhaustive direction is this round's R01. C01, C02, C04, N01, N02 repaired. C03 (comparison target) repaired except for its supplier (R03). N03 partly (N01).

- Source locators checked against the text: 11 (Ng–Rowell–Wen v2: abstract, §I.C, Proposition II.1 items 1–10 with (9)–(12), Proposition II.4 items 1–13, (16)–(17), (39)–(40), §III, §VI.A–C with Table VII, Appendix G header and §1; ABPP2023: §1 lines 34–43 and 58, Proposition 4.1 line 428, Proposition 5.2 lines 492–496, Lemma 5.3 line 504, Proposition 5.4 line 515; EGNO Proposition 8.13.8).
- Library declarations: no fusion-ring or modular-datum carrier in Mathlib or Tau Ceti at the pins (grep for Verlinde and modular data: no file); the Mathlib names of 1.1 were opened in the previous round.
- Cross-roadmap citations resolved: 1 roadmap, 3 sections (BraidedFusionAndModularData, read at its open head: Conventions, §§1.1, 2.1–2.2, 3.1–3.2, Checks, scope).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings only; every elaborated type compared with the README (`chargeMatrix` drops `[NeZero r]`, which it does not use); one-tactic probes (`simp`, `simp_all`) close none of the three theorems; a rank-two statement elaborates.
- Overlap check: read BraidedFusionAndModularData (no roadmap on main is close); categorical S, Verlinde, Gauss sums, the projective action and the presentation of `SL₂(ℤ)` are owned there (C04); numerical admissibility, raw equivalence, lifts and lists are this roadmap's.
- Source independence: 9 passages compared with 2 sources, none shared; largest share Ng–Rowell–Wen v2, 9 of 16 locators; contents compared with Ng–Rowell–Wen v2 (§§I–IX, Appendices A–G): independent.
- Research link: Layer 3 restates the lists of Ng–Rowell–Wen (2023, arXiv, modular data up to rank 12) and 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (J. Math. Phys. 2026, integral modular data up to rank 13); rests on the README and both texts.

## Not verifiable

- Whether §§IV–V of Ng–Rowell–Wen v2 (the non-integral search, pp. 14–39) use only conditions among II.1 and II.4: not read in full; R01 is established for the integral branch only.
- Appendix G for ranks 3–12 (pp. 209–827): only the header, the rank-two section and the first rank-three entry were read; the lists themselves were not checked.
- Where the source's level-7 exception at rank 12 arises: Appendices B–D show levels 5 and 14 only in the pages read.
- Ng–Rowell–Wen v2 is not recorded in the roadmap's source manifest; it was read from the arXiv file.

## Source issues

- **Misprint** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at equations (16)–(17), p. 10: the source says the character and the lifts send `s` to a multiple by `ζ₄^α`; it should be `ζ₄^(−α)`, as in its equation (39), since otherwise `(st)³ = s²` fails for odd α; affects a stated result.

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is cited as an arXiv preprint of 828 pages, most of it tables, and states its completeness in the abstract and §I.C, not as a numbered theorem.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
