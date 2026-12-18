<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38279#issuecomment-7839378794 -->
Red team round 2 pass b (claude) of 017d9d1

Verdict: accepted

**Source independence:** 15 passages compared with 1 source (AAC26, 15 further files; with round 1 all 26 cited files), none shared: the source is Lean code without prose, and none of its identifiers occurs in the README or in `Suggested.lean`; largest share AAC26, 50 of 50 locators; contents compared with AAC26's folder tree: independent, every layer draws on several folders of both projects and the order of the layers is forced by the Needs lines (2 on 1; 4 on 1, 2, 3; 5 on 4; 6 on 4, 5).

**Research link:** The layers are the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (readable edition Sutherland, 2026): its project 14 (zeros of L-functions) derives an arithmetic Gaussian geometry with step joins and Frobenius-invariant residue ranks from a binary Gaussian model, and project 11 (abc, Roth, subspace theorem, class groups) builds on the same framework. Rests on the AAC26 files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for AAC26, the unrefereed GitHub repository AndrewVSutherland/alpoge-anon-claude, which carries base change, residue data, the rank identity, the pairing bound and the existence chain (26 files read over two rounds). Field: mathematics. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; three small corrections and two format notes, none blocking. Every finding and correction of round 1 is repaired at this head, and no repair introduced an error: the two repaired passages (the Check of 4.2 on the trivial scalar condition, and the reading of Gaussian geometries on every coordinate alphabet) were recomputed against the suppliers' current text. The full pass was then run again. All statements of Layers 1–6 survived their boundary cases, every route step was traced to a section of this roadmap, a supplier section opened at its current text, or a declaration opened at the pin, and the fifteen source files that neither pass of round 1 had opened were read, so all 26 cited files have now been checked.

## Round 1: repairs verified

| round 1 remark | status | witness at this head |
|---|---|---|
| pass a, F01 (P2): the Check of 4.2 called the reduction of the finite-length system of ℚ the field system of ℚ | repaired | 4.2, Check "(H1) is what makes the characteristic P" (line 383) now reads "it is a system over ℚ whose one-coordinate distinguished subspaces form the chain [0, 1], with rank the identity (9.1 and 9.3, Checks there)". LatticeSystemsWithRealScalingAndPlaces 9.1, Checks: for E = K the closed subspaces between scale_1(o) and o are K on (−∞, a], −1 ≤ a ≤ 0, of rank a + 1; 9.3, Checks: for E = ℚ read over ℤ the reduction is that system over ℚ. Recomputed: a = −1/2 gives rank 1/2. True. |
| pass a, F02 (P2): Gaussian geometries used on every alphabet, the supplier's Layer 5 stated on the mixed one | repaired | Conventions, "Gaussian geometries" (line 20): "On any other coordinate alphabet a Gaussian geometry is defined by the clauses of 5.1 there read word for word …", with the action taken from ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d). Checked: the supplier's 5.1 writes (normal) out in place and uses only paths, 𝒢, zero, D_ξ, sums, lifts, F(π_I), pow_c and the chain law; EntropyProfilesAndGaussianModels, Generality, says its Layers 1–5 hold on every coordinate alphabet and 4.6 defines block copies "on any coordinate alphabet"; 8.2(c) gives isometries preserving joint rank measures and ∗, 8.2(d) the group action fixing const_0 and commuting with dilations. The 4.2 Check "The step at zero" now derives F(zero) = const_0 on every alphabet; recomputed below. No new error. |
| pass a, C01: credit of 3.2(d) | repaired | line 303: "The statements for every saturated realisation, and (d) for every group, are this roadmap's." |
| pass a, C02: two of the four existence cases not stated in Lean | repaired | `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry` and `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed` are in `Suggested.lean`; the module docstring and README 6.2 (line 641) name them. Their conclusions are word for word those of the binary case; outputs in `Type`, as the supplier's `exists_isRepresentedModel` and `exists_isPowerInvariantModel` give. |
| pass a, C03 and pass b, C01: order of the three kinds of model | repaired | line 20: "Seed, represented and power-invariant models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4"; the supplier's 3.1, 9.1, 11.4 are in that order. |
| pass a, C04: RealisationOfMatrixRankFunctionalsPartII read in a design | unchanged, as asked | still only a design on the board (see Not verifiable). |
| pass a, N01: Needs lines omitting sections used in Checks | repaired | Needs of 3.1 (line 262), 4.2 (379), 4.4 (426), 4.5 (457), 5.1 (541) now list them, marked "in a Check". Three further omissions of the same kind remain (N01 below). |
| pass a, N02 and pass b, N02: the record of the image-defect layer named 3.2 only | repaired | `additions.json` has a record for 3.1 and one for 3.2 under the same slug, and one for 4.5; titles and layer headings agree with the README. |
| pass b, N01: 1.3 and 1.4 use 1.2 in Checks, 1.3 uses the system N₂ of 1.4 | repaired | Needs of 1.3 (line 114) and 1.4 (142) list "1.2 in a Check"; the Check of 1.3 (line 120) defines N₂ in place. Recomputed: one coordinate of N₂ has subspaces of rank 0, 1/2, 1 and B₂(K) = K′² has rank 1. |

