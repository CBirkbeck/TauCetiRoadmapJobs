# Review of AutomorphicSpectralTheory (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `c72263e`, all in the supplier contracts. Both small corrections of the previous review are repaired: the contracts now take number-field local and adelic Fourier analysis from AnalyticNumberTheoryPartII §§5.3g–5.3h and only the positive-characteristic local theory from §AL.0.3.1, list §0.29c, and name sections in place of the whole layers AL.0 and AL.1; each newly cited section was opened at this head and states what is used. One format note remains, not blocking; nothing is left for a human to decide.

## N01 — Seven supplier lists in untouched `*Needs:*` and Dependencies lines have no section sign

For example "SmoothRepresentationsOfLocalGroups SR.2 and SR.4" in the `*Needs:*` line of §1.15b (line 1134), "ReductiveGroupsPartII RG2.0 and RG2.4" (line 999) and "ArithmeticLocallySymmetricSpaces ALS.F.1 and ALS.F.6" (line 1108); the others are in lines 185, 722, 2669 and 2862. The second id of such a list is not certain to be read as the supplier's. Writing `§§` before each list (`SmoothRepresentationsOfLocalGroups §§SR.2 and SR.4`) settles it. None of these lines changed since the previous review.

## Previous findings

- C01 — repaired: "AnalyticNumberTheoryPartII §§5.3g–5.3h supplies local Fourier analysis and its adelic vector-space extension over number fields. … §AL.0.3.1 supplies local Fourier analysis in positive characteristic"; the table rows gain §§5.3g–5.3h, §0.29c and §§AL.0.1.13, AL.0.3.1, AL.0.5, AL.0.6.1.
- C02 — repaired: "§AL.1.3.3 supplies the distribution form"; "§§AL.1.2.1, AL.1.2.3, AL.1.2.4 and AL.1.6.1 supply the number-field normalization adapters"; the table row no longer cites AL.0 whole.
- N01 — not repaired: the seven lists are unchanged. Written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Contracts: number-field Fourier analysis from AnalyticNumberTheoryPartII §§5.3g–5.3h | local against adelic; symmetric against alternating `B` | §5.3g: local characters, self-dual measures, inversion; §5.3h: `S(V_𝔸)`, `f̂̂(x)=f(−τx)`, `τ=1` symmetric, `τ=−1` alternating, Poisson | states what is used | none |
| Contracts: §AL.0.3.1 for positive characteristic only | number field against `𝔽_q((t))` | §AL.0.3.1 defers to §5.3g at number-field completions; proves lattice duality and inversion with `L^∨={y : B(L,y)⊆P^(−ν)}` in positive characteristic; nothing adelic | matches the narrowed sentence | none |
| Contracts: §AL.0.1.13 (subgroup-indicator inversion) | `U` compact open, `A=U⊥`, `μ(U)ν(A)=1` | §AL.0.1.13: `F(F(1_U))(v)=1_U(−v)`; for `U=O`, `ν(ψ)=0`: `A=O`, volumes `1·1=1`, both sides `1_O` | states what is used | none |
| Contracts: §AL.1.3.3 distribution form | unramified `ω`, `f=1_O`, `ν(ψ)=0` | §AL.1.3.3: `z(1−s,ω⁻¹;f̂)=γ(s,ω,ψ)z(s,ω;f)`; here `L(1−s,ω⁻¹)=γ·L(s,ω)` with `ε=1`, consistent with §AL.1.3.2 | states what is used | none |
| Contracts: normalization adapters §§AL.1.2.1, AL.1.2.3, AL.1.2.4, AL.1.6.1 | Kudla against Tate measures; complex place | AL.1.2.1/1.2.3: `f_ω=q^(ν/2)1_O` against `f^o=1_O`; AL.1.2.4: `z₀,Kudla=π⁻¹z₀,canonical`; AL.1.6.1: `ε(s,χ)` against `W(ω)(|d_k|N𝔣)^(1/2−s)` | states what is used | none |
| Contracts: AnalyticNumberTheoryPartI §0.29c | `f` polynomial against nonpolynomial; `f=cosh`-type product | §0.29c: factors `1+z²/λ_j²` have nonnegative coefficients; nonpolynomial `f` gives positive coefficients in degrees `m+2j`; §3.6c's `*Needs:*` cites it | states what is used | none |

The rows of the previous review for untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.0.1.13 and AL.0.3.1 | yes | yes: subgroup-indicator inversion; local Schwartz–Bruhat spaces and positive-characteristic inversion | repairs C01 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.0.5 | yes | yes: Bessel transforms of the kernel `K_ν` of AnalyticNumberTheoryPartI §2.1a | repairs C02 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: curve adeles, residue characters, annihilator, conductor, Poisson | repairs C02 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.1.3.3 | yes | yes: distribution form of the rank-one local functional equation | repairs C02 |
| supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3, AL.1.2.4 and AL.1.6.1 | yes | yes: comparison of the standard-function and measure normalizations, and the epsilon comparison over number fields | repairs C02 |
| supplier contracts | AnalyticNumberTheoryPartII §§5.3g–5.3h | yes | yes: local, then adelic vector-space Fourier analysis over number fields | repairs C01 |
| supplier contracts | AnalyticNumberTheoryPartI §0.29c | yes | yes: strict positivity of derivatives of the paired Hadamard product | repairs C01 |

- Source locators checked against the text: none; the changed lines cite roadmap sections only, and no sampled target lies in them.
- Cross-roadmap citations resolved at this head: 9 sections of AutomorphicLFunctionsAndLocalFactors (AL.0.1.13, AL.0.3.1, AL.0.5, AL.0.6.1, AL.1.2.1, AL.1.2.3, AL.1.2.4, AL.1.3.3, AL.1.6.1), AnalyticNumberTheoryPartII §§5.3g and 5.3h, AnalyticNumberTheoryPartI §0.29c, each opened and read.
- Library declarations opened: none (the change touches no library name and no Lean declaration).
- Record check: no layer or item removed, retitled or renumbered; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 65 roadmaps, 244 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheory/Suggested.lean` (unchanged): two `sorry` warnings, nothing else. The automatic checks all passed.
- Pull request text against this head: the description's sentences on whole-layer citations and on the Fourier suppliers now hold for this folder; no change of this folder is left unstated.
- Changes outside the folder: all in folders that are the pull request's own, and its fingerprint-change record.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (the cited sections), AnalyticNumberTheoryPartII §§5.3g–5.3h; AutomorphicSpectralTheoryPartII and EndoscopicTransferAndUnitaryTraceComparison not re-read, the change adding no object; nothing shared by the change.

Source independence: changed passages only: 4 changed lines compared, all citations of roadmap sections with no source wording; no source passage involved; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap plans Langlands' spectral decomposition and Arthur's trace formula (Arthur 1980, 2005), the residual spectrum of `GL(n)` (Mœglin–Waldspurger 1989) and the function-field counting applications (Yu, Chaudouard); from the README's sources and the title pages of Art80, Art05 and MW89.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources verified from their title pages: Mœglin–Waldspurger, Ann. Sci. É.N.S. (4) 22 (1989); Arthur, Compositio Math. 40 (1980); Arthur, Clay Mathematics Proceedings 4 (2005). No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made, because the head conflicts with the branch it merges into, so the kinds given in the pull request's record file were not checked.
- Whether the title-form citations of the `*Needs:*` line of §3.6a are scheduled as edges: the line is unchanged, and the section check lists no edges.
- The fifteen sampled targets lie in text the change neither alters nor affects and were not checked in this review.

## Source issues

- none

## For the human reviewers

- none
