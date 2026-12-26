# Review of LocalTimesOfSemimartingales (pull request #8413 at a0ffbf0)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of design rather than of truth: every statement, Check and worked value recomputed here is correct. The Lean file states all thirteen theorems for a hypothesis-bearing structure that stands in for the stochastic integral (R01), and the jointly measurable version of the parametrized integrals, on which all of Layer 3 rests, is proved by no section here or in a supplier (R02). There are one small correction and one format note, neither blocking. The five cited texts (three blog posts, two lecture scripts) could not be read through the project's sources service, so no locator was checked against its text; that, and the order of the sections against the first blog post, is left to the human reviewers.

## R01 (P2) — Every theorem of `Suggested.lean` is stated for a structure that stands in for the stochastic integral, so no headline is stated about a semimartingale, and the stand-in has narrowed the roadmap

An implementer who closes every `sorry` has proved nothing about a semimartingale: the file's theorems quantify over `S : SemimartingaleCalculus 𝓕 P X`, a structure of seventeen fields in which `integral` and `qvc` are arbitrary data constrained by hypotheses, and no statement says that a semimartingale provides one. The README says so itself, in §1.1 (lines 117–119): "The structure is the form the targets take in `Suggested.lean`, where the integral is not available; it is to be replaced by SemimartingaleIntegration's `semimartIntegral` and brackets." A headline whose carrier is missing at the pins is named in the module docstring as not statable, with nothing stated in its place; an encoding of the missing carrier by its expected properties is such a replacement. I checked the pins: `semimartIntegral`, `IsSemimartingale` and `semimartQuadVariation` occur in no file of the pinned Mathlib or Tau Ceti; they are declarations of `TauCetiRoadmap/SemimartingaleIntegration/Suggested.lean`, which a roadmap's Lean file cannot import. StochasticDifferentialEquationsWithJumps, on main, meets the same absence by naming its §1.5 as not statable.

The stand-in also decides mathematics. The scope section (lines 467–468) leaves out the version continuous in time and càdlàg in the level for continuous semimartingales because it "needs the canonical decomposition of X in the calculus of §1.1": the decomposition exists for every continuous semimartingale (StochasticCalculus §4.3 states it), and is missing only from the structure. And the stochastic Fubini field is kept as a hypothesis "until StochasticCalculus §3.5 is available in this form" (lines 112–113), which is R02.

The smallest change: state the README's targets for a real càdlàg semimartingale with the integral of SemimartingaleIntegration §5.3 and the bracket of §8.2–§8.3 (the list of §1.1 stays, as the list of the supplier properties the routes use, without "to be replaced" and "until … is available"); in the module docstring, name the headlines (§§2.1, 3.2, 3.3, 3.4, 3.5) as not statable at the pins for want of `semimartIntegral` and `semimartQuadVariation`, and keep in the file only what is stated on pinned carriers. If the abstract calculus is meant as an object of the roadmap in its own right, the README would have to own it as a definition, with the theorem that a semimartingale provides it as a numbered target, and the restriction of the scope would still need another reason.

## R02 (P2) — The jointly measurable version of the integrals `∫ h(b, X₋) dX`, on which §§3.1–3.5 rest, is proved by no section of this roadmap or of a supplier

§3.1 obtains the jointly measurable local times, and §3.2 the Meyer–Itô–Tanaka formula, from the last property of §1.1: for a finite measure μ on ℝ and bounded jointly Borel h, a version of `∫ h(b, X₋) dX` measurable in `(b, t, ω)` and the exchange of the two integrals. §1.1 cites StochasticCalculus §3.5 for it. That section, as it is on main, asks for stochastic Fubini "on finite parameter/time spaces under explicit square-integrability (and its localized form)" with a locator to Protter, Chapter IV, §6, Theorems 64–65; its text states no version measurable in the parameter and no statement for a measure on ℝ. The README agrees that the supplier does not give what is used (lines 110–113): the form "remains a hypothesis of the structure until StochasticCalculus §3.5 is available in this form". So the clause is assumed in the structure, attributed to a supplier that does not state it, and proved nowhere; whoever implements §1.1 cannot discharge it from the cited sections.

