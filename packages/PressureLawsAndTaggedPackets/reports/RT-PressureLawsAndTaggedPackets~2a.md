<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41011#issuecomment-7910210376 -->
Red team round 2 pass a (claude) of bed5b04

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources, none shared beyond three consecutive words (the library is Lean code with terse docstrings; the README states its definitions as prose mathematics); largest share OAI26lib, 47 of 63 locators; contents compared with OAI26lib (its folders `Scene`, `Spectrum`, `Momentum`, `W*`, `Flow`, `Config`, `DeskTheory`, `Sharp`, `Analytic`, `Analytic/Zeta`, `Analytic/DES`): independent. Layer 1 draws on eight of these folders and Layer 2 on five, `Analytic/DES` is split over 2.13 and Layers 4 and 5, and the order 3 → 4 → 5 is forced by the needs of 4.1 (3.6), 4.2 (3.7) and 5.1 (4.1).

**Research link:** Layers 3 and 4 are, for indicator weights, Hecke's theta integral for the completed Dedekind zeta function, the explicit formula that ClassicalArithmeticCompletion §5.0 states for admissible weights, and Landau's theorem; Layers 1, 2 and 5 are the pressure calculus of OpenAI (2026), manuscript §§3.4–3.7 and its formal library. Rests on the README's scope section and on OAI26RHE, OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…"): scenes, setups, pressure laws, shadows and destruction are carried only by OAI26RHE and OAI26lib, both in the repository openai/math (addresses read from the fetched files), unrefereed; the decision meets the published, personal and importance tests. Field: analytic number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. The one finding of round 1 (both passes) is repaired, and the repair introduced
no error: the new section 2.13 was recomputed step by step and read against the library's proof.
The full pass was run again with attention to what round 1 did not cover: the explicit formula was
re-derived by a route independent of the Riesz formula (second derivative and two boundary values,
for every number field), the interface definitions of Layers 1 and 2 were read against 26 files of
the formal library, and the proof of 5.6 was followed for a non-Galois field. No finding; one small
correction and one format note, neither blocking.

Source independence: 21 passages compared with 2 sources, none shared beyond three consecutive words (the library is Lean code with terse docstrings; the README states its definitions as prose mathematics); largest share OAI26lib, 47 of 63 locators; contents compared with OAI26lib (its folders `Scene`, `Spectrum`, `Momentum`, `W*`, `Flow`, `Config`, `DeskTheory`, `Sharp`, `Analytic`, `Analytic/Zeta`, `Analytic/DES`): independent. Layer 1 draws on eight of these folders and Layer 2 on five, `Analytic/DES` is split over 2.13 and Layers 4 and 5, and the order 3 → 4 → 5 is forced by the needs of 4.1 (3.6), 4.2 (3.7) and 5.1 (4.1).

Research link: Layers 3 and 4 are, for indicator weights, Hecke's theta integral for the completed Dedekind zeta function, the explicit formula that ClassicalArithmeticCompletion §5.0 states for admissible weights, and Landau's theorem; Layers 1, 2 and 5 are the pressure calculus of OpenAI (2026), manuscript §§3.4–3.7 and its formal library. Rests on the README's scope section and on OAI26RHE, OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…"): scenes, setups, pressure laws, shadows and destruction are carried only by OAI26RHE and OAI26lib, both in the repository openai/math (addresses read from the fetched files), unrefereed; the decision meets the published, personal and importance tests. Field: analytic number theory. No source author matches the pull request's author.

## Repairs of round 1, finding by finding

