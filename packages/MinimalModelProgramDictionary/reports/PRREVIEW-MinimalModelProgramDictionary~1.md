# Review of MinimalModelProgramDictionary (pull request #6482 at a34d2ff)

**Verdict:** accepted

**Summary.** There are no findings. Every sampled definition agrees with its source at the cited locator. Every Check recomputed in the sample holds. `Suggested.lean` elaborates, and its only `sorry`s are in its three theorems. No supplier is cited ahead of the merge order, and nothing outside the folder changes. The corrections below concern three things: the `*Needs:*` lines that point at 2.4, a sentence that credits AAB25 Remark 3.34 with more than it proves, and the PR description.

## C01 — The `*Needs:*` lines of 1.1, 2.1 and 2.3 name 2.4, which needs all three

The repository README asks for no cycle among stated needs, and it reads every sentence of a `*Needs:*` paragraph as a need.

- 1.1, 2.1 and 2.3 each end with "for the Checks only, 2.4".
- 2.4's line opens "0.1 (ℚ-factoriality), 0.2, 1.1 (small morphisms), 2.1, 2.3".

So the text states three two-section cycles.

The needs reader does not read these lines as written either. I ran `.github/scripts/gen_umbrella.py` in memory on this head:

- It gives none of 1.1, 1.3, 2.1, 2.2, 2.3, 3.3, 5.2, 5.3, 6.4 or 8.1 a need of 2.4, although all ten use the phrase.
- It does give 6.2 that need; 6.2's line opens "2.4;".

As a result, the seven acyclic uses (1.3, 2.2, 3.3, 5.2, 5.3, 6.4, 8.1) are not scheduled after 2.4.

Smallest change:

- Move the node Checks of 1.1, 2.1 and 2.3 into 2.4's **Checks**, and drop "2.4" from those three lines. 1.1's first Check repeats 2.4 (i) and can simply go.
- In the other seven sections, either state the need in the form 6.2 uses, or move those Checks into 2.4 as well.

## C02 — 5.2 (c) credits AAB25 Remark 3.34 with more than it proves

AAB25 Remark 3.34 (p. 35) shows that X → X_can is algebraizable for a *generic* open Kulikov degeneration. Proposition 3.36 makes every quasi-projective open Kulikov degeneration a Mori dream space over X_can, generic or not. It does this through formal Mori theory, not by algebraizing.

So the sentence "Its formal schemes are algebraizable (AAB25, Remark 3.34)" says more than the source does. The Scope restriction "as AAB25 Remark 3.34 records for its cases" inherits the same overstatement. Nothing stated depends on it, because 5.2 (c) is defined only for algebraizable V.

Smallest change: "AAB25 Remark 3.34 algebraizes X → X_can for generic open Kulikov degenerations."

## C03 — The PR description's Dependencies paragraph names no roadmap

The paragraph says that roadmaps on main "are cited by name", but no names follow. The README uses eleven roadmaps on main:

- AlgebraicModuliForArithmeticGeometryPartII
- SchemeAndStackFoundations
- LogCalabiYauPairs
- MultiplierIdealsOfPairsAndPointSeparation
- DeformationAndDerivedPatchingAlgebra and its Part II
- McKaySkewGroup
- AlgebraicVectorBundles
- HamiltonianReduction
- AlgebraicModuliForArithmeticGeometry
- CanonicalModelsAndGonality

It also uses AlgebraicFoliations from #4690.

Smallest change: list them after that sentence.

## N01 — The PR description leaves "The notions are:" with nothing after it

The paragraph opening the description ends with that clause, and no list follows. Delete the clause or add the list.

## N02 — 6.3's last Check cites "BW25 Corollary 5.2" for the contraction algebra ℂ[[y]]

The value ℂ[[y]] appears in the proof of Corollary 5.2 (p. 19), which is how 6.4 cites it. Write "proof of Corollary 5.2".

## Questions for the author

