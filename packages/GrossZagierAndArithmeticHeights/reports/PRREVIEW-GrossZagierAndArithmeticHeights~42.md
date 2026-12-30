# Review of GrossZagierAndArithmeticHeights (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 125 lines changed since `5ec944d`: accepted, with no findings. All of the change came in with a merge of `main` (section-level citations of AutomorphicLFunctionsAndLocalFactors in the README, and the generated progress and status files); the pull request's own text in this folder is the same 33 lines as before, and the description's sentence on this folder and its recomputed counts hold at this head. There are no small corrections; one format note on text that is not the pull request's is carried. Nothing is left for a human to decide.

## N01 — Untouched text: §7 (README lines 2904, 2927 and the contract row at line 5490) writes `SerreTate.homCriterion` in code font, but nothing at the pins declares it

It is a name AbelianSchemesAndArithmeticModuli A4.10 proposes in prose, so a reader who searches the pinned libraries for it finds nothing. "The Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would make clear that it is not a declaration. Carried from the previous reviews; this pull request neither changes nor affects the passage, so it is for a separate pull request.

## Previous findings

- The previous report (of `5ec944d`) had no finding R01, R02, … and no small correction: nothing to repair.
- N01 of that report — not repaired: carried as N01 above, on text that is not the pull request's.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §6.27 Rankin absolute convergence (outline, README line 2154, changed by the merge): shift `s ↦ s − k + 1/2` from AutomorphicLFunctionsAndLocalFactors §AL.4.2.4; half-plane `Re(s) > k + 1/2` | k = 1, 2; weights of f and of the weight-one theta series | §AL.4.2.4 shift `(w₀+w₁)/2` with `w₀ = 2k−1`, `w₁ = 0`: 1/2, 3/2; README `k − 1/2`: 1/2, 3/2. Unitary `Re > 1` (§AL.3.6.4) gives `Re(s) > 3/2`, `5/2` | agree; k = 1 is Gross–Zagier's `Re(s) > 3/2` |
| §0.8 Genus-character factorization (outline, line 407): continuation cited to §AL.3.6.1 | n = m = 1, trivial pair over ℚ | §AL.3.6.1 gives poles of `Λ(s, 1×1)` at 0 and 1 and absolute convergence on `Re(s) > 1`; `ζ` has exactly these | consistent with the use (continuation from the common half-plane) |
| §0.2 `*In Tau Ceti:*` line (the pull request's own text) against the pin | q = 1, 1/2, 2 | pinned `canonicalHeightRat_tmul` gives `q²·h_x(P)`: h_x, h_x/4, 4h_x; README formula the same | agree; names found in `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.lean` |

The diff changes citations and two outlines, no statement; the rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.7, §6.22, §6.23 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, heading “Unramified local theory: `z(s, ω) = L(s, ω)z₀(s, ω)`” | yes | matched by its title and opening sentence |
| §6.7, §6.22, §6.23 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes, heading “Rank-one local zeta integral and functional equation” | yes | matched by its title and opening sentence |
| §4.4 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.4 | yes, heading “Casselman’s newvector theorem” | yes | matched by its title and opening sentence |
| §3.8, §4.6, §4.7 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes, heading “The normalized Whittaker newvector” | yes | statement read in full |
| §3.8, §4.7, §5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.4 | yes, heading “The invariant Whittaker pairing and its Fourier identity” | yes | matched by its title and opening sentence |
| §0.8, §4.3, §4.7, §5.3, §6.10, §6.26, §8.11, §8.15, §8.17, §9.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, heading “The Rankin–Selberg local L-factor” | yes | matched by its title and opening sentence |
| §0.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.1 | yes, heading “Nonarchimedean factors under normalized induction” | yes | matched by its title and opening sentence |
| §4.2, §8.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes, heading “The local Rankin–Selberg functional equation” | yes | matched by its title and opening sentence |
| §4.7, §9.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.6 | yes, heading “The unramified Rankin–Selberg test” | yes | matched by its title and opening sentence |
| §4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes, heading “The Jacquet–Shalika Satake bound” | yes | matched by its title and opening sentence |
| §4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.9 | yes, heading “Block factors and positivity of the self-pair factor” | yes | matched by its title and opening sentence |
| §4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 | yes, heading “Regularity of tempered local factors on the right half-plane” | yes | statement read in full |
| §5.6, §6.57 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.1 | yes, heading “The mirabolic Eisenstein series” | yes | matched by its title and opening sentence |
| §5.6, §6.57 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.2 | yes, heading “Continuation and residues of mirabolic Eisenstein series” | yes | matched by its title and opening sentence |
| §5.6, §6.10, §6.26 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes, heading “Global Rankin–Selberg unfolding” | yes | matched by its title and opening sentence |
| §8.11, §8.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.6 | yes, heading “Poles, functional equations and the closed boundary” | yes | matched by its title and opening sentence |
| §0.8, §5.3, §8.15, §8.20 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes, heading “Continuation and the Rankin–Selberg pole criterion” | yes | statement read in full |
| §8.3, §8.11, §8.15, §8.17, §8.20 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, heading “The global Rankin–Selberg functional equation” | yes | matched by its title and opening sentence |
| §3.8, §5.3, §5.6, §6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes, heading “Nonnegative coefficients and positive residue of the finite self-pair function” | yes | statement read in full |
| §5.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.16.1 | yes, heading “The finite Maass adjoint L-function” | yes | statement read in full |
| §5.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.16.2 | yes, heading “The Maass Fourier and Petersson normalization” | yes | matched by its title and opening sentence |
| §9.15 | AutomorphicLFunctionsAndLocalFactors §AL.4.2 | yes, heading “Weil–Deligne normalization and factor operations” | yes | matched by its title and opening sentence |
| §6.27, §8.11, §8.15 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.4 | yes, heading “The motivic versus unitary Rankin–Selberg centre” | yes | statement read in full |
| §9.7 | TauCetiRoadmap.EllipticCurves §3.4 | yes, heading "3.4 The Hasse bound" at this head | yes | the pull request's own citation, as in the previous review |
| §0.8, §6.10 | AnalyticNumberTheoryPartI §§2.8, 2.10, 2.25 | yes, headings “Partial ideal zeta series”, “Imaginary quadratic genus-character classification”, “Genus Hecke factorization” | yes | matched by title |
| §3.1 | AutomorphicLFunctionsAndLocalFactors §§AL.2.2.5, AL.1.3.1, AL.1.3.4, AL.2.1.4, AL.2.1.5 | yes, headings “The normalized Whittaker newvector”, the local ε- and γ-factors, “The local Gauss sum”, “The standard local L-factor”, “The Godement–Jacquet functional equation” | yes | matched by title; each use named on the needs line of the Whittaker bounds agrees with the heading |
| §3.1 | GL2AutomorphicRepresentationsAndTransfer R16.2.1 | yes, heading “Explicit nonarchimedean classification” | yes | matched by title |
| §3.1 | ModularCurvesPartII §§2.1, 2.2, 2.3, 4.1–4.8, 5.1, 5.2, 5.3, 7.2, 13.1, 13.7 | yes: generalized elliptic curves (2.1–2.3), cusp charts (4.1–4.8), integral coarse curves (5.1–5.3), “Weight-two cusp forms and regular differentials”, “Modular Jacobians and norms”, “Integral weight-two forms and dualizing differentials” | yes | matched by title; the parenthetical descriptions on the needs line agree with the headings |
| §3.1 | NeronModelsAndSemistableAbelianVarieties R11.1 | yes: that roadmap's introduction names its six layers R11.1–R11.6, so this is its Layer 1, “Néron models and their uniqueness” | yes | no heading carries the label R11.1 itself; untouched text |
| §3.1 | TauCetiRoadmap.SchemeAndStackFoundations §§2.20, 0.17, 0.18 | yes, headings “Relative dualising complexes and modules, Serre duality, curve comparison”, “Depth, Cohen–Macaulay modules and Serre's conditions”, “Scheme-theoretic support and Cohen–Macaulay schemes”, at this head | yes | matched by title |
| §3.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes, “Layer 1: Néron models and their uniqueness” | yes | matched by title |
| §3.8 | TauCetiRoadmap.JacobianChallenge Layers E, F | yes, “Layer E: abelian varieties”, “Layer F: Abel–Jacobi and the universal property” | yes | matched by title |
| §5.2 | AutomorphicFormsOnReductiveGroups §4.5 | yes, heading “Maass forms, the Fourier ODE and Hecke normalization”, at this head | yes | matched by title |
| §5.2 | MetaplecticAutomorphicForms Layer 7 | yes, “Layer 7: Half-integral weight, plus spaces and Shimura lifting” | yes | matched by title |
| §5.6 | AutomorphicFormsOnReductiveGroups §4.2 | yes, heading “Cuspidal globalization and actual discrete occurrences”, at this head | yes | matched by title |
| §5.6 | GL2AutomorphicRepresentationsAndTransfer R16.1/iwasawa-cartan | yes: the label that roadmap's own needs lines use for R16.1.4, “Rank-two Iwasawa and Cartan coordinates” | yes | a label, not a heading id; untouched text |
| §6.2 | AutomorphicSpectralTheory §§0.39, 0.40, 0.41, 0.42, 0.43, 0.44, 0.45 | yes: heading 0.39, “The archimedean integral `V_s(t)`, its continuation and special values”, and its bold labels 0.40–0.45 | yes | opening sentence of each label read |
| §6.7 | AutomorphicSpectralTheory §§1.25, 1.26, 1.27, 1.28, 1.29, 1.30, 2.17, 2.18 | yes: the Eisenstein series `E_s` and `E^{(D₁)}_s`, their Poisson identity, Fourier expansions and growth (1.25–1.30); “Eisenstein Fourier expansion”, “Eisenstein continuation and residues” | yes | matched by title |
| §6.10 | GL2AutomorphicRepresentationsAndTransfer R17.4, R17.5 | yes, “Layer R17.4: Cyclic, solvable and cubic base change”, “Layer R17.5: Automorphic induction and solvable Artin representations” | yes | matched by title |
| §6.10 | MetaplecticAutomorphicForms Layer 5 | yes, “Layer 5: Global theta kernels and genuine automorphic forms” | yes | matched by title |
| §8.15 | EffectiveClassNumbers §2.8 | yes, heading “Exact vanishing from a Heegner height gap”, at this head | yes | statement read in full: the class-character formula `L′(f,ψ,1) = 8π²(f,f)·ĥ_H(c_{ψ,f})/(h(K)u²√|D|)`, the elliptic form and the check `ĥ_K = 2ĥ_ℚ` |
| §8.17 | HilbertModularVarietiesAndShimuraCurves R18.1.3, R18.1.4 | yes, headings “Canonical quaternionic curve and uniformization”, “Quaternionic central kernel and small levels” | yes | matched by title |
| §8.20 | TauCetiRoadmap.ModularForms §8.2 | yes, heading “Galois stability and rational Hecke algebras” | yes | statement read in full: the unique Galois conjugate newform with coefficients `σ(aₙ(f))` |
| §8.20 | ModularSymbolsPadicLFunctions Layer 1 | yes, “Layer 1: periods, critical values and `p`-stabilisation” | yes | matched by title |
| §9.15 | GL2AutomorphicRepresentationsAndTransfer R17.4/local-compatibility | yes: the label that roadmap uses for R17.4.3, “All-place compatibility of cyclic base change” | yes | a label, not a heading id; untouched text |
| §9.15 | TauCetiRoadmap.PadicMeasuresIwasawaAlgebras §1.6, Layer 1 | yes, heading “Moments and characters of unit measures”; “Layer 1: completed group rings and convolution” | yes | matched by title |

- Change since `5ec944d`: README 80 lines, `PROGRESS.md` 7, `STATUS.md` 38, all identical to `main` at the merge base `47be388` except the pull request's own 33 lines (README 8, `Suggested.lean` 25), which did not change. 0 headings, layers, sources or targets added or removed.
- Cross-roadmap citations resolved: 28 distinct ids of AutomorphicLFunctionsAndLocalFactors in the changed lines, each a heading of that roadmap at this head (its README is identical to `main`'s), except §AL.0.2, which its paragraph "Identifiers owned elsewhere" maps to AnalyticNumberTheoryPartII §5.3g. Six statements read in full; the rest matched by title and opening sentence. The citations of the other suppliers on the needs lines of the changed sections (14 roadmaps) were resolved against this head as well: every cited section or layer exists; two statements read in full.
- Library declarations opened at the pin: `canonicalHeightRat_tmul`, `canonicalHeightRat_exists_unique`, `neronTatePairingRat` in `CanonicalHeight/Rational.lean`. The Mathlib names the merge adds to §6.2's needs (`mellin`, `mellin_hasDerivAt_of_isBigO_rpow`) were not opened.
- Source locators checked against the text: 0. The seeded sample (2.5, 2.9, 3.3, 6.1, 6.8, 6.40, 6.51, 6.64, 6.71, 6.77, 7.14, 7.48, 7.85, 7.88, 9.3) has no target in a changed passage.
- Pull request text: "`Suggested.lean` drops its one theorem, which the pin proves, and declares nothing; §0.2 names the pinned declarations" holds. Counts recomputed: 91 READMEs and 15 `Suggested.lean` files changed against `main`, plus the classification file and nothing else; the record has 2422 editorial and 48 strengthened entries, 2470 in 86 roadmaps. All as the description states.
- Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, RankOneConverse, MetaplecticAutomorphicForms, RationalTwoTorsionTwoConverse; nothing shared in the pull request's text. No cited id is dropped or defined only by an open revision; this pull request drops no id of the roadmap; the one other open pull request that changes this folder merges cleanly with this one.
- Automatic checks at this head all pass. Dependency check: `depcheck: 169 roadmaps, 1204 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with no message (it declares nothing). `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Source independence: changed passages only; the lines changed since `5ec944d` are citations of another roadmap's sections, two outline sentences and generated files, with no source locator added, so 0 passages were compared with 0 sources, none shared. Largest share gz86, as in the previous review. Contents not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds the Gross–Zagier formula on modular curves (Gross–Zagier 1986) and on quaternionic Shimura curves (Yuan–Zhang–Zhang 2013), the explicit forms of Cai–Shu–Tian 2014, and the weight-two anticyclotomic p-adic formulas of Bertolini–Darmon–Prasanna 2013 and Brooks 2015 used by Jetchev–Skinner–Wan 2015; this rests on the README's summary and references.

Scope: mainstream mathematics — number theory; headlines in Gross–Zagier, Invent. Math. 84 (1986), Bertolini–Darmon–Prasanna, Duke Math. J. (2013), Brooks, IMRN 2015 no. 12 (venues read on the texts' first pages); Yuan–Zhang–Zhang, Annals of Math. Studies 184, Princeton 2013 (from the README's reference, text not held). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made at this head, so the kind the record gives this folder's two changed sections (editorial) was not checked.
- Yuan–Zhang–Zhang's book is cited by locator only (no text held), so its venue in the `Scope:` line is the README's own reference entry.

## Source issues

- none

## For the human reviewers

- none
