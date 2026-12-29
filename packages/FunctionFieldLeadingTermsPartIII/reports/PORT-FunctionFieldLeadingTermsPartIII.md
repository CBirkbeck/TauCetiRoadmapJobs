# PORT-FunctionFieldLeadingTermsPartIII

- **Branch:** `roadmap/function-field-leading-terms-part-iii`, from `9654a05` (the commit that applies the
  supplier addition §RD.6.100 to PadicDifferentialEquationsAndRigidCohomology).
- **Head commit:** `a19e192` "FunctionFieldLeadingTermsPartIII: roadmap (README, Suggested.lean, metadata)".
  It adds only `TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/{README.md,Suggested.lean,metadata.toml}`.
- **Build** (`lake build TauCetiRoadmap.FunctionFieldLeadingTermsPartIII.Suggested`), at the head:
  `Build completed successfully (3362 jobs).` There are 2 warnings, both `declaration uses 'sorry'`, at
  `Suggested.lean` 59:8 (`dwork_trace_formula_window`) and 90:8 (`readouts_at_every_prime`). There is no
  other warning.
- **Gate**, at the head:
  `gate FunctionFieldLeadingTermsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

FunctionFieldLeadingTermsPartIII serves the finiteness of the Tate–Shafarevich group and the rank and
leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global function
fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those inputs is
that the formula follows once one primary part of `Ш` is finite. It is reached through the four parts of
FunctionFieldLeadingTerms. This third part derives its form over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]`, for
a family of dual abelian schemes and its incomplete L-function. FunctionFieldLeadingTermsPartIV then
carries that form to every base through the transfer class, whose proof TransferToTheTorus plans.

To get there the roadmap builds two pieces of finite mathematics:
- the lengths of finite abelian groups at one finite level: probe pairs, Kummer complexes and their
  Bocksteins, the shear that identifies the cup product of a good frame with a Bockstein, scores of frames
  at the probe value `1 + ℓ^m`, and single levels and readouts. They end in the readouts at every prime:
  if every prime's readouts hold for all large `m`, then `R = r`, `S` is finite and
  `a = d·#S·ν/(#tor X·#tor Y)`;
- the `p`-adic linear algebra of windows of overconvergent Laurent matrices: precision and Gauss bounds,
  Fredholm polynomials of windows, Dwork's trace formula on windows matched to the ghost components of a
  fraction, window scores, and the determinant theorem at `p`.

Layer 3 then proves the input over the torus under twelve named classes. It proves it again under the
three hypotheses left once the others are taken from the theorems of their owners: the crystalline trace
identity, the class of cells and the class of the sign. The pull request also adds one section to
PadicDifferentialEquationsAndRigidCohomology, §RD.6.100: Dwork's trace formula for Laurent polynomials
in `n` variables over any commutative ring. `Suggested.lean` states its one-variable case as
`dwork_trace_formula_window`, beside `readouts_at_every_prime`.

## Roadmaps this one depends on that are still pull requests

- Open roadmap pull requests: FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII,
  FunctionFieldLeadingTermsPartIV, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartIII,
  CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartVI,
  CrystalsAndSyntomicWindowsPartVII, AbelianDualityOnTori, NeronModelsAndHeights,
  NeronModelsAndHeightsPartII and DivisorClassesOnSurfacesOverFiniteFieldsPartIII.
- AbelianDualityAndLiftingPartII. It is earlier in the merge order, but it is still a board package with
  no roadmap pull request (see "Unresolved").
- PadicDifferentialEquationsAndRigidCohomology is on main. This branch adds §RD.6.100 to it (commit
  `9654a05`).
- No citation uses a numbering that only an open revision defines. The overlap report lists none, and
  none was found.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the Lean form, so it is kept byte for byte. It has:
- the two headline theorems statable at the pins (2.6(a), 3.9(e));
- the one definition each needs (`windowMatrix`, `Readout`);
- a module docstring naming the two headlines that are not statable and what each lacks: 2.8(b) lacks
  frames, scores, the window comparison and the Laurent coefficients and Teichmüller evaluation on the weak
  completion; 3.10 and 3.12 lack families with Néron models, cohomological `Ш`, heights, volumes and the
  twelve classes.

