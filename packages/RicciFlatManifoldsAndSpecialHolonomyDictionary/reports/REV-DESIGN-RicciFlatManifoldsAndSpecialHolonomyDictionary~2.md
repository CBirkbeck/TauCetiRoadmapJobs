<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43627#issuecomment-8008877257 -->
Review (claude) of 6a6803e

Verdict: needs_changes

**Source independence:** 16 passages compared with 9 sources (the definitions of §§1.2, 2.3, 3.1, 3.3, 4.1, 4.2, 5.1, 5.2, 6.1, 9.1, 9.2, 9.4, 9.7, the cited facts of §§2.3, 5.1 and 6.1); one shared, the cited fact of §2.3 (R04); largest share CHNP15, about 49 of 180 locators; contents compared with CHNP15 (Sections 2–3): independent, its two sections feed Layers 1, 4, 5, 6 and 8 with Layers 2, 3 and 7 between them, and the order of those layers is forced by the Needs lines above.

**Research link:** the sections are the vocabulary of Crowley–Goette–Nordström 2025 (ν̄-invariant, disconnected G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024, Debarre–Huybrechts–Macrì–Voisin 2024, Maulik–Shen–Yin–Zhang 2025 and Charles 2016; rests on the README's Downstream consumers and on the opened texts.

**Scope:** mainstream mathematics — Invent. Math. 239 (2025) and 241 (2025), Duke Math. J. 173 (2024) and 164 (2015), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016), Acta Math. 232 (2024); venues read from the DOIs the manifest and the filed text record, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §8.4 calls the twisted connected sum a closed manifold, but §4.2 does not make the truncations of an asymptotically cylindrical Calabi–Yau threefold compact

   A reader who builds `M_T` from §4.2 as written cannot prove it compact, and on one admissible input it is not. Take V the full cylinder `ℝ × S¹_ζ × Σ` with `ω = dt ∧ du + ω_I` and `Ω = (du − i dt) ∧ (ω_J + iω_K)`, a complete Calabi–Yau threefold, K = ∅, and `Ψ(t, u, x) = (ψ(t), u, x)` with ψ an increasing diffeomorphism of `(0, ∞)` onto ℝ equal to the identity for t ≥ 2. Then `Ψ*ω = ω_∞ + dα` with `α = (ψ(t) − t) du` and `Ψ*Ω = Ω_∞ + dβ` with `β = −i(ψ(t) − t)(ω_J + iω_K)`; both vanish for t ≥ 2, so they are `O(e^(−λt))` with all derivatives as t → ∞. That is how CHNP15, Definition 3.3 and CGN25, eq. (7) write the condition ("as t → ∞": CHNP15 line 835, CGN25 line 366), and the Conventions sentence added in this round fixes the reading only for `O(r^b)` on `{r > R}`. So V is an ACyl Calabi–Yau threefold in the sense of §4.2, yet the piece of `S¹ × V` truncated at neck length T is `S¹ × (−∞, ψ(T)] × S¹ × Σ`, which is not compact, and the `M_T` of §8.4 (line 983, "the closed seven-manifold") is not closed. §4.2 itself knows the gap: its second bullet (line 581) assumes "when `V ∖ Ψ([1, ∞) × S¹_ζ × Σ)` is bounded". This is the instance of the first round's F01, one layer on.

   Reading the bound on the whole of `ℝ_(>0) × S¹ × Σ` excludes this Ψ (α is unbounded as t → 0), but I do not see that it gives compactness: a bounded error in (ω, Ω) does not bound the metric (on ℂ³ the forms `dx₁ ∧ dy₁ + L^(−1/2)(dx₂ ∧ dy₂ + dx₃ ∧ dy₃)` and `(dx₁/L + i dy₁) ∧ dz₂ ∧ dz₃` are bounded and normalised against each other, with `g(∂_(y₁), ∂_(y₁)) = L`), so the argument of §3.1 does not transfer.

   Smallest change: put the hypothesis into the definition of §4.2, "such that `V ∖ Ψ([1, ∞) × S¹_ζ × Σ)` is compact" (the set is closed, and compactness for one level gives it for every level), and drop the clause "when … is bounded" from the second bullet, which then holds for every ACyl Calabi–Yau threefold; or keep §4.2 and state the hypothesis in §§8.2 and 8.4. With either, the full cylinder is excluded: its complement `(−∞, ψ(1)) × S¹ × Σ` is not compact. The filed statements (board issue 41467, "Asymptotically cylindrical Calabi–Yau manifold" and "Twisted connected sum") have the same gap, so the repair's rows for them read `corrected: R01`.

