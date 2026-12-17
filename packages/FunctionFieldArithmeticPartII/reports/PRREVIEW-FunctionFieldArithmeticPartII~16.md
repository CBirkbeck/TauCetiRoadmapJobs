# Review of FunctionFieldArithmeticPartII (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `4600424`. The change adds one sentence to §10.14 and updates three pointers (the §10.14 *Needs* line, the Layer 10 Dependencies and the FunctionFieldArithmetic supplier note), all naming FunctionFieldArithmetic §4.11 as the section that defines the quadratic idele character; this review checked those four passages, §4.11 as it stands at this head, and the later Layer 10 sections that use η. The identification is correct: `F′ = k(X′)` is a separable quadratic field (p odd, X′ geometrically connected), which §4.11 covers, and on the double cover s² = t over 𝔽₃ the split, inert and ramified-unit values of §10.14 multiply to 1 on the principal ideles t, t+1 and t−1, as §4.11's reciprocity requires. There are no findings; there are four small corrections (one in affected text, three titled `Untouched text:` for a separate pull request) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — §10.17 still credits η_(F′/F) to FunctionFieldArithmetic §0.1, which does not construct it

The opening paragraph of §10.17 (README line 9168) says "FunctionFieldArithmetic §0.1’s arithmetic reciprocity gives η_(F′/F)". A reader who follows the pointer finds the degree conventions and constant-field reciprocity only: §0.1, item 2, gives the image of an idele class in `Gal(𝔽_{q^r}F/F)`, which says nothing about a ramified double cover. With this change §10.14, which §10.17 builds on, names FunctionFieldArithmetic §4.11 as the owner of the character, so the two sections now point to different places for one object. Nothing is unowned (the *Needs* line of §10.17 lists FunctionFieldArithmetic §§2–4). A wording that would agree with §10.14: "FunctionFieldArithmetic §4.11 gives η_(F′/F):F×\A_F×→{±1}, in the arithmetic normalisation of §0.1, …".

## C02 — Untouched text: five supplier gaps inherited from main

Five statements are still asked of suppliers instead of being stated: `coherent-site-universe-lifts` and `invertible-sheaf-universe-lifts` in §2.9 (README lines 2610 and 2627), `finite-diagonalizable-coarse` in §2.13 and the Layer 2 Dependencies (lines 2698 and 2751), `zero-dimensional-dm-residual-gerbes` in §5.23 (line 7298) and `normal-proper-hyperplane-covers` in §8.0 (line 8197), with the five "What … must provide" lines under Exact supplier contracts (lines 9496–9540). They were on `main` before this change. The repair, for a separate pull request: state each as a new section at the end of the supplier layer it names (SchemeAndStackFoundations §§1.18, 1.20, 1.23; AlgebraicVectorBundles L0A–L0B; the run of EtaleCohomologyFoundations §F.0.2) and cite that section, or state it here if it is special to this roadmap.

## C03 — Untouched text: about 500 locators carry line numbers of a text extraction

Source locators throughout the README give a line number beside the theorem and page, for example the source line of §10.14 (README line 9118), "line 7896 — A.3.4, p. 525". A reader holding the Annals paper cannot use the line number; the section and printed page that follow it are the locator (Proposition A.12 is on printed p. 525). The repair, for a separate pull request: delete "line N" from each locator and keep what it already carries.

## C04 — Untouched text: two Tau Ceti names in the *Needs* line of §3.157 do not exist at the pin

The *Needs* line of §3.157 (README line 5941) names `TauCeti.AlgHom.instGroup` and `TauCeti.AlgHom.convInv_apply`. Neither is declared in the pinned Tau Ceti, and no `convInv_apply` exists in the pinned Mathlib. The pinned `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean` declares the convolution inverse and the group structure as the instances `AlgHom.convInvOfSemiring` and `AlgHom.convGroupOfSemiring`; naming those two would let a reader find them.

## N01 — In the FunctionFieldArithmetic supplier note the letter E has two meanings

