<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8155729998 -->
Review (claude) of 98edd33

Verdict: accepted

**Source independence:** 21 passages compared with 3 sources (the 15 sampled targets against the declarations of OAI26lib, the docstrings of `Leading` and `Continuation`, OAI26TCD at p. 2, §13.2 and §13.5, MilneADT III Corollary 9.7), no sentence shared; largest share OAI26lib, 24 of 33 lines that name a source; contents compared with OAI26lib's folders (a formal library has no table of contents): independent, the layers grouped by the conclusions they supply and their order forced by the `*Needs:*` lines (2.3 needs 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs 2.3–2.5, 4.16, 4.17; 5.12 needs 4.10). KT03 could not be read.

**Research link:** The layers are the analytic and comparison steps of the function-field Birch–Swinnerton-Dyer formula: OpenAI (2026), Theorem 1.2 and §13, with its formal library, states the goal; Kato–Trihan (2003) is the one-primary theorem that 1.2 and 5.15 state; Milne (2006), III Corollary 9.7, the Jacobian case. Rests on the README and on OAI26TCD and MilneADT as read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI Lean collection carrying these targets. The field is arithmetic geometry. Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592, is independently listed in OAI26TCD's bibliography. Native schemes, abelian varieties and sheaf cohomology give the library connection. No separate author-owned mathematical theory was identified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: both findings of the previous round are repaired, no statement, Check or route sentence that I computed or opened is false, the Lean file elaborates with `sorry` as its only warning, and every supplier section and library declaration I opened exists and states what is used. There is no finding. Six small corrections (a mislabelled Check, a docstring sentence about the pins, an inherited hypothesis in 5.12 (f), the form of three suppliers' citations on the `*Needs:*` lines, and two points on the SchemeAndStackFoundations addition for the port) and two format notes, none blocking.

## C01 — The second example of the first Check of 2.3 calls the open torus `Y`, while in the clause it illustrates the torus is the open `U` and `Y` is the line.

A reader who sets the Check beside 2.3 (a) reads "For `Y = 𝔾_m ⊂ 𝔸¹`, the second clause holds with `C = 1`" (`packages/FunctionFieldLeadingTermsPartIV/README.md`, line 431) and looks for an open of the torus. The computation that follows, `#𝔸¹(k) − #𝔾_m(k) = 1 ≤ (#k)^0`, is the second clause for `Y = 𝔸¹` (irreducible of dimension `d + 1 = 1`), `U = 𝔾_m` and `d = 0`: over `𝔽_4` the counts are `4` and `3`. The values are right; only the label is wrong. Write "For `U = 𝔾_m ⊂ Y = 𝔸¹` (`d = 0`)".

## C02 — The module docstring says the pins have no Néron models, and the Conventions say the pinned libraries carry neither abelian schemes nor Néron models; the pinned Tau Ceti has both carriers.

An implementer who reads "Néron models with their component counts and Lie bundles, local polynomials …, Néron–Tate heights and regulators, and duals; the pins have none of them" (`Suggested.lean`, lines 41–44) will not look for the carrier that exists: `TauCeti.AlgebraicGeometry.Neron.NeronModel` (`TauCeti/AlgebraicGeometry/Neron/Model.lean`), a smooth, separated, quasi-compact model with a marking of its generic fibre and the Néron mapping property, and `TauCeti.AlgebraicGeometry.AbelianVariety` (`TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`), which the README itself cites. The same slip is in the Conventions bullet "Acceptance test" (README, lines 176–178: "bases, abelian schemes and their Frobenius polynomials, Néron models, `Ш` … which the pinned libraries do not carry"), although the first docstring bullet says correctly that "the pins have abelian schemes".

The conclusion stands: the headlines of 4.10, 4.11, 5.12 and 5.15 are not statable, because the pins have no component count `c_v`, no Lie bundle with its Euler characteristic, no local polynomials, no heights or regulators over a function field, no dual, and no `Ш` of an abelian variety over a function field. Say that: "the pins have Néron models (`TauCeti.AlgebraicGeometry.Neron.NeronModel`) but not their component counts and Lie bundles, nor local polynomials, heights, regulators, duals or `Ш`", and the same in the Conventions.

## C03 — Step (f) of 5.12 rests on NeronModelsAndHeightsPartII §2.8, which is stated given the class of the dual, and 5.12 names only three givens.

5.12 is stated "given the local setup, the proper-height class and the internal statement" (README, line 1050), and (f) identifies the statement file's local polynomials with `LocalPolynomials(A, P)` by "NeronModelsAndHeightsPartII §§2.2 (b) and 2.8" (lines 1130–1131). That roadmap's §2.8 opens "Prove, given the class of the dual: … `P` is a local polynomial of `A` at `v` (§2.2 (b)) if and only if `P(t) = P_v(A, t/q_v)`". Nothing is false: AbelianDualityAndLifting §2.4 proves the theory of the dual ("Prove the other fourteen"), as 4.10 (j) says. But a reader of 5.12 cannot tell whether the class of the dual is a fourth given. The formal library's comparison takes only the three classes (its `birch` has the instance arguments `LocalSetup`, `ProperHeights`, `TheoremA`), because both notions of local polynomial are defined through the same inertia invariants.

Either drop "and 2.8" from (f), the equivalence being the unfolding of §2.2 (b) for the packages of (i), or keep it and add "(§2.8 is stated given the class of the dual, AbelianDualityAndLifting §2.4, a theorem there)" with AbelianDualityAndLifting §2.4 on the `*Needs:*` line of 5.12.

## C04 — On the `*Needs:*` lines three suppliers are cited in a parenthetical form whose section ids the section check does not read.

