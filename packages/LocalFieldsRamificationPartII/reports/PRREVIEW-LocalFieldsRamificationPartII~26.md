# Review of LocalFieldsRamificationPartII (pull request #9170 at 0d7bd27)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 116 changed lines since `9fa96fc`. I checked the new §5.7 (the graded ring of a valuation, clauses (a)–(e), its route and its four Checks), the added list lines, the new Lean declaration, the two source locators, the fingerprint record and the pull request's text. The mathematics of §5.7 holds on every instance computed, and its one Lean target is not proved by the pinned libraries. Accepted; two small corrections and no format note, none blocking: the pinned Tau Ceti now has the extension of the weighted Gauss valuation to `K(X)`, which clause (e) and its contract still build by hand and call absent. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti already has the weighted Gauss valuation of `K(X)` and its uniqueness, which §5.7(e) rebuilds and the contract says is not there

A reader of the Tau Ceti contract for `Valuation.gauss` (README line 1985) is told "No extension to the rational function field and no value group is stated there". That is true of `Gauss/Valuation/Basic.lean` alone. At the pin, the sibling file `TauCeti/RingTheory/Polynomial/Gauss/Valuation/RatFunc.lean` defines `Valuation.gaussRatFunc v r : Valuation (RatFunc K) Γ₀` for a field `K` and `r : Γ₀ˣ`, as `Valuation.extendToLocalization` of `v.gauss r`, with `Valuation.gaussRatFunc_algebraMap` (its values on polynomials), `Valuation.gaussRatFunc_X`, `Valuation.gaussRatFunc_C` and `Valuation.eq_gaussRatFunc_iff` (a valuation of `K(X)` is `v.gaussRatFunc r` exactly when it restricts to `v.gauss r` on `K[X]`). So the two facts clause (e) derives before its "Prove" (lines 1466–1468: the extension exists, "and to only one") are library declarations, and an implementer who follows the text would construct them again. The value group is still stated nowhere in the library (no `valueGroup` statement in that directory), so the target stands: in a probe, the uniqueness hypothesis of the Lean statement closes from `Valuation.eq_gaussRatFunc_iff` in one line, `(u.gaussRatFunc r).valueGroup = u.valueGroup ⊔ Subgroup.zpowers r` elaborates, and neither form closes by `simp`, `rfl`, `aesop` or `exact?`.

The smallest change: in clause (e), name `Valuation.gaussRatFunc u r` as the extension and `Valuation.eq_gaussRatFunc_iff` for its uniqueness; add both, with the file, to the Tau Ceti contract and to the *Needs:* line and the Dependencies sentence; and replace the contract's last sentence by one that says only the value group is not stated. The Lean statement is correct as it is; it would read more directly as a statement about `u.gaussRatFunc r` (importing the `RatFunc` module), and the docstring's "There is exactly one such `w`" could then cite the library. The description's sentence that the extension is taken "from Mathlib's `Valuation.extendToLocalization`" would follow.

## C02 — Untouched text: README, §2.1 and the SchemeAndStackFoundations contract keep two supplier gaps inherited from main

Lines 593, 1997 and 2001 carry `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent` under "What SchemeAndStackFoundations must provide" (EGA IV 17.7.5(iv) and 17.7.7). SchemeAndStackFoundations is on main. In a separate pull request, the repair states each as a new section at the end of its Layer 1 and cites it, or states it in this roadmap. This does not block, and this pull request leaves that text alone. (The third gap of the previous review is gone: main now cites ProfiniteCohomology §11.9 for `cd_p(G_F) ≤ 1`.)

## Previous findings

The previous report had no finding (R). Its small corrections:

- C01 — not repaired: deferred (D01)
- C02 — not repaired: deferred (D02)
- C03 — not repaired: untouched text the change does not affect; two of its three gaps remain, written again as C02 ("What SchemeAndStackFoundations must provide (gap:source-side-fpqc-descent)", line 1997); the third was settled on main.

