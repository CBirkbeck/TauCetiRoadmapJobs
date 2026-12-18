# Review of MotivicSteenrodOperations (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** Changes are needed: nine findings, all P2. Four assert false mathematics (the ℙ^{ℓ−1} Check of §4.2, which overlooks that `v` vanishes when `Y` has a rational point; the ℓ = 2 shortcut of §6.6, false for n ≥ 3; the pushout argument of §5.3; the r = 1 case of a vanishing clause in §6.6), two leave steps unsupported (the second odd-prime Adem relation omits `a = ℓb`, which §3.1 needs; §6.6 uses `βPⁿ ≠ 0` and a spectral sequence that nothing provides), and three concern the plan's structure (a §1.1 ↔ §6.3 cycle, two targets also owned by UnstableMotivicHomotopyTheory, and mutual supply with NormVarietiesAndRostVarieties). There are six small corrections and three format notes, and nothing is left for a human to decide.

## R01 (P2) — The class `v` of §4.1 is zero whenever `Y` has a zero-cycle of degree prime to `ℓ`, so the ℙ^{ℓ−1} Check of §4.2 is false and so is its "exactly when"

A reader takes the Check as an example where the degree theorem's key identity has content. It does not, and the "In particular" sentence draws a wrong equivalence. In the cohomology sequence of `T^{d+s} → Th_Y(N) → Th_Y(N)/T^{d+s} → Σ_s T^{d+s}`, `σ_s ι_{d+s}` dies under `δ^*` once it lies in the image of `(Σ_s τ)^*`. By the collapse property of §4.1, that image is the degree map on zero-cycles. `ℙ^{ℓ−1}` has a rational point, so `v = δ^*(σ_s ι) = 0` integrally and mod `ℓ`. Hence the Check's "`c = 1` and `Q_1(t̃) = v ≠ 0`" (line 786) is false: `Q_1(t̃) = v = 0`. Likewise, "`Q_n(t̃)` is a unit multiple of `v` exactly when `s_d(Y)` is not divisible by `ℓ²`" (line 757) fails for `Y = ℙ^{ℓ²−1}`. There `ℓ² | s_d = ℓ²`, yet `Q_2(t̃) = 0 = 1·v`.

Repair: in the Check, write `Q_1(t̃) = v = 0` and say why. For an instance with content, use a conic without rational point at `ℓ = 2`: `s_1 = 2`, and the degree map has image `2ℤ`. Replace line 757 by "`c` is a unit modulo `ℓ` exactly when `s_d(Y)` is not divisible by `ℓ²`."

## R02 (P2) — The ℓ = 2 paragraph and the last Check of §6.6 claim that a group of operations is ℤ/2; it is larger for n ≥ 3

An implementer who follows "for ℓ = 2 the argument simplifies" proves nothing, and the Check presents condition 2 as automatic when it is a real restriction. Lines 1650–1651 assert `H̃^{4n,2n}(K_n, ℤ/2) = ℤ/2` on `α²` and `H̃^{4n+2,2n}(B_• K_n, ℤ/2) ≅ ℤ/2`. The Check at line 1668 repeats the second. Take `n = 3` and `k = ℂ`. `Sq⁵Sq² ∘ (mod 2)` has bidegree `(5,2) + (2,1) = (7,3)`, so it is an operation `H̃^{7,3}(−, ℤ) → H̃^{14,6}(−, ℤ/2)`. Its complex realization is `Sq⁵Sq² ι_7` in `H^{14}(K(ℤ,7); 𝔽_2)`. That class is one of Serre's polynomial generators (`(5,2)` is admissible, of excess `3 < 7`, not ending in 1), so it is independent of `Sq⁷ι_7 = ι_7²`. Likewise `Sq⁴Sq²α` is a second class in `H̃^{12,6}(K_3, ℤ/2)`, independent of `α²`. `Sq⁵Sq²` is additive but does not vanish on suspensions (`Sq⁵Sq²ι_6 ≠ 0`, excess `3 < 6`), so it satisfies condition 1 and not condition 2. HW's own ℓ = 2 proof (p. 259) contains the same claims.

Repair: replace the paragraph with the general argument at `ℓ = 2`. There `E_1^{2,4n} = H̃^{4n,2n}(K_n ∧ K_n, ℤ/2) = ℤ/2` on `α ∧ α`, and `E_1^{r,4n+2−r} = 0` for `r ≥ 3` by weight (`2n < nr`). So the kernel of the edge map has dimension at most one. Turn the Check into the negative control `Sq⁵Sq²` at `n = 3`.

## R03 (P2) — The Nisnevich step of §5.3 rests on "S^G of the square is again a pushout of sets", which is false

