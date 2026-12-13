# Review of TameSzpiro (pull request #5539 at c879b4b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every row of the local table, the gcd orders, the local radical inequality, the absorption exponents and every Check were recomputed and hold, the local table agrees with Griffin–Ono–Tsai §2.1 read at its locator, and both findings of the previous review are repaired (the three headline theorems are now stated in `Suggested.lean`, and §1.2 is stated over a general discrete valuation ring). There are two small corrections and one format note, none blocking. The main source [H] could not be read from a place the project accepts, so its locators, wording and arrangement were not compared; that, and the standing of [H] and [O], are left to the human reviewers.

## C01 — The route of §1.2 re-derives at Steps 1 and 2 what the pinned library already proves, and the supplier list does not name it

The sentence "Derive the exact order of `Δ` and the condition on `c₄` at each step" (§1.2) sends an implementer to prove again two facts that are at the pin, with no hypothesis on 2 and 3: `WeierstrassCurve.IsTateTerminal.addVal_Δ_eq` (at a symbol `Iₙ` the discriminant has valuation `n`) and `WeierstrassCurve.IsTateTerminal.dvd_c₄` (at every symbol outside the `Iₙ` family the uniformiser divides `c₄`), both in `TauCeti.AlgebraicGeometry.EllipticCurve.TateAlgorithm.Terminal`. The paragraph "From Tau Ceti" names that module only for `IsTateTerminal` itself.

Add the two declarations to that paragraph and say in §1.2 that the rows `I₀`, `Iₙ` and the bound `x ≥ 1` on the additive rows are these; what remains to derive is `d = d_s` on the additive rows and the thresholds two and three.

## C02 — "Identify the algorithmic Ogg exponent with the value in §1.1" does not say which value

§1.1 has no column for the exponent; the only candidate is the sentence that `d_s + 1` minus the component count is 0, 1 or 2. The pinned library already gives 0 at good, 1 at multiplicative and at least 2 at additive reduction (`WeierstrassCurve.algorithmicOggExponent_eq_zero_iff`, `algorithmicOggExponent_eq_one_iff`, `two_le_algorithmicOggExponent_iff`), so the content of this target is the equality at the additive rows.

Replace the sentence in §1.2 by the statement meant: when 2 and 3 are units, the algorithmic Ogg exponent of a curve with additive reduction is exactly 2 (from `d = d_s` and `d_s + 1 − m_s = 2`: 3−1, 4−2, 5−3, 7−5, n+7−(n+5), 9−7, 10−8, 11−9).

## N01 — The module docstring of `Suggested.lean` does not say what the file states

It says the signatures "cover selected milestones". One clause saying that the three headline theorems (§1.2, §2.2, §3.1) are all stated, and that none is left unstatable at the pins, would tell a reader the file is complete as an acceptance test.

## Earlier findings