The Conventions bullet "Citations" (README, lines 80–84) announces that AbelianDualityAndLifting, NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms are cited as "NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6)". A scheduler that reads the `*Needs:*` lines then learns that 3.6 needs NeronModelsAndHeightsPartII, but not which section. I tested it on a copy of the README: with the `*Needs:*` line of 3.6 changed to "NeronModelsAndHeightsPartII (its sections §§1.1 and 9.99); NeronModelsAndHeights §9.98", the section check reports the second citation as unresolved and says nothing of the first. The roadmap-level edges are kept (the names stand on the lines, and the dependency check sees them), the Dependencies paragraphs give the sections in the usual form, and I resolved the cited sections by hand (the table below); so no stated result is affected.

At the port, when these suppliers are in the tree, write the citations in the signed form the Dependencies paragraphs already use (`NeronModelsAndHeightsPartII §§1.1 and 1.6`, clauses in parentheses after the id) and drop the bullet. The same holds for "DeligneWeightsAndPurity Layer DWP.4 (its section §4.8 …)" in 3.8 and "SchemeAndStackFoundations Layer 2 (… its section §2.27 …)" in 5.12 once the two additions are applied.

## C05 — The SchemeAndStackFoundations addition takes the id §2.27, which other additions awaiting merge take too, and it now rests on a section that is not on main.

The second to merge renumbers its addition and its citations. `additions/godement-sheafh-naturality.md` carries `### 2.27`, the next free id of Layer 2 on main (which ends at §2.26); pull request 7685 (RankGapsOnThickCrosses) has `### 2.27 Étale direct images along integral morphisms` and `### 2.28 Godement cochains on the small étale site` in `TauCetiRoadmap/SchemeAndStackFoundations/README.md` at its head, and the board package of RankGapsOnThickCrosses carries the latter as `### 2.27`. Since the repair of this round, the unit's `*Needs:*` line and its first paragraph cite "the section of this layer on Godement cochains on the small étale site", which exists only at that head. It is cited by title, correctly, and RankGapsOnThickCrosses is earlier in the merge order; the consequence is for the port: apply this unit after that section is on main, and let its id follow. Nothing changes in the package.

## C06 — The title of the SchemeAndStackFoundations addition still promises naturality on the small étale site, which the unit no longer proves.

