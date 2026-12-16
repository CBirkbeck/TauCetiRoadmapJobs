# FIX-DESIGN-DonaldsonThomasTheoryDictionary~14

Review settled: `REV-DESIGN-DonaldsonThomasTheoryDictionary~13` (one finding, one small correction,
one format note). Files changed: `packages/DonaldsonThomasTheoryDictionary/design/README.md` and
`packages/DonaldsonThomasTheoryDictionary/design/plan.json`. `sources.toml` needs no change: TV07,
BRI12 and BLM24 are already recorded with `cited_for` covering 4.4, 6.1 and 9.2.

## F01 (P2) — applied

6.1 "Comparison (cited)": "K(St/K) is K(Var/K)[[GL_d]⁻¹ : d ≥ 1]" → "… [[GL_d]⁻¹ : d ≥ 1] ⊗_ℤ ℚ
(BRI12 Lemma 3.9 and (5), p. 12, stated over ℂ with ℤ-coefficients, tensored with ℚ)". Check
"[R] is the class of …" → "the image of the class of …". New Check: 2 is a non-unit integrally
(E-polynomial). Plan synced.

Evidence. BRI12 Definition 3.6 (p. 11; BRI12 lines 430–435) is a free abelian group modulo
relations, and Lemma 3.9 (p. 12; lines 473–474) is the isomorphism over ℤ. The README's K(St/F)
(6.1, "Relative Grothendieck groups") is the same quotient of a ℚ-vector space. Tensor product is
right exact, so it equals BRI12's group ⊗ ℚ, and Lemma 3.9 ⊗ ℚ is the corrected statement. The
reviewer's E-polynomial argument checks out (table). "Image" is needed: the map K(Var/ℂ) → K(St/ℂ)
is not injective, because 𝕃 is a zero divisor in K(Var/ℂ) (Borisov).

Pattern: 0.1 (CF over ℚ) and 6.2–6.4 are already over ℚ. The operations of 6.2 (BRI12 §3.5) and
associativity (BRI12 Theorem 4.3) are compatible with ⊗ ℚ. 10.4's sentence "[X ×_(Y_i) Z]/[GL(N_i)]
is the class of the quotient stack … in K(St/K) (6.1, Comparison)" uses only `[X]/[G] ↦ [X/G]`,
which the tensored isomorphism keeps. No other place identifies a ℚ-group with an integral ring.

## Small correction and format note (applied, not disputed)

- C01 (4.4, TV07 locator): opening list "TV07 Definition 3.28, p. 60, Corollary 0.5, p. 7" →
  "TV07 Definition 3.28 and Corollary 3.29, p. 60, = Corollary 0.4, p. 7"; bullet "The stack":
  "(TV07 Corollary 0.5, cited)" → "(TV07 Corollary 0.4, cited)". Plan: 4.4 statement, locator,
  `stack`. Checked: Corollary 0.4 (TV07 lines 266–267, printed p. 7) is about `RPerf(X)`, "locally
  geometric and locally of finite presentation". Corollary 0.5 (lines 270–273) is about truncations.
  Corollary 3.29 is at lines 2223–2225, on printed p. 60 (page marker 60, folio at line 2234). The
  4.1 opening list keeps "Corollary 0.5, p. 7" (the review allows it to stay; it locates the
  truncation consequence of Theorem 0.2 cited there).
- N01 (9.2, sign of `t_j`): "Translation" now defines `t_j` by `⟨c₁(L)^j, t_j⟩ = 1`, for L the
  weight-one bundle of the weight isomorphisms (BLM24 Theorem 4.3 (2), p. 44, for j = 1). It is
  `[ℂP^j]` when `B𝔾_m^top ≃ ℂP^∞` sends L to `O(1)`. New Check "The sign of t_j": the point class of
  `H₀(BGL₁)` for `vect_ℂ` has `⟨c₁(𝒰), Du⟩ = 1`. With `O(−1)` it is −1 and D becomes −D. Plan:
  `translation`, 9.2 statement, new test `sign_of_t_j`. Checked against JOY21 (2.2)–(2.3), pp. 29–30
  (JOY21 lines 1266–1274): `z` is normalised by `∫_(ℂP^n) zⁿ = 1` and `t_n = [ℂP^n]`, with no word on
  which line bundle is `O(1)`. JOY21 (4.5) (lines 3105–3111) has L of weight one. BLM24 Theorem 4.3 (2)
  (BLM24 lines 2086–2095) takes `t` dual to `c₁(Q)`. That is the same convention, since
  `(ρ × id)^*𝒢 ≅ 𝒬 ⊠ 𝒢` (BLM24 Definition 4.1 (1)) gives Q weight one.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1 comparison, integral form | 2 in `K(Var/ℂ)[[GL_d]⁻¹]` | `E(𝕃) = uv`; `E[GL₂] = q(q − 1)²(q + 1)`, `q = uv`; mod 2 `q(q + 1)³ ≠ 0` in `𝔽₂[u, v]` | target mod 2 nonzero, 2 not a unit; false for a ℚ-algebra | replaced by `⊗_ℤ ℚ` |
