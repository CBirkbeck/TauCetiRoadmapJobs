<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41011#issuecomment-7908170716 -->
Red team round 1 pass a (claude) of 58e1537

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources, none shared beyond three consecutive words; largest share OAI26lib, 47 of 63 locators; contents compared with OAI26lib (its folders) and OAI26RHE (§§3.4–3.9): independent, Layers 1 and 2 cut across nine library folders, `Analytic/DES` is split over Layers 4 and 5, and the order 3 → 4 → 5 is forced by the needs of 4.1 (3.6), 4.2 (3.7) and 5.1 (4.1).

**Research link:** Layers 3 and 4 restate, for indicator weights, the Hecke theta integral and the Weil explicit formula that ClassicalArithmeticCompletion §5.0 takes from Belabas–Diaz y Diaz–Friedman, and apply Landau's theorem; Layers 1, 2 and 5 are the calculus of OpenAI (2026), README summary and OAI26RHE §§3.4–3.7.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): scenes, setups, pressure laws, shadows and destruction are carried only by OAI26RHE and OAI26lib, both in the repository openai/math (verified from the fetched addresses), unrefereed; it meets the published, personal and importance tests. Field: analytic number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 5.5 uses the caps theorem, which the README states only inside the route of 5.8, and 5.8 needs 5.5

   An implementer of 5.5 cannot finish it from the sections it lists, and the only place that gives the
   missing result depends on 5.5 itself. The second sentence of 5.5 (`packages/PressureLawsAndTaggedPackets/README.md`,
   line 1168) says that, with Laws and Rebates, `Fade(κ)` and `Coarse(κ)` give a shadow, and its route
   (line 1170) ends "Caps bounding dev". The first statement of 5.5 needs the hypothesis `dev(w, z) ≤ V`,
   and for the coarse batches that bound comes from `Caps(κ, m, T)` for some `T ≥ 0`. Section 2.11, which
   5.5 lists, only defines `Caps`; that a setup with Laws and Rebates has caps at a Galois field is a
   theorem, and the README states it in one place only: the first clause of the route of 5.8 (lines
   1217–1218, "caps come from the tag clause of 2.7 at one prime `p ∤ d_K`, with the pressure laws").
   The `*Needs:*` line of 5.8 (line 1222) lists 5.5. So 5.5 rests on a clause of 5.8 and 5.8 on 5.5; the
   section check does not see it because 5.5 does not name 5.8. I confirmed the shape in the source:
   OAI26lib `Analytic/DES/Caps.lean`, `caps`, assumes Laws, Rebates and `K` Galois only (no world rules,
   no harvest), and `Analytic/DES/Shadow.lean`, `Fade.shadow`, calls it before any part of `destruction`
   exists.

   The smallest repair keeps both sections and their needs lines. In 5.5, before "With Laws and
   Rebates", add the statement with its locator: for `K` Galois over `ℚ`, `κ : K → F` and `P` with Laws
   and Rebates, every `m` has `T ≥ 0` with `Caps(κ, m, T)`, by the tag clause of 2.7 at one prime
   `p ∤ d_K` (OAI26lib: Analytic/DES/Caps.lean, caps). The needs line of 5.5 already lists 2.5, 2.7 and
   2.11, which is all this uses. In 5.8, replace "caps come from the tag clause of 2.7 … (OAI26lib:
   Analytic/DES/Caps.lean, caps)" by "caps are 5.5"; 5.8 already lists 5.5. Tested on the instance that
   exposed it: with the statement in 5.5, `Fade.shadow` reads 2.5, 2.7, 2.11, 5.2 and 5.3 only.

**Summary.** One finding (P2), a build-order defect in Layer 5; four small corrections and three
format notes, none blocking. Every Lean statement of `Suggested.lean` was recomputed and is true as
typed; the explicit formula of 3.7 was rederived in general from the pinned Riesz formula, and the
routes of 4.4, 5.4 and 5.6 were followed step by step.

## C01 — Four library pointers name a file that does not hold the declaration

