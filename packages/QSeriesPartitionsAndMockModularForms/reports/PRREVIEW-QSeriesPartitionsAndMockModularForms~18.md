# Review of QSeriesPartitionsAndMockModularForms (pull request #4811 at efa4dca)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 80 changed lines since `7d85c93`. The review checked the three new units by computation: §3.6 (q-Lucas), §3.7 (Andrews–Gordon) and §5.8 (Rogers–Ramanujan transformation law). Every statement and Check in them holds. It also checked that ModularForms §10E, which now closes the vector-bundle vanishing gap of §8.6, matches the old contract. One finding: §3.6 restates the Lucas theorem at every root of unity, which QuantumEnvelopingAlgebras §0.3 on `main` already owns, and does not cite it. There are four small corrections (one of them on untouched text) and one format note. Nothing is left for a human to decide.

## R01 (P2) — §3.6 restates the Lucas theorem at every root of unity, which QuantumEnvelopingAlgebras §0.3 on main already owns, and does not cite it

Two roadmaps on `main` would then each own the integer-upper-index Gaussian binomial and its Lucas theorem at roots of unity, and an implementer would build both twice. QuantumEnvelopingAlgebras §0.3, on `main` and unchanged since the merge base, defines `signedGaussian m r` for every m∈ℤ by the same reflection, (−1)^r[a+r−1 choose r] for m=−a. Using `Ring.choose` and `Ring.choose_neg`, it proves `quantumLucas`: whenever ζ² is a primitive l-th root of unity (l≥1) in a field, the Lucas factorization holds with an explicit power of ζ. Its Scope and ownership lists "the symmetric Gaussian binomials over ℤ[v, v⁻¹] with signed upper argument and the quantum Lucas theorem at every root of unity". HabiroNahmSeries already consumes it.

§3.6 is the same theorem in the other parameter. For every n∈ℤ and k≥0, G(n,k)(v²)=v^(k(n−k))·[n choose k]_v. For negative n the reflection exponents agree: −2ak−k(k−1)+k(a−1)=k(−a−k). Multiply the power of ζ in `quantumLucas` by ζ^(k(n−k)−k₀(n₀−k₀)). The exponent becomes l²(2k₁n₁+k₁−k₁²)+2l(k₁n₀−k₁k₀), which is divisible by 2l, so the factor is 1. That is exactly the "no sign or power correction" of §3.6. Example: n=3, k=2, ζ=i. `quantumLucas` gives [3 choose 2]_i=−1, and multiplying by i²=−1 gives 1=G(3,2)(−1)=C(1,1)G(1,0). The congruence modulo Φ_m then follows by evaluating at ζ=e(1/(2m)), because ℤ[Q,Q⁻¹]/Φ_m embeds in ℂ. Neither §3.6 (line 415), nor its *Needs:* line (line 425), nor Scope and ownership names QuantumEnvelopingAlgebras.

The smallest repair keeps §3.6:
- Add QuantumEnvelopingAlgebras §0.3 (`signedGaussian`, `quantumLucas`) to its *Needs:* line.
- Either take the route above, through G(n,k)(v²)=v^(k(n−k))[n choose k]_v, or keep the direct route and name §0.3 as the owner of the symmetric form.
- Add one clause to Scope and ownership: §3.6 is the standard-parameter form of that theorem, and adds the congruence modulo Φ_m in ℤ[Q,Q⁻¹] and the evaluation in every commutative ring.

The dependency check run on a copy carrying that citation reports no problem.

## C01 — The three new units cite no source

Every other unit of the README gives a locator at its claim. §3.6, §3.7 and §5.8 give none, so a reader cannot check the S-matrix of §5.8 or the q-difference system of §3.7 against the literature. The description says that units without a source line "derive their statement from the sections named in their *Needs:* line". That does not fit these three, which are classical theorems with proofs of their own. Give a theorem or equation number and the printed page for each. Once R01 is repaired, §3.6 can take the locator that QuantumEnvelopingAlgebras §0.3 gives for the symmetric form.

None of the cached sources states §3.7 or §5.8, so this review cannot propose a checked locator:
- Andrews1986 §2, pp. 114–115, has only the iterated Bailey lemma used in §3.7's first route.
- Zagier2009, p. 986-10, treats the fifth-order vector with the same exponents −1/60 and 11/60, not G and H.

## C02 — A Check in §3.7 points at an unnamed application

The third Check of §3.7 (line 453) refers to "the classes 2k≡0,±1 of the Nahm application". The application is HabiroNahmSeries §2.7, which uses the same equivalent classes; write "of HabiroNahmSeries §2.7".

## C03 — The description does not mention the conflict with #4856 in this README

#4856 also rewrites the Scope and ownership sentence at line 1747 ("The three general upstream extensions…"), there closing `gap:classical-metaplectic-model` with MetaplecticAutomorphicForms §2.8a. It also edits the Layer 8 Dependencies paragraph that this pull request changes. The two heads conflict in this README. The description names only the EllipticCurves conflicts. It would help to add: "In QSeriesPartitionsAndMockModularForms, #4856 rewrites the same Scope sentence and Layer 8 Dependencies; the second to merge keeps both closures, leaving analytic elliptic regularity as the one upstream extension contract."

