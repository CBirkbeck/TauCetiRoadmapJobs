# Review of KleinianGroups (pull request #4172 at 5efe96e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f141f54`. The one changed line, Layer 3's dependency on AdelicAlgebraicGroups §3.4 for §3.2, is correct: that section at this head still proves the discreteness that `isDiscrete_bianchi` specialises, it no longer lists this roadmap among its needs, and the dependency check finds no cycle. There is no finding; there are two small corrections (one on a consumer note the change makes out of date, one on untouched text) and two format notes, none blocking. The licence of the cited prior formalization is left to the human reviewers.

## C01 — The README still lists AdelicAlgebraicGroups as a downstream consumer of §3.2, which the changed line makes its supplier

A reader of Downstream consumers (lines 643–644, "**AdelicAlgebraicGroups** cites `isDiscrete_bianchi` (§3.2) as its imaginary-quadratic application of AA.3.4") and of the overview (line 28, "AdelicAlgebraicGroups and ArithmeticLocallySymmetricSpaces cite its Bianchi discreteness") takes supply to run from this roadmap to AdelicAlgebraicGroups. The changed Dependencies line runs it the other way, and AdelicAlgebraicGroups agrees: at this head its §3.4 item keeps the mention of `isDiscrete_bianchi` outside its *Needs:* sentence (§1.3, §1.5, §1.2), and its own Downstream consumers table lists KleinianGroups as the consumer, saying that the adapter "consumes AA.3.4". So each README lists the other as a consumer of the same theorem.

Would you reword the bullet, for instance "**AdelicAlgebraicGroups** §3.4 names `isDiscrete_bianchi` (§3.2) as the imaginary-quadratic case of its discreteness theorem, which §3.2 consumes", or move it out of Downstream consumers? Line 28 would then say that ArithmeticLocallySymmetricSpaces cites the proper action and AdelicAlgebraicGroups supplies the discreteness.

## C02 — Untouched text: README, How to read the build (line 36) and Scope and ownership (lines 657–658), still say this roadmap builds and owns Dirichlet domains

"Layer 2 builds Dirichlet domains" and the scope item "fundamental domains, Dirichlet domains and covolume for subgroups of `PSL(2, ℂ)`" contradict §2.1 (lines 263–267), where the domain and its fundamental-domain theorem are Tau Ceti's `TauCeti.dirichletDomain` and `TauCeti.isFundamentalDomain_dirichletDomain` and "Neither is planned again here". On paper the object has two owners. This is the previous review's correction, left in text the present change does not touch; a separate pull request could write "Layer 2 proves that equidistant sets in `ℍ³` are null and applies Tau Ceti's Dirichlet-domain theorem", and in the scope list "the nullity of equidistant sets and the Dirichlet fundamental domain of a discrete subgroup (the Dirichlet domain itself is Tau Ceti's)".

## N01 — Layer 3 now cites AdelicAlgebraicGroups §3.4 in two forms

The Dependencies line (line 422) says "AdelicAlgebraicGroups §3.4", while §3.2 (line 332), Downstream consumers (line 644), Scope and ownership (line 682) and the contract heading and text (lines 776, 781) say "AA.3.4". Using one form would let a reader, and the dependency tools, match them. The open revision that cites sections by ids that resolve converts lines 332 and 644 but leaves 682 and 776–781.

## N02 — Untouched text: README §§1.2 and 3.5 (lines 213–214, 389–390) cite Elstrodt–Grunewald–Mennicke by chapter only

"Chapter 1" for the classification by trace and "Chapter 7" for the Bianchi domains; a section or theorem number with its printed page would let a reader check the two statements. Unchanged since the previous review.

## Previous findings

