<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41011#issuecomment-7908736514 -->
Red team round 1 pass b (claude) of 58e1537

Verdict: needs_changes

**Source independence:** 22 passages compared with 2 sources (16 definitions against OAI26lib, 6 against OAI26RHE), none shared beyond what the formulas force; largest share OAI26lib, 47 of 63 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26RHE §§3.4–3.9: independent (Layer 3 corresponds to §3.7, which the manuscript places after the material of Layers 2 and 5; Layer 1 draws on nine folders of the library).

**Research link:** Layers 3 and 4 restate Hecke's completed Dedekind zeta function, the Riesz explicit formula and Landau's theorem as Tau Ceti has them; Layers 1, 2 and 5 are the interfaces and calibration argument of OpenAI (2026), OAI26RHE §§3.4–3.7, a machine-written preprint asserting the Riemann hypothesis for Dedekind zeta functions (Lemma 3.20). Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26RHE and OAI26lib (openai/math, unrefereed, read at the source). Field: analytic number theory. The pull request's author is not an author of either source. Layers 3 and 4 start from pinned Tau Ceti declarations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Section 5.5 uses the caps theorem, which is stated only inside 5.8, and 5.8 needs 5.5

   The second statement of 5.5 ("With Laws and Rebates, `Fade(κ)` and `Coarse(κ)` give a shadow") bounds
   `dev` by Caps ("Caps bounding dev", line 1170). `Caps(κ, m, T)` is a definition of 2.11; that some
   `T ≥ 0` has `Caps(κ, m, T)` for a Galois `K` under Laws and Rebates is a theorem, and the README
   states it only as the first half of 5.8 ("caps come from the tag clause of 2.7 at one prime", line
   1217). The `*Needs:*` line of 5.5 lists §§2.5, 2.7, 2.11, 5.2 and 5.3, not 5.8, and 5.8 lists 5.5: an
   implementer who builds the sections in order cannot prove 5.5, and listing 5.8 in 5.5 would close a
   cycle. The formal library has the order of the dependency, not of the README: its `caps` (OAI26lib,
   Analytic/DES/Caps.lean, theorem `caps`, under Laws and Rebates with `K` Galois, with neither the
   world rules nor harvest) is proved before `Fade.shadow` (Analytic/DES/Shadow.lean), which calls it.
   Smallest repair: state the caps theorem as a section of its own before 5.5 (for `K` Galois over `ℚ`,
   `κ : K → F` and `P` over `F` with Laws and Rebates, every `m` has `T ≥ 0` with `Caps(κ, m, T)`; needs
   §§2.5, 2.7 and 2.11), add it to the needs of 5.5, and let 5.8 cite it for its first clause. With
   that, the instance that failed (5.5 built before 5.8) goes through: 5.5 then rests only on earlier
   sections.

**Summary.** One finding (a build-order defect in Layer 5), three small corrections and two format
notes. Every theorem of `Suggested.lean` was recomputed and found true as typed; the explicit
formula of 3.7 was rederived in full for a general number field; the definitions of Layers 1, 2 and
5 that were compared with the formal library agree with it except for one clause of 2.10.

## C01 — In 2.10 the positivity of the fee is required in soft mode only, while the library requires it in both modes

The definition of `Good` reads "`0 < fee ≤ e^(−g)` in soft mode and `fee ≤ Cg²` in hard mode" (line
604). The library's `Design.Good` (OAI26lib, Sharp/Encoder.lean) has `0 < fee` as a field without a
mode, and only the upper bound depends on the mode. As written, a hard-mode design with a fee `≤ 0`
is good here and not in the library, so `Gates` and `Engines` of 2.10 are weaker conditions than the
ones the section attributes to the library. Write "`0 < fee`, with `fee ≤ e^(−g)` in soft mode and
`fee ≤ Cg²` in hard mode".

## C02 — The route of 5.6 does not use that `K` is Galois