## Small corrections

## C01 — 6.2 cites a file of the source that states only what the roadmap excludes

A reader who opens the first file named at 6.2 finds no chain and no arithmetic Gaussian geometry. The source line of 6.2 (line 647) names GGE/Diophantine/BinaryGaussianModel.lean. That file has one theorem, the existence of a binary Gaussian model from a certificate (AAC26, GGE/Diophantine/BinaryGaussianModel.lean line 12), which "Not in this roadmap" assigns to GaussianModelsFromPlanarPricesPartII. The chain of 6.2 is in the project-14 file also cited there, in the theorem after the existence of the binary model (AAC26, P14 GGE14/Analytic/BinaryGaussianModel.lean lines 25–30: binary model, mixed seed model, represented model, power-invariant model, arithmetic Gaussian geometry with step joins), and in P14 GGG/PrimesEqRed.lean line 74. Would read correctly as "(AAC26, P14 GGE14/Analytic/BinaryGaussianModel.lean and GGG/PrimesEqRed.lean for the chain; SRI/SurjectiveIffValuation.lean; GGE/Diophantine/BinaryGaussianModel.lean for the existence of a binary model, which is outside this roadmap.)"

## C02 — The route of 1.2(c) proves three of the five laws of the base change it asserts

1.2(c) says that Y ↦ E ⊗_(E₀) Y is a base change from M_(E₀) to M_E along E/E₀. Its route (line 86) shows that these subspaces are distinguished, that rank is preserved and that images and preimages commute with E ⊗_(E₀) −, which is (B1)–(B3); (B4) and (B5) along E/E₀ are not addressed, while the Conventions call every route complete. The statement is true, and one sentence closes it: M_E is the explicit base change of M_(E₀) along E/E₀, because an E-subspace is E₀-stable, its coordinates in the basis (b₀_m·e_k) are its M_(E₀)-coordinates read in b₀, and card(d)·card(n₀) = card(n) gives the same rank; then (b), applied to M_(E₀), gives (B4) and (B5). I checked both identifications; 1.2(b) and 1.5 use only the rank identity of (c), so nothing else depends on the missing step.

## C03 — The generation step of 2.2 is worded so that it proves nothing

In the route of 2.2, "*Generation*" (line 225) says "a step-generated A is a limit of members A_k of the step family". By the Conventions a step-generated subspace is a member of the step family, so the sentence is true of A_k = A and says nothing about a general A, which is what the step needs. The intended sentence is: "since M is generated by its steps up to closure, every A ∈ Sub_M(κ) is an rd-limit of members A_k of the step family; t·B(A_k) lies in the family generated by the B((F x)_a) and converges to t·B(A), because B is an rd-isometry and images do not increase rd". With that wording the argument is complete (I checked each step against 1.1(b) and ContinuousRankLatticesAndFiltrations 10.2).

## Format notes

## N01 — Four supplier sections that the text or the Lean file relies on are in no contract

