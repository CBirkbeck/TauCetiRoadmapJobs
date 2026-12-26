# Review of EllipticFunctionsLiouvilleTheory (pull request #9292 at 74095c6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `19d1e78`. The added §4.5, the chord law with ζ-slope with the tangent case included, is correct and so is its Lean signature. The four identities hold at a generic pair, at `z = w` and at lattice shifts of the tangent case, and every hypothesis is needed. The statement is the addition and duplication theorems of ζ and ℘ (DLMF §23.10) at this roadmap's generality, and neither the pinned libraries nor another roadmap states it. The added consumer line about EllipticCurveEnvironments is true. There are no findings, and the verdict is accepted. There are two small corrections, both about untouched text and meant for a separate pull request, and one format note. One licence fact is left for the human reviewers.

## C01 — Untouched text: the module docstring of `Suggested.lean` says that the pinned libraries have no Weierstrass σ, but Tau Ceti has one, and §4.5 now cites it

The docstring tells a reader that the product formula of §3.2 cannot be stated. It also contradicts the new §4.5, whose *Needs:* line cites Tau Ceti `PeriodPair.weierstrassSigma_two_mul` and `PeriodPair.logDeriv_weierstrassSigma`. At the pinned Tau Ceti, `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean` defines `PeriodPair.weierstrassSigma` as the canonical product. The same file has its zeros (`PeriodPair.weierstrassSigma_eq_zero_iff`), `σ′/σ = ζ` (`PeriodPair.logDeriv_weierstrassSigma`) and its quasi-periodicity (`PeriodPair.weierstrassSigma_add_coe`). So the sentence "The product formula is the one that cannot be stated against the pinned libraries, which have no Weierstrass `σ`" is out of date.

A supplier addition leaves old lines alone, so this belongs in a separate pull request. That pull request would say that the product formula is statable against Tau Ceti's `PeriodPair.weierstrassSigma` and is stated in prose like the other prose headlines. It could also let §3.2 cite Tau Ceti's σ beside ModularCurvesPartII §1.4a.

## C02 — Untouched text: the §4.3 headlines `weierstrassP_add` and `derivWeierstrassP_add` are theorems of the pinned Tau Ceti, but `Suggested.lean` restates them with `sorry`

The two sorried declarations (`Suggested.lean`, lines 276–294) ask an implementer for work that the library has already done. Tau Ceti's `PeriodPair.weierstrassP_add` and `PeriodPair.derivWeierstrassP_add` (`TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean`) assume exactly `z, w ∉ Λ` and `℘(z) ≠ ℘(w)`. Their conclusions are the same expressions, as `#check` at the pin shows. By the record rule, the two items stay in §4.3 and get an `*In Tau Ceti:*` line naming those declarations, and the restatements leave `Suggested.lean`. This is for a separate pull request.

## N01 — The supplier contracts do not name the Tau Ceti declarations that §4.5 cites

