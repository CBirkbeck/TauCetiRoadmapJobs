# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #6706 at f51d636)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 139 changed lines since `2eed295`. Both findings of the previous review are repaired and no new finding was found, so this folder is accepted. Layer 6 and §§1.6a and 1.7a are no longer in the change, and the intersection numbers of §§1.6 and 1.7 are now the numerical intersections of CyclotomicClassGroupsAndStickelberger §4.3 throughout. I checked the new routes of §§1.3, 1.6 and 5.9, the new definition in §1.7 and the three new Lean declarations by computation and against their sources and suppliers. There are two small corrections (the description still announces the sections that were held back; one Tau Ceti name in untouched text is not at the pin) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description still says this folder gains Kodaira's lemma, asymptotic Riemann–Roch and a layer on pairs, and does not say what it does change

**What misleads.** The description's entry reads "AlgebraicModuliForArithmeticGeometryPartII (10): Kodaira's lemma, asymptotic Riemann–Roch for ample sheaves, and a layer on pairs", followed by a sentence listing that layer's contents. At this head the folder has no §1.6a, no §1.7a and no Layer 6: it gains no section. The title's "75 sections in ten roadmaps" and the opening "Adds 75 sections to 10 roadmaps" count those ten sections too.

**What the head shows instead.** Five changes a reader must know of, none of them in the description:
- §§1.3, 1.6 and 5.9 now prove what `main` left as supplier contracts: the finite-point detection of relative numerical triviality, the nef-and-big criterion with the birational comparison of section growth, and the independence of exceptional divisors through the negativity lemma.
- §§2.1, 2.5 and 4.7 cite AlgebraicModuliForArithmeticGeometry §§7.10.6 and 8.4, which this part adds.
- The six "What … must provide" contracts of `main` are removed.
- The intersection numbers of §§1.6 and 1.7 become the numerical intersections of CyclotomicClassGroupsAndStickelberger §4.3, a new supplier.
- `Suggested.lean` gains `numericalIntersection`, and states Nakai–Moishezon and Kleiman's nonnegativity theorem with it.

**Text that would be right.** Replace the entry with one saying that this folder gains no section, followed by the five points above, and lower the two section counts by ten.

## C02 — Untouched text: `TauCeti.biadditiveToIntBilinear`, consumed under From Tau Ceti, is not at the pin

The last paragraph under `### From Tau Ceti` (line 1168) consumes `TauCeti.biadditiveToIntBilinear` from `TauCeti/LinearAlgebra/SesquilinearForm/NumericalQuotient/Basic.lean`. Neither that file nor the rest of the pinned Tau Ceti declares it; the other names of the list are there. The pin has `AddMonoidHom.toIntLinearMap₂` in `TauCeti/LinearAlgebra/BilinearMap/IntLinear.lean` for the same purpose; naming it instead would fix the sentence. The change does not touch this paragraph, so this is for a separate pull request.

## N01 — Untouched text: line numbers of text extractions as locators

Over a hundred locators in sections the change does not touch (for example "KLE05 line 2724" in §0.3 and "Descent line 2932" in the API of §1.7) are line numbers of text extractions, which a reader of the published texts cannot find. The theorem numbers, tags and printed pages beside them serve on their own. The change adds none and removes three.

## Questions for the author

- The module docstring of `Suggested.lean` says that geometric exceptional negativity, Zariski's lemma, negative-curve descent and intersection-label descent "lack the geometric intersection pairing". With `numericalIntersection` now in the file (r = 2 on a surface), are §§4.5–4.7 and 4.10 statable? What stopped me: I did not check whether the pins give the invertible sheaf O_S(C) of an integral curve on a smooth surface, which those statements need.

## Previous findings

