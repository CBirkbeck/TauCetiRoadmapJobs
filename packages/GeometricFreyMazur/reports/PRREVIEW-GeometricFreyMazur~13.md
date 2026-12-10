# Review of GeometricFreyMazur (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `88b1f7a`. I checked that AlgebraicCurves §12G, which replaces `gap:curve-extension-and-normalization` in seven `*Needs:*` lines and in the supplier contract, exists at this head and states what those sections use, with hypotheses that cover each use: extension from a dense open, factorization through the normalization of the image, and birational invariance of the normalization genus. I also resolved every citation in the changed lines, checked the BT16 locators of the affected sections, ran the dependency check (clean) and elaborated `Suggested.lean` (only `sorry` warnings). There is no finding, so the folder is accepted, with four small corrections and one format note, none blocking. The most substantive correction: §12G (i) extends a morphism from an open subscheme of a regular proper curve, and nothing cited makes this roadmap's curves such open subschemes, although ResolutionOfSingularitiesCharacteristicZero §6.2 on `main` states it. Nothing is left for a human to decide.

## C01 — The eight supplier gaps the README already had on `main` are still declared

This change closes one gap; eight remain, each with a contract that asks its supplier to provide a statement: `gap:hyperbolic-trigonometry` (FuchsianOrbifolds, contract at line 1597, used in Layers 1–2 and §§4.1, 4.4); `gap:analytic-cycle-current-transport`, `gap:hyperbolic-cycle-volume-comparisons` and `gap:relative-point-ball-volume` (ComplexKahlerGeometry, lines 1603–1607, used in §§0.6, 3.4, 4.1 and Layer 5); `gap:free-locus-and-relative-cycle`, `gap:cyclic-surface-resolution-and-contraction` and `gap:surface-contraction-intersections` (SchemeAndStackFoundations, lines 1581–1585, used in §§0.2, 6.1, 6.3, 6.4 and 10.3–10.5); and `gap:finite-group-quotient-analytification` (ComplexComparisonPartII, line 1625, used in §§0.2, 6.1, 6.4). Three of the lines this change edits still carry them: the `*Needs:*` lines of §§6.4, 10.3 and 10.4 (lines 930, 1286, 1298). They do not block, because the change did not introduce them. The repair is the one this pull request applied to the curve gap: state each one in its supplier as a new section at the end of the layer its contract names, or in this roadmap if it is special to it, and cite that section in place of the token and the "must provide" contract.

## C02 — §12G (i) extends a morphism from an open subscheme of a regular proper curve, but nothing cited makes a curve of this roadmap such an open subscheme

§9.1 asserts that f_Ψ "extends uniquely from U to its smooth proper model because Z(p) is proper" (line 1086). §6.2 extends a map "from its smooth completion" (line 858), and §§9.7–9.8 extend over the smooth proper base (lines 1192, 1208). Each applies the extension to a nonproper smooth connected curve. AlgebraicCurves §12G (i) takes "B ⊆ B̄ a nonempty open subscheme" as a hypothesis. AlgebraicCurves Layer 12 (12B–12C) constructs the regular projective model of a function field, but nowhere states that a smooth connected quasiprojective curve is a dense open subscheme of it. So the edge from these sections to the statement that provides the embedding is missing. On `main` that statement is ResolutionOfSingularitiesCharacteristicZero §6.2: a smooth quasi-projective variety over a field of characteristic zero embeds openly and densely in a smooth projective one, and its Check is A¹ ⊂ ℙ¹. AlgebraicCurves 12C then identifies this compactification of a curve with the model of its function field.

The omission predates this change: the declared gap also took the model for granted. No stated result changes. The smallest repair adds "ResolutionOfSingularitiesCharacteristicZero §6.2 (smooth compactification)" to the `*Needs:*` lines of §§6.2 and 9.1, which this change already edits, and of §9.7. It would also add an entry under `## Exact supplier contracts`, and, if the author wishes, a clause to the Conventions sentence that fixes "its smooth proper model" (line 27). Alternatively, AlgebraicCurves §12G (i), which this pull request adds, could state the embedding itself.

## C03 — Seven open pull requests rewrite the same two lines of this README, and the description states no order between them and this one