This is the only route given for the Nisnevich half of the invariance theorem. The text at lines 1135–1137 says that, evaluated on a hensel local scheme, `S^G(s_Q)` is a weak equivalence "because `S^G` of the square is again a pushout of sets along an injection there". Take the Zariski square `𝔸¹ = (𝔸¹ − 0) ∪ (𝔸¹ − 1)` and `G = Σ_2`. The point `{0, 1}` of `S²𝔸¹` lies in neither `S²(𝔸¹ − 0)` nor `S²(𝔸¹ − 1)`. So `S²` of the square is not a pushout at any `W`, including a field. In `S^G(K_Q)` such pairs are reached only through the mixed summands `U × V′` of `S²(U ⊔ V′)`, which is the failure of coproducts that the section itself points out. HW's proof of Proposition 14.18 has the same gap.

Repair: give the reason that holds, using `S^G = (/G)^* ∘ P` (§5.1, HW Proposition 14.7). For a `G`-local hensel `T`, `(P s_Q)(T) = s_Q(T^{⊔m}/G)`, and `T^{⊔m}/G` is a finite disjoint union of hensel local schemes, so `P(s_Q)` is a Nisnevich `G`-local equivalence. Then `(/G)^*` turns it into a Nisnevich-local equivalence (HW Lemma 14.28(2)). Definition 14.26 and Lemma 14.28(2) would move ahead of this step, since they do not use §5.3.

## R04 (P2) — The second odd-prime Adem relation of §2.4 is stated only for `a < ℓb`, but the generation argument of §3.1 needs `a = ℓb`

`P^{ℓb} β P^b` is inadmissible (it needs `ℓb ≥ ℓb + 1`), so "Generation is the Adem relations of §2.4" (line 527) cannot rewrite it. Line 464 restricts both relations to `a < ℓb`, following HW 13.6(4); Voevodsky's Theorem 10.3 prints a garbled range for this case. The relation holds at `a = ℓb` and is not empty there. At `ℓ = 3`, `a = 3`, `b = 1`, the formula gives `P³βP¹ = βP³P¹`. On `uv ∈ H^{3,2}(Bμ_3)`, with `P(u) = u` and `P(v) = v + v³`, both sides equal `v^{10}`: `P¹(uv) = uv³`, `β(uv³) = v⁴`, and the coefficient of `v^{10}` in `(v + v³)⁴` is `4 ≡ 1`.

Repair: state the second relation for `0 ≤ a ≤ ℓb`.

## R05 (P2) — The proof of §6.6 uses two inputs that no section, supplier or declaration provides

The uniqueness theorem's proof cannot be written from its `*Needs:*` line (line 1653). First, "It is not the zero operation (Voevodsky; HW §15.8)" (line 1617) is the step that identifies the one-dimensional space with `βPⁿ`. It is a citation without a locator, and no section proves it. The route in the Check uses realization (§5.6) and the classical class `βPⁿι_{2n+1}` (BordismFormalGroups §2.2), and neither is listed. Second, "gives a first-quadrant spectral sequence … (HW (15.40))" (line 1629) is the skeletal spectral sequence of a simplicial pointed motivic space. UnstableMotivicHomotopyTheory owns only a descent spectral sequence (its §1.2), and no section here states this one.

Repair: add a target showing that `βPⁿ ∘ (mod ℓ)` is nonzero on the tautological class of `B_• K_n`. One route is realization to `K(ℤ, 2n+1)` for `k ⊆ ℂ` and then base change; list §5.6 and BordismFormalGroups §2.2 in the `*Needs:*` line. Also state the skeletal spectral sequence as a target, from the cofibre sequences of the skeleta (UnstableMotivicHomotopyTheory §5.3 target 1), or cite a supplier that owns it.

## R06 (P2) — The vanishing lemma of §6.6 (HW Lemma 15.41) is false for `r = 1` as written

Line 1639 reads "vanishes if `q < nℓ` and `r ≥ 2`, and if `q = nℓ` and `p < 2nℓ`", so the second clause has no condition on `r`. Take `ℓ = 3`, `n = 1`, `r = 1`, `k = ℚ`. Then `x ↦ {7, 3}·x̄` lies in `H̃^{4,3}(K_1, ℤ/3)` (§0.1, coefficient in `H^{2,2}(ℚ, ℤ/3) = K_2(ℚ)/3`). It is additive, hence of scalar weight 1. It is nonzero, because the tame symbol of `{7, 3}` at 7 is `3^{-1} = 5`, which is not a cube mod 7. Here `q = 3 = nℓ` and `p = 4 < 6`. The proof uses only `r ≥ 2`.

Repair: write "for `r ≥ 2`, the part of scalar weight 1 vanishes if `q < nℓ`, and if `q = nℓ` and `p < 2nℓ`".

## R07 (P2) — §1.1 states a ring computation that it says is proved in §6.3, and §6.3 needs §1.1

