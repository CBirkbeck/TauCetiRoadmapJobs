<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48143#issuecomment-8137011021 -->
Review (claude) of c05384a

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (the five filed sections against 15 files of OAI26lib, three Stacks tags, and five further passages: the definitions of 2.3(a), 2.3(b), 3.5(e), dagger-finite rings, and the remark on the characteristic-zero notion), none shared beyond what the mathematics forces; largest share OAI26lib, 38 of 41 locators (files and tags); it is a formal library with an import order and no table of contents, and its folders (WeakCompletion, InfinitesimalLifting, CrystallineCohomology) do not map onto the layers: independent.

**Research link:** Sections 1.1–3.5 state the lifting and model inputs of the conditional function-field Birch–Swinnerton-Dyer route of OpenAI's formal library (2026), read in its assembly file; 3.7 rests on the lifting theorem for smooth stacks over henselian pairs of Bouthier–Česnavičius (2022), as SchemeAndStackFoundations §1.31 cites it.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal source for H1, H2 and its central carriers. The field is algebraic geometry and arithmetic. Added general forms use classical vector extensions (Maculan, Épijournal de Géométrie Algébrique 8, 2024) and henselian stack lifting (Bouthier–Česnavičius, Annales scientifiques de l’ENS 55, 2022), with native pinned algebraic-geometry foundations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: the three findings of the first round are repaired, and I found no new finding in the repaired passages, in the nine sampled sections or in the seven planned supplier additions. The citations of the first part of the pair now resolve, clause by clause, against that part's design, and the unit clause of Addition 5 has its weak-completeness hypothesis back. There are four small corrections and two format notes, none blocking; the main one is that the Summary states the formal library's model theorem without the conditions that 3.5(e) gives it.

## Earlier findings

- **F01 (P1), the parent's sections did not exist: repaired.** The Conventions now read "Sections 1.1, 1.2, 2.3, 2.4 and 3.5 are stated, as the formal library states them, for the objects of AbelianDualityAndLifting §1.1 … dual pairs (AbelianDualityAndLifting §1.1 (b)), rows, same rows and faithful pairings (AbelianDualityAndLifting §1.1 (c), (d))", and the supplier contract reads "The first part of this pair, before this roadmap in the merge order. §1.1: … §1.2: … §2.4: the sixteen statements on the dual over a field, of which (existence), (pair), (swap) and (polar) are used." I opened the design of AbelianDualityAndLifting at the head of the board pull request that carries it (2aa1c3b) and checked each use: §1.1 (a3) compares good projective groups with projective abelian schemes; §1.1 (b) defines biadditivity and dual pairs by fibrewise duality; §1.1 (c), (d) define rows, same rows and faithfulness; §1.1 (f) states "duality by `P` is faithful" and the relative dimension `dim G`; §1.2 (b) is `rdim_x(A) ≤ h¹(A, O_A)` for every abelian variety and every point; §2.4 lists sixteen labelled statements (I counted 4 + 3 + 4 + 3 + 1 + 1), with (existence), (pair), (swap), (polar) as this roadmap uses them; (Rig) stands in its Conventions under "Instance arguments" with the same quantifiers; its provenance section records the passage through (R₀). Its list of downstream consumers names this roadmap with the same sections. That design is not accepted yet (see Not verifiable).
- **F02 (P2), Addition 5(a) asserted `1 − pa` a unit without weak completeness: repaired.** The passage now reads "If `A` is weakly complete over `C` at `p`, then `1 − pa` is a unit for every `a ∈ A`. For every `A` and `C`: `W/pⁿW = A/pⁿA` for every `n` …", and the route begins "when `A` is weakly complete over `C`, the sequence `(aⁿ)` has linear growth over `C` (take `s = {a}`)". The plan's entry for this addition carries the hypothesis too ("`1 − pa` a unit for every `a` when `A` is weakly complete over `C`"). On the refuting instance `A = C = ℤ`, `p = 3`, `a = 1` the hypothesis is now false; on `ℤ₃` the inverse of `−2` is `Σ 3ⁿ = −1/2`. I looked for the same pattern elsewhere: 1.1(a)(i), Addition 5(c), Addition 6 and 3.9 each use "`p` in the Jacobson radical" under a weak-completeness or henselian hypothesis.
- **F03 (P2), unsigned citations of the parent: repaired.** The exemption is gone from the Conventions, and the four Needs lines and three Dependencies paragraphs read `AbelianDualityAndLifting §1.1`, `§§1.1 and 1.2`, `§§1.1, 1.2 and 2.4`, `§§1.1 and 2.4`. I searched the README and the plan for the parent's name followed by a bare number and found none; the thirteen `roadmap:` prerequisites of the plan that name the parent carry `§`.

