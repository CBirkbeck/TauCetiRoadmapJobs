# Review of QSeriesPartitionsAndMockModularForms (pull request #4811 at ac43bb3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 96 changed lines since `7d85c93`. The previous review's finding is repaired: §3.6 is now derived from QuantumEnvelopingAlgebras §0.3 and names it as owner of the symmetric form, and the transfer and its exponent were recomputed and hold. The statements, routes, Checks and new locators of §§3.6, 3.7 and 5.8, and the replacement of the vector-bundle gap of §8.6 by ModularForms §10E, were checked and are sound. Accepted; two small corrections (one on untouched text), none blocking, and nothing is left for a human to decide.

## C01 — The locator of §3.6 covers m≥2, while the statement is for m≥1

§3.6 states the congruence modulo Φ_m(Q) for every m≥1 and cites FormichellaStraub2018, Theorem 1.7, p. 4, for it (README line 415). That theorem assumes m≥2 (FormichellaStraub2018 line 253). Nothing is false: at m=1 the congruence is the value law G(n,k)(1)=`Ring.choose n k`, which the first public law and the Check "lucas order one" already give. It would help to write "Theorem 1.7, p. 4, for m≥2; the case m=1 is the value at Q=1".

## C02 — Untouched text: README §§1.2–11.3 and References give locators as line numbers of a text extraction

82 lines of the README outside the change (for example "BruinierFunke2003 line 626" in §8.6 and "KnoppMason2009 line 220" in the References) cite a source by the line of a file a reader does not have. Almost all of these places also give the theorem, equation or printed page, so the repair, in a separate pull request, is to delete the "line N" parts. The three reference entries this change adds do not have the defect.

## Verified sound

Previous findings against this head:

- R01 (§3.6 restated the quantum Lucas theorem without citing its owner): repaired. The route now reads "transfer QuantumEnvelopingAlgebras §0.3’s quantum Lucas theorem to the standard parameter", the *Needs:* line, the Layer 3 Dependencies, Scope and ownership and a new supplier subsection all name §0.3.
- C01 (no source for the new units): repaired. §3.6 cites FormichellaStraub2018 Theorem 1.7 and Lemma 1.3(c); §3.7 cites Andrews1976 Theorem 7.8 and CGZ2017 (45); §5.8 cites Zagier2007 (23)–(24).
- C02 (unnamed application in a Check of §3.7): repaired, "of HabiroNahmSeries §2.7".
- C03 (description silent on the conflict with #4856): repaired; the description now says which sentence and paragraphs both change and that the second to merge keeps both closures.
- C04 (untouched "line N" locators): not repaired, untouched text; C02 above.
- N01 (Dependencies paragraphs of Layers 3 and 5): repaired; both now list §2.7, QuantumEnvelopingAlgebras §0.3, the Mathlib names and §3.3.

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §3.6 congruence and evaluation | m=1…7, ζ=e(1/m), n∈[−12,13], k∈[−3,12] | 2912 cases, G(n,k)(ζ)=C(n₁,k₁)G(n₀,k₀)(ζ) in all; 0 mismatches | holds |
| §3.6 product identity, value at Q=1 | exact at Q=2/3 and Q=1, n∈[−9,8], k∈[0,7] | G·Pₖ=∏(1−Q^(n−i)) and G(n,k)(1)=`Ring.choose n k`: 0 mismatches of 288 | holds |
| §3.6 transfer G(n,k)(v²)=v^(k(n−k))·signedGaussian | v=0.7+0.4i, n∈[−6,7], k∈[0,5], supplier's Pascal recurrence | 84 cases, 0 mismatches; reflection exponent −2ak−k(k−1)+k(a−1)=−ak−k²=k(n−k) | holds |
| §3.6 exponent of the route | symbolic | m²: k₁(n₁−k₁)+k₁(n₁+1)=k₁(2n₁+1−k₁); m: 2k₁(n₀−k₀); v^(2m)=1, v^(m²)=(−1)^m, k₁(1−k₁) even ⇒ factor 1 | holds |
| `quantumLucas` as quoted in the supplier subsection | l=1…5, ζ=e(1/(2l)), m∈[−8,9], r∈[0,8] | 810 cases agree with ζ^(l(r₁m₀−m₁r₀)+(m₁+1)r₁l²)·gaussian(m₀,r₀)·choose(m₁,r₁) | matches §0.3 on main |
| §3.6 Checks | m=2,3; v=i | G(4,2)(−1)=2; G(4,2)(ζ₃)=0; G(3,1)(−1)=1; v⁻²+1+v²=−1; G(−1,1)(−1)=1=C(−1,0)G(1,1) | all true |
| §3.7 identity and exponent identity | r=0…3, all i, to q²⁵ | sum=product in all 10; r=2,i=3: 1,1,2,2,3,4,6,7; r=2,i=1: 1,0,1,1,2,2,3,3; matrix and N-forms of exponent equal on every tuple | holds |
| §3.7 degenerate cases | r=0, r=1 | r=0: 1=1; r=1: i=2 gives 1,1,1,1,2, i=1 gives 1,0,1,1,1 (the two series of §3.3) | holds |
| §3.7 route | r=1,2,3; x-degree ≤6, q-degree ≤22 | R_i=Q_i; f₁(x)=f_(r+1)(xq); f_i−f_(i−1)=(xq)^(i−1)f_(r+2−i)(xq) for both families | holds |
| §3.7 Bailey pair, a=1 | n=1 | 1/(1−q)²−q(1+q)/((1−q)(1−q²))=1/(1−q)=β₁ | holds |
| §3.7 excluded classes Check | r=2, modulus 7 | i=3 omits 0,3,4; 2k≡0,±1 gives k≡0,4,3 | true |
| §5.8 (i) | τ=i, 0.3+0.8i, −0.2+1.3i | ηG−theta sum and ηH−theta sum below 4·10⁻¹⁶; 1/40=(5/2)(1/10)², 9/40=(5/2)(3/10)² | holds |
| §5.8 (ii) | same τ | S-law residuals below 3·10⁻¹⁶ for G and H; G(τ+1)/G−e(−1/60) and H(τ+1)/H−e(11/60) below 3·10⁻¹⁶ | holds |
| §5.8 (iii) | matrices | ρ(S)²=I and (ρ(S)ρ(T))³=I to 4·10⁻¹⁶; (4/5)(sin²(π/5)+sin²(2π/5))=1 | holds |
| §5.8 Check at τ=i | eigenvector | H(i)/G(i)=0.2840790438=√((5+√5)/2)−(1+√5)/2; G(i)=1.1125, H(i)=0.3160, both positive | true |
| §8.6 route and ModularForms contract | old gap contract against §10E at this head | same hypotheses (finite rank, D of positive degree on every component, possibly disconnected C); H¹(C;E(nD))=0 for n≥n₀; Dolbeault form stated | matches |
| Scope sentence "two general upstream extensions" | gap tokens left in the README | classical-metaplectic-model, analytic-elliptic-regularity; vector-bundle token occurs 0 times | true |

- Source locators read at the text (5): FormichellaStraub2018 Theorem 1.7 (printed p. 4, line 253; m≥2, see C01) and Lemma 1.3(c) (p. 3, line 159; exponent k(2n−k+1)/2=−ak−k(k−1)/2 at n=−a, as in §3.6); CGZ2017 §7.2 (45) (printed p. 37, line 1758; A=2min, B=0, classes 2k≢0,±1 mod n); Zagier2007 (23) (printed p. 41, line 2146) and (24) (printed p. 42, line 2174; same S-matrix and T-exponents); BruinierFunke2003 Theorem 3.7 and Corollary 3.8 (lines 626, 697) for the sampled §8.6.
- Seeded sample: of the fifteen targets, §3.7 and §8.6 lie in changed text and were checked; the other thirteen are untouched and unaffected.
- Library declarations opened at the pin (4): Mathlib `Polynomial.cyclotomic_eq_minpoly` (`Mathlib/RingTheory/Polynomial/Cyclotomic/Roots.lean`), `Ring.choose_neg` (`Mathlib/RingTheory/Binomial.lean`), `jacobiTheta₂_functional_equation` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean`); `ModularForm.eta_ne_zero` by name.
- Cross-roadmap citations resolved (5): QuantumEnvelopingAlgebras §0.3 on main (`gaussian`, product law, `signedGaussian`, `quantumLucas`, as quoted); ModularForms §10E at this head; HabiroNahmSeries §2.7 and its supplier paragraph (cite §§3.6, 3.7, 5.8); ArithmeticStatisticsPartIV §3.2; ClassicalArithmeticCompletion §§4.20, 4.40.
- Record: the merge-base README against the head: 0 headings removed or retitled, 4 added (§3.6, §3.7, §5.8, one supplier subsection). The diff outside the pull request's own folders is empty.
- Dependency check with movable order: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 19 `declaration uses sorry` warnings and nothing else; the file is unchanged since the merge base, so signatures were not rechecked. The automatic checks all passed.
- Pull-request text: the table entry "§3.6, §3.7, §5.8", the sentences on the sources of §§3.6, 3.7, 5.8, the new dependency of §3.6 on QuantumEnvelopingAlgebras §0.3 and the paragraph on #4856 agree with the head.

Downstream use (for the change only): HabiroNahmSeries §2.7, Andrews–Gordon with A=2min(i,j), B=0, n=2r+3, 4 clauses: matrix A → §3.7; B=0 → §3.7 at i=r+1; excluded classes 0,±(r+1) → §3.7 product side; |q|<1 → §3.7 complex identity.

Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics and HabiroNahmSeries; the first two name no Lucas, Andrews–Gordon or Rogers–Ramanujan transformation statement; HabiroNahmSeries consumes §§3.6, 3.7, 5.8, so this roadmap is the owner; by object, the quantum Lucas theorem in the symmetric parameter is owned by QuantumEnvelopingAlgebras §0.3 and now cited. Nothing else shared. #4856 conflicts in this README and the description states the order; #4770 does not touch this folder.

Source independence: changed passages only. 5 passages compared with 4 sources (§3.6 statement with FormichellaStraub2018 Theorem 1.7; §3.7 statement with CGZ2017 §7.2; §5.8 statement and proof plan with Zagier2007 §3A; §8.6 changed route with BruinierFunke2003 proof of Theorem 3.7), none shared beyond formulas; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 5–11 build Zwegers' completion (Zwegers2002) and the Bringmann–Ono mock modularity of rank deviations (BringmannOno2006). The new §§3.6, 3.7, 5.8 are the q-Lucas, Andrews–Gordon and Rogers–Ramanujan inputs of Calegari–Garoufalidis–Zagier 2017 on Nahm's conjecture, consumed by HabiroNahmSeries §2.7. Rests on the README overview and CGZ2017 §7.2.

## Not verifiable

- Andrews1976, Theorem 7.8 (cited in §3.7): the text is uncertified and was not read; the identity itself was checked by computation and, for i=r+1, against CGZ2017 (45).
- GasperRahman2004 and BFOR2017 (waived), Hickerson1988 and AtkinSwinnertonDyer1954 (uncertified): not cited by the changed passages.

Automatic checks set aside as false positives: the citation resolver listed "BruinierFunke2003, §3" at README line 1134 as a roadmap found nowhere; it is a source key in a locator, not a cross-roadmap citation.

## Source issues

- none

## For the human reviewers

- none
