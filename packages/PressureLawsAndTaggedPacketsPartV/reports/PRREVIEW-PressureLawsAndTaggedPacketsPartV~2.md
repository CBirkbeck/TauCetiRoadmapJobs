# Review of PressureLawsAndTaggedPacketsPartV (pull request #8425 at 89e6608)
**Verdict:** accepted

**Summary.** Accepted: there are no findings, so this folder is ready for a human's final approval. The head is the one the previous review read, so its three small corrections and its format note are all still open; none blocks. I rechecked all nine sections against the library, the manuscript and Tao's paper, recomputed every numeric Check, and add two small corrections of my own: a dropped clause in the comparison with the manuscript and an incomplete consumer line.

## C01 — Previous C01, not repaired: two open pull requests each add a section 1.4 to Layer 1 of EntropyAndSourceCoding

This pull request adds "1.4 Entropy of products of independent labels in groups"; pull request #7099 adds "1.4 The equality case of relabelling". Whichever merges second renumbers its section to 1.5.

If that is this one, the citations of EntropyAndSourceCoding §1.4 in `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md` change with it: lines 118, 122, 460, 466 and 515.

## C02 — Previous C02, not repaired: the README cites "statements (i) and (ii)" of EntropyAndSourceCoding §1.4, which carries no such labels

The added section has two unlabelled "Prove" bullets, and its own Route and Checks say "the first statement" and "the second statement". The labels are used at lines 122 and 515 of the README.

Either label the two bullets (i) and (ii) in the addition, or write "the first and second statements" at those two lines.

## C03 — Previous C03, not repaired: the description says the Lean "states only real-bodied definitions and theorems", but `Suggested.lean` declares nothing

The file holds an import, a docstring and an empty namespace; the docstring says that none of the three headline theorems is statable at the pins.

Replace the clause in the description by: "`Suggested.lean` states no declaration: none of the three headline theorems is statable at the pins, and its docstring names what each one lacks."

## C04 — The comparison with the manuscript dropped a true clause of the filed text on rows

The filed text, §9 of board issue 40909, says in its comparison that a row's output of order m is congruent to a^m times the output of order 0 whenever the input x is congruent to a·p. The README's bullet on orders (line 425) keeps the tokens and the filler but not this clause, and no earlier report records dropping it.

The clause is true in the library: OAI26lib Sharp/Gate/Crown.lean, `Row.specialize`, concludes `h.Like (out m) (a^m • out 0)` from `h.Like x (a • p)`. It is commentary, not a statement to prove, so nothing rests on it; restore it to the bullet, since it is what explains why one row serves every order.

## C05 — The consumer line for PressureLawsAndTaggedPacketsPartVI omits its use of 3.6(a)