## Deferred findings

- D01 — resolved: the pull request now carries a record file under `goals/fingerprint-changes/` classifying all eight units `editorial`; the check reads it so, with no problem.
- D02 — stands

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.7(a) `gr_v B` graded domain, `sym(xy) = sym(x)sym(y)`, `k` in degree 1 | zero ring; `v(x) = 0`; `v` trivial; `B = k[t]`, `t`-adic | no valuation on the zero ring (`v(1) = 1`); `sym(x) = 0`, both sides 0; `gr = B/supp` in degree 1; `gr = k[τ]`, `τ·τ = sym(t²) ≠ 0` | holds | none |
| 5.7(b) independence of symbols lifts; `trdeg gr_v B ≤ trdeg B` | `k(t)` `t`-adic; `k(s,t) ⊂ k((t))`, `s ↦ ψ`; some `v(x_i) = 0` | `1 ≤ 1`; `1 ≤ 2`, strict; `sym(x_i) = 0` is algebraic, hypothesis fails | holds; homogeneous elements generate, so they carry the trdeg | none |
| 5.7(c) `trdeg gr_v K = rr(Γ_v) + trdeg κ_v` | trivial `v`; `t`-adic on `k(t)`; lexicographic rank 2 on `k(s,t)`; `ψ`-example | `trdeg K = 0 + trdeg K`; `1 = 1 + 0`; `2 = 2 + 0`; `1 = 1 + 0` | holds | none |
| 5.7(d) `trdeg gr_v K ≤ trdeg gr_{φ∘v} K` | `φ` = identity; `φ` trivial on `ψ`-example; rank 2 → rank 1 on `k(s,t)`; `φ` injective on `Γ_v` | `=`; `1 ≤ 2`; `2 ≤ 1 + 1`; `{v ≤ γ} = {φv ≤ φγ}` on values, empty pieces off them | holds; route uses §5.3 with `k` trivially valued in `κ_{φ∘v}` | none |
| 5.7(e) value group of `u_r` on `K(X)` is `⟨Γ_u, r⟩`; `r = u(c)` substitution | `u` trivial, `r = γ < 1`; `r = 1`; `u` `p`-adic, `r² = |p|`; `r = u(c)` | `γ^ℤ = ⟨1, γ⟩`; `Γ_u`; values `|p|^i r^j`, group `⟨r⟩ ⊋ |p|^ℤ`; `max u(a_j)u(c)^j` both sides | holds | C01 |
| Lean `valueGroup_eq_sup_zpowers_of_gauss` against 5.7(e) | hypothesis `hw` against library; one-tactic probe | `hw` ⇔ `w = u.gaussRatFunc r` (`Valuation.eq_gaussRatFunc_iff`, proved in a probe); `simp`/`rfl`/`aesop`/`exact?` leave the goal open | same generality as README (field, `r : Γ₀ˣ`); not padding | C01 |
| Checks of 5.7 | each of the four | `k[τ,τ⁻¹]`, `1 = 1 + 0`; `1 < 2`; `2 = 2 + 0` and `2 = 1 + 1` (residue field `k(t)`); `u_γ = γ^{j₀}`, ring `k[X]_(X)`, and `r = 1` trivial with ring `k(X)` | all true, each separates a wrong variant | none |
| Added list lines (Dependencies sentence, consumer entry, Mathlib and Tau Ceti contracts, ClassicalAdicEtaleCohomology sentence, References) | item by item against the *Needs:* line and the files | every name exists at the pin in the file given; consumer's §§1.2, 3.5, 3.6, 4.1 cite §5.7 at this head; no statement, instruction or gap in them | true, except the last sentence of the Tau Ceti entry, which misleads | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | ClassicalAdicEtaleCohomology §5.3 | yes, on main: "5.3 Amplitude, tame quotients and Gauss extensions" | yes: Gauss valuation `max_i |a_i|` on `K(T)` for a valuation ring, multiplicative, value group `Γ`, residue field `κ(T)` | used at weight 1 only |