The Conventions take the mixed moment from ContinuousRankLatticesAndFiltrations 4.3 and seed models from EntropyProfilesAndGaussianModelsPartII 3.1; the Lean line of 4.6 takes b_y from LatticeSystemsWithRealScalingAndPlaces 12.1 (and X and n from 3.4 and 11.2, which the Needs line of 4.6 does not list either); `colSpan` in `Suggested.lean` is restated from RealisationOfMatrixRankFunctionals 1.3. None of the four is listed under `## Exact supplier contracts`, and the last roadmap has no entry there at all. One line each.

## N02 — 5.2(b) is stated without its alphabet

The restriction of 5.2(b) to the mixed alphabet stands only in the Conventions, while 5.1 says "on any coordinate alphabet" two paragraphs earlier. Would add "on the mixed alphabet" to 5.2(b) and to the boundary "Fixed filtrations".

## The pass: declarations of `Suggested.lean`

102 declarations. The file has no `variable`, `include` or `set_option` line, so every binder stands in the declaration's own signature; the elaborated types supplied with the package show none lost. I ran no Lean (read-only pass) and compared by reading.

| declaration | README | context that matters | values on each side | result |
|---|---|---|---|---|
| 87 supplier definitions and the `NeZero` instance (`relRank` … `IsSaturatedRealisation`) | Conventions | — | bodies compared mechanically, after whitespace, with the companion files of the six open suppliers and of ArithmeticGaussianGeometries: 88 identical, 0 different; only the docstring of `Alphabet.IsGaussianGeometry` differs, by the sentence on alphabets | sound |
| `IsSystemBaseChange` | 1.1 | fields K, K′; (B4) over `E : IntermediateField K K'`, `b : Module.Basis n K E` | entry ((k, m′), (i, m)) = `leftMulMatrix b (t k i) m' m` = coordinate m′ of t_ki·b_m (`leftMulMatrix_eq_repr_mul`), acting by (t·x)_p = Σ_q t_pq·x_q: the README's λ_b(t); A^n = ⨅_m comap of w ↦ (w(i, m))_i | agrees |
| `IsSystemBaseChange.rel_map_algEquiv_eq` | 1.3(b) | `Algebra.IsAlgebraic K K'`; M, N finite-mass | K′ = K: σ = id, trivial; L = ℚ(i): ranks 1/2, 1/2 below | agrees |
| `IsSystemBaseChange.existsUnique_comp_eq` | 1.4(a) | ψ an `IsSystemHom` over K preserving rel(·, ⊥) | supplier 9.3: a morphism is a family of bounded-lattice homomorphisms, no module map, so χ built on subspaces is a morphism | agrees |
| `IsSystemBaseChange.existsUnique_isRankPreservingAction` | 1.4(b) | group as `P : G → Prop` | P false at 1, or at gh with P g, P h: χ_1 = id and χ_(gh) = χ_g χ_h are still forced, by uniqueness in (a) for ψ_g∘ψ_h | agrees |
| `IsSystemBaseChange.existsUnique_bijOn` | 1.4(c) | one M, two targets | (a) with ψ = id both ways | agrees |
| `IsFiniteMassSystem.exists_isSystemBaseChange` | 1.5 | `V' : Type (max u' v)` | K′ ⊗_K W lies there; the completion of 11.6 is a quotient of a countable power of that module | agrees |
| `Alphabet.IsResidueData` | 4.1 | any field k, any alphabet | (N1)–(N5), with ldef written rel_T(r(tS), t·r S) | agrees |
| `IsSaturatedRealisation.exists_isResidueData` | 4.3(b), 4.2 | `Fact P.Prime`; k algebraic over `ZMod P` | (H2) as `IsClosedSystemIso` with unit, product and r-compatibility: the supplier's 8.1 clause by clause; (H4) over `IsPartitionFiltration (c.blockSet j)` | agrees |
| `Alphabet.IsResidueData.rank_map_eq_rel` | 4.4(a) | scalar condition at P, `CharP k P` | t = 1: rank S = lr(r S); t = P·1: 0 = 0; κ or ι empty: 0 = 0 | agrees |
| `Alphabet.IsResidueData.sqBusemann_le_pairing` | 4.6 | metric with `dist = latticeDist`; ν of total mass 1 | ray t = n(a ↦ y_(a/t + m(y))) = n(t·y°); b = lim (d(ray 0, ray t)² − d(n, ray t)²)/(2t), the supplier's f_t of 12.1; in a cone, f_t = ⟨y, z⟩ − ‖z‖²/(2t); right side = covariance of ν′ | agrees |
| `Alphabet.IsArithmeticGaussianGeometry` | 5.1 | data over ℓ : ℕ used at primes only; residue side over `Nat.Primes` | (A14): `S 0 = pi`, `S i.succ = S i ⊔ colSpan ⊤ v_i`, `S last = ⊤`; column sums by `Fin.append`; [1 ∣ v] reindexed to m + n columns | agrees |
| `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` | 6.1(b)–(d) | mixed alphabet; any φ with `IsGaussianGeometry` | any such φ agrees with the action of 8.5 on distinguished subspaces: equal on steps, both commute with the operations and are rd-isometries, steps dense | agrees |
| `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry` | 6.2(a) | mixed alphabet, outputs in `Type` | supplier 11.4 outputs `Type` | agrees |
| `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed` | 6.2(b) | mixed alphabet | supplier 9.5 outputs `Type` | agrees |
| `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` | 6.2(c) | binary hypothesis, mixed conclusion | supplier 4.3 (`exists_of_countable`) keeps the system and changes the alphabet | agrees |

