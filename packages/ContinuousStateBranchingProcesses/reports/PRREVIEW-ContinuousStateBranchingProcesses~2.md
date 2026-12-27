# Review of ContinuousStateBranchingProcesses (pull request #9550 at 4208bc0)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (§1.1 now takes the Laplace exponent from SpectrallyPositiveLevyProcesses §1.2 and the driver law from SkorokhodSpace §4.4, and `existsUnique_driver` is gone), and a full recomputation of every statement of Layers 1–5 on degenerate and explicit instances found nothing false. There are one small correction and two format notes, none blocking. Kyprianou's book could not be read, so its nine locators are unchecked against the text and its arrangement is left to the human reviewers.

## C01 — The `*Needs:*` line of §5.2 does not list PositiveSelfSimilarMarkovProcesses §6.3, although the Lean statement of `bgw_limit` is written with that section's `Matches`.

The supplier contracts say "Section 6.3 uses `Matches` for the order-isomorphism criterion of SkorokhodSpace §1.2", and `Test` in `Suggested.lean` (the hypothesis on `g` in `bgw_limit`) is defined through `Matches`; yet §5.2's `*Needs:*` line (README line 383) cites only §§2.3, 3.1, 5.1 and SkorokhodSpace. A reader matching the Lean signature to the needs finds a predicate whose section is not listed. Either add PositiveSelfSimilarMarkovProcesses §6.3 to that line, or say in §5.2 that the Lean test spells out the criterion of SkorokhodSpace §1.2 and needs nothing else from the supplier.

## N01 — `Suggested.lean` imports the module of PositiveSelfSimilarMarkovProcesses for `D`, `Absorbed`, `life`, `Regular`, `clock`, `raw`, `change`, `IsPssmp` and `Matches`, so Layers 2–5 are stated against that file and not against the pins alone; the module docstring says so. The house form asks for Mathlib and Tau Ceti modules only (and names the Mathlib modules rather than `import Mathlib`).

## N02 — Four Lean definitions are not named in the README: `Safe` (§2.2 says "safety"), `iterateRow` (§5.1 "iterate the map"), `scaled` and `Test` (§5.2). Naming each once in its section lets a reader match prose and file.

## Verified sound

