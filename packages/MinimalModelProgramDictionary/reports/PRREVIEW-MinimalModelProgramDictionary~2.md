# Review of MinimalModelProgramDictionary (pull request #6482 at a34d2ff)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: 9.3 (c1) does not say whether its families are in the proper basic set-up, and under either reading its "locally stable" or its "stable" is not the notion of KOL23 Definition 3.40 that it cites. Everything else recomputed in the sample holds: the definitions agree with their sources at the cited locators, the Checks are true, `Suggested.lean` elaborates with `sorry` only in its three theorems, and no supplier is cited against the merge order. There are five small corrections and two format notes, none blocking; the head is the one the earlier review read, so its corrections stand and are restated here. Two questions of ownership are left for the human reviewers.

## R01 (P2) — 9.3 (c1) leaves open whether f is proper, and each reading gives a class different from KOL23 Definition 3.40

A consumer who states local stability over a non-reduced base in characteristic 0 (a deformation of a singularity, such as the ℚ-Gorenstein smoothings of 8.1 and 8.2) cannot tell whether a non-proper family qualifies, and the two readings give different objects.

Sense (c) opens with "f : X → S a morphism of finite type" and then gives the basic set-up, "f : X → S proper and flat of pure relative dimension n, with demi-normal fibres" (line 2062). Sense (c1) (line 2072) says only that f is locally stable when every geometric fibre is slc and ω^([m])_(X/S) commutes with base change; ω^([m])_(X/S) exists only for flat f (8.1), so some set-up must be in force, and 9.3 (ii) lists properness among what base change keeps for *locally* KSB-stable families.

- If the basic set-up is in force, V(xy − t) ⊂ 𝔸² × 𝔸¹_t → 𝔸¹_t over a field of characteristic 0 is locally stable in senses (a) and (b) (first Check of 9.3) and in the sense of KOL23 Definition 3.40 (p. 138: flat with demi-normal fibres; properness enters only at (3.40.3), for "stable"), but not in sense (c1), since it is not proper. The Check of 9.2 headed "Properness is not a local condition" makes this very point against the draft's (2.1.1).
- If it is not in force, "stable" in (c1) has no properness: 𝔸¹_k → Spec k is flat with slc fibre, ω is invertible, commutes with base change and is ample because the scheme is affine, so it would be stable, against (3.40.3).

Smallest change: give (c1) its own hypotheses, "f flat of finite type, of pure relative dimension n, with demi-normal fibres", keep its locally stable clause, and write "f is *stable* when moreover f is proper and ω^([M])_(X/S) is an f-ample invertible sheaf for some M > 0". If the restriction to proper families is intended, say so in (c1) and under Restrictions, as the proper case of Definition 3.40.

## C01 — The `*Needs:*` paragraphs of 1.1, 2.1 and 2.3 name 2.4, which needs all three

The repository README reads every sentence of a `*Needs:*` paragraph as a need and asks for no cycle among stated needs. The paragraphs of 1.1 (line 550), 2.1 (line 767) and 2.3 (line 811) end "for the Checks only, 2.4", and 2.4's paragraph (line 861) opens "0.1 (ℚ-factoriality), 0.2, 1.1 (small morphisms), 2.1, 2.3". As written these are three two-section cycles.

Smallest change: move the node Checks of 1.1, 2.1 and 2.3 into the Checks of 2.4 (the first Check of 1.1 repeats 2.4 (i)), or move the clause "for the Checks only, 2.4" out of the three `*Needs:*` paragraphs into a sentence of prose after a blank line.

## C02 — 5.2 (c) credits AAB25 Remark 3.34 with more than it states

"Its formal schemes are algebraizable (AAB25, Remark 3.34)" (line 1312), and the Restrictions line "as AAB25 Remark 3.34 records for its cases" (line 2285). Remark 3.34 algebraizes X → X_can for a *generic* open Kulikov degeneration; Proposition 3.36, which makes every quasi-projective open Kulikov degeneration a Mori dream space over X_can, covers non-generic ones and argues through formal Mori theory. No statement depends on the sentence, since (c) is defined for algebraizable V only.

