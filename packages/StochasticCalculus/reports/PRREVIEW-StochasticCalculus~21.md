# Review of StochasticCalculus (pull request #6683 at 09cbac8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `e96a68d`. Accepted: the change is confined to §10.2 (the explicit diffusion martingale problem, its equivalence with weak SDE laws, the well-posedness and strong Markov target, and a `*Needs:*` line), one sentence of Downstream consumers and one reference; the mathematics added was recomputed and is sound, the two supplier citations resolve, and Layers 0–3 are `main`'s line for line. One small correction (the new `*Needs:*` line), not blocking; the one source locator of the changed text could not be read and is left to the human reviewers.

## C01 — The new `*Needs:*` line of §10.2 omits Layers 3 and 5, which its route names

The line reads "Layers 4.3, 6 and 9; 10.1; OneParameterSemigroups Part A; OperatorTheory/PolarDecomposition PD-C19–PD-C27" (README line 3365). The route above it uses, by name, "S3's selected progressive integrals" (line 3334) and "S5.5's vector Lévy characterization" and "S5.5's predictable-version interface" (lines 3336–3337) for the reconstruction of the driving Brownian motion, and the local-martingale property of `f(X_t)−f(X₀)−∫Lf(X_s)ds` is Itô's formula of Layer 5. An implementer who reads the line as the list of what §10.2 rests on would not see these; nothing is out of order, since Layer 9 already rests on both. Adding "§§3.3 and 5.5 (and Layer 5's Itô formula)" to the line would make it complete.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.2: solution = law on `C([0,∞);ℝ^d)` making `f(X_t)−f(X₀)−∫₀ᵗLf(X_s)ds` a martingale, `f ∈ C_c^∞`, coefficients locally bounded Borel | `b=0,σ=1`; `b=x²,σ=0`; wrong model `Lf=f″` | `Lf=½f″`, Wiener measure solves it; `x²f′` bounded on `supp f`, so the integrand is bounded and "martingale" is meaningful; `L x²=1` against 2 pins the ½ | well defined | none |
| §10.2: time-dependent form (tests in `(t,x)`, `Lf` includes `∂_t f`, start at every `s`) | `b=0`, `σ=σ(t)`, `f=γ(t)x²` on a compact set | `(∂_t+L)f=γ′x²+γσ(t)²`; with `γ≡1` gives `E X_t²−E X_s²=∫_s^tσ²`, the Itô isometry value | consistent | none |
| §10.2: equivalence of weak SDE laws with the martingale problem, existence and uniqueness in law | `σ=0, b=0`; Tanaka `σ=sgn, b=0` | `σ=0`: both sides are `δ` on constant paths; Tanaka: `a=σ²=1`, problem for `½f″` has the one solution Wiener measure, matching §9.3's Check (law unique, no strong solution) | consistent with §9.3; hypothesis "locally bounded Borel" stated | none |
| §10.2: well posed, `x ↦ P_x` measurable, strong Markov, where S9 gives global weak existence from every time and law plus uniqueness in law | `b=x²,σ=0,X₀=1`; `b=min(2√|y|,2),σ=0,X₀=0`; `b=σ=0` | `x=1/(1−t)`: `x′=(1−t)⁻²=x²`, blows up at 1, existence fails; second: `X≡0` and `t²` (`2√(t²)=2t`), uniqueness fails, excluded by hypothesis; third: `P_x=δ_x`, measurable | true as stated; negative control in text correct | none |
| §10.2: "for S9's progressive coefficients only the local-martingale property is claimed" | `b_t=X_{t/2}`, `σ=0` | `X_t` depends on the past, so the state is not Markov; `f(X_t)−∫b_s f′(X_s)ds` is still constant | restriction correct | none |
| §10.2 `*Needs:*` line | sections named in the route | route names S3, S5.5, S9.5, S10.1, the two external suppliers; line lists 4.3, 6, 9, 10.1 and the two suppliers | Layers 3 and 5 missing | C01 |
| Downstream consumers: MarkovProcesses sentence | MarkovProcesses §§6.9, 7.5, 10.1 and its contract at this head | §6.9 "identifies the martingale problem of StochasticCalculus §10.2 … with the one of §6.1"; §7.5, §10.1 suppose it well posed; contract lists §§1.2, 2.2, 2.3, 2.4 | sentence true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.2 | OneParameterSemigroups Part A | yes (`Completed/OneParameterSemigroups/README.md`, "Part A — Strongly continuous semigroups") | yes | generator and resolvent of a strongly continuous semigroup |
| §10.2 | OperatorTheory/PolarDecomposition PD-C19–PD-C27 | yes (on `main`, Milestone C3) | yes | PD-C19 Moore–Penrose equations, PD-C27 invertible case |

