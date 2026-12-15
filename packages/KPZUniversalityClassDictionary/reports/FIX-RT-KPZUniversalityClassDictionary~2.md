# FIX-RT-KPZUniversalityClassDictionary~2: repair of red-team round 2

Two red-team passes (RT-KPZUniversalityClassDictionary~2a and ~2b) both accepted the package with
no finding. Together they list five items: pass a has three format notes, and pass b has one small
correction and one format note. No two items overlap, so there are five sections. Each was checked
against main, the pins and the cached sources. None is disputed. Only `README.md` changed;
`Suggested.lean`, the supplier addition, `additions.json`, `design/plan.json` and `sources.toml`
are unchanged.

## RT-KPZUniversalityClassDictionary~2a/N01 (format note) — applied

2.1 *Needs:* "StochasticCalculus §1.4, §6.2, Layer 8 and §8.4" → "§1.4, §6.2 and §8.4". Layer 2
Dependencies: "§6.2 (reflection), Layer 8 (Cameron–Martin) and §8.4" → "§6.2 (reflection) and
§8.4". Neither 2.1 nor 2.2 uses Cameron–Martin directly; only §8.4's own route does. 8.3 keeps its
Layer 8 citation, as the contract already says.

## RT-KPZUniversalityClassDictionary~2a/N02 (format note) — applied

The Conventions bullet "Space-time" gains a sentence. Noise domains and the domains of 7.1 and 8.1
are written time first, and so are g(r, y), K(s, x; t, y), Z(r, x) and h(t, x). The solutions
u(x, t) of 7.2 are space first, as in QRV. Both orders in 7.2 are now explained.

## RT-KPZUniversalityClassDictionary~2a/N03 (format note) — applied

4.1, condition 2: "S can be coupled with … R (1.2) so that S(0, ·) = R₁, and for every … there is
almost surely a random K" → "There is a coupling of S with … R (1.2) in which S(0, ·) = R₁ and,
for every …, almost surely there is a random K". The content is unchanged.

## RT-KPZUniversalityClassDictionary~2b/C01 (small correction) — applied

I took the reviewer's second repair. In 5.2, "a_(n,j) bounded and 𝓕_(r_(n,j))-measurable" →
"a_(n,j) 𝓕_(r_(n,j))-measurable". A new sentence adds that clipping the heights changes g_n and
its sum only on an event of small probability, so bounded heights (DQS §2) give the same
integrals. The Check's Gaussian heights are now admissible, and "space-time form of
`IsItoIntegral`" is now exact.

## RT-KPZUniversalityClassDictionary~2b/N01 (format note) — applied

9.1: "(AKQ §5.1, stated there from (0, 0) to (1, x))" → "(AKQ §5.1, stated there from the origin
to (x, 1))". AKQ §5.1 sets (t_(k+1), x_(k+1)) = (1, x) in (time, space) order (AKQ2014 line 833).
In the README's (x, s) order that point is (x, 1).

## Pattern repairs beyond the named lines

- **N01.** Every other "Layer 8" citation of StochasticCalculus was checked: the *Needs:* line of
  8.3, the Layer 8 Dependencies and the contract row. Each is for the drift (Cameron–Martin) form
  of the Hariya–Yor law (8.3) and stays.
- **N02 and N01 of pass b.** Every coordinate pair in the README was scanned (a grep for pairs
  opening with 0, 1, r, s or t, plus a read of Layers 5, 7, 8 and 9). Points and four-parameter
  fields are space first throughout: (x, s), ℝ⁴↑, Z(x, s; y, t), the last passage pairs (x, ℓ) of
  3.2 and the points of 3.1. The time-first arguments are exactly those the new Conventions
  sentences name: the noise and equation domains of 5.1, 7.1 and 8.1, g(r, y) and the integrand
  (s, y) of 7.1, K(s, x; t, y) (Conventions, 1.2), Z(r, x) and h(t, x). Pass b's N01 was the only
  source point written in the source's time-first order.
- **C01.** The other sentences of 5.2 that use boundedness stay. The elementary-integrand Check
  with F bounded is a special case. The last bullet, with F bounded and 𝓕_r-measurable, is still
  true. 8.1's appeal to it "on the events {c ≤ n}" is still valid. `Suggested.lean` declares no
  Walsh integral. StochasticCalculus §3.2's `ElementaryIntegrand` has bounded heights, and the new
  sentence reconciles the two.
- **N03.** No other passage of the README, `Suggested.lean` or the addition uses the phrase "can
  be coupled".

