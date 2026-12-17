# Review of SolvingPolynomialEquationsByRadicals (pull request #7032 at dbb838a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 326 changed lines since `7b4b437`. Changes are needed for one reason: the pull request removes Layer 6 (sections 6.1–6.4 and their nine Lean declarations) from a roadmap on main, and the record keeps every layer of such a roadmap under its id. No stated result becomes false: the text reappears word for word in RulerAndCompassConstructions, no other roadmap cites the removed ids, and the rest of the change (Summary, guide to the layers, Conventions, Scope, supplier contracts, References, the Lean docstring and imports) is consistent, and the file elaborates. There is one small correction, about the Multiquadratic boundary that Layer 3 still needs, and no format note; whether a split that a reviewer requested overrides the record rule is left to the human reviewers.

## R01 (P1) — Layer 6 (6.1–6.4), a layer of this roadmap on main, is removed instead of being kept under its id

A roadmap on main keeps every layer under its id, with its statement. The project's structure page and status files read its layers as the record, and an old-to-new table like the one in the description (6.1 → 1.1, …, 6.4 → 2.2) does not stand in for an id. At the merge base the README has `## Layer 6: constructible numbers and the theorem of Gauss and Wantzel` with 6.1–6.4 and its Dependencies (base lines 704–835). Its `Suggested.lean` has the nine declarations from `IsRulerCompassConstructible` to `isRulerCompassConstructible_exp_iff`. The head has none of them, and the guide to the layers now jumps from Layer 5 to Layer 7 (head line 56). Nothing else is lost. The text reappears word for word in RulerAndCompassConstructions: only the ids, the layer headings and one new Dependencies block differ, and the Lean declarations are identical. The pinned Tau Ceti has no declaration that realises Layer 6. No roadmap on main, open pull request or board package cites 6.1–6.4.

The repair the record asks for is to restore Layer 6 under its id with all of the following:
- its four sections, with their statements, Checks and routes;
- the Constructibility convention and the Summary sentence;
- its Scope, supplier and reference entries;
- the nine declarations.

Once restored, RulerAndCompassConstructions would be a second statement of the same four sections, so the two folders of this pull request cannot both stand as they are. Which roadmap owns ruler-and-compass constructibility is the maintainers' decision (see the last section).

## C01 — The sentence that leaves multiquadratic fields to the Multiquadratic roadmap goes out with the towers, but Layer 3 still meets those fields at `n = 2`

Layer 3 states the Kummer correspondence for every `n`, and at `n = 2` its own Checks compute multiquadratic fields: in 3.2, `ℚ(√2, √3)` of degree `4 = [B : ℚ^{×2}]`, and in 3.3 its group `V₄` as `Hom(B/ℚ^{×2}, {±1})` (head lines 325 and 358). These are what Multiquadratic Layer 0 states: the degree `2ⁿ` under square-class independence, and the elementary abelian Galois group. At the merge base, the Scope bullet on Multiquadratic opens with a sentence that gives these fields to that roadmap and is not about Layer 6. Only the bullet's next two sentences, on the iterated towers of 6.2 and the square-root lemma 6.3 consumes, are about Layer 6. The head drops the whole bullet, together with the `### From [Multiquadratic]` entry and the link, so a reader of Layer 3 can no longer tell where the boundary lies.

The fix would be to keep the first sentence under **Not owned here**, adding a clause that Layer 3 in the case `n = 2` agrees with it. The supplier entry would stay as "named in *Scope*; not used", with its link.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1 geometry = algebra (now RulerAndCompassConstructions 1.1) | `(1 ± i√3)/2`, `i`, `∛2` | `\|z\|=1, \|z−1\|=1` ⇒ `Re ½, Im ±√3/2`; circles of radius 2 at `±1` meet at `±i√3`, imaginary axis ∩ unit circle = `±i`; `∛2` has degree 3 | consistent both ways | none; R01 is about where it stands |
| 6.1 negative control | line met with itself; circle of radius 0 | line ∩ line = ℝ ∋ `∛2`; radius-0 circle = `{c}`, already constructed | true | none |
| 6.2 towers and degrees | `√2+√3`, `∛2`, `cos(2π/9)`, root of `X⁴+X+1` | minpoly `X⁴−10X²+1` (deg 4); `8c³−6c+1` has no rational root (deg 3); `X⁴+X+1` is irreducible mod 2, disc 229, resolvent `X³−4X−1` irreducible ⇒ `S₄`, closure 24 | consistent | none |
| 6.3 Galois `2ᵏ`-extensions | `ℚ(ζ₁₇)`, `ℚ(√2,√3)`, `ℚ(α)` for `X⁴+X+1` | `φ(17)=16=2⁴`, Galois; degree 4, Galois; degree 4, not normal (group `S₄`) ⇒ Galois hypothesis needed | true | none |
| 6.4 totient forms | `n = 0,1,2,3,7,9,17`; all `n ≤ 10⁵` | `φ(0)=0` while `exp(0)=1` is constructible ⇒ `n ≠ 0` needed; RHS false at 0; `φ(7)=φ(9)=6`; 147 values, list in `[3,40]` matches; `fermatNumber 0 = 3` | true | none |
| Summary headlines at head | the remaining four against Layers 3, 5, 7 | each is still a target there (5.3, 5.3, 5.4, 7.2), and the Kummer statements are in Layer 3 | consistent | none |
| 3.2/3.3 at `n = 2` (C01) | `F = ℚ`, `B = ⟨2,3⟩ℚ^{×2}` | `[B:ℚ^{×2}] = 4 = [ℚ(√2,√3):ℚ]`; `\|Hom(B/ℚ^{×2},{±1})\| = 4`, `V₄`; 2, 3, 6 non-squares ⇒ Multiquadratic degree `2²` | agree | C01 |
| 5.4 quintic family | `X⁵−4X+2` (`a=4, b=2`, Eisenstein at 2) | `f(−2)=−22, f(−1)=5, f(0)=2, f(1)=−1, f(2)=26` ⇒ 3 real roots, prime degree ⇒ `S₅` | consistent | none |
| 5.3 Abel–Ruffini | `n = 4, 5` | `S₄` solvable (so `n ≥ 5` is needed); `S₅` not solvable (`A₅` simple) | consistent | none |
| 7.2 density | `f = X²+1` | group `C₂`; identity proportion ½; `f mod p` splits iff `p ≡ 1 mod 4`, density ½ | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary ¶2 (edited) | NumberFieldArithmetic 3.10 | yes, `#### 3.10` | yes, the polynomial-side Dedekind corollary | context line, unchanged |
| Summary ¶2 (edited) | PolynomialGaloisGroupsPartIII 3.1–3.2 | yes, `### 3.1`, `### 3.2` | yes, the radical criterion and its polynomial forms | unchanged |
| Summary ¶2 (edited) | ClassicalArithmeticCompletion 7.71 | yes, `### 7.71` | yes, Lagrange resolvents | unchanged |
| Scope, Not owned here (edited) | PolynomialsOverFiniteFields 6.1 | yes, `### 6.1` | yes, the order of the Galois group over a finite field | unchanged |

