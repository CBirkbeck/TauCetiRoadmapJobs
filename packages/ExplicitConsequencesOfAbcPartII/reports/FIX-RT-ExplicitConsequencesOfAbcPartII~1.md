# FIX-RT-ExplicitConsequencesOfAbcPartII~1

Both red-team passes (a and b) accepted the roadmap with no finding (no R or F item). Between them they raised seven small corrections and two format notes. Two pairs overlap (a/C01 = b/C03, a/C02 = b/C02). I verified every item against the cached AAC26 files, against EllipticCurves on main and against the package, and found all of them true. All are applied, b/C04 extended to the same wording elsewhere. Nothing is disputed. Each item has a section of its own.

## RT-ExplicitConsequencesOfAbcPartII~1a/C01, RT-ExplicitConsequencesOfAbcPartII~1b/C03 (small correction) — applied

Scope and ownership: "EllipticCurves §8.6 derives …" → "EllipticCurves, Layer 8, the item "Asymptotic Fermat from Szpiro", derives …". On main, EllipticCurves has no 8.6. Its heading "Layer 8: selected `ℚ`-specific database adapters" is at line 2122 and the bullet at line 2267. No other EllipticCurves citation carries a section number.

## RT-ExplicitConsequencesOfAbcPartII~1a/C02, RT-ExplicitConsequencesOfAbcPartII~1b/C02 (small correction) — applied

The Lean is unchanged. A sentence in the Conventions (Sources) now says that `IsBuchiSequence` and `fermatExponentBound` are the source's names, and that the Büchi and 5.2 step definitions coincide with the source's. The `sources.toml` note says the same and is now 985 characters. Evidence: AAC26 BuchiSquaringDefinable.lean lines 100–102, BuchiProblem.lean lines 90–92, AsymptoticFermatCoefficients.lean line 58.

## RT-ExplicitConsequencesOfAbcPartII~1a/C03 (small correction) — applied

I added three clauses: in 2.2(c), "which the source states without the hypothesis Q"; in 9.2, the source states 9.1's conclusions "without the hypothesis S ((c) for r ≥ 2 …)"; in 10.3 and its Lean docstring, "which the source asserts without the hypothesis N". Each statement file's `Statement` is unconditional. MonicPowerValues states r ≥ 2 (its line 11).

## RT-ExplicitConsequencesOfAbcPartII~1a/N01 (format note) — applied

First Check of 10.1: "n ≡ 1 (mod 6)" → "n ≡ ±1 (mod 6)". Computed: xⁿ + yⁿ = 2cos(nπ/3) is 2, 1, −1, −2, −1, 1 for n ≡ 0, …, 5, so it equals 1 exactly when n ≡ ±1.

## RT-ExplicitConsequencesOfAbcPartII~1b/C01 (small correction) — applied

Source line of 10.2: "(AAC26, FS/AsymptoticFermat.lean; …)" → "(AAC26, FS/AsymptoticFermat.lean (statement (a) at the C_F(d) of 10.3 with A(e) = A₅(e, 0), asserted there without hypothesis); …. Statement (b), with c(1) = 0 and g(1) = 2, and its route are this roadmap's.)". No cached AAC26 file contains `FermatLastTheorem`.

## RT-ExplicitConsequencesOfAbcPartII~1b/C04 (small correction) — applied

9.1(a) now uses 8.1's form: "the values f(0), …, f(M_C(r) − 1) are not all powerful". The same construction ("does not take … values at all of") also appeared in 9.1(d), 9.1(e), the Summary bullet "Runs of values" and three Lean docstrings. I rewrote each in the 8.4 or 8.5 form. The mathematics is unchanged.

## RT-ExplicitConsequencesOfAbcPartII~1b/N01 (format note) — applied

Layer 7 Dependencies: "Layers 3, 5 and 6" → "Layers 1, 3, 5 and 6", because 7.2 needs 1.2. 8.5 *Needs:* "8.4; Mathlib …" → "Mathlib …": 8.4 enters only at 9.1, which lists 8.1–8.6. A script compared every layer's Needs with its Dependencies; it found no other gap.

## Checks

