<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42342#issuecomment-8071134763 -->
Review (claude) of 7f35e77

Verdict: needs_changes

**Source independence:** 18 passages compared with 1 source (the docstrings and statements at the fifteen sampled declarations and three more, at `Averaging`, `isEmpty` and `exists_averaging`), none shared beyond the forced wording of a hypothesis (at most five consecutive words, "restricts to a potent arc"); largest share OAI26lib, the only source cited (70 lines of the README name it); contents compared with OAI26lib's module list: independent (the library has no linear contents; the layers group several files each and their order is the dependencies').

**Research link:** the three proofs are the inputs through which OpenAI (2026, OAI26lib, `AffineResolution.lean` and `Supported.lean`) derives its graded affine resolution and log resolution statements in characteristic `p`; the README and the filed motivation connect these to the Tate conjecture for divisors and the function-field Birch–Swinnerton-Dyer formula of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and the source's declarations.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of github.com/openai/math, read at commit 25d68c0 and unrefereed. Field: valuation theory and algebraic geometry, mathematics. Contact with the pins: p-bases, spherical completeness and unitriangular groups in Tau Ceti.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The six sections of ResolutionInPositiveCharacteristicPartVI that the routes of Layers 3–5 cite do not exist under those ids in that roadmap's design

   An implementer of 3.3, 4.4, 5.1 or 5.2 who opens the cited section of Part VI finds either nothing or a statement on another subject, so the five frame statements on which the three headline proofs rest cannot be located. The design cites Part VI 1.5, 1.7(ii)–(iii), 2.2, 2.5, 3.3 and 3.4 (in 3.3 at lines 777, 786 and 793; in 4.4 at lines 966–975 and 984–985; in 5.1 at lines 1048–1051 and 1063–1064; in 5.2 at lines 1103–1114; in the Dependencies paragraphs of Layers 3, 4 and 5; under *Scope and ownership* at lines 1785–1786; in the contract `From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartVI`, lines 1872–1881; and in the `suppliers` entry of `design/plan.json`). Part VI's design, read at the head of its board pull request (277ba44), has ten layers whose sections are 1.1–1.2, 2.1–2.3, 3.1–3.3, 4.1–4.3, 5.1–5.4, 6.1–6.2, 7.1–7.5, 8.1–8.4, 9.1–9.3 and 10.1–10.4. So 1.5, 1.7, 2.5 and 3.4 do not exist; 2.2 is "Idempotents of tensor products in characteristic p" and 3.3 is "Separable tests". The design's own report says that these ids were taken from Part VI's triage before its design was written and "must be checked against its design when written".

   The statements are all there, under other ids, and I checked each against its use here:

   | cited here | statement | where it is in Part VI's design |
   |---|---|---|
   | 1.5 | a frame gap excludes strictly decreasing chains of subfields | 4.3 |
   | 1.7(ii), (iii) | algebraic frames with integral ratio; the algebraically closed form | 5.4(a), 5.4(b) |
   | 2.2 | the jet count `J(p, n, k, m)` and the degree bound `Λ(p, U, k, d)` | 7.1 (the definitions), used in 7.3–7.4 |
   | 2.5 | the factorisation of a transported frame | 8.4 |
   | 3.3 | the data of Cartier data have wound reduction | 10.3 |
   | 3.4 | the frame ratio criterion, with the bound `deg c_B ≤ Λ(p, U, κ_D, d)` | 10.4, clause (c) for the bound |

   The smallest change is to replace the six ids throughout (README and plan) by those of the right-hand column. The identification in 3.3, `B(Π) = Λ(p, U, κ_D, N)`, survives the change: with Part VI's 7.1, `Λ(p, U, κ_D, N) = p^J(p, s, κ_D, N(N+1))` and `J(p, s, κ_D, q) = q·s²·(p^q)^r`, which is the `J = q·s²·p^(q·r)` of line 772.

