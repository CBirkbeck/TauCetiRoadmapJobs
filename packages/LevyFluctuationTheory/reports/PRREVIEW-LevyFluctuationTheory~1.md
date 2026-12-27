# Review of LevyFluctuationTheory (pull request #9549 at 51292b7)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated identity was recomputed on linear drift, its dual, Brownian motion, the Poisson process and the stable case, and each agrees with the README and with `Suggested.lean`, which elaborates with `sorry` as its only warning. There are two small corrections and four format notes, none blocking. The locators into Bertoin and Kyprianou could not be checked against the texts (both are behind paywalls), which is left for the human reviewers together with one page-number question.

## C01 — The Bertoin locators cannot be resolved by a reader holding the printed book

The References entry for [B] says that "Statement numbers refer to the author's typescript", so a reader with the Cambridge Tracts volume cannot tell whether "B VI.5" or "B VI.10" is the number printed there. The same form is also used for two different things: in §1.1 (line 58) "B VI.4–5" must be statements, since the References entry stops at VI §4, while in §3.1 (line 393) "B VI.4" is a section, and in §2.2 (line 228) "B IV.2, Theorem 4, Proposition 5 and IV.5" mixes both. Giving each locator its kind and the printed numbering would settle it, for example "Theorem VI.5", "Corollary VI.10", "§VI.4, (6)–(7)", "§IV.5", and dropping the sentence about the typescript.

## C02 — `dual_properties` asks an implementer for nothing beyond the definition of `dual`

`dual_properties` in `Suggested.lean` (line 62) states that negation of a path is pointwise negation, measurable and an involution. All three hold from the one-line definition of `dual` once negation is known to preserve càdlàg paths; a `simp [dual]` probe stops only at `(Cadlag.ofFun fun t => -w t) t = -w t`, that is, at that closure fact. If it is kept as a sanity check that `Cadlag.ofFun` takes no junk value here, the docstring could say so; otherwise it would sit better as a Check in §1.1.

## N01 — The README writes its mathematics in TeX

Inline `$…$` and display `$$…$$` are used throughout (from the Conventions, line 25, to §3.4), with `\mathbb`, `\frac`, `\widehat`, `_{…}`. The house style is Unicode, with ASCII in code spans and displays as indented code blocks (`S_t = sup_{s≤t} X_s`, `κ̂(1,0) = 1`).

## N02 — Four theorems of the Lean file have no name in the README

`last_record` (§1.1, "the last point of Z̄ up to t"), `survival` (§2.3), `renewal_bounds` and `renewal_laplace` (§3.1) are stated in prose without their names, so the prose statement cannot be matched to the formal one by searching. Adding the names in backticks where the statements stand would do.

## N03 — Several `*Needs:*` items name a library fact in words

"Tau Ceti exponential tails" (§1.2), "Tau Ceti exponential memorylessness" (§2.3), "Mathlib independence of finite partitions of an independent family" (§1.2), "Mathlib martingale convergence" (§2.2). The declarations exist at the pins (for instance `iIndepFun.indepFun_finset` in `Mathlib/Probability/Independence/Basic.lean`, and `memoryless_expMeasure`, `measure_Ioi_expMeasure` in `TauCeti/Probability/Distributions/Exponential/Basic.lean`); naming them lets an implementer find them.

## N04 — A commit hash in the module docstring, and "clock" undefined

The module docstring of `Suggested.lean` ends "StableSupremumLadder §3.1 at a174bcad3": a reader cannot resolve the hash, and the section reference alone suffices. Separately, "clock" (§2.2 onward) is used for the local time at the supremum without being introduced; one clause at its first use ("a clock, that is, a local time at the supremum") would fix the vocabulary.

## Questions for the author

