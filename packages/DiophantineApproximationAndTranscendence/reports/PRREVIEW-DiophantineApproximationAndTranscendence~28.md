# Review of DiophantineApproximationAndTranscendence (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 140 changed lines since `8703658`. The change is §1.3a (spherical heights of multihomogeneous forms), §§2.5a–2.5c (the adelic heights H_A, their submodularity and their Northcott property) and four declarations of `Suggested.lean`; every statement, route and Check in it was recomputed on explicit and degenerate cases, the locators were read in Philippon 1991, Bost 2001, Roy–Thunder and Gaudron, and the Lean definitions were compared with the pinned Tau Ceti. There is no finding. There are one small correction (the pinned Tau Ceti already has the vector height that `Suggested.lean` defines again) and two format notes, none blocking. For the humans: BGS94 was not read, and its corollary is checked only as Bost 2001 quotes it.

## C01 — The pinned Tau Ceti already defines the adelic height of vectors and proves three of the properties §2.5a asks for; the roadmap defines it a second time and names neither

An implementer who follows §2.5a and `Suggested.lean` would build a second copy of a library object. At the pin, `TauCeti/NumberTheory/Height/Adelic/Basic.lean` has `Matrix.adelicHeight`, with the same body as `adelicHeight` of `Suggested.lean` (line 296): in a scratch file importing both, `adelicHeight A x = Matrix.adelicHeight A x` is closed by `rfl`. The same file proves the scalar invariance for `A ∈ GL_n(𝔄_K)` (`Matrix.GeneralLinearGroup.adelicHeight_smul`), the value at `A = 1` (`Matrix.adelicHeight_one_eq_absoluteHeight2`, `Matrix.adelicHeight_one_algebraMap`) and the change of basis for vectors (`Matrix.adelicHeight_mul_map_algebraMap`). The module docstring (line 60) says the heights "are written out below", three lines after saying that the file's names for Tau Ceti objects "are abbreviations of the Tau Ceti definitions, not second definitions"; the README names the library declarations neither in §2.5a nor in the "From Tau Ceti" contract.

The smallest change: make `adelicHeight` an abbreviation of `Matrix.adelicHeight`, as the file does for `height2` and `subspaceHeight`; add to §2.5a a line `*In Tau Ceti:*` with the four declarations above, after the statements they realise; and name the file in the contract. The subspace height, its values at `A = 1` and on the whole space, and §§2.5b–2.5c have no counterpart at the pin and stay as they are.

## N01 — Two new locators lack their page

Bost 2001's "proof of (4.29)" in §1.3a (line 624) is on p. 207. Gaudron's Prop. 4.12, cited in §2.5c (line 1422), is on p. 53.

## N02 — The *Needs:* line of §2.5a cites GlobalNumberFields without a layer

"GlobalNumberFields's adeles and local extensions" (line 1398) is Layer 8, "finite extensions of adeles and ideles", of that roadmap, which states `adeleExtension`; naming the layer lets a reader find it.

## Previous findings

The previous review had no finding. Its remarks, for the record:

- C01 (the two new theorems are checks, not headlines) — repaired: the module docstring now says they "are not headline theorems: they are sanity checks".
- C02 (the README names neither the Lean declarations nor the Tau Ceti declarations they use) — repaired: §2.5a names `adelicHeight`, `adelicSubspaceHeight`, `adelicSubspaceHeight_one` and `adelicSubspaceHeight_top`, and the contract lists `NumberField.adeleExtension` and `TauCeti.GlobalNumberFields.ideleNorm`. C01 above is a new point: the library declaration it names was not at the pin then.
- C03 (the description does not name the new supplier) — not settled: see the question below.
- N01 (two locators without their page) — not repaired; repeated as N01.

## Questions for the author

