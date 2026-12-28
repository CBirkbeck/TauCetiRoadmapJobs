<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48368#issuecomment-8146211846 -->
Red team round 1 pass a (claude) of 5469cc1

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (OAI26TCD at Theorem 1.2, Definition 13.5, Lemma 13.12 and its proof; OAI26lib in eleven files: the module and declaration docstrings of LFunctions/Defs, Padic, L, Special, IntegralCellularCohomology/Rational, LeadingCoefficient/Tests, TwistTheory), none shared beyond what the mathematics forces (at most seven consecutive words, "independent of ℓ ≠ p, lies in ℤ[t]", OAI26TCD line 3476); largest share OAI26lib, 25 of the 26 sections' source parentheses (OAI26TCD has 1, in 4.23, and the Provenance section); contents compared with the folder and file list of OAI26lib as the README's References give it: independent (Layer 1 gathers the folder LFunctions, but Layers 2–5 each draw on two or three of the folders CompactSupportCohomology, IntegralCellularCohomology, LeadingCoefficient and SelmerComplexes, and the order of the layers is forced by the needs 1.1 → 1.2, 1.3 → 3.10 → 3.11 → 3.22 and 2.6 → 2.7 → 3.9 → 4.12 → 4.13 → 4.14 → 5.20). 23 of the library's 34 cited files were not opened (see Not verifiable).

**Research link:** the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch and Swinnerton-Dyer formula over global function fields, a reduction that OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states in full as its Theorem 1.2. Rests on the README's Summary and on OAI26TCD pp. 2 and 70.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: fractions, leads, cells, the twisted length test and the classes are in the OpenAI collection's Lean files, which I read; 4.23 is its general form through DeligneWeightsAndPurity §1.10. Field: arithmetic geometry. Personal mathematics: no author match. Fit: Layers 1 and 3 state against the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The *Needs:* lines cite six suppliers in a parenthetical form that the repository's tools do not read, so those supplier edges are lost

   An implementer, and the merge order built from the *Needs:* lines, see no dependency of 1.26, 1.27,
   1.5, 2.6, 2.7, 2.8, 2.25, 3.9, 4.12, 4.13, 4.14, 4.15, 4.23 and 5.16–5.20 on NeronModelsAndHeights,
   NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI,
   AbelianDualityAndLifting or AbelianDualityOnTori: once those roadmaps are on main, a section of
   theirs that is renumbered or dropped breaks this roadmap with no warning. The Conventions bullet
   "Citations" (lines 71–75) announces the form `NeronModelsAndHeightsPartII (its section §1.1, clause
   (a))`, and eighteen *Needs:* lines use it (for example line 357, line 647 "AbelianDualityOnTori (its
   sections §§1.1, 1.3 and 1.13)", line 1064 "AbelianDualityOnTori (its sections §§1.1, 1.3 and 2.7)").
   How I know: I ran the section check on a four-section test file whose *Needs:* lines cite
   `DeligneWeightsAndPurity (its sections §§0.8, 9.98 and 1.3)`, `EtaleCohomologyFoundations (its
   section §9.97, clause (a))` and `DeligneWeightsAndPurity §9.96`. Only the last, in the usual form,
   was reported as not in that README; the sections 9.98 and 9.97, which do not exist, passed in
   silence, so nothing inside the parentheses is resolved against the named roadmap. Several of the
   hidden ids are also ids of this roadmap (1.1, 1.3, 2.7), which is the case in which a shorthand is
   read as the roadmap's own. The smallest repair is the exact citation with the roadmap's name and a
   sign, the clause in words after it: `NeronModelsAndHeightsPartII §1.1 (clause (a))`,
   `AbelianDualityOnTori §§1.1, 1.3 and 1.13`, `CrystalsAndSyntomicWindowsPartVI §1.1 (clauses
   (c)–(i))`, as the Dependencies paragraphs and the supplier contracts already write them; and the
   Conventions bullet "Citations" is removed. On the test file that form is read (`AbelianDualityOnTori
   §1.2` was reported as a roadmap not yet in the tree, which is the true state until the six suppliers
   are on main, and is what the merge order is for).