| round-1 remark | state at this head | witness |
| --- | --- | --- |
| a/F01 and b/F01 (P2): 5.5 used the caps theorem, stated only inside the route of 5.8, which needs 5.5 | repaired | New section "2.13 Caps from the pressure laws and rebates" (README line 685): "Let `K` be Galois over `ℚ`, `κ : K → F` and `P` a setup over `F` with `Laws(P)` and `Rebates(P)`. Then every `m ∈ ℕ` has a real `T ≥ 0` with `Caps(κ, m, T)`". Its needs are §§1.6, 1.8, 1.10, 2.5, 2.7, 2.11, all earlier. 5.5 now reads "take `T` from 2.13" and lists 2.13; 5.8 reads "caps are 2.13". The needs of sections have no cycle (tool output below). Read against OAI26lib `Analytic/DES/Caps.lean`, `caps`: hypotheses `Laws`, `IsGalois ℚ K`, `Rebates` only, as 2.13 states. |
| the repair's own correction of 2.11 and 5.1 (`e = e_x/N`) | sound | OAI26lib `Sharp/Batch.lean`: `Batch.e := x.desk.e / x.N`, and `Caps`, `Coarse`, `Calibrated` (`Analytic/Calibration.lean`) are stated with `x.e`. With the desk's entropy instead, the cube clause of Caps would be false for many lanes (a desk on `{−1,0,1}^N` with `e_x = N log 3`). |
| a/C01 (four library pointers) | repaired | `PowerTag` is in `Sharp/Batch.lean`, `discFactor` in `Sharp/Target.lean`, `vol` in `Analytic/Alphabet.lean` (each opened); 1.9, 2.12, 2.8 and 3.2 now name those files. |
| a/C02 (5.5, "rescaled by `e^i`") | repaired | 5.5 now gives the shelf `D = 10e^i`, `H = n_K C m² e^(−i) i + m² E/2` and `V = 2 + m + n_K(T + abs(R_K))`, which are the values of `Fade.shadow` and `supplied_dev` in `Analytic/DES/Shadow.lean`. |
| a/C03 and b/C03 (4.4(b), which branch needs "no real zero") | repaired | 4.4(b) and `zerosOnLine_of_one_sided` carry the hypothesis on the lower-bound branch only. Checked against the pinned one-sided Landau theorem: a rightmost real pole has negative trailing coefficient, and at a real point of the spectrum `toll > 0`. |
| a/C04 and b/C02 (5.6, Galois hypothesis) | repaired | 5.6 and `Shadow.height_nonneg` are stated for every number field. The route was followed again without a Galois group (row 5.6 of the table below). |
| b/C01 (2.10, fee) | repaired | "`0 < fee`, with `fee ≤ e^(−g)` in soft mode and `fee ≤ Cg²` in hard mode"; `Sharp/Encoder.lean` has `fee_pos : 0 < d.fee` and the mode-dependent `fee_le`. |
| a/N01, a/N02 and b/N02, a/N03, b/N01 | applied | `Shelf` docstring; "ZerosOfLFunctions §6.5" in 3.6; the sentence on shadows in 5.3; 3.6 in the needs of 4.2 and 4.1 in those of 5.5. |

No repair introduced an error. No remark of round 1 was marked not actionable.

## C01 — The cube condition of 1.10 bounds `abs(σ(y))` by `e^w/2`, not only by `e^w/√2`

The bullet of 1.10 (line 318) says that a cube condition at `w` bounds `abs(σ(y)) ≤ e^w/√2` for every
`σ`. That is true but not what the condition gives, and an implementer who proves the bullet as
written carries a lost factor `√2` into the box counts of 2.13. `Cube(w)` holds at `σ` and at `σ̄`,
so `abs(Re σ + Im σ) ≤ e^w/2` and `abs(Re σ − Im σ) ≤ e^w/2`; the sum of the squares is
`2 abs(σ(y))²`, hence `abs(σ(y)) ≤ e^w/2`, with equality at `y = i` in `ℚ(i)` and `e^w = 2` (the
Check of the same section). Write `e^w/2`.

## N01 — In 2.6 an entry has "`σ ∈ Gal(K/ℚ)`" while Harvest is stated for a setup over any number field `K`; for a non-Galois `K` the group meant is the automorphism group of `K` over `ℚ` (the library has `K ≃ₐ[ℚ] K`). Say "a `ℚ`-automorphism `σ` of `K`".

## Verified sound

Counts: 41 declarations read (33 definitions and structures, 8 theorems); 44 numbered sections
read; 26 library files opened at the cited commit with 74 file-and-declaration pairs compared, and
10 manuscript locators verified; 31 Checks recomputed; 17 sibling citations checked; 36 pinned
names resolved and 9 pinned statements read.