- R01 (headline theorems absent from `Suggested.lean`): repaired. The file now states `reductionSymbol_eq_iff_tameValuationTest`, `min_addVal_eq_tameGcdOrder`, `symbolAt_eq_iff_tameInvariantTest`, `factorization_invariantGcd`, `primitive_radical_pow_six_dvd` and `tame_height_bound`, each with `sorry`, and it elaborates.
- R02 (§1.2 stated only over `ℤ`): repaired. §1.2 opens "Let `W` be an integral equation minimal over `R` with elliptic generic fibre", with `R` the discrete valuation ring of the Conventions, and the integer case is its specialization.
- C01 (row `IV` missing from the gcd argument): repaired. "The rows `IV` and `I₀*` require `x ≥ 2`, and `II*` requires `x ≥ 4`."
- C02 (proved declarations ask nothing): repaired. The six `example`s are gone, the two table identities stand under a comment marking them as sanity checks, and the local inequality is used by name in §2.2.
- C03 (no locators): repaired. §§1.1, 2.1, 2.2 and 3.1 carry locators into [H], §1.2 into [S], [DD], [GOT].
- N01 (LaTeX), N02 (namespace, docstrings, names in the README), N03 (Lean core, EllipticCurves layers): repaired.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 table against [GOT §2.1, Cases 1–10], `x = α₄`, `y = α₆` | all ten cases, `c₄ = −48a₄`, `c₆ = −864a₆` | II `y=1`; III `x=1`; IV `y=2,x≥2`; I₀* `x≥2,y≥3,d=6`; Iₙ* `(2,3)`; IV* `y=4`; III* `x=3`; II* `y=5,x≥4` | agrees after eliminating `y` | none |
| §1.1 tests exhaustive on minimal inputs (`x<4` or `y<6`) | `d = 1, 5, 7, 11, 12`; `x = 0,1,2,≥3` | `d=5,x≥1`: `min(3x,2y)=5` impossible; `d=7,x≥3`: forces `x≥4,y≥6`; `d=11`: `I₁₁`, `I₅*` only; `d≥12,x≥3`: `d ≤ 10` | holds | none |
| §1.1 tests disjoint | `d = 6, 8, 9, 10` | `d=6`: `x=0` `I₆`, `x≥1` `I₀*`; `d=8`: `I₈`, `x=2` `I₂*`, `x≥3` `IV*`; `d=10,x=3`: `min(9,2y) ≤ 9` | holds | none |
| §1.1 `g_s ≤ d_s`, `g_s + t_s`, `d_s + 1 − m_s` | ten rows, pin `componentCount (I n) = max 1 n` | sums 0; 6,6,6,6,6; 12,12,12,12; strict only `0<n`, `6<n+6`; exponents 0; 1; 2 eight times | holds | C02 |
| §1.1 Check | `p=5, d=8, |c₄| = 1, 25, 0` | `x = 0, 2, ∞`: `I₈`; `5∣25, 125∤25` `I₂*`; `125∣0` `IV*` | holds | none |
| §1.2 `min(3x,2y) = g_s` | ten rows; `c₄=0`, `c₆=0` in `ℕ∞` | 0; 0; min(≥3,2); min(3,≥4); min(≥6,4); 6; (6,6); min(≥9,8); min(9,≥10); min(≥12,10); `3·⊤ = ⊤` | holds | none |
| §1.2 `min(3x,2y) = min(3x,d)` and parity | `3x<2y`, `2y<3x`, `3x=2y`; `x=1` at `d=4,6`; `x=3` at `d=10` | `d=3x`; `d=2y`; `d≥3x`; `2y=3` and `2y=9` impossible | holds | none |
| §1.2 Check | `Y²=X³+5²`, `Y²=X³+5⁴`, `Y²=X³+25X` | `Δ=−2⁴3³5⁴`, `G=c₆²`, `v₅=4`; `v₅=8`; `c₄=−48·25`, `Δ=−2⁶5⁶`, `v₅(G)=6` | holds | none |
| Lean `reductionSymbol_eq_iff_tameValuationTest` against §1.2 | `.I 0`, `.I (n+1)`, `.IStar 0`, `.IStar (n+1)` | `d=0 ∧ True`; `d=n+1 ∧ ¬1≤x`; `d=6 ∧ 1≤x`; `d=n+7 ∧ 1≤x ∧ ¬3≤x`; binders: DVR, perfect residue field, `IsMinimal`, units 2, 3 | same statement | none |
| §2.1 `v₂(G) ≤ 21`, `v₃(G) ≤ 16` | `u=4`, `u=9` in `IsGlobalMinimal.dvd_six_of_pow_dvd` | `4⁴∣27c₄ ⇔ 2⁸∣c₄`, `4⁶∣54c₆ ⇔ 2¹¹∣c₆`: max(21,20); `3⁵∣c₄`, `3⁹∣c₆`: max(12,16) | holds | none |
| §2.1 Check | `Y²=X³+25X` | `v₂(Δ)=6<12`, reduced form; `U=5⁶`; `t(I₀*)=0`, `P=1` | holds | none |
| §2.2 triple | signs; `gcd` | `c₆² + 1728Δ = c₄³`; `gcd(B,D) = gcd(A,B) = G`; `g<e ⇒ a=b=g` | holds | none |
| §2.2 `6r+5g ≤ 2a+3b+t_s` | extremal `(a,b)` per row; good prime | I₀ (3,0) 6≤6; Iₙ 6≤6; II 16≤16; III 21≤21; IV 26≤26; I₀* 30≤30; Iₙ* 36≤36; IV* 46≤46; III* 51≤51; II* 56≤56 | holds, tight; proved in the file | none |
| §2.2 divisibility and Check | exponent at `p≥5`, at 2, 3; `(6,6,6)`, `(6,6,8)` | `6r ≤ 2(a−g)+3(b−g)+t_s`; `6r ≤ 6+2(a−g)+3(b−g)`; 30≤30; 36≤36; undivided radical 36≤30 false | holds | none |
| §3.1 absorption | general `ε`; `ε=6` | `1−5η = 36/(36+5ε)`; `(1+η)/(1−5η) = 1+ε/6`; `6(1+η)/(1−5η) = 6+ε`; `6²¹·6^(6+ε)`; `η=1/11`, `P²`, 6 and 18 | holds | none |
| §3.1 case `AB=0` and the abc input | `c₄=0`; `c₆=0`; pin `∃ C : ℝ` with no sign | `G=B=D=H`; `G=A=D=H`; `H ≤ 6²¹U`; constant raised to `max C 1` | holds | none |
| Summary and Lean `tame_height_bound` | `I₀*`, `Iₙ*`, `I₊`, `II` | `6`; `12+ε`; `6+ε`; `6+2ε/3`; `C` chosen before `E`, `W₀` | agree with §3.1 | none |
| Scope: two-term height | signed identity | `D ≤ A+B ≤ 2max(A,B)`, so `H/2 ≤ max(A,B) ≤ H`; pin's conjecture uses `max(|c₄|³, c₆²)` | holds | none |
| Scope: semistable common factor | good reduction at 2, 3 with `c₄` divisible | `v₂(1728Δ)=6`, `v₃=3` force `min(3x,2y) ≤ 6`, `≤ 3` | consistent with the sentence on [SA] | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary | EllipticCurves | yes, on main | yes: minimal models, Tate's algorithm, the rational abc statement | no section number in the overview, by design |
| Scope and ownership | EllipticCurves Layer 4 | yes | yes: reduction, Tate's algorithm, the algorithmic conductor | none |
| Scope and ownership | EllipticCurves Layer 4.5a | yes | yes: minimal equations and discriminant over a Dedekind domain | none |
| Scope and ownership | EllipticCurves Layer 8 | yes | yes: Szpiro, modified Szpiro and abc statements, abc ⟹ modified Szpiro | none |