- The References give Kyprianou's Theorem 6.15 at pp. 174–175, while SpectrallyPositiveLevyProcesses §2.3 on main cites the same theorem of the same edition at p. 171. The chapter runs over pp. 153–196 (Crossref record of the chapter), so both are possible; which page carries the statement? I could not read the book.
- §1.3 cites Theorem 6.15(ii)–(iii) for both the transform and the product `K(q,0)·K̂(q,0) = q`. Is the product identity part of the theorem as printed, or of the discussion after it? The identity itself is correct (computed below); only the locator is in question.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: `DiffuseTime` fails iff compound Poisson with zero linear drift; `diffuseTime_iff` | zero process; Poisson; `N_t − t`; drift `ct`; Brownian | zero: `Q(X_t=0)=1`; Poisson: `≥ e^{−t}`; `N_t−t`: zero only at integer `t`; others diffuse. Lean triplet condition `b = ∫_{|y|≤1} y dν` matches each | true | none |
| 1.1 `unique_epoch`, `last_record`, Check | the Check's path; left maximum; `N_t − t`; `t − N_t` | Check: `S_s = s` for `s<1`, `S_1 = 1`, so `G_2 = 1`, `X_1 = 0 < 1`. Ties `T_k − T_j = k − j` have probability 0; `leftLim w 0 = w 0` at the pin | true | none |
| 1.2 `split`, `fourier_factors` | `X = ct`; `X = −ct`; sign of the dual height | `ct`: before `(e, ce)`, after `(0,0)`; dual `−ct` gives `(0,0)` ✓. Factor exponents `u(e−G) − v(S−X)` match `χ(Ĝ, −Ŝ)` | true | none |
| 1.3 `factor`, `transform`, `product`, `integrable_kernel` | `ct`; `−ct`; Brownian; Poisson; `q = 1` | `K_{ct}(q,b) = q + cb`, transform `q/(q+a+cb)` both sides; `K_{−ct} ≡ 1`; Brownian `√q·√q = q`; Poisson product `2q/(q+1) ≠ q`; `factor Q 1 0 = 1` by `simp` | true; Poisson correctly excluded | none |
| 2.1 `regular_iff`, `regular_or`, `record_jump`, `return_restart` | zero-drift compound Poisson; `−ct`; Brownian; record at `t = 0` | CP: integral `≤ ∫(1−e^{−λt})/t < ∞`, not regular ✓; `P(G_e=0) = exp(−∫e^{−t}Q(X_t>0)dt/t)`; two integrals sum to `∫_0^1 dt/t = ∞`; records closed from the right, so the return is a record | true | none |
| 2.2 `IsClock`, `Regenerates`, `exists_regular_clock`, `regular_clock_unique` | `ct` (absorbing); drift plus negative jumps (holding); `−ct` (one mark); rescaling by 2; age-dependent density | `ct`: `L_t = t`; `−ct`: `records = {0}`, `L ≡ c·e_0`; age-dependent occupation density fails additivity at mid-interval record times; `positive` excludes factor 0 | true | none |
| 2.3 `IsLadder`, `exists_ladder`, `survival`, `ladder_paths`, `unkilled` | `ct`; `−ct`; `κ(1,0)=0` | `ct`: `A_z = z`, `H_z = cz`, `κ = q + cb`; `−ct`: `P(A_z<∞) = e^{−z/c}`, norm forces `c = 1`, `κ ≡ 1`; `κ(1,0)=0` would give `L_0 = ∞` | true | none |
| 2.4 `fristedt`, `boundary` | geometric sum; `ct`; `−ct`; `√2·B` | sum `(1−e^{−hκ(q,0)})/(1−e^{−hκ(q+a,b)}) → κ(q,0)/κ(q+a,b)`; `κ = K` in all three: `q+cb`, `1`, `√q + b` | true | none |
| 3.1 `V`, `discounted_renewal`, `tendsto_peak_div`, `renewal_bounds`, `renewal_laplace` | `ct`; `−ct`; Brownian; `x = 0` | `ct`: both sides `(1−e^{−qx/c})/q → x/c`; `−ct`: both `1`; Brownian `(1−e^{−√(2q)x})/√q → √2·x`, `b∫e^{−bx}√2x dx = √2/b = 1/κ(0,b)` | true | none |
| 3.2 `continuous_renewal`, `renewal_zero_iff` | `−ct`; `N_t − t`; Brownian | `−ct`: `V(0) = 1 > 0`, irregular ✓; Brownian `V(0) = 0`, regular ✓; Lévy measure of `S_e` has atom mass `∫e^{−t}Q(X_t=x)dt/t = 0` | true | none |
| 3.3 `descending`, `stable` | `X = −ct`; standard Brownian; `α = 2`; `q = b = 0`; diagonal | `−ct`: `ψ = cs`, `(q/c+b)/(1/c) = q+cb` ✓; Brownian `(√(2q)+b)/√2 = √q + b/√2` ✓; `α=2`: `(q−b²)/(√q−b) = √q+b`; `κ(0,0) = 0`; diagonal `αb^{α−1}` | true; agrees with StableSupremumLadder §3.1 | none |
| 3.4 Worked examples | all three bullets | `ct`: `K = q+cb`, `V = x/c`; `−ct`: mark mean 1, `V = 1`; Brownian `K = √q + b/√2`, `V = √2x`, variance 2 gives coefficient 1; Poisson product `2q/(q+1)` | true | none |
| C02: `dual_properties` | `simp [dual]` probe | leaves `(Cadlag.ofFun fun t => -w t) t = -w t` only | not one tactic; sanity-level | C02 |

