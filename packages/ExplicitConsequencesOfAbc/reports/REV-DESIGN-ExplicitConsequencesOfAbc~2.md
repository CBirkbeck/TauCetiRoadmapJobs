<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37511#issuecomment-7817463304 -->
Review (claude) of 0ea4560

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory (abc, Szpiro, elliptic curves). The only source of every headline target and of the predicates S, N and P is AAC26, a GitHub repository of machine-written Lean, unrefereed (venue read from the repository's files and the manifest). No refereed source is cited; I searched the README and the manifest for one and found none.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 1 source (22 files of AAC26), none shared in wording (the source is Lean code, the README prose); largest share AAC26, 34 of 34 locators; contents compared with the file tree of AAC26: independent (its folder of minimal discriminants feeds Layers 4, 5, 6, 7, 8 and 10; no layer corresponds to a folder).

**Research link:** the headline targets are the statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026) made conditional on explicit abc predicates; they give the implication from abc to modified Szpiro, which Tau Ceti has qualitatively, with constants. Rests on the README and on AAC26.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target rests on one unrefereed, machine-written Lean repository, and no refereed source is cited. The design is accepted: all six remarks of the first review are repaired, the repaired passages and the fifteen sampled sections were recomputed and checked against the source files, and I found no false statement, no unowned prerequisite and no upward citation. There are two small corrections and one format note, none blocking.

## C01 — The locator of 4.2 names the file that defines the invariants, not the one that proves the identities

A reader who opens the file cited at 4.2 finds the definitions of the shifted valuations and of the minimum γ, but not `v(x) = 3α − m − o` and `v(x − 1) = 2β − m − o`. Those two identities are a lemma of P5/MD/JInvHxdef.lean (the lemma on the valuations of `j/1728` and `j/1728 − 1`; AAC26 JInvHxdef.lean line 145 of the extraction), the file already cited at 4.5 for the bounds drawn from them. Add P5/MD/JInvHxdef.lean to the locator of 4.2.

## C02 — "The constant 56 is ours" in 6.2 is true for h(j) and n(W) only

The route of 6.2 ends "The constant 56 is ours; the source states 72". The file cited there, P5/SA/KeyNumberField.lean, already obtains `(6 + 1/(m+1))·(φ + d_F) + 7C + 56` for `max(δ(W), h(j) − log 1728)` (AAC26 KeyNumberField.lean lines 19–22 and 53–57 of the extraction), and rounds to 72 only when it removes `log 1728 < 8` from the bound for `h(j)`. So for δ(W) the constant 56 is the source's; what is this roadmap's own is 56 for `h(j)` and for `n(W)`, which comes from the bound of 6.1 for `n(W)` with 8 (the source has 9 there, as 6.1 says). Say that instead. This is the same kind of attribution the first round corrected in Layer 7.

## N01 — "Published" for the statements of a repository

6.2 ("which is the published bound"), the heading of 6.4 ("Published constants and computability") and the locator of 6.2 use "published" for what the source's statement files state. A reader may take it for a refereed publication. "The bound of the source's statement file" would say the same without that reading.

## Repairs of the first round

