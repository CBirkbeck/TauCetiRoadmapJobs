# FIX-PKG-ArithmeticTensorProductFormula~7

Repair of the review REV-PKG-ArithmeticTensorProductFormula~6 of the package `packages/ArithmeticTensorProductFormula`. The review has two findings (F01, F02), no small corrections and no format notes. Nothing changes because of its scope warning or its section for the human reviewers, since neither raises a finding.

## F01 (P2) — applied

Verified. The supplier addition `additions/archimedean-local-prices.md` (ArithmeticTensorPrices §8.6) allows every field K and every absolute value. For the covector x ↦ Σ_i x_ii on K^(q×q), the triangle inequality and Cauchy–Schwarz give |Σ_i x_ii| ≤ Σ_i |x_ii| ≤ √q·‖x‖₂, so the operator norm is at most √q. Equality is not general:
- Over 𝔽₂ with the trivial absolute value and q = 2, every value has absolute value ≤ 1 and every x ≠ 0 has ‖x‖₂ ≥ 1. The unit matrix at (0, 0) gives ratio 1, so the norm is 1, not √2 ≈ 1.414214. Enumerating all 16 inputs gives the ratios 0, 1/√3, 1/√2 and 1.
- For any nonarchimedean |·| and q ≥ 1, |Σ x_ii| ≤ max |x_ii| ≤ ‖x‖₂, so the norm is 1.
- An archimedean but non-usual absolute value fails too: take ℝ with |·|^(1/2) at q = 2. Then |x₀₀ + x₁₁|^(1/2) ≤ (|x₀₀| + |x₁₁|)^(1/2) ≤ ‖x‖₂, so the norm is 1.

The bound "at most √q" is what the route needs. With the other legs at a carried along, Σ_k |Σ_i x_iik|² ≤ q·‖x‖₂², so it holds for the local matrix too. The route then still bounds the move by (W({a, b}) + λ/2)·log₂ q + λ·log₂ √q = (W({a, b}) + λ)·log₂ q.

Change (addition 8.6, explanatory paragraph after the laws):
- Old: "has operator norm √q for the Euclidean norms".
- New: "has operator norm at most √q for the Euclidean norms, by the triangle inequality and the Cauchy–Schwarz inequality (the identity matrix attains √q over ℝ or ℂ with the usual absolute value; for q ≥ 1 and a nonarchimedean |·| the norm is 1)".

Added a Check to the addition, as the review suggests: *The contraction norm depends on |·|.* At q = 2 the norm is √2 over ℝ (the identity matrix has value 2 and norm √2) and 1 over 𝔽₂ with the trivial absolute value (where the identity matrix has ratio 0).

The six laws, the needs line and the other Checks of the addition are unchanged.

Pattern search: I searched the README, `Suggested.lean` and every file under `additions/` for "√q", "operator norm", "covector" and "equates". The other operator-norm statements are listed below; each is true for every absolute value it is used with.
- Permutation matrices have norm 1 (§2.1 Checks, §2.2, §2.5).
- The unitary (1/√2)·[[1, 1], [1, −1]] has norm 1, but only over ℂ or ℝ with the usual absolute value (§2.1 Checks, addition Check 2).
- An O-restriction has norm ≤ 1 under the ultrametric inequality (§2.4).
- The usual absolute value on ℚ gives max-norm 2 (§2.4 Checks).
- ‖I‖_C = √|R| (§7.3 Checks) is the entry norm of a tensor, not an operator norm, and it holds for every absolute value because |1| = 1.

No other change.

## F02 (P2) — applied

