<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47505#issuecomment-8112070949 -->
Review (claude) of d896f6b

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (OAI26lib: the statements and docstrings of 15 files of ShaFiniteness/Section and of Green/Scale, Pad/Grid, Pad/Iso against 2.1–2.10 and 3.11; OAI26TSF at Definitions 2.7, 2.9, 2.10 and the bound after it, Lemmas 2.13 and 2.16 against the three Remarks and the closing comparison; chambertloirthuillier2009 at Théorème 1.4 against the planned Layer 5 section), none shared beyond formulas, identifiers and four quoted titles; largest share OAI26lib, 11 of 11 Locators lines (about 150 declaration names) against 8 locators of OAI26TSF and 1 of chambertloirthuillier2009; contents compared with the file list of OAI26lib ShaFiniteness/Section: independent in the sense that 15 files are grouped into 10 sections, a folder has no order of its own, and the order 2.1 → 2.2 → 2.3 → 2.4, 2.5 → 2.8 → 2.9, 2.6 → 2.10, 2.4 → 3.11 is forced by the Needs lines; the grouping itself is the filed one (see For the human reviewers).

**Research link:** the three headlines are the height and discriminant estimates for points on a torsor that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, §2.2 with Definitions 2.7–2.10 and Lemmas 2.13 and 2.16, uses towards finiteness of Ш; the general form of 2.4(c) is the divisor formula of Chambert-Loir and Thuillier (2009). Rests on the README's Remarks and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are declarations of openai/math, read there (SplitS.sum_height_le, smallSpan_of_split_field, section_discr); it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (arithmetic of elliptic curves, heights). No cited author matches a name in the files reviewed.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Six suppliers that every section cites have no text at the cited ids: five have only a filed target, one has no folder at all

   An implementer of any section of this design has, for most of its inputs, nothing to open. The Needs lines cite EllipticCurveEnvironmentsPartII (19 citations), EllipticCurveTorsorPoints (16), LocalDifferentsThroughEmbeddings (12), LocalDifferentsThroughEmbeddingsPartIII (10), EllipticCurveEnvironmentsPartIII (7) and SmallSectionsOnAmbientAbelianVarietiesPartIII (1) by section ids such as §4.15(d) or §1.5(e). None of the six is on main, none is among the open roadmap pull requests, none is in the merge order. On the board, EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints and SmallSectionsOnAmbientAbelianVarietiesPartIII have a filed text and a triage and no design; LocalDifferentsThroughEmbeddingsPartIII has no folder in the board's packages at the head I reviewed; only LocalDifferentsThroughEmbeddings has a design, and that design is under review with changes asked for. The ids in the table of the Conventions ("The suppliers' numbering", line 20) are therefore an expectation, not a fact: for five of the six rows no heading carries them. The section check confirms it: it reports 65 lines of the form "no roadmap has that name", and no other kind of line (output below).

   That the expectation can fail is visible already. In 2.10 the route says that SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(b) "passes through LocalDifferentsThroughEmbeddingsPartIII §§1.2(b) and 1.4(b)" (line 303); the filed text of that roadmap as the board's packages hold it sends the same step through EllipticCurveTorsorPointsPartII §§2(b) and 4(b), a roadmap this design does not name. One of the two texts is out of date, and nothing here lets a reader tell which.

   The filed text asks for exactly these citations, and nothing of the other parts should be restated here, so the smallest change is one of order and not of content: the design is completed once each of the six has an accepted design. Then each cited clause is opened and checked against what is used of it, the ids of the Conventions table are taken from those designs, and the sentence of 2.10 is brought into line with the supplier's route. What I could do in the meantime I did: I compared every clause cited from EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints and LocalDifferentsThroughEmbeddings with those roadmaps' filed texts, and from LocalDifferentsThroughEmbeddings §3.8(g) with its design, and found each stated there as used (Verified sound); a filed text is the specification of a roadmap, not a section one can cite.

