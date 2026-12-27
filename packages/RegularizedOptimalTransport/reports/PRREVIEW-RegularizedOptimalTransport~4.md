# Review of RegularizedOptimalTransport (pull request #9345 at 2e3d8a2)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and the pull request's title and description, read here against the head, say nothing the head contradicts and leave out no change a reader must know of. No finding; one small correction and one format note are carried over, neither blocking. The two earlier questions for the human reviewers (ownership of the signed-cost lemmas, the preprint-based layers) remain.

## C01 — The non-absolutely-continuous penalty target only unfolds its definition

In `TauCetiRoadmap/RegularizedOptimalTransport/Suggested.lean`, `densityPenalty_of_not_absolutelyContinuous` (line 466) states that the penalty is `∞` when `π` is not absolutely continuous with respect to `P`; the definition of `densityPenalty` (line 89) is an `if π ≪ P then … else ∞`, so the statement is the definition's second branch and asks an implementer for nothing (the previous review closed it with `simp [densityPenalty, hπ]`; the file is byte-identical). If it is kept as a sanity check, its docstring could say so; otherwise the README's §0.2 already carries the fact.

## N01 — The acceptance file imports another roadmap's module

`TauCetiRoadmap/RegularizedOptimalTransport/Suggested.lean`, line 23, imports `TauCetiRoadmap.FirstOrderOptimization.Suggested` for `LipschitzSmoothWith` and `gradientDescent`. The description and README §§9.1 and 9.4 say so openly and the file builds, but the form asked of the file is imports of Mathlib and Tau Ceti modules only; the statements of §§9.1 and 9.4 that need those two carriers would then be named in the module docstring as not statable at the pins. The header also has a bare `import Mathlib`.

## Previous findings

- C01 — not repaired: `densityPenalty_of_not_absolutelyContinuous` stands at line 466 of the unchanged file; carried as C01 above.
- C02 — repaired: the description now reads “FDivergencesAndStatisticalInformation (on main, merged in #9236) … The roadmap consumes FDivergencesAndStatisticalInformation on main”; that folder is on main.
- N01 — not repaired: line 23 still imports `TauCetiRoadmap.FirstOrderOptimization.Suggested`; carried as N01 above.

(The previous report had no finding R01, R02, ….)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §9.5 quadratic transform, closed form (named in the description) | μ uniform on {0,1}, φ=0, c(·,y)=(0,1), ε=1/4 | Root: ½(¼+t)₊+½(t−¾)₊=¼ gives t=¼. Sets: {0}→¼, {1}→5/4, {0,1}→½; min ¼ | root = minimum = ¼, attained at {0} | none |
| §9.5, same data, ε=1 (both points active) | as above with ε=1 | Root: ½(1+t)+½t=1 gives t=½. Sets: {0}→1, {1}→2, {0,1}→½. Sorting: G(0)=0, G(1)=½<1, k=2, T=(½+1)/1−1=½ | all three agree at ½; upper bound ∫(c−φ)dμ=½ attained, essInf=0≤½ | none |
| C01, penalty outside absolute continuity | π=δ₀, P=δ₁ | Definition's else-branch = ∞; theorem's right side = ∞ | restates the definition | nonblocking |

Rows for untouched statements stand as in the previous review, of `2e3d8a2`.

Title and description against the head (step 8), each sentence checked:

- “adds one roadmap … No other roadmap is changed”: the diff against main outside the folder is empty; the folder adds `README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.OC"`, `core = true`).
- Layers 0–7 and 8–12 as listed: the README's thirteen layer headings match, in that order and with those subjects.
- Pins “Lean v4.37.0-rc1, Tau Ceti `f98bd9c`, Mathlib `9a422c5`”: `lean-toolchain` and `lake-manifest.json` agree. “29 definitions …, 1 structure and 204 theorems, 203 of them with `sorry`”: counted 29, 1, 204 and 203.
- Suppliers: OptimalTransport (Layer 13 is its entropic layer, on main), FDivergencesAndStatisticalInformation and FirstOrderOptimization are all on main; `LipschitzSmoothWith` and `gradientDescent` occur nowhere in the pinned Tau Ceti, as the description says; the import is at line 23.
- Di Marino–Gerolin Theorems 3.4 and 4.1 and Proposition 3.8: the README explains each departure where it cites them (§2.3, §4.2, §5.3) and again under “Statements that must not enter the library”.
- The sections the description lists for close reading (§§0.1, 1.3, 2.2, 2.4, 3.2, 4.1, 5.2, 5.3, 5.5–5.7, 6.2, 9.4–9.6, 11.1–11.3, 12.2–12.6) all exist with the content named (second recovery regime and the equivalence in §5.2, Hausdorff convergence under a hypothesis in §11.2, semi-discrete variance bound in §12.4).
- The description has no summary block, and the roadmap's own headlines are its goal, so nothing is asked of one.