**Signatures.** I compared the elaborated type of each of the 41 declarations (the worker's
elaboration; I ran no Lean) with its README statement. No binder is lost; `K`, `[Field K]`,
`[NumberField K]` are section variables that every type mentions; the casts of `finrank`,
`nrRealPlaces`, `nrComplexPlaces` in `explicit_formula`, `target` and `kernel_self_eq_target` are
real, so `r₁/2` is a real division. No `set_option`, no `lemma`, no sorry'd data, no `True`
placeholder. One-tactic probe: no declaration follows from a definition or one library lemma; every
definition is used by a stated theorem.

**Headline theorems.** (1) `ξ_K` as a measure: `xi_eq_entireCompletion`,
`zerosOnLine_iff_extendedRiemannHypothesis`. (2) The explicit formula: `explicit_formula`,
`kernel_self_eq_target`. (3) The zero criterion: `zerosOnLine_tfae`, `zerosOnLine_of_one_sided`,
`Shadow.zerosOnLine`, `Shadow.height_nonneg`. (4) Destruction: not statable, and the module
docstring names it with the missing carriers (§§1.1–1.10, Layer 2), together with 2.13, 5.2, 5.5
and 5.7. `Z(ℚ) ↔ RiemannHypothesis` and 3.8 follow from stated theorems by one pinned lemma each and
are rightly left to the README.