5.6 and `Shadow.height_nonneg` assume `K` Galois over `ℚ`. The inputs of the route are 5.4 (every
number field), the identity `toll(A_i, A_j; z) = flash_(A_i)(z)·conj(flash_(A_j)(z))/abs(z)²` on the
line (4.1, every number field), the hue bound `b ≥ 1 + (n_K + 1)·sup abs(p)`, and the absence of a
real zero of `ξ_ℚ` (3.6(e)); I went through the route with these alone (gaps, the lower bound
`2e^(−i/10) ≤ f(i)` from `(N + 1)(N + 2)·2e^(−(N+1)/10) → 0`, `energy ≤ B²a_N/H_N → 0`, domination of
the spectral sum by `m·abs(flash_A) + sup abs(p)·abs(flash_refBand)`), and no step asks for a Galois
group. The library assumes Galois throughout its DES folder, which is where the hypothesis comes
from. Would the author either drop the hypothesis in 5.6 and in `Shadow.height_nonneg`, as 5.4 does,
or say which step uses it.

## C03 — In 4.4(b) the alternative with an upper bound needs no hypothesis on real zeros

4.4(b) and `zerosOnLine_of_one_sided` assume that `ξ_K` has no real zero for both alternatives. At a
real point `z` of the spectrum (`0 < z < 1` by 3.6(c)) one has `flash_A(z) = a^(−z) − b^(−z) > 0`,
`flash_B(1 − z) > 0` and `z(1 − z) > 0`, so `toll(A, B; z) > 0` and every real pole of `Φ` has a
positive leading coefficient. The pinned theorem
`TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`
(`TauCeti/Analysis/LaplaceTransform/Meromorphic.lean`), applied to `G ≤ Ce^(εt)`, leaves either no
pole in `Re s > ε` or a real pole with negative coefficient; the second cannot occur. So the upper
bound alone gives `Z(K)` for every number field, and the hypothesis on real zeros is needed for the
lower bound only (the Check with `e^(t/4)` is an instance for that side). Would the author state the
upper-bound alternative without the hypothesis, in the README and in the Lean statement; 5.4 already
uses only what this stronger form gives at `c = −1/n_K`.

## N01 — Three routes cite a section their `*Needs:*` line reaches only through another section

The route of 4.2 uses 3.6(b), that of 5.5 uses the continuity in the bands of 4.1, and the third
Check of 3.7 compares with ZerosOfLFunctions §5.6; none of these is on the section's own `*Needs:*`
line. Add them, or mark the last as used by the Check only.

## N02 — "§6.5 there" in the route of 3.6 (line 853) is a shorthand for another roadmap

Write `ZerosOfLFunctions §6.5`, so that the citation does not read as a section of this roadmap. In
the same vein, the opening of Layer 3 says that no statement of the layer assumes `K` Galois, while
3.6 and 3.7 each give a Galois form: "no theorem of this layer" with "the Galois closed forms aside"
would be exact.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.11 | RankAndOrderOfVanishing §4.1 | yes, at the head of its open pull request (new roadmap) | yes: the statement `P(σ)` with one constant on `[1, ∞)` and its logarithmic form | not on main; the dependency check accepts the edge |
| 3.4 | LFunctions §1.2 | yes, on main | yes: `latticeTheta_inv` with one parameter per infinite place, complex coordinate counted once | the README's parameters `m_w e^(2y_w)` and norm `2^(2r₂)e^(2Σ m_w y_w)` recomputed against that convention |
| 3.4 | LFunctions §3.5 | yes, on main | yes: completed function, residue `2^(r₁+r₂)hR/w`, functional equation, `dedekindZetaData` with poles at `0`, `1` | |
| 3.4 | ZerosOfLFunctions §0.2 | yes, on main | yes: entire completion, entire, nonvanishing at cleared poles, orders elsewhere | at the pin the clearing polynomial of `dedekindZetaData` is `s(s − 1)` |
| 3.5 | ZerosOfLFunctions §0.2 | yes | yes | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | yes, on main | yes: generalized Riemann hypothesis of a record by orders of the completed function | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | yes, on main | yes: the Records bullet, `ExtendedRiemannHypothesis K ↔ (dedekindZetaData K).GeneralizedRiemannHypothesis` | |
| 3.6 | ZerosOfLFunctions §5.6a | yes, on main | yes: closed strip and summability of `m_ρ/(1 + (Im ρ)²)` | |
| 3.6 | ZerosOfLFunctions §6.5 | yes, on main | yes: no zero on `Re s = 1` or `0` | |
| 3.7 | ZerosOfLFunctions §1.4 | yes, on main | yes: logarithmic derivatives of the gamma factors and `ψ(1/2)` | |
| 3.8 | RankAndOrderOfVanishing §4.1 | yes, as above | yes: clause (b), `RiemannHypothesis` implies `P(1/2)` | |