An implementer of Layer 1 is told to prove a statement that depends on Layer 6, whose `*Needs:*` line (line 1515) lists §1.1. §1.1's finite-level paragraph says "The basis is HW Theorem 15.12, proved in §6.3" (line 255), but §1.1's `*Needs:*` line (line 260) omits §6.3. Listing §6.3 there would close a cycle. Nothing in Layers 1–4 uses the finite-level statement, and §6.3 already has the ring for `V = W_n` (HW Corollary 15.17).

Repair: move the finite-level paragraph into §6.3, after its Theorem 15.12, where it depends on nothing later.

## R08 (P2) — Two targets of §§0.1–0.2 are also targets of UnstableMotivicHomotopyTheory, so each has two owners

The Yoneda bijection of §0.1 ("Prove the Yoneda statement … (HW Lemma 13.2)", lines 117–119) is UnstableMotivicHomotopyTheory §5.2 target 8, with the same `p ≥ q` range and the same locator. The description of bistable operations by compatible classes on `K_n` in §0.2 (lines 165–169, Voevodsky Propositions 2.6–2.7) is that roadmap's §5.3 target 5. This roadmap's own supplier contract already takes "the Yoneda description of operations" from that roadmap's §§5.1–5.4, while the supplier's scope section gives cohomology operations to this roadmap.

Repair: keep one owner. Either §§0.1–0.2 cite those two targets instead of proving them, or UnstableMotivicHomotopyTheory drops them, as its own scope section implies.

## R09 (P2) — This roadmap and NormVarietiesAndRostVarieties supply each other

The two roadmaps have no single direction of supply, so neither can precede the other in the merge order. §4.4's `*Needs:*` line (line 927) and the contract "From TauCetiRoadmap.NormVarietiesAndRostVarieties" (line 1791) take the definition of `ν_i`-varieties from NormVarietiesAndRostVarieties §0.2. That roadmap's §1.4 `*Needs:*` line, and its contract "From MotivicSteenrodOperations", take §§3.3 and 4.3 from this one. The dependency check passes only because the section graph is acyclic.

Repair: move the one-line definition down. §4.4 already writes it out in full from AlgebraicCobordismAndDegreeFormulas §3.2, so it can become this roadmap's own (or AlgebraicCobordismAndDegreeFormulas's). NormVarietiesAndRostVarieties §0.2 would then cite it.

## C01 — Most declarations of `Suggested.lean` ask an implementer for nothing

`not_isAdmissible_one_one`, `adem_three_one_one`, `milnorQ_one`, `ker_eq_range_of_comp_sub_comp_eq_smul` and `hasScalarWeight_one_of_addMonoidHom` are proved in the file. `isEvenObject_unit` closes with `simp [IsEvenObject, unitors_inv_equal]`, and `HasScalarWeight.mul` with `simp_all [HasScalarWeight, pow_add, mul_comm, mul_left_comm, mul_assoc]`, each checked against the pinned Mathlib. `HasScalarWeight.zero_of_pred` is Fermat's little theorem. Several also mirror README Checks (the `P¹P¹` and `P¹P¹ = 2P²` Checks, and the "algebra behind the theorem" Check of §4.4). Only `linearIndependent_dualMonomial` and `span_range_dualMonomial` ask for real work; they are true for every commutative `H`, `τ`, `ρ` by a Gröbner-basis argument. One option is to mark the rest as sanity checks, or to leave them as README Checks. The docstring already says why no headline is statable.

## C02 — The divisibility sentence of §4.2 understates its supplier

"in characteristic `0` this is proved there" (line 749): AlgebraicCobordismAndDegreeFormulas §3.2 proves `ℓ | s_d(X)` over every field (Merkurjev, Theorem 8.2). Say so.

## C03 — The Chow comparison is cited to the wrong section of MotivesAndAlgebraicCycles

The contract (line 1773) and §4.1's `*Needs:*` line attribute `Hom(M(X), R(b)[2b]) = CH^b(X) ⊗ R` to §4.18. On main, that section has duality and Hom between motives of smooth projective varieties. The comparison `H^{a,b}(X, R) ≃ CH^b(X, 2b − a; R)` is §4.17. Cite §4.17 for it, in the contract and in §4.1.

## C04 — The overview's symmetric-power theorem drops a hypothesis

Lines 37–40 say that for `(ℓ−1)!` invertible, `S^ℓ_tr` "fits into distinguished triangles relating `S^ℓ_tr(M)[1]`, `S^ℓ_tr(M[1])` and `M^{⊗ℓ}`". The triangles of §5.5 are for `M` even or odd. Add "for `M` even or odd".

## C05 — The downstream-consumer entry for NormVarietiesAndRostVarieties describes uses that roadmap does not make

Line 1681 says it "applies §§4.4 and 4.5 to the norm varieties it constructs". Its head cites §§3.3 and 4.3 (in its §1.4) and only mentions §4.4. The entry would name §§3.3 and 4.3.

## C06 — The pull request's description misstates this roadmap in two places

