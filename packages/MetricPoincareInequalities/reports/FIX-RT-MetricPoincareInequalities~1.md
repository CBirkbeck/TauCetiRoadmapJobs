# FIX-RT-MetricPoincareInequalities~1

Repair of red-team round 1 (passes a and b) on the package of MetricPoincareInequalities. The
two reviews raise the same finding, so one section below settles both.

## RT-MetricPoincareInequalities~1a/F01, RT-MetricPoincareInequalities~1b/F01 (P2) — applied

Both reviews are right. On one state, P = (1) and π = u: every map has Var = 0, so
γ_2(P; ℝ) = 0 (1.1(a), third API item). (P + Pᵀ)/2 = (1) has spectral gap 0: Tau Ceti
`ProbabilityTheory.Kernel.spectralGap` (`TauCeti/Probability/MarkovChain/DirichletForm.lean`)
is `sInf` over the Rayleigh quotients of the functions of nonzero variance. That set is empty,
so the gap is the junk value 0, and its reciprocal is ∞. The last sentence of 1.2(c) therefore
read 0 = ∞, although the opening of 1.2 said it held for every nonempty V.

Changed:
- Opening of 1.2: "Item (a) assumes … two states; the other items hold for every nonempty V" →
  "Item (a), and the last sentence of (c), which applies (a) to (P + Pᵀ)/2, assume that V has at
  least two states; the other statements hold for every nonempty V".
- 1.2(c), last sentence: "Q* = Pᵀ, and γ_2(P; ℝ) is the reciprocal spectral gap of (P + Pᵀ)/2" →
  "Q* = Pᵀ; if V has at least two states, then γ_2(P; ℝ) is the reciprocal spectral gap of
  (P + Pᵀ)/2, by the identity above and (a) applied to (P + Pᵀ)/2".
- 1.2 Checks: a new negative Check gives the one-state instance (0 against ∞). It also notes that
  the rest of (c) holds on one state, because every energy vanishes.

Searched for the same pattern elsewhere. I looked at every other statement that applies 1.2(a)
or reads off a reciprocal gap:
- the Summary headline: already assumes "at least two states";
- the second sentence of (a): inside (a);
- the Λ_H Check of 1.2: σ > 0 forces two states, since one state has gap 0;
- the ℚ/ℝ Check of 1.3;
- the n-cycle Check of 3.8 (n ≥ 3);
- the ℤ/3 Check of 3.9.

None asserts anything on one state. Lean has no statement of 1.2(c), and
`poincareConst_real_eq_inv_spectralGap` already carries `[Nontrivial V]`. `Suggested.lean` is
unchanged.

## Small corrections and format notes

None of these is disputed. One is applied in a form that keeps the filed wording.

- **~1a/C01** (star Check of 2.4): applied. The Check now says "k ≥ 2 legs". For k = 1,
  G(r) = (1 − r)², so V* = 0 at the leaf. For k = 2, G = 1 + r², V* = 1 and Var = 2 = 2V*.
- **~1a/C02** (Conventions, 0·∞): applied. "never meet 0·∞ unless every constant involved is 0" →
  "never meet 0·∞". If one two-map constant is 0, then K vanishes on X, so every two-map constant
  for K is 0. Every other factor is a finite real: C, γ, 8γ_S + 2, t/(t − 1).
- **~1a/N01** (sections named for comparison): applied in the Dependencies of Layer 3, in the
  form Layer 1 already uses: "3.8 names ComparisonOfMarkovChains §§1.3 and 1.4, and 3.10 names
  OptimalTransport §3.1, for comparison only". The `*Needs:*` lines are unchanged.
- **~1a/N02** ("max(2, 8c₀γ²)" in 4.12(b)): applied differently. The filed §12(b) has the words
  "t ≥ max(2, 8c₀γ²)", and the brief's wording rules do not ask for a change, so they stay. A
  clause was added: "(that is, t ≥ 8c₀γ², as c₀ ≥ 1 and γ ≥ 1)". Here c₀ ≥ 1 is in 3.10(b) and
  γ ≥ 1 in 4.12(a).
- **~1b/C01** (hypotheses of 1.2(b) unused): kept, which is the first of the two options the
  review gives. The claim is true: both directions of the route are linear in the coefficients of
  Q and π. But (Q, π) are the standing conventions of every section, and the README and
  `poincareConst_innerProductSpace_eq_real` agree on them. Dropping them would widen one statement
  beyond the roadmap's conventions, and nothing asks for that.
- **~1b/N01** (bare ids of other roadmaps in Scope and ownership): applied. Each one now carries
  its roadmap's name and a sign:
  - MarkovChainMixing §§2.1, 2.4;
  - ComparisonOfMarkovChains §§1.1–1.4;
  - ExpanderConstructions §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 4.1;
  - ExpanderGraphs §§1.2 and 2.2;
  - CATZeroSpaces §§1.1, 1.3, 3.2, 3.4, 6.1;
  - OptimalTransport §§0.1 and 3.1;
  - HarmonicMapsDictionary Layer 1 and HarmonicMapsDictionary §2.3.

  The bare ids under the `### From TauCetiRoadmap.<X>` headings are left as they are, because the
  heading names the roadmap.
