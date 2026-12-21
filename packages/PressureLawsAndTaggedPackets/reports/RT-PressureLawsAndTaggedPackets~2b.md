<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41011#issuecomment-7911228164 -->
Red team round 2 pass b (claude) of bed5b04

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources, none shared beyond what the formulas force; largest share OAI26lib, 44 of 56 locators; contents compared with OAI26lib (a file tree) and OAI26RHE §§3.4–3.9: independent.

**Research link:** Layers 3 and 4 give the Hecke theta integral, the Riesz explicit formula and Landau's theorem, as Tau Ceti has them, for indicator weights; Layers 1, 2 and 5 are the interfaces and calibration argument of OpenAI (2026), OAI26RHE §§3.4–3.7, a machine-written preprint asserting the Riemann hypothesis for Dedekind zeta functions. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26RHE and OAI26lib (openai/math, unrefereed, read at the source). Field: analytic number theory. The pull request's author is not an author of either source. Layers 3 and 4 start from pinned Tau Ceti declarations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two small corrections and one format note, none blocking. The one finding
of round 1 (both passes) is repaired by the new section 2.13, and the repair introduced no error:
2.13 and the rewritten route of 5.5 were recomputed and read against the formal library. Every
theorem of `Suggested.lean` was recomputed again and is true as typed. This round read, line by line
against the library's text, the parts round 1 had read only in part: the world rules (2.1), probing,
grading, angular and sensors (2.2–2.5), flows and the flow laws (1.7, 1.8), caps and the coarse
input (2.11, 2.13), and the statements behind 5.3, 5.5, 5.7 and 5.8.

## Round 1 findings, checked at this head

**Pass a F01 and pass b F01 (P2): 5.5 used the caps theorem, stated only inside 5.8, which needs
5.5. Repaired.** The head has "### 2.13 Caps from the pressure laws and rebates" (line 685): "Let `K`
be Galois over `ℚ`, `κ : K → F` and `P` a setup over `F` with `Laws(P)` and `Rebates(P)`. Then every
`m ∈ ℕ` has a real `T ≥ 0` with `Caps(κ, m, T)`". Its needs line lists §§1.6, 1.8, 1.10, 2.5, 2.7
and 2.11, all earlier. The route of 5.5 (line 1216) now reads "take `T` from 2.13 … the caps of
2.13 bound `e` above", with 2.13 on its needs line; 5.8 (line 1270) reads "caps are 2.13". No needs
line of Layer 2 lists a section of Layer 5, so the cycle is gone. The statement agrees with the
library's theorem (OAI26lib, Analytic/DES/Caps.lean, `caps`: hypotheses Laws, `K` Galois, Rebates;
conclusion `∃ T, 0 ≤ T ∧ Caps P ι m T`; a prime above `abs(d_K)`; the tag clause of Rebates; the
laws the README calls reveal and depth; `safe_exists` of Codec.lean).

The repair also changed `e_x` to the entropy per lane `e = e_x/N` in 2.11 and 5.1. That is right:
the library's `Caps`, `Coarse` and `Calibrated` (Analytic/Calibration.lean) are stated with the
batch's `e`, and its `one_cap` divides the desk's entropy by the number of lanes.

The small corrections and notes of round 1, each checked in the text:

