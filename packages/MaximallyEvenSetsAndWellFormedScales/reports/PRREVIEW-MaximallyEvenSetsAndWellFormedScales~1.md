# Review of MaximallyEvenSetsAndWellFormedScales (pull request #3456 at 6c8490c)

**Verdict:** needs changes

**Summary.** One finding blocks acceptance: the remark in 1.1 that maximal evenness is stronger than the Myhill property is false (the whole-tone scale is maximally even and has one size for every generic interval). All eleven Lean statements were recomputed and hold: Layers 1–3 on every subset of `ℤ/cℤ` for `c ≤ 12`, 2.5 for `q ≤ 24`, 4.2 for eleven irrationals and `N < 200`; every sampled locator was read in its source. There are two small corrections and two format notes, none blocking, and two questions of scope are left to the human reviewers.

## R01 (P2) — Maximal evenness does not imply the Myhill property, so "It is stronger than the Myhill property" in 1.1 is false

A reader takes from the sentence (`README.md`, 1.1, lines 94–97) that every maximally even set has exactly two sizes for each generic interval. The whole-tone scale `{0, 2, 4, 6, 8, 10}` of `ℤ/12ℤ` is maximally even (it is one of the two sets counted in the Check of 1.3 for `(12, 6)`), and its spans for `ℓ = 1, …, 5` are `{2}`, `{4}`, `{6}`, `{8}`, `{10}`: one size each, so it fails the property as the same sentence defines it ("exactly two sizes"). The cluster `{0, 1, 2, 3, 4}` shows only that Myhill does not imply maximal evenness; neither property implies the other. The roadmap's own 2.3 route says when both sizes occur: exactly when `d′ ∤ ℓ`.

The smallest change: replace "It is stronger than the Myhill property, which asks for exactly two sizes, adjacent or not:" by a statement of what holds, for instance "For `gcd(c, d) = 1` it implies the Myhill property (exactly two sizes for every `0 < ℓ < d`), since `ℓc/d` is then not an integer; for `gcd(c, d) > 1` it does not (the whole-tone scale has one size for every `ℓ`). The converse fails:" and keep the cluster example as it is.

## C01 — The route of 4.2 proves again what Equidistribution 4.3 and 4.4 state, and its *Needs* line omits 4.3

Steps 1–4 of the route (lines 452–465) establish that the third length `η⁺ + η⁻` occurs exactly when `r⁺ + r⁻ > N`; Equidistribution 4.3 states that this length occurs `r⁺ + r⁻ − N` times. Step 5 determines the returns as `qₖ₊₁` and `qₖ + m qₖ₊₁`; Equidistribution 4.4 states `{r⁺, r⁻} = {convDen α k, convDen α (k − 1) + m convDen α k}` in its own indexing. With these two the theorem is the last line of the route (`r⁺ + r⁻ = qₖ + (m + 1)qₖ₊₁ = N` exactly when `N ≡ qₖ (mod qₖ₊₁)`) and the case `k = 0`. The identification of the continuants with the reduced `pₖ`, `qₖ`, which the parenthesis in Step 5 derives from `GenContFract.determinant`, is `Real.num_convergent` and `Real.den_convergent` in the pinned Tau Ceti (`TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions.lean`, lines 113 and 121).

Would the route cite Equidistribution 4.3 and the returns of 4.4, add 4.3 to the *Needs* line of 4.2, and name the two Tau Ceti declarations in the supplier contracts? The scope section already lists 4.3 as Equidistribution's.

## C02 — The description counts eight copied definitions; the head has seven

The description says "its 12 definitions have real bodies, 8 of them copied verbatim" and then lists seven: `lowerMechanical`, `IsBalanced`, `IsLyndon`, `complexity`, `orbitFract`, `gaps`, `convDen`. `Suggested.lean` at this head has those seven copies and five definitions of its own (`noteSeq`, `stepWord`, `IsMaximallyEven`, `jSet`, `indicatorWord`). The text that would be right: "7 of them copied verbatim".

## N01 — `Nat.gcd_eq_gcd_ab` is in `Mathlib/Data/Int/GCD.lean` (line 124), not in `Mathlib/Data/Nat/GCD/Basic.lean` as the supplier contracts say (line 563).

