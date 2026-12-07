# FIX-DESIGN-DefectOfValuedFields~3

Round 3 repair of the design `packages/DefectOfValuedFields/design/README.md` and
`packages/DefectOfValuedFields/design/plan.json` against the review `REV-DESIGN-DefectOfValuedFields~2`
(1 finding, 4 small corrections, 2 format notes). The one finding was verified and applied. All
corrections and notes are applied; C03 and N02 are applied differently because part of each claim
is inaccurate (sections below). This is a design package, so there is no `Suggested.lean`, and
nothing was elaborated or `#check`ed.

## F01 (P2) — applied

Verified against K10a Lemma 2.21 (K10a lines 778–784: both parts assume degree `p = char κ` and a
unique prolongation; part 2 is reduced to part 1 at lines 815–820) and KR23 Lemma 2.8 (KR23 line 541).
The reviewer's counterexample is correct. `z = ϑ + t^{1/ℓ}` has `pℓ` distinct conjugates
`ϑ + i + ζʲt^{1/ℓ}`: when `j ≠ j′`, equality would put `t^{1/ℓ}` in `k`. So `[K(z) : K] = pℓ`, and
`1/ℓ ∉ ℤ[1/p]`.

Change, §3.3 second bullet. Old: "If `K(z)/K` is unibranched of prime degree and … ; if `K(y)/K` is
immediate and `y ∼_K z` …, then `K(z)/K` is immediate". New: "Let `K(z)/K` be unibranched of prime
degree. If … ; and if `K(y)/K` is immediate and `y ∼_K z` …, then `K(z)/K` is immediate". The
locator now notes K10a's standing hypothesis. The route gains the step for the second assertion:
`y ∉ K`, §3.2 with `y` and `z` exchanged, then the first assertion. A new Check records the
reviewer's instance as a negative control, with `z = ϑ + c` (`c ∈ V`) as the positive case. In
plan target 3.3 the hypothesis now covers both clauses, and a test `prime_degree_needed` is added.

Pattern search: every other statement that uses `∼_K` was compared with its source. These are §3.2,
the last bullet of §3.3 (K10a Lemmas 2.22 and 2.24 need no degree hypothesis, lines 821–855), §5.2,
§5.3 (K10a Proposition 4.4, which gets unibranchedness from Lemma 2.31, §5.1) and §5.4 (K10a Lemma
4.10). None concludes immediacy from `∼_K` without the degree and unibranched hypotheses, so no
other occurrence changed.

## C01 (correction) — applied

Verified against K19 §6 (K19 lines 1005–1014) and Proposition 5.8 (lines 917–931). The route of §9.3
now passes to `Kᵃ`, which is a tame field. Over it `F·Kᵃ` is immediate: its value group lies between
`Γ̃_K` and `Γ̃_F`, which agree, and its residue field lies between two algebraic closures of `κ_K`
(AxKochenErshov Layer 1). The tame bullet then applies, and the result descends to a finite `L`
because `Kᵃ(x)ʰ = Kᵃ·K(x)ʰ` is the directed union of the `L(x)ʰ`.

On the *Needs* line I cite LocalFieldsRamificationPartII §2.8, which states `Lʰ = L·Kʰ` (the fact
used, applied over `K(x)`), together with Tau Ceti `TauCeti.Henselization.directLimitEquiv`. I do
not cite §2.5 as the reviewer suggested: §2.5 is about henselian extensions and disjointness.
AxKochenErshov Layer 1, §2.8 and `directLimitEquiv` were also added to the Layer 9 Dependencies.
K19 Proposition 5.8 and §6 were added to the plan locator of 9.3 and to the `sources.toml` locator
of K19.

## C02 (correction) — applied

Verified: K10a Example 4.17 says its point about Lemma 4.15 (K10a lines 1668–1673), and Example 4.20
about Lemma 4.16 (lines 1767–1771). The second Check of §5.4 now shows that the finiteness hypothesis
of the third bullet (Proposition 4.14) cannot be dropped, using the perfect hull of `k(t)ʰ`:

- `k(t)` is defectless (§8.2), so `k(t)ʰ` is defectless (§2.2) and separable-algebraically maximal (§2.4).
- The finite subextensions `k(t)ʰ(t^{1/pⁿ})` have `e = pⁿ`.
- `Xᵖ − X − 1/t` gives an independent defect extension: Example 4.17, carried to the henselization
  by §3.5. The henselization is the perfect hull of `k(t)ʰ` by LocalFieldsRamificationPartII §2.8.

The Check keeps Example 4.20 for the fourth bullet and names Lemma 4.15 as the point Example 4.17
itself makes. Plan target 5.4 gains the locator "Examples 4.17, 4.20" and a test
`finiteness_needed`.

## C03 (correction) — applied differently

The premise is half right. K16 defines "purely wild" by linear disjointness from every tame extension
(K16 line 431) and proves the value-group and residue-field description in Lemma 2.19 (K16 lines
464–465). K10a, however, defines it by exactly the value-group and residue-field conditions (K10a
§2.1, lines 394–397). K10a line 403 cited by the review is the characterization through linear
disjointness, quoted from Kuhlmann–Pank–Roquette. So the README's sentence is the definition of a
source it cites, and is not false.