## C01 — The Summary says the formal library proves the model theorem "for `p` prime and `R` weakly complete at `p`, a quotient of the weak completion of a ring of finite type over `ℤ`", which drops three conditions of (Mod).

A reader of the Summary alone would take the library's theorem to cover every `k` of the bullet and to be unconditional. In 3.5(e) the class (Mod) also asks that `p` be a nonzerodivisor of `R`, that `k` be a principal ideal domain (with a dual pair) or a field, and its closed term takes five class arguments; the source agrees (OAI26lib, ModelSpec.lean, the class `ModelExists`, fields `pair` and `field`; the assembly file's term `Lift.ModelExists.functionBSD` takes RigidTheory, AVLower, DualTheory, Hilbert and UVBC). An instance on which the two differ: `R = ℤ[x, y]†`, `k = 𝔽_p[x, y]`, where 3.9 applies (finite projective modules over a polynomial ring over a field are free) and (Mod) does not (`k` is not a principal ideal domain). The first headline already says "given four named classes"; the same clause here would do: "…for `p` prime and a nonzerodivisor of `R`, `R` weakly complete and dagger-finite at `p`, and `k` a principal ideal domain or a field, given five named classes."

## C02 — The first headline of the Summary speaks of "a nonzero point killed by `p`" where 3.8 asks that the group scheme `K(P_s)[p]` be trivial.

Read with points over fields, the Summary's condition is weaker than the one the theorem uses: for a supersingular elliptic curve `E` in characteristic `p` and `P = O(p·0)`, `K(P) = E[p]` has no nonzero point over any field and is not trivial (rank `p²`). The layers have it right (3.8, 2.4(c), and the Check of 3.8 with `O(p·0)`). In the Summary, "the kernel of the Mumford map of `P` has trivial `p`-torsion subgroup scheme on every fibre" says the same as 3.8.

## C03 — The Needs line of 2.4 lists AbelianSchemesAndArithmeticModuli §§A4.7, A4.8 and A4.12, which 2.4 only compares itself with.