2. **F02** (P2) The first headline of the Summary is false for f = 0: it drops the hypothesis f ≠ 0 that 2.4 carries through "split section"

   A reader who takes the headline from the Summary (line 9) gets a statement that fails. It asks only that f ∈ Sects(m, d) vanish at m²d distinct points R_i, commute with the automorphisms fixing the algebraic numbers, and satisfy fee_w f(P) ≤ exp B(w). Take m = d = 1, f = 0, R_1 any algebraic point of positive height and B = 0: f lies in Sects(1, 1), vanishes at R_1, is equivariant, and fee_w f = 0 ≤ 1 everywhere, yet the conclusion reads height(R_1) ≤ asum B = 0. (With m = 1, d = 0, f = 0 and B = winf(−1) it reads 0 ≤ −1.) The layer statement is right: 2.4 assumes a split section, and 2.2(b) defines that with f ≠ 0, as the Lean structure SplitS does (its field `ne`).

   The smallest change is two words in the Summary: "If a nonzero f ∈ Sects(m, d) vanishes at m²d distinct points R_i, …". With f ≠ 0 the instance above is excluded, since a nonzero element of Sects(1, 1) = ℂ·σ_E vanishes only at 0.

**Summary.** The design needs changes, for two reasons that leave its mathematics intact. Six of its suppliers (the other parts of the family) have no text an implementer can open at the ids cited, so 65 supplier citations resolve nowhere (R01); and the first headline of the Summary omits the hypothesis f ≠ 0 that 2.4 has, and is false without it (R02). Every statement of Layers 2 and 3 that I checked agrees with the declaration of the collection's Lean library it restates, the filed text is carried section by section, and the two sections planned for HeightsRationalPointsAndObstructions are general, unowned elsewhere and placed in the right layers. Five small corrections and one format note, none blocking.

Source independence: 14 passages compared with 3 sources (OAI26lib: the statements and docstrings of 15 files of ShaFiniteness/Section and of Green/Scale, Pad/Grid, Pad/Iso against 2.1–2.10 and 3.11; OAI26TSF at Definitions 2.7, 2.9, 2.10 and the bound after it, Lemmas 2.13 and 2.16 against the three Remarks and the closing comparison; chambertloirthuillier2009 at Théorème 1.4 against the planned Layer 5 section), none shared beyond formulas, identifiers and four quoted titles; largest share OAI26lib, 11 of 11 Locators lines (about 150 declaration names) against 8 locators of OAI26TSF and 1 of chambertloirthuillier2009; contents compared with the file list of OAI26lib ShaFiniteness/Section: independent in the sense that 15 files are grouped into 10 sections, a folder has no order of its own, and the order 2.1 → 2.2 → 2.3 → 2.4, 2.5 → 2.8 → 2.9, 2.6 → 2.10, 2.4 → 3.11 is forced by the Needs lines; the grouping itself is the filed one (see For the human reviewers).

Research link: the three headlines are the height and discriminant estimates for points on a torsor that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, §2.2 with Definitions 2.7–2.10 and Lemmas 2.13 and 2.16, uses towards finiteness of Ш; the general form of 2.4(c) is the divisor formula of Chambert-Loir and Thuillier (2009). Rests on the README's Remarks and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are declarations of openai/math, read there (SplitS.sum_height_le, smallSpan_of_split_field, section_discr); it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (arithmetic of elliptic curves, heights). No cited author matches a name in the files reviewed.

## C01 — The two sections planned for HeightsRationalPointsAndObstructions are described as standing "after §0.24" and "after §5.17g", which are not the ends of those layers

The supplier contracts (lines 446–447) and the two entries of the plan place the additions "at the end of its Layer 0, after §0.24" and "at the end of its Layer 5, after §5.17g". On main, Layer 0 of that roadmap runs to §0.35 (its units after §0.24 are §§0.25–0.35, among them §0.27a), and Layer 5 runs to §5.19 (after §5.17g come §5.18 and §5.19). A reader looking for the new sections after §0.24 and §5.17g would look in the wrong place, and an expected id taken from those positions (0.25, 5.17h) is in use or misplaced. Say "at the end of its Layer 0 (after §0.35)" and "at the end of its Layer 5 (after §5.19)" in the README and in the `section` fields of the plan; the layers themselves are the right ones.

## C02 — In the route of 2.7(c) the roles of P and Q in the appeal to 2.7(b) are exchanged

The route says "(b) at each R_i, with Q = R_i and P its probe" (line 234). With that assignment the hypothesis of (b), fee_w f(P) < fee_w f(Q), reads fee(probe) < fee(R_i), the opposite of what (c) assumes, and the conclusion would place the zero near the probe, which gives only ρ(S_i − R_i) ≤ r. The assignment that works is P = R_i and Q the probe: then ρ(Q − P) ≤ r < 1, fee(R_i) < fee(probe) is the hypothesis, and (b) gives a zero with ρ(S_i − R_i) < ρ(probe − R_i) ≤ r, as stated. Exchange the two letters.

