# Review of ModularCurves (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. It checked the one change to this folder (the sentence "There is no dependency on §0.8 or Layer 4." taken out of §3.2's *Needs:* paragraph and set as a paragraph of its own), the §3.2 text around it (its Checks, its opening, its Loeffler locators), the description's sentences about ModularCurves, the other open pull request that changes this roadmap, the dependency check and the elaboration of `Suggested.lean`. There is no finding: the move removes the §3.2 ↔ §4.3 cycle the old *Needs:* paragraph stated, and no statement, locator or Check changes. Accepted with one small correction (the moved sentence denies any use of Layer 4, while §3.2's second Check uses §4.2's Drinfeld problem for contrast) and one format note on untouched text. Nothing is left for a human to decide beyond the standing point that Katz–Mazur could not be read.

## C01 — The paragraph moved out of §3.2's *Needs:* says the section has no dependency on Layer 4, but the section's second Check uses §4.2's Drinfeld problem

A reader checking §3.2's needs is told that Layer 4 is not used, then finds a Check of the same section that compares with a Layer 4 object without listing it. The second Check (line 2033) contrasts the empty naive `[Γ(N)]` problem over `𝔽_p` with "the Drinfeld problem of §4.2", which is not empty. The new paragraph (line 2045) says "There is no dependency on §0.8 or Layer 4." The section's opening (line 1984) is already more careful: it says only that the *definitions* below are independent of Layers 0.8 and 4. Naming §4.2 for that Check would create no cycle, because §4.2's *Needs:* (line 2426) lists §§0.1, 0.2, 0.8, 2.1–2.2, 2.4–2.5 and 4.1 and nothing from Layer 3.

The paragraph would be accurate as: "The statements of this section do not depend on §0.8 or Layer 4; the second Check names the Drinfeld problem of §4.2 only for contrast."

## N01 — Untouched text: `Suggested.lean`, theorem `smoothOfRelativeDimension_one_yOne_structureMap`, puts `letI : NeZero N := ⟨by omega⟩` in its statement

An instance binder `[NeZero N]` beside `h4 : 4 ≤ N` would state the same thing in the usual form. Since `NeZero` is a `Prop`-valued class, the statement does not change. This is for a separate pull request.

<details><summary>What was checked</summary>

- Automatic checks: the targeted elaboration and the dependency check pass. The one flagged statement is N01. The bare `import Mathlib` was not raised, per the rule on imports.
- Earlier review (of an earlier pull request on this roadmap): it had no finding. Its one small correction concerned that pull request's own description, and its deferred remark concerned another roadmap's supplier table, so neither applies to this change.
- The description's line for ModularCurves ("§3.2: 'There is no dependency on §0.8 or Layer 4.'", under the negations that leave a *Needs:* paragraph) and its claim that no statement, hypothesis, locator or Check changes both agree with the head.
- The other open pull request changing ModularCurves carries main's README unchanged, so the two merge cleanly in either order.
- Not verifiable: KM 2.3.1, cited in §3.2's opening, because Katz–Mazur could not be read.