**The adversarial pass.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `Band`, `ell`, `mu`, `shift`, `refBand` | `(1, 2)`; `(1, 3/2)` | `μ = 1/2`, `ℓ = 0.693147`; `μ = 1/3`, `ℓ = 0.405465` | as Conventions | none |
| `Band.edge`, `target` (1.11) | `refBand` at `ℚ(i)` and `ℚ`; scaling | `0.318257`; `−0.219413 + 0.318257 = 0.098844`; `−0.267361 + 0.318257 = 0.050896`; `log c` terms cancel | as README | none |
| `deg`, `thetaWeight`, `thetaSum` (3.1) | move by `x ∈ K^×`; `ℚ`, `J = (q)` | `−log abs(N x) + Σ m_w log abs(x)_w = 0`; `Θ* = θ(q²e^(2y)) − 1` | deg invariant; `Θ*` positive, finite | none |
| `charge`, 3.3 | real place; complex place; `ℚ`, `s = 2` | `Γ_ℝ(s)/2`; `(1/2)(2π)^(−s)Γ(s) = Γ_ℂ(s)/4`; `π/12` | factor `2^(−r₁)4^(−r₂) = 2^(−n)` | none |
| reflection (3.4) | Poisson factor at a real and a complex place; `ℚ` | `e^(−y)`; `1/(2e^(2y))`; total `1/(2^(−r₂)abs(d)^(1/2)N(J)·2^(r₂)e^(Σm_w y_w)) = e^(−deg)`; `t^(−1/2)` at `ℚ` | holds; `deg(J′, −y) = −deg(J, y)` | none |
| `haar`, `pole` | `ℚ`; `ℚ(i)`; `ℚ(√−3)`; `ℚ(√2)`; local finiteness | `1/2`; `1/8`; `1/12`; `0.4407`; `Θ* ≥ e − 1` where `deg ≤ −1` | as README | none |
| `xi_eq_entireCompletion` | pinned `dedekindZetaData` (`polarOrder = single 0 1 + single 1 1`), `entireCompletion` (normal form of `P·Λ`) | `P(s) = s(s − 1)`; value at `1`: residue `2^(r₁+r₂)hR/w` times `2^(−n)` equals pole | true | none |
| `zerosOnLine_iff_extendedRiemannHypothesis` | pinned `ZeroFreeRightOf (1/2) (dedekindZetaC K)` | zeros of `ξ_K` are the zeros of `ζ_K` in the open strip, symmetric under `z ↦ 1 − z` | both directions | none |
| closed forms of 3.6, 3.7 | totally real; totally complex; `ℚ(i)` at `s = 2` | `e^(Cs)(Γ(s/2)/2)^n`; `e^(Cs)(Γ(s)/2)^(n/2)`; `1/(2π²) = 0.05066`; coefficient `f_p g_p` of `p^(−js)/j` when `f_p` divides `j` | equal to the general form | none |
| `arch`, `ramps` | `arch₂(1/2)`; `arch₁(0.37)`; `arch_k(0)`; `ramps_(ℚ(i))(1/3)` | `−0.261626`; `−0.658955`; `2 log 2` and `0`; `(log 2)/6` | as README | none |
| `explicit_formula`, independent of the Riesz formula | second derivative in `x` for general `(r₁, r₂)`; `x = 1`; `x → 0` for general `K`; `ℚ` at `x = 1/2` | both sides `−Σ x^(ρ−2)` after the classical formula for `ψ_K′` (trivial zeros of orders `r₁+r₂`, `r₂`, `r₁+r₂−1`); `0 = 0`; `−Σ 1/ρ` on both sides, with `Σ 1/ρ = γ_K + 1 + (1/2)log abs(d) − (r₁/2)(γ + log 4π) − r₂(γ + log 2π)`; `−0.346574 + 0.430486 − 0.130813 = −0.046901` | true for every number field | none |
| `glass`, `kernel` (4.1, 4.2) | four corners; shifts | `flash_A(z) flash_B(1 − z)`, exponent `i/2 − iz + j/2 − j(1 − z) = (j − i)(z − 1/2)`; `glass(x, y) = x·L(y/x)` | as README | none |
| `kernel_self_eq_target` | general algebra; `ℚ(i)`; `ℚ`; band `(1, 3)`; `b = 2a` | `ℓ/b − μ log a = b⁻¹ log b − a⁻¹ log a`; `0.395374 = 4·0.098844`; `0.068234 ≠ 0.101793`; ramp `0.1155`; every ramp is `0` at `y/x = 1/2` | true with both hypotheses, false without either | none |
| `zerosOnLine_tfae` | a zero off the line; all on the line; arbitrary bands | pole of `Φ` at `z − 1/2`, coefficient `mult·toll ≠ 0` (`flash_A(z) = 0` forces `Re z = 0`); `abs(G) ≤ Σ abs(toll)` | equivalent | none |
| `zerosOnLine_of_one_sided` | real zero `3/4`, upper and lower bound; `σ = −2, 1/2, 2` in (c) | `toll > 0`, so the term `c e^(t/4)` breaks every upper bound with `ε < 1/4` and passes every lower bound; `G ≤ Ct/3`, `abs(G) ≤ 2Ct`, `G ≥ −Ct/3` | true; hypothesis on the right branch | none |
| `Shelf`, `Gaps`, `Amount`, `Hue`, `Ready`, `bandAt`, `ping`, `ideal`, `energy`, `pairSum`, `down`, `Shadow` | `t = {τ}`; `t = ∅`; against `Scale.lean`, `Fade.lean`, `Ideal.lean`, `Shadow.lean` | one pair `(0, τ)`, energy `f(τ)²τ`; `Amount(m, ∅, m, f)` holds; field by field equal | as README and library | none |
| `Shadow.zerosOnLine` (5.4) | `M = m + 1`, `η = 1`, `t = {τ}`, `c = 0, 1, −1/n` | `k_ℚ ≥ −Bτ`; `k_K ≥ −Bτ`; `k_K ≤ nBτ + (n + 1)E` | true for every number field | none |
| `Shadow.height_nonneg` (5.6), `K` not Galois | weights `1/((k+1)H_N)`, spacing `L + 1/(N+1)`; `p` a real trigonometric polynomial; order of choices | energy `a_N/H_N → 0`; diagonal of `ideal` is `c²ping_K + (1 − c²)ping_ℚ ≥ 0`; double sum `power_ℚ(f) + power_K(cf) − power_ℚ(cf)`; hue holds for `b ≥ 1 + (n + 1)sup abs(p)`; `p`, `b`, `M` are fixed before `C`, `L` are taken, so nothing is circular | true; no Galois step | none |
| 2.13, cube clause | `m = 0`; `w → −∞` with zero signal; count per lane | `e ≤ n(w − R/2) + o(1)`, the lattice count of a cube; needs `n(log T + 1 − R/2) ≥ m log 2`, so `T` depends on `m`; `log` of `((e^w + T)/q)^n/abs(d)^(1/2)` plus `n m log p − mℓ` | holds; `n m log p` cancels | none |
| 2.13, step (1) | reveal law at starts `0`, `s`; monotonicity; lane by lane | `Q(v, 0, exact(s, id)) = s·e_x`; `exact(s, id) ≤ exact(s, low) + exact(s, high)`; `N·s(n m log p − mℓ)` | as `charge`, `grouped`, `one_cap` of the library | none |
| 2.13, ball clause | `N = 1, 2`; general | `2R ≤ 4.13R`; `2πR² ≤ 17.08R²`; `π^(N/2)N^(N/2)(2e/N)^(N/2) = (2πe)^(N/2)` | holds | none |
| 2.13, covolume | `ℤ[i]` | `abs(det) = 2 = √4`; pinned value `2^(−1)·√4 = 1` in the mixed space | agrees | none |
| 5.5 | time `i ≥ 10`; `H`, `V`; choice of subsequence | band on the shelf `10e^i` (`b ≤ 2a` since `1.5e^i + e^(−2i) ≤ 2e^i − 2e^(−2i)`); `n·excess ≤ down + H`; one subsequence of bands serves all `(t, f, c, M, η)` | holds | none |
| 5.7 | failure of calibration | `n·excess < down − nε·dev`; baseline `n·excess ≥ −1` bounds `dev`; shelf `D ≥ max(10, 1/δ, 2B)` | shadow of height `−nε < 0` | none |
| 1.1–1.4 | `{q₁ > 0}`; slab; point model; `ξ`; `δ(xy)` | not a cell; positive cell; each law holds, a cut with `c = 0` gives `0 + 0 ≠ id`; ghosts `0` and `p − p^p`; `δ(xy) = (x − pδx)δy + (y − pδy)δx + pδxδy` | as README | none |
| 1.2 | half-space; slab `(1, 2)`; dimension `0` | `1/c`; `1/2` and `log 2`; `Λ = 0` after restriction | as README | none |
| 1.8, 1.10 bullets | empty test; rebate; cube | `0 ≤ Q`; `d·ent − Q ≥ 0`; `abs(σ(y)) ≤ e^w/2` | true; the last is sharper than stated | C01 |
| 2.1–2.7, 2.11 against the library | `Rules`, `TagRules`, `Sound`, `Probing`, `Grading`, `Angular`, `Sensors`, `Harvest`, `RebatesAt`, `Caps`, `Coarse`, `Calibrated`, `Destruction` | quantifiers, constants (`100`, `0.4`, `1.5`, `e^(−2t)`) and directions read field by field | agree | N01 |
| Checks of 2.4, 2.5, 2.7, 2.8, 3.8, 5.1 | as stated | `weight(∅) = 1`, `0`, `1`; `E_a(x) = 1/a`; `overlap(A, A; 1) = μ_A`; `span(1) = 4`; `abs(θ(1) − 1) = 1`; `refBand` on the shelf `10` | as README | none |
| 3.4 Check on the manuscript's `Ξ_F` | `Ξ_F` of OAI26RHE §3.7 | `ξ_K = 2^(r₂−n) Ξ_F`, so `Ξ_F = 2^(r₁+r₂) ξ_F` | as README | none |