## C04 — Untouched text: README §§1.2–11.3 give locators as line numbers of a text extraction

94 lines of the README, all outside the change (for example "Gasper1995 line 437" in §1.2 and "Zwegers2002 line 336" in §5.1), cite a source by the line of a file that only the build machine has. Most of these places already give the printed page, equation or theorem number as well, so the repair, in a separate pull request, is to delete the "line N" parts.

## N01 — The Layer 3 and Layer 5 Dependencies paragraphs omit what the new units need

The Layer 3 paragraph (line 459) lacks §2.7 and Mathlib `Polynomial.cyclotomic`, `LaurentPolynomial`, `Ring.choose` and `Ring.choose_neg`. The Layer 5 paragraph (line 937) lacks §3.3.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §3.6 congruence and evaluation | m=1…7, ζ=e(1/m), n∈[−12,14], k∈[−3,14] | 3402 cases; LHS = C(n₁,k₁)G(n₀,k₀)(ζ) in all; 0 mismatches | holds |
| §3.6 reflection and product identity for n<0 | exact over ℚ at Q=2/3, n∈[−10,9], k∈[0,8] | G(n,k)Pₖ = ∏(1−Q^(n−i)) in all 180; G(−2,1)=−Q⁻²−Q⁻¹ | holds |
| §3.6 value at Q=1 | n∈[−10,11], k∈[0,9] | G(n,k)(1)=`Ring.choose n k` in all; G(−1,2)(1)=1=choose(−1,2) | holds |
| §3.6 Checks | m=2,3; v=i | G(4,2)(−1)=2=C(2,1)·1; G(4,2)(ζ₃)=0=C(1,0)·G(1,2); G(3,1)(−1)=1; v⁻²+1+v²=−1; G(−1,1)(−1)=1 | all true |
| R01: `quantumLucas` against §3.6 | general exponent; n=3,k=2,ζ=i | combined ζ-exponent ≡0 mod 2l; −1·i²=1=G(3,2)(−1)=C(1,1)G(1,0) | same theorem |
| §3.7 identity | r=0…3, all i, to q³⁰ | sum = product in all 10 cases; r=2,i=3: 1,1,2,2,3,4,6,7; r=2,i=1: 1,0,1,1,2,2,3,3 | holds; Check true |
| §3.7 exponent identity | all n∈{0…6}^r, r≤3 | ½nᵀAn+B⁽ⁱ⁾·n = ΣNⱼ²+Σ_(j≥i)Nⱼ; r=2: n₁²+2n₁n₂+2n₂² | holds |
| §3.7 route (R and Q families) | r=1,2,3, x-degree ≤7, q-degree ≤28 | R_i=Q_i; f₁(x)=f_(r+1)(xq); f_i−f_(i−1)=(xq)^(i−1)f_(r+2−i)(xq) for both | holds |
| §3.7 degenerate cases | r=0; r=1 | r=0: both 1, every k excluded mod 3; r=1: i=2 gives 1,1,1,1,2, i=1 gives 1,0,1,1,1 (§3.3 Check) | holds |
| §3.7 Bailey pair, a=1 | n=0,1 | β₀=1; β₁=1/(1−q)²−q/(1−q)²=1/(1−q) | holds |
| §5.8 theta quotients (i) | τ=i; τ=0.3+0.8i | ηG=0.8546330132 against theta sum 0.8546330132; ηH=0.2427833292 against 0.2427833292 | holds |
| §5.8 S-law (ii) | τ=i, 0.3+0.8i, −0.2+1.3i, 0.45+0.95i | at 0.3+0.8i: G(−1/τ)=1.119623+0.047605i on both sides; H: 0.251861−0.129013i on both sides | holds |
| §5.8 T-law (ii) | same τ | G(τ+1)/G=0.994522−0.104528i=e(−1/60); H ratio 0.406737+0.913545i=e(11/60) | holds |
| §5.8 ρ relations (iii) | matrices | ρ(S)²=I; (ρ(S)ρ(T))³=I to 4·10⁻¹⁶; sin²(π/5)+sin²(2π/5)=1.25 | holds |
| §5.8 Check at τ=i | eigenvector ratio | H(i)/G(i)=0.2840790438; √((5+√5)/2)−(1+√5)/2=0.2840790438; flipped signs give −0.284 | true |
| §8.6 and contract paragraph: ModularForms §10E | old contract against §10E at head | same hypotheses (finite rank, D of positive degree on every component); H¹(C;E(nD))=0 for n≫0; two genus-one components with D on one: H¹≥1 | matches |
| Scope sentence "two general upstream extensions" | gaps left in README | classical-metaplectic-model, analytic-elliptic-regularity: 2 | true |
| Downstream consumers line | HabiroNahmSeries at this head | cites §§3.6, 3.7, 5.8; its §2.7 uses A=2min, B=0, classes 0,±(r+1) ≡ 2k≡0,±1 (r=2: 0,3,4 mod 7) | agrees |

