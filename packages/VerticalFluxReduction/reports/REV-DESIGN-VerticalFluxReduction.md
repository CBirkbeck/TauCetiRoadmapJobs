<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46450#issuecomment-8093108587 -->
Review (claude) of 5c6d74b

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources (4 of OAI26TSF, 1 of OAI26BSD, 11 files of OAI26lib, docstrings and statements), none reproduced; the longest shared run is 5 words of forced vocabulary ("enumerated cuts need not be tight" against the docstring of `Plate`); largest share OAI26lib, 15 of 20 section locators; contents compared with OAI26TSF Sections 7 and 12 (OAI26lib is a set of files with no table of contents): independent.

**Research link:** the strictification theorem is the library form of Lemma 7.16 and of the quotient by objects of flux zero after Definition 12.7 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", which that preprint and OpenAI (2026) on Birch–Swinnerton-Dyer use; README Summary and Manuscript paragraph, and OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance for plates, strictifications, the strictification theorem and the motor of a plate, carried by OAI26lib (HX/Plate.lean, PlateBuild/Done.lean, read at commit 25d68c0). Field: mathematics. No source author matches the pull request's author. 0.14 and 0.15 are proved in the README from Mathlib and DimensionModulesAndDefinableSubspaces.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false, vacuous or unowned statement, no upward or cyclic supply, no copied passage and no departure from the filed text that changes a statement or a status. Every sampled locator into the formal library and the two manuscripts was read and holds, and the adversarial pass (values below) found no counterexample. There are nine small corrections and three format notes, none blocking; the package stage applies them. The main ones: Mathlib already has the kernel congruence that 0.14(e) builds by hand, the plan for the Lean file lists finite-dimensional stand-ins that would be padding, and the section numbers the filed text gives for the later parts are dropped.

## Findings

None.

## C01 — Clause (e) of 0.14 builds by hand a congruence that Mathlib has, and does not say that the quotient lattice is part of the target.

An implementer reading "the kernel of φ (Mathlib `Setoid.ker`), so its classes form a lattice congruence" would prove compatibility with ⊓ and ⊔ again. At the pin, `Mathlib/Order/Lattice/Congruence.lean` declares the structure `LatticeCon` and `LatticeCon.ker`, the kernel of a lattice homomorphism as a lattice congruence; once (c) makes φ a lattice homomorphism, that declaration is the congruence of (e). The same file (120 lines) has no lattice structure on the quotient of a `LatticeCon`, so "the quotient lattice" is not a library object.

Smallest change: cite `LatticeCon.ker` in (e), on the *Needs:* line and under "From Mathlib" beside `Setoid.ker`, and say in (e) that the lattice structure on the quotient is constructed here (through the bijection with the sublattice φ(L)).

## C02 — The plan for the Lean file lists finite-dimensional forms of 2.4(a)–(b) and 2.5(c) "as witnesses of the definitions"; these would be stand-ins and padding.

The Conventions paragraph "Formal statements" plans, beside the lattice form 0.14, the forms of 2.4(a)–(b) and 2.5(c) for submodules of a vector space. The README's own Comparison paragraphs say these follow from `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.comap_map_eq` and its neighbours (all present at the pin), so each would close from the library in a line or two, and none is stated on the roadmap's carriers (cuts of an object of a length category). A package that carried them would meet the padding remark at once.

Smallest change: in that paragraph, plan 0.14 alone for the Lean file and name 2.4, 2.5 with the other statements of Layers 1–5 as not statable at the pins; the finite-dimensional forms stay where they are, as Comparison paragraphs.

## C03 — In 2.5(c) the sentence on the presentation (inc, proj) of a sector says that "up and down are those of the sector", but the route shows this for up only.

The filed text (board issue 42191, §5, route of (c)) says "up is up_t by (d)". The design adds down. The addition is true: by (c), up(down W) = up(⊥) ⊔ (up(⊤) ⊓ W) = t.lo ⊔ (t.hi ⊓ W), which is the value HyperfiniteLengthCategoriesPartVI §4.14(a) gives for up_t(down_t W), and up_t is injective there; so down = down_t. But no line of the route says so, and (d) proves only inc(proj⁻¹U) = up_t(U).

Smallest change: add that one-line derivation to the route of (c), or restrict the sentence to up as filed.

