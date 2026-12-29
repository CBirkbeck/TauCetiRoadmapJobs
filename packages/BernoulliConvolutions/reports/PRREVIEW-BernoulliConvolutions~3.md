# Review of BernoulliConvolutions (pull request #10163 at fe93d93)
**Verdict:** accepted

**Summary.** Accepted: the 15-line update repairs the previous corrections without introducing a blocking issue. There are no remaining small corrections or format notes. The earlier primary-source verification limits remain for human assessment; the revised announcement about `2/3` is not used as a proved theorem.

## Previous findings

The review of `4c2a8e6` had no R findings. Its three corrections and its question are accounted for here:

- C01 — repaired: `TauCetiRoadmap/BernoulliConvolutions/README.md`, lines 111–112, now assigns only mean, variance and fourth moment to `bernoulliConv_moments`; symmetry and kurtosis remain separate targets.
- C02 — repaired: the description now says “The README names all 21 declarations of `Suggested.lean` (7 definitions and 14 theorems).” Direct counting confirms each number.
- C03 — repaired: README lines 374–375 give arXiv:math/0504545v1, Theorem 2.5(i), printed p. 6, and §6.1, printed p. 18; both locators support the Check.
- Previous question — resolved as a wording issue: README lines 416–419 describe Banthia’s December 2026 result as an unrefereed announcement and retain the classical scope. No new absolute-continuity target or Lean claim is introduced.

## Verified sound

| statement | instances tried | computed left side | computed right side | result / change |
|---|---|---|---|---|
| §0.1 moments/signature distinction | `λ=1/2`, uniform on `[-2,2]` | mean `0`, second moment `4/3`, fourth moment `16/5` | the three Lean formulas give `0, 4/3, 16/5` | matches revised parenthesis |
| §0.1 separate kurtosis target | `λ=2/3` | `(2349/325)/(9/5)²=29/13` | `(1+5·4/9)/(1+4/9)=29/13` | separate consequence preserved |
| §4.2 discrete-coefficient double zero | upper endpoint of cited enclosure | `α₂<0.6684757` | `2^(−1/2)=0.707106781187`; gap exceeds `0.03863108` | theorem supports failure before bridge endpoint |
| §4.2 real-coefficient comparison | barrier at `x=0.649137861`, `c≈0.087529398894` | `h(x)≈1.7·10⁻¹⁶`, `h′(x)≈5.1·10⁻⁹` | double-zero equations require `0,0`; source gives `≈0.64914` | numerical witness agrees with §6.1 |
| §4.3 benchmark retained beside announcement | `λ=2/3`, affine normalization `Y=X/6+1/2` | radius `3`; moments `9/5,2349/325`; `Var(Y)=(9/5)/36=1/20` | signature gives `[-3,3]`, `[0,1]`, `9/5,2349/325,1/20` | no density conclusion asserted |

Rows for untouched statements stand as in the previous review of `4c2a8e6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FractalGeometry §1.4 | yes | yes | Main README line 157: continuous coding map for finite contractions on a complete nonempty space. |
| 0.1 | FractalGeometry §1.5 | yes | yes | Main README line 186: product-image construction and uniqueness among Borel probability measures. |

- Source sample restricted to changed passages: two locators reopened in [Shmerkin–Solomyak, arXiv:math/0504545v1](https://arxiv.org/abs/math/0504545v1), Theorem 2.5(i), p. 6, and §6.1, p. 18; both verified, including the distinction between discrete and interval coefficients.
- Announcement checked against the [December 2026 assessment](https://aiproofwatch.com/updates/the-bernoulli-convolution-at-two-thirds-has-a-square-integrable-densit-4a2cf5f6), which names Rahil Banthia, the manuscript and the reported Lean proof; this verifies attribution only.
- Three pinned inputs reopened: `bernoulliMeasure` in `Mathlib/Probability/Distributions/Bernoulli.lean:45`, `infinitePi` in `Mathlib/Probability/ProductMeasure.lean:354`, and `existsUnique_isSelfSimilarMeasure` in `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/SelfSimilarMeasure.lean:390`; two affected supplier citations resolved on main.
- All worker checks passed, including the targeted build and supplier-gap check. Independent full gate: `OK`, all counters zero; dependency and section outputs appear below. No failed check was set aside.
- Direct elaboration of `TauCetiRoadmap/BernoulliConvolutions/Suggested.lean` passed with exactly 14 `sorry` warnings and no errors. The 21 supplied elaborated signatures were compared with the file; affected signatures retain their hypotheses. Lean is unchanged, so the previous one-tactic probes stand.
- The description matches this head, including all 21 declarations; no change outside the folder, no removed or reordered layer, and no existing-unit fingerprint record required. `core = true` remains appropriate.
- Filed text: none found.

```text
depcheck: 169 roadmaps, 1166 edges, 0 problem(s)
sections: 0 finding(s) against df7d3363b19f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: reread FractalGeometry §§1.4–1.5 on main; generic coding maps and self-similar probabilities remain its objects. The previous scope readings of SelfAffineCarpets, ProjectionsSlicesAndKakeya, GraphDirectedSystemsAndSchiefsTheorem, LocalLimitTheorems and DimensionOfMeasuresAndDigitSets stand: the update adds no owned object, supplier or target, and the current overlap report identifies no collision.

Source independence: changed passages only; two source-bearing passages compared with two texts (Shmerkin–Solomyak v1 and the announcement assessment), with no copied prose identified; the moments wording was compared with the Lean statement. Largest share: Peres–Schlag–Solomyak 2000, 5 of 17 body citation occurrences carrying locators. No layer was added, removed or reordered; the earlier limitation on checking that survey’s wording and contents remains.

Research link: Var18 §§1–2 and §4 connects Erdős, Garsia and Solomyak to the dimension and absolute-continuity programme of Hochman (2014) and Shmerkin (2014). These are mathematical probability and harmonic-analysis theorems, starting directly from product measures and the pinned IFS library. None of the cited authors or repository owners matches `tc-agent-metamath`.

Scope: mainstream mathematics — Jessen–Wintner, Trans. AMS 38 (1935); Kershner–Wintner/Wintner, Amer. J. Math. 57 (1935); Erdős, 61 (1939); Garsia, Trans. AMS 102 (1962); Solomyak, Annals 142 (1995); Peres–Solomyak, MRL 3 (1996); PSS, Birkhäuser (2000). Venues cross-checked in Var18’s bibliography and available publisher metadata.

## Filed text

Filed text: none found.

## Not verifiable

- Unchanged primary locators remain uncertified as in the previous review: Jessen–Wintner Theorem 35 and Garsia Theorem 1.8 (AMS HTTP 403); Kershner–Wintner pp. 541–545 and Wintner pp. 834–837 (JSTOR access not established).
- Solomyak’s main theorem and §§2–4 (no readable legal text), Peres–Solomyak’s Theorem 1.1 and §§2–3 (publisher HTTP 403), and Peres–Schlag–Solomyak’s locators and contents (author-page address rejected) retain the earlier verification limits; unchanged originals were not fetched again.
- Banthia’s manuscript and formal proof were not certified: the previous source-service attempt rejected the manuscript host. Only the announcement was checked; the roadmap now reports that status without relying on the result.

## Source issues

- none

## For the human reviewers

- Peres–Schlag–Solomyak 2000 has the largest locator share. Its wording and contents comparison could not be completed because the source service rejected the abbreviated author-page URL; decide whether the available verification is sufficient for final approval.
- The primary locators listed under Not verifiable remain uncertified. Accessible secondary statements and independent computations support the roadmap’s claims, but do not establish those originals’ theorem numbers or page ranges.
