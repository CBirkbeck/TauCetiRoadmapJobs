# Review of AutomorphicSpectralTheory (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 20 lines changed since `5d4d636`. The three findings of the previous review are repaired: §3.6a now takes the strip bounds, the canonical completed function and the completed tensor realization from §§AL.3.3.3 and AL.3.9.4, §3.6d takes the reciprocal identity from §AL.3.12.3, and the `*Needs:*` line of §4.15d names its supplier again; each cited section was opened at this head and states what is used. Two small corrections and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — The supplier contracts now credit §AL.0.3.1 with adelic extensions it does not state, and still omit the two sections that supply the number-field Fourier analysis

A reader who goes from the contracts to the supplier finds less than the sentence promises. The paragraph after the supplier table (line 3899) now reads "AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 supplies local Fourier analysis and vector-space adelic extensions with self-dual measures and Fourier inversion". §AL.0.3.1 is local: it defines the local Schwartz–Bruhat spaces and proves lattice duality, the self-dual measure and Fourier inversion on a finite-dimensional vector space in positive characteristic; at completions of number fields it refers to AnalyticNumberTheoryPartII §5.3g, and it states nothing adelic. The adelic vector-space theory over a number field (`V_𝔸`, Schwartz–Bruhat functions, Poisson summation) is AnalyticNumberTheoryPartII §5.3h, which §§1.25 and 1.26 already cite on their `*Needs:*` lines; over a function field it is §AL.0.6.1, cited earlier in the same paragraph.

The rest of the earlier remark stands unrepaired: the AnalyticNumberTheoryPartII row of the table (line 3835) lists only §§5.3n and 5.21w, the AnalyticNumberTheoryPartI row (line 3834) has no §0.29c, which §3.6c uses, and the AutomorphicLFunctionsAndLocalFactors row (line 3828) still says "AL.0 local Fourier/Bessel analysis and vector-space adelic extensions". Smallest change: in line 3899 write that AnalyticNumberTheoryPartII §§5.3g and 5.3h supply local Fourier analysis and its adelic vector-space extension over number fields and §AL.0.3.1 the local theory in positive characteristic; add §§5.3g–5.3h and §0.29c to their rows; and narrow the AL.0 clause of the table row to §§AL.0.1.13, AL.0.3.1, AL.0.6.1 and the Bessel transforms of AL.0.5.

## C02 — The description says whole-layer citations are replaced, but the contracts of this folder keep three

"Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses." §1.15b now cites §AL.1.3.2, but under `## Exact supplier contracts` the table row (line 3828) still cites "AL.0" whole and the paragraph after it (line 3899) cites "AL.1 supply the distribution form" and "AutomorphicLFunctionsAndLocalFactors AL.1 supplies the number-field normalization adapters". The supplier has a section for the distribution form (§AL.1.3.3), and §§1.25 and 1.26 already cite §§AL.1.2.1, AL.1.2.3, AL.1.2.4 and AL.1.6.1 for the normalizations; write those in the two clauses, or say in the description that the supplier contracts of this roadmap keep layer-level citations.

## N01 — Seven supplier lists in untouched `*Needs:*` and Dependencies lines have no section sign

For example "SmoothRepresentationsOfLocalGroups SR.2 and SR.4" in the `*Needs:*` line of §1.15b (line 1134), "ReductiveGroupsPartII RG2.0 and RG2.4" (line 999) and "ArithmeticLocallySymmetricSpaces ALS.F.1 and ALS.F.6" (line 1108); the others are in lines 185, 722, 2669 and 2862. The second id of such a list is not certain to be read as the supplier's. Writing `§§` before each list (`SmoothRepresentationsOfLocalGroups §§SR.2 and SR.4`) settles it. None of these lines changed since the previous review.

## Previous findings