At their heads, #4186, #4628 and #4629 replace "ModularCurves §0D; ModularCurves §0E" with "ModularCurves §0.4; ModularCurves §0.5" in the `*Needs:*` lines of §9.1 and §9.8 (lines 1114 and 1218). This pull request rewrites the same two lines. A merge computed from their heads shows that #4189, #4349, #4355 and #4396 also conflict with this pull request in this README. All seven also conflict with it in AlgebraicCurves, DeligneWeightsAndPurityPartII and StableReductionPartII. The description names #2272, #4811, #4856, #5277 and #5289, but none of these seven. A sentence in the description would settle it: say which merges first, and that the other is rebased so that both edits survive in lines 1114 and 1218.

## C04 — Untouched text: README, throughout (for example the Conventions, line 45, and §6.4, line 900), 83 locators of the form "BT16 line 1397" point into a text extraction no reader has

A reader holding the Annals article or the arXiv version cannot resolve "BT16 line N" or "BTE line N". The theorem, section and printed-page locators next to each one already identify the place (§6.4 has "Proof of Theorem 29 and its diagram, p. 741" beside "BT16 line 1397"). Delete the 83 line references (in 71 lines); keep the theorem and page locators. This is for a separate pull request.

## N01 — Untouched text: ComplexComparisonPartII heads its section "C-1.3" with a hyphen, while this README writes "C−1.3" with a minus sign (8 places, for example §6.4's `*Needs:*` at line 930 and the contract at line 1623), so a text search for the cited id finds nothing.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2 | AlgebraicCurves §12G | yes, at this head | yes: (i) extension from a dense open, Z proper; (ii) unique finite factorization through C^ν | embedding of B in B̄ not cited: C02 |
| §6.2 | AlgebraicCurves Layer 12 | yes (main) | yes: 12B projective model, 12B.0b smoothness over perfect k | unchanged item |
| §6.2 | CanonicalModelsAndGonality §§1.1–1.7, 9.1 | yes (main) | yes: §1.6 gonality under finite maps | unchanged item |
| §6.2 | SchemeAndStackFoundations §4.13; §3.5 | yes (main) | yes: finite regular normalization of curves; norms of invertible sheaves | unchanged items |
| §6.4 | AlgebraicCurves §12G; Layer 12 | yes | yes: normalization of a curve is a regular curve; 12C dictionary for C/H ≅ ℙ¹ | |
| §6.4 | ComplexComparisonPartII C−1.3 | yes, headed C-1.3 (main) | in part; quotient clause is the inherited gap | N01, C01 |
| §6.4 | SchemeAndStackFoundations §1.17; §4.13 | yes (main) | §1.17 in part (relative cycle is the inherited gap); §4.13 yes | C01 |
| §9.1 | AlgebraicCurves §12G | yes | yes: (i) with Z = Z(p) projective | embedding of U in Ū not cited: C02 |
| §9.1 | ModularCurves §0D, §0E | yes, via ModularCurves' former-numbering table (0D = 0.4, 0E = 0.5) | yes: finite étale schemes; descent and spreading out | unchanged items |
| §9.1 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes (main) | yes: local systems | unchanged item |
| §9.1 | AbelianSchemesAndArithmeticModuli A1.6, A3.2, A3.7 | yes (main) | yes: relative elliptic equivalence, multiplication maps, polarized Weil pairings | unchanged items |
| §9.1 | ModularCurvesPartII §5.7, §3.9 | yes (main) | yes: projective scalar level quotients; level structures | unchanged items |
| §9.8 | AlgebraicCurves §12G; Layer 12 | yes | yes: (i) for the classifying map on the model | C02 |
| §9.8 | AbelianSchemesAndArithmeticModuli A1.6, A1.8, A3.1–A3.5 | yes (main) | yes: Weil extension over Dedekind bases, isogenies, quotients, duals | unchanged items |
| §9.8 | NeronModelsAndSemistableAbelianVarieties §§1.3, 1.8 | yes (main) | yes: extension of generic morphisms; abelian schemes are Néron models | unchanged items |
| §9.8 | ModularCurves §0D, §0E | as in §9.1 | yes: finite étale schemes; descent and spreading out | unchanged items |
| §9.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes (main), unchanged by this pull request | yes: on a connected normal base, locally constant sheaves correspond to continuous π₁^ét-actions, as used for the p-torsion local system | unchanged item |
| §10.2 | AlgebraicCurves §12G | yes | yes: (ii) C^ν regular curve; (iii) normalization genus equals the function-field genus | |
| §10.2 | AlgebraicCurves Layer 12; CanonicalModelsAndGonality §§1.1–1.7, 9.1; SchemeAndStackFoundations §4.13 | yes (main) | yes: §1.4 genus-zero and genus-one gonality | unchanged items |
| §10.3 | AlgebraicCurves §12G | yes | yes: (iii) strict transform and Hecke curve share normalization genus | |
| §10.3 | SchemeAndStackFoundations §§4.11–4.13, §§5.9–5.10 | yes (main) | in part; resolution, contraction and intersection update are inherited gaps | C01 |
| §10.4 | AlgebraicCurves §12G; Layer 12; SchemeAndStackFoundations §§4.11–4.13, §4.13 | yes | yes, except the inherited cyclic-resolution gap | C01 |
| contracts, line 1591 | AlgebraicCurves §12G; SchemeAndStackFoundations §4.13 | yes | yes, given the open embedding | C02 |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12G (i), as cited by §§6.2, 9.1, 9.8 | B̄ = ℙ¹, B = 𝔾_m, Z = ℙ¹; Z = ℙ¹ with doubled origin | t ↦ [t²:1] extends only to [S²:T²], value [1:0] at ∞; doubled origin: two extensions | holds; Z(p) projective meets the hypotheses | C02 |
| §12G (ii), as cited by §6.2 | g([S:T]) = [(S⁴−T⁴)T² : S²(S⁴−T⁴) : T⁶] into ℙ² | x = s⁴−1, y = s²(s⁴−1): y² = s⁴(s⁴−1)² = x²(x+1); [1:0] ↦ [0:1:0]; h = [S²:T²], degree 2 | holds; D = ℙ¹, gon 1 ≤ 1 | none |
| §12G (iii), as cited by §§10.2–10.4 | nodal cubic Y²Z = X²(X+Z) against ℙ¹, char ≠ 2 | normalization genera 0, 0; arithmetic genera 1, 0 | invariance holds for normalization genus only, as cited | none |
| §6.2 Check, degree-q map onto a rational image | B elliptic, q = 2 onto a line | gon(B) = 2, gon(D) = 1 ≤ 2 | holds | none |
| §6.4 (sample) | n = 1; n = 2 | n = 1: W = G, C/H ≅ ℙ¹; n = 2: \|W\| = 2\|G\|²; BT16 p. 741 has 1→G(p)ⁿ→G→Sₙ→1 and H\C = ℙ¹ | locator and statement agree | none |
| §10.2 (sample) | genus 0, genus 1, constant map | gonality 1 and 2, both < 3, threshold M₃; constant map has a point image | agrees with BT16 Cor. 31, p. 742 | none |
| §10.3 Check, chains | 1/3(1,1), 1/3(1,2), 1/p(1,p−1) | 3/1 = [3]; 3/2 = 2 − 1/2 → [2,2]; p/(p−1) → p−1 twos | holds; matches BT16 p. 742 | none |
| §10.4 | rational strict transform | birational onto image; (iii) gives normalization genus 0; §10.2 makes it Hecke | holds for p > M₃ | none |
| §9.1 Checks | Legendre at t = 2, 3, 0; p = 7, Ψ = diag(1,3) | j(2) = 256·27/4 = 1728; j(3) = 256·343/36 = 21952/9; pole at 0; 3 ∉ {1,2,4} | holds | none |
| §9.8 Check | K = ℂ(t), N = 2 | gon(ℂ(t)) = 1 < 2; identity isogeny of degree 1 | holds | none |
| contract sentence, line 1591 | read against §12G (i)–(iii) | target hypotheses ⊂ 12G's; "birational integral proper curves" = (iii) | true given the open embedding | C02 |
| `geometric_frey_mazur` (headline, unchanged) | N = 0, 1 | function-field gonality ≥ 1, so gonality < N fails: vacuous, as the README says | elaborates, binders kept | none |
| `full_monodromy` (headline, unchanged) | N = 2, K = k(t) | 7p > 1600 forces p ≥ 229; index D ≥ p gives gonality ≥ 7p/800 > 2 | consistent with the stated route | none |

