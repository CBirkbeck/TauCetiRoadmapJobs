<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31673#issuecomment-7641544405 -->
Review (claude) of fee6203

Verdict: needs_changes

**Source independence:** 24 passages compared with 3 sources (Gest, RC26a, Mat16), none shared; largest share Gest, about 60 of about 70 locators; contents compared with Gest Lectures VI–VIII: independent, the order of Layers 2–4 being forced by the dependency lines of §§3.2, 3.7, 4.4 and 4.7.

**Research link:** The layers state the algebra of Stefanich rings of Scholze–Stefanich (Scholze's 2026 lecture notes, Lecture VI–VIII), on which Rodríguez Camargo (2025) models the two-level classes of his Cartier duality and which strengthens Gaitsgory's 1-affineness (2015); rests on the README and on Gest, RC26a and Gai15 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Eighteen of the 36 targets restate what RationalAnalyticPrismatization §§0.1–0.4 states on main, and the design claims their ownership

   A roadmap on main is existing work that later roadmaps cite; with this design the theory of Stefanich rings would have two owners, and an implementer could not tell which statement of, say, Gest Proposition 6.10 is the one to formalise. `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` on main states, for an arbitrary Stefanich ring and its fixed uncountable regular κ: `StRing`, Gestalten, `O(X)_n`, maps, `(B/A)_n` and Proposition 6.2 (§0.1, line 49); the initial ring, `Gest(C)`, levelwise limits and shifting (laws of §0.1, lines 57–61); n-affine maps and Proposition 6.6 with the same list "composition, base change, diagonals, retracts and limits" (§0.2, lines 72 and 82); n-prim and n-proper maps, Propositions 6.10 and 6.13 and the rigidity criterion 6.14 (§0.3, lines 94 and 106); n-suave and n-étale maps, Propositions 6.18, 6.20, 6.21 and Lemma 6.22 (§0.4, line 117). Its scope paragraph (line 2052) says it owns "Layer 0: higher presentable categories, Stefanich rings, n-affine, n-prim, n-proper, n-suave and n-étale maps". The design's own coincidence table (Scope and ownership, lines 978–996) marks these rows "same", yet the paragraph above it (lines 956–962) says "This roadmap owns … the name `StRing`, Gestalten and their rings …" and line 976 says of the roadmap on main "It does not consume this roadmap". The sections concerned are §§0.1, 0.2, 0.3, 1.1, 1.2, 1.6, 2.1, 2.2, 3.1–3.4, 3.6 (the definition), 3.7, 4.2–4.4 and 4.7; the headlines "Stefanich algebras are sequences of relative algebras", "Stability" and "Ambidexterity", and the first half of "Rigidity and levels", are among them. The supplier this design builds on agrees with main and not with the design: PresentableNCategories §5.3, at the head of its open pull request (#5451), says "This colimit is the ∞-category `StRing` of Stefanich rings of RationalAnalyticPrismatization §0.1", and its scope says the name and further theory "are that roadmap's".

   RationalAnalyticPrismatization is on main and earlier in the merge order, so it can be consumed. The smallest change: cite RationalAnalyticPrismatization §§0.1–0.4 for the coinciding statements (in each `*Needs:*` line and in `## Exact supplier contracts`), and keep as targets here only what that roadmap does not state: the "every regular κ" form of the definitions, naturality and transitivity of relative algebras (§0.2), κ-presented algebras (§0.4), the base-change comparison maps (§0.5), Gestalten of anima (§§1.3, 5.3–5.5), the lemmas of §§1.4, 1.7, 4.1, the effect of shifting on the five classes (§1.6, second bullet), Lemma 6.15 (§3.5), the comparison of the two notions of rigidity (§3.6), limits of suave algebras (§4.5), §§5.1–5.2 and Layer 6; the Summary's headlines and the ownership paragraph then name those. The correction of the index in Proposition 6.10 (ii) is a fact about the source and can stay as a remark beside the citation. If the intention is the opposite transfer (the package's target document says the layer on main "is replaced, not consumed", by a later change to that roadmap), that is not something this design can do: a layer of a roadmap on main keeps its statements, and the decision is the maintainers' (see the last section).