Headline theorems of the README: base change (existence, uniqueness, extension of morphisms and actions, Galois invariance); residue geometries (existence under (H1)–(H4), the rank identity, the pairing bound); existence of arithmetic Gaussian geometries from the four kinds of model. All are stated, the docstring names none as not statable, and none of the twelve theorems follows by one tactic, restates a definition or mirrors a Check.

## The pass: README statements, with computed values

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, λ_b | E = ℚ(i), b = (1, i) | i·1 = i, i·i = −1: columns (0, 1), (−1, 0) | [[0, −1], [1, 0]] | none |
| Conventions, step at zero on any alphabet (repair) | y fixed by all dilations | a > 0: y_a = y_1, ⨅ = ⊥; a < 0: y_a = y_(−1), ⨆ = ⊤; y_0 = ⨅_(b<0) y_b = ⊤ | const_0 | none |
| Conventions, action on L² filtrations (repair) | const_c; shift | φ_g fixes W and 0, so g·const_c = const_c; (g·y)_(a−c) = φ_g(y_(a−c)) | laws of 8.2(c), (d) | none |
| 1.1 (B4), field systems | A ⊆ K^ι, t over E | dim_K t(E ⊗ A) = card(n)·dim_E = card(n)·dim_(K′) t(K′ ⊗ A) | holds | none |
| 1.1 Check (B5) | v = Σ c_j w_j | t·(w_j)_j = (Σ_j c_j w_j(i))_i = v | holds | none |
| 1.2, identification | c ∈ E on Σ_m b_m ⊗ w_m | Σ_m (c·b_m) ⊗ w_m has coordinates Σ_m λ(c)_(m′m) w_m | λ_b(c) | none |
| 1.2(b), last claim | t_(i,(i′,m)) = δ·b_m on e ⊗ x | (Σ_m b_m e ⊗ w_(i,m))_i = e·x | E-span of C is C | none |
| 1.2(c) | (M_(E₀))_E against M_E | same E-subspaces; rank_M/(n₀·d) on both | equal systems | C02 |
| 1.2 Check, weights | α, 1 − α; t = (1, i), A = L·(1, −i) | first factor u + i(−iu) = 2u, second u − u = 0: left 2α; right dim{(p + iq, −i(p + iq))} = 1 | (B4) only at α = 1/2 | none |
| 1.3(b) | σ(t) = (1, −i) | first factor u − u = 0, second 2u: 0 × L against L × 0, ranks 1/2, 1/2 | holds | none |
| 1.4(a), preimages | rank–nullity in N and N′ | rank(C ∩ sW^ι) + rank ker s on both sides; χ(C ∩ sW) = χ(C) ∩ sW′ | holds | none |
| 1.4(b) Check | A = L·(1, i) | σ(A) = L·(1, −i) ≠ A, so B(σA) ≠ B(A) | identity is not the extension | none |
| 1.5 | K′/K finite; F̄_P over F_P | N₀ = M_(K′) complete; N₀ = all subspaces | holds | none |
| 2.1 | ϱ = 0 in (lift); (add) | f(0) = 0 by rank, const_0 ∗ y = y; d preserved by (pair), then 8.2(b) | holds | none |
| 2.2 (power) | index pairs (x, a) | hypothesis of 1.3(a) is (power) of M over K | holds | none |
| 2.2 generation | A outside the step family | needs A = lim A_k from the hypothesis, not from A being step-generated | wording | C03 |
| 3.2(b) | chain st·r(S) ⊆ s·r(tS) ⊆ r(stS) | rel adds along it; second term ≤ ldef(t, S) | holds | none |
| 3.2(e), (f) | p = q·1_κ, tS = W^κ | (e): κ·v(q); (f): v(q^κ) = κ·v(q) | consistent | none |
| 3.2(e) | κ·rate | rate(t·r S) = lr(sat(t·r S)) = lr(r(tS)) = rank(tS), with t·r(S) ⊆ o^κ | holds | none |
| 3.2 Check | field system of ℚ in the ℚ system, read over ℤ | integers bijective on ℚ: trivial scalar condition, 0 = 0 + 0 | holds | none |
| 4.1(d) | D = Ke₁, X = Ke₂, t = (1 1) | 0 + 0 ≤ 2 | holds; general case re-derived | none |
| 4.1(e) | 0·y | red∘const_0 = const_0, as red(W) = W, red(0) = 0 | holds | none |
| 4.2 Check (repair) | a = −1/2 | rank 1/2, not a rank of the field system of ℚ | true | none |
| 4.3 Check | F_4, t = (1, ω)ᵀ | w = w′, ωw = (ω + 1)w forces w = 0 | subspaces differ, ranks 1 and 1 | none |
| 4.4(a) | both inequalities re-derived; κ empty | "≥": card κ − rank ≤ card κ − rel; "≤": p₁·r(Y) = r(S) ∩ t⁻¹(P·o^κ); 0 = 0 | holds | none |
| 4.4(b) | S‴ = S | lr(r S) on both sides | holds | none |
| 4.5(a) | ℤ_p-lattices in ℚ_p², S = ℤ_p e₁: Y = ℤ_p(e₁ + pe₂), m = 1; Y = ℤ_p(e₁ + e₂), m = 1; Y₁ = Y₂ = ℤ_p(e₁ + pe₂); Y₁ = Y₂ = ℤ_p(e₁ + p²e₂) | 1 ≤ 1; 0 ≤ 0; 1 ≤ 2; 2 ≤ 2 | holds; telescoping re-derived term by term | none |
| 4.5 Check, two lines | finite-length system of K² | ℓ′ = ℓ: 1/2 − 0 and (1/2)·1; ℓ′ ≠ ℓ: 1/2 − 1/2 and 0 | holds | none |
| 4.5(b) | k₀ ≥ 0, k₀ < 0, const_1 | Σ_(k>k₀) R_k + k₀·lr(S) in both cases; lr(S) = lr(S) | holds | none |
| 4.6 | layer cake with integer jumps; y = z | ∫_(k−1)^k gives rank(red y_β ∩ red z_k) − rank(y_β)·1_(k≤0); ‖z°‖² at both ends | holds | none |
| 5.1 Check (A14) | ρ one point, v = (q) | (1 − u)·log abs(q) ≤ η(u) + (1 − u)·log abs(q) + η(1 − u) | holds | none |
| 5.2(b) | an alphabet with one coordinate, y = F(F(π_({0}))) | fixed by 𝒢 and not constant, if such a geometry exists | restriction to the mixed alphabet is needed and is in the Conventions | N02 |
| 5.3(a) | t = 1, S = W | Σ_ℓ v_ℓ(q)·log ℓ = log abs(q) | holds | none |
| 6.1(a) | (H1)–(H4) | supplier 5.1(c), 5.1(b), 5.3, 4.5 at φ = 1 with r((F x)_b) = A_b(x) | each states the hypothesis | none |
| 6.1 Check, distances | y = F x, y′ = F x′ | y_a ⊔ y′_b is a sum of two steps; (c) gives the hypothesis of 11.4(b) | equality of distances | none |