After the repair, *godement_comparison_natural* is stated "on the Zariski site" and the étale case is cited; what the unit proves on both sites is the compatibility with pullback. The title "Naturality of the Godement comparison on the Zariski and small étale sites" (the unit's heading and `additions.json`) reads as the earlier statement. A title such as "The Godement comparison: connecting maps on the Zariski site and pullback on the Zariski and small étale sites" would describe it; the README's own descriptions of §2.27 (5.12 `*Needs:*`, the scope list, the supplier contract) are already right.

## N01 — The Conventions bullet "Numbering" says "The filed statement of `§7` is 3.7(a)" (README, line 73): "filed" is a word of the process; "The statement the family cites as `§7`" says the same timelessly.

## N02 — Ten lines of `Suggested.lean` are longer than 100 characters (lines 20, 21, 37, 38, 62, 88, 134, 154, 155, 166; 102 to 107 characters), all in docstrings.

## Verified sound

No notes of a maintainer were supplied. I read the whole README (17 numbered units), both additions, the 12 Lean declarations, the metadata (`core = true`, right for number theory) and the four-entry manifest. There is no `set_option`, no sorry'd data, no `lemma`, no machine path, no gap wording, no HTML comment, and no second copy of the roadmap on main.

### The two findings of the previous round

| earlier finding | repaired passage | result |
| --- | --- | --- |
| F01, purity asserted for every scheme | Conventions, "Frobenius": "When `X` is smooth and projective over `k`, the eigenvalues of `f^*` on `H^i` are algebraic with every complex conjugate of absolute value `(#k)^(−i/2)` (DeligneWeightsAndPurity §4.8)", with the torus `𝔾_m/𝔽₂`, `ℓ = 3` as negative control | repaired; values recomputed below |
| F02, étale δ-functor comparison planned twice | the unit's first bullet: "on the Zariski site, `γ_n(F)` is natural in `F` … as they do on the étale site by the section on Godement cochains on the small étale site"; 5.12 (c): "an isomorphism of `δ`-functors … (SchemeAndStackFoundations Layer 2, its section on Godement cochains on the small étale site); it is compatible with pullback … (SchemeAndStackFoundations §2.27)" | repaired; the cited section read at the head of pull request 7685: *etaleGodement_cohomology* ("the isomorphism of δ-functors that is the identity in degree 0"), *etaleGodement_pointSystem* (every set of separably closed points meeting every point), *etaleGodement_functorial* (the projection onto the factors indexed by `f ∘ q`) |
| C01, competing ids | unchanged, as agreed | carried as C05 |

The repaired pattern elsewhere: every other purity claim (3.8 (a) arith, 3.8 (b) route, 3.8 (d), the §4.8 unit and its contract, 3.9 through the compactification) has the smooth projective hypothesis. No other sentence attributes étale naturality or connecting maps to §2.27: 5.12 (h) is the Zariski site, where the unit still proves them.

### Adversarial table

Values computed in this round. `E` is the curve `y² + y = x³` over `𝔽₂` (`a = 0`, `N₀ = 3`, `α² = β² = −2`) where a number is needed.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius (repaired) | `ℙ¹_k`; `𝔾_m/𝔽₂`, `ℓ = 3` | `ℙ¹`: `f^*` is `1/q` on `H²`, `abs² = q^(−2)`; alternating trace `1 + 1/q = (q+1)/q`. Torus: `H¹(Y, ℚ₃(1))` spanned by the Kummer class of `T`, fixed; `f^*` is `2` on `ℚ₃(1)`, so `1/2` on `H¹ = ℚ₃(−1)`; `abs² = 1/4`, purity would ask `1/2` | sentence true under the hypothesis, false without | none |
| 1.1 (c), `Leading` | `L = s − 1`; `L ≡ 1`; `L = 1 − p^(1−s)` | `(1, 1)` and no `(0, a)` (limit `0`); `(0, 1)`; `(1 − p^(1−s))/(s−1) → log p` | uniqueness of `(r, a)` holds | none |
| 1.1 (g), (j), constant curve | `E ⊗ 𝔽_p(T)` over `ℙ¹`; `p = 2, a = 1`; zero variety | `P_v(q_v^(1−s)) = (1 − α^e p^(−es))(1 − β^e p^(−es))`; `den(1) = (1 − a + p)(1 − a/p + 1/p) = N₀·N₀/p`; `L(1) = p/N₀²`; formula `1·1·p¹·1/N₀²`; for `p = 2, a = 1`: `1/2 = 1/2`; zero variety: `1 = 1` | agree | none |
| 1.1 (f), factor `log p` | `deg B = 2`, `h(x, y) = 2` | `2 log p`; with `log q`: `4 log p`; continuation of `(1 − X², 1)` gives `2 log p` | `log p` is the consistent factor | none |
| 2.3 (a) | `𝔸¹`, `𝔾_m ⊂ 𝔸¹` over `𝔽_4`; `Spec 𝔽₂[ε]/ε²`; empty | `4 ≤ 1·4¹`; `3 ≤ 4 ≤ 3 + 1·4⁰`; one point, `1 ≤ C·1`; `0` | holds; label of the Check: C01 | C01 |
| 2.3 (b) | place `T² + T + 1` of `ℙ¹_(𝔽₂)` | maps `𝔽_4 → 𝔽_(2^n)`: `0, 2, 0` for `n = 1, 2, 3` | `deg v` if `deg v` divides `n` | none |
| 2.3 (c), torus | `E × 𝕋_p`; `E/𝔽₂` at `z = 1/2` | trace sum `(p^n − 1)(α^n + β^n)/p^n = gh_n(1 − (a/p)X + X²/p) + gh_n(1/(1 − aX + pX²))`; product `Z(𝕋, z/α)Z(𝕋, z/β) = L(z)`; degree-two factor `(1 + 1/8)^(−2) = 64/81`, without multiplicity `8/9` | multiplicity `deg v` needed | none |
| 2.4 (a)–(d) | `(1, 1−X)`, `(1+X, 1)`, `(1−X, 1)`, `(1−2X, 1)` | ghosts `1`; `(−1)^(n−1)`; `−1`; `−2^n`. Leads `(−1, 1)`, `(0, 2)`, `(1, 1)`, `(0, −1)`; `(1 − 2·0.9) = −0.8` | positivity fails exactly where the ghosts are unbounded | none |
| 2.4 (e), `lead_pos_of_bounded_ghost_add` | `F = (1−2X, 1)`, `G = (1, 1−2X)`; `F = (1−2X, 1−2X)` | sum of ghosts `0`, `G(1) = −1`, lead of `F` is `(0, −1)`: excluded by `G(1) > 0`. Second: ghosts `0`, value `0/0 = 0` at `1/2`, lead `(0, 1)` | hypothesis needed; value convention harmless | none |
| 2.5 (a) | `d = 2`, `Q = 1 + X + X²` | `Q(z) + Q(−z) = 2 + 2z² = 2·(1 + X)(z²)` | holds | none |
| 2.5 (b), `continuation_of_germ` | `e = 2`, `F = (1, 1 − X²)`; `V` empty; `e = 1` | uncontracted in `z²`: `1/(1 − z⁴)`; contracted `(1, 1 − X)`: `1/(1 − z²) = F(z)`. Empty: product `1`, `(1, 1)`. `contract_1 = id` | contraction needed; `D(0) = 1` gives `den ≠ 0` | none |
| 2.5 (c), `leading_of_germ` | `F = (1 − X², 1)`, `e = 2`; `V` empty with `N′ = D′ = 1 − X` | lead `(1, 2)`; `L′ = 1 − q^(1−s)`, limit `log q = 2 log p = 2·(log p)¹`. Empty: `num = den`, lead `(0, 1)`; `L′ = 1` off `s = 1` (value `0/0 = 0` at `s = 1`), punctured limit `1` | holds; the punctured filter matters | none |
| 3.6 (a)–(c) | multiset `{1/2, 1/2}`; `E/𝔽_q`; `E × 𝕋_p`; `d = 0` | `1/4 − 0 ≤ 9/4`; `#E/q − (1 − a/q) = 1/q ≤ 9/q`; difference `(p^n − 1)/p^n ≤ 9`; `0 ≤ 1/#k`. Induction step: `(1−a)x − (1−a−s) = (1−a)(x − (1−s)) + as`, bound `2·3^n ρ² + nρ² ≤ 3^(n+1)ρ²` | holds | none |
| 3.7 (a) | `X = E/𝔽_p`; `Spec k`; `ℙ¹` | `gh_n(1 − aX + pX²) = −(α^n + β^n)`; `−p^n(α^(−n) + β^(−n)) = −(β^n + α^n)`; `L(1) = N₀ > 0`. Point and line: `H¹ = 0`, `L = (1, 1)` | arithmetic convention; geometric one would give size `p^(3n/2)` | none |
| 3.8 (a) semi | `X₀ ⊗ Ω`, `f = id × Spec σ`, `σ` the inverse of `a ↦ a^q` | `g = F_X^n ∘ f` is the `Ω`-linear Frobenius, `g^* = f^*`; fixed sections are `X₀(𝔽_q)`; `ℙ¹`: `1 + q` on both sides | semi is the classical Lefschetz count, with the convention inverse to arith | none |
| 3.8 (b), (c), `two_main_terms` | `ℙ¹ × ℙ¹`; a curve; `K = k` | `(q+1)²/q − q = 2 + 1/q ≤ 3 = dim H² + dim H⁴`; curve: `q + 1 − Σα^n − (q − Σα^n) = 1 = dim H²`; identity `N/q^d − (q + gh_n) = q·Σ_(i≥2) s_i` | holds; `C` before `K` in the Lean | none |
| 3.9 (a), (b) | `E × 𝕋_p ⊂ E × ℙ¹`; zero scheme | `gh_n(L) + gh_n(F) = (p^n − 1)a_n/p^n − a_n = −a_n/p^n`, at most `2`; lead of `L`: `(N₀/p)/N₀ = 1/p > 0`; bound `C + 3^(2d) + 1` from the two estimates | sign positive; the factor `F` must be removed | none |
| 4.16 (a), (b) | constant `E` over the torus; zero family | local volume `(1 − 1/α)(1 − 1/β) = N₀/p`; volume `p·(N₀/p)² = N₀²/p`; `lead(f, 1) = (N₀²/p)/N₀² = 1/p`, the lead of the torus fraction. Zero: `lead(f, 1) = 1`, `L = 1` | `KT(f)` holds on both | none |
| 4.17 (b) | `Φ` := "equal to a given tuple" | the class gives a family whose generic data are that tuple; a family carries `A_η`, `D_η`, `N`, `M` as data, so equality is possible | the elimination form is the existence statement | none |
| 4.10 (e), (f) | constant `E`; zero family | `u = (N₀/p)²`, `a/u = (1/p)(p²/N₀²) = p/N₀²` = formula; zero: `u = 1`, `1 = 1` | end factors in the right direction | none |
| 4.11 | zero variety | every primary part trivial, `Claim(0)` with formula `1` | holds | none |
| 5.12 (d), (e), (f) | `O(1)` on `ℙ¹_(𝔽_4)`; `L′ = 1 − p^(1−s)` | absolute degree `2`, degree `2 log 2 = log 4`; `Leading(L′, 1, log p)`, order `1` | normalisations agree | none |
| 5.12 (c) and §2.27, degree `0` | `Spec 𝔽_p`, `F = ℤ`, one geometric point; all geometric points | `Γ(X, G(F)) = ℤ^(lifts to X) = ℤ` per point; a product over the points, against `H⁰ = ℤ`: the equaliser, not the first term, is `Γ(X, F)` | comparison is the identity in degree `0` | none |
| §2.27, exactness of `G` on the étale site | `p_*A` over `Spec 𝔽_(q^n) → Spec 𝔽_q` | `n` lifts, sections `A^n`, exact in `A` on sections; a product of section-wise exact sequences is exact | holds without exactness of infinite products of sheaves | none |
| §2.27, pullback | identity; open inclusion; `f : Spec Ω → Spec k` with the point of `Spec k` over another field | identity map; restriction; the factor at `f ∘ id_Ω` is absent, so the hypothesis on the point sets is needed | holds | none |
| §2.27, non-split injection | one-point space, `ℤ →2 ℤ` | no integer `m` with `2m = 1`; `h(1) = 1` extends to `ℚ` by `m ↦ m/2` | injectivity of the target suffices | none |
| §4.8 (DeligneWeightsAndPurity) | `ℙ¹`; `Spec 𝔽_4/𝔽₂`; `ℙ¹ ⊔ ℙ¹`; elliptic curve | `1 + 1/q`; two points exchanged, trace `0 = #X₀(𝔽₂)`; `2 + 2/q`; `1 − (1/α + 1/β) + 1/p = (p + 1 − a)/p` | no connectedness needed | none |
| 5.13, 5.14 | closed terms at the source | `birch_swinnerton_dyer` applies `birch` to three closed terms; `KatoTrihan.functionBSD` has six class arguments, `TheoremA.functionBSD` two, `GmSign.functionBSD` five, `SpreadKT.functionBSD` ten, `GmKT.functionBSD` twelve | counts in 5.14, 4.17 and the consumers' list agree | none |
| 5.15 | nonsplit `I₅`; constant `E` over `ℙ¹` | Frobenius `−1` on `ℤ/5`: fixed `{0}`, `c_v = 1`; orbits `{0}, {1,4}, {2,3}`: `3`. Leading value `p/N₀²` | `c_v` counts fixed components | none |

### Sources: the seeded sample

OAI26lib was read as text at commit 25d68c0 through the sources service (21 files). File names below are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/`.

| target | read at | result |
| --- | --- | --- |
| 1.1 | `BirchSwinnertonDyer.lean`: `atShift`, `lValue`, `Continuation`, `Leading`, `FiniteCoh`, `LocalPolynomials`, `rank`, `Regulator`, `formula`, `Heights`, `Finiteness`, `Claim` (ten fields), `Covers`, `TheoremA` (OAI26lib line 26–126 of that file) | every clause, the quantifier order of field 10 and the factor `Real.log B.p` agree |
| 2.3 | `LFunctions/Count.lean` (`ring`, `affine`, `bound`, `open_bound`), `Closed.lean` (`closedEquiv`, `card_emb`), `Euler.lean` (`incomplete`) | quasi-compact, locally of finite type, irreducible and nonempty-open hypotheses as written; `P v = reverse` of the fibre's polynomial |
| 2.4 | `LFunctions/Analytic.lean`: `eventually_hasSum_log`, `exp_sum_eq`, `summable_of_bounded_ghost`, `eval_nonneg_of_bounded_ghost`, `IsLead.tendsto` (any topological division ring), `IsLead.pos`, `IsLead.pos_rat`, `lead_of_nonzero`, `IsLead.pos_rat_mul` (`0 < G.eval 1`, `0 ≤ C`, `0 < n`) | agree |
| 2.5 | `LFunctions/Continue.lean`: `Germ`, `rotation`, `descend`, `shift`, `Germ.continuation` (existence only, as the README says of the filed form), `unique`, `Germ.leading` (`r : ℕ`, coefficient `a·(log p)^r`) | agree |
| 3.6 | `LFunctions/Sign.lean`: `product_estimate` (`3^card·r²`), `fiber_estimate`, `total_estimate` | agree, constants included |
| 3.7 | `LFunctions/Correction.lean`: `bijective_tate`, `rdim`, `ghost`, `correction` (smooth, projective, geometrically connected, a point, `Y` universally closed, `ℓ ≠ 0` in `k`, `H¹` finite) | agree |
| 3.9 | `LFunctions/NonProper.lean` (`geom_target`, `smooth_qp`), `Special.lean` (`GmSign`), `Sign.lean` (the instance from five classes) | agree |
| 4.16, 4.17 | `LFunctions/KT.lean`: `Family.leading`, `Family.KT` (`IsRegulator h d → 0 < d`), `GmKT`, `SpreadKT` | agree |
| 4.10, 4.11 | `LFunctions/BirchSwinnertonDyer.lean`: `family`, `spread`, `claim`, the instance of `KatoTrihan`, `theoremA` | six classes; `Neron.exists_model` the only clause of the Néron class used; `MinSha` gives the prime |
| 5.12 | `StatementComparison/BirchSwinnertonDyer.lean` (`formula_eq`, `result`, `for_curve`, `birch`), `EtalePullback.lean` (`isoH`, `isoH_map`, `isoH_pull`, `isoH_conn`), `TateShafarevich.lean` (`shaEquiv`), `Volume.lean` (`isoZar`, `card`, `volume`, `exists_volume`) | the three givens and the named declarations exist |
| 5.13, 5.14 | `ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean`; `Assembly/BirchSwinnertonDyer.lean` | closed terms as listed; the 22 surface terms and the list of users of `Resolution.Available` equal the filed list |
| 5.15 | KT03 not readable (settled as uncertified); DivisorClassesOnSurfacesOverFiniteFields §10.7 (c) read at the head of its pull request ("the conclusion of (a) holds without (R)"), and its §10.4 for volume data, which include `c_v(M) ≠ 0` and `c_v(M) = 1` for almost every `v` | the route's reading of the supplier holds |

Also opened: OAI26TCD p. 2 (Theorem 1.2 and "[39, p. 541]", OAI26TCD line 50 and 78), §13.2 on printed p. 63 (the factor `R`, OAI26TCD line 3154), §13.5 on printed p. 74 (OAI26TCD line 3667); MilneADT III, Corollary 9.7 (MilneADT line 10675). All four cited works are in the manifest. `KummerCohomology/Weil.lean` (`semiFixed`, `ArithResults`, `Weil`) and `LFunctions/MainTerms.lean` (`two_terms`) were read for 3.8 as well.

### Lean

`lake env lean` on `packages/FunctionFieldLeadingTermsPartIV/Suggested.lean`, from the content checkout: exit 0, the only output `declaration uses sorry` at lines 112, 126, 136 and 159. On a copy, each of the four theorems was tried with `rfl`, `simp`, `simp_all`, `infer_instance` and `trivial`: none closes, and the goals show every binder in scope (`Countable V`, `hp`, `he`, `hdeg`, `hnum`, `hden`; `Finite k`, `IsProjective`, `SmoothOfRelativeDimension (d + 1)`, `GeometricallyConnected`, `x`, `hx`). No padding. The seven definitions have real bodies on native carriers.

Headlines of the Summary: the incomplete Euler product (2.3), continuation and leading term (2.5, stated: `continuation_of_germ`, `leading_of_germ`), positivity after removal of a factor (2.4 (e), stated), two main terms (3.8 (c), stated), the sign over the torus (3.9), the formula from one primary part (4.10, 4.11, 5.15) and the comparison (5.12). The four not stated are named in the docstring with what they lack; the reasons hold at the pins, with the wording of C02.

Library declarations opened at the pins (file; line where I read it): `exists_finite_inj_algHom_of_fg` (`Mathlib/RingTheory/NoetherNormalization.lean`, 295); `linearIndependent_algHom_toLinearMap` (`Mathlib/LinearAlgebra/LinearIndependent/Lemmas.lean`, 481); `FiniteField.natCard_algHom_of_finrank_dvd` (`Mathlib/FieldTheory/Finite/GaloisField.lean`, 298); `HasSum.cexp` (`Mathlib/Analysis/SpecialFunctions/Exp.lean`, 541); `meromorphicOrderAt` (`Mathlib/Analysis/Meromorphic/Order.lean`, 50); `Polynomial.contract` (`Mathlib/Algebra/Polynomial/Expand.lean`, 186); `AddCommGroup.primaryComponent` (`Mathlib/GroupTheory/Torsion.lean`, 450; checked with `#check`, an `AddSubgroup`); `CategoryTheory.Sheaf.H.equiv₀` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`, 106); `AlgebraicGeometry.Scheme.pointSmallEtale` and `isConservative_pointSmallEtale` (`Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`, 64 and 124); `CategoryTheory.GrothendieckTopology.Point.skyscraperSheafFunctor` (`Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean`); `GeometricallyConnected` (`Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`, 39); `SmoothOfRelativeDimension` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`, 126); `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`, 37); `AbelianVariety.ofGeometricallyIntegral` (`TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`, 227); `Scheme.Modules.Cohomology` (`TauCeti/AlgebraicGeometry/Cohomology/Basic.lean`, 73); `TauCeti.TateModule` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`, 137); `rightDerivedΓIsoGodement` (`TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean`, 48); `moduleCohomologyForgetComparison` (`TauCeti/Topology/Sheaves/Cohomology/Forget.lean`, 176); `Sheaf.H.pullback` and `pullback_δ` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`, 111 and 171); `godementResolution` (`TauCeti/Topology/Sheaves/Godement/Basic.lean`). The other names of the supplier contracts were found by name in the files the contracts give.

### Duplication and ownership

No theorem of the pins states one of the four Lean conclusions; Tau Ceti's point counts are those of elliptic curves, and it has no Frobenius polynomial of an abelian variety. A search of the roadmaps on main and at the open heads for the Godement comparison with connecting maps or pullback returns nothing beside the cited section of RankGapsOnThickCrosses; among the board's packages only that one adds a Godement unit. The Lean file's `ghost` and `IsLead` restate, on pairs of polynomials, the fraction notions of FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a) (its `Fraction.IsLead` has the same body); the names are in this roadmap's namespace, and the README says why they are repeated. `Continuation` is recalled from DivisorClassesOnSurfacesOverFiniteFields §10.4 and says so. `KT(f)` and the transfer class, which the filed text places in TransferToTheTorus, are stated here in 4.16 and 4.17: TransferToTheTorus and FunctionFieldLeadingTermsPartIII are targets on the board with no text and are not in the merge order, so the notions stand in the earlier roadmap and those two will cite them; the README's scope says that their proofs are not treated here.

Overlap check: read NeronModelsAndHeightsPartII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, TwistedBundlesAndHermitianPencils and ResolutionInPositiveCharacteristic; nothing shared: Frobenius and local polynomials, heights and the Mordell–Weil package are NeronModelsAndHeightsPartII's, Néron models and volumes NeronModelsAndHeights's, bases, `Ш` and the minimal finiteness statement DivisorClassesOnSurfacesOverFiniteFieldsPartIII's, the statement-file notions and the headline DivisorClassesOnSurfacesOverFiniteFields's, (R₀) and compactification ResolutionInPositiveCharacteristic's, all cited; the other three own nothing this part states.

### Suppliers and order

Citations of the sections changed in this round (the Conventions paragraph, 5.12 and the unit §2.27):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | DeligneWeightsAndPurity §4.8 | this package's addition; main's Layer DWP.4 ends at §4.7 | yes | smooth projective of pure dimension `d`; every complex conjugate |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | yes, at the head of its pull request | yes | packages and their uniqueness; volume data, restriction data, formula; clauses (1)–(9); the headline given `(P_L)`, (R), §10.7 (a), (b) |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | bases, completions; 1.2 (e) the comparison with restriction data |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | clause (d), the statement file's dual |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4 and 3.5 | yes | yes | 2.2 (g) the local setup, proved; 3.5 (model), (extend), (bound), proved; 2.8 given the class of the dual (C03) |
| 5.12 | NeronModelsAndHeights §2.2 | yes | yes | (d) comparisons |
| 5.12 | AbelianDualityAndLifting §1.1 (a1), (a2), (b), (g) | yes | yes | groups, coverage, pairings, tangent modules |
| 5.12 | SchemeAndStackFoundations Layer 2, Godement cochains on the small étale site | at the head of pull request 7685, as §2.28; not on main | yes | δ-functor isomorphism, identity in degree `0`, any point system |
| 5.12 | SchemeAndStackFoundations §2.27 | this package's addition | yes | pullback on both sites; Zariski connecting maps |
| addition §2.27 | SchemeAndStackFoundations §§2.1 and 2.5 | yes, on main | yes | pullback on sites; Godement resolution, flasque terms |
| addition §2.27 | the section of Layer 2 on Godement cochains on the small étale site | as above | yes | also *etaleGodement_functorial* |
| 1.1 | JacobianChallenge §E.2 | yes, on main | yes | every proper geometrically integral group scheme over a field is projective, on Tau Ceti's `AbelianVariety`; used for the projectivity in `Covers` |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes, on main | yes | `#A(𝔽_{q^m}) = ∏(1 − a_i^m)` and its bound, for an abelian variety over `𝔽_q`; the point counts behind the hypothesis of the Euler product |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes, on main | yes | its uniform algebraic point counts: `#W(𝔽_q) ≤ C·q^e` for arbitrary affine varieties of dimension at most `e` in a presentation class, reducible and empty ones included |
| 2.3 | WeilConjectures §0.2 | yes, on main | yes | closed points of a finite-type scheme as Frobenius orbits; an orbit of length `m` gives `m` points over `k_r` exactly when `m` divides `r` |
| 3.7 | EtaleCohomologyFoundations §§F.3, F.4.5 | yes, on main | yes | F.3 finiteness for proper morphisms with finite coefficients of invertible order; F.4.5 finite-dimensional rational `Hⁱ` |
| 3.7 | SchemeAndStackFoundations §§2.1, 2.11 | yes, on main | yes | 2.1 pullback of cohomology on sites; 2.11 Hilbert 90 and the Kummer sequence `0 → Γ(X, O)^×/n → H¹(X, μ_n) → Pic(X)[n] → 0`, used with `ℓ` invertible |
| 3.8 | DeligneWeightsAndPurity §§4.3, 4.8 | 4.3 on main; 4.8 this package's addition | yes | 4.3 weights of geometric Frobenius, smooth projective; 4.8 the alternating trace `#X₀(k)/q^d` and absolute values `q^(−i/2)` in the arithmetic normalisation, pure dimension `d` |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5, F.10.2 | yes, on main | yes | F.3.0 vanishing above `2 dim X` over a separably closed field, torsion orders invertible; F.4.2 `RΓ` of the limit as `Rlim`; F.10.2 the Frobenius comparison (pullback by `q`-Frobenius inverse to the arithmetic action); F.3, F.4.5 as for 3.7 |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a, R17.6.3b | yes, on main | yes | a: trace classes and integrated local terms of a correspondence over a separably closed field, with `ℚ_ℓ` coefficients; b: at an isolated fixed point of a contracting correspondence the local term is the alternating stalk trace, nonreduced fixed schemes included |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1, 9.4 | yes, on main | yes | 8.1 defines (R₀)_k; 9.4 (c), given (R₀)_k: a dense open immersion of an integral smooth H-quasi-projective `X` into an integral smooth projective `Y` |
| 4.10 | SchemeAndStackFoundations §§2.5, 2.6 | yes, on main | yes | 2.5 vanishing above the Krull dimension on a Noetherian space; 2.6 `H^q(X, F)` finite over the base for `F` coherent, `X` proper over a Noetherian ring |
| DeligneWeightsAndPurity 4.8 | EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2, F.10.2b | yes, on main | yes | F.2.2 invariance under extension of separably closed fields; F.5, F.6 duality, the purity isomorphism and its compatibility with base change; F.10.2, F.10.2b the Frobenius comparison at finite and adic level |
| DeligneWeightsAndPurity 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, on main | yes | the rational trace formula for every power of Frobenius on `Hⁱ_c`, separated finite type over a finite field; for the constant sheaf on a proper `X₀` the right side is `#X₀(k_r)` |

For the sections no repair touched I opened again, at main or at the heads: NeronModelsAndHeightsPartII §§1.6, 2.2 (c), 3.4 (b) (each "Prove", so 2.3 (d), 3.6 (c), 3.7 (b) and 4.10 (j) rest on theorems); NeronModelsAndHeights §2.2 (b), clause (1); AbelianDualityAndLifting §2.4; DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 (a), (b); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2 (c); ResolutionInPositiveCharacteristic §§8.1 and 9.4 (c); DeligneWeightsAndPurity §4.3; SieveMethodsAndPrimePatterns §5.4 (its uniform algebraic point counts, with the bound for arbitrary varieties); FunctionFieldLeadingTerms §§1.5 (b), 1.26 and 1.27 in its accepted board package, read on its board branch, with the headings of its §§1.1–1.3 and the definition of a lead in its Lean file. The headings DeligneWeightsAndPurity §§1.4 and 1.5, EtaleCohomologyFoundations §§F.2.2, F.3.0, F.3, F.4.2, F.4.5, F.5, F.6, F.10.2, F.10.2b, GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a, R17.6.3b, WeilConjectures §0.2, JacobianChallenge §E.2, HeightsRationalPointsAndObstructions §0.31, InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and SchemeAndStackFoundations §§2.1, 2.5, 2.6, 2.11 exist on main; the rows above for 1.1, 2.3, 3.7, 3.8, 3.9, 4.10 and DeligneWeightsAndPurity 4.8 give what I read in each of those cited there, and for DeligneWeightsAndPurity §1.4, HeightsRationalPointsAndObstructions §0.31 and the remaining headings I rely on the earlier round's table.

Both additions: general statements in their suppliers' subjects, placed at the end of their layers under the next free ids on main (§4.8 after §4.7, §2.27 after §2.26), in the form of the last unit, with a `*Needs:*` line, no source line, no record line and a visible derivation.

The dependency check returned:

```text
depcheck: 163 roadmaps, 1098 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); NeronModelsAndHeights (#9780 at 2acd001); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. FunctionFieldLeadingTermsPartII, FunctionFieldLeadingTermsPartIII, AbelianDualityOnToriPartII and TransferToTheTorus are named only as provenance in 5.14 and as consumers, never on a `*Needs:*` line.

### Downstream use

Downstream use: the continuation and its leading term (Summary; 2.5), 6 clauses: fraction with constant terms `1` → `hnum`, `hden`; degrees positive and divisible by `e` → `hdeg`; Euler product near `0` → `Germ`; product on a half-plane equal to the quotient → `Continuation` with Mathlib `HasProd`; contraction → Mathlib `Polynomial.contract`; coefficient `a·(log p)^r` for every continuation → `IsLead`, `Leading`, `leading_of_germ`.

Downstream use: the one-primary class and the internal statement (the filed end goal; 1.2, 4.10, 4.11, 5.15), 9 clauses: base, places, windows → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; `Ш` and its primary parts → its §1.2 and Mathlib `AddCommGroup.primaryComponent`; Néron model, `c_v`, `χ(Lie N)` → NeronModelsAndHeights §§2.2, 3.4; local polynomials → NeronModelsAndHeightsPartII §2.2; heights, regulators, finite generation → its §§3.3, 3.4; dual → AbelianDualityAndLifting §§1.1 (b), 2.4; continuation → 1.1 (b), 2.5; leading value → 4.16, 4.10 (e), (f); the one finite primary part → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 (a named input) or the hypothesis of 1.2. Not statable at the pins, as the docstring says (C02 for its wording).

Downstream use: the comparison with the statement file (5.12, 5.13), 5 clauses: packages → DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2; restriction data and `Ш(A/K; R)` → its §10.4 with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (e) and the two SchemeAndStackFoundations units; heights `log p·h₀` → NeronModelsAndHeightsPartII §§3.4, 3.5; local polynomials and `Setup(v)` → its §2.2 (b), (g); volume data → NeronModelsAndHeights §§2.2 (d), 3.4 and AbelianDualityAndLifting §1.1 (g).

### Filed text

Filed text: 14 sections compared; departures: none.

The specification is board issue 45413, §§1–14, with its two additions in §§8 and 12.

| filed section | in the package | comparison |
| --- | --- | --- |
| §1 (a)–(l) | 1.1 | same; (a), (b) cited: DivisorClassesOnSurfacesOverFiniteFields §10.4 |
| §2 | 1.2 | same statement and status (a class) |
| §3 (a)–(c) | 2.3 (a)–(c) | reworded; the route by independence of characters where the filed route names going up |
| §4 (a)–(e) | 2.4 | same |
| §5 (a)–(c) | 2.5 (a)–(c) | same; (b) with the explicit contractions, as filed |
| §6 (a), (b) | 3.6 (a), (b) | same constants |
| §7 | 3.7 (a) | same |
| §8 (a), (b), Addition 1 | 3.8 (a), (b); DeligneWeightsAndPurity §4.8 | same; the addition is written as a unit (its duality argument corrected in an earlier round) |
| §9 (a), (b) | 3.9 (a), (b) | same; the instance's status kept |
| §10 | 4.10 (a)–(i) | same six classes; `KT(f)`, the leading value and the transfer class, filed as TransferToTheTorus §1 (a), (d)–(f), are stated in 4.16 and 4.17, and families and `IsL`, filed as its §1 (b), (c), are cited at FunctionFieldLeadingTerms §§1.26 and 1.27, where the board placed them (TransferToTheTorus is later than this roadmap) |
| §11 | 4.11 | same |
| §12 (a)–(j), Addition 2 | 5.12; SchemeAndStackFoundations §2.27 | same givens and the same split into complete steps and outlines; (a), (e), (g) partly cited; the étale half of Addition 2's first clause cited to the section on Godement cochains (corrected: F02 of the previous round) |
| §13 | 5.13 | cited: DivisorClassesOnSurfacesOverFiniteFields §10.8; status kept |
| §14 | 5.14 | same list of terms |

## Beyond the filed text

The general forms 2.3 (d), 2.5 (d), 3.6 (c), 3.7 (b), 3.8 (c), (d), 3.9 (c), 4.10 (j) and section 5.15 stand beside the filed statements; each rests on sections whose statements I opened as theorems (above), and 5.15 on DivisorClassesOnSurfacesOverFiniteFields §10.7 (c). Sections 4.16 and 4.17, the Checks, the four Lean theorems and the negative control of the Conventions are added. None contradicts the filed sentence that the filed route asserts no class: the filed statements keep their conditional forms and statuses.

## Not verifiable

- KT03, the main theorem of Chapter I (p. 541): paywalled and settled as uncertified; not read. OAI26TCD cites it at the same page for the same statement.
- OAI26lib was read as text; nothing of it was built, and its closed terms were not checked beyond their signatures and arguments.
- The wording of the README could not be set beside KT03.
- Natural-language searches of the libraries returned server errors; the duplication audit used searches by object in the pinned sources and in the roadmaps.

Automatic checks set aside as false positives: the reports that DeligneWeightsAndPurity §4.8, FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII and PartIII, AbelianDualityAndLiftingPartII and the CrystalsAndSyntomicWindows parts are found nowhere (the first is this package's addition, the others are packages on the board, in the merge order or named as provenance only); the three reports that an open revision defines SchemeAndStackFoundations §2.27 (other units under the same number: C05).

Source independence: 21 passages compared with 3 sources (the 15 sampled targets against the declarations of OAI26lib, the docstrings of `Leading` and `Continuation`, OAI26TCD at p. 2, §13.2 and §13.5, MilneADT III Corollary 9.7), no sentence shared; largest share OAI26lib, 24 of 33 lines that name a source; contents compared with OAI26lib's folders (a formal library has no table of contents): independent, the layers grouped by the conclusions they supply and their order forced by the `*Needs:*` lines (2.3 needs 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs 2.3–2.5, 4.16, 4.17; 5.12 needs 4.10). KT03 could not be read.

Research link: The layers are the analytic and comparison steps of the function-field Birch–Swinnerton-Dyer formula: OpenAI (2026), Theorem 1.2 and §13, with its formal library, states the goal; Kato–Trihan (2003) is the one-primary theorem that 1.2 and 5.15 state; Milne (2006), III Corollary 9.7, the Jacobian case. Rests on the README and on OAI26TCD and MilneADT as read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI Lean collection carrying these targets. The field is arithmetic geometry. Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592, is independently listed in OAI26TCD's bibliography. Native schemes, abelian varieties and sheaf cohomology give the library connection. No separate author-owned mathematical theory was identified.

## Source issues

- none

## For the human reviewers

- `packages/FunctionFieldLeadingTermsPartIV/Suggested.lean`, lines 92–99: `Leading` has the name, binders and body of OAI26lib's `Leading` (`BirchSwinnertonDyer.lean`), and `Continuation` its shape with parameters added. The manifest records Apache-2.0; notice obligations are a human decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "98edd33838b4430722f4210b8288fe42836aa7a7", "job": "REV-PKG-FunctionFieldLeadingTermsPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