`### From Tau Ceti` has no entry for `PeriodPair.weierstrassZeta_add` or `PeriodPair.deriv_derivWeierstrassP` (`Elliptic/Weierstrass/Addition.lean`, `Elliptic/AdditionTheorem.lean`). Nor does it name the alternative route's `PeriodPair.weierstrassSigma_two_mul` and `PeriodPair.logDeriv_weierstrassSigma` (`Elliptic/Weierstrass/Addition.lean`, `Elliptic/Weierstrass/Sigma.lean`). The Mathlib entry for `PeriodPair.derivWeierstrassP_sq` still says "Used in §4.3". A new entry under `### From Tau Ceti`, and a sentence appended to that Mathlib line, would let a reader of the contracts find them.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| §4.5 (a) `℘′(z) − ℘′(w) = m(℘(z) − ℘(w))` | `τ = 0.3 + 1.1i`, `z = 0.23 + 0.17i`, `w = −0.31 + 0.42i` | `m = −3.93902 + 4.44999i` = chord slope; difference of the sides `7·10⁻¹⁵` | holds |
| §4.5 (a) when `z − w ∈ Λ` | `w = 0.13 + 0.21i`, `z = w + 1` | both sides `0`, residual `1.7·10⁻¹⁴` | holds |
| §4.5 (b) `℘(z + w) = m²/4 − ℘(z) − ℘(w)` | generic pair as above; tangent `z = w = 0.13 + 0.21i` | `−3.03364 − 0.38894i` both sides; tangent `−3.29351 − 2.79240i` both | holds |
| §4.5 (c) `℘′(z + w) = m(℘(z) − ℘(z + w)) − ℘′(z)` | generic pair; tangent; sign-reversed control | `−8.83109 − 12.81394i` both; tangent `15.32015 + 9.42694i` both; control `+8.83109 + 12.81394i` | holds |
| §4.5 (d) `℘″(z) = 2(℘(z) − ℘(z+w))(℘(z) − ℘(w)) + m℘′(z)` | generic pair; tangent; control without the factor `2` | `−725.48810 − 490.40810i` both; tangent `−959.99979 + 1297.94210i` both; control `−610.86741 − 343.46991i` | holds |
| §4.5 tangent slope, Check 1 | `z = w = 0.13 + 0.21i` | `m = ℘″/℘′ = −6.02297 + 10.49673i`; `ζ(2w) − 2ζ(w) = −3.01149 + 5.24836i` | Check true |
| §4.5 Check 2 | `z = 0.23 + 0.17i`, `w = −0.31 + 0.42i` | `−3.93902 + 4.44999i` and `−725.48810 − 490.40810i`, as written | Check true |
| tangent case at lattice shifts | `z = w + 1`, `w − 1`, `w + 2` | `m = −6.02297 + 10.49673i` each time; (b), (c), (d) agree on both sides | holds |
| hypothesis `z + w ∉ Λ` | `w = z = 1/2 + 10⁻⁴(1 + i)` | `m = 5000.0 − 5000.0i`, `℘′(w) = 0.0199 + 0.0193i`: `m` blows up as `2w → Λ` | needed |
| hypothesis `z ∉ Λ` (junk values) | `z = 0`: `℘(0) = ℘′(0) = ζ(0) = 0` | `m = 0`, (a) would force `℘′(w) = 0`, false at `w = 0.13 + 0.21i` | needed |
| numerics sanity | `Λ = ℤ + ℤi`, `z = 0.23 + 0.17i` | `g₂ = 189.07272`, `℘(z) = 3.80112 − 10.95785i`, `η(1) = π`; for `τ = 0.3 + 1.1i`, `η(1) = 3.31437 − 0.07467i` | matches README |
| route, Laurent data at `0` and `−w` | expansions of `F`, `G` | both `−1/z − ℘(w)z + O(z²)`; residue at `−w`: `−2℘′(w)/(2·(−℘′(w))) = 1`, and `1` when `2w ∈ Λ` | route sound |
| Lean `weierstrassZeta_chord_law` vs README | `#check`, one-tactic probe | binders `L`, `z w m`, `hz hw hzw hm`, four conjuncts as README; `simp_all` leaves all four goals | agrees; not padding |
| chord case from Tau Ceti | `PeriodPair.weierstrassZeta_add` | `rw`, `field_simp`, `ring` closes (a) under `℘(z) ≠ ℘(w)` (elaborated) | statement's citation right |
| consumer line (README 713–715) | EllipticCurveEnvironments 2.4 and 2.7 at this head | 2.4 *Needs:* cites §§2.1, 3.1, 4.3, 4.5; 2.7 *Needs:* and route (b) cite §2.1 | true |
| C01: σ in Tau Ceti | `PeriodPair.weierstrassSigma` at f98bd9c3 | defined in `Weierstrass/Sigma.lean` vs docstring "no Weierstrass σ" | docstring out of date |
| C02: §4.3 in Tau Ceti | `PeriodPair.weierstrassP_add`, `derivWeierstrassP_add` | same hypotheses and right-hand sides as `Suggested.lean` lines 278–294 | restated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | §2.1 (this roadmap) | yes | yes: an elliptic function without poles is constant | used for `F − G` |
| 4.5 | §3.1 (this roadmap) | yes | yes: quasi-periodicity and meromorphy of ζ | used for `F` elliptic |
| 4.5 | §4.3 (this roadmap) | yes | yes: addition theorems of ℘ and ℘′ when `℘(z) ≠ ℘(w)` | (b), (c) chord case |
| 4.5 | (no other roadmap) | — | — | the *Needs:* line cites only library declarations besides |

Downstream use: EllipticCurveEnvironments 2.4(c), 5 clauses: lattice `Λ_τ` → Tau Ceti `UpperHalfPlane.periodPair` (a `PeriodPair`); `w, w′, w + w′ ∉ Λ_τ` → `hz`, `hw`, `hzw` of §4.5; `m` with `L` for ζ → the consumer's own route (D(w) = αw) and `hm`; the four identities → §4.5's conclusions; `℘″ = 6℘² − g₂/2` → Tau Ceti `PeriodPair.deriv_derivWeierstrassP`.