Needs lines schedule work, so 2.4 would wait for Grothendieck–Messing, the effectivity of polarised formal lifts and finite-level lifting, none of which its statements or routes use: 2.4(b) names them as "the nearest statements elsewhere", and the supplier contract says "named as different statements in 2.4(b)". Dropping the three ids from the Needs line of 2.4 and from the Dependencies paragraph of Layer 2 (and from the plan's prerequisites) keeps the comparison in the prose, where it is. The filed text lists them on its Needs line as well; the citation itself stays.

## C04 — Two sections are planned for the end of Layer A1 of AbelianSchemesAndArithmeticModuli.

The design of AbelianDualityAndLifting plans its Addition 1 there with the expected id §A1.10, and this roadmap plans its own Addition 1 at the end of the same layer, with no expected id (the README says so in the Numbering convention and in the supplier contract). The second to merge renumbers its addition and its citations.

## N01 — The Conventions speak of "the filed status T1", "the filed status T2" and "the numbers of the filed text"; a reader of the roadmap has no filed text. "Status T1" and "the sections are numbered across the layers" say what is needed.

## N02 — "The tree" (in 1.6, 2.4(c2), 3.5(b), 3.5(e), 3.9: "for the tree's objects", "in the tree this is") is used for the Tau Ceti roadmaps and library without being introduced. One clause in the Conventions would define it.

## Verified sound

### Mechanical checks

The dependency check:

```text
candidate: AbelianDualityAndLiftingPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1027 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The section check:

```text
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:222: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:341: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:341: AbelianDualityAndLifting §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:556: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:556: AbelianDualityAndLifting §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:556: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:661: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:661: AbelianDualityAndLifting §2.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 8 finding(s) against bd01276dba4a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The eight lines are the eight signed citations of the first part of the pair on the Needs lines of 1.1, 1.2, 2.4 and 3.5, and nothing else. The check reads main and the open roadmap pull requests; that part is a design on the board. I resolved the eight by hand against its design (under F01 above) and set the lines aside (see Not verifiable). The triage of this roadmap places it after that part in the merge order.

### Adversarial pass

Every row was computed in this round. Sections: the nine sampled ones, the four headlines, the repaired passages and what the corrections touch.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Cocycle sign (Conventions, 1.2(a)) | `Spec ℤ`, `t = 1` on fields, `0` otherwise, `ℤ → ℚ` | `c_t = t_ℚ − φ(t_ℤ) = 1`; `φ_*(x, 0) = (x, 0 + 1) = (x, t_ℚ)`; opposite sign gives `(x, −1)`. `(ψφ)_*` and `ψ_*φ_*` both give `ψφ(t) + ψ(c(x, φ)) + c(φ_*x, ψ)` | sign pinned, `P_c` a functor | none |
| 1.1(a) weak completeness | `ℤ` at `p = 3`, `2`; `ℤ_(p)`; `p = 0`, `1`, `6` | `1 − 3 = −2`, `1 − 4 = −3`, not units; `0,1,0,1,…` sums to `2/(1 − 4) = −2/3 ∉ ℤ`; `Σ p^(k²)` has non-periodic digits; `0ⁿA = 0` for `n ≥ 1`, sum `x₀`, `W = A`; `⋂ 1ⁿA = A`; at `6`, `ℤ† = ℤ₂ × ℤ₃` and `1 − 6a ≡ 1` mod `2` and mod `3` | Checks true; boundary values consistent | none |
| 1.1(a)(v) flatness | `R′ → R′† → R′^` | the composite is flat (Noetherian), the second map faithfully flat (`p` in the Jacobson radical), so the first is flat; needs `R′†/pⁿ = R′/pⁿ` | route closes | none |
| 1.1(b), (d) | `ℤ_p → 𝔽_p` at `p²`; `(2, 1 + √−5)` | `p ∉ p²ℤ_p` maps to `0`; norm `2 = a² + 5b²` has no solution, so the ideal is not principal | Checks true | none |
| 1.1(c) with 3.5(e) | `A` over `k`, `B` over `R`, `i` over `(id_k, π)`, `r` over `(π, id_k)` | common target `k` in both; `r ∘ i` over `(id_k, id_k)` | directions fit | none |
| 1.2(c) linearity Check | characteristic `2`, `ψ(t) = t² − at`, `r ∈ 𝔽₄ ∖ 𝔽₂`, `v = 1` | `a = 0`: `ψ(r) = r + 1`, `rψ(1) = r`; `a = 1`: `ψ(r) = 1`, `rψ(1) = 0` | additive, not linear: the clause is needed | none |
| 1.2(d) (BC), cokernel formula | `K = [R →(t) R]`, `R = k[t]`, `i = 0`; general `M` | `ker(C ⊗ M → K^(i+1) ⊗ M)/im(Hⁱ ⊗ M) = ker(B ⊗ M → K^(i+1) ⊗ M) = Tor₁(W, M)`; example: `H⁰(K) = 0`, `H⁰(K ⊗ k) = k = Tor₁(R/(t), k)` | formula and Check agree | none |
| 1.2 Comparison, 1.6 | `K = 0`; elliptic curve; `E ⊔ E²` over `k × k`; split extension | `H¹ = 0`; a line; `k × k²` with ranks `(1, 2)`, not free, no single `n`; split class gives `λ ↦ 0`, not bijective for `n = 1` | "iff free" holds in both directions on these | none |
| 2.3(a), (b) | `ℤ_(5) → 𝔽_5`, `T² + 1`, `T ↦ 2`; `k[x]/x³ → k[x]/x² → k` | `2² + 1 = 5`, `f′(2) = 4` a unit, no root in `ℚ`; `ker = (x²)`, `x·x² = 0`; for `k[x]/x³ → k`, `x·x ≠ 0` | Checks true | none |
| 2.3(c) against Addition 3 | a point `s` of `Spec S`, `B` Artinian local over `R` with residue field `κ(s)` | `R → B → κ(s)` factors as `a ∘ p`, so the data of 2.3(b) contain those of Addition 3(b); kernels of length `m` are reached in `m` steps | (Hilb) is a case of Addition 3(c) | none |
| 2.4(a) step (2) | `V = k²`; `m`, `pr₁`, `pr₂` on `U ×_A U` | coproduct component of `e₁ ∧ e₂` is `e₁ ⊗ e₂ − e₂ ⊗ e₁`, coefficients `±1` in every characteristic; `dm(ξ_v, ξ_w) = ξ_(v+w)` gives `m^*o = pr₁^*o + pr₂^*o` | primitive of degree `2` is `0` | none |
| 2.4(c), (c1), (c2) | `E`, `L = O(m·0)`; Poincaré class on `E × E`; `p = 2`, `3` | `K = E[m]`; `δ_x(z) − δ_0(z) = P(a, z₂) + P(z₁, d)`; `p = 2`: `O(3·0)`, `E[3][2] = 0`, wrong twist `O(2·0)`, `E[2][2] = E[2]`; `p = 3`: `O(4·0)`, `E[4][3] = 0`, wrong twist by `2H` gives `E[3]` | twist by `p·H` is the right rule | none |
| 2.4(d2) | plane cubic, `L = O(3·0)` | `H¹(L³) = 0`, so `∂¹` injective; `∂¹ ∘ H¹(di)` onto `H²`; hence `H¹(di)` onto; at `p = 3`, `K(L)[3] = E[3] ≠ 0` and the hypothesis fails | agrees with the Example "full when `p ≠ 3`" | none |
| 3.5(b) (H1) | `p = 6`, `S = 𝔽₂[t]`; `O(3·0)`, `O(0)` | `E[3][6] = E[3]`, rank `9`; `O(0)`: `K = 0`; `P + pn[H]` keeps `K[p]` by (c2) | composite `p` handled | none |
| 3.5(d), Addition 6 | `n = 1`, `f = T(T − 1) + pb₀ + pb₁T`, `T = 1 + pU` | `f = p[(b₀ + b₁) + (1 + pb₁)U + pU²]`: `c = b₀ + b₁`, `d = b₁`, `g = U²`; `u₀ = −c`, `u₁ = dc − c²`, degree `2 ≤ (n + 1)·1 + 1 = 3`; with `s` the products of at most `n + 1` of the `bᵢ`, degree `(n + 1)m + 1 ≤ (n + 1)(m + 1)` | linear growth as claimed | none |
| 3.5(e) (H2) | `A = E`, `D = E`, `R = ℤ_p`; `A = Spec k` | `i(x) = (x, 0)`, `r(x, y) = x`, `r ∘ i = id`; `B = Spec R` | retract, not a lift of `U` | none |
| 3.7 | `y² = x³ + x`, `y² = x³ + x + 5` over `ℤ_5`; `g = 0` | `Δ = −64` and `−16·679 = −10864`, both `≡ 1` mod `5`; `j = 1728` and `6912/679` (`679 = 7·97`); `g = 0`: degree `1`, `H = Spec R` | existence only, as stated | none |
| 3.8 step (3) | fibre of characteristic `2`, `L = O(5·0)`; `E/𝔽_p`, `P = O(0)`, `H₀ = O(0)`; `P = O(p·0)`; `p = 1` | `K = E[5]`, rank `25 = 2⁰·25`, étale, `d = 5` a unit in `𝔽₂`; `φ_L = φ_P + pnφ_(H₀)` equals `φ_P` on `p`-torsion; `deg φ_L = (1 + pn)²`; `K(P)[p] = E[p]`, rank `p²`; `S = 0` forces `R = 0` | degree invertible on every fibre | none |
| 3.9 | `R = ℤ_p`, `A = D = E`; `k = 𝔽_p × 𝔽_p`; `R = ℤ[x, y]†` | lifted basis `R² → H¹(B, O)`, cokernel `C = pC`, so `0`; kernel `Q = pQ`, so `0`; `𝔽_p × 0` has ranks `(1, 0)`; `k = 𝔽_p[x, y]` has free projectives and is not a principal ideal domain | 3.9 wider than (Mod) | C01 |
| Addition 1 (I), (7) | `R = k[ε]/ε²`, `Spec k → Spec R`; law `x + y + c` | source not flat, map not an isomorphism although it is one modulo `ε`; unit `−c`, both associativity composites `x + y + z + 2c` | flatness needed; a unit exists | none |
| Addition 2, 3 | a point of `𝔸¹_k` over `k[ε]/ε²` | `N = k`, `H¹ = 0`, lifts `(x − aε)`, a torsor under `H⁰(N) = k` | degrees and torsor agree | none |
| Addition 4 | `[1 : x]` on `ℙ¹`, `(s₀, s₁)` | `(x + εs₁)/(1 + εs₀) = x + ε(s₁ − xs₀)`, kernel spanned by `(1, x)` | sequence and sign agree | none |
| Addition 5(a), repaired | `ℤ`, `p = 3`, `a = 1`; `ℤ₃`; `p = 0`, `1` | hypothesis false on `ℤ`; `(1 − 3)·Σ3ⁿ = 1`; `1 − 0 = 1`; zero ring | true as restated | none |
| Addition 5(c) | `p = 0`, `p = 1`; `R = ℤ_p` | `0` a nonzerodivisor forces `R = 0`, and then `k = 0` is no domain; `x = pᵃx′`, `y = pᵇy′`, `x′y′ ≠ 0` modulo `p` | no degenerate failure | none |
| Addition 7 | `μ_p` in characteristic `p` | trivial torsor `(t − 1)ᵖ = 0`, not smooth | smoothness of the group is used | none |

### Sources: the seeded sample

Read at the cited commit; line numbers are of the worker's extractions of each file.

- **1.1.** OAI26lib, WeakCompletion/Defs.lean: `WC`, `DaggerRing`, `WTest` (`p = 0` or `p` regular), `DagFinite` (lines 22–36); MonskyWashnitzer/WeakCompletion.lean: `Growth` (173, degree `n + 1`), `HasDigits` (409), `WeaklyComplete` (470: Hausdorff and sums), `isUnit` with the hypothesis `h : WeaklyComplete p S` (496), `mem_jacobson` (506); CrystallineCohomology/Scalar.lean: `Reduction` (25: onto, `π x = 0 ↔ p ∣ x`). All with `p : ℕ`, as the README has it.
- **1.2.** InfinitesimalLifting/UVE.lean: `UVBase` (35–45), `Cocy` (83–96), `Split` with the field `affine` (101–109), `IsUniversal` with `rigidity` (122–131), `UVE` (138–143: `abVar`, `rdim`, `smooth`, `universal` for all rings); its header warns that another notion is the characteristic-zero one (17). UVFamily.lean: `UVBC` (35–41: Noetherian domain, projective, smooth, constant fibre dimension), `nonempty_uve (free : FFree R)` (163). UVSpec.lean: `UVExists` over a principal ideal domain (18–20).
- **1.6.** Not in the library, as the README says. Its inputs: AbelianSchemesAndArithmeticModuli §A4.2 and §A4.4 (headings found on main), and the Comparison of 1.2, which I rederived (table above).
- **2.3.** InfinitesimalLifting/Hilbert.lean: `Hensel` (22–27: onto, kernel in the Jacobson radical, sections of smooth algebras), `Unobstructed` (29–38: `A`, `B` Artinian local), the class `Hilbert` (40–46: `R` Noetherian, `S` a domain and principal, `X` flat, `Y` flat and projective, `i` a closed immersion). Step.lean: `Step` (20–28). Stacks, Tag 02HX is Lemma 12.1 of More on Morphisms, on the page with running head 39, with `S` locally Noetherian and `f` locally of finite type, and its part (4) is the criterion with the residue field fixed.
- **2.4.** Criterion.lean: `Full` (35–41), `Full.unob` with RigidTheory and AVLower, `Y` proper (45–46), `Lifts` (77), `criterion` with Hilbert, `Y` projective, `i` a closed immersion (94–96). Separates.lean: `delta` (23), `Separates` (26), `dual` (68), `twist` giving `L + p • H` (90). Direction.lean: `obstruct` (138, no class) and `full` (197, RigidTheory and AVLower, acyclic `L`).
- **3.5.** ModelProof.lean: `FiberSep` (47), `of_embedding` (51, three classes, no `0 < p`), `of_separates` (87, with DualTheory and `0 < p`), the public `lifts_product` (109), `hensel` (129), `model_pair` (141, `k` a domain and principal), the instance of `ModelExists` (154). ModelSpec.lean: the class with fields `pair` and `field` (20–31). Model.lean: `Model` (29–41), twelve fields, none relating `UB` to `U`. Assembly file: `UVBC.functionBSD` and `Hilbert.functionBSD` take no argument (242, 356); `UVExists.functionBSD` takes UVBC, RigidTheory, AVLower (252); `ModelExists.functionBSD` takes five (360).
- **3.7.** SchemeAndStackFoundations §1.31 states essential surjectivity of `X(Spec A) → X(Spec A/I)` for a smooth algebraic stack with quasi-affine diagonal over an arbitrary henselian pair. PELModuli §M5.2 states that `A_(g,D,n)` is a smooth separated algebraic stack of finite type over `ℤ[1/(n d_g)]`, with the kernel of the polarisation étale locally `(⊕ ℤ/dᵢ)²`; §M1.5 has liftability at geometric points, fibrewise at `n = 1`. AbelianSchemesAndArithmeticModuli §A2.5 defines the degree `d(s)` by kernel rank `d(s)²`; §A2.6 gives `M³` relatively very ample, `π_*(M³)` locally free and the closed immersion into its projective bundle, with no Noetherian hypothesis.
- **3.8, 3.9.** Not in the library. Routes checked step by step (table above); AlgebraicModuliForArithmeticGeometry §1.4 and AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A3.6, A4.4 found on main.

The other two Stacks locators: Tag 02VL is Lemma 23.29 of Descent (page 59), smoothness is fpqc local on the base; Tag 0CZU is Remark 7.9 of Quot and Hilbert Spaces (page 22). No locator was flagged as unverified by the author.

### Library declarations opened at the pins

Mathlib: `HenselianRing` (RingTheory/Henselian.lean:80); `AdicCompletion.flat_of_isNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean:375); `Module.free_of_finite_type_torsion_free` (LinearAlgebra/FreeModule/PID.lean:349); `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` (RingTheory/Nakayama.lean:126); `Module.Flat.projective_of_finitePresentation` (RingTheory/Flat/EquationalCriterion.lean:286); AlgebraicGeometry/Sites/Fpqc.lean exists.

Tau Ceti: `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean:222, under `[Algebra.FiniteType O S]`, with the degree bound `c * (j + 1)` of `weakCompletionSet` at line 100, which is the bound the Comparison of 1.1 uses); `quotientPowEquiv`, `isHausdorff`, `algHom_ext` (Quotient.lean:158, 179, 192); `map`, `map_comp` (Map.lean:78, 108); `isUnit_one_sub_algebraMap_mul`, `algebraMap_mem_jacobson` (Jacobson.lean:167, 190); `faithfullyFlat_piAdicCompletion` (FaithfullyFlat.lean:64); `isNoetherianRing` (Noetherian.lean:77, with a norm hypothesis, as the README says); `TauCeti.Dagger.IsWeaklyCompleteFG` and `existsUnique_algHom_comp_ofMvPolynomial_eq` (IntegralWashnitzer/WeaklyCompleteFG.lean:66, 172); `AdicCompletion.faithfullyFlat_of_le_jacobson` (RingTheory/AdicCompletion/Flat/Basic.lean:54); `RingHom.henselianRing_of_surjective` (RingTheory/Henselian/Quotient.lean:36); `Ideal.henselianRing_radical` (Radical.lean:35); `Ideal.henselianRing_of_le` (Ideal.lean:41); `TauCeti.henselianRing_iff_forall_comp_surjective` (Section.lean:158); `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` (AlgebraicGeometry/GroupScheme/KilledByRank.lean:118); `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` (Algebra/AlgebraicGroup/VectorExtension/Section.lean:265); `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app` (AlgebraicGeometry/AbelianScheme/InfinitesimalRigidity.lean:33); AlgebraicGeometry/Hilbert/Affine/Representability.lean exists.