| round 1 remark | state at this head | witness |
|---|---|---|
| a/C01 library pointers | repaired | 1.9 "Sharp/Batch.lean, PowerTag"; 2.8 "Analytic/Alphabet.lean, vol"; 2.12 "Sharp/Target.lean, Packets, discFactor"; 3.2 "Analytic/Zeta/Xi.lean, ray, xi" |
| a/C02 "rescaled by `e^i`" in 5.5 | repaired | "lie on the shelf `D = 10e^i`" with `H = n_K C m² e^(−i) i + m² E/2` and `V = 2 + m + n_K(T + abs(R_K))`; these are the library's values in `Fade.shadow` and `supplied_dev` (Analytic/DES/Shadow.lean) |
| a/C03, b/C03 hypothesis of 4.4(b) | repaired | README 4.4(b), and `zerosOnLine_of_one_sided` with one hypothesis `(upper bound) ∨ ((∀ s : ℝ, xi K s ≠ 0) ∧ lower bound)` |
| a/C04, b/C02 Galois in 5.6 | repaired | "For every number field `K`, `Shadow_K(D, A, m, H)` implies `H ≥ 0`"; `Shadow.height_nonneg` has no `IsGalois` binder |
| b/C01 fee in 2.10 | repaired | "`0 < fee`, with `fee ≤ e^(−g)` in soft mode and `fee ≤ Cg²` in hard mode" |
| a/N01 `Shelf` | repaired | docstring: "unrelated to Mathlib's algebraic class `Shelf`" |
| a/N02, b/N02 "§6.5 there"; Layer 3 opening | repaired | "ZerosOfLFunctions §6.5 removes the two edges"; "No theorem of this layer assumes `K` Galois, the closed forms for Galois `K` in 3.6 and 3.7 aside" |
| a/N03 no shadow exhibited | repaired | 5.3: "No section of this roadmap exhibits a shadow" |
| b/N01 needs lines of 4.2 and 5.5 | repaired | 4.2 lists §3.6, 5.5 lists §4.1 |
| b/N01, third clause (the Check of 3.7 and ZerosOfLFunctions §5.6) | not applied, with a reason that holds | the comparison stands under **Checks.**, and the cited section exists and records the value (below) |

## C01 — The manifest does not record that 2.13 cites the library, nor the file `Analytic/DES/Codec.lean`

Section 2.13 ends with "(OAI26lib: Analytic/DES/Caps.lean, caps; Analytic/DES/Codec.lean,
safe_exists.)" (line 710). In `packages/PressureLawsAndTaggedPackets/sources.toml` the `cited_for`
list of `OAI26lib` runs "2.12", "3.1": it has no "2.13". Its `version_note` lists the modules read
under `Analytic/DES/` as Wave, Trace, Scale, Pairs, Hue, Ideal, Fade, Shadow, Power, Wash, Response,
Caps, Line: Codec is missing. A reader who audits the sources by the manifest does not learn that
2.13 rests on the library, or that Codec.lean was read. Both declarations are where the README says
(`caps` in Caps.lean, `safe_exists` in Codec.lean, at the commit the manifest records). Add "2.13" to
`cited_for` and Codec to the list of modules.

## C02 — The README does not say that the library assumes the world rules without proving them

Section 2.1 cites "OAI26lib: WAPI.lean, Shift, Rules, TagRules, WAPI" and the summary says the
interfaces are "stated here as hypotheses; their instances are the subject of planned Parts II and
III". A reader takes from this that the formal library is where the instances are proved. For the
world rules it is not: the module docstring of WAPI.lean calls its contents temporary hypotheses
that are still to be proved (OAI26lib, WAPI.lean, the header), the classes `Rules` and `TagRules`
are described there as placeholders, and the library's `destruction`
(Analytic/DES/Response.lean) takes `WAPI` as an instance hypothesis. So 5.2 and 5.8 are stated
correctly ("Under WAPI"), and nothing in the README is false. What is missing is what the planned
Part II would still need that nobody owns: a proof of the world rules and of the tag rule, which the
cited library does not contain at the recorded commit. The author would add one sentence saying so,
in 2.1 or in the last bullet of "It leaves" (line 1336). I did not check whether the library proves
Laws, Harvest or Rebates for some setup; the sentence should claim only what was read.

## N01 — In 1.10 the cube condition gives `abs(σ(y)) ≤ e^w/2`, not only `e^w/√2`

With `h₁ = Re + Im` and `h₂ = Re − Im` both of absolute value at most `e^w/2`,
`abs(σ(y))² = (h₁² + h₂²)/2 ≤ e^(2w)/4`. The bullet (line 319) is true as written; the sharper
constant would serve the box of 2.13 better.

## Supplier citations of the sections

