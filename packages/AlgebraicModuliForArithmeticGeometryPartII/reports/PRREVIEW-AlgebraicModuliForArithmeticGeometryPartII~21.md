# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 643 changed lines since `2eed295`. Changes are needed for two findings. First, Layer 6 and §§1.6a and 1.7a take over theorems that MultiplierIdealsOfPairsAndPointSeparation owns on `main`, and this pull request leaves that roadmap unchanged, so `main` would have two owners. Second, the new Lean statements, the projective route of §1.6 and §6.5 rest on identifying the numerical intersection with first-Chern degrees, which nothing here or in a supplier provides. There are three small corrections (the description, a Tau Ceti name in untouched text that is not at the pin, and a degree bound taken from an ample rather than a very ample sheaf) and one format note, none blocking; a human decides where Layer 6 belongs.

## R01 (P2) — Layer 6 and §§1.6a and 1.7a restate what MultiplierIdealsOfPairsAndPointSeparation owns on `main`, and this pull request leaves that roadmap unchanged

**Why it matters.** Once this merges, `main` has two owners for each of these:
- discrepancies and klt and lc pairs;
- multiplier ideals of pairs and Nadel vanishing;
- Kodaira's lemma and asymptotic Riemann–Roch;
- Kollár's isolated non-klt centres, global generation and two-point separation;
- the Angehrn–Siu theorem.

Each roadmap's Scope claims them, and neither names the other. The roadmaps that use these objects cite the other copy. Two `Suggested.lean` files state the Angehrn–Siu theorem at different generality.