### Suppliers and planned additions

All cited section headings exist on main: AbelianSchemesAndArithmeticModuli A0.1, A0.3, A1.1, A1.2, A1.3, A2.1, A2.2, A2.3, A2.5, A2.6, A3.6, A4.2, A4.4, A4.7, A4.8, A4.12; SchemeAndStackFoundations 0.14, 1.15, 1.31, 2.3, 2.6, 2.9, 2.10, 3.8, 4.1, 4.2, 4.6, 4.14, 5.4; JacobianChallenge C.2; AlgebraicModuliForArithmeticGeometry 1.4, 8.4; AdicSpacesPartIV F1.5; PadicDifferentialEquationsAndRigidCohomology RD.3.38; EllipticSurfacesAndUniruledness 0.4; PELModuli M1.5, M2.4, M2.8, M5.2. The two DivisorClasses roadmaps are open pull requests that add new folders, read by the section check at their heads. The parent is discussed under F01.

The seven `gaps` entries: each names a supplier on main and a layer heading that the supplier has, word for word ("Layer A1: Rigidity and normalized line bundles"; "Layer 1: descent, algebraic spaces and stacks"; "Layer 4: deformations, formal schemes, models and alterations"; "Layer 5: intersection theory and Riemann–Roch"; "Layer F1: dagger geometry and overconvergent de Rham complexes"; "Layer RD.3: Frames, convergent and overconvergent coefficients"). Each is stated in the supplier's generality (Noetherian ring with an ideal in the Jacobson radical; Artinian small extensions; a Noetherian base and a henselian pair; any morphism to `ℙ^ι`; any ring, subring and `p ∈ ℕ`; any smooth group scheme), and each is listed in the README under its supplier as a section the package adds. I searched main for each object: the Euler sequence occurs in SchemeAndStackFoundations only inside a Check of §5.4, no section states smoothness of torsors under smooth groups, and none states the henselian property of relatively weakly complete rings. Every `gap:` prerequisite of the plan is declared.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, SchemeAndStackFoundations, LocalPurity, NeronModelsAndSemistableAbelianVarieties (the third list is empty); the Ext-universal extension `E(A)` is owned by AbelianSchemesAndArithmeticModuli §A4.2 and cited here; points, `Pic` and `H¹` by DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; henselian pairs, deformations and Hilbert schemes by SchemeAndStackFoundations, with the planned additions; nothing else shared. No second copy on main, no dropped id, no other pull request changing this roadmap.