The smallest change is to give it an owner in this pull request: either a section of this roadmap after §1.5 (for bounded jointly Borel h and a finite measure μ: existence of a version measurable in `(b, t, ω)`, càdlàg in t, and the exchange of integrals at every time, from SemimartingaleIntegration §§5.3–5.4 by dominated convergence and a monotone-class argument), cited on the `*Needs:*` lines of §§3.1 and 3.2; or a new section at the end of Layer 3 of StochasticCalculus stating the same, cited from §1.1.

## C01 — Every locator of the roadmap points to a blog post or to lecture notes; the headline theorems are textbook results and carry no locator into a refereed text

A reader who wants to check Tanaka's formula, the Meyer–Itô–Tanaka formula or the occupation-time formula against a published statement finds only Lowther's three posts and Gubinelli's two scripts in the References, and the project's sources service could fetch none of the five. StochasticCalculus §§6.6 and 7.5, on main, cite Revuz–Yor, *Continuous Martingales and Brownian Motion*, Chapter VI, §1, for the Brownian and continuous cases of the same formulas, and SemimartingaleIntegration cites Protter's *Stochastic Integration and Differential Equations*, whose Chapter IV treats local times of general semimartingales. Adding a locator into one of them at §§2.1, 2.2, 3.2, 3.3 and 3.4, beside the existing ones, would do; I did not open either book, so the exact theorem numbers are the author's to read.

## N01 — Two declared names are absent from the README, and a few lines are long

`leftDeriv` and `IsLocallyBoundedBorel` are declared in `Suggested.lean` and named nowhere in the README (the Conventions bullets on `f′₋` and on admissible integrands are where they would go). Line 136 of `Suggested.lean` has 117 characters; README lines 113, 231 and 376 exceed 100.

## Questions for the author

