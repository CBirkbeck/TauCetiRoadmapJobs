# Review of AmenableGroups (pull request #3268 at 3b03290)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 421 changed lines since `00f252b`. The new Layer 9 (§§9.1–9.6), Convention 9, the scope and supplier paragraphs and the seven new declarations of `Suggested.lean` were checked statement by statement; the theorems are correctly stated and the Lean signatures agree with the README, but the proof route of §9.6 defines the action on functionals with `g⁻¹`, which is a right action and not the action §§9.3–9.4 are stated for (one finding, a one-symbol repair). There are one small correction and two format notes, none blocking; the four cited sources could not be read, and the provenance paragraph naming an external formalisation is left to the human reviewers.

## R01 (P2) — The map `Λ ↦ (f ↦ Λ(f ∘ (g⁻¹ • ·)))` of the §9.6 route reverses products, so it is not an action of `G` in the sense §9.3 and §9.4 require

An implementer who follows the route (README line 1415) cannot build the `MulAction G K` instance that `exists_forall_smul_eq_of_isSolvable` and `exists_forall_smul_eq_of_amenable` take: `mul_smul` fails for a non-abelian `G`. Write `ρ(g)Λ = Λ ∘ C_g` with `(C_g f)(x) = f(g⁻¹x)`. Then `C_g C_h = C_(gh)`, hence `ρ(g)ρ(h)Λ = Λ ∘ C_h ∘ C_g = ρ(hg)Λ`. On a point mass, `ρ(g)δ_x = δ_(g⁻¹x)` and `ρ(g)ρ(h)δ_x = δ_(g⁻¹h⁻¹x) = ρ(hg)δ_x`; for `S₃` on three points with `g = (1 2)`, `h = (2 3)`, `x = 1` this is `δ_3`, while `ρ(gh)δ_1 = δ_2`. The text is also out of step with §9.4, whose `(g • m)(f) = m(L_(g⁻¹) f) = m(x ↦ f(gx))` is a left action, and with the last step of the route itself, which pushes the measure forward by `g • ·`: the functional of that push-forward is `f ↦ Λ(f ∘ (g • ·))`.

The smallest change: replace `g⁻¹` by `g` in the formula, `Λ ↦ (f ↦ Λ(f ∘ (g • ·)))`, and in the next sentence (`g ↦ f ∘ (g • ·)` is norm-continuous). The fixed points, and so both theorems of §9.6, are unchanged.

## C01 — §9.1 lists as a target a converse that the pinned Mathlib already proves

The comparison bullet of §9.1 (lines 1269–1272) says Mathlib proves the binary consequences of `IsConvexSet` and `IsAffineMap` and that "the converses, from two points to all finite convex combinations, are the targets". For sets the converse is in the pinned Mathlib: `Convexity.IsConvexSet.of_convexCombPair_mem` (`Mathlib/Geometry/Convex/Set.lean`, line 190, for scalars in an ordered field), so `Convexity.IsConvexSet ℝ s ↔ Convex ℝ s` is that lemma with `Convexity.IsConvexSet.convexCombPair_mem` and `Convexity.convexCombPair_eq_sum`. Only the converse for `Convexity.IsAffineMap` is missing at the pin (no declaration builds `IsAffineMap` from `map_convexCombPair`). Naming `of_convexCombPair_mem` in the bullet and in the Mathlib supplier list for §9.1, and keeping the affine-map converse as the target, would make the sentence true.

## N01 — §9.5 writes `TauCeti.Amenable.of_isSolvable` as if the library had it

By Convention 8 a name with the `TauCeti.` prefix is a library declaration, and the pinned Tau Ceti has no such instance (its amenability files do not mention solvable groups). "An instance, proposed under the name of the `Suggested.lean` statement `Amenable.of_isSolvable`" would say what is meant (line 1385).

## N02 — Untouched text: §7.6 (lines 1128–1142) and §4.3 (line 646), four notes of the previous review still stand

