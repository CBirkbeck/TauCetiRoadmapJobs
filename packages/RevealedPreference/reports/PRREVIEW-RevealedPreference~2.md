# Review of RevealedPreference (pull request #2926 at d88f7ce)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both corrections of the previous review are made, and the whole folder was reviewed again at this head: the two target theorems (Afriat, Samuelson) were rechecked by hand through their routes and degenerate cases, the two proved theorems (Richter, Houthakker in Richter's form) elaborate without `sorry`, every worked Check was recomputed, and the Tau Ceti declarations the folder now builds on were opened at the pin. There is one small correction (Richter's and Houthakker's theorems are listed as already in the libraries, and no pinned library declares them) and two format notes, none blocking. For the humans: the Fostel–Scarf–Todd paper behind the locators of 2.2 could not be read from an accepted place, and the sources are lecture notes, a survey and a discussion paper.

## C01 — Richter's and Houthakker's theorems are listed under "Already in the libraries", and no pinned library declares them

A reader of the scope section (line 419, "Already in the libraries and therefore not targets") concludes that nothing of 1.2 and 1.3 remains to be put into Tau Ceti, and an implementer would then leave Layer 1 with its five definitions and no theorem. Neither library has them: a search of the pinned Mathlib and Tau Ceti for revealed preference, the congruence axiom, Houthakker and Richter's rationalization finds no declaration. What exists is a proof in this folder's `Suggested.lean`, resting on Mathlib's `LinearExtension`; that is a proof written for the roadmap, not a library declaration. The same wording is in the summary (line 27, "are not targets"), in 1.2 (line 115) and in 1.3 (line 152).

The smallest change is to the bullet's heading and its first sentence: say that 1.2 and 1.3 are items of Layer 1 whose proofs from Mathlib are given in `Suggested.lean`, so that the library takes them over with those proofs, and keep "already in the libraries" for the second bullet (the Tau Ceti definitions), where it is true.

## N01 — `fderiv` is declared in `Mathlib/Analysis/Calculus/FDeriv/Defs.lean`

The Mathlib contracts (line 486) place `fderiv` in `Mathlib/Analysis/Calculus/FDeriv/Basic.lean`; at the pin its definition is in `Mathlib/Analysis/Calculus/FDeriv/Defs.lean`. `DifferentiableAt.hasFDerivAt` and `HasFDerivAt.unique` are in `Basic.lean` as stated.

## N02 — "(Proved here.)" after the `*Needs:*` lines of 2.1 and 3.1 has nothing to refer to

Sections 2.1 and 3.1 hold definitions and Checks only (lines 228 and 331); in 1.1 the same words can be read as the remark after the definitions. Dropping the parenthesis in 2.1 and 3.1, or saying "definitions only", would remove the question of what is proved.

## Verified sound

