# Review of QSeriesPartitionsAndMockModularForms (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 242 changed lines since `29845f9`. The three new sections (§3.6 q-Lucas evaluation, §3.7 Andrews–Gordon identities, §5.8 Rogers–Ramanujan functions as theta quotients) were recomputed, statements, Checks and proof routes; the closing of the vector-bundle vanishing gap by ModularForms §10E was read against that section at this head; and every locator that replaces a line number of a text extraction was read in its source. No finding. Accepted; two small corrections, both on untouched text and neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README Layers 7, 9, 10 and 11 still give locators as line numbers of a text extraction

24 lines of §§7.1–7.5, §§9.1–9.5, §§10.1–10.8 and §§11.2–11.3 cite a source by the line of a file a reader does not have (for example "pp. 26–27, lines 1311–1347; Zwegers2002 line 1311" in §7.2, after the definition number and printed pages). The change removed these from Layers 1–6 and 8 and from the References; the same deletion in the remaining four layers, in a separate pull request, finishes it. None of the passages this pull request adds or changes has the defect.

## C02 — Untouched text: the supplier contract "From Tau Ceti" names a pin that is not the pinned commit

The paragraph opens "Tau Ceti pin: `2fd255d997f47c0b5d834ee416c7015d55444ce5`", while the manifest at this head pins Tau Ceti at `f98bd9c3`. The declarations the paragraph lists are present at the manifest's pin (`TauCeti.Real.erf`, `erfc` and the seven lemmas in `TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean`; `lowerIncompleteGamma` and its three lemmas in `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Basic.lean`), so nothing stated is false about them; only the hash is out of date. Replace it by the pinned commit, or drop the hash, in a separate pull request.

## Previous findings

The previous report (of `8679e99`) had no findings. Its one small correction:

- C01 (line-number locators in §§1.2–11.3 and the References) — partly repaired: Layers 1–6 and 8 and the References no longer contain one (58 of 82 lines), for example "(Gasper1995, (2.1.3), p. 8.)" in §1.2 and "(BruinierFunke2003, proof of Theorem 3.7, pp. 14–15)" in §8.6; 24 lines remain in Layers 7, 9, 10 and 11, which the change does not touch. Written again as C01 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §3.6 product identity `G(n,k)Pₖ(Q;Q)=∏(1−Q^(n−i))` | Q=2/3, n∈[−9,9], k∈[0,7] | both sides equal as rationals in 152 of 152 cases | holds |
| §3.6 congruence `G(n,k)≡C(n₁,k₁)G(n₀,k₀)` mod Φ_m | every primitive m-th root, m=1..7, n∈[−10,10], k∈[−3,8] | 0 mismatches in 4536 evaluations; k<0 gives 0=0 | holds |
| §3.6 Checks | m=2,3; n=−1 | G(4,2)=1+Q+2Q²+Q³+Q⁴: 2 at −1, 0 at ζ₃; G(3,1)(−1)=1; G(−1,1)(−1)=1=C(−1,0)G(1,1) | true |
| §3.6 route, exponent of v | symbolic; v=e(1/(2m)) | supplier factor plus k(n−k)−k₀(n₀−k₀) = m²k₁(2n₁+1−k₁)+2mk₁(n₀−k₀); value (−1)^(m·k₁(1−k₁))=1 | holds |
| §3.6 route, reflection | n=−a | −2ak−k(k−1)+k(a−1)=−ak−k²=k(n−k); supplier's negative case is (−1)^r·gaussian(a+r−1,r) | agrees |
| §3.7 identity | r=0..4, every 1≤i≤r+1, coefficients to q¹³ | sum side equals product side in all 15 cases; exponent identity asserted in every term | holds |
| §3.7 Checks | r=2 | i=3: 1,1,2,2,3,4,6; i=1: 1,0,1,1,2,2,3; r=1: 1,1,1,1,2 and 1,0,1,1,1 as in 3.3; k≡±3 ⇔ 2k≡∓1 mod 7 | true |
| §3.7 route: R_i, Q_i functional equations | r=1,2,3, x-degree ≤5, q-degree ≤26 | both families satisfy f_i(0)=1, f₁(x)=f_(r+1)(xq), f_i−f_(i−1)=(xq)^(i−1)f_(r+2−i)(xq); R_i=Q_i | holds |
| §5.8 (i) theta quotients | τ=0.13+0.9i, −0.3+1.2i, i | both differences below 2·10⁻¹⁶; −1/60+1/24=1/40, 11/60+1/24=9/40 | holds |
| §5.8 (ii) T- and S-laws | same three τ | all four differences below 3·10⁻¹⁶ | holds |
| §5.8 (iii) ρ | matrices; τ=0.2+0.8i | ρ(S)²=I, (ρ(S)ρ(T))³=I to 10⁻¹⁵; (G,H)(−1/(τ+1))=ρ(S)ρ(T)(G,H)(τ) to 2·10⁻¹⁶ | homomorphism order right |
| §5.8 Check at i | τ=i | H(i)/G(i)=0.28407904384041 on both sides; reversed off-diagonal signs give (a−1)/b<0 | true |
| §8.6 route with ModularForms §10E | ℙ¹, D a point, E=𝒪(−3)⊕𝒪 | H¹(E(nD))=0 iff n≥2; n=1 leaves H¹(𝒪(−2)) of dimension 1; §10E states the vanishing for D of positive degree on every component | supplier states what §8.6 uses |
| §1.5 inversion (sampled) | n=1 | 1−a=(−a)(1−a⁻¹); Gasper1995 (1.3.10) on printed p. 6 | holds, locator right |
| §4.3 rank and crank series (sampled) | locator | AndrewsGarvan1988 Theorem 1 on p. 169, proof in §2; Zagier2009 rank series on p. 986–17 | matches |
| §4.4a dissections (sampled) | locator | Garvan1988 (6.8) on p. 64, proof of (6.7) ends p. 65, (6.24) on p. 65 | matches |
| §5.1, §6.1 (sampled) | locator | Zwegers2002 Proposition 1.3 on p. 8; Definition 1.14 on p. 17 | matches |
| §8.2, §8.4, §8.5 (sampled) | locator | BruinierFunke2003: definition pp. 8–9, H⁺ p. 11, the ODE and H(w) p. 9, dim V≥3 in §2 p. 5 | matches |