- Source locators checked against the text: 2 (kkv16 definition (8), page headed 6, kkv16 line 230; Corollary 2.2, page headed 7, kkv16 lines 311–314). The source takes the weight in any ordered group containing the value group, as (e) does. The seeded sample lies wholly outside the changed and affected passages.
- Library declarations opened at the pins: Tau Ceti `Polynomial.gaussValuation`, `Polynomial.gaussValuation_mul`, `Polynomial.gaussValuation_comp_C_mul_X`, `Valuation.gauss`, `Valuation.supp_gauss` (`Gauss/Valuation/Basic.lean`: ring, monoid with zero, any radius; support for a commutative ring and `r ≠ 0`), `Valuation.gaussRatFunc`, `Valuation.eq_gaussRatFunc_iff` (`Gauss/Valuation/RatFunc.lean`); Mathlib `Valuation.map`, `Valuation.IsTrivialOn`, `Valuation.extendToLocalization`, `MonoidWithZeroHom.valueGroup`, and the files of `Polynomial` and `RatFunc`.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §5.3 on main; ResolutionInPositiveCharacteristicPartIII §§1.2, 3.5, 3.6 and 4.1 at this head.
- Automatic checks, run again: `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`; no change outside the four folders and the record file. `Suggested.lean` elaborates with twelve `sorry` warnings and nothing else; the new declaration carries all its binders in its own signature.
- Record against the merge base: no layer or item removed or renumbered; §5.7 follows §5.6 in its form (bold label) before the layer's Examples; ownership of the graded ring of a valuation searched in the pinned libraries (none) and the open roadmaps (only citations of this section).
- Fingerprints: 8 transitions (`Layer5`, `5.1`–`5.6`, `kkv16`), all recorded `editorial`; read at the base and at the head: one Dependencies sentence for the new section and two added locators, nothing more required. Agreed.
- The pull request's text: every sentence about this folder holds at this head (one section, one declaration, one import, the list lines, the fingerprint sentence); it states the collision on §5.7 with #8690 and #9181.
- Filed text: none found.

Overlap check: read DefectOfValuedFields, GaloisCharacterizationOfPadicallyClosedFields, RamificationOfCompleteDiscretelyValuedFields; nothing shared beyond this: the Gauss valuation of weight 1 is ClassicalAdicEtaleCohomology §5.3's, the weighted Gauss valuation of `K[X]` and `K(X)` is Tau Ceti's, the graded ring of a valuation is §5.7's.

Source independence: changed passages only; 3 passages compared with 1 source (clause (e), the Lean docstring and the References entry against kkv16 at definition (8) and Corollary 2.2), none shared: the source is additive and in `m` variables, the text multiplicative in one. Largest share temkin17, as before; the arrangement was not compared: no layer added, removed or reordered.

Research link: the tameness theorem and separable export are the inputs of Temkin's tame distillation (Temkin 2017, Theorem 2.6.6 and §3). §5.7(e) is Kuhlmann–Kuhlmann–Vişan 2016, Corollary 2.2, and §5.7 serves the refinement steps of ResolutionInPositiveCharacteristicPartIII. Rests on the README and on temkin17 and kkv16 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Ann. of Math. 186 (2017), read on the cached print; §5.7(e) is Kuhlmann–Kuhlmann–Vişan, J. Algebra 464 (2016), Cor. 2.2 (Crossref); (a)–(d) are the classical graded algebra of a valuation. No cited author matches the pull request's author.

## Not verifiable

- The page numbers of the Journal of Algebra print of kkv16: the text read is the authors' preprint, whose pagination the References entry says it uses.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder reported the numbering of the section added to DerivedDeRhamCohomology (0.29, not 0.28); that is another folder of this pull request, with a review of its own, and no change outside the folders the pull request owns exists.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