## C03 — 2.1(b) and the pull-back law of 2.1(c) allow n = 0, which leaves the levels the section defines

2.1 opens with "Let m ≥ 1", and (b) then puts P ↦ f(nP) in Sects(mn, d) "for n ∈ ℕ" (line 55); for n = 0 that is Sects(0, d), a space the README has not defined. The statement is true there if the definition is read with m = 0 (raise f = f([·]) must be constant, and P ↦ f(0) is), and the Lean declaration is stated for every natural m and n. Either say "for n ≥ 1" in (b) and in the pull-back law, or say once that the definitions of raise, Sects and fee are made for every m ∈ ℕ and that m ≥ 1 is assumed where a dimension is used.

## C04 — The identity |lead(z)|_w = green_w([z])·exp(N_w([z])) is cited as a statement of EllipticCurveTorsorPoints §2.3, where it is a step of a route

The route of 2.1(c) (line 67), the route of 2.5(d) and the supplier contract (line 428) take this identity from EllipticCurveTorsorPoints §2.3. In that roadmap's filed text the section states the Green function, the chord, the quasi-parallelogram law, rigidity and transport; the identity occurs only inside the route of its clause (b). An implementer who cites the section for it finds no clause. The README already gives the derivation in half a line (off the lattice the defining law of δ_w with lead = σ; on it |ε| = 1 and N_w(0) = 0, both from EllipticCurveEnvironments §4.11(c)–(d)), and 2.1 already needs that section: cite it there, or ask that the supplier's design state the identity as a clause and cite the clause.

## C05 — The route planned for the Layer 5 section replaces the filed derivation by a citation whose finite-place measures the supplier does not visibly have

The filed text (its §4, board issue 42645) derives the bound on the height of the divisor of a section inside the supplier's own framework: on a normal model, div s = H + Σ a_C·C, the recursion of §5.17a along s, and at a finite place the inequality Σ a_C·deg_M(C) ≥ e·deg_M(X) with sup‖s‖_v ≥ |ϖ|_v^e. The design's route (line 447) is instead "the divisor formula of Chambert-Loir and Thuillier (Théorème 1.4), each local measure being positive of mass deg_M(X)". That theorem integrates against measures at every place, the finite ones included; §5.17b of the supplier speaks of positive mixed measures at the infinite places, and I found no word of Berkovich spaces or of that paper in its README. The statement is unchanged and true either way (the source supports it: Théorème 1.4 with L = M semipositive gives equality with the integrals, and each integral is at most deg_M(X)·log sup‖s‖_v). For the unit the package will write, keep the filed route, which rests only on §§5.17a–5.17b, and keep the theorem as the comparison it is in the manuscript.

## N01 — Two witnesses need "P ≠ 0"

In the Conventions (line 43) and the Check "A good prime" of 2.4, "P with ρ(P) < 1" should be "P ≠ 0 with ρ(P) < 1": at P = 0 both sides of 2.4(b) are 0 and say nothing about D. In the Check "A section with two zeros" of 2.4, "R a point with x(R) = c" should be "R ≠ 0", since x(0) = 0 by the convention and c = 0 is allowed when b ≠ 0.

## Questions for the author

