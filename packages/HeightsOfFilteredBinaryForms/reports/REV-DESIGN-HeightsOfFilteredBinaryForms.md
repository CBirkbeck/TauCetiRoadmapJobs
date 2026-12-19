<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39227#issuecomment-7860486783 -->
Review (claude) of 0d88936

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, none shared; largest share AAC26, 42 of 42 source lines; contents compared with AAC26 (file list of its two folders): independent.

**Research link:** Layers 1–8 formulate, as mathematics, the framework of filtered binary forms, Frobenius limits and degree bounds for sections of the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups; rests on the README's References and the source files read. No refereed statement of these results was found.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (arithmetic geometry of filtrations and heights). No cited author matches the submitting account.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two Examples lines say the opposite of the Checks they summarise

   A reader who takes the Examples as the short record of the layer learns two false facts. In the Examples of Layer 7 (line 1106) the placed fibre of one point is described as "rounding const_(1/2) up to const_1". The value is const_0: the discretisation with mesh 1 and offset 0 has value `y_⌈a⌉` at a, so `disc_(1,0)(const_(1/2))_a = W` exactly when `⌈a⌉ ≤ 1/2`, that is `a ≤ 0`. The Check of 7.2 (line 1031) computes const_0, the Check of 7.3 (line 1054) repeats it, and ArakelovDegreesOnArithmeticGaussianGeometriesPartII (Conventions, Filtrations) has the same witness `disc_(1,0)(const_(1/2)) = const_0`. Rounding is downwards, and the distance to `z_a` is `mass^(1/2)/2` either way, so only the direction is wrong; but the direction is the point of the example (it is why the Frobenius limit, not the placed fibre, recovers const_(1/2)).

   In the Examples of Layer 6 (line 975), "one point, where the slope inequality is an equality" is refuted by the second Check of 6.7 (line 946), which has one point: for c the tautological filtration, the point 0, R = 1 and z = 1_L with L ≠ K·(0, 1), `T_E(c) = δ − 1 = −1`, while `gp(c, h_E) = 0` and `⟨c(p), h_E(p)⟩ = rank(K·p ∩ L) ≥ 0`. Equality holds at c = h_E (6.7(c)), for every number of points.

   The smallest change: write "rounding const_(1/2) down to const_0" in line 1106, and "one point, where the slope inequality at c = h_E reads ‖z‖² = ‖z‖²" (or "where the distance bound is an equality", which is the Check of 6.8) in line 975. Both replacements are true on the instances above.

**Summary.** The design is sound in its stated results: every sampled locator opens on the cited file, every supplier section exists and states what is used, and the recomputed Checks agree with the theorems. It needs one change before acceptance: two lines of the `### Examples` lists (Layers 7 and 6) assert what the Checks of the same layers refute. There are five small corrections and three format notes, none blocking.

## C01 — The levels of 7.1 are located in the wrong file

The source line of 7.1 (line 1005) gives "LC/ValuationBound.lean for the levels". The identity `(q·z)_(qR−j) = z_(R−⌊j/q⌋)` is in LC/PowIdentity.lean (AAC26, PowIdentity.lean lines 39–40), next to the statements cited for (a) and (b). LC/ValuationBound.lean (lines 22–40 of its extraction) holds the lower bound for the jet pairing that the scope section excludes and the form of (b) for a Frobenius datum and for `p^i`; no step identity is in it. Cite PowIdentity.lean for the levels, and ValuationBound.lean, if at all, for (b) at a Frobenius datum.

## C02 — The route of 5.3(a) applies 2.2(g) to a bound that does not have its form

2.2(g) (line 217) asks for `ϱ·e − C ≤ rank 𝔟(e) ≤ ϱ·e`. The route of 5.3(a) (line 631) supplies `rank S(e) + (e′ − e)·ρ_e ≤ rank H_e(e′) ≤ rank S(e) + (e′ + 2ΣR − e)·ρ_e`, whose upper side is `ρ_e·e′ + (rank S(e) + (2ΣR − e)·ρ_e)`, with a constant that can be positive: for one point, R = 1, z = 1_S and e = 1 it is `(e′ + 2)·rank S`, against `ϱ·e′ = e′·rank S`. The conclusion rank H_e = ρ_e is true (H_1 = const S here), and it follows from 2.2(c), since `rank 𝔟(e)/e → rank 𝔟`. State 2.2(g) with a constant on both sides, `ϱ·e − C ≤ rank 𝔟(e) ≤ ϱ·e + C`; its route is unchanged, and 3.2 uses the special case.