Wrong models excluded: unequal weights and the doubled system N₂ for base change ((B4), (B5)); a field with P̄ ≠ 0 for the rank identity; the direction of the scaling flow and of the Frobenius by the witnesses of the Conventions, recomputed.

## Supplier citations

Read at: the heads of the open pull requests of ContinuousRankLatticesAndFiltrations (CRLF), its Part II (CRLF II), EntropyProfilesAndGaussianModels (EPGM), its Part II (EPGM II), LatticeSystemsWithRealScalingAndPlaces (LSRSP); the package text of ArithmeticGaussianGeometries (AGG) on the board; the design of RealisationOfMatrixRankFunctionalsPartII (RMRF II).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | CRLF Conventions, 4.3, 9.2, 9.4, 10.1–10.3, 12.1 | yes | yes | |
| Conventions | LSRSP 4.1, 4.2, 4.5, 8.1, 12.2, 12.3, 13.1 | yes | yes | 4.5 covers submodule, lattice and closed systems |
| Conventions | EPGM 1.1, 2.1, 2.2, 4.1–4.6, 7.1, 10.1 | yes | yes | Layers 1–5 on every alphabet (its Generality) |
| Conventions | EPGM II 3.1, 5.1, 5.2, 9.1, 11.4, Layer 5 | yes | yes | Layer 5 on the mixed alphabet, as the README now says |
| Conventions | CRLF II 7.2, 8.2(c), (d) | yes | yes | |
| Conventions | AGG 2.1, 5.1 | yes | yes | |
| 1.1 | CRLF 9.2, 9.3, 10.1, 10.2, 12.1; LSRSP 4.5 | yes | yes | 9.3: no module map in a morphism |
| 1.2 | CRLF 9.2, 10.1, 10.2 | yes | yes | |
| 1.3 | CRLF 9.2 | yes | yes | |
| 1.4 | AGG 1.1(b), (d) | yes | yes | join form: equal val, closed under ⊔, dense first components |
| 1.4 | CRLF 9.3, 10.2, 10.3, 12.1 | yes | yes | |
| 1.5 | CRLF 10.1, 11.6 | yes | yes | rel-preserving morphism of dense image into a strict complete system |
| 2.1 | EPGM II 5.1; EPGM 4.6; CRLF 4.2, 5.1; CRLF II 8.2 | yes | yes | 8.2(a), (b) |
| 2.2 | EPGM II 5.1; CRLF 9.4 | yes | yes | |
| 3.1 | AGG 2.1; LSRSP 13.3, 5.3(b) | yes | yes | 2.1(a), (d); 13.3(c) |
| 3.2 | AGG 2.1; LSRSP 4.2, 5.2, 5.4, 7.2, 8.1; CRLF 10.1 | yes | yes | 4.2: v ≥ 0; 5.4(a) for S ⊆ o^ι |
| 3.2 | RMRF II 1.1 | yes, in the design | yes | |
| 4.1 | AGG 2.1; EPGM II 5.1, 5.2; CRLF 1.3, 3.2, 3.3, 10.2; CRLF II 8.2 | yes | yes | |
| 4.2 | AGG 2.1; LSRSP 6.1, 8.1, 9.1–9.4 | yes | yes | 9.2: rel_M(ρS, ρS′) = rel(S, S′ + scale_1 o^ι); 9.3(a); 9.4 |
| 4.2 | EPGM 4.2, 4.3, 4.6; CRLF 3.1, 10.1, 10.2; EPGM II 5.3 | yes | yes | 3.1: conditions (2)–(4) as numbered there |
| 4.3 | RMRF II 3.1(d) | yes, in the design | yes | |
| 4.4 | AGG 2.1; LSRSP 4.2, 4.4(c); CRLF 10.1, 10.2, 12.3 | yes | yes | |
| 4.5 | LSRSP 4.2, 4.3, 4.4, 5.3, 6.1, 11.1, 11.2, 11.3, 13.1, 13.2; CRLF 3.2, 10.1 | yes | yes | 13.1(a), (b); 13.2(a), (b); 11.2 finite steps; shift_c(o) is the supplier's notation |
| 4.6 | LSRSP 11.1, 12.2, 12.3, 13.2, 13.5 (and 3.4, 11.2, 12.1 in the Lean line) | yes | yes | 12.1 is in no contract: N01 |
| 4.6 | CRLF 5.1, 6.4, 8.1; CRLF II 4.1, 7.2 | yes | yes | 8.1(b); 4.1(d) |
| 5.1 | EPGM II 5.1, 5.2; CRLF II 8.2; EPGM 7.1, 8.2 | yes | yes | |
| 5.1 | AGG 2.1, 6.3; LSRSP 4.2, 7.2, 8.1, 8.2, 11.4, 12.2, 12.3; CRLF 9.4, 10.3 | yes | yes | 6.3, Checks: the one-row value |
| 5.2 | LSRSP 8.1, 8.2, 12.2, 12.4; EPGM II 5.2, 5.5; CRLF II 8.2 | yes | yes | 5.5 asks for (prod) and density: (A1), (A2) |
| 6.1 | AGG 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 | yes | yes | 5.1(a): local data exist; 6.3(b): one allocation for all primes |
| 6.1 | EPGM II 8.5, 9.1, 11.4, 11.5; LSRSP 11.1, 11.4, 12.2 | yes | yes | |
| 6.1 | RMRF II 3.1 | yes, in the design | yes | |
| 6.2 | EPGM II 4.3, 9.5, 11.4 | yes | yes | 4.3 for every countable alphabet |

