<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35004#issuecomment-7730410680 -->
Review (claude) of 5335852

Verdict: needs_changes

**Source independence:** 14 passages compared with 10 sources, none shared beyond lists of hypotheses (closest: 1.4 against LM22 Definition 11.6, N03); largest share KOL23, 33 of 177 locators; contents compared with KOL23: independent (only Layer 9 draws on it, from its chapters 1, 2, 3, 4, 6 and 11 in an order of the roadmap's own); BMP23 §2.5, the next largest, is used in a different order across Layers 0–3.

**Research link:** the definitions are those in which BCHM (2006), Birkar (2011), Hacon–Witaszek (2020) and Bhatt et al. (2020) state the relative program, Hu–Keel (2000) Mori dream spaces, Donovan–Wemyss (2013) flops, Kuznetsov–Shinder (2023) Fano degenerations and Kollár (2023) KSB moduli; rests on those sources, read here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The basic set-up of 9.3 (c) uses "relative Mumford divisor" and "divisorial subscheme", which the roadmap never defines and no supplier provides

   A reader who wants to write down a KSB-stable family, or the groupoid `𝓜_(n,𝒜,v)(S)` of 9.4, cannot: the second bullet of the basic set-up (9.3 (c), lines 1678–1679) asks the `D_i` to be "relative Mumford divisors (KOL23, Definition 4.78, p. 178) and flat over S with divisorial subschemes as fibres", and these two terms occur nowhere else in the text except in the proof of (ii) (line 1710), which uses the definition ("it is relative Mumford, since smoothness at the generic points of the fibres is kept"). A citation is not a provider, and here the citation does not even close: KOL23 Definition 4.78 (KOL23 line 8878) defines a relative Mumford divisor as a relative, generically Cartier, effective divisor in the sense of its 4.29 whose fibres `X_s` are smooth at the generic points of `D_s`, and 4.29 (p. 156) is a separate definition with four conditions; "divisorial subscheme" is 4.20.2 (KOL23 line 7473, p. 151). The same sentence of the set-up also uses "relative Cartier divisor" (line 1683) with no provider named. This is the one layer where the dictionary's own headword is missing.

   The smallest change is to add, at the head of 9.3 (c), three definitions in the roadmap's words with their locators: a divisorial subscheme (a closed subscheme whose structure sheaf has no embedded points and whose support has pure codimension one; KOL23 4.20.2); a relative generically Cartier effective divisor (a closed subscheme `D ⊂ X` for which some open `U` has `f|_U` flat with (S₂) fibres, `X_s ∖ U` of codimension ≥ 2 in every fibre, `D ∩ U` a relative effective Cartier divisor and `D` the closure of `D ∩ U`; KOL23 4.29); and a relative Mumford divisor (such a `D` with every `X_s` smooth at the generic points of `D_s`; KOL23 4.78), naming where relative effective Cartier divisors come from. A Check that separates the notions would help: on `V(xy − t) → 𝔸¹_t`, a section through the node of the fibre over 0 is relative Cartier and not relative Mumford. Then (ii) of 9.3 can be read against the definition.

2. **F02** (P2) The reflexivity of the canonical sheaf in 0.2 (i) rests on the (S₂) property of the lowest cohomology sheaf of a dualizing complex, which no supplier states

   Everything after 0.2 uses a canonical divisor `K_X`, and (ii) obtains it from (i): `ω_X` is reflexive of rank one, hence `O_X(K_X)`. The step that makes `ω_X` reflexive (lines 197–199) is "it is (S₂) because the lowest cohomology sheaf of a dualizing complex is (S₂) (BMP23, p. 20)". BMP23 does say this at that place (BMP23 line 901), for an excellent integral scheme with a normalised complex, and gives a Stacks tag as its reason; it is a theorem of local duality, not a remark. The needs line of 0.2 lists SchemeAndStackFoundations §0.6, §2.19, §2.20 and §2.21. I read §2.21: it defines dualizing complexes, normalised ones, the unique normalising shift and its behaviour under localization, and coherent duality for `f^!`; it has no statement on the depth of the cohomology of a dualizing complex, and neither has any other roadmap on main or in an open pull request (I searched them for the Stacks tag and for a canonical or dualizing module being (S₂); §2.20 treats flat Cohen–Macaulay morphisms only, as the design itself says). So the proof route of the roadmap's first object has an input that nothing owns.

   The smallest change is to make it owned: either state it in 0.2 as a statement to prove ("for a Noetherian local ring `A` of dimension `d` with normalised dualizing complex `ω•`, the module `H^(−d)(ω•)` is (S₂)"), with its inputs on the needs line, or add it to SchemeAndStackFoundations §2.21 as a new unit and cite that. In the same place, 0.2 should say why the stalk of `H^(−δ(η))` at a point `x` is the lowest cohomology of the normalised complex there, namely `δ(η) − δ(x) = dim O_(X,x)`, since the (S₂) statement is local and normalised while 0.2 works with one global degree.

**Summary.** The design is careful and almost everything I recomputed is right: all the sampled source locators hold, every cited supplier section and library declaration exists, and the worked examples (the Atiyah flop, the run with scaling, the real quadric cone, the Fano indices) come out as stated. Changes are needed for two reasons: the definition of a KSB-stable family in 9.3 (c), on which the moduli pseudo-functor of 9.4 rests, uses two notions that are defined nowhere, and the proof that the canonical sheaf of 0.2 is reflexive rests on a fact that no supplier states. There are thirteen small corrections and five format notes, none blocking.

## C01 — `SchemeWeilDivisor.sheafMul` is multiplication by a rational function, not the product `O_X(D) ⊗ O_X(D′) → O_X(D + D′)`

1.5 (line 565), 5.1 (line 1012) and the Tau Ceti contracts (line 1889, "their products") cite `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheafMul` for the multiplication of the divisorial section ring and of the Cox sheaf. At the pin that declaration (`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/Sheaf.lean`) is, for a rational function `g`, the morphism `O_X(D) → O_X(D − div g)`. The products of sections are `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul`, with `sectionsMulLift` and `tensorPresheafHom`, in `TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/TensorProduct.lean`. Replace the name in the three places; `sheafMul` remains the right citation for 0.2 (ii) and for the section `χ(E)` of 5.1.

## C02 — The dimension function δ of 0.2 is used without a definition

0.2 (line 190) introduces "dimension function δ" and defines `ω_X` by it; neither the README nor SchemeAndStackFoundations §2.21 uses the term. It is definable from §2.21: `δ(x)` is the unique integer for which `ω•_(X,x)[−δ(x)]` is normalised, and the localization rule there gives `δ(x) = δ(η) − 1` at codimension-one points. One sentence saying so makes (i) and the last Check (the complex `R[3]` on a discrete valuation ring, where I get `δ(η) = 3`, `H^(−3) = R` and `H^(−1) = 0` as stated) readable against the supplier.

## C03 — Relative ampleness of an ℝ-Cartier divisor is used throughout Layer 2 and in 9.3 (a) but stated nowhere

"−D is f-ample" for an ℝ-Cartier `D` (2.1, 2.2, 2.5) and "`K_(X/C) + Δ` is f-ample (AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv)–(v))" (line 1669) have no provider: §1.7 (iv) is relative ampleness of invertible sheaves with the cone `Amp(X/S)`, and (v) defines ample ℝ-Cartier divisors only for `X` proper over a field. The two natural readings (a positive real combination of Cartier divisors with f-ample sheaves; class in `Amp(X/S)`) agree when `X` carries an f-ample sheaf, by (iv), which holds for the projective morphisms used here. State the definition once, in the Conventions or in 1.3 beside π-bigness, as 3.1 does for semiampleness.

## C04 — The route of 1.3 (ii) needs an ample divisor on S, which the hypotheses do not give

"For A ample on S and n large, `mD + nπ^*A` is linearly equivalent to an effective divisor" (lines 499–501) is the whole argument that `Mov(X/S)` lies in the closure of `Eff(X/S)`, and `S` is only Noetherian. I have no example where the inclusion fails, so this is a remark on the route, not on the statement: either add "when S carries an ample invertible sheaf (for instance S quasi-projective over an affine scheme, as in BCHM and OHT22)", or give an argument that does not twist from the base.

## C05 — The negative-definiteness step of the Check of 0.5 cites a section whose hypotheses do not cover it

The Check on `ℂ²/Γ` (lines 364–368) applies AlgebraicModuliForArithmeticGeometryPartII §4.5 to the minimal resolution of an affine quotient. §4.5 is stated for a regular two-dimensional scheme proper over a field. Say that the Check is run on a projective compactification (the statement is local at the point), or cite the localised form the route of §4.5 passes through.

## C06 — 5.1 (iii) is stated in every characteristic while its source works in characteristic zero, and the sketch treats a fixed K only

ADHL Proposition 4.2.2 (p. 29) is as cited, but the text's standing assumption is an algebraically closed field of characteristic zero. The argument given (two characters on `K⁰` differ by a homomorphism to `k^×`, which extends because `k^×` is divisible) is independent of the characteristic and I agree with it, but it compares two characters on one group `K`; "any two choice data" also needs two groups `K`, `K′`. Add the step (pass to `K + K′`: a character on `K⁰` extends to one on `(K + K′)⁰` with the divisor condition, again by divisibility) and say that the source assumes characteristic zero.

## C07 — HK00 Proposition 1.11 does not state that the cones `C_g` form a fan with support the effective cone

5.3 (lines 1111 and 1120–1121) attributes this to HK00 Proposition 1.11 "and its relative form". Part (2) of that proposition (HK00, p. 5) gives a decomposition of the effective cone into chambers with disjoint interiors, in bijection with the birational contractions with ℚ-factorial image; part (3) gives a fan, with support `Mov(X)`, from the SQMs. The statement the README makes is the one AAB25 §3.6 records (AAB25 lines 1682–1694: a fan with support `Eff(V/W)`, maximal cones `g^*Nef(V′/W) + Ex(g)`). Attribute the fan statement to AAB25 §3.6 and the chamber decomposition to HK00 1.11 (2).

## C08 — Two places use the ordinary double points of 0.6 without its hypothesis char k ≠ 2

Layer 6 allows every algebraically closed field, and the second Check of 6.1 says that `x² + y² + z² + t^m` is cDV "(section t, an A₁ point)". In characteristic 2, `x² + y² + z² = (x + y + z)²`, the section is not reduced, and the threefold `(x + y + z)² + t^m = 0` is singular along a surface, so it is not cDV. The same sentence speaks of cA points, which 6.1 defines for char k ≠ 2 only, so the intent is clear: add "for char k ≠ 2" to that Check. Likewise 7.2 defines nodal varieties through 0.6 over "k algebraically closed": add char k ≠ 2 there (KS25's Conventions, p. 9, assume characteristic 0).

## C09 — Several Checks use sections their needs lines do not list

0.5 (McKaySkewGroup §7.3 and AlgebraicModuliForArithmeticGeometryPartII §4.5), 3.4 (CanonicalModelsAndGonality §3.3), 6.3 (McKaySkewGroup §7.3), 7.4 (AlgebraicModuliForArithmeticGeometry §1.3 and the Plücker map), 9.2 (SchemeAndStackFoundations §4.15) and the forward uses of 2.4 in the Checks of 0.1, 1.1 and 1.3. List them, marked as used by the Check only, so an implementer of the definition is not held behind them. None creates a cycle: 2.4 (ii) proves `F·ℓ = −1` without 0.1.

## C10 — The downstream consumers name two roadmaps that exist nowhere, and give one of them ownership

TriangulatedGenerationAndDecompositionsDictionary and DonaldsonThomasTheoryDictionary (lines 1784–1789) are not on main, not among the open roadmap pull requests, not on the board and not in the merge order. "Exceptional objects and semiorthogonal decompositions belong there" hands objects to a roadmap a reader cannot find. Say that these are planned roadmaps outside this one, and that this roadmap does not state exceptional objects or semiorthogonal decompositions.

## C11 — The implication dlt ⇒ lc of 0.4 (i) needs the discrepancy estimate at snc points in every characteristic, and no route or supplier is named

For a divisor whose centre has generic point in the snc locus the definition of dlt says nothing, so lc needs `a ≥ −1` there: the estimate for a regular scheme with a strict normal crossings boundary of coefficients ≤ 1. LogCalabiYauPairs §2.3's local estimate is stated for local rings of normal varieties over a field. Say that the estimate is proved here for regular excellent schemes (it is the same computation), or list it as a statement of 0.4.

## C12 — The definition of cDV points in 6.1 is attributed first to a passage that uses the term without defining it

BW25 §1.5 (pp. 5–6, BW25 lines 278–300) speaks of complete local cDV singularities and of their ADE type; it does not define them. The definition then rests on the two sources the References mark as not read. Since "smooth or Du Val" is a choice (it makes smooth points cDV, as the third Check says), say that the form stated is the roadmap's, and cite BW25 for the use.

## C13 — "Excellent" and "projective morphism" have providers that the Conventions and the contracts do not name

Both stand in nearly every statement. Excellent rings and schemes are SchemeAndStackFoundations §0.21; projective morphisms are Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`). Add them to the Conventions and to the supplier contracts.

## N01 — Library declarations are followed by line numbers

The Mathlib and Tau Ceti contracts and the second Check of 0.2 give `file:line` for every declaration. All 32 are correct at the pin, but they drift with the next commit: keep the name and the file.

## N02 — The References carry reading notes

"Not read; cited by section only" (HL10, KM98, REI83) and "The text read has no printed pages, so it is cited by theorem" (CS25) describe the writing of the roadmap. "Cited by chapter" or nothing would do.

## N03 — Three sentences of 1.4 track LM22 Definition 11.6 one for one

The definition of a contraction of a face and (i), (ii) follow the three consecutive sentences of LM22 Definition 11.6 (LM22, p. 52) in the same order with words exchanged. Each is a short statement the mathematics nearly forces and no run of more than five words is shared, so this is not a finding; recasting (i) and (ii) as one statement about `NE(X/Y)` would remove the resemblance.

## N04 — "Standard" coefficients here exclude 1/2

9.3 (c2) follows KOL23 6.20.2 (`{1 − 1/j : j ≥ 3} ∪ {1}`), while BMP23 Definition 2.27 and HW23 use "standard coefficients" for `{1 − 1/m : m ≥ 1} ∪ {1}`. One clause saying so would spare a reader of Layers 0–4 a surprise; the last Check of 9.4 already tests it.

## N05 — In 4.2 (ii) the scaling divisor is given as a class

The definition asks `A ≥ 0`; `A = 4H − E` needs an effective member, for instance three general lines and the strict transform of a line through `p`.

## Questions for the author

- 3.1 (d) and 2.3–2.4 cite KM98 by chapter. Is the terminal minimal model of (d), with `Y` not required ℚ-factorial, a definition KM98 states in that form, or the roadmap's reading? I could not open the book.
- 5.2 (b): I did not reach OHT22 Definition 3.1 itself in the text (only its announcement in the introduction). Does it ask `Pic(X/U)_ℚ ≅ N¹(X/U)_ℚ` as written, or finite generation as AAB25 does?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Headline 1 / 0.3 (i) uniqueness of `Δ_Y` | `Y = X = ℙ¹`, `f = id`, `Δ = 0`; blow-up of `𝔸²` | `B = 0` and `B = [0] − [∞]` both `∼ 0`, only `B = 0` has `f_*B = 0`; difference `div_Y(β)` with `div_X(β) = 0` gives `β` a unit, so `div_Y(β) = 0` | holds | none |
| 0.3 discrepancy, sign | blow-up of origin of `𝔸²`, `Δ = 0`, two lines, three lines | `K_Y = f^*K + E`: `a = 1`; two lines `a = 1 − 2 = −1`; three lines `a = −2`; twisted complex `f^!ω ⊗ O(E)` gives 2 | holds, convention pinned | none |
| 0.3 Check, vertex of `xy = zw` | blow-up of `𝔸⁴` at 0 | `K = g^*K + 3E₄`, `Z̃ = g^*Z − 2E₄`, adjunction `a = 3 − 2 = 1` | holds | none |
| 0.1 (i)–(v), ℚ-factoriality | quadric cone, node, regular `X` | `2L = div(x)`; `mP` Cartier would give `deg(mF|ℓ) = 0` against `−m`; `√2·L` ℝ-Cartier | holds | none |
| 0.2 `ω_X = H^(−δ(η))` | DVR with `ω• = R[3]`; shift by 1 | `δ(η) = 3`, `H^(−3) = R`, `H^(−dim X) = H^(−1) = 0`; shift leaves `ω_X` | holds; (S₂) step unowned | R02, C02 |
| 0.4 classes | `(𝔸¹, [0])`; crossing lines; disjoint lines; cones of degree d | curve: no exceptional divisors, terminal and not klt; `a = −1` dlt, lc, not plt; disjoint lines plt, `⌊Δ⌋` reducible; `(a + 1)(−d) = d(d − 3)` gives `a = 2 − d` (0, −1, −2 for d = 2, 3, 4) | holds | C11 |
| 0.5 Du Val | `A₁` in char 2; smooth point; cubic cone | blow-up of `xy = z²` regular in every characteristic, `a = 0`; smooth excluded by definition; `a = −1` | holds | C05 |
| 0.6 / KOL23 10.40 | `xy = 0` in `𝔸²`; `y² = x³`; `x² + y² + z² + t^m` | rank 2 = dim Y ≠ dim X = 1 (the source's printed condition fails on the node); rank 1; rank 3 < 4 | README's correction right | none |
| 2.1 D-flip, direction | Atiyah flop; `c = 2`; reverse | `−F` ample, `F⁺ ∼ −F′` ample; (iii): `−(−D⁺) = D⁺` ample and strict transform `−D` ample on X | holds | C03 |
| Headline 2 / 2.4 Atiyah flop | charts of `Bl_(x,z)` | `z = xu, y = uw` and `x = zv, w = vy`, `u = 1/v`; `(x, z)O_X = (x)` on chart 1 cuts the strict transform of `x = z = 0`; `F·ℓ = −1`; `div(x) = P + P′` | holds | none |
| 3.1 conventions (a)–(c) | `(ℙ², 3 lines)` and blow-up of a node; curve of genus ≥ 1; `ℙ¹` | `K_Y + Δ_Y = f^*(K + Δ) + (1 − 2 + 1)E`; (b) yes, (a) no (`E` contracted by `φ⁻¹`), (c) no (not a birational contraction); `deg K_(ℙ¹) = −2` | holds | none |
| Headline 3 / 4.2 scaling | `Bl_p ℙ²`, `A = 4H − E`; `A = 2H − E` | `(K + tA)·E = t − 1`, `(K + tA)·(H − E) = 3t − 2`: nef iff `t ≥ 1`; `(K + A)·(H − E) = 1 ≠ 0` so only `E`; on `ℙ²` `λ₁ = 3/4 ≤ λ₀`; for `2H − E`: `t − 1`, `t − 2`, nef iff `t ≥ 2` | holds | N05 |
| 1.3 cones | `Bl_p ℙ²`; node over `Z` | `Nef = ⟨H, H − E⟩`, `Eff = ⟨E, H − E⟩`; `F′ ∼ −F` so `Eff = N¹`, `Nef = ℝ_(≥0)[−F]`, `Mov = N¹` | holds; route of (ii) | C04 |
| Headline 4 / 5.1 Cox sheaf over ℝ | `χ(2L) = x` and `−x` on `xy = z²` | `u² = x`, `v² = y`, `uv = z`; `u′² = −x`, `v′² = −y`, `u′v′ = −z`; an odd `w` with `w² = −u′²` has `w(1, 0)² = −1`; `Ext¹(ℤ/2, ℝ^×) = ℤ/2` | holds | C01, C06 |
| 5.3 Mori fan | `ℙ¹ × ℙ¹`; `Bl_p ℙ²`; node | one cone; `⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩ = Eff`; two half-lines cover `N¹` | holds; attribution | C07 |
| 6.1 cDV, cA | `xy = zw`; `x² + y² + z² + t^m`, also char 2; cubic cone | section `z = w`: `xy = z²`; rank 3; in char 2 the form is a square and the section non-reduced; multiplicity 3 | holds for char ≠ 2 | C08 |
| 6.3 simple | small resolution; `A₂`; `A₁ × 𝔸¹` | one `ℙ¹`; two `ℙ¹`; BW25 Corollary 5.2: `ℂ[[y]]` | holds | none |
| 6.4 contraction algebra | Atiyah | `I·(x, w) = x·m`, so `I·I⁻¹ = m`, `A_con = R/m = k` | holds | none |
| 7.1–7.2 index, degree, genus | `ℙ³`, quadric, cubic, `X₂,₂`, quartic, `(ℙ¹)³`, `X₂,₃` | 64 (r = 4); 54 (r ≤ 3.78); 24 < 27; 32 ≠ 27·n; 4 < 8; 48 ≠ 27·n, `d = 6`; `(−K)³ = 6`, g = 4 | holds | C08 |
| 7.3 stability | `O(a)`, `O(1) ⊕ O(−1)`, `O ⊕ O` on `ℙ¹` | `μ = a`, `p = a + m + 1`; slope 1 > 0; equal slopes and Hilbert functions | holds | none |
| 7.4 Mukai bundle | genus 4; `O ⊕ ω` | `ω_X = O(2 + 3 − 6)`, `det U = O(−1)`; `μ = −(2g − 2)/2 < 0` | holds | none |
| 8.1–8.2 | `xy = z² + t`; `1/4(1, 1)`; `1/3(1, 1)`; `1/d(1, −1)` | Gorenstein fibres; `d = 1, n = 2, a = 1`; `dn² = 3` forces `1/3(1, 2)`, embedding dimensions 3 and 4; `xy = z^d` | holds | none |
| 9.1–9.2 | cusp; two planes; `ℙ¹` with 3, 4 points | rank 1; `(𝔸², line)` lc; degrees 1, 0 (weight ½), 2/3 (weight ⅔) | holds | none |
| 9.3 (c), 9.4 | `xy = t`; product family; coefficient ½ | `(𝔸², L₁ + L₂)` lc; pullbacks; ½ ∉ `(1/2, 1]` and ∉ `{1 − 1/j : j ≥ 3}` | holds once the set-up is defined | R01, N04 |

## Supplier citations

Every cited section exists on main, or, for AlgebraicFoliations, at the head of the open pull request that adds it. The dependency check reports: "MinimalModelProgramDictionary is not in the merge order yet; checked as if placed after AlgebraicFoliations"; "30 roadmaps, 122 edges, 0 problem(s)". No UPWARD or CYCLE line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | ℚ-Cartier Weil divisors, injectivity of Cartier-to-Weil, numerical equivalence, the cone Check |
| 1.3, 5.2 | same, §1.1 | yes | yes | `N¹(X/S)` real, for proper f |
| 1.4, 2.1, 2.2, 2.5 | same, §1.3 | yes | yes | `ρ(X/S)`, S Noetherian |
| 1.4, 4.2 | same, §1.4 | yes | yes | closed cone of curves |
| 1.3, 2.3, 3.1, 3.2 | same, §1.5 | yes | yes | relative nefness of ℝ-Cartier divisors |
| 1.3 | same, §1.6 | yes | yes | bigness on integral proper schemes over a field |
| 1.3, 2.x, 7.1, 7.2, 9.2–9.4 | same, §1.7 | yes | partly | (i), (iv) and (v) as cited; relative ampleness of ℝ-Cartier divisors is not there (C03) |
| Conventions, 1.4, 2.2 | same, §3.1 | yes | yes | proper contractions; the README's are the projective ones |
| 1.4 | same, §3.2 | yes | yes | rigidity, S Noetherian, targets proper over S |
| 1.3, 1.5, 3.1, 3.4, 5.2 | same, §3.3 | yes | yes | semiample sheaves, section ring |
| 0.5 | same, §4.5 | yes | not for this use | stated for surfaces proper over a field (C05) |
| 2.4, 3.4 | SchemeAndStackFoundations §0.3 | yes | yes | relative Proj, Veronese |
| 0.1, 0.2, 7.3, 8.1 | same, §0.6 | yes | yes | reflexive hulls, Hartogs |
| 8.1, 9.1 | same, §0.17 | yes | yes | Serre's conditions |
| 9.1 | same, §0.20 | yes | yes | finite normalization |
| 7.2, 9.4 | same, §1.18 | yes | yes | pseudo-functors on schemes with groupoid fibres; the README restricts the source category |
| 7.3, 7.4, 8.1, 9.3 | same, §2.6 | yes | yes | finiteness, flat base change |
| 0.2, 0.3, 9.1, 9.3 | same, §2.19 | yes | yes | `f^!` for separated finite-type morphisms of Noetherian schemes |
| 0.2, 8.1, 9.3 | same, §2.20 | yes | yes | Cohen–Macaulay morphisms, invertible iff Gorenstein, base change |
| 0.2 | same, §2.21 | yes | partly | dualizing complexes and normalisation; not the (S₂) statement (R02), not the name δ (C02) |
| 0.1, 5.1, 7.2 | same, §3.4 | yes | yes | class groups; `Cl = ℤ/2` for the cone |
| 5.2 | same, §4.7, §4.8, §4.10 | yes | yes | formal spectra, completion, algebraization of morphisms |
| 0.1, 0.3, 1.1 | same, §4.11 | yes | yes | modifications, strict transforms |
| 9.2–9.4 | same, §4.15 | yes | yes | stable pointed curves |
| 0.4 | same, §4.17 | yes | yes | strict normal crossings |
| 7.1–7.3, 9.4 | same, §§5.1–5.3 | yes | yes | Chow groups, `c₁` |
| 0.3, 0.4 | LogCalabiYauPairs §2.2, §2.3 | yes | yes | discrepancy by the two conditions, the `ℙ¹` Check, lc, dlt, local estimate |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | heading read only | agreement Checks |
| 0.5, 6.3 | McKaySkewGroup §7.3 | yes | yes | (−2)-curves, the `C₂` and `C₃` Checks |
| 2.4, 6.2 | AlgebraicVectorBundles §4.1, §4.2 | yes | opening read only | |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes | yes | moment maps, regular reduction |
| 5.1 | AnalyticToricGeometryPartII §0.6 | yes | yes | toric class groups |
| 7.4 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | heading read only | |
| 3.4 | CanonicalModelsAndGonality §3.3 | yes | yes | the canonical model of a curve as an image |
| 2.1 | AlgebraicFoliations §7.5 | yes, open head | yes | `K_ℱ` on a normal variety of finite type |
| Scope | JetSchemesAndArcSpaces §7.4 | yes | heading read only | |

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations and AbundanceStatement; discrepancies and lc/dlt/klt are stated in narrower forms by LogCalabiYauPairs §§2.2–2.3 (varieties, ℚ-coefficients), MultiplierIdealsOfPairsAndPointSeparation §9.10a (characteristic zero) and the open AbundanceStatement (projective varieties, no boundary), and this roadmap owns the general form and keeps the first two as agreement Checks, which its Scope says; nothing else is shared (AlgebraicModuliForArithmeticGeometryPartII excludes flips, dlt and plt pairs and the cone theorem in its own scope; AlgebraicFoliations leaves the foliated program to a later roadmap). Neither pinned library has discrepancies, the singularity classes, Cox rings, Mori dream spaces or Gieseker stability.

Source independence: 14 passages compared with 10 sources, none shared beyond lists of hypotheses (closest: 1.4 against LM22 Definition 11.6, N03); largest share KOL23, 33 of 177 locators; contents compared with KOL23: independent (only Layer 9 draws on it, from its chapters 1, 2, 3, 4, 6 and 11 in an order of the roadmap's own); BMP23 §2.5, the next largest, is used in a different order across Layers 0–3.

Research link: the definitions are those in which BCHM (2006), Birkar (2011), Hacon–Witaszek (2020) and Bhatt et al. (2020) state the relative program, Hu–Keel (2000) Mori dream spaces, Donovan–Wemyss (2013) flops, Kuznetsov–Shinder (2023) Fano degenerations and Kollár (2023) KSB moduli; rests on those sources, read here.

## Verified sound

- Sources: the 15 sampled targets checked at their locators in BMP23, KOL97, HW23, KOL23, BCHM, BIR12, HK00, AAB25, BW25, KS25, HP10 and CS25, and further LM22 Definitions 11.5–11.6, DW16 Definitions 2.9 and 2.12, VDB04 (3.10)–(3.11), BGLM24 Construction 2.9 and Remark 2.10, ADHL Proposition 4.2.2: more than fifty locators, each at the stated number and page, with the two remarks C06 and C07 on what the source covers. The author flagged no locator as unverified.
- Library: 32 Mathlib and Tau Ceti declarations opened at the pin, all present under the cited names and files; one is cited for the wrong operation (C01).
- Cross-roadmap citations: every section citation of the 12 roadmaps cited was resolved (table above).
- No supplier gap, no machine path, no LaTeX delimiters, no backticked name presented as this roadmap's own. All 22 cited works are in the manifest, 19 with texts from arXiv, an author's page or the operator's files, 3 uncertified.
- Elaboration: not available at the design stage, and the design has no `Suggested.lean`; the headline-statement and padding checks belong to the package stage. The four headline statements of the Summary are each made by a layer with the same hypotheses (0.3, 2.4, 4.2, 5.1).
- Downstream use: a klt pair (BMP23 Definition 2.28), 7 clauses: normal integral scheme → Conventions with Tau Ceti `IsNormalScheme`, Mathlib `IsIntegral`; excellent → SchemeAndStackFoundations §0.21, not named (C13); dualizing complex → §2.21; effective ℝ-divisor → 0.1; `K_X + Δ` ℝ-Cartier → 0.2 (R02), 0.1; exceptional divisors over X → 0.3; `a(E, X, Δ) > −1` and `⌊Δ⌋ = 0` → 0.3, 0.1.
- Downstream use: the D-flop of a flopping contraction (named by the consumer list), 6 clauses: contraction → Conventions, AlgebraicModuliForArithmeticGeometryPartII §3.1, projectivity unnamed (C13); small, birational → 1.1; `K_X ≡ 0` over the base → §0.7, §1.5; `−D` ample over the base for ℝ-Cartier D → no stated definition (C03); strict transform → 0.1, 1.1; `D⁺` ℝ-Cartier and ample → 0.1, C03.
- Downstream use: a KSB-stable family with coefficients in 𝒜 (9.3 (c2), the object of 9.4), 7 clauses: proper flat of pure relative dimension → Mathlib; demi-normal fibres → 9.1; relative Mumford divisors `D_i` with divisorial fibres → no provider (R01); coefficients in 𝒜, reduced normal form → 9.3; slc geometric fibres → 9.1; `ω^([m])(⌊mΔ⌋)` commutes with base change → 9.3 with 8.1; ample invertible `ω^([M])(MΔ)` → AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv).

## Not verifiable

- KM98, REI83 and HL10 are recorded as uncertified; their locators (chapters 3, 5, 6; §0; §1.2) were not checked, and they are chapter or section level.
- OHT22 Definition 3.1 and Definition 2.1 (7), HAS03 §2, DW16 Lemma 3.9 and Example 3.10, the remaining KOL23 items outside the sample (1.38, 1.41, 6.10) were not read closely; they are outside the seeded sample.
- The contents of MultiplierIdealsOfPairsAndPointSeparation §9.10a, JetSchemesAndArcSpaces §7.4, AlgebraicVectorBundles §§4.1–4.2 beyond their openings, and several SchemeAndStackFoundations sections (§0.17, §0.20, §4.7, §4.8, §5.1, §5.2) were confirmed to exist and to be on the cited subject, not read statement by statement.
- Ownership against open pull requests was checked by searching their READMEs for the objects (Mori dream spaces, Cox rings, contraction algebras, slc, Mukai bundles, T-singularities, ℚ-Gorenstein, cDV, Gieseker, klt, dlt, flops, Mori fibre spaces); no second owner appeared.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a hypersurface point is an ordinary double point when the rank of the quadratic part equals the dimension of the hypersurface; it should be the dimension of the ambient smooth variety, one more; affects nothing.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says the round-down of the boundary vanishes automatically for terminal pairs; it should assume dimension at least two, since a curve with a reduced point is terminal; affects nothing.

## For the human reviewers

- Scope: a "dictionary" roadmap of definitions with Checks and no theorem of its sources; its 22 sources are refereed papers, arXiv versions of them, and Kollár's 2023 book in its 2021 author-page draft (`sources.toml`, KOL23).
- Licence: CS25 is recorded with licence class `operator-local` although an arXiv identifier is given (`sources.toml`, CS25); the other texts are from arXiv or the author's page.
- Not tested: KM98 underlies 2.3, 2.4, 3.1 (d) and 6.1 by chapter only and could not be read; AbundanceStatement (open, not citable as a supplier) states klt without boundary for projective varieties, which the Scope does not mention.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "53358529ffc857002702b92378d9723120c9a358", "job": "REV-DESIGN-MinimalModelProgramDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