**How I know.**
- **MultiplierIdealsOfPairsAndPointSeparation on `main`** (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation/`):
  - Its README has §§9.10a–9.10d (lines 27, 95, 135, 161) and §§9.12–9.12c (lines 196, 234, 294, 323).
  - Its Scope (line 524) begins "This roadmap owns: discrepancies of pairs, klt and lc pairs and the non-klt locus".
  - Its `Suggested.lean` declares `canonicalBundle` (line 93), with the same body as `PointSeparation.canonicalBundle` here.
  - It declares `selfIntersection` (line 82), which is `numericalIntersection` with all entries equal.
  - It declares `adjoint_separates_points` (line 111). That is `PointSeparation.angehrnSiuPointSeparation` over every algebraically closed field of characteristic zero; here the field is ℂ only.
- **This README.** §§6.1–6.8 (from line 1154), §1.6a (line 329) and §1.7a (line 394) state the same theorems from the same sources, and the Scope here (line 1577) claims them too.
- **Consumers.** LogCalabiYauPairs (lines 401–445) and JetSchemesAndArcSpaces Layer 7 (lines 897–980) cite MultiplierIdealsOfPairsAndPointSeparation §9.10a for the discrepancy, and so does MinimalModelProgramDictionary in #6482 (§§0.3–0.4).
- **The split from #3027.** At the head of #3027, that roadmap's sections are restated as corollaries of §§6.1–6.8, 1.6a and 1.7a here. This part's description leaves the RiemannHypothesisForDirichletLFunctions family to later parts, so that revision is not in this pull request.

**Smallest change.** Either of these would do:
- Carry #3027's revision of MultiplierIdealsOfPairsAndPointSeparation into this pull request: its §§9.10a–9.12c cite the sections here, and its Scope hands them here. Whatever it keeps in its `Suggested.lean`, such as the passage from ℂ to an arbitrary algebraically closed field of characteristic zero, is stated as its own.
- Hold Layer 6 and §§1.6a and 1.7a back for the part of #3027 that makes that revision.

## R02 (P2) — The identification of the numerical intersection with first-Chern degrees is cited only to Stacks, yet the new Lean statements, the §1.6 route and §6.5 depend on it

**Two definitions of one symbol.** The README defines (L₁⋯L_d·V) as the degree of c₁(L₁) ∩ ⋯ ∩ c₁(L_d) ∩ [V]:
- in §1.7 (line 344);
- in §6.5 (line 1399), through SchemeAndStackFoundations Layer 5.

Two new passages instead use the Euler-characteristic coefficient of CyclotomicClassGroupsAndStickelberger §4.3:
- §1.7a (line 396);
- `numericalIntersection` (`Suggested.lean`, line 152).

**What depends on the two agreeing.**
- §1.7 (i), §1.7 (ii) and §6.8 say that `isAmple_iff_forall_numericalIntersection_pos`, `numericalIntersection_nonneg_of_isNef` and `angehrnSiuPointSeparation` are their statements.
- The module docstring says that `numericalIntersection` "computes the intersection numbers".
- The projective route of §1.6 (line 319) takes the leading coefficient of h⁰ from §1.7a. It then expands the same quantity by the Chern multilinearity of SchemeAndStackFoundations §5.3.
- §6.5 feeds its Chern-form hypothesis into §1.7a. The untouched route of §5.5 (line 1066) uses the same step.

**How I know it is unsupplied.** The equality is asserted by one new sentence of §1.7: "This number is also the numerical intersection of CyclotomicClassGroupsAndStickelberger §4.3 …". It cites Stacks 0BEP and 0BFI only, and no *Needs:* item provides it.
- CyclotomicClassGroupsAndStickelberger §4.3 on `main` (line 727) gives symmetry, additivity, the projection formula, the Cartier restriction formula, positivity for ample sheaves and field-extension compatibility. It makes no comparison with Chern classes.
- SchemeAndStackFoundations §5.9 (line 9493) proves the 0BFI comparison only for two sheaves on a surface.
- DynamicalDegreesOfRationalMaps §2.2 (line 170) states it in every dimension. But that roadmap comes later in the merge order and cites this one, so citing it here would be upward.

**Smallest change.** Two options:
- **(a)** Define (L₁⋯L_d·V) in §1.7 as the numerical intersection of §4.3. That is the form of Kleiman's Theorem III.1, which `isAmple_iff_forall_numericalIntersection_pos` cites.
  - Point the convention of §6.5 at §1.7.
  - In the §1.6 route, take the expansion of P(q) from §4.3's additivity and symmetry, and add §4.3 to that *Needs:* line.
  - The 0BFI sentence can stay as an unused remark.
  - This adds no owner anywhere.
- **(b)** Make the comparison a target of §1.7, with *Needs:* CyclotomicClassGroupsAndStickelberger §4.3 and SchemeAndStackFoundations §§5.2–5.3. DynamicalDegreesOfRationalMaps §2.2 would then have to cite it rather than state it again.

## C01 — The description leaves out three changes to this folder that a reader must know of

The description summarises this folder as "Kodaira's lemma, asymptotic Riemann–Roch for ample sheaves, and a layer on pairs". It does not say three things:
- **Six supplier contracts are removed.** `## Exact supplier contracts` on `main` has six "What … must provide" contracts, two addressed to SchemeAndStackFoundations and four to AlgebraicModuliForArithmeticGeometry. This pull request removes all six:
  - four are now proved here, in §1.3, in §1.6 (twice) and in §5.9;
  - two are cited from AlgebraicModuliForArithmeticGeometry §§7.10.6 and 8.4, which this pull request adds.
- **A new supplier.** CyclotomicClassGroupsAndStickelberger becomes a supplier, for §4.3.
- **New Layer 1 Lean statements.** `Suggested.lean` gains Nakai–Moishezon and Kleiman nonnegativity, stated with `numericalIntersection`.

Text that would be right, after the existing clause: "§§1.3, 1.6 and 5.9 now prove the finite-point detection of relative numerical triviality, the nef-and-big criterion with the birational comparison of section growth, and the independence of exceptional divisors through the negativity lemma; §§2.1, 2.5 and 4.7 cite AlgebraicModuliForArithmeticGeometry §§7.10.6 and 8.4, added in this part; the six supplier contracts of `main` are removed. CyclotomicClassGroupsAndStickelberger §4.3 becomes a supplier, and `Suggested.lean` states Nakai–Moishezon and Kleiman nonnegativity with the numerical intersection, and the Angehrn–Siu theorem."

## C02 — Untouched text: `TauCeti.biadditiveToIntBilinear`, consumed under From Tau Ceti, is not at the pin

The paragraph under `### From Tau Ceti` (line 1603) consumes `TauCeti.biadditiveToIntBilinear` from `TauCeti/LinearAlgebra/SesquilinearForm/NumericalQuotient/Basic.lean`. Neither that file nor the rest of the pinned Tau Ceti declares it; the other names in the list are there. The module docstring of that file says a biadditive pairing enters through `AddMonoidHom.toIntLinearMap₂`, which is declared in `TauCeti/LinearAlgebra/BilinearMap/IntLinear.lean`. Naming that declaration and file instead would fix the sentence.

## C03 — Two routes take a degree bound from `hilbertPolynomial` for an ample sheaf, but AlgebraicModuliForArithmeticGeometry §1.5 states the degree only for a very ample one

There are two places:
- in the dévissage step of the §1.6 route (line 319), "for A ample on W′";
- in the new route of §1.6a (line 333), "let A be an ample invertible sheaf on H", followed by "a polynomial of degree n − 1 (`hilbertPolynomial` on H)".

The bound is true, but the cited section does not state it for ample sheaves. Either change would make the citation cover the use:
- take A very ample (StableReduction Layer 2 gives very ample powers);
- or take the degree from the polynomiality of CyclotomicClassGroupsAndStickelberger §4.3, as §1.7a already does.

The previous review raised the first place as a format note.

## N01 — Line numbers of text extractions as locators

About thirty-six locators added by this change are line numbers of text extractions, which a reader of the published texts cannot find. Examples:
- "WIT22 lines 330–332" and "EV92 lines 1735–1736" in §1.6a;
- "Varieties line 4754" and "Chow Homology line 3995" in §1.7, and "Varieties line 4868" in §1.7a;
- "lines 654–703" and "line 1555" after the KOL97 theorems in Layer 6;
- the AS95 reference entry.

Theorem numbers with printed pages, which these locators already carry, would serve on their own.

## Questions for the author

- The untouched module docstring of `Suggested.lean` says geometric exceptional negativity, Zariski's lemma, negative-curve descent and intersection-label descent "lack the geometric intersection pairing". With `numericalIntersection` for r = 2 now in the file, and `TauCeti.AlgebraicGeometry.Chow.intersectionNumber` in the pinned Tau Ceti, are §§4.5–4.7 and 4.10 now statable? What stopped me: I did not check whether the pins give the invertible sheaf O_S(C) of an integral curve on a smooth surface, which those statements need.

## Previous findings

The previous review (of #3027 at `96d16ca`) had no finding.
- **Its C01** (the description said three supplier contracts were those of `main`): that sentence is not in this description. The change it misdescribed is now not described at all (C01 above).
- **Its C02** (§5.9 used the negativity lemma without stating it): repaired.
  - §5.9 states the lemma with its hypotheses (line 1125; DW22 Lemma 2.15, BMP23 Lemma 2.16).
  - Its *Needs:* line (line 1137) adds SchemeAndStackFoundations §5.9.
- **Its N01** (the degree bound from an ample A): not repaired. The new §1.6a repeats it, so it is now a small correction (C03).
- **Its N02** (extraction line numbers): not repaired. The change adds about thirty-six more (N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.4 Pic^τ(X/S) (sample, untouched) | P¹×P¹ over k, S = Spec k; O(1,−1), O | O(1,−1) has degrees 1, −1 on the rulings, not in Pic^τ; Pic^τ = 0 in Pic = ℤ² | holds | none |
| §0.5 closed points of the base suffice (sample, untouched) | P¹_R over a DVR, L = O(d) | χ(O(d)) = d + 1 on both fibres, so degree d on each; d = 0 at the closed point gives ≡_f 0 | holds | none |
| §1.2 numerical Néron–Severi (headline, untouched) | P¹; Spec k; pointless real conic | ranks 1, 0, 1; dim H²(P¹, μ_ℓ) = 1 bounds the rank | holds | none |
| §1.3 finitely many points detect ≡_f (sample, changed) | two disjoint lines, L = O(1) ⊔ O(−1); P¹_R | χ(L(n)) = 2n + 2 = χ(O(n)), yet degree 1 on one line: the components are tested, not the whole fibre; P¹_R: η suffices | holds | none |
| §1.6 projective case: nef L big iff (L^n·V) > 0 (sample, changed) | P¹×P¹, A = O(1,1); L = O(1,0), O(1,1) | O(1,0): P(q) = 2(q + 1), q²-coefficient 0, h⁰ = m + 1, not big; O(1,1): P(q) = 2(q + 1)², coefficient 2 = (L²) | holds; uses the comparison of R02 | R02, C03 |
| §1.6a Kodaira's lemma (sample, added) | Bl_p P², L = O(h); P¹×P¹, L = O(1,0) | ν = 2, C = e: (2h−e)·e = 1, (2h−e)·(h−e) = 1, (2h−e)² = 3, ample; O(ν−a, −b) has fibre degree −b ≤ 0 | holds; bigness needed | R01, C03 |
| §1.7 mixed difference = coefficient of n₁⋯n_d (added) | P¹×P¹, χ(O(a,b)) = (a+1)(b+1) | (O(1,0), O(0,1)): 1−2−2+4 = 1; O(1,0)²: 1−4+3 = 0; O(1,1)²: 1−8+9 = 2 | holds | R02 |
| §1.7 (i), `isAmple_iff_forall_numericalIntersection_pos` (changed) | P¹×P¹: O(1,0), O(1,1) | O(1,0): (L²) = 0 on V = X, not ample; O(1,1): curve degrees a + b > 0, (L²) = 2, ample | holds both ways | R02 |
| §1.7 (ii), `numericalIntersection_nonneg_of_isNef` (changed) | O(1,0) nef; O(1,−1) not nef; d = 0 | 0 ≥ 0; O(1,−1): 1 + χ(O(2,−2)) = 1 − 3 = −2, nefness used; d = 0: h⁰(O_V) > 0 | holds | R02 |
| §1.7a asymptotic Riemann–Roch (added) | Pⁿ with O(1); V(xy) and V(x²) in P² | Pⁿ: coefficient 1, h⁰ = binom(m+n, n) ~ mⁿ/n!; both conics: h⁰ = 2m + 1, (A¹)_V = 2 | holds, nonreduced included | R01, R02 |
| §2.10 positive-power descent (sample, headline, untouched) | pointless real conic; P¹_ℝ | conic: Pic image 2ℤ, d = 2, index 2, trivial action; P¹_ℝ: d = 1 | holds | none |
| §3.4 semiample sheaves and contractions (sample, untouched) | P¹×P¹, L = O(1,0) | R(X, L) = ⊕ Sym^m k², P = P¹, φ_L = pr₁; contracted curves {pt}×P¹ have degree 0 | holds | none |
| §3.7 descent under constant Num (headline, untouched) | P¹_ℂ over ℝ, two geometric lines | Galois swaps the two classes in Num = ℤ², so Num is not constant; the non-descending contraction is consistent | holds | none |
| §4.1 component graph (sample, untouched) | V(xy) ⊂ A²; its normalisation | Γ = K₂; normalisation: vertex bijection, edgeless source, so adjacency is not reflected, as stated | holds | none |
| §4.3 intersection matrices (sample, untouched) | A₂ chain; I₂ fibre | [[−2,1],[1,−2]], det 3, negative definite; [[−2,2],[2,−2]] semidefinite, kernel (1,1), edge label 2 | holds | none |
| §4.8 fibre graphs (sample, headline, untouched) | P¹×P¹ blown up at a rational point, over P¹ | special fibre: two (−1)-curves meeting once; Γ = K₂ geometrically and over k | holds | none |
| §4.9 rational image points (sample, untouched) | conic bundle over P¹_ℝ with fibre x² + y² = 0 | the components are conjugate, so Num is not constant and the hypothesis fails; no counterexample | holds | none |
| §5.2 numerical representatives (sample, untouched) | 11a1 at p = 7 | #E(𝔽₇) = 8 − a₇ = 10; image of order 5; a class outside it lifts numerically by O, its tenth power exactly | holds | none |
| §5.5 nef and big special ⇒ generic (sample, changed route) | P² blown up at three sections over k[[t]], H = 2h − e₁ − e₂ − e₃ | H² = 1 on both fibres; special line: H·ℓ = −1, so the converse fails and the stated direction stands | holds | none |
| §5.9 negativity lemma (changed) | Bl_p P² → P², Γ = e and Γ = −e | Γ = e: −Γ·e = 1, π-nef, π_*Γ = 0, Γ effective; Γ = −e: −Γ·e = −1, not π-nef | holds; both sides | none |
| §6.1 discrepancies, klt and lc (added) | (A², c·cusp); cones over a plane cubic and a conic | 1−2c, 2−3c, 4−6c: klt iff c < 5/6; cubic cone a = −1 (E² = −3); conic cone a = 0 | holds | R01 |
| §6.2 multiplier ideals of pairs (sample, added) | (A², c·cusp) | J = O for c < 5/6; for 5/6 ≤ c < 1, E₃ coefficient 4−⌊6c⌋ = −1, others 0, J = m | holds | R01 |
| §6.3 Nadel vanishing (added) | P², Δ = c·line, L = O(m); elliptic curve, L = O | m+3−c > 0 iff m ≥ −2: H²(O(m)) = 0; m = −3 gives H² = k; elliptic: H¹(O) = k | holds; bigness needed | R01 |
| §6.4 inversion of adjunction, Bertini, families (added) | S = V(y), C = V(y − x²); x² + ty³; B = ½V(u² − c²) | E₁: −c, E₂: −2c, lc iff c ≤ ½, as 2c·(0) on S; cusp not klt; B_c klt (c ≠ 0), B₀ lc | holds | R01 |
| §6.5 isolated non-klt centres (sample, added) | smooth point of an n-fold, mult_x D = m | blow-up: a = n − 1 − m < −1 iff m > n; the r^{−d}ℤ margin survives KOL97 6.6.1's approximation | holds; uses the comparison of R02 | R01, R02 |
| §6.6 global generation (added) | P¹, N = O(a), c₁ = 1; (P¹, −½p), N = ½p + q | a ≥ 2, O(a − 2) generated; c_d = ½n(n+1) gives Σ d/c_d = 1; K + q = O(−1) has no section | holds; effectivity needed | R01 |
| §6.7 two-point separation (added) | P¹, N = O(a); uniform constant | a ≥ 3, O(a − 2) separates; 2^{1/e} ≤ 1 + 1/e gives Σ 2^{1/e}e ≤ binom(n+2, 2) − 1 = ½n(n+3) | holds | R01 |
| §6.8, `angehrnSiuPointSeparation` (headline, added) | P¹ with ℓ = 2, ℓ = 1; n = 0; ℓ = 0 | threshold 2: a ≥ 3 separates, a = 2 fails; ℓ = 1 is 6.6; n = 0: no Z; ℓ = 0 vacuous | holds | R01, R02 |
| `numericalIntersection` (added) | P¹, r = 1, O(1); r = 0; dim Z = r | −χ(O)+χ(O(1)) = −1+2 = 1; r = 0: h⁰ of a rational point = 1; truncation at r+1 is full χ | holds | R02 |
| `PointSeparation.canonicalBundle` (added) | Spec ℂ (n = 0); P¹ (n = 1) | n = 0: determinant of rank 0 = O; P¹: det Ω = O(−2), degree −2 = 2g − 2 | holds; main's `canonicalBundle` has the same body | R01 |
| Supplier contract, From Tau Ceti (untouched) | the names of the NumericalQuotient list | six present at the pin; `TauCeti.biadditiveToIntBilinear` absent; `AddMonoidHom.toIntLinearMap₂` present | one name missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | SchemeAndStackFoundations §§0.8, 4.12 | yes, on main | yes: `generic_fibre_spreading`; Chow's lemma and generic flatness | |
| §1.3 | AlgebraicModuliForArithmeticGeometry §1.5 (`familyHilbertPolynomials`) | yes, at this head | yes: locally constant Hilbert polynomials of S-flat sheaves for a relatively very ample sheaf | |
| §1.6 | SchemeAndStackFoundations §4.12, §§5.2–5.3, 5.9–5.10 | yes, on main | Chow's lemma and Chern multilinearity, yes; not the χ-coefficient comparison that the route also needs | R02 |
| §1.6 | JacobianChallenge Layer B | yes, on main | yes: finite-dimensional coherent cohomology | unchanged |
| §1.6 | AlgebraicModuliForArithmeticGeometry §1.5 (`hilbertPolynomial`), §2.3 (`coherentDevissage`) | yes, at this head | §2.3 yes, with its ideal-subsheaf form; §1.5 states the degree for very ample sheaves only | C03 |
| §1.6 | SchemeAndStackFoundations §2.6 (`ample_serre_vanishing`) | yes, on main | yes: a section of A^b ⊗ L⁻¹ nonzero at given points | |
| §1.6a | AlgebraicModuliForArithmeticGeometry §1.5 (`hilbertPolynomial`) | yes, at this head | the polynomial for ample A, yes; its degree n − 1 only for very ample A | C03 |
| §1.6a | SchemeAndStackFoundations §2.6 | yes, on main | yes | |
| §1.7 | SchemeAndStackFoundations §§4.12, 4.15, 5.2–5.3 | yes, on main | yes: Chow's lemma, `spaceNakaiMoishezon` (inside §4.15), Chern degrees and flat pullback | |
| §1.7 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main, earlier in the order | the numerical intersection and its laws, yes; equality with Chern degrees, no | R02 |
| §1.7 | StableReduction Layer 2 | yes, on main (§§2.5, 2.7) | yes: relative ampleness, openness of fibrewise ampleness | unchanged |
| §1.7a | AlgebraicModuliForArithmeticGeometry §1.5 | yes, at this head | yes: `hilbertPolynomial` of an ample sheaf equals h⁰ eventually | degree from §4.3 |
| §1.7a | SchemeAndStackFoundations §2.6 | yes, on main | yes: Serre vanishing | |
| §1.7a | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main | yes: polynomiality of total degree ≤ dim, positivity for ample sheaves | |
| Layer 1 Dependencies | SchemeAndStackFoundations §§0.8, 2.1–2.2, 2.6, 2.11, 2.15, 4.12, 4.15, 5.2–5.3; EtaleCohomologyFoundations §F.3 | yes, on main | yes | |
| Layer 1 Dependencies | AlgebraicModuliForArithmeticGeometry §§1.5, 1.6, 2.3; CyclotomicClassGroupsAndStickelberger §4.3; StableReduction Layer 2 | yes | yes, as above | |
| §2.1 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1–7.6.1a, 7.10.6 | yes; §7.10.6 added by this pull request (line 9471) | yes: pullback of Picard sheaves along a surjective proper map is representable by quasi-affine finite-type morphisms (Kleiman 4.18.5) | replaces a removed contract |
| §2.1 | JacobianChallenge Layer D; SchemeAndStackFoundations §§1.1–1.11, 1.14a, 4.9–4.12; ComplexComparisonPartII §§C3.2d.2–C3.2e | yes | yes | unchanged |
| §2.5 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1–7.6.1a, 7.10.6; ComplexComparisonPartII §§C3.2d.2–C3.2e | yes | yes, as for §2.1; §C3.2e `picardTorsionComponent` | |
| §4.7 | AlgebraicModuliForArithmeticGeometry §§2.1, 8.4 | yes; §8.4 added by this pull request (line 9868) | yes: Hilbert spaces of proper subschemes and their tangent spaces (Stacks 0D01, 0CZV) | replaces a removed contract |
| §4.7 | SchemeAndStackFoundations §§0.9, 0.11, 0.23, 3.4–3.5 | yes, on main | yes | unchanged |
| §5.5 | SchemeAndStackFoundations §§5.2–5.3, 5.9–5.10 | yes, on main | yes | the route now points to §1.6 |
| §5.9 | SchemeAndStackFoundations §§4.9–4.12, 5.2, 5.9 | yes, on main | yes: §5.9 gives the surface pairing for the surface case of the negativity lemma | |
| §5.9 | ResolutionOfSingularitiesCharacteristicZero §7.8 | yes, on main | yes: projective regular resolutions in characteristic zero | unchanged |
| §6.1 | AlgebraicModuliForArithmeticGeometry §§9.4, 9.7 | yes, at this head | yes: log resolutions by blow-ups, from ResolutionOfSingularitiesCharacteristicZero | |
| §6.1 | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5–5.6 | yes, on main | yes: embedded resolution, principalisation, SNC | |
| §6.1 | SchemeAndStackFoundations §§3.4, 4.17 | yes, on main | yes: `picardToClassGroup`; SNC divisors | |
| §6.2 | AlgebraicModuliForArithmeticGeometry §9.10 | yes, at this head | yes: `algebraicAdjointVanishing`, `algebraicMultiplierIdeal` on smooth varieties | |
| §6.2 | SchemeAndStackFoundations §§2.2, 2.6 | yes, on main | yes: Leray; Serre vanishing | |
| §6.3 | AlgebraicModuliForArithmeticGeometry §§9.4, 9.7, 9.10; SchemeAndStackFoundations §2.2 | yes | yes: Kawamata–Viehweg and its multiplier-ideal clause for globally generated a ⊗ M | |
| §6.4 | AlgebraicModuliForArithmeticGeometry §§9.4, 9.7; SchemeAndStackFoundations §§4.13, 4.17 | yes | yes: regular locus = smooth locus over a perfect field; SNC | |
| §6.5 | SchemeAndStackFoundations Layer 2 (§2.6) | yes, on main | yes | |
| §6.5 (convention) | SchemeAndStackFoundations Layer 5 | yes, on main | Chern degrees, yes; §1.7a, which §6.5 uses, gives the χ-coefficient | R02 |
| §6.7 | AlgebraicModuliForArithmeticGeometry §§9.4, 9.7; SchemeAndStackFoundations Layer 2 | yes | yes | |
| §6.8 | AlgebraicModuliForArithmeticGeometry §9.10 (`uniformAdjointVeryAmpleness`) | yes, at this head | yes; compared only | |
| Layer 6 Dependencies | AlgebraicModuliForArithmeticGeometry §§9.4, 9.7, 9.10; ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5–5.6; SchemeAndStackFoundations §§2.2, 2.6, 3.4, 4.13, 4.17, Layers 2 and 5 | yes | yes | |
| Supplier contracts | CyclotomicClassGroupsAndStickelberger §4.3 (new subsection) | yes, on main, earlier in the order | yes, for the numerical intersection, polynomiality and ample positivity | R02 |

- **Folder against `2eed295`.**
  - README.md has 522 changed lines and `Suggested.lean` 121.
  - 13 headings and 5 declarations are added; none is removed or retitled, and layer ids 0–5 are kept.
  - Six "What … must provide" contracts are removed, with their content moved to §§1.3, 1.6 and 5.9 and to AlgebraicModuliForArithmeticGeometry §§7.10.6 and 8.4.
- **Source locators checked against the text: 36.**
  - AS95 Theorem 0.3, p. 291.
  - KOL97: Theorem 2.16; Definitions 3.3–3.5; Lemmas 3.10–3.13; Theorem 4.8; Definition 5.7 and Theorems 5.8–5.10; Theorems 6.4 and 6.5, Steps 6.6.1–6.11; 7.3.2–7.8.
  - EV92 Properties 5.4 d), p. 44; WIT22 §2, p. 7.
  - Stacks 0BEM, 0BEP, 0BJ8, 0G47, 0BFI, 02OO.
  - DW22 Lemma 2.15; BMP23 Lemma 2.16.
- **Library declarations opened at the pin.**
  - Mathlib: `Scheme.Hom.isConstructible_image` (Morphisms/FinitePresentation.lean:163), `Scheme.Hom.smoothLocus` (Morphisms/Smooth.lean:299), `SmoothOfRelativeDimension` (Morphisms/Smooth.lean:126).
  - Tau Ceti: `Scheme.Modules.eulerCharBelow` and `eulerCharBelow_congr` (Cohomology/EulerCharacteristic.lean), `LineBundleClass.lift` (LineBundle/Class.lean:63), `Scheme.IsProjectiveOver` (ProjectiveSpectrum/ProjectiveOver/Basic.lean:76), `FiniteLocallyFreeSheaf.determinant`, `isConstantRank_iff`, `rank_relativeDifferentials_apply`, `AddMonoidHom.toIntLinearMap₂` (LinearAlgebra/BilinearMap/IntLinear.lean:27), `Chow.intersectionNumber`.
- **Cross-roadmap citations resolved: 37** (the table above). None cites a later roadmap, and none cites a missing section.
- **Automatic checks.** All passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 37 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Elaboration.** `lake env lean` on `Suggested.lean` exits 0 with 19 `sorry` warnings and nothing else. There is no `set_option` and no `lemma`. The five new declarations elaborate, and the §6.8 threshold subtracts in ℚ.
- **Seeded sample.**
  - §§1.3, 1.6, 1.6a, 5.5, 6.2 and 6.5 lie in changed text and were checked at their locators.
  - §§0.4, 0.5, 2.10, 3.4, 4.1, 4.3, 4.8, 4.9 and 5.2 are unchanged since `2eed295` and were tested by computation (rows above).
- **Title and description**, read against the head: no sentence is contradicted, and three changes are left out (C01).

Downstream use: the Angehrn–Siu separation of points (§6.8, the fifth main theorem of the overview), 7 clauses:
- X smooth projective integral of dimension n over ℂ → Mathlib `IsIntegral` and `SmoothOfRelativeDimension`, and Tau Ceti `Scheme.IsProjectiveOver`;
- L ample → `LineBundleClass.IsAmple`;
- distinct closed points → `Function.Injective` and `IsClosed`;
- Z integral closed of dimension d → `IsClosedImmersion` and `topologicalKrullDim`;
- (L^d·Z) → `numericalIntersection` with `LineBundleClass.pullback` (agreement with the README's Chern form is R02);
- K_X → `PointSeparation.canonicalBundle`, the determinant of `relativeDifferentials`;
- the separating section → `Γ`, `InvertibleSheaf.tensorProduct` and `Scheme.Modules.nonvanishingLocus`.

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (main and the head of #3027), LogCalabiYauPairs and DynamicalDegreesOfRationalMaps (main), MinimalModelProgramDictionary (#6482), and AbundanceStatement (#545, scope only). Shared objects and their owners:
- discrepancies, klt and lc pairs, multiplier ideals of pairs, Nadel vanishing, Kodaira's lemma, asymptotic Riemann–Roch, isolated centres, global generation, two-point separation and Angehrn–Siu: owner on main MultiplierIdealsOfPairsAndPointSeparation (R01);
- the numerical intersection equals the Chern degree in all dimensions: DynamicalDegreesOfRationalMaps §2.2, which is later in the order (R02);
- LogCalabiYauPairs and MinimalModelProgramDictionary consume MultiplierIdealsOfPairsAndPointSeparation §9.10a.

Source independence: changed passages only. I compared 14 passages (§§1.6a and 1.7a with their routes, the new sentence of §1.7, the negativity lemma of §5.9, and §§6.1–6.8 with their routes) with KOL97 §§2–7, EV92 §5, AS95 §0, Stacks Varieties §33.45, WIT22 §2, DW22 §2 and BMP23 §2. None shares wording beyond the forced terms. The largest share of locators is KOL97 in Layer 6 (20 of 31); over the whole README it is SCH23 (63 of 274). The added Layer 6 follows KOL97 §3, §2, §2, §§4 and 7, §6, §5, §5, then AS95. That order is forced by the dependencies, not taken from KOL97's table of contents.

Research link: Layer 6 is Kollár's algebraic form (KOL97, 1997, §§5–7) of Angehrn–Siu (AS95, 1995), effective point separation toward Fujita's conjecture; Layers 2–4 give Schröer's descent of contractions (SCH23, 2023); Layers 1 and 5 feed the mixed-characteristic minimal model program (BMP23, HW23). Rests on the README and AS95 Theorem 0.3.

## Not verifiable

- **LAZ04-II §9.3, 9.1.22, 9.2.19 and 9.4.17** (§§6.1–6.3, lines 1182, 1224, 1227, 1254): not among the texts held. I checked those statements against KOL97 and AlgebraicModuliForArithmeticGeometry §9.10 instead.
- **KLE66 Theorem III.1 and LAZ04 Theorem 1.4.9** (§1.7 line 361, and the docstrings of the two new Layer 1 theorems): not held. I checked the statements by computation and against Stacks 0BEP.
- **Tanaka's surface lemma and Kollár's Hodge index theorem for excellent surfaces**, which end the cited proofs of the negativity lemma: not held. I read only the statements of DW22 Lemma 2.15 and BMP23 Lemma 2.16.

## Source issues

- **Misprint** in KOL97 at Lemma 6.6.1, p. 35: the source says the intersection number of N with Z exceeds c(dim Z), with no exponent on the constant; it should be c(dim Z) raised to the power dim Z, as in Theorem 6.4; affects nothing.

## For the human reviewers

- Layer 6 (pairs, multiplier ideals of pairs and Angehrn–Siu over ℂ, from line 1154) joins a roadmap titled for numerical Picard groups and contraction descent. R01 asks only that one roadmap own this material; whether that is this roadmap, MultiplierIdealsOfPairsAndPointSeparation or a further part is yours to decide.
- This pull request is one part of #3027. The companion revision of MultiplierIdealsOfPairsAndPointSeparation stays in #3027; R01's first repair would bring it here.