2. **F02** (P1) §4.3 (i) asserts that the comparison maps of §0.5 are equivalences for n-suave maps, which fails for the countable set over `Gest(D(ℚ))`

   In §4.3 (i), line 669, after the statement of Gest Proposition 6.18 (i), the text adds "dually, the comparison maps of §0.5 are equivalences for m ≥ n". The source does not say this (its proof computes the base change as the duals `(g^*_m (B/A)^!_m)^∨`, Gest line 2156 and lines 2177–2194, and never identifies it with `g^*_m (B/A)_m`), and it is false at m = n. Take X = `Gest(D(ℚ))`, B the ring of `ℕ_X`, which §5.3 (a) makes 0-suave over X, and g the map to `Gest(D(ℚ[x]))`. By §5.4 (second Check) `(B/A)_0 = ∏_ℕ ℚ`, so `g^*_0 (B/A)_0 = (∏_ℕ ℚ) ⊗_ℚ ℚ[x]`, the polynomials whose coefficients are sequences. By §4.5 (ii) the base change of the product `∏_ℕ A` is `∏_ℕ C`, with `(B ⊗_A C/C)_0 = ∏_ℕ ℚ[x]`. The comparison map is the inclusion of sequences of bounded degree, which misses `(x^i)_i`. (At m = 1 the map is an equivalence in this example, `∏_ℕ = ⊕_ℕ` in `Pr^L_κ`; in general it is the canonical map `g^*_m Hom((B/A)^!_m, 1) → Hom(g^*_m (B/A)^!_m, 1)`, an equivalence when `(B/A)^!_m` is dualizable.)

   The smallest change: replace the clause by "the relative algebras of the base change are the duals `Hom(g^*_m (B/A)^!_m, 1)` for m ≥ n; the comparison map of §0.5 is the canonical map from `g^*_m Hom((B/A)^!_m, 1)`, an equivalence when `(B/A)^!_m` is dualizable", and add the example above as a Check of §4.3. With it the example reads `Hom(⊕_ℕ ℚ[x], ℚ[x]) = ∏_ℕ ℚ[x]`, as it should. The sentence of §0.5 (line 195) that "the base-change results of Layers 2–4 identify the maps for which the comparison maps are isomorphisms from some level on" then holds for affine and prim maps and, for suave maps, only where the coalgebra is dualizable; say so there.