- Downstream use: space-time splitting (`split`), 5 clauses: Lévy law on càdlàg paths → Tau Ceti `IsLevyProcess`, `Cadlag`; no-ties hypothesis → `DiffuseTime` (§1.1); exponential horizon → Tau Ceti `nnrealExpMeasure` via `observed`; the two pairs → `beforePeak`, `afterPeak`; dual law → `dual`, `dual_law`.
- Downstream use: Fristedt's formula with its normalisation (`fristedt`, `boundary`), 4 clauses: local time → `IsClock`, `Regenerates` (§2.2); killed ladder pair and exponent → `A`, `H`, `IsLadder` (§2.3); analytic factor → `factor` (§1.3); normalisation `κ(1,0)=1` → field `norm`, matched by `factor Q 1 0 = 1`.
- Downstream use: renewal limit (`tendsto_peak_div`), 3 clauses: height potential → `V` (§3.1); observed maximum → `peak`, `observed`; limit at every `x ≥ 0` including 0 → stated with `0 ≤ x`, finiteness from `renewal_bounds`.
- Source locators checked against the text: 0 of 13 (see Not verifiable). Venues: Kyprianou's chapter 6 confirmed as Springer, Universitext, 2014, pp. 153–196 from its Crossref record; Bertoin's volume confirmed as Cambridge Tracts in Mathematics 121 from the Crossref record of its review in Bull. London Math. Soc. (1998).
- Library declarations opened at the pin: `TauCeti.IsLevyProcess` and `IsLevyProcessInLaw` (`TauCeti/Probability/LevyProcesses/Basic.lean`), `TauCeti.Cadlag`, `Cadlag.ofFun` with its junk value (`TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`), `TauCeti.LevyTriplet`, `LevyTriplet.exponent`, `HasLevyTriplet`, `nnrealExpMeasure`, `nnvolume`, Mathlib `iIndepFun.indepFun_finset`. The pinned Tau Ceti has no running supremum, stopping map, coordinate σ-algebra on `Cadlag ℝ`, ladder or Wiener–Hopf declaration, so nothing is restated.
- Cross-roadmap citations resolved: 20 section citations in 7 roadmaps on main, all found (table below). The local σ-algebra equals, line for line, the one in PositiveSelfSimilarMarkovProcesses' `Suggested.lean`; `SpectrallyPositive` and `psi` agree with SpectrallyPositiveLevyProcesses' `IsSpectrallyPositive` and `logLaplace`; the stable formula with StableSupremumLadder's `ladderExponent`.
- Automatic checks: the dependency check reports 0 problems; the section check reports 0 findings; the targeted elaboration of `Suggested.lean` gives 32 `sorry` warnings and nothing else. The only failures are the two TeX scanners (N01).
- Elaborated signatures: `#check @transform`, `@stable`, `@descending`, `@return_restart`, `@IsLadder` compared with the README; no hypothesis lost, generality equal.
- One-tactic probes on a copy of the file: `dual_properties` (parts), `dual_diffuse`, `survival`: none closes by `simp`, `simpa` with the defining field, or `exact?` against the library.
- Filed text: none found.
- Prior Lean work cited (PaperLib `WienerHopf.lean` at the cited commit) opened: 57 declarations, none named or shaped like a declaration of this `Suggested.lean`; the cited `IsLevyProcess.wienerHopf_bounded_factorization` is there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SkorokhodSpace §§1.4, 3.1 | yes | yes | joint measurability of evaluation, suprema over intervals, running supremum |
| 1.1 | LevyProcesses §1.2 | yes | yes | law at time `t` has triplet `t·T` |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.5 | yes | yes | triplets; Doeblin's criterion |
| 1.1 | LevyItoDecomposition §§5.1, 5.3 | yes | yes | drift plus jumps; compound Poisson iff `σ²=0`, `ν` finite, `b = ∫_{|x|≤1} x dν` |
| 1.3 | LevyProcesses §1.2 | yes | yes | continuous exponent, `exp(tψ)` |
| 2.1 | LevyProcesses §5.1 | yes | yes | almost surely finite stopping times; the route localises to reach that hypothesis |
| 2.1 | SkorokhodSpace §§1.4–1.5, 3.1 | yes | yes | stop, shift, measurability |
| 2.2 | LevyProcesses §§2.2, 5.1 | yes | yes | continuous Lévy paths have `ν = 0`; restart |
| 2.2 | SkorokhodSpace §1.5 | yes | yes | stopping map |
| 2.3 | LevyProcesses §5.1 | yes | yes | restart |
| 2.3 | SkorokhodSpace §§1.4–1.5 | yes | yes | coordinates, concatenation |
| 3.3 | SpectrallyPositiveLevyProcesses §§1.1–1.4, 2.1–2.2, 2.4, 3.3 | yes | yes | driver, `ψ`, `Φ`, stable case, passage transform `e^{−xΦ(q)}`, regularity, local time `−I` |
| 3.3 | StableSupremumLadder §§2.1–2.2, 3.1–3.3 | yes | yes | Markov local time, ladder law, `ladderExponent`, normalised local time, ladder process |
| 3.4 | StochasticCalculus §6.2 | yes | yes | hitting transform `exp(−√(2θ)|a−x|)` |