### Headlines and downstream use

Headlines (Summary): lifting with a separating class (3.8; filed form (H1) in 3.5(b)); polarised lifting (3.7); universal vector extensions (1.6; filed classes in 1.2(d), (e)); models (3.9; filed form (H2), (Mod) in 3.5(e)). A design has no `Suggested.lean`, so there is no padding probe and no elaboration.

Downstream use: (H1) as filed, 8 clauses: `π` onto with `(R, ker π)` henselian → 2.3(a) with SchemeAndStackFoundations §0.14; `R` Noetherian, `S` a principal ideal domain, `p ≥ 1` zero in `S` → hypotheses of 3.5(b); abelian scheme `G` → Conventions with AbelianDualityAndLifting §1.1 (a); `K(P_Z)[p] = 0` on fibres → 3.5(a), 2.4(c); (Rig) → AbelianDualityAndLifting, Conventions; the lower bound → AbelianDualityAndLifting §1.2 (b); the class of the dual → AbelianDualityAndLifting §2.4; (Hilb) → 2.3(c); conclusion → 2.4(b).

Downstream use: (H2), models, 7 clauses: `p` prime, `R` weakly complete, dagger-finite, `p` regular → 1.1(a) with the section planned in AdicSpacesPartIV Layer F1; reduction → 1.1(b); `k` a field or a principal ideal domain with a dual pair → AbelianDualityAndLifting §§1.1 (b), 2.4 (existence), (pair); universal vector extension of `A` → 1.2(c); lift of `A × D` → 3.5(c), (d) with the section planned in PadicDifferentialEquationsAndRigidCohomology Layer RD.3; universal vector extension of `B` → 1.2(e); `i`, `r` with `r ∘ i = id` → 1.1(c), 3.5(e).