## C04 — The section numbers the filed text gives for the statements of the later parts are dropped.

The filed text (board issue 42191, Scope) locates the family's headline: the reduction in Part III §18, the flux theorem in Part II §3(b), the prediction of heights in Part II §8, the regime and the requests in Part II §§1(a), 2 and 3(a), and the proof of the extraction theorem in ExtractionOfGaussianFlagsPartVI §17. The Summary and "Scope and ownership" keep the roadmaps' names and give no number ("the flux theorem of VerticalFluxReductionPartII", "which VerticalFluxReductionPartIII states"), and the proof of the extraction theorem in Part VI is not mentioned at all. A reader cannot follow the end goal to the sections that state and prove it. Those parts have no design yet, so their layer prefixes are not fixed; the Numbering convention of this README already has the form that fits ("the section the family cites as §18 of VerticalFluxReductionPartIII").

Smallest change: give those numbers in "Scope and ownership" (and under Downstream consumers for Part III §18), in that form. I count it a small correction because each citation still names its roadmap as filed and no statement of this roadmap depends on them.

## C05 — "With no hypothesis and no class argument" in 5.13(c) uses a term the README never explains.

The filed text (board issue 42191, Scope) has the sentence that gives the term its meaning: no deep term occurs, and the only class arguments are the framework's smallness and testability (instance arguments of the formal statement). The README keeps the phrase in 5.13(c) and drops that sentence, so "class argument" reads as undefined vocabulary. In the library, `Plate.Theorem` (ER/HX/Plate.lean) indeed quantifies over D, G, kx, C, h, X and p alone.

Smallest change: say in 5.13(c) "with no hypothesis beyond the data (D ≤ G, C, X, p)", or restore the filed sentence in the Conventions under "Statuses".

## C06 — 0.15 says it belongs in DimensionModulesAndDefinableSubspaces §4.6 "as its clause (f)"; an addition to that roadmap can only be a new section at the end of Layer 4.

The first sentence of 0.15, "Scope and ownership" and the plan's entry all name clause (f) of §4.6. §4.6 of that roadmap (read at the head of its open pull request) has clauses (a)–(e) followed by its route, *Needs:* line and Checks; a statement added to a roadmap later is a section of its own after the layer's last unit and never a clause inserted into an existing one. As written, the sentence names a place the statement cannot take, and the consumer that expects "a clause (g) after (f)" (RestrictionToSynchronizedIntervalsPartIII, in its filed text) inherits the same expectation.

Smallest change: "belongs in Layer 4 of DimensionModulesAndDefinableSubspaces, as a section after §4.6", in the three places. The layer is right: the statement rests on §§3.1–3.4 and is the second-function form of §4.6(b).

## C07 — The citations of GlobalAndLocalRegistersPartII use section ids that the README predicts, with a sentence that lets them mean something else.

The Conventions cite that roadmap as L.N with L "the layer that holds its section N", and add: "Where that roadmap numbers section N otherwise, a citation L.N here means its section N." GlobalAndLocalRegistersPartII has a filed text and no README anywhere, so twelve ids on *Needs:* lines (§§1.1–1.3, 2.4–2.6, 4.10, 4.12, 4.13, 5.14) are expectations. I compared each with that roadmap's filed text (board issue for GlobalAndLocalRegistersPartII, §§1–6, 10, 12–14 and its Layers 1–5): the layer of every section is as the README predicts, and each section states what is used here (table below). The hedging sentence, though, makes a *Needs:* citation mean a section whose heading may carry another id, which is the case the rule on citing by heading ids excludes.

Smallest change: delete the hedging sentence; the package stage resolves each of the twelve ids against that roadmap's README as it then is and corrects any that moved.

## C08 — The Check "Separation needs disjoint regions" of 4.11 states its inequality for every guard, and it fails for guards of price 0.

"For g on U and h = g, price(g ⊔ h) = price(g), not 2·price(g)" is an equality of both values when price(g) = 0: for g = ⊥, price(⊥) = 0 = 2·0 by 4.10(c), and ⊥ is on U and on Uᶜ, so the additivity of (b) holds for it. The neighbouring Check of 4.10 has the exact form ("strict when price(g) > 0"). I class this as a small correction, not a finding, because the same roadmap states the exact condition one section earlier and no result uses the Check.

Smallest change: "…which differs from 2·price(g) when price(g) > 0".