## The adversarial pass (changed statements)

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 5.2 definition, heights not bounded | the Check's step integrands on dyadic grids of [0, 1] | heights M_(r_i)([0, 1]) ~ N(0, r_i) are 𝓕_(r_i)-measurable (5.1); energy ∫₀¹ \|g_n − M_r\|² dr → 0 a.s. by uniform continuity of the modification; sums ½(M₁² − Σ(ΔM)²) → ½(M₁² − 1) in L² | admissible; I = ½(M₁² − 1) |
| 5.2, clipping gives the same integrals | m_n with P(max_j \|a_(n,j)\| > m_n) < 1/n (finitely many j) | the clipped g̃_n equals g_n off an event of probability < 1/n, so the energy and the elementary sum are unchanged there, and both limits in probability are unchanged | holds both ways |
| 5.2, a heavy-tailed height | a 𝓕₀-measurable Cauchy a on (0, 1/n] × A, g = 0 | energy a²\|A\|/n → 0 in probability; sum a·M_(1/n)(A), with M_(1/n)(A) ~ N(0, \|A\|/n) independent of a, → 0 in probability; I = 0, the integral of g = 0 | no spurious integral |
| 5.2 uniqueness bullet, heights not bounded | the energy estimate | P(\|Σ a ΔM\| ≥ δ) ≤ ε/δ² + P(energy ≥ ε), by stopping at the first grid time where the energy passes ε; this is the argument of `TauCeti.Probability.IsFilteredPreBrownianReal.tendstoInMeasure_simpleGains_of_energy`, whose file says at the pin that the heights need not be bounded | holds |
| 5.2 Check, mean and isometry | M₁ ~ N(0, 1) | E[½(M₁² − 1)] = 0; Var = ¼·Var(M₁²) = ¼·2 = ½ = ∫₀¹ r dr | holds |
| Conventions, time-first sentence | each object named | 5.1 "ℝ × D … time first"; 7.1 "(t₀, t₀ + T] × D", Z(r, x); 8.1 "(t₀, t₀ + T] × D", h(t, x); 5.2 g(r, y); 1.2 K(s, x; t, y), with s and t times; `extendedAiryKernel (s x t y)` in `Suggested.lean` | holds |
| Conventions, 7.2 exception | 7.2 planar and one-dimensional | u(x, t) on ℝ² × (0, T]; K_(x,t)u(y, s), with (y, s) space first; noise domain (0, T] × ℝ time first, which the noise clause covers | holds |
| 4.1, condition 2 reworded | quantifier order; S(0, ·) | ∃ coupling, then ∀ (x, y, z) ∈ ℚ>0 × ℚ², then a.s. ∃ K, then ∀ k ≥ K, the same order as before and as DOV Definition 1.2(ii); the one-point Check reads S(0, y − x) = R₁(y − x) under the coupling | holds |
| 9.1 locator | AKQ §5.1 endpoints | AKQ: (t₀, x₀) = (0, 0), (t_(k+1), x_(k+1)) = (1, x); 9.1 from (x, s) to (y, t) at x = s = 0, y = x, t = 1 gives AKQ's measure | holds |
| 2.1 *Needs:* without Layer 8 | positivity route; Checks | §8.4 (full support), §1.4 (bridge map), §6.2 (the e^(−2m²) Check); Cameron–Martin enters only §8.4's route (§8.2), cited by the unit itself | holds |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | StochasticCalculus §1.4 | yes ("transformations") | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes ("reflection and one-dimensional exits") | yes | reflection, for the acceptance Check |
| 2.1 | StochasticCalculus §8.4 | the package's addition; Layer 8 ends at §8.3 on main | yes | full support of Wiener measure |
| Layer 2 Dependencies | StochasticCalculus §1.4, §6.2, §8.4 | as above | yes | same three sections as the *Needs:* line |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes ("predictable measures", "simple-process completion") | yes | series form; §3.2's elementary integrands have bounded heights, which the new sentence shows give the same integrals |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law; line unchanged |

## Checks run

- **Elaboration.** `lake env lean packages/KPZUniversalityClassDictionary/Suggested.lean`, run
  from the content checkout, took 1.9 s and exited 0 with no errors and 12 `declaration uses sorry`
  warnings (one per theorem). The file is byte-identical to the round's starting version.
- **Binders.** I appended `#check @name` for all 24 declarations to a scratch copy and elaborated
  it once. After the position prefixes were stripped, the 24 elaborated types were identical to
  those from the recorded signature file. No statement changed.
- **Dependency check** (`gate --depcheck … --movable --content …`):

      depcheck: 31 roadmaps, 121 edges, 0 problem(s)

  No UPWARD or CYCLE line. Dropping "Layer 8" from 2.1 removes no edge, because StochasticCalculus
  is still cited.
- **Scratch gate.** I ran `gate . KPZUniversalityClassDictionary --base HEAD~1` with the unedited
  package as the base. Every count was 0 (`set_option`, `latex`, `prnum`, `residue`,
  `private-paths`, `imports`, `statement-hygiene`, `readme-ids-missing`, `layer-ids`, `depcheck`,
  `gaps`, `stray-files`, …), and the result was `OK`.
- **Sources.** No new source was needed. The AKQ §5.1 and DQS §2 locators were already in the
  manifest and were read in the cached texts (AKQ2014 lines 827–833; DQS2011 line 487, bounded
  𝓕_a-measurable heights). There is no `needs-references.toml`.

## For the maintainer

- No Lean name changed, no roadmap cites this one, and no supplier edge was added or removed (121
  edges).
- No new construction was introduced, so ownership is unchanged. No item is a re-raise.
- The two passes report a misprint in Dau2023 Lemma 2.2 item 4 and one in AKQ2014 (24), and pass a
  one in BCY2023 Definition 4.1. These are source issues that the README already avoids, and they
  need no edit.