Counts:

- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with `sorry` warnings only.
- Automatic checks rerun at this head: no substance check fails; dependency check `depcheck: 179 roadmaps, 1066 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2ebd1c337688 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; no supplier gap; two form checks report (imports: N01; a README name: set aside below).
- Library declaration opened: `Matrix.hasGradientAt_entropicTransportValue`, `TauCeti/Data/Matrix/EntropicTransport.lean:396` at the pin.
- Change since the previous review: 0 lines in the folder, none outside; no new section, target, source or supplier citation, so no citation table is owed and no fingerprint record is required.
- Overlap data: no other open pull request changes this roadmap, drops an id it cites, or adds the same id.
- Filed text: none found.

Overlap check: read OptimalTransport, OnlineConvexOptimization, EntropyMethodAndProductConcentration (main) and ConvexAnalysisAndDuality (open and main) as in the previous review; nothing shared beyond what the roadmap cites: OptimalTransport owns couplings, Kantorovich duality and entropic transport, FirstOrderOptimization the gradient method, FDivergencesAndStatisticalInformation f-divergences.

Source independence: changed passages only — the folder changed by 0 lines, so no passage was compared this round; the pull request's description was read and contains no source passage. The previous comparisons and the arrangement audit stand (no layer added, removed or reordered).

Research link: Layers 1–5 state the theory of divergence-regularized transport of Bayraktar–Eckstein–Zhang (2025) and Eckstein–Nutz (2024); Layers 6 and 8–11 that of Nutz (2025) and González-Sanz–Nutz with coauthors (2025–2026); README references and the texts read.

Scope: mainstream mathematics — Eckstein–Nutz (Math. Oper. Res. 49, 2024), Nutz (SIAM J. Math. Anal. 57, 2025), Bayraktar–Eckstein–Zhang (Bernoulli 31, 2025); the PL, stability and sample-complexity layers rest on arXiv preprints beside them; no cited author is the pull request's author; `metadata.toml` has `topic = "math.OC"` and `core = true`, which is right for optimal transport.

## Filed text

Filed text: none found.

## Not verifiable

- The description's claims that the repository's scripts for sections, topics, ids and goals pass, and that constants were tested numerically, were not rerun here beyond the dependency and section checks above.
- The earlier limitations stand and were not reopened: the partly illegible displays of Bayraktar–Eckstein–Zhang's Theorem 3.3 and Definition 3.1, the untouched preprint constants, the sample-complexity source, and the dimension dependence in §11.3.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flags `Matrix.hasGradientAt_entropicTransportValue`, but README §3.4 and the supplier contracts cite it as Tau Ceti's theorem, which exists at the pin in `TauCeti/Data/Matrix/EntropicTransport.lean`.

## Source issues

- none

## For the human reviewers

- §§1.1 and 1.3 state lemmas about OptimalTransport's signed cost of a coupling in this roadmap; OptimalTransport is on main. The description asks whether they should move there.
- Layers 8–10 and 12 rest on 2026 arXiv preprints, read in earlier rounds by OCR where at all. The description lists the roadmap's own formulations without locator and says no specialist has reviewed them.