**Supplier citations** (every section that cites another roadmap; the sections changed in the
repair, 2.11, 2.13, 3.6, 4.2, 4.4, 5.3, 5.5, 5.6 and 5.8, cite only what the rows for 2.11 and 3.6
show).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.11 | RankAndOrderOfVanishing §4.1 | yes, at the head of the open pull request that adds the roadmap | yes: `P(σ)` with one constant on `[1, ∞)` | |
| 3.4 | LFunctions §1.2 | yes, on main | yes: the lattice theta series and its inversion (`latticeTheta_inv` is at the pin) | |
| 3.4 | LFunctions §3.5 | yes, on main | yes: completed Dedekind zeta function, residue, `dedekindZetaData` | |
| 3.4 | ZerosOfLFunctions §0.2 | yes, on main | yes: entire, nonvanishing at the cleared poles | |
| 3.5 | ZerosOfLFunctions §0.2 | yes | yes: orders of the completed function elsewhere | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | yes, on main | yes: the generalized Riemann hypothesis of a record | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | yes | yes: the Records bullet, `ExtendedRiemannHypothesis K ↔ (dedekindZetaData K).GeneralizedRiemannHypothesis` | |
| 3.6 | ZerosOfLFunctions §5.6a | yes | yes: closed strip and summability of `m_ρ/(1 + (Im ρ)²)`, for Dedekind zeta functions | |
| 3.6 | ZerosOfLFunctions §6.5 | yes | yes: no zero on `Re s = 1` or `0` | |
| 3.7 | ZerosOfLFunctions §1.4 | yes | yes: logarithmic derivatives of the gamma factors | the Check's comparison with §5.6 there was read too: `0.0230957` |
| 3.8 | RankAndOrderOfVanishing §4.1 | yes, clause (b) | yes: `RiemannHypothesis` implies `P(1/2)` | |

