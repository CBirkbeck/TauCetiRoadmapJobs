# Review of AutomorphicSpectralTheory (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `f9436a3`. Accepted, with no finding: the head applies the previous review's one small correction (the Green sum of `Suggested.lean` is now built on the pinned Tau Ceti's point-pair invariant, and §§0.35 and 0.37 name the library declarations that realise them), and the old and the new Green seed are equal for every `s`, `z`, `z′`, so `green_kernel_continuation` states what it stated before. Two small corrections (the description does not say that two `Suggested.lean` definitions left the file; six passages still cite two section ids of AutomorphicLFunctionsAndLocalFactors that no longer exist) and five format notes, three of them carried over, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that two definitions left `Suggested.lean`

A reader of the description learns of §§4.5a and 6.4a but not that this pull request now also changes the Lean file of this roadmap: `SpecialFunctions.legendre_q` and `SpecialFunctions.point_pair_invariant` are removed, `Modular.automorphic_green` is defined from `TauCeti.UpperHalfPlane.pointPairInvariant` (with the import of `TauCeti.Analysis.Complex.UpperHalfPlane.Laplacian.PointPair`), and §§0.35 and 0.37 gain `*In Tau Ceti:*` lines. The description's only sentence on the folder is "AutomorphicSpectralTheory gains §4.5a (Müller's polynomial bound on the discrete spectrum) and §6.4a (trace class on the cuspidal and discrete spectrum), with … as new suppliers".

A clause after that sentence would do, for example: "its `Suggested.lean` drops the definitions `legendre_q` and `point_pair_invariant`, which the pinned Tau Ceti has as `Complex.legendreQ` and `TauCeti.UpperHalfPlane.pointPairInvariant` (named in §§0.35 and 0.37), and `automorphic_green` is the `Γ₀(N)`-sum of the latter." The description is close to GitHub's length limit, so the clause has to be short.

## C02 — Six passages still cite AutomorphicLFunctionsAndLocalFactors AL.3.10.1 and AL.1.5.3, which that roadmap no longer has

The needs lines of §§1.10a and 6.24 now cite "AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (Curve additive analysis)", and those of §§1.25 and 1.26 cite "AnalyticNumberTheoryPartI §2.3a" for the rank-one comparison, but the text beside them keeps the old ids: "AL.3.10.1 (Curve additive analysis)" in the body of §1.10a (line 968), at line 3304 and in the supplier contracts (line 3835), and "AL.1.5.3 (Canonical rank-one comparison)" at lines 1134, 1139, 3764 and 3835. AutomorphicLFunctionsAndLocalFactors has no heading AL.3.10.1 or AL.1.5.3, on `main` or at this head (its AL.3.10 group starts at AL.3.10.10; Curve additive analysis is the heading AL.0.6.1, line 374), so a reader who follows the body of a section lands nowhere while its needs line points to the right place.

Replacing the old id by `§AL.0.6.1`, and "AutomorphicLFunctionsAndLocalFactors AL.1.5.3" by "AnalyticNumberTheoryPartI §2.3a", in those six places makes the text agree with its needs lines. All six are `main`'s text, untouched by this pull request's own change to the folder; the correction may equally go into a separate revision.

## N01 — `legendre_q` and `point_pair_invariant` are still in code font in §§0.35 and 0.37, and are now declared nowhere

"Define `legendre_q` as follows" (line 561) and "Define `point_pair_invariant` as follows" (line 591) read as names of `Suggested.lean`, which no longer has them. Prose would do ("Define the Legendre function of the second kind as follows"), the `*In Tau Ceti:*` line under each section giving the declarations.

## N02 — "Canonical rank-one comparison" is not the title of AnalyticNumberTheoryPartI §2.3a

The needs lines of §§1.25 and 1.26 cite "AnalyticNumberTheoryPartI §2.3a, Canonical rank-one comparison"; that section is headed "Hecke continuation and functional equation", and the comparison with LFunctions Layers 5–6 is its fifth bullet. "§2.3a (comparison with LFunctions Layers 5–6)" would be exact. `main`'s text.

## N03 — In §4.5a (line 2241) "there is `k`" would read better as "there is `k≥0`"

The "In particular" bound `S(1+R²+λ_τ²)^k` is derived for a nonnegative exponent; for the trivial group the sum is finite for `k=−1` too, and the dimension bound then reads `1≤(1+R²)^{−1}`, which fails.