§7.6: the clause "once those instances exist" neither plans nor excludes the packaged `AddEquiv` and `OrderIso`; the paragraph does not say that it holds for every measure on a measurable space; its *Needs:* line closes the Checks instead of the statement. §4.3: "a section `s` of `φ`" for a `φ` that need not be surjective. None is affected by this change; they are for a separate pull request.

## Questions for the author

- §9.4 cites "Day 1961; BDHV, §G.1" for the theorem on topological groups with means on `UCB(G)` and jointly continuous actions. Does Day's paper state it in this form, or only for (semi)groups with means on all bounded functions, the topological form being BDHV's (and Rickert's, 1967)? Neither text could be opened (no open copy of Day's paper was found; the page hosting BDHV timed out), so this is a question and not a remark.

## Previous findings

The previous review raised no findings and no small corrections. Its four format notes concern untouched text and are carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.2 Markov–Kakutani, `exists_forall_isFixedPt_of_commute` | `ι` empty; `[0,1]`, `T = x/2`, `S = (x+1)/2`; `[0,∞)`, `x+1`; `ℝ` indiscrete, `x+1` | empty: any point of `K` (needs `hne`); `S∘T = x/4+1/2`, `T∘S = x/4+1/4`, fixed points `0`, `1`; no fixed point without compactness or Hausdorff | true; hypotheses all needed |
| §9.1 averages | `[0,1]`, `T x = 1−x`, `x = 0` | orbit `0,1,0,1,…`; `A_n = 1/2` (n odd), `n/(2(n+1))` (n even); `T A_n − A_n = (T^[n+1]x − x)/(n+1)` | Check true |
| §9.1 comparison with `Convexity` | pinned Mathlib | `IsConvexSet.of_convexCombPair_mem` present (Set.lean:190); no converse for `IsAffineMap` | statement true; C01 |
| §9.3 solvable, `exists_forall_smul_eq_of_isSolvable` | `S₃` on simplex of `ℝ³`; identity `ab = ba(a⁻¹b⁻¹ab)`; `F₂` on its means | fixed set `{(1/3,1/3,1/3)}`; `b a a⁻¹ b⁻¹ a b = ab`; fixed mean excluded by `TauCeti.not_amenable_freeGroup` | true; route sound |
| §9.4 forward, `exists_forall_smul_eq_of_amenable` | orbit function `F(g) = a(g•x₀)`; `ZMod 2` on segment `(1,0)`–`(0,1)` | `|F(ug) − F(g)| ≤ sup_K |a(u•y) − a(y)|`: the pinned `ucb` condition `|f(ux) − f(x)|`; `φ(h•x) = m(L_(h⁻¹)F) = m(F)`; barycenter `(1/2,1/2)` | true; side of uniform continuity matches the pin |
| §9.4 iff, `amenable_iff_forall_exists_smul_eq` | trivial `G`; action on means `(g•m)(f) = m(L_(g⁻¹)f)` | trivial: both sides true; `g•(h•m) = m∘L_(h⁻¹)∘L_(g⁻¹) = (gh)•m`, left action; `WeakDual ℝ (UCB G)` in the universe of `G` | true in both directions |
| §9.5 `Amenable.of_isSolvable` | `S₃`, upper-triangular `2×2`, `SL₂(ℤ)` | first two solvable; `SL₂(ℤ) ⊇ F₂`, not amenable (§4.7), so not solvable; `infer_instance` fails at the pin | true; not padding |
| §9.6 two theorems | affine group on `ℝ ∪ {∞}`; irrational rotation; empty `X` | only invariant probability `δ_∞` (finite translation-invariant measure on `ℝ` is `0`); Haar; empty excluded by `[Nonempty X]` | true |
| §9.6 route, action on functionals | `S₃`, `g = (1 2)`, `h = (2 3)`, `δ_1` | `ρ(g)ρ(h)δ_1 = δ_3`, `ρ(gh)δ_1 = δ_2` | right action: R01 |

