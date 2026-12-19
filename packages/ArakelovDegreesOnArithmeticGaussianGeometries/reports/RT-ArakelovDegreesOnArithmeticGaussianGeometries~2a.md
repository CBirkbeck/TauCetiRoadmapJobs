<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39015#issuecomment-7859265146 -->
Red team round 2 pass a (claude) of f6d4e73

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (verified from the fetched files), which maintainers' decision 1 covers for what it carries: the definition, cocycle, finiteness, both separation theorems and existence (seen in its files). Two listed headline results, the line estimate 2.3 and convexity 7.3, and the every-alphabet and every-ring forms are stated as the roadmap's own; no refereed source found. Author names do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 source files compared with the README's statements at their locators and 6 further prose passages (the definition 2.1, the routes of 3.3, 5.1 and 6.3, a remark of 1.1, the docstring of `IsArakelovDegree`) with 1 source, none shared (the source files are Lean code without prose or docstrings); largest share AAC26, 46 of 46 locators; contents compared with AAC26's folders (no table of contents; no layer corresponds to a run of files): independent.

**Research link:** The roadmap restates and extends the Arakelov-degree part (definition, defect calculus, separation, existence) of the Alpöge–Anonymous–Claude Lean proofs, project 11 on abc, Roth, the subspace theorem and class groups (2026, readable edition by Sutherland). Rests on the README's source lines and on nine source files read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline results 2.3 (lines) and 7.3 (convexity) and the every-alphabet generality are the roadmap's own, carried by neither covered development nor a refereed source. Apart from that flag, which a maintainer decides, the package is accepted: every remark of the first round is repaired at this head and no repair introduced an error. I read every line of `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md` (996 lines, 24 targets) and of `Suggested.lean` (1208 lines, 73 named declarations and one instance), recomputed each statement, route and Check, opened the supplier sections the routes rest on, and opened nine files of the source. No finding (P1 or P2) survived. There are four small corrections and three format notes, none blocking.

## Earlier remarks, one by one

The first round had no finding; its remarks were small corrections and format notes. Each is checked here against the head.

| earlier remark | state | witness at this head |
|---|---|---|
| pass a, C01: "Sections this roadmap adds for it" used bare numbers | repaired | the three bullets of `## Exact supplier contracts` now read "this roadmap's 1.1–1.3", "this roadmap's 4.1", "this roadmap's 3.3" (README lines 950, 971, 980) |
| pass a, C02: `Alphabet.binary` restated but unused | repaired | the definition is gone; I rebuilt the reference graph of the file and every one of the 73 named declarations is reached from one of the eight theorems (the instance gives `NeZero (A.card n)`, used by `zeroExtend`) |
| pass a, C03 and pass b, C01: the Lean form of 7.3 repeated 7.1 and carried an unused hypothesis | repaired | `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` now concludes `Convex ℝ {deg \| …} ∧ IsClosed {deg \| …}` with binders `A, relM, e, F, φ, rel, r` only; README 7.3 gained "Convexity and closedness hold for the clauses (D1)–(D8) on any data of the shape of 2.1 … nonemptiness is 7.1" (line 839) |
| pass a, C04 and pass b, C02: the manifest credited the roadmap with the every-abelian-group form | repaired | `sources.toml` now says "except in the separation theorems of Layer 5"; the Sources bullet says the source "states [them] in the generality given here" (line 69). Confirmed in the source: AAC26 LSD/AddSubmonoidMaximal.lean line 87 (an arbitrary additive commutative group), LSD/GramEqDet.lean lines 157–163 |
| pass a, C05: two results proved in the Conventions had no handle | repaired, differently | the derivations carry the labels *Step subspaces at zero* and *Stability under 𝒢* (lines 44, 46), and the `*Needs:*` lines of 2.1, 2.2, 3.4, 4.1, 4.2, 6.1 and 6.3 cite them by label. No id changed |
| pass a, N01: planned consumers not marked as planned | repaired | "The roadmaps named here are planned roadmaps of this family" (line 862) |
| pass b, C03: `*Needs:*` of 1.3 lacked the image defect | repaired | lines 164 and 203 open with "ArithmeticGaussianGeometriesPartII §1.1 (M read over A) and ArithmeticGaussianGeometriesPartII Layer 3 (the image defect)"; 1.2 gained §1.1 (line 133) |
| pass b, C04: "binary seed model" attributed to the wrong section | repaired | line 825 now attributes the term to ArithmeticGaussianGeometriesPartII §6.2(c) and "binary model" to EntropyProfilesAndGaussianModelsPartII §3.1; both readings confirmed at the open heads |
| pass b, N01: 4.3 is clause (D1) of 7.1's witness | repaired | the module docstring says so at the 4.3 bullet |
| pass b, N02: bare numbers in "Stated elsewhere and used here" | repaired | every section there carries `§` (lines 898–904) |