- 8.1's last Check ends with "against HP10 Remark 2.3". HP10 states Remarks 2.2–2.3 in the setting of its Definition 2.1, where K_X is ℚ-Cartier, so the cone over (C₁, A) lies outside that setting. Is the point that a definition by Kollár's condition alone would lose the implication of Remark 2.3 once one leaves that setting? If so, saying so would keep the Check from reading as a claim that HP10 makes about the cone.

## Verified sound

| target | claim tested | computed value | result |
|---|---|---|---|
| 0.1 | the node Z is not ℚ-factorial | mP Cartier would pull back to mF with mF·ℓ = −m ≠ 0 on the contracted ℓ | holds |
| 0.2 | the lowest cohomology K_A of a normalised complex is (S₂) | d ≥ 2: Ext^k(K_A, ω•) = 0 for k ≥ −1, so H⁰_m = H¹_m = 0; Stacks Lemma 48.22.3 agrees | holds |
| 0.4 | class Checks | ⅔L₁+⅔L₂: a = −1/3; crossing lines: a = −1 (dlt, not plt); three lines: a = −2; degree-d cone: a = 2 − d | holds |
| 0.5 | Du Val Checks | ℂ²/Γ: K_Y·C = 0 on (−2)-curves, negative definiteness gives a = 0; plane cubic cone a = −1 | holds |
| 0.6 | rank is compared with dim O_(Y,p) | V(xy) ⊂ 𝔸³ at the generic point of x = y = 0: rank 2 = dim 2, node; closed point: 3 > 2, cA | holds |
| 1.2 | blow-down is K-negative | K_Y = f^*K_(ℙ²) + E, E ≥ 0 and exceptional, and E ⊂ Supp E | holds |
| 1.4 | [E] is a K-negative extremal ray | H·E = 0, H·(H − E) = 1, K·E = −1 on Bl_p ℙ² | holds |
| 2.2 | divisorial contraction Checks | Bl_p ℙ² → ℙ²: K·E = −1, ρ = 1; node's small resolution has a curve as exceptional locus | holds |
| 2.3 | flopping contraction Checks | (−1,−1)-curve: −2 = K·C − 2, so K·C = 0; K_X = f^*K_Z = 0 | holds |
| 3.1 | three lines, senses (a)–(c) | blow-up of L₁ ∩ L₂: E has coefficient 1 − 2 + 1 = 0, so K_Y + Δ_Y = f^*(K+Δ) ≡ 0 | holds |
| 3.2 | crepant dlt modification Check | crossing of V(xy): (1 − 2 + 1)E = 0; HW23 Corollary 4.7 p. 22 gives dlt, ℚ-factorial, minimal over X | holds |
| 5.3 | Mori fan Checks | Bl_p ℙ²: ⟨H, H−E⟩ ∪ ⟨H, E⟩ = ⟨E, H−E⟩ = Eff; node: ℝ≥0[−F] ∪ ℝ≥0[F] = N¹(X/Z) | holds |
| 7.4 | Mukai bundle Checks | genus 4: det U = O(−1) = O(2+3−6) = ω_X; O ⊕ ω_X: μ = −(2g−2)/2 = −3 < 0 | holds |
| 8.1 | char-2 smoothing Check | partials of xy − z² − t are (y, x, 0); fibre t = c singular at x = y = 0, z² = c | holds |
| 9.1 | node and Mumford Checks | xy = ((x+y)/2)² − ((x−y)/2)²; z on V(xy) ⊂ 𝔸³ gives V(x,z) + V(y,z); x + y vanishes at the node | holds |
| headline 0.3 | log pullback is unique; discrepancy is valuative | difference ∼_ℝ 0 and f_*-trivial ⇒ combination of global units ⇒ 0; node vertex blow-up a = 1 | holds |
| headline 2.4 | Atiyah flop, Lean statements | charts (x,u,w), (z,v,y); vertex ideal becomes (x,w): reduced ℙ¹; F·ℓ = −1, F⁺·ℓ⁺ = +1; `simp` closes neither | holds |
| headline 4.2 | run with scaling of A = 4H − E | K + tA = (4t−3)H + (1−t)E nef iff t ≥ 1; on ℙ², (4t−3)H nef iff t ≥ 3/4 | λ₀ = 1, λ₁ = 3/4 |
| headline 5.1 | Cox sheaves: independence; failure over ℝ | χ₋(2L) = −x gives x = −u′²; w² = x forces w(1,0)² = −1; Ext¹(ℤ/2, ℝ^×) = ℤ/2 | holds |
| 1.1, 2.1, 2.3 ↔ 2.4 | `*Needs:*` cycle (C01) | 2.4 needs 1.1, 2.1, 2.3; reader gives 2.4 to 6.2 only, not to the ten Check uses | correction |
| 5.2 (c) | AAB25 attribution (C02) | Remark 3.34 assumes a generic degeneration; Proposition 3.36 covers all quasi-projective ones | correction |
| 6.3 | BW25 locator (N02) | ℂ[[y]] is in the proof of Corollary 5.2, p. 19 | format |
| 6.4 | VDB04 §3.4 assumes k algebraically closed | Layer 6 opens by fixing k algebraically closed | no remark |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 1.3, 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes, main | yes | ℚ- and ℝ-Cartier divisors, numerical pairing |
| 1.3, 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes, main | yes | N¹ as Pic modulo Pic^τ |
| 1.4, 2.1, 2.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.3–1.4 | yes, main | yes | ρ(X/S); closed relative cone of curves |
| 1.3, 2.3, 3.1, 3.2, 4.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.5–1.6 | yes, main | yes | relative nefness; bigness over a field |
| 1.3, 2.1, 2.2, 5.3, 7.1, 9.2–9.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (iv) relative criterion; (v) ℝ-Cartier ampleness |
| 7.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (v): −K_X ample as a ℚ-Cartier divisor, inherited through the Fano condition of 7.1 |
| 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (iv): f-ample means ample over every affine open of the base; base change itself from Tau Ceti `IsRelativelyAmple.of_isPullback` |
| 1.4, 2.2, 2.3, 2.5 | AlgebraicModuliForArithmeticGeometryPartII §§3.1–3.2 | yes, main | yes | contractions; rigidity over Noetherian S |
| 1.3, 1.5, 3.1, 3.4, 5.2 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes, main | yes | semiampleness, section rings |
| 0.5 (Checks) | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes, main | yes | negative definiteness on a regular surface |
| 3.4, 2.4 | SchemeAndStackFoundations §0.3 | yes, main | yes | relative Proj, Veronese, O(1) |
| 0.2, 5.3, 7.3, 8.1 | SchemeAndStackFoundations §0.6 | yes, main | yes | reflexive extension over codimension ≥ 2 |
| 8.1, 9.1, 9.3 | SchemeAndStackFoundations §0.17 | yes, main | yes | Serre's conditions |
| 0.3, 9.1, 9.3 | SchemeAndStackFoundations §§0.20–0.21 | yes, main | yes | finite normalization; excellence examples |
| 7.2, 9.4 | SchemeAndStackFoundations §1.18 | yes, main | yes | pseudo-functors to groupoids |
| 0.2, 7.3, 7.4, 8.1 | SchemeAndStackFoundations §§2.5–2.7 | yes, main | yes | Grothendieck vanishing, coherent cohomology, depth |
| 0.2, 0.3, 8.1, 9.1, 9.3 | SchemeAndStackFoundations §§2.19–2.21 | yes, main | yes | upper shriek, relative dualizing module, normalised localization shift |
| 5.1, 7.2 | SchemeAndStackFoundations §3.4 | yes, main | yes | quadric cone: Pic = 0, Cl = ℤ/2 |
| 5.2 | SchemeAndStackFoundations §§4.7, 4.8, 4.10 | yes, main | yes | completion, existence, algebraization of morphisms |
| 0.3, 1.1 | SchemeAndStackFoundations §4.11 | yes, main | yes | modifications |
| 9.2, 9.4 (Checks) | SchemeAndStackFoundations §4.15 | yes, main | yes | stable curves |
| 0.4 | SchemeAndStackFoundations §4.17 | yes, main | yes | snc data |
| 7.3, 9.4 | SchemeAndStackFoundations §§5.1–5.3 | yes, main | yes | Chow groups, c₁ ∩ |
| 0.1 | SchemeAndStackFoundations §§0.6, 3.4, 4.11 | yes, main | yes | Hartogs extension on normal schemes; quadric cone Pic = 0, Cl = ℤ/2 with no restriction on k (Check); modifications |
| 7.1 | SchemeAndStackFoundations §5.3 | yes, main | yes | c₁(L) ∩ on X algebraic over k gives the integer (L^n) |
| 0.3, 0.4 | LogCalabiYauPairs §§2.2–2.3 | yes, main | yes | narrower form; agreement Checks; route of 0.4 (iv) |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes, main | yes | characteristic-zero klt and lc; Checks |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes, main | yes | canonical module |
| 0.2, 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes, main | yes | dimension function drops by one; normalised local duality |
| 0.5, 6.3 (Checks) | McKaySkewGroup §7.3 | yes, main | yes | C₂: one (−2)-curve; C₃: two meeting once |
| 2.4, 6.2 | AlgebraicVectorBundles §§4.1–4.2 | yes, main | yes | total space as relative Spec |
| 6.2 | HamiltonianReduction §§R1.3, R3.0a | yes, main | yes | moment maps; regular reduction |
| 7.4 (Checks) | AlgebraicModuliForArithmeticGeometry §1.3 | yes, main | yes | Plücker |
| 3.4 (Checks) | CanonicalModelsAndGonality §3.3 | yes, main | yes | a different "canonical model", named as such |
| 2.1 | AlgebraicFoliations §7.5 | yes, #4690 | yes | K_ℱ; merges first in the stated order |