Previous review (head a0ec855): C01 (two Checks of 2.2 true only under hypotheses their neighbours drop) is repaired: line 264 now reads "every data set with nonnegative bundles" and line 281 "With no observations and at least one good". N01 (four Checks recording computer searches) is repaired: no Check of 1.2, 1.3, 2.2 or 3.2 reports a search; the last Checks of 2.2 and 3.2 are now hand computations (recomputed below).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions (`revealedPreferred`, `strictlyRevealedPreferred`, `RationalizedBy`, `SatisfiesCongruence`, `SatisfiesSARP`) | 3-cycle `{x,y},{y,z},{x,z}` with `{x},{y},{z}`; `{a,b}` twice with `{a}`, `{b}` | 3-cycle: `W x z`, `z` chosen, `x` not: congruence false; no `y S x` with `x V y`: weak axiom true. Repeat: `W b a`, `b ∉ c₁`: false | agree with Border Defs 2, 3, 15, Axioms 18, 32 | none |
| 1.1 cyclic relation rationalizes the 3-cycle | `R = {xy, yz, zx}` and the diagonal | best of `{x,y}`: `x`; of `{y,z}`: `y`; of `{x,z}`: `z`; `R x y`, `R y z`, `¬R x z` | total, not transitive | none |
| 1.2 Richter (`exists_totalPreorder_rationalizedBy_iff_congruence`) | `ι` empty; `c = ∅` on `{a,b}`; `c = ∅` on `ℕ` with `≥`; budget `{a}`, `c = {a,b}` | empty: both sides true. `c = ∅`: congruence vacuous, finite budget has a best element; `ℕ`, `≥`: no greatest element. `{a}`: congruence true, best elements lie in `{a}` | proof elaborates, no `sorry`; both hypotheses needed | C01 (wording only) |
| 1.3 Houthakker (`exists_totalPreorder_rationalizedBy_iff_sarp`) | two copies of `{a,b}` with `{a,b}`, `{a}`; univalent step | `S = {a→b}` only: strong axiom true; `b V a`, `b ∉ c₂`: congruence false. Univalent: a `V`-step is `=` or an `S`-step | proof elaborates; univalence needed | C01 (wording only) |
| 1.3 three-good data | cost table `pˢ·xᵗ` | rows `4,5,3` / `3,4,5` / `5,3,4`; own cost `4`; strict cycle `1→3→2→1`; in each pair the other bundle costs `5 > 4` | strong axiom false, weak axiom true | none |
| 2.1 definitions (`directlyRevealedPreferred`, `SatisfiesGARP`, `SatisfiesAfriatInequalities`, `Rationalizes`) | tie `p=(1,1)`, `x=(1,0),(0,1)`; violation `p¹=(1,2), x¹=(3,0), p²=(1,4), x²=(0,1)`; cyclic data | tie: all costs `1`, GARP true, `0 ≤ 0`. Violation: costs `3,2` and `3,4`, `a₁₂=a₂₁=−1`. Cyclic: chain `1→3→2`, `p²·x² = 4 > 3 = p²·x¹` | agree; direction as Varian Defs 1, 4 | none |
| 2.2 Afriat (`afriat_tfae`) | each arrow by hand; `ι` empty; `ℓ = 0`; `p = 0`; `p = (1,0)`; `x = −1`; tie data through the induction | 3⇒4: `u xᵗ = φ t`, `u y ≤ φ t` on the budget. `ℓ = 0`: 2, 3, 4 true, 1 false. Induction step: `aₙⱼ = 0` forces `aⱼₙ ≥ 0`, diagonal stays `0`. Tie: `φ₂ = φ₁`, `λ₂ = 1`, `u = y₁+y₂−1` | true; `0 < ℓ`, `p ≫ 0`, `x ≥ 0` each needed | none |
| 2.2 Check, no positive multipliers for the violation | sum of the two inequalities | `φ₂ ≤ φ₁ − λ₁`, `φ₁ ≤ φ₂ − λ₂` give `λ₁ + λ₂ ≤ 0` | as stated | none |
| 3.1 `SatisfiesWARP` | `(q,n)=(p,m)` without `≠`; `x = m p/(p·p)` at `((1,1),2)`, `((1,2),3)`; utility with unique maximizers | no `≠`: `m < m`. Demand: `(1,1)`, `(3/5,6/5)`, cost `9/5 ≤ 2`, and `3 < 3` false | axiom fails for it; equivalent to the asymmetry of Border's `S` | none |
| 3.2 Samuelson (`slutskyMatrix_negSemidef_of_warp`) | non-differentiable point; `ℓ = 0`; `ℓ = 1`; Cobb–Douglas at `((2,3),5)`; `m p/(p·p)` at `((1,1),2)`; `x = 2m/p` | `S = 0` if not differentiable; `ℓ = 0`: exhaustion false, vacuous. C–D: `[[−5/18,5/27],[5/27,−10/81]]`, `S p = p S = 0`. Second: `δᵢⱼ − 1/2`, form `2` at `(1,−1)`. Third: `2m/p² > 0` | true; each hypothesis needed | none |
| 3.2 route: compensated law, homogeneity, left kernel | C–D at `p⁰=(1,1)`, `w⁰=3`, `p¹=(2,1)`; `(q,n)=(tp,tm)` in the axiom | `x⁰=(1,2)`, income `4`, `x¹=(2/3,8/3)`, product `−1/3`. Homogeneity: unequal values give `tm < tm`. `(pS)ⱼ = −xⱼ + xⱼ·1 = 0` | route sound without differentiability elsewhere or sign of demand | none |
| Tau Ceti definitions used (`budgetSet`, `LocallyNonsatiated`, `marshallianDemand`, `slutskyMatrix`, `slutskyMatrix_mulVec`, `slutskyMatrix_zero_of_not_differentiableAt`) | read at the pin against the README's descriptions | `{x | 0 ≤ x ∧ p ⬝ᵥ x ≤ m}`; `dist z x < ε` (sup metric); `IsMaxOn u (budgetSet p m)`; `fderiv` of `Function.uncurry x` at `(Pi.single j 1, 0)` and `(0, 1)` | as the README states; `mulVec` needs `Fintype`, the matrix `DecidableEq` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Layer 2, Layer 3, Scope | ConsumerTheoryDuality 1.1, 1.2, 5.1 | on main | yes: budget sets and local nonsatiation, Marshallian demand, the Slutsky matrix | consumed through Tau Ceti's declarations, which exist at the pin |
| Summary, Scope | ConsumerTheoryDuality 5.2 | on main | yes: symmetric, `w ⬝ᵥ S w ≤ 0`, `S p = 0` at `(p, e(p, ū))` by concavity of `e` | not used as an input; its scope excludes revealed preference |
| Conventions, Scope | UtilityRepresentationTheorems, conventions | open pull request adding the roadmap | yes: `Std.Total R` and `IsTrans α R`, unbundled | convention only, no supplier edge |
| Scope | SocialChoice 1.1 | open pull request adding the roadmap | yes: `WeakPref` with field `rel` | comparison only |
| Scope | ConvexAnalysisAndDuality 4.4 | on main | yes: Rockafellar's cyclic monotonicity theorem | boundary only |

