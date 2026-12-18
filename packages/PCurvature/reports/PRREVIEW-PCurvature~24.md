# Review of PCurvature (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `cb36662`. The one added sentence, naming K3Surfaces §0.2 in *Downstream consumers*, was checked against K3Surfaces §0.2 on `main`, which takes PCurvature §§0.1–0.3 for the restricted structure on vector fields; it is true, and with no finding the folder is accepted. Three small corrections, none blocking: the consumer paragraph still leaves out DiophantineApproximationAndTranscendence §5.8, and in untouched text the README's supplier paragraph denies, and `Suggested.lean` restates with `sorry`, what the pinned Tau Ceti now proves of Layers 0–2. Nothing is left for a human to decide.

## C01 — *Downstream consumers* still leaves out DiophantineApproximationAndTranscendence §5.8, which is on `main` and uses §§1.1 and 1.3–1.5

With K3Surfaces added, a reader takes the paragraph as the list of the roadmaps on `main` that use this one. The *Needs* line of DiophantineApproximationAndTranscendence §5.8 cites "PCurvature §§1.1, 1.3–1.5": its statement uses the nilpotent `p`-curvature of the reductions of a system satisfying Galochkin's condition (§§1.1, 1.5), and its route uses §1.4 for the dual connection and §1.3 to identify the `p`-curvature with the reduction of `−G_p`. One sentence after the K3Surfaces sentence (lines 639–640) would complete it, for example: "DiophantineApproximationAndTranscendence §5.8 uses 1.1 and 1.3–1.5 for the nilpotent `p`-curvature of the reductions of a system satisfying Galochkin's condition."

## C02 — Untouched text: README, *Exact supplier contracts* (lines 739, 753 and 780), says that neither pin has restricted Lie algebras, Jacobson's formula, the `p`-th power of a derivation, connections or the `p`-curvature; the pinned Tau Ceti has all five

