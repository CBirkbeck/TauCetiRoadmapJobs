# Review of ChordalConformalRestriction (pull request #10685 at ce30d0d)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every displayed identity, constant and Check was recomputed (the capacity identity, the time derivative of the second removal map and its jets, the Green variation, the bridge-mixture mass `2/q²`, the Schwarzian extraction `−S/3`, the drift cancellation, the three slit values), every source locator was read at its place, and `Suggested.lean` elaborates with `sorry` as the only warning. There are three small corrections and four format notes, none blocking. One question on the status of a source is left for the human reviewers.

## C01 — The reference L gives a section heading as the title of the work

A reader who looks for a text called *SLE in a smaller domain* finds none. The file linked under L in the References carries no title on its first page (it opens with "1 Definition"); "SLE in a smaller domain" is the heading of its Section 5, and the text is a draft whose internal cross-references are unresolved in several places (for instance in the paragraph before Theorem 10). Theorem 10 itself is there, on the page numbered 37, with the hypotheses `0 < κ ≤ 4`, `K` bounded, `dist(0, K) > 0` and `ℍ∖K` simply connected, and it states what §4.2 uses. Citing it as "G. F. Lawler, draft notes on SLE (untitled), §5 *SLE in a smaller domain*, Theorem 10" would be accurate.

## C02 — Four proved declarations of `Suggested.lean` are sanity checks, and two are not marked as such

`parameters`, `poisson_range`, `drift` and `realize` are proved in the file, so they ask an implementer for nothing; `drift` and `poisson_range` are algebra on free real variables and mirror the computation of §4.1. The docstrings of `parameters` and `realize` already say "Check"; saying the same in the docstrings of `poisson_range` and `drift` (or moving the two identities into §4.1 as a Check) would let a reader tell the acceptance statements from the controls. None of the 23 admitted targets closes with one tactic (`simp`, `rfl`, `trivial` were tried on a copy).

## C03 — `void_weight` is stated for every real `κ` and every continuous path, while §3.3 opens with "Take `0 < κ ≤ 8/3`"

The Lean statement (line 230) has no hypothesis on `κ` and quantifies over all of `Path`; it is true at that generality, because `multiplier` is a nonnegative part and a path that meets `K` gives zero on both sides (at multiplier zero both sides are one on an avoiding path, also when the loop mass is infinite). The hypothesis `hK : Admissible K` is not used by the statement beyond compactness of `K`. The prose and the signature should agree: either say in §3.3 that the void formula holds for every nonnegative multiplier and every continuous path, or add `0 < κ` and `κ ≤ 8/3` to the signature. The same remark applies, more mildly, to `potential_deriv` and `mixture_mass`, which hold for every driver although §3.1 fixes a driven slit.

## N01 — The README writes its mathematics with TeX delimiters

Inline `$…$` and display `$$…$$` are used throughout (several hundred places, from the Summary on), with `\mathbb`, `\frac`, `\qquad` and the like. The house style is Unicode with ASCII in code spans, and an indented code block for a display.

## N02 — `Suggested.lean` imports two other roadmaps' modules and all of Mathlib

Lines 3–5 import `Mathlib` whole and the `Suggested` modules of ChordalSchrammLoewnerEvolution and PlanarBrownianLoopSoup. The house rule is the Mathlib modules needed and individual `TauCeti.*` modules only; the repository's push check refuses a roadmap import. The carriers actually used (`Driver`, `halfPlane`, `g`, `domain`, `hull`, `centered`, `IsTip`, `sle`; `Loop`, `Arc`, `trace`, `stays`, `Q`, `Λ`, `intensity`, `cutoff`) all have real bodies over `TauCeti.odeMaximalSolution`, `TauCeti.wienerMeasure` and Tau Ceti's Poisson random measures, so they can be restated locally with the same bodies; `realize` then needs the two supplier theorems as hypotheses or moves to the README.

## N03 — The local abbreviation `Path` shadows Mathlib's `Path`

Inside the namespace, `Path` is `C(ℝ≥0, ℂ)`, and the README's Scope cites `Path.isConnected_compl_range_of_injective`, which is Tau Ceti's theorem about Mathlib's `Path` (in `TauCeti/Analysis/Complex/PlaneSeparation/JordanCurve.lean`). A reader cannot tell the two apart; another name for the local path space, or a word saying the cited theorem is Tau Ceti's, would settle it.