## C03 — "In degree p·m" in the second Check of 2.5 means forms of degree p·m, not Form_(pm)

Everywhere else "in degree e" is Form_e (forms of degree e − 1). In Form_(pm) the forms with only the component F_0 are spanned by `X^(pj)·Y^(pm−1−pj)`, which are not forms in X^p and Y^p. The claim (line 319) is true in Form_(pm+1), where e_0 = m + 1 and s_0 = 0, and that is what Tau Ceti `TauCeti.SpecialLinear.frobeniusBinaryForms k p m` is (homogeneous of degree `p * m`, in the range of `MvPolynomial.expand p`; `TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Frobenius.lean`). Write "among the forms of degree p·m, that is in Form_(pm+1)".

## C04 — The line ℓ₃ in the Checks of 6.8 and 7.4 must differ from ℓ₁ and ℓ₂

"(b) reads 0 + 0 < 1" (line 968) and "(5) reads 0 + 0 ≤ 1" (line 1083) hold for a third line. For ℓ₃ = ℓ₁ the left side is `⟨1_(ℓ₁), 1_(ℓ₁)⟩ + 0 = 1` and (b) is an equality. Say "a third line ℓ₃".

## C05 — The shift law is cited as an item of ContinuousRankLatticesAndFiltrationsPartII §8.1 that the section does not display

The route of 6.2 (line 805) and the contract line for §8.1 (line 1299) give `⟨x, shift_a(y)⟩ = ⟨x, y⟩ + a·m(x)` as what §8.1(a) states. §8.1(a) at the open head states `⟨φ∘x, ψ∘y⟩ = ∫ φ(s)ψ(t) dν_(x,y)`; the shift law is its case φ = id, ψ(s) = s + a, with shift_a = (s ↦ s + a)∘x from ContinuousRankLatticesAndFiltrations §3.3(b). Say "by §8.1(a) with ψ(s) = s + a", so that a reader who opens §8.1 finds what is cited.

## N01 — The items of 7.3–7.5 are numbered (1), (2), (4); (3), (5)–(8), (10); (9) with no word on the numbering

One sentence at the head of Layer 7 (the laws are numbered (1)–(10) across 7.3–7.5) would do, or letters per section as in the other layers.

## N02 — The first bullet of "Outside this roadmap" (line 1254) gives the estimates at integer points to HeightsOfFilteredBinaryFormsPartII without saying that it is planned

The second bullet and the Downstream consumers section say "planned"; the first could say it too.

## N03 — Three Needs lines omit a section the route uses

3.1 uses 1.1(c) for `ev_(s′)(l_s·f) = l_s(s′)·ev_(s′)(f)`; 7.1(b) uses 5.1(c) for `S(n) ⊆ H_n(n)`; 6.2(d) leans on the argument of 1.2(c). None creates a cycle (each is implied by a listed section).

## Verified sound

**Principles.** No route-specific shortcut (no restriction to good primes: 8.1(a) characterises the primes with reduced data, 8.2 holds for every finite set of primes off supp ν); no re-planned roadmap; supply is one-directional; no copied passage; no algorithm. The one statement planned for a supplier (product filtrations) is stated in 6.1 as a section of its own with the sentence naming ContinuousRankLatticesAndFiltrationsPartII Layer 8, which is the rule for a supplier that is still a pull request; the text has no gap token and no "must provide" line.

**Dependency check** (output):

    candidate: HeightsOfFilteredBinaryForms is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 159 edges, 0 problem(s)

No UPWARD or CYCLE line. Inside the roadmap the Needs lines run 1 → 2 → 3, 1 → 4 → 5 → 6 → 7 and 4, 5 → 8; no section needs a later one.

**Sources: the seeded sample (15 targets, 22 files of AAC26 opened at commit 91ea0fd).** Each cited file contains the statement at the README's generality or a narrower one that the README says it widens.