- Source locators read at the text (19): FormichellaStraub2018 Theorem 1.7 (m≥2); CGZ2017 (45), p. 37; Zagier2007 (23), p. 41, and (24), p. 42; AndrewsGarvan1988 pp. 167, 168, 169 and §2; Zagier2009 §7, pp. 986–16–17, and §2, p. 986–07; Garvan1988 (6.8), (6.24), pp. 64–65; Atkin1967 §5, p. 26; BruinierFunke2003 pp. 5, 8–9, 9, 11, 14–15; Zwegers2002 §4.4, p. 73, and p. 8; BevilacquaChandranChoi2019 p. 1; Gasper1995 pp. 6, 7. Eight of the fifteen sampled targets lie in changed text and are in the table; the seven in Layers 7 and 10 lie in untouched text.
- Library declarations opened at the pin (13): the nine `Erf/Basic.lean` and four `IncompleteGamma/Basic.lean` names of the Tau Ceti contract.
- Cross-roadmap citations resolved (4): QuantumEnvelopingAlgebras §0.3 on main (`gaussian`, `signedGaussian`, `quantumLucas`, with the stated power of ζ); ModularForms §10E at this head; HabiroNahmSeries §2.7 at this head (B=0, classes 2k≡0,±1); HabiroNahmSeries cites §§3.6, 3.7, 5.8 here.
- Record: against the merge base 0 headings removed or retitled, 4 added, no layer changed; three sentences that held only a line number are deleted, no statement. `Suggested.lean` is the same as on the merge base.
- Files changed outside the folder all lie in the 43 other folders that are the pull request's own.
- Dependency check with movable order: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `declaration uses sorry` warnings and nothing else. The automatic checks all passed.
- Pull-request text: the entry "§3.6, §3.7, §5.8", the sentence on the locators of Layers 1 to 6 and 8 (three sentences deleted; Layers 7, 9, 10, 11 unchanged), the sources of §§3.6, 3.7, 5.8 and the dependency of §3.6 on QuantumEnvelopingAlgebras §0.3 agree with this head.

Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics and HabiroNahmSeries; the first two name no Lucas, Andrews–Gordon or Rogers–Ramanujan transformation statement (they consume §5.2 and §3.5); HabiroNahmSeries consumes §§3.6, 3.7, 5.8, this roadmap being the owner; the symmetric quantum Lucas theorem is owned by QuantumEnvelopingAlgebras §0.3 and cited; vector-bundle vanishing is owned by ModularForms §10E and cited. Nothing else shared. #4856 changes this README as well (it closes the metaplectic gap, in other *Needs:* lines and the same Scope paragraph); the description's rule that whichever merges second is rebased covers it.

Source independence: changed passages only. 3 passages compared with 3 sources (§3.6 with FormichellaStraub2018 Theorem 1.7, §3.7 with CGZ2017 §7.2, §5.8 with Zagier2007 Chapter II §3A), none shared beyond formulas; the other changed passages are locators; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 5–11 build Zwegers' completion (Zwegers2002) and the Bringmann–Ono mock modularity of rank deviations (BringmannOno2006). §§3.6, 3.7, 5.8 are the q-Lucas, Andrews–Gordon and Rogers–Ramanujan inputs of Calegari–Garoufalidis–Zagier 2017 on Nahm's conjecture, consumed by HabiroNahmSeries §2.7. Rests on the README overview and CGZ2017 §7.2.

## Not verifiable

- Andrews1976, Theorem 7.8 (cited in §3.7): uncertified, not read; the identity was recomputed for r≤4 and its case i=r+1 read in CGZ2017 (45).
- GasperRahman2004 and BFOR2017 (waived), Hickerson1988 and AtkinSwinnertonDyer1954 (uncertified): not read; the changed passages alter no locator into them.
- The pull request's description beyond its paragraph on HermitianFormsAndLattices was not available to this review; a paragraph naming #4856 was not read.

Automatic checks set aside as false positives: the citation resolver listed "AndrewsGarvan1988, §1" (README §4.1) and "BruinierFunke2003, §3" (README §8.1) as roadmaps found nowhere; both are source keys inside a locator, not cross-roadmap citations.

## Source issues

- none

## For the human reviewers

- none