New errors from the repairs: none found. The restated 7.3 is true on arbitrary data (table below, including the case where (D1) fails and the set is empty), and the README, the module docstring and the theorem's docstring say the same thing about it.

## C01 — The route of 1.4 cites "§3.2(c) there", "§3.2(d)" and "§3.2(a)" with a bare section sign, in a roadmap that has a section 3.2 of its own

A reader of the route of 1.4 (line 185) meets "The direct-sum law is §3.2(c) there, 𝒢-invariance is §3.2(d) with (A13), and left inverses are §3.2(a)". This roadmap's own 3.2 is the unfolding of a chain into a flag, which has no parts (c) or (d) and which itself needs 1.4; only the word "there" tells the reader that ArithmeticGaussianGeometriesPartII is meant, and the last two citations do not even carry it. Every other citation of the README names the roadmap. The `*Needs:*` line of 1.4 is correct as it stands.

Write the name each time: "The direct-sum law is ArithmeticGaussianGeometriesPartII §3.2(c), 𝒢-invariance is ArithmeticGaussianGeometriesPartII §3.2(d) with (A13), and left inverses are ArithmeticGaussianGeometriesPartII §3.2(a)."

## C02 — Neither Check of 7.1 can tell the degree constructed there from any other family

The first Check of 7.1 (line 813) says that the constructed degree lies in the interval of 2.3 on every line, "as every degree does"; the second (line 814) says that the values off the step family are unconstrained, which is the sentence after (D8) in 2.1. Neither could fail for a wrong construction, and neither tests the three inputs of the route, (K), (Sp) and the dictionary.

One that could fail, and that exercises (Sp): at b = [L_q], the (image) pair of g = (q, 1)ᵀ on W gives e_[L_q] − e_[W], and the (step) pair of W gives e_[W], so e_[L_q] is the sum of two values of c; and −e_[L_q] is its (neg) pair. Dropping any one of the kinds (step), (image) or (neg) from 𝔇 breaks this instance.

## C03 — The Check of 4.2 on a step subspace says the transport "must carry every chain to itself", which the definition of a transport does not ask

In the first Check of 4.2 (line 524) the reason given for "h(rank U) is the least constant for this choice" is that the transport "must carry every chain to itself". A transport (S, a) ⇒_d (S′, a′) asks only for some chain of the target with X ≤ X′ and y + d ≤ y′; when source and target coincide, that chain need not be the given one. The conclusion is right, for a reason the Check should give instead: with μ empty, the only chain of (U, (0)) with counter 0 is (X, y) = (0, 0) (3.1, Checks: y = 0·rank U − log 1), so the transport of the definition forces 0 + d ≤ 0, that is, E((U), (0)) − B ≤ 0; and for d ≤ 0 the identity serves for every μ.

Replace the second and third sentences by: "With μ empty the only chain is (0, 0) (3.1, Checks), so the transport of the definition forces E((U), (0)) − B ≤ 0, and under this inequality every chain serves as its own image."

## C04 — The closing sentence of 1.1 says "This layer belongs with ArithmeticGaussianGeometriesPartII Layer 3", but the scope section places only 1.1–1.3 there