- Source locators checked against the text: 7 (BT16 Theorems 1–2, p. 710; §2.3, p. 715; Proof of Theorem 29, p. 741; Corollaries 30–32 and the paragraph after Corollary 31, p. 742), covering §§6.2, 6.4, 9.1, 9.8, 10.2, 10.3, 10.4.
- Library declarations opened at the Tau Ceti pin: `AlgebraicGeometry.Scheme.IsCurveOver` and `IsCurveOver.valuationRing_stalk` (Curves/Basic.lean:39, :115); `homOfFunctionField`, `eq_homOfFunctionField_iff` (Birational/RationalMap/ValuationRing.lean:278, :310); `homOfFunctionFieldAlgHom`, `eq_homOfFunctionFieldAlgHom_iff`, `isoOfFunctionFieldAlgEquiv` (Birational/AlgHom.lean:71, :106, :155); `normalizationGenus` (Curves/Genus/Normalization.lean:73); `Hom.isCurveOver_image_of_not_subsingleton` (Curves/Image.lean:39); `Hom.isFinite_of_isDominant_of_isCurveOver` (Curves/Morphism.lean:37); `IsCurveOver.isRegular_normalization`, `IsCurveOver.isCurveOver_normalization` (Curves/Normalization.lean:113, :123): 12 declarations.
- Cross-roadmap citations resolved: every citation in the 8 changed lines (42 items), all found (ModularCurves §0D/§0E through its former-numbering table, ComplexComparisonPartII C−1.3 as C-1.3), plus ResolutionOfSingularitiesCharacteristicZero §6.2 and NeronModelsAndSemistableAbelianVarieties §1.3 read for C02 and the overlap check.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `declaration uses 'sorry'` warnings and nothing else. `#check @` of `gonality`, `full_monodromy` and `geometric_frey_mazur` on a copy of the file shows every binder present and matching the README's §§9.6 and 9.8 statements; the file is unchanged by this pull request.
- Record: the merge-base README has 11 layers; the head removes or retitles none, changes no heading and no Lean declaration.
- Sample targets outside the change (§§1.3, 1.4, 3.1, 3.4, 3.5, 4.1, 4.4, 5.4, 5.6, 7.1, 7.5, 8.4, 9.2) lie in untouched, unaffected text; this review of the change did not recheck them.

