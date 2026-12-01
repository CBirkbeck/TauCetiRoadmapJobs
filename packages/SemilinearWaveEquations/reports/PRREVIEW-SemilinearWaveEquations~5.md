# Review of SemilinearWaveEquations (pull request #3309 at aab96b2)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review, persistence of regularity stated for every power, is repaired: §2.4 now states it for `p ≤ p*` with a proof route that I recomputed step by step in `d = 2, 3, 4`, and the new route for the Morawetz estimate in the energy class also checks. There is one format note and no small correction; most of the cited books and journals still cannot be read legally, which is for the humans to weigh.

## N01 — Theorem 1.6 of Shatah–Struwe 1993 has two page ranges

§5.2 (line 741) cites "Theorem 1.6, p. 511", and the reference list (line 1426) now gives "Theorem 1.6 (pp. 511–512)". One of the two would do.

## Previous findings

- R01 — repaired: "**Persistence of regularity**: let `p ≤ p*` (any `p > 1` when `d = 2`), and let `u` be a solution of §1.1 with real data. If the data are smooth with compact support and the power is smooth, `u` is smooth on its interval."
- N01 (line numbers at a revision that is not the pin) — repaired: the Tau Ceti contract now gives names and files only, "a name without a file is in the same file as the name before it".
- Question on Tao's Exercise 3.9 — answered in the text: "the text of the printed book says "defocusing"". The printed book could not be read (below).
- Question on Kato's second alternative — answered in the text: §7.2 now says that John, p. 241, describes the result "for data whose two integrals are nonnegative and not both zero"; I read that at John1979 lines 239–245.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.4 persistence, statement | smooth powers with `p ≤ p*`; `d = 5` | odd `p ≥ 3`: all in `d = 2`; `3, 5` in `d = 3`; `3` in `d = 4`; `p*(5) = 7/3 < 3` | sound; vacuous for `d ≥ 5`, as the Check says | none |
| §2.4 route, Hölder step | exponents in space and time | space `(p−1)/(2p) + 1/(2p) = 1/2`; time `(p−1)/p + 1/p = 1` | sound | none |
| §2.4 route, `(p, 2p)` against the pairs of §2.1–§2.2 | `d = 3, p = 5`; `d = 3, 3 < p < 5`; `d = 4, p = 3`; `d = 2` | `5/(2p) = 1/2`, `1/5 + 1/10 ≤ 1/2`; `q = 2p/(p−3) ≥ p` iff `p ≤ 5`; `1/3 + 4/6 = 1`, `7/12 ≤ 3/4`; `q = ∞` | sound | none |
| §2.4 route, second derivatives in `d = 4` | `w ∂_i w ∂_j w`; embeddings | space `3/6 = 1/2`, time `3/3 = 1`; `H² ⊆ L^∞` iff `d ≤ 3`, `H³ ⊆ L^∞` at `d = 4` (`3 > 2`) | sound | none |
| §2.4 `C²` case, `d = 3`, `2 < p ≤ 5` | regularity of the power; second bullet with `k = 2` | real `\|u\|^{p−1}u` is `C^k` for `k < p`, so `C²` for `p > 2`; data `C_c³ × C_c²` | sound | none |
| §2.4 Check beyond `p*` | `d = 3`, `p = 7` | class `L⁸`; `1/q′ − 1/q = 1/2`, so `u⁶ ∈ L²`, `u ∈ L¹²` | sound | none |
| §2.4 classical to energy solution | every `p > 1`; `1 < p < 2` | power locally Lipschitz, so §1.2 bounds the support; bounded, compactly supported on `[0, T′]`, so in `L^{2(d+1)/(d−2)}` | sound | none |
| §1.1 API bullet (restrict, translate, glue) | `p ≤ p*` | narrower than before; each operation preserves the three clauses | sound | none |
| §4.1 route in the energy class | `∫∂_r h`; inner integral; `h ∈ W^{1,1}`; multiplier | `∫∂_r h = −2∫h/\|x\|` (`div(x/\|x\|) = 2/\|x\|`); `2(1 − 2/(p+1)) = 2(p−1)/(p+1)`; `u ∈ L^{2p} ∩ L^{p+1}`, `p + 1 ≤ 6`; `‖∂_r u + u/r‖₂ = ‖∂_r u‖₂` | sound; constant `2E` unchanged | none |
| §5.2 `g(0) = 0`, regularity route | `u⁵`, `u³` | `(d, p) = (3, 5), (4, 3)` are the cases of §2.4; hypothesis added only narrows | sound; Shatah–Struwe 1993 not read | none |
| §7.2 citation of Kato and John | second alternative | John's description (both integrals `≥ 0`, not both zero) is narrower than the statement; `w″ ≥ ∫\|u\|^q > 0`, so `w′ > 0` after `t = 0` | sound; Kato not read | none |
| §3.3 "blow up by time `T`", real data | truncated ODE solution | `c^{p−1} = 2(p+1)/(p−1)²`; truncation agrees with ODE solution only in a cone, so "by" is right | sound | none |

