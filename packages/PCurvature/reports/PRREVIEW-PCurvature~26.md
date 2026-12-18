# Review of PCurvature (pull request #7019 at 4905b70)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines added since `635f4b1`, with the pull request's title and description read against this head. The added sentence of *Downstream consumers*, naming DiophantineApproximationAndTranscendence §5.8, repairs the previous C01 and is true: that section's *Needs* line cites §§1.1 and 1.3–1.5, and the three uses the sentence names are the ones its route makes. The title and the PCurvature row of the description agree with the change. No finding; two small corrections carried over in untouched text (the supplier paragraph and `Suggested.lean` against what the pinned Tau Ceti now proves), none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README, *Exact supplier contracts* (lines 742, 756 and 783), says that neither pin has restricted Lie algebras, Jacobson's formula, the `p`-th power of a derivation, connections or the `p`-curvature; the pinned Tau Ceti has all five

The paragraph names Mathlib `f6090c70` and Tau Ceti `358314d4`; the pins of this head are Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`. At that Tau Ceti pin, opened again this round:

- §0.1: `TauCeti.LieAlgebra.add_pow_eq_jacobson` (`TauCeti/Algebra/Lie/Restricted/Jacobson.lean`).
- §0.3: `Derivation.iterate_leibniz`, `Derivation.pPow_smul`, `Derivation.ad_pPow`, `Derivation.pPow_add` (`TauCeti/RingTheory/Derivation/PPow.lean`).
- §§1.1–1.2: the carrier `TauCeti.ModuleConnection` (`TauCeti/RingTheory/Connection/Basic.lean`), its `evalDerivation` (`TauCeti/RingTheory/Connection/Evaluation.lean`) and `pCurvature` (`TauCeti/RingTheory/Derivation/PCurvature/Basic.lean`).
- §§1.4 and 2.3: `Derivation.rankOne_pCurvature_eq` and `Derivation.exists_unit_horizontal_iff` (`TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean`).

A reader who believes the sentence would plan this work again. These are the roadmap's own items, so nothing is deleted: update the two revisions, remove the sentence, and give each realised item an `*In Tau Ceti:*` line naming its declarations, its statement kept. A separate pull request is a reasonable place for it.

## C02 — Untouched text: `Suggested.lean` restates with `sorry` statements that the pinned Tau Ceti proves, and its docstring (line 35) says that no connection carrier is declared at the pins

Seven of the file's eleven `sorry` theorems are proved at the pin in the files listed under C01 (`add_pow_eq_jacobson`, `iterate_leibniz`, `pPow_smul`, `ad_pPow`, `pPow_add`, `rankOne_pCurvature_eq`, `exists_unit_horizontal_iff`). A roadmap on `main` does not restate in `Suggested.lean` what its library proves, so these would leave the file while the README keeps the items. The module docstring says of the connection carrier and its evaluation on derivations, "neither of which is declared at the pins"; `TauCeti.ModuleConnection` and `ModuleConnection.evalDerivation` are declared. The docstring should say so; whether the open headlines, Cartier descent (2.1) above all, are then stated on that carrier is the next decision.

## Previous findings

- The previous review had no finding.
- Its C01 — repaired: "DiophantineApproximationAndTranscendence §5.8 uses 1.1 and 1.3–1.5 for the matrix formula, the behaviour under duals and the nilpotence of the `p`-curvature of the reductions modulo primes of a system satisfying Galochkin's condition."
- Its C02 and C03 — not repaired (untouched text): raised again as C01 and C02.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| Added sentence: DiophantineApproximationAndTranscendence §5.8 uses 1.1, 1.3–1.5 | that README on `main` and at this head | *Needs*: "PCurvature §§1.1, 1.3–1.5"; route: reduction of `−G_p` (matrix formula, 1.4), dual connection (1.3), nilpotence (1.1, 1.5) | true | none |
| 1.4 matrix formula in rank one (cited by the sentence) | `D = d/dx`, `Γ = c/x` on `𝔽_p[x, x⁻¹]` | `Γ_k = c(c−1)⋯(c−k+1)/x^k`, so `Γ_p = (c^p − c)/x^p`; rank-one formula `c^p/x^p + (p−1)!·c/x^p = (c^p − c)/x^p` | agree | none |
| 1.4 against §5.8's Check | `y′ = (c/z)y`, connection `d − c/z` | 1.4 with `a = −c/z`: `((−c)^p + c)/z^p = (c − c^p)/z^p` (also `p = 2`); §5.8 writes `(c − c^p)·z^(−p)` | agree | none |
| 1.3 duals (cited by the sentence) | dual of `d + dx` on `𝔽_p[x]` | `Hom` formula with `N` trivial: `0 − 1 = −1`; rank-one formula with `a = −1`: `(−1)^p = −1` (`p = 2`: `1 = −1`) | agree | none |
| 1.5 nilpotence (cited by the sentence) | unipotent `Γ = [[0, x^{p−1}], [0, 0]]` | `ψ = [[0, −1], [0, 0]]`, `ψ² = 0` | exponent 2, as its Check says | none |

The rows for the untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (added sentence) | DiophantineApproximationAndTranscendence §5.8 | yes, on `main` | yes: its *Needs* line cites §§1.1, 1.3–1.5; its route cites §1.4 and §1.3, its statement nilpotence | a consumer pointer, not a supplier citation |

- Folder change since `635f4b1`: 3 lines added to one paragraph of `README.md`; no section, target, source, heading or Lean declaration added or removed. Against the merge base: 6 insertions, 2 deletions, the same paragraph; all 5 layers kept with their titles.
- Pull request's text: the title ("fifteen roadmaps") matches the 15 folders the change touches; the PCurvature row states both added sentences with the sections they name; "Nothing here changes what a target states" holds for this folder; the shared-folders line for PCurvature matches the one other open pull request that changes it, which merges cleanly. No sentence contradicted, no change left unstated.
- Source locators: the changed passage cites no source; the sampled targets lie outside it, except that it cites 1.1, 1.4 and 1.5, whose statements are unchanged; their locators were not opened again.
- Library declarations opened at the pins: 11, in 6 Tau Ceti files (C01, C02).
- Cross-roadmap citations resolved: 1 (DiophantineApproximationAndTranscendence §5.8, *Needs* line, route, Check and Dependencies sentence).
- Dependency check, run for this review: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed in the worker's run.
- Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean` (unchanged): `sorry` warnings only.