2. **F02** (P2) §9.6 integrates over ℓ-adic cohomology without citing a section that has the ℓ-adic trace

   §9.6 asks to prove "`∫ α²ⁿ = c q(α)ⁿ` on `H²_ét(X_k̄, ℤ_ℓ(1))` … since the comparisons respect cup products and the degree of the top class" (lines 1212–1214), and its first Check writes `H⁴_ét(X_k̄, ℤ_ℓ(2)) ≅ ℤ_ℓ`. The degree map `H^(4n)_ét(X_k̄, ℤ_ℓ(2n)) → ℤ_ℓ` and its compatibility with base change are not in the sections the `*Needs:*` line lists: on main §F.2.1 is proper base change, §F.2.2 smooth base change, §F.2.3 local acyclicity with the cospecialisation map, §F.4.2 the adic realisation and its limits. The trace is in EtaleCohomologyFoundations §F.6 ("the named isomorphism `f^!Λ ≅ Λ(d)[2d]` adjoint to the normalized … smoothTrace", compatible "with arbitrary base change of the base", with "the adic realizations of F.4"). ComplexComparisonPartII §C6.6, which is cited, carries cups and that trace through the Artin comparison. An implementer scheduled from the `*Needs:*` line reaches §9.6 before the object in its statement exists; it is the defect F06 repaired for the cospecialisation map.

   Smallest change: say that ∫ on the étale side is the trace of EtaleCohomologyFoundations §F.6 for the smooth proper `X_k̄`, compatible with cospecialisation by its base-change property, and add §F.6 to the `*Needs:*` line, the Dependencies paragraph, the scope list and the supplier contracts (and to the plan). With it the n = 1 Check reads as intended: the trace of §F.6 on `H⁴_ét(X_k̄, ℤ_ℓ(2))`.