`depcheck: 32 roadmaps, 127 edges, 0 problem(s)` (no upward or cyclic edge between roadmaps).

Downstream use: log pullbacks (0.3) → 0.4, 1.1, 1.4, 3.1–3.3 and 9.3 need 0.3; the clauses come from 0.1, 0.2, SchemeAndStackFoundations §§2.19, 2.21 and Tau Ceti modifications.
Downstream use: Atiyah flop (2.4) → 6.2 needs it; the Checks of 1.1, 1.3, 2.1–2.3, 3.3, 5.2, 5.3, 6.4 and 8.1 use it; the Donaldson–Thomas consumer names it.
Downstream use: run with scaling (4.2) → no later section needs 4.2; it fixes the stopping and λ conventions that 4.1–4.2 define, and CrystallineCohomologyPartII names the positive-characteristic consumer.
Downstream use: Cox sheaves (5.1) → 5.2 (d) needs them, and 5.3 needs them through 5.2.

- The folder has 39 numbered sections in 10 layers, plus 8 Lean declarations: 5 definitions, all with real bodies, and 3 theorems with `sorry`.
- `Suggested.lean` elaborates with exactly 3 warnings, one per theorem. Probes: `rfl` fixes the `Over` instance on the projective line, `Iff.rfl` fixes the specialization order, and `simp` closes none of the 3 theorems.
- The sample covered 15 targets and 4 headlines, checked against 17 certified source texts at their locators, including 5 Stacks tags.
- Locator counts: KOL23 44, BMP23 26, BCHM 23, KS25 20, HP10 17, and the other 18 sources 2–11 each.
- Twelve supplier roadmaps are cited: eleven on main and one in #4690. Every cited section exists.
- The diff outside the folder is empty. Every cited Tau Ceti and Mathlib declaration name resolves at the pins.
- In the needs reader, 6.2 is the only section that receives a need of 2.4 (C01).