The scope section's citations (not needs) were opened too: RiemannHypothesisStatementsAndConsequences
§8.4a, ClassicalArithmeticCompletion §5.0 (the weight `max(sinh((log(1/x) − u)/2), 0)` gives
`Φ(s) = −x^(−1/2)(x^s + x^(1−s) − 1 − x)/(2s(1 − s))`, recomputed), PositivityOfDirichletSeriesWithKernels
§§6.3 and 6.4, GeneralizedRiemannHypothesisFromWindowBounds §§5.1 and 5.2, AnalyticNumberTheoryPartI
§2.42: each exists on main and says what the scope section reports.

## Dependency checks

Direction: `depcheck: 62 roadmaps, 222 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Sections: `sections: citations of roadmaps not on main read against the head of the open pull
request that adds each: RankAndOrderOfVanishing`; `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD,
NO-NEEDS, UNSECTIONED). The check reads the `*Needs:*` lines, so it does not see the dependency of
R01, which is in the route of 5.5.

## Declarations of `Suggested.lean`

All 41 elaborated types were read against the README; no section binder is lost (`arch` rightly
drops `K`). Context: `Zeta` and `Kernels` sections have `(K : Type*) [Field K] [NumberField K]`; the
`Shadows` section has no variables and each declaration carries its own binders.

