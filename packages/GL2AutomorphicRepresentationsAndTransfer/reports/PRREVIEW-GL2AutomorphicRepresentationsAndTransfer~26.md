# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at ad23f86)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `70e094a`. The one finding of the previous review is repaired: R17.3.13 now takes its field of rationality and its split-place models from AutomorphicFormsOnReductiveGroups §5.7, and the new step of its route (rational averaging onto the newvector line) was recomputed and holds. The two small corrections and two format notes are repaired as well. No finding, no small correction and no format note remains; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: R17.3.13 defines `Q(π′_f)` as §5.7's `rationalityField`, takes the split-place model from `localExactDescent` at n=2, compares D=M₂(F) with `glFinitePart_exactDescent`, and names §5.7 on its *Needs:* line and under the supplier contracts.
- C01 — repaired: R16.2.15 has a Source line, [jl70-ubc] §2, Proposition 2.9, p. 20, and Theorem 2.13, p. 28 (UBC retypeset pagination); both read again at those places.
- C02 — repaired: the route of R16.2.15 says the Kirillov map is the construction AL.2.2 uses in its newvector proofs, and AL.2.2 is on the *Needs:* line.
- N01 — repaired: `dim π^{GL₂(O)}=1` in R16.3.11 and `ψ_{K_q}` in R17.4.18 are in code spans.
- N02 — repaired: the three spans of R16.6.7 (`π_alg=Π⊗|det|_f^{−(k−2)/2}`, `K₁^{pt}`) are in code spans.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R17.3.13 split clause: model = `localExactDescent` model extended to L, spanned by translates of a newvector | K′⊂K₁(p_v^c) fixing v; unramified principal series; χ_v∘det, χ_v²=1 | average has coefficients 1/[K₁:K′]∈ℚ, so e_K preserves V_L and (V_L)^K⊗ℂ=(π′_v)^K, a line; c=0 gives spherical line; Q(χ_v∘det)=ℚ, model ℚ⊗L=L | holds | none |
| R17.3.13 route: span of translates is the whole model | W⊂V_L nonzero stable L-subspace | W⊗ℂ nonzero stable in irreducible π′_v, so W⊗ℂ=π′_v and dim-wise W=V_L | holds | none |
| R17.3.13 third Check, D=M₂(F) | §5.7 compositum against route's first sentence | §5.7: Q(π_f)=compositum of Q(π_v); route: Q(π′_v)⊂Q(π′_f); both models unique up to ℂ×, so homothetic | agree | none |
| R17.3.13 ramified clause after the reordering of the route | D_v=K_v⊕K_v j, b≠0 | t/t̄=−b̄/b has norm 1, so t(a+bj)t⁻¹=a+(t/t̄)bj=a−b̄j; text otherwise unchanged | holds | none |
| R16.2.15 (statement unchanged; route and Needs changed) | AL.2.2 at this head; direction of the edge | AL.2.2 builds the Kirillov model "in the proof of the existence and dimension statements"; AL cites this roadmap only as a consumer, so no cycle | consistent | none |
| Supplier-contract paragraph on §5.7 | §5.7 at this head, three declarations | fixed field of the isomorphism stabilizer; model over the rationality field unique up to complex homothety for `GL_n(F_v)`; finite-adelic GLₙ with compositum field: each as the paragraph says | matches | none |

The rows of the previous review for untouched statements stand as in that review, of `70e094a`.

- Source locators checked against the text: 2 (jl70-ubc Proposition 2.9, printed p. 20, line 1407; Theorem 2.13, printed p. 28, line 1992).
- Supplier sections opened at this head: AutomorphicFormsOnReductiveGroups §5.7 (`rationalityField`, `localExactDescent`, `glFinitePart_exactDescent`); AutomorphicLFunctionsAndLocalFactors AL.2.2 (Kirillov construction, its *Needs:* lines and Source line).
- Cross-roadmap citations resolved: the two new supplier citations (§5.7, AL.2.2); HodgeClassesForJacquetLanglands's citations of R17.3.13 still match its statement (existence of the L-model, the character line of one-dimensional split components).
- Dependency check: `depcheck: 37 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` exits 0 with 19 `sorry` warnings and nothing else; the file is unchanged since `70e094a`, and no Lean statement is touched by the diff.
- Automatic checks: all passed at this head. Files changed outside the folder since `70e094a`: 17 READMEs, each in one of the pull request's own roadmap folders.
- Seeded sample: none of the 13 targets lies in a changed passage. Pull-request text: its table still lists the seven units of this roadmap, and its note that the torus-fixed vector of R17.3.13 rests on the cited sources agrees with the route at this head; both suppliers named by the repair were suppliers of this roadmap before, so no supplier is added.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 states it and now cites AL.2.2), the rationality field and GL₂ exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, now cited by R17.3.13), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18).

Source independence: changed passages only; 3 passages compared with 2 sources (the new Source line and route sentence of R16.2.15 against jl70-ubc Proposition 2.9 and Theorem 2.13; the rewritten split-place clause and route of R17.3.13 against wal85 Lemmas I.2.1–I.2.2 as read in the previous review), none shared; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the statement was checked against wal85 alone in the previous review, and the citation is unchanged.

## Source issues

- none

## For the human reviewers

- none