- 1.1: SF/Frobenius.lean lines 32–40 (the matrices), SF/TendstoCofinite.lean lines 21–36 (evaluation of l·f and of c·p). Holds.
- 1.3: SF/TendstoCofinite.lean lines 46–48 (rank A = rank ev_p(A) + rank of the preimage under l_p = p₂X − p₁Y). Holds; (a) is the roadmap's, as said.
- 2.2: SF/SaturatedFamily.lean lines 55–58 (fibre, rank, finite degree, degree); SF/SatTendstoAtTopCiSup.lean lines 22–104 ((a)–(g)); SF/PullEqFam.lean lines 54–72 ((h), (i)). Holds.
- 2.5: SF/GradedFamily.lean lines 26–28 (the pullback, with e_r = ⌊(e + q − 1 − r)/q⌋ = ⌈(e − r)/q⌉); LC/ExpandCondition.lean lines 141–144 (the condition `(αX + β)^q = expand q (α^q X + β^q)` and saturation); SF/PullEqFam.lean lines 74–77 ((c), (d), there for a Frobenius datum). Holds.
- 3.2: SF/SatTendstoAtTopCiSup.lean lines 129–176; SF/TendstoCofinite.lean lines 91–134. Holds.
- 4.1: SF/Data.lean lines 19–39; FH/TruncTerm.lean lines 21–32; SF/SaturatedHull.lean lines 27–32. Holds.
- 4.2: SF/SaturatedHull.lean lines 36–45. Holds.
- 4.3: SF/SaturatedHull.lean lines 71–72, 91–109; FH/ExistsIdealMvPolynomial.lean lines 151–158. Holds.
- 4.5: SF/SaturatedHull.lean lines 136–192 (the kernel lemma is lines 158–173, for every (α, β) ≠ 0). Holds.
- 5.4: SF/SaturatedHull.lean lines 344–356; SF/ValueEqZero.lean lines 34–61. Holds.
- 5.6: SF/StepBound.lean lines 73–87; SF/SubSat.lean lines 100–108. Holds.
- 6.1: SF/SaturatedFiltration.lean line 20; SF/PullEqMul.lean lines 22–27. Holds.
- 7.1: LC/PowIdentity.lean lines 39–100; LC/ExpandCondition.lean lines 195–197. Holds; the third file is C01.
- 7.5: PLC/AppRangeCondition.lean lines 89–97. Holds.
- 8.2: FH/PowLeAdd.lean lines 97–102; FH/GeneralTypeAdjoin.lean lines 18–19, 47–57. Holds.

The author flagged no locator as unverified.

**Adversarial table** (values computed here).