3. **F03** (P2) "for n = 1 the class is that of the K3 surfaces" in §9.3 is a theorem about deformations of K3 surfaces that no cited section gives

   §9.3 defines K3^[n]-type by deformation equivalence to `S^[n]` for a projective K3 surface S (the Hilbert scheme of SchemeAndStackFoundations §4.14 is algebraic), and then lists among the things to prove that for n = 1 the class is that of the K3 surfaces (line 1122; again in the first Check). One half is immediate: an IHS surface is a K3 surface, and `S^[1] = S`. The other half says that every K3 surface, for example one of Picard number 0, is deformation equivalent to a projective one. That needs the local universal family (K3Surfaces §3.1), local Torelli (K3Surfaces §4.1: the period map's derivative is an isomorphism), the density in a period ball of periods orthogonal to an integral class of positive square, and the projectivity criterion (K3Surfaces §1.1). The `*Needs:*` line lists K3Surfaces §3.1 alone, and §4.1 as it stands states only that the complement of the Hodge hyperplanes is dense, the opposite statement. The filed text (board issue 41467, "Hyper-Kähler manifold of K3^[n]-type") takes S an arbitrary K3 surface, for which the sentence is immediate; restricting S to projective surfaces is what turned it into a theorem.

   Smallest change: keep as targets "a manifold of K3^[1]-type is a K3 surface, and every projective K3 surface is of that type", and either move "every K3 surface is of K3^[1]-type" to the cited facts (Kodaira's theorem that K3 surfaces form one deformation class), or keep it as a target with the route above and K3Surfaces §§1.1, 3.1 and 4.1 on the `*Needs:*` line. The first Check then says "for every projective K3 surface S" in both halves, or cites the fact.

4. **F04** (P2) The cited fact on the completed cone in §2.3 is CH24's sentence with four words removed

   The sentence written to repair F04 (line 348), "the completion `C ∪ {o}` carries a unique structure of normal affine variety extending the complex structure of C", is the sentence of CH24 before Definition 1.3 (CH24 line 94) with "a", "algebraic", "given" and "manifold" removed and "on" changed to "of": every one of its seventeen words is the source's, in the source's order, eight of them consecutive. The roadmap is published under the project's licence, so the fact has to be said in its own words. For example: "there is exactly one way to make `C ∪ {o}` a normal affine variety whose restriction to C is the given complex manifold; it is smooth away from the apex o, which may itself be a smooth point, as for flat ℂⁿ". The mathematics and the locator stay.

**Summary.** All seven findings and all ten smaller remarks of the first round are repaired, and the repairs are sound: I recomputed each changed statement. Changes are still needed for four findings, each repaired by a sentence or two. The pattern of the first round's finding on conical ends recurs in the cylindrical case, where the twisted connected sum of §8.4 is called closed although §4.2 does not make its truncations compact (R01). Two sections use a supplier statement that their `*Needs:*` lines do not cite (R02, R03). One repaired sentence now follows its source almost word for word (R04). There are one small correction and one format note, neither blocking.

## Earlier findings, one by one

- **F01 (P1), repaired.** §3.1 now asks `|∇^j_(g₀)(Φ*g − g₀)|_(g₀) ≤ C_j r^(−λ−j)` "on the whole of `{r > R}`", the Conventions fix that reading, and a new bullet proves "for every R′ > R the set `M ∖ Φ({r > R′})` is compact". I checked the proof: the j = 0 bound gives `Φ*g ≤ (1 + C₀R^(−λ)) g₀`, radial segments have finite length, their limits cannot lie in `Φ({r > R})` because the r-coordinate would have to tend to a value greater than R, so they lie in K. The first Check is now a non-example, and the Euclidean-ends bullet carries m ≥ 3 and connectedness, which PositiveMass's Conventions impose.
- **F02 (P2), repaired.** §7.2 reads "equivalently, for ω positive at every point (§1.4), the 3-form … is a torsion-free G₂-structure", with the triple `(ω_I, ω_J, −ω_K)` on T⁴ as a negative control.
- **F03 (P2), repaired.** §9.2 normalises through the bilinear form `q_X(α, β) = ½(q_X(α + β) − q_X(α) − q_X(β))`, integral and primitive on `H²(X; ℤ)`, and proves the constant unique.
- **F04 (P2), repaired** in content ("smooth away from the apex o, which may be a smooth point, as for flat ℂⁿ"); the new sentence is the subject of R04.
- **F05 (P2), repaired.** "with K a closed ball and Φ the identity".
- **F06 (P2), repaired.** §9.6 takes the cospecialisation map from EtaleCohomologyFoundations §F.2.3 and cites §§F.2.1–F.2.2 for its being an isomorphism; the same pattern remains for the trace (R02).
- **F07 (P2), repaired.** The planned SpinGeometry section says the lifts "form a torsor under `H⁰(M; ℤ/2)`, so that on a connected manifold each admits exactly two lifts".
- **C01–C07, N01–N03, repaired.** The locators of §2.1 (HHN15, the paragraph after Remark 1.2: HHN15 line 89) and §6.1 (CHNP15, the remark after Theorem 2.35: CHNP15 line 747) are right; §§3.1 and 4.1 carry chart-free reasons; the lifting datum of §9.6 names K̄ and the residue identification, which is the trait of EtaleCohomologyFoundations' Conventions; §§9.4 and 9.5 define by a property; §1.4 is a section of its own; no sentence names the filed text; HHN15 and Nor23 carry their journals; §4.1 is in the roadmap's own order.

## C01 — The plan lists two prerequisites that the README uses only for a comparison and a Check

In `design/plan.json`, target 1.1 has `roadmap:CalibratedGeometry §1.1` among its prerequisites, while §1.1 of the README uses comass only in a comparison "cited and not a target" and leaves it off the `*Needs:*` line; and target 9.4 lists `target:9.3` with no mark, while the README says "§9.3 (for the third Check only)". The package stage reads the plan, so the two should agree with the README: drop the first, and mark or drop the second.

## N01 — §5.3 writes φ₀ for an arbitrary G₂-structure

The definition of §5.3 takes "two G₂-structures φ₀, φ₁", while φ₀ is the standard 3-form everywhere else, including the second Check of the same section. Other letters (φ, φ′) would avoid the clash.

## Questions for the author

- With the bound of §4.2 read on the whole of `ℝ_(>0) × S¹ × Σ`, is `V ∖ Ψ([1, ∞) × S¹ × Σ)` automatically compact? I could neither prove it nor find a counterexample (see R01); if it is, a proof in the style of §3.1's One-end bullet would be an alternative repair.
- §8.2 asks to prove that N "is an even lattice". Does the lattice notion of IntegralLattices Layer 0 require a nondegenerate form? Without the "usual hypotheses" I do not see why the image of `H²(V; ℤ)` in `H²(Σ; ℤ)` is nondegenerate. I did not open that layer's definition for this point.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.2 group, orbit, Checks | Lie algebra count; −Id | `49 − 35 = 14`, `21 − 7 = 14`; `(−Id)*φ₀ = −φ₀` (odd degree), `(−Id)*ψ₀ = ψ₀` | true | none |
| §1.3 splitting | Ω₀ = dz₁∧dz₂∧dz₃ | `Re Ω₀ = dx²⁴⁶ − dx²⁵⁷ − dx³⁴⁷ − dx³⁵⁶`; `Im Ω₀ = dx²⁴⁷ + dx²⁵⁶ + dx³⁴⁶ − dx³⁵⁷`; `ω₀²/2 − dx¹∧Im Ω₀` equals ψ₀ of the Conventions term by term | true | none |
| §1.4 route and Checks | ω = Aθ; ω = 2θ | `Σ dtᵃ∧ω_a = Σ dsᵇ∧θ_b` for `s = Aᵀt`, `dt¹²³ = det(A)⁻¹ds¹²³`; ω = 2θ: `ω_a∧ω_b = 2δ_ab(4 vol)`, `g = 8^(1/3)g₀ = 2g₀`, agreeing with the scaling law `|det A|^(1/3)` of HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | true | none |
| §2.1 scaling, constant | `(c²g, cⁿΩ)`; n = 3 | unitary frame u/c: `cⁿ·c^(−n) = 1`; `(3!/2³)^(1/2) = (3/4)^(1/2)` | true | none |
| §2.2 cone potential | route | `ι_(r∂_r)ω₀ = −½ d(r²)∘J₀`, so `ω₀ = −¼ d(d(r²)∘J₀) = ¼ dd^c r²` with `d^c f = −df∘J`, `= (i/2)∂∂̄r²` | true | none |
| §2.3 cited fact, Checks | flat ℂⁿ; ℂ⁴/±, ℂ³/± | completion ℂⁿ smooth at o; `det(−Id₄) = 1`, `det(−Id₃) = −1` | true | R04 (wording) |
| §3.1 definition, One end | K = ∅; flat ℝᵐ | limit of a radial segment as r → R cannot be `Φ(r₀, y)`, r₀ > R; complement of `{r > R′}` is the closed ball | true | none |
| §3.1 Euclidean ends | PositiveMass §0.1 | flat chart: `∇^α = ∂^α`, bound `C|x|^(−λ−#α)` for #α ≤ 2 on all of `{|x| > R}`; complement K compact; m ≥ 3 and connected from its Conventions | true | none |
| §3.1 second Check | `h = |x|^(−λ−2) sin|x|` | `∂^α h` of size `|x|^(−λ−2)`; bound `|x|^(−λ′−j)` fails iff `j > λ − λ′ + 2` | true | none |
| §3.3 | `e^(iθ)Ω` against Ω₀; a cone | limit `(e^(iθ) − 1)Ω₀`; radial segment to the apex of length r | true | none |
| §4.1 first Check | `f² = 1 + t⁻¹` | `f″ = (1+t⁻¹)^(−1/2)t⁻³ − ¼(1+t⁻¹)^(−3/2)t⁻⁴`, of order t⁻³, not exponential | true | none |
| §4.2 normalisation | model | `(du − i dt)∧(du + i dt) = −2i dt∧du`, `σ∧σ̄ = 4 vol`, `(i/8)(−8i) = 1`; `ω_∞³ = 6 dt∧du∧vol` | true | none |
| §4.2 definition with §8.4 | full cylinder, K = ∅, `Ψ = (ψ(t), u, x)` | `α = (ψ − t)du`, `β = −i(ψ − t)σ`, both 0 for t ≥ 2; truncation `(−∞, ψ(T)] × S¹ × Σ` not compact | `M_T` not closed | R01 |
| §5.1 Checks | `x₁φ₀` | `B_(cφ) = c³B_φ`: orientation follows the sign of x₁, form 0 on `{x₁ = 0}` | true | none |
| §5.2 | `λ³φ` | `g = (λ³)^(2/3)g_φ = λ²g_φ`, same Levi-Civita connection | true | none |
| §6.1 | flat T⁷; S¹ × V; twisted spin structure | Hol = {1}; Hol fixes ∂_θ, inside SU(3); parallel spinor constant with `s = −s` | true | none |
| §7.1 third Check (headline 2) | standard triple | `e¹(e⁴⁵+e⁶⁷) + e²(e⁴⁶−e⁵⁷) − e³(e⁴⁷+e⁵⁶)` is φ₀ minus e¹²³, term by term | true | none |
| §7.2 last Check | `f = 1 + ½ sin x⁰` | `ω₃² = 2f vol`, cross terms 0, `q = diag(1, 1, f)`; `d(f^(1/3)ω_I) = (1/6)f^(−2/3) cos x⁰ dx⁰²³` | true | none |
| §8.3 | A_ϑ; flat map | `r*ω^I₋ = cos ϑ ω^I₊ + sin ϑ ω^J₊`, `r*ω^J₋ = sin ϑ ω^I₊ − cos ϑ ω^J₊`; det A_ϑ = 1, A_ϑ² = Id; `(x¹↔x², x³↦−x³)` pulls `(ω_I, ω_J, ω_K)` to `(ω_J, ω_I, −ω_K)` | true | none |
| §8.4 matching (headline 3) | `F = (u, c − t, θ, r(x))`; `t(z) = e^(iϑ)z̄` | `F*(dθ∧dt∧du) = dθ∧dt∧du`; remaining terms `du∧r*ω^I₋ + dθ∧r*ω^J₋ − dt∧r*ω^K₋`; extra-twisted: `Re(dz̄∧(ω^I + iω^J)) = Re(dz∧(ω^I − iω^J))`, `−(i/2)dz∧dz̄ = −dv∧du` | true | none |
| §9.1 | K3; torus; S₁ × S₂ | `σ∧σ̄ = 4 dx₁dy₁dx₂dy₂`; π₁ = ℤ⁴; h^(2,0) = 2 | true | none |
| §9.2 | n = 1; `c′ = 2c`; e + e′ | `f = ½∫α²`; primitive integral bilinear form `∫αβ`; values of `b_(c′)` all even; `½(e + e′)² = 1` | true | none |
| §9.3, n = 1 | K3 of Picard number 0 | of K3^[1]-type only through local Torelli and density of projective periods | unsupported | R03 |
| §9.4 | polarisation; Cha16 (2.1) | coefficient of tⁿ: `(2n choose n)∫αⁿβⁿ = 2ⁿ c q(α, β)ⁿ`; `(2n)!/(n! 2ⁿ) = 1, 3` | true | none |
| §9.5 (headline 4) | K3; K3^[2] | `t/2 + 2`; `(t + 6)(t + 4)/8`, value 3, leading `1/8 = 3/4!`; degrees `2k + (4n − 2k) = 4n`, odd k drop out | true | none |
| §9.6 | n = 1; the degree map | cup product into `H⁴_ét(ℤ_ℓ(2))`; trace found in EtaleCohomologyFoundations §F.6, not in §§F.2.1–F.2.3, F.4.2 | unsupported | R02 |
| §9.7 | elliptic K3; S₁ × S₂ → S₁ | 2-forms vanish on curves; σ restricts to σ₂ ≠ 0 | true | none |
| planned spin diffeomorphisms | S⁷ ⊔ S⁷ | deck transformations ±1 per component: four lifts of the identity | true | none |

## Verified sound

- Dependency check on the design's README: `candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)` and `depcheck: 101 roadmaps, 436 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: citations of roadmaps not on main were read at the heads of the pull requests that add them (HyperkahlerAndQuaternionKahlerGeometryDictionary, pull request 6774 at dcb1c3c; LengthSpacesAndPointedLimitsDictionary, pull request 6314 at 53b7c0e; MinimalModelProgramDictionary, pull request 6482 at 392e33b), and `sections: 0 finding(s)`.
- Sources, the seeded sample (15 sections; no locator is flagged unverified by the author). Opened at the locator and found correct: §1.2 (Bry05 Definition 1, Sections 2.1, 2.4, 2.5; CHNP15 Proposition 2.4 (i)–(iv), Remark 2.7); §1.3 (CHNP15 (2.16)–(2.18)); §2.1 (CH24 Definition 1.4; HHN15, the paragraph after Remark 1.2); §2.3 (CH24 Definition 1.3 and the paragraphs around it; CH13 Definition 1.9, Theorem 1.8); §3.1 (CH13 Definition 1.11 and the remark after it; LZ26 Definition 2.5; CH24 Definition 1.4); §3.3 (CH24 Definition 1.4, Remark 1.5 (1)–(2), Proposition 1.6); §4.2 (CHNP15 Definitions 3.1 and 3.3; CGN25 Section 2.1, eq. (7)); §5.1 (CHNP15 Definition 2.29, Remark 2.30; Bry05 Definition 2); §5.2 (CHNP15 Definition 2.31, Theorem 2.35, the sentence after Definition 2.32; Bry05 Proposition 2, Remark 6); §6.1 (CHNP15 Definition 2.32 and the sentence before it, the remark after Theorem 2.35, Proposition 2.33); §9.1 (Huy99 1.1; Mat99 Definition 1); §9.2 (Huy99 1.9; DHMV24 Section 2.1); §9.4 (DHMV24 (3), (4); Huy99 1.11 (2); Cha16 Theorem 2.4 (iii), (2.1)); §9.6 (Cha16 Definition 2.3, Theorem 2.4 (i)–(iii)); §9.7 (DHMV24 Section 3; Mat99 Definition 2, Theorem 2 and the Example). For Mat01, Mat00, CH24 Theorem C and CH13 Example 4.1 I rely on the first round, which opened them.
- Supplier sections opened now: PositiveMass Conventions and §0.1; HopfRinow Layer 3 (under the completed roadmaps); EtaleCohomologyFoundations Conventions (trait), §§F.2.1, F.2.2, F.2.3, F.4.2, F.6; ComplexComparisonPartII §C6.6 and Layer C-1; K3Surfaces §§1.1, 3.1, 4.1; SpinGeometry Layer 4 (§§4.2, 4.4a); RiemannianGeometry Layer 1 and ComplexKahlerGeometry Layer 1 (headings as the plan names them); HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 and its scope at its open head. The other citations were resolved by the first round and by the section check.
- Library names at the pins: Tau Ceti `ContinuousAlternatingMap.wedge` (Analysis/Normed/Module/Alternating/Wedge/Specializations.lean; two-term determinant normalisation), `Orientation.hodgeStar` (used pointwise in Geometry/Manifold/Riemannian/HodgeStar/Basic.lean), `CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap` (Geometry/Manifold/VectorBundle/CovariantDerivative/), `CovariantDerivative.ricciTensor`, `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`, `TauCeti.Diff`, `TauCeti.DivisionOctonionReal`.
- Planned supplier additions, as statements: Riemannian holonomy (RiemannianGeometry Layer 1), spin diffeomorphisms (SpinGeometry Layer 4), deformation equivalence (ComplexKahlerGeometry Layer 1), normal complex spaces (ComplexComparisonPartII Layer C-1): each supplier is on main with that layer, each statement is general, each is listed under its supplier as a section the package adds, and no roadmap on main, open pull request or board package defines the notion (BallQuotientsAndComplexHyperbolicLattices, ShimuraVarieties and ComplexComparisonPartII use "normal complex analytic space" without defining it; TangentialBordism and FourManifolds use "Spin diffeomorphisms" without defining them). Positivity of definite triples is stated in §1.4, which says where it belongs. Every `gap:` prerequisite of the plan has an entry.
- Duplication by object, searched again at today's heads: no roadmap states G₂-structures, hypersymplectic structures, twisted connected sums, the Beauville–Bogomolov–Fujiki form, the Fujiki constant or Lagrangian fibrations. The folder is not on main, so this is no second copy.
- Organisation: nine layers named by their mathematics, order forced by the `*Needs:*` lines (1 → 5 → 6, 2 → 3, 2 → 4 → 8, 1 and 5 → 7; Layer 9 independent). No process residue, machine path, pull-request number or LaTeX delimiter in the README, the plan or the manifest.
- The Summary names no end goal; the filed text and the plan's consumers name none, so none is owed.

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry, K3Surfaces, PositiveMass; definite and hyperkähler triples and rotations: HyperkahlerAndQuaternionKahlerGeometryDictionary (its scope leaves compact IHS manifolds and higher-dimensional AC Calabi–Yau metrics out); normalised holomorphic volume forms: CalibratedGeometry; hyperkähler K3 surfaces and the K3 lattice: K3Surfaces; asymptotically Euclidean ends: PositiveMass; all cited, none restated.

Downstream use: moduli space of G₂-metrics on a twisted connected sum (CGN25), 6 clauses: closed seven-manifold `M_T` → §8.4 with §4.2 (R01: compactness has no provider); holonomy G₂ → §6.1 with the planned RiemannianGeometry section; C^∞ topology → ComplexKahlerGeometry §5.3; quotient by Diff(M) → `TauCeti.Diff`, GeometricTopology §3.1; homotopy and spin variants → §5.3 and the planned SpinGeometry section; polarising lattices and configurations → §8.2.

Downstream use: AC Calabi–Yau manifold with a given tangent cone (CH24, Theorem C), 6 clauses: complete → `IsRiemannianManifold`, HopfRinow Layer 3; Calabi–Yau → §2.1; Calabi–Yau cone → §§2.2–2.3; Φ and K → §3.1 with the Conventions reading; decay of g, J, Ω → `CovariantDerivative.iteratedCovariantDerivative`; rates → Conventions.

Downstream use: `χ(X, L) = P_X(q_X(c₁(L)))` (DHMV24, eq. (6)), 5 clauses: IHS → §9.1; q_X → §9.2; Todd classes → CharacteristicClasses §6.1; the a_i → §9.5 by their property, existence cited from Huy99, 1.11; χ → IndexTheory §7.3.

Filed text: 22 sections compared; departures: none. Carried as corrected by the first round: "Torsion-free hypersymplectic structure" (F02) and the spinor clause of "G₂-holonomy metric" (made precise by "for some spin structure"). Two filed statements are incomplete as filed and are raised here: the compactness behind "closed 7-manifold" (R01) and, after the restriction to projective S, the n = 1 clause of K3^[n]-type (R03).

Source independence: 16 passages compared with 9 sources (the definitions of §§1.2, 2.3, 3.1, 3.3, 4.1, 4.2, 5.1, 5.2, 6.1, 9.1, 9.2, 9.4, 9.7, the cited facts of §§2.3, 5.1 and 6.1); one shared, the cited fact of §2.3 (R04); largest share CHNP15, about 49 of 180 locators; contents compared with CHNP15 (Sections 2–3): independent, its two sections feed Layers 1, 4, 5, 6 and 8 with Layers 2, 3 and 7 between them, and the order of those layers is forced by the Needs lines above.

Research link: the sections are the vocabulary of Crowley–Goette–Nordström 2025 (ν̄-invariant, disconnected G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024, Debarre–Huybrechts–Macrì–Voisin 2024, Maulik–Shen–Yin–Zhang 2025 and Charles 2016; rests on the README's Downstream consumers and on the opened texts.

Scope: mainstream mathematics — Invent. Math. 239 (2025) and 241 (2025), Duke Math. J. 173 (2024) and 164 (2015), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016), Acta Math. 232 (2024); venues read from the DOIs the manifest and the filed text record, publisher pages not opened.

## Not verifiable

- CdlO90 (Nuclear Phys. B 342, pp. 246–268): paywalled, recorded as uncertified; the potential and the size rest on CH13, Example 4.4.
- The published numbering of the sources: only the arXiv texts were read (the README says it cites those).
- Kodaira's theorem in a source: I did not open one; R03 rests on the sections of K3Surfaces, which I read.
- No Lean was elaborated: this is a design and the lane does not elaborate.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in CH13 at Theorem 1.8, printed page 3: the source says every Kähler cone is the smooth part of a normal variety with one singular point; it should be with at most one singular point, the apex (flat ℂⁿ has none); affects nothing.
- **Gap** in FY17 at Lemma 2.2, printed page 5: the source says the 3-form (2) is a G₂-structure exactly when the triple spans a maximal definite subspace; it should also require a positive-determinant combination of an oriented hyperkähler triple, since (θ₁, θ₂, −θ₃) gives signature (3, 4); affects a stated result.
- **Gap** in CHNP15 at Definition 3.3, printed page 18: the source says the forms decay as t → ∞ on the complement of a compact set; it should also ask that the complement of each end piece be compact, which the full cylinder violates; affects nothing.

## For the human reviewers

- Venues: the journals in the scope line were read from the DOIs recorded in `sources.toml` and the filed text; the publishers' pages were not opened.
- Licence: all texts read are arXiv copies; CdlO90 is cited by pages without its text. One sentence of §2.3 follows CH24 closely (R04).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6a6803e00bfb8e57e72fc264e5c40e9cd833066a", "job": "REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