2. **F02** (P2) The route of 2.25(d) takes "compact support on the open curve is the fibre of restriction to the henselian local fields" from sections that do not state it

   The comparison 2.25(d) carries the clause (present) of the class of cells (2.7(e)) and the last
   sentence of the remark 4.15(b), and its status is T1, but one step of its route is unowned as cited.
   The route (lines 758–765) says that compact support on `𝕋_k̄` is the fibre of restriction to the
   henselian local fields at the two missing points "(excision, EtaleCohomologyFoundations §0.7, with
   §F.2.5)", and then passes from the henselian field to `E_v` because the two have the same absolute
   Galois group. EtaleCohomologyFoundations §0.7 gives the two localisation triangles and excision, and
   §F.2.5 defines `RΓ_c` through a compactification; neither identifies the term at a missing point with
   the cohomology of the fraction field of the henselisation (the README of EtaleCohomologyFoundations
   has no statement about henselisations of a curve at a point outside its vanishing-cycle layers,
   lines 1217–1271). That identification needs Gabber's affine analogue of proper base change, and
   AbelianDualityOnTori, in its §1.13 and its contract for EtaleCohomologyFoundations, plans exactly
   this statement as a section it adds to that roadmap ("compact support on an open curve as a fibre",
   for any field `k`, a proper `k`-scheme and closed points with discrete valuation rings, with
   SchemeAndStackFoundations §2.15 in its route). It also uses SchemeAndStackFoundations §2.15
   (`etale_galois_comparison`) to pass from equal Galois groups to equal étale cohomology; 2.25 cites
   §2.15 nowhere. The repair: in the route of 2.25(d) cite the section that AbelianDualityOnTori adds to
   EtaleCohomologyFoundations (it is stated over every field, so it applies to `ℙ¹` over `k_p` with the
   points `0`, `∞`) in place of "excision, §0.7, with §F.2.5", cite SchemeAndStackFoundations §2.15 for
   the step from Galois groups to cohomology, and add both to the *Needs:* line of 2.25, to Layer 2's
   Dependencies and to the two supplier contracts. The route of the bridge class in 2.7 (lines 632–635)
   already names that addition in words and needs only the same citation.

**Summary.** Two findings (both P2), two small corrections, three format notes. No stated result was
found false: every theorem, Check and worked example I recomputed holds as written, and the two Lean
theorems are true as typed. The findings are about how suppliers are cited: the *Needs:* lines hide
six suppliers from the repository's tools, and the route of 2.25(d) takes one step from sections
that do not state it.

Source independence: 11 passages compared with 2 sources (OAI26TCD at Theorem 1.2, Definition 13.5, Lemma 13.12 and its proof; OAI26lib in eleven files: the module and declaration docstrings of LFunctions/Defs, Padic, L, Special, IntegralCellularCohomology/Rational, LeadingCoefficient/Tests, TwistTheory), none shared beyond what the mathematics forces (at most seven consecutive words, "independent of ℓ ≠ p, lies in ℤ[t]", OAI26TCD line 3476); largest share OAI26lib, 25 of the 26 sections' source parentheses (OAI26TCD has 1, in 4.23, and the Provenance section); contents compared with the folder and file list of OAI26lib as the README's References give it: independent (Layer 1 gathers the folder LFunctions, but Layers 2–5 each draw on two or three of the folders CompactSupportCohomology, IntegralCellularCohomology, LeadingCoefficient and SelmerComplexes, and the order of the layers is forced by the needs 1.1 → 1.2, 1.3 → 3.10 → 3.11 → 3.22 and 2.6 → 2.7 → 3.9 → 4.12 → 4.13 → 4.14 → 5.20). 23 of the library's 34 cited files were not opened (see Not verifiable).

Research link: the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch and Swinnerton-Dyer formula over global function fields, a reduction that OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states in full as its Theorem 1.2. Rests on the README's Summary and on OAI26TCD pp. 2 and 70.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: fractions, leads, cells, the twisted length test and the classes are in the OpenAI collection's Lean files, which I read; 4.23 is its general form through DeligneWeightsAndPurity §1.10. Field: arithmetic geometry. Personal mathematics: no author match. Fit: Layers 1 and 3 state against the pins.