Overlap check: I read LogCalabiYauPairs §§2.2–2.3, MultiplierIdealsOfPairsAndPointSeparation §9.10a, JetSchemesAndArcSpaces §7.4, AlgebraicModuliForArithmeticGeometryPartII §§1.6, 3.1–3.3, AlgebraicFoliations (#4690), the open AbundanceStatement pull request (#545), BridgelandStability and CountingBundlesAndHallAlgebrasOfCurves. Scope names the narrower discrepancy forms and uses them as agreement Checks. No other roadmap owns flips, models, Mori dream spaces, contraction algebras, Fano threefolds or sheaf stability in dimension > 1.

Source independence: outside reference titles, the longest word run shared with any source is 15 words, a KOL23 phrase that defines relative Cartier divisors. KOL23 carries 44 of about 230 source mentions. The layers follow the vocabulary of 23 sources, not KOL23's chapter order. The definitions spot-checked (HK00 1.10, OHT22 3.1, KS25 1.2, HP10 2.2, BIR12 2.1) are restated in the roadmap's own words.

Research link: this is the vocabulary layer for current work: HW23 and BMP23 (mixed and positive characteristic), AAB25 (Mori fans of Kulikov degenerations), KS25 (Mukai bundles on nodal Fano threefolds), BW25 and DW16 (contraction algebras), and KOL23 (KSB families). It states none of their theorems.

## Not verifiable

- KM98 (Lemma 2.45; Chapters 3, 5 and 6), REI83 §0 and HL10 §1.2 are uncertified, and no text was available, so their locators are unchecked.
- ADHL Construction 4.1.1, BGLM24 (§1.5, Definition 2.7, Construction 2.9, Remark 2.10), HAS03 §2 and CS25 Theorem 1.1 lie outside the sample and were not opened. The 5.1 computations that cite them were recomputed directly.

False positives set aside:

- VDB04 §3.4's algebraically closed residue field is supplied by Layer 6's opening.
- BCHM Definition 3.10.4's "a divisor" against 2.2's "prime divisor" is the same thing for ℚ-factorial X with ρ(X/Z) = 1.
- 7.3's reading of KS25's (−K_X)-stability as Gieseker stability is immaterial: for rank 2 with c₁ = −H and Pic = ℤH, slope semistability, slope stability and Gieseker stability coincide.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a hypersurface point is an ordinary double point when the rank of the quadratic part equals dim_p X; it should be the ambient dimension dim_p X + 1, since xy = 0 has rank 2 and dimension 1; affects nothing.
- **Misprint** in KOL23 at Definition 2.1, p. 68: the source says locally stable pairs are proper in (2.1.1), then adds properness again for stable pairs in (2.1.4); it should be no properness in (2.1.1), since the next sentence equates locally stable with slc; affects nothing.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says ⌊Δ⌋ = 0 is automatic for terminal pairs; it should be restricted to dimension ≥ 2, because (𝔸¹, [0]) has no exceptional divisors and so is terminal; affects nothing.
- **Error** in BMP23 at the paragraph after Definition 2.28, p. 21: the source says one log resolution suffices to test every class except terminal and plt; it should be every class except terminal, canonical, plt and dlt, since (𝔸², L₁ + L₂) is its own log resolution yet the origin's blow-up has a = −1; affects nothing.

## For the human reviewers

- 7.3 claims ownership of slope and Gieseker stability for torsion-free sheaves on normal projective varieties. Should this dictionary own them, or should a later roadmap on moduli of sheaves own them and cite this one?
- Discrepancy, lc and dlt are owned here in general, while LogCalabiYauPairs §§2.2–2.3 keeps the field case, linked by agreement Checks. Is a general owner plus a narrower earlier form the arrangement wanted?