The paragraph names Mathlib `f6090c70` and Tau Ceti `358314d4`; the pins of this head are Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`. At that Tau Ceti pin, each opened:

- §0.1: `TauCeti.LieAlgebra.jacobsonLie` and `TauCeti.LieAlgebra.add_pow_eq_jacobson` (`TauCeti/Algebra/Lie/Restricted/Jacobson.lean`).
- §0.2: `TauCeti.RestrictedLieAlgebra` (`TauCeti/Algebra/Lie/Restricted/Basic.lean`).
- §0.3: `Derivation.iterate_leibniz`, `Derivation.pPow`, `Derivation.pPow_smul`, `Derivation.ad_pPow`, `Derivation.pPow_add`, `Derivation.instRestrictedLieAlgebra`, `Derivation.pPow_baseChange` and `Derivation.pPow_extendOfIsLocalization` (`TauCeti/RingTheory/Derivation/PPow.lean`).
- §0.4: `Derivation.lie_mulLeft` (`TauCeti/RingTheory/Derivation/FirstOrder.lean`).
- §§1.1–1.2: the carrier `TauCeti.ModuleConnection` (`TauCeti/RingTheory/Connection/Basic.lean`) with its `evalDerivation` (`Connection/Evaluation.lean`), `TauCeti.ModuleConnection.pCurvature` and `pCurvature_smul` (`TauCeti/RingTheory/Derivation/PCurvature/Basic.lean`), and `IsFlat.pCurvature_add` (`PCurvature/Flat.lean`).
- §§1.4 and 2.3: `Derivation.rankOne_pCurvature_eq` and `Derivation.exists_unit_horizontal_iff` (`PCurvature/RankOne.lean`).

A reader who believes the sentence would plan this work again. These are the roadmap's own items, so nothing is deleted: in a separate pull request, update the two revisions, remove the sentence, and give each realised item an `*In Tau Ceti:*` line naming its declarations, its statement kept.

## C03 — Untouched text: `Suggested.lean` restates with `sorry` statements that the pinned Tau Ceti proves, and its docstring says that no connection carrier is declared at the pins

Of the file's eleven `sorry` theorems, seven are proved at the pin in the files listed under C02: `add_pow_eq_jacobson`, `iterate_leibniz`, `pPow_smul`, `ad_pPow`, `pPow_add`, `rankOne_pCurvature_eq` (the pin's statement for general `a`, `b`, here at `a = ω D`, `b = ω (pPow p D)`) and `exists_unit_horizontal_iff` (the pin writes `D.pPow p = 0` for the file's `∀ y, D^[p] y = 0`); the class `RestrictedLieAlgebra`, `jacobsonLie`, `pPow` and the restricted instance on derivations are the pin's as well. A roadmap on `main` does not restate in `Suggested.lean` what its library proves, so these would leave the file while the README keeps the items (C02). The module docstring says that 1.1–1.3, 1.5 and 2.1–2.2 lack a connection carrier and an evaluation on derivations, "neither of which is declared at the pins"; `TauCeti.ModuleConnection` and `ModuleConnection.evalDerivation` are declared. The docstring should say so, and the separate pull request would then decide whether to state the open headlines, Cartier descent (2.1) above all, on that carrier.

## Previous findings

- The previous review had no finding.
- Its C01 (DiophantineApproximationAndTranscendence §5.8 not named) is not repaired: the paragraph is unchanged since that head. Raised again as C01.
- Its C02 and C03 lie in untouched text and are raised again as C02 and C03.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| Added sentence: K3Surfaces §0.2 uses 0.1–0.3 | K3Surfaces README on `main`: §0.2 *Needs* line and supplier table row | *Needs*: "PCurvature §§0.1–0.3 for the restricted structure on vector fields"; row takes §0.1 Jacobson, §0.2 class, §0.3 `pPow` laws and localization | true | none |
| 0.1 Jacobson (cited by the sentence), `p = 2` | `a`, `b` in a ring of characteristic 2 | `(a+b)² − a² − b² = ab + ba`; `[b,a] = ba − ab = ba + ab` | agrees | none |
| 0.3 Hochschild `pPow_smul` | `a = x`, `D = d/dx` on `𝔽_p[x]`, on `xⁿ` | left `(x∂)^p xⁿ = n^p xⁿ = n xⁿ`; right `x^p·0 + (x∂)^{p−1}(x)·∂ = x∂`, gives `n xⁿ` | agrees | none |
| 0.3 `pPow(d/dx) = 0` | `xⁿ` | `∂^p xⁿ = n(n−1)⋯(n−p+1) x^{n−p}`, `p` consecutive integers, `≡ 0` | `0` | none |
| 0.3 `ad_pPow` | `D = x∂`, `E = ∂`, `p` odd; `p = 2` | `[pPow D, E] = [x∂, ∂] = −∂`; `(ad D)^p E = (−1)^p ∂ = −∂`; `p = 2`: `∂ = −∂` | agrees | none |
| 0.3 `pPow_add`, `p = 2` | `D = ∂`, `E = x∂` on `𝔽_2[x]` | left `pPow((1+x)∂) = (1+x)·∂(1+x)·∂ = (1+x)∂`; right `0 + x∂ + [x∂, ∂] = x∂ + ∂` | agrees | none |
| 0.3 remark on Katz (5.3.0) | `g = x`, `D = d/dx`, `p = 3` | printed form: `x·D²(x²)·D = 2x∂ = −x∂`; true `(x∂)³ = x∂` | README's remark right; source issue below | none |
| C01: DiophantineApproximationAndTranscendence §5.8 | its README on `main` | *Needs*: `PCurvature §§1.1, 1.3–1.5`; route cites §1.4, §1.3; statement §§1.1, 1.5 | consumer not listed | C01 |
| C02/C03: pin proves 0.1–0.3, 1.4, 2.3 | Tau Ceti `f98bd9c3`, nine files | `Derivation.pPow_smul`, `rankOne_pCurvature_eq`, `exists_unit_horizontal_iff` read with their statements | proved at the pin | C02, C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (added sentence) | K3Surfaces §0.2 | yes, on `main` | yes: its *Needs* line and supplier row take §§0.1–0.3 for the restricted structure on vector fields | a consumer pointer, not a supplier citation |
| Downstream consumers (line rewrapped, words unchanged) | GaussManinAndKatzPCurvature | yes, on `main` and at this head | yes: *From PCurvature* lists §§1.1–1.3, 1.5, 2.0–2.2; it also cites §§0.3, 1.4 | a consumer pointer |

Downstream use: K3Surfaces §0.2's restricted Lie algebra of vector fields in characteristic `p`, 5 clauses: Jacobson's polynomial and its vanishing on commuting elements → §0.1; the class and restricted subalgebras → §0.2; the iterate as a derivation with scalar, `ad` and additivity laws → §0.3; Hochschild's formula → §0.3; compatibility with localization → §0.3.

- Folder change: 5 lines of `README.md`, one paragraph; no heading, layer, item or Lean declaration removed, retitled or added against the merge base. Since the head the previous review read, the folder is unchanged.
- Source locators: the changed passage cites no source. Katz 1970, §5, pp. 191–193 ((5.2.4)–(5.2.8), Proposition (5.3), (5.4.0)–(5.4.2)) was opened on the Numdam text for the sign of (5.3.0). The sampled targets lie outside the changed and affected text and were not checked again.
- Library declarations opened at the pins: 19, in 9 Tau Ceti files (C02, C03).
- Cross-roadmap citations resolved: 4 (K3Surfaces §0.2 and DiophantineApproximationAndTranscendence §5.8 on `main`; GaussManinAndKatzPCurvature's contract on `main` and at this head). GroupSchemesOverABase names Layer 0 as the owner of restricted Lie algebras in its scope text and cites no section in a *Needs* line.
- Dependency check, run for this review: `depcheck: 40 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed in the worker's run.
- Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean` (unchanged): 11 `sorry` warnings and nothing else.
- Another open pull request, which marks the core roadmaps' metadata, changes this folder and merges cleanly with this head.

Overlap check: read AlgebraicFoliations (open) and GaussManinAndKatzPCurvature (on `main`); the third list is empty. AlgebraicFoliations cites the restricted `p`-th power of vector fields from PCurvature §§0.2–0.3 and K3Surfaces §0.2 and owns none of it; GaussManinAndKatzPCurvature owns the scheme-level globalization and cites the affine theory here. No object has two owners.

Source independence: changed passages only; 1 passage compared (the added consumer sentence), which cites no source, none shared; the arrangement was not compared, since no layer is added, removed or reordered; largest share Katz 1970.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used there for the local monodromy theorem and in Katz 1972 for the `p`-curvature formula; Layer 4 is the rank-one Grothendieck–Katz case (Honda 1981; Bostan–Caruso–Roques 2024). Rests on the README's *Research context* and Katz 1970 as read.

Scope: mainstream mathematics — Katz 1970, Publ. Math. IHÉS 39 (1970), verified on the Numdam scan; Bostan–Caruso–Roques, Bulletin of the AMS (the arXiv record of 2304.05061 says it is to appear there; the volume and year come from the README); Jacobson 1937 and 1941, Trans. AMS, and Honda 1981, Academic Press, as the README gives them, not opened.

## Not verifiable

- Jacobson 1941 (the locator of 0.2) and Katz 1972 (*Invent. Math.* 18): not open to read; both are cited only in untouched text outside the change, and were not sought again this round.

## Source issues

- **Error** in Katz1970 at Proposition (5.3), display (5.3.0), p. 192 (also (5.3.4) and (5.4.0), p. 193): the source gives the correction term of `(gD)^p` as `+g·(ad D)^{p−1}(g^{p−1})·D`; it should carry a minus sign, that is, equal `(gD)^{p−1}(g)·D` (for `g = x`, `D = d/dx`, odd `p`, the printed form gives `−xD`, not `xD`); affects a stated result.

## For the human reviewers

- none