- R01 — repaired: "the scalar strip-bound interface is the theorem of AutomorphicLFunctionsAndLocalFactors §AL.3.9.4"; "the canonical function of … §AL.3.9.4"; the `GL₄×GL₂` Check cites §§AL.3.3.3 and AL.3.9.4; the contracts cite §§AL.2.4.1 and AL.3.9.4.
- R02 — repaired: "§AL.3.10.15 supplies the zeta numerator and root location. Section AL.3.12.3 of the same roadmap supplies the reciprocal polynomial identity"; `*Needs:*` cites §§AL.3.10.15 and AL.3.12.3.
- R03 — repaired: the `*Needs:*` line of §4.15d ends "AutomorphicLFunctionsAndLocalFactors §AL.3.12.1 (the function-field pair Euler product)", read as one citation of that roadmap.
- C01 — partly repaired: the paragraph cites §AL.0.3.1 in place of AL.0, for more than that section states; the table rows are unchanged. Written again as C01.
- C02 — partly repaired: §1.15b cites §AL.1.3.2; the contracts keep "AL.0" and "AL.1" whole. Written again as C02.
- C03 — repaired: both `*Needs:*` lines (§2.3a, §3.6a) now end "AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 (local Rankin–Selberg factor)".
- C04 — repaired: the description's merge-order paragraph says this pull request lands before the other one that changes this README.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.15b Rank-one scattering coefficient (sample; cites §AL.1.3.2) | unramified `χ_v`, `ν(ψ)=0`; [Lan80] p.108; [Lom16] Prop. 3.1 | README `γ=ε·L(1−s,χ⁻¹)/L(s,χ)`; §AL.1.3.2 displays the same γ, `ε=1` unramified; Lan80 line 3986–3993 factors `M(η)` as `m(η)⊗R(η_v)`; Lom16 line 722–726: `C_ψ=γ(s,χ₁χ₂,ψ)` for `GL₂` | agrees | none |
| §3.6d symmetry of `q^(g(s−½))P_X(q^(−s))` against §AL.3.12.3 | `n=d=1`; `g=0`; `g=1`, `P=1−az+qz²` | `D=(2g−2)+2=2g`; `P(q^(−s))=q^(g−2gs)P(q^(s−1))`, so both sides `q^(g/2−gs)P(q^(s−1))`; `g=0`: 1; `g=1`: `qz²P(1/(qz))=qz²−az+1` | supplied by cited section | none |
| §3.6a strip bounds against §AL.3.9.4 | `GL₁` trivial self-pair (poles 0, 1); `GL₄×GL₂` | §AL.3.9.4: bounds for the completed pair function in all ranks, outside neighbourhoods of polar points; its Check names `GL₄×GL₂` with the completed tensor realization | states what is used | none |
| §3.6a `GL₄×GL₂` Check against §AL.3.3.3 | `n>m`, rank gap 2 | §AL.3.3.3: every `h·L` in the strip-bounded space is a completed projective tensor integral for `n>m`; K-finite only for `m=n, n−1` | states what is used | none |
| §§2.3a, 3.6a local factors against §AL.3.2.3 | Satake roots `(2,3)`, `β=5`; ramified quadratic `χ×χ` over `ℚ₃` | §AL.3.2.3: denominator `(1−10T)(1−15T)`; ramified pair factor `(1−3^(−s))⁻¹`, not the rootwise product 1 | states what is used | none |
| 4.15d `*Needs:*` against §AL.3.12.1 | citation reader on the head line | one citation, AutomorphicLFunctionsAndLocalFactors §AL.3.12.1 (none at `5d4d636`) | edge restored | none |
| Contracts sentence on §AL.0.3.1 | number field against positive characteristic; local against adelic | §AL.0.3.1: local spaces, positive-characteristic inversion `f̂̂(x)=f(−τx)`; no adelic statement; AnalyticNumberTheoryPartII §5.3h has `V_𝔸` and Poisson | overstated | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `5d4d636`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.15b | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 (text and needs line) | yes | yes: rank-one local zeta integral, γ and its comparison with `tateLocalConstant` | text citation is the change |
| 1.15b | SmoothRepresentationsOfLocalGroups SR.2 and SR.4 | yes (on main) | yes: induction and Jacquet functors; spherical representations | unchanged; N01 |
| 1.15b | AutomorphicFormsOnReductiveGroups §§2.1–2.4 and 3.4–3.5 | yes (on main) | yes: archimedean induction; restricted tensors and Flath factorization | unchanged |
| 1.15b | ArithmeticGaloisRepresentations §2.7 | yes (on main) | yes: local constants, standard-test-function evaluations | unchanged |
| 2.3a | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2, §AL.R.1, §AL.3.2.3 | yes | yes: local functional equation; archimedean Whittaker comparisons; local Rankin–Selberg L-factor | §AL.3.2.3 added |
| 2.3a | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes (on main) | yes | unchanged |
| 3.6a | AutomorphicLFunctionsAndLocalFactors AL.3.9.4, AL.3.9.3, AL.3.6.1, AL.3.6.2, AL.3.2.1, AL.3.3.3, AL.3.5.3, AL.R.1, AL.R.2, §AL.3.2.3 | yes | yes: data and strip bounds; niceness; continuation; functional equation; local integrals; archimedean realization; unfolding; local factor | §AL.3.2.3 added |
| 3.6a | AutomorphicLFunctionsAndLocalFactors §AL.3.9.4, §§AL.3.3.3 and AL.3.9.4 (text) | yes | yes | repairs R01 |
| 3.6a | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes (on main) | yes: automorphic forms, constant terms, cusp forms | unchanged |
| 3.6d | AutomorphicLFunctionsAndLocalFactors §§AL.3.10.15 and AL.3.12.3 | yes | yes: determinant and root location; reciprocal identity | repairs R02 |
| 4.15d | AutomorphicLFunctionsAndLocalFactors §AL.3.12.1 | yes | yes: function-field pair Euler product | repairs R03 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | in part: local, positive characteristic; not the adelic extensions | C01 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1 and AL.3.9.4 | yes | yes: standard L-function; canonical completed pair function | repairs R01 |