Downstream use: universal vector extension over a ring, 4 clauses: abelian scheme over `Spec K` → AbelianSchemesAndArithmeticModuli §A0.1; cocycle universality → 1.2(c); `E(A)` and `Lie(A^∨) ≅ R¹π_*O_A` → AbelianSchemesAndArithmeticModuli §§A4.2, A4.4; "iff free" → 1.2 Comparison and 1.6, with smoothness from the section planned in SchemeAndStackFoundations Layer 1.

### Principles, form, sources

No route-specific shortcut (`p ∈ ℕ` throughout, general forms 1.6 and 3.7–3.9 added beside the filed ones), no algorithm, no machine path, no pull-request number, no LaTeX delimiter in the README. The layers are worked back from the two headlines and their order is forced: 3.5 needs 2.4, 2.4 needs 2.3, 1.2(e) needs 1.1(d), 3.9 needs 1.6 and 3.8, 3.8 needs 3.7. The three cited works are in the manifest, which is unchanged.

Source independence: 13 passages compared with 2 sources (the five filed sections against 15 files of OAI26lib, three Stacks tags, and five further passages: the definitions of 2.3(a), 2.3(b), 3.5(e), dagger-finite rings, and the remark on the characteristic-zero notion), none shared beyond what the mathematics forces; largest share OAI26lib, 38 of 41 locators (files and tags); it is a formal library with an import order and no table of contents, and its folders (WeakCompletion, InfinitesimalLifting, CrystallineCohomology) do not map onto the layers: independent.

