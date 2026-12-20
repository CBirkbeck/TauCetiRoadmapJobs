<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40452#issuecomment-7891791430 -->
Red team round 1 pass a (claude) of de0d8f6

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (OAI26TSF, OAI26CC), none reproduced; the closest are the first clause of the Route of 3.3 and the statement 3.2(d), each one displayed formula and at most nine shared words with OAI26TSF lines 30013 and 30010, which the computation forces; largest share OAI26TSF, 17 of 29 source mentions; contents compared with OAI26TSF (30 sections, 606 pages): independent — Layers 1 and 2 draw on its §1.2 only, Layer 3 on its §1.5 and §30.1, and the order of the layers is forced by the needs lines (2.2 needs 1.1–1.4; 3.1 needs 2.1 and 2.3; 3.2 needs 2.2).

**Research link:** Layer 2 is the reduction of Lemma 1.3, and Layer 3 the descent consequences (Corollaries 1.8 and 30.1), of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, which claims the Tate–Shafarevich conjecture; the descent sequence is the classical one of SelmerIwasawaCohomology §2.12a. Rests on the README and OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for OAI26TSF, an unrefereed preprint of 19 December 2026 in github.com/openai/math, which carries the reduction and the descent corollaries. Field: number theory. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: one step above Tau Ceti's abelian varieties and elliptic Ш.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (no P1, no P2). Three small corrections and three format notes, none blocking. Every statement of the README and every declaration of `Suggested.lean` was read and recomputed on the instances listed below; every supplier citation was opened in the cited roadmap on main; every manuscript locator but two was opened in the text. Two questions go to the human reviewers (the provenance of one block of `Suggested.lean`, and where five general sections should live).

Source independence: 9 passages compared with 2 sources (OAI26TSF, OAI26CC), none reproduced; the closest are the first clause of the Route of 3.3 and the statement 3.2(d), each one displayed formula and at most nine shared words with OAI26TSF lines 30013 and 30010, which the computation forces; largest share OAI26TSF, 17 of 29 source mentions; contents compared with OAI26TSF (30 sections, 606 pages): independent — Layers 1 and 2 draw on its §1.2 only, Layer 3 on its §1.5 and §30.1, and the order of the layers is forced by the needs lines (2.2 needs 1.1–1.4; 3.1 needs 2.1 and 2.3; 3.2 needs 2.2).

Research link: Layer 2 is the reduction of Lemma 1.3, and Layer 3 the descent consequences (Corollaries 1.8 and 30.1), of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, which claims the Tate–Shafarevich conjecture; the descent sequence is the classical one of SelmerIwasawaCohomology §2.12a. Rests on the README and OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for OAI26TSF, an unrefereed preprint of 19 December 2026 in github.com/openai/math, which carries the reduction and the descent corollaries. Field: number theory. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: one step above Tau Ceti's abelian varieties and elliptic Ш.

## C01 — The elliptic Check of 2.4 uses a self-duality of opposite sign to the supplier's without naming it

In the second Check of 2.4 (line 187) the Mumford map of `O((P))` is said to "correspond to −a". That is the identification of Pic⁰(E) with E by the sum of a divisor: `φ(a) = O((P − a) − (P))` has sum −a. AbelianSchemesAndArithmeticModuli, which the section cites for φ_L, uses the positive self-duality, under which the same bundle gives +a (its §A2.3: `φ_{O(d·0)}` is `[d]`; its §A2.5 Check: `O(m·0)` induces `[m]`). A reader who sets the Check beside the supplier sees a sign conflict in the convention the section imports. The conclusion is unaffected: I recomputed it in both conventions (sum convention: `−2x = −2P`; positive convention: `[−1]^*L₁ ⊗ L₁⁻¹ = O((−P) − (P)) ∼ O((−2P) − (0))` is the point 2P, and `2x = 2P`), and both give `x = P + T`, `t_x^*L₁ = O((−T))`. The smallest change: say "under the identification of Pic⁰(E) with E by the sum of a divisor (the negative of the positive self-duality of AbelianSchemesAndArithmeticModuli §A2.3)".

## C02 — The Summary calls the roadmap "the first part of a family", and its title names objects it does not treat, while no other part exists

