# FIX-DESIGN-BreuilKisinModules~2: repair of the design review REV-DESIGN-BreuilKisinModules

Starting point: the design at ec3e12a (`packages/BreuilKisinModules/design/README.md`, `plan.json`,
`sources.toml`); content main 2b467e2. Each finding was settled on the mathematics, against the
cached sources, the roadmaps on main and the pinned libraries. All three findings were confirmed.
Files changed: `design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied

Confirmed: with `τ(log[π♭]) = log[π♭] + t`, `log A = Nt` moves `e₁ + log[π♭]e₀` by `2t·e₀`. Liu uses
`t = −log[ε(τ)]` (Liu2010 lines 414–428).

5.3 (iii): "`log A(t) = N·t` defines `N`" → "`log A(t) = −N·t` …, with the sign of 3.3 (a): `τ` acts on
`D̄` by `exp(−tN)` …; hence the vectors … are fixed by `τ` and by `H_K`". The witness is a new Check and a
new plan test.

Pattern: 3.3 (a), (c), (d) and its Checks and Examples, 4.4 (a), and the 5.5 route and Check were all
recomputed. None changes.

## F02 (P2) — applied differently

Confirmed: `S_{K₀}` with `Fil^i = S_{K₀}` satisfies Liu's axioms (Liu2008 lines 220–237) and is no `𝒟(D)`.

3.1: "`D ↦ 𝒟(D)` is an equivalence … onto Breuil modules" → "fully faithful". `D` is recovered through
the `φ`-equivariant section (Breuil 1997, Proposition 6.2.1.1), with `Fil^i D_K = f_π(Fil^i 𝒟(D))`. The
essential image is cut out by `f_π(Fil^i 𝒟) = 0` for large `i` and the inductive formula. The witness is
a Check.

Also updated: the route sketch, the plan API and tests, and the Scope bullet. 3.2 (b) and 6.3 use only
full faithfulness and the recovery.

## F03 (P2) — applied differently

Confirmed at main: §R07.4.31 ("Let `F/ℚ_p` be finite") and PadicHodgeTheory §0.6 ("For finite `K/ℚ_p`").
ProetaleCohomologyOfPAdicCurvesAndTowers already asks §0.6 for `B̂⁺_st` over a general `K`. Restating the
ring here would make a second owner, so I declared a gap instead.

3.1 now describes `Â_st` and `B̂⁺_st` as "the rings of PadicHodgeTheory §0.6 (gap:breuil-ast-general-K)
and, for finite `K/ℚ_p`, of §R07.4.31". The gap was added to the *Needs* lines of 3.1 and 3.3, to Layer 3's
*Dependencies*, the Scope, the supplier contracts and the plan `gaps`.

## Small corrections and format notes

All were verified and applied; none is disputed.
- **C01:** the summary now says "both orders are attained when `b` and `−a` are Hodge–Tate weights of
  `V`".
- **C02:** the 5.3 route first reduces to effective modules. It tensors with `𝔖{−b}`, carrying the
  structure 5.2 gives for `ℤ_p(−1)`, with axioms (2) and (3) from 1.3 (a) and 3.3 (a). *Needs* gains 3.3
  and 5.2, which is acyclic: 5.2 needs neither 5.1 nor 5.3.
- **Related to C02:** 5.1's API twist bullet named 5.4, a forward reference that closed a loop with 5.3. It
  now names 5.2, and 5.1's *Needs* gains "5.2 (for the twist in the API)".
- **C03:** 3.1's objects are now "filtered `(φ, N)`-modules over `S_{K₀}`", with one clause on the name
  clash. Also renamed: the 3.2 heading, 3.2 (a) and (b), the Scope bullet, and the plan name
  `BreuilKisinModules.BreuilModule` → `BreuilKisinModules.FilteredPhiNModuleOverS`. FiniteFlat §R07.4.18
  proposes a declaration called `BreuilModule`.
- **C04:** Breuil 1998, Proposition 4.1.1.2, is now cited as "the case `K = K₀`". I checked that its `S` is
  built on `u − p` (Breuil1998 lines 69–71, 1165), and updated the References and the sources.toml note.
- **C05:** the 4.7 route and the Scope bullet for Layer 4 now say how 4.7 (d) relates to
  PrismaticCohomologyPartIV §8.74. 4.7 (d) is proved from 4.5 (a) and 4.7 (c). It is not deduced from
  §8.74, which would need the comparison with the saturated site and log diamonds.
- **C06:** 1.1 now says the notion allows poles. A lattice has it exactly when some twist `T(−n)` has it
  in the effective sense of Gao (Definition 1.1.15) and §R07.4.12. So `ℤ_p(1)` has it here but not in the
  effective sense.
- **C07:** 2.1 (i) now reads "every element of `N` is fixed by `G_∞`". The reviewer's instance is a new
  Check, and plan test `stable_not_fixed`. "Pointwise" was also added in the summary and in 1.3 (a).
- **N01:** one reading throughout: `ε(g) = g(π♭)/π♭ ∈ 𝒪_C♭`, with `g([π♭]) = [ε(g)][π♭]`. This fixed the
  *Conventions*, the 3.3 route (`g(X) = [ε(g)]X + [ε(g)] − 1`), the 4.3 route (`[ε(g)] = [ε]^{c(g)}`) and the
  3.3 hypothesis in plan.json.
- **N02:** 3.3 (b) cites "1.3 (c) with `φ` applied: `M₁(T) = A_inf·(φ ⊗ 1)(M₀(T))`". The first Check of
  5.4 now cites both vanishing `Hom` groups.
- **N03:** 1.4 cites Gao §1.4.6 (Gao2023 line 427). The gap now has the "What
  FiniteFlatGroupsAndIntegralPadicHodgeTheory must provide (gap:bk-twist-frobenius-pole)" form.
  "ShortGRH/…" is replaced by CrystallineRepresentationsAndKisinModules and
  SelmerBoundsForAnticyclotomicTwists: in *Conventions*, the table, the Check of 1.4, Downstream consumers
  and plan.json `consumers`. These are separate roadmaps of the same open pull request.

## Checks

- **Dependency check** (`gate --candidate … --only BreuilKisinModules`):

      candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
      depcheck: 1 roadmaps, 9 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The new gap's supplier, PadicHodgeTheory, is on main.
- **`roadmaps resolve` on the README:** no cross-roadmap citation and no Lean name found nowhere (main
  2b467e2, 314 open pull requests).
- **Gap references:** `gap_reference_problems(README, plan.json)` returns `[]`. The README slugs
  `{bk-twist-frobenius-pole, breuil-ast-general-K}` equal the plan's `gaps`.
- **`sources check` on sources.toml:** 0 problems. No new source was needed, so `needs-references.toml`
  was not written. Breuil1997 stays uncertified and is cited by locator only (Proposition 6.2.1.1, through
  Liu 2018).
- **Lean:** the design stage has no `Suggested.lean`, so there was nothing to elaborate and no `#check @`
  file.