Research link: Sections 1.1–3.5 state the lifting and model inputs of the conditional function-field Birch–Swinnerton-Dyer route of OpenAI's formal library (2026), read in its assembly file; 3.7 rests on the lifting theorem for smooth stacks over henselian pairs of Bouthier–Česnavičius (2022), as SchemeAndStackFoundations §1.31 cites it.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal source for H1, H2 and its central carriers. The field is algebraic geometry and arithmetic. Added general forms use classical vector extensions (Maculan, Épijournal de Géométrie Algébrique 8, 2024) and henselian stack lifting (Bouthier–Česnavičius, Annales scientifiques de l’ENS 55, 2022), with native pinned algebraic-geometry foundations.

The Scope line is carried from the first round as it stands; the two venues in it were verified then, not again now.

Filed text: 5 sections and 7 additions compared; departures: none.

## Filed text

Board issue 45397. The first round compared every section and addition and found one departure (its F02), now repaired: the filed Addition 5(a) reads "weakly complete over C at p if …, and then 1 − pa is a unit", and the design has the condition again. In this round I compared again the passages the repair touched and the filed §3 (a)–(c), §2 Comparison, §5 (b), (e) and the end goal. The filed citations "Part I §§1, 2, 4" and "its paragraph on instance arguments" follow that text to the ids its design gives them: §§1.1, 1.2, 2.4 and the Conventions. The filed note that the parent's Addition 1 is "clause (5)" of §A1.2 follows the parent's design, which places it as a section of its own. The end goal of the filed "Why it matters" (finite Ш and the rank and leading-coefficient formula, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs) opens the Summary. Statuses are as filed in the layers; C01 concerns the Summary's abbreviation of one of them.