At the end of 1.1 (line 116): "This layer belongs with ArithmeticGaussianGeometriesPartII Layer 3; it is stated here in a layer of its own." Layer 1 also holds 1.4, the global forms on an arithmetic Gaussian geometry, which need Layer 5 of that roadmap and cannot stand in its Layer 3; "Scope and ownership" (line 888) and the contract bullet (line 950) say 1.1–1.3, and 1.2 and 1.3 say "This section". Write "This section belongs with ArithmeticGaussianGeometriesPartII Layer 3; it is stated here in a section of its own."

## N01 — The Lean name of 7.3 stays in the namespace of a hypothesis it no longer takes

`Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` has no argument of type `IsArithmeticGaussianGeometry`, so dot notation on a geometry does not reach it. A name under the predicate, such as `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.convex_setOf`, would say where it lives (the README names it at 7.3 and the module docstring in its last bullet); the present name is also defensible.

## N02 — Step B of 6.3 assumes val ≥ 0 and does not use it

The induction of Step B (line 736) goes through for every real val (the surplus is L^k·H ≥ 0 whatever val is); only Step C needs val > 0. Dropping "If val ≥ 0" would shorten the statement; keeping it is harmless.

## N03 — "which belong to later roadmaps of the family" names no roadmap

In "Not in this roadmap" (line 909) the second bullet gives heights of filtered binary forms, prime-power filtration systems and the comparison of ranks with dimensions to unnamed later roadmaps. The first bullet has the better wording ("lie outside this roadmap and are planned for …"); the names are in `## Downstream consumers`.

## Verified sound

Counts: 74 Lean declarations read (73 named, one instance; 62 restated supplier definitions and the instance, 3 definitions and 8 theorems of this roadmap); 24 README targets read with their routes; 46 file locators into AAC26 (29 distinct files), 9 files opened; 62 Checks recomputed; supplier citations of the 20 sections that cite another roadmap checked in 8 roadmaps (table below); 15 library names checked at the pins.

### Dependency check

    depcheck: 47 roadmaps, 160 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. No roadmap of the never-cite list is cited. The pull request changes only the package folder. `additions.json` has five records under the three planned slugs, all with this roadmap as supplier (1.1, 1.2, 1.3; 3.3; 4.1): the three natural homes (ArithmeticGaussianGeometriesPartII Layer 3, EntropyProfilesAndGaussianModels Layer 8, ContinuousRankLatticesAndFiltrations Layer 9) are open pull requests, not roadmaps on main, so stating the units here is the rule, and each unit says where it belongs. No `gap:` token and no "must provide" wording occurs in the README, the Lean file or the manifest. No `set_option`, no `lemma` as a keyword, no sorry'd data, no `#eval` or `#check`, no machine path, no pull-request number.

### Lean

I ran no Lean in this pass. I compared the recorded elaborated types of the 73 named declarations with the README statements; none lost a binder (the file has no `variable` line), and nothing changed.