- Previous review (of `fc68a67`): it had no finding. Its C01 (description said §10.2 was an instance of MarkovProcesses §6.1) is repaired: the description now says "§10.2 now states its diffusion martingale problem explicitly … It does not depend on MarkovProcesses". Its C02 (order with the other revision of Layers 0–3) is repaired: that revision is on `main`, this head has merged it, and the folder differs from `main` only in §10.2, one consumer sentence and one reference.
- Record: merge base and head have the same 11 layers and the same headings; no item removed; no Lean declaration removed, added or restated (`Suggested.lean` is identical to `main`'s).
- Source locators checked against the text: 0 of 1 in the changed passages (Ethier–Kurtz, Corollary 5.3.4, p. 295, not readable). None of the seeded sample's sections (1.1, 1.2, 1.5, 2.3, 3.1, 3.4, 3.5, 5.5, 6.1, 6.7, 7.2, 8.1, 9.6, 10.1, 10.3) is changed; §10.1 points to §10.2 ("constructed separately in S10.2"), which stays true; §§1.2 and 2.3, named by the new consumer sentence, carry the subjects it gives them.
- Roadmap text opened: MarkovProcesses README §§6.9, 7.5, 10.1 and its contract "From TauCetiRoadmap.StochasticCalculus"; PolarDecomposition README PD-C19, PD-C27; OneParameterSemigroups README Part A; this README §§2.2, 9.1–9.3, 10.1, Layer 10 Dependencies.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. MarkovProcesses is named only under Downstream consumers.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 41 `sorry` warnings, nothing else. The file is unchanged against `main`, so the one-tactic probe was not repeated; the one signature flagged as having lost `[MeasurableSpace Ω]` (`stochasticExponential`) is a pointwise formula whose type does not need it.
- The pull request's text: the StochasticCalculus paragraph of the description was read against the head, sentence by sentence; each holds. Changes outside the folder: only the pull request's own folders (MarkovDiffusionOperators, MarkovProcesses, SkorokhodSpace).
- Overlap check: read GeneralTheoryOfProcesses, SemimartingaleIntegration, FinancialMathematics (on `main`) and MarkovProcesses (this pull request); shared object: the martingale problem — the general theory on `D([0,∞);E)` is MarkovProcesses Layer 6, the diffusion problem on continuous paths with its well-posedness is StochasticCalculus §10.2, identified by MarkovProcesses §6.9; one direction of supply. The other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages of §10.2 compared with 0 sources (Ethier–Kurtz, which has the one locator of the changed passages, could not be read; the passages were set beside MarkovProcesses §§6.9, 7.5 and 10.1, which word the same notions differently); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §10.2 is the Stroock–Varadhan martingale-problem description of diffusions as in Ethier–Kurtz (1986), Chapter 5, and Karatzas–Shreve §5.4; it is the hypothesis of the jump-diffusion and diffusion-approximation theorems of MarkovProcesses §§7.5 and 10.1; this rests on the README's sources and that roadmap's citations.

Scope: mainstream mathematics — stochastic calculus (probability); headline targets in Karatzas–Shreve (Springer, 1998), Revuz–Yor (Springer, 1999), Protter (Springer, 2005), Ethier–Kurtz (Wiley, 1986), Mörters–Peres (Cambridge University Press, 2010); venues from the bibliographic records, publishers' pages not opened; no cited work is the pull request author's; the change adds no target of the contributor's own.

## Not verifiable

- Ethier–Kurtz, Corollary 5.3.4, p. 295 (§10.2 and the new References entry): the book is not among the texts held and is behind the publisher's paywall; the restated equivalence was checked by computation and against MarkovProcesses §6.9 only.
- Karatzas–Shreve §5.4 and Revuz–Yor, Chapter VII, §1 (untouched locators of §§10.1–10.2): cited by locator, texts not held.

## Source issues

- none

## For the human reviewers

- **Not tested.** The one source locator in the changed passages, Ethier–Kurtz (1986), Corollary 5.3.4, p. 295 (`TauCetiRoadmap/StochasticCalculus/README.md` line 3317 and the References entry), could not be read; number, page and wording were not compared with the book.
