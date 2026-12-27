# Review of ContinuousStateBranchingProcesses (pull request #9550 at 1df1e3b)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: §1.1 defines and proves as its own two objects that supplier roadmaps on main already own (the Laplace exponent of a triplet, and the unique Lévy law on path space with a given triplet). No stated result was found false: every statement of Layers 1–5 was recomputed on degenerate and explicit instances and `Suggested.lean` elaborates with `sorry` as its only warning. There are one small correction and three format notes, none blocking; Kyprianou's book could not be read, so its nine locators are unchecked and its arrangement is left to the human reviewers.

## R01 (P2) — The mechanism of §1.1 is SpectrallyPositiveLevyProcesses §1.2's `tripletLogLaplace`, and `existsUnique_driver` is SkorokhodSpace §4.4's `existsUnique_levyLaw`; both are stated here as this roadmap's own.

An implementer who follows §1.1 builds a second copy of a function and of a theorem that two roadmaps on main already plan, and every later statement of this roadmap is then phrased in the copy rather than in the object the Lévy roadmaps supply.

§1.1 (README line 58) says "Define `mechanism` on s≥0 by" `−bs + σ²s²/2 + ∫ (e^{−sy} − 1 + sy·1{|y|≤1}) ν(dy)`. SpectrallyPositiveLevyProcesses §1.2 defines `tripletLogLaplace T λ` by the same formula, and the two Lean bodies agree term for term (`Suggested.lean` line 40 here; the definition of `tripletLogLaplace` in that roadmap's `Suggested.lean`). The same paragraph says "Prove `existsUnique_driver`"; SkorokhodSpace §4.4 proves `existsUnique_levyLaw` (exactly one law on `D` making the coordinate process Lévy with a given infinitely divisible law at time one), and InfinitelyDivisibleLawsAndTriangularArrays §3.2 gives the triplet correspondence, so the statement is those two composed. It holds for every triplet: the hypothesis `PositiveJumps T` in the Lean signature is not used. The `*Needs:*` line cites these sections, but the text claims the objects.

Smallest change: in §1.1 say that the mechanism is `tripletLogLaplace` of SpectrallyPositiveLevyProcesses §1.2 (the Lean `mechanism` being a local spelling of it) and that the driver law is the one of SkorokhodSpace §4.4, and keep as this roadmap's targets what is new: the Laplace formula for nondecreasing drivers joined to the spectrally positive case, the derivative formulas, and injectivity. `existsUnique_driver` can stay as a marked sanity statement without `hT`, or go.

## C01 — The Summary says PopulationDynamics supplies the BGW kernel, but no section needs that roadmap.

The Summary (line 31) reads "PopulationDynamics supplies the BGW kernel", while the supplier contracts say the kernel is the pinned Tau Ceti `Measure.gwKernel` with `Measure.pgf_gwKernel_pow_apply` and `markovChainLaw` (both checked at the pin), and the `*Needs:*` lines of §§5.1–5.2 cite Tau Ceti only. A reader looks for a `From PopulationDynamics` contract that is not there. Say in the Summary that the kernel is Tau Ceti's, the realisation of PopulationDynamics §§1.1–1.2.

## N01 — The README writes its mathematics in TeX delimiters throughout (`$…$` and `$$…$$`, every section); house style is Unicode with code spans or indented blocks for displays.

## N02 — The text carries process words: "prototype" three times in the contracts for PositiveSelfSimilarMarkovProcesses (with instructions for importing the module), and the revision `a174bcad3` in the module docstring and in the docstring of `stable_case`. Cite the supplier sections alone.

## N03 — `Suggested.lean` imports another roadmap's module for `Absorbed`, `life`, `clock`, `raw`, `change`, `Regular`, `IsPssmp` and `Matches`, so the statements of Layers 2–5 are tested against that file and not against the pins; the module docstring says so, but its title is not in the "target signatures" form and the file has no layer comments.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `mechanism`, sign and truncation | pinned `LevyTriplet.exponent` at `t = is`; Poisson rate 1 | pin: `ibt − σ²t²/2 + ∫(e^{itx}−1−itx·1{|x|≤1})`; gives `−bs+σ²s²/2+∫(…)`; Poisson `b=1`: `e^{−s}−1` | agrees with README, Lean and Check | R01 (owner) |
| 1.1 `driver_laplace` | subordinator branch against LevyProcesses §3.2 | `−(b₀s+∫(1−e^{−sx})dν)` with `b₀=b−∫_{(0,1]}x dν` equals `mechanism` at `σ²=0` | consistent | none |
| 1.1 `mechanism_injective` | atom of ν at 0; `ψ''(s+1)` | pin has field `measure_zero`; `e^{−y}y²ν` finite since `y²e^{−y} ≤ C·min(1,y²)` | true | none |
| 1.1 `existsUnique_driver` | arbitrary triplet | follows from SkorokhodSpace §4.4 and IDL §3.2 without `hT` | restates suppliers | R01 |
| 1.2 `existsUnique_flow` | `ψ=0`; `ψ=s`; `ψ=−√s` | `u=q`; `qe^{−t}`; `(√q+t/2)²`; lower bound `u ≥ qe^{−ψ(1)t}` below 1 | global positive solution, unique | none |
| 1.2 `conservative_iff`, "every d" | `ψ=s−√s` (root at 1); `ψ=0`; `ψ>0` near 0 | `∫_0^d` finite for `d<1`, so not conservative (for `ψ=−√s`, `u_t(0+)=t²/4>0`); `ψ=0`: integrand `⊤`, `u=q→0`; `1/ψ ≥ d/(sψ(d))` | both directions hold | none |
| 2.1 `stopped_absorbed` | `x=0`; subordinator from `x>0` | `life=0`, stopped path zero; `η=∞`, path positive | regular in both | none |
| 2.2 `clock_laplace` | `x=0`; `t=0`; `ψ=s` (`η=x`, `L=∞`); explosion `η=∞, L≤t` | `1=e^0`; `e^{−qx}`, `u_0=q`; `w=x−s`, `A=−log(1−s/x)`, `Z_t=xe^{−t}`; `raw=0` there, set excluded | identity consistent, exploded mass discarded | none |
| 2.2 `safe_iff` | `q↓0` | `P(η<∞ or t<L)=e^{−xu_t(0+)}` | 1 for all t iff conservative | none |
| 2.3 `lamperti_forward`, `law_unique` | constant family `P_x=δ_x`; `q=0` in `Transforms` | `ψ=0`, `u=q`; forces `u t 0 = 0` for probability laws | consistent with `Flow` | none |
| 3.1 `branching_mechanism` | test function at `s=2`, at `y→0`, `y→∞` | `e^{−2y}−1+2(1−e^{−y})=(1−e^{−y})²`; limits `s(s−1)/2` and `s−1`; atom `k` at ∞ gives `−k` | route's bounds correct; uniqueness via 1.1 | none |
| 3.2 `recover_driver` | `ψ=s`, `x>0`; `x=0` | `∫Z=x`, `F₁Z=(x−s)₊`, lifetime `x`; zero path both sides | consistent | none |
| 4.1 `extinction_iff`, `extinction_by_time`, `extinction_prob` | `ψ=s`; `ψ=s²−s`; `x=0`; no Grey | never extinct, Grey fails; `r=1`, prob `e^{−x}`; `1=e^0`; without Grey `P=0≠e^{−xr}`, Lean assumes Grey | true as stated | none |
| 4.2 `stable_case` | ODE; scaling `c`; `α=2`, `x=t=1`; `q=0` | `d(u^{1−α})/dt=α−1`; `u_{tc^{1−α}}(qc)=c·u_t(q)`, power `α−1` in the supplier's `Scales`; survival `1−e^{−1}`; Lean restricts to `q>0` | agrees with StableHeightProcess §3.6 `csbpExponent` | none |
| 5.1 `row`, `row_converges` | one generation from `j` ancestors; `b=0`, `r=0` junk | `E e^{−qZ₁/b}=exp(−(j/b)(q−ψ_n(q)/r_n))`; junk only for finitely many `n` | iterate map correct, `ψ_n` convex | none |
| 5.2 `bgw_limit` | Check `b=1`, `r=n`, two offspring w.p. `1/n`; `x=0` | `ψ_n=n·log(1+(e^{−q}−1)/n)→e^{−q}−1`, conservative (`1/|ψ|∼1/s`); zero limit | hypothesis and limit consistent | C01 (kernel owner) |
| 5.3 `stable_row` | `row ν B (n/B) s`; lower bound of `Y` | `n·log E e^{−s(ξ−1)/B_n}`; `Y ≥ −1/B_n`; `n(E Y1)²=(nEY1)²/n→0` | conclusion is the row hypothesis with limit `s^α` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SkorokhodSpace §4.4 | yes | yes | owns the law, R01 |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.6 | yes | yes | existence, uniqueness, half-line |
| 1.1 | LevyProcesses §§3.1–3.2 | yes | yes | sign checked |
| 1.1 | SpectrallyPositiveLevyProcesses §§1.1–1.2 | yes | yes | owns the exponent, R01 |
| 2.1 | PositiveSelfSimilarMarkovProcesses §1.1 | yes | yes | `Absorbed`, `life` |
| 2.1 | LevyProcesses §5.1 | yes | yes | a.s. finite times; README truncates at `m` |
| 2.1 | SkorokhodSpace §§1.4–1.5 | yes | yes | |
| 2.1 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | lemma has no spectral hypothesis |
| 2.2 | PositiveSelfSimilarMarkovProcesses §§2.1–2.2 | yes | yes | `raw` is 0 past the terminal clock |
| 2.3 | PositiveSelfSimilarMarkovProcesses §§1.1, 2.2, 3.2 | yes | yes | `change_absorbed` hypotheses match |
| 2.3 | SkorokhodSpace §1.4 | yes | yes | |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 3.6 | yes | yes | |
| 3.1 | LevyProcesses §3.2 | yes | yes | |
| 3.2 | PositiveSelfSimilarMarkovProcesses §§2.2–2.3 | yes | yes | `F_{−b}F_b w = w` |
| 4.2 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | `1<α≤2` |
| 4.2 | PositiveSelfSimilarMarkovProcesses §1.2 | yes | yes | |
| 5.2 | SkorokhodSpace §§1.2, 1.4, 2.1, 2.6–2.7 | yes | yes | |
| 5.3 | InfinitelyDivisibleLawsAndTriangularArrays §§5.3, 7.2 | yes | yes | needs no atom at `|x|=1`; README says so |

- Downstream use: classification and Lamperti representation (Summary; `branching_mechanism`, `lamperti_forward`, `recover_driver`), 6 clauses: absorbed family → PositiveSelfSimilarMarkovProcesses §1.1; sum identity → §2.3; triplet and mechanism → §1.1; flow → §1.2; clock and inverse → PositiveSelfSimilarMarkovProcesses §§2.1–2.3; driver law → SkorokhodSpace §4.4.
- Downstream use: functional limit of BGW generations (`bgw_limit`), 6 clauses: kernel and chain law → pinned Tau Ceti; row exponent → §5.1; conservative limit → §§1.2, 3.1; J1 test → SkorokhodSpace §1.2; tightness → SkorokhodSpace §§2.6–2.7; limit law → §2.3.
- Downstream use: Grey's criterion (`extinction_iff`), 3 clauses: lifetime → PositiveSelfSimilarMarkovProcesses §1.1; tail condition → §4.1; transforms → §2.3.
- Source locators checked against the text: 1 of 10 (CPU, Corollary 7, printed pp. 12–13 of the arXiv text, CPU line 506; the venue at CPU line 6).
- Library declarations opened at the pin: `LevyTriplet` and `LevyTriplet.exponent`, `HasLevyTriplet` (`TauCeti/Probability/InfinitelyDivisible/`), `IsLevyProcess` (`TauCeti/Probability/LevyProcesses/Basic.lean`), `Measure.gwKernel`, `Measure.pgf_gwKernel_pow_apply`, `markovChainLaw`, both `Martingale` sampling theorems in `TauCeti/Probability/Martingale/ContinuousStopping.lean`, `nnvolume`, `RepresentsLaplaceOnIoi`, Mathlib `Measure.convolutionPower`.
- Cross-roadmap citations resolved: 18 rows above, all on main; StableHeightProcess §3.6 `csbpExponent` compared with §4.2.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; `#check @name` run for all 20 theorems and each elaborated type compared with its README statement, no binder lost; one-tactic probes (`simp`) on `existsUnique_driver`, `law_unique`, `existsUnique_flow` closed nothing.
- Dependency check: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- `metadata.toml`: `topic = "math.PR"`, `core = true`.
- Overlap check: read PositiveSelfSimilarMarkovProcesses, GrowthFragmentations, SelfSimilarFragmentations, LevyFluctuationTheory, LevyExponentialFunctionals; nothing shared with these. Shared with suppliers: the triplet exponent (owner SpectrallyPositiveLevyProcesses §1.2) and the Lévy path law (owner SkorokhodSpace §4.4), R01; the stable flow (owner StableHeightProcess §3.6, cited). No other roadmap, open or on main, states continuous-state branching laws.
- Filed text: none found.

Source independence: 6 passages compared with 1 source (CPU), none shared; largest share K, 9 of 10 locators; contents not compared with K: its text and its list of sections could not be read.
Research link: The classification, the Lamperti representation and Grey's criterion are Chapter 12 of Kyprianou (2014) as the README cites it; the generation limit is the setting of Caballero, Pérez Garmendia and Uribe Bravo (2013), Corollary 7, which attributes the non-immigration case to Grimvall (1974). Rests on the README and CPU.
Scope: mainstream mathematics — Kyprianou, Fluctuations of Lévy Processes with Applications, Springer 2014 (publisher from the DOI prefix; text not read); Caballero–Pérez Garmendia–Uribe Bravo, Annals of Probability 41 (2013), 1585–1627 (read from the reprint's header). No cited author matches the pull request's author. Lowest rung: pinned Lévy triplets and the BGW kernel.

## Filed text

Filed text: none found.

## Not verifiable

- K (Kyprianou, 2014): (12.6), (12.7), (12.8), (12.17), Theorems 12.1, 12.2(i), 12.2(ii), 12.3 and 12.5, cited in §§1.1, 1.2, 2.2, 3.1, 3.2 and 4.1: the DOI resolves only to the publisher's paywalled page and no recorded copy was found. The statements themselves were checked by computation (table above), not against the book.
- Wording and arrangement against K, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: Kyprianou's Chapter 12 carries 9 of the README's 10 source locators and could not be read; neither its wording nor its section order was compared with Layers 1–4.
- Licence: "Scope and ownership" links a file of the PaperLib repository (google-deepmind/formal-papers) as a comparison; that file was not opened, and no declaration here bears its name `lampertiProcess`.