## N04 — "The prototype" is used for the Lean file without being introduced

§1.2 says "The prototype's `schwarz` takes the real part …". Elsewhere the file is "Suggested.lean"; one name would do.

## Questions for the author

- Is there a refereed locator for the conditional-law clause when `κ < 8/3` (that the tilted curve is SLE_κ in the smaller domain)? The README cites it from the draft notes L, Theorem 10. The probability identity is LSW Theorem 6.5 and the case `8/3` is LSW Theorem 6.1, both refereed; I did not open a published statement of the clause for `κ < 8/3` (Lawler's 2009 article on partition functions and the loop measure may carry it), so I ask instead of asserting.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 hull, `Removes`, `removal` | `K = ∅`; vertical slit `[1, 1+i]`; arc `e^{iθ}`, `0 ≤ θ ≤ π−ε` | `∅`: closure `∅ = ∅`, map `id`, `a = 0`. Slit: `G = 1 + √((z−1)²+1)`, `a = 1/2`. Uniqueness: automorphism fixing `∞` with `z + O(1/z)` is `id` | holds | none |
| 1.2 `add_capacity`, `at_mark`, coefficient bounds | `K = L`; slit at `x = 0`; third-order expansion of `y·abs f′ ≤ Im f` | `K = L`: `B = ∅`, `a(B) = 0`. Slit: `G′(0) = 1/√2 ≤ 1`, `S = −9/8 ≤ 0`. Expansion gives `f‴/f′ ≥ (3/2)(f″/f′)²`. `a₁/R ≤ (2/π)R∫sin² = R` | holds | none |
| 2.1 `removal_order` | `K = ∅, t = 0`; expansion at `∞` | both sides `z`; `0 + 0 = 0 + 0`. `G_J(φ(z)) = z − Φ(0) + O(1/z) = h(g(z)) − Φ(0)`; `a(K) + 2s = 2t + a(A_t)` | holds | none |
| 2.2 `clock_deriv`, `moving_jets`, `clock_bounds` | Laurent expansion at `W_t` with `ε = z − W` | `2d²/(h(z)−h(W)) = 2d/ε − e + ε(e²/(2d) − j/3)`; `2h′(z)/ε = 2d/ε + 2e + jε`; difference `−3e + ε(e²/(2d) − 4j/3)`. Residues `a(C)/d` and `2δd` give `s′ = d²`. `t = 0`: `s′ = Φ′(0)²` | holds | none |
| 2.3 `image_path`, `Reparametrizes` | global avoidance; `K = ∅` | `t − a(K)/2 ≤ s(t) ≤ t`, `s′ = d² > 0`: increasing bijection. `∅`: clock and chart identities | holds | none |
| 3.1 `potential_deriv`, `mixture_mass` | `a = g(z) − W`, `b = g(w) − W`; first sine coefficient | `∂G = (1/π)Re[2/(ab) − 2/(a·conj b)] = −(4/π)Im(1/a)Im(1/b)`. `∫G sinθ dθ / r = −Im(1/w)`; then `(4/π)(1/q²)(π/2) = 2/q²`. `centered` is the inverse map, as the prose needs | holds | none |
| 3.2 `mixture_hit`, `loop_interaction` | slit `[1, 1+i]` at time 0; `K = ∅`; `T = 0` | bracket `H′(0)/(H(v)−H(0)) − 1/v = −e/(2d) − (S/6)v`; `(4/π)(π/2)(−S/6) = −S/3`. Slit: `h″/h′ = −1/2`, `h‴/h′ = −3/4`, `S = −9/8`, rate `3/8`. `∅`, `T = 0`: `0 = 0`. Source rate `−aS/6` at `a = 2` | holds | none |
| 3.3 `weight`, `clear`, `void_weight` | path meeting `K`; multiplier 0 with infinite loop mass; infinite intensity | meeting: `0 = 0`. Multiplier 0: intensity is the zero measure, both sides 1. Infinite mass: decreasing limits `exp(−m_n) → 0`, weight 0 | holds, wider than the prose | C03 |
| 4.1 `exponent`, `drift`, `density` | coefficient of `v`; `κ = 2`, `8/3`, `4` | `b(κ/2 − 4/3) + λ/3 = (6−κ)(3κ−8)/(12κ) + (8−3κ)(6−κ)/(12κ) = 0`. `c = b(3κ−8) = −2λ`. `κ=2`: `b = λ = 1`; `8/3`: `5/8, 0`; `4`: `λ = −1/2`. `0 < d ≤ 1`, `L ≥ 0`: `M ∈ (0,1]` | holds | C02 |
| 4.2 `terminal`, `density_limit`, `tilted_law` | contact; avoidance with `λ = 0`; image drift | contact: density 0 from `τ`, weight 0. `∫(1−d²) ≤ a(K)/2`, so `d → 1` along a sequence; `λ = 0`: limit 1. Image drift `κb + κ/2 − 3 = 0`. Source: Theorem 10 with `exp((c/2)Λ)`, `c/2 = −λ` | holds | C01 |
| 5.1 `restriction`, `inverse_law`, `successive` | slit `[1, 1+i]`; nested `K ⊆ L`; `K = L` | `(1/√2)^{5/8} = 2^{−5/16}`. `chart B ∘ chart K = G_L − G_L(0)`; `G_L′(0) = G_{B′}′(G_K(0))·G_K′(0)`, masses multiply. `0 ∉ B` by boundary correspondence. LSW Theorem 6.1 exponent `5/8` | holds | none |
| 5.2 `decorated_restriction`, `decorated_restriction_indep` | `κ = 2` with the slit; `K = ∅`; `κ = 8/3`; LSW normalisation | `κ=2`: `1/√2`. `∅`: probability 1. `8/3`: multiplier 0, reduces to 5.1. LSW `λ/6·S` with `λ = (8−3κ)(6−κ)/(2κ)` equals this README's `λ·S/3` with `/(4κ)` | holds | none |

Downstream use: `restriction` (the README Summary's first headline), 6 clauses: SLE law → `sle` of ChordalSchrammLoewnerEvolution §2.2; trace realization → `Realizes`, §4.1, from ChordalSchrammLoewnerEvolution §5.2; hull with `0 ∉ K` → §1.1; `Φ′(0)` → §1.1 `removeHull`; change of space and time → §2.3 `Reparametrizes`; conclusion → §5.1.

Downstream use: `decorated_restriction` (the Summary's second headline), 8 clauses: the six above with `κ ≤ 8/3`; soup law → Tau Ceti `IsPoissonRandomMeasure` with `intensity` of PlanarBrownianLoopSoup §4.1; the no-joining-loop event → §3.3 `clear`; exponent and multiplier → §§3.3, 4.1; conclusion → §5.2 through §§3.3, 4.2.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ConformalMappingPartII §§2.1–2.2 | yes, on main | yes | scalar Schwarzian and its chain rule |
| 2.1 | ChordalSchrammLoewnerEvolution §§1.1–1.4, 5.2 | yes, on main | yes | §1.2 expansion and uniqueness, §1.4 real survival, §5.2 step 4 folding argument read in full; §§1.1, 1.3 by subject |
| 2.2 | ChordalSchrammLoewnerEvolution §§1.1–1.3 | yes | yes | restart and the rectangle of §1.1 |
| 2.3 | ChordalSchrammLoewnerEvolution §§1.1, 2.1 | yes | yes | joint continuity and measurable recovery |
| 3.1 | ChordalSchrammLoewnerEvolution §§1.1–1.2, 2.1 | yes | yes | `centered`, `domain` |
| 3.1 | PlanarBrownianLoopSoup §§1.1–1.2, 2.1, 2.2, 3.2 | yes, on main | yes | trace, `Q`, `Λ`, transport at every interior pair |
| 3.1 | PlanarLoopSoupIsomorphism §1.2 | yes, at the head of the open pull request that adds it | yes | half-plane mass `(1/π)log`, total masses under transport |
| 3.2 | PlanarBrownianLoopSoup §§2.2, 3.2 | yes | yes | loop restriction, arc transport |
| 3.2 | PlanarLoopSoupIsomorphism §§1.1–1.2 | yes, open head | yes | arc moments over orders, loop moments with one distinguished mark |
| 3.3 | PlanarBrownianLoopSoup §§4.1–4.2 | yes | yes | cutoffs, finite counts |
| 4.1 | ChordalSchrammLoewnerEvolution §§2.1–2.2, 4.3, 5.2 | yes | yes | measurable tip, simplicity |
| 4.1 | StochasticCalculus §§0.2–0.4, 1.3, 2.4, 3.3–3.4, 4.1, 4.3, 5.1–5.2, 5.4 | yes, on main | yes | §§5.1, 5.4 read; the others by heading and opening paragraph |
| 4.2 | ChordalSchrammLoewnerEvolution §5.2 | yes | yes | simplicity under the stopped tilt |
| 4.2 | StochasticCalculus §§2.2–2.3, 5.4, 7.1–7.4 | yes | yes | §7.2 covers a finite terminal bracket with independent continuation; §7.4 Girsanov on a horizon |
| 5.2 | PlanarBrownianLoopSoup §4.1 | yes | yes | `intensity` |

Dependency check output: `depcheck: 160 roadmaps, 1110 edges, 0 problem(s)`. Section check output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarLoopSoupIsomorphism (#10655 at 3c32eed)`; `sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Overlap check: read ChordalSchrammLoewnerEvolution, PlanarBrownianLoopSoup, PlanarLoopSoupIsomorphism; nothing shared (the first owns the maps of a Loewner chain only, and its scope leaves couplings with other random objects out; the second leaves restriction after exploration out; the third owns the moment formulas this roadmap cites).

Source independence: 7 passages compared with 6 sources, none shared; largest share LSW, 3 of 9 locators; contents compared with LSW (its ten sections against the five layers): independent, Layers 1 and 3 have no counterpart there.

Research link: the headline targets are Theorems 6.1 and 6.5 of Lawler–Schramm–Werner (2003) and the loop-measure form of the density of SLE in a smaller domain used in Lawler's work on SLE in multiply connected domains; rests on the README's references and on LSW §§5–7 as read.

Scope: mainstream mathematics — Lawler, Schramm, Werner, *Conformal restriction: the chordal case*, J. Amer. Math. Soc. 16 (2003), 917–955 (venue read from the arXiv record's journal reference) states both headline identities (Theorems 6.1, 6.5); no cited author matches the pull request's author.

- Source locators checked against the text: 11 (BN §§3.1–3.3, Theorem 3.3, Propositions 3.8–3.9; LSW (2.1)–(2.2), (5.1)–(5.2), (5.5), Proposition 5.3, Theorems 6.1 and 6.5; L Theorem 10; LM (16), (19), (22), (24)–(25); Brownian measures Proposition 2.3, Corollary 2.7; Lupu p. 2).
- Library declarations opened at the pin: 10 in Tau Ceti (the nine named in the README's Scope and `IsPoissonRandomMeasure`), and Mathlib `IsSimplyConnected`.
- Cross-roadmap citations resolved: 15 rows above, against main and the open head of PlanarLoopSoupIsomorphism.
- Automatic checks: dependency check 0 problems, section check 0 findings, no fingerprint change, no change outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ChordalConformalRestriction/Suggested.lean`, exit 0, 23 `sorry` warnings and nothing else; no `set_option`, no sorried data.
- One-tactic probe on a copy: 0 of 23 admitted targets closed.
- Binders: the file has no `variable` or `include` line, so every hypothesis is in its declaration's own signature; each was read against its README statement (differences: C03).
- Filed text: none found.

## Not verifiable

- The description's "separate Lean checks" and "separate Lean derivation" are not files of this pull request, so they were not read.
- A refereed statement of the conditional law for `κ < 8/3` was not opened (see the question above).
- StochasticCalculus §§0.2–0.4, 3.3–3.4, 4.1, 4.3 were matched by heading and opening paragraph, not read in full.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `Path.isConnected_compl_range_of_injective`; that name is a theorem of the pinned Tau Ceti about Mathlib's `Path`, not a claim about this roadmap's file (N03 gives the cause).

## Source issues

- none

## For the human reviewers

- Licence: the source L (`slepaper.pdf` on its author's page) is an untitled, unpublished draft with unresolved cross-references; it carries the conditional-law clause of §4.2 for `κ < 8/3`. The README's other headline locators are in LSW (J. Amer. Math. Soc. 2003).
- Licence: the source LM is an author-page copy of a manuscript whose publication status I did not establish; it is cited for equations (16)–(25) used in §3.2.