Smallest change: "AAB25 Remark 3.34 algebraizes X → X_can for generic open Kulikov degenerations."

## C03 — The last Check of 8.1 sets the cone against HP10 Remark 2.3, which does not speak of it

"a definition by Kollár's condition alone would call it ℚ-Gorenstein, against HP10 Remark 2.3" (line 1785). HP10 states Remarks 2.2 and 2.3 for the deformations of Definition 2.1, whose surfaces have K_X ℚ-Cartier; the cone over (C₁, A) has K not ℚ-Cartier, so the Remark says nothing about it. The mathematics of the Check is right (no ω^([N]) is invertible at the vertex).

Smallest change: end the sentence at "would call it ℚ-Gorenstein, although no reflexive power of its canonical sheaf is invertible", or add that outside HP10's setting the implication of Remark 2.3 is lost.

## C04 — 3.2 asks to prove what its definition already says

A crepant dlt modification is defined (line 1039) as a dlt modification that "moreover has K_Y + Δ_Y = f^*(K_X + Δ)", so "Prove that a crepant dlt modification is a dlt modification" holds by the definition and asks an implementer for nothing. If the intended definition of crepant asks only that (Y, Δ_Y) be dlt with K_Y + Δ_Y = f^*(K_X + Δ), state it that way, and the nefness is then the thing proved; otherwise mark the sentence as a sanity check, as 3.1 and 4.2 do.

## C05 — The description's Dependencies paragraph names no roadmap

"Roadmaps on main are cited by name" is followed by no name. The README takes sections from eleven roadmaps on main (AlgebraicModuliForArithmeticGeometryPartII, SchemeAndStackFoundations, LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation, DeformationAndDerivedPatchingAlgebra and its Part II, McKaySkewGroup, AlgebraicVectorBundles, HamiltonianReduction, AlgebraicModuliForArithmeticGeometry, CanonicalModelsAndGonality) and from AlgebraicFoliations in #4690. List them after that sentence.

## N01 — The description's opening paragraph ends "The notions are:" with nothing after it

Delete the clause or add the list.

## N02 — 6.3 cites "BW25 Corollary 5.2" for the contraction algebra ℂ[[y]]

The value is in the proof of Corollary 5.2 (p. 19), which is how 6.4 cites it. Write "proof of Corollary 5.2".

## Questions for the author

- 1.3 calls the closure of Eff(X/S) "the π-pseudo-effective cone" and points to LM22 Definition 5.10, which defines π-pseudo-effectivity on the generic fibre. When S carries an ample sheaf a vertical divisor can be absorbed by a pullback and the two agree; is agreement meant for every Noetherian S? I found no argument for S with no ample sheaf and no example separating them.

## Verified sound