## C01 — FunctionFieldLeadingTermsPartII, PartIII, PartIV and TransferToTheTorus are named as existing roadmaps, and PartIV as the place where the class of the sign "is proved"

A reader who looks for the proof of 1.5(b) finds no such roadmap: the four have a filed target on the
board and neither a design, a package, a line in the merge order nor a pull request. The sentences
are the Status of 1.5 (line 437, "proved in FunctionFieldLeadingTermsPartIV"), the Summary (line 8),
"It leaves to named roadmaps" (line 1666) and the Downstream consumers (lines 1579–1592). The filed
text (section 5, board issue 45410) says the same of Part IV, so the status stays; the wording would
say that these parts are planned and outside this roadmap ("is to be proved in the planned
FunctionFieldLeadingTermsPartIV"), and that until then 1.5(b) is a class with no proof owned anywhere.

## C02 — The instance of the class of cells is announced as a known theorem "by the route above through 2.25", but no clause states that the cells of a cut are cells for `(p, ℓ)`

2.25(a)–(d) prove functoriality, goodness, the four-term sequence, freeness and the comparison, and
2.8 gives (fixed); the clause (trace) for `C₁^Z`, `C₂^Z` (from InverseGaloisAndArithmeticFundamentalGroups
§IG.0.T2 and the identification of 2.25(b)) and the conclusion "hence the class of cells holds" stand
only inside the route of 2.7(e) (lines 606–626). So 5.20(c) still reads "the class of cells alone
gives …", although the roadmap contains every ingredient to drop the class. If the instance is meant
as a target, a clause 2.25(e) stating (trace) for the cells of a cut and the class would say so, and
5.20(c) could cite it; if it is meant to stay a class as filed, the Status of 2.7 would say that the
instance is not a target here.

## N01 — 4.23 carries only OAI26TCD Lemma 13.12 as a locator, for a classical theorem that the manuscript proves in another setting (the complete L-function over a curve); a published locator for the cohomological Euler product of a lisse sheaf would serve a reader better than the route through DeligneWeightsAndPurity §1.10 alone.

## N02 — The Conventions say that bases and windows "are those of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1" (line 83); bases are defined in that roadmap's Conventions, and §1.1 proves their properties and defines windows.

## N03 — In 4.23 "of rank `ℓ^(2gn)`" (line 1261) reads `g` as one number; on a disconnected `X` the relative dimension is locally constant, and the sentence would say so.

## Supplier citations of the *Needs:* lines

AbelianDualityAndLifting, AbelianDualityOnTori, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI and NeronModelsAndHeightsPartII were read in their accepted designs
on the board (`packages/<Name>/design/README.md`); their packages were not available to this pass
(Not verifiable). NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartIII were read
at the heads of their open pull requests, the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | yes | yes | recurrence for `charpolyRev` over every commutative ring |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | yes | yes | fields `k ⊆ L`, `Q(0) = 1` |
| 1.26 | NeronModelsAndHeightsPartII §1.1 (a) | yes | yes | trace as `nextCoeff`, `0` in degree `0` |
| 1.26 | AbelianDualityAndLifting §1.1 and Conventions | yes | yes | commutative groups, Cartesian arrows |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clause (c), finitely many points |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | windows in (c); bases in its Conventions (N02) |
| 1.27 | AbelianDualityAndLifting §1.1 (a3), (b) | yes | yes | dual pairs, projective case |
| 1.27 | NeronModelsAndHeights §1.1 (b), §2.2 (a) | yes | yes | `Line_p`, its window; Néron model with Cartesian arrow along `η` |
| 1.5 | NeronModelsAndHeights §1.1 | yes | yes | |
| 1.5 | NeronModelsAndHeightsPartII §1.1 | yes | yes | |
| 1.5 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.6 | AbelianDualityOnTori §1.2 (a) | yes | yes | lisse = finite locally constant |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 (e) | yes | yes | pockets, compact complex as a fibre |
| 2.7 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | `k`, `φ = a⁻¹`, returning series |
| 2.7 | AbelianDualityOnTori §§1.1, 1.3, 1.13 | yes | yes | 1.13 is over `𝔽_p`, as the README says |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes | yes | |
| 2.7 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0, F.3 | yes | yes | |
| 2.7 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | clause (b), `d ≥ 1`, affine |
| 2.7 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 2.7 | DefectOfValuedFields §4.1 | yes | yes | |
| 2.8 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | |
| 2.8 | EtaleCohomologyFoundations §F.10.1 | yes | yes | |
| 2.25 | NeronModelsAndHeights §1.1 (b) | yes | yes | torus as complement of the ends |
| 2.25 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | |
| 2.25 | CrystalsAndSyntomicWindowsPartVI §1.1 (e) | yes | yes | |
| 2.25 | AbelianDualityOnTori §§1.3, 1.13 | yes | yes | |
| 2.25 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6, F.10.2 | yes | no for §0.7 with §F.2.5 in (d) | R02 |
| 2.25 | DefectOfValuedFields §4.1 | yes | yes | |
| 3.9 | AbelianDualityOnTori §1.2 (a) | yes | yes | |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes | heading read | remark only |
| 3.9 | EtaleCohomologyFoundations §F.4.1 | yes | yes | remark only |
| 4.12 | AbelianDualityOnTori §§1.1, 1.3, 2.7 | yes | yes | 1.3 (b)–(e), 2.7 (b) |
| 4.12 | CrystalsAndSyntomicWindowsPartVI §1.1 (f) | yes | yes | |
| 4.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 4.12 | AbelianSchemesAndArithmeticModuli §A0.1 | yes | yes | |
| 4.13 | NeronModelsAndHeightsPartII §§1.1, 1.6 | yes | yes | (b)(iv) with `σ(x)^q = x`, (d) |
| 4.13 | AbelianDualityAndLifting §2.3 | yes | yes | étale multiplication, `n` invertible |
| 4.13 | AbelianDualityOnTori §§1.3, 2.7 | yes | yes | |
| 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a), (c) |
| 4.14 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 4.15 | FunctionFieldArithmetic §§5.1, 5.7 | yes | yes | "as in" only |
| 4.15 | NeronModelsAndHeightsPartII §1.1 | yes | yes | |
| 4.15 | DeligneWeightsAndPurity §1.10 | yes | yes | coefficient form and descent to `ℚ` |
| 4.15 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5, F.10.2b | yes | yes | |
| 4.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | |
| 4.23 | DeligneWeightsAndPurity §§0.10, 1.10 | yes | yes | |
| 4.23 | EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1, F.10.2b | yes | yes | |
| 4.23 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11 | yes | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A` |
| 4.23 | NeronModelsAndHeightsPartII §§1.1, 1.6 | yes | yes | |
| 4.23 | AbelianDualityAndLifting §1.1 (a3) | yes | yes | |
| 5.16 | CrystalsAndSyntomicWindowsPartVI §1.1 (a) | yes | yes | fibre in degrees `i`, `i − 1` |
| 5.17 | CrystalsAndSyntomicWindowsPartVI §1.1 (a), (c) | yes | yes | both cases of goodness |
| 5.18 | CrystalsAndSyntomicWindowsPartVI §1.1 (c)–(i) | yes | yes | |
| 5.19 | AbelianDualityOnTori §2.7 (b) | yes | yes | |
| 5.19 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 5.20 | AbelianDualityOnTori §1.3 | yes | yes | clause (d) |
| 5.20 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 5.24 | EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b, F.10.3 | yes | yes | F.10.3 lifts to a bounded finite-projective representative |
| 5.24 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | |
| 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2 | yes | yes | |
| 5.24 | DeligneWeightsAndPurity §0.8 | yes | yes | |

## The declarations of `Suggested.lean`

| declaration | context | README | compared | result |
|---|---|---|---|---|
| `Fraction` | `(R : Type*) [CommRing R]`, no section variable | 1.1(a) | `num.coeff 0 = 1` is `num(0) = 1` | agrees |
| `Fraction.eval` | `{K} [Field K]` | 1.1(a) | `(1, 1 − X)` at `1`: `1/0 = 0` in Lean, "read as `0`" in the README; at `2`: `−1` | agrees |
| `Fraction.IsLead` | `{K} [Field K]` | 1.3(a) | `(1, 1 − X)`: `m = 0`, `n = 1`, `P = Q = 1` gives `(−1, 1)`; a wrong model in powers of `X − 1` gives `(−1, −1)` and is excluded by `(1 - X) ^ n` | agrees |
| `Fraction.IsLead.valuation_eval_probe` | `{ℓ} [Fact ℓ.Prime]`, `L : Fraction ℚ_[ℓ]` | 1.3(b) | `(1 − 3X, 1)`, `ℓ = 2`: valuation `3` at `m = 1`, `1 = v₂(−2) + 0·m` for `m ≥ 2`, so "eventually" is needed and suffices | true as typed |
| `ellLength` | `(ℓ : ℕ) (H : Type*)` | Conventions | infinite `H`: `Nat.card = 0`, `padicValNat ℓ 0 = 0`; `S₃`: `1` at `ℓ = 2`, `1` at `ℓ = 3` | agrees |
| `ellLength_twoTerm` | `{ℓ} [Fact ℓ.Prime] {ι κ} [Fintype] [DecidableEq]` | 3.22 | `ι` a point, `κ` empty, `F₁ = (1)`: left `m − 0`, right `v(−ℓ^m) − v(1) = m`; `d = id`, `F₁ = F₂`: `0 = 0`; `m₀` is quantified before `d`, as the README says; `k` is determined by its hypothesis because `mkQ` is onto | true as typed |

I compared the elaborated type of each of the six with its README statement: every binder is in
the declaration's own signature, and none depends on a section variable. One-tactic probe: neither theorem follows from one library lemma (the nearest are
`Padic.valuation_ratCast` and `Matrix.length_quotient_span_range_eq_addVal_det`, each one step of the
routes). No padding found. Headline theorems of the README: 4.23 (not statable: Frobenius on Tate
modules of fibres, Euler products over closed points, `ℓ`-adic compact cohomology), 3.22 (stated),
5.24 (not statable; its last equality 1.3(b) stated), 4.15(a) with 5.20(b) (not statable: functors
with an operator, pockets, frames); the module docstring names each.

## The adversarial pass

| statement | instances | values on each side | result |
|---|---|---|---|
| 1.1(b) Newton | `(1 + X, 1)`, `n = 1` | `2·s₂ = 0`; `gh₁s₁ + gh₂s₀ = 1 − 1` | holds |
| 1.1 sign against Tau Ceti | `(1, 1 − aX)` | `gh₂ = a²`; `signedLogDerivCoeff 1 = (−1)·a²` | `gh_(n+1) = (−1)^n·signedLogDerivCoeff n` holds |
| 1.1(c), (d) | `𝔽_p`, `(1 − X^p, 1)` | all `gh_n = 0`, not cross-equal to `1`; `p·1 = 0` | hypothesis needed |
| 1.2 | swap matrix; `(a)` | `gh₂ = −2 = −tr(A²)`; `gh₁ = −a` | holds |
| 1.3(b) | `((1 − X)², 1 − 2X)`; `(1 − 4X, 1)` at `ℓ = 3` | `2m = v(−1) + 2m`; `1 = v₃(−3) + 0` | holds |
| 1.3(c) | `P = (X − c)^k R` | `km + k·v(c) + v(R(c)) ≤ (k + 1)m` for `m ≥ k·v(c) + v(R(c))` | holds |
| 1.4(b) | `ℚ ⊂ ℚ₁₁`, roots of `X² − X − 1` | `gh_n = −(αⁿ + βⁿ)`; `M = (1 − X − X², 1)` cross-equal | holds; fails over `𝔽_p(t)` as stated |
| 1.5 Check | `E × 𝕋_p`; `p = 2`, `a = 1` | `gh_n = (pⁿ − 1)(αⁿ + βⁿ)/pⁿ` on both sides; lead `(0, 1/p)`; `gh₁ = 1/2` | holds |
| 1.26 Checks | `Spec 𝔽_p`; `Spec 𝔽_(p²)` | `(1 − (a/p)X + X²/p)⁻¹`; `0` and `2` morphisms | hold |
| 2.6 | `ℤ/4 ⊕ ℤ/2` at `n = 4`; `A ↦ A[ℓ]` | `tr₄(id) = 0`; `ℤ/ℓ → ℤ/ℓ → ℤ/ℓ` with zero second map | hold |
| 2.7 (trace) | constant sheaf | `pʳ − 1` points; `−1 + pʳ` | sign holds |
| 2.7 bridge Check | `char 3`, disks `T ↦ X²` | `H¹_c` of order `4` against `2`; no `g` with `g(X²) = X` | holds |
| 2.25 | `Z = {1}`; `p = 2`, `Z` of three geometric points | ranks `(1, 1)`, `d = 0`; ranks `(3, 3)`, `−tr C₁ + tr C₂ = 2ʳ − 1` at `r = 1, 2` | hold |
| 2.25(c) | `M[ℓ] = ℓ^(k−1)M` | forces every cyclic summand to be `ℤ/ℓ^k` | holds |
| 2.25(d) | `L_p^g` | union of `𝔽_(pⁿ)((T))`, contains the henselisation, dense | holds; route: R02 |
| 3.9 | `H_n = ℤ/ℓ` | kernel of `H_(n+1) → H_1` is `0`, `H_n ≠ 0` | criterion fails, as stated |
| 3.10(a) | `(ℓ⁵)`, `n = 2`; `diag(ℓ, 1)`, `n = 1` | no cost `2`; kernel of length `1 = v(det)` | hold |
| 3.10(b) | `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = 1`; `A = B = (ℓ)`, `n = 2`, `u = v = 0`, and `u = 1`, `v = 1 + ℓ` | `1 − 0 = 1 − 0`; `1 − 1 = 0`; `0 − 0 = 0` | holds |
| 3.10(c) | `𝔽_p⟦t⟧`, `x ↦ x^p` | image contains `1`, not `t` | linearity needed |
| 3.22 | `ℤ_ℓ → 0`; `d = id` | `m = m`; `0 = 0`; `2Cm ≤ m²` for `m ≥ 2C` | holds |
| 4.13 Check | `p = 2`, `a = 1`, `ℓ = 3` | `t = 1/2 ≡ 2 mod 3` | holds |
| 4.15 Check | constant `E` | numerator on `H¹_c = V_ℓE`, denominator on `H²_c = V_ℓE(−1)`, exponents `(−1)^(i+1)` | agrees with 1.5 and 4.23(b) |
| 4.23 Checks | point; `𝔸¹` | `(1 − (a/q)T + T²/q)⁻¹`; `(1 − aT + qT²)⁻¹` | hold |
| 5.16 Check | `geo = ℤ` in degree `0`, then `1` | `H¹ = ℤ/ℓ^(m²)`, value `m`; then `−m`; also `m = 0`: `0` | holds |
| 5.17 Check | `ar = geo = ℤ`, `res = Φ = id` | `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0` | not good, as stated |
| 5.18(d) Check | `U = 0`, `L_v = D_v = ℤ` | `H¹(C) = ℤ²`, total complex acyclic | holds |
| 5.24 Check | `𝔽₃`, `y² = x³ − x`, `ℓ = 2` | four points, `a = 0`; both determinants have valuation `2` for `m ≥ 2`; lead `(0, 1/3)` | holds |
| 5.24 route (4) | truncation `[P¹/im d⁰ → ker d²]` | torsion-free because `H¹(T)[ℓ] = 0`; quasi-isomorphisms between bounded free complexes | holds |

## Dependency and section checks

    depcheck: 161 roadmaps, 1052 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check is clean because it does not read the citations of R01. Ownership against open
work: no roadmap on main or open pull request states fractions with leads, inversion costs, the cells
of 2.7 or the twisted length test (searched by object); the board's packages other than the suppliers
named above were not searched.

## Verified sound

- Declarations read: 6 of 6, with the elaborated types. Targets read: all 26 sections, every clause,
  Check and Example, and the Conventions. Checks tested: 62 bullets read and evaluated (the values of
  the computed ones are in the table above), none false or vacuous.
- Locators verified: OAI26TCD Theorem 1.2 (p. 2), Definition 13.5 (p. 64), Lemma 13.12 and its proof
  (p. 70), with the formula for `L(A, s)` and the bound `|α| = q`; OAI26lib `rational` and the
  instance of `GmRational` (IntegralCellularCohomology/Rational.lean), `PolyFrac`, `series`, `logDer`,
  `ghost`, `eval`, `IsLead` (LFunctions/Defs.lean), `IsLead.padic`, `padic_rat`, `padic_poly`
  (LFunctions/Padic.lean), `traceSum`, `IsL` (LFunctions/L.lean), `GmRational`, `GmSign`
  (LFunctions/Special.lean), `T`, `TΦ`, `twist`, `probe`, `Tame`, `pass` (LeadingCoefficient/Tests.lean),
  `TwistTheory` (LeadingCoefficient/TwistTheory.lean). Each states what the README says.
- Pinned declarations: the 19 Tau Ceti names of the contracts and 24 Mathlib names (every one that
  is not a core carrier such as `Polynomial` or `finsum`) were opened at the pins and exist under the
  names and in the files given; `PowerSeries.signedLogDerivCoeff` has the sign the README states, and
  `HasUniqueDiv` is Mathlib's.
- Sibling citations checked: 63 rows above, one not supplied (R02).
- Policy: no `set_option`, no `lemma`, no process words or pull-request numbers, every section has a
  locator and a *Needs:* line, the pull request changes only the package's folder, `additions.json`
  is empty and no gap is declared.
- Filed text: 21 sections compared (and the Scope, statuses, Owned elsewhere and Notation paragraphs); departures: none. Fractions, leads, trace sums and families, which the filed text recalls from TransferToTheTorus, are stated here (1.1(a), 1.3(a), 1.26, 1.27) because that roadmap is later than this one; the route of section 7(e) through 2.25 is the row `corrected: F04` of the design's repair, checked against that finding.

## Not verifiable

- The packages of AbelianDualityAndLifting, AbelianDualityOnTori, CrystalsAndSyntomicWindows,
  CrystalsAndSyntomicWindowsPartVI and NeronModelsAndHeightsPartII: only their accepted designs are in
  this checkout, so a section id a package has changed since its design would not show here.
- 23 of the 34 files of OAI26lib that the README cites (among them CompactSupportCohomology/Bounds,
  Bridge, Coast, BuildSkeleton, IntegralCellularCohomology/Lattice, Square, Kummer, Fiber, Compact,
  SelmerComplexes and the assembly file) were not opened; the statements that the classes are closed
  in the assembly file from the named classes rest on the README and the filed text.
- The truth of the class of the sign (1.5(b)): it is a class here, with no proof in any roadmap I
  could read (C01); the constant elliptic curve gives `1/p > 0`.

## Source issues

- none

## For the human reviewers

- **Licence.** `Fraction.eval`, `Fraction.IsLead` and `Fraction.IsLead.valuation_eval_probe` of `Suggested.lean` agree in name, binder names and body with `PolyFrac.eval`, `PolyFrac.IsLead` and `IsLead.padic` of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/LFunctions (Defs.lean, Padic.lean); the manifest records Apache-2.0.
- **Licence.** Both sources (OAI26TCD, OAI26lib) are unrefereed and machine-written, as the README's References say; maintainers' decision 1 is what places the roadmap in scope.
- **Not tested.** OAI26lib has the largest share of the locators; 11 of its 34 cited files were read, and the arrangement was compared with its folder and file names only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5469cc106ac3d6a6d2d1dcda4fa0d096bdb4e3f7", "job": "RT-FunctionFieldLeadingTerms~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