Every citation was opened again at this head's suppliers (main, and the open head of
RankAndOrderOfVanishing).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.11 | RankAndOrderOfVanishing §4.1 | yes, "4.1 The prime count with one constant on `[1, ∞)`", at the head of the open pull request that adds the roadmap | yes: `P(σ)` with one `C > 0` for every `y ≥ 1`, and its logarithmic form | not on main |
| 3.4 | LFunctions §1.2 | yes, "1.2 The theta series of a lattice with one parameter per infinite place" | yes: the inversion formula | |
| 3.4 | LFunctions §3.5 | yes, "3.5 The continued Dedekind zeta function and its completion" | yes | residue and agreement on `Re s > 1` also read at the pin |
| 3.4 | ZerosOfLFunctions §0.2 | yes, "0.2 The entire completion" | yes: entire, agrees with `P·Λ` off the poles, nonvanishing at the cleared poles, order formula | |
| 3.5 | ZerosOfLFunctions §0.2 | yes | yes | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | yes, "9.3 The generalized Riemann hypothesis of a record, and `ζ`" | yes | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | yes, "9.5 Dedekind zeta functions, ray-class characters and Grossencharacters" | yes | |
| 3.6 | ZerosOfLFunctions §5.6a | yes, "5.6a Ordinate summability of the zeros" | yes: closed strip, and `Σ m_ρ/(1 + (Im ρ)²)` summable, for the entire completion | |
| 3.6 | ZerosOfLFunctions §6.5 | yes, "6.5 The edges" | yes: no zero of `Λ_K` on `Re s = 1` or `Re s = 0` | |
| 3.7 | ZerosOfLFunctions §1.4 | yes, "1.4 Digamma and the logarithmic derivatives of the gamma factors" | yes | |
| 3.8 | RankAndOrderOfVanishing §4.1 | yes, as above | yes: clause (b), `RiemannHypothesis` implies `P(1/2)` | |
| 3.7 (Check only) | ZerosOfLFunctions §5.6 | yes, "5.6 The L-function corollaries" | yes: `Σ m_ρ Re(1/ρ) ≈ 0.0230957` | not a needs edge |

Sections 2.13, 4.1–4.4 and 5.1–5.8 cite no other roadmap. The scope section's citations
(RiemannHypothesisStatementsAndConsequences §8.4a, ClassicalArithmeticCompletion §5.0,
PositivityOfDirichletSeriesWithKernels §§6.3 and 6.4, GeneralizedRiemannHypothesisFromWindowBounds
§§5.1 and 5.2, AnalyticNumberTheoryPartI §2.42) each resolve to a heading on main. Every list of
sections of another roadmap carries the roadmap's name and a section sign.

## Dependency checks

Direction:

