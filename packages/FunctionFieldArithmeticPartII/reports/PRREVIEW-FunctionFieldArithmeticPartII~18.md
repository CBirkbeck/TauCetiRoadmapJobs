# Review of FunctionFieldArithmeticPartII (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3102341`. The one changed sentence, in §10.17, now credits the quadratic idele character η_(F′/F) to FunctionFieldArithmetic §4.11 and its triviality on the image of O_(√R)× to §10.14. Both sections exist on `main` and state exactly what is credited, and no cycle results, because §10.14 does not use §10.17. The old credit to FunctionFieldArithmetic §0.1 named a section that does not construct η. There are no findings. There is one small correction and two format notes, none blocking, and two of these three concern untouched text. Nothing is left for a human to decide.

## C01 — Untouched text: five supplier gaps inherited from `main` remain in the README

The README on `main` already states five contracts as "must provide" gaps instead of as sections of its suppliers, so a reader cannot cite them by section and the supplier does not know it owes them. Three are under the SchemeAndStackFoundations supplier contracts (lines 9496–9500): `gap:coherent-site-universe-lifts`, used in §2.9; `gap:finite-diagonalizable-coarse`, used in §2.13; and `gap:zero-dimensional-dm-residual-gerbes`, used in §5.23. One is under AlgebraicVectorBundles (`gap:invertible-sheaf-universe-lifts`, line 9514, used in §2.9). One is under EtaleCohomologyFoundations (`gap:normal-proper-hyperplane-covers`, line 9540, used in the *Needs* of §8.0). This pull request did not write them. In a separate pull request, state each one as a new section at the end of the named supplier layer (SchemeAndStackFoundations §1.23 and §1.20 and §1.18, AlgebraicVectorBundles L0A–L0B, EtaleCohomologyFoundations F.0.2) and cite it, or state it in this roadmap if it is special to it.

## N01 — The *Needs* line of §10.17 could name FunctionFieldArithmetic §4.11 explicitly

The changed sentence now cites FunctionFieldArithmetic §4.11, but the *Needs* line of §10.17 (line 9192) covers it only through the range "FunctionFieldArithmetic §§2–4". §10.14 lists §4.11 by number beside the same range. Adding it would let a reader find the supplier of η from the *Needs* line alone.

## N02 — Untouched text: README locators carry line numbers of an extraction that only the worker has

Throughout the README (about 460 places, including the source line of §10.17 at line 9190, "line 7880 — A.3.4 p. 525"), a source citation carries a line number that a reader holding the published or arXiv text cannot resolve. In every case I looked at, the source's own number and printed page follow the line number. Dropping the "line N" part in a separate pull request would leave a locator that every reader can use.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §10.17 (changed): FunctionFieldArithmetic §4.11 gives η_(F′/F) | s²=t over 𝔽₃(t), R={0,∞}; constant cover F⊗𝔽₉ | F′=F(√t) is a separable field (p=3), so §4.11 applies; η(π₁⁻¹)=+1, η(π₋₁⁻¹)=−1; at the principal idele t the components are (−1)·(−1)·1=1; F⊗𝔽₉ gives (−1)^deg but is excluded because X′ is geometrically connected | holds |
| §10.17 (changed): η is trivial on the image of O_(√R)×, by §10.14 | same cover, x=0; R=∅; the kernel element (1,−1) | image at 0 = units with residue in (𝔽₃×)²={1}, η₀(u)=(ū/3)=+1; residue −1 gives −1 but is not in the image; (1,−1)↦1 has value +1; off R η is unramified, so it is trivial on O_x×; R=∅ gives H=∏O_x× with η trivial | holds |
| §10.14 (cited): local character on units at x∈R is the residue quadratic character | F_x(√(επ)), p odd; q=5; p=2 | unit norms a²−επb² have residue ā², a square; a square-residue unit is a square by Hensel, equal to N(√u); q=5: (−1/5)=+1=(−1)^((5−1)/2), which agrees with the §4.11 Check; p=2 is excluded (every residue is a square, ramification is wild) | holds |
| Build order 10.14 → 10.17 | *Needs* sets | §10.14 needs ClassicalArithmeticCompletion §1.14, FunctionFieldArithmetic §0.1, §§2–4, §4.11, §6.1, §10.9 (no §10.17); §10.17 needs §7.9, §6.1, FunctionFieldArithmetic §§2–4, §10.14 | acyclic |
| Source of §10.17 (YZ19 A.3.4, p. 525) | the text at the locator | YZ19 obtains η_(F′/F) on F×\A_F×/O×_√R by class field theory for F′=k(X′), the object of the changed sentence | supports |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.17 | FunctionFieldArithmetic §4.11 (text) | yes, on `main` (`### 4.11 Hecke characters of a function field`) | yes: η_(E/F):C_F→{±1} for a separable quadratic field E, trivial on Fˣ, +1 split / −1 inert | E=F′=k(X′) is a field because X′ is geometrically connected, and separable because p≠2; the residue-character description at R is not in §4.11 and is correctly credited to §10.14 |
| §10.17 | FunctionFieldArithmetic §§2–4 (*Needs*) | yes, on `main`: 2.1–2.3, 3.1–3.3, 4.1–4.11 | yes, the range contains §4.11 and the local completions | unchanged by this pull request |

- Locators checked against the source text: 1 (YZ19 A.3.4 and Proposition A.12, p. 525). Venue read from the published copy: Annals of Mathematics 189 (2019), 393–526. The seeded sample falls outside the changed and affected text (no sampled target is §10.14 or §10.17).
- Cross-roadmap citations resolved: FunctionFieldArithmetic §4.11 and §§2–4 (on `main` and at this head, unchanged in substance by this pull request), ClassicalArithmeticCompletion §1.14 and ClassFieldTheory §7.2 (both found). The FunctionFieldArithmetic downstream-consumer entry added by this pull request names §4.11 for this roadmap's §10.14, which is consistent with this change.
- Affected untouched passages read: §6.1 (definition of O_(√R)×), §10.13 (definition of H and Q), §10.14 (including its statement that it does not assume §10.17), and §§10.20 and 10.22 (consumers of §10.17, whose use is unchanged).
- Overlaps: #6714 has the identical new sentence at its head; #5417 keeps the old sentence and merges cleanly with this head. No id this roadmap cites is dropped by an open pull request.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII, StableReductionPartII (scope only, against the changed sentence); nothing shared: the changed sentence concerns only the quadratic character, owned by FunctionFieldArithmetic §4.11.
- Dependency check: `depcheck: 40 roadmaps, 136 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean` (unchanged by this pull request): the only messages are three `declaration uses sorry` warnings, at lines 89, 97 and 107. All automatic checks passed. The only note, a bare `import Mathlib`, is not a remark.
- No change outside the folders that this pull request names as its own.

Source independence: changed passages only — 1 passage compared with 1 source (YZ19 A.3.4, p. 525), no shared wording beyond the notation η_(F′/F) and F×\A_F×; largest share TV17, 199 of 449 locators; contents not compared (no layer added, removed or reordered).

Research link: §§10.14–10.22 are the ramified-quadratic character and local-system inputs of Yun–Zhang (2019, Appendix A, Proposition A.12), used for the higher Gross–Zagier formula with ramification; this rests on the README's Layer 10 sources and YZ19 A.3.4, which I read.

Scope: mainstream mathematics — Yun–Zhang, Shtukas and the Taylor expansion of L-functions (II), Annals of Mathematics 189 (2019), venue read from the published copy's first page; the change is a correction of a credit and adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