## Beyond the filed text

1.6 and 3.7–3.9 (the general forms), the Comparison's module form, the further Checks, and, since the repair, the sentence saying which sections use which kind of abelian scheme.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). A design has no `Suggested.lean`.
- The design of AbelianDualityAndLifting that the eight citations resolve against is under review on the board and not accepted; if its repair renumbers §§1.1, 1.2, 2.4 or relabels a clause of §2.4, the citations here must follow at the package stage.
- OAI26lib was read as text at its commit, 15 of the 38 files of the manifest's locator; nothing was built. The files of 2.4's Artin, GraphLift, Ob2 and Euler steps and the proofs of the classes were not opened.
- The venues of the two articles in the Scope line were not re-read in this round.

Automatic checks set aside as false positives: the eight UNRESOLVED lines of the section check, which name the parent roadmap; the check does not read designs on the board, and each citation was resolved by hand against that design.

## Source issues

- none

## For the human reviewers

- Licence: the filed text reports that the LICENSE of github.com/openai/math is Apache 2.0 with the copyright placeholder of its appendix unfilled; the manifest records OAI26lib and OAI26TCD as `author-page`, certified.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c05384a168d2ebb82e5601ee6afb75c7bc42fe70", "job": "REV-DESIGN-AbelianDualityAndLiftingPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