- Downstream use: the height estimate of the Summary, 7 clauses: `E/ℚ` elliptic → Mathlib `WeierstrassCurve ℚ`, `IsElliptic`; minimal integral equation → Tau Ceti `reducedMinimalModel` with `W₀.baseChange ℚ`; `H` → Mathlib `c₄`, `c₆`, `Δ`; symbol at `p` → `symbolAt`; class products → `tameProduct`, §2.1; exponents → `tameGcdOrder`, `tameRadicalWeight`; abc → `TauCeti.AbcConjecture`. Stated as `tame_height_bound`.
- Downstream use: the local classification of §1.2, 5 clauses: discrete valuation ring with perfect residue field → Mathlib classes; 2, 3 units → `IsUnit` hypotheses; minimal equation → Mathlib `WeierstrassCurve.IsMinimal`; symbol → Tau Ceti `reductionSymbol`; test → `tameValuationTest`. Stated as `reductionSymbol_eq_iff_tameValuationTest`.
- Source locators checked against the text: 3 ([GOT, §2.1, Cases 1–10], GOT lines 185–312; [DD, Theorem 1], DD lines 20–28; [DD, Proposition 2], DD lines 30–37, with proofs in §§1–2 at DD lines 82 and 124). Not readable: 11 locators into [H], and [S], [T], [O].
- Library declarations opened at the pin: 24, all present with the statements used (Tau Ceti `ReductionSymbol`, `componentCount`, `algorithmicOggExponent` in `TateAlgorithm/Reduction/Symbol.lean`; `reductionSymbol`, `reductionSymbol_eq_iff`, `exists_isTateTerminal_reductionSymbol`, `reductionSymbol_smul`, `natCast_algorithmicOggExponent` in `Reduction/Curve.lean`; `IsTateTerminal`, `IsTateTerminal.addVal_Δ_eq`, `IsTateTerminal.dvd_c₄` in `Terminal.lean`; `reducedMinimalModel`, `isReducedMinimal_reducedMinimalModel`; `IsGlobalMinimal.isMinimal`, `IsGlobalMinimal.isIntegral`, `IsGlobalMinimal.dvd_six_of_pow_dvd`; `Nat.factorization_radical_apply`; `AbcConjecture`, `abcConjecture_iff`, `AlgorithmicModifiedSzpiroConjecture`; Lean core `Int.gcd_ediv_gcd_ediv_gcd`; Mathlib `addVal_le_iff_dvd`, `HeightOneSpectrum.ofPrime`, `Ideal.prime_span_singleton_iff`, `Nat.prime_iff_prime_int`).
- Duplication by object: the pin has `v(Δ) = n` at `Iₙ`, `ϖ ∣ c₄` at additive symbols and lower bounds for `v(Δ)` at Steps 6 and 8–10, but no reading of the symbol from `v(c₄)` and `v(Δ)`, no class products and no weighted bound; EllipticCurves on main and at its open revisions mentions `v(c₄)` only in examples.
- Cross-roadmap citations resolved: 4. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the 18 elaborated signatures were compared with the README and none lost a binder. One-tactic probe (`rfl`, `simp`, `omega`, `decide`, `infer_instance`, `exact?`) closed none of the six sorried theorems. The automatic checks all passed.
- Overlap check: read RadicalPairs, ConsecutiveCubeLayers, ProductsOfSubspaces, EllipticCurves; `TauCeti.AbcConjecture` is used here and by RadicalPairs and owned by neither (Tau Ceti, recorded by EllipticCurves Layer 8); the implication from abc to modified Szpiro is owned by EllipticCurves Layer 8 and cited here, not restated; nothing else shared.
- Source independence: 6 passages compared with 2 sources ([GOT] §2.1 and Lemma 2.1, [DD] Theorem 1 and Proposition 2), none shared; largest share [H], 11 of 22 locators; contents not compared with [H], whose text and table of contents could not be read.
- Research link: the headline refines, by reduction type at primes at least 5, Oesterlé's implication from abc to the modified Szpiro conjecture (Oesterlé 1988, as cited in the pinned `Szpiro` module), using the tame classification as in Griffin–Ono–Tsai (2021, §2.1, read) and following Henriksson's 2026 preprint (README only).