```text
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The merge order lists this roadmap right after ZerosOfLFunctions.

Sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I also read the routes for dependencies that the needs lines do not show (the defect of round 1):
none remains. The one forward mention is the remark in 3.2 that `ξ_K` is entire "(3.4)"; the
definitions of 3.2 do not use it.

## Declarations of `Suggested.lean`

I ran no Lean (this pass is read-only). The 41 elaborated types supplied with the file were read
against the README: no section binder is lost, `arch` rightly has no `K`, and the natural-number
casts in `explicit_formula`, `target` and `kernel_self_eq_target` precede the divisions. Context:
sections `Zeta` and `Kernels` have `(K : Type*) [Field K] [NumberField K]`; section `Shadows` has no
variable.

| declaration | section and context | values computed |
|---|---|---|
| `Band`, `ell`, `mu`, `shift`, `edge`, `refBand` | Layer 1, none | `(1, 2)`: `μ = 1/2`, `ℓ = 0.693147`; `edge(refBand) = (0 + 0.270310 + 0.366204)/2 = 0.318257`; `2·edge = a⁻¹ log b − b⁻¹ log a − μ log(b − a)` |
| `target` | Layer 1, `K` explicit | `ℚ(i)`: `(1/3)(−0.860973 + 0.202733) + 0.318257 = 0.098844`; `ℚ`: `−0.267361 + 0.318257 = 0.050896` |
| `deg`, `thetaWeight`, `thetaSum` | Zeta | `𝒪_K ⊆ J/(x)` iff `x ∈ J`, so `Θ*` is the theta series of `J ∖ {0}`; `deg` is unchanged by a move (`−log abs(N x) + Σ m_w log abs(x)_w = 0`) |
| `charge`, `haar`, `pole`, `ray`, `xi` | Zeta | real place `Γ_ℝ(s)/2`, complex place `Γ_ℂ(s)/4`, product `2^(−n)`; reflecting the half `t < 0` gives `ray(1 − s) + pole/(s(s − 1))`; `ξ_K = 2^(−n) s(s − 1)Λ_K` |
| `Spectrum`, `ZerosOnLine` | Zeta | fibre `Fin 0` off the zeros |
| `arch`, `ramps` | Zeta | `arch₁(x) = x log x + (1 − x)log(1 − x)` (telescoping); `arch₂(1/2) = 0.306853 − 0.613706 + 0.045228 = −0.261625`; `arch₂(2/3) = −0.371907`; `ramps_(ℚ(i))(1/3) = 0.1155` |
| `xi_eq_entireCompletion` | Zeta | pinned polar part `single 0 1 + single 1 1`, so the clearing polynomial is `s(s − 1)`; at `1`: `pole_K` against `2^(−n)·2^(r₁+r₂)hR/w`; `ℚ`: `1/2`; `ℚ(i)`: `1/8`; `ℚ(√−3)`: `1/12`; `ℚ(√2)`: `0.4407` |
| `zerosOnLine_iff_extendedRiemannHypothesis` | Zeta | pinned definition: no zero of the continued `ζ_K` in `Re s > 1/2`; zeros of `ξ_K` lie in `0 < Re < 1` and are symmetric under `z ↦ 1 − z`; both directions hold |
| `explicit_formula` | Zeta | `ℚ`, `x = 1/2`: `−0.346574 + 0.430486 − 0.130812 = −0.046900`; `x → 0`, general `K`: the left side tends to `−S/2 = −(1 + EK + C_K − nγ/2 − r₁ log 2)` (from `ξ′/ξ(1)`), the right side to `nγ/2 − C_K + r₁ log 2 − EK − 1`: equal; `x = 1`: `0 = 0` |
| `glass`, `kernel` | Kernels | four corners give `flash_A(z)·flash_B(1 − z)`; shifts give `e^(−iz − j(1−z) + (i+j)/2) = e^((j−i)(z−1/2))` |
| `kernel_self_eq_target` | Kernels, `[IsTotallyComplex K]` | `−2·glass(1/a, 1/b) = 2μℓ + nμ(R − log 2π − γ) + 2n·edge` symbolically; `ℚ(i)`, refBand: `−2(−0.135155 + 0.573982 − 0.636514) = 0.395374 = 4·0.098844`; `ℚ`: `0.068234` against `0.101793` |
| `zerosOnLine_tfae` | Kernels | under `Z(K)`, `abs(G) ≤ Σ abs(toll)`; conversely poles of `Φ` at `z − 1/2` with coefficient `mult·toll ≠ 0` |
| `zerosOnLine_of_one_sided` | Kernels | at a real `z ∈ (0, 1)`: `flash_A(z) > 0`, `flash_B(1 − z) > 0`, `z(1 − z) > 0`, against the negative coefficient the pinned theorem gives under an upper bound |
| `Shelf`, `Gaps`, `Ready`, `Amount`, `Hue`, `bandAt`, `ping`, `ideal`, `energy`, `pairSum`, `down`, `Shadow` | Shadows, own binders | `t = {τ}`: gaps for `τ ≥ L`, amount for `τ ≥ 10 log 2` and `M = m + 1`, energy `τ`, one pair `(0, τ)`; `t = ∅`: gaps, ready, amount `m ≤ M`, both sums `0`; `Shadow` agrees with the library's structure |
| `Shadow.zerosOnLine` | Shadows | `c = 0`: `k_ℚ ≥ −Bτ`; `c = 1`: `k_K ≥ −Bτ`; `c = −1/n`: `k_K ≤ nBτ + (n + 1)E` |
| `Shadow.height_nonneg` | Shadows | hue `p/(p + b) ∈ [−1/n, 1]` iff `b ≥ −(n + 1)p` and `b ≥ 0`; energy `≤ B² a_N/H_N → 0`; Abel summation gives the bound `4/(abs(u)H_N)` at a resonant spacing |

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.13 step (1) | reveal law at `s = 0`, `t = 0` | `Q(v, 0, reveals(s)) = Q(v, s, 0) + s·e_x = s·e_x` | as the route says | none |
| 2.13 cube clause | box of side `(e^w + T)/q`, covolume `abs(d)^(1/2)` | `log` count `≤ n(w + Te^(−w)) − nm log p − nR/2`; after adding `N(nm log p − mℓ)` and dividing by `N`: `n(w + Te^(−w) − R/2) − mℓ` | equals Caps | none |
| 2.13 ball clause | ball of radius `√N·R` in `ℝ^N` | `π^(N/2)N^(N/2)R^N/Γ(N/2 + 1) ≤ (2πe)^(N/2)R^N`; per lane `w_σ + Te^(−w_σ) + (1 + log 2π)/2` | equals Caps | none |
| 2.13 covolume | `ℚ(i)`; one complex place | `(a + b, a − b)` has index `2 = √4`; determinant `−2` | `2^(r₂)·2^(−r₂) abs(d)^(1/2)` | none |
| 2.13 degenerate | `m = 0`; `K = ℚ` | `q = 1`, no tag budget, the lattice count remains; `abs(d) = 1`, any prime serves | holds | none |
| 5.5 shelf | band within `e^(−2i)` of `(e^i, 1.5e^i)`, `i ≥ 10`, `D = 10e^i` | `a ≥ 1/D`; `b ≤ D`; `b − a ≥ 0.5e^i − 2e^(−2i) ≥ 1/D`; `b ≤ 2a` iff `3e^(−2i) ≤ 0.5e^i` | on the shelf | none |
| 5.5 `V` and `H` | caps above, coarse below, `ℓ ≤ log 2` | `abs(e − nw) ≤ nT + n abs(R)/2 + m + 1`; `n·excess ≤ nCm²e^(−i)i ≤ down + H` since `down ≥ −m²E/2` | holds | none |
| 5.5 dyadic order | `e^(0.4t) ≤ m ≤ 2e^(t/2)` | ratio `2e^(0.1t) ≥ 2`, so a power of `2` exists | holds | none |
| 5.7 | failure of calibration; `t = ∅` in Fade | `n·excess < down − nε·dev`, and `n·excess ≥ −η` bound `dev` | shadow of height `−nε` | none |
| 5.8 | chain | 2.13, then 5.2, 5.5, 5.4, 3.8, and 5.6 with 5.7 | the library's order | none |
| 1.1 cells | `{q₁ > 0}`, slab, `∅`, two cells | a cell without `0` lost it by a cut with `c < 0`; slab by cuts `(e₁, b)`, `(−e₁, −a)` | sound | none |
| 1.2 Λ | half-space, slab `(1, 2)` | `1/c`; `1/2` and `0.6931`; without `√(2π)`: `0.1995` | sound | none |
| 1.3 point model | each law; `c = 0` | exactly one half holds `0`; `0 + 0 ≠ id` | sound | none |
| 1.4 | `ϖ`, `ξ`, constants | `abs(π_k) = p^(−1/p^k) ≤ 1`; `ghost_0 ξ = 0`, `ghost_1 ξ = p − p^p` | sound | none |
| 1.8 bullet | empty test; request | `0 = Q(v, s, 0) ≤ Q(v, s, u)`; `d·ent − Q ≥ 0` | sound | none |
| 1.10 | `i ∈ ℚ(i)`; cube | `har = ±1`; `abs(σ(y)) ≤ e^w/2` | true, not sharp | N01 |
| 2.1 (iii) | `V = ∅`; `c ≤ 0` | `Deep_k(c, 0)`; `exp(−p^j c) ≥ 1` | follows from the definition | none |
| 2.4, 2.5, 2.7, 2.8 Checks | as stated | `1, 0, 1`; `1, 0`; `E_a(x) = 1/a`; `μ_A`, `0`; `2`, `4` | sound | none |
| 2.5 sensor clause | empty family | the clause does not mention the family, and the empty family is spread | same as the library's unrestricted clause | none |
| 3.3 | `ℚ`, `s = 2` | `(π²/6)(1/π)/2 = π/12` | sound | none |
| 3.4 Check | manuscript's `Ξ_F` | `Ξ_F = 2^(n − r₂)ξ_F = 2^(r₁+r₂)ξ_F`; at `ℚ`: `Ξ(1) = 1` | as README | none |
| 3.6 closed form | totally real, totally complex, `ℚ(i)` at `s = 2` | both equal the general factor; `1/(2π²) = 0.05066` | sound | none |
| 3.7 `D` | functional equation at `0` | `(r₁ + r₂ − 1)/s + n(log 2π + γ) − log abs(d) − EK` | as README | none |
| 3.8 Check | `x = 0` | `abs(θ(1) − 1) = 1 ≤ C` | sound | none |
| 4.3 Check | `ℚ(i)`, band `(1, 3)` | ramp `log 2·(1/2 − 1/3) = 0.1155`, kernel lower by `0.2310` | sound | none |
| 5.1 Check | refBand, `D = 10` | `1/10 ≤ 1`, `3/2 ≤ 10`, `1/2 ≥ 1/10`, `3/2 ≤ 2` | sound | none |

## Verified sound

- Declarations read: 41 of 41 (8 theorems recomputed). Bold or numbered README targets read: all 44
  sections, every line of the README.
- Headline theorems: the measure form and its comparison (3.4, 3.5), the explicit formula (3.7) with
  the kernel of a short band (4.3), the zero criterion (4.4), shadows (5.4, 5.6): stated.
  Destruction (5.8), with 2.13, 5.2, 5.5 and 5.7: named in the module docstring as not statable,
  with the carriers that are missing. No padding: every definition serves a stated theorem.
- Pinned declarations opened: the 17 Tau Ceti names of the supplier contracts, each under the
  namespace the README gives (`entireCompletion`, `dedekindZetaData`, `ExtendedRiemannHypothesis`,
  `extendedRiemannHypothesis_rat_iff`, the residue, the agreement on `Re s > 1`,
  `mixedDual_idealLattice`, the Riesz zero side and formula, the one-sided Landau theorem read in
  full), and 15 Mathlib names, among them the three that 2.13 adds
  (`NumberField.mixedEmbedding.covolume_integerLattice`, `ZLattice.isAddFundamentalDomain`,
  `EuclideanSpace.volume_ball`).
- Locators verified: 21 in OAI26RHE, each on the printed page the README gives (Lemma 3.20, p. 121;
  Theorem 3.24, p. 122; §3.4, p. 173; 3.4.9, p. 185; 3.4.14; 3.4.17, p. 198; 3.4.24, p. 209; §3.5,
  p. 231; 3.6.1, p. 242; Lemmas 3.118, 3.121, 3.122, pp. 246, 250, 251; 3.6.8, p. 257; Lemma 3.130,
  p. 264, with `t³ ≤ m`; 3.6.11, p. 266; Definition 3.135, p. 272; 3.6.12, p. 273; §3.7, p. 286;
  §3.8, p. 287, with the exponent `11/20`; §3.9, p. 288). In OAI26lib, 9 files read in full against
  the README: DeskTheory/API, Flow/Raw, WAPI, Analytic/Calibration, Analytic/DES/Caps, Shadow,
  Response (its end), and the declaration lists of Codec, Line and Scale.
- Layer 1 and 2 against the library, clause by clause: `Flow`, `Ctx`, `Dom`, `Request.rebate` and
  the nine flow laws (1.7, 1.8); `Setup`, `Desk`, `Vanish` (1.9); `Shift`, the rules (i)–(ix) and
  the tag rule (2.1); `Sound`, `Probing` (2.2); `Kernel`, `Block`, `Image`, `Merge`, `Grading`
  (2.3); `Flank`, `chamber`, `chamberWeight`, `Chamber`, `Angular` (2.4); `Spread`, `Marker`,
  `Reward`, `SensorStep`, `Sensors`, `Laws` (2.5); `Caps`, `Coarse`, `Calibrated`, `Destruction`
  (2.11). All agree.
- Checks tested: 31, all true.
- Ownership: searched the roadmaps on main and the open heads by object (four-corner, Hartley,
  ghost sequences, theta weight, the roadmap's name); no other owner of the measure form, the
  kernels or the carriers of Layers 1 and 2. `additions.json` is empty and no gap is declared.
- Policy: no `lemma`, no `set_option`, no pull-request number, process narrative or machine path in
  the README or the Lean file; the pull request changes only the package folder.

## Not verifiable

- Whether the interfaces of Layer 2 are jointly satisfiable: no instance is stated anywhere I could
  read (C02 for the world rules).
- Rebates, Gaussian coupons, engines and packets (2.7–2.10, 2.12) against the library's files, and
  steps (1)–(7) of the route of 5.2: not read again this round; round 1 read the statements.
- The sentence of 3.5 that the library relates `Z(K)` to no other form of the Riemann hypothesis: a
  negative claim about a repository.
- Elaboration of `Suggested.lean`: not run in this pass; the repair reports it clean.

## Copyright, licences and scope

Wording: the README's prose was put beside the library's statements for 2.1, 2.2, 2.3, 2.4, 2.5,
1.7, 1.8, 2.11, 2.13, 5.3, 5.5, 5.7 and 5.8, and beside the manuscript for the Check of 3.4, the
remark of 2.11 on Lemma 3.130 and the remark of 3.8. The README states each definition in
mathematical prose of its own; what it shares with the library is the list of clauses of each
interface, which a faithful statement of an interface cannot avoid. Arrangement: the library is a
tree of files with no table of contents; Layers 1 and 2 draw on nine of its folders, and Layer 3
corresponds to §3.7 of the manuscript, which stands after the material of Layers 2 and 5 there. The
order 3, 4, 5 is forced by the needs of 4.1 (3.6), 4.2 (3.7) and 5.1 (4.1).

Source independence: 16 passages compared with 2 sources, none shared beyond what the formulas force; largest share OAI26lib, 44 of 56 locators; contents compared with OAI26lib (a file tree) and OAI26RHE §§3.4–3.9: independent.

Research link: Layers 3 and 4 give the Hecke theta integral, the Riesz explicit formula and Landau's theorem, as Tau Ceti has them, for indicator weights; Layers 1, 2 and 5 are the interfaces and calibration argument of OpenAI (2026), OAI26RHE §§3.4–3.7, a machine-written preprint asserting the Riemann hypothesis for Dedekind zeta functions. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26RHE and OAI26lib (openai/math, unrefereed, read at the source). Field: analytic number theory. The pull request's author is not an author of either source. Layers 3 and 4 start from pinned Tau Ceti declarations.

## Source issues

- **Gap** in OAI26RHE at Lemma 3.20, printed page 121: the source says all strip zeros of every Dedekind zeta function lie on the critical line, giving two other works as the references for the proof; it should be read as a claim resting on those works; affects nothing.

## For the human reviewers

- **Scope.** The library's `destruction` (headline 5.8) assumes the world rules, a class its file header marks as temporary and still to be proved (OAI26lib, WAPI.lean; Analytic/DES/Response.lean). Decision 1 speaks of statements formalised in Lean.
- **Licence.** `Suggested.lean` declares `Shelf`, `Gaps`, `Amount`, `Shadow` and `down` with the names, field names and statements of OAI26lib (Analytic/DES/Scale.lean, Shadow.lean); `sources.toml` records the repository as Apache-2.0, which I did not check.
- **Scope.** RankAndOrderOfVanishing, cited by 2.11 and 3.8, is an open pull request that adds a new roadmap; its §4.1(c) states `P(1/2)` outright, taking the Riemann hypothesis as a theorem of another roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bed5b040b83615290a859951359ba1d387c943d2", "job": "RT-PressureLawsAndTaggedPackets~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