| target | claim tested | values computed | result |
|---|---|---|---|
| 0.5 | Du Val definition and Checks | KOL23 2.18 p. 75: canonical with B = ∅; equations char 0 only. Cone over cubic: (a+1)(−3) = 0, a = −1 | holds |
| 1.1 | small, divisorial, birational contraction | BMP23 2.24, BCHM §3.1, HK00 1.8 agree. Order: x ≤ y ↔ y ⤳ x by `Iff.rfl`, so coheight = dim O_(Y,y) | holds |
| 1.3 | cones and Checks | Bl_p ℙ²: nef iff a ≥ b ≥ 0. Node: F + F′ = div(x), F·ℓ = −1, Nef = ℝ≥0[−F], Mov = N¹ | holds |
| 1.3 (iii) | ℝ-ample iff class in Amp | D = Σ_(j≥2) s_jA_j + Σ_k (s₁/K)(A₁ + (K t_k/s₁)N_k); supplier §1.7 (iv) gives A₁ + cN_k ample | holds |
| 2.2 | divisorial contraction | BCHM 3.10.4 p. 47: ℚ-factorial, ρ = 1, exceptional locus a divisor, −(K+Δ) ample. Bl_p ℙ²: K·E = −1 | holds |
| 3.1 | senses (a)–(f); three-lines Check | BMP23 2.37 (a)–(d) match. Blow-up of L₁ ∩ L₂: coefficient 1 − 2 + 1 = 0, K_Y + Δ_Y ≡ 0; φ⁻¹ contracts E | holds |
| 3.3 | terminalization | BMP23 2.31 p. 21 (klt input). Node vertex blow-up: K = f^*K + (3 − 2)E, Δ_Y = −E not effective | holds |
| 5.1 | choice data; real quadric cone | BGLM24 2.9, ADHL 4.2.1–4.2.2 match. χ₋: u′² = −x, v′² = −y, u′v′ = −z; w(1,0)² = −1 | holds |
| 6.2 | resolved conifold | xy = abst = zw; [x:z] = [s:t]; K = π^*(O(−2) ⊗ O(2)); invariants z₁z₃·z₂z₄ = z₂z₃·z₁z₄ | holds |
| 6.4 | contraction algebra | VDB04 §3.4, (3.10), (3.11) and DW16 2.9, 2.12 match. (x,z)(x,w) = x·(x,y,z,w), so I·I⁻¹ = m, A_con = k | holds |
| 7.1 | Fano index Checks | 64^(1/3) = 4; 54^(1/3) < 4; 24 < 27; 32 ≠ 27·n; 4 < 8; Spec k has no largest r | holds |
| 7.2 | del Pezzo and prime Fano | KS25 §1.1 p. 1, Def 1.1 p. 3, Conventions p. 9 match. (ℙ¹)³: 48 ≠ 27·n, d = 6; genera 4/2+1 = 3, 6/2+1 = 4 | holds |
| 7.3 | stability Checks | ℙ¹: μ(O(a)) = a, p = a + m + 1. O ⊕ O: rank-one subsheaf injects into O, slope ≤ 0 | holds |
| 8.1 | Kollár's condition; char-2 Check | HP10 Remarks 2.2–2.3 match. Partials of xy − z² − t: (y, x, 0); fibre t = c singular at x = y = 0, z² = c | holds |
| 8.2 | T-singularities | HP10 pp. 4–5 match. gcd(dna − 1, dn²) = 1; 1/4(1,1): −1 acts on σ by (−1)³; 1/3(1,1) embedding dimension 4 | holds |
| 9.3 (a), (b), (c2) | families | KOL23 2.2–2.3 p. 68, 2.44 p. 92, 3.1 p. 123, 6.11 p. 227, 6.19–6.20 match. DVR Check: maximal ideals of heights 2 and 1 | holds |
| 9.3 (c1) | locally stable and stable | KOL23 3.40: proper only in (3.40.3). Set-up on: xy = t not locally stable. Set-up off: 𝔸¹ → Spec k stable | R01 |
| headline 0.3 | uniqueness; valuative discrepancy | Difference div_Y(β), div_X(β) = 0, β a unit, so 0. 𝔸² blow-up a = 1; two lines a = 1 − 2 = −1 | holds |
| headline 2.4 | Atiyah flop, README and Lean | Charts (x,u,w), (z,v,y); vertex ideal (x,w), reduced ℙ¹. Lean sheaf is the ideal O(−F), degree +1, inverse −1 | holds |
| headline 4.2 | run with scaling of 4H − E | (K+tA)·E = t − 1, (K+tA)·(H−E) = 3t − 2: λ₀ = 1. On ℙ²: (4t − 3)H, λ₁ = 3/4 | holds |
| headline 5.1 | independence of choices | Characters differ by K⁰ → k^×, extended since k^× is divisible; Ext¹(ℤ/2, ℝ^×) = ℝ^×/ℝ^×² = ℤ/2 | holds |
| 0.2 (iv) | lowest cohomology is (S₂) | Ext^(k)(K_A, ω•) = 0 for k ≥ −1 (d ≥ 2), k ≥ 0 (d = 1); DVR with R[3]: δ = 3, 2 | holds |
| 0.4 | class Checks | ⅔L₁+⅔L₂: a = 1 − 4/3 = −1/3. Cone degree d: a = 2 − d. Tangent surfaces: Δ_Y = S₁′+S₂′+E, then a = 2 − 3 = −1 | holds |
| 2.4, last Check | K_Y hypothesis | K_(X₁) = π₁^*(K_(C₁) − 2p), degree 0; D⁺ degree +1 on Z₂; cone over (C₁, A) has Cl = Pic(C₁)/ℤA | holds |
| 2.5, 4.1 | (ℙ², L + ½C) | a(E₁) = 1 − 3/2 = −1/2, a(E₂) = 1 − 2 = −1; −(K+Δ) = H | holds |
| 9.2 | imperfect-field Check | y² = x^p − t: maximal ideal at P is (y); genus (p−1)/2; deg K = p − 3 > 0 for p ≥ 5 | holds |
| 1.1, 2.1, 2.3 ↔ 2.4 | needs (C01) | three paragraphs name 2.4; 2.4 names 1.1, 2.1, 2.3 | correction |
| 5.2 (c) | AAB25 attribution (C02) | Remark 3.34: generic degenerations; Proposition 3.36: all quasi-projective ones | correction |
| 8.1, last Check | HP10 attribution (C03) | HP10 Definition 2.1 assumes K_X ℚ-Cartier; the cone's K is not | correction |
| 3.2 | crepant dlt modification (C04) | defined as a dlt modification with one more condition | correction |
| 6.3 | BW25 locator (N02) | ℂ[[y]] stands in the proof of Corollary 5.2, p. 19 | format |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes, main | yes | Cartier, ℚ- and ℝ-Cartier divisors, curve pairing, numerical equivalence |
| 1.3, 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes, main | yes | N¹(X/S) = (Pic/Pic^τ) ⊗ ℝ |
| 1.4, 2.1, 2.2, 2.5, 4.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.3–1.4 | yes, main | yes | relative Picard number; closed cone of curves |
| 1.3, 1.4, 2.3, 3.1, 3.2, 4.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.5–1.6 | yes, main | yes | relative nefness; bigness on integral proper schemes over a field |
| Conventions, 1.3, 2.1, 2.2, 2.5, 3.4, 5.3, 7.1, 7.2, 9.2, 9.3, 9.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (i) Nakai–Moishezon; (iv) relative criterion with an f-ample sheaf; (v) ℝ- and ℚ-Cartier ampleness |
| 1.4, 2.2, 2.3, 2.5 | AlgebraicModuliForArithmeticGeometryPartII §§3.1–3.2 | yes, main | yes | contractions; rigidity |
| 1.3, 1.5, 3.1, 3.4, 5.2 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes, main | yes | semiample sheaves and section rings |
| 0.5 (Checks) | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes, main | yes | negative definiteness for a regular surface proper over a field; the Check compactifies accordingly |
| 2.4, 3.4 | SchemeAndStackFoundations §0.3 | yes, main | yes | relative Proj, Veronese, O(1) |
| 0.1, 0.2, 5.3, 7.3, 8.1 | SchemeAndStackFoundations §0.6 | yes, main | yes | reflexive sheaves, hulls, Hartogs |
| 8.1, 9.1, 9.3 | SchemeAndStackFoundations §0.17 | yes, main | yes | depth and Serre's conditions |
| Conventions, 0.3, 9.1, 9.3 | SchemeAndStackFoundations §§0.20–0.21 | yes, main | yes | finite normalization; excellent rings, Dedekind domains of characteristic zero |
| 7.2, 9.4 | SchemeAndStackFoundations §1.18 | yes, main | yes | pseudo-functors to groupoids |
| 0.2, 7.3, 7.4, 8.1, 9.3 | SchemeAndStackFoundations §§2.5–2.7 | yes, main | yes | Grothendieck vanishing; coherent cohomology; local cohomology and depth |
| 0.2, 0.3, 8.1, 9.1, 9.3 | SchemeAndStackFoundations §§2.19–2.21 | yes, main | yes | upper shriek; relative dualizing module; dualizing complexes, normalisation and the localization shift |
| 0.1, 5.1, 7.2 | SchemeAndStackFoundations §3.4 | yes, main | yes | class groups; quadric cone Pic = 0, Cl = ℤ/2 |
| 5.2 | SchemeAndStackFoundations §§4.7, 4.8, 4.10 | yes, main | yes | formal spectra, completion, algebraization of morphisms |
| 0.1, 0.3, 1.1 | SchemeAndStackFoundations §4.11 | yes, main | yes | modifications and strict transforms |
| 9.2–9.4 (Checks) | SchemeAndStackFoundations §4.15 | yes, main | yes | stable pointed curves |
| 0.4 | SchemeAndStackFoundations §4.17 | yes, main | yes | strict normal crossings divisors |
| Layer 7, 7.1–7.3, 9.4 | SchemeAndStackFoundations §§5.1–5.3 | yes, main | yes | Chow groups, pushforward, c₁ ∩ |
| 0.2, 0.3, 0.4 | LogCalabiYauPairs §§2.2–2.3 | yes, main | yes | discrepancies over a field with ℚ-coefficients; lc, dlt and the local estimate |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes, main | yes | discrepancies, klt and lc in characteristic zero |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes, main | yes | K_A = H^(−d) of a normalised complex |
| 0.2, 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes, main | yes | normalised local duality; dimension function dropping by one |
| 0.5, 6.3 (Checks) | McKaySkewGroup §7.3 | yes, main | yes | (−2)-curves; C₂ and C₃ Checks |
| 2.4, 6.2 | AlgebraicVectorBundles §§4.1–4.2 | yes, main | yes | total spaces as relative Spec |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes, main | yes | moment maps; regular reduction with a free proper action |
| 7.4 (Checks) | AlgebraicModuliForArithmeticGeometry §1.3 | yes, main | yes | Plücker |
| 3.4 (Checks) | CanonicalModelsAndGonality §3.3 | yes, main | yes | canonical model of a curve, named as a different object |
| 2.1 | AlgebraicFoliations §7.5 | yes, #4690 | yes | K_F on a normal integral scheme of finite type over a field |