Its bullet for this roadmap omits the motivic degree theorem (§4.5), one of the three results the roadmap is for. Its opening sentence says the roadmaps are added "with layers following Haesemeyer and Weibel", which describes the arrangement as taken from a source; Layers 0–3 here follow Voevodsky's construction. Add the degree theorem to the bullet, and say "built on the proof in Haesemeyer and Weibel" instead.

## N01 — The README names none of the 22 declarations of `Suggested.lean`

A reader cannot match a formal statement to its README item. It would help to name the two dual-algebra statements in §3.2, and the even/odd predicates and scalar weight in §§5.5 and 6.2.

## N02 — The module docstring does not name every headline that cannot be stated

It names the operations `P^i`, Margolis homology and symmetric powers. It could also name the motivic degree theorem (§4.5) and the uniqueness of `βPⁿ` (§6.6), with the missing carrier (motivic cohomology of `Č(X)` and of `B_• K_n`).

## N03 — The heading of §6.6 carries a locator

"(HW Thm 15.38)" belongs in the text, as in every other section.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 vanishing range and Checks | self-maps of `ℤ/ℓ`; `H^{2,1}→H^{3,1}` | pointed maps `ℓ^{ℓ−1}`, additive `ℓ`; `a_1 ∈ H^{1,0}(k)=0`, `a_i` of negative weight | holds | R08 (ownership) |
| 0.2 weight-zero uniqueness | ℓ=3, a=1; ℓ=2 | `(βι)²≠0` in `H^8(K(ℤ/3,3))`, kills suspensions, `2²≠2` in ℤ/3; ℓ=2: only product `ι²=Sq^{2a+1}ι` | README right, HW 13.4.1 wrong | none |
| 0.2 Bockstein Checks | `k=ℚ(ζ_3)`, `μ_9⊂k` | cube root of ζ_3 is primitive 9th root, degree 6 over ℚ; `β(x^ℓ)=ℓx^{ℓ−1}βx=0` | holds | none |
| 1.1 relation `u²=τv+ρu` | apply β at ℓ=2 | right `ρv+ρv=0`; left `vu+uv=0` mod 2; ℓ odd `u²=−u²` | consistent | none |
| 1.1 finite-level ring | `dim V=n`, `H^{2n,n}` | coefficients in `H^{2n−2i,n−i}`, `H^{2n−2i−1,n−i−1}` with p>q, so `vⁿ=0` | true, but rests on §6.3 | R07 |
| 1.2 restrictions of c, d | ℓ=2, ℓ=3 | `Π(iv)=(ℓ−1)!v^{ℓ−1}=−v^{ℓ−1}`; `β̃(uv^{ℓ−2})=v^{ℓ−1}`; ℓ=3: c∈(3,2), d∈(4,2) | holds | none |
| 1.3 Euler class formula | `x=e(M)` on `Bμ_ℓ` | `Π_{i<ℓ}(x+iv)=x^ℓ−xv^{ℓ−1}` over 𝔽_ℓ | holds | none |
| 2.1 `P^i=D_{n−i}` | x of (2,1) | `D_0=x^ℓ`, `D_1=x`; bidegree of `D_{n−i}` is `(2n+2i(ℓ−1), n+i(ℓ−1))` | matches Voevodsky §9 | none |
| 2.2 instability (headline) | u, v; τ at ℓ=2 | `P^iu=0` (i≥1), `P^iv=0` (i≥2); `Sq²τ=0`, `Sq²(τ²)=τρ²` | holds | none |
| 2.3 Cartan ℓ=2 (headline) | Sq¹ of even formula; `x=y=u` | `Sq¹(τ·)=ρ·`, `Sq¹Sq^{odd}=0`; `Sq²(u²)=τv²` both ways | holds | none |
| 2.4 Adem ℓ=2 (headline) | a=b=1 | `Sq²Sq²=τSq³Sq¹`; `Sq²Sq³=Sq⁵+Sq⁴Sq¹+ρSq³Sq¹` | holds | none |
| 2.4 second odd relation | ℓ=3, a=3, b=1, on `uv` | `P³βP¹(uv)=P³(v⁴)=v^{10}=βP³P¹(uv)`; case excluded by `a<ℓb` | gap | R04 |
| 3.1 admissible basis (headline) | ℓ=2 bidegree (4,2), `k=k̄` | basis `Sq⁴`, `τSq³Sq¹`; `P^{ℓb}βP^b` inadmissible | generation unsupported | R04 |
| 3.2 dual algebra (headline) | ℓ=2 relation bidegrees | each term in `A_{2^{i+2}−2, 2^{i+1}−2}`; ξ_i weight `ℓ^i−1` from Voevodsky's q(I) | holds | none |
| 3.3 Q_1 at ℓ=2 | `Q_1(u)`, `Q_1(xy)` | `Sq³u+Sq²v=v²`; `Q_1x·y+xQ_1y+ρSq¹xSq¹y` | holds | none |
| 4.1 normal bundle of ℙ¹ | Y=ℙ¹ | `[N]+[T]=(4−2L)+(2L−1)=3`, s=2 | holds | none |
| 4.2 `Q_n(t̃)=cv` | `ℙ^{ℓ−1}`; `ℙ^{ℓ²−1}` | degree map onto, so `v=0`; Check claims `v≠0`; `ℓ²∣s_d` yet `0=1·v` | Check and equivalence false | R01 |
| 4.3 Č(X) for Galois X | `Spec L`; real conic | `H^{p,1}=H^{p−1}(G,L^×)`: `k^×`, 0; CH_0 degree image `2ℤ` | holds | none |
| 4.4 Margolis exactness (headline) | sign check, ℓ odd | twice: `(−1)^{p+1}cQ_ix+(−1)^pcQ_ix=0`; unsigned form gives `2cQ_ix` | README sign right | none |
| 4.5 degree theorem (headline) | X(k)≠∅; n=0; M=E | no α (`H^{p,q}(k)=0`, p>q); `Hom(E,E)=R`; `α∘id≠0` | holds | none |
| 5.1 Checks | `S²(𝔸²)`, `S^m(S⁰)` | `𝔸²×{xy=z²}`; `{0,…,m}`, `S̃^m(S⁰)=S⁰` | holds | none |
| 5.2 Checks | wreath product order | `(ℓ!)^{ℓ+1}`, ℓ-part `ℓ^{ℓ+1}=v_ℓ((ℓ²)!)` | holds | none |
| 5.3 Nisnevich step | `𝔸¹=(𝔸¹−0)∪(𝔸¹−1)`, `G=Σ_2` | `{0,1}∈S²𝔸¹` in neither `S²(𝔸¹−0)` nor `S²(𝔸¹−1)` | stated reason false | R03 |
| 5.4 quotients | X=𝔸¹, G=Σ_m | `𝔸^m/(𝔸^m−0)=T^m`, matching `S^m_tr(𝕃¹)=𝕃^m` | holds | none |
| 5.5 parity (headline) | `R[n]`, `𝕃^a[b]` | swap on `R[n]⊗R[n]` is `(−1)^{n²}=(−1)^n` | holds | none |
| 5.6 Nakaoka, closed forms | ℓ=2, n=2,3; b=1..4 | `S⁴`; degrees 5, 6; `0`, `R[2ℓ]`, `R[2ℓ+1]⊕R[2ℓ+2]`, `R[4ℓ]⊕R[2ℓ+2]⊕R[2ℓ+3]` | holds, matches HW 14.38 | none |
| 6.2 scalar weight | `x+x²`, ℓ odd; `H^{0,0}` | weight s would need `2≡4` mod ℓ; exactly ℓ operations of each weight | holds | none |
| 6.3 `S^ℓ(𝕃ⁿ)` (headline), 15.15 | n=1; `V=W_n` | `𝕃^ℓ`; invariants `1+2(n−1)+1=2n`; realized degrees match Nakaoka | holds | none |
| 6.3 Corollary 15.27 | b=1..5 | `A`, `A[1]⊕𝕃^{aℓ}[2ℓ]`, `A[2]⊕𝕃^{aℓ}[2ℓ+1]⊕𝕃^{aℓ}[2ℓ+2]`, b=5 with c=2 | matches HW | none |
| 6.4 Lemma 15.29 | X=Spec k; q>i | `H^{n,i−q}(k)`; 0 | holds | none |
| 6.5 Lemma 15.39 | m<ℓ−1, m=ℓ−1, m=ℓ | `q=nm=ns`; `q=n(ℓ−1)`; weights `n+j(ℓ−1)>n` | holds (last Check needs ℓ odd) | none |
| 6.6 ℓ=2 paragraph (headline) | n=3, k=ℂ | `Sq⁵Sq²∘red` realizes to Serre generator `Sq⁵Sq²ι_7`, independent of `ι_7²` | false | R02 |
| 6.6 clause 2 of 15.41 | ℓ=3, n=1, r=1, k=ℚ | `x↦{7,3}x̄`, additive, nonzero (tame symbol 5, not a cube mod 7) | false for r=1 | R06 |
| 6.6 γ, `D_2` | ℓ=2, 3 | `γ=α∧α`; `α²∧α+α∧α²`; `dim D_2=ℓ−1` | holds | none |
| 6.6 proof inputs | Needs line | `βPⁿ≠0` and skeletal spectral sequence: no provider | unowned | R05 |
| Lean `IsAdmissible` | `P¹P¹`; `P³βP¹` at ℓ=3; `P¹β` | false; false (4≤3 fails); true | matches 3.1 | none |
| Lean dual basis | any commutative H, τ, ρ | weights τ_i↦2^i+1, ξ_{i+1}↦2^i make `τ_i²` leading, pairwise coprime: Gröbner basis | true | none |
| Lean `isEvenObject_unit`, `.mul` | one-tactic probe at the pin | each closes with one `simp`/`simp_all` | padding | C01 |
| Lean `zero_of_pred` | ℓ=2, ℓ=3 | weight 1 mod 2 gives `φ(2x)=0`; `m^{ℓ−1}≡1` | true | none |