## N04 — In the source lines of §7.0b and §7.3, "Theorem E, pp.19–20" of [BH16] would be "p.20"

In the arXiv text of [BH16] the global results and Theorem E begin on the page numbered 20 (lines 3590 and 3730). `main`'s text.

## N05 — In the needs line of §7.0a, restriction of scalars is in AdelicAlgebraicGroups §1.4, not in the sections cited

The line (3557) cites "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients"; adding §1.4 would make it exact. `main`'s text.

## Previous findings

The previous review (of `f9436a3`) had no finding. Its small correction and four format notes:

- C01 (the two special-function definitions restate Tau Ceti's) — repaired: "`1 / 2 * ∑' γ : CongruenceSubgroup.Gamma0 N, TauCeti.UpperHalfPlane.pointPairInvariant s z (γ • z')`"; §§0.35 and 0.37 keep their statements and gain `*In Tau Ceti:*` lines. The repair leaves C01 and N01 of this report.
- N01 ("there is `k`") — not repaired: "Then there is `k` with" (line 2241). Written again as N03.
- N02 ([BH16] Theorem E, pp.19–20) — not repaired: "Theorem E, pp.19–20" at lines 3590 and 3730. Written again as N04.
- N03 (restriction of scalars in §7.0a) — not repaired: "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients" (line 3557). Written again as N05.
- N04 (commit hashes in the Lean paragraph) — repaired: "The statements are expressed against the pinned Mathlib and Tau Ceti."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.25 `automorphic_green`: old seed against `pointPairInvariant` | `z=i`, `z′=2i`, `s=1`; all `s,z,z′` in Lean | old: `−2Q₀(1+1/4)=−log(2.25/0.25)=−log 9`; new: `−2Q₀(cosh d)`, `cosh d=1.25`, `−log 9`; general equality proved in a probe (`cosh_dist`, `dist_eq_norm`, `simp`) | same function | none |
| §2.24 `green_kernel_continuation` (uses the changed definition) | `N=1,2`; `N=0` | residue `−4π/vol`: `vol=π/3·index` gives `−12` (`N=1`), `−4` (`N=2`, index 3); `N=0`: index junk 0, excluded by `0<N` | statement unchanged in meaning | none |
| §0.35 `*In Tau Ceti:*` line | `s=1,2`, `t=3`; `ν=s−1` | `legendreQ_zero`: `Q₀(3)=½log 2=0.3466`; `legendreQ_one`: `Q₁(3)=3·0.3466−1=0.0397`, the README's `3/2 log2−1`; ODE coefficient `ν(ν+1)=s(s−1)`: 2 and 2 at `s=2`; exponent `−(ν+1)=−s` | the six declarations realise the item | none |
| §0.37 `*In Tau Ceti:*` line | `z=i`, `z′=2i`, `s=1`; `s=2` | `pointPairInvariant_one`: `log(1/9)` against `−2Q₀(1.25)=−log 9`; eigenvalue: library `s(1−s)=−2` for `Δ=−y²(∂ₓ²+∂ᵧ²)`, README `s(s−1)=2` for `Δ_GZ=−Δ` | consistent signs | none |
| §§0.35, 0.37 code-font names (N01) | search of `Suggested.lean` | `legendre_q`: 0 declarations; `point_pair_invariant`: 0 | names undeclared | N01 |
| §4.5a "In particular" (N03) | `k≥0`; trivial `G`, `k=−1` | `k≥0`: count `≤S(1+R²+λ_τ²)^k`; `k=−1`: `1≤(1+R²)^{−1}` fails | holds for `k≥0` | N03 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `f9436a3`.

Supplier citations of the changed needs lines, opened on `main` and at this head (the lines are `main`'s, brought in by the merge):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.10a | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes (Curve additive analysis, line 374) | yes: completion-valued adeles, residue characters, discrete cocompact diagonal of volume `q^(g−1)`, compact rational unipotent quotients | body still says AL.3.10.1 (C02) |
| §1.10a | AutomorphicLFunctionsAndLocalFactors Layer AL.0 (compact-open Fourier proof) | yes (AL.0.1, annihilators and compact-open Fourier identities, line 53) | yes: Fourier transforms of subgroup and coset indicators, inversion (AL.0.1.7–AL.0.1.13) | — |
| §1.10a | AutomorphicLFunctionsAndLocalFactors §AL.R.3 | yes (Restricted tensor realizations, line 412) | yes: restricted tensors over the curve carrier of AL.0.6.1; the rational unipotent quotients themselves are in AL.0.6.1 | — |
| §1.10a | AlgebraicCurves Layers 0–5 and 9 | yes (lines 141–636 and 1406) | yes: places, repartitions and Riemann–Roch (Layers 0, 3–5), local components (5), residues (9) | — |
| §1.10a | AdelicAlgebraicGroups §§0.1–0.3 | yes (Layer 0, restricted products of Haar measures, lines 173–259) | yes: Borel structure, compatible measures on principal pieces, products and change of normalization | — |
| §1.10a | ReductiveGroups Layer 7 | yes (structure theory, line 3093) | yes: Borel, parabolic and Levi structure of `GL_n` | — |
| §1.10a | ReductiveGroupsPartII RG2.0 and RG2.4 | yes (lines 124 and 5250) | yes: topological group of local points and integral points (RG2.0.2–RG2.0.3), Cartan and Iwasawa decompositions (RG2.4.4) | Haar itself is from AdelicAlgebraicGroups Layer 0 |
| §6.24 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: degree surjectivity, `C_K/∏O_v×≅Pic(X)` respecting degree | line 3304 still says AL.3.10.1 (C02) |
| §6.24 | SchemeAndStackFoundations §3.3 | yes (Degrees of vector bundles, Riemann–Roch and Serre duality on curves, line 6702) | yes: `χ`-defined degree, Riemann–Roch, Serre duality | — |
| §1.25 | AnalyticNumberTheoryPartI §2.3a | yes (Hecke continuation and functional equation) | yes: fifth bullet compares with LFunctions Layers 5–6 for finite-order and type-`A₀` characters | title label (N02) |
| §1.26 | AnalyticNumberTheoryPartI §2.3a | yes | yes, as for §1.25 | title label (N02) |
| §1.25 | LFunctions Layers 5–6 | yes (Layer 5, finite-order Hecke L-functions; Layer 6, Grossencharacters) | yes: the primitive completion of a finite-order character and the balanced completion of a type-`A₀` character, the two objects AnalyticNumberTheoryPartI §2.3a compares with | — |
| §1.26 | LFunctions Layers 5–6 | yes | yes, as for §1.25 | — |
| §1.25 | ArithmeticGaloisRepresentations §2.7 | yes (Local constants, line 1892; Standard-test-function evaluations, line 1958; Root-number product formula, line 2024) | yes: evaluations on the prescribed local functions; Hecke root number as a finite product | — |
| §1.26 | ArithmeticGaloisRepresentations §2.7 | yes | yes, as for §1.25 | — |
| §1.25 | AutomorphicLFunctionsAndLocalFactors Layer AL.0 | yes (Local and adelic Fourier analysis, line 51) | yes | — |
| §1.26 | AutomorphicLFunctionsAndLocalFactors Layer AL.0 | yes | yes | — |
| §1.25 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes (Rank-one local zeta integral and functional equation, line 733) | yes | — |
| §1.26 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | — |
| §1.25 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes (The global standard L-function, line 1159) | yes at `n = 1`: global zeta integral, continuation, reflected equation | — |
| §1.26 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | — |
| §1.25 | AutomorphicLFunctionsAndLocalFactors Layer AL.1 | yes (Local eigendistributions and Hecke L-functions, line 440) | yes: AL.1.1–AL.1.2 local normal forms and normalizations | — |
| §1.26 | AutomorphicLFunctionsAndLocalFactors Layer AL.1 | yes | yes | — |
| §3.6c | AutomorphicLFunctionsAndLocalFactors §AL.2.1.7 | yes (Real coefficients of unitary self-dual factors) | yes | — |
| §3.6c | AutomorphicLFunctionsAndLocalFactors Layer AL.2 (centered entire functions, paired Hadamard theorem) | yes (line 953) | yes, through the layer's own pointer: AL.2.5.1 and AL.2.5.2 are stated in AnalyticNumberTheoryPartI §§0.29, 0.29a–0.29c (`IsCenteredOrderOne`, paired factorization, positive derivatives) | — |
| §3.6c | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes (AL.3.10.14, unramified pure realization) | — |
| §4.14a | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes (Continuation and the Rankin–Selberg pole criterion) | yes: poles of `Λ(s,π_n×π_m)` for unitary cuspidal pairs | — |
| §4.14a | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes (`GLₙ` isobaric sums, line 422) | yes: isobaric sum as Langlands quotient of ordered normalized induction, over a number field | — |
| §4.14a | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes (lines 1509 and 2163) | yes: parabolic induction and Jacquet functors (SR.2.2), cuspidal support and Langlands classification (SR.3.1, SR.3.3) | — |
| §4.14a | AutomorphicFormsOnReductiveGroups §§2.1–2.4 | yes (lines 277–396) | yes: admissibility, normalized real induction, temperedness and Langlands quotients | — |
| Layer 4 Dependencies | AnalyticNumberTheoryPartI §2.1b | yes (level-one nonholomorphic Eisenstein series) | yes: decay read off the Fourier expansion | — |

- Change read: 45 lines; of these, this pull request's own are the two `*In Tau Ceti:*` lines, the Lean paragraph of the supplier contracts and `Suggested.lean`; the seven needs lines and the Layer 4 Dependencies sentence are identical to `main`'s. Against `main` the folder differs in `README.md` (52 insertions) and `Suggested.lean` only; 8 layers before and after, no heading removed.
- Source locators checked against the text: [Yu22] §§2.2.1–2.2.5 and 3.1.4–3.1.5 and Proposition 5.3.4, for the sampled §1.10a whose needs line changed: the sections and the proposition are there (Yu22 lines 366–413, 650–655, 2070); the printed pages were not compared again; no other sampled section is changed or cited by a changed line.
- Library declarations opened at the pin: `Complex.legendreQ`, `legendreQ_eq_regularizedGaussHGFun`, `legendreQ_ode`, `legendreQ_zero`, `legendreQ_one`, `add_one_mul_legendreQ_add_one` (`TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.lean`); `TauCeti.UpperHalfPlane.pointPairInvariant`, `_eq_legendreQ`, `_smul`, `_comm`, `_one`, `hyperbolicLaplacian_pointPairInvariant_left`, `_right` (`TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.lean`): all 13 exist with the statements the README gives.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 43, 73) and nothing else. The three elaborated signatures were compared with §§0.16, 2.24 and 2.25; no binder is lost.
- Other changes of the pull request: the three-dot diff against `main` has no file outside `TauCetiRoadmap/`; the files listed as changed since `f9436a3` outside the folder are `main`'s, brought in by the merge.
- Other open pull requests: #4856 conflicts in this README, #5417 merges cleanly; the description's "Shared folders" line names both for this folder. No id cited here is dropped by one, and this pull request drops none.
- Pull request text: read in full at this head (the live description); its sentence on this folder agrees with the head but leaves out the change to `Suggested.lean` (C01).

Overlap check: read AutomorphicLFunctionsAndLocalFactors (main and this head) at the sections the changed lines cite; AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups stand as read in the previous review, since the change adds no object and removes only two definitions the pinned Tau Ceti owns. Shared object as in the previous review: the polynomial count of the discrete spectrum, owner AutomorphicSpectralTheory (on main, earlier).

Source independence: changed passages only; 4 passages compared (the two `*In Tau Ceti:*` lines, the Lean paragraph, the docstring of `automorphic_green`) with 1 source ([GZ86], by its locators, uncertified) and the library file's docstrings, none shared; largest share Yu22, 63 of 310 bracketed locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: §§4.5a and 6.4a are Müller's bound on the discrete spectrum and the trace-class theorem (Müller 1989, 1998; Ji 1998), which Finis, Lapid and Müller (2011, §5.1) use for the absolute convergence of the spectral side of Arthur's trace formula, built in Layer 6. Rests on the README and [FLM11] Remark 3 and §5.1.

## Not verifiable

- [AC89] (Arthur–Clozel), Chapter I, Lemma 6.5, p.54, and Chapter II, Theorems A and B, cited in §7.3: the text is not among the sources held; untouched by this change.
- [Mül98] Corollary 0.3 and [GZ86] Chapter II, §2, (2.4)–(2.9): settled as uncertified (paywalled); the statements of §§0.35 and 0.37 were checked against the library's proved declarations instead.

Automatic checks set aside as false positives: the citation resolver reports two Lean names as found nowhere (`Modular.automorphic_green`, `Modular.green_kernel_continuation`) although `Suggested.lean` declares them inside a nested namespace, and two (`LocallySymmetric.FrankeInput`, `LocallySymmetric.realPoints_lieGroup`) that are proposed names of ArithmeticLocallySymmetricSpaces' README.

## Source issues

- none

## For the human reviewers

- none