- Source locators checked against a text: 0 of 4 (Markov 1936, Kakutani 1938, Day 1961, BDHV §G.1); the two DOIs resolve to the stated journals, volumes and titles.
- Library declarations opened at the pin: 24 of Mathlib (among them `IsCompact.isVonNBounded`, Bounded.lean:412; `Bornology.IsVonNBounded.smul_tendsto_zero`, :207; `geometric_hahn_banach_point_point`, Separation.lean:238; `WeakDual.isCompact_closedBall`, WeakDual.lean:270; `RealRMK.integralPositiveLinearMap_inj`, Real.lean:421; `measure_isOpen_pos_of_smulInvariant_of_compact_ne_zero`, Group/Action.lean:318; `Convexity.IsAffineMap`, ConvexSpace/Defs.lean:494) and 10 of Tau Ceti (among them `ucbSubalgebra`, UCB/Basic.lean:129; `UCB.leftTranslation`, Translation.lean:135; `Amenable`, Amenable/Basic.lean:130; `Amenable.of_commGroup`, Abelian.lean:47; `Amenable.of_discrete`, Discrete.lean:164); all exist with the content used.
- Cross-roadmap citations resolved: ClassicalErgodicTheory §§0.6, 5.1, 7.4 and KakutaniFixedPointAndContinuousGames on main, AlmostPeriodicityAndBohrSets §10.1 at its open head; each says what the scope paragraph reports.
- Elaboration of `Suggested.lean` at the pins: nine `sorry` warnings and nothing else; imports `Mathlib` and one `TauCeti` module; no `set_option`. The nine elaborated types were compared with the README statements: no binder lost, the generality agrees.
- One-tactic probe on the seven new statements (`infer_instance`, `simp`, `Iff.rfl`, `rfl`): none closes.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed on this head.
- Record: the eight layers of the README at the merge base are all present with their titles; Layer 9 is new; no heading, item or declaration removed; nothing changed outside the folder.
- Pull request text: title and description read against the head; each of the six listed sections, Convention 9 and the consumer sentence agree with it; nothing to correct.

Overlap check: read ClassicalErgodicTheory, KakutaniFixedPointAndContinuousGames (main), AlmostPeriodicityAndBohrSets, KestenAmenabilityAndSpectralRadius, LocallyCompactAbelianGroups, PolynomialOrbitsAndCubeGroups (open); one neighbouring object, invariant probabilities of amenable actions: ClassicalErgodicTheory §7.4 owns the Følner-average construction for countable discrete groups on compact metrizable spaces and the topology on probabilities, AmenableGroups §9.6 the general existence statement, as its scope paragraph says; Markov–Kakutani is owned here only (AlmostPeriodicityAndBohrSets lists it as outside its scope).

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the four sources of Layer 9 could be read; largest share of the new locators BDHV (1 of 4, with one each for Markov, Kakutani and Day); contents of BDHV §G.1 not read, so the arrangement of Layer 9 was not compared; its order is forced by the *Needs:* lines (§9.1 → §9.2 → §9.3 → §9.5, §9.4 → §9.5, §§9.3–9.4 → §9.6).

Research link: Layer 9 states the Markov–Kakutani theorem (Markov 1936; Kakutani 1938) and Day's fixed point characterization of amenability (Day 1961; Bekka–de la Harpe–Valette 2008, §G.1); the open roadmap PolynomialOrbitsAndCubeGroups consumes §9.6 for invariant measures of solvable actions. Rests on the README and that roadmap's text.

## Not verifiable

- Day 1961, Theorem 1 and its hypotheses: the DOI resolves to the publisher's page with no open file.
- Kakutani 1938, that the theorem is proved without local convexity: the DOI resolves to the publisher's page with no open file.
- Markov 1936: no DOI or open copy known; not searched further.
- BDHV §G.1: the author's page given in the README timed out twice.

## Source issues

- none

## For the human reviewers

- Licence: the new `## Provenance` section of the README says §§9.2, 9.3 and the solvable case of §9.6 were formalized in openai/math (Apache-2.0, commit `adc7f124`). That repository was not opened; the Lean statements were not compared with it.
- Not tested: none of the four sources of Layer 9 (Markov 1936, Kakutani 1938, Day 1961, BDHV §G.1) could be read, so wording and arrangement were not compared with them.