- C01 (the guide and the scope say this roadmap builds and owns Dirichlet domains): not repaired; line 36 still reads "Layer 2 builds Dirichlet domains" and line 657 lists "Dirichlet domains". Untouched text, so C02 here.
- N01 (Elstrodt–Grunewald–Mennicke by chapter only): not repaired; "Chapter 1" (line 214) and "Chapter 7" (line 390). Untouched text, so N02 here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.2 `isDiscrete_bianchi` (cited by the changed line; sampled) | `ℚ(i)`; `ℚ(ω)`; `F = ℚ`; `ℚ(√2)` real; the centre `±1` | `ℤ[i]`, `ℤ[ω]` are lattices in `ℂ`, so entries are separated; `ℚ` is not totally complex; `(1 b; 0 1)`, `b = (√2−1)⁵ ≈ 0.0122 → 1`; `SL → PSL` is 2-to-1 | true; Lean hypotheses (`IsTotallyComplex`, `finrank = 2`) match the README | none |
| AdelicAlgebraicGroups §3.4, *arithmetic subgroups attached to a level* (the supplier) | `x = 1`, `U = ∏_v SL₂(𝒪_v)`; its *Needs:* at this head | `G(F) ∩ U = SL₂(𝒪_F)`; image in `G(F_∞) = SL₂(ℂ)` discrete for compact `U`; *Needs:* §1.3; §1.5; §1.2, no KleinianGroups | supplies §3.2; no cycle | none |
| One-tactic probe, `isDiscrete_bianchi` | `infer_instance`; `simp [bianchi]` | instance synthesis fails; `simp` leaves `DiscreteTopology` of the range | asks for real work | none |
| §4.6 Humbert (headline) | `d_F = −4`, `−3` | `8ζ(2)G/(4π²) = 0.305322 = G/3`; `3√3ζ(2)L/(4π²) = 0.169157 = √3L/8` | agrees with §4.3 | none |
| §4.4 manifold volumes (headline) | indices `60`, `168` | `60·0.305322 = 18.3193 = 20G`; `168·0.169157 = 28.4184 = 21√3L` | true | none |
| §3.3 torsion (headline) | `(1, 1+i; −1+i, −1)` at `(1+i)`; norms of `2+i`, `3+ω` | `det = −1+2 = 1`, trace `0`; norms `5`, `7`, prime to `6` | hypotheses needed and met | none |
| §5.3 worked bound | ratio `20G/(21√3L)` | `0.6446293`, between `78/121 = 0.6446281` and `595/923 = 0.6446371`; `595·121 − 78·923 = 1` | true | none |
| C01: consumer note | this README line 643 against AdelicAlgebraicGroups' consumer table | this README: AA consumes §3.2; AA: KleinianGroups consumes AA §3.4 | contradictory direction | reword (C01) |
| C02: Dirichlet ownership | lines 36, 657 against §2.1 and the pin | Tau Ceti `dirichletDomain` and `isFundamentalDomain_dirichletDomain` exist; §2.1 plans neither | two owners on paper | untouched |

- Change reviewed: the one line of Layer 3's Dependencies; affected text read: §3.2, Downstream consumers, the overview, Scope and ownership and the AdelicAlgebraicGroups contract, all citing AdelicAlgebraicGroups §3.4.
- Source locators checked: none in the changed text; §3.2 carries no locator and was checked against its supplier section at this head and on `main`. The other sampled targets lie in text the change does not affect.
- Library declarations opened at the pin: Tau Ceti `MeasureTheory/Group/DirichletDomain/Basic.lean`, `dirichletDomain` (line 79) and `isFundamentalDomain_dirichletDomain` (line 299).
- Cross-roadmap citations resolved: AdelicAlgebraicGroups §3.4 and its consumer adapter at this head; `Reduction.levelArithmetic` (line 333), which the citation lookup did not find in the pinned libraries, is `def levelArithmetic` in AdelicAlgebraicGroups' `Suggested.lean`.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 45 `sorry` warnings and nothing else; one `import Mathlib` plus nine Tau Ceti modules, no `set_option`. `#check @isDiscrete_bianchi` agrees with §3.2.
- Automatic checks: all passed. Record: the README at `f141f54` and at this head have the same six layers and headings; nothing removed or renumbered. No change outside the pull request's own folders.
- Other open pull requests changing this roadmap: three carry this same line; two (citing sections by resolvable ids; dividing the goals' large layers) make the same change to line 422 and convert other `AA.` citations; all merge cleanly with this one.

Overlap check: read FuchsianOrbifolds, ArithmeticFuchsianGroups, BallQuotientsAndComplexHyperbolicLattices; the first two put Kleinian groups outside their scope, the third names none of these objects; nothing shared.

Source independence: changed passages only; the one changed line carries no source text, so 0 passages compared; largest share Elstrodt–Grunewald–Mennicke, 2 of 6 claim-level locators, whose text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: §4.6 is Humbert's volume formula (Humbert 1919), reached by the Tamagawa route of Borel 1981; Layer 5 states question 23 of Thurston 1982 (p. 380), with Neumann–Yang 1999 for why it is arithmetic. Rests on the README's motivation and References.

## Not verifiable

- None for the changed text. Elstrodt–Grunewald–Mennicke, Maclachlan–Reid and Ratcliffe remain paywalled and were not opened (untouched text).

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section of `TauCetiRoadmap/KleinianGroups/README.md` says the domains, indices, integration route and ratio bound were first formalized in the repository `t4v1/thurston23`; its licence, and how far `Suggested.lean` is adapted from it, were not checked.
- **Not tested.** Elstrodt–Grunewald–Mennicke has the largest share of the locators (2 of 6); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