No citation is of a roadmap later in the merge order. The dependency check printed:

    depcheck: 42 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Verified sound

- Declarations read: 102 of 102 (87 supplier definitions and one instance compared body by body with the suppliers' files; 3 structures and 12 theorems of this roadmap compared binder by binder with the README).
- Targets read: 20 sections (1.1–1.5, 2.1, 2.2, 3.1, 3.2, 4.1–4.6, 5.1–5.3, 6.1, 6.2), every statement, route and Check, with the Conventions, consumers, scope and contracts.
- Checks tested: all Check blocks of the 19 sections that have them were evaluated against their statements; the two repaired Checks of 4.2 and the Checks of 4.5 were recomputed from the supplier's definitions; none is false, vacuous or a restatement.
- Source locators verified: the 15 files that round 1 left unopened (FMS/Length, FMS/ComapSubmodule, FH/Matrix, FH/AppIdentity, SRI/AppEqRel, SRI/IntCastSurjectiveAct, SRI/DepSubalgebraEndDegreeDepData, SRI/SurjectiveEqCone, LSD/SubHI, GGE/Diophantine/BinaryGaussianModel; P14 ISS/SupIdem, GRE/DigitsCore, GGG/PrimesEqRed, GGG/Pair, GGE14/Analytic/BinaryGaussianModel). Each supports what it is cited for, except the one of C01. Witnesses: the pairing bound with z finite-range and z_a = z_⌈a⌉ (AAC26, P14 GRE/DigitsCore.lean line 28); Frobenius rank invariance (P14 GGG/Pair.lean line 56); existence with step joins and Frobenius invariance from a power-invariant model (P14 GGG/PrimesEqRed.lean line 74); residue data over the algebraic closure (SRI/SurjectiveEqCone.lean line 21); extension of residue data along a field extension (SRI/AppEqRel.lean line 48); the join form of the extension lemma (FH/AppIdentity.lean lines 37, 81); the join form of the rank identity (P14 ISS/SupIdem.lean line 25). With round 1, all 26 cited files have been opened.
- Sibling citations checked: 32 rows above, each opened at the supplier's current text; all state what is used; three rest on a design.
- Library declarations at the pins: `Algebra.leftMulMatrix` and `Algebra.leftMulMatrix_eq_repr_mul`, `IntermediateField.map`, `IntermediateField.equivMap`, `IntermediateField.finiteDimensional_adjoin`, `Module.Basis.map`, `Algebra.IsAlgebraic`, `Submodule.baseChange`, `Submodule.baseChangeOrderEmbedding`, `AlgebraicClosure`, the field instance of `ZMod p`, `FiniteField.frobeniusAlgEquivOfAlgebraic` (its map is c ↦ c^q, q the cardinality of the base field), `CharP`, `padicValInt`, `Nat.Primes`, `tsum_eq_iSup_sum`, `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`, `Real.negMulLog`, each in the file the contracts name; `TauCeti.labelEntropy` in `TauCeti/InformationTheory/LabelEntropy.lean`. The pinned Tau Ceti has no submodule systems, base change of rank functions, Gaussian geometries or residue data.
- Ownership: searched by object (base change of systems, image defect, residue data, arithmetic Gaussian geometry, the Lean names) in the roadmaps on main and at the open heads: no other owner; the hits for "residue data" are unrelated subjects. ArithmeticGaussianGeometries has no image defect, and its 1.3 and 2.4 and LatticeSystemsWithRealScalingAndPlaces 13.4 do not state 4.5. The two statements placed here for other roadmaps (Layer 3, 4.5) carry their sentence of belonging and their records; their suppliers are a board package and an open pull request, so they are rightly stated here.
- Policy: no `set_option`, no `lemma`, no `sorry` outside the twelve theorems, no pull-request number, date, process narrative, machine path, gap token or contract "to be provided"; every target has a source locator or says it is this roadmap's; no algorithm.

## Not verifiable

- ArithmeticGaussianGeometries was read in its package text on the board, whose review asks for changes; its numbering and the statements of 5.1, 5.3 and 6.3 may still move, and the citations must be resolved again when it is repaired.
- RealisationOfMatrixRankFunctionalsPartII has only a design on the board; 1.1 and 3.1(d) were checked against it.
- Elaboration: no Lean was run. Universes of the existence statements (the completion staying in the universe of K′ ⊗_K W; closed realisations of the Δ_ℓ living in a universe no larger than that of V) were checked by reading the suppliers' routes, which no supplier states formally.
- Whether a Gaussian geometry exists on an alphabet with finitely many coordinates (the instance of N02) was not settled; the restriction of 5.2(b) is stated in any case.
- The supplier statements that the routes import (completion, reduction, local heights computing the pairing, local data, the prime defect bound) were checked for what they state, not re-proved.

Source independence: 15 passages compared with 1 source (AAC26, 15 further files; with round 1 all 26 cited files), none shared: the source is Lean code without prose, and none of its identifiers occurs in the README or in `Suggested.lean`; largest share AAC26, 50 of 50 locators; contents compared with AAC26's folder tree: independent, every layer draws on several folders of both projects and the order of the layers is forced by the Needs lines (2 on 1; 4 on 1, 2, 3; 5 on 4; 6 on 4, 5).

Research link: The layers are the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (readable edition Sutherland, 2026): its project 14 (zeros of L-functions) derives an arithmetic Gaussian geometry with step joins and Frobenius-invariant residue ranks from a binary Gaussian model, and project 11 (abc, Roth, subspace theorem, class groups) builds on the same framework. Rests on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for AAC26, the unrefereed GitHub repository AndrewVSutherland/alpoge-anon-claude, which carries base change, residue data, the rank identity, the pairing bound and the existence chain (26 files read over two rounds). Field: mathematics. No source author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- Licence: `IsSystemBaseChange`, `Alphabet.IsResidueData` and `Alphabet.IsArithmeticGaussianGeometry` restate, field for field under other names and carriers, three structures of github.com/AndrewVSutherland/alpoge-anon-claude; `sources.toml` records Apache-2.0 and the class `author-page` for raw files of that repository.
- Own statements: in no file of AAC26 and in no refereed source: uniqueness of base change (1.4(c)), the explicit system M_E and towers (1.2), invariance under every automorphism (1.3(b), 4.3(c), 6.1(d)), transport over commutative rings (2.1), arithmetic Gaussian geometries on alphabets other than the mixed one (5.1).
- Distance to the library: every supplier is an open pull request, a board package or a design; none is on main. Tau Ceti has only the label entropy and the CAT(0) and Busemann declarations the suppliers use.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "017d9d1bdd0bfe973b4abb8d38f6af15e02819c8", "job": "RT-ArithmeticGaussianGeometriesPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