The rows for the untouched statements stand as in the previous review, of `4206b35`.

- Source locators checked against the text: 1 in the changed passages (John1979 lines 239–245, p. 241); the others the diff adds (Sogge V Proposition 1.2, Shatah–Struwe 1993 pp. 511–512, Kato (1)–(3)) are unreadable.
- Library declarations opened at the pinned Mathlib: `norm_le_gronwallBound_of_norm_deriv_right_le` in `Mathlib/Analysis/ODE/Gronwall.lean`, now also cited for §2.4.
- Cross-roadmap citations resolved for the changed lines: PDE §1.4 (iterated embeddings line 849, Morrey), IncompressibleFluids §3.1 (line 338), CompressibleEulerEquations §4.3 (line 889), all on main.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration of `Suggested.lean` (unchanged since `4206b35`): 18 `sorry` warnings and nothing else; no `set_option`. All automatic checks passed.
- Title and description read against this head: no sentence is contradicted; the change adds no supplier, heading or declaration.
- Overlap check: read NonlinearSchrodingerEquations, DispersiveHarmonicAnalysis, PDE, CompressibleEulerEquations, SymmetricHyperbolicSystems, IncompressibleFluids; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages compared with 1 source (John1979), none shared; largest share Sogge's *Lectures*, 26 of 136 locators of the reference list as counted at `4206b35` (the change adds one for it); contents not compared again (no layer added, removed or reordered). Sogge's text and table of contents could not be read.

Research link: Layers 2–5 state the energy-space and energy-critical theory of Ginibre–Velo (1985, 1989), Kapitanski (1994), Shatah–Struwe (1993, 1994), Grillakis (1990) and Bahouri–Shatah (1998); Layers 6–8 the small-data theory of Klainerman (1985), Christodoulou (1986), John (1979), Kato (1980). "Downstream consumers" names Kenig–Merle and wave maps. Rests on the README and seven sources read.

## Not verifiable

- Sogge, Chapter V, Proposition 1.2, pp. 168–170, and Shatah–Struwe, *Ann. of Math.* 138 (1993), pp. 511–512, both newly cited in §2.4 and §5.2: no legal copy; the persistence route was checked by computation instead.
- Kato 1980, conditions (1)–(3) and the pages of `A` elliptic and `A*1 = 0`: paywalled; §7.2 was checked against John's description and by computation.
- Tao's printed Exercise 3.9 (§3.3): the author's preprint, the only legal copy, says "focusing" in the text; the README now attributes "defocusing" to the printed book, which was not read.
- As before: Tao's chapter 5; Sogge's *Lectures*; Shatah–Struwe's book; Hörmander's *Lectures*; Ginibre–Soffer–Velo 1992, Lindblad–Sogge 1995, Kapitanski 1994, Klainerman 1985 and 1987, Christodoulou 1986, Shatah 1985, Shatah–Struwe 1994, Grillakis 1990 and 1992, Morawetz 1968.
- The Tau Ceti declarations named at a revision newer than the pin were not opened again.

## Source issues

- none

## For the human reviewers

- Not tested: Sogge's *Lectures* has the largest share of locators (26 of 136 in the reference list as counted at `4206b35`, one more added since) and could not be read; wording and arrangement were not compared with it, nor with Hörmander's book or Tao's chapter 5.
- Licence: the contract "From Tau Ceti" of `TauCetiRoadmap/SemilinearWaveEquations/README.md` lists declarations at a Tau Ceti revision newer than the pin; only the existence of two of them was confirmed, in the previous review.