2. **F02** (P2) The section "p-bases of rings" is cited as DerivedDeRhamCohomology §0.27, which is another section, by another roadmap, with no clause (d) or (f)

   A reader who follows "DerivedDeRhamCohomology §0.27(f)" (lines 241, 407, 410, 958, 1372), "§0.27(d)" (lines 1038, 1506, 1568) or "§0.27(a)" (lines 1381, 1422) lands on a section that does not make the statement used. §0.27 is "p-bases of local rings and regularity over a perfect field", the section that ResolutionInPositiveCharacteristicPartV adds; it is in that roadmap's open pull request (roadmap pull request 7897) and has clauses (a)–(c) only: formal smoothness over perfect rings, regular systems of parameters, and the derivation count. The section the design means, with (a) algebraic independence of p-independent families over perfect subfields, (d) lifting along a p-basis into power series and (f) p-ranks under finite and separable extensions, is the one ResolutionInPositiveCharacteristicPartII plans at the end of Layer 0, and Part II's design (head 463b1c9 of its board pull request) gives it the id §0.28 and says that it "goes on from" §0.27. The design's report read Part II at an earlier head.

   The smallest change: write §0.28 for §0.27 wherever Part II's section is meant (the lines above, the Conventions at line 128, the scope at line 1792 and the contract at line 1955), and correct the two sentences that say Parts II and III add "§§0.27 and 0.28" (lines 122–123 and 1959–1962, and the `section` of the plan's first `gaps` entry): §0.27 is Part V's and §0.28 Part II's, so this roadmap's own section expects the next id after those that land before it. The needs lines, which cite the section by its layer and title, need no change.