The paragraph writes η_(E/F) for the quadratic étale algebra E and, three sentences on, E(b) for the divisor of §4.8. Writing η_(F′/F) there, as §10.14 does, would avoid the clash.

## Verified sound

Earlier review of this head: no findings to repair; its small corrections and format note stand at this unchanged head and are restated above.

| statement | instances tried | this roadmap | supplier or source | result |
|---|---|---|---|---|
| §10.14: η is §4.11's η_(F′/F); split and inert values | s²=t over 𝔽₃, R={0,∞}; x=1, x=−1 | η(π_1⁻¹)=+1; η(π_(−1)⁻¹)=−1 (−1 a nonsquare mod 3) | §4.11 Check for F(√t): η(ϖ)=1 iff c is a square; c=1: +1, c=2: −1 | agree |
| §10.14 against §4.11's triviality on F^× | principal ideles t, t+1, t−1 | t: (−1)·(−1) at 0, ∞; t+1: (+1)(−1)(−1) at 0, ∞, x=−1; t−1: (−1)(−1)(+1) at 0, ∞, x=1 | each product is 1 | agree |
| §10.14 Check 2: degree-two points | t²−t−1 (irreducible: values −1, −1, 1), t²+1 | N(t)=t⁴=−1: nonsquare in 𝔽₉, inert, −1; N(t)=1: square, split, +1 | squares of 𝔽₉^× are the elements with t⁴=1 | agree |
| §10.14 Check 3: ramified units | residues −1 and 1 at t=0, q=3 | −1 and +1 | §4.11 Check: −1 a norm iff a square, value (−1)^((q−1)/2)=−1; ClassicalArithmeticCompletion §1.14 tame formula at n=2: u^(±(q−1)/2) | agree |
| η kills H at x∈R | tame ramified quadratic, unit u | residue of N(u) is ū²; square-residue unit is a square, hence a norm | kernel of §4.11's η_v is the norm group (ClassFieldTheory §7.2) | agree |
| §10.14 with R empty | ν étale | Q=I_F/(F^×·∏O_x^×)=Pic(X) | §4.11: unramified everywhere, a character of Pic(X) | agree |
| constant cover X⊗𝔽_(q²) | excluded input | X′ not geometrically connected | §4.11 Check: η=(−1)^deg | excluded by hypothesis; consistent |
| §4.11's hypothesis against the use | F′=k(X′), p≠2 | separable quadratic field | §4.11: E a separable quadratic field or F×F | covered |
| π against π⁻¹ | x=−1 | η(π⁻¹)=−1 | η(π)=−1, values in ±1 | no conflict |
| supplier note: trivial on principal ideles, +1 split, −1 inert | §4.11, quadratic-character paragraph | as stated | "trivial on Fˣ"; η(ϖ_v)=1 split, −1 inert | agree |
| YZ19 locator of §10.14 | A.3.4 and proof of Proposition A.12, printed p. 525 (YZ19 lines 7880–7916) | F′=k(X′); η(ϖ_x⁻¹)=±1 at split, inert x in X−R | character on F^×\A^×/O^×_√R with exactly these values | supports |
| §10.17 pointer (affected) | FunctionFieldArithmetic §0.1 item 2 | "§0.1’s arithmetic reciprocity gives η_(F′/F)" | §0.1: constant-field reciprocity φ^(deg a) only | C01 |
| `rootChartComparison_injective_iff` | A=ℤ, n=2, f=2, f=0; n=1 | Θ(tⁱ⊗tʲ)=hⁱ⊗tⁱ⁺ʲ: 1⊗1, h⊗t, 1⊗t, f·(h⊗1); a monomial matrix with entries 1, 1, 1, f | f=2 injective, f=0 kills t⊗t; n=1 Θ is the identity of A | agree |
| `rootChartComparison_surjective_iff` | A=ℤ, n=2, f=2, f=−1 | image is spanned by 1⊗1, h⊗t, 1⊗t, f·(h⊗1) | h⊗1 in the image iff f is a unit: no for 2, yes for −1 | agree |
| `rootChartCoaction_eq_includeRight_iff` | n=2, b=b₀+b₁t, A=ℤ and A=𝔽₂ | δ(b)−1⊗b=b₁·(h−1)⊗t | zero iff b₁=0, also in characteristic 2 since h≠1 | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.14 | ClassicalArithmeticCompletion §1.14 | yes, main | yes: tame formula and the n=2 norm criterion, local fields containing μ_n | on main already |
| §10.14 | FunctionFieldArithmetic §0.1 | yes | yes: arithmetic normalisation of reciprocity | |
| §10.14 | FunctionFieldArithmetic §§2–4 | yes | yes: ideles (§2.1), local Artin and norm quotients (§§4.1–4.2, 4.5) | |
| §10.14 | FunctionFieldArithmetic §4.11 | yes, this head and main's tip | yes: η_(E/F) for quadratic étale E, trivial on F^×, ±1 at split and inert places, kernel N(C_E) | added by the pull request |
| Layer 10 Dependencies | SchemeAndStackFoundations §3.5 | yes, main | yes | on main already |
| Layer 10 Dependencies | FunctionFieldArithmetic §§0.1, 4.1–4.2, 4.5, 4.8–4.11 | yes | yes | 4.11 new |
| Layer 10 Dependencies | ClassicalArithmeticCompletion §1.14 | yes | yes | |
| supplier note | FunctionFieldArithmetic §2.1, §§0.1, 4.1–4.2, 4.5, §§4.5–4.10, §4.8 | yes | yes | on main already |
| supplier note | FunctionFieldArithmetic §4.11 | yes | yes: the three properties quoted | new |

