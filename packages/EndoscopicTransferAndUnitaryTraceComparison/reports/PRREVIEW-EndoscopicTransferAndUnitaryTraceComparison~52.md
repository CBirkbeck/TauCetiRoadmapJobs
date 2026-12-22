# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. The generic-newform and `GL₂`-newvector citations in §10.16, the ownership section and the supplier contracts now name the sections that state those theorems, and the description now says that some supplier summaries still cite whole layers. Nothing is left for a human to decide in this folder.

## Previous findings

- C01 — repaired: §10.16 cites “§AL.3.3.5 (**Generic finite-place newforms**) and §AL.2.2.4 (**GL₂ newvectors**)”; the description now says “Some supplier summaries still cite whole layers”, which covers the entry at line 5830.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.16, least `c` with a one-dimensional `K₁(c)`-fixed space | Steinberg of `GL₂`, `ψ` of conductor O | AL.2.2.4 with c=1: dimensions 0, 1 at levels 0, 1; epsilon monomial `−q^{1/2−s}`, exponent 1 | c=1 on both sides | none |
| §10.16, same | generic unramified principal series of `GL₂` | c=0: dimension max(0,0−0+1)=1 at level 0; epsilon factor 1, exponent 0 | agree | none |
| §10.16, genericity is needed | `χ∘det` on `GL₂`, `χ` ramified | `diag(u,1)∈K₁(m)` acts by `χ(u)≠1`: dimension 0 at every m, so no `c` | hypothesis “generic” present | none |
| §10.16, `K`-type of multiplicity one | Steinberg of `GL₂`, level 1 | Σ m_τ·dim τ^{K₁(1)} = 1 forces one τ with m_τ=1 (the q-dimensional Steinberg type) | agree | none |
| Ownership and contract entries for newforms | n=1, 2, 3 | AL.3.3.5 covers every n≥1, taking n=2 from AL.2.2; the entries say “all-rank”, with AL.2.2.4 “for rank two” | agree | none |

The rows of untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.16; ownership section; supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.3.5 | yes | yes | Least level, fixed line, vanishing below it, epsilon conductor, for irreducible generic representations |
| §10.16; ownership section | AutomorphicLFunctionsAndLocalFactors §AL.2.2.4 | yes | yes | Casselman's dimension formula for `GL₂` |
| §10.16 | SmoothRepresentationsOfLocalGroups §SR.2.3 | yes | yes | Whittaker functionals; needs line unchanged |
| §10.16 | SmoothRepresentationsOfLocalGroups §SR.3.1 | yes | yes | Cuspidal support and finite length; needs line unchanged |

- Source locators checked in §10.16: Scholze, Corollary 11.5 and proof, p. 30; Bernstein–Zelevinsky, Theorem 5.16 and §5.18, p. 50, with 5.15 on pp. 48–50; Jacquet's correction, Theorem 1, p. 517, and Remark 1, p. 523. None of the fifteen seeded targets lies in a changed passage.
- Supplier sections opened: four, on main; AL.3.3.5 and AL.2.2.4 also at this head, where their text is the same as at `7ae4c71`. Both ids are also present at the head of #3027.
- Library declarations opened: 0; the change touches no library citation and no Lean declaration, and `Suggested.lean` declares nothing.
- Automatic checks: the worker reports that all passed. Run again here: `depcheck: 73 roadmaps, 288 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`; citation-sign check, 0 problems.
- Elaboration: `lake env lean` on TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean exited 0 with no output.
- Scope of edits: four README lines replaced; no section, target, source or Lean change. The files the pull request changes outside this folder are its other listed folders and its fingerprint record. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: the earlier scope readings of IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII and AutomorphicGaloisRepresentationsPartII stand; this change adds no owned object and drops no id. The description states the merge order with #3027, whose head conflicts in this README.

Source independence: changed passages only; the changed prose of §10.16 compared with 2 sources (Scholze, Corollary 11.5; Bernstein–Zelevinsky, 5.15–5.18), no wording shared. No layer was added, removed or reordered, so the earlier assessment of the arrangement stands.

Research link: the roadmap states the fundamental lemma by Ngô's method (Ngô 2010; Laumon–Ngô 2008), smooth transfer (Waldspurger 2006), stable trace formulas for unitary groups and Igusa varieties (Shin 2010, 2011) and unitary packets (Kaletha–Mínguez–Shin–White 2014); from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them, not opened again here: Ngô, Publ. Math. IHÉS 111 (2010); Laumon–Ngô, Ann. of Math. 168 (2008); Shin, Ann. of Math. 173 (2011); Arthur–Clozel, Princeton University Press 1989.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time), so the kind recorded for this folder was not checked.
- The conflict with #3027 is taken from the overlap report; no trial merge was made.

## Source issues

- none

## For the human reviewers

- none