It has no padding and no sorry'd data. Imports were checked by appending `#min_imports` (and the
`#check` lines below) to the file, building it with the brief's build command, and restoring the file.
The output was "Imports are minimal." The six Mathlib imports stay, and no Tau Ceti module is imported:
none is used.

**Elaborated signatures.** I appended `#check @name` for `windowMatrix`, `dwork_trace_formula_window`,
`Readout` and `readouts_at_every_prime` to a temporary copy of the file, elaborated it once through the
build command, and restored the file. Each type keeps every binder in its own signature:
- `dwork_trace_formula_window` keeps both `CommRing` structures, `Fintype I`, `DecidableEq I`, `Fintype ι`,
  `1 < q`, `c < M`, `0 < d`, the support bound and the power sums at every integer `k`;
- `readouts_at_every_prime` keeps `AddGroup.FG X`, `AddGroup.FG Y`, `IsAddTorsion S`, the prime `ℓ₀` with
  a finite primary component, `0 < a, d, ν` and the eventual readout at every prime.

The types equal those in `scratch/signatures.md` and match README 2.6(a), 3.9(b) and 3.9(e) word for word.
Nothing changed.

## Supplier replacements and duplication removals

- **Applied C01 of the accepted review.** On the line of needs of 2.6,
  "PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (its section on Dwork's trace formula for
  Laurent polynomials on windows)" → "PadicDifferentialEquationsAndRigidCohomology §RD.6.100". The unit is
  at line 13386 of that README on this branch, at the end of Layer RD.6, before its Examples.
- **Supplier contract and Scope rewritten timelessly.** The contract under
  `### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology` read "the section this roadmap
  adds at the end of Layer RD.6"; it now reads "(…, at the end of Layer RD.6)". The Scope sentence "It
  adds one section to …" now says where the formula is stated. It also says in one clause how the kept
  variant 2.6(a) differs:
  - one variable;
  - the window matrix of "substitute `T ↦ T^q`, then multiply by `V`" after a ring map `f`, which is the
    transpose of the matrix of `θ` for `U_ij(T) = f(V_ji)(T⁻¹)`;
  - the window condition `c < M`.
- **Duplication sweep, by object.** I swept main and the open roadmap pull requests with `roadmaps grep`,
  after the edits, for: probe pairs, Gauss bounds, window matrices, Fredholm polynomials, Dwork's trace
  formula on windows, Teichmüller traces, twisted Lang rows, run complexes, Kummer complexes and
  readouts.
  - No other roadmap states these objects.
  - The hits are unrelated uses of the same words: Gauss boundaries of discs, Gauss quadrature, Fredholm
    polynomials of compact operators in CompactOperators, twisted Lang maps for reductive groups, Kummer
    complexes of elliptic curves.
  - The library inputs in the Scope's list "Already in the library, and not restated" were reopened at the
    pins. All exist:
    - Tau Ceti: `CochainComplex.mappingCocone.relativeCoordinates`, `.mapOfHomotopy` and
      `.acyclic_mappingCocone_id`; `Matrix.eval_charpolyRev_eq_det_one_sub_smul`;
      `TauCeti.Dagger.weakCompletion`; `CochainComplex.bockstein`.
    - Mathlib: `Polynomial.gaussNorm` and its two laws, `Padic.valuation_ratCast`,
      `FiniteField.sum_pow_units`, `WittVector.instIsDomain`,
      `HomotopyCategory.mappingConeCompTriangleh_distinguished`, `Submodule.natAbs_det_basis_change`,
      `AddSubgroup.index_range_nsmul`, `Matrix.charpolyRev`, `PadicInt.toZModPow`,
      `LaurentPolynomial.eval₂`.
  - Nothing was removed.
- **Ownership against open work.** I checked against the 170 roadmaps of `scratch/open-pull-requests.md`
  through the searches above, and against the five closest roadmaps of the overlap report:
  - FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, FunctionFieldLeadingTermsPartII,
    FunctionFieldLeadingTermsPartIV and CrystalsAndSyntomicWindowsPartV each own what this README cites
    them for.
  - This roadmap owns the probe, score, readout and window arguments and the proof of the torus class
    under the named classes; no other roadmap states them.
  - No declaration of `Suggested.lean` takes the qualified name of a declaration of another roadmap.