3. **F03** (P2) §4.1 dualizes adjunctions between dualizable objects only, while §§4.2 and 4.3 dualize adjunctions at `(B/A)^!_m`, which is not known to be dualizable

   An implementer who formalises §4.1 as stated (a biequivalence on the full sub-bicategory of dualizable objects, lines 613–619) cannot derive from it what the next two sections use. §4.2, second bullet (lines 644–646), says that without dualizability the right adjoint of the counit `(B/A)^!_m → 1` is the stronger condition: that implication is the passage from `c ⊣ f^!` to `(f^!)^∨ ⊣ c^∨` under `Hom(−, 1)` for an object that is not assumed dualizable. The proof of Proposition 6.18, which §4.3 follows (its `*Needs:*` line 673 lists §§4.1–4.2), does the same: "This dualizes, under internal mapping to the unit" for `1 → (B/A)^!_m → 1` with no dualizability hypothesis (Gest lines 2159–2166), and again for `g^*_m (B/A)^!_m` (Gest lines 2168–2176). For a merely n-suave map nothing makes `(B/A)^!_{n+1}` dualizable (§4.7 gives it only when the diagonal is n-suave too).

   The smallest change: state in §4.1, before the restriction to dualizable objects, that for `M ∈ CAlg(nPr)`, n ≥ 2, `X ↦ Hom_M(X, 1)` extends to a pseudofunctor from the 1-cell opposite of `h₂^κ M` to `h₂^κ M` (on 1-cells the adjoint of the composition `Hom_M(X, Y) ⊗ Hom_M(Y, 1) → Hom_M(X, 1)` of PresentableNCategories §3.5, which is κ-good), so that `F ⊣ G` implies `G^∨ ⊣ F^∨` for all objects by Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`; the biequivalence on dualizable objects and the "if and only if" then stay as they are. Tested on the Check of §4.1: the fold `⊣` the diagonal dualizes to itself, as before.

4. **F04** (P2) The commutative coalgebra `(B/A)^!_m` rests on an opposite symmetric monoidal structure and an oplax left adjoint that no cited section provides

   §4.2 (first bullet, line 641) makes `(B/A)^!_m` a commutative coalgebra because "`f_{m♯}` [is] oplax symmetric monoidal as the left adjoint of a symmetric monoidal functor", and the Conventions (lines 51–52) define a coalgebra as an algebra of `Cᵒᵖ` "with the opposite symmetric monoidal structure"; §4.5 (i) and §4.3 state isomorphisms "as commutative coalgebras". The `*Needs:*` line of §4.2 cites GeneralizedCohomology §2.11 "(relative adjunctions, for the oplax structure)" and EnhancedDerivedSheaves §E5:abstract.2 "applied to the opposite", and the supplier contract (lines 1080–1081) says §2.11 gives "dually, the left adjoint oplax". I read §2.11 on main: it constructs the relative right adjoint of a functor that preserves coCartesian transport and proves that the right adjoint `R^⊗` of a monoidal functor preserves inert edges (`TauCetiRoadmap/GeneralizedCohomology/README.md`, lines 1747–1759); it states nothing about left adjoints or oplax functors. EnhancedDerivedSheaves §E5:abstract.1–.2 define symmetric monoidal ∞-categories as coCartesian fibrations and their algebras; neither constructs the symmetric monoidal structure on the opposite. That this is a real missing piece and not a formality is recorded on main by another roadmap: `TauCetiRoadmap/HabiroCohomologyFoundations/README.md`, line 2499, asks for exactly the dual cartesian fibration and the identification of oplax symmetric monoidal functors.

   The smallest change: add to Layer 4 a section of its own, with a sentence saying it belongs with EnhancedDerivedSheaves Layer E5:abstract, stating (a) the symmetric monoidal ∞-category `Cᵒᵖ` of a symmetric monoidal ∞-category C (HA Remark 2.4.2.7) and (b) that a left adjoint of a symmetric monoidal functor is oplax symmetric monoidal, hence sends the unit to a commutative coalgebra; cite it from §§4.2, 4.3 and 4.5, and remove "and, dually, the left adjoint oplax" from the contract of GeneralizedCohomology §2.11. §4.6 needs only the lax right adjoint and the projection formula and is not affected.

**Summary.** The design is careful and almost all of its mathematics checks out against the notes, but it cannot be accepted as it stands: half of its targets, including three of its four headline theorems, are statements that RationalAnalyticPrismatization Layer 0 already makes on main, and the design claims ownership of them instead of citing them. One clause of §4.3 (i) is false (the roadmap's own countable-set example refutes it), and two inputs of Layer 4 have no provider: dualization of adjunctions for objects not known to be dualizable, and the coalgebra structure of `(B/A)^!_m`. There are four findings, three small corrections and two format notes.

## C01 — The marker "Every regular κ" at the head of §4.4 covers Proposition 6.20, whose input §4.3 is stated for uncountable κ

The Conventions say that a statement so marked holds for all regular κ. In §4.4 (lines 677–680) the marker is followed by the definition of n-étale and, with no change of hypothesis, by "prove (Gest Proposition 6.20)", whose `*Needs:*` are §§4.2–4.3; §4.3 carries no marker and so assumes κ uncountable. The plan's entry for 4.4 has the split ("Every regular κ: … n-étale … κ uncountable: base change …"). Write the split in the README as §0.3 and §0.4 do.

## C02 — Layer 0 needs §1.5 and uses §1.1, while Layer 1 needs Layer 0

Target by target the order is sound (§0.1, then §1.5, then §0.3), but the layer lines form a loop: Layer 0's Dependencies list "§1.5 (for §0.3)" (line 218) and Layer 1's list "Layer 0" (line 392). Moreover §0.2 uses "the structure map `nPr → A_{n+1}` (§1.1)" in its statement (line 126) without listing §1.1 on its `*Needs:*` line (line 135), and §0.3's second bullet uses the initial ring of §1.1. Either list §1.1 in §0.2 and give Layer 1's dependency section by section ("§§1.1 and 1.5 need §0.1 only"), or move the two short sections before §0.3; the choice is the author's.

## C03 — In §5.5 (a) the fibres of the iterated diagonals are not only the `B^j(G)`

The route says the iterated diagonals of `B^{n+1}(G)_X → X` have homotopy fibres `B^j(G)`, 0 ≤ j ≤ n + 1 (lines 836–837). The diagonal after the one with fibre G is a monomorphism of anima, with fibres empty or a point, and the later ones are equivalences. §5.3 (d) holds trivially there (`Fun(∅, V) = 0`, and the limit over a point is the identity), so (a) stands; add the two cases to the sentence so that the induction is complete.

## N01 — "A proof follows the cited proof" (Conventions, "Statement level", lines 78–79) reads as making the source's route mandatory

A `*Needs:*` line lists what a statement and one route need; an implementer may prove it otherwise. "The inputs of the cited proof are listed on the *Needs:* line" says what is meant.

## N02 — "exactly not n-affine" in the Examples of Layer 5 (line 858) is unclear

§5.5 proves that `B^{n+1}(ℤ/2)_X` is not n-affine; it does not prove that it is (n + 1)-affine. "is 0-proper and not n-affine" is what the layer shows.

## Questions for the author

- §1.4 is stated for every object N of `2Pr` and every map of κ-small anima, while the cited places (Gest Theorem 3.4, Example 3.5, §§8.3–8.4) give sets and N = `1Pr`, as the section says. I checked the general statement by the argument "`id = colim_k i_k p_k` in `End(Fun(K, Ani) ⊗ x)`, so a compatible cone `q_k` factors uniquely through `colim_k i_k q_k`", and found no obstruction; would a route sentence of that kind be added, so that the section names its inputs as §1.7 does?
- For κ = ℵ₀ and a finite anima such as S¹, evaluation `Fun(S¹, Ani) → Ani` sends the compact generator to ℤ and is not ℵ₀-good. §1.3 and §1.4 are not marked "every regular κ", so nothing is wrong; is the uncountability hypothesis worth a negative Check there?

## Verified sound

**Sampled locators (15 targets), read in the author copy of the notes and in RC26a.** All fifteen stand where cited, with the hypotheses stated. 0.1: Definitions 1.26 (p. 14, Gest line 399), 3.13 (p. 28, Gest line 959), 6.1 and footnote 17 (p. 47, Gest lines 1712, 1742), §7.4 (p. 65, Gest line 2472). 0.2: paragraph after Definition 6.1 and footnote 18 (Gest lines 1721–1738). 0.3: Proposition 6.2 (pp. 47–48, Gest lines 1740–1784). 1.4: Theorem 3.4 and Example 3.5 (p. 23, Gest lines 742–775), §§8.3–8.4 (p. 66, Gest lines 2538–2542); they support the case of sets and `1Pr`, as the README says. 1.5: Lemma 6.3 (p. 49, Gest line 1791) and the paragraph after Definition 6.5 (p. 51, Gest lines 1874–1877). 2.2: Proposition 6.6 (p. 51, Gest line 1878). 3.1: Definition 6.9 (p. 52, Gest line 1944). 3.3: Definition 6.12 (p. 54, Gest line 2057). 3.7: Proposition 6.14 (p. 55, Gest line 2081). 4.1: discussion after Definition 6.16 (p. 56, Gest lines 2125–2132) and proof of 6.18 (p. 57). 4.4: Definition 6.19 and Proposition 6.20 (p. 58, Gest lines 2214–2220). 4.6: Lemma 6.22 (p. 59, Gest line 2252). 4.7: Proposition 6.21 (p. 58, Gest line 2225). 5.2: Proposition 8.1 (1) (p. 67, Gest line 2567). 6.2: RC26a Definition 2.5.1 and Remark 2.5.2 (1)–(3) (p. 19, RC26a lines 897–925). Also read: Lemmas 6.11, 6.15, 7.6, Propositions 6.4, 6.10, 6.13, 6.18, 7.5, §§8.1–8.6, Corollaries 4.6, 8.14–8.16, Remark 4.9, the paragraph after Theorem 7.1 (p. 60); Mat16 Definition 3.18 (Mat16 line 933); Gai15 Definition 1.3.7 (Gai15 line 527) and Theorems 2.1.1, 2.2.2, 2.2.6; Ste23 Theorems 1.0.3–1.0.5, 3.3.2, 5.4.2. The printed page numbers of the notes equal the positions used.

**Library declarations opened at the pins.** Mathlib: `SSet.Quasicategory` (`Mathlib/AlgebraicTopology/Quasicategory/Basic.lean`), `CategoryTheory.Bicategory.Adjunction` and `CategoryTheory.Pseudofunctor.mapAdjunction` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`), `Bicategory.Opposite.bicategory` (`Mathlib/CategoryTheory/Bicategory/Opposites.lean`; its docstring confirms that only 1-cells are reversed, as §4.1 needs), `Cardinal.IsRegular` (`Mathlib/SetTheory/Cardinal/Regular.lean`). Tau Ceti: `SSet.spaces` (`TauCeti/AlgebraicTopology/Quasicategory/Spaces/Basic.lean`), `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`), `TauCeti.Biequivalence` (`TauCeti/CategoryTheory/Bicategory/Biequivalence.lean`). All seven exist. The README's statement that the pins have no κ-compact objects, presentable ∞-categories or ∞-categories of algebras and modules agrees with what I found under `TauCeti/AlgebraicTopology/Quasicategory` (symmetric monoidal ∞-categories and operad maps are there; no ∞-category `CAlg(C)`).