- Source locators checked against the text: 1 (YZ19 A.3.4 and Proposition A.12, printed p. 525). None of the 15 seeded sample targets lies in the changed or affected passages, so none was checked in this review of the change.
- Record check: the README has the same 10 layers at the merge base and at this head; no heading removed, retitled or added; `Suggested.lean` unchanged.
- Library declarations opened: `AlgHom.convInvOfSemiring`, `AlgHom.convGroupOfSemiring` (`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`); the six elaborated signatures of `Suggested.lean` were compared with README §§1.7, 1.17, 1.92, 1.93 and 2.3, no binder lost.
- Cross-roadmap citations resolved: the rows above; FunctionFieldArithmetic read at this head, the others on main.
- Dependency check: `depcheck: 39 roadmaps, 152 edges, 0 problem(s)`; FunctionFieldArithmetic precedes this roadmap in the merge order, and §4.11's *Needs* line cites nothing of this roadmap (its mention of §10.14 is a comparison in prose).
- Automatic checks: all pass; the five inherited gaps are C02. `lake env lean` on `Suggested.lean`: three `sorry` warnings, nothing else. No file changed outside the five folders the pull request owns.
- The pull request's text: its sentences about this folder (§10.14, the Layer 10 Dependencies and the supplier note cite FunctionFieldArithmetic §4.11) hold at this head. Its sentences about corrections in AnalyticNumberTheoryPartI, ClassFieldTheory and the FunctionFieldArithmetic consumers entry describe the branch tip `a028666`, three commits after this head; none of the three touches this folder, whose README equals `main`'s at its tip.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII, StableReductionPartII (on main); nothing shared with the change: the quadratic idele character has the single owner FunctionFieldArithmetic §4.11, cited here, and the notation η_(F′/F) occurs in no other roadmap's README. The other open pull request that changes this README merges cleanly with this one.
- Downstream use: not run (a review of a change).

Source independence: changed passages only; 4 passages compared with 1 source (YZ19 A.3.4 and Proposition A.12) and with FunctionFieldArithmetic §4.11, none shared beyond the notation η_(F′/F) and the values ±1; largest share TV17, about 220 of about 500 locators; contents not compared, no layer added, removed or reordered.

Research link: Layer 10's trace comparison is Proposition A.12 of Yun–Zhang, Shtukas and the Taylor expansion of L-functions (II) (2019), the geometric class field theory behind their ramified setting; Layers 1–3 build Talpo–Vistoli's infinite root stacks (2017). Rests on the README summary and YZ19 A.3.4.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
