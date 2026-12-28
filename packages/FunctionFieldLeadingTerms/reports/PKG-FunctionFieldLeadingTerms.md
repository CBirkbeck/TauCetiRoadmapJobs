# PKG-FunctionFieldLeadingTerms

Package of the accepted design of FunctionFieldLeadingTerms (part I of four). Deliverables written:
`packages/FunctionFieldLeadingTerms/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`,
`core = true`), `sources.toml` (updated), `additions.json` (`{"additions": []}`: the accepted plan has
no `gaps` entry and the package adds no unit to a supplier). `design/plan.json` is unchanged.

## Summary of what changed against the accepted design

1. **TransferToTheTorus is not a supplier; its vocabulary moves down.** The design cited
   TransferToTheTorus §§1.1–1.3 (families over windows; fractions, series, ghost components, values and
   leads; trace sums and the predicate `IsL`) on eight *Needs:* lines. TransferToTheTorus has a triage
   (`packages/TransferToTheTorus/target.md`) and no design, it has no line in the merge order
   (`merge-order/ORDER.txt`, checked also on the board's `origin/main`), it is not on the content
   repository's main and no open roadmap pull request carries it. By the brief this roadmap may consume
   only Mathlib, Tau Ceti, roadmaps on main and roadmaps earlier in the merge order, so the citation is
   refused (the section check reported it as `UNRESOLVED … no roadmap has that name` on the design's
   README, 8 lines). The notions are stated here:
   - fractions with product, inverse, unit, maps, cross-equality, the fraction of a polynomial, series,
     logarithmic derivative, ghost components and values over a field: 1.1(a), now a definitions clause
     (the filed text already said that series, logarithmic derivative and ghost components are defined
     here);
   - leads, with their existence and uniqueness proved: 1.3(a) (the filed §3(a) route already proves
     both);
   - trace sums and L-fractions of a commutative group over a scheme, with the cross-equality of two
     L-fractions and the finiteness of the sum: new section **1.26**;
   - families over windows, their abelian schemes and generic triples: new section **1.27**.
   Both new sections stand before 1.5 in the text (1.5 states the two classes in their vocabulary); the
   numbering of every design id is unchanged and the new ids follow the last minor id used (25). The
   README names TransferToTheTorus only as the roadmap through which Part IV reaches every base (the
   filed end goal) and under *Downstream consumers*; no *Needs:* line, supplier contract or
   "supplied by" sentence names it. Ownership: this roadmap is earlier in the merge order than any place
   TransferToTheTorus can take, and TransferToTheTorus's triage plans to state its leading-term statement
   with these objects, so it will cite them here (no cycle: TransferToTheTorus needs nothing else of this
   roadmap, and this roadmap needs nothing of it).
2. **Board-only suppliers on the *Needs:* lines.** NeronModelsAndHeights, NeronModelsAndHeightsPartII,
   CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting and
   AbelianDualityOnTori are accepted designs on the board with merge-order lines 552–561 (this roadmap is
   562), not yet on the content repository. Their sections are written on the *Needs:* lines in
   parentheses after the roadmap's name (`NeronModelsAndHeightsPartII (its section §1.1, clause (a))`), the
   form the section check passes; the Dependencies paragraphs and supplier contracts keep the usual
   signed form. A Conventions bullet ("Citations") says so. DivisorClassesOnSurfacesOverFiniteFieldsPartIII
   resolves at the head of its open pull request and keeps the signed form.
3. **The review's non-blocking notes**, all applied:
   - C01: the comparison of the compact complex of a pulling pocket with `H^j_c(𝕋_k̄, ·)` over `k_p`,
     natural for maps over `Spec φ`, is now clause **2.25(d)** (stated for end fields `L_p^g` and
     `k_p((X))`, with the compact-model corollary), with AbelianDualityOnTori §§1.3, 1.13,
     CrystalsAndSyntomicWindowsPartVI §1.1(e) and DefectOfValuedFields §4.1 on its *Needs:* line. It is
     written without the words "compact model" of 2.7(c) so that 2.25 does not need 2.7 (2.7 needs 2.25:
     a cycle otherwise). The routes of 2.7(e) (present) and 2.7(f)(iii)–(v) and the remark 4.15(b)(ii)
     cite 2.25(d); the route of 2.7 says in one sentence that AbelianDualityOnTori §1.13 states the
     comparison over `𝔽_p` and for maps over a fixed base only.
   - C02: the routes of 4.23(b), (c) cite DeligneWeightsAndPurity §1.10 for the determinant formula and
     the descent to `ℚ`, keeping the verification that `V_ℓA` is a constructible finite-model coefficient
     sheaf; §1.10 is on 4.23's *Needs:* line and in Layer 4's Dependencies. InverseGaloisAndArithmeticFundamentalGroups
     §IG.0.T3, 1.4 and Tau Ceti `PowerSeries.eq_of_X_mul_derivative_eq_mul` leave 4.23's *Needs:* line
     (the route no longer uses them; §IG.0.T3 is named as the route of DWP §1.10, in prose).
   - N01: 2.25's operators are "induced by pull-back along `Spec φ`", with no pointer to 2.7(c).
   - N02: the routes of 3.22, 4.23 and 5.24 end with their source parenthesis (OAI26lib
     IntegralCellularCohomology/Twist.lean; OAI26TCD Lemma 13.12 (p. 70); OAI26lib
     LeadingCoefficient/TwistTheory.lean).
4. **Corrections.**
   - 4.12(e) is widened to every abelian scheme over `𝕋_p` in the sense of AbelianSchemesAndArithmeticModuli
     §A0.1, projective or not, citing AbelianDualityOnTori §1.3, clause (e) (which states tameness for every
     such abelian scheme); the design's form, for the projective ones, follows from it.
   - The Conventions' sentence on abelian schemes over `𝕋_p` said they "are those of
     AbelianDualityAndLifting"; AbelianDualityAndLifting calls an abelian scheme Tau Ceti's carrier and the
     good projective groups its *projective* abelian schemes. The sentence now says "a projective abelian
     scheme over `𝕋_p`, that is a good projective commutative group, the formal library's abelian variety".
   - Downstream consumers: the design said that TransferToTheTorus names the bounds and bridge classes
     of 2.7; neither its filed text nor its triage mentions them. The line now names AbelianDualityOnTori
     only (its design does, in its consumers and provenance).
   - The *Needs:* lines of 5.16, 5.17 and 5.18 name the clauses of CrystalsAndSyntomicWindowsPartVI §1.1
     each uses ((a); (a), (c); (c)–(i)), as the Dependencies paragraph already did.
   - The Acceptance-test bullet of the Conventions is rewritten for the acceptance-test rule of this
     stage (headline theorems only, see below).

## Headline theorems

| headline | README | Lean |
|---|---|---|
| Rationality and independence of `ℓ` of the incomplete L-function of an abelian scheme over every separated scheme of finite type over a finite field, with its cohomological form | 4.23 | not statable at the pins: needs the geometric Frobenius on the Tate modules of the points of the fibres at closed points, the Euler product over closed points, and compactly supported `ℓ`-adic cohomology with Frobenius (the pins have `TauCeti.AlgebraicGeometry.AbelianScheme` and the Tate module of an abelian group `TauCeti.TateModule`, not these) |
| The length of a twisted square (length identity for two-term complexes over `ℤ_ℓ`) | 3.22 | stated: `TauCetiRoadmap.FunctionFieldLeadingTerms.ellLength_twoTerm` |
| The étale twisted length test on a smooth affine curve, with its value `v_ℓ(a) + r·m` | 5.24 | not statable: its value is read on the L-fraction of 4.23 (not statable), and compactly supported étale cohomology of `U ⊗ 𝔽̄_q` with Frobenius is absent (the pins have étale sheaf cohomology, its pull-back `CategoryTheory.Sheaf.H.pullback` and extension by zero, not compactly supported cohomology with Frobenius). Its last equality, the `ℓ`-adic reading of a lead (1.3(b)), is stated: `TauCetiRoadmap.FunctionFieldLeadingTerms.Fraction.IsLead.valuation_eval_probe` |
| The formal library's route: class of cells ⇒ class of the twisted length test, and with the tame class and the Frobenius-polynomial hypothesis an L-fraction of every abelian scheme over `𝕋_p` | 4.15(a), 5.20(b) | not statable: functors with an operator on étale sheaves, fibre and compact models, pockets, Selmer frames and Frobenius polynomials of fibres are absent at the pins |

Definitions in `Suggested.lean`, each needed by a stated headline: `Fraction` (with fields `num`, `den`,
`num_coeff_zero`, `den_coeff_zero`), `Fraction.eval`, `Fraction.IsLead`, `ellLength`. All four and both
theorems are named in the README (Conventions, 1.1(a), 1.3(a), 1.3(b), 3.22). The design's acceptance-test
list (1.1(b),(d), 1.2, 1.4(b), 3.9(a), 3.10, 3.11) consisted of API lemmas and steps of the headlines; at
this stage they stay README targets.

## Elaboration

`lake env lean packages/FunctionFieldLeadingTerms/Suggested.lean`, run from the content checkout at its
pins (Mathlib 9a422c5, Tau Ceti f98bd9c): exactly **2** warnings, both `declaration uses 'sorry'` (lines
81 and 100, the two theorems); no other message. The imports (`Mathlib.LinearAlgebra.Matrix.Determinant.Basic`,
`Mathlib.NumberTheory.Padics.RingHoms`) are those `#min_imports` printed on a scratch copy; first line
`module`, `@[expose] public section`, no `set_option`, no sorry'd data.

`#check @name` comparison (scratch copy with all six declarations): `Fraction.IsLead.valuation_eval_probe`
has binders `{ℓ} [Fact ℓ.Prime] {L : Fraction ℚ_[ℓ]} {r} {a}` and the hypothesis `L.IsLead r a`, conclusion
"eventually in `m`, `L.eval (1 + ℓ^m) ≠ 0 ∧ valuation (L.eval (1 + ℓ^m)) = valuation a + r·m`", which is
1.3(b) over `ℚ_ℓ`; `ellLength_twoTerm` has `{ℓ} [Fact ℓ.Prime] {ι κ} [Fintype ι] [DecidableEq ι]
[Fintype κ] [DecidableEq κ] (F₁) (F₂)` then `∃ m₀, ∀ d, d * F₁ = F₂ * d → ∀ m, m₀ ≤ m → ∀ k, (k ∘ mkQ =
mkQ ∘ F₂ mod ℓ^(m²)) → …`, which is 3.22 in coordinates with `m₀` chosen before `d` (depending only on
`F₁`, `F₂`, as the README says); `Fraction.eval` and `Fraction.IsLead` carry `[Field K]`; no declaration
uses a section `variable`. Nothing changed after the comparison (the README's 3.22 gained the sentence
"for every `d` as above" and the coordinate paragraph so that the two agree).

Gate scans run locally with the worker's own functions (`readme_identifiers_missing`, `scan_latex`,
`scan_tex_residue`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`,
`scan_long_fences`, `scan_process_residue`, `scan_lean_residue`, `scan_lean_statement_hygiene`,
`scan_sorry_data`, `scan_set_option`, `scan_sorry_examples`, `scan_no_imports`, `scan_lean_imports`): all
empty. `tauceti-roadmap signs … --own FunctionFieldLeadingTerms`: `signs: 0 problem(s)`.
`sources check`: `sources.toml: 0 problem(s)`.

## Dependency check

    depcheck: 178 roadmaps, 1073 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line (the last run, after the last README edit; an earlier run on a draft read 169 roadmaps and 1045 edges, also with 0 problems).

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 4e2faf4c7a62 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Negative control on a scratch copy with `*Needs:* §§3.10 and 4.97; EtaleCohomologyFoundations §F.97.` in
3.11: two `UNRESOLVED` lines (`EtaleCohomologyFoundations §F.97: not in the README`,
`FunctionFieldLeadingTerms §4.97: mentioned in the README, never defined`), so the check reads the lines.
The stated edges (gen_goals `Closure.stated_edges` on a copy of the content tree with this README added)
are exactly the own and supplier sections the *Needs:* lines name: 68 own edges, among them
1.5 → 1.26, 1.27; 4.15 → 1.26, 1.27, 2.25; 4.23 → 1.26, 1.27; 2.7 → 2.25 and 2.25 → 2.6 only; no own edge
comes from the parenthetical supplier ids (none of 2.6 → 1.2, 4.12 → 1.1, 4.12 → 1.3 and the like).

## Supplier citations of the board-only suppliers

Read in the accepted designs on the board's main (`packages/<Name>/design/README.md`) and, for
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, at the head of its open pull request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.26 | NeronModelsAndHeightsPartII §1.1 (a) | yes | yes | fitted polynomials, `P_G`, `tr_G = −nextCoeff`, `0` in degree 0 |
| 1.26 | AbelianDualityAndLifting §1.1 and Conventions | yes | yes | commutative groups over a base, Cartesian arrows |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (c) | yes | yes | finitely many `R`-points over a finite ring for finite local `R` |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (c) | yes | yes | windows: open immersions through which `η` factors |
| 1.27 | AbelianDualityAndLifting §1.1 (a3), (b) | yes | yes | dual pairs of abelian schemes with fibres in duality; projective ones are the library's |
| 1.27 | NeronModelsAndHeights §1.1 (b), §2.2 (a) | yes | yes | the window of `Line_p`; Néron models of a commutative group over `Spec K` |
| 1.5 | NeronModelsAndHeights §1.1; NeronModelsAndHeightsPartII §1.1; AbelianDualityAndLifting §1.1 | yes | yes | as in the design |
| 2.6 | AbelianDualityOnTori §1.2 (a) | yes | yes | lisse = finite locally constant |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 (e); CrystalsAndSyntomicWindows §1.1 (a); AbelianDualityOnTori §§1.1, 1.3, 1.13 | yes | yes | §1.13 only for the bridge-class route |
| 2.8 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | `k`, `a`, `φ = a⁻¹` |
| 2.25 | NeronModelsAndHeights §1.1 (b); CrystalsAndSyntomicWindows §1.1 (a); CrystalsAndSyntomicWindowsPartVI §1.1 (e); AbelianDualityOnTori §§1.3 (a), 1.13 | yes | yes | §1.13 is over `𝔽_p` for maps over a fixed base; (d) states the `k_p` form with its route |
| 3.9 | AbelianDualityOnTori §1.2 (a) | yes | yes | |
| 4.12 | AbelianDualityOnTori §§1.1, 1.3 (incl. (e)), 2.7 (b); CrystalsAndSyntomicWindowsPartVI §1.1 (f) | yes | yes | §1.3 (e): every abelian scheme over `U_p` tame for `n` prime to `p` |
| 4.13 | NeronModelsAndHeightsPartII §§1.1, 1.6; AbelianDualityAndLifting §2.3 (étale multiplication); AbelianDualityOnTori §§1.3, 2.7 | yes | yes | the étale-multiplication clause is a bullet of §2.3 |
| 4.14, 4.15, 4.23, 5.20 | NeronModelsAndHeightsPartII §§1.1, 1.6 | yes | yes | §1.6: the theorem for every good group |
| 5.16–5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 (a)–(i); AbelianDualityOnTori §§1.3, 2.7 (b) | yes | yes | also at the CrystalsAndSyntomicWindowsPartVI package head, same ids |

## Notions moved down from later roadmaps

From TransferToTheTorus (no design, no merge-order line): fractions and their operations (1.1(a)),
leads with existence and uniqueness (1.3(a)), trace sums and L-fractions (1.26), families over windows
(1.27). Details in point 1 of the summary above. Nothing else moved.

## Duplication sweep

By object, on main, at the open heads (`roadmaps grep`, one phrase per call: "trace sum",
"L-fraction", "family over a window", "families over windows", "pockets that pull", "compact models",
"leading coefficient in powers of") and in the pinned libraries:

- "trace sum": unrelated objects only (traces of operators, CM trace fields); "L-fraction",
  "family over a window", "families over windows", "pockets that pull", "leading coefficient in powers of":
  no match; "compact models": unrelated (locally compact models, Néron models).
- Pins: Mathlib has no fraction structure of this kind; Tau Ceti's `PowerSeries.xLogDeriv` family and
  `PowerSeries.eq_of_X_mul_derivative_eq_mul`, `Matrix.mk_trace_pow_succ_mul_charpolyRev` and
  `RingHom.fromSpecEquivOfRangeEq`/`AlgEquiv.fromSpecFixedFieldEquiv` stay cited as the design had them;
  compactly supported étale cohomology is not at the pins (Tau Ceti has extension by zero and
  `CategoryTheory.Sheaf.H.pullback`).
- The cohomological Euler product is DeligneWeightsAndPurity §1.10, now cited by the route of 4.23 (C02);
  the statements of 4.23 stay (its own content is the application to `V_ℓA`, the rational `ℓ`-independent
  ghost components and (d)).

**Removals: none.** No definition or theorem of the design is stated elsewhere in a form that replaces it.

Ownership against open pull requests was checked through the search of their heads above and the
overlap file (no open pull request changes this roadmap, drops an id it cites or is a second copy).

## Adversarial pass

Rows cover every statement written or changed in this package; the rows of the design's reports cover the
unchanged statements, whose text is the design's.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) inverse | `L = (1 − X, 1)` | `L·L⁻¹ = (1 − X, 1 − X)`, cross-equal to `(1, 1)`: `(1 − X)·1 = 1·(1 − X)`; not equal to `(1, 1)` | holds | Check added |
| 1.1(a) value | `L = (1, 1 − X)` over `ℚ` at `1`, `2` | `1/0` read as `0`; `1/(1 − 2) = −1` | holds; Lean `Fraction.eval` divides in a field, `x/0 = 0` | Check added |
| 1.3(a) existence/uniqueness | `L = (1, 1 − X)`; `((1 − X)², 1 − 2X)` | `m = 0, n = 1, P = Q = 1`: lead `(−1, 1)`; `m = 2, n = 0, P = 1, Q = 1 − 2X`, `Q(1) = −1`: lead `(2, −1)` | holds | now proved here (was recalled) |
| 1.3(a) convention | `(1, 1 − X)` read in powers of `X − 1` | `den = (X − 1)·(−1)`, `a = −1` against `+1` | the `1 − X` convention is pinned | Check added |
| 1.3(b) (Lean) | `L = (1 − 3X, 1)`, `ℓ = 2` | lead `(0, −2)`; `L(1 + 2^m) = −2 − 3·2^m`: `m = 1`: `−8`, `v = 3`; `m = 2`: `−14`, `v = 1`; `m = 3`: `−26`, `v = 1 = v(−2) + 0` | eventually true, not for all `m` | none |
| 1.3(b) (Lean) | `L = ((1 − X)², 1 − 2X)`, any `ℓ` | `L(1 + ℓ^m) = ℓ^(2m)/(−1 − 2ℓ^m)`, `v = 2m = v(−1) + 2·m` | holds | none |
| 1.26 trace sum | `U = Spec 𝔽_p`, `E` with roots `α, β` | one morphism over each `𝔽_(p^n)`; sum `α^(−n) + β^(−n) = (α^n + β^n)/p^n`; `(1, 1 − (a/p)X + X²/p)` has `gh_n = α^(−n) + β^(−n)` | holds; arithmetic Frobenius gives `gh₁ = a ≠ a/p` | Check |
| 1.26 morphisms vs closed points | `U = Spec 𝔽_(p²)` | morphisms from `Spec 𝔽_p`: `0`; from `Spec 𝔽_(p²)`: `2` (identity, Frobenius) | holds | Check |
| 1.26 zero group | `A = U` | fitted polynomial `1` (no root; any root `α` with `0 < |α| < 1` would make `Π(1 − α^n) = 1` fail for some `n`), trace `0`; `L = 1`, lead `(0, 1)` | holds | Check |
| 1.26(b) cross-equality | two L-fractions | equal `gh_n`, `n > 0`; 1.1(c) over `ℚ` | holds | none |
| 1.27 zero family | `A = D = U`, `P = 0`, Néron model the curve itself | fibres zero, dual to themselves; mapping property: unique map to `X` | holds | Check |
| 1.27 constant family | `E × 𝕋_p`, Néron model `E × ℙ¹` | `A_f = E × 𝕋_p`, projective | holds | Check |
| 1.27(b) generic arrows | `A ≅ N ×_X U` | a map `A_η → A` over `η_w` is determined by its composites to `N` and to `U` | existence and uniqueness hold (the library chooses) | none |
| 2.25(d) | constant pocket `ℤ/ℓ^k` over `L_p^g` | `H⁰(C) = ker(diag) = 0`; `H¹(C)` extension of `ker(H¹(𝔾_m,k̄) → ⊕H¹(L_v)) = 0` (Kummer class of `T` ↦ uniformiser, order `ℓ^k`) by `coker(diag) = ℤ/ℓ^k`; `H¹_c(𝔾_m ⊗ k_p, ℤ/ℓ^k) = ℤ/ℓ^k` | holds, Frobenius trivial on both | Check added |
| 2.25(d) torsion hypothesis | pocket of `𝔾_m` (not torsion) | excluded by the hypothesis; for `𝔾_m` the fibre is the definition (AbelianDualityOnTori §1.1) | hypothesis needed | none |
| 2.25 / 2.7 cycle | needs of 2.25 and 2.7 | 2.25 → 2.6 only; 2.7 → 2.6, 2.25 | no cycle (stated-edge dump) | (d) avoids "compact model" |
| 3.22 (Lean) | `ι = {∗}`, `κ = ∅`, `F₁ = (1)` | `det(1 − zF₁) = −ℓ^m`, `v = m`; `det` over `∅` `= 1`; `ker(−ℓ^m)` on `ℤ/ℓ^(m²)` has order `ℓ^m`; cokernel of the zero module trivial: `m − 0 = m − 0` | holds | none |
| 3.22 (Lean) | `ι = ∅`, `κ = {∗}`, `F₂ = (1)`, `d` empty | `H¹ = 0`; `H² = ℤ/ℓ^(m²)`, `k = id`, `ker(1 − z) = ker(−ℓ^m)` of length `m`: `0 − m`; right side `0 − m` | holds (sign of the `H²` term) | none |
| 3.22 (Lean) | `ι = κ = {∗}`, `d = (ℓ)`, `F₁ = F₂ = (1)` | `H¹ = ℓ^(n−1)ℤ/ℓ^n`, killed by `ℓ^m`: length `1`; `H² = ℤ/ℓ`, `ker(−ℓ^m) = ℤ/ℓ`: length `1`; `1 − 1 = m − m` | holds | none |
| 3.22 (Lean) | `d = id`, `F₁ = F₂` | both cohomology groups `0`; `v − v = 0` | holds | none |
| 3.22 `m₀` before `d` | the route | `C` from 1.3(c) for the two polynomials `det(1 − XF_i)` only | `m₀` independent of `d` | README "for every `d`" |
| 4.12(e) | non-projective abelian scheme over `𝕋_p` | AbelianDualityOnTori §1.3 (e): tame for every `n` prime to `p`, so ready at `ℓ ≠ p` | holds | widened |
| 4.12(e) `ℓ = p` | `A = E × 𝕋_p`, `ℓ = p` | `[p]` not étale on an ordinary or supersingular `E` (inseparable); not tame for `p` | `ℓ ≠ p` needed | none |
| 4.23(b),(c) via DWP §1.10 | `X = Spec 𝔽_q`, `E` | `V_ℓE` lisse with lattice `T_ℓE`; Euler factor `(1 − (a/q)T + T²/q)⁻¹`; `H⁰_c = V_ℓE`, sign `(−1)^(0+1)`: same | holds | route cites DWP §1.10 |
| 4.23(d) | family over the window of the line | `A_f` projective abelian scheme over `𝕋_p` (1.27(b)), hence of AbelianSchemesAndArithmeticModuli §A0.1 | holds | citations re-pointed to 1.26, 1.27 |
| 4.14 trace sum | constant `E`, `r = 1` | both sides `(p − 1)·a/p` | holds | citation 1.26 |
| 5.20(a) | zero abelian scheme | `L ~ 1`, value `0`; frames pass with value `0` | holds | citation 1.26 |
| 5.24 source line | — | parenthesis only | — | N02 |

## Elaboration of the formal-library locators added

The two locators new in this package were opened at commit 25d68c0 through the sources service:
`DualAbelianFamily.lean` (structure `Family` with fields `A, D, P, dual, Aη, Dη, N, M, aU, dU`;
`aη`, `dη` by a choice of factorisation, `Pη`, `isDual`; OAI26lib DualAbelianFamily.lean line 22–49 of
the extraction) and `LFunctions/L.lean` (`traceSum` as a `finsum` over the points with values in a field,
`IsL` with `GaloisField p n`, lines 28–32), with `LFunctions/Defs.lean` (`PolyFrac`, `eval` reading `0` at a
pole, `IsLead` in powers of `1 − X`, lines 24–84). The manifest's OAI26lib locator and `cited_for` now name
them (1.26, 1.27).

## What the README could not support

Nothing of the design is left unsupported. The classes 2.7(e)–(g), 5.20(a) and the Frobenius-polynomial
hypothesis remain classes with the design's statuses; the bridge class's clause 5 has no cited theorem
(the design's Doubt 2, carried).

## Sources

No new work is cited. The README's references are the two texts it was written from (OAI26lib, the
formal library; OAI26TCD, the manuscript). Statements I take to be new with them (not in the classical
literature in this form): the class of cells and its fibre/compact models (2.7), the inversion cost and
the length of a square (3.10, 3.11, 3.22), the twisted length test with its class (5.16–5.20, 5.24), the
families over windows as packaged here (1.27). The classical facts the routes use (Newton's identities,
Smith normal form, Grothendieck–Lefschetz, the cohomological Euler product, smooth purity, Krasner's
lemma) are cited at their homes in other roadmaps (RepresentationTheory/SchurWeyl §7.8, Mathlib,
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2, DeligneWeightsAndPurity §1.10,
EtaleCohomologyFoundations §F.6, DefectOfValuedFields §4.1), which carry the classical citations; nothing
was fetched for this rule. `needs-references.toml` was not written.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary, Conventions, Scope and ownership | reworded |
| Statuses (T1, "proved in the collection's Lean development") | Conventions, *Statuses* | same |
| Owned elsewhere | Scope and ownership; supplier contracts | reworded; citations followed to the ids the board gives (NH I §1 → NeronModelsAndHeights §1.1, NH II §1 → NeronModelsAndHeightsPartII §1.1, CSW §1(a) → CrystalsAndSyntomicWindows §1.1(a), CSW VI §1 → CrystalsAndSyntomicWindowsPartVI §1.1, DAS I §§1–3, 7 → AbelianDualityOnTori §§1.1–1.3, 1.13, 2.7, ADL §1 → AbelianDualityAndLifting §1.1 and §2.3, DIV-III §2 → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2); TransferToTheTorus §1(a)–(c): moved — refused by the section check (no roadmap of that name; not in the merge order) and stated here as 1.1(a), 1.3(a), 1.26, 1.27 |
| Notation | Conventions | reworded (`len_ℓ` for every group, F06 of the design's repair) |
| §1 | 1.1 | (a) moved: the recalled fraction operations (TransferToTheTorus §1(b)) are stated here as definitions with the filed "defined here" series, logarithmic derivative and ghost components; (b), (c) same; (d) added |
| §2 | 1.2 | reworded (`Det(A)`) |
| §3 | 1.3 | (a) moved: existence and uniqueness of leads, recalled from TransferToTheTorus §1(b), proved here by the filed route; (b), (c) same; (b) stated in Lean |
| §4 | 1.4 | same |
| §5 | 1.5 | reworded: "family in the sense of TransferToTheTorus §1(a)" → 1.27, `IsL` of TransferToTheTorus §1(c) → 1.26 (moved, as above); statuses as filed |
| §6 | 2.6 | reworded (site with a conservative set of points, F02) |
| §7 | 2.7, 2.25 | reworded; corrected: F04 (route through 2.25); the comparison "DAS I §1" is AbelianDualityOnTori §1.13 and, over `k_p` with Frobenius, 2.25(d) |
| §8 | 2.8 | same |
| §9 | 3.9 | reworded (F02) |
| §10 | 3.10 | same; (c) added |
| §11 | 3.11 | same |
| §12 | 4.12 | same; (e) added and widened to every abelian scheme (AbelianDualityOnTori §1.3(e)) |
| §13 | 4.13 | same; (b) added |
| §14 | 4.14 | same; trace sum cited to 1.26 (moved) |
| §15 | 4.15 | same; (a)'s "Hence" cites 1.27(b); (b)(ii) cites 2.25(d) and DeligneWeightsAndPurity §1.10 |
| §16 | 5.16 | same |
| §17 | 5.17 | same |
| §18 | 5.18 | same |
| §19 | 5.19 | same |
| §20 | 5.20 | same; `IsL` cited to 1.26 (moved); (c) added |
| §21 | section "Provenance: the formal library and the manuscript" | moved (printed page numbers, as in the design) |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- Sections 1.26 and 1.27 (the vocabulary moved down from TransferToTheTorus's filing, with their Checks),
  clause 2.25(d) (the comparison over `k_p`, C01), and the widened 4.12(e).
- Checks added: 1.1 (the inverse is not a group inverse; the value at a pole), 1.3 (the `1 − X`
  convention), 1.26 (four), 1.27 (two), 2.25(d) (the constant pocket).
- The Lean statements `ellLength_twoTerm` (3.22) and `Fraction.IsLead.valuation_eval_probe` (1.3(b)), with
  the definitions `Fraction`, `Fraction.eval`, `Fraction.IsLead`, `ellLength`.
- The design's additions (2.25, the general forms 1.1(d), 3.10(c), 3.22, 4.13(b), 4.14(b), 4.23, 5.20(c),
  5.24, the conservative-points reading, the chart-condition Check, DefectOfValuedFields §4.1) stay.

## Doubts about the filed text

1. "Owned elsewhere: TransferToTheTorus §1(a)–(c)": that roadmap has no design and no place in the merge
   order, so it cannot supply this roadmap; the objects are stated here (point 1 above). If the board
   later places TransferToTheTorus before this roadmap, the four definitions can return to it as a
   citation; nothing else in this roadmap depends on where they live.
2. §7, the bridge class: clause (5) and clauses (3), (4) for non-torsion `R` have no cited theorem (the
   design's Doubt 2); carried as filed, stated only.
3. §9(b) "through the bridge of DIV-III §2(e)": DivisorClassesOnSurfacesOverFiniteFieldsPartIII states no
   such bridge; the remark is stated on Mathlib's site (the design's Doubt 3).
4. §21 "MS l.n": the manuscript prints no line numbers; printed theorem and page numbers are used (a slip
   of locator form, as in the design).
5. Filed §6(b) "a site of the library (DIV-III §2(a))": carried as a site with a conservative set of
   points (the design repair's doubt).