- **F01 (the exponent 2 at additive reduction when 2 and 3 are units had two owners): repaired.** 9.1 now reads "For p ≥ 5, ord_p 1728 = 0 and the upper bound is the equality ord_p Δ = componentCount(s) + 1 of TameSzpiro §1.2, over R itself", with the three Tau Ceti lemmas that carry a stopping equation to that section's hypotheses; 9.2 reads "at a prime p ≥ 5 of additive reduction it is the equality f_p = 2 of TameSzpiro §1.2 at R = ℤ_(p)"; the scope bullet is restricted to "a general discrete valuation ring of residue characteristic 2 or 3" and ends "When 2 and 3 are units, v(1728) = 0 and the bound is the equality of TameSzpiro §1.2". The supplier contracts have a subsection for TameSzpiro. I read TameSzpiro §§1.1–1.2 at its open head: §1.2 states, for an integral equation minimal over a discrete valuation ring with perfect residue field in which 2 and 3 are units, not assumed complete, that the symbol holds exactly when `d = d_s`, and that the exponent at additive reduction is exactly two; §1.1 gives `d_s + 1 − m_s = 2` on the additive rows (II: 2 and 1 component; II*: 10 and 9).
- **C01 (the route of f ≤ m cited lemmas that assume a perfect residue field): repaired.** The route of 4.1(b) is now a direct argument ("For f ≤ m it suffices that m = 1 excludes additive reduction, which needs no perfect residue field"), and the needs line marks §4.4 and the algorithmic exponent "for (c) only". I redid the argument (table below).
- **C02 (two attributions in Layer 7): repaired.** 7.1: "The source states the lower bound for the area integral, and the equality of the area integral with the area abs(Im(ω₁·conj ω₂)) of a period pair … The statement for Tau Ceti's `WeierstrassCurve.periodLattice` is this roadmap's." 7.2: "The source states the same bound for its height built from the area integral". The same repair in 6.3, 7.3 and 8.3(b) agrees with the source (table below). One more instance of the pattern remains in 6.2 (C02 above).
- **C03 (three roadmaps named as owners exist nowhere): repaired.** "are outside this roadmap; they are planned under the name EffectiveAbcInequalities", and likewise for the other two; the consumers read "planned under the name".
- **N01 (the table of a second numbering): repaired, applied differently.** The table and its paragraph are gone; no "filed" remains in the README or the plan.
- **N02 (two library facts without names): repaired.** The Check of 10.3 names `Nat.card_divisors_le_two_mul_sqrt` (in `TauCeti/NumberTheory/Divisors.lean`, `#n.divisors ≤ 2 * n.sqrt`); the unused contract line is gone.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1, 1.3(b) | `3/2`; `1 + i`; `−1` in ℚ and ℚ(i) | `log 2 + log(3/2) = log 3`; `h_∞(1+i) = (1/2)·log 2`; `rad(−1) = log 2`, `(1/2)·log 2`; source: `log⁺‖y‖_v = max(0, −v(y))·log N(v)` | holds | none |
| 2.1 | constants against the source's statement files; `T₂(0)`, `T₃(0)`, `T₂(3)`; d = 0 | `K_n = T₃(12n+90)`, `K′_n = T₃(36n+180)`, `C₁`, `C₂`, `C₅`, `A₅ = T₂(2500·2^d·(n+2))` all equal to the source's; `2, 4, 256`; `M₂ = M₁² ≤ 2^M₁` at d = 0 | holds | none |
| 2.2(c), 2.3(c), (e) | `12 + (−3) = 9`; `x = −1/2`; d = 2, ε = 4 | `12 ≤ 3K·6^(1+ε)`; `(−1) + 3 = 2`, `h = log 2 ≤ C + (1+ε)·log 6`; `(1+ε)/d = 5/2` | holds; source has Q ⇒ Q± for all real ε, K | none |
| 4.1(b) new route | m = 1 with v(c₄) > 0 in residue characteristic ≥ 5, 3, 2 | ≥ 5: `v(c₆²) = 1`, odd; 3: `v(b₂²b₈) ≥ 2`, `v(27b₆²) ≥ 3`, `v(9b₂b₄b₆) ≥ 3`, `v(8b₄³) ∈ {0} ∪ [3, ∞)`; 2: `v(a₃) = 0` gives `v(Δ) = 0`, else terms `≥ 4, 6, 4, 5` | holds | none |
| 4.2 | 11a1 at 2, 3, 11 | `(3α, 2β, m+o) = (12, 6, 6), (0, 0, 3), (0, 0, 5)`; `v₂(x) = 6`, `v₁₁(x) = −5` | holds | C01 |
| 4.3 | `y² = x³ − x` at 2; `y² = x³ − 625x` at 5 | `t = 1 ≤ s = 1`; `t = 1 > s = 0`, not minimal | holds; source and `IsGlobalMinimal.dvd_six_of_pow_dvd` state the same | none |
| 4.4 | f = 2, 1, 0 redone; 11a1 at 2, 3, 11; `[1,−1,1,0,0]` at 2 | f = 2: failure forces `α ≥ 8s+4`, `β ≥ 12s+6`; f = 0: `γ > 24s − 6 ≥ 18s > 6s`; `7 ≤ 11`, `1 ≤ 4`, `1 ≤ 1`; `1 > 0` without `4s` | holds | none |
| 4.5, 5.3 | (i)–(iii) redone; 11a1 | `m + o = −v(x) + γ` when `γ ≠ m + o`; `x = −1906624/4348377`, `H = 15.285 + 4.159 ≥ n(W) = 18.620`; `h_fin(j) = 5·log 11` | holds | none |
| 4.6 | `y² = x³ + 5⁵` at 5; `y² = x³ + 1` at 2, 3; c₆ = 0 | `10 = 5·2`; `4, 3 ≤ 22`; `v(432) ≤ 12s`, `v(64) ≤ 12s`; `α = 0` would give `m = 0` | holds; source: a model with `v(Δ′) ≤ 10 + 12·v(6)` | none |
| 5.1, 5.2 | 11a1; `y² = x³ − x`; `y² = x³ + 5⁵` | `δ = 5·log 11`, `φ = log 11`; `19.607 ≤ 25.676`, equality at 31, 41, 61; `22.16 ≤ 55.51` | holds | none |
| 6.1 | both cases redone; 11a1, ε = 1/100 | `H·(1 − 5ε)/6 ≤ (1+ε)(φ + 7.514) + B′`; `(12·log 6 + log 1728)/6 = 4.826 ≤ 7.307`; `2.948 ≤ 10.50` | holds; source has 9 for `n(W)` | none |
| 6.2 (headline 1) | m = 0, 1; C = 0 | `6(1+ε)/(1−5ε) = 6 + 1/(m+1)`; `6/(1−5ε) = (36m+41)/(6m+6) ≤ 7`; `18.62 ≤ 72.79` | holds | C02 |
| 6.3, 6.4 | D_F = 0; Σ = {11}; `C₅(1, 40)`, `A₅(1, 40)` | `56 ≤ 56(1 + D_F)`; `18.62 ≤ 14·log 11 + 7A + 56`; `T₂₀₀(41)`, `T₂(210000)`; source: `7(A(d, 36m+40) + 12)` and `7(A(d, 40) + 12)` under `m_v = 0` off Σ | holds | none |
| 7.1 | `y² = x³ − x`; 11a1; the disc estimate | cubic `4u³ − (c₄/12)u − c₆/216` matches `g₂ = c₄/12`, `g₃ = c₆/216` of the supplier's 1.1; `≤ (4 + 1/12 + 1/216)R³`; `2π/5 ≥ 1`; `6.875 ≥ 0.144`; `1.8515 ≥ 0.0368` | holds | none |
| 7.2, 7.3 (headline 2) | 11a1; m = 0, 1 | `S/abs(Δ) = max(abs j, abs(j − 1728)) ≤ 1729·max(1, abs j)`; `−3.70 ≤ 26.08`; `(1+ε)/(2(1−5ε)) = 1/2 + 1/(m+1)`; `(3m+8)/(6m+6) ≤ 4/3`; `12 + 0.621 < 13`; source: `2C(d, 3m+7) + 15`, `2(A(d, 3m+7) + 12)` | holds | none |
| 8.1, 8.2 | `(496, 20008)`; `(3, 0)`; `(0, y)`; `(80, 704)` | `g·rad = 327490944`, `abs(x)abs(y)T = 1309963776 = 4·` that; `27 ≤ 9⁵`; `y² ≤ rad(y)¹⁰`; `450560 ∤ 225280`; both positive: failure forces `a ≥ 4`, `b ≥ 6` | holds | none |
| 8.3, 10.1 (headline 3) | `y² = x³ − x`; ε = 1/(n+6) | `u = 2`, `4096·27 = 110592`; `T(x, x³ − y²) ≤ 36·T(W)`; exponent `6 + 36/(n+1)`; `K_(n+5) = T₃(12n + 150)`; source: `6¹²·(K·(36T)^(1+ε))^(6/(1−5ε))` and `6¹²·36⁷·max(K(36m+40), 1)⁷` | holds | none |
| 9.1 | p ≥ 5: II, I₀*, II*; p = 2, 3: the source's table; `y² = x³ − 2x` | `2 = 1+1`, `6 = 5+1`, `10 = 9+1`; at 3: `5, 6, 7, n+9, 11, 12, 13`; at 2: `8, 9, 10, n+12, 14, 15, 16`, each `componentCount + 1 + ord_p 1728`; `3 ≤ 9 ≤ 9` | holds | none |
| 9.2 (headline 4) | 11a1; `y² = x³ − x`; `y² = x³ − 2x`; `y² = x³ + 5⁵` | `N = 11 = T`; `32 ∣ 6912`; `f₂ = 9 − 2 + 1 = 8`; `f₅ = 10 − 9 + 1 = 2` | holds; equals the source's statement | none |
| 10.2, 10.3, 10.4 | 11a1; II*; k = 1, 2, 12; `n = 720` | `5 ≤ 5`, `5 ≤ 6`; `1 ≤ 10`; `a + 1 ≤ 2k·2^(a/k)`; `30 ≤ 6869`; `24^4096·B`; §3.1c with `D = 2k`, `B = 2^k`, exponent `1/k` gives `(2k)^(2^k)·n^(1/k)` | holds | none |
| Scope bullet on residue characteristic 2, 3 | 2 and 3 units; ℤ₂ | `v(1728) = 0`, bound 2; `2 + 6 = 8` attained | consistent with 9.1 | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | EllipticCurves §4.1, §4.4 | yes, main | yes | §4.4 for (c) only |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations Layer 1 | yes, main | the area integral is not there; planned as the addition | units 1.1–1.6; the lattice is pinned by `g₂ = c₄/12`, `g₃ = c₆/216` |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2 | yes, main | yes | the lattice expression is the one quoted; equal to the Faltings height for every elliptic W |
| 7.2 | ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | |
| 8.3 | EllipticCurves Layer 4.5a, Layer 4.5b | yes, main | yes | |
| 9.1, 9.2 | EllipticCurves §4.4, Layer 8 | yes, main | yes | |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, at the head of its open pull request (a new roadmap by another author) | yes | hypotheses cover ℤ_p and ℤ_(p) for p ≥ 5 |
| 10.1 | EllipticCurvePeriodsAndModularParametrizations §2.6, §5.1 | yes, main | yes | the period lattice of a globally minimal equation; `h = −(1/2)·log covol` |
| 10.3 | AnalyticNumberTheoryPartI §3.1c | yes, main | yes | `τ(n) ≤ D^B·n^ε` |
| Conventions, 1.1 | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | invariance of the absolute height under field embeddings |