- §3.4 is stated for continuous local martingales only. Does Lowther 2020c (or Revuz–Yor, Chapter VI, §1) give, for every continuous semimartingale `X = X₀ + M + A`, a version continuous in t and càdlàg in the level, with jump `2∫ 1{X = a} dA` at a? If so, §3.4 is its special case and the general statement belongs in Layer 3, the Check on `|B|` in §3.5 being an instance. I could not read either text.
- Which of the properties of §1.1 does SemimartingaleIntegration give only for a version of the integral? `isCadlag_integral` and `qvc_Iic_lt_top` are asked for every ω, the supplier's statements hold almost surely; a sentence in §1.1 saying that a version is chosen would settle it. I could not test it in Lean, since the supplier's declarations cannot be imported.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions: `J^a` term | `X_{s−}>a`, `X_s<a`; `X_{s−}≤a`, `X_s>a`; `X_s=a` | `|X_s−a|−(X_s−a)=2|X_s−a|`; `|X_s−a|+(X_s−a)=2|X_s−a|`; 0 | agrees with "2|X_s−a| when signs differ" | none |
| Conventions: `f″(da)` | `f=|x−b|` | `f′₋=−1` on `x≤b`, right limit at b is 1; mass of `{b}` = 2 | `2δ_b`, as §3.2 Check | none |
| 1.1 calculus (Itô with `[X]ᶜ`) | supplier §9.1 target 4 with `d[X]=d[X]ᶜ+Σ(ΔX)²δ` | `½f″(X₋)(ΔX)²` terms cancel; atomless `[X]ᶜ` lets `X_s` replace `X_{s−}` | field `ito` equals the supplier's formula | R01, R02 |
| 1.2 Meyer | `f` C²: increment over `(s,t]` | `½∫f″(X)d[X]ᶜ + ΔJ^f ≥ 0`; mollifier on `(0,∞)` gives `fₙ′→f′₋` | increasing; needs only fields | none |
| 1.3 finite variation | `f=(x−a)⁺` | `f′₊−f′₋=1{·=a}`; both `f(X)−∫f′±(X₋)dX` increasing | difference of two increasing processes | none |
| 1.4 level integral vanishes | BM; `Y=√2B−I` | BM: bracket `∫1{B=a}ds`, mean 0; Y: `∫1{Y=0}dY=−I`, `E(−I₁)=√2·√(2/π)=2/√π` | theorem and negative control agree | none |
| 1.5 continuous part | `x²`; `X=−t+N`, `x²` | `A^f=[X]ᶜ`; `[X]ᶜ=0`, `V=N` | Checks true | none |
| 2.1 Tanaka (headline) | half-sum and half-difference with `X−a=X₀−a+∫1dX`; one-jump path, `t=1/2`; jump from level | `(sgn+1)/2=1{x>a}`, `(sgn−1)/2=−1{x≤a}`; `L=1/2+1−3/2=0`; `L=1+1−2=0` | identities and Checks true | none |
| 2.1 Check, `Y=√2B−I` | three conventions for `sgn(0)` | `½L⁰=∫1{Y=0}dY=−I`: `2(−I)`, `−I`, `0` | agrees with SpectrallyPositiveLevyProcesses §3.3 | none |
| 2.2 support | route with `τ=inf{t≥u: X_t<1/n}`; time 0 in Lean | `X_{s−}≥1/n` on `(u,τ]`; Stieltjes measure on `ℝ≥0` gives the bottom point mass 0 | true; Lean set may contain 0 harmlessly | none |
| 2.3 Skorokhod | `X=−1` then `1` at time 1, `a=0` | `L⁰=0+2−2=0`; `Y=−1+2=1`, `max(0,sup Y)=1` | continuity needed; Check true | none |
| 2.4 positivity | `X_t=t`; BM | `L⁰_t=t−t=0`; `E L⁰₁=E|B₁|=√(2/π)`; bound `ε/δ` | theorem and controls agree | none |
| 3.1 joint version | fields used | `fubini` with `h(a,x)=sgn(x−a)`, any finite μ; jumps by GeneralTheoryOfProcesses §1.11 | exists, given the Fubini clause | R02 |
| 3.2 Meyer–Itô–Tanaka (headline) | `|x−b|`; `x²`; unbounded `f″` | Tanaka at b; `∫L^a_t da=[X]ᶜ_t`; `L^a_t=0` for `|a|≥K` on `{sup|X|<K}` so integral finite | true as stated, for each t a.s. | none |
| 3.3 occupation (headline) | BM; `X=−t+N`; `t=0` | `∫g(B_s)ds=∫g(a)L^a_t da`; both sides 0; both sides 0 | true; one null set by countable family | none |
| 3.4 continuity (headline) | `X=|B|`; exponents | `L^x=0` for `x<0`, `E L⁰₁=2√(2/π)`; BDG+Jensen give `(b−a)^{p/2}`, `p/2>1` | local-martingale hypothesis needed; route consistent | question |
| 3.5 density (headline) | BM; `X=|B|`, `a=0` | limit `L⁰_t`; `(2ε)⁻¹∫₀^ε L^x dx → L⁰/2` | continuity in level needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemimartingaleIntegration §4.5 | yes | yes | target 1, ucp implies convergence in measure at each time |
| 1.1 | SemimartingaleIntegration §5.1 | yes | yes | target 2 |
| 1.1 | SemimartingaleIntegration §5.3 | yes | yes | targets 3 and 6 |
| 1.1 | SemimartingaleIntegration §5.4 | yes | yes | targets 2, 3, 4, 8 |
| 1.1 | SemimartingaleIntegration §5.6 | yes | yes | target 3 |
| 1.1 | SemimartingaleIntegration §8.1 | yes | yes | target 11 |
| 1.1 | SemimartingaleIntegration §8.2 | yes | yes | targets 1 and 3 |
| 1.1 | SemimartingaleIntegration §8.3 | yes | yes | target 2 |
| 1.1 | SemimartingaleIntegration §8.5 | yes | yes | target 7 |
| 1.1 | SemimartingaleIntegration §9.1 | yes | yes | target 4 |
| 1.1 | StochasticCalculus §3.5 | yes | no | no version measurable in the parameter: R02 |
| 1.2 | SemimartingaleIntegration §8.1 | yes | yes | target 12 |
| 1.4 | SemimartingaleIntegration §8.1 | yes | yes | target 12 |
| 1.4 | GeneralTheoryOfProcesses §4.6 | yes | yes | target 10 |
| 3.1 | GeneralTheoryOfProcesses §1.11 | yes | yes | target 6 |
| 3.4 | StochasticCalculus §4.3 | yes | yes | `continuous_bdg`, with stopping times |