Downstream use: Margolis exactness (§4.4, used by NormResidueIsomorphism), 8 clauses: perfect `k`, `ℓ ≠ char k` → Conventions; smooth X → Conventions; `Č(X)`, `Σ̃Č(X)` → §4.3; `H̃^{*,*}(−, ℤ/ℓ)` → UnstableMotivicHomotopyTheory §§5.2–5.3; `Q_i` → §3.3; ν_i-variety → NormVarietiesAndRostVarieties §0.2 (R09); `s_d` → AlgebraicCobordismAndDegreeFormulas §3.2; exactness → §4.4 Proposition via §§4.1–4.2, and §4.3 for i = 0.

Downstream use: motivic degree theorem (§4.5), 9 clauses: ν_n-variety → NormVarietiesAndRostVarieties §0.2; `E = R_tr(Č(X))` → §4.3 and UnstableMotivicHomotopyTheory §5.1; DM → MotivesAndAlgebraicCycles §4.6; α ∈ `H^{p,q}(Č(X))` → UnstableMotivicHomotopyTheory §5.2 target 4; `Q_n` → §3.3; π → §4.3; `τ′` → §4.1 with §4.3; M, λ, y → hypotheses; conclusion → §4.5 proof via §§4.2, 4.4 and MotivesAndAlgebraicCycles §4.18.