- Downstream use: Afriat's theorem, 9 clauses: finite `ι` → `[Finite ι]`; `ℓ ≥ 1` → `hℓ`; `p ≫ 0` → `hp`; `x ≥ 0` → `hx`; rationalization → 2.1 over Tau Ceti `marshallianDemand`; local nonsatiation → Tau Ceti `LocallyNonsatiated`; GARP → 2.1; Afriat inequalities → 2.1; continuous, concave, strictly increasing → Mathlib `Continuous`, `ConcaveOn`, `StrictMono`.
- Downstream use: Samuelson's theorem, 6 clauses: demand function → Conventions; weak axiom → 3.1; budget exhaustion → hypothesis `hbe`; `p ≫ 0`, `m > 0` → `hp`, `hm`; Slutsky matrix → Tau Ceti `slutskyMatrix`; the three conclusions → Mathlib `dotProduct`, `Matrix.mulVec`, `Matrix.vecMul`.
- Source locators checked against the text: 14 in Border's choice notes (BorderChoice lines 232–235, 246–249, 267–275, 308, 413–417, 425–429, 437–446, 485–488, 580–584, 1013–1014; printed pages 6, 7, 8, 10, 11, 12, 15, 26), 6 in Border's Slutsky note (BorderWARP lines 16–36, 63–83, 88–140; pages 1–3), 6 in Varian (Varian lines 38–45, 65–67, 182–200; pages 2, 3, 7). About 12 in Fostel–Scarf–Todd not checked.
- Library declarations opened at the pin: the six Tau Ceti declarations above (`TauCeti/ConsumerTheoryDuality/Budget.lean`, `Marshallian.lean`, `Slutsky.lean`), `TauCeti.isCyclicallyMonotone_pairingCost_iff_exists_fenchelConjugate` (`TauCeti/MeasureTheory/OptimalTransport/CTransform/Rockafellar.lean`), and 27 Mathlib names of the contracts in the files given (one file wrong, N01). Neither library declares a revealed preference relation, GARP, the Afriat inequalities or a weak axiom.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates; `sorry` is the only warning, on `afriat_tfae` and `slutskyMatrix_negSemidef_of_warp`. Elaborated types of the declarations compared with the README: no binder lost, same generality. No `set_option`, no sorried data.
- One-tactic probe: neither sorried theorem closes with `rfl`, `simp`, `infer_instance` or `simp` with the four definitions unfolded. Both README headlines are stated; neither is a stand-in.
- Pull request text read against the head: title and description agree with it (new roadmap, 2 sorried targets, 2 proved theorems, 10 definitions, the three imports, Tau Ceti as supplier of the definitions).
- Overlap check: read ConsumerTheoryDuality, GeneralEquilibriumTheory, UtilityRepresentationTheorems, SocialChoice; budget sets, local nonsatiation, Marshallian demand and the Slutsky matrix are owned by ConsumerTheoryDuality and used here through Tau Ceti; total preorders as plain relations by UtilityRepresentationTheorems; revealed preference, Afriat's theorem and the weak axiom are stated by no other roadmap, and ConsumerTheoryDuality lists them as outside its scope.