## C09 — 4.10(d) and 4.11 do not say that their guards are admissible and their claims safe.

4.9(b) defines tests for safe claims and sol(l, g) for admissible guards; 4.10 and 4.11 then write "for a claim c = ⟨eye A, d, x⟩", "price(g)" and "u ▷ g" with no qualifier, so the reader has to infer the domain. The library's statement of 4.10(d) takes the claim as safe, that is d moderate and x good (ER/PlateBuild/Head.lean, price_width, whose argument is a safe claim), and 4.12 needs exactly that when it applies (d) with offset 0.

Smallest change: one sentence at the head of 4.10, "Throughout 4.10 and 4.11 guards are admissible, expressions good and offsets moderate", or "safe claim" in (d).

## N01 — Some Checks use sections that the *Needs:* line of their section does not list.

The Check of 2.3 uses HyperfiniteLengthCategoriesPartIII §2.22(c); the first Check of 0.15 uses the Checks of DimensionModulesAndDefinableSubspaces §4.6; the Checks of 4.8, 4.9, 4.10 point forward to 4.9(b), 4.12, 4.11(b) and 5.13(b). Say after each "(used by this Check only)", so nobody reads them as needs of the statement.

## N02 — In the Comparison of 2.4, "(a) and (b) are Mathlib's …" is loose.

`Submodule.finrank_sup_add_finrank_inf_eq` is the modular law and `LinearMap.finrank_range_add_finrank_ker` is rank–nullity; (a) and (b) follow from them. Would read better as "follow from".

## N03 — 0.14(a) names "an isotone valuation in the sense of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, read in Γ" inside a statement whose *Needs:* line is Mathlib alone.

It is terminology, not a need; marking it "(terminology of …, a comparison)" or moving it to the Comparison paragraph keeps the *Needs:* line exact.

## Questions for the author

- 0.15 and RealisationOfMatrixRankFunctionals §5.1. When arity one has a least and a greatest subspace and Γ = ℝ, DimensionModulesAndDefinableSubspaces §5.1 makes the subspaces a submodule system, and RealisationOfMatrixRankFunctionals §5.1 then gives ℓ(⊥) = 0, additivity on direct sums and the identity of (P6). Would the Comparison of 0.15 say so, instead of "that section is not applied"? 0.15 is wider (any Γ, a least subspace only, modularity and the two bounds), so I raise no remark.
- The quotient of a lattice by a Γ-valued isotone valuation at rank distance 0 is also what the filed text of ExtractionOfGaussianFlagsPartIV (its §12) adds after ContinuousRankLatticesAndFiltrationsPartIII §3.3. That package has no design, so I could not compare statements. 0.14(e) takes the quotient by the kernel of a given φ; is the intention that the two stay separate (one needs φ, the other only ℓ), with 3.7's Classification the only link?

## Verified sound

**Gates.** Dependency check:

```
candidate: VerticalFluxReduction is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. Section check: 116 lines, every one `UNRESOLVED: … no roadmap has that name`, for HyperfiniteLengthCategories, its Parts II, III and VI, ExtractionOfGaussianFlags and GlobalAndLocalRegistersPartII; the closing lines read

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 116 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and none for the planned section 0.15. The unresolved lines are true as stated: those six suppliers exist only on the board. I resolved the citations by hand (next paragraph); the lines are not defects this README can repair and go to the human reviewers. Elaboration: not available (this lane does not elaborate), and a design has no Lean file.

**Supplier citations resolved** (each section opened; "states what is used" checked for the clauses the routes name):

| supplier | where read | sections cited | result |
| --- | --- | --- | --- |
| HyperfiniteLengthCategories | board design | §§2.5, 3.6–3.8, 4.9–4.12 | all headings exist |
| HyperfiniteLengthCategoriesPartII | board design | §§1.2(b)–(d), 2.6(a)–(b), 2.7(d), 4.10(b), 4.11(b), 4.12(a), 4.13(a) | exist; 4.13(a) is the telescoping for a legal predecessor map with the three order conditions, which 2.4(c) applies to −f; 4.11(b) with 4.12(a) gives moderateness of hyperfinite sums; 2.6(b) gives res(y/x) for x not tiny, as 2.6(b) here uses |
| HyperfiniteLengthCategoriesPartIII | board design | §§0.21, 1.2, 2.4–2.8, 2.22(c), 3.9–3.14, 4.15–4.17, 5.18 | exist; 2.7(a), (b), (d), 2.8(a)–(c), 3.9(c), 3.10(a)–(b), 3.12(b)–(d), 3.13(a)–(c), 3.14(a)–(b), 4.15(b)–(f), 4.16(b)–(d), 4.17(a)–(c), 5.18(c)–(d) state what the routes use; 0.21 covers ContinuousRankLatticesAndFiltrationsPartIII §2.2(a), (b), (e) in Γ and excludes its §3.3, as 0.14 says |
| HyperfiniteLengthCategoriesPartVI | board design | §4.14(a) | exists; gives up ⊥ = lo, up ⊤ = hi, injectivity of up, dim obj(through(a, b)) = D(b.lo, a.hi); 4.14(d) has charge_s, as the Conventions say |
| ExtractionOfGaussianFlags | board design submission, at the head its review names | §§1.1(a)–(d), 1.2, 2.3(a), 2.4(a), 2.8 | exist; 1.1(b) has matrix(m) : ΠA → ΠB with m(j, i) : A_i → B_j (rows index the target, as act here); 2.4(a) has the surjective legal quotient map |
| GlobalAndLocalRegistersPartII | its filed text only | §§1.1–1.3, 2.4, 2.5(b)–(c), 2.6(d), 4.10(b)–(c), 4.12(b)–(c), 4.13(a), 5.14 | layers as predicted; laws (1)–(11), layouts and motors as 4.12 uses them: (6) asked for tiny d, (10) for apart sockets and d ≥ 0, both weaker than what 4.12 proves (C07) |
| DimensionModulesAndDefinableSubspaces | open pull request head | §§1.1, 2.1–2.4, 3.1, 3.2, 3.4, 4.2(a), 4.5, 4.6 and its Checks | exist; (P0)–(P6), strictness, points, ⊥_ι, tA, A ∩ ker t as 0.15 uses them; the Check "val = dim + 5·#ι" is there |
| DimensionModulesAndDefinableSubspacesPartII | open pull request head | §§10.1–10.2, 13.2–13.4 (comparison) | exist |
| ContinuousRankLatticesAndFiltrationsPartIII | open pull request head | Conventions (V1), (V2); §§2.2(a), (b), (e), 3.3 | exist; 3.3(d) assumes φ monotone into a metric lattice, as the Comparison of 0.14 says |
| RealisationOfMatrixRankFunctionals | open pull request head | §5.1 (comparison) | exists, for systems and real values |

**Mathlib at the pin** (file opened for each): `Setoid.ker` (Order/Setoid/Basic.lean), `IsOrderedAddMonoid` (Algebra/Order/Monoid/Defs.lean), `max_zero_sub_max_neg_zero_eq_self` (additive form of `max_one_div_max_inv_one_eq_self`, Algebra/Order/Group/MinMax.lean), `WellOrderingRel` (SetTheory/Cardinal/Order.lean), `Finite.exists_max` (Data/Fintype/Lattice.lean), `CategoryTheory.Preadditive.zsmul_comp` and `comp_zsmul` (CategoryTheory/Preadditive/Basic.lean), `CategoryTheory.Mat_.lift` and `CategoryTheory.Mat.equivalenceSingleObj` (CategoryTheory/Preadditive/Mat.lean; `Mat_.Hom M N` is indexed source first, as the Classification says), `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker` (LinearAlgebra/FiniteDimensional/Lemmas.lean), `Submodule.comap_map_eq` (LinearAlgebra/Span/Basic.lean), `Submodule.map_inf` (injective f), `map_sup`, `comap_inf`, `map_comap_eq_of_surjective`, `comap_map_eq_of_injective` (Algebra/Module/Submodule/Map.lean), `Submodule.comapMkQRelIso` (LinearAlgebra/Quotient/Basic.lean). All 21 names exist. No backticked name is presented as this roadmap's own. The pinned Tau Ceti has no plate, strictification of a plate or length function (its "Strictification" files are for A∞-algebras and shifts).

**Sources: the sample.** All fifteen sampled targets are located in OAI26lib and, for 3.7 and 5.13, in the manuscripts. I checked every declaration name of the fifteen Locator lines (about a hundred) against the 34 files at commit 25d68c0: every name is declared in the file given (in ER/HX/Tail.lean the predicate is `before`, built on `before₀`), and no file contains `sorry`. Statements read against the text, with hypotheses:

- 3.7: `Plate`, `Plate.Strict`, `Plate.Theorem` (OAI26lib line 24, 62, 77 of ER/HX/Plate.lean): fields and axioms agree clause by clause with (a), (b), (c); the product axiom asks I small at D and at G; the enumeration is ∃ N, ∀ n ≥ N, ∃ internal κ; onto is over probes.
- 1.1: `integer_constant` (u a = u 0 from the step and legality), `scalar` = copies(pos a) − copies(pos(−a)), `scalar_widen_sum` (I small at H and at G, u legal), `scalar_sum`.
- 2.4: `travel` and its lemmas for zones and for cuts (formulas, triangle, sorting, products, ⊤, images and preimages with the injective and surjective equality cases); `sum_before`, `tail`, `fragment`, `tail_plus`, `fragment_pi` (legality of A and U as stated).
- 2.5: `up`, `down`, `up_down`, `down_up` (i injective, q surjective), `up_inf` (i injective), `up_sup` (q surjective), `up_image` (q surjective), `up_preimage` (i′ injective).
- 2.6: the weight inequalities of ER/HX/Fares.lean; the representative calculus of ER/HX/Shine.lean, with b ≠ 0 for quotients.
- 4.8: `text` reads a nonstandard serial through a fixed inverse of the standard embedding; `Valid` asks a standard serial, a D-small target and a tight body.
- 4.10: `inc_pre`, `price`, `scope`, `price_merge`, `price_width` (safe claim on the eye; see C09). 4.11: `price_tri` (g on Uᶜ). 4.12: `close` takes any moderate d. 5.13: `exportZone` sends a cut that is not tight to the zone of the eye ticket; `build : Plate.Theorem`.
- OAI26TSF: Definition 7.15 and Lemma 7.16 at OAI26TSF line 6777 and 6780, printed p. 137; Definition 12.7 at line 16615, printed p. 334; the paragraph on the quotient by objects of flux zero at line 16675, printed p. 335; the statement that the map keeps joins and meets and is onto legal families is at OAI26TSF lines 16695–16697. OAI26BSD: Definition 3.66 at OAI26BSD line 4475, printed p. 91. Printed page numbers read from the running heads. The README's three differences are accurate.
- No locator was flagged by the author as unverified. `sources.toml` records the three works; nothing was fetched or added.

**Adversarial pass.**

| statement | instance | values on each side | result |
| --- | --- | --- | --- |
| 0.14(c) | pentagon 0 < a < c < 1, b; ℓ = 0, 1, 1, 1, 2; φ ↦ 0, ℓ₁, ℓ₁, ℓ₂, K² | φ(a ⊔ b) = K²; φ(a) ⊔ φ(b) = ℓ₁ + ℓ₂ = K²; w: 1 + 1 − 0 = 2 = ℓ(1) | holds |
| 0.14(b), (d) | same; pairs (a, c), (c, a), (a, b) | ℓ(a ⊓ c) = 1 = ℓ(a), φ(a) ≤ φ(c); ℓ(c ⊓ a) = 1 = ℓ(c), φ(c) ≤ φ(a) although c ≰ a; 2·2 − 1 − 1 = 2, φ(a) ≠ φ(b) | holds in both directions |
| 0.14, meets needed | Boolean {0, a, b, 1}, φ(a) = φ(b) = ℓ₁ | φ(a ⊓ b) = 0, φ(a) ⊓ φ(b) = ℓ₁; φ(a ⊔ b) = K², φ(a) ⊔ φ(b) = ℓ₁ | conclusion fails, hypothesis fails |
| 0.14, w strict | M = 0 < x, y < u < 1, w = 0, 1, 1, 2, 2 | w(x ⊔ y) + w(x ⊓ y) = 2 + 0 = 1 + 1; φ(a ⊔ b) = 1, φ(a) ⊔ φ(b) = u | conclusion fails without strictness |
| 0.14, trivial cases | L one point; Γ = 0 | φ constant, rd = 0; Γ = 0 forces M to have no strict pair, so φ(L) one point | holds |
| 0.14(d), Γ = ℤ × ℤ lex | chain 0 < a < b, ℓ = (0,0), (0,1), (1,0), φ = id | rd(a, b) = (1, −1) > 0, φ(a) ≠ φ(b) | holds |
| 0.15, ℓ(⊥) | field calculus, ℓ = dim; ℓ = dim + 5·#ι at t = 1, A = K | 0 + 1 = 1; 5 + 6 ≠ 6 | split forces ℓ(⊥) = 0 |
| 0.15, modularity | ℓ = dim, A = ℓ₁, A′ = ℓ₂ in K² | kernel of (1 ∣ 1) on A ⊕ A′ is 0; 0 + 2 = 1 + 1 | holds |
| 0.15, (P6) | A = K², t = (1 0), B = 0 | tA + B = K, A ∩ t⁻¹B = line: 1 + 1 = 2 + 0 | holds |
| 0.15, contraction | A = K², t = (1 0), B = 0 ≤ B′ = K | 2 − 1 = 1 ≤ 1 − 0 | equality |
| 0.15, empty arity | one subspace | ℓ = 0, codim = 0 | holds |
| Conventions, matrices | A = [[0,1],[0,0]], B = [[0,0],[1,0]] | act(B)(x₀, x₁) = (0, x₀); act(A)(0, x₀) = (x₀, 0); AB = [[1,0],[0,0]]; BA = [[0,0],[0,1]] gives (0, x₁) | act(AB) = act(A)∘act(B) |
| 1.1(b) sign | a = −1 | pos(−1) = 0, pos(1) = 1: copies(0) − copies(1) = −id | holds; abs variant gives id |
| 1.2, direction of arrows | A = B = pt | fst = (1 0) ∈ Mat(A, A ⊔ B), run(fst)(x_l, x_r) = x_l; transpose is ⟨id, 0⟩ = inl, run(inl)x = (x, 0) | holds |
| 1.2, subtotal | I = [2], constant pt | subtotal_{0} = (1 0), eval_1 = (0 1), sum (1 1) = codiag | holds |
| 2.4(a) | lines ℓ₁ ≠ ℓ₂ in 𝔽₂² | rd = 2·2 − 1 − 1 = 2 = 1 + 1 − 0; sorting at (ℓ₁, ℓ₂, ℓ₁, 0): 0 + 1 ≤ 0 + 1 | holds |
| 2.4(a), equality cases | f(x, y) = (x, 0), U = ⟨(0,1)⟩, V = 0; f : K → K² not onto, U = ⟨(0,1)⟩, V = 0 | 0 < 1; f⁻¹U = f⁻¹V = 0, 0 < 1 | hypotheses needed |
| 2.4(b) | f = 0; f = projection K² → K, U = K², V = 0 | dim U + dim V both sides; 1 + 1 = 2 + 0 | holds |
| 2.4(c) | diagonal T of X², both orders | fragments (X, 0), then (0, X); sum dim X = dim T | holds; sign of the telescoping agrees with HyperfiniteLengthCategoriesPartII §4.13(a) applied to −f |
| 2.5(a) | a = (0, ℓ₁), b = (ℓ₂, K²) | mass 1, 3; tl(a, b) = 0 = 1 − 1 = 3 − 3; tl(b, a) = 2 = 0 + 3 − 1; dim obj(through(a, b)) = dim(ℓ₂ + ℓ₁) − 1 = 1 ≤ 2 | holds |
| 2.5(b) | x = (ℓ₁, K²); U diagonal of K × K | open(env x) = (ℓ₁, ℓ₁ + K²) = x; env(open U) = K × K > U | Galois insertion |
| 2.5(c) | i(x, y) = x + y, q = id, U, V the axes; M = 0 with f = g = id, M′ = K | up(U ⊓ V) = 0, up U ⊓ up V = K; up′(g K) = K against f(up K) ⊔ up′(⊥) = 0 | both hypotheses needed |
| 2.5(c), sector | (inc, proj) of t | up(down W) = t.lo ⊔ (t.hi ⊓ W), the value of HyperfiniteLengthCategoriesPartVI §4.14(a) | down agrees (C03) |
| 2.6(b) | x = y tiny, nonzero | x represents 0; x/x = 1; a/b = 0/0 = 0 | b ≠ 0 needed |
| 3.7(d) | ℓ ≡ 0; full plate | all zones pass(⊥) = ⊥; ℓ(U ⊓ V) = ℓ(U) = ℓ(V) forces U = V | holds |
| 4.9(c) | key k of the support outside t, m(j) = k | column j of form(line t, x)·insert(t, m) is 0, of form(m, x) is x(k) ≠ 0 | support hypothesis needed |
| 4.10(c) | t ⊇ spine(g) | price ≤ height(line t, g) by insert(t, line(spine g)); height(line t, g) ≤ price | equality, both directions |
| 4.11(b) | g on Uᶜ | preimages under pad(l, U) of sol(l, g ⊔ h) ≤ sol(l, g) are sol(l, cut(U) ▷ h) and ⊤; contraction gives height(g) + height(cut(U) ▷ h) ≤ height(g ⊔ h) | holds |
| 4.11 Check | g = h = ⊥ | price 0 = 2·0 | Check false there (C08) |
| 4.12 against the supplier's laws | (6), (10) | supplier asks tiny d, apart sockets and d ≥ 0; proved for moderate d, all sockets, either sign | covers the use |
| 5.13(a) | sc E ≤ sc F; sc E = X^A, sc F = ⊥ | toll 0; toll ℓ(X^A) − 0 | agrees with the order of zones |
| 5.13(a), meets | ℓ(B ⊓ E) = ℓ(B) = ℓ(B ⊓ F) | 4.10(a) at (E, B ⊓ F, B): ℓ(E ⊓ B) − ℓ(E ⊓ B ⊓ F) ≤ 0 | zone(K) is the meet |

**Duplication audit.** Mathlib: `LatticeCon.ker` (C01); nothing else of Layers 0–5 is in Mathlib or the pinned Tau Ceti. Roadmaps: "strictification" elsewhere is of monoidal categories and A∞-algebras, another object; "plate" elsewhere is the station plate (named in the Conventions). ContinuousRankLatticesAndFiltrationsPartIII §3.3 owns the real-valued separation quotient of an isotone valuation and its universal property for monotone φ; 0.14 does not restate it (meet-preserving φ, any Γ, joins derived) and says so. RealisationOfMatrixRankFunctionals §5.1 owns real-valued length functions on submodule systems; 0.15 is the Γ-valued form on strict calculi (question above). The plan's one entry, 0.15, is reviewed as a statement: its hypotheses are those a text on strict calculi would use, its owner is still in a pull request, so it stands here in a section of its own that says where it belongs (C06 on the wording), and no roadmap, Mathlib or Tau Ceti states it.

Overlap check: read GlobalAndLocalRegisters, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII; nothing shared (the lists of roadmaps on main and of roadmaps closest by results are empty; markets, motors and the model of a motor are GlobalAndLocalRegistersPartII's and are cited, station plates are another object).

**Headline theorems.** From the Summary: the strictification theorem (3.7(c), proved in 5.13(c)); what a strictification identifies (3.7(d)) with its lattice form (0.14); the prices of a plate form a motor whose model is a strictification (4.12, 5.13(c)); integer actions (1.1). Only 0.14 is statable at the pins; the Conventions say so and name the others as not statable, with the carriers they lack (C02 on the rest of that paragraph).

Downstream use: the strictification theorem (3.7(c), the input VerticalFluxReductionPartIII takes), 9 clauses: scales D ≤ G → HyperfiniteLengthCategoriesPartII §1.2(b)–(c); length category C at G with a signature → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; object X and its cuts → §3.9 there; wires, sig(D), run, ψ_W → 1.2; powers X^A → ExtractionOfGaussianFlags §1.1(a); tight cuts with ℓ in R_D, legality, probes → 3.7(a) with HyperfiniteLengthCategoriesPartII §2.6 and HyperfiniteLengthCategories §§3.8, 4.9; strictification (K, pass) → 3.7(b); existence → 5.13(c); the model of the motor → GlobalAndLocalRegistersPartII §5.14 (read in its filed text only).

Downstream use: what a strictification identifies in lattice form (0.14), 6 clauses: lattices L, M → Mathlib `Lattice`; Γ → `LinearOrder`, `AddCommGroup`, `IsOrderedAddMonoid`; modular ℓ and w, w strictly increasing → hypotheses of the statement; φ keeping ⊓ with w∘φ = ℓ → hypothesis; order criterion and joins → 0.14(b)–(c); kernel and quotient → `Setoid.ker`, `LatticeCon.ker` (C01).

Downstream use: spellings of act(A) (2.3, used by VerticalFluxReductionPartII and RestrictionToSynchronizedIntervalsPartIII, VII, VIII), 4 clauses: map f : X → Y → HyperfiniteLengthCategoriesPartIII §3.12(a); descending arrow → §3.10(a) there; act(A) → 1.1(d); legality → HyperfiniteLengthCategories §4.11.

**Completeness and organisation.** Every section has a *Needs:* line, a status and a locator; every layer its Dependencies. The 49 Checks were read and evaluated; all are true except the degenerate case of C08, and each tests something. The organisation is the roadmap's own: Layer 0 has no counterpart in the sources, and the order 1.1 → 1.2 → 3.7 → 4.8 → … → 5.13 is forced by the *Needs:* lines; the sections of Layer 2 are independent of one another except 2.5 on 2.4. No process wording, machine path, LaTeX delimiter or pull-request number in the README.

Filed text: 13 sections and the Scope, Statuses, Notation and addition of §10 compared; departures: none (C03, C04 and C05 concern wording and locating numbers, not a statement or a status). Statuses are carried as filed (T1; "proved in the collection's Lean development" for §§1–13; written here for the classification of §1, §7(d), the Check, the dictionary and the addition of §10). The filed addition to DimensionModulesAndDefinableSubspaces §4.6 is 0.15, moved here because that roadmap is in a pull request. The general forms of 2.4(c) and 5.13(b) are added targets with the filed forms kept beside them as said to follow.

Source independence: 16 passages compared with 3 sources (4 of OAI26TSF, 1 of OAI26BSD, 11 files of OAI26lib, docstrings and statements), none reproduced; the longest shared run is 5 words of forced vocabulary ("enumerated cuts need not be tight" against the docstring of `Plate`); largest share OAI26lib, 15 of 20 section locators; contents compared with OAI26TSF Sections 7 and 12 (OAI26lib is a set of files with no table of contents): independent.

Research link: the strictification theorem is the library form of Lemma 7.16 and of the quotient by objects of flux zero after Definition 12.7 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", which that preprint and OpenAI (2026) on Birch–Swinnerton-Dyer use; README Summary and Manuscript paragraph, and OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance for plates, strictifications, the strictification theorem and the motor of a plate, carried by OAI26lib (HX/Plate.lean, PlateBuild/Done.lean, read at commit 25d68c0). Field: mathematics. No source author matches the pull request's author. 0.14 and 0.15 are proved in the README from Mathlib and DimensionModulesAndDefinableSubspaces.

## Not verifiable

- GlobalAndLocalRegistersPartII has no README on main, in an open pull request or on the board: its twelve cited sections were compared with its filed text, not with a design (C07).
- ExtractionOfGaussianFlags was read at the head of its board submission, which its own review asked to change; its §§1.1 and 2.4(a) were not among the points raised there.
- ExtractionOfGaussianFlagsPartIV §12, VerticalFluxReductionPartII and PartIII, and RestrictionToSynchronizedIntervalsPartIII, VII and VIII have filed texts and no design: what the README says of them (the Classification of 3.7(d), Downstream consumers) was compared with their filed texts only; the section ids the consumers use agree.
- Ownership against open pull requests was checked with the roadmap search over the open heads; ownership against board packages that have no design could not be checked beyond their filed texts.
- Automatic checks set aside as false positives: none. The 116 unresolved lines of the section check and the six "found nowhere" leads are true as stated and are not defects of this README.

## Source issues

- none

## For the human reviewers

- Order of the family: HyperfiniteLengthCategories and its Parts II, III, VI are board designs in the merge order; ExtractionOfGaussianFlags and GlobalAndLocalRegistersPartII are not in it. This roadmap has to enter after all six.
- Licence: the three sources are from the repository openai/math (Apache-2.0 per its LICENSE file, machine-written, not refereed); `sources.toml` records them with licence class `author-page` at raw file URLs of that repository.
- Manifest: OAI26lib is one key recorded at the URL of ER/HX/Plate.lean while its locator names 34 files; all 34 were read at the same commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5c6d74b1c12598db642ce7dce3e4be69e27c5d37", "job": "REV-DESIGN-VerticalFluxReduction", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