- **Elaboration.** `lake env lean packages/ExplicitConsequencesOfAbcPartII/Suggested.lean` from the content checkout exits 0. It prints 13 "declaration uses `sorry`" warnings, one per theorem, and no error. No Tau Ceti module is imported.
- **`#check @name`.** I put all 24 declarations in one scratch copy and elaborated it once. Every elaborated type is unchanged, since only docstrings changed. Each still matches its README statement (9.1(a), (d), (e) and 10.3 rechecked against the reworded text), and no binder was lost (the file has no `variable`).
- **Dependency check** (the brief's command): `depcheck: 41 roadmaps, 134 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. The review recorded 40/131 at this head. Gating the unedited README now also gives 41/134, so the drift comes from the content or merge order, not from this repair.
- **Scratch package gate** (`gate . ExplicitConsequencesOfAbcPartII --base HEAD~1`): every counter is 0 and the result is `OK`, for both the unedited and the edited package.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 9.1(a), reworded | r = 1, f = X; f = X² | X takes the value 2 at i = 2, which is not powerful; X² is not separable, so it is excluded | true, same content as before | wording |
| 9.1(d), reworded | f = X; cubic g = X³ − X, b = 1 | f(2) = 2 is not a square; the statement is unchanged | true | wording |
| 9.1(e), reworded | r = 0, f = 2 | (r + 1)(M_C(0) + 1) ≥ 1 values; f(0) = 2 is not a square | true | wording |
| 10.1 Check | n ≡ 0, …, 5 (mod 6) | 2cos(nπ/3) = 2, 1, −1, −2, −1, 1 | equal to 1 exactly when n ≡ ±1 | "±1" |
| 10.2 source line | FS/AsymptoticFermat.lean constants | lamIdentity_11(d, 0) = T₂(5000·2^d) = A₅(d, 0); c_disc(d) = 2d²(d⁴ + d² + d) + d²; B(e, 1) = 3e(2^(e+1)·9^e + 1)^(e+1) | (a) at 10.3's C_F; (b) absent from the source | attribution |
| 10.2(b) (unchanged, recomputed) | K = 1 | S₁ = L = 0, R = 10, C_F(1) = 2R + R + 1 = 31 | true | none |
| 2.2(c) clause | source constants | (5·K(9))⁴ and (K(9) + 1)^14 with K(9) = T₃(504), unconditional `Statement` | true | clause |
| 9.2 clause | the source's statement files at valueRunBound polyValueAbcConstant | (a) r ≥ 1; (b) length max(M_C(2), 2) = M_C(2), since M_C(2) ≥ 256; (c) r ≥ 2; (d) M(r) and M(3); (e) (r + 1)(M(r) + 1) | true with the r ≥ 2 proviso | clause |
| 10.3 clause | AsymptoticFermatCoefficients `Statement` | unconditional; A₅(e, 0) = T₂(2500·2^e·2) (parent §2.1 at #7171: A₅(d, n) = T₂(2500·2^d·(n+2))) | true | clause |
| Conventions, Sources | the source's definitions | `IsBuchiSequence`: same body (the source writes `i : ℕ`); `boxSumStep`: same body with A for C; `fermatExponentBound (A : ℕ → ℕ → ℕ) (C g : ℕ → ℕ) (d : ℕ)` against ours `(d : ℕ) (A : ℕ → ℝ)` | true | sentence |
| 8.5 Needs | route items | Mathlib `exists_sq_mul_squarefree`, `PerfectField.separable_iff_squarefree`; the block count r + 1 needs no in-roadmap item | 8.4 is unused | dropped 8.4 |
| Layer 7 Dependencies | Needs of 7.1, 7.2 | 7.1: 3.1, 3.2, 5.1, 6.2; 7.2: 1.2, 5.1, 7.1 | Layers 1, 3, 5, 6 | added 1 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope (comparison) | EllipticCurves, Layer 8, item "Asymptotic Fermat from Szpiro" | yes (main, line 2267) | yes | comparison only, no Needs edge |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes (#7171 head) | yes | citations unchanged |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes (#7171 head) | yes | citations unchanged |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes (#7171 head) | yes | A₅(d, n) = T₂(2500·2^d·(n+2)) |

## For the maintainer

- No Lean name changed. No README id, heading or anchor changed. No addition was made (`additions.json` stays empty) and `design/plan.json` is untouched.
- ExplicitConsequencesOfAbc is now read at the head of its open new-roadmap pull request (#7171), which is earlier in ORDER.txt. It is no longer read as a board package. The sections cited here exist there with the content used.
- The citation of a section that only an open revision of EllipticCurves defines is gone. This roadmap no longer depends on that revision.
- No new target or construction was introduced, so no new ownership search was needed. The reviews' searches stand.
- The licence questions in the reviews' "For the human reviewers" sections are left to the humans. Pass a names `IsBuchiSequence` and the `runStep` body; pass b names `IsBuchiSequence` and `fermatExponentBound`. The source is under Apache-2.0, and the README and the manifest now say which names and definitions are the source's.