| declaration | section and context | checked |
|---|---|---|
| `Band`, `Band.ell`, `Band.mu`, `Band.shift`, `Band.edge`, `refBand` | Layer 1, none | `(1, 2)`: `μ = 1/2`, `ℓ = log 2`; `edge(refBand) = 0.318257`; `shift 0` is the identity; `edge(c·b) = edge(b)/c` |
| `target` | Layer 1, `K` explicit | `ℚ(i)`: `0.098844`; `ℚ`: `0.050896` |
| `deg`, `thetaWeight`, `thetaSum` | Zeta, `K` | `w x` is the unnormalised absolute value, so the weight at `x·(J, y)` is `exp(−π Σ m_w e^(2y_w) abs(x)_w²)`; `deg` is invariant under moves; `Θ*` is a sum over `J ∖ {0}`, finite and positive |
| `charge`, `haar`, `pole` | Zeta, `K` | unfolded by hand: `haar_ℚ = (1/2)`Lebesgue, `haar_(ℚ(i)) = (1/8)`Lebesgue, `haar_(ℚ(√2)) = (log(1 + √2)/2)`Lebesgue, equal to `2^(r₁+r₂−n)hR/w` in each case |
| `ray`, `xi` | Zeta, `K` | `xi 0 = xi 1 = pole`; Mellin transform at `ℚ`, `s = 2`: `π/12` |
| `Spectrum`, `ZerosOnLine` | Zeta, `K` | `Fin 0` is empty off the zeros and when the order is `⊤` |
| `arch`, `ramps` | Zeta (`arch` without `K`) | `arch 1 x = x log x + (1 − x)log(1 − x)`; `arch 2 (1/2) = −0.261624`; `ramps_(ℚ(i))(1/3) = (log 2)/6`; coercions of `ℕ` precede the divisions |
| `xi_eq_entireCompletion` | Zeta | both sides `s(s − 1)2^(−n)Λ_K(s)` off `{0, 1}`; at `1`: `pole_K` against `2^(−n)·2^(r₁+r₂)hR/w`; `ℚ`: `1/2` against half of `1` |
| `zerosOnLine_iff_extendedRiemannHypothesis` | Zeta | pinned definition is `ZeroFreeRightOf (1/2) (dedekindZetaC K)`; both directions through the functional equation and the gamma factors on `Re s > 0` |
| `explicit_formula` | Zeta | rederived for general `K` from the pinned Riesz formula (below); `ℚ`, `x = 1/2`: `−0.046899`; `x → 0`: `−0.0230957` on both sides; `x = 1`: `0 = 0` |
| `glass`, `kernel` | Kernels, `K` | four-corner sum equals `flash_A(z)flash_B(1 − z)e^((j−i)(z−1/2))` per zero; the `(x + y)/2` terms cancel |
| `kernel_self_eq_target` | Kernels, `[IsTotallyComplex K]` | identity proved symbolically (`ℓ/b − μ log a = b⁻¹log b − a⁻¹log a`); `ℚ(i)`, refBand: `0.395374` both sides; fails at `ℚ` (`0.068234` against `0.101793`) and at `(1, 3)` |
| `zerosOnLine_tfae` | Kernels | bounded under `Z(K)` by `Σ abs(toll)`; converse by the pinned Landau theorem applied to `G` and `−G` |
| `zerosOnLine_of_one_sided` | Kernels | true; the hypothesis is not needed for the upper bound (C03) |
| `Shelf`, `Gaps`, `Ready`, `Amount`, `Hue`, `bandAt`, `ping`, `ideal`, `energy`, `pairSum`, `down`, `Shadow` | Shadows, own binders | each read against the library's definition of the same name (`ReadyRH`, `exactBand`, `energyFee`, `payPairs` there); `ideal = c_i c_j·ping_K + (1 − c_i c_j)·ping_ℚ`; refBand on every shelf `D ≥ 10` |
| `Shadow.zerosOnLine` | Shadows | instance `t = {τ}`, `M = m + 1`, `f(τ) = 1`: Gaps for `τ ≥ L`, Amount for `τ ≥ 10 log 2`, one pair `(0, τ)`; `c = 0, 1, −1/n` give the three bounds |
| `Shadow.height_nonneg` | Shadows, `[IsGalois ℚ K]` | route recomputed; true, and without the Galois hypothesis (C02) |

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 cells | `{q₁ > 0}`, `{q₁ > a}`, `∅`, slab | first loses `0` only by a cut with `c < 0`; `{q₁ > a}` is the cut `(−e₁, −a)` | sound | none |
| 1.2 Λ | half-space, slab `(1, 2)`, dilation | `Λ{⟨x,·⟩ > c} = 1/c`; mass `1/2`, moment `log 2`; `Λ(tU) = Λ(U)/t` | sound | none |
| 1.3 point model | cut with `0 ∈ U`, `0 ∉ U`, products, tandem | exactly one half contains `0` when `c ≠ 0`; `0 + 0 = 0` otherwise | sound | none |
| 1.4 ghost sequences | `ϖ`, constant `p`, `ξ` | `δ(p) = 1 − p^(p−1)` of norm `1`; `ghost_0 ξ = 0`, `ghost_1 ξ = p − p^p` | sound; preservation of `W(A)` by the lifted projections read in the library's proof (induction on the cuts) | none |
| 1.8 flow laws | empty test, request | `Q(v, s, 0) = 0 ≤ Q(v, s, u)`; rebate `≥ 0` by the depth law | sound | none |
| 1.10 Hartley | `i ∈ ℚ(i)` | `har = ±1`; cube gives `abs(σ(y)) ≤ e^w/2`, so the stated `e^w/√2` holds | sound | none |
| 2.4 weights | `N = ∅, {e₁}, {−e₁}` | `1, 0, 1`; `flankFee(±e₁) = 1, 0` | sound | none |
| 2.5 cap | `I = ∅`; spread with `#α = c·p^(#I)` | `e ≤ log#α`; right side `≥ log c ≥ 0` | consistent with `0 ≤ ent ≤ rangeLog` | none |
| 2.7 overlap | `A = B`, disjoint bands | `μ_A`; `0` | sound | none |
| 2.8, 2.12 | `span(0), span(1)`; `discFactor(1, 3, 8)` | `2, 4`; `1, 4, 1` | sound | none |
| 2.10 `Good` | hard mode, `fee ≤ 0` | good here, not in the library | differs | C01 |
| 3.3 Mellin | real and complex place, `ℚ` at `s = 2` | `Γ_ℝ(s)/2`, `Γ_ℂ(s)/4`; `π/12` | sound | none |
| 3.4 reflection | `ℚ`: `θ(t) = t^(−1/2)θ(1/t)`; complex place | factor `e^(−deg)`; dual parameters `2e^(−2y)` after the map to the Euclidean dual | sound | none |
| 3.4 pole | `ℚ`, `ℚ(i)`, `ℚ(√−3)`, `ℚ(√2)` | `1/2`, `1/8`, `1/12`, `0.4407` | sound | none |
| 3.6 closed form | totally real and totally complex | `e^(Cs)(Γ(s/k)/2)^c` equals the general factor in both; `ℚ(i)`, `s = 2`: `1/(2π²)` | sound | none |
| 3.6(d), (e) | zeros with `abs(Im) ≤ 1` and `> 1`; `s ∈ (0, 1)`, `s > 1`, `s < 0`, `0`, `1` | `abs(z)abs(1 − z) ≥ (Im z)²`; `ξ_ℚ > 0` throughout | sound | none |
| 3.7 | general `K`: residues at `1`, `0`, trivial zeros; `D`; `S` | `D = n(log 2π + γ) − log abs(d) − EK`; `S = 2 + EK − r₁ log 2 − D`; `EK` cancels; remaining terms match the stated right side term by term | sound | none |
| 4.1 | shift by `e^i`, `Re z = 0, 1` | factor `e^((j−i)(z−1/2))`; `toll ≠ 0` in the open strip | sound | none |
| 4.4(c) | `abs(σ) < 1`, `σ ≥ 1`, `σ ≤ −1` | `abs(G) ≤ Ct/(1 − abs(σ))`; `G ≥ −Ct/(1 + σ)`; `G ≤ Ct/(1 − σ)` | sound | none |
| 5.2 step (4) | colours with law `cδ_id + (1 − c)`uniform, `c = −1/n` | weights `≥ 0`; mean `c_i c_j n[f_p ∣ k] + (1 − c_i c_j)` | sound | none |
| 5.5 | order of sections | needs the caps theorem of 5.8 | defect | R01 |
| 5.7 | negation of calibration | `n·excess < down − nε·dev`; baseline `n·excess ≥ −η` bounds `dev`; shelf `D = max(10, 1/δ, 2B)` | sound | none |

