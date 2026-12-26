# Review of ClassicalArithmeticCompletion (pull request #9131 at 6d21986)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `f72d124`. The change is one supplier addition, §3.68 (torsion lengths and modules of type (B^m) over a principal ideal domain), at the end of Layer 3. Its four clauses, its route, its four Checks, both Conrad locators and every library declaration it names were checked against the text, the pins and computed instances, and nothing in it is false or unsupported. Accepted with no finding: one small correction (the route proves by hand a self-injectivity that the pinned Tau Ceti already states) and four format notes, three of them on untouched text and carried over from the previous review. Nothing is left for a human to decide.

## C01 — The route of §3.68(iv) proves by hand that R/(π^B) is self-injective, which the pinned Tau Ceti already states

An implementer following the route (line 6737) would re-prove a library theorem, and the *Needs:* line (line 6746) names Mathlib's Baer criterion rather than the declaration that gives the result. At the Tau Ceti pin, `Module.Injective.quotient_self` (file `TauCeti/Algebra/Module/Injective/PrincipalIdealRing.lean`) states that for a domain R that is a principal ideal ring and an ideal I ≠ ⊥, R ⧸ I is injective as a module over itself; `TauCeti.quotientMaximalIdealPow_injective` (`TauCeti/Algebra/Module/DiscreteValuationRing/Injective.lean`) is the same for the truncations of a discrete valuation ring. The Baer argument in the route is correct (a map π^jS → S sends π^j into the annihilator of π^(B−j), which is π^jS).

Would cite Tau Ceti `Module.Injective.quotient_self`, with I = (π^B) ≠ 0, in the sentence "it is self-injective by Baer's criterion …", and add it to the *Needs:* line, beside `Module.Baer.injective` or in its place. The Baer argument can stay as the reason.

## N01 — Layer 3's Dependencies list does not name the declarations §3.68 adds

The list after Layer 3 (from line 6752) names the Mathlib and Tau Ceti declarations the layer's sections use. It lacks seven that §3.68 names: Mathlib `Module.length`, `Module.Baer.injective` and `Module.free_of_flat_of_isLocalRing`, and Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy` and the three `TauCeti.IsDiscreteValuationRing` counts. If the list is meant to be complete, they could be added.

## N02 — Untouched text: §2.85 names two Mathlib declarations without their namespaces

The statement (line 4529) and the *Needs:* line (line 4543) write `TendstoInDistribution` and `gaussianReal`, but the Layer 2 Dependencies give `MeasureTheory.TendstoInDistribution` and `ProbabilityTheory.gaussianReal`. For a separate pull request.

## N03 — Untouched text: the tame character in the Tau Ceti contract paragraph is not where it says

The paragraph on tame and totally ramified extensions (line 16950) lists `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean` and names `TauCeti.tameCharacter`. At the pin, the tame character is `TauCeti.IsLocalRing.tameCharacter` in `.../RamificationGroup/Graded.lean`. For a separate pull request.

## N04 — Untouched text: a §7.26 bullet (line 14385) says the image of SL₁(D) "equals" the group of AdelicAlgebraicGroups AA.3.4 without fixing the basis

In another F-basis of D the image is a `GL_n(F)`-conjugate of that subgroup, not the subgroup itself. Would say "in the F-basis in which AA.3.4 takes its left regular `GL_n`". For a separate pull request.

## Previous findings

