# FIX-RT-DimensionModulesAndDefinableSubspacesPartII~1

Both red-team passes (RT-DimensionModulesAndDefinableSubspacesPartII~1a and ~1b) accept the roadmap and raise no finding (no R or F item). They raise small corrections and format notes. I checked each against the suppliers and the pinned Mathlib, found every one true, and applied all of them. Each has a section below, so the record is complete. Their "For the human reviewers" sections (scope, licence, base roadmap still a package) are left to the maintainers and changed nothing.

## RT-DimensionModulesAndDefinableSubspacesPartII~1a/C01 (small correction) — applied

Verified: ContinuousRankLatticesAndFiltrations §12.3, at its open head, allows B ⊆ A in Sub(κ) for any κ and an ambient system of infinite mass. 10.6 assumes a strict calculus with ⊥ and ⊤ in arity one. The Summary's last paragraph: "the completion here is that of measured systems …, whose sub-quotients are subquotients here" → "for strict calculi whose arity one has a least and a greatest subspace, the completion here is that of measured systems …, and the sub-quotients there of finite-mass systems, in one coordinate, are subquotients here". The Scope paragraph was already correct.

## RT-DimensionModulesAndDefinableSubspacesPartII~1a/C02, RT-DimensionModulesAndDefinableSubspacesPartII~1b/N01 (small correction, format note) — applied

Three route steps of Layer 13 are rewritten in new words, with the mathematics unchanged:

- 13.1(d): "compare … by (b) with θ = 0: without rows, every hypothesis holds" → v, diag(v, v) and their products with 0 map onto R^∅ and kill every vector; (b) with θ = 0 gives both inequalities; (V3) gives vol = 0.
- 13.2(c): now cites the base roadmap's §8.1 identity (stacked matrix of tw + w′ = equation matrix of w ∩ t⁻¹w′). The kernels are compared with diag([k; p], [k′; p′]) and the remaining terms named.
- 13.3 (P3): the matrix is written (θ | θ′) and restricted to x′ = 0 and to x = 0.

The verb "serves", defined in 13.2, is kept.

## RT-DimensionModulesAndDefinableSubspacesPartII~1a/C03 (small correction) — applied

The Summary lists "the members form a strict calculus over S" for every ℓ as part of a headline, and it is statable at the pins: `subquotientCalculus` is already defined. I took the first option and stated it as `CalculusData.IsSubquotient.isStrict_subquotientCalculus`, with the hypotheses of 12.4 except `hcomplete`. The README now names it at 12.3 and in the Conventions' headline list, and the module docstring lists it too. It keeps `hbot` in every arity, the greatest member and `hm` because they identify the 𝒲_ℓ of 12.3: its value is (val − val ⊥_ι)/m with m > 0. Route recomputed below.

## RT-DimensionModulesAndDefinableSubspacesPartII~1a/N01 (format note) — applied

The three lines over 100 characters (the relative-preimage clause in 9.2, 10.5 and 11.1) now break after `=`. Two docstring lines of 10.5 that the edit below lengthened were rewrapped as well. No line of `Suggested.lean` exceeds 100 characters.

## RT-DimensionModulesAndDefinableSubspacesPartII~1a/N02 (format note) — applied

11.1 was a headline in the Conventions and the docstring but missing from the Summary. The Summary's *Extension* bullet gains its form for generators, with the hypotheses of 11.1: R a localisation of O; ⊥ and ⊤ among the U_a; the subspaces definable from the U_a dense; N with ⊥ in arity one; equal values above ⊥ of v(∏U) and σ(v)(∏V). Taking 𝒰 to be all the U_a is no loss: for 𝒰 ⊆ {U_a}, density of the subspaces definable from 𝒰 implies density of those definable from all the U_a. The bullet count stays four.

## RT-DimensionModulesAndDefinableSubspacesPartII~1a/N03 (format note) — applied, with the pattern

- Layer 9 Dependencies: the Checks of 9.2 also use DimensionModulesAndDefinableSubspaces 7.3 (the coordinate swap as an exact map).
- Layer 13: the Checks of 13.4 use DimensionModulesAndDefinableSubspaces 8.2.

The same search turned up one more omission: the second Check of 10.3 uses DimensionModulesAndDefinableSubspaces §1.2, Checks (integer distances), and Layer 10's Dependencies paragraph now says so. The supplier contract line "In Checks only: §§2.1, 4.6, 5.3, 6.2, 7.3 and 8.3 (Checks of 9.1, 11.1, 12.4 and 12.5)" was incomplete. It now lists every base section that a Check uses (§§1.2, 2.1, 4.1, 4.6, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3, 8.2 and 8.3), each confirmed against the Dependencies paragraphs.

## RT-DimensionModulesAndDefinableSubspacesPartII~1b/C01 (small correction) — applied