**Dependency check.** Output: `candidate: StefanichRings is not in the merge order yet; checked as if placed after PresentableNCategories (the intake inserts it when its design is accepted)` and `depcheck: 37 roadmaps, 164 edges, 0 problem(s)`. No UPWARD or CYCLE line. The README has no `gap:` token and no "must provide" line; the three statements the plan lists as planned for suppliers are stated here as §§1.4, 1.7 and 4.1, each with the sentence saying where it belongs, which is the right form while PresentableNCategories is a pull request.

**Elaboration.** Not available in this lane; the design has no `Suggested.lean`, and the README says that no headline is statable at the pins.

**Adversarial table (sampled targets, headlines, targets of findings).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.2 relative algebras | R → S, n = 0; identity | `f_{0,*}(1) = S ∈ CAlg(D(R))`; image in `CAlg(Ani)` is `Hom(1, S) = B_0`; identity gives 1 | true | none |
| 0.3 Proposition 6.2 | C = `Fun(Δ[1], D(R))`; A initial | `End_C(1) = lim_{Δ[1]} R = R`, so image of `(B/A)_0` is A, `B_1 = C ≠ D(R)`: not essentially surjective; initial base gives the tower of PresentableNCategories §5.3 | true | cite main (R01) |
| 0.5 Check | `k[x]`, `k[y]` over k | pushout of multiplicative monoids injects into `k[x, y]` with image `{p(x)q(y)}`; `x + y` irreducible, not in it | true | none |
| 1.1 Check | C = `1Pr`, C = Ani | `Map_{1Pr}(Ani, Ani) = (Ani^κ)^≃`; C = Ani gives `(∗, Ani, 1Pr, …)` | true | none |
| 1.4 ambidextrous local systems | N = `1Pr`, L two points, M = ∗; L = ∅; N = Ani (not in `2Pr`); κ = ℵ₀ with K = S¹ | fold `(a, b) ↦ a ⊔ b` is left adjoint to the diagonal, product is not colimit-preserving; L = ∅ gives a zero object; in Ani `∗ ⊔ ∗ ≠ ∗ × ∗`; at ℵ₀, `ev` sends the generator to ℤ, not compact | true for uncountable κ, as stated | none (question) |
| 1.5 Lemma 6.3 | n = 0; A = Gest(V), n = 1 | n = 0: `Mod_{A_0}(Ani) → A_1`, `G(1) = Hom(1, 1) = A_0`; n = 1: identity | true; the README's `Mod_{A_n}(nPr)` is the right reading at n = 0 | none |
| 1.6 shifting and classes | n-prim | σf n-prim asks m ≥ n + 1 in `A_{m+2}`, i.e. levels ≥ n + 2 of f: (n + 1)-prim | true | none |
| 1.7 (b), (c) | I empty; I two points, `X_i = Ani` | (b): `F^L F` = initial functor = empty colimit; (c): `F F^R(a) = a ⊔ a` | true | none |
| 2.2 Proposition 6.6 | `lim_j D(k[t]/t^j)`; retracts | `k((t)) ⊗ k[t]/t^j = 0`, so (i) fails for the completion: not 0-affine; a retract B′ over A′ is a retract of `B ⊗_A A′` | true | cite main (R01) |
| 3.1 n-prim | κ = ℵ₀, `k → k[x]`; identity | restriction sends `k[x]` to `⊕_ℕ k`, not compact: not 0-prim at ℵ₀; 0-prim for uncountable κ | true | cite main (R01) |
| 3.2 (ii) index | n = 0, m = 0 | the proof gives `(B/A)_m = colim` in `CAlg(A_{m+1})`, m ≥ n; the printed `CAlg(A_m)` would be `(B/A)_{m−1}` | README's correction is right | none |
| 3.3 iterated diagonals | k = 0, 1, 2; Y = X | `Y^{∅/X} = X`; `Y ×_X Y`; `Y ×_{Y ×_X Y} Y = Y^{S¹/X}`; identities | true | cite main (R01) |
| 3.6 Check, 3.7 | `Fun(Δ[1], D(k))`; `D(k[x])` | `δ_*F(a, b) = F(max(a, b))`; lax map at (0, 1) for G corepresented by (1, 1): `0 → k`, not invertible, so (ii) fails while (i) holds (evaluation at 0); `k[x]` perfect over `k[x, y]` | true: 0-prim, not 0-proper | cite main for 6.14 (R01) |
| 4.1 duals | M = `1Pr`, diagonal and fold | `(a × x) ⊔ (b × x) = (a ⊔ b) × x`; fold has no left adjoint: `Map(L(∗), (∗, ∗)) = ∗ ≠ ∗ ⊔ ∗` | true on dualizable objects; used beyond them | R03 |
| 4.2 n-suave | `k[x]`; `k × k`; identity | `(∏_ℕ k) ⊗ k[x] ≠ ∏_ℕ k[x]`: no left adjoint; sum is left adjoint to the diagonal, `(B/A)^!_0 = k ⊕ k` | true; coalgebra structure unowned | R04 |
| 4.3 (i) | `ℕ_X` over `Gest(D(ℚ))`, g to `D(ℚ[x])`, m = 0 and m = 1 | m = 0: `(∏_ℕ ℚ)[x] → ∏_ℕ ℚ[x]` misses `(x^i)_i`; m = 1: `∏_ℕ D(ℚ) ⊗ D(ℚ[x]) = ∏_ℕ D(ℚ[x])`; coalgebra side `⊕_ℕ ℚ ⊗ ℚ[x] = ⊕_ℕ ℚ[x]` correct | added clause false | R02 |
| 4.4 Proposition 6.20 | marker | §4.3 only for uncountable κ | hypothesis unclear | C01 |
| 4.6 Lemma 6.22 | `D(k) → D(k × k)`; `D(k) → D(k[x])` | `f_♯ = f_* = ⊕` preserves perfect complexes; restriction sends `k[x]` to `⊕_ℕ k`, not dualizable, and there is no left adjoint | true; left adjoint needed | none |
| 4.7 Proposition 6.21 | `G_a` over k, m = 0, 1; n = 0 range | m = 1: restriction two-sided adjoint; m = 0: no left adjoint; criterion applied in `A_{m+2}`, m + 2 ≥ 3, matching PresentableNCategories §8.2 | true; range m ≥ n + 1 sharp | cite main (R01) |
| 5.2 Proposition 8.1 (1) | diagonal with its projection as retraction | hypotheses of §3.5 met: Δf (n + 1)-affine, n-prim, section (n + 1)-affine | true | none |
| 5.3 (a), (d) | L two points over the initial ring; L = ∅ | product is the right adjoint of the diagonal of Ani, not colimit-preserving: 0-étale, not 0-prim; `Fun(∅, V) = 0` | true | none |
| 5.4 | ℕ over `D(ℚ)`; two points over the initial ring | `(∏_ℕ ℚ)/(⊕_ℕ ℚ)` killed by every `e_j`: not 0-affine; `∗ × ∗ = ∗` | true | none |
| 5.5 (a)–(c) | G = ℤ/2, R = ℚ; R = 0; G = 0 | `H^*(G, R) = R`; `C_*(B^{j−1}G; R) = R` for j ≥ 2; point `→ ℕ_X` 1-affine by cancellation; zero ring and trivial group make everything an isomorphism | true | C03 |
| 6.2 (a)–(d) | `Spec ℤ[T] → Spec ℤ`; `Λ × Λ`; identity | both sides: 0-prim, 1-suave, not 0-suave; 0-étale and 0-proper; `f_{1♯}D(Y)` dualizable with dual `D(Y)` by §4.6 since f′ is 1-prim and 1-suave, so the two level-one conditions agree | true | none |
| 6.3 (b) | f 0-affine | `B_1 = Mod_{(B/A)_0}(A_1)` stable; `(C/A)_0` underlies `(C/B)_0` | true | none |