Change in §6.1: the sentence now says the definition is K10a's. It adds that K16 §2.3 defines purely
wild by linear disjointness (the notion of LocalFieldsRamificationPartII §2.6), that K16 Lemma 2.19
proves the two equal for `p > 1`, and that for `p = 1` both admit only `L = K`. The plan locator of
6.1 and the `sources.toml` locator of K16 gain Lemma 2.19.

## C04 (correction) — applied

Verified at the Mathlib pin:

- `Algebra.IsSeparablyGenerated` (`Mathlib/FieldTheory/TranscendentalSeparable.lean:35`).
- `Algebra.IsTranscendentalSeparable` (line 72), which is Stacks' "separable": every finitely
  generated subextension is separably generated.
- `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic` (line 76).
- `Algebra.IsSeparable` (`Mathlib/FieldTheory/Separable.lean:548`).
- `IsIntegrallyClosedIn` (`Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean:66`).

A Conventions bullet "Separable and regular extensions" now gives:

- the definition, with `Algebra.IsTranscendentalSeparable` as carrier and Mac Lane's criterion to
  link it with linear disjointness from `K^{1/q}`;
- the algebraic case (`Algebra.IsSeparable`) and the finitely generated case
  (`Algebra.IsSeparablyGenerated`);
- the witness that the two differ: `K̂/K` for the perfect hull of `𝔽_p(t)`;
- regular means separable with `K` relatively algebraically closed (`IsIntegrallyClosedIn K F`).

`Algebra.IsTranscendentalSeparable` suits the general case better than `Algebra.IsGeometricallyReduced`,
which the reviewer also offered: it is the literature's notion by definition.

Pattern: the carriers were added to the *Needs* lines of §§2.4, 2.5, 5.5, 8.4, 9.1, 9.2 and 9.3,
to the Dependencies of Layers 2, 5, 8 and 9, to "From Mathlib", and as `mathlib:` prerequisites of
plan targets 2.4, 2.5, 5.5, 8.4, 9.1, 9.2 and 9.3.

## N01 (format) — applied

Scope and ownership. Old: "No roadmap on main or in an open pull request defines …". New: "No other
roadmap defines …".

## N02 (format) — applied differently

In CKR Theorem 1.1 (CKR lines 59–74), `U` is generated by the coefficients `a_α` of the relations
`b_α = (a_α/a_β)b_β + c_{α,β}`. In the README's notation these are `d_γ⁻¹` up to a common constant
(CKR §§4.3–4.4: `a_α = t_{c_α}` and `T_{c_α}`, lines 1089 and 1111). So "the ideal of the `d_γ`" as
the note words it would be wrong.