Downstream use: uniqueness of βPⁿ (§6.6, used by NormResidueIsomorphism §5.2), 8 clauses: operations ↔ classes on `B_• K_n` → §6.1 and UnstableMotivicHomotopyTheory §5.2 target 8; condition 1 (scalar weight) → §6.2; simplicial suspension → UnstableMotivicHomotopyTheory §5.3 target 3; `βPⁿ` → §§2.1–2.2; reduction mod ℓ → UnstableMotivicHomotopyTheory §5.3 target 6; vanishing of `E_1` terms → §§6.4–6.5; skeletal spectral sequence → **no provider** (R05); `βPⁿ ∘ red ≠ 0` → **no provider** (R05).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | UnstableMotivicHomotopyTheory §2.3 | yes | yes |  |
| 0.1 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 0.1 | UnstableMotivicHomotopyTheory §5.2 | yes | yes | target 8 is the Yoneda bijection §0.1 restates (R08) |
| 0.1 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 0.2 | UnstableMotivicHomotopyTheory §4.1 | yes | yes |  |
| 0.2 | UnstableMotivicHomotopyTheory §5.2 | yes | yes |  |
| 0.2 | UnstableMotivicHomotopyTheory §5.3 | yes | yes | target 5 is the bistable bijection §0.2 restates (R08) |
| 0.2 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 0.2 | BordismFormalGroups §2.2 | yes | yes | Serre–Cartan computation of H^*(K(ℤ/p,n)) |
| 1.1 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §4.2 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §4.3 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 1.1 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 1.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §4.2 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §4.3 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 1.2 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 1.2 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §4.2 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §4.3 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §5.2 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 1.3 | MotivesAndAlgebraicCycles §4.1 | yes | yes |  |
| 1.3 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 3.1 | BordismFormalGroups §2.2 | yes | yes | classical A_ℓ, admissible basis |
| 4.1 | UnstableMotivicHomotopyTheory §2.3 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §3.2 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.13 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.18 | yes | partly | duality yes; H^{2d,d}=CH^d is in §4.17 on main (C03) |
| 4.2 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.2 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 4.2 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes |  |
| 4.3 | UnstableMotivicHomotopyTheory §0.1 | yes | yes |  |
| 4.3 | UnstableMotivicHomotopyTheory §2.3 | yes | yes |  |
| 4.3 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 4.3 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.3 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 4.3 | MotivesAndAlgebraicCycles §4.3 | yes | yes |  |
| 4.3 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 4.3 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 4.3 | SchemeAndStackFoundations §2.15 | yes | yes | étale cohomology of fields, Hochschild–Serre |
| 4.4 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 4.4 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.4 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 4.4 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes |  |
| 4.4 | NormVarietiesAndRostVarieties §0.2 | yes | yes | NormVarietiesAndRostVarieties §1.4 cites this roadmap back (R09) |
| 4.5 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 4.5 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.5 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 4.5 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 4.5 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 4.5 | MotivesAndAlgebraicCycles §4.18 | yes | yes | dualizability of M(Y) |
| 4.5 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes |  |
| 5.1 | UnstableMotivicHomotopyTheory §0.1 | yes | yes |  |
| 5.1 | UnstableMotivicHomotopyTheory §0.2 | yes | yes |  |
| 5.1 | UnstableMotivicHomotopyTheory §0.3 | yes | yes |  |
| 5.2 | MotivesAndAlgebraicCycles §4.1 | yes | yes |  |
| 5.2 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 5.2 | MotivesAndAlgebraicCycles §4.8a | yes | yes |  |
| 5.3 | UnstableMotivicHomotopyTheory §0.2 | yes | yes |  |
| 5.3 | UnstableMotivicHomotopyTheory §0.3 | yes | yes |  |
| 5.3 | UnstableMotivicHomotopyTheory §0.4 | yes | yes | targets 2, 4, 6 |
| 5.3 | UnstableMotivicHomotopyTheory §1.2 | yes | yes | target 7, second consequence |
| 5.3 | UnstableMotivicHomotopyTheory §2.1 | yes | yes | target 7, first consequence |
| 5.3 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §0.3 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §1.1 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §1.3 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 5.5 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 5.5 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 5.5 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §0.4 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §0.5 | yes | yes | target 2 (left Quillen) |
| 5.6 | UnstableMotivicHomotopyTheory §1.2 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §2.1 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.1 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.8a | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 5.6 | EtaleHomotopyTypes §5.2 | yes | yes | Sing_an of simplicial complex schemes; used after base change to ℂ |
| 6.1 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 6.1 | UnstableMotivicHomotopyTheory §5.2 | yes | yes |  |
| 6.1 | MotivesAndAlgebraicCycles §4.1 | yes | yes |  |
| 6.1 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 6.1 | MotivesAndAlgebraicCycles §4.8a | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §4.3 | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 6.3 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 6.3 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 6.3 | MotivesAndAlgebraicCycles §4.13 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.19 | yes | yes |  |