- Moved text: base Layer 6 compared line by line with RulerAndCompassConstructions lines 27–163. Only the ids, the two layer headings and a new Dependencies block differ, and the nine Lean declarations differ only in a section comment and the namespace end.
- Elaboration: `Suggested.lean` elaborates at the pins with 13 warnings, all `declaration uses sorry`, and no error. The removed imports (trigonometry, Sylow, affine subspaces, cyclotomic, Fermat) are not needed by what remains.
- Dependency check: `depcheck: 40 roadmaps, 128 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The worker's checks all passed.
- References: every Stewart, Escofier and Milne locator in the head body is still listed, and no listed locator is now unused.
- Library at the pin: `TauCeti.IntermediateField.exists_sq_mem_range_adjoin_simple_eq_of_finrank_eq_two` is in `TauCeti/FieldTheory/IntermediateField/Quadratic.lean`. Tau Ceti has no `IsRulerCompassConstructible`, `constructibleField` or totient-power-of-two declaration.
- Citations of the removed ids: none on main (the only external citation of this roadmap is PolynomialsOverFiniteFields line 763, which cites 7.2 and still resolves), none at the open heads, and no board package cites them. The other open pull request on this roadmap changes only Lean names outside Layer 6.
- Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Chebotarev and Multiquadratic. Factorization patterns belong to PolynomialGaloisGroups, Dedekind's reduction to NumberFieldArithmetic 3.10, the radical criterion to PolynomialGaloisGroupsPartIII 3.1–3.2, and Chebotarev density to Chebotarev; this roadmap consumes each, as before the change. Multiquadratic fields belong to Multiquadratic (C01).
- This is an incremental review, so the downstream-use check was not run. The removed Gauss–Wantzel headline is not absent: it moved with the layer.

Source independence: changed passages only. The change adds 19 lines, all retained wording rewrapped or lists shortened, and none taken from a source, so no passage needed comparison. The arrangement was compared because a layer is removed. The largest share of locators is Escofier's, about 15 of 60 in the body, and they fall only in Layers 2, 4 and 5 (§10.5–10.8, §12.5.4), not as a run of chapters: independent. Escofier's table of contents itself was not read.

Research link: Layer 7 is Frobenius's density theorem for factorization patterns (Stevenhagen and Lenstra, Math. Intelligencer 18, 1996, §3), the polynomial form of the Chebotarev density theorem that the Chebotarev roadmap proves. Layers 3 and 5 are the Kummer theory and the Abel–Ruffini theorem that classical Galois theory rests on. This rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The remaining headlines rest on Stewart, Galois Theory (CRC Press, 2015), Lang, Algebra (Springer GTM 211, 2002), Escofier, Galois Theory (Springer GTM 204, 2001) and Stevenhagen–Lenstra (Math. Intelligencer 18, 1996); venues from standard bibliographic records, not re-read.

## Not verifiable

- The seeded sample (1.1–5.4, 7.1, 7.2): the change does not touch these sections, so their locators in Stewart, Escofier and Lang, books with no open copy, were not re-read.
- Escofier's table of contents was not read, so the arrangement was compared only through the README's own locators.

Automatic checks set aside as false positives: a rerun of the checks without the list of the pull request's own folders reported the three files of the new roadmap folder RulerAndCompassConstructions as changes outside this folder, but that folder is the pull request's own.

## Source issues

- none

## For the human reviewers

- The description cites a reviewer's comment of 2026-12-16 on #4777, which I read: it suggests making constructibility its own roadmap. The record rule forbids removing Layer 6 from this roadmap on main (R01). Whether the request overrides the rule is yours to decide; if it does, nothing else here blocks.
- The description announces a second pull request that moves the remaining layers and removes this roadmap. PolynomialsOverFiniteFields (README line 763) cites 7.2 of this roadmap.
- Not tested: Escofier, the source with the largest share of locators, and its table of contents could not be read, so wording and arrangement were checked against it only through the README's locators.