- **~1b/N02** (4.11 `*Needs:*` and §1.2): applied. "§§1.1 and 1.2" → "§1.1; §1.2 (for the
  Checks)". The section check accepts it.
- **~1b/N03** (MNB year): applied. "Analysis and Geometry in Metric Spaces 1 (2013), 163–199" in
  References. The manifest's `venue` read "(2012)", which disagreed with its own `year = 2013`
  and with the DOI 10.2478/agms-2013-0003, so it was corrected to "(2013)". Nothing else in
  `sources.toml` changed.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 opening (which items assume two states) | one state, each item | (a) 0 against ∞, excluded; (b) 0 = 0; (c) all energies 0, Q*(x, x) = π(x)·1/π(x) = 1 stochastic, γ_p = 0 = 0; (d), (d′) γ⁺_2 = 1 = 1/(1 − 0) | true as now scoped | F01 |
| 1.2(c) last sentence, two or more states | swap S on two states; rotation ρ of ℤ/3 | S: (S + Sᵀ)/2 = S, dirichletForm at (0, 1) is 1/2, Var_u = 1/4, so gap 2 and γ_2(S; ℝ) = 1/2 = 1/2. ρ: (P + Pᵀ)/2 has eigenvalues 1, −1/2, −1/2, so gap 3/2 and γ_2 = 2/3, as the 3.9 Check uses | true | none |
| 1.2 new one-state Check | P = (1), u | γ_2 = 0; gap of (1) = sInf ∅ = 0, reciprocal ∞; rest of (c) 0 = 0 | the Check is correct and separates the scoped sentence from the unscoped one | added |
| 2.4 star Check, k ≥ 2 | k = 1, 2, 3 | k = 1: G = (1 − r)², V* = 0 at r = 1, excluded; k = 2: G = 1 + r², V* = 1, Var = 2; k = 3: G = 1 + (2/3)r + r², V* = 1, Var = 8/3; G − (V* + r²) = 2(k − 2)r/k ≥ 0 | true for k ≥ 2 | C01 |
| Conventions, 0·∞ | K ≡ 0; K = d² on two points; X empty with V nonempty | K ≡ 0: every γ⁺ = 0, products 0·0; d²: every γ⁺ ≥ 1 (constant maps), ∞ possible, never 0; X empty: no maps, every γ⁺ = 0 | no 0·∞ in 4.11 or 4.12 | C02 |
| 4.12(b) clause t ≥ 8c₀γ² | c₀ = γ = 1; c₀ = 2, γ = 3/2 | max(2, 8) = 8 = 8c₀γ²; max(2, 36) = 36 = 8c₀γ²; (a) needs t ≥ (2Cγ²)^(1/ε) = 8c₀γ² with C = 4c₀, ε = 1 | equivalent to the filed condition | N02 |
| 4.11 `*Needs:*` | the statement and route of 4.11 | use 1.1(b), (d) and the ExpanderConstructions sections; 1.2(d), (d′) appear only in the second, third and fourth Checks | qualifier true | N02 (b) |
| Scope ids | `roadmaps resolve` on the README | "Cross-roadmap citations found nowhere: None" | every signed id exists | N01 (b) |

`Suggested.lean` was not changed, so no binder could have moved. Its elaborated types are those
of the worker's `signatures.md`, and no new `#check` pass was needed.

## Checks

- Elaboration: `lake env lean packages/MetricPoincareInequalities/Suggested.lean`, run from the
  content checkout, exit 0. The only messages are the nine `declaration uses 'sorry'` warnings of
  the nine theorems (lines 99, 110, 120, 164, 188, 199, 213, 228, 257). There are no errors.
- Dependency check:

      depcheck: 110 roadmaps, 501 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- Section check:

      sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name was found nowhere.

There were no gate failures to repair. `additions.json` is still `{"additions": []}` and the plan
is unchanged (it has no `gaps` entries).

## For the maintainer

- No Lean name changed, and no section id was added, removed or renumbered.
- The consumers named in the README (SamplingFromExpandingNets I–II, ExtractionOfGaussianFlags I
  and III) cite this roadmap's sections for comparison only, and none of them cites 1.2(c).
- Nothing in the reviewed text (the reviews, sibling READMEs, sources) asked for anything outside
  this job.

## Beyond the filed text

- 1.2: a negative Check for the one-state instance of the last sentence of (c).
- Layer 3 Dependencies: one sentence naming the sections used for comparison only.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| §2 | 1.2 | reworded. The filed "Let V have at least two states" again covers the last sentence of (c), as filed (F01); (b), the rest of (c), (d) and (d′) still hold for every nonempty V, as the package had them (design review C03). No filed statement is weakened. |
| §11 | 4.11 | same statement; its `*Needs:*` line marks §1.2 as used by the Checks |
| §12 | 4.12 | same; the filed "t ≥ max(2, 8c₀γ²)" is kept word for word, with an equivalent clause added |
| §§8, 10 | 3.8, 3.10 | statements untouched; the Dependencies of Layer 3 name the sections used for comparison |
| Statement: Scope, Neighbours | Scope and ownership | reworded; ids of other roadmaps now carry their roadmap's name and a sign, and the citations are the filed ones |
| Known sources | References, `sources.toml` | same keys; the year of [MNB] is printed, and the manifest's venue year agrees with its year field |

## Doubts about the filed text

None.