## N02 — "Well-formed scale" stands in the title and in the fourth headline of the summary but is defined nowhere; Layer 4 speaks of generated scales with two step sizes. One clause saying that this is Carey–Clampitt's name for such scales would let a reader match the title to 4.2.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsMaximallyEven`, `jSet`, `noteSeq` | `A = ∅`; `A = univ`; C major; harmonic minor; `{0,1,2,6,7}` | empty: all spans `0 = ⌊0⌋`; univ: spans `ℓ`; `jSet 12 7 5` = C major; minor has step `3 ∉ {1,2}` | holds | none |
| 1.1 remark on Myhill | whole-tone scale; cluster `{0..4}` | whole-tone spans `{2},{4},{6},{8},{10}`; cluster `{1,8},{2,9},{3,10},{4,11}` | sentence false | R01 |
| 1.1 Check on geodesic sums | all 792 five-subsets of `ℤ/12ℤ` | maximum `36` unordered (`72` ordered), `252 = 21·12` maximisers; pentatonic `36` | holds | none |
| 1.2 J-representation | every subset, `c ≤ 12`, `m ∈ [−cd, cd]`, incl. `d = 0`, `d = c` | both sides agree on all `2^c` subsets; `0` mismatches | holds | none |
| 1.3 rotation and count | every `c ≤ 12`, `d ≤ c` | counts `12, 2, 3, 3` for `(12, 7), (12, 6), (12, 8), (12, 4)`; `1` at `d = 0, c`; all pairs are translates | holds | none |
| 2.1 step word TFAE | every subset, `c ≤ 12`; `ρ = j/d` | the three conditions agree; empty set: word `0`, slope `c/0 = 0` | holds | none |
| 2.2 indicator word TFAE | every subset, `c ≤ 12`; `ρ = j/c` | agree; C major `101011010101 = lowerMechanical (7/12) (−6/12)` | holds | none |
| 2.3 complement and nesting | every maximally even `A`, `c ≤ 12`, `1 ≤ d`, `2d ≤ c` | count `(c − 2d)/g + 1`; pentatonic `3`; `c = 2, d = 1`: `1`; `A = ∅` would give `1 ≠ 2` | holds | none |
| 2.4 `complexity_stepWord` | every nonempty maximally even `A`, `c ≤ 12`, `n ≤ 3d + 1` | C major `1,2,3,4,5,6,7,7`; whole-tone `1`; `n = 0`: `1 = min(1, d′)` | holds | none |
| 2.5 `isLyndon_christoffel` | `q ≤ 24`, `−50 ≤ p ≤ 50` | Lyndon exactly when `gcd(p, q) = 1`; `12/7`: `1221222`; `2/5`: `00101`; `2/4`: `0101` not | holds | none |
| 3.1 preimage form | every subset, `c ≤ 12`, `t ∈ [0, c]` | agree; `7·`C major `= {11, 0, …, 5}`; `4·{0,3,5,8} = {0,2,0,2}` in `ℤ/10ℤ`; `d = 0`: empty filter | holds | none |
| 3.2 Fourier maximum | every subset, `c ≤ 12`, incl. `d = 0`, `d = c`, `g > 1` | maximisers = maximally even sets; `2 + √3 = 3.7320…`; minor `1.9318…`; cluster `2 − √3`; `{0,3,6,9}`: `4` | holds | none |
| 4.1 copied definitions | compared with Equidistribution `Suggested.lean` lines 85, 161, 166 | bodies identical | holds | none |
| 4.2 two-gap theorem | `log₂(3/2)`, `√2`, `φ`, `π`, `e`, `−√7`, `1/√50`, `√3 + 5`, `log₂3`, `φ − 1`, `0.1 + √2/1000`; `N < 200`; `α = 1/3` | fifth: `2,3,5,7,12,17,29,41,53,94,147`; `π`: `2–7, 8, 15, …`; `0` mismatches; `1/3, N = 3`: one length, right side true | holds | none |
| 4.2 route | set beside Equidistribution 4.3, 4.4 | Steps 1–4 = third count of 4.3; Step 5 = returns of 4.4 | sound, duplicated | C01 |
| Description, definition count | head of `Suggested.lean` | 12 definitions, 7 copied | text wrong | C02 |