The planned addition (the covolume as an area integral) is stated nowhere in EllipticCurvePeriodsAndModularParametrizations, in Mathlib or in Tau Ceti. It belongs to that roadmap's Layer 1, whose last unit is 1.6, and is stated at that layer's generality (an elliptic equation over ℂ). The factor 2 is right for the supplier's normalisation: the square of `2y + a₁x + a₃` is the cubic.

Dependency check:

    candidate: ExplicitConsequencesOfAbc is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 129 edges, 0 problem(s)

TameSzpiro is not in the merge order, so the check does not count that edge. It is the pull request of a new roadmap by another author, whose only roadmap supplier is EllipticCurves, so the direction is sound; the pull request of this roadmap should name it as a dependency.

Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, EllipticCurves, EllipticCurvePeriodsAndModularParametrizations, ArakelovGeometryAndAbelianHeights; shared: the exponent 2 at additive reduction when 2 and 3 are units, owner TameSzpiro §1.2, cited here. Nothing else shared: TameSzpiro's bound by reduction class and its sixth-power radical divisibility are other statements than 8.2–8.3; TruncatedCountingAndTheAbcConjecture leaves abc over number fields and the passage to Szpiro unstated; no roadmap on main states a bound of the Faltings height by `δ + h_∞(j)`.

Source independence: 21 passages compared with 1 source (22 files of AAC26), none shared in wording (the source is Lean code, the README prose); largest share AAC26, 34 of 34 locators; contents compared with the file tree of AAC26: independent (its folder of minimal discriminants feeds Layers 4, 5, 6, 7, 8 and 10; no layer corresponds to a folder).