3. **F03** (P2) On the needs lines the sibling parts are cited without a section sign, so the tools read no supplier edge to Parts II, III, IV and VI, and the order they compute places this roadmap before its suppliers

   The Conventions (lines 131–133) prescribe the form "the roadmap's name followed by the section's id", and the citations of the four parts on *Needs:* lines and in Dependencies paragraphs follow it (210 lines of the README carry a citation in this form), for instance line 182: "ResolutionInPositiveCharacteristicPartIV 3.1; ResolutionInPositiveCharacteristicPartIV 3.5". This roadmap has sections 3.1, 1.2, 2.2, 6.1, 6.3, 7.1 and others with the same numbers, which is exactly the case in which the content repository's tools drop an id that carries no sign. The effect is visible in the dependency check below: it finds no problem and places the roadmap "after MetricUltraproductsOfNormedRings", with no edge to the four parts on which almost every route rests; the design's own report says "the depcheck records no edge to them now". An order built from these lines can therefore put Part VII before Part IV or Part VI. The other designs of the family write the same citations with the sign (Part VI's 10.4: "ResolutionInPositiveCharacteristicPartIV §§3.2, 3.4, 7.1 and 8.3").

   The smallest change is to write each of these citations with its sign (`ResolutionInPositiveCharacteristicPartIV §3.5`, `ResolutionInPositiveCharacteristicPartIII §§1.1 and 1.2`) and to drop the Conventions paragraph that prescribes the bare form. The design's report states why the bare form was chosen, and I confirmed it on a copy of the README in which the first citation of line 182 carries its sign: the section check then reports the citations of Part IV as unresolved ("no roadmap has that name", 49 lines), because Parts II, III, IV and VI are designs on the board that are not yet on main, in an open roadmap pull request, or in the merge order. That is a true statement about the state of the family and not a defect that a notation should hide: this design can be accepted only after those four designs are, and placed after them. I record that for the maintainers below.

4. **F04** (P2) The definition of an averaging drops the filed convention for a label that is not integral

   In 3.2 (line 725) the label is "ℓ(σ) the residue of σ(a) − a". The filed text (§5, board issue 40831) has "ℓ(σ) the residue of σ(a) − a (0 if it is not integral)". The definition is stated for an arbitrary group `H` of automorphisms of `M` and an arbitrary `a ∈ D`, and for these `σ(a) − a` need not be integral (a close automorphism moves `a` by at most `c·|a|`, which exceeds `1` when `|a|` is large), so as written the label has no meaning there; the source's structure takes a total residue map (OAI26lib, AR/Averaging.lean, the field `residueLabel_eq` of `Averaging`). No theorem of the section changes, since in the statement of 3.2 every `σ(a) − a` has norm `0` or `1`; but the definition is in source form and a formaliser needs the clause. The change: restore "(`0` if `σ(a) − a` is not integral)".

**Summary.** The design needs changes: four findings, all about citations and one dropped clause, none about the truth of a stated theorem. Every citation of ResolutionInPositiveCharacteristicPartVI points at a section that does not exist, or states something else, in that roadmap's design as it now stands (R01); the section of p-bases of rings is cited under an id that belongs to another section (R02); the sibling parts are cited on the needs lines in a form the tools read as no supplier at all (R03); and the definition of an averaging lost a clause of the filed text (R04). The mathematics I recomputed (the routes written out, the Checks, the two planned supplier sections, the fifteen sampled source locators) is sound. There are four small corrections and three format notes, none blocking.

## C01 — The planned section on Krasner's lemma is stated for every normed field where the filed text has a nontrivially normed field

The filed text (§14, Needs, board issue 40831) and the source (`mem_of_separable_of_close`, which asks `NontriviallyNormedField`) state the closed-subfield form for a nontrivially normed `F`; the contract at lines 1929–1931 says "a normed field". The wider statement is true: for the trivial norm the route's `ε = min(1, 1/(2K)) ≤ 1` forces `y = x`. Since a supplier section should be stated in generality this is the better form, but the design's table of the filed text lists the section as "reworded"; it should say that the hypothesis was widened and why that is harmless.

## C02 — LocalFieldsRamificationPartII §5.7 is also the id another open pull request gives to a different section

The design cites clause (b) of "LocalFieldsRamificationPartII §5.7, the section ResolutionInPositiveCharacteristicPartII adds (graded rings of valuations)" (lines 129, 1301, 1793, 1913). That is Part II's planned id at its head; but the open revision of LocalFieldsRamificationPartII in roadmap pull request 8690 already has a unit "5.7 Overrings and convex subgroups". Two additions claim one id, so the second to merge renumbers its addition and its citations. The needs line of 6.2 cites the section by layer and title and is safe; in the route of 6.2(a) and in the contract, cite it the same way, or say that the id follows Part II's.

## C03 — The Check of 5.3 calls the case `d = 0` "the base of the induction of 5.4", which is 4.4(iii)

In 5.4, step 3, the base (`m = 0`) is 4.4(iii), and 5.3 with `d = 0` is the first inductive step (from one coordinate to none). The Check's computation is right; its last sentence (line 1164–1165) should say "the first step of the induction".

## C04 — The planned Krasner section does not say how it stands to the Krasner lemma Mathlib has

Mathlib has the class `IsKrasner` and the classical lemma over a complete field with a normal extension (`Mathlib/Analysis/Normed/Field/Krasner.lean`). The planned section is a different statement (one `ε` for all closed subfields, no completeness, any absolute value), so nothing is duplicated; a sentence of comparison in the contract would let a reader see that at once.

## N01 — "Status (as filed)", "the filing" and "the update of December 19, 2026" are words about how the text came to be

The status labels themselves (T1, T2, source form) are explained in the Conventions; the parentheses "(as filed)" on every status line, "the status its filing gave" (line 112) and the dated update in the References read as process narrative to a reader a year from now. "Status:" and the commit suffice.

## N02 — The Check of 6.2 cites RestrictedPowerSeries §0.1, which the scope and the contracts do not list

One line under *Scope and ownership* (or dropping the pointer) would keep the list of roadmaps named complete.

## N03 — The second Check of 3.2 uses that the residue field has characteristic `p`, while the definition above it asks only that `Z` be ultrametric

Add "for `Z` of characteristic `p`" to the Check, or to the definition, as the source does (its structure carries `p`).

## Questions for the author

- Part III's design (head b0d2339) also plans a section at the end of LocalFieldsRamificationPartII Layer 5 on the graded ring of a valuation and Gauss valuations, and cites "DerivedDeRhamCohomology §0.28" for the Jacobian criterion. Is that Part II's section in both cases? If so, 6.2(a) and the routes here cite the right owner; I could not tell from the two designs which of them writes the unit.
- In 5.2, step 5, the chain statement of Part VI (its 4.3) asks for a family `b` of a subfield `H` contained in every `C_i` that p-spans `H` and is a p-basis of each `C_i` of distortion tending to `1`, and for `D` finite and separable over every `C_i`. The route supplies the orthonormal p-basis of `⋂_i C_i` by 2.7(d); which field plays `H`, and is completeness of the `C_i` (from spherical completeness) the only other input? The outline does not say, and I did not reconstruct it.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) | `𝔽_p((t))`, `x = (t)`, `Y = (t + t²)`, `u = 1/2`; `Y = (0)`, `u = 1`; surjectivity | `a²u = 1/2`; `g(tⁿv) − tⁿv = tⁿ((1+t)ⁿv(t+t²) − v(t))`, bracket has constant term `0`, so norm `≤ (1/2)·|y|`; `z ↦ y − (e(z) − z)` has Lipschitz constant `a·u < 1`, fixed point gives `e(z) = y`; `a²u = 1` with `t ↦ 0` impossible | holds | none |
| 1.1(b) | same `g`, `y = t`; `A = 0` | `g(t) − t = t²`, norm `1/4 ≠ 0`, `t` has no p-th root; `|g(y) − f(y)| ≤ d^(p^m)·|y| → 0` | holds; hypothesis needed | none |
| 1.2 definition, (g) | `𝔽_(p²)((t))/𝔽_p((t))`; `u^p − u = t⁻¹`; trivially normed `D` | `|ω^p − ω| = 1`; `|u| = 2^(1/p) > 1`, `γ(u) − u = 1` but residue field `𝔽_p`, every integral `x` moved by `< 1`; trivial norm: inertia `{1}`, every finite Galois `M` a level, and `K^u = K^s` | definition excludes the ramified case only through integrality; (g) holds in all three | none |
| 1.2(e), (f) | trace on `𝔽_(p²)`; a p-sum over `M` | `Tr(x) = 1 + δ`, `t = x/(1+δ)` integral; `Σ_e c_e^p x^e = Σ_j w_j^p s_j`, norm `max_j |s_j|`, each term `≤ a·max_j |s_j|` | holds | none |
| 1.3 (i)–(iii) | inclusion; `t ↦ 2t` (`p ≠ 2`); Frobenius of `𝔽_(p²)((t))` | `|2t − t| = |t|`, isometric and not close; `a·dist = max(c, c′) < 1` in Part IV 3.5(b); in (ii) `a²u = c < 1` | holds | none |
| 1.4(iv), (v) | `𝔽_p(s)((t))`, `σ(s) = s(1+t)`, `Y = {t}`; `S = ∅` | `σ^m(s) = s(1+t)^m ≠ s`, p-rank `2`, `Y` holds one element; mod `c²` the map `σ ↦ σ − 1` is additive and `σ^p − 1 = (σ − 1)^p`, so each quotient is finite elementary abelian; conjugation: `γσγ⁻¹(g)/g = γ(σ(g)/g)` | finite when marks contain a p-basis, infinite otherwise | none |
| 2.1 (a)–(c) | `Ω ⊇ F ⊇ F ⊇ ⋯`; `F ⊆ Ω` | `κ_Ω` p-rank `n`, `κ_F` `< n`, `[Ω : F] = ∞`; `D̂ = Ĉ·D` closed as finite over complete `Ĉ` | holds; finiteness needed | none |
| 2.2 | `H = {1}`; `H = Gal(M/D)`; `hγ` restricted to `D` | `C = D` in both; `(hγ)|_D = h|_D` | holds | none |
| 2.3 | `𝔽_(p²)((t))/𝔽_p((t))`; the estimate | Frobenius: a `C`-embedding with `|γω − ω| = 1`; `y − s = Σ_j e_j(t)(y − e_j(y))`, `|y − s| ≤ |t|·c^(p^m)·|y|`; `|τ(x) − x| ≤ max(d, ε_m)^(p^(−m))·|x|` | holds | none |
| 2.5, 2.6 | `r = 0`; empty frame `m = 0`; rigid `D` | `M = D`, `H = {1}`, `C = D`; `U_0` trivial, ratio norm `1`; chain hypothesis fails at `C = D` | consistent | none |
| 2.7(a) | squares in `ℚ_3`; uniqueness of diagonals | `2` is not a square mod `3`; two diagonals of one sequence differ by a diagonal of `0`, of norm `0` for `Φ`-most indices | holds; "is a subfield" needed | none |
| 3.1 (i), (ii) | `y = (1, 1+t)`, `g = 1`, `σ : t ↦ t + t²`, `v = (−t⁻³(1+t), t⁻³)` | `v·y = 0`; `σ(v)·y = −t²/(t+t²)³`, norm `(1/4)/(1/8) = 2 > 1`; `|1·1 − 1·(1+t)| = 1/2 < 1`, so `y` is not orthonormal | orthonormality needed | none |
| 3.2 | `H = {1}`; labels; `|a| > 1` | `S = A = C`, `P = T`, `Q` the constant residue of `z_1`, degree `0 < 1`; `|σ(a) − a| ≤ c·|a|` may exceed `1` | definition incomplete at non-integral labels | R04 |
| 3.3 | `s = 1`, `N = 1`, `r = 0`; Part VI's `Λ` | `q = 2`, `J = 2`, `B = p²`; `Λ(p, U, κ_D, N) = p^(q·s²·(p^q)^r)` | formula agrees with Part VI 7.1; the cited id does not | R01 |
| 4.1 and the planned DerivedDeRhamCohomology section | `𝔽_p(s, t)`, `y = (t)`; `y = ∅`; `𝔽_p(t)`, `y = ∅` | `K_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)` (a larger subfield has transcendence degree and p-rank `2`); `(s^(p^j))` alone has length `1 < 2`; `⋂ 𝔽_p(t^(p^j)) = 𝔽_p`; `K_(j+1) = K^(p^(j+1))(y)` by induction; `L = L^p(y) ⊆ K_j ⇒ L ⊆ K_(j+1)` | holds | none |
| 4.2 | Hahn field `𝔽_p(s)((t^ℝ))`, `y = ∅` | `A_j = 𝔽_p(s^(p^j))((t^ℝ))`; `s^(p^j)` is not a residue of `A_(j+1)`; `e = 0` gives `|z| ≥ 1` | holds | none |
| 4.3(i) | Taylor shift on trivially normed `𝔽_p(s)` | `F_(n+1)(s) = 1`; `τ(s^p) = s^p + T^p`: `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p`; product rule: every term of `(τ(x)τ(y))_i`, `0 < i < p^n`, has an index in `(0, p^n)` | holds | none |
| 4.4(i) | `C = D`, `D′ = D`, `T = D̂` | `P = L^p(κ_T)` contains `κ_(D′)` then `κ_D̂`, so `P = L`; p-rank of `κ_T` `≥ n` | holds | none |
| 4.4(ii) against Part VI 5.4(a) | roles `C ↦ D`, `D ↦ M`, `y ↦ x`, `b ↦ b` | spherically complete, all radii (`k ⊆ C`), infinite residue field, `f(b_k)` members of `x`: all supplied by the hypotheses of 4.4(ii) | fits; the cited id does not | R01 |
| 5.1(i) | Hahn field, `x = (s)`, `y = (1)` | contractive exactly for `r ≤ 1`; at `|c| = 1`, `τ(1/s) = Σ(−1)^m s^(−1−m)T^m`, coefficients of norm `1`; `dist(τ, C) = 1` | neither alternative holds, as (i) allows | none |
| 5.3 | `d = 0`; step 5 | `z = X_0^(p^m)/c′ − a ∈ B̂`; `X_0^(p^m) = c′(z + a) ∈ B(z)`; `X_0^(p^m) ∉ A_(m+1)` because `z ∉ A_(m+1)` | hypotheses of 4.4(ii) met | C03 |
| 5.4 (headline) | `n = 0`; `κ_Ω` finite; step 2 | (defect) fails for the empty family; a finite `κ_Ω` has p-rank `0 ≠ n`; `a·c < 1` in Part IV 3.5(b) | holds; equals DE_p of Part IV 9.1 word for word | none |
| 6.1 (headline) | `n = 0`; Hahn field | hypothesis fails in both (`s̄` p-independent); the six clauses of a defect field (Part IV 7.1) are each supplied | holds; equals PA_p of Part IV 9.2 | none |
| 6.2 | `|K^×| = 2^ℤ`; `r − r′ ∈ ℤ ∖ 0`; `r = r′`, `m ≠ m′` | `e^(1/2) = 1.6487`, distances `0.3513` to `2` and `0.6487` to `1`; exponent difference `k_n/(n+1+δ_n)` equals `ρ` only if `ε_n = ρ·δ_n`, and `ε_n = 0`, `δ_n > 0`; `(m − m′)/(n+1+δ_n) ≠ 0` | dense image needed; the perturbation `δ_n` is what separates norms | none |
| 6.3 (ii)–(v) | `p = 2`; density in (iii); residues in (iv) | `τ(1, 0) = τ(1/2, 0)²`; `F^p(y) ⊇ C(y)` is dense and finite over complete `F^p`, hence all of `F`; `trdeg_k κ_F ≤ trdeg gr(K) + 1 < n + 1` | holds | none |
| 6.4 (headline) | `𝔽_p(t)`; trivially normed `k(t)`; `𝔽_p(t, s)` | graded transcendence degree `1`, not `< 1`, in the first two; in the third `s − P(t)` is a p-sum of norm `→ 0` with a term of norm `|s|`: infinite distortion; step 1: `w = term/sum`, `1 < |w| ≤ r` | hypotheses exclude all three; statement not contradicted | none |
| 7.1 | constant map, `c = 0`, `d = 0` | tests hold with equality at `j = 0` and value `−∞` at `j > 0`; no violation | definition as the source's | none |
| 7.3 (headline) | `|x| = 2`, `p = 3`, `N = 1`; rescaling | volume bound `2R`; `C = 2²·2·1 = 8 = |x|(p−1)·2`; `v(τ_j f) + j·a = v(σ_j f) + j·c` | holds; equals `(AC)_k` of Part III 4.2 | none |
| 8.1 | the chain | Part III 4.3(iii), 4.4, 5.4; Part II 6.2, 8.3, 9.1, 9.2; Part V 7.4; ResolutionInPositiveCharacteristic §§2.3, 4.2, 7.2: each heading exists with that subject | record only | none |
| planned DefectOfValuedFields section | `ℚ ⊆ ℚ_7`, `x = √2`; trivial norm; Newton map | `3² ≡ 2 (mod 7)`; `ε ≤ 1` forces `y = x`; `N(x + h) − x = h(1 − b(x)P′(x)) + O(h²) = O(h²)` | holds for every normed field | C01 |