- Does the description say that this roadmap gains §1.3a, with BanachSpaceTheory B7 as a new supplier, and §§2.5a–2.5c? The copy of the description I read is cut off after the paragraph on AdelicHeightsAndSuccessiveMinima; the part before it names this roadmap only as what that roadmap's §2.5a now cites. If the rest does not say it either, a sentence that would be right: "DiophantineApproximationAndTranscendence gains §1.3a (spherical heights of multihomogeneous forms), with BanachSpaceTheory B7 as a new supplier, and §§2.5a–2.5c (elementary properties, submodularity and the Northcott property of the adelic heights H_A), with the four adelic-height declarations that leave AdelicHeightsAndSuccessiveMinima."
- Untouched text: three library names of the README (the independence of the coordinate forms at line 1087, and two names of the `Baker` group at lines 2277 and 2291) do not occur as written in the sources of the pinned Mathlib and Tau Ceti. Are they generated names, or names from before a rename? I searched the sources only and did not elaborate them. This is outside the change and for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.3a (iii) sup bound | N=1, P=a·s^e; N=2, P=z₁; N=2, P=z₁z₂ | \|a\|=\|a\|; sup 1, bound exp(−½+½)=1; sup ½, m=−1, bound exp(−1+1)=1 | holds, sharp for z₁ |
| §1.3a constant −½·harmonic(N−1) | \|x₁\|² is Beta(1,N−1) on S^{2N−1} | E log\|x₁\| = ½(ψ(1)−ψ(N)) = −½·H_{N−1}; Bost2001 lines 1866–1869 has −(i/2)Σ_{m<d}1/m | agrees |
| §1.3a route of (iii) | g(λ)=σ(P)(ξu+λx′), ξ≠0, σ(P)(u)≠0 | g(0)=ξ^e·σ(P)(u)≠0; circle mean = log\|lead\|+Σlog⁺\|a_i\| ≥ log\|g(0)\|; V_θ x = ξu+e^{iθ}x′ | sound |
| §1.3a (i) scalar, Check 2 | ℚ, P=s, 2P | place 2: −log 2; spherical mean: +log 2; sum 0 | holds |
| §1.3a (i) extension | L/K of degree d | d embeddings over each σ; Σ_{𝔓\|𝔭} log\|P\|_𝔓 = d·log\|P\|_𝔭; divided by d[K:ℚ] | invariant |
| §1.3a normalisation of ν_N | Mathlib `toSphere_apply_univ` | total mass dim·vol(ball) with dim = 2N | as stated |
| §1.3a Check 3 | N=2, P=z₁z₂ | torus point has norm √2, not on S³; sup on S³ = ½ at \|z_i\|=2^{−½} | true |
| §2.5a whole space | w over v, finite and infinite | ∏_{w\|v}\|a\|_w^{1/[E:ℚ]} = \|a\|_v^{[E:K]/[E:ℚ]}; Σ_{w\|v} mult(w) = mult(v)[E:K] | = \|det A\|_𝔄 |
| §2.5a change of basis | Roy–Thunder (4.1) with Φ=g⁻¹, A·g | B = (A·g)·g⁻¹ = A, so H_{A·g}(g⁻¹x) = H_A(x) | holds |
| §2.5a Checks 1–3 | ℚ, diag(1,e^{−c}); ℚ(i), x=(1,1); ℚ, n=1, A_∞=2 | e^{−c}, e^{−c}; (√2)^{2/2}=√2 against 2^{1/4}; 2·\|x\|_∞∏\|x\|_p = 2 | true |
| §2.5b submodularity | A=1, ℚe₁, ℚ(1,1); diagonal A, Ke₁, Ke₂; V⊂W | 1·1 ≤ 1·√2; both sides ∏\|a₁a₂\|_v^{d_v}; identical sides | holds |
| §2.5b route | y_V=y_{V∩W}∧z, y_{V+W}=y_W∧z | \|y_{V+W}\|\|y_{V∩W}\| = \|y_W\|\|z̄\|_{(V+W)/W}\|y_{V∩W}\| ≤ \|y_W\|\|y_V\| | sound at each place |
| §2.5c lower bound and Northcott | A=1, n=2, B=√2; A_∞=diag(1,e^{−c}); V=0 | a²+b²≤2 gives four lines, six subspaces; H(ℚe₂)=e^{−c}<1; H(0)=1≥exp(0); −c(A)·p ≤ log c_p | holds |
| `adelicHeight` | against `Matrix.adelicHeight` at the pin | equality closed by `rfl` | same object (C01) |
| `adelicSubspaceHeight` | U=⊥; ι empty; minors of 1 | one empty minor 1, Plücker 1, height 1; (Λ^p 1)_{IJ}=δ_{IJ} | height 1 on 0, as §2.5a |
| `adelicSubspaceHeight_one` | U=⊥; ℚ, U=ℚ(1,1) | 1 = `subspaceHeight ⊥`; √2=√2; `rfl` and `simp` leave the goal open | true, not empty |
| `adelicSubspaceHeight_top` | ι empty; K=ℚ, L=ℚ(i), n=1, A_∞=2 | 1=1; 2·(\|b\|²∏\|b\|_𝔓)^{½}=2 = idele norm of 2; `rfl` and `simp` fail | true, not empty |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3a | BanachSpaceTheory B7 | yes, on main and at this head | yes | the normalised spherical measure from `volume.toSphere` and its invariance under linear isometries; realised at the pin as `TauCeti.Probability.uniformSphereMeasure` |
| §2.5a | GlobalNumberFields (adeles and local extensions) | yes, Layer 8 of the completed roadmap | yes | states `adeleExtension` as a ring map; cited without its layer (N02) |