- **R01** (Layer 6 and §§1.6a, 1.7a restated what MultiplierIdealsOfPairsAndPointSeparation owns): repaired by the second option. The README has no §1.6a, §1.7a or Layer 6, the references no longer list the sources of that layer, and `Suggested.lean` has no `PointSeparation` declaration. MultiplierIdealsOfPairsAndPointSeparation stays the only owner on `main`.
- **R02** (the numerical intersection and the first-Chern degree were identified by a Stacks citation only): repaired by option (a). §1.7 now defines (L₁⋯L_d·V) as "their numerical intersection along V (CyclotomicClassGroupsAndStickelberger §4.3)"; the comparison with Chern degrees is a remark that "the statements and proof routes of this layer use only the numerical form". The route of §1.6 expands P(q) by "the additivity and symmetry of §4.3", and the *Needs:* lines of §§1.6 and 1.7 list §4.3 with the laws used.
- **C01** (the description): not repaired, and the head now contradicts it (C01 above).
- **C02** (`TauCeti.biadditiveToIntBilinear`): untouched text, still there (C02 above).
- **C03** (a degree bound from `hilbertPolynomial` for an ample sheaf): repaired. The route of §1.6 takes "a nonzero section of a very ample A" and, in the dévissage step, "A very ample on W′"; §1.6a is gone.
- **N01** (extraction line numbers): the thirty-six it counted in the change are gone with Layer 6 and §§1.6a, 1.7a; those left are in untouched text (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 finitely many points detect ≡_f (changed) | two disjoint lines, L = O(1) ⊔ O(−1); geometrically integral component | χ(L^p(n)) = (n+p+1)+(n−p+1) = 2n+2 = χ(O(n)), degree 1 on one line; per component n+p+1 ≠ n+1 unless p = 0 | holds; KLE05 6.3 (g) needs irreducible X, as the route uses it | none |
| §1.6 projective case, nef L big iff (L^n·V) > 0 (changed route) | P¹×P¹, A = O(1,1); L = O(1,0), O(1,1) | O(1,0): P(q) = 2(q+1), q²-coefficient 0, h⁰(L^m) = m+1; O(1,1): P(q) = 2(q+1)², coefficient 2 = (L²) | holds | none |
| §1.6 restriction-sequence bound (changed route) | sum over j = 1..k with t = bkq + j ≤ (b+1)kq | Σ_j const·t^{n−1} ≤ const·(b+1)^{n−1}·k^n·q^{n−1}; n = 1: H finite, bound C·k | holds; C independent of k, q | none |
| §1.6 proper case: section growth under birational π (changed route) | normalisation P¹ of a nodal plane cubic V, L = O(1) restricted from P² (degree 3) | Q = skyscraper of length 1: h⁰(V′, π*L^m) − h⁰(V, L^m) = (3m+1) − 3m = 1 ≤ C·m⁰ | holds | none |
| §1.7 numerical intersection as mixed difference (changed) | P¹×P¹, χ(O(a,b)) = (a+1)(b+1) | (O(1,0)·O(0,1)) = 1−2−2+4 = 1; O(1,0)² = 1−4+3 = 0; O(1,1)² = 1−8+9 = 2; leading coefficient of (m+1)² is 1 ≠ 2 | holds; the Check tells it from the leading coefficient | none |
| §1.7 (i), `isAmple_iff_forall_numericalIntersection_pos` (changed) | P¹×P¹; P¹_ℂ over ℝ; X finite over k | O(1,0): (L²) = 0, not ample; O(1,1): 2 and a+b > 0; P¹_ℂ/ℝ: χ_ℝ(O(1)) − χ_ℝ(O) = 4 − 2 = 2 = 1·(1+1); finite X: no V, all ample | holds both ways | none |
| §1.7 (ii), `numericalIntersection_nonneg_of_isNef` (changed) | O(1,0) nef; O(1,−1) not nef; d = 0 | 0 ≥ 0; O(1,−1): 1 − 2·χ(O(1,−1)) + χ(O(2,−2)) = 1 − 0 − 3 = −2, so nefness is used; d = 0: h⁰ = [κ(V):k] ≥ 1 | holds | none |
| `numericalIntersection` (added definition) | r = 0; r = 1 on P¹; wrong model: leading coefficient | r = 0: S = ∅ gives χ(O); r = 1: χ(O(1)) − χ(O) = 2 − 1 = 1; truncation at r+1 covers degrees 0..r | holds; exponent r − |S| has no truncated subtraction (|S| ≤ r) | none |
| §2.1 Picard scheme of a proper k-scheme (sample; route sentence changed) | KLE05 4.18.3 and 4.18.5 at their pages | Corollary 4.18.3 on p. 34 (X complete over k); Theorem 4.18.5 on p. 35 (S integral, surjective map of proper schemes) | locators hold; §7.10.6 of the parent states the input | none |
| §5.5 nef and big: special ⇒ generic (sample; route sentence changed) | P² blown up at three sections over k[[t]], collinear on the special fibre; H = 2h − e₁ − e₂ − e₃ | H² = 4 − 3 = 1 on both fibres; special line ℓ: H·ℓ = 2 − 3 = −1, so the converse fails and only the stated direction is claimed | holds | none |
| §5.9 exceptional independence and negativity lemma (sample; changed) | Bl_p P² → P², Γ = e and Γ = −e; E = c·e | Γ = e: −Γ·e = 1, π_*Γ = 0, Γ effective; Γ = −e: −Γ·e = −1, not π-nef; (c·e·e) = −c = 0 forces c = 0 | holds; both directions | none |
| From Tau Ceti, last paragraph (untouched) | the seven names of the NumericalQuotient list | six at the pin; `TauCeti.biadditiveToIntBilinear` absent; `AddMonoidHom.toIntLinearMap₂` present | one name missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | SchemeAndStackFoundations §§0.8, 4.12 | yes, on main | yes: `generic_fibre_spreading` (geometric integrality on a dense open); generic flatness and Chow's lemma | |
| §1.3 | AlgebraicModuliForArithmeticGeometry §1.5 (`familyHilbertPolynomials`) | yes, at this head | yes: locally constant fibre polynomials of an S-flat sheaf for a relatively very ample sheaf | |
| §1.6 | SchemeAndStackFoundations §4.12; §2.6 (`ample_serre_vanishing`); §§5.9–5.10 | yes, on main | yes: Chow's lemma; Serre vanishing on a proper scheme over a Noetherian ring | §§5.9–5.10 carried from main |
| §1.6 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main, earlier in the order | yes: polynomiality for every coherent sheaf, additivity, symmetry, projection formula with the function-field degree | |
| §1.6 | AlgebraicModuliForArithmeticGeometry §1.5 (`hilbertPolynomial`), §2.3 (`coherentDevissage`) | yes, at this head | yes: degree = dim Supp for very ample sheaves, as the route now takes A; the ideal-subsheaf variant | |
| §1.6 | JacobianChallenge Layer B | yes, on main | yes: finite-dimensional coherent cohomology | unchanged |
| §1.7 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main | yes: the definition, projection formula, field-extension compatibility, positivity for ample sheaves | |
| §1.7 | SchemeAndStackFoundations §§4.12, 4.15 | yes, on main | yes: Chow's lemma; `spaceNakaiMoishezon` over an algebraically closed field, whose Check reads the numbers by Stacks §33.45 | |
| §1.7 | StableReduction Layer 2 | yes, on main | yes: relative ampleness, openness of fibrewise ampleness | unchanged |
| Layer 1 Dependencies | SchemeAndStackFoundations §§0.8, 2.1–2.2, 2.6, 2.11, 2.15, 4.12, 4.15; EtaleCohomologyFoundations §F.3; AlgebraicModuliForArithmeticGeometry §§1.5, 1.6, 2.3; CyclotomicClassGroupsAndStickelberger §4.3; StableReduction Layer 2 | yes | yes, as above | |
| §2.1, §2.5, Layer 2 Dependencies | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1–7.6.1a, 7.10.6 | yes; §7.10.6 added by this pull request | yes: pullback of Picard sheaves along a surjective map of proper k-schemes is quasi-affine of finite type (KLE05 4.18.5) | replaces a removed contract |
| §2.1, §2.5 | ComplexComparisonPartII §§C3.2d.2–C3.2e | yes, at this head | yes | unchanged |
| §2.1 | JacobianChallenge Layer D | yes, on main | yes: the relative Picard fppf sheaf (D.1) and the projective Picard functor the route starts from | unchanged |
| §2.1 | SchemeAndStackFoundations §§4.9–4.12; §§1.1–1.11, 1.14a | yes, on main | yes: Stein factorisation to Chow's lemma; descent and Artin's bootstrap | unchanged |
| §4.7, Layer 4 Dependencies | AlgebraicModuliForArithmeticGeometry §§2.1, 8.4 | yes; §8.4 added by this pull request | yes: the Hilbert space of proper subschemes and its tangent space Hom(I_C, O_C) | replaces a removed contract |
| §4.7 | SchemeAndStackFoundations §§0.9, 0.11, 0.23, 3.4–3.5 | yes, on main | yes | unchanged |
| §5.5 | SchemeAndStackFoundations §§5.2–5.3, 5.9–5.10 | yes, on main | yes | *Needs:* unchanged; the route now points to §1.6 here |
| §5.9, Layer 5 Dependencies | SchemeAndStackFoundations §§4.9–4.12, 5.2, 5.9 | yes, on main | yes: §5.9 gives the surface pairing for the surface case of the negativity lemma | |
| §5.9 | ResolutionOfSingularitiesCharacteristicZero §7.8 | yes, on main | yes | unchanged |
| Supplier contracts | CyclotomicClassGroupsAndStickelberger §4.3 (new subsection) | yes, on main, earlier in the order | yes | |
| Supplier contracts | SchemeAndStackFoundations §§0.8, 2.6; AlgebraicModuliForArithmeticGeometry §§1.5, 2.3, 7.10.6, 8.4 | yes | yes, as above | |

- Source locators checked against the text: 11. KLE05 Theorem 6.3 (g), pp. 52–53 (KLE05 line 2498); Corollary 4.18.3, p. 34, and Theorem 4.18.5, p. 35; Propositions 4.17 and 5.3. STACKS tags 054R, 04KT, 0BEP, 0BES, 0BET (STACKS lines 868, 333, 4754, 4784, 4790). DW22 Lemma 2.15, p. 8; BMP23 Lemma 2.16, p. 16; AHK07 Lemma 1.6, pp. 3–4.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.LineBundleClass.lift` (LineBundle/Class.lean), `Scheme.Modules.eulerCharBelow` and `eulerCharBelow_congr` (Cohomology/EulerCharacteristic.lean: the sum over degrees below n), `AddMonoidHom.toIntLinearMap₂` (LinearAlgebra/BilinearMap/IntLinear.lean), the file LineBundle/GlobalGeneration/Basic.lean. The pin has steps of Nakai–Moishezon (IntersectionNumber/Ample.lean) but neither new theorem.
- Cross-roadmap citations resolved: 22 rows above; none cites a later roadmap or a missing section.
- Folder against `2eed295`: one heading added (the CyclotomicClassGroupsAndStickelberger supplier subsection), none removed or retitled; three declarations added, none removed; layers 0–5 keep their ids and items. The six removed "must provide" contracts are now §§1.3, 1.6, 5.9 here and §§7.10.6, 8.4 of the parent. Nothing changes outside the folders the pull request owns.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 40 roadmaps, 155 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; no `set_option`, no `lemma`. The elaborated types of the three new declarations were compared with §1.7: `numericalIntersection` keeps `[X.Over (Spec k)]`; both theorems carry properness, integrality of V, the closed immersion and the equation of structure maps explicitly. Neither theorem closes by one tactic: the pin has no Nakai–Moishezon or Kleiman theorem to apply.
- Seeded sample: §§2.1, 5.5 and 5.9 lie in changed text (rows above). §§0.1, 0.2, 2.3, 2.7, 2.12, 3.1, 3.3, 4.3, 4.6, 4.8, 5.1 and 5.4 are unchanged in statement and route since `2eed295` and cite nothing the change alters.
- Title and description read against the head: C01.

Downstream use: Nakai–Moishezon over an arbitrary field (§1.7 (i)), 5 clauses: X proper over k → Mathlib `IsProper`; L ample → `LineBundleClass.IsAmple`; V integral closed of dimension d > 0 → `IsIntegral`, `IsClosedImmersion`, `topologicalKrullDim`; (L^d·V) over k → `numericalIntersection` with `LineBundleClass.pullback` (CyclotomicClassGroupsAndStickelberger §4.3); V as a k-scheme → the equation of structure maps.

Overlap check: read DynamicalDegreesOfRationalMaps, SchemeAndStackFoundations and LogCalabiYauPairs (main), MinimalModelProgramDictionary (#6482) and AbundanceStatement (#545, scope only). The numerical intersection: owner CyclotomicClassGroupsAndStickelberger §4.3, cited here and by DynamicalDegreesOfRationalMaps. Its equality with first-Chern degrees: owner DynamicalDegreesOfRationalMaps §2.2; here a remark with a Stacks tag, not a target. Nakai–Moishezon, Kleiman nonnegativity, the nef-and-big criterion and the negativity lemma: owner this roadmap; MinimalModelProgramDictionary and DynamicalDegreesOfRationalMaps cite §§1.5–1.7 and state none of them. Pairs and multiplier ideals: MultiplierIdealsOfPairsAndPointSeparation alone, now that Layer 6 is held back. #3027 conflicts with this pull request in this folder; the description states that #3027 drops these files after merging `main`.

Source independence: changed passages only. 6 passages (the routes of §§1.3 and 1.6, the definition and Check of §1.7, the route sentence of §2.1, the negativity lemma of §5.9) compared with 4 sources (KLE05, STACKS, DW22, BMP23): none shared beyond the forced hypothesis list of the negativity lemma. Largest share SCH23, 28 of 111 parenthetical citations. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layers 2–4 give Schröer's descent of contractions and fibre graphs under constant Num (SCH23, 2023); Layers 1 and 5 state the numerical criteria (Kleiman 1966; Keel 1999) and DVR transfers used in the mixed-characteristic minimal model program (BMP23, HW23, 2023; AHK07). Rests on the README's overview and references.

## Not verifiable

- KLE66 Theorem III.1 and LAZ04 Theorem 1.4.9 (§1.7 and the docstrings of the two new theorems): not among the texts held. I checked the statements by computation and against Stacks §33.45.
- Tanaka's surface lemma and Kollár's Hodge index theorem for excellent surfaces, on which the cited proofs of the negativity lemma end: not held. I read the statements of DW22 Lemma 2.15 and BMP23 Lemma 2.16 only.

## Source issues

- none

## For the human reviewers

- none