Overlap check: read ContinuousStateBranchingProcesses, PositiveSelfSimilarMarkovProcesses, GrowthFragmentations, LevyExponentialFunctionals, BrownianSnakeExcursions, StableSupremumLadder; nothing shared. StableSupremumLadder and SpectrallyPositiveLevyProcesses both say they do not treat the general Wiener–Hopf factorization; the stable and one-sided local times stay theirs and §3.3 here states the comparison. Ownership was checked against the 159 open pull requests whose files were available and, by search, against the rest of the index.

Dependency check output: `depcheck: 180 roadmaps, 1074 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.

Source independence: 0 passages compared with 2 sources, neither text readable; largest share B (Bertoin), 10 of 13 locators; contents compared with B from its chapter and section titles as the README and StableSupremumLadder give them only: the roadmap proves the factorization by discretisation before any local time, the reverse of B's order (IV, then VI §§1–2), so no one-to-one mapping.

Research link: Layers 1–2 are the Wiener–Hopf factorization and Fristedt's formula of Bertoin (1996, ch. VI) and Kyprianou (2014, Theorem 6.15); Layer 3 is the ladder-height renewal function used for Lévy processes conditioned to stay positive. Rests on the README's references and on SpectrallyPositiveLevyProcesses and StableSupremumLadder, which cite the same results.

Scope: mainstream mathematics — Bertoin, *Lévy Processes*, Cambridge Tracts in Mathematics 121, CUP 1996 (confirmed through the Crossref record of its Bull. LMS review); Kyprianou, *Fluctuations of Lévy Processes with Applications*, Springer Universitext 2014 (Crossref chapter record). Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Every locator into [B] (VI.1–2, VI.2, VI.4–5, VI.5, VI.10, VI.11, §VI.4 (6)–(7), IV.1–4, IV.2, Theorem IV.4, Proposition IV.5, §IV.5): the book is not available from any legal open source; the sources service found none.
- Every locator into [K] (Theorem 6.15(i)–(iii), pp. 174–175): the DOI resolves only to the publisher's paywalled page.
- Wording and table-of-contents comparison with [B] and [K], for the same reason. The mathematics of each cited statement was recomputed independently (table above).

## Source issues

- none

## For the human reviewers

- Not tested: Bertoin's book carries 10 of the README's 13 source locators and could not be read; neither the wording nor the arrangement was compared with its text or its contents page.
- Licence: the References say Bertoin's statement numbers "refer to the author's typescript" (README, References); no such typescript is identified or linked, and its status is unknown.
- The pull request description says the specification and the Lean file were drafted and revised by AI tools; the README cites PaperLib `WienerHopf.lean` as prior Lean work, which has no licence header in the file; no declaration here matches one there.