- Source locators read at the text: 16 of the 17 in the changed passages. Philippon 1991: Théorème 1 p. 255 (lines 64–65), §1 pp. 257–258 (lines 129–165), Corollaire 2 p. 264 (lines 465–469), Proposition 4 p. 266 (line 571), §2 B p. 273 (lines 883–901). Roy–Thunder: §1 pp. 3–4 (lines 144–177), p. 5 (lines 200–202), Lemma 3.1 p. 8 (line 290), Propositions 4.1 and 4.2 with (4.1) p. 11 (lines 400–423). Gaudron: Prop. 4.12 p. 53 (line 1103), Prop. 4.23 p. 61 (lines 1365–1395), Prop. 5.3 p. 64 (lines 1464–1486). Bost 2001: p. 207 (lines 1851–1877). BGS94 only through Bost.
- Seeded sample: 1.3a and 2.5b fall in the change and were checked as above; the other thirteen targets are untouched text the change does not affect.
- Mathlib declarations opened at the pin: `MvPowerSeries.gaussNorm` (`Mathlib/RingTheory/MvPowerSeries/GaussNorm.lean`), `Polynomial.gaussNorm_mul` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`), `MeasureTheory.Measure.toSphere_apply_univ` (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`), `circleAverage_log_norm_sub_const_eq_posLog` (`Mathlib/Analysis/SpecialFunctions/Integrals/PosLog.lean`), `NumberField.prod_abs_eq_one` (`Mathlib/NumberTheory/NumberField/ProductFormula.lean`).
- Tau Ceti declarations opened at the pin: `Matrix.adelicHeight` and its lemmas (`TauCeti/NumberTheory/Height/Adelic/Basic.lean`), `TauCeti.height2`, `absoluteHeight2`, `Submodule.subspaceHeight`, `one_le_subspaceHeight`, `finite_subspaceHeight_le`, `subspaceHeight_inf_mul_sup_le`, `TauCeti.plucker`, `adeleExtension`, `ideleNorm`, `coe_ideleNorm`.
- The roadmap as a record: 0 headings removed, 4 added; every layer of the README at the merge base is present with its id and subject. Ownership: AdelicHeightsAndSuccessiveMinima at this head no longer declares the four adelic-height names and cites §2.5a here; ArakelovGeometryAndAbelianHeights, HeightsRationalPointsAndObstructions, ChowFormsAndHeightsOfSubvarieties and SlopesOfHermitianVectorBundles cite §§1.3a, 2.5a–2.5c without restating them.
- Dependency check: `depcheck: 37 roadmaps, 164 edges, 0 problem(s)`. The automatic checks all passed. No file outside the pull request's own roadmap folders is changed.
- Elaboration: `Suggested.lean` elaborates with exit code 0; 48 warnings, all `declaration uses sorry`; no `set_option`, no sorried data; the elaborated types of the four new declarations keep every binder of their signatures.
- Downstream use: the supermodularity of the adelic degree and the attainment of the maximal slope in ArakelovGeometryAndAbelianHeights, 3 clauses: H_Ξ(V) for a presentation → §2.5a; submodularity → §2.5b; lower bound and finiteness → §2.5c.

Overlap check: read SubspaceTheorem, HeightsAndUnits, LinearFormsInLogarithms and AdelicHeightsAndSuccessiveMinima (on main, the last also at this head), EffectiveDiophantineMethods and SuccessiveMinima (open); nothing shared. The elementary properties of H_A, which AdelicHeightsAndSuccessiveMinima owned on main, have this roadmap's §2.5a as their one owner at this head; spherical heights of forms are owned here alone.

Source independence: changed passages only. 9 passages compared with 4 sources (Philippon 1991, Bost 2001, Roy–Thunder, Gaudron), none shared beyond formulas and short definitional clauses; the routes of (iii), §2.5b and §2.5c are written differently from the sources' proofs. Largest share of the changed locators: Philippon 1991, 6 of 17. Contents not compared: the change adds sections inside existing layers and no layer. BGS94 was not read.

Research link: §1.3a is the local height at infinite places of Philippon 1991 and Bost–Gillet–Soulé 1994, used for heights of Chow forms; §§2.5a–2.5c are the twisted heights of Roy–Thunder 1996 with the submodularity and finiteness of Gaudron 2008, inputs of Bost's slope method (2001). Rests on the README and the four sources read.

## Not verifiable

- BGS94 (J. Amer. Math. Soc. 7, 1994), Corollary 1.4.3 and (1.4.10): no copy was read; the inequality was checked as Bost 2001 states it on p. 207, which agrees with (iii).
- Philippon 1991, Proposition 4, p. 266: the proposition is at its locator, but its displayed formula is not legible in the recognised text; the value −½·harmonic(N−1) was computed independently and agrees with Bost 2001.
- The pull request's description: the copy read is cut off partway, so its later paragraphs were not compared with the head.

## Source issues

- none

## For the human reviewers

- BGS94, cited in §1.3a (README line 624) for (iii), was not read; the cited corollary was checked only through its quotation in Bost 2001, p. 207.
- The decision on sections leaving the family was applied to the four adelic-height declarations that leave AdelicHeightsAndSuccessiveMinima: §2.5a here states them in full, and that roadmap's §2.5a cites it.