- **Ownership against open pull requests:** checked with `roadmaps grep` over main and the 314 open
  heads, including the 14 roadmaps in the brief's list. No roadmap states `Â_st` or `B̂⁺_st` beyond
  FiniteFlat §R07.4.31 and PadicHodgeTheory §0.6. No roadmap mentions `S_{K₀}`, or Breuil's filtered
  `(φ, N)`-modules over `S_{K₀}`.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 5.3 (iii), sign | rank two, `N e₁ = e₀` | `−N·t`: `τ(e₁ + ℓe₀) = e₁ − te₀ + (ℓ + t)e₀ = e₁ + ℓe₀`; `+N·t`: `e₁ + (ℓ + 2t)e₀` | `−N·t` correct; Check added |
| 5.3 (iii), the other relations | `A = exp(−Nt)` | `A(χt) = A(t)^χ`; `A(0) = 1`; `Nφ = pφN` unchanged by the sign | true |
| 3.1, full faithfulness | `D₀ = K₀` (jump 0), `D₁ = K₀e` (jump 1) | `Hom(D₀, D₁) = ℚ_p` and maps `S → Se` keep `Fil^i S → Fil^{i−1}S·e`; `Hom(D₁, D₀) = 0` and `e ↦ a` needs `a ∈ Fil¹S_{K₀}`, so `a = 0` | agree |
| 3.1, recovery `f_π(Fil^i 𝒟(D)) = Fil^i D_K` | `N_D = 0`; `D = K₀e₀ ⊕ K₀e₁`, `Fil¹D_K = K(e₁ + ae₀)`, `a ∈ K` | lift `exp(ℓN_D)v`, `N(ℓ) = −1`, so `N_𝒟(exp(ℓN_D)v) = 0` modulo `Fil^{i−1}`; `s₁e₁ + s₀e₀` with `s₁(π) = 1`, `s₀(π) = a` | surjective |
| 3.1, essential image | unit `S_{K₀}`; jump-1 `S_{K₀}e`; constant filtration | unit: `x(π) = 0` and `u x′ ∈ (u − π)^i` give `x ∈ (u − π)^{i+1}`; jump 1: `Fil² = {x : f_π(x) = 0} = Fil¹S·e`; constant: `f_π(Fil^i) = K` for all `i` | first two in the image, the third excluded |
| 3.1, `Â_st` structure | `u ↦ [π♭](1 + X)^{−1}` | `g`: `[ε(g)][π♭]/([ε(g)](1 + X)) = u`; `φ`: `u^p`; `N`: `−[π♭](1 + X)^{−2}(1 + X) = −u` | `G_K`-fixed, `N(u) = −u`, matches §0.6 and Liu2008 lines 258–271 |
| 3.1, `B_st` normalisation | `log[π♭] ↦ log(1 + X)` (§0.6) | `N(log(1 + X)) = (1 + X)/(1 + X) = 1` | agrees with `N(log[π♭]) = 1` |
| 1.1, finite `E`-height | `ℤ_p(1)`; `ℤ_p(1)(−1)` | `𝔐 = 𝔖{1}` has pole order 1, so it is not effective; by uniqueness no effective `𝔑` has `T(𝔑) = ℤ_p(1)`; `T(𝔖) = ℤ_p` is effective | the clause is true |
| 1.1 ⇔ | pole order `≤ b` | `φ(𝔐 ⊗ 𝔖{−b}) = c^{−b}E^bφ(𝔐) ⊗ e^b ⊆ 𝔐 ⊗ e^b` | effective |
| 2.1 (i), Check | `k = 𝔽_q`, `q = p^f`, `a = 1 + p` (`p` odd) | `φ(x) = ax`; `g(x) = a^{fν}x`; `φ^f(x) = a^f x ≠ x`; `ι₀(𝔖) ∩ W(k̄) = W(k)` (mod `p`: `k⟦π♭⟧ ∩ k̄ = k`) | stable, not fixed, `N ≠ ι₀(𝔖)` |
| C01 summary | `ℚ_p`, `a = b = 5`; `ℤ_p(1) ⊕ ℤ_p(−1)`, `a = b = 1`; weights `{1}`, `a = 0` | no claim, as 5 and −5 are not weights; orders `1, 1` attained; pole order 1 attained, zero order 0 | true |
| C02 reduction | `M̂ = 𝔖{1}`, `b = 1` | `𝔖{1} ⊗ 𝔖{−1} = 𝔖`; `T̂ = ℤ_p = ℤ_p(1)(−1)`; for `ℤ_p(−1)` (`N = 0`) 3.3 (a) gives `g(a ⊗ x) = g(a) ⊗ x`, trivial modulo `I₊` | axioms (2) and (3) hold |
| N01 | `g = τ` | `ε(τ) = g(π♭)/π♭ = ε`, `c(τ) = 1`, `log[ε(τ)] = t`; 4.3: `τ([π♭]) = [ε][π♭]` | one reading throughout |
| N02, 3.3 (b) | `ℤ_p(−1)` | `M₀ = φ^{−1}(μ)(A_inf ⊗ T)`; `(φ ⊗ 1)M₀ = μ(A_inf ⊗ T) = M₁` (table of *Conventions*) | `M₁ ⊆ A_inf ⊗ T` |
| N02, 5.4 Check | `Hom_{G_∞}(ℤ_p(1), ℤ_p) = ℤ_p(−1)^{G_∞}` | `χ` restricted to `G_∞` has infinite image, since `K_∞(μ_{p^∞})/K_∞` is infinite | `0`, as is `ℤ_p(1)^{G_∞}` |
| C05 clause | `(Spf 𝒪_K, ℕ)`, generic fibre | `π` is a unit on `K`, so the generic log structure is trivial; by the Check of §8.74 every `ℤ_p`-local system is `p`-Kummer, i.e. `G_K`-lattices | "of the same kind" is true |