The Summary (line 3) says the roadmap "is the first part of a family built around" the manuscript, and the title is "torsor points and pairing increments". No other part of such a family is on main, an open roadmap, or a package on the board, and the roadmap itself states (Downstream consumers, line 308; Scope, line 329) that the points of torsors, the pairing of flags and the pairing increment are outside it and owned by nobody. A reader of the Summary expects a planned continuation with an owner. Downstream consumers already says it correctly; the Summary would say the same: "the reduction and descent part of the manuscript's argument; the part on torsor points and pairing increments is outside this roadmap (Downstream consumers)". The folder name is the board's and is not at issue.

## C03 — Five sections say they belong in a layer of a roadmap that is on main, and are stated here

Sections 2.3, 2.4, 3.3, 3.4 and 3.5 each carry the sentence "This section belongs with … Layer …" (lines 163, 178, 245, 269, 286), naming SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2. All three roadmaps are on main under `TauCetiRoadmap/`, where a general statement of the supplier's subject is added as a new section at the end of its layer (after §8.8, §A3.13 and §2.28, which I confirmed are the last units of those layers). Stated here, a later roadmap that needs, say, the invariance of geometric simplicity under isogeny, or the p^∞ Selmer group of an abelian variety, must cite a roadmap about the Tate–Shafarevich conjecture for it. Nothing stated is wrong, each section is written in its supplier's generality, and I found no second owner (KatoEulerSystems on main uses `Sel_(p^∞)(A/K)` as the direct limit of the Selmer groups of SelmerIwasawaCohomology §2.12a, the same object as 3.4, without a section of its own for it). The choice is offered, not prescribed: move the five sections to their suppliers as additions and cite them from 2.2, 3.1 and 3.2, or keep them and leave the sentence as it is. It is also put to the human reviewers below.

## N01 — Four Checks use supplier sections that the needs lines of their sections do not list

The Check of 2.3 uses AbelianSchemesAndArithmeticModuli §A6.31; the Checks of 3.2 and 3.5 use SelmerIwasawaCohomology §2.28(iii); the Check of 3.1 uses HeightsRationalPointsAndObstructions §1.4. Each roadmap is already a supplier of the section, so no edge is lost; listing them as "used by the Check only" lets a reader find every cited section from the needs line.

## N02 — Four citations of another roadmap are written as "its 8.8", "its A3.13", "its 2.28", "its 2.12"

In the "belongs with" sentences of 2.3, 2.4 and 3.3–3.5, a bare id after "its" stands for a section of another roadmap. Written `SatoTateGroups §8.8`, `AbelianSchemesAndArithmeticModuli §A3.13`, `SelmerIwasawaCohomology §2.28` and `SelmerIwasawaCohomology §2.12`, they cannot be read as this roadmap's own.

## N03 — The third Check of 2.2 says the reduction "passes to ℚ(i)", while the Route passes to the endomorphism field

For the Weil restriction R of the example, the endomorphism field contains ℚ(i) and can be larger (when E has complex multiplication not defined over ℚ(i), or E and its conjugate become isogenous over a larger field). The Check is right that ℚ(i) suffices, since E and its conjugate are geometrically simple there; "it suffices to pass to ℚ(i)" would agree with the Route of 2.2 and with 2.3(d).

## Verified sound

Counts: 19 declarations and 5 instances of `Suggested.lean` read; 13 sections (1.1–1.4, 2.1–2.4, 3.1–3.5) and the Conventions read in full; 27 locators verified in the texts; 39 Checks read, of which the 24 with a computable value recomputed; 51 supplier citations on needs lines opened (table below), plus the 11 further sections named in Scope and in the supplier contracts.