Verified: LatticeSystemsWithRealScalingAndPlaces §4.2, at its open head, defines the v-scalar condition and names its cases: the scalar condition at a prime ℓ (v = v_ℓ) and the trivial one (v = 0). The Check is right: c·o = scale_(v_P(c))(o) for c ≠ 0, so c·o ⊆ scale_1(o) exactly when P | c, and 𝔞 = Pℤ. Added "(LatticeSystemsWithRealScalingAndPlaces §4.2)" to the Check, "LatticeSystemsWithRealScalingAndPlaces 4.2" to Layer 12's Dependencies (bare form, like the rest of that paragraph), and §4.2 to the supplier contract entry. The same pattern occurred in Scope, where the trivial scalar condition is used, and "(§4.2)" was added there too.

## RT-DimensionModulesAndDefinableSubspacesPartII~1b/C02 (small correction) — applied

Verified: well-definedness needs only the completion (Ĉ, j). With t = 1 in the hypothesis on f and N strict, d(fA, fA′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′). That equals v(jA) + v(jA′) − 2·v(jA ⊓ jA′), which is d(jA, jA′) by (P6) of Ĉ. The rest is 9.2 on the range of j. `hC` is dropped from `CalculusData.IsCompletion.existsUnique_isReduction`. Its docstring now says that C need not be a submodule calculus. README 10.5(c) states the generality and its route gives this computation.

A witness that the generalisation is real: take M strict and complete, and let C be M's data with every hom set empty. Then C fails (P1), (M, id) is a completion in the sense of 10.2, and the theorem reduces to 9.2 with D = everything.

## RT-DimensionModulesAndDefinableSubspacesPartII~1b/N02 (format note) — applied

Check "Fraction fields" of 11.1: "(iii) says that the spans of the U_a and of the V_a have equal dimensions" → "(iii) says that, for every matrix v over O and every labelling a, the images v(∏_i U_(a_i)) and σ(v)(∏_i V_(a_i)) have equal dimensions".

## Checks

**Elaboration.** `lake env lean` on `packages/DimensionModulesAndDefinableSubspacesPartII/Suggested.lean`, run from the content checkout, exit 0. The output is seven `declaration uses 'sorry'` warnings, at lines 271, 321, 334, 367, 437, 457 and 520: the seven theorems, the new one included. No errors.

**Binders.** I put `#check @name` for all 26 declarations at the end of a scratch copy of the file and elaborated it once (exit 0, the same seven warnings). I compared the changed ones with the README:

- `IsCompletion.existsUnique_isReduction` no longer has the `C.IsSubmoduleCalculus` binder. Every other binder is kept: σ, `hj`, `hN`, `hNc`, `f`, `hf` and `hval`.
- `IsSubquotient.isStrict_subquotientCalculus` has `hN`, `hW`, `bot`, `hbot`, `top`, `htop`, `hm`, `𝔞`, `h𝔞`, `ℓ`, `lift` and `hlift`. Its conclusion is `(subquotientCalculus hW bot (N.value top - N.value (bot Unit)) lift).IsStrict`, as in README 12.3(a).

No other type changed; the other edits only moved line breaks.

**Dependency check.**

```
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
```