- **Moved supplier heads.** Between the reviewed heads and the current ones, CrystalsAndSyntomicWindowsPartV
  (`513efd4` → `61c392d`) and CrystalsAndSyntomicWindows (`aac8f86` → `d3b83dd`) moved. `git diff --stat`
  over each roadmap's own folder is empty. The other eleven heads equal the ones the last red-team repair
  checked. So the cited sections still state what the reviews found.

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6 | PadicDifferentialEquationsAndRigidCohomology §RD.6.100 | yes, on this branch (README line 13386) | yes | Clause (b) over any commutative ring with `n = 1` and `c < M ≤ (q − 1)·M` is the route of 2.6(a). The transpose of `A` is the matrix of `θ` for `U_ij(T) = f(V_ji)(T⁻¹)`, and `u_s = t_s⁻¹` has the same power sums. |

## Other edits (as an upstream reviewer)

- **Summary.**
  - The first headline now names all four readout parameters: the lengths of `tor X` and `tor Y`, `v_ℓ(d)`
    and the value. Before, only the value was given, which a reader cold could not match to 3.9(e).
  - The determinant theorem now says "for every `d > 0`" for the moments, as 2.8(b) and 2.6(b) do. The
    levels are now written `p^k`, `0 < k ≤ m²`.
  - The trace formula now says what `V(t)` is.
  - The input over the torus now says what `vol` is.
  - The neighbours paragraph is shorter and now says that PadicDifferentialEquationsAndRigidCohomology
    supplies the several-variable formula.
  - No claim was added. The Summary is about 400 words of prose plus formulas, from 596 tokens before.
- **No other text changed.** Every layer, section, Check, worked example, `*Needs:*` line other than 2.6's,
  and the supplier contracts other than the one line above are the package's text.