`depcheck: 32 roadmaps, 127 edges, 0 problem(s)`

Downstream use: local and KSB-stable families over an arbitrary base (9.3 (c), for the KSBA consumer), 6 clauses: base → Conventions; flat f with demi-normal fibres → 9.1; reflexive powers → 8.1; base change of sheaves → 9.3 (c); ampleness → Conventions and supplier §1.7 (iv); properness of f → no single reading (R01).
Downstream use: log pullback and discrepancy (0.3, for Layers 1–4 and the positive-characteristic consumer), 5 clauses: pair setting → Conventions; K_X → 0.2; f^* and f_* → 0.1; f^!ω•_X → SchemeAndStackFoundations §2.19; valuations → 0.3 (iii). Not statable at the pins: no dualizing complexes there.
Downstream use: the Atiyah flop (2.4, for 6.2, 6.4 and the Donaldson–Thomas consumer), 5 clauses: node and planes → `nodeRing`, `planeIdealSheaf`; blow-up → Tau Ceti; smooth and small → `IsSmall`, Mathlib `Smooth`; F·ℓ → Tau Ceti intersection number; flop relation → 2.1, 2.3. The first four are in `Suggested.lean`.

- Source locators read against the text: 43, in 14 sources (KOL23 12, BMP23 8, BCHM 5, KS25 5, HP10 5; HK00, OHT22, LM22, BGLM24, ADHL, VDB04, DW16, AAB25, BW25 1–3 each).
- Library declarations opened at the pin: 7 (`IsEffectiveCartier.toInvertibleSheaf` in `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Invertible.lean`, `LineBundleClass.intersectionNumber` in `IntersectionNumber/Basic.lean`, `isEffectiveCartier_comap_blowupToBase`, the two iso-locus lemmas, `IsRelativelyAmple.of_isPullback`, `IsRelativeEffectiveCartier.comap`); 20 more located by name.
- Cross-roadmap citations resolved: 47 section ids in 12 roadmaps (11 on main, 1 in #4690); 16 section bodies read.
- `Suggested.lean` elaborates with 3 warnings, one `sorry` per theorem; `simp`, `rfl`, `infer_instance`, `trivial`, `decide` and an anonymous constructor close none of them; the `Over` structure on the projective line is `projToSpec` by `rfl`. The 8 elaborated types agree with the README statements; no binder is lost.
- Pins have no dualizing complex, ℚ-factoriality, small morphism, flip, Cox sheaf or contraction algebra: the module docstring's four "not statable" entries hold, and no declaration duplicates the library.
- The automatic checks all passed; nothing outside the folder changes.
- Earlier review at this same head: it had no findings; its corrections on the needs of 1.1, 2.1, 2.3, on AAB25 Remark 3.34 and on the description, its two format notes and its question on HP10 Remark 2.3 are not repaired (no change since) and are restated above as C01, C02, C05, N01, N02 and C03.

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations (#4690), AbundanceStatement (#545), JetSchemesAndArcSpaces §7.4; discrepancies and klt, lc, dlt are shared: the narrower field and characteristic-zero forms are owned on main and named in Scope, the general form is owned here; AbundanceStatement's zero-boundary klt over a field is a narrower open form; nothing else shared.

Source independence: 43 passages compared with 14 sources, none shared beyond forced formulas and standard names; largest share KOL23, 44 of about 231 source mentions; contents compared with KOL23 (chapters 1–11): independent, since KOL23 is cited in Layers 0, 1, 3, 6, 8 and 9 only for single definitions, and Layer 9 takes from its chapters 11, 2, 3, 4 and 6 in that order.

Research link: the vocabulary of BMP23 and HW23 (mixed and positive characteristic), LM22 (excellent and formal bases), AAB25 (Mori fans of Kulikov degenerations), KS25 (Mukai bundles on nodal Fano threefolds), DW16 and BW25 (contraction algebras), HP10 and KOL23 (ℚ-Gorenstein and KSB families); rests on the README's sources, read at their locators.

## Not verifiable

- KM98 (Lemma 2.45; Chapters 3, 5, 6), REI83 §0 and HL10 §1.2: no legal text available; their locators are unchecked.
- CS25 Theorem 1.1, HAS03 §2, BIR12 Definitions 2.1, 2.2, 2.4, HW23 (§2, Corollary 4.7), KOL97 and the five Stacks tags were not opened in this round; the statements that cite them were recomputed directly.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a hypersurface point is an ordinary double point when the rank equals dim_p X; it should be the dimension of the ambient Y at p, since xy = 0 has rank 2; affects nothing.
- **Misprint** in KOL23 at Definition 2.1, p. 68: the source says a locally stable pair is proper in (2.1.1) and adds properness again in (2.1.4); it should be no properness in (2.1.1), as the next sentence equates locally stable with slc; affects nothing.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says ⌊Δ⌋ = 0 is automatic for terminal pairs; it should be restricted to dimension at least 2, since (𝔸¹, [0]) has no exceptional divisors; affects nothing.
- **Error** in BMP23 at the paragraph after Definition 2.28, p. 21: the source says one log resolution tests every class except terminal and plt; it should also except canonical and dlt with a boundary, since (𝔸², ⅔L₁ + ⅔L₂) has a = −1/3; affects nothing.

## For the human reviewers

- 7.3 owns slope and Gieseker stability of torsion-free sheaves on normal projective varieties; no roadmap on main or open owns them in dimension above one. Whether a dictionary of the minimal model program is their owner is yours to decide.
- AbundanceStatement (open, #545) defines discrepancies and klt for projective varieties over a field with zero boundary; 0.3–0.4 here own the general form. The two do not cite each other.