Research link: the headline targets are the statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026) made conditional on explicit abc predicates; they give the implication from abc to modified Szpiro, which Tau Ceti has qualitatively, with constants. Rests on the README and on AAC26.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory (abc, Szpiro, elliptic curves). The only source of every headline target and of the predicates S, N and P is AAC26, a GitHub repository of machine-written Lean, unrefereed (venue read from the repository's files and the manifest). No refereed source is cited; I searched the README and the manifest for one and found none.

## Verified sound

- All 34 sections read; every formula of Layers 1–2 and 4–10 recomputed, and the 15 sampled sections checked against the source files. 3.2 was not recomputed this round: the first round's row for it carries the computed values.
- 22 files of AAC26 read at the cited commit: the four statement files and, for each sampled section, the file that carries its statement. The statements of 2.1, 2.2, 2.3, 4.1, 4.3, 4.4, 4.5, 4.6, 5.1(c), 5.2(b), 6.1, 6.2, 6.3, 7.1, 7.2, 7.3, 8.2, 8.3, 9.1, 9.2, 10.1, 10.2, 10.3 and 10.4 agree with it in hypotheses and constants.
- All 125 backticked library names and file paths of the README exist at the pins. Opened: `WeierstrassCurve.IsTateTerminal.isMinimal_baseChange` (TateAlgorithm/Invariance.lean; a discrete valuation ring, no perfectness), `WeierstrassCurve.reductionSymbol_eq_of_isTateTerminal`, `WeierstrassCurve.forall_reductionSymbol_ne_I_iff`, `WeierstrassCurve.exists_isTateTerminal_reductionSymbol`, `WeierstrassCurve.algorithmicOggExponent` (Reduction/Curve.lean; all under a perfect residue field, as the contract line says), `WeierstrassCurve.IsTateTerminal.pow_componentCount_add_one_dvd_Δ`, `WeierstrassCurve.isTateTerminal_map_iff` (Terminal.lean), `TauCeti.ReductionSymbol.componentCount` (Symbol.lean: `max 1 n`, 1, 2, 3, `n + 5`, 7, 8, 9), `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd` (DiscriminantIdeal.lean; a Dedekind domain), `WeierstrassCurve.Affine.index_nonsingularReduction_le_componentCount` (Index/Bound.lean), `Nat.card_divisors_le_two_mul_sqrt` (Divisors.lean).
- The plan agrees with the README: 10 layers, 34 targets, 104 tests, one planned supplier addition; its prerequisites for 4.1, 9.1 and 9.2 carry the repaired citations.
- Downstream use: Szpiro over number fields under S, 5 clauses: field of degree d → Conventions; `δ(W)`, `φ(W)` → 5.1; `d_F` → Mathlib `NumberField.discr`; the hypothesis S(d, 1/(36m+41), C) → 2.3; bound → 6.2.
- Downstream use: the Faltings height bound, 4 clauses: `h_Fal(E/F)` → ArakelovGeometryAndAbelianHeights §3.1 and EllipticCurvePeriodsAndModularParametrizations §5.2; `n(W)` → 5.1; `12·h_Fal ≤ n(W) + log 1729` → 7.1 with the planned addition, 7.2; slope `1/2 + 1/(m+1)` → 7.3.
- Downstream use: modified Szpiro over ℚ with the conductor, 6 clauses: globally minimal W → Tau Ceti `WeierstrassCurve.IsGlobalMinimal`; `N(W)` → Tau Ceti `WeierstrassCurve.algorithmicConductor`, 9.2; Q(ε, K) → 2.2; size bound → 8.3(a), 10.1(a); Faltings height → 10.1(b) with the supplier's §§2.6, 5.1; Tamagawa product → 10.2–10.4.
- No LaTeX delimiters, no machine path, no gap token, no algorithm, no process words in the README. This stage has no Lean file, and this lane does not elaborate.

## Not verifiable

- The proofs of the one-field statement of 3.3 and of the upper bound of 9.1 at p = 2 and p = 3 exist only as machine-written Lean in AAC26. I read their statements, not their proofs. The bound of 9.1 agrees with the known sharp exponents 8 and 5 of the conductor at 2 and 3.
- The other files of AAC26 that the README cites were not opened this round: those of 3.1–3.3 and 6.4(b), the conductor-counting files of 9.2, and the auxiliary files cited beside the statement files at 1.3, 2.2, 7.1, 8.3 and 10.1.
- Ownership against the board's other packages: the list of packages under review names none besides this one.

## Source issues

- none

## For the human reviewers

- Scope: all headline targets and the predicates S, N, P come from AAC26 alone, a GitHub repository of machine-written Lean, unrefereed (`packages/ExplicitConsequencesOfAbc/sources.toml`, `version_note`); no refereed source is cited.
- Scope: AAC26's statement files assert the abc-type inequalities themselves, with tower constants, as theorems left without proof there; the README asserts none of them and is conditional throughout.
- Scope: the authors of AAC26 (Alpöge; Sutherland) do not match the git user of this checkout; the design has no pull request yet.
- Licence: 3.2 takes over the fifteen constants and two recursions of AAC26 `further/statements/BuchiProblem.lean` as formulas, under new names; the repository is Apache-2.0 by the manifest's note.
- Not tested: the proofs behind 3.3 and 9.1 (p = 2, 3) have no source other than AAC26; whether a target may rest on such a proof alone is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ea4560e1affb099fe4b942df175834f2bfa3da4", "job": "REV-DESIGN-ExplicitConsequencesOfAbc~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