## Verified sound

- Declarations read: 41 of 41 (8 theorems, each recomputed); README targets read: 43 sections, every
  line.
- Pinned declarations opened: all 17 Tau Ceti names of the supplier contracts (each exists under the
  namespace the README gives; `entireCompletion`, `GeneralizedRiemannHypothesis`,
  `ExtendedRiemannHypothesis`, the Riesz zero side and the Landau theorem read in full) and 10
  Mathlib names sampled.
- Supplier citations checked: 11 on `*Needs:*` lines and 7 in the scope section.
- Locators verified: 19 in OAI26RHE (Lemma 3.20, Theorem 3.24, §3.4, 3.4.9, 3.4.14, 3.4.17, 3.4.24,
  §3.5, 3.6.1, Lemmas 3.118, 3.121, 3.122, 3.6.8, Lemma 3.130, 3.6.11, (3.24), Definition 3.135,
  3.6.12, §§3.7–3.9, each on the printed page given; the normalisation `Ξ_F = 2^(r₁+r₂)ξ_F` of §3.7
  recomputed) and 16 files of OAI26lib read against the README (DeskTheory/API, Harvest; Sharp/Batch,
  Encoder, Target; Analytic/Calibration, Local, Marker, PNT; Analytic/DES/Scale, Fade, Shadow, Caps,
  Line, Response; World, WAPI, WAction; Flow/Raw in part).
