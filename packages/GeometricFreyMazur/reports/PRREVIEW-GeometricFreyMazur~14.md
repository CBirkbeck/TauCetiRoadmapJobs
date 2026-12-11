# Review of GeometricFreyMazur (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `88b1f7a`. The folder is the same as at the head the previous review read, so I checked again, at this head, that AlgebraicCurves §12G (whose prerequisites line changed since) exists and states what the seven edited `*Needs:*` lines and the rewritten contract sentence use: extension from a dense open, factorization through the normalization of the image, and birational invariance of the normalization genus. I also resolved every citation of the changed lines on `main`, opened the Tau Ceti declarations §12G names at the pin, read the BT16 locators of §§6.3, 6.4 and 10.2–10.4, ran the dependency check (clean) and elaborated `Suggested.lean` (two `sorry` warnings only). The previous review had no finding and this one has none, so the folder is accepted, with three small corrections and one format note, none blocking. Its remark on the order against the other open pull requests is answered by the description, which now places this pull request before #4355 for this folder and gives the rule for the others. Nothing is left for a human to decide.

## C01 — The eight supplier gaps the README already had on `main` are still declared

This change closes one gap; eight remain, each with a contract asking its supplier for a statement: `gap:hyperbolic-trigonometry` (FuchsianOrbifolds, contract at line 1597); `gap:analytic-cycle-current-transport`, `gap:hyperbolic-cycle-volume-comparisons` and `gap:relative-point-ball-volume` (ComplexKahlerGeometry, lines 1603–1607); `gap:free-locus-and-relative-cycle`, `gap:cyclic-surface-resolution-and-contraction` and `gap:surface-contraction-intersections` (SchemeAndStackFoundations, lines 1581–1585); and `gap:finite-group-quotient-analytification` (ComplexComparisonPartII, line 1625). Three of the lines this change edits still carry them: the `*Needs:*` lines of §§6.4, 10.3 and 10.4 (lines 930, 1286, 1298). They do not block, because the change did not introduce them. The repair is the one this pull request applied to the curve gap: state each one in its supplier as a new section at the end of the layer its contract names, or in this roadmap if it is special to it, and cite that section in place of the token and the contract.

## C02 — §12G (i) extends a morphism from an open subscheme of a regular proper curve, but nothing cited makes a curve of this roadmap such an open subscheme

§9.1 says that f_Ψ "extends uniquely from U to its smooth proper model because Z(p) is proper" (line 1086), §6.2 extends a map "from its smooth completion" (line 858), and §§9.7–9.8 extend over the smooth proper base. Each applies the extension to a nonproper smooth connected quasiprojective curve. AlgebraicCurves §12G (i) takes "`B ⊆ B̄` a nonempty open subscheme" as a hypothesis, and AlgebraicCurves 12B–12C build the regular projective model of a function field without stating that a smooth connected quasiprojective curve is a dense open subscheme of it (no sentence of Layer 12 mentions an open immersion of a given curve). So the edge to the statement that provides the embedding is missing. On `main` that statement is ResolutionOfSingularitiesCharacteristicZero §6.2: a smooth quasi-projective variety over a field of characteristic zero is a dense open of a smooth projective one; AlgebraicCurves 12C then identifies that compactification of a curve with the model of its function field.

The omission predates this change (the declared gap took the model for granted too), and no stated result changes. The smallest repair adds "ResolutionOfSingularitiesCharacteristicZero §6.2 (smooth compactification)" to the `*Needs:*` lines of §§6.2 and 9.1, which this change already edits, and of §9.7, with an entry under `## Exact supplier contracts`. Alternatively AlgebraicCurves §12G (i), which this pull request adds, could state the embedding itself.

## C03 — Untouched text: README, throughout (for example the Conventions, line 27, and §6.3, line 870), 83 locators of the form "BT16 line 1395" point into a text extraction no reader has

A reader holding the Annals article or the arXiv version cannot resolve "BT16 line N" or "BTE line N". The theorem, section and printed-page locator beside each one already identifies the place (§6.3 has "Proof of Theorem 29, p. 741" beside "BT16 line 1395"). Delete the 83 line references (on 71 lines) and keep the theorem and page locators. This is for a separate pull request.