Earlier findings at this head: R01 repaired (§1.1: "The branching mechanism `ψ(s)` for `s ≥ 0` is `tripletLogLaplace T s` of SpectrallyPositiveLevyProcesses §1.2. We write `mechanism` for the same formula on `TauCeti.LevyTriplet`"; "Apply `existsUnique_levyLaw` from SkorokhodSpace §4.4"; `existsUnique_driver` removed; the supplier's `tripletLogLaplace` is on its own copy of the triplet structure, so the local spelling is needed). C01 repaired (Summary: "Tau Ceti supplies the BGW kernel `Measure.gwKernel` and its iterated generating function, realizing PopulationDynamics §§1.1–1.2"). N01 (TeX delimiters) and N02 (process words, revision hashes) repaired. N03 partly: title and layer comments are in form; the import stays (N01 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `mechanism`, sign and truncation | pinned `LevyTriplet.exponent` at `t = is`; Poisson rate 1; K's strict cutoff | pin `ibt − σ²t²/2 + ∫(e^{itx}−1−itx1{|x|≤1})` gives `−bs+σ²s²/2+∫(e^{−sy}−1+sy1)`; Poisson `b=1`: `e^{−s}−1`; `b = a+ν({1})` | agrees with README, Lean, Check | none |
| 1.1 `driver_laplace` | `X_t=−t`; `X_t=t`; Poisson | `ψ=s`; `ψ=−s` equals `−laplaceExponent`; `e^{t(e^{−s}−1)}` | consistent with both suppliers | none |
| 1.1 `mechanism_injective` | `ψ″` damped by `e^{−y}`; atom at 0 | `y²e^{−y} ≤ C·min(1,y²)` so finite measure; pin field `measure_zero` excludes `ν{0}` | true | none |
| 1.2 `existsUnique_flow` | `ψ=0`; `ψ=s`; `ψ=−√s`; `ψ(0)` | `u=q`; `qe^{−t}`; `(√q+t/2)²`; `mechanism T 0 = 0`, `ψ(s) ≤ sψ(1)` on (0,1) | global positive unique solution | none |
| 1.2 `conservative_iff`, "every d" | `ψ=−√s`; `ψ` negative then root at ρ; `ψ=0` | `∫_0^d s^{−1/2}<∞`, `u_t(0+)=t²/4`; `∫_0^d<∞` for `d<ρ` but `=∞` across ρ; `1/0=⊤`, `u=q` | "every" is needed; both directions hold | none |
| 2.1 `stopped`, `stopped_absorbed` | `x=0`; subordinator from `x>0`; `X=−t` | `life=0`, zero path; `life=∞`; dies at `x` with left limit 0 | absorbed and regular | none |
| 2.2 `clock_laplace` | `x=0`; `t=0`; `ψ=s`; `η<∞, t≥L`; `η=∞, L≤t` | `1=e⁰`; `e^{−qx}`, `u₀=q`; `A(s)=−log(1−s/x)`, `Z_t=xe^{−t}`, `u=qe^{−t}`; `raw=0` gives 1; set excluded | identity holds, explosion discarded | none |
| 2.2 `safe_iff` | `q↓0` | `P(η<∞ or t<L)=e^{−x u_t(0+)}`; equals 1 for all t iff `u_t(0+)=0` | true for `x>0` | none |
| 2.3 `lamperti_forward`, `law_unique` | `ψ=0`; arbitrary `u` in `law_unique`; `q=0` | `P_x=δ_x`, sum identity holds; transforms at all `q≥0` fix one-step kernels, restart at fixed times fixes finite-dimensional laws; `u_t(0)=0` forced | true | none |
| 3.1 `branching_mechanism` | test function at `s=2`, `y→0`, `y→∞`; atom `k` at ∞ | `(1−e^{−y})²/(1−e^{−y})²=1`; `s(s−1)/2`; `s−1`; `ψ(0+)=−k` contradicts `u_t(0+)=0` | route's values right; uniqueness via 1.1 | none |
| 3.2 `recover_driver` | `ψ=−s`; `ψ=s`; `x=0` | `Z=xe^t`, `C₁=x(e^s−1)`, `F₁Z=x+t`, life ∞; `∫Z=x`, `F₁Z=(x−s)₊`, `Z→0` so raw càdlàg; zero path both sides | consistent | none |
| 4.1 `extinction_iff`, `extinction_by_time`, `extinction_prob` | `ψ=s`; `ψ=s²−s`; `ψ≤0`; `x=0`; `y↓r`, `y→∞` | never extinct, Grey fails; `r=1`, `e^{−x}`; `u_t(q)≥q`; `1=e⁰`; tail integral `→∞` (root or `1/(sψ(1))`), `→0`, strictly monotone | true; Grey assumed where needed | none |
| 4.2 `exists_stable_branching`, `stable_case` | ODE; scaling by `c`; `α=2, x=t=1`; `q→∞` | `∂_t u=−u^α`, `u₀=q`; `u_{tc^{1−α}}(qc)=c·u_t(q)` so power `α−1` in `Scales`; `σ²=2`, survival `1−e^{−1}`; `((α−1)t)^{−1/(α−1)}` | agrees with StableHeightProcess §3.6 `csbpExponent` | none |
| 5.1 `row`, `iterateRow`, `row_converges` | one generation from `j` ancestors; `b=0` or `r=0` | `E e^{−qZ₁/b}=exp(−(j/b)(q−ψ_n(q)/r_n))`; junk for finitely many `n` only; `ψ_n=r_nb_n·log E e^{−q(ξ−1)/b_n}` convex | Euler step of `u′=−ψ(u)` | none |
| 5.2 `bgw_limit` | Check `b=1`, `r=n`; `x=0`; walk form | `n·log(1+(e^{−q}−1)/n)→e^{−q}−1`, `1/|ψ|∼1/s`; zero limit; hypothesis is the log Laplace of `r_nb_n` walk steps over `b_n` | consistent with CPU Corollary 7 without immigration | C01 |
| 5.3 `stable_row` | algebra of `row`; lower bound; `n=0` | `row ν B (n/B) s = log E exp(−s(S_n−n)/B)`; `Y ≥ −1/B_n`; `n(E Y1)²=(nEY1)²/n→0`; `convolutionPower 0 = δ₀` | conclusion is the hypothesis of 5.2 with limit `s^α` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SkorokhodSpace §4.4 | yes | yes | `existsUnique_levyLaw` |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.6 | yes | yes | existence, uniqueness, half-line |
| 1.1 | LevyProcesses §§3.1–3.2 | yes | yes | sign of `laplaceExponent` checked |
| 1.1 | SpectrallyPositiveLevyProcesses §§1.1–1.2 | yes | yes | `−ct` is in its Checks |
| 2.1 | PositiveSelfSimilarMarkovProcesses §1.1 | yes | yes | `Absorbed`, `life` |
| 2.1 | LevyProcesses §5.1 | yes | yes | needs a.s. finite time; README truncates at `m` |
| 2.1 | SkorokhodSpace §§1.4–1.5 | yes | yes | |
| 2.1 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | lemma has no spectral hypothesis |
| 2.2 | PositiveSelfSimilarMarkovProcesses §§2.1–2.2 | yes | yes | `raw` is 0 past the terminal clock |
| 2.3 | PositiveSelfSimilarMarkovProcesses §§1.1, 2.2, 3.2 | yes | yes | `change_absorbed` hypotheses match |
| 2.3 | SkorokhodSpace §1.4 | yes | yes | |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 3.6 | yes | yes | |
| 3.1 | LevyProcesses §3.2 | yes | yes | |
| 3.2 | PositiveSelfSimilarMarkovProcesses §§2.2–2.3 | yes | yes | `change_spec` |
| 4.2 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | `1<α≤2`, `ψ=λ^α` |
| 4.2 | PositiveSelfSimilarMarkovProcesses §1.2 | yes | yes | `IsPssmp` |
| 5.2 | SkorokhodSpace §§1.2, 1.4, 2.1, 2.6–2.7 | yes | yes | |
| 5.3 | InfinitelyDivisibleLawsAndTriangularArrays §§5.3, 7.2 | yes | yes | criterion needs no mass on `|x|=1`; README says so |

- Downstream use: classification and Lamperti representation (Summary; `branching_mechanism`, `lamperti_forward`, `recover_driver`), 6 clauses: absorbed family → PositiveSelfSimilarMarkovProcesses §1.1; sum identity → §2.3; triplet and mechanism → §1.1; flow → §1.2; clock and inverse → PositiveSelfSimilarMarkovProcesses §§2.1–2.3; driver law → SkorokhodSpace §4.4.
- Downstream use: functional limit of BGW generations (`bgw_limit`), 6 clauses: kernel and chain law → pinned Tau Ceti; row exponent → §5.1; conservative limit → §§1.2, 3.1; J1 test → SkorokhodSpace §1.2 (through `Matches`, C01); tightness → SkorokhodSpace §§2.6–2.7; limit law → §2.3.
- Downstream use: Grey's criterion (`extinction_iff`), 3 clauses: lifetime → PositiveSelfSimilarMarkovProcesses §1.1; tail condition → §4.1; transforms → §2.3.
- Source locators checked against the text: 1 of 10 (CPU, Corollary 7, printed pp. 12–13 of the arXiv text, CPU line 506; venue at CPU lines 6–8). CPU §1.2 (CPU lines 100–122, 149–166, 395–403) also states the exponent convention, the classification, Lamperti's construction and the explosion criterion the README attributes to K.
- Library declarations opened at the pin: `LevyTriplet`, `levyIntegrand`, `LevyTriplet.exponent`, `HasLevyTriplet` (`TauCeti/Probability/InfinitelyDivisible/`), `IsLevyProcessInLaw`, `IsLevyProcess` (`TauCeti/Probability/LevyProcesses/Basic.lean`), `Measure.gwKernel`, `pgf_gwKernel_pow_apply`, `markovChainLaw`, `Martingale.stoppedProcess_of_isRightContinuous` and `Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_ae_isRightContinuous` (`TauCeti/Probability/Martingale/ContinuousStopping.lean`), `nnvolume`, `RepresentsLaplaceOnIoi`.
- Cross-roadmap citations resolved: 18 rows above, all on main; StableHeightProcess §3.6 `csbpExponent` compared with §4.2; the linked PaperLib file was opened and has `lampertiProcess`, and no declaration here shares a name with it.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; `#check @name` run for all 36 declarations and each theorem's elaborated type compared with its README statement, no binder lost; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) closed none of the 19 theorems.
- Dependency check: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder. `metadata.toml`: `topic = "math.PR"`, `core = true`.
- Pull request text: title and description agree with the head (12 sections, 19 sorried theorems, suppliers all on main, the five supplier sentences).
- Overlap check: read PositiveSelfSimilarMarkovProcesses, GrowthFragmentations, SelfSimilarFragmentations, LevyFluctuationTheory, LevyExponentialFunctionals; nothing shared. The triplet exponent (owner SpectrallyPositiveLevyProcesses §1.2), the Lévy path law (owner SkorokhodSpace §4.4) and the stable flow (owner StableHeightProcess §3.6) are cited. No other roadmap, open or on main, states continuous-state branching laws; SpectrallyPositiveLevyProcesses, StableHeightProcess and StableLevyTrees name them as outside their scope.
- Filed text: none found.

Source independence: 7 passages compared with 1 source (CPU), none shared; largest share K, 9 of 10 locators; contents not compared with K, whose text and list of sections could not be read (the README's own K locators run 12.3, 12.2(i), 12.1, 12.2(ii), 12.5 across Layers 1–4, and Layer 5 cites no K result).
Research link: The classification, Lamperti representation and Grey's criteria are Chapter 12 of Kyprianou (2014) as the README cites it and are recalled in §1.2 of Caballero, Pérez Garmendia and Uribe Bravo (2013); the generation limit is the setting of their Corollary 7, which credits Grimvall (1974). Rests on the README and CPU.
Scope: mainstream mathematics — Kyprianou, Fluctuations of Lévy Processes with Applications, Springer 2014 (publisher from the DOI prefix; text not read); Caballero–Pérez Garmendia–Uribe Bravo, Annals of Probability 41 (2013), 1585–1627 (read from the reprint's header). No cited author matches the pull request's author. Lowest rung: pinned Lévy triplets and the BGW kernel.

## Filed text

Filed text: none found.

## Not verifiable

- K (Kyprianou, 2014): (12.6), (12.7) with p. 339, (12.8), (12.17), Theorems 12.1, 12.2(i), 12.2(ii), 12.3 and 12.5, cited in §§1.1, 1.2, 2.2, 3.1, 3.2 and 4.1: the DOI resolves only to the publisher's paywalled page. The statements were checked by computation (table above) and against CPU §1.2, not against the book.
- Wording and arrangement against K, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: Kyprianou's Chapter 12 carries 9 of the README's 10 source locators and could not be read; neither its wording nor its section order was compared with Layers 1–4.