A reader who opens the cited file finds nothing. In OAI26lib at the cited commit: `PowerTag` is in
`Sharp/Batch.lean`, not `DeskTheory/API.lean` (README 1.9, line 302); `discFactor` is in
`Sharp/Target.lean`, not `Analytic/Box.lean` (2.12, line 669); `vol` is in `Analytic/Alphabet.lean`,
not `Analytic/RMSVol.lean`, which holds `gaussianVol` (2.8, line 565); `ray` is in
`Analytic/Zeta/Xi.lean`, not `Analytic/Zeta/Charge.lean` (3.2, line 735). Move each name to its file.
The other 117 file-and-declaration pairs, and the 16 files cited without a declaration, are where the
README says.

## C02 — The route of 5.5 says the coarse batches are "rescaled by `e^i`", but no batch is rescaled and no section supplies such an operation

Line 1170 sends an implementer looking for a scaling of batches, which Layers 1 and 2 do not have. What
the source does (OAI26lib `Analytic/DES/Shadow.lean`, `Fade.shadow` with `shelf_high`) is keep the
coarse batch and enlarge the shelf: at one time `i ≥ max(10, L)` the coarse band, within `e^(−2i)` of
`(e^i, 1.5e^i)`, lies on the shelf `D = 10e^i` (`1/D ≤ a`, `b ≤ D`, `b − a ≥ 1/D`, `b ≤ 2a`), with
`H = n_K C m² e^(−i) i + m² sup abs(kernel)/2`. Only the comparison of the band with `refBand` uses the
dilate `e^(−i)·A`. Say that instead of "rescaled by `e^i` qualify".

## C03 — In 4.4(b) the hypothesis "no real zero" is needed for the lower bound only

The statement is true as written; one branch carries a hypothesis it does not use, in the README
(line 1038) and in `zerosOnLine_of_one_sided`. At a real zero `β ∈ (0, 1)` of `ξ_K`,
`toll(A, B; β) = (a^(−β) − b^(−β))(a′^(β−1) − b′^(β−1))/(β(1 − β)) > 0`, so every real pole of `Φ`
has a positive leading coefficient, and the pinned theorem
`TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp` (a rightmost real
pole has a negative coefficient) already excludes poles under the upper bound `G(t) ≤ Ce^(εt)`; this is
clause (b) of PositivityOfDirichletSeriesWithKernels §6.4. The Check of 4.4 (`e^(t/4)`) concerns the
lower bound, where the hypothesis is needed. The same holds for the case `σ ≤ −1` of (c). The author
may keep the statement or split the two branches; if kept, a sentence saying which branch needs the
hypothesis would stop a reader from thinking the Check covers both.

## C04 — The route of 5.6 does not use that `K` is Galois

The statement (line 1177) and `Shadow.height_nonneg` assume `K` Galois, as the source does (OAI26lib
`Analytic/DES/Response.lean`, `Shadow.resolve`), while 5.4, on which it rests, is stated for every
number field. I followed the route with `n_K`, hues `c ∈ [−1/n_K, 1]` and the spectral energies and
found no step that uses the Galois group: a real zero at `1/2` of `ξ_K` is cancelled by the constant
term of `p`, and the two rational energies agree in the limit because no ordinate of `ξ_ℚ` is `0`.
Either say where the hypothesis enters, or state 5.6 for every number field as 5.4 is.

## N01 — `Shelf` is also a root declaration of Mathlib (`Mathlib/Algebra/Quandle.lean`); the namespace keeps them apart, but a reader who searches the name finds the algebraic one first. A word in the docstring, or `Band.Shelf`, would help.

## N02 — In the route of 3.6 (line 853), "§6.5 there" is a shorthand for ZerosOfLFunctions §6.5; write the roadmap's name, as the needs line of 3.6 does.

## N03 — A Check that could fail for `Shadow` would help: none of the Checks of Layer 5 exhibits or excludes a shadow, and by 5.4 any shadow implies `Z(ℚ)` and `Z(K)`; a sentence in 5.3 saying that no instance is known would tell the reader so.

## Verified sound