| statement | instance | computed | result |
|---|---|---|---|
| Conventions, substitution | e = 2, γ = [[1,1],[0,1]] | f = f_0·Y + f_1·X ↦ (f_0 + f_1)·Y + f_1·X | agrees |
| 1.1(b), order | f = X, γ, δ = [[1,0],[1,1]] | (f∘γ)∘δ = 2X + Y = f∘(γδ), γδ = [[2,1],[1,1]]; f∘(δγ) = X + Y | right action |
| 1.1(c) | e = 2 | ev_p(f∘γ) = (f_0 + f_1)p₂ + f_1p₁ = ev_(γp)(f) | agrees |
| 1.2, Check 1 | g′ = [[1,0],[1,1]] | f = c_0(X + Y) + c_1X; c_1 = 0 gives K·(X + Y) ≠ K·Y | hypothesis needed |
| 1.3(a), Check | a, J, b, s as given | b·a = 1, J·s = 1, J·a = 0, a·b + s·J = [[1,0],[1,0]] + [[0,0],[−1,1]] = 1 | agrees |
| 1.3(b), p = 0 | e ≥ 1 | ev_0 = 0 on Form_(e+1), l_0 = 0 | hypothesis needed |
| 1.4, Check 2 | 0 and ∞, q = (1,1) | at g_1: λ = Y, λ′ = −X, c_0 = (−1)^(e+1)·f_(e+1) | agrees |
| 2.2, tautological line | mass 2 | rank 𝔟(e) = e − 1, increments 0,1,1,…, rank 1, degree 1, fibre K·p | agrees |
| 2.2, ℝ family | (X² + Y²)·Form | rank max(e − 2, 0), degree 2, fibre ℝ at real p | agrees |
| 2.5(d), Check | q = 2, e = 4, 5 | (e_0, e_1) = (2,2), (3,2); ranks 2, 3; e − rank = 2 = 2·degree | agrees |
| 2.5(b) | closure and division | X moves F_r to r + 1 and F_(q−1) to X·F_(q−1) at 0, with ⌈(e+1)/q⌉ = e_(q−1) + 1; l^q multiplies each F_r by l^(q) | route complete |
| 3.1(b), F_2 Check | e = 4 | rank 𝔞(4) = 5 > 4; (a) reads 5 ≤ 3 + 2 | agrees |
| 3.2, Check 1 | tautological line and const(K·(1,0)) | (a) 2 + 0 = 1 + 1; (b) [∞ ∈ T] ≤ 1 | agrees |
| 4.1, trivial filtrations | z_v = 0 | level W iff j ≥ R_v; rank S(e) = max(e − ΣR, 0)·mass | agrees |
| 4.3(b) | one point | Σ_(j<e+2R) rank z_(R−j) = m(z) + R·mass + e·mass | agrees |
| 4.4, single jumps | z_v = const_(c_v) | S(e) ≠ 0 iff e > ΣR − Σc; n(a) > ΣR − Σc iff a ≤ Σc | spec = const_(Σc) |
| 4.5(c) | induction step | l·f = l·g₁ + l_p·g₂, f − g₁ = l_p·h, h ∈ S(e′ − 1), l·h = g₂ | route complete |
| 4.5, Check 2 | z = 1_S, R = 1 | S(1) = S, S(2) = S × W, G(1,2) = S × S, rank 2·rank S = rank S(1) + ρ_1 | agrees |
| 5.4(d), second identity | N = ΣR, r_i = rank y_i | both sides equal 2·Σ_(−N<i≤N) (N + i)·r_i | identity holds |
| 5.4(d), first moment | integer steps within ΣR | rank S(2ΣR) − ΣR·mass = Σ_v m(z_v) | agrees |
| 5.6(a) | j_v = R_v − ⌈a_v⌉ | w·∏λ_v^(j_v) ∈ S(1 + Σj_v); level ΣR − Σj_v = Σ⌈a_v⌉ ≥ Σa_v | route complete |
| 5.7(c), Check | two lines, lax map | ranks 0,2,4,6 → 2·12 − 5·2 − 6·2 = 2 = ‖const_1‖²; ranks 1,2,4,6 → 4 | agrees |
| 6.1(d) | Π_q 0 | m = mass·q(q − 1)/2; d(Π_q const_0, Π_q const_1)² = q·mass | agrees |
| 6.1(c) | criterion | ‖w‖² = ‖∏x ⊞ ∏y‖² and ⟨w,∏x⟩ + ⟨w,∏y⟩ = ‖w‖² | §4.2(f) applies |
| 6.2, one-step identity | integer steps within ρ, n ≥ 2ρ | Σ_(i<n) rank(S ∩ x_(ρ−i)) = ⟨1_S,x⟩ + (n − ρ)·rank S | holds |
| 6.2(f), Check 2 | z = 2·1_L, L = K·(0,1) | rank(J_4 ∩ (L × L × W × W)) = 3, J = 1 < 2 | strict, agrees |
| 6.4(d) | Reshetnyak with pairings | norms cancel: ⟨w,x⟩ − ⟨w′,x⟩ − ⟨w,x′⟩ + ⟨w′,x′⟩ ≤ d(w,w′)·d(x,x′) after exchanging w, w′ | agrees |
| 6.5(b), Check | tautological line, z = 1_L | rank(𝔟(e) ∩ S(e)) = e − 2 or e − 1; Φ = −1 or 0 = j − 1 | agrees |
| 6.6(a), equality | one point, H_e = const z_(R−e+1) | both sides Σ_(j<e) rank z_(R−j) − (e − R)·rank z_(R−e+1) | agrees |
| 6.7 (headline) | tautological filtration, one point | T = δ − 1 ≤ rank(K·p ∩ L) and ≤ 0 | agrees; refutes line 975 (R01) |
| 6.8(a) (headline) | route | gd² ≤ Σ_v d(z_v, z′_v)·gd from 6.7(b), (c) and 6.4(d) | route complete |
| 7.1(a) | one point, g = g′ = 1 | (q·z)_(qR−j) = z_(R−⌊j/q⌋); both sides {f_(qj+r) ∈ A_j} | agrees |
| 7.1(b) | level index | ⌈a⌉ ≥ q⌈a/q⌉ − q + 1, so n′(a) ≤ q·n(a/q) | agrees |
| 7.1, equivariance in the outlined route | closed families | (F(X^q,Y^q))∘γ = (F∘γ^(q))(X^q,Y^q); X^aY^b·G(X^q,Y^q) stays in the pullback by closure | true |
| 7.2, Check 1 | const_(1/2) | disc_(1,0) = const_0, distance mass^(1/2)/2 | refutes line 1106 (R01) |
| 7.2(d) | dilation and discretisation | q^(−f)·disc_(1,0)(q^f·w) has value w_(⌈q^f a⌉/q^f) = disc_(q^(−f),0)(w)_a | agrees |
| 7.3, Check 1 | lab_f(const_(1/2)) | W iff ⌈a·p^f⌉ ≤ ⌊p^f/2⌋: const_(p^(−f)⌊p^f/2⌋) | agrees |
| 7.5 (9) | p^f·z integral, f ≥ e | both sides p^(e−f) × the fibre at φ^(−f)s of the data at φ^(−f)N | agrees |
| 8.1(b), Check | m = [[1,−1],[0,1]], e = 3 | rows (1,1,1), (0,1,2), (0,0,1), largest 2 ≤ 4 | agrees |
| 8.2 (headline) | supplier §4.1 with card ι = e, card κ = 2ΣR, N = (2H)^(e−1) | error 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR); e = 1, ΣR = 1: 15·log 10 | agrees |
| 8.3, the constant | μ = 1, e = 3, ΣR = H = 1 | 4·log 2 + 21·log 14 ≈ 58.19 ≤ 90·log 2 ≈ 62.38; log 14 ≈ 2.639 ≤ 4·log 2 ≈ 2.773 | agrees |
| 8.3(A), ΣR = 0 | k = 0 or e = 0 | S(e) = W^e, 0 ≥ −90·e²·log(2He), with log 0 = 0 | agrees |
| Summary, lower bound for sections | k = 0 | H = 0, ΣR = 0: 0 ≥ −3λ(e) | true also without points |
| 5.3(a) route | one point, R = 1, z = 1_S, e = 1 | upper bound (e′ + 2)·rank S, not ≤ e′·rank S | C02 |