## Sources: the sample

Every sampled target was read against the source file at the declaration named (OAI26lib, commit 25d68c0; lines are those of the worker's extractions of the files, which carry a three-line header):

- 1.1: FR/Perturbation.lean, `IsPBasis.perturb_unique` (line 161: hypotheses `a·d < 1`, `‖f y‖ ≤ ‖y‖`, agreement on `x`), `eq_of_iterated_roots` (line 171: `d < 1`, ultrametricity of `A` omitted), `IsPBasis.exists_isometricEquiv_of_close` (line 444: `E` complete, `a²u < 1`, conclusion isometric with `‖e y − y‖ ≤ a·u·‖y‖`). As stated.
- 1.3, 1.4: AR/MarkedEmbedding.lean, `IsClose` (line 45), `MarkedEmbedding` (line 50), `automorphisms.finite_closure` (line 319), `automorphisms.exists_finite_galoisStable` (line 383: `M` finite over `D` and complete, `Y ⊆ D`, isometric Galois action). As stated.
- 2.1: AR/DefectField.lean, `CoordinateBasis.iInf` (line 295, antitone sequence), `FullResidueRank.of_finite_extension` (line 391), `AdmissibleBasis.of_finite_extension` (line 395). As stated.
- 2.2, 2.3: AR/FixedField.lean, `IsGaloisStable.exists_fixed_field` (line 90: `Z` algebraically closed, `M/D` finite Galois, `H` finite), `ReflectsCloseness.of_embeddings` (line 132: both hypotheses as in 2.3). As stated.
- 3.1: AR/TraceBounds.lean, `PreservesUnitBall` (line 116), `lift` (line 236, exponent bound through `finrank C D`), `of_frame` (line 303), `frame_of_conjugates` (line 376). As stated.
- 4.2: AR/FrobeniusTower.lean, `CodimensionOneBasis` (line 36), `ResidueWitness` (line 163), `FrobeniusTower.orthonormalPBasis` (line 289). As stated.
- 5.2: AR/RigidBasis.lean, `exists_rigid_basis` (line 459: `u` in the ring of all coordinates, `‖u − a‖ ≤ 1`). As stated.
- 5.3: AR/BasisDescent.lean, `exists_admissibleBasis_tail` (line 321) and `isEmpty` (line 402). As stated.
- 6.2: GC/Basic.lean, `GaussCylinder` (line 40, six fields, as the four bullets of 6.2), `exists_of_denselyNormedField` (line 247). As stated.
- 6.3: GC/PBasis.lean, `mem_of_separable_of_close` (line 140), `exists_perfect_subfield` (line 203), `exists_dense_pBasis` (line 230); GC/Reduction.lean, `not_isPIndependent_residue` (line 165), `isPotentArc_comp` (line 235). As stated, with the difference of C01.
- 6.4: AP/RankOne.lean, `hasPotentExtension_of_graded_trdeg_lt` (line 133: `k` perfect, `k` and `K` in one universe, essentially of finite type, trivial on `k`). As stated.
- 7.1: AP/Specialization.lean, `HasMotionForFiniteTests` (line 39), `hasMotionForFiniteTests_of_hasPotentExtension` (line 228). As stated.
- 8.1: the ten declarations of the record exist in the files named.
- 3.2 (outside the sample, for R04): AR/Averaging.lean, `Averaging` (line 228) and `exists_averaging` (line 576).

The author flagged no locator as unverified.

## Verified sound

- Dependency check, run on the design:

      candidate: ResolutionInPositiveCharacteristicPartVII is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
      depcheck: 134 roadmaps, 643 edges, 0 problem(s)

  No UPWARD or CYCLE line; R03 says what this result does not see.
- Section check, run on the design:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
      sections: 0 finding(s) against 47bb48690816 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Cross-roadmap citations resolved. On main: DefectOfValuedFields §§1.1, 2.5, 4.1, 8.1 (Layer 2 ends at §2.6, Layer 4 at §4.1); DerivedDeRhamCohomology §0.23 (Layer 0 ends at §0.26); LocalFieldsRamificationPartII §§2.2, 2.3 (its Checks list `𝔽_{p^r}((t))/𝔽_p((t))` as unramified) and 5.1; AdditivePolynomialsAndWoundUnipotentGroups §2.3; PadicDifferentialEquationsAndRigidCohomology §RD.0.51; RestrictedPowerSeries §0.1. At open heads: MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5, 6.4; ResolutionInPositiveCharacteristic §§2.3, 4.2, 7.2; ResolutionInPositiveCharacteristicPartV 7.4. In designs on the board: Part IV (head 547044f) 1.2, 2.1, 2.2, 3.1–3.6, 5.1, 5.4, 5.5, 6.1–6.4, 7.1, 7.2, 8.3, 9.1, 9.2, each with the clause used (3.5(b), (c); 3.6(b) and its Checks; 6.2(c), (d); 6.3(a)–(c); 7.1(b) and its Checks; 8.3(i), (ii)); Part III (head b0d2339) 1.1, 1.2(a), (c) and its Checks, 1.4(d), 2.1, 2.3, 2.4(ii), 3.1(b), 3.2, 3.3(ii), (iii), 4.1(o), (i), (ii), 4.2, 4.3, 4.4, 5.4; Part II (head 463b1c9) 6.2, 8.3, 9.1, 9.2 and its planned DefectOfValuedFields §2.7(a), (b), (d) and LocalFieldsRamificationPartII §5.7(b). Part VI: R01. DerivedDeRhamCohomology §0.27: R02.
- Library names at the pins, each opened: Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one` (Analysis/Normed/Field/Ultra.lean), `spectralNorm_unique` (Analysis/Normed/Unbundled/SpectralNorm.lean), `trace_eq_sum_embeddings` (RingTheory/Trace/Basic.lean), `mapClusterPt_one_atTop_pow` (Topology/Algebra/Group/SubmonoidClosure.lean, with `to_additive`), `mapClusterPt_iff_ultrafilter` (Topology/Ultrafilter.lean), `Field.exists_primitive_element`, `FixedPoints.finrank_eq_card`, `IsGalois.fixedField_fixingSubgroup` (FieldTheory/Galois/Basic.lean), `IsAlgClosed.lift`, `Matrix.det_vandermonde`, `Lagrange.interpolate`, `Algebra.EssFiniteType`, `PowerSeries.IsRestricted`, `DenselyNormedField`, `UnitAddCircle`, `ContractingWith`, `ContractingWith.fixedPoint`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.isPIndependent_option_iff`, `TauCeti.exists_isPIndependent_subset_adjoin_eq` (FieldTheory/Frobenius), `TauCeti.upperUnitriangularGroup`, `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`, `TauCeti.SphericallyCompleteSpace`, `AddSubgroup.additivePolynomial`, `PowerSeries.HasGaussNorm.subring`. All exist. The README declares no Lean name of its own.
- Planned additions, reviewed as statements. *Intersections and the Frobenius chain* (DerivedDeRhamCohomology, Layer 0): the supplier is on main and has that layer; the statement is general (any field of characteristic `p`, any p-independent family); I proved (1)–(3) again (table); neither Mathlib nor Tau Ceti states the intersection or the chain (Tau Ceti's Frobenius folder has no statement on infima of subfields); it is listed under its supplier as a section the package adds. *Krasner's lemma in closed-subfield form* (DefectOfValuedFields, Layer 4): on main, layer present, statement general and true (table), not in Mathlib (C04), listed. *Diagonal-stable subfields* (2.7, this roadmap): stated in a section of its own that says it belongs with Part IV's Layer 6. The ids expected for the first: R02.
- Overlap facts. No other open pull request changes this roadmap; it drops nothing; the two ids that only an open revision defines are R02 and C02.

Overlap check: read ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings, DefectOfValuedFields and LocalUniformization (each searched for levels, marked embeddings, closed-subfield Krasner, Frobenius chains, the largest perfect subfield, diagonal-stable subfields and Gauss monomial families: none found), and the designs of Parts II, III, IV and VI; shared objects and owners: perturbation along a p-basis (Part IV 3.5; here only the automorphism and p-power-root clauses), diagonal-stable subfields (Part IV 6.3; the four facts of 2.7 stated here and said to belong there), DE_p and PA_p as propositions (Part IV), `(AC)_k` as a proposition (Part III), metric ultrapowers and specialisation of polynomial norms (MetricUltraproductsOfNormedRings); nothing owned twice.
- Completeness. Every section has a needs line, a locator (file and declaration) and its hypotheses; the Checks of the sampled sections, of the headline sections and of the two planned supplier sections were recomputed (table) and are true, and the others were read against their sections; the trivial ones (`S = ∅`, `H = {1}`, `q = 1`, no maps) stand beside one that can fail in each section except 2.4 and 2.6, which is no finding. The layer order is the dependencies': Layer 2 needs 1.2–1.4, Layer 3 needs 1.2, 1.3, Layer 5 needs Layers 1–4, 6.1 needs 5.4, 7.2 needs 6.4, 8.1 needs 5.4, 6.1, 7.3; Layers 3 and 4 are independent of each other and either order serves.
- Headline theorems (from the Summary): defect fields are empty (5.4), potent arcs (6.1), potent extensions of function fields (6.4), Abhyankar equality from the coarsening (7.3). A design has no Lean file; this lane does not elaborate.

Downstream use: `(AC)_k` (7.3, the statement the filed text names), 7 clauses: perfect `k` → Mathlib `PerfectField`; `A ⊆ K` finitely generated with fraction field `K` → Mathlib; log valuation `K → 𝕍` trivial on `k` → Part III 1.1; capped motion for `M` and its cost → Part III 4.1; contraction at a cost → Part III 3.1; the scales `α_R`, `β_R` → Part III 1.4; Abhyankar → Part III 1.2.

Downstream use: DE_p (5.4), 3 clauses: `Z` complete, algebraically closed, ultrametric, of characteristic `p` → Mathlib; defect field of p-degree `n` → Part IV 7.1 (with its 6.1–6.3); emptiness → 5.4.

Downstream use: PA_p (6.1), 5 clauses: `F` complete ultrametric of characteristic `p` → Mathlib; perfect subfield with all radii → Mathlib `PerfectRing` and the Conventions; p-basis `x` with `k(x)` dense → Tau Ceti `TauCeti.IsPBasis`; no `n` p-independent residues → Tau Ceti `TauCeti.IsPIndependent` and Part IV's residue field; potent arc of radius `1` → Part IV 6.1. Every provider in Parts III and IV is a section of a design under review on the board, not of a roadmap on main.

Source independence: 18 passages compared with 1 source (the docstrings and statements at the fifteen sampled declarations and three more, at `Averaging`, `isEmpty` and `exists_averaging`), none shared beyond the forced wording of a hypothesis (at most five consecutive words, "restricts to a potent arc"); largest share OAI26lib, the only source cited (70 lines of the README name it); contents compared with OAI26lib's module list: independent (the library has no linear contents; the layers group several files each and their order is the dependencies').

Research link: the three proofs are the inputs through which OpenAI (2026, OAI26lib, `AffineResolution.lean` and `Supported.lean`) derives its graded affine resolution and log resolution statements in characteristic `p`; the README and the filed motivation connect these to the Tate conjecture for divisors and the function-field Birch–Swinnerton-Dyer formula of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and the source's declarations.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of github.com/openai/math, read at commit 25d68c0 and unrefereed. Field: valuation theory and algebraic geometry, mathematics. Contact with the pins: p-bases, spherical completeness and unitriangular groups in Tau Ceti.

Filed text: 19 sections and the preamble compared; departures: R04 (and the widening noted in C01). Statuses are carried as filed; the citations of the filed text are carried to the ids their owners have now, except where R01 and R02 say they are not.

## Not verifiable

- Whether the declarations named in 8.1 are closed terms: the files were read as text and nothing was built, by me or by the author. The filed status stands.
- The outlines marked T2 (2.4, 2.7(b)–(d), 3.1(iii)–(iv), 3.2, 3.3, 4.3(ii), 4.4(ii)–(iii), 5.1(ii), 5.2, 5.3, 6.3(iii) in part, 7.1, 7.2) were checked for consistency of hypotheses with the sections they cite, not reproved.

## Source issues

- none

## For the human reviewers

- Order. Parts II, III, IV and VI, which this design cites throughout, are designs under review on the board (heads 463b1c9, b0d2339, 547044f, 277ba44), in neither the merge order nor an open roadmap pull request; this design can be placed only after them.
- Licence. The only source is the Lean library of github.com/openai/math (Apache-2.0 by its LICENSE file, copyright line not filled in, machine-written, unrefereed); nothing in it was built here.
- Claim. Through the record of 8.1 the family asserts log resolution in every dimension over perfect fields of characteristic `p`, which the refereed literature has up to dimension three; the design states this only as a record of the source's terms.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7f35e7714faa172e446dad1e75f13453076afbd4", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