- Source locators: §4.5 carries none (as the rule for supplier additions allows). DLMF §23.10 was read: (23.10.1), (23.10.2) give the chord case and (23.10.7), (23.10.9) the tangent case of (b) and of `m`. The other 13 sampled targets are untouched by the change.
- Library declarations opened at the pins (Tau Ceti f98bd9c3, Mathlib 9a422c5): `PeriodPair.weierstrassZeta_add`, `weierstrassZeta_add_add_weierstrassZeta_sub`, `weierstrassSigma_two_mul` (Weierstrass/Addition.lean); `weierstrassSigma`, `logDeriv_weierstrassSigma`, `weierstrassSigma_add_coe` (Weierstrass/Sigma.lean); `deriv_derivWeierstrassP`, `weierstrassP_add`, `derivWeierstrassP_add`, `weierstrassPoint_add`, `weierstrassP_eq_weierstrassP_iff` (AdditionTheorem.lean); `hasDerivAt_weierstrassZeta`, `weierstrassZeta_add_coe` (Weierstrass/Zeta.lean); Mathlib `PeriodPair.derivWeierstrassP_sq`. No ζ duplication or ζ tangent case exists at the pin.
- Cross-roadmap: EllipticCurveEnvironments 2.4 (lines 124–138), 2.7 (line 211), contracts (lines 473, 523–528) and ModularCurvesPartII §1.4a were read. The ζ addition formula appears elsewhere only in a route of ThetaChainsOnDefiniteUnitaryGroups (README line 1764), not as a target.
- Merge base against head: a pure insertion (0 headings and 0 declarations removed). 4.5 is the next free id; the base mentions "4.5" only in the locator Freitag–Busam Exercise V.4.5.
- Automatic checks: all pass at this head. The dependency check gives 0 problems and the section check 0 findings against 19d1e78. A run of the whole gate without the list of this pull request's folders flagged only the three files of EllipticCurveEnvironments, which is this pull request's own roadmap folder.
- Elaboration: `Suggested.lean` elaborates with exit 0 and 29 `sorry` warnings, nothing else. A probe copy importing `Weierstrass.Addition` elaborated every `#check` above.
- Overlap check: read SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta, SpecialFunctionsLame, ZerosOfLFunctions, ModularCurvesPartII §1.4a and ThetaChainsOnDefiniteUnitaryGroups; nothing shared with §4.5. The open #6810 carries this README unchanged from the merge base, and the heads merge cleanly.
- Filed text: none found.

Source independence: changed passages only — 4 passages (the statement, route and Checks of §4.5, and the consumer line) compared with 3 texts: DLMF §23.10, the docstrings of Tau Ceti `AdditionTheorem.lean` and `Weierstrass/Addition.lean`, and openai/math `TR/Fay.lean`. Nothing is shared beyond the formulas, which the mathematics forces. §4.5 cites no source, so there is no locator share to count. Arrangement not compared: no layer was added, removed or reordered.

Research link: §4.5 is the ζ-form of the chord-and-tangent law. EllipticCurveEnvironments 2.4(c) uses it for the coordinates of its presentation of elliptic curves on (ℝ/ℤ)². The roadmap is the classical lattice-side theory (Whittaker–Watson 1927, Ch. XX; Lang 1987, Ch. 1) that ModularCurvesPartII §1.1 and SpecialFunctionsJacobiElliptic use. This line rests on the README's Summary and its downstream consumers.

Scope: mainstream mathematics — the headlines are textbook theorems (Whittaker–Watson, CUP 1927; Lang, Springer GTM 112, 1987; Freitag–Busam, Springer 2009, as the README cites them). The added §4.5 is the ζ and ℘ addition and duplication theorems, DLMF §23.10, (23.10.1), (23.10.2), (23.10.7), (23.10.9), read at dlmf.nist.gov (NIST).

## Not verifiable

- The textbook locators of the untouched sampled targets 1.1–4.4 (Whittaker–Watson, Lang, Freitag–Busam, Stein–Shakarchi, Armitage–Eberlein, Lawden) were not re-read: they lie outside the change, and no copy is in the sources cache.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: §4.5's four identities, as `weierstrassZeta_chord_law` states them, take the shapes of `Chord.slope`, `Chord.X_add`, `Chord.Y_add` and `Chord.tangent` in openai/math `lean/OAI/NumberTheory/Transcendence/MixedTate/Elliptic/Fay.lean` at 25d68c0. Those lemmas use a θ-logarithmic derivative for ℤτ + ℤ where §4.5 uses ζ for any lattice. Names and binders differ.