Dependency check, as printed: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check, as printed: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. All five suppliers (SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions, ProfiniteCohomology) are on main; RiemannHypothesisStatementsAndConsequences, named only as the owner of what Scope excludes, is a package on the board. The pull request changes only the package folder; `additions.json` records the five planned supplier statements as sections of this roadmap. No `set_option`, no `lemma`, no sorry'd data, no machine path, no pull-request number in the README, the Lean file or the manifest. The pins quoted at line 333 are those of `lake-manifest.json`.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Galois action | `(i, 1−i)` on `y² = x³ − x`; composition of two elements | `i³ − i = −2i = (1−i)²`; `(−i)³ + i = 2i = (1+i)²`; `(στ)·P = P∘Spec τ∘Spec σ = σ·(τ·P)`, and in Lean `specGalois (σ*τ) = specGalois σ ≫ specGalois τ` | left action, agrees with the Lean instance | none |
| Conventions, upward Selmer maps | `E(ℚ) = ℤP`, levels 2 → 4 | `2Q = P ⇒ 4Q = 2P`; class of 2P in ℤ/4 has order 2; colim of ℤ/p^m along p is ℚ_p/ℤ_p | as stated | none |
| 1.1 kernel of restriction | K = k; Reichardt–Lind curve over ℚ(√2) | index 1, kernel 0; `Y = 2y` gives `Y² = 2x⁴ − 34`, points at infinity `Y/x² = ±√2`; Jacobian `y² = x³ + 272x ≅ x³ + 17x`; kernel killed by 2 | as stated | none |
| 1.2 push-forward and kernel bound | φ = ψ = id; φ = [n], ψ = id; φ = 0 | kernel 0; kernel = Ш[n] exactly; no ψ with ψ∘0 = [n] when dim A > 0, kernel all of Ш | bound sharp, hypothesis needed | none |
| 1.3 products | B = 0; A = B = E; exponents 2 and 3 | Ш(A); `#Ш(E×E)[2] = (#Ш(E)[2])²`; lcm 6 | as stated | none |
| 1.4 finite ⇔ finite exponent | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | G[n] finite, no exponent, infinite; exponent 2, G[2] infinite; G[n] = 0, no exponent, infinite; exponent 1, finite | both hypotheses needed; equivalence holds on each | none |
| 2.1 predicates | zero variety; F′ = F in (v) | Ш = 0, not simple so outside (iii)–(v); (i) ⇒ (v) | as stated | none |
| 2.2 equivalence | r = 0; A = E × E′; Weil restriction R of E over ℚ(i) | bound 1; `lcm(e, e′)`; R simple over ℚ (the two elliptic subvarieties of `E × E^σ` are exchanged by Galois), not geometrically simple | each implication recomputed: (iii)⇒(ii) bound `[K:k]·n·lcm(e_j)`; (iv)⇒(iii) bound `[F′:F]·n·e`; (v)⇒(i) infinite image in a finite product forces an infinite factor, which stays infinite over every finite extension by 1.1 | N03 |
| 2.3 (a)–(d) | dimension 0 and 1; `E × E′`; R as above | r = 0; simple; not simple; for (d): `End⁰(B_j) ∋ π∘(i e π)∘i` shows every geometric endomorphism of a factor is defined over K, so `End⁰` of the geometric fibre is a division algebra | as stated; (d) also follows from SatoTateGroups §8.3's test over the endomorphism field | none |
| 2.4 symmetrisation | general L₁; `O((P))` on E; dimension 0 | `[−1]^*t_x^* = t_{−x}^*[−1]^*`; `[−1]^*t_x^*L₁ ≅ L₁ ⊗ φ(−x) ⊗ M` with `M = [−1]^*L₁ ⊗ L₁⁻¹`, equal to `L₁ ⊗ φ(x)` iff `φ(2x) = M`; on E: `x = P + T`, `t_x^*L₁ = O((−T))`, symmetric since `2T = 0` | as stated | C01 |
| 3.1 elliptic | `y² = x³ − x` over ℚ; `y² = −(x⁴+1)` | `Sel_2 = (ℤ/2)² = E(ℚ)/2`, Ш[2] = 0; no real point, class outside Ш | as stated | none |
| 3.2 (a)–(d) | rank 0 with torsion `(ℤ/2)²`, p = 2; A(K) = ℤ^ρ ⊕ T; m = 1; quadratic K/k | D = 0, Sel_(2^∞) = 0, corank 0; `T_p D = ℤ_p^ρ`, kernel of `A(K) ⊗ ℤ_p → T_p D` is `T ⊗ ℤ_p`; empty sum, exponent 1, every h works; eigenspaces `A(k) ⊗ ℚ_p`, `A^χ(k) ⊗ ℚ_p` | as stated, p = 2 included | none |
| 3.3 change of level | h = 1; cocycles at levels mh and m; Ш with a ℚ_ℓ/ℤ_ℓ summand | identity; `mhQ = P ⇒ m(hQ) = P` (reduction on points, multiplication by h on Ш); `(hШ)[m] = h·Ш[mh]`; `(hШ)[m] = 0` iff h kills Ш[ℓ^∞] for every ℓ ∣ m, also when Ш[ℓ^∞] is infinite | as stated, and unconditional where the manuscript's form needs an exponent | none |
| 3.4 (a)–(e) | E(ℚ) = ℤP; Ш[p^∞] = ℚ_p/ℤ_p; zero variety | Tor sequence gives D[p] as a quotient of A(K)/p, D ≅ ℚ_p/ℤ_p; corank r + 1, conditions of (e) fail; zero | as stated; the kernel description (b) is exact because the target of the localisation map is fixed | none |
| 3.5 automorphisms | K = k; Kummer cocycle; two lifts of σ | trivial; `σ_*c(g) = gσ̃Q − σ̃Q`, the cocycle of σ·P; lifts differ by an element of G_K, trivial on H¹; `(στ)_* = σ_*τ_*` | left action, as stated | none |