**Supplier citations** (each section opened at the supplier's open head, on main for CATZeroSpaces, in the accepted board design for the two Arakelov roadmaps).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §10.2 and its Conventions (the matrix action) | yes | yes | |
| 1.2 | ContinuousRankLatticesAndFiltrations §§9.2 and 10.2 | yes | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 1.4 | ContinuousRankLatticesAndFiltrations §§9.2 and 10.2 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations §§9.2 and 9.3 | yes | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1 | yes | yes | |
| 2.3 | ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1 | yes | yes | |
| 2.4 | ContinuousRankLatticesAndFiltrations §§1.3, 10.2 and 10.3 | yes | yes | |
| 2.5 | ContinuousRankLatticesAndFiltrations §§9.2 and 10.2 | yes | yes | |
| 2.6 | ContinuousRankLatticesAndFiltrations §§3.1, 3.2 and 4.2 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §§1.3 and 10.2 | yes | yes | |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§3.1 and 9.1 | yes | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations §§4.3 and 10.2 | yes | yes | |
| 4.4 | ContinuousRankLatticesAndFiltrations §§3.1 and 10.2 | yes | yes | |
| 4.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 4.6 | ContinuousRankLatticesAndFiltrations §§3.2, 3.4, 9.3, 9.4, 12.1 and 12.4 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations §§4.2, 4.3 and 5.1 | yes | yes | |
| 5.5 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | |
| 5.7 | ContinuousRankLatticesAndFiltrations §§3.4, 9.4, 12.1 and 12.4 | yes | yes | |
| 6.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1, 7.2, 9.2 and 10.2 | yes | yes | |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §§1.1, 4.2 and 7.2 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations §§1.3, 3.3, 8.1 and 10.2 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2, 8.1 and 8.2 | yes | yes | the shift law is §8.1(a) at φ = id, ψ = s + a, not a displayed item (C05) |
| 6.3 | ContinuousRankLatticesAndFiltrations §§4.3, 5.1 and 8.1 | yes | yes | |
| 6.4 | CATZeroSpaces §1.3 | yes | yes | on main; the inequality is stated for four points as the contract quotes it |
| 6.4 | ContinuousRankLatticesAndFiltrations §§7.2 and 8.1 | yes | yes | |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §§4.1, 4.2 and 7.2 | yes | yes | |
| 6.5 | ContinuousRankLatticesAndFiltrations §§1.2, 9.2 and 10.2 | yes | yes | |
| 6.6 | ContinuousRankLatticesAndFiltrations §§8.1 and 10.2 | yes | yes | |
| 6.7 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | |
| 6.8 | ContinuousRankLatticesAndFiltrations §§7.1, 7.2 and 8.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §§3.3 and 8.1 | yes | yes | |
| 7.2 | ContinuousRankLatticesAndFiltrations §§3.3 and 10.3 | yes | yes | |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §§7.2 and 8.1 | yes | yes | |
| 7.3 | ContinuousRankLatticesAndFiltrations §6.2 | yes | yes | |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §§5.2, 6.3 and 12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | |
| 8.1 | ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 | yes | yes | §4.1(a), (b), (e) and (N1)–(N5); §5.1 gives ldef_ℓ(t, S) and residue data over F̄_P |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and its Conventions | yes | yes | read in the accepted board design |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3 | yes | yes | read in the accepted board design |
| 8.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | read in the accepted board design |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1 | yes | yes | read in the accepted board design |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3 | yes | yes | read in the accepted board design |
| 8.4 | ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 | yes | yes | |
| 8.4 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 | yes | yes | read in the accepted board design |

The clauses read item by item: ContinuousRankLatticesAndFiltrations §1.2(c), §1.3(b), (d), §3.2 (const_c, 1_S, shift_c with value x_(a−c)), §3.3(b) (dilation, truncation ⊤ for a ≤ −A and ⊥ for a > A, discretisation with value x_(θ + δ⌈(a−θ)/δ⌉)), §3.4, §7.2(a), (b), §8.1(b), (d), §9.2 (products, powers), §9.4, §10.2 (rank–nullity, additivity, images and preimages 1-Lipschitz), §10.3, §12.1, §12.4(a); Part II §1.1(d), §4.1(d), §4.2(a), (b), (d), (f), §7.2(b), §8.1(a), (d), (e), §8.2(c), (d); ArithmeticGaussianGeometriesPartII §4.1 (N1)–(N5), (a)–(c), (e) and §5.1; ArakelovDegreesOnArithmeticGaussianGeometries Conventions (step family) and §2.1 (D1), (D2); its Part II Conventions (λ, fsg, integer steps within R), §3.1(f), §3.3(b)–(d), §4.1 and §4.2.

**Library names** (opened at the pins). Mathlib: `Polynomial.homogenize` (`Algebra/Polynomial/Homogenize.lean`), `MvPolynomial.IsHomogeneous` (`RingTheory/MvPolynomial/Homogeneous.lean`), `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Infinite.exists_notMem_finset`, `Filter.cofinite`, `OnePoint`, `add_pow_char_pow` (`Algebra/CharP/Lemmas.lean`), `PerfectRing`, `frobeniusEquiv`, `Polynomial.expand`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.log`, `ZMod`: all 15 exist in the files the contracts name. Tau Ceti: `MvPolynomial.linearSubst` (X_i ↦ Σ_j M_ij·X_j, a right action, as 1.1(d) says), `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix`, `TauCeti.SpecialLinear.frobeniusBinaryForms`, `TauCeti.SpecialLinear.binaryForms`: all 5 exist in the files named.

**Duplication audit.** Searched main and the open heads for product filtrations, saturated families, jet pairings, hull families, Frobenius limits and forms with coefficients in a module: no other roadmap states these objects (the hits are Bost-type slopes, perfectoid tilts, sweep-outs and nilsequence filtrations, all other objects). The pinned libraries have K-valued binary forms only, which 1.1(d) cites. Integer steps within R are cited from ArakelovDegreesOnArithmeticGaussianGeometriesPartII, not redefined. Product filtrations are in none of the suppliers (ContinuousRankLatticesAndFiltrations §10.3 has powers only); this roadmap is their owner, as 6.1 and the scope say. No open pull request changes this roadmap or drops an id it cites.

Overlap check: read ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModelsPartII, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII; nothing shared.

**Completeness.** Every one of the 42 sections has its hypotheses, a route, a Needs line, Checks and a source line; every layer ends with Examples and Dependencies. The organisation is the roadmap's own: the layers are named by their mathematics and ordered by the Needs lines above.

**Headline theorems and downstream use.** A design has no Lean file; the headlines of the summary are 4.3 (interpolation), 6.7 with 6.8 (slope inequality), 7.3–7.5 (Frobenius limits) and 8.2–8.4 (lower bounds), each stated in the layers with the summary's hypotheses.

- Downstream use: the slope inequality T_E(c) ≤ gp(c, h_E) with equality at h_E (the summary; consumer HeightsOfFilteredBinaryFormsPartII), 6 clauses: K infinite → Layer 6 standing; data E → 4.1; saturated filtration c → 2.6; T_E → 6.5(c) with J_g of 6.4 and ∫degree of 2.6; gp → 6.3; h_E → 5.4.
- Downstream use: the Frobenius limit with its laws (consumers PrimePowerFiltrationSystems and Part II), 6 clauses: K infinite perfect of characteristic p → Mathlib `PerfectRing`, `frobeniusEquiv`; placed data and approximants → 7.2; the limit → 7.3(1); Lipschitz bound → 7.3(4); laws (3), (5), (8) → 7.4; values at all points s → 7.3, 7.4(6).
- Downstream use: the master inequality (consumers HeightsOfFilteredBinaryFormsPartII, FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry), 9 clauses: 𝔄 → ArithmeticGaussianGeometriesPartII §5.1; deg → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; integral data, H → 8.1; ν, deg_ν, D_ν → ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3; s disjoint from supp ν → the same §4.1; co_e, Λ_E, S(e) → 4.1; δ_P = ldef_P → ArithmeticGaussianGeometriesPartII §5.1, finite by (D1); λ → Part II Conventions; step-generation of Λ_E and S(e) → 8.1(c).

**Copyright and scope.** The source is Lean code with machine-made names and no prose; the README's definitions and routes are written as mathematics and share no sentence with it. Compared: the 15 sampled statements and five further passages (the local coefficients of the Conventions with SF/Frobenius.lean; the definition of saturation in 2.1 with SF/GradedFamily.lean; the hull family of 5.1 with SF/Data.lean; the jet pairing of 6.2 with SF/SaturatedFiltration.lean; the approximant of 7.2 with PLC/OneCoordSub.lean). The source has no table of contents: it is a flat folder of files, and one file serves several layers (SF/SaturatedHull.lean is cited in 1.4, 4.1–4.6, 5.1–5.4 and 5.7; SF/ValueEqZero.lean in 4.6, 5.4, 5.7 and 6.5–6.8), so the layers map to no run of it. No table, figure or data is taken over.

Source independence: 20 passages compared with 1 source, none shared; largest share AAC26, 42 of 42 source lines; contents compared with AAC26 (file list of its two folders): independent.

Research link: Layers 1–8 formulate, as mathematics, the framework of filtered binary forms, Frobenius limits and degree bounds for sections of the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups; rests on the README's References and the source files read. No refereed statement of these results was found.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (arithmetic geometry of filtrations and heights). No cited author matches the submitting account.

## Not verifiable

- The routes of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1 rest on LatticeSystemsWithRealScalingAndPlaces §§13.3 and 13.5, which the Conventions of this README call outlined; I read the statements of §§3.3, 4.1 and 4.2, not those routes.
- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- Of the 34 cited files of AAC26 that were fetched, 22 were read for the sample and the comparison; the locators of the unsampled sections were not opened line by line.

Automatic checks set aside as false positives: the two citations reported as found nowhere, ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3. Both roadmaps are board packages with accepted designs, both stand earlier in the merge order, and both sections exist there and state what is used.

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is an Apache-2.0 GitHub repository (machine-written Lean, unrefereed); `packages/HeightsOfFilteredBinaryForms/sources.toml` records it with class author-page. No Lean file exists yet, so reuse of its declarations could not arise.
- Fit: of the seven supplier roadmaps only CATZeroSpaces is on main; four are open pull requests and two are board designs, so the lowest rung is several unmerged roadmaps above the library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0d8893676059e60da33066d4a63ba70bc7f9bb08", "job": "REV-DESIGN-HeightsOfFilteredBinaryForms", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