## N01 — Untouched text: ComplexComparisonPartII heads its section "C-1.3" with a hyphen, while this README writes "C−1.3" with a minus sign (8 lines, for example the `*Needs:*` of §6.4 at line 930), so a text search for the cited id finds nothing.

## Verified sound

Earlier remarks at this head: C01 (inherited gaps) not repaired, raised again as C01; C02 (open embedding) not repaired, raised again as C02; C03 (order against #4186, #4628, #4629 and four others) repaired in the description, which names #4355, #4628 and #4629 as editors of these READMEs, states "whichever merges second gets `main` merged in" and lists `GeometricFreyMazur: this pull request → #4355`; a trial merge of this head with the heads of #4186, #4628 and #4629 still conflicts in this README (each rewrites "ModularCurves §0D; ModularCurves §0E" on lines 1114 and 1218), which that rule covers; C04 and N01 (untouched text) stand as C03 and N01.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2 | AlgebraicCurves §12G | yes, at this head | yes: (i) extension from a dense open, Z proper; (ii) unique finite h through C^ν | embedding of B in B̄ not cited: C02 |
| §6.2 | AlgebraicCurves Layer 12 | yes (main) | yes: 12B regular projective model, 12C morphisms | unchanged item |
| §6.2 | CanonicalModelsAndGonality §§1.1–1.7, 9.1 | yes (main; §1.6 "Functoriality under finite maps") | yes: gonality under finite maps | unchanged item |
| §6.2 | SchemeAndStackFoundations §4.13; §3.5 | yes (main) | yes: regular normalization of curves; norms of invertible sheaves | unchanged items |
| §6.4 | AlgebraicCurves §12G; Layer 12 | yes | yes: normalization of a curve is a regular curve; 12C dictionary for C/H ≅ ℙ¹ | |
| §6.4 | ComplexComparisonPartII C−1.3 | yes, headed C-1.3 (main) | in part; the quotient clause is the inherited gap | N01, C01 |
| §6.4 | SchemeAndStackFoundations §1.17; §4.13 | yes (main) | §1.17 in part (relative cycle is the inherited gap); §4.13 yes | C01 |
| §9.1 | AlgebraicCurves §12G | yes | yes: (i) with Z = Z(p) projective | embedding of U in Ū not cited: C02 |
| §9.1 | ModularCurves §0D, §0E | yes, as labels 0B–0E kept by ModularCurves' former-numbering note (main) | yes: finite étale schemes; descent and spreading out | unchanged items |
| §9.1 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes (main, "Local systems") | yes | unchanged item |
| §9.1 | AbelianSchemesAndArithmeticModuli A1.6, A3.2, A3.7 | yes (main) | yes: relative elliptic equivalence, multiplication maps, polarized Weil pairings | unchanged items |
| §9.1 | ModularCurvesPartII §5.7, §3.9 | yes (main) | yes: projective scalar level quotients; level-H structures | unchanged items |
| §9.8 | AlgebraicCurves §12G; Layer 12 | yes | yes: (i) for the classifying map on the model | C02 |
| §9.8 | AbelianSchemesAndArithmeticModuli A1.6, A1.8, A3.1–A3.5 | yes (main) | yes: Weil extension over Dedekind bases, isogenies, duals | unchanged items |
| §9.8 | NeronModelsAndSemistableAbelianVarieties §§1.3, 1.8 | yes (main) | yes: extension of generic morphisms; abelian schemes are Néron models | unchanged items |
| §9.8 | ModularCurves §0D, §0E; InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | as in §9.1 | yes | unchanged items |
| §10.2 | AlgebraicCurves §12G | yes | yes: (ii) C^ν regular curve; (iii) normalization genus equals the function-field genus over algebraically closed k | |
| §10.2 | AlgebraicCurves Layer 12; CanonicalModelsAndGonality §§1.1–1.7, 9.1; SchemeAndStackFoundations §4.13 | yes (main) | yes: §1.4 genus-zero and genus-one gonality | unchanged items |
| §10.3 | AlgebraicCurves §12G | yes | yes: (iii) strict transform and Hecke curve share normalization genus | |
| §10.3 | SchemeAndStackFoundations §§4.11–4.13, §§5.9–5.10 | yes (main) | in part; resolution, contraction and intersection update are inherited gaps | C01 |
| §10.4 | AlgebraicCurves §12G; Layer 12; SchemeAndStackFoundations §§4.11–4.13, §4.13 | yes | yes, except the inherited cyclic-resolution gap | C01 |
| contracts, line 1591 | AlgebraicCurves §12G; SchemeAndStackFoundations §4.13 | yes | yes, given the open embedding | C02 |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12G (i), as cited by §§6.2, 9.1, 9.8 | B̄ = ℙ¹, B = 𝔾_m, Z = ℙ¹; Z = line with doubled origin | t ↦ [t²:1] extends to [S²:T²], value [1:0] at ∞, one extension; doubled origin: two extensions | holds; Z(p) projective, so separated | C02 |
| §12G (ii), as cited by §6.2 | g = [(S⁴−T⁴)T² : S²(S⁴−T⁴) : T⁶] into ℙ² | x = s⁴−1, y = s²(s⁴−1): y² = s⁴(s⁴−1)² = x²(x+1); h = [S²:T²], degree 2 | holds; D = ℙ¹, gon(D) = 1 ≤ gon(X) = 1 | none |
| §12G (iii), as cited by §§10.2–10.4 | nodal cubic Y²Z = X²(X+Z) against ℙ¹, char ≠ 2 | normalization genera 0 and 0; arithmetic genera 1 and 0 | invariance holds for the normalization genus only, as cited | none |
| §6.2 Check | B elliptic, degree 2 onto a line | gon(B) = 2, gon(D) = 1 ≤ 2 | holds | none |
| §6.3 (sample; cited by §6.4) | n = 1 | φ = f∘h⁻¹ on ℙ¹, degree one onto its image; BT16 line 1395–1396 has φ: ℙ¹ → SymⁿZ(p) of degree 1 onto its image | locator and statement agree | none |
| §6.4 | n = 1; n = 2 | n = 1: extension is G(p); n = 2: order 2·\|G(p)\|²; BT16 line 1405–1407 has 1→G(p)ⁿ→G→Sₙ→1 and H\C = ℙ¹ | agree | none |
| §10.2 | genus 0, genus 1 | gonality 1 and 2, both < 3, threshold M₃; BT16 Cor. 31, p. 742 (line 1462) | agree | none |
| §10.3 Check | 1/3(1,1), 1/3(1,2), 1/p(1,p−1) | 3/1 = [3]; 3/2 = 2 − 1/2 → [2,2]; p/(p−1) → p−1 twos | holds; BT16 line 1464–1469 gives n = 2, 3 at CM points, n = p at singular bicusps | none |
| §10.4 (sample) | rational strict transform; exceptional component | image birational, normalization genus 0 by (iii), Hecke by §10.2; exceptional maps to a point; BT16 line 1474, p. 742 | agree for p > M₃ | none |
| §9.1 Checks | Legendre t = 2, 3, 0; p = 7, Ψ = diag(1,3) | j(2) = 256·27/4 = 1728; j(3) = 256·343/36 = 21952/9; pole at 0; 3 ∉ {1,2,4} | holds | none |
| §9.8 Check | K = ℂ(t), N = 2 | gonality 1 < 2; identity isogeny of degree 1 | holds | none |
| contract sentence, line 1591 | read against §12G (i)–(iii) | hypotheses (alg. closed, char 0, proper target) inside 12G's; "birational integral proper curves" is (iii) | true given the open embedding | C02 |
| `geometric_frey_mazur` (headline, unchanged) | N = 0, 1 | gonality ≥ 1 on function fields, so gonality < N fails: vacuous, as §9.8 says | elaborates; binders present | none |
| `full_monodromy` (headline, unchanged) | N = 1 | 800 < 7p forces p ≥ 127 > 5; hypotheses consistent | elaborates; binders present | none |

- Source locators checked against the text: 6 (BT16 Proof of Theorem 29, p. 741, for §§6.2, 6.3 and 6.4; Corollaries 30–32 and the paragraph after Corollary 31, p. 742, for §§10.2–10.4). The other sample targets (§§0.3, 1.4, 1.7, 2.2, 2.6, 2.7, 3.1, 4.4, 5.2–5.6) lie in text the change neither touches nor affects and were not rechecked.
- Library declarations opened at the Tau Ceti pin: `AlgebraicGeometry.Scheme.IsCurveOver` and `IsCurveOver.valuationRing_stalk` (Curves/Basic.lean); `homOfFunctionField`, `eq_homOfFunctionField_iff` (Birational/RationalMap/ValuationRing.lean); `homOfFunctionFieldAlgHom`, `eq_homOfFunctionFieldAlgHom_iff`, `isoOfFunctionFieldAlgEquiv` (Birational/AlgHom.lean); `normalizationGenus` (Curves/Genus/Normalization.lean); `Hom.isCurveOver_image_of_not_subsingleton` (Curves/Image.lean); `Hom.isFinite_of_isDominant_of_isCurveOver` (Curves/Morphism.lean); `IsCurveOver.isRegular_normalization`, `IsCurveOver.isCurveOver_normalization` (Curves/Normalization.lean): 12, all present.
- Cross-roadmap citations resolved: every citation of the 8 changed lines, all found; ResolutionOfSingularitiesCharacteristicZero §6.2 read for C02.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `declaration uses 'sorry'` warnings and nothing else. The elaborated types of `gonality`, `full_monodromy` and `geometric_frey_mazur` keep every binder and match §§9.6 and 9.8; the file is unchanged by this pull request, so no padding probe was rerun.
- Record: the merge-base README has 11 layers; the head removes or retitles none and changes no heading and no Lean declaration.
- The pull request's text: its table row "AlgebraicCurves | §10.7, §12F, §12G | … GeometricFreyMazur (§12G)" and the note that §12G cites SchemeAndStackFoundations §4.13 agree with this head; no section, headline or supplier of this folder is removed.

Downstream use: `geometric_frey_mazur`, 7 clauses: gonality → CanonicalModelsAndGonality §1.1 (body repeated in `Suggested.lean`); one-variable function field → Mathlib `FunctionField`; elliptic curves → Mathlib `WeierstrassCurve.IsElliptic`; nonconstant j → Mathlib `WeierstrassCurve.j`, `algebraMap`; geometric p-torsion → Mathlib `AddSubgroup.torsionBy` on `Point` over `AlgebraicClosure K`; Galois equivariance → Mathlib `WeierstrassCurve.Affine.Point.map`; isogeny → Tau Ceti `TauCeti.Isogeny`. Unchanged by this pull request.

Overlap check: read FuchsianOrbifolds, FuchsianOrbifoldsPartII and BallQuotientsAndComplexHyperbolicLattices (scope and ownership, on main); nothing shared with the change. The extension, image-normalization and genus-invariance statements now cited are AlgebraicCurves §12G's (owner AlgebraicCurves, on main); the smooth compactification of C02 is owned by ResolutionOfSingularitiesCharacteristicZero §6.2 on main.

Source independence: changed passages only. 8 passages compared with 1 source (the contract sentence at line 1591 and the seven changed `*Needs:*` lines, which are citation lists, against BT16 §7, pp. 741–742), none shared; largest share BT16, 69 of 79 locators by my count (BTE 6, ABR96 2, BLR90 1, Sil09 1); the arrangement was not compared, since no layer is added, removed or reordered.

Research link: The headlines are Bakker and Tsimerman's geometric Frey–Mazur theorem and bounded-gonality rigidity on Z(p) (BT16, Annals 2016, Theorems 1, 2 and 29, Corollaries 30–32), answering Kani–Schanz (1998) and Hermann (1991); full monodromy uses Abramovich's linear gonality bound (ABR96). Rests on the README summary and BT16 §§1, 7.

## Not verifiable

- The description was read as it stands on the pull request, whose branch has moved past `840ca8d`; this review reads the folder at `840ca8d` only.
- The heads of #4189, #4349, #4355 and #4396 were not at hand, so their conflict with this README was not recomputed; #4186, #4628 and #4629 were trial-merged.

## Source issues

- **Misprint** in BT16 at Corollary 30, p. 742: the source gives the threshold of Theorem 29, p > M_N, for curves of genus below N; it should be M_{N+1}, since gonality is at most g + 1 ≤ N, not below N; affects nothing.

## For the human reviewers

- none