The citations of the scope section were opened as well: RiemannHypothesisStatementsAndConsequences
§8.4a, ClassicalArithmeticCompletion §5.0, PositivityOfDirichletSeriesWithKernels §§6.3 and 6.4
(clause (b) of 6.4 is the form 4.4 uses), GeneralizedRiemannHypothesisFromWindowBounds §§5.1 and
5.2, AnalyticNumberTheoryPartI §2.42 (its bullet on abelian `K`). Each exists and says what the
scope section says of it.

**Ownership.** Searched by object over main and the open heads: pressure laws, tagged packets,
signal models, two-sided ghost sequences, setups of desks, four-corner kernels, the theta weight
and the measure form of `ξ_K`. No other roadmap or board package states them;
RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, the closest open roadmaps, mention none of
them. No declaration of `Suggested.lean` has the fully qualified name of a declaration elsewhere
(`xi` exists in three other files, each in its own namespace). The package adds nothing to a
supplier and declares no gap.

**Tools.** Direction of supply:

```text
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

Needs of the sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder; no pull-request number, process
word, machine path, `lemma` or `set_option` in the README or the Lean file; every section has a
locator and a needs line; cross-roadmap lists carry the roadmap's name and a sign (`§§`).

## Not verifiable

- I ran no Lean: that `Suggested.lean` elaborates rests on the worker's elaboration and on the
  repair report.
- Seven library files cited by the README were not reopened this round (`WBase.lean`, which the
  sources service does not return as text, `WCompiler.lean`, `Place.lean`, `Over.lean`,
  `Config/Cost.lean`, `Analytic/Box.lean`, `Analytic/Tiling.lean`), nor the files of
  `Analytic/Zeta` and `Analytic/DES` beyond the eight opened. Clause (i) of 2.1, the certificates of
  2.5 and the radius `r_F` of 2.12 were therefore compared for consistency of scaling only; round 1
  read them.
- The manuscript's section headings (3.4.9, 3.4.24, 3.6.1, 3.6.8, 3.6.11, 3.6.12) were not
  re-located this round. The ten locators checked were Lemma 3.20, Theorem 3.24, Lemma 3.130,
  Definition 3.135 and §3.7 with their printed pages, and Lemmas 3.118, 3.121, 3.122, equation
  (3.24) and §3.8 (the exponent `11/20`) by number and content, without their pages.
- Whether any shadow exists is open: by 5.4 one would give the Riemann hypothesis. Sections 5.4
  and 5.6 are implications and were checked as such.

## Source issues

- **Gap** in OAI26RHE at Lemma 3.20, p. 121: the source asserts that every zero of every Dedekind zeta function has real part one half, on the strength of citations to other works; it should be a hypothesis until those works are checked; affects nothing.

## For the human reviewers

- Layers 2 and 5 are conditional on interfaces with no instance in any roadmap; by 5.4 a shadow implies the Riemann hypothesis and the extended one for `K`. The README says so (5.3 and the scope section).
- Licence: `Band`, `Shelf`, `Gaps`, `Amount`, `Hue`, `Shadow`, `down`, `refBand` of `Suggested.lean` agree in name, field names and statement with openai/math, `lean/OAI/NumberTheory/RankCircuits` (`Analytic/DES/Scale.lean`, `Hue.lean`, `Fade.lean`, `Shadow.lean`).
- The supplier RankAndOrderOfVanishing exists only as an open pull request, by the same account as this package, and is absent from the merge-order file; sections 2.11 and 3.8 cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bed5b040b83615290a859951359ba1d387c943d2", "job": "RT-PressureLawsAndTaggedPackets~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