Downstream use: `geometric_frey_mazur`, 7 clauses: gonality → CanonicalModelsAndGonality §1.1 (body repeated in `Suggested.lean`); one-variable function field → Mathlib `FunctionField`; elliptic curves → Mathlib `WeierstrassCurve.IsElliptic`; nonconstant j → Mathlib `WeierstrassCurve.j`, `algebraMap`; geometric p-torsion → Mathlib `AddSubgroup.torsionBy` on `Point` over `AlgebraicClosure K`; Galois equivariance → Mathlib `WeierstrassCurve.Affine.Point.map`; isogeny → Tau Ceti `TauCeti.Isogeny`. Unchanged by this pull request.

Overlap check: read FuchsianOrbifolds, FuchsianOrbifoldsPartII and BallQuotientsAndComplexHyperbolicLattices (scope and ownership, on main). The change shares no object with them. The extension, image-normalization and genus-invariance statements it now cites are AlgebraicCurves §12G's (owner AlgebraicCurves, on main). NeronModelsAndSemistableAbelianVarieties §1.3 is the Néron mapping property, not a second owner. The smooth compactification of C02 is owned by ResolutionOfSingularitiesCharacteristicZero §6.2 on main, which BallQuotientsAndComplexHyperbolicLattices also cites.

Source independence: changed passages only. I compared the one changed prose passage (the contract sentence, line 1591) and the seven changed `*Needs:*` lines, which are citation lists, with BT16 §1, pp. 709–711, and §7, pp. 741–742; they share no wording. The largest share of locators is BT16's, 67 of 77. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: The headlines are Bakker and Tsimerman's geometric Frey–Mazur theorem and bounded-gonality rigidity on Z(p) (BT16, Annals 2016, Theorems 1–3, 29 and Corollaries 30–32), which settle conjectures of Kani–Schanz (1998) and Hermann (1991); full monodromy uses Abramovich's linear gonality bound (ABR96). Rests on the README summary and BT16 §1.

## Not verifiable

- In the copy given to this review, the pull request's description is cut off inside its table of declarations that are not closed. The prose after that point was not read against the head.

## Source issues

- **Misprint** in BT16 at Corollary 30, p. 742: the source gives the threshold of Theorem 29, p > M_N, for curves of genus below N; it should be M_{N+1}, since gonality is at most g + 1 ≤ N, not below N; affects nothing (README §10.1 already uses M_(N+1)).

## For the human reviewers

- none
