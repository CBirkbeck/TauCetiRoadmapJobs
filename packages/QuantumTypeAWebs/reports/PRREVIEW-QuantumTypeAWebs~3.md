# Review of QuantumTypeAWebs (pull request #6767 at 8326043)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 5 lines changed since `92a989d`, all in one docstring of `Suggested.lean`. The docstring of `Oq.comulFree_rel` now states the `cross` case for the coproduct at `n = 2` correctly, and the equation it gives was recomputed and holds. The previous review had no finding; its one small correction is repaired. There are no findings, no small corrections and no format notes; the three facts for the human reviewers stand as before.

## Previous findings

- C01 (the previous review had no finding R01; this was its only remark) — repaired: "write `a, b, c, d` for the README's `x_(1,1), x_(1,2), x_(2,1), x_(2,2)`; the `cross` case is then `Δ(d) Δ(a) = Δ(a) Δ(d) − (q − q⁻¹) Δ(c) Δ(b)` in `O_q(2) ⊗ O_q(2)`". The reference to §3.2 is gone.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| docstring of `Oq.comulFree_rel`, `cross` at `n = 2` against `OqRel.cross` | `Fin 2`: `i = j = 1`, `k = l = 0`, the only instance with `k < i`, `l < j` | constructor gives `ι(1,1) ι(0,0) ~ ι(0,0) ι(1,1) − (q − q⁻¹) ι(1,0) ι(0,1)`, i.e. `da = ad − (q − q⁻¹) cb`; README §3.1 Check for `n = 2` says the same | docstring matches Lean and README | none |
| `Oq.comulFree_rel`, `cross` case, `n = 2` | `Δ(d)Δ(a) − Δ(a)Δ(d) + hΔ(c)Δ(b)`, `h = q − q⁻¹`, reduced with `ac = q ca`, `ba = q⁻¹ab`, `bd = q db`, `dc = q⁻¹cd`, `bc = cb` | coefficients: `ca⊗ab`: `q⁻¹ − q + h = 0`; `db⊗cd`: `q⁻¹ − q + h = 0`; `cb⊗cb`: `(1 + h²) − 1 − h² = 0`; `ad⊗ad`: `1 − 1`; `ad⊗cb`, `cb⊗ad`: `−h + h` | true | none |

The rows of the previous review, of `92a989d`, stand for every statement the change does not touch.

The changed passage is a docstring in `Suggested.lean`; it cites no other roadmap, so there is no table of supplier citations for this round.

- Source locators checked against the text: none this round; the changed docstring cites only Brundan's (3-5), read in the previous review, and its equation was derived from the relation, not taken from a source.
- Library declarations opened: none new; the docstring was checked against the constructor `OqRel.cross` and `Oq.comulFree` in the same file.
- Cross-roadmap citations resolved: none in the changed passage; the citation check lists nothing unresolved.
- Elaboration: `Suggested.lean` elaborates with eight `sorry` warnings (`eraseZero_flip`, `eraseZero_eraseZero`, `Oq.comulFree_rel`, `Oq.counitFree_rel`, `Oq.comul_coassoc`, the two basis theorems, `jimboTrace_one_colour`) and no other message. No statement changed, so no signature changed; no `set_option`.
- Automatic checks: all pass; the targeted build passes. Dependency check: `depcheck: 41 roadmaps, 138 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- No file outside the roadmap folder is changed.
- The pull request's title and description agree with this head: the change alters a docstring only, and nothing the description says about `Suggested.lean` depends on it.

Overlap check: read SpidersAndWebs, TwoKacMoodyAlgebras and EquivariantGlNLinkHomology on main, as in the previous review; the change adds no object; nothing shared beyond the upward `gl_N` web category, which stays with SpidersAndWebs §6.1 and is cited from §5.2. The overlap facts list no dropped id and no other open pull request changing this roadmap.

Source independence: changed passages only; 1 passage (the docstring) compared with the README's relation (3-5) and its `n = 2` Check, no source text reopened, since the equation is forced by the relation; largest share Brundan, 67 of 122 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again. The published version of Brundan could not be read.

Research link: Layers 1–5 state the web presentation theorems of Cautis–Kamnitzer–Morrison (2014), Tubbenhauer–Vaz–Wedrich (2017), Elias (2015) and Brundan (2025) integrally for `gl(N)`; Layer 6 gives the coloured `gl(N)` link invariants and HOMFLYPT specializations that functorial `gl(N)` link homology decategorifies to. Rests on the README's sources, as read in the first review.

Scope: mainstream mathematics — Cautis–Kamnitzer–Morrison, Math. Ann. 360 (2014); Tubbenhauer–Vaz–Wedrich, Algebr. Geom. Topol. 17 (2017); Brundan, Pacific J. Math. 336 (2025); Lacabanne–Tubbenhauer–Vaz, J. Comb. Algebra 7 (2023), which asserts the integral planar theorem. Venues verified from the publishers' DOI records. Elias is a preprint, used beside these.

## Not verifiable

- Brundan, published version (Pacific J. Math. 336): not readable legally; the hyphenated equation numbers and page numbers of the published version were not checked.
- The items of the earlier reviews stand: the equation-number shift between arXiv v4 and the published Brundan, the page numbers of Lacabanne–Tubbenhauer–Vaz, and the sources cited through Brundan, TVW or LTV.

## Source issues

- none

## For the human reviewers

- Not tested: Brundan's paper carries 67 of the README's 122 source locators. Its published text could not be read; wording and arrangement were compared with arXiv v4 only.
- Licence: [Baumann] is an unpublished preprint on its author's page, used as a dictionary of conventions in §3.6. [WW] (arXiv:2610.29748) is a preprint, cited once in *Scope and ownership*.
- Scope: the README ends with a `## Contributors` section naming three people, one of them a coauthor of the refereed source [TVW], and the description asks for expert review of Layer 3 and of §4.3.