- Source locators checked against the text: 0 of 21 (no text could be read).
- Library declarations opened at the pin: `ProbabilityTheory.IsAEKolmogorovProcess.exists_continuous_modification` (`TauCeti/Probability/Process/Kolmogorov/Chentsov.lean`, hypothesis `1 < q`), `MeasureTheory.Locally`, `Monotone.stieltjesFunction` and `botSet` (`Mathlib/MeasureTheory/Measure/Stieltjes.lean`), `LocallyBoundedVariationOn`, `TendstoInMeasure`, the left-derivative lemmas of `Mathlib/Analysis/Convex/Deriv.lean`; no local time, Tanaka or occupation formula for processes in either library.
- Cross-roadmap citations resolved on main: 16 on `*Needs:*` lines (table above), and StochasticCalculus §§6.6, 7.5, SpectrallyPositiveLevyProcesses §3.3 and Layer 4, StableHeightProcess §3.6 in prose; the quotation of SpectrallyPositiveLevyProcesses §3.3 matches.
- Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 812 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder; `metadata.toml` has `topic = "math.PR"`, `core = true`.
- Elaboration: `Suggested.lean` elaborates with thirteen `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy: none of the thirteen closes; no padding.
- Pull request text against the head: 6 imports, 13 theorems, 8 definitions, the suppliers and the locators all as described; nothing to correct.
- Filed text: none found.
- Downstream use: Tanaka's formula for a càdlàg semimartingale (§2.1; used by the Check of SpectrallyPositiveLevyProcesses §3.3), 5 clauses: semimartingale → SemimartingaleIntegration §3.1 (absent at the pins, R01); `∫ sgn(X₋−a) dX` → SemimartingaleIntegration §5.3; `L^a` → §§1.5, 2.1; `J^a` → Conventions; all t outside one null set → §2.1.
- Downstream use: Meyer–Itô–Tanaka formula (§3.2), 5 clauses: convex f, `f′₋` → Mathlib `ConvexOn`, `derivWithin`; `f″(da)` → Mathlib `Monotone.stieltjesFunction`; jointly measurable L → §3.1, which needs the measurable version of the parametrized integrals → no provider (R02); jump sum → Conventions; each t a.s. → §3.2.
- Downstream use: occupation-time formula (§3.3), 4 clauses: `[X]ᶜ` → SemimartingaleIntegration §8.3; L → §3.1; Borel `g ≥ 0` → Mathlib; one null set for all t and g → §3.3.

Overlap check: read BrownianRayKnightTheorems, StochasticCalculus, SemimartingaleIntegration; searched GeneralTheoryOfProcesses, LevyProcesses and StochasticDifferentialEquationsWithJumps for local times, Tanaka and occupation formulas (no hit). Brownian local time: owner StochasticCalculus §6.6, cited and not a target here; nothing else shared.

Source independence: 0 passages compared with 0 sources (none of the five texts could be read); largest share Lowther 2020a, 11 of 21 locators; contents not compared.

Research link: Tanaka's formula and the occupation-time formula are what StochasticCalculus §7.5 uses, after Revuz–Yor, Chapter VI, §1, for its generalized Itô formula, and SpectrallyPositiveLevyProcesses §3.3 fixes its local-time normalization by Tanaka's formula. The line rests on those READMEs on main, not on a source read here.

Scope: mainstream mathematics — probability; the headline formulas are textbook results (Revuz–Yor, Continuous Martingales and Brownian Motion, Springer, Chapter VI §1; Protter, Stochastic Integration and Differential Equations, Springer, Chapter IV), cited so on main; publisher pages were unreachable, so venues are unverified there. No cited author matches the pull request's author.

## Not verifiable

- Lowther 2020a, 2020b, 2020c (blog posts) and Gubinelli 2020a, 2020b (lecture scripts): the sources service refused both hosts, since the addresses name no author of the work; every locator of §§1.2–3.5 is therefore unchecked, and neither the wording nor the arrangement was compared.
- Revuz–Yor and Protter at the publisher's pages: the pages returned an error on each attempt; the chapters named in C01 and in the `Scope:` line are from the citations on main.
- The properties of §1.1 against the supplier's Lean declarations: the supplier's module cannot be imported, so the comparison was made on the README texts only.

## Source issues

- none

## For the human reviewers

- Licence: all five references are web texts (three posts on almostsuremath.com, two scripts on mgubi.org) that the sources service could not classify as author pages; no refereed text is cited (README lines 547–562).
- Not tested: Lowther 2020a holds 11 of 21 locators and its text was not read. §§1.2, 1.3, 1.4, 1.5, 2.1, 2.2, 2.3, 2.4 cite its Lemma 1, Corollaries 3, 4, Lemma 5, Definition 6, Lemmas 7, 10, 15, in that order; the `*Needs:*` chain forces most of this order.