## For the maintainer

- **New supplier gap `breuil-ast-general-K` on PadicHodgeTheory §0.6.** It asks for Breuil's `Â_st` with
  its filtration and `S`-structure, and for `B̂⁺_st`, over every complete discretely valued `K` of
  characteristic 0 with perfect residue field. ProetaleCohomologyOfPAdicCurvesAndTowers' gap
  `completed-semistable-ring-general-K` (on main) asks the same section for `B̂⁺_st` over the same `K`.
  The two requests can be served together. This one also asks for the filtration on the integral ring,
  which §0.6 does not state even for finite `K`, and which §R07.4.31 states for finite `F`.
- **Names that changed.** The plan target name `BreuilKisinModules.BreuilModule` is now
  `BreuilKisinModules.FilteredPhiNModuleOverS`. The 3.2 heading changed. No roadmap cites either, since this
  roadmap is new. In plan.json `consumers`, the entry "ShortGRH" became two entries,
  CrystallineRepresentationsAndKisinModules and SelmerBoundsForAnticyclotomicTwists.
- **The reviewer's questions for the author** (not findings):
  - Liu 2007. Liu 2010 locates the gap at the step `A(0) = Id` (Remark 3.1.5; Liu2010 lines 431–438), which
    axiom (3) of 5.1 closes. The false lemma is Lemma 8.0.4, on the structure of `Ĝ` for `p = 2` (Remark
    4.1.2; lines 583–585), and Liu 2010 §§4.1–4.3 replace it. Liu 2010 itself uses Lemmas 7.1.2, 7.1.3 and
    7.3.1 as stated (Remark 2.2.2; §3.1, lines 388–396), extending 7.1.3 from `τ` to every `g ∈ Ĝ`. So
    4.4 (c) and 5.3 (ii) do not rest on the corrected parts. Liu 2007 itself stays unread (uncertified).
  - The Layer 2 example uses the contravariant Dieudonné crystal: §R07.4.19 identifies
    `D_cris(V_p(G)^∨) ≅ D(G_k)(W(k))[1/p]` through the contravariant crystal. The example now says so.
- **Source issue.** Liu 2008, Theorem 2.2.1, and Liu 2018, §2.3, both call `D ↦ 𝒟(D)` an equivalence onto
  the category as they define it, and F02's witness refutes that literal claim. The roadmap now states the
  true form. Breuil 1997 itself, which may carry an extra axiom, could not be read (uncertified).
- No passage of the review asked for anything outside this job.