## Adversarial pass (recomputed for this port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.6(a) one-variable trace formula, direct | `k_r = a_r − q·a_(r+1)` | exponent `N = Σ k_r q^r = a_0(1 − q^d)`; converse `a_0 = −N/(q^d − 1) ≡ k_0 (mod q)`; `|a_r| ≤ c/(q − 1) ≤ c < M` | holds | none |
| 2.6(a) via RD.6.100 | `U_ij(T) = f(V_ji)(T⁻¹)`, `u_s = t_s⁻¹` | `θ_((i,a),(j,b)) = U_ij(qa − b) = V_ji(b − qa) = A_((j,b),(i,a))`; `U(u^(q^(d−1)))⋯U(u) = (V(t)⋯V(t^(q^(d−1))))ᵀ` | holds | none |
| RD.6.100(b) | general `n` | `N = Σ k_r q^(d−1−r) = a_0(q^d − 1)`; `|a_r| ≤ c/(q − 1) < M` iff `c < (q − 1)M` | holds | none |
| RD.6.100, sharpness Check | `n = 1`, `q = 2`, `d = 1`, `U = T`, `M = c = 1` | left `1·tr(θ on {1}) = 0`; right `tr U(1) = 1` | fails as the Check says | none |
| 2.6 Check, monomial at `d = 2` | `q = 2`, `V = T`, `M = 2`, `t = (1, ω, ω²)` | `A`: `e_(−1) ↦ e_(−1)`, `e_0 ↦ e_1`, `e_1 ↦ 0`; `tr A² = 1`; left `Σ t³ = 3 = (4 − 1)·1` | holds | none |
| 2.6 Check, constant matrix | `V = 1`, `L = (1 − X/p, 1 − X)` | `gh_d(L) = 1 − p^(−d)`; `tr W^d = 1`; discrepancy `(p^d − 1) − p^d(1 − p^(−d)) = 0` | holds | none |
| Layer 2 Examples, `L(1 + p^m)` | `p = 2`, `m = 1`; `M = 0`; `m = 0` | `L(3) = (−1/2)/(−2) = 1/4`, `v = −2`; empty window discrepancy `1 − p^d`, `v = 0`; `L(2) = 0` | holds | none |
| 3.9(d) exponents | `m = n²`, `t = n + nr`; `r = 1`, `n = 25` | `12t = 600 < 625`; `⌊√m⌋ = n` | holds | none |
| 3.9(e) conclusion | primary lengths `v_ℓ(a·#tor X·#tor Y/(dν)) ≥ 0` | the quotient is a positive integer, a torsion group with those primary parts has that order, `a = d·#S·ν/(#tor X·#tor Y)` | holds | none |
| 3.9 Check, trivial group | `X = Y = S = 0` | `v_ℓ(a) − v_ℓ(ν) + m(R − r) = v_ℓ(d)` for all large `m`, so `R = r` and `a = dν` | holds | none |
| 3.9 Check, one level | `m = 1`; `m = 2` | premise `1 < m` fails; `12t < 2` forces `t = 0 < 1 = ⌊√2⌋` | vacuous as stated | none |
| 1.1(b) Check | `m = 5`, `t = 1`, `G = ℤ/ℓ^6` | `ker β = ℓ^4 A = A ∩ ℓ^5 G`; `len ker M = 1`; `6 = 5 + 1`; with `β = id`: `5 ≠ 6` | holds; negative control holds | none |
| 1.1(e) Check | `X = ℤ`, `n = m + 1 < 2m` | `ι(1) = ℓ^(n−m) = ℓ ∉ ℓ^m ℤ/ℓ^n` | `2m ≤ n` is needed | none |
| 1.1(d) Check | `X = ℤ`, `a = b = 2` | degree 0: `up = id`, `down = 2·`; image `ℤ`, kernel `0` | not degreewise exact, as the Check says | none |
| 1.1(g) shear | general | second components `n x₂ − g y₁ + d y₂` both sides; first `g − nΦ = g′`; `+Φy₁` needs twist `1 − n` | holds | none |
| Conventions, fibre witness | `X = ℤ` in degree 0 | `X ⫽ n = (ℤ →n ℤ)`, `H¹ = ℤ/n`; `δ(1) = (0, −1) = −1` | holds | none |
| 1.2 Check, twisted unit frame | `ar = 0`, `geo = ℤ`, `Φ = id` | `H¹(R_k)` has length `min(m, k)`, `H²` the same, `H³ = 0`; net at `k = m²` is `m` | holds | none |
| 1.3 Checks | `ℓ = 2`, `Q = T = ℤ/3`; deep basis `B = ℓℤ` | `0 = 0 − 0 + 0`; `δ = 1 ≤ 1`, `v_ℓ(ℓ) = 0 + 1`; torsion `D = 2` for both bases | holds | none |
| 2.4 Checks | `P = 4(X − 1)`, `Q = 4X² − 2X`, `p = 2` | best bounds `1` and `0`; `P(1) = 0` precision `1`; `Q(y/2) = y(y − 1)` even | holds | none |
| 2.4(c) Check | `R = (1 − p⁵X, 1)`, `d = 2` | `gh_j = −p^(5j)`, `5j ≥ 6 − j` for `j ≥ 1`; `−p⁵` has precision `5 ≥ 2` | holds | none |
| 2.4(e) Check | `A = (p²)`, `w = r = 2` | costs `n ≥ 2` with `B = p^(n−2)`; no cost `1` | holds | none |
| 2.5 Check, monomial | `p = 2`, `V = T`, `M = 2` | entries at `(1, 0)`, `(−1, −1)`; `det(1 − XW) = 1 − X`; bounds `−1`, `−2 ≥ −60` | holds | none |
| 2.5(c) route | `b = c + 1` | `π(b′) − 3 ≥ δ(b′)`: `0 ≥ −1` for `|b′| < 4b`; `4 − 3 ≥ 0` otherwise | holds | none |
| 2.8 Check, inequalities | `β = ⌊m²/64⌋`, `m = 8` | `5β < 21β ≤ ⌊m²/3⌋`; `6β + 1 ≤ 32β ≤ ⌊m²/2⌋`; `21 > 5`, `32 ≥ 7` | holds | none |
| 3.10 Check, constant curve | `y² = x³ − x` over `𝔽_3` | `#E(𝔽_3) = 4`, `vol = 16/3`; predicted value `1/p`; `L(1) = ((p + 1 − a)/p)/(p + 1 − a) = 1/p`; ghost normalisation `α^(−n) + β^(−n)` agrees with FunctionFieldLeadingTerms §1.26 Checks | holds | none |