- Source locators checked against the text: 33 in Voevodsky, *Reduced power operations* (§2 Corollaries 2.9–2.10, Propositions 2.6–2.7; 3.7–3.8; §6 through Lemma 6.17; §9; Theorems 10.2–10.3; Lemma 11.1; (12.3)–(12.5), Corollary 12.5, Theorem 12.6, Lemma 12.11, Remark 12.12; Theorem 14.2, Corollaries 14.3–14.4). About 90 in HW (Definition 1.17, §1.5, Lemma 4.4, Chapter 13 through Theorem 13.25, Chapter 14 from Lemma 14.16, Chapter 15 throughout). All 15 sampled targets were checked.
- Library declarations opened at the pins: `unitors_inv_equal` (Mathlib/CategoryTheory/Monoidal/CoherenceLemmas.lean). Mathlib and Tau Ceti were searched for motivic cohomology, Steenrod and Margolis carriers: none exist (Tau Ceti has only the Nisnevich site, under TauCeti/AlgebraicGeometry/Sites/Nisnevich), so the docstring's account of what is not statable holds.
- Cross-roadmap citations resolved: 115 rows above, against main for MotivesAndAlgebraicCycles, BordismFormalGroups, EtaleHomotopyTypes and SchemeAndStackFoundations, and against this pull request's head for UnstableMotivicHomotopyTheory, AlgebraicCobordismAndDegreeFormulas and NormVarietiesAndRostVarieties. The prose reference to NormResidueIsomorphism §4.4 (`Lc_#`, HW Proposition 6.23) also resolves.
- Dependency check output: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `sorry` warnings (lines 100, 104, 155, 177, 183). A copy of the file with `#check @name` for all 22 declarations shows every instance binder present, so no section binder is lost. The one-tactic probes of C01 were elaborated the same way.
- Overlap check: read MotivicHomotopyAndCobordismDictionary (#6633 head), MotivesAndAlgebraicCycles (main), StableHomotopyKTheoryPartII (main) and BordismFormalGroups (main). The only shared objects are the classical Steenrod algebra and the Serre–Cartan computation, owned by BordismFormalGroups §2.2 and cited here. Within this pull request, UnstableMotivicHomotopyTheory shares two targets (R08) and NormVarietiesAndRostVarieties supplies in both directions (R09).

Source independence: 18 passages compared with 2 sources (Voevodsky, *Reduced power operations*, and HW), none shared beyond formulas and short standard phrases; largest share HW, about 145 of about 220 locators. Contents compared with HW: Layers 5–6 track HW Chapters 14–15 in the order the `*Needs:*` lines force (§5.2←5.1, §5.3←5.1–5.2, §5.4←5.1–5.3, §5.5←5.2–5.3, Layer 6←Layer 5, §6.4←6.1 and 6.3, §6.5←6.1–6.4, §6.6←6.1–6.5). The roadmap makes its own cuts: §5.6 realization, HW §1.5 moved into Layer 4, HW 15.2 omitted, 15.4–15.5 merged. No finding.

Research link: Layers 4 and 6 are the Margolis exactness, the motivic degree theorem and the uniqueness of βPⁿ that Voevodsky (*On motivic cohomology with ℤ/ℓ-coefficients*, Annals 2011) and Haesemeyer–Weibel (2019, Chapters 5 and 13–15) use to prove the norm residue theorem. This rests on the README's motivation and on HW §§13.6–13.7 and 15.8, which I read.

Scope: mainstream mathematics — headline targets are stated in Voevodsky, Publ. Math. IHÉS 98 (2003), checked on Numdam, and Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019, DOI 10.23943/princeton/9780691191041 resolved. No cited author is the pull request's author.

## Not verifiable

- Suslin–Voevodsky, Invent. Math. 123 (1996), 5.16 and 6.8: outside the sample and not opened. It is cited through HW §14.2 and Theorem 15.1, which I checked.
- Morel–Voevodsky §3.3, Voevodsky *Motivic cohomology with ℤ/2-coefficients* Theorem 2.11, Voevodsky *Motivic Eilenberg–MacLane spaces* Theorem 2.58, Nakaoka 1957, Dold 1958 and Whitehead X.2.2: outside the sample and not opened. The statements they back were checked against HW or by direct computation.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged the two Cartan formulas of §2.3 (lines 431–432 and 439–440). Each is one inline code span broken across a line, so the `^{…}` and `_{…}` it found are inside code.

## Source issues

- **Misprint** in Voevodsky2003RPO at Lemmas 6.13 and 6.15, pp. 25–27: the source says `p_ζ^*(d) = −u^{l−1}` and `p_ζ^*(c) = −vu^{l−2}`; it should be `−v^{l−1}` and `−uv^{l−2}` (u and v interchanged relative to Lemma 6.5); affects nothing.
- **Misprint** in Voevodsky2003RPO at Proposition 9.6, p. 36: the source says the odd-degree Cartan sum contains `Sq^{2r}(u) ∧ Sq^{2i−2r−1}(v)`; it should be `Sq^{2i−2r+1}(v)`, as the degrees require; affects nothing.
- **Misprint** in Voevodsky2003RPO at Theorem 10.3, p. 42: the source says the second relation holds for "0 ≥ a ≥ lb"; it should be `0 < a ≤ lb`; affects nothing.
- **Misprint** in Voevodsky2003RPO at (12.3), p. 49: the source says the coaction on v involves τ_i and on u involves ξ_i; it should be the reverse, as (12.4)–(12.5) show; affects nothing.
- **Misprint** in Voevodsky2003RPO at Theorem 12.6, p. 50: the source says ξ_i lies in weight `l^i − 2`; it should be `l^i − 1`, as q(I) on p. 49 gives; affects nothing.
- **Error** in HaesemeyerWeibel2019 at Example 13.4.1, p. 204: the source says the operations vanishing on suspensions form a line spanned by βP^a; for ℓ = 3, a = 1, x ↦ (βx)² is another; it holds only with a scaling condition; affects a stated result.
- **Gap** in HaesemeyerWeibel2019 at 13.6(4), p. 206: the source says the relation for P^iβP^j holds for i < jℓ; it should also be stated for i = jℓ, where P^{jℓ}βP^j is inadmissible; affects a stated result (the admissible basis).
- **Misprint** in HaesemeyerWeibel2019 at the proof of Theorem 13.20, p. 213: the source says P^{r_n}(t̄_N) is s_d(T_Y)·t̄_N; it should be s_d(N)·t̄_N = −s_d(T_Y)·t̄_N, a second omitted sign cancelling it; affects nothing.
- **Error** in HaesemeyerWeibel2019 at Proposition 13.23, p. 215: the source says Q_iΦ − ΦQ_i is multiplication by c; for ℓ odd the derivation signs give Q_iΦ + ΦQ_i = −c with its product order; affects nothing.
- **Gap** in HaesemeyerWeibel2019 at the proof of Proposition 14.18, p. 227: the source says S^G(−)(W) commutes with colimits, so S^G of an upper distinguished square is a pushout; S² misses the pair {0,1} for 𝔸¹ = (𝔸¹−0) ∪ (𝔸¹−1); affects the proof.
- **Error** in HaesemeyerWeibel2019 at the proof of Theorem 15.38 for ℓ = 2, p. 259: the source says H̃^{4n,2n}(K_n) and H̃^{4n+2,2n}(B•K_n) are ℤ/2; for n = 3, Sq⁴Sq² and Sq⁵Sq² give more; the edge-map argument still proves the theorem; affects the proof.
- **Gap** in HaesemeyerWeibel2019 at Lemma 15.41, p. 259: the source says the second vanishing clause holds with no condition on r; it needs r ≥ 2 (x ↦ {7,3}x̄ at ℓ = 3 over ℚ, r = 1); affects nothing.

## For the human reviewers

- none