Source independence: 15 passages compared with 3 sources (Border's two notes, Varian), none shared beyond formulas; largest share Border's choice notes, 14 of about 38 locators; contents compared with its sections: independent (Layer 1 draws on its sections 5, 6, 8 and 12 only; Layers 2 and 3 rest on other texts). The Fostel–Scarf–Todd text (about 12 locators) could not be read.

Research link: Afriat's theorem and GARP are the basis of the empirical revealed-preference literature surveyed by Varian (2006); Border attributes 1.2 to Richter (1966) and the argument of 3.2 to Samuelson and to Kihlstrom, Mas-Colell and Sonnenschein (1976). Rests on the README's references and on Varian's and Border's texts.

## Not verifiable

- Fostel, Scarf and Todd, *Two New Proofs of Afriat's Theorem* (Cowles Foundation Discussion Paper 1415; *Economic Theory* 24, 2004): the published version resolves only to a paywalled page and no copy from an accepted place was found, so its locators in 2.1 and 2.2 (Definition 1, p. 2; the inequalities and Theorem 1, p. 3; Claims 1 and 2, pp. 4–5; the formulas of p. 6; the technical report's Theorem 1) were not read. The four-condition statement was read in Varian, Theorem 1, p. 7, and the route attributed to the paper was recomputed by hand and is sound.

## Source issues

- **Error** in Varian, *Revealed Preference* (2006, author's copy) at Definition 2, p. 2: the source says that direct revelation of one observed bundle over another excludes the reverse, with no distinctness clause; it should require the two bundles to differ, since every bundle is directly revealed preferred to itself; affects nothing.
- **Error** in Varian, *Revealed Preference* (2006, author's copy) at Definition 3, p. 3: the source says that revelation of one observed bundle over another gives a strict cost inequality, with no distinctness clause; it should require the two bundles to differ, as each is revealed preferred to itself; affects nothing.
- **Misprint** in Varian, *Revealed Preference* (2006, author's copy) at Theorem 1, condition 3, p. 7: the source says the inequalities hold with a run of garbled letters after them; it should read "for all s, t"; affects nothing.

## For the human reviewers

- **Scope.** The subject is economic theory (topic `math.OC`). The sources are two sets of lecture notes (Border), a survey (Varian) and a discussion paper; the References say the primary articles (Richter 1966, Afriat 1967, Samuelson 1938) were not consulted.
- **Licence.** The Fostel–Scarf–Todd text is cited from the Cowles Foundation's site, a host that could not be classified; the published version is paywalled. Varian's survey is cited from a page whose address carries only the author's given name; a previously held copy was read.
- **Not tested.** Wording and arrangement were not compared with Fostel–Scarf–Todd (about 12 of 38 locators, the second largest share); the largest, Border's choice notes, was read at every locator.
- **Form of the acceptance file.** `Suggested.lean` now contains two complete proofs (about 75 lines, lines 64–152) beside its two sorried targets; whether proved theorems belong in that file or in Tau Ceti is a project decision (see C01).