**Supplier citations.** PresentableNCategories is read at the head of its open pull request (#5451); the others on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PresentableNCategories §5.2 | yes | yes | embeddings, right adjoint `End(1)` |
| 0.1 | PresentableNCategories §5.3 | yes | yes | names RationalAnalyticPrismatization as owner of `StRing` (R01) |
| 0.2 | GeneralizedCohomology §2.11 | yes | yes | lax right adjoint |
| 0.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *commutativeAlgebras* |
| 0.2 | PresentableNCategories §3.4 | yes | yes | |
| 0.2 | PresentableNCategories §5.1 | yes | yes | |
| 0.3 | PresentableNCategories §1.4 | yes | yes | colimits as limits along right adjoints |
| 0.3 | PresentableNCategories §3.3 | yes | yes | uncountable κ |
| 0.3 | PresentableNCategories §3.4 | yes | yes | `CAlg(Mod_A(C)) ≃ CAlg(C)_{A/}` |
| 0.3 | PresentableNCategories §4.1 | yes | yes | |
| 0.3 | PresentableNCategories §6.3 | yes | yes | dualizable module categories |
| 0.4 | PresentableNCategories §3.3 | yes | yes | |
| 0.4 (Check) | PresentableNCategories §5.5 | yes | yes | in its Checks, for ℵ₁ |
| 1.1 | PresentableNCategories §3.4 | yes | yes | |
| 1.1 | PresentableNCategories §5.1 | yes | yes | |
| 1.1 | PresentableNCategories §5.3 | yes | yes | Check on the initial object |
| 1.1 (Check) | PresentableNCategories §0.2 | yes | yes | `Map(Ani, C) ≃ (C^κ)^≃` |
| 1.2 | PresentableNCategories §1.3 | yes | yes | |
| 1.2 | PresentableNCategories §3.3 | yes | yes | |
| 1.2 | PresentableNCategories §5.3 | yes | yes | terminal sequence in Checks |
| 1.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit* |
| 1.3 | PresentableNCategories §1.3 | yes | yes | κ-small limits in `Cat∞`, uncountable κ |
| 1.4 | PresentableNCategories §1.4 | yes | yes | |
| 1.4 | PresentableNCategories §1.5 | yes | yes | κ-semiadditivity |
| 1.4 | PresentableNCategories §2.2 | yes | yes | the formula stands in its Checks |
| 1.4 | PresentableNCategories §3.4 | yes | yes | |
| 1.4 | PresentableNCategories §5.1 | yes | yes | |
| 1.4 | PresentableNCategories §7.1 | yes | yes | `h₂^κ` for objects of `nPr`, n ≥ 2 |
| 1.4 | PresentableNCategories §7.2 | yes | yes | |
| 1.4 | PresentableNCategories §7.4 | yes | yes | |
| 1.5 | PresentableNCategories §5.2 | yes | yes | |
| 1.5 | PresentableNCategories §6.2 | yes | yes | hypotheses cover the use |
| 1.5 | PresentableNCategories §6.3 | yes | yes | |
| 1.6 | PresentableNCategories §3.4 | yes | yes | |
| 1.6 | PresentableNCategories §5.1 | yes | yes | forgetful functors |
| 1.6 | PresentableNCategories §7.1 | yes | yes | |
| 1.6 | PresentableNCategories §7.2 | yes | yes | independence of the level |
| 1.7 | PresentableNCategories §1.3 | yes | yes | |
| 1.7 | PresentableNCategories §1.4 | yes | yes | |
| 1.7 | PresentableNCategories §3.5 | yes | yes | |
| 1.7 | PresentableNCategories §7.1 | yes | yes | |
| 1.7 | PresentableNCategories §7.2 | yes | yes | |
| 1.7 | PresentableNCategories §7.3 | yes | yes | |
| 1.7 | PresentableNCategories §7.4 | yes | yes | |
| 1.7 (Check) | PresentableNCategories §4.1 | yes | yes | in its Checks, over ℤ |
| 2.1 (Check) | PresentableNCategories §5.2 | yes | yes | `Sp` not in the image |
| 2.2 | PresentableNCategories §4.1 | yes | yes | base change of module categories |
| 2.2 | PresentableNCategories §6.3 | yes | yes | |
| 3.1 | PresentableNCategories §7.1 | yes | yes | |
| 3.1 | PresentableNCategories §7.2 | yes | yes | |
| 3.1 | PresentableNCategories §7.4 | yes | yes | Check at ℵ₀ there |
| 3.6 | PresentableNCategories §3.2 | yes | yes | |
| 3.6 | PresentableNCategories §3.4 | yes | yes | |
| 3.6 | PresentableNCategories §6.4 | yes | yes | `Pr^L_{κ,st} = Mod_{Sp}(1Pr)` |
| 3.6 | PresentableNCategories §7.1 | yes | yes | |
| 3.6 | PresentableNCategories §7.4 | yes | yes | strict linearity |
| 3.6 | EnhancedDerivedSheaves §E5:presentability.4 | yes | yes | *IsRigid*: locally rigid with compact unit |
| 3.6 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 3.7 (Check) | PresentableNCategories §2.1 | yes | yes | |
| 3.7 (Check) | PresentableNCategories §3.3 | yes | yes | |
| 4.1 | PresentableNCategories §3.5 | yes | yes | composition of internal Homs |
| 4.1 | PresentableNCategories §5.1 | yes | yes | |
| 4.1 | PresentableNCategories §6.1 | yes | yes | Check on `Ani^S` |
| 4.1 | PresentableNCategories §7.1 | yes | yes | |
| 4.1 | PresentableNCategories §7.2 | yes | yes | |
| 4.2 | PresentableNCategories §3.5 | yes | yes | |
| 4.2 | PresentableNCategories §§7.1–7.4 | yes | yes | |
| 4.2 | GeneralizedCohomology §2.11 | yes | no | lax right adjoints only; nothing oplax (R04) |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | no | algebras, not the opposite structure (R04) |
| 4.6 | PresentableNCategories §6.1 | yes | yes | |
| 4.6 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 4.6 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *PrL* |
| 4.6 | GeneralizedCohomology §2.11 | yes | yes | lax right adjoint suffices here |
| 4.7 | PresentableNCategories §§7.1–7.4 | yes | yes | |
| 4.7 | PresentableNCategories §8.1 | yes | yes | |
| 4.7 | PresentableNCategories §8.2 | yes | yes | n ≥ 3 there; used at m + 2 ≥ 3 |
| 5.3 | PresentableNCategories §7.4 | yes | yes | |
| 5.4 | PresentableNCategories §1.5 | yes | yes | |
| 5.4 | PresentableNCategories §6.3 | yes | yes | splitting for two factors, in Checks |
| 6.1 | PresentableNCategories §3.4 | yes | yes | |
| 6.1 | PresentableNCategories §4.1 | yes | yes | |
| 6.1, 6.2 | AnalyticStacks §7.3 | yes | yes | definitions and the three Checks used |
| 6.3 | EnhancedDerivedSheaves §E5:descent | yes | yes | *IsDescendable*, permanence, both Examples |
| 6.3 (Check) | AnalyticStacks §0.12 | yes | yes | fracture-square Check |

**Duplication.** Against Mathlib and Tau Ceti: nothing of this roadmap exists at the pins. Against roadmaps: R01. PresentableNCategories §6.2 (Lemma 6.3 in general) and §8.2 (the criterion) are cited by §§1.5 and 4.7 and not restated; AnalyticStacks §7.3 is cited by Layer 6. No open pull request changes this roadmap, and none drops an id it cites.

Overlap check: read PresentableNCategories, RationalAnalyticPrismatization, AnalyticStacks (§§0.12, 7.3 and its use in the other two); `StRing`, Gestalten, relative algebras, Proposition 6.2, the five classes with their stability, rigidity and ambidexterity: owner RationalAnalyticPrismatization Layer 0 on main (R01); full faithfulness on dualizable objects and the ambidexterity criterion: owner PresentableNCategories §§6.2, 8.2 (cited); the two-level classes of `1Aff_V`: owner AnalyticStacks §7.3 (cited).

**Headline theorems.** Four, from the Summary; each is made by the layers with the same hypotheses (§0.3; §§3.4; §4.7; §§3.7 and 5.5). None is statable at the pins, as the Conventions say.

Downstream use: Stefanich A-algebras as the colimit of the `CAlg(A_n)` (Summary, §0.3), 5 clauses: Stefanich ring A → §0.1 with PresentableNCategories §5.3; `(B/A)_n` → §0.2; transition functors and their left adjoints → §0.3 with PresentableNCategories §§3.4, 4.1; full faithfulness → §1.5 with PresentableNCategories §§6.2–6.3; colimit in `Pr^L_κ` → PresentableNCategories §1.4.

Downstream use: ambidexterity (Summary, §4.7), 6 clauses: map f → §0.2; diagonal Δf → Conventions and §0.5; n-prim → §3.1; (n + 1)-suave → §4.2, whose coalgebra has no provider (R04) and whose dualization step has none beyond dualizable objects (R03); `f_{m♯} ≅ f_{m,*}` → PresentableNCategories §8.2; preservation of dualizable objects → §4.6.

Downstream use: the comparison with the two-level classes (§6.2), 4 clauses: `1Aff_V` and its embedding → §6.1; κ-presented → §0.4; the six classes of AnalyticStacks §7.3 → that section; the classes here → §§3.1, 3.3, 4.2, 4.4, with §4.6 for the equivalence of the two level-one conditions.

**Copyright and arrangement.** Twenty-four passages were put beside the sources (the fifteen sampled statements, and the wording of §§1.7, 3.2, 3.4, 3.5, 4.3, 4.5, 5.4, 5.5 and of the Conventions on the cardinal): the statements agree in content, as they must, and in no place does the README reproduce a sentence, a displayed list or a proof plan of the notes; the routes of §§5.3 and 5.5 and every negative Check are the roadmap's own. Layers 2, 3 and 4 run in the order of §§6.3, 6.4 and 6.5–6.6 of the notes; that order is forced (§3.2 (i) and §3.7 need Layer 2; §4.4 needs §3.3 and §4.7 needs §§3.1–3.4), and the layers do not have the scope of those sections: Layer 1 gathers material from pp. 47–50, 54, 62–63 and 66, Layer 3 adds Lemma 6.15 and the comparison of rigidity, Layer 4 adds Proposition 7.5 and the lemmas of §§4.1 and 4.6, and Layers 5–6 have no counterpart. No table, figure or list is taken over.

Source independence: 24 passages compared with 3 sources (Gest, RC26a, Mat16), none shared; largest share Gest, about 60 of about 70 locators; contents compared with Gest Lectures VI–VIII: independent, the order of Layers 2–4 being forced by the dependency lines of §§3.2, 3.7, 4.4 and 4.7.

Research link: The layers state the algebra of Stefanich rings of Scholze–Stefanich (Scholze's 2026 lecture notes, Lecture VI–VIII), on which Rodríguez Camargo (2025) models the two-level classes of his Cartier duality and which strengthens Gaitsgory's 1-affineness (2015); rests on the README and on Gest, RC26a and Gai15 as read.

## Not verifiable

- Elaboration: this lane does not elaborate, and the design has no Lean file.
- The published versions of Mat16 (Adv. Math. 291) and Gai15 (Contemp. Math. 643): only the arXiv versions were read; the README cites the arXiv numbering, as the manifest says.
- Whether the comparison maps of §0.5 are equivalences for m ≥ n + 1 for every n-suave map (R02 settles m = n only): I found neither a proof nor a counterexample.
- Ownership against open pull requests was checked for the 39 whose files are available and, by search, for the others; nothing beyond R01 was found.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be the functor `B ↦ (B/A)_m` to `CAlg(A_{m+1})` for m ≥ n, as its proof computes; affects a stated result.
- **Misprint** in Gest at Lemma 6.3, p. 49: the source says the functor `Mod_{A_n}(1Pr) → A_{n+1}` for n ≥ 0; it should be `Mod_{A_n}(nPr)`, which for n = 0 is modules in anima over the monoid `A_0`; affects nothing.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says the map to the (n + 1)-affine truncation is surjective by Corollary 8.14; it should assume that map eventually suave, as Corollary 8.14 requires, which the statement of 8.1 (2) does not; affects the proof.

## For the human reviewers

- Scope: about 60 of 70 locators are to Gest, unpublished lecture notes on an author's page (February 2026, no arXiv or journal version; `packages/StefanichRings/sources.toml`); RC26a is an arXiv preprint. I searched the manifest and found no refereed source for the headline theorems.
- Ownership: `packages/StefanichRings/target.md` (line 124) says RationalAnalyticPrismatization Layer 0 on main "is replaced, not consumed", by a later change to that roadmap; the rules give main priority (R01). Which roadmap owns Stefanich rings is yours to decide.
- Licence: the notes are read from the author's own page, which states no licence; the README cites them by locator only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fee6203cf937885ba9673972e02f049f6982d29c", "job": "REV-DESIGN-StefanichRings", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