| declarations | section | context | values on each side | result |
|---|---|---|---|---|
| `relRank` … `IsRankPreservingAction`, `colSpan`, `coordPower`, `coordSum`, `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace`, `closedLocalRank`, `IsScalarCondition` (23) | supplier definitions | explicit binders | `generatedFamily 𝒰 ι` = members of every submodule system containing the U^1: it contains ⊤ (preimage of ⊥ under the zero matrix), so "contains every W^ι" of the Conventions holds; `IsMeasuredSystem` has axioms (i)–(iv) | as the suppliers state them |
| `Alphabet` … `BlockCopyDatum.blockPower`, `IsRowAllocationOf`, `allocationEntropy`, `HasGaussianQuadrants`, `Alphabet.stepSet`, `Alphabet.IsGaussianGeometry` (34 and the instance) | supplier definitions | explicit | `allocationEntropy` = Σ over v_ji ≠ 0 of w·log abs(v) + negMulLog(w), the E of 3.3; `mixed` has card (a, b) = a + 2 ≥ 2 | as the suppliers state them |
| `IsClosedSystemHom`, `IsClosedSystemIso`, `IsSaturatedRealisation`, `Alphabet.IsResidueData`, `Alphabet.IsArithmeticGaussianGeometry` (5) | supplier definitions | explicit | `IsSaturatedRealisation`: monotone, (R1) in two fields, (R2)–(R4), matrices over A acting on V through A → K; `primeDefect` is (A14) with ρ = Fin m, `IsSeedModel` and `IsBinaryModel` of the suppliers have the same eight fields | as the suppliers state them |
| `imageDefect` | Layer 1 | R, K, `[Algebra R K]`, `[Fintype ι]` | rel κ (r(tS)) (t·r S) | agrees |
| `IsSaturatedRealisation.imageDefect_cocycle` | 1.1(b) | `hM`, `hT`, `hr`, `[Fintype ι] [Fintype κ] [Finite μ]`, `hS` | true as typed: r(⊥) = ⊥ follows from the fields ((R1) gives rel(r⊥, scale_1 o^ι) with real part 0, and it is finite, being at most rel(o^ι, scale_1 o^ι) = card ι by (L5), (L6); then strictness, purity and (C5) give r⊥ ≤ ⊥); (R3) is used with `[Fintype κ] [Finite μ]`, which are in scope | agrees |
| `totalImageDefect` | 1.4 | ℚ, ℤ, `[Fintype ι]` | Σ over `Nat.Primes` of ofReal(log ℓ)·ldef_ℓ | agrees |
| `…IsArakelovDegree` | 2.1 | data of 𝔄 only | (D4): comap under y ↦ y ∘ σ = P_σ S; (D7): sup of `natAbs` is 0 on an empty matrix and log 0 = 0, times rank 0; (D8): `fromCols 1 0` is ι × (ι ⊕ κ), `fromRows 0 1` is (ι ⊕ κ) × κ | agrees with (D1)–(D8) and with the source's eight fields |
| `…deg_columnImage_mem_Icc` | 2.3 | `h`, `hdeg`, `[Fintype ι]`, `hv` | n = 1, v = (q): m = d = abs(q), interval [−log 2, log 2] ∋ 0 = deg(W) | agrees |
| `…totalImageDefect_ne_top` | 4.3 | `h`, `[Fintype ι] [Finite κ]`, `hS` | the (D1) field of 2.1 | agrees |
| `exists_addMonoidHom_le_of_addSubmonoid` | 5.1 | `[AddCommGroup G]` | G = 0: (H1) gives p.2 ≤ 0 = f 0 | agrees |
| `exists_invariant_le_of_locallyFinite` | 5.2 | `[Group G]`, two actions | ℬ empty: c = 0, and (K) at n = single p 1 gives γ p ≤ 0 = empty sum | agrees |
| `…exists_isArakelovDegree` | 7.1 | `h`, `A : Alphabet.{u}` | ∃ deg on all `ι : Type` | agrees |
| `exists_isArithmeticGaussianGeometry_isArakelovDegree` | 7.2 | closed | all carriers in `Type`, as `exists_isBinaryModel` and `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` of the suppliers produce them | agrees |
| `…convex_setOf_isArakelovDegree` | 7.3 | data only | (D1) false: set empty, convex and closed; (D1) true: each field a closed half-space or hyperplane in finitely many coordinates of the Pi type | agrees |