- Does the design of SmallSectionsOnAmbientAbelianVarietiesPartIII, when written, send the route of its §8(b) through LocalDifferentsThroughEmbeddingsPartIII or through EllipticCurveTorsorPointsPartII? I could read only the filed text held in the board's packages, which names the second.
- In the supplier, is `cycleProbabilityMeasure` of HeightsRationalPointsAndObstructions §5.17b meant at finite places as well? If it is, the route of C05 has its measures and the correction reduces to a citation of that section.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, headline 1 | f = 0, m = d = 1, R_1 of positive height, B = 0; f = 0, d = 0, B = winf(−1) | fee = 0 ≤ 1, conclusion height(R_1) ≤ 0; 0 ≤ −1 | false without f ≠ 0 | R02 |
| 2.1(a) dimension | d = 0; m = d = 1; m = 1, d = 2 | constants, dim 1 against m²d = 0; ℂ·σ_E, 1 = 1; span(σ_E², x_E), 2 = 2 | holds with m²d > 0 | none |
| 2.1(b) pull-back | n = 0 | level mn = 0: raise f = f([·]) ∈ S(0, 0) forces f constant; P ↦ f(0) is constant | true, level undefined in the text | C03 |
| 2.1(c) weight form | P = 0 | fee = abs(f(0)); lead(0) = 1, W = 1 at torsion: abs(f(0))/1 | agree | none |
| 2.1(d) | d = 0, 1, 2, 3 | weights {0}, {0}, {0, 2}, {0, 2, 3}; f(0) = c₀, 0, c₂, −c₃ (X(0) = 1, Y(0) = −1); monomials 1; 1; 1, x; 1, x, y; Tau Ceti's condition 2·deg p ≤ d, 2·deg q + 3 ≤ d gives the same; dims 1, 1, 2, 3 | holds | none |
| 2.2(c) | m = d = 1, R_1 ≠ 0; m = 1, d = 2, (R, −R) | no element of ℂ·σ_E vanishes only at R; x_E − x(R)σ_E² vanishes at ±R, value 1 at 0 | Σ R_i = 0 needed | none |
| 2.3(b) | P = 0 at a finite world; archimedean, abs(x(P)) ≥ 1 | fee = 1·green(0)² = 1; δ²·abs(x) ∈ [1/s, s] by Z ≤ s, 1 ≤ sZ | holds | none |
| 2.4(a) | Q torsion, not a zero | asum C = 0 − d·0 + Σ height(Q − R_i) = Σ height(R_i) | holds | none |
| 2.4(b) sign | k = 2, good pad, P ≠ 0, ρ(P) < 1; P = 0 | ρ(2P) = ρ(P), three factors 1: D = 0; at P = 0 both sides 0 | holds; P ≠ 0 needed in the witness | N01 |
| 2.4(c) limit | k²C ≤ k²B + #ι(L + D) | asum D = 0; asum L = 2(1 + N)·log max(2, C_geo) + log(#ι + 1); error #ι·asum L/k² → 0 | holds | none |
| 2.4(c) Check | f = x_E − cσ_E² | off 0: fee ≤ loss(2)·max(s, abs(c)s²); asum B = log 2 + 2(1 + N)·log max(2, C_geo) + ht(c) | consistent; R ≠ 0 needed when c = 0 | N01 |
| 2.5(a) translation | s ∈ G_m, l = m·s̃ | ψ ratio φ(l, t̃)² = φ(s̃, t̃)^(2m) = χ_m(t, s) by χ_n(P, Q) = φ(Q̃, P̃)^(2n) | agree | none |
| 2.5(d) | t = 0 with mP = 0; t ≠ 0 finite | δ(0)/green(0) = 0, eig_0 vanishes there; ρ(t) < abs(m) would give 0 = abs(m)·ρ(t) | holds | none |
| 2.6(a), (c) | m = 1, d = 2, s = {Q}, P = −Q; V = Sects(1, 2), n = 2, 3 | f(Q) = f(−Q) always; products span dim 3 < 4; n = 3 reaches dim 5 | hypotheses sharp | none |
| 2.7(a) | Q = P, 0 < ρ(P) < 1; ρ(Q) < ρ(P) = 1 at a good pad; M = 0 | δ(P)² > 0 = δ(2P)δ(0); both factors 1; M² ≤ Mδ(P) holds trivially | holds | none |
| 2.7(c) route | P = probe, Q = R_i against P = R_i, Q = probe | first: hypothesis of (b) reversed, bound only ≤ r; second: ρ(S_i − R_i) < ρ(probe − R_i) ≤ r | statement holds, route mislabelled | C02 |
| 2.8(b) | trivial twist; coc in G₂ | tautology; 2·twist_g(P) = g·(2P) + 2coc(g) = g·(2P) | holds | none |
| 2.9(c) constant | n terms; m = 1, K = ℚ | n·e^(adelicCost K + 1)·a_E²m²max(2, C_geo)² = exp(log n + adelicCost K + C + 2·log m); adelicCost ℚ = 100 | equals the threshold | none |
| 2.10(b) | X = 0, trivial twist, m = 1, d = 3; m²d = #O = 2 | H ≥ 0 by the product formula, bound ≥ adelicCost K ≥ rdLog K; 2 + 3 > 4 | consistent; 3 ≤ m²d needed | none |
| 2.10(b) constant | B = winf H − d·log green(mφX) | asum B = H + m²d·height(φX); asum(2B) doubles | matches the Lean constant | none |
| 3.11(c), (d) | n = 0, 1; P_i all of G_n | τ = P, τ = 0; ρ(Q − Q) = 0 for every Q | holds; #ι < n² sharp | none |
| Planned Layer 0 section, (i) | s = the section with divisor N·(0); sum over v at rational P | c_v = 0, Σ ĥ(0) = 0; Σ ĥ(P − R_i) − N·ĥ(P) = Σ ĥ(R_i) as Σ R_i = 0 | holds | none |
| Planned Layer 0 section, (ii) | sum over v | k²ĥ(P) = k²ĥ(P) − Σ n_v d_v | Σ n_v d_v = 0 | none |
| Planned Layer 5 section | ℙ¹, s = a·x₀ − b·x₁ coprime | log max(abs a, abs b) ≤ 0 + log(abs a + abs b), finite sups 1 | holds | route: C05 |