### Lean against the README

| declaration | context | compared with | result |
|---|---|---|---|
| `specClosure`, `specGalois`, `GeometricPoints` and its four instances, `galoisModule` | `{K} [Field K]`, `A : AbelianVariety K`; no hidden hypothesis | Conventions, "Points and the Galois module" | real bodies; the action is `σ • P = Spec σ ≫ P`, the README's; discrete topology |
| `sha` | `[NumberField K]` explicit | Conventions and SelmerIwasawaCohomology §2.12a | Mathlib's `ContinuousCohomology.tateShafarevich` (opened: the meet of the kernels of the maps to `Field.absoluteGaloisGroup` of each extension, same coefficients) over `Place.Completion`, finite and infinite places, degree one |
| `RationalPoints` and its instance | `[Field K]` | Conventions; HeightsRationalPointsAndObstructions §1.0a | points over the identity of `Spec K` |
| `finite_sha_iff_exponentExists` | number field, any A | 1.4 | same statement; not one step from the pin, which has the finiteness of Ш[n] only for Weierstrass curves |
| `IsSimple`, `IsGeomSimple` | any field | Conventions; AbelianSchemesAndArithmeticModuli §A6.4; SatoTateGroups §8.3 | the two definitions as those sections state them; the README restricts geometric simplicity to characteristic zero, the Lean predicate is used only over number fields |
| `ShaFiniteness`, `ShaExponentBound`, `PeriodBound`, `shaFiniteness_tfae` | universe u | 2.1 (i)–(iii), 2.2 | same quantifiers; equivalence true by the Route |
| `weierstrass_sha_tfae`, `finite_weierstrass_sha_of_periodBound` | `[W.IsElliptic]`, K and the predicate in one universe | 3.1(a), (b) | same; `WeierstrassCurve.sha` opened at the pin (separable-closure model, all places) |
| `primaryPoints` and its instance, `primaryInclusion`, `pSelmer` | `[NumberField K]` on `pSelmer` | 3.4(b) | preimage of Ш under `H¹(A[p^∞]) → H¹(A)`, which is the kernel of 3.4(b) |
| `finrank_tateModule_pSelmer_of_periodBound` | `[Fact p.Prime]`, p = 2 allowed | 3.2(b) | true: under the hypothesis `Sel ≅ (ℚ_p/ℤ_p)^ρ ⊕ finite`, and `TauCeti.TateModule` (opened: the limit of the `p^n`-torsion along multiplication by p) is then `ℤ_p^ρ` |