The previous review (r19, of another pull request's head) raised no finding and no small correction. Its three format notes concern text this change does not touch, and none is repaired: §2.85 still writes "Mathlib's `TendstoInDistribution` along `atTop`" (N02 above); line 16950 still names `TauCeti.tameCharacter` (N03); the §7.26 bullet still says "as a closed subgroup equal to the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4" (N04).

## Verified sound

### Adversarial table

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| (i) d_M(t) = ℓ(M[π^t]) = λ′_1+⋯+λ′_t (6720) | ℤ/p⊕ℤ/p³: λ′=(2,1,1), d=0,2,3,4,4; ℓ(M[p])=2, ℓ(M[p²])=3. ℤ, π=3, ℤ/9⊕ℤ/3: d(1)=2, d(2)=3. M=0: d≡0 | holds |
| (i) concavity and s·d(t) ≤ t·d(s) (6720) | ℤ/p⊕ℤ/p³: increments 2,1,1,0; (s,t)=(1,3): 4 ≤ 6; (2,4): 8 ≤ 12; s=0: 0 ≤ 0 | holds |
| (ii) M = πM ⇒ M = 0 (6721) | M = π^nM = 0. Control: ℤ/q, q≠p, has pM = M ≠ 0, but no power of p kills it (excluded by the hypothesis) | holds |
| (iii) first form (6722) | (ℤ/p³)²: d=0,2,4,6,6 = 2·min(t,3). B=0 or m=0: both sides say M=0 | holds |
| (iii) second form, B ≥ 2, one s (6722) | B=3, m=2, the 7 partitions of 6 with parts ≤3: ℓ(pM)=4,3,3,2,2,1,0, so only (3,3) has ≥4; ℓ(p²M)=2,1,0,1,0,0,0, so only (3,3) has ≥2. Control ℤ/p⊕ℤ/p⁵: p³M≅ℤ/p² | holds |
| (iii) route inequality (6735) | B=3, s=2, m=2: d(1) ≤ (2·4−6)/1 = 2; (3,3): 1·2 ≤ 2·4−6 = 2, equality | holds |
| (iv) kernel and image clauses (6723) | B=2, (ℤ/p²)², f=x+y: image ℤ/p² (2¹), kernel ≅ ℤ/p² (2^(2−1)); f a projection: kernel 0⊕ℤ/p². Control f=p on ℤ/p²: kernel ≅ ℤ/p, not (2^l) | holds |
| (iv) direct summand of length Bk (6723) | ℤ/p²⊕0 ⊂ (ℤ/p²)²: length 2 gives (2¹). Non-summand p(ℤ/p²)² ≅ (ℤ/p)²: length 2 but type (1,1), so "summand" is needed | holds |
| (iv) M/π^tM has type (t^m) (6723) | (ℤ/p³)²/p² = (ℤ/p²)², type (2²); t=0 gives 0 | holds |
| Route: S = R/(π^B) self-injective (6737) | S=ℤ/p²: Hom(pS,S) ∋ g, g(p) ∈ S[p] = pS, g(p)=pa, extends as ·a. Tau Ceti `Module.Injective.quotient_self` (I ≠ ⊥) states it (C01) | holds |
| Route: localisation at (π) is a DVR, same submodules (6731) | ℤ, π=3, M=ℤ/9: 2·5≡1, so 2 acts invertibly. Mathlib decl needs P ≠ ⊥, P prime, Dedekind: (3) satisfies all | holds |
| ℤ case: ℓ(M) = log_p #M (6725) | ℤ/p⊕ℤ/p³: #M = p⁴, ℓ = 4 | holds |
| Checks 1–4 (6741–6744) | 1: d(1..4)=2,3,4,4. 2: 2·min(t,3). 3: ℓ=6, ℓ(pM)=4 ≥ 4, p³M≅ℤ/p² ≠ 0. 4: kernel = image = pℤ/p² ≅ ℤ/p, M type (2) | all true |
| Description: "gains one new section, §3.68 … at the end of its Layer 3 …; nothing else in that folder changes" | Diff: 32 insertions, 0 deletions, all in lines 6716–6747, between §3.67 and Layer 3's Examples; `Suggested.lean` and `metadata.toml` unchanged | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.68 | §3.4 (this roadmap) | yes | yes: invariant factors are unique, so the type is determined by M | the π-dimension count is in its route |
| 3.68 | §3.41 (this roadmap) | yes | yes: invariant-factor form with nonunit chain | M killed by π^n gives r=0, a_i ~ π^(λ_i) |
| 3.68 | Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy` | yes, `RingTheory/Length/Kernel.lean` | yes: ℓ(M/rM) = ℓ(M[r]) when ℓ(M) ≠ ⊤ | |
| 3.68 | Tau Ceti `TauCeti.IsDiscreteValuationRing.length_quotient_pow_maximalIdeal_smul_top` | yes, `Algebra/Module/DiscreteValuationRing/ElementaryDivisors.lean` | yes: Σ min(k, e_i) | |
| 3.68 | Tau Ceti `…finrank_pow_maximalIdeal_smul_top_quotient_smul_top` | yes, same file | yes: #{i : k < e_i} = #{i : e_i ≥ j}, k = j−1 | |
| 3.68 | Tau Ceti `…exists_equiv_of_linearEquiv_pi_quotient_pow` | yes, same file | yes: positive exponents up to a bijection | |
| 3.68 | Mathlib `Module.Baer.injective` | yes, `Algebra/Module/Injective.lean` | yes | see C01 |
| 3.68 | Mathlib `Module.free_of_flat_of_isLocalRing` | yes, `RingTheory/LocalRing/Module.lean` | yes: finite and flat over a local ring | |
| 3.68 | Mathlib `IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain` | yes, `RingTheory/DedekindDomain/Dvr.lean` | yes: P ≠ ⊥ prime | |
| 3.68 | Mathlib `Module.length` | yes | yes | |

### Counts

- Source locators checked against the text: 2 of 2 in the change, both in Conrad, *Modules over a PID* (author's page; cached text: CONRADPID line 893 and lines 1427–1440). Theorem 5.7 is on printed p. 16 and its proof counts dim π^(i−1)T/π^iT. Example 5.32 is on printed p. 23 and shows that ω_A(T) is the number of prime-power cyclic summands, which is d_M(1) for M killed by a power of π. The seeded sample (1.10, 1.59, 2.19, 2.44, 2.78, 4.42, 4.58, 4.63, 4.79, 4.104, 6.1, 6.7, 6.43, 7.65, 7.106) lies outside the change and what it affects. The README flags no locator as unverified.
- Library declarations opened at the pins: 11 (the ten of the table, plus Tau Ceti `Module.Injective.quotient_self` and `TauCeti.quotientMaximalIdealPow_injective`).
- Record: 8 layers at the merge base, none removed or retitled; 32 lines added, 0 removed; no Lean declaration changes; no fingerprint changes; `metadata.toml` has `core = true`. The added lines hold no HTML comment, gap wording, record line or hidden character.
- Dependency check, verbatim: `depcheck: 153 roadmaps, 794 edges, 0 problem(s)`. Section check, verbatim: `sections: 0 finding(s) against f72d124025c6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean`: 45 `sorry` warnings, two `#check` outputs, no error, no `set_option`. The file is unchanged, so no signature or one-tactic probe applies.
- Automatic checks: all passed at this head. The note on the bare `import Mathlib` is no remark.
- Downstream use: RestrictionSpacesOfStations 2.9 "classical half" and the Checks of 2.9–2.10, 6 clauses: depth_M = t ↦ ℓ(M/π^tM) → §3.68(i) (depth = ℓ(M) − ℓ(π^tM)); increments = summands of order ≥ π^t → §3.68(i), λ′_t; free bar (B, m) ⇔ type (B^m) → §3.68(iii), first form, since ℓ(π^tM) = (B−t)⁺m is equivalent to d_M(t) = min(t,B)m; one-time criterion → §3.68(iii), second form; exactness under kernels, images, summands, quotients → §3.68(iv); d_M(1) = number of cyclic summands → Conrad Ex 5.32 and §3.68(i).
- Filed text: none found.

Overlap check: read EffectiveDiophantineMethods, NumberFieldArithmetic and AnalyticNumberTheoryPartI (the vocabulary lists; the results-and-headings list is empty), and by object ArithmeticStatisticsPartIV §3.3 on main (classes of finite abelian p-groups by partition, conjugate partition, automorphism counts) and RestrictionSpacesOfStations 2.9–2.10. Nothing is shared. ArithmeticStatisticsPartIV owns classes and automorphism counts of finite abelian p-groups over ℤ, not torsion lengths, type criteria or exactness over a PID. RestrictionSpacesOfStations cites §3.68, and the Tau Ceti DVR counts are cited in its route. No other open pull request or board package adds a §3.68 to this README. Of the two other open pull requests that change this roadmap, the reference-list chore conflicts only in a folder this one does not touch, and the other merges cleanly.

Source independence: changed passages only: 5 passages of §3.68 (statement (i), statement (iii)–(iv), the source sentence, the route of (i), the route of (iv)) compared with 2 sources (Conrad, Theorem 5.7 and its proof, Theorem 5.29, Example 5.32; Hansen–Kaletha–Weinstein, proof of Lemma B.1.1). Nothing is shared beyond standard terms ("cyclic modules", "prime-power annihilator"). Largest share: Conrad, 2 of 2 new locators. Contents not compared: the change adds, removes and reorders no layer.

Research link: the roadmap's headlines are the general power reciprocity law, Christol's theorem, Smyth's and Dimitrov's bounds and Taylor's theorem on Fröhlich's conjecture (README Summary). The added §3.68 is the principal-ideal-domain model of the free bars of RestrictionSpacesOfStations 2.9–2.10, which serve OpenAI's 2026 Tate–Shafarevich and BSD preprints (the consumer README's references). This rests on the two READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): §3.68(iii)–(iv) is the classical model of OAI26lib RC/HX/BarDepth.lean `free_of_one` and BarExact.lean `Free.kernel`, `Free.quo`, `free_of_summand`. Field: commutative algebra. (i)–(ii): Conrad's expository notes (author's page). Self-injectivity: Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022) (Crossref). No author is CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- none: both locators and every declaration the change names were read.

## Source issues

- none

## For the human reviewers

- none