Verified. The filed §7(a) reads "For g full, … ; and P ↦ v_P(r, g) is bounded over all prices at C". The scope "For g full" runs to the end of that sentence. The formal source has the same hypothesis: OAI26lib HeckeWeil/T/VolAPI.lean, `vol_bound`, takes `hg : g.Full` (the worker's extraction of VolAPI.lean, line 134, which is file line 130 at commit 25d68c0). The route of 7.1 also uses a matrix supplied by full row rank (4.5(j)). The package had split the clause into its own bullet without the hypothesis, which strengthens the filed statement with no support.

The reviewer's zero two-row matrix does not refute the unconditional claim. It shows only that the route cannot apply. That generator has hub price −∞ at every price, real value 0, so the residual −(J + c_C)·ln 2 does not depend on P. v_P then takes one junk value of `Filter.limUnder` for all P, which is bounded. So I added no Check claiming the hypothesis is necessary.

Change (§7.1(a), second bullet):
- Old: "P ↦ v_P(r, g) is bounded over all prices at C."
- New: "For g full, P ↦ v_P(r, g) is bounded over all prices at C."

The Locators of 7.1 now also name vol_bound, the declaration that carries the clause.

Pattern search: I checked every clause of Layer 7 against filed §7 for the fullness hypothesis. Each already carries it where the filed text has it:
- (a), first bullet;
- (b), the determinant clause;
- (c), for g and h;
- (d), (e), (f), (g), (h) (first part), (j) and (l);
- (k), for every g_i.

(i) and the empty-row, singleton and wire bullets of (a) take no fullness in the filed text, and they take none in the source either (`vol_empty`, `vol_subsingleton` and `vol_wire` in VolAPI.lean have no `Full` argument). The other boundedness statement, §4.1(i), matches filed §4(i) under the layer's full-tariff convention. `Suggested.lean` states no volume bound. No other change.

## Checks

**Elaboration.** `lake env lean packages/ArithmeticTensorProductFormula/Suggested.lean`, run from the content checkout, exited 0. Its only output is nine warnings ``declaration uses `sorry` ``, at lines 91, 101, 392, 405, 533, 542, 555, 569 and 608 (the nine headline theorems). No Tau Ceti module needed building.

**Signatures.** `Suggested.lean` and the `.lean` files of the additions are unchanged in this round, so the worker's signatures file still describes them, and I did not re-run `#check`. The three declarations it flags as having lost a binder are `pad`, `groupAlong` and `toBits`. Each lacks only a `Field K` that its body does not use (rearranging coordinates, and dividing a price by ln 2).

**Dependency check:**

```text
depcheck: 68 roadmaps, 249 edges, 0 problem(s)
```

**Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures listed by the brief:** none.

**Ownership.** This round adds no construction, target, supplier citation or section id, so no new ownership search was needed. The new Check sits inside an existing addition unit and cites nothing.

**Sources.** I read OAI26lib HeckeWeil/T/VolAPI.lean at commit 25d68c0 through the sources service, without the manifest, under the existing key OAI26lib. `sources.toml` is unchanged, and no text is missing.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.6: contraction x ↦ Σ_i x_ii has norm ≤ √q | ℝ usual, q = 2 | identity: 2/√2 = 1.414214 = √2; bound √2 | equality, bound holds | "at most" |
| same | 𝔽₂ trivial, q = 2 | e₀₀: 1/1 = 1; e₀₀ + e₀₁: 1/√2 = 0.707107; three entries including one diagonal: 1/√3 = 0.577350; identity: 0/√2 = 0; sup = 1 < 1.414214 | old equality false; bound holds | "at most" |
| same | ℚ with |·|₂, q = 2 | identity: |2|₂/√2 = 0.5/1.414214 = 0.353553; e₀₀: 1; sup ≤ max|x_ii| ≤ ‖x‖₂ gives 1 | norm 1, as the new parenthesis says | none further |
| same | ℝ with |·|^(1/2), q = 2 (archimedean, not usual) | identity: 2^(1/2)/(1 + 1)^(1/2) = 1; |x₀₀ + x₁₁|^(1/2) ≤ (|x₀₀| + |x₁₁|)^(1/2) ≤ ‖x‖₂ | norm 1 < √2: equality claimed only for the usual absolute value | wording restricted to ℝ, ℂ usual |
| same | q = 0 | K^0 = 0, norm 0 = √0 | bound holds | none |
| same, with other legs at a (k < m) | ℝ usual, q = m = 2, x = Σ_i e_ii ⊗ e_0 | y = (2, 0), ‖y‖ = 2, ‖x‖₂ = √2, ratio √2; in general Σ_k|Σ_i x_iik|² ≤ q·Σ_k Σ_i |x_iik|² | bound √q holds for the local matrix | none |
| 8.6: E_ab(q) has value (W + λ/2)·log₂ q | ℓ² size, W = 0, λ = 1, q = 2 | E_ab(2) has entries (1, 0, 0, 1), ‖·‖₂ = √2, value log₂ √2 = 0.5 = (0 + 1/2)·log₂ 2 | agrees | none |
| 8.6: route bound (W + λ)·log₂ q | W = 1, λ = 1, q = 2 | usual ℝ: 1.5 + log₂ √2 = 2.0 = (1 + 1)·1; 𝔽₂ trivial: 1.5 + log₂ 1 = 1.5 ≤ 2.0 | bound holds in both cases | none |
| new Check (contraction norm by |·|) | ℝ usual and 𝔽₂ trivial, q = 2 | √2 = 1.414214 and 1, as in the rows above | true; it separates the two absolute values | added |
| 7.1(a) boundedness, g full | I₂ (two rows, rank 2) | full; covered by `vol_bound` (hg : g.Full) | statement as filed and as in the source | "For g full," |
| same, not full | zero matrix with two rows, cold tariff (c_C = 0) | hub price −∞ at every P, real value 0; residual −J·ln 2 = −0.693147 (J = 1), −1.386294 (J = 2) → −∞; no limit; v_P is one junk value for all P | outside the restored hypothesis; it does not refute the unconditional form, so no Check claims necessity | none |
| same, R empty | generator with no rows | full (5.1); v = 0 by the convention of 5.3 | bounded; consistent with the third bullet | none |

## Beyond the filed text

- One Check in the archimedean-local-prices addition (ArithmeticTensorPrices §8.6): the contraction covector at q = 2 has norm √2 over ℝ and 1 over 𝔽₂ with the trivial absolute value.
- The locator vol_bound in §7.1, naming the source declaration of a filed clause.

## Notes for the maintainer

- No Lean declaration, section id, `*Needs:*` line or `additions.json` record changed. No name that another roadmap cites changed.
- The addition unit for ArithmeticTensorPrices §8.6 changed only in its explanatory paragraph and by one added Check. Its id, title, laws and needs line are unchanged.
- The review's scope warning, and its note for the human reviewers on the generality of the invariant-measure and hinge additions, are left for humans.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| §7 ((a): the limit and its normalisations) | §7.1(a) | same. "For g full" is restored to the boundedness clause as filed (F02). The other bullets of (a) are unchanged |
| §2 (the archimedean dictionary and its local prices) | §2.5; addition ArithmeticTensorPrices §8.6 | same. The six laws and the dictionary are unchanged. Only an explanatory remark of the addition, which the filed text does not contain, now says "at most √q", and a Check is added (F01) |

No other filed section was touched.