Overlap check: read AlgebraicFoliations (open) and GaussManinAndKatzPCurvature (on `main`); the third list is empty; nothing shared. AlgebraicFoliations cites the restricted `p`-th power of vector fields from here and owns none of it; GaussManinAndKatzPCurvature owns the scheme-level globalization and cites the affine theory here.

Source independence: changed passages only; 1 passage compared (the added consumer sentence), which cites no source, none shared; the arrangement was not compared, since no layer is added, removed or reordered; largest share Katz 1970.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used there for the local monodromy theorem and in Katz 1972 for the `p`-curvature formula; Layer 4 is the rank-one Grothendieck–Katz case (Honda 1981; Bostan–Caruso–Roques 2024). Rests on the README's *Research context* and Katz 1970 as read.

Scope: mainstream mathematics — Katz 1970, Publ. Math. IHÉS 39 (1970), verified on the Numdam scan; Bostan–Caruso–Roques, Bulletin of the AMS (the arXiv record of 2304.05061 says it is to appear there; the volume and year come from the README); Jacobson 1937 and 1941, Trans. AMS, and Honda 1981, Academic Press, as the README gives them, not opened.

## Not verifiable

- Jacobson 1941 (the locator of 0.2) and Katz 1972 (*Invent. Math.* 18): not open to read; both are cited only in untouched text outside the change, and were not sought again this round.

## Source issues

- **Error** in Katz1970 at Proposition (5.3), display (5.3.0), p. 192 (also (5.3.4) and (5.4.0), p. 193): the source gives the correction term of `(gD)^p` as `+g·(ad D)^{p−1}(g^{p−1})·D`; it should carry a minus sign, that is, equal `(gD)^{p−1}(g)·D` (for `g = x`, `D = d/dx`, odd `p`, the printed form gives `−xD`, not `xD`); affects a stated result.

## For the human reviewers

- none