| 6.1 comparison `⊗_ℤ ℚ` | right exactness | (free ℤ-module / relations) ⊗ ℚ = free ℚ-space / same relations: README cutting + bijection + Zariski relations = BRI12 (a)–(c) | iso ⊗ ℚ is iso | applied |
| 6.1 `[X] = [G]·[X/G]` | `X = pt`, `G = 𝔾_m`; `X = G`, free action | `1 = (𝕃 − 1)[B𝔾_m]`, so `[B𝔾_m] = 1/(𝕃 − 1)` (Check 2); `[G] = [G]·[pt]` | consistent | none |
| 6.1 Check "image of the class" | Borisov's relation in `K(Var/ℂ)` | `𝕃` a zero divisor, killed by localising at `𝕃` and `𝕃ⁱ − 1` | map not injective; "image" needed | applied |
| 6.1 new Check | `½[BGL₂]`; `½(1 − 𝕃)[BGL₂]` (6.3) | `1/(2𝕃(𝕃 − 1)²(𝕃 + 1))`; `−1/(2𝕃(𝕃 − 1)(𝕃 + 1))` | both in tensored ring | none |
| 6.3 Checks, 10.4 quotient sentence | `ε̄^(2) = ½(1 − 𝕃)δ₂`; `[X]/[G]` | in `K(St/𝔐)`, a ℚ-space; `[X]/[G] ↦ [X/G]` unchanged by ⊗ ℚ | consistent | none |
| 4.4 locator | TV07 Cor. 0.4 vs 0.5 vs 3.29 | 0.4: derived, loc. geometric + loc. fin. pres.; 0.5: truncation, loc. geometric only; 3.29: derived, loc. finite type, p. 60 | 0.4 (= 3.29) supports the bullet | applied |
| 9.2 `t_j` | L ↦ `O(1)`; L ↦ `O(−1)` | `⟨h^j, [ℂP^j]⟩ = 1`; `⟨(−h)^j, [ℂP^j]⟩ = (−1)^j` | `[ℂP^j]` is not pinned; the c₁-pairing is | applied |
| 9.2 `t_j` vs `e^(zD)` | Pontryagin product on `H_*(B𝔾_m)` | `c₁(L)` primitive (`Ω^*L = L ⊠ L`), so `t₁^(*j) = j!·t_j` and `Ψ_*(t_j ⊠ u) = D^j u/j!` | agrees with BLM24 `e^(zT)` | none |
| 9.2 new Check | `vect_ℂ`, point of `BGL₁` | Ψ on `B𝔾_m × {[ℂ]}`: isotropy `λ ↦ λ·1`, identity; `Du = t₁`, `⟨c₁(𝒰), t₁⟩ = 1`; other identification −1 | sign separated | added |
| 9.2 other Checks | `Y(1, z) = id`, `D1 = 0`, dual-of-Ext Check | use `t_j ↦ 0` for j ≥ 1 or only `t₀`, and `(−1)⁰ = 1` | unaffected | none |

## Suggested.lean

There is no Lean file at the design stage, so nothing was elaborated and no `#check` comparison
applies.

## Checks run

Dependency check (on the repaired README):

    candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 154 edges, 0 problem(s)

There is no UPWARD or CYCLE line. The review counted 155 edges. I gated a scratch copy of the
pre-repair README against the same content checkout and got 154 too, so the change comes from the
content repository between runs, not from this repair (the repair touches no citation).

Citation resolver on the repaired README: no cross-roadmap citation and no Lean name found nowhere.
The plan validates (no problems: 12 layers, 39 targets, 186 tests, 5 supplier gaps planned as
additions). The README and plan agree for 4.4, 6.1 and 9.2 (statement, API bullets and tests
regenerated from the README).

## Notes for the maintainer

- No new targets, names or supplier citations. No name another roadmap cites has changed.
- Ownership: no new construction is stated here, so no new ownership question arises. The
  resolver ran against main and the open heads.
- The review's "Source issues" entry on JOY21 (2.2)–(2.3) is the gap N01 records. 9.2 now settles it
  by BLM24's convention.