Line 437 lists 2.3, 2.4, 4.8, 4.8(b) and 2.3(f). PressureLawsAndTaggedPacketsPartVI (pull request #8419) also cites §3.6(a) twice, for the still functions of a hue, whose subalgebra it leaves to PressureLawsAndTaggedPacketsPartX.

Add "and 3.6(a) for the still functions of a hue" to the line.

## N01 — Previous N01, not repaired: the added section 1.4 of EntropyAndSourceCoding cites Tao's paper and `ProbabilityTheory.IndepFun`, and neither is in that roadmap's lists

Its References has no entry for the paper, which appears only inline in the section. Its From Mathlib contract for `Mathlib/Probability/Independence/Basic.lean` lists `ProbabilityTheory.iIndepFun` and `ProbabilityTheory.IndepFun.comp` but not `ProbabilityTheory.IndepFun`, which the section's Needs line and both added theorems use. Add one line to each list.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 decks | library Deck, push, retime, prod, point, map, flip | support finite and nonempty; add_prod and support_add as stated | matches OAI26lib Flow/Deck.lean | none |
| 1.2(e) Ruzsa, headline | library `ruzsa_map`; x = 0; φ = 0 with b = 0 | x.ent + (z.map f + b).ent ≤ (x + z).ent + ((x.map f).flip + b).ent; degenerate cases reduce to subadditivity and monotonicity | true, matches | none |
| 1.2(e) first corollary | (Y, X, Z) as (x, z, w), φ = id | gives H(Y) + H(X − Z) ≤ H(X − Y) + H(Y − Z), the Shannon form of Tao10 (16) | agrees with PartXI §3.8(a) | none |
| 1.2(g) joint deck | φ = id | reduces to e(A+B) + e(C) ≤ e(A+C) + e(B−C) for (A, B) independent of C | equals OAI26RHE p. 216 | none |
| 1.2(g) route | σ(s, t) = (s, t − φs) on (x + p₁, φx′ + p₂) form | coordinates become x + p₁ and p₂ − φx; σ additive and bijective | correct | none |
| 1.2(f) defect, fusion | x against flip x; φ ⊕ ψ after the diagonal | ent(x + flip x) ≤ ent x + 2δ; excess ≤ 3δ; composite is φ − ψ | true | none |
| 2.3 point action | all action laws; cuts at c > 0, c < 0 | cut_n(c) = id for c > 0, 0 for c < 0; only rate 0 | laws hold, Check true | none |
| 2.3 tilt flip | tilt with vector (c, 1), sites | site of the flipped tilt agrees with library `tilt_flip` | sign correct | none |
| 2.4 rules | pair rule c = 0; batch n = 3 | 2/e = 0.7358; 3 ≤ e^1.1 = 3.0042; 3e^−2 = 0.40601 ≤ e^−0.9 = 0.40657; e^32 ≈ 7.9·10^13 | Checks true | none |
| 2.5 germ stage, headline | library `lens`, `ultra`; opposite and equal offsets | ultra = Ultrafilter.of atTop; high-cut sum and ceiling hold; equal offsets break the sum | matches; offsets needed | none |
| 3.6 stations, steps | library Station, Step, upgrade | five Step clauses incl. the clear clause; refl, mono, trans as stated | matches | none |
| 3.7(a) fees | t = 1, −10, −T | fee(1) = 0.853553; fee(−10) = 0.0024814; fee(−T) ≤ 1/T | true | none |
| 3.7(b) compact cost | T = e^(32g), g ≥ 1 | e^(−32g)(g + 2) ≤ e^(−g) | true | none |
| 3.7(b) split cost | g = 1, t = 0 | log 5961 = 8.692994, log 5967 = 8.694000; total 0.000503 ≤ 0.0036475 ≤ e^−1 | true | none |
| 3.7(e) ConsoleSupply | library `supply`, `runs` | proved under [Angular P] [Grading P]; ConsoleSupply stated with Laws | matches | none |
| 4.8(b) digits | H = 1, 2; threshold k | κ₀ = 1.22795, D = 3.14904; D = 5.5975; 4 + 2√2 = 6.828427, first exceeded at k = 35 | Check true, k ≥ 35 exact | none |
| 4.8(c) layouts | equal-cost pair; tint on lanes | strict clause fails at equal costs; tint ϖ only on lanes j ≥ m | Checks true | none |
| 4.9 gate step, headline | library GateStep, `transmission`, `gates` | GateStep asks IsGalois F; transmission concludes for every number field F | matches (a)–(c) | none |
| EntropyAndSourceCoding §1.4, first | ℤ/2, X = Z a fair bit, W trivial | 2 log 2 on the left against log 2: fails without independence | true as stated; route correct | none |
| EntropyAndSourceCoding §1.4, second | ℤ/2, B = Y against independent bits | 2 log 2 against log 2 when dependent; equality when independent | true as stated; route correct | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, pull request #7656 | yes: flows, contexts, desks with finite nonempty symbol sets | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6–1.8 | yes | yes: reads, tests, flow laws | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, pull request #8422 | yes: opening definitions and clauses (a)–(f) | |
| 1.2 | EntropyAndSourceCoding §1.4 | yes, this pull request | yes, for comparison only | labels: C02 |
| 2.3 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes | yes: scenes, cuts and their laws | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, pull request #8408 | yes: tripods datum on a set J, both clauses | |
| 2.5 | SaturationAndQuantifierElimination §0.4 | yes | yes: ultraproducts, for comparison | |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2, 2.9 | yes | yes: incl. Upgrade | |
| 3.6 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, pull request #8338 | yes: (d)(ii) interpolation, (d)(iii) separation | |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3, 2.4 | yes | yes: Grading, Angular | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9, 2.10 | yes | yes: Scale, Fit, Cube, designs | |
| 4.8, 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7, 4.10 | yes, pull request #8415 | yes: prism statement; layer structures, strictness, Local | |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 | yes | yes: Engines over Galois totally complex K with κ : K → F | |
| Conventions | PressureLawsAndTaggedPackets §§2.11, 5.8 | yes | yes: Destruction and its Needs agree with the README's line | |
| EntropyAndSourceCoding §1.4 | ProbabilisticAndMetricNumberTheory §§5.1a, 5.2 | yes, main | yes: chain rule, nonnegative mutual information | |

- Previous review: 4 remarks (C01–C03, N01), 0 repaired; the head is unchanged, and each still holds as written above.
- Locators checked: OAI26RHE 3.4.26.1 to 3.6.16 at printed pp. 214–282, each at the page the README gives; Tao10 Theorem 1.10 (16) on p. 5 (Tao10 lines 218–221) and its proof on pp. 8–9.
- OAI26lib at 25d68c0: the files of all nine sections opened and compared declaration by declaration, from Flow/Deck.lean to Sharp/Gates.lean.
- Library declarations: 13 pinned Mathlib and Tau Ceti names confirmed, among them `Filter.Germ.const_inj`, `Ultrafilter.of_le`, `IsLocalizedModule.eq_zero_iff` and Tau Ceti `Filter.Germ.algebra`.
- Automatic checks: all pass; the dependency check reports 0 problems and the section check 0 findings. `Suggested.lean` elaborates silently; EntropyAndSourceCoding's elaborates with `sorry` warnings only.
- Import claims of the comparison: read over 107 and 89 library modules for the two closures; they hold on every module read (six unread, below). The claims on Sharp/Gates.lean, MNP.lean and Fees.lean hold.
- Filed text: 9 sections compared (§§1–9 of board issue 40909, with its preamble and end goal); departures: none. Two earlier recorded corrections (the route of 1.2(a)–(b), the imports sentence) are right; C04 concerns commentary.
- The diff touches only the roadmap folder and EntropyAndSourceCoding, where it appends one section and two theorems.

Downstream use: 4.9(b), the gate step, 6 clauses: prism statement → PressureLawsAndTaggedPacketsPartIII §3.7; Local → PartIII §4.10; DigitSupply → 4.8(b); Layouts → 4.8(c); F Galois, scene, tripods → Mathlib `IsGalois`, PressureLawsAndTaggedPackets §1.1, 2.3(a); Laws, Engines → PressureLawsAndTaggedPackets §§2.5, 2.10. Not statable at the pins.

Downstream use: 1.2(e), 4 clauses: flow with its laws → PressureLawsAndTaggedPackets §§1.7, 1.8; decks, map, flip, sum → 1.1; ent → 1.2(a); homomorphism → Mathlib `AddMonoidHom`. Not statable at the pins.

Downstream use: 2.5(c), 5 clauses: action → 2.3(b); tripods datum → 2.3(a); partitions → 2.5(b); ultrafilter and germs → Mathlib `Ultrafilter.of`, `Filter.Germ`, Tau Ceti `Filter.Germ.algebra`; stage → 2.3(d). Not statable at the pins.

Overlap check: I read PressureLawsAndTaggedPacketsPartVI, PartIX, PartIV, PartXII, PartXI and PressureLawsAndTaggedPackets at their open heads. Stages, ports, games and digits are owned here and cited by Parts VI and IX; the Ruzsa inequality for combine is stated by PartXI §3.8(a) and PartXII §0.8(a) as that one case, the deck form being owned here; flows and their calculus are owned by PressureLawsAndTaggedPackets and PartIV. The one overlap is C01.

Source independence: the statements and routes of all nine sections were compared with OAI26RHE pp. 214–216 and 242–257, with the docstrings of the OAI26lib files read, and with Tao10 Theorem 1.10; no wording is shared beyond forced formulas. Most locators are OAI26lib's. The four layers follow neither the manuscript's 3.6.x order nor the library's folders; the Needs lines fix their order.

Research link: 4.9(b) is the library's form of the order-raising step of OAI26RHE 3.6.3–3.6.8 (OpenAI, 2026), which Parts XI and XII carry toward zeros and ranks of elliptic L-functions; 1.2(e) is the flow analogue of Ruzsa's entropy triangle inequality (Tao, 2010, Theorem 1.10). This rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: openai/math at 25d68c0 (unrefereed) carries all three headlines (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean `lens`, Sharp/Gates.lean `gates`, each opened). Field: number theory. No cited author (OpenAI; Tao) matches the pull request's author.

## Not verifiable

- The import-closure claim for Sharp/Test/Transmission.lean and Sharp/Realize/Console.lean, in full. Six modules of those closures were not available to me (Analytic/RMS.lean, Analytic/Shuffle.lean, Cash.lean, Cash/L.lean, and OAI's MultiplicationBounds.lean and TensorProduct/Induction.lean), so I could not read their imports.
- Tao10 in its published form (Combin. Probab. Comput. 19, 2010). I read arXiv v5, whose numbering the README uses.

## Source issues

- **Misprint** in Tao10 at (12), p. 4 (Tao10 line 178): the source says "Rusza distance"; it should be "Ruzsa distance"; affects nothing.
- **Misprint** in Tao10 at the paragraph after Theorem 1.10, p. 5 (Tao10 line 228): the source says "comparision"; it should be "comparison"; affects nothing.

## For the human reviewers

- none