## Not verifiable

- [H] Theorem 1, the tables of §§1–2 and (2)–(4): the DOI is not in Crossref and the Zenodo record is on a host the sources service does not classify; the record's address names no author, so it was refused as an author's page.
- [O] Theorem A: a PDF in a GitHub repository, host not classified.
- [T] pp. 33–52 and [S] Chapter IV §9: Springer, paywalled. The step numbers of §1.1 agree with the order [GOT] says it takes from [S, IV §9] and with the pinned `Terminal` module's description.
- [AA], [CH], [SA]: code repositories and an archive, not opened; the Scope paragraph's sentences about them were not checked against them (the mathematical content of the sentence on [SA] was recomputed and holds).

## Source issues

- none

## For the human reviewers

- Scope: the main source [H] (11 of 22 locators) is a single-author Zenodo preprint dated 12 December 2026, by the pull request's author, crediting an AI system for the main contributions to its proof; no refereed source states the headlines of §§2.2–3.1.
- Scope: [O] is an unrefereed preprint in a GitHub repository titled *The abc conjecture*; the README uses it only for an explicit constant, calls its bound "proposed", and takes abc as a hypothesis.
- Licence: the README says the author's own formalisation `ad-he-nx/szpiro-lean` (stated there as CC BY 4.0) uses the same arithmetic tests; `Suggested.lean` was not compared with it, and the licence's fit with the project's is not settled here.
- Not tested: neither the text nor the table of contents of [H] could be read, so wording and arrangement were not compared with the source cited most.