- Library declarations opened at the pin: Mathlib `Ring.choose_neg` (`Mathlib/RingTheory/Binomial.lean`), `Polynomial.cyclotomic` (`Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean`), `LaurentPolynomial` (`Mathlib/Algebra/Polynomial/Laurent.lean`), `jacobiTheta₂_functional_equation` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean`), `ModularForm.eta_ne_zero` (`Mathlib/NumberTheory/ModularForms/DedekindEta.lean`). Neither pinned Mathlib nor pinned Tau Ceti has a q-Lucas, Andrews–Gordon or Rogers–Ramanujan statement (Tau Ceti `quantumBinomial` has no root-of-unity Lucas law).
- Cross-roadmap citations resolved (11):
  - ArithmeticStatisticsPartIV §3.2 (Cauchy q-binomial theorem);
  - ClassicalArithmeticCompletion §§4.20, 4.40;
  - GeometryOfNumbersAndQuadraticArithmetic §4.3 (`qPochhammer`, `jacobiProduct`, triple product inside it);
  - ThetaSeries Layer 1;
  - ModularForms §10E (added by this pull request) and Layer 10B;
  - ComplexKahlerGeometry K2 and K5b.1 (labels kept on `main`);
  - HabiroNahmSeries §2.7 and its supplier paragraph;
  - QuantumEnvelopingAlgebras §0.3 and its Scope and ownership.
- Source locators: the changed passages carry none. Of the seeded sample only §3.7 lies in the change, and it has no locator (C01). The other fourteen targets are untouched and not affected by the change.
- Automatic checks: the worker's run passed every check. A manual run of the gate gave 0 on every content check; it flagged only the files of the other roadmap folders this pull request revises (see below).
- Dependency check for this roadmap with movable order: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`. On a copy with QuantumEnvelopingAlgebras §0.3 added to §3.6's *Needs:* line: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `declaration uses sorry` warnings and nothing else. The file is unchanged since the merge base and no declaration changed, so the elaborated signatures were not rechecked with `#check`.
- Record and overlaps:
  - The merge-base README against the head: no layer or item removed or retitled; three units added; no section tags.
  - The diff outside the pull request's own folders is empty.
  - #4770 merges cleanly with this pull request; #4856 conflicts with it (C03). No cited id is dropped by an open pull request.
  - The open roadmap pull requests (415 heads) contain no other q-Lucas, Andrews–Gordon or Rogers–Ramanujan owner (only copies of QuantumEnvelopingAlgebras §0.3 in broad revisions).
- Pull-request text against the head: the table entry "§3.6, §3.7, §5.8" and the new consumer line agree with the head. The description's sentence on units without a source line is addressed in C01; the conflict with #4856 is missing (C03).

Downstream use (consumer check, for the change only): HabiroNahmSeries §2.7, Andrews–Gordon with A=2min(i,j), B=0, n=2r+3. Clauses: matrix A → §3.7; B=0 ↔ i=r+1 → §3.7; excluded classes 0,±(r+1) → §3.7, product side; analytic |q|<1 → §3.7, complex identity.

Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics and HabiroNahmSeries, and by object search QuantumEnvelopingAlgebras and SpecialFunctionsTheta:
- HabiroNahmSeries consumes §§3.6, 3.7 and 5.8, so the owner is this roadmap.
- The Lucas theorem at roots of unity is owned by QuantumEnvelopingAlgebras §0.3 (R01).
- SpecialFunctionsTheta excludes the Rogers–Ramanujan identities.
- Nothing else is shared.

Source independence: changed passages only. 3 passages compared with 3 sources, none shared:
- §3.7's route with Andrews1986 §2, pp. 114–115;
- §3.7's statement with Pak2002 §7.1.4, p. 39;
- §5.8 with Zagier2009, p. 986-10.

The changed passages carry no locator; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 5–11 build Zwegers' completion and the Bringmann–Ono theorem that rank-residue deviations are mock modular of weight 1/2 (Zwegers2002; BringmannOno2006). The new §§3.6, 3.7 and 5.8 are the q-Lucas, Andrews–Gordon and Rogers–Ramanujan inputs of Calegari–Garoufalidis–Zagier's work on Nahm's conjecture, as consumed by HabiroNahmSeries §2.7. Based on the README overview and HabiroNahmSeries.

## Not verifiable

- No locator is given for §3.6, §3.7 or §5.8, so their source support could not be checked (C01).
- GasperRahman2004 and BFOR2017 are waived; Andrews1976, Hickerson1988 and AtkinSwinnertonDyer1954 are uncertified. None of them is cited by the changed passages.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, run by hand on this head, flagged the 45 files of the other roadmap folders that this pull request also revises, which are the pull request's own.

## Source issues

- none

## For the human reviewers

- none