The elaborated types of all 19 declarations were compared with the README statements; none has lost a binder its statement needs (each `def` carries its own `[Field K]` or `[NumberField K]`). Headline theorems: finiteness ⇔ finite exponent (stated), the reduction (stated for (i)–(iii); (iv), (v) named in the docstring as not statable), the elliptic statements (stated), the Selmer statements (3.2(b) stated; (a), (c), (d) named as not statable). The two reasons given were checked at the pin: no dual abelian variety or Mumford map, and no simplicity predicate, exists for `AbelianVariety`; the Kummer connecting map exists for Weierstrass curves only. No declaration is padding: each definition is needed by a stated headline, and no theorem follows from the pinned library in one step. No declaration has the fully qualified name of one in a roadmap I could read.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш over all places, restriction to finite extensions, finite Ш[n] |
| 1.1 | ProfiniteCohomology §10.7 | yes | yes | annihilation by the index |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | yes | carriers, finite Ш[n] |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | additivity in the coefficient map |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | functoriality in homomorphisms and in the field |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | isogenies and kernels |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [n] an isogeny for n ≠ 0 |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | quotient property |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | factorisation through [n] |
| 1.2 | AbelianSchemesAndArithmeticModuli §A6.41 | yes | yes | quasi-inverse of an isogeny |
| 1.3 | SelmerIwasawaCohomology §2.12a | yes | yes | |
| 1.3 | ProfiniteCohomology §1.7 | yes | yes | additive functor, so products |
| 1.3 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes | finite Ш[n], n ≥ 1 |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture` |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes | yes | |
| 2.1 | SatoTateGroups §8.3 | yes | yes | `IsGeomSimple`, characteristic zero throughout its Layer 8 |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | Mumford map |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | principal iff an isomorphism |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | `IsSimple`, positive dimension |
| 2.2 | SatoTateGroups §8.2 | yes | yes | finite Galois, all geometric endomorphisms defined |
| 2.2 | SatoTateGroups §8.3 | yes | yes | |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | base change of polarisations and degrees |
| 2.2 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | |
| 2.3 | SatoTateGroups §8.2 | yes | yes | |
| 2.3 | SatoTateGroups §8.3 | yes | yes | also gives the test over the endomorphism field |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | images are abelian subvarieties |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | division algebra for simple A |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | over the original field |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | points of the dual |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | additivity, translates, pullback by [−1] |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes | part (1), projectivity over a field, as its §A6.4 uses it |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | Pic⁰ as the kernel of L ↦ φ_L |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [2] surjective |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.11 | yes | yes | principal quotient over the algebraic closure, descended to a finite extension, inseparable allowed |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes | yes | elliptic comparison |
| 3.1 | SatoTateGroups §8.3 | yes | yes | |
| 3.2 | SelmerIwasawaCohomology §2.11 | yes | yes | corank of `(ℚ_p/ℤ_p)^r ⊕ finite` |
| 3.2 | SelmerIwasawaCohomology §2.12a | yes | yes | |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes | yes | finitely generated with finite torsion |
| 3.3 | SelmerIwasawaCohomology §2.12a | yes | yes | Sel_n, descent sequence, torsion inclusions |
| 3.3 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | integer multiplication, kernels |
| 3.4 | SelmerIwasawaCohomology §2.11 | yes | yes | |
| 3.4 | SelmerIwasawaCohomology §2.12a | yes | yes | `finiteCotype_primaryDecomposition`, with the maximal divisible summand |
| 3.4 | ProfiniteCohomology §10.2 | yes | yes | compact group, filtered colimits of discrete coefficients |
| 3.5 | SelmerIwasawaCohomology §2.12a | yes | yes | independence of the embeddings |
| 3.5 | ProfiniteCohomology §2.4 | yes | yes | inner automorphisms act trivially |

Further sections opened and found as described: SelmerIwasawaCohomology §§2.12, 2.26, 2.28(iii) and 4.29 (the Cassels–Tate pairing stands under that heading); HeightsRationalPointsAndObstructions §§1.3, 1.4 and 3.17a–3.17d; AbelianSchemesAndArithmeticModuli §A6.31; ProfiniteCohomology §§6.2 and 10.5; AbelianVarietiesOverFiniteFields §5.3.

Pinned declarations opened at the pin, each found under the name and file the README gives: `ContinuousCohomology.tateShafarevich`, `mem_tateShafarevich`, `tateShafarevich_eq_ker_pi`; `AddSubgroup.torsionBy`; `TauCeti.AlgebraicGeometry.AbelianVariety` (four fields) with `baseChange`, `prod`, `trivial`, `mulBy`, `IsIsogeny`, `IsIsogeny.baseChange`, `Hom.toSchemeHom`, `baseChangePointMulEquiv`, `baseChangePointMulEquiv_naturality_left`; `TauCeti.GroupScheme.baseChangePointMulEquiv`; `TauCeti.galoisSubgroup_index`, `TauCeti.galoisSubgroupEquiv`, `TauCeti.absoluteGaloisGroupExtend`, `TauCeti.isOpen_range_absoluteGaloisGroupExtend`, `TauCeti.index_range_absoluteGaloisGroupExtend` (the embedding into the separable closure makes the extension separable, so the index is the degree), `TauCeti.absoluteGaloisGroupRestrictEquiv`; `TauCeti.GlobalNumberFields.Place.Completion`; `TauCeti.ofDiscreteModule`, `TauCeti.ofDiscreteModuleMap`, `TauCeti.ContinuousCohomology.coeffMap`, `index_nsmul_eq_zero_of_res_eq_zero` (locally compact group, open subgroup of finite index, positive degree), `isAddTorsion_continuousCohomology`, `continuousCohomology_preservesFilteredColimits`, `TauCeti.ContCohomology.explicitConj1_eq_id_of_mem`; `TauCeti.TateModule`, `TauCeti.TateModule.exact_map`; `WeierstrassCurve.sha`, `mem_sha_iff`, `sha_eq_shafarevichTateGroup`, `finite_torsionBy_sha`, `toAbelianVariety`, `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`.

Locators verified in the texts (theorem numbers and printed pages): OAI26TSF Theorem 1.1 and the paragraph after it (p. 1), §1.1 (p. 2), Definition 1.2 and (1.1) (p. 2), Lemma 1.3 and its proof (p. 3), Corollaries 1.8 and 1.10 (p. 14), Proposition 2.24 (p. 40), Theorem 21.3 and Definition 21.4 (p. 517), Definition 23.1 (p. 532), Proposition 23.4 (p. 534), Theorem 29.1 (p. 595), the proof of Theorem 1.1 (pp. 599–600), Corollaries 30.1 and 30.2 and the proof of Corollary 1.8 (p. 600), §30.2 and Proposition 30.3 (p. 601); OAI26ERH Theorem 1.1 (p. 1); OAI26RHE Theorem 3.5 (p. 114); OAI26CC, file ShaAV.lean, `SAV.AbVar.finite_tateShafarevich` (number fields in `Type`, a structure of four fields, the meet of the two kernels); OAI26lib, `SAV.NoSimpleBad`, `SAV.NoBad`, `SAV.afterBaseChange`, `SAV.main` by name. The README's remark that the manuscript's proof of Lemma 1.3 decomposes over the ground field (line 143) is accurate (OAI26TSF lines 111–112).

Ownership: searched, by object, the roadmaps on main and the open roadmap pull requests at their heads for the abelian p^∞ Selmer group, the equivalence of finiteness and finite exponent for Ш, symmetric principal models, and the invariance of geometric simplicity. No section of another roadmap states any of them; KatoEulerSystems on main uses the first with the same convention (C03).

## Not verifiable

- OAI26CC, file ShaFiniteness.lean, `WeierstrassCurve.Affine.Rat.finite_tateShafarevich` (cited in 3.1 and its first Check): the cached text of this source holds ShaAV.lean only, so the description of the elliptic statement was not compared with the file.
- OAI26lib: the cached text holds one file, in which the four cited names occur; the description in Scope of what the classes `SAV.NoSimpleBad` and `SAV.NoBad` contain (ambient complex abelian varieties, twists, a re-embedding class) and the sentence that their content "is the period bound of 2.1" were not checked.
- That `Suggested.lean` elaborates: no Lean was run in this pass; the elaborated types supplied for the 19 declarations were read and compared.
- The docstring's remark that the pinned Tau Ceti has ampleness and the Mumford line bundle on `A × A`: files of those names exist at the pin; their declarations were not opened, and nothing stated depends on them.

## Source issues

- **Gap** in OAI26TSF at Lemma 1.3, proof, p. 3: the source says the factors of a Poincaré decomposition over the ground field yield a geometrically simple variety after one finite extension; it should be decomposed over a field over which all geometric endomorphisms are defined; affects the proof.

## For the human reviewers

- Licence: lines 61–118 of `Suggested.lean` (the scheme of the closure, the Galois action and its four proofs) follow OAI26CC file ShaAV.lean (`SAV.spec`, `specMap`, `AbVar.Point`, `map`, `galoisRepresentation`) step for step under other names; that file carries an Apache-2.0 header.
- Sections 2.3, 2.4 and 3.3–3.5 state general facts that the README assigns to SatoTateGroups, AbelianSchemesAndArithmeticModuli and SelmerIwasawaCohomology, all on main; whether they stay here or move there is a maintainer's choice (C03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "de0d8f6f65c8f280746bbd1681c61f697bc279b9", "job": "RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
