# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `a1addea`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, which arrived with a merge of the base branch and are identical to the base's; the README and `Suggested.lean` of this folder are unchanged, and the folder still differs from the base by the same 20 README lines. The two supplier sections this pull request cites (ClassFieldTheory §13.3, GeometryOfNumbersAndQuadraticArithmetic §2.11) still state what is consumed, and the file elaborates. No finding; four format notes, three carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: locators that point into a text extraction

About a hundred locators of the form "A line 1520" (§2.6) or "C line …" (§4.6) remain in Layers 0–13 and the supplier contracts, in text this pull request does not change. A reader of the published paper cannot resolve them; each already has a theorem number or a printed page beside it, so the parenthetical line numbers could go, in a separate pull request.

## N02 — The gap sentence for ClassFieldTheory uses g without saying what it is

In "From TauCetiRoadmap.ClassFieldTheory" the contract reads "χ_E/F(d_F)=(-1)^(g/2)". The sentence before it fixes g as the degree of F, but the gap sentence is also read on its own by the supplier; "for F totally real of degree g" in it would make it self-contained.

## N03 — Untouched text: line numbers after Tau Ceti declaration names have drifted

In "From Tau Ceti", the paragraph on abelian varieties gives `AbelianVariety` at line 95 and `dim` at line 118 of `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`; at the pin they stand at lines 78 and 101. The names and files are right and suffice; the line numbers could be dropped, here and in the neighbouring paragraphs.

## N04 — §2.6 could name the declaration the pinned Tau Ceti now has for the positivity of Q₀

The pinned Tau Ceti proves that the norm form Q₀(f_a)=Tr_F/ℚ(aā) on the conjugate-linear maps x ↦ a·x̄ is positive definite, as `TauCeti.StarLinearSelf.normForm_posDef` in `TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.lean`. §2.6 uses exactly this ("Since Q₀ is positive definite") and has no `*In Tau Ceti:*` line; one could be added after the statement, which stays as it is. The Hodge line ω₀ on Y₀ is not in the library, so the item remains a target.

## Previous findings

- none: the previous report (of `a1addea`) had no finding. Its format notes N01–N03 concern text this change does not touch and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §0.3 average CM character (cited by the changed status text: Σ_Φ a⁰_Φ = 2^(d−1)(d + Ind χ)) | d=1, E imaginary quadratic, σ=1 and σ=c; general d against the README's normalisation | Division by 2d: 2^(d−1)(d+Ind χ)/(2d) = 2^(d−2)(1+Ind χ/d), the README's form. d=1: two types, each a⁰(1)=1, a⁰(c)=0; sums 2 and 0; formula 2^0·(1+1)=2 and 2^0·(1−1)=0 | The generated text agrees with the README statement, which is unchanged |
| §2.6 standard CM quadratic line (cited by the changed status text) | E=ℚ(i), a=1+i; sign of Q₀ | Q₀(f_a)=Tr_ℚ/ℚ(aā)=2>0; pin has `normForm_posDef : (normForm K).PosDef` in CMField/StandardQuadraticLine.lean | README's positive metric agrees with the library; statement unchanged |
| ClassFieldTheory §13.3 (cited by this pull request's README lines; supplier README changed by 9 lines since `a1addea`) | Diff of the supplier since `a1addea` | Both hunks are in Layer 14 and Scope (two Hilbert-symbol declaration names replaced); §13.3 heading and text untouched | Contract still met; different identity still not stated there, gap stays minimal |
| GeometryOfNumbersAndQuadraticArithmetic §2.11 (cited) | Diff of the supplier since `a1addea` | No change in that folder; 2.11.1 present with n, r, C_(n,r), a_(n,r), order R stable under conjugation, index bound | Contract still met |
| `relative_class_number_growth` and 10.2 `distant_cm_isogenies` (the two statements of `Suggested.lean`) | Elaboration at this head | File identical to the one read at `a1addea`; two `sorry` warnings (lines 50, 72), nothing else | Unchanged |

The rows of the previous review for untouched statements stand as in that review, of `a1addea`.

- Source locators checked against the text: none; the diff changes no locator and no sampled target lies in a changed passage.
- Library declarations opened at the pin: 1 (`TauCeti.StarLinearSelf.normForm_posDef`, NumberTheory/NumberField/CMField/StandardQuadraticLine.lean). The Artin-form declaration the status text names is not at the pin (the status text reads a later library commit); no README line claims it.
- Cross-roadmap citations resolved at this head: ClassFieldTheory §13.3 and GeometryOfNumbersAndQuadraticArithmetic §2.11, both present with the consumed statements.
- Folder against the base: the 20 README lines of the previous review (10 insertions, 10 deletions); `PROGRESS.md`, `STATUS.md` and `Suggested.lean` identical to the base's. No heading, layer or declaration removed; 10 layers at the merge base, 10 at the head, same ids and titles.
- Dependency check: `depcheck: 34 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not raised). Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. No file changed outside the roadmap folders the pull request owns.
- Pull request text read against the head: the paragraph on ClassFieldTheory §13.3 and the retained sign-identity gap, and the table row for GeometryOfNumbersAndQuadraticArithmetic §2.11, agree with the head; "No other Lean changes" holds for this folder.
- Declared gaps: the five gap sentences of the README are untouched by the diff.

Overlap check: read ClassFieldTheory, GeometryOfNumbersAndQuadraticArithmetic, ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, GrossZagierAndArithmeticHeightsPartII; norm image and parity owned by ClassFieldTheory §13.3 (cited), hermitian balancing over CM orders owned by GeometryOfNumbersAndQuadraticArithmetic §2.11 (cited), the different identity a declared gap on ClassFieldTheory; nothing else shared. The two open pull requests that conflict with this one do so in other folders only; none drops an id this README cites.

Source independence: changed passages only; 2 passages compared (the added progress paragraph and the status text, both generated from the library and identical to the base's), which reproduce no prose from any source; largest share A, 42 of 80 bracketed locators; the diff adds, removes and reorders no layer, so contents were not compared again.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018); Layers 10–12 are Tsimerman's (2018) Galois-orbit bounds for CM points, used for André–Oort for A_g; Layer 13 gives the CM height bounds of Pila–Tsimerman used by Masser–Zannier (2020). Rests on the README summary and on A and PT as read.

## Not verifiable

- The targets of the seeded sample (1.3, 2.3, 2.7, 3.6, 3.7, 4.1, 4.2a, 4.2d, 4.5, 4.6, 9.1, 10.2, 11.2, 12.4, 13.5) lie outside the changed passages and their locators were not re-opened in this incremental re-review.
- Armitage's theorem behind [A] Lemma 9.5.4 is in a text not in the cache (as in the previous review).

## Source issues

- none

## For the human reviewers

- none