- Source locators checked against the text: 26 (Amiot 14, Demaine 4, Bushaw 2, BorelReutenauer 3, AlessandriBerthe 1, CladerJelmyer 2); all support the statements as cited.
- Library declarations opened at the pin: 14 (`Int.floor_eq_iff` Floor/Ring.lean:139, `Int.floor_add_intCast` :186, `Int.fract_neg` :551, `Nat.gcd_eq_gcd_ab` Data/Int/GCD.lean:124, `Set.ncard_coe_finset` Set/Card.lean:699, `Set.InjOn.ncard_image` :834, `ZMod.dft_apply` Fourier/ZMod.lean:106, `ZMod.stdAddChar_coe` CircleAddChar.lean:86, `GenContFract.nums_recurrence`, `dens_recurrence`, `determinant`, `Real.convs_eq_convergent`, `Real.convergent`, Tau Ceti `Real.den_convergent`).
- Cross-roadmap citations resolved: 14 (Equidistribution 3.1, 3.2, 3.3, 4.1, 4.2, 4.3, 4.4, 4.5 on main; SubspaceTheorem 7.3 on main; SturmianWordsAndThreeDistances 1.1, 3.2, 4.1, 4.2 and CombinatoricsOfWords 2.1 at their open heads); the seven copied definitions are identical to their originals; 3.2 of SturmianWordsAndThreeDistances is stated for every real slope and its text treats rational slopes.
- Duplication by object: the pinned Mathlib and Tau Ceti have no maximal evenness, mechanical or balanced words, Lyndon words, `orbitFract` or `convDen`; no other roadmap, open or on main, mentions maximally even sets, Christoffel words or semiconvergents.
- Overlap check: read SturmianWordsAndThreeDistances, CombinatoricsOfWords, RiffleShufflesAndFiniteFieldPolynomials, Equidistribution, RotationDiscrepancy; nothing shared (mechanical words, balance and factor–frequency: SturmianWordsAndThreeDistances; Lyndon words: CombinatoricsOfWords; gaps, returns and convergent data: Equidistribution; all cited, none restated as targets).
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two open suppliers add new roadmap folders and are named in the description.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (eleven); single `import Mathlib`, no `set_option`, no sorried data. Elaborated types compared with the README statements: all agree; `indicatorWord` does not carry `[NeZero c]` and does not need it. One-tactic probe (`rfl`, `simp`, `simp` with all definitions unfolded, `infer_instance`, `omega`, `tauto`) closes none of the eleven theorems.
- Headline theorems (1.2, 1.3 twice, 2.1, 2.2, 2.3, 2.4, 2.5, 3.1, 3.2, 4.2): all eleven are stated in `Suggested.lean`; none is padding.

Source independence: 12 passages compared with 6 sources, none shared; largest share Amiot, about 13 of 24 locators; contents compared with Amiot: independent (Amiot runs Fourier definition, generating formula, intervals, classification into three types; the roadmap starts from spans, has word and irrational-generator layers with no counterpart there, and places the Fourier form third).

Research link: Layers 1–3 are the maximal-evenness theory of Clough–Douthett (1991) in the forms of Demaine et al. (2009) and Amiot (2006), tied to Christoffel words as in Borel–Reutenauer (2006); Layer 4 is the two-length case of the three distance theorem (Alessandri–Berthé 1998; Carey–Clampitt 1989). Rests on the README's sources, read.

## Not verifiable

- Clough–Douthett 1991 (Theorem 3.3), Clough–Myerson 1985 and Carey–Clampitt 1989: no legal copy was read; the README cites them only through Bushaw et al., Amiot and Clader–Jelmyer, whose attributions were read (Bushaw line 182, Amiot line 476, CladerJelmyer lines 64–66).
- The published version of Demaine et al. (Comput. Geom. 42, 2009): only arXiv v1 was read; the README cites the numbering of v1.

## Source issues

- **Misprint** in Amiot at Théorème 2, p. 3 (Amiot line 143): the source says the transforms of a set and its complement are opposite for indices up to `d − 1`; it should be up to `c − 1`, as its displayed formula has; affects nothing.
- **Misprint** in Amiot at the sentence after Théorème 6, p. 5 (Amiot line 260): the source says one may assume `c > d/2`, the case `c = 2d` being trivial; it should be `d < c/2`; affects nothing.
- **Misprint** in Amiot at Théorème 10, p. 8 (Amiot line 380): the source says the generating formula is the floor of `(kd + α)/c`; it should be the floor of `(kc + α)/d`, as in its Remarque 2; affects nothing.
- **Misprint** in Amiot at the example after Lemme 3, p. 8 (Amiot line 400): the source says the configuration lies in `4ℤ₁₂ = 2ℤ₁₂`; it should be `4ℤ₁₀ = 2ℤ₁₀`, the example being in `ℤ₁₀`; affects nothing.
- **Error** in AlessandriBerthe at §3, Three distance theorem, p. 12 (AlessandriBerthe line 480): the source says the length `ηₖ` is the largest of the three; it should be the third length `ηₖ₋₁ − (m − 1)ηₖ`, the sum of the other two, as its own remark at line 494 says; affects nothing.

## For the human reviewers

- Scope: the subject is mathematical music theory. Refereed sources read: Demaine et al. (Comput. Geom. 2009), Borel–Reutenauer (RAIRO 2006), Alessandri–Berthé (Enseign. Math. 1998). Amiot, Bushaw et al. and Clader–Jelmyer were read as arXiv preprints.
- Scope: Layer 4 uses no object of Layers 1–3; its one theorem is stated on Equidistribution's `gaps` and `convDen` and follows from Equidistribution 4.3 and 4.4 (`README.md`, lines 432–510). Whether it belongs here or in an extension of Equidistribution is yours to decide.