## Dependency check

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 0cb9f20); CrystalsAndSyntomicWindows (#9840 at d3b83dd); AbelianDualityOnTori (#9832 at 63da615); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 61c392d); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 435acd9); FunctionFieldLeadingTermsPartII (#9869 at 26b8165); FunctionFieldLeadingTermsPartIV (#9893 at 0c284aa); CrystalsAndSyntomicWindowsPartIII (#9802 at 4dbecf5)
    sections: 0 finding(s) against 9839cf057eb4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` gives two leads. Both are accounted for:
- `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` is on this branch, not on main.
- `AbelianDualityAndLiftingPartII §§1.2` is in the Conventions' list of the family's suppliers. That
  roadmap is still a board package.

## Unresolved

- **C02 of the accepted review (AbelianDualityAndLiftingPartII section signs).** Its condition is not met:
  AbelianDualityAndLiftingPartII has no roadmap pull request (`roadmaps list` and
  `scratch/open-pull-requests.md` do not name it), though it is earlier in the merge order.
  - I tried the signed form `AbelianDualityAndLiftingPartII §§1.2 and 3.5` on the line of needs of 3.10 in
    a scratch copy. The section check refused it: `UNRESOLVED: … AbelianDualityAndLiftingPartII §3.5: no
    roadmap has that name`.
  - So the unsigned citations stay (3.10 and 3.12 needs lines, the Layer 3 Dependencies), and so does the
    Conventions sentence that explains them.
  - When that roadmap has a pull request: use `AbelianDualityAndLiftingPartII §§1.2 and 3.5` in 3.10 and
    `§§1.2 and 3.9` in 3.12, with the same signed forms in Dependencies, and delete the second sentence of
    the Conventions bullet "Citations on the lines of needs".
  - The cited sections exist at the board head: §1.2 "Universal vector extensions in cocycle form", §3.5
    "… models" and §3.9 "Models over henselian pairs `(R, pR)`".
- **For the human reviewers (carried from the accepted review).** `Readout` in `Suggested.lean` keeps the
  name, binder order and predicate of OAI26lib's `LeadingCoefficient/ReadScore.lean` `Readout`
  (Apache-2.0). The attribution required for this adapted declaration is a human decision.
- **KT03** stays uncertified (paywalled). It is cited only at the locator OAI26TCD gives.
- **Suspicious text.** None was found in the files read.

## Filed text

| Filed section (board issue #45412) | In the roadmap | Row |
| --- | --- | --- |
| Scope, statuses, notation | Summary, How to read the build, Conventions (*Statuses*, *Numbering*, *The family's suppliers*) | reworded; the Summary is tightened in this port with no claim added |
| Conventions | Conventions | reworded; the earlier slips in "finite iff of finite length" stay corrected as the package has them |
| Classes | 3.10 (the twelve), Conventions | reworded; the class on `Ш` follows its text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 |
| §1 Probes and Bocksteins | 1.1(a)–(g) | reworded |
| §2 Scores | 1.2(a)–(c) | reworded |
| §3 Layers and bases | 1.3(a)–(d) | reworded |
| §4 Precision and Gauss bounds | 2.4 | corrected: REV-DESIGN-FunctionFieldLeadingTermsPartIII~3/F01. Filed: "a lower bound n for the valuations of P on the disc v(x) ≥ −1". Carried: every value on that disc has precision `n`, that is, every nonzero value has valuation at least `n`. The definition and the theorems are as filed. |
| Layer 2 opening ("all bounds are lower bounds for valuations") | Layer 2 opening; Conventions, *Valuations and precision* | corrected: REV-DESIGN-FunctionFieldLeadingTermsPartIII~3/F01 (same pattern) |
| §5 Windows and Fredholm polynomials | 2.5 | reworded; the parentheticals on §§RD.6.5 and RD.6.6 are moved to its Counterparts paragraph |
| §6(a)–(d) | 2.6 | reworded; 2.6(a) is as filed (`c < M`) and is a Lean headline. Its route now cites PadicDifferentialEquationsAndRigidCohomology §RD.6.100 by id on the line of needs (C01). |
| §6, the addition (filed home §RD.6.6) | PadicDifferentialEquationsAndRigidCohomology §RD.6.100, at the end of Layer RD.6, applied on this branch | reworded; placed at the end of the layer under the next free id, citing §RD.6.6. Clause (a) is under `c < (q − 1)M`, of which the filed `M > c` is the stated special case. |
| §7 Squares and window scores | 2.7 | reworded |
| §8 Horizon and determinant theorem | 2.8 | reworded; same quantifier order (all large `H`, then all large `m`) |
| §9 Single levels and readout | 3.9 | reworded; 3.9(b) and 3.9(e) are in the Lean |
| §10 Input over the torus | 3.10 | corrected: REV-PKG-FunctionFieldLeadingTermsPartIII/F01, F02 (repaired in FIX-PKG~2). Families and L-fractions cite FunctionFieldLeadingTerms §§1.27 and 1.26. The statement, the twelve classes and the status T2 are as filed. |
| §10, its citations TransferToTheTorus §1(a), (c) (families, L-fractions) | 3.10 opening and 3.10(a); Conventions | cited: FunctionFieldLeadingTerms §§1.27(a), 1.26(a). The board placed that text there, so the citation follows it. |
| §10, its citations TransferToTheTorus §1(d), (e) (`KT(f)`, the torus class) | 3.10(b), (c); contracts | cited: FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a). The board placed that text there (REV-PKG-FunctionFieldLeadingTermsPartIII~5/F01). 3.10(b), (c) recall them for the window of the line, unchanged. |
| §10, "TransferToTheTorus §1(f)" (the transfer) | 3.10's closing paragraph, Scope, Downstream consumers | cited: FunctionFieldLeadingTermsPartIV §4.17(b) for the transfer class; its proof stays with TransferToTheTorus, in prose only |
| §11 The manuscript | Provenance | moved, reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded. The end goal is finite `Ш` and the formula over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields. The chain through FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartIV and TransferToTheTorus is kept. |
| Known sources | References, `sources.toml` | same keys (OAI26lib, OAI26TCD, KT03; Dwo62 added for 2.5's Counterparts) |

## Beyond the filed text

- 3.12: the input over the torus without the class of the sign, and from the theorems of the suppliers.
- §RD.6.100 in `n` variables under `c < (q − 1)·M`, with two Checks beyond the filed one: the sharpness at
  `c = (q − 1)M`, and a two-variable case.
- 3.10(a)–(c) as numbered clauses recalling FunctionFieldLeadingTerms §1.26 and FunctionFieldLeadingTermsPartIV
  §§4.16, 4.17.
- The Lean file: `windowMatrix`, `dwork_trace_formula_window`, `Readout`, `readouts_at_every_prime`.
- Dwo62, §2 (pp. 19–20), as the counterpart in 2.5.
- The discriminating Checks of the package: zero values and precision, the converse failure of Gauss bounds,
  Kummer levels not degreewise exact, the column relation.
- In this port: the precisions in the Summary listed under "Other edits", and the clause of the Scope saying
  how 2.6(a) differs from §RD.6.100.

## Doubts about the filed text

- **The named development.** OAI26lib was not opened in this port. The accepted review and the package read
  it as text at commit 25d68c0 and found that the declarations bear out the statuses. The status "proved in
  the collection's Lean development" stays as filed.
- **The addition's home.** The filed text names §RD.6.6, the section that defines Dwork operators. A new
  unit cannot go there without renumbering, so it stands at the end of Layer RD.6 as §RD.6.100 and cites
  §RD.6.6. The statement is unchanged.


Pull request: #9939 (roadmap/function-field-leading-terms-part-iii at a19e192)