Headline theorems of the README: the cocycle identity 1.1(b), lines 2.3, finiteness 4.3, separation 5.1 and 5.2, existence 7.1, unconditional existence 7.2, convexity and closedness 7.3. All eight are stated; none is declared unstatable; none goes through a stand-in. Padding: none found by the one-tactic probe (4.3 follows from the Lean statement of 7.1 in one step, but it is an input of 7.1's proof and a headline in its own right, as the module docstring says).

### Adversarial table: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions | g = [[2,0],[1,−3]]; transposition on W ⊕ 0; (q,1)·W, (0,1)·W | n = (1,2), cost log 6, max 3; 0 ⊕ W; pr = W, flat = 0 and pr = 0, flat = W | holds | none |
| 1.1(a) | S ⊆ ker(t − t′) | tS = t′S; kernel law gives r(S) ⊆ ker(t − t′) | holds | none |
| 1.1(b) | s = 0; t = diag(1,ℓ), s = (1 0), S = W²; scalars q, q′; mass 0 | ldef(t,S) both sides; 0 + 1 = 0 + 1; (v(q)+v(q′))·rank S both sides; 0 + 0 = 0 + 0. The rank–nullity identity for nested subspaces rederived from axioms (ii)–(iv): rel(sY,sX) = rel(Y, X + Y∩ker s), rel(X + Y∩ker s, X) = rel(Y∩ker s, X∩ker s) | holds; the source's identity (AAC26 MDD/RedBound.lean lines 117–119) has the same kernel term | none |
| 1.2(a) | F = (ℓ) with rational inverse only; transposition | rank S ≠ 0; ldef(diag(ℓ,1), W²) = ldef(diag(1,ℓ), W²) = 1; ES ∩ ker(tE′) = E(S ∩ ker t) | holds | none |
| 1.2(b) | W ⊕ 0 and (1,ℓ)·W; S ⊆ S′ | r(S)+r(S′) = o ⊕ ℓ·o, jdef = 1; 0 | holds | none |
| 1.3 | κ = ∅; ι = {1,2}, u = (q), S = W ⊕ 0; (b) with Y ⊄ Y′ | 0 = 0; v(q) = v(q); transport needs only Y₁ ⊆ o^κ, which r(Y′) satisfies | holds | none |
| 1.4 | W ⊕ 0 and (1,ℓ)·W; v = (q,1)ᵀ with pr | Σ_p v_p(ℓ) log p = log ℓ; log abs(q) + 0 = gdef(pr, v·W) + 0 | holds | C01 on the route's citations |
| 2.1 | zero family at (5,1)·W; at (1,q)·W with g = [[q,−1],[0,q]], q ≥ 7; c·rank; W ⊕ W | 0 ≥ log(5/4) false; g(1,q)ᵀ = (0,q²)ᵀ, gdef = 2 log q, cost log 6, 0 ≥ log(q/6) false; c = 0; pr·(o ⊕ o) = o so gdef(pr, W ⊕ W) = 0 | the clauses exclude the wrong models; signs and constants as in AAC26 LSD/ArakelovDegree.lean lines 49–62 | none |
| 2.2 | ι = ∅; U of rank 1/2; J = ∅ | 2 deg S = deg S; [−log 2, 0]; 0 = empty sum | holds | none |
| 2.3 | n = 1, v = (q); (q,1); (0,1); e₁; (2,2); d′·v; (D8) taken at the coordinate with entry 1 instead | [−log 2, log 2] ∋ 0; within 2 log 2 of −log abs(q); 0 ∈ [−log 2, 2 log 2]; 0 ∈ [−log 2, n log 2]; [−2 log 2, 2 log 2]; same bounds; gives only deg ≤ 2 log 2, no conflict | holds | none |
| 3.1 | one coordinate; W ⊕ U with v = (q) | (0, a_k·rank U − log(1+c_k)); X = (1−u) log abs(q), y = a₁u + a₂ − log 2; relation as in AAC26 MDD/Count.lean lines 25–33 (same bound on v, same counter, same increment) | holds | none |
| 3.2 | induction step; two coordinates | a_k − a_k(rank M_vS + 1 − rank S) = a_k(rank S − rank M_vS); c′_j + n_j(v′) = c_j + n_j(v); n = (1, 2), y = a₁ + a₂ − a₁(1−u) − log 2 | holds | none |
| 3.3 | ρ = κ = 1, v = (q); v = (1 1), u = 0; a row with n_j = 0 | both sides h(u) + (1−u) log abs(q); log 2 = log 2; u_j = 1, c_j ≥ 1; Jensen: n·η((1−u)/n) = η(1−u) + (1−u) log n | holds; the statement of AAC26 MDD/RelBound.lean lines 125–128 has the same four terms | none |
| 3.4 | one coordinate; two coordinates | −log(1+c) ≤ h(u); (1−u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u) | holds; (A14) of the supplier has the column sums 3.3 needs | none |
| 3.5 | (a) induction in [0,∞]; (b) with g = (q) on W | X″ ≥ gdef(M̃,S) + gdef(pr′, M̃S) + X + X′_rest = gdef(pr,S) + X′ + X; gdef(N, S ⊕ 0) = gdef(g, S) exactly, X′ ≥ log abs(q), y′ ≥ −log 2 | holds | none |
| 4.1 | P = "relabelled product of members of 𝒰", W ≠ 0 and W = 0; preimages | fails at the diagonal; holds for all; flat(G(S ⊕ S′)) = {x ∈ S : tx ∈ S′} | holds; (iv) is needed | none |
| 4.2 | (a) at μ = ∅; (d) constants; g = (q) on W | only chain (0,0), so d ≤ 0; −cost − r(rank S + rank V) + E − B + r(Σ rank U_i + rank V) = E(U″,a″) − (B + r·rank S + cost); log abs(q) + log 2 | holds | C03 on a Check's wording |
| 4.3 | bound; finiteness | X + y ≤ X′ + y′ − E(U,a⁰) + B ≤ E(V,b) + B; gdef(t,S) ≤ gdef(pr,[t;1]S) ≤ X″ < ∞ | holds | none |
| 5.1 | ℤ with ℕ(1,0) + ℕ(−1,−1); ℤ/2; ℕ(0,1) on V = 0; the (H2) example | c ∈ [0,1]; f = 0 works; 1 ≤ 0 fails; no bound at n = 1. Route: k′s + ks′ = (0, k′ε + kε′) | holds; both hypotheses needed | none |
| 5.2 | trivial group; one basis element; ℤ/2 swap; ℬ empty | reduces to 5.1; f(b) ∈ [x, −y] iff x + y ≤ 0; [0,1]² with invariant diagonal; γ ≤ 0. Trace: Σ_h (e_(hgb) − e_(hb)) = 0 | holds; AAC26 LSD/GramEqDet.lean line 160 writes equivariance as c(g·a)(g·b) = c(a)(b), the same condition | none |
| 6.1 | [W ⊕ 0], [(1,1)·W]; step + neg at W | distinct classes of rank 1; (0,0) | holds | none |
| 6.2 | line; (g,R) and (2g,2R); identity; empty | −log abs(q) − 2 log 2; equal; −card(ι) log 2; 0 | holds | none |
| 6.3 | laws (i)–(vi); Step A; Step B; Step C; scalar on a step; a line | A1: rank T = Σ rank U_j from rank I + rank K = rank S; A2: s_(q+1) = s_q + s − NH + gdef(pr,X); total (α−r)N·rank S + q(s − NH) + (q+1)NG, as AAC26 MDD/MvPolynomial.lean lines 38–41; B: A_(k+1) = L^(k+1) + (L−1)A_k, surplus L^k·H; C: (1 − 1/L)^j ≥ 1 − j/L ≥ 1/2; −log 2; −2 log 2 | holds | N02 |
| 6.4 | step + neg; cut + add on W ⊕ W; image + cut + neg on L_q | −h(rank U); −2 log 2; −4 log 2; kv + w ≤ kh for all k gives v ≤ h | holds | none |
| 7.1 | (Sp) per generator; (Sp) at [L_q] | e_[flat S] = (cut) + e_[S] + (neg of [pr S]); e_[L_q] = (image) + (step of W) | holds | C02 |
| 7.2 | the four cited statements | the two definitions of a binary model have the same data and clauses, in prose and in the suppliers' Lean structures (same eight fields) | holds | none |
| 7.3 | midpoint; pointwise limit of −1/n; (D1) false; restriction to {1,…,n} | slacks averaged; limit 0 satisfies (D2); empty set; a family on these index sets with the transported clauses extends to a degree, so the restricted set is cut out by closed conditions | holds | N01 on the name |

### Supplier citations

Suppliers were read at their current texts: ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII and GaussianModelsFromPlanarPricesPartII at the heads of their open pull requests; ArakelovGeometryAndAbelianHeights on main; ArithmeticGaussianGeometries in the design text of its board package (see Not verifiable).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, §§3.2, 9.2, 9.3, 9.4, 10.1, 10.2, 12.1 | yes | yes | §9.4: the generated family is the least family containing 𝒰 and 0, closed under ∩, +, images, preimages |
| Conventions | LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2 | yes | yes | |
| Conventions | ArithmeticGaussianGeometries §2.1 | design text | yes | (R1)–(R4) |
| Conventions | ArithmeticGaussianGeometriesPartII §5.1, Conventions | yes | yes | "defined by the clauses of 5.1 there read word for word for paths on that alphabet" |
| Conventions | EntropyProfilesAndGaussianModels §§1.1, 4.4, 8.2, 8.5, 10.3 | yes | yes | §10.3: closure conditions and the chain law give F(zero) = const_0; §8.5: "finitely supported filtration" satisfies them |
| Conventions | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes | yes | mixed alphabet, as the README says |
| Conventions, Scope | ArakelovGeometryAndAbelianHeights §1.3 | yes | yes | named as a different notion only |
| 1.1 | ArithmeticGaussianGeometriesPartII §1.1, Layer 3 | yes | yes | Layer 3 assumes mass 1; 1.1 uses only its formula and says so |
| 1.1 | ArithmeticGaussianGeometries §2.1 | design text | yes | (a): r(0) = 0 and the kernel law, with no mass hypothesis; (d), (e) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3, 7.2 | yes | yes | §3.3(a): for distinguished D ⊆ Y and every matrix, in [0, ∞] |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iii) |
| 1.2 | ArithmeticGaussianGeometriesPartII §§1.1, 3.1, 3.2 | yes | yes | §3.1(b), §3.2(a), (e) |
| 1.2 | ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §7.2 | design text; yes | yes | (R2) |
| 1.3 | ArithmeticGaussianGeometriesPartII §1.1, Layer 3 | yes | yes | |
| 1.3 | ArithmeticGaussianGeometries §2.1 | design text | yes | (d): r(t⁻¹B) = o^ι ∩ t⁻¹r(B) at mass 1 |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1, 7.2; ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 10.2 | yes | yes | |
| 1.4 | ArithmeticGaussianGeometriesPartII §§3.2, 5.1, 5.3 | yes | yes | §3.2(c), (d) with (A13), (a); §5.3(a) product formula |
| 2.1 | ArithmeticGaussianGeometriesPartII §§5.1, 5.3 and Conventions; EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | |
| 2.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.3 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2; ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A5) in the Check |
| 3.1 | ArithmeticGaussianGeometries §1.2 | design text | yes | (c), for pure S ⊆ S′ and φ ≥ 0 |
| 3.2 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | row allocations and E, as restated in Lean |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1; EntropyProfilesAndGaussianModels §8.2; EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | (A14) for every finite ρ and every n |
| 3.5 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4; EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | §9.4(a), the normal form, is a different statement and is not duplicated |
| 4.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3 | yes | yes | §8.5: the finitely supported filtrations satisfy the closure conditions; §10.3: the chain law for such a predicate gives F(zero) = const_0, so 0 = (F zero)_1 is a step subspace |
| 4.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | F(zero) = const_0 on the mixed alphabet |
| 4.2 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3; EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 9.4, 12.1 | yes | yes | |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.3 | EntropyProfilesAndGaussianModels §§8.5, 10.3; EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (c): every finitely generated subgroup of 𝒢 is finite |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§5.2, 11.2, 11.3 | yes | yes | "a binary model exists" |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes | yes | "A binary model is a seed model on the binary alphabet" |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c), on the mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | |

**Library names at the pins.** `Real.binEntropy_nonneg`, `Real.binEntropy_le_log_two` (BinaryEntropy.lean), `Real.concaveOn_negMulLog` (NegMulLog.lean), `ConcaveOn.le_map_sum` (Jensen.lean), `zorn_le_nonempty₀` (Zorn.lean), `Algebra.GrothendieckAddGroup` by `to_additive` (GrothendieckGroup.lean), `AddSubmonoid.LocalizationMap.eq_iff_exists` by `to_additive` (MonoidLocalization/Basic.lean), `Finset.gcd_eq_sum_mul` (PrincipalIdealDomain.lean), `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean, with hypothesis −2 ≤ a, satisfied by a = −1/L), `tsum_add` and `tsum_eq_iSup_sum` in the complete-lattice section of InfiniteSum/Order.lean, `Fintype.induction_empty_option`, `riesz_extension` (Convex/Cone/Extension.lean), and `TauCeti/InformationTheory/LabelEntropy.lean`: all present. Neither pinned library has a submonoid of a product with ℝ in a separation statement, nor any of `imageDefect`, `IsSaturatedRealisation`, `generatedFamily`, `IsArakelovDegree`.

**Ownership.** I searched the roadmaps on main and the open roadmap pull requests for the objects (a cocycle or kernel term of image defects, join defects, elimination chains, separation of a submonoid of V × ℝ, the invariant form for locally finite groups) and for the eight Lean names: no other owner, and no other companion file declares one of this file's own names.

**Sources.** Opened: LSD/ArakelovDegree.lean (the eight fields, constants and directions as in 2.1), MDD/Count.lean (the chain relation of 3.1), MDD/RelBound.lean (3.3), MDD/AddBound.lean (theorem list: bounds for degree defects of matrices, none for deg(v·W), as 2.3 says), MDD/MvPolynomial.lean (Steps A–C of 6.3), MDD/RedBound.lean (the cocycle identity and the left-inverse law), LSD/AddSubmonoidMaximal.lean (5.1), LSD/GramEqDet.lean (5.2), LSD/NonemptyArakelovDegree.lean (7.1: the degree is f on classes of step-generated subspaces and 0 elsewhere, as in the route). All nine agree with the README's locator lines.

## Not verifiable

- ArithmeticGaussianGeometries is on neither main nor an open roadmap pull request; in the tree I could read, its board package holds a design text only. §2.1 ((R1)–(R4), (a), (d), (e)) and §1.2(c) state there what is used. Whether its package keeps these ids could not be checked.
- Twenty of the 29 cited source files were not opened in this pass; their locators are file names, and the statements they locate were recomputed here.
- Elaboration was not run in this pass (read-only); the types compared are those in the file and the recorded elaborated types.
- Ownership against board packages other than those named above was not checked.

Source independence: 9 source files compared with the README's statements at their locators and 6 further prose passages (the definition 2.1, the routes of 3.3, 5.1 and 6.3, a remark of 1.1, the docstring of `IsArakelovDegree`) with 1 source, none shared (the source files are Lean code without prose or docstrings); largest share AAC26, 46 of 46 locators; contents compared with AAC26's folders (no table of contents; no layer corresponds to a run of files): independent.

Research link: The roadmap restates and extends the Arakelov-degree part (definition, defect calculus, separation, existence) of the Alpöge–Anonymous–Claude Lean proofs, project 11 on abc, Roth, the subspace theorem and class groups (2026, readable edition by Sutherland). Rests on the README's source lines and on nine source files read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (verified from the fetched files), which maintainers' decision 1 covers for what it carries: the definition, cocycle, finiteness, both separation theorems and existence (seen in its files). Two listed headline results, the line estimate 2.3 and convexity 7.3, and the every-alphabet and every-ring forms are stated as the roadmap's own; no refereed source found. Author names do not match the pull request's author.

## Source issues

- none

## For the human reviewers

- Scope: headline results 2.3 and 7.3 and the generalisations beyond the source are the roadmap's own (README lines 67, 286, 850); decision 1 covers the rest. The other pass of round 1 read decision 1 as covering all of it.
- Licence: `IsArakelovDegree` has the fields of AAC26 LSD/ArakelovDegree.lean (lines 49–62) in the same order with the same expressions for max(g) and cost(g); the manifest records Apache-2.0, licence file not read.
- Supplier state: all seven supplier roadmaps are unmerged, and ArithmeticGaussianGeometries exists only as a board package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f6d4e73ec142a5066f7c5cb5b6b698117381f86b", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometries~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