**Needs of the sections.**

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`): one lead, line 31, `DimensionModulesAndDefinableSubspaces §8.1`. The base roadmap is a board package, earlier in the merge order, and not yet on main or in an open pull request; §8.1 exists in its package text (Labelled formulas). It was there before this round.

**Departure from the sign rule.** As in the package's earlier rounds, the supplier ids on Needs lines and in Dependencies paragraphs are written in the bare form `Name x.y`. This applies to the base roadmap, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces, because none of them is on content main yet. The new Dependencies citations follow that form. The signed form makes the package's section gate report UNRESOLVED; restore the signs once those suppliers reach main.

## Supplier citations added or changed in this round

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.4 (Check) | LatticeSystemsWithRealScalingAndPlaces 4.2 | yes (open head) | yes | v-scalar condition; the case at a prime P gives P·o = scale_1(o) |
| 9.2 (Check) | DimensionModulesAndDefinableSubspaces 7.3 | yes (package, fixed head) | yes | exact maps; the swap keeps values and relative preimages |
| 10.3 (Check) | DimensionModulesAndDefinableSubspaces 1.2 | yes | yes | the lattice calculus has integer distances (Checks there) |
| 13.4 (Check) | DimensionModulesAndDefinableSubspaces 8.2 | yes | yes | values of formulas |
| 13.2(c) route | DimensionModulesAndDefinableSubspaces 8.1 | yes | yes | equations of w ∩ t⁻¹w′ = [diag(k, k′); (tp ∣ p′)], the stacked matrix of tw + w′ |

The base roadmap was read at the head of its own red-team repair (package branch). That repair adds no section and renumbers none that is cited here, and it changes none of the definitions restated here.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.3(a) Lean: 𝒲_ℓ strict | ℤ/4 above 2·(ℤ/4)^ι, S = 𝔽₂, lift 1 ↦ 3 | 𝔞 = 2ℤ, m = 1 − 1/2 = 1/2; val_ℓ A = (len/2 − #ι/2)/(1/2) = dim; lift(1·1) − lift 1·lift 1 = 3 − 9 = −6 ∈ 2ℤ | strict (field calculus of 𝔽₂) | new theorem |
| same | dyadic calculus, all subspaces, ℓ = id (incomplete) | m = 1, 𝔞 = 0, 𝒲_ℓ = dyadic calculus, strict, fails (R2) | 12.3(a) holds where 12.4's hypothesis fails, so the statement has content | — |
| same | S the zero ring | ℓ : 0 → R/𝔞 forces 𝔞 = R, so (1) ∈ hom(top, bot 1) and val top ≤ val bot 1, against `hm` | vacuous, consistent | — |
| same | empty arity | one member; value (0 − 0)/m = 0 | (P6) 0 + 0 = 0 + 0 | — |
| same, (P1)–(P4) | (1).map lift, (s·t).map lift, (s + t).map lift | differences have entries lift(x) − x mod 𝔞 = 0, so they lie in 𝔞; 12.2 makes the hom tests agree | holds | — |
| 10.5(c) without (P0)–(P6) for C | C = data of a strict complete M with empty hom sets, j = id | C fails (P1); d(fA, fA′) = val A + val A′ − 2·val(A ⊓ A′) = d_M(A, A′) | true; theorem = 9.2 with D = all | hC dropped |
| same | C strict, N = Ĉ, f = j | r = id; d(jA, jA′) = d(A, A′) | true | — |
| Summary, generators | doubling over 𝔽₂, T = {z, u} | val₀(A × A) in the normalised calculus of 𝔽₂² = dim A = val₀ A | (iii) holds; r(A) = A × A | sentence added |
| same | V_u a line ℓ | 1/2 against 1 | no reduction; hypothesis needed | — |
| same, 𝒰 versus all U_a | 𝒰 ⊆ {U_a} | definable from 𝒰 ⊆ definable from {U_a} | density passes up, so the forms are equivalent | — |
| Summary, completion and sub-quotients | lattice calculus (no ⊥); K[x] with A = K[x]_(≤3), B = K[x]_(≤1) | no measured system; infinite-mass ambient, no strict calculus by DimensionModulesAndDefinableSubspaces §5.3 | old wording too wide, new wording excludes both | narrowed |
| 13.1(d) route | v with κ = ∅, a any | θ = 0; vθ, diag(v, v) have 0 rows, surjective onto R^∅; vol(diag) ≤ vol(v) ≤ vol(diag); (V3) vol(diag) = 2·vol(v) | vol(v) = 0 | reworded |
| 13.2(c) route | box(1), t = (1) over 𝔽₂, vol = rank of columns labelled 1 | stacked of tw + w′ = (1 1), cancels; stacked of ∩ has kernel {(x, x′) : x = x′ = 0}, vol = 1 + 1; diag(k, k′) empty, vol 0; total 2 = vol(w) + vol(w′) = 1 + 1 | holds | reworded |
| 13.3 (P3) route | w = w′ = box(1), t = (1), s = (1) into w″ = box(1) | (θ ∣ θ′) = (1 1) serves (1); θ = (1) serves st = (1), θ′ = (1) serves s | holds both ways | reworded |
| Check 11.1, fraction fields | doubling | dims dim A and 2·dim A/2 in dimension-module units | equal | reworded |
| Check 12.4, closed systems at P | c = P, c = 1, c = 0 | P·o = scale_1(o) ⊆ scale_1(o); 1·o = o ⊄ scale_1(o) (length 1); 0·o = 0 | 𝔞 = Pℤ | citation §4.2 added |

## For the maintainer

- New declaration `TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII.CalculusData.IsSubquotient.isStrict_subquotientCalculus`. One signature changed: `CalculusData.IsCompletion.existsUnique_isReduction` lost its `hC` argument, so a call that passes it positionally needs updating. LogVolumesOfLabelledMatricesAndTheirModels cites §§10.2 and 13.1–13.5 here by section, not by this declaration, and no section id changed.
- No supplier addition (`additions.json` stays empty) and no change to `plan.json`, `metadata.toml` or `sources.toml`. No new source was cited.
- Ownership against the open pull requests was checked for the one object this round adds (strictness of the change of scalars of a subquotient). Nothing on main, at the open heads or in the board's packages states it. Its owner is this roadmap's 12.3.
- The Summary runs to about 670 words, above the guideline of about 500 for a long roadmap. It was about 560 before; the generators sentence asked for by N02 adds the rest.