Counts: 41 declarations read (33 definitions and structures, 8 theorems), all 43 numbered sections
read, 137 library locators (121 file-and-declaration pairs, 16 files cited alone) and 21 manuscript
locators verified, 31 Checks recomputed, 19 sibling citations checked, 42 pinned names resolved and 7
pinned statements read.

**Signatures.** I compared the elaborated type of each of the 41 declarations with its README
statement (from the worker's elaboration; I ran no Lean). No binder is lost; the natural-number casts
in `explicit_formula`, `target`, `arch` and `kernel_self_eq_target` are real divisions, not truncated
ones. No `set_option`, no `lemma`, no sorry'd data, no padding: every definition is used by a stated
theorem, and every theorem is a headline of the summary. The headline that is not stated (destruction,
5.8) is named in the module docstring with the carriers it lacks; `Z(ℚ) ↔ RiemannHypothesis` and 3.8
follow in one step from stated theorems and pinned lemmas and are rightly left to the README.

**The adversarial pass.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `Band`, `Band.ell`, `Band.mu`, `Band.shift`, `refBand` | `(1, 2)`, `(1, 3/2)`, shift by `0` | `μ = 1/2`, `ℓ = log 2`; `μ = 1/3`, `ℓ = 0.405465`; shift `0` is the identity | agree with Conventions | none |
| `Band.edge` (1.11) | `refBand`; scaling `c·b` | `(0 + 0.270310 + 0.366204)/2 = 0.318257`; log-`c` terms cancel since `a⁻¹ − b⁻¹ − μ = 0` | as README | none |
| `target` (1.11) | `ℚ(i)`, `ℚ` at `refBand` | `(1/3)(−0.860973 + 0.202733) + 0.318257 = 0.098844`; `−0.267361 + 0.318257 = 0.050896` | as README | none |
| `deg`, `thetaWeight`, `thetaSum` (3.1) | `K = ℚ`, `J = (q)` | `deg = log q + y`; `Θ* = θ(q²e^(2y)) − 1`; moves preserve `deg` by the product formula | well defined, `Θ* > 0` (any `0 ≠ x ∈ J` contributes) | none |
| `charge` (3.2, 3.3) | `ℚ`, `s = 2`; one real place; one complex place | `ζ(2)·(1/2)π⁻¹ = π/12`; `Γ_ℝ(s)/2`; `∫ u^s e^(−2πu) du/(2u) = Γ_ℂ(s)/4` | `2^(−r₁)4^(−r₂) = 2^(−n)` | none |
| `haar`, `pole` (3.2, 3.4) | `ℚ`; general `K` by the quotient by `K^×` | density `((θ−1)/2)/(θ−1) = 1/2`; in general `h·Reg·2^(−r₂)/w = 2^(r₁+r₂−n) h Reg/w` | `1/2`, `1/8` at `ℚ(i)`, `1/12` at `ℚ(√−3)`, `0.4407` at `ℚ(√2)` | none |
| `ray`, `xi` (3.2) | `ℚ` | `ray(s) = (1/2)∫_1^∞ x^(s/2) ψ(x) dx/x`; `ξ_ℚ = s(s−1)Λ(s)/2` | half of `zetaEntireCompletion`, value `1/2` at `0`, `1` | none |
| reflection (3.4) | `ℚ` | density `θ(e^(2t))/2 = e^(−t) θ(e^(−2t))/2` | holds; `deg(J′, −y) = −deg(J, y)` | none |
| `xi_eq_entireCompletion` | `ℚ`, `ℚ(i)`; pinned `dedekindZetaData`, `entireCompletion` | polar polynomial `s(s − 1)`; residue `2^(r₁+r₂) h R/w` times `2^(−n)` equals `pole` | true | none |
| `Spectrum`, `ZerosOnLine` | zero-free function; the open strip | order `0` gives an empty fibre; zeros lie in `0 < Re < 1` | as README | none |
| `zerosOnLine_iff_extendedRiemannHypothesis` | pinned definition `ZeroFreeRightOf (1/2) (dedekindZetaC K)` | zeros of `ξ_K` are the strip zeros of `ζ_K`; symmetry `z ↦ 1 − z` | both directions hold | none |
| closed form of 3.6 | totally real; totally complex; `ℚ(i)` | `e^(Cs)(Γ(s/2)/2)^n`; `e^(Cs)(Γ(s)/2)^(n/2)`; `C = −log π`, `1/(2π²)` at `s = 2` | equal to the general form | none |
| 3.6(d), (e) | first zero of `ζ`; `s ∈ (0, 1)` | `1/4 + 14.1347² = 200.04`; `s(s−1) < 0`, `ζ < 0`, `Γ_ℝ > 0` | summable; positive | none |
| `arch` | `k = 1` closed form; `x = 1`; `x = 0.37`; `k = 2`, `x = 1/2` | `x log x + (1−x) log(1−x)`; `0`; `−0.658955`; `−0.261624` | as README | none |
| `ramps` | `ℚ` at `1/2`; `ℚ(i)` at `2/3`, `1/3` | `0`; `0`; `(log 2)/6` | as README | none |
| `explicit_formula` (3.7) | `x = 1`; `ℚ`, `x = 1/2`; `x → 0`; general `K` from the Riesz formula | `0 = 0`; `−0.346574 + 0.430486 − 0.130812 = −0.046900`; `−S/2 = −0.0230957` both sides; constant `nγ/2 − C_K` and the terms in `x`, `log 2` recomputed with `D = n(log 2π + γ) − log abs(d) − EK` | true; independent derivation at `ℚ` from the classical formula for `ψ` agrees | none |
| `glass`, `kernel` (4.1) | four corners; shift by `e^i`; swap of arguments | `(x+y)/2` terms cancel; exponent `(j−i)(z−1/2)`; symmetric under `z ↦ 1−z` | as README | none |
| `kernel_self_eq_target` (4.3) | `ℚ(i)` at `refBand`; `ℚ`; band `(1, 3)` | `0.395375 = 4·0.098844`; `0.068236 ≠ 0.101793`; ramp `0.1155` lowers it by `0.2310`; identity `nℓ/b − nμ log a = n(b⁻¹ log b − a⁻¹ log a)` | true with both hypotheses, false without either | none |
| `zerosOnLine_tfae` (4.4a) | a zero off the line; all on the line | pole of `Φ` at `z − 1/2` with coefficient `mult·toll ≠ 0`; `abs(G) ≤ Σ abs(toll)` | all three equivalent | none |
| `zerosOnLine_of_one_sided` (4.4b) | real zero `3/4` with lower bound; with upper bound | `e^(t/4) ≥ −Ct`, pole at `1/4`; positive coefficient contradicts the Landau alternative | true; hypothesis used in one branch | C03 |
| `Shelf`, `Gaps`, `Amount`, `Hue`, `Ready`, `bandAt`, `energy`, `pairSum` (5.1) | `refBand`, `D = 10`; `(1, 3)`; `t = {τ}` | on the shelf; `b > 2a`; one pair `(0, τ)`, energy `f(τ)²τ` | as README | none |
| `ping`, `ideal`, `down`, `Shadow` (5.1, 5.3) | `t = {τ}`, `c_0 = 1` | `ping(A; 0, τ) = kernel(A, refBand; 0, τ)`; `ideal` symmetric in `(i, j)` | as README | none |
| `Shadow.zerosOnLine` (5.4) | `c = 0`, `1`, `−1/n` at `t = {τ}`, `M = m + 1`, `η = 1` | `k_ℚ ≥ −Bτ`; `k_K ≥ −Bτ`; `k_K ≤ nBτ + (n+1)E` | true for every number field | none |
| `Shadow.height_nonneg` (5.6) | weights `1/((k+1)H_N)`, spacing `L + 1/(N+1)` | energy `a_N/H_N → 0`; exponential sum `≤ 4/(abs(u) H_N)`; hue holds for `b ≥ 1 + (n+1) sup abs(p)`; amount `≤ m + B` | true; Galois not used | C04 |
| 1.1 cells | `{q₁ > 0}`; `{q₁ > a}`; slab; two cells | not a cell (does not stay away from `0`); cell; positive cell; intersection is a cell | as README | none |
| 1.2 measure Λ | half-space `c`; slab `(1, 2)`; scaling | `1/c`; mass `1/2`, moment `log 2`; `Λ(tU) = Λ(U)/t` | as README | none |
| 1.3 point model | each law; a cut with `c = 0` | exactly one half holds `0`; `0 + 0 ≠ id` | as README | none |
| 1.4 ghost sequences | Teichmüller lift; `ξ`; constants | `ϖ(j) = p^(p^j)`; `ghost_0 ξ = 0`, `ghost_1 ξ = p − p^p`; `δ(n) ∈ ℤ` | as README | none |
| 1.6, 1.8 bullets | empty test; rebate | `0 = Q(0) ≤ Q(u)`; `d·ent − Q ≥ 0` | as README | none |
| 1.10 Hartley | `i ∈ ℚ(i)` | `har = ±1`; `abs(σ(y)) ≤ e^w/√2` | as README | none |
| 2.1 (ii), (iii) | empty cell `V`; `c ≤ 0` | `Deep_k(c, 0)` holds; `exp(−p^j c) ≥ 1` | follow from the definition | none |
| 2.4, 2.5, 2.7, 2.8, 2.12 Checks | as stated | `weight(∅) = 1`, `0`, `1`; `E_a(x) = 1/a`; `overlap(A, A; 1) = μ_A`; `span(1) = 4`; `discFactor(3) = 4` | as README | none |
| 2.11, 2.12, 5.2 against the source | `Caps`, `Coarse`, `Calibrated`, `Destruction`, `Packets`, `Fade` | quantifiers and constants read against OAI26lib | agree | none |
| scope claim on ClassicalArithmeticCompletion §5.0 | weight `max(sinh((log(1/x) − u)/2), 0)` | `Φ_F(ρ) = x^(−1/2)(1 + x − x^ρ − x^(1−ρ))/(2ρ(1−ρ))` | `−x^(−1/2)` times the summand of 3.7 | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.11 | RankAndOrderOfVanishing §4.1 | yes, at the open head | yes: `P(σ)` with one constant on `[1, ∞)` | the roadmap is an open draft and is not in the merge-order file; the dependency check accepts it |
| 3.4 | LFunctions §1.2 | yes | yes: `latticeTheta_inv` with one parameter per place | |
| 3.4 | LFunctions §3.5 | yes | yes: residue `2^(r₁+r₂) h R/w`, functional equation, `dedekindZetaData` | |
| 3.4 | ZerosOfLFunctions §0.2 | yes | yes: entire, order formula, nonvanishing at cleared poles | |
| 3.5 | ZerosOfLFunctions §0.2 | yes | yes | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes: the hypothesis of a record | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | yes | yes: the Records bullet | |
| 3.6 | ZerosOfLFunctions §5.6a | yes | yes: closed strip and `Σ m_ρ/(1 + (Im ρ)²)` | |
| 3.6 | ZerosOfLFunctions §6.5 | yes | yes: no zero on `Re s = 0, 1` | |
| 3.7 | ZerosOfLFunctions §1.4 | yes | yes: digamma and gamma-factor derivatives | |
| 3.8 | RankAndOrderOfVanishing §4.1 | yes, at the open head | yes: clause (b) | as above |
| scope | RiemannHypothesisStatementsAndConsequences §8.4a; ClassicalArithmeticCompletion §5.0; PositivityOfDirichletSeriesWithKernels §§6.3 and 6.4; GeneralizedRiemannHypothesisFromWindowBounds §§5.1 and 5.2; AnalyticNumberTheoryPartI §2.42 | yes, all on main | yes | not suppliers; cited as owners of what is left out |
| 3.7 Check | ZerosOfLFunctions §5.6 | yes | yes: `Σ Re(1/ρ) ≈ 0.0230957` | |

**Library names.** The 19 Tau Ceti names and the 23 non-elementary Mathlib names of the supplier
contracts exist at the pins under the namespaces the README gives. I read the statements of
`NumberField.ExtendedRiemannHypothesis`, `AnalyticLFunctionData.entireCompletion`, `dedekindZetaData`,
the Riesz formula with `dedekindZetaRieszZeroSide` and `rieszZeroSeries`, and the one-sided Landau
theorem, and they say what 3.4, 3.5, 3.7 and 4.4 use.

**Ownership.** No roadmap on main or at an open head states the measure form of the completed zeta
function, the four-corner kernels, shadows or the Layer 1 and 2 carriers; the two closest open
roadmaps (RankAndOrderOfVanishing, ZerosOfEllipticLFunctions) declare none of these names. No
supplier addition is made (`additions.json` is empty) and none is needed. The pull request changes
only the package folder.

**Dependency check.**

```text
depcheck: 61 roadmaps, 219 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The cycle of R01 is in the routes, not in the needs lines, so this check cannot see it.

Source independence: 9 passages compared with 2 sources, none shared beyond three consecutive words; largest share OAI26lib, 47 of 63 locators; contents compared with OAI26lib (its folders) and OAI26RHE (§§3.4–3.9): independent, Layers 1 and 2 cut across nine library folders, `Analytic/DES` is split over Layers 4 and 5, and the order 3 → 4 → 5 is forced by the needs of 4.1 (3.6), 4.2 (3.7) and 5.1 (4.1).

Research link: Layers 3 and 4 restate, for indicator weights, the Hecke theta integral and the Weil explicit formula that ClassicalArithmeticCompletion §5.0 takes from Belabas–Diaz y Diaz–Friedman, and apply Landau's theorem; Layers 1, 2 and 5 are the calculus of OpenAI (2026), README summary and OAI26RHE §§3.4–3.7.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): scenes, setups, pressure laws, shadows and destruction are carried only by OAI26RHE and OAI26lib, both in the repository openai/math (verified from the fetched addresses), unrefereed; it meets the published, personal and importance tests. Field: analytic number theory. No source author matches the pull request's author.

## Not verifiable

- That the lifted projections preserve `W(A)` (1.4), the flow laws and the Layer 2 interfaces are
  consistent, and steps (1)–(7) of the route of 5.2: these rest on the source's formal proofs, which I
  read as text for their statements only.
- The sentence of 3.5 that the library relates `Z(K)` to no other form of the Riemann hypothesis: a
  negative claim about a whole repository; I checked `Analytic/Zeta/Modulus.lean` only.
- Whether RankAndOrderOfVanishing counts as a permitted supplier: it is an open draft that adds a new
  folder and is absent from the merge-order file; the dependency check reports no problem.
- The licence of the source repository: the manifest records Apache-2.0; I did not read the licence
  file.

## Questions for the author

- Does any step of 5.6 use that `K` is Galois (C04)? I found none, but the source carries the
  hypothesis on its whole `DES` folder.
- Is a shadow known to exist for any `K`, `D`, `A`, `m`, `H`, even assuming `Z(ℚ)` and `Z(K)`? For
  Galois `K` the double sum is at least `power_ℚ(t, f) ≥ 0`, which suggests one; I could not settle
  the diagonal terms.

## Source issues

- **Gap** in OAI26RHE at Lemma 3.20, printed page 121: the source says every Dedekind zeta function has its strip zeros on the critical line, and proves it only by citing three other works; it should be read as an unrefereed claim resting on those works; affects nothing.

## For the human reviewers

- Layers 2 and 5 are conditional on interfaces with no instance in any roadmap; by 5.4 a shadow implies the Riemann hypothesis and the extended one for `K`. The README says so in its scope section.
- Licence: `Band`, `Shelf`, `Gaps`, `Amount`, `Shadow` and `down` of `Suggested.lean` agree in name, field names and statement with openai/math, `lean/OAI/NumberTheory/RankCircuits` (`Config/Syntax.lean`, `Analytic/DES/Scale.lean`, `Fade.lean`, `Shadow.lean`).
- The supplier RankAndOrderOfVanishing is an open draft pull request, absent from the merge-order file; sections 2.11 and 3.8 cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "58e153749feb210a8a6629a855a753161b20fe64", "job": "RT-PressureLawsAndTaggedPackets~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