Automatic checks set aside as false positives: the edits to the eight other roadmap folders of this pull request were flagged as changes outside this folder; each is one of the pull request's own folders and has its own review.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2, line 2045 (moved): "no dependency on §0.8 or Layer 4" | *Needs:* span at `eb02585` and at head; edges to §4.3 | main: 3.2 → {0.3, 0.4, 0.7, 2.1, 0.8, L4}, and §4.3 needs 3.2–3.3: cycle. Head: 3.2 → {0.3, 0.4, 0.7, 2.1}; none reaches Layer 3 | cycle gone; the claim holds for the statements | C01 |
| §3.2 second Check, line 2033 (uses §4.2) | `p = 2, 3`; ordinary and supersingular `E/𝔽̄_p` | `#E[p](𝔽̄_p) = p` or `1`, both `< p² = #(ℤ/p)²`, so naive `Γ(p)` is empty. Supersingular: `E[p] = p²·[0]`, and `φ = 0` is a Drinfeld basis | true; §4.2 needs no Layer 3, so listing it creates no cycle | C01 |
| §0.8 full set of sections (cited by the moved sentence) | `Z = Spec k[ε]/ε²`, `(s, s)`; `Z = S ⊔ S`, `(ι₁, ι₂)` and `(ι₁, ι₁)` | `Norm(a+bε) = a² = s*(f)²`: full. `Norm(f) = f₁f₂`: full. `f = (1,0)`: `Norm = 0 ≠ 1·1`: not full | the definition separates the examples | none |
| §3.2 opening, line 1984, against the moved sentence | the definitions of `gammaNaive`, `gammaOneNaive` and naive `Γ₀` | they use fibrewise injectivity, `E[N]` and §§0.3, 0.7; no divisor condition, no §0.8 or §4.x | consistent | none |
| §3.2, Loeffler Fact 3.8.1 and Prop. 3.8.2 (sampled target) | `H = {1}`, the mirabolic, the Borel | p. 19: `P_H` on `Ell/ℤ[1/N]` is relatively representable and étale, with `H = 1` giving `Γ(N)` and the Borel `Γ₀(N)` | supports §3.2 as written | none |
| N01: `smoothOfRelativeDimension_one_yOne_structureMap` | `N = 4`; `N = 0` excluded by `h4` | `omega` gives `N ≠ 0`; `NeZero` is `Prop` (`Init/Data/NeZero.lean`), so it agrees with the `[NeZero N]` form | same statement | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | no other roadmap | n/a | n/a | its *Needs:* cites only §§0.3–0.4, 0.7, 2.1 and Tau Ceti declarations |

- Source locators checked against the text: 2 (Loeffler Fact 3.8.1 and Proposition 3.8.2, p. 19; `Loeffler` lines 1030–1080).
- Library declarations opened at the pin: 12 Tau Ceti names of §3.2's *Needs:*, all present. Examples: `gammaNaive` and `gammaOneNaive` in `ModularCurve/NaiveLevel.lean`, `isFiberwiseInjective_iff_range_eq_ker` in `EllipticCurve/Scheme/Geom/NaiveLevel.lean`, `zmodProdMulAutEquiv` in `LinearAlgebra/Matrix/GeneralLinearGroup/ZModProdAut.lean`. Also `NeZero` in Lean core.
- Cross-roadmap citations resolved: ModularCurvesPartII cites §3.2 (frame action, naive point projection). §3.2 keeps its id and content, so the citation holds.
- Record: 11 layers at the merge base and at the head, none removed or retitled; 0 headings and 0 Lean declarations changed; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 32 warnings, all `declaration uses sorry`, and 0 errors; no `set_option`, no `lemma`.
- `*Needs:*` paragraph extent: the repository's reader ends a *Needs:* paragraph at a blank line, so the moved sentence no longer counts as a need.

Overlap check: read SchemeAndStackFoundations, JacobianChallenge and ModularCurvesPartII (on main). Naive level structures stay owned by ModularCurves §3.2, and ModularCurvesPartII cites them. Nothing new is shared: the change moves no ownership.

Source independence: changed passages only; 1 changed sentence (a statement of dependency, no source wording) compared against Loeffler §3.8, nothing shared. The largest share is KM (Katz–Mazur 1985), whose text could not be read. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layers 0–9 build the moduli theory of Katz–Mazur (1985), and Layer 10's compactified curves, cusps and Shimura covering are the geometric inputs of Mazur, *Modular curves and the Eisenstein ideal* (1977), II §§1–2. This rests on the README's summary and the Mazur interface.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985), KM 2.3.1 cited in §3.2's opening: the book is not among the texts held and has no open copy.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators, could not be read legally. No changed passage cites it, but the roadmap's wording and arrangement have not been compared with it.