## Checks run

Dependency check on the design README: "EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments"; "depcheck: 169 roadmaps, 953 edges, 0 problem(s)". No UPWARD or CYCLE line.

Section check: 65 findings, all `UNRESOLVED: … no roadmap has that name`, for EllipticCurveEnvironmentsPartII (19), EllipticCurveTorsorPoints (16), LocalDifferentsThroughEmbeddings (12), LocalDifferentsThroughEmbeddingsPartIII (10), EllipticCurveEnvironmentsPartIII (7) and SmallSectionsOnAmbientAbelianVarietiesPartIII (1); citations of EllipticCurveEnvironments were read at the head of its open pull request and all resolve. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These lines are R01. This lane does not elaborate Lean, and a design has no Lean file.

## Verified sound

- Sample against the source, all 11 sections: every declaration named on the Locators lines of 2.1–2.10 and 3.11 that carries a clause was opened in OAI26lib and its statement compared with the clause: Basic (raiseS, Sects, lowerS, sectsEquiv, finrank_Sects with `0 < m^2*d`, Sects.one, mul, pow, pull, feeS and its nine laws), Split (Sects.factor over `Fin (m^2*d)`, SplitS with fields mem, ne, card, inj, zero, unique, proportional, exists_of_sum, exists_split, exists_normalized), Operations, Balance, Height (SplitS.sum_height_le, sum_height_le_arch), Eigen, Monomials (cheap_span_Sects with exp(C·d)), Pencil, Eval, Perturb, Twist, Descent, Small (SmallS, SmallSpan, smallSpan_of_split_field), Relative, Discriminant (section_discr with `3 ≤ m^2*d` and the stated constant), Green/Scale, Pad/Grid, Pad/Iso. Hypotheses, quantifier order and constants agree in each; the README's f ≠ 0 in 2.7(b)–(c) is implied by the other hypotheses and harmless.
- OAI26TSF locators: §2.2 and Definition 2.7 on p. 20, Definitions 2.9 and 2.10 and the bound after it on p. 22, §2.4 and Lemma 2.13 on p. 28, §2.6 on p. 33 and Lemma 2.16 on p. 34 (running heads read); the Remarks describe them correctly. chambertloirthuillier2009 Théorème 1.4 is on printed p. 5 and states the divisor formula for admissible bundles.
- Library names at the pin: `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists` (Mathlib/Algebra/Module/Submodule/Union.lean); `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity` (TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean), the first with exactly the degree conditions 2.1(d) uses; `TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint` (TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/DivisorPullback.lean).
- Suppliers that can be opened: EllipticCurveEnvironments §§1.1, 1.3, 2.5, 2.6, 2.7, 3.10, 4.11 exist under those ids and state what is used (ψ_z(x) = σ(x + z)φ(z, x), the calculus of 2.6(b)–(c), S(0, 0) and S(1, 0), χ_n(P, Q) = φ(Q̃, P̃)^(2n), good primes, the defining law of δ_w). On main: HeightsRationalPointsAndObstructions §§0.23, 0.24, 1.18, 5.17a, 5.17b, 5.17g; EllipticFunctionsLiouvilleTheory §3.2 (Abel's theorem); CanonicalModelsAndGonality §3.7; EllipticCurves §4.2; TateShafarevichFiniteness.
- Suppliers read as filed texts only (R01): every clause used from EllipticCurveEnvironmentsPartII §§1, 4, 5, 6, 7, 11, 14, 15, EllipticCurveEnvironmentsPartIII §§1, 2, 4, 8, EllipticCurveTorsorPoints §§2–7 and LocalDifferentsThroughEmbeddings §§1, 8, 10–12 is stated there as used, among them Z ≤ s and 1 ≤ sZ, m_(d,d)(0) = (−1)^(b(d)), the packing statement with s²·loss(#I + 1), ρ(nP) = abs(n)ρ(P) under ρ⁴ < abs(n), and the orbit count. LocalDifferentsThroughEmbeddings §3.8(g), "the class holds", is in its design.
- Planned additions: both entries name HeightsRationalPointsAndObstructions, on main, and layers it has; the statements are in the generality of that roadmap (an abelian variety and a Cartier divisor; an integral projective variety with a semipositive ample bundle); no roadmap on main, Mathlib or Tau Ceti states the translation law, the distribution relation of Néron functions or the sup-norm bound (the "distribution relations" found on main are of p-adic measures); the README lists both under the supplier as sections it adds; no sentence says the supplier has them today.
- Duplication: Tau Ceti's Riemann–Roch spaces are cited in 2.1(d), not restated; 2.8(c)–(d), 2.10(a) and 3.11(e) are carried as citations of their owners.
- Overlap check: read EllipticCurveEnvironments, TateShafarevichFiniteness; nothing shared (theta sections S(d, z) are EllipticCurveEnvironments', and the spaces Sects(m, d) of functions on points are this roadmap's alone; TateShafarevichFiniteness owns the reduction to a period bound and no section, height or discriminant estimate). The other three names of the vocabulary list (PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartVII, ActivationOfProjectedProducts) were not opened; their scores are 0.10 and below.
- Downstream use: the total height of zeros (2.4(c)), 5 clauses: split section → 2.2(b); equivariance over alg → LocalDifferentsThroughEmbeddingsPartIII §1.5(a) (R01); fee → 2.1(c); field-finite B and asum → LocalDifferentsThroughEmbeddings §§4.11–4.12 (R01); height → EllipticCurveTorsorPoints §2.4 (R01).
- Downstream use: small spanning sections (2.9(c)), 5 clauses: twist killed by m and zero defined over K → EllipticCurveTorsorPoints §3.6 (R01); G_m ⊆ E(K) → EllipticCurveTorsorPoints §2.2 (R01); adelicCost → LocalDifferentsThroughEmbeddings §3.8 (R01); SmallSpan → 2.9(a); the constant → 2.9(b).
- Downstream use: the root discriminant from sections (2.10(b)), 6 clauses: orbit and field → EllipticCurveTorsorPoints §3.7 (R01); spanning set of Sects(m, d) → 2.1(a); the count → 2.6(d); fee bound → 2.1(c); height → EllipticCurveTorsorPoints §2.4 (R01); rdLog → LocalDifferentsThroughEmbeddings, Conventions (R01).
- The Summary names the end goal (finiteness of Ш, TateShafarevichFiniteness, through Parts IV and V) as the filed text gives it.
- Filed text: 18 sections compared (scope, statuses, notation, owned elsewhere, §§1–12, why it matters, sources) with board issue 42645; departures: none. The two filed additions to HeightsRationalPointsAndObstructions are carried as planned sections at the ends of its Layers 0 and 5, with the filed statements; the route of the second is changed (C05). The filed status "T1 given the instance" of §§9–10 is carried as T1 with the instance named at LocalDifferentsThroughEmbeddings §3.8(g).

## Beyond the filed text

Clause 2.1(d) (level one is the Riemann–Roch space L(d·O)), with its route and Checks; the Checks and the convention witnesses; items 3 and 4 of the closing comparison; the citation of Chambert-Loir and Thuillier.

## Not verifiable

- LocalDifferentsThroughEmbeddingsPartIII: no folder in the board's packages at the head reviewed, so §§1.1, 1.2, 1.4, 1.5, 1.6 were not read in any form.
- EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints, SmallSectionsOnAmbientAbelianVarietiesPartIII: no design exists; the clauses were read in their filed texts, whose ids and wording can change.
- Ownership against open pull requests was checked by name and vocabulary for the three closest roadmaps only, not by a search of all 171.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Sequencing: this design cites six roadmaps of its family that have no accepted design (one has no folder); the intake must place them before it, and R01 cannot be repaired inside this folder.
- Arrangement: sections 2.1–2.10 group the 15 files of OAI26lib ShaFiniteness/Section as the filed text does (board issue 42645); whether restating a formal library file group by file group is acceptable is a maintainers' question.
- Licence: OAI26lib and OAI26TSF are Apache-2.0 in openai/math with the copyright placeholder unfilled; the 18 restated Lean files carry no copyright line (filed text, licence field).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d896f6bb716b2e2e6e22ae41c6af2d2196045f63", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