- Checks tested: 31, all true; none vacuous among those that pin a normalisation (`2^(−n)`, `√(2π)`,
  `log π` against `log 2π`, totally complex, `b ≤ 2a`).
- No padding in `Suggested.lean`: every definition is used by a headline, and no theorem follows in
  one step from the library. Headlines: the measure form and its comparison (3.4, 3.5), the explicit
  formula (3.7, 4.3), the zero criterion (4.4), shadows (5.4, 5.6): stated; destruction (5.8), with
  5.2, 5.5 and 5.7: named in the module docstring as not statable, with the missing carriers.
- Ownership: no roadmap on main, open pull request or board package states the measure form `ξ_K`,
  the four-corner kernels, or any carrier of Layers 1 and 2 (searched by object: the library's
  folder name, four-corner, Hartley, ghost sequences, theta weight, pressure, desks, shadows). The
  other roadmaps that cite the same library (ArithmeticTensorPrices and its Part II,
  RankAndOrderOfVanishing, ZerosOfEllipticLFunctions) use other folders of it.
- Policy: no `lemma`, `set_option`, process words, pull-request numbers or machine paths; the package
  changes only its folder; `additions.json` is empty and no gap is declared.

## Not verifiable

- Whether the interfaces are jointly satisfiable. No setup with Laws, Harvest and Rebates, and no
  proof of the world rules, is stated in this roadmap, in a roadmap it cites or in the library files
  read (the library states the world rules and the tag rule as classes marked as placeholders). The
  degenerate cases I tried (cap and marker at `I = ∅`, the spread count, Caps at order `0` against
  the lattice-point count) are consistent, which is no proof.
- Rule (i) of 2.1 against the library's `WLabel.Accepts`, the certificates of 2.5 against
  Config/Cost.lean, and 1.6–1.8 against Flow/Test.lean line by line: read in part only.
- Steps (1)–(3) and (5)–(7) of the route of 5.2: they follow the library's proof, which was not
  read in full.

## Questions for the author

- Sections 2.8, 2.9, 2.10 and 2.12 are used by no target of this roadmap. Is the intention that the
  planned continuations cite them here, rather than state them where they are first used?

## Source issues

- none

## Copyright, licences and scope

Source independence: 22 passages compared with 2 sources (16 definitions against OAI26lib, 6 against OAI26RHE), none shared beyond what the formulas force; largest share OAI26lib, 47 of 63 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26RHE §§3.4–3.9: independent (Layer 3 corresponds to §3.7, which the manuscript places after the material of Layers 2 and 5; Layer 1 draws on nine folders of the library).

Research link: Layers 3 and 4 restate Hecke's completed Dedekind zeta function, the Riesz explicit formula and Landau's theorem as Tau Ceti has them; Layers 1, 2 and 5 are the interfaces and calibration argument of OpenAI (2026), OAI26RHE §§3.4–3.7, a machine-written preprint asserting the Riemann hypothesis for Dedekind zeta functions (Lemma 3.20). Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26RHE and OAI26lib (openai/math, unrefereed, read at the source). Field: analytic number theory. The pull request's author is not an author of either source. Layers 3 and 4 start from pinned Tau Ceti declarations.

## For the human reviewers

- **Licence.** `Suggested.lean` declares `Shelf`, `Gaps`, `Amount`, `Shadow`, `down`, `Hue`, `Band.edge` and `target` with the names, field names and statements of OAI26lib (Analytic/DES/Scale.lean, Fade.lean, Shadow.lean, Hue.lean; Analytic/Marker.lean); `sources.toml` records the repository as Apache-2.0, which I did not check.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "58e153749feb210a8a6629a855a753161b20fe64", "job": "RT-PressureLawsAndTaggedPackets~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