- Source locators checked against the text: 2, for the sampled 1.15b ([Lan80] Chapter 10, p.108; [Lom16] §3.2, Proposition 3.1, pp.1747–1748). The other fourteen sampled targets lie outside the changed passages.
- Cross-roadmap citations resolved at this head: 8 section ids of AutomorphicLFunctionsAndLocalFactors opened and read (AL.0.3.1, AL.1.3.2, AL.3.2.3, AL.3.3.3, AL.3.9.4, AL.3.10.15, AL.3.12.1, AL.3.12.3), 8 more confirmed by heading; AnalyticNumberTheoryPartII §§5.3g and 5.3h read on `main`.
- Library declarations opened: none (the change touches no library name and no Lean declaration).
- Record check: no layer or item removed, retitled or renumbered; 0 headings and 0 Lean declarations changed. Fingerprint record: every unit of this folder is classed editorial; the changed units (1.15b, 2.3a, 3.6a, 3.6d, 4.15d) change citations only, with statements, hypotheses and conclusions as on the base.
- Dependency check: `depcheck: 55 roadmaps, 200 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheory/Suggested.lean` (unchanged): two `sorry` warnings, nothing else.
- Citation reading: the changed `*Needs:*` lines of §§2.3a, 3.6a, 3.6d and 4.15d each yield the citations they add. The automatic checks all passed.
- Changes outside the folder: all in folders that are the pull request's own, and its fingerprint-change record.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (the cited sections; it owns the completed pair function and its strip bounds, which §3.6a consumes); AutomorphicSpectralTheoryPartII and EndoscopicTransferAndUnitaryTraceComparison not re-read, the change adding no object; nothing shared by the change.

Source independence: changed passages only: 10 changed lines compared, all citations of roadmap sections with no source wording; 2 passages compared with 2 sources ([Lan80], [Lom16]), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap plans Langlands' spectral decomposition and Arthur's trace formula (Arthur 1980, 2005), the residual spectrum of `GL(n)` (Mœglin–Waldspurger 1989) and the function-field counting applications (Yu, Chaudouard); from the README's sources and the title pages of Art80, Art05 and MW89.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources verified from their title pages: Mœglin–Waldspurger, Ann. Sci. É.N.S. (4) 22 (1989); Arthur, Compositio Math. 40 (1980); Arthur, Clay Mathematics Proceedings 4 (2005). No cited work is by the pull request's author.

## Not verifiable

- Whether the title-form citations of the `*Needs:*` line of §3.6a ("Hecke, eigensystem and Rankin–Selberg data (AL.3.9.4)", …) are scheduled as edges: the citation reader yields none for them, at the merge base as at this head, and the section check lists no edges. The line is unchanged in that respect.
- The other fourteen sampled targets lie in text the change neither alters nor affects and were not checked in this review.

## Source issues

- none

## For the human reviewers

- none