Change in the §5.7 route: it now states the relations, with `a_γ, a_γ/a_δ, c_{γ,δ} ∈ V`. It defines
`U` as the ideal of `W` generated by the `a_γ`, and `D` (renamed from `V′`, which clashed with the
coarsening of §1.5) as the ideal of the `h_γ′(b_γ)`. It ends with `U = I_E` and `D = U^{p−1}` (CKR
§§4.3–4.4), which gives `I_E/I_Eᵖ`. The plan locator of 5.7 now reads §§4.1–4.4.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3 second bullet, second assertion | review's instance `K = k(t)^{perf}`, `y = ϑ`, `z = ϑ + t^{1/ℓ}`, `p = 2, ℓ = 3` | `v(y − z) = 1/3 > 0⁻`; `[K(z):K] = 6`; `1/3 ∉ ℤ[1/2]` | hypothesis fails, conclusion fails: the restriction is needed | hypothesis added; Check added |
| same | `z = ϑ + c`, `c ∈ V` | `v(y − z) = v(c) ≥ 0 > 0⁻`; `K(z) = K(ϑ)`, degree `p`, unibranched (K10a Ex. 4.17) | holds | positive case in the Check |
| same | prime degree `q ≠ p`, e.g. `ℚ_p(√p)/ℚ_p`, `p` odd | `d = 1`, `e·f = 2`; `v(√p − c) = min(½, v(c))`, max `½` | never immediate; no `y` exists (it would force `v(z − K)` without max): vacuous, consistent | none |
| same | `y ∈ K` | `dist(y, K)` above `Γ̃_K`, so `y ∼_K z` forces `z = y`, degree 1 | excluded by prime degree | route says so |
| §3.3 first assertion (unchanged, re-read) | K10a Ex. 4.20, `η`, `ηᵖ = 1/t` | `v(η − K) = Γ_K^{<0}`, no max; purely inseparable, unibranched, degree `p` | immediate, as stated | none |
| §5.4 Check, Prop. 4.14 part | `M = (k(t)ʰ)^{perf}` | `Γ_M = ℤ[1/p]`, `κ_M = k`; `[k(t)ʰ(t^{1/pⁿ}) : k(t)ʰ] = pⁿ = e`; `[M(ϑ):M] = p` (§3.5), `e = f = 1`, `d = p`; `M` perfect, so independent | finite-case conclusion fails for the infinite `M/k(t)ʰ` | Check rewritten |
| §5.4 Check, Lemma 4.16 part | K10a Ex. 4.20 `K = k(aᵢ)` | `[k(aᵢ):k(t)] = pⁱ`; `K(η)/K` immediate, degree `p`, so `d = p` | `K` not inseparably defectless | kept |
| §5.4 Check, `k(t)ʰ^{perf}` equals the henselization of `k(t)^{perf}` | `L = k(t)^{perf}` over `k(t)` | `Lʰ = L·k(t)ʰ`; `(k(t)ʰ)^{1/p} = k(t)ʰ·k(t^{1/p})` since `k(t)ʰ/k(t)` is separable | equal | cited §2.8 |
| §9.3 route (Theorem 1.6) | review's `K = ℚ(t)`, `F = K(√t, x)` | `Γ_F/Γ_K = ℤ/2`, `κ_F = ℚ`; `Γ_{Kᵃ} = ℚ`, `κ = ℚ̄`; `F·Kᵃ = Kᵃ(x)` immediate; `L = K(√t)`, `F·L = L(x)` | route works; the old hull route fails (`½ ∉ Γ_{Kʰ} = ℤ`) | route replaced |
| same | trivially valued `K` | torsion `Γ_F/0` forces `Γ_F = 0`, then `κ_F = F` algebraic over `K` contradicts `trdeg = 1` | hypotheses never hold: vacuous | none |
| same | residue characteristic `0` | every henselian field is tame; `Kᵃ` tame | route unchanged | none |
| §6.1 purely wild | `𝔽_p((t))(t^{1/p})`; `𝔽_p((t))(t^{1/2})`, `p` odd; `p = 1` | `Γ_L/Γ_K = ℤ/p`, `κ` equal, `L ∩ Kᵗ = K`; `ℤ/2`, `L ⊆ Kᵗ`; only `L = K` | both definitions agree on each | sentence and locator |
| Conventions, separable | `K = 𝔽_p(t)^{perf}`, `K̂/K`; `𝔽_p(t^{1/p})/𝔽_p(t)`; `𝔽_p(t)/𝔽_p`; `F = K` | `K^{1/p} = K`, so separable, while `x^{1/p}` is inseparable over `K(T)`, so no separating basis; `F ⊗ K^{1/p}` not reduced, so not separable; `{t}` separating; `T = ∅` | the variant "separable = has a separating transcendence basis" fails on the first | Conventions bullet |
| Conventions, regular | `ℚ(x)/ℚ`; `ℚ(√2, x)/ℚ` | `ℚ` algebraically closed in `ℚ(x)`; `√2` algebraic over `ℚ` | regular; separable but not regular | Conventions bullet |
| §5.7 route | Artin–Schreier case (CKR §4.3); height one, independent | `h′(b) = −t^{p−1}`, so `D = U^{p−1}`, `U·D = Uᵖ`; `I_E = 𝔪_W = 𝔪_Wᵖ` gives `Ω = 0` | agrees with the statement and the second Check | route names `U`, `D` |

## Checks run

Dependency check (command of the brief), output in full:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

There is no UPWARD or CYCLE line. The counts equal those of the previous round.

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The tool
did not check Mathlib names. I opened every new Mathlib and Tau Ceti name at the pins (paths above);
`TauCeti.Henselization.directLimitEquiv` is in `TauCeti/RingTheory/Henselization/DirectLimit.lean`
under `namespace TauCeti.Henselization`.

`plan.json` round-trips byte for byte (`json.dumps(indent=1, ensure_ascii=False)`, no trailing
newline). A DFS over its `target:` prerequisites finds no cycle. `sources.toml` parses as TOML.

Suggested.lean: none at the design stage, so there was nothing to elaborate or `#check`.

Ownership: no new construction or target was introduced. The new Conventions bullet only names
Mathlib's carriers, and the new route steps use LocalFieldsRamificationPartII §2.8, AxKochenErshov
Layer 1 and Tau Ceti, all on main or at the pins. No supplier gap is needed.

## For the maintainer

- No Lean name of this roadmap changed, and no section id changed. Other roadmaps cite nothing
  here (planned consumers only).
- New supplier citations: LocalFieldsRamificationPartII §2.8 in §9.3 and §5.4 (Checks), and
  AxKochenErshov Layer 1 in §9.3. Both roadmaps are on main and were already suppliers.
- New `sources.toml` locators: K16 Lemma 2.19; K19 Proposition 5.8 and Section 6. No new source was
  needed, and no `needs-references.toml` was written.
- The heading of §2.6 ("Comparisons with defectless hypotheses on main") and two sentences of
  "Downstream consumers" and "Scope and ownership" still say "on main". Each names specific roadmaps
  rather than stating a fact about the whole project at a date, so I left them, to avoid renaming a
  section.
