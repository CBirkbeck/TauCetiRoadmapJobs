# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at 482f5e6)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder has not changed since the previous review of `482f5e6`, so this round read the pull request's title and description against the head: every sentence checked agrees with the README and `Suggested.lean`, and the list of suppliers now names SchurWeyl §9.3. One format note is carried over (the `B₂` Check of 0.3), not blocking; the question about ampleness in 7.1 and three points for the human reviewers stand.

## N01 — In the `B₂` Check of 0.3, "with `ω₁` long" should read "with `α₁` long"

Unchanged (line 274). A fundamental weight is not long or short, and the inequality depends on the reading: with `α₁` long the alcove at `ℓ = 7` is `2a + b ≤ 3` (six weights, as stated); with `α₁` short it would be `a + 2b ≤ 3`.

## Questions for the author

- 7.1, ampleness (carried over; the text is unchanged): for which `q` does Kaneda 2000 prove `H^i_q(μ) = 0` for `μ` far inside the chamber, and does that proof avoid Kempf vanishing? The item gives no route for even order; Ryom-Hansen §1.6 says only that Kaneda filled the gap, and Kaneda's papers are behind a paywall, so I could not check. The description says that Kaneda was not read directly.

## Previous findings

The previous report had no finding (R); its other remarks:

- C01 — repaired (in the description): "ReflectionInvariantTheory 4.4 (the Coxeter number) and SchurWeyl §9.3 (the symplectic first fundamental theorem for `Sp₂ = SL₂`, which a Check of 10.4 compares with)".
- N01 — not repaired: "the alcove is `2a + b ≤ 3` for `aω₁ + bω₂`, with `ω₁` long" (written again above as N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| `kacWalton_rankOne` (10.1; the description cites "the rank-one fusion rules of 10.1") | `ℓ = 5`: `a = b = 2`, `c = 0, 1, 2, 3`; `a = b = 3`, `c = 0, 2` | Alternating sum over `W_5` (translations by 10): `1, 0, 1, 0` and `1, 1 − 1 = 0`; right side `c ≤ min(4, 2)`: `1, 0, 1, 0`; `c ≤ min(6, 0)`: `1, 0` | holds |
| 10.1 against quantum dimensions (same instances) | `q = e^(iπ/5)` | `[3]² = 2.618 = 1 + [3]` (`T(0) ⊕ T(2)`); `[4]² = 1 = [1]` (`T(0)`) | agrees |
| Description: "`Karoubi (Mat_ TL(k, −[2]_q))` … at `δ = ∓2`" for `q = ±1` | `q = 1`, `q = −1` | `−[2]_q = −(q + q⁻¹) = −2`, `+2` | agrees with 10.4, 10.6 |
| Description: "for `GL_n` the alcove is `λ₁ − λ_n ≤ ℓ − n`" | `n = 2` against 10.1 | `0 ≤ a − b ≤ ℓ − 2`, the `SL₂` range `0 ≤ n ≤ ℓ − 2` | agrees |
| Description: fusion at `q = ±1` for `p` at least the Coxeter number | `SL₂`, `h = 2`, `p = 2` | `ℓ = 2`: simples `T(n)`, `0 ≤ n ≤ 0`; one simple object, `d_0 = 1` | fusion, as stated |

The rows for the untouched statements stand as in the previous review, of `482f5e6`.

- Description against the head, clause by clause: adds a roadmap (2481 lines, 81 headings, 47 Lean declarations, nothing removed; no change outside the folder); the generality of each headline (9.3–9.5, 10.1, 10.2–10.7, 1.6–1.8, 6.3–6.4, 7.1–7.3) against the README's overview and those sections; the Lean inventory against the paragraph on `Suggested.lean` in "How to read the build"; the twelve suppliers against the twelve `### From …` subsections after Mathlib and Tau Ceti (ten roadmaps, all named, with the sections the contracts give); 24 locators and source remarks of the "points a reviewer should know" each found in the README. No sentence contradicted, no change left unstated.
- Source locators checked this round: none new (the folder is unchanged; the seeded sample falls in no changed passage). The locators of the earlier reviews stand.
- Cross-roadmap citations resolved again: TemperleyLieb §§8.1–8.6 at the head of its open revision (six headings present); ReductiveGroups §10A.2 at the head of its open revision (present, naming this roadmap as consumer); SchurWeyl §9.3, KacMoodyPartII, QuantumEnvelopingAlgebras, PivotalSpherical, QuantumGroups, SchubertGeometry, ReflectionInvariantTheory on main. No id cited here is dropped by an open pull request; no other open pull request changes this folder; no citation or Lean name unresolved.
- Dependency check output: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorried data. The file is unchanged, so the one-tactic probe and the comparison of elaborated types of the earlier review stand.
- Automatic checks: all passed, run again at this head.

Overlap check: read TemperleyLieb (main and its open revision), KacMoodyPartII, QuantumEnvelopingAlgebras (main; its three open revisions drop no id cited here), SpidersAndWebs; nothing shared beyond what the earlier reviews settled (the Temperley–Lieb comparisons and the type-1 comparison at `q = 1` are owned here; the evaluation functors by TemperleyLieb; the integration equivalence by ReductiveGroups; `ψ`, `𝐁` and generic complete reducibility by KacMoodyPartII).

Source independence: changed passages only: 0 passages compared with 0 sources, since the folder did not change; largest share Sawin 2006, 30 of about 120 citations, as before; contents not compared again (no layer added, removed or reordered). Lusztig 1993, Jantzen 1987 and Andersen 2003 could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with Sawin's quantum Racah formula (2006), Andersen's strong linkage principle (2003), Ryom-Hansen's quantum Kempf vanishing (2003), and at `q = 1` the Verlinde categories of Georgiev–Mathieu (1994) used by Ostrik (2020) and Etingof–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- Lusztig 1993, Andersen 2003, Kaneda 2000, Jantzen 1987 and 1996, Kashiwara 1993 and the other texts listed in the earlier reviews: not readable legally; nothing checked this round depends on them.
- The description's last paragraph (which model drafted and which checked the roadmap, and the date): not a statement about the head; not checked.

## Source issues

- none

## For the human reviewers

- This README's 1.8, 7.3, 10.3 need ReductiveGroups §10A.2 and its 10.4–10.7 need TemperleyLieb §§8.1–8.6; only the open revisions #3917 and #3796 define them. The description lists both as merging first, while its generated merge-order paragraph says none must.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category, because `C(G, q, s)` cannot be built at the pins (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean`, lines 311–337); whether an existential headline is wanted is a policy choice.
- Not tested: Lusztig 1993 (17 citations), Jantzen 1987 (9) and Andersen 2003 (8) could not be read; wording and arrangement were not compared with them. The source cited most, Sawin 2006, was read in an earlier review.
