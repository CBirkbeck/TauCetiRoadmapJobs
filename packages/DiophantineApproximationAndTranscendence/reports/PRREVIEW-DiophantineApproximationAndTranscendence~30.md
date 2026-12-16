# Review of DiophantineApproximationAndTranscendence (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 144 changed lines since `2eed295`. I checked the four new sections (§§1.3a, 2.5a–2.5c), their locators, the four new Lean declarations and the supplier contracts, and the mathematics holds: every computed instance agrees, the locators are where the text says, and the file elaborates. The one finding is about ownership, not the mathematics. This part carries only this roadmap's half of a move that #3027 makes in pairs. AdelicHeightsAndSuccessiveMinima §2.5a and SlopesOfHermitianVectorBundles §§1.5, 1.6 and 6.6 on `main` already state the same four objects and are left untouched, so once this part merges each object has two owners on `main`. There are four small corrections (one in untouched text) and two format notes, none blocking. BGS94 is left for the human reviewers, since it could not be read.

## R01 (P2) — Each of the four new sections restates an object that a roadmap on `main` already owns, and this part does not change those owners

Once this part merges, `main` will have two owners for each of these objects. The two texts can then drift apart, and a consumer cannot tell which one to cite. The PR description says the part "can merge before the rest of #3027", but merging it first is exactly what creates the second owner.

The pairs, all on `main` and unchanged at this head:

- §2.5a (line 1382) against AdelicHeightsAndSuccessiveMinima §2.5a (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/AdelicHeightsAndSuccessiveMinima/README.md`, lines 25–92). Both state the same four groups of properties (well defined, standard data, change of basis, extreme cases), with the same three Checks and the same route. Its scope (line 196) says it "owns the elementary properties that DiophantineApproximationAndTranscendence §2.5 does not state". Its `Suggested.lean` (lines 58–98) declares `adelicHeight`, `adelicSubspaceHeight`, `adelicSubspaceHeight_one` and `adelicSubspaceHeight_top`. The statements match this file's lines 299–336 exactly.
- §1.3a (line 614) against SlopesOfHermitianVectorBundles §6.6 (`…/SlopesOfHermitianVectorBundles/README.md`, line 946). §6.6 has the same spherical height, the same normalisation of `ν`, and the same (i)–(iii). Its scope (line 1174) claims "spherical heights of multiforms". ChowFormsAndHeightsOfSubvarieties (line 17) takes its spherical height from §6.6.
- §2.5b (line 1402) against Slopes §1.5 (line 190), "Supermodularity of the degree". It cites the same Gaudron Prop. 4.23, states the same inequality for `H_A` and uses the same quotient-map route.
- §2.5c (line 1418) against Slopes §1.6 (line 209), "Sub-bundles of large degree". It cites the same Gaudron Prop. 5.3 and has the same Check with six subspaces of height at most `√2`.

At the head of #3027 those family sections keep their ids and cite this roadmap instead: AdelicHeightsAndSuccessiveMinima §2.5a cites §2.5a here, and Slopes §§1.5, 1.6 and 6.6 become corollaries of §§2.5b, 2.5c and 1.3a. This part carries none of those changes. This roadmap comes earlier in the order (both family roadmaps cite its §2.5), so it is the right owner.

The smallest repair is one of two:

- bring into this part #3027's changes to AdelicHeightsAndSuccessiveMinima §2.5a (and its four declarations) and to SlopesOfHermitianVectorBundles §§1.5, 1.6 and 6.6, each keeping its id and citing this roadmap; or
- leave §§1.3a and 2.5a–2.5c, and the four declarations, to the part of #3027 that revises those roadmaps, so that both sides of the move merge together.

## C01 — The description does not say that this roadmap gains BanachSpaceTheory as a supplier

§1.3a, the Layer 1 Dependencies (line 801) and the "From other roadmaps" contract now cite BanachSpaceTheory B7 for the normalised spherical measure. The description's line for this roadmap names only the four sections. Suggested addition to that line: "§1.3a takes the normalised spherical measure and its invariance from BanachSpaceTheory B7 (§7.3), a new supplier of this roadmap."

## C02 — In the route of §1.3a (i), the Gauss norms above `𝔭` are not "those at `𝔭`" under the normalisation the section fixes

Line 620 reads: "the Gauss norms at the primes of L above 𝔭 are those at 𝔭, the local degrees adding up to [L:K]". With ideal-normalised absolute values on `L`, as the section prescribes, `|P|_𝔓 = |P|_𝔭^([L_𝔓:K_𝔭])` for `P` over `K`. Equality holds only for the absolute value that extends `|·|_𝔭`. Suggested wording: "are those at 𝔭 raised to the local degree `[L_𝔓:K_𝔭]`, and these add up to `[L:K]`". The route of §2.5a (line 1390) already says it this way.

## C03 — The third Check of §1.3a names the wrong Mathlib declaration for the mean of `log |P|`

Line 630 calls the mean of `log |P|` over the torus "Mathlib's `Polynomial.mahlerMeasure`" in one variable. At the pin, `Polynomial.mahlerMeasure` is `exp` of that mean (`Mathlib/Analysis/Polynomial/MahlerMeasure.lean`), and the mean itself is `Polynomial.logMahlerMeasure`. Name `Polynomial.logMahlerMeasure`, or say "the logarithm of".

## C04 — Untouched text: README §2.5, line 1087, names a Tau Ceti lemma that the pin does not have

`TauCeti.linearIndependent_coordForms` is not in the pinned Mathlib or Tau Ceti. `TauCeti/NumberTheory/Height/Twisted/Basic.lean` has `TauCeti.coordForms_apply` and `TauCeti.coordForms_eq_one` (the coefficient matrix of the coordinate forms is the identity), from which independence follows. Name those, or describe the fact in prose. This is for a separate pull request.

## N01 — Two locators in the new sections lack their page

Bost 2001's "proof of (4.29)" (§1.3a, line 624) is on p. 207. Gaudron's Prop. 4.12 (§2.5c, line 1424) is on p. 53.

## N02 — Two supplier citations in the new sections name a roadmap or layer but not the section

"GlobalNumberFields's adeles and local extensions" (§2.5a *Needs:*, line 1400) is Layer 8 of that completed roadmap, which states `adeleExtension`. "BanachSpaceTheory B7" (§1.3a and line 801) is the layer; the measure is in §7.3, realised as `TauCeti.Probability.uniformSphereMeasure`.

## Previous findings

The previous review (of #3027, whose text for this folder is the same) had no finding. Its remarks:

- N01 (Bost 2001 and Gaudron Prop. 4.12 without a page): not repaired. Line 624 still reads "Bost 2001, proof of (4.29)" and line 1424 "with Prop. 4.12". Repeated as N01.
- N02 (GlobalNumberFields cited without a layer): not repaired. Line 1400 still reads "GlobalNumberFields's adeles and local extensions". Repeated in N02.
- Question on three library names (untouched text). `Baker.schneiderLang` and `Baker.linearIndependent_cons_one_of_linearIndependent_rat` are declared in `Suggested.lean` (lines 660 and 669), so they are this roadmap's own names. `TauCeti.linearIndependent_coordForms` is missing at the pin: C04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.3a (i) scalar invariance; Check 2 | ℚ, `P = s₁₁`, `2P` | place 2 contributes −log 2, spherical mean +log 2; other places 0; sum 0 | holds |
| §1.3a (i) extension | `L/K` of degree d | d embeddings over each σ, same mean; Σ_{𝔓\|𝔭} e·f·log\|P\|_𝔭 = d·log\|P\|_𝔭; divided by d[K:ℚ] | invariant (wording: C02) |
| §1.3a (ii) | N=2: `P=s₁`, `Q=s₁+s₂`; at 2: `(s₁+s₂)(s₁−s₂)` | −½ + (½log2−½) = −1+½log2 = h(PQ); \|s₁²−s₂²\|₂ = 1 = 1·1 | additive |
| §1.3a (iii) | N=1, `a·s^e`; N=2, `s₁`; N=3, `s₁`; N=2, `s₁s₂` | \|σa\| = \|σa\|; 1 ≤ e^{−½+½}; 1 ≤ e^{−¾+¾}; ½ ≤ e^{−1+1} | holds, sharp for linear forms |
| §1.3a constant −½·harmonic(N−1) | \|ξ\|² ~ Beta(1,N−1) on S^{2N−1} | E log\|ξ\| = ½(ψ(1)−ψ(N)) = −½H_{N−1}; Bost2001 line 1866: −(i/2)Σ_{m<d}1/m | agrees |
| §1.3a route of (iii) | g(λ)=σP(ξu+λx′), ξ≠0, σP(u)≠0 | g(0)=ξ^e σP(u)≠0; circle mean = log\|c\|+Σlog⁺\|a_j\| ≥ log\|g(0)\| | sound |
| §1.3a dominance for `gaussNorm_mul_eq_mul` | lex-least i, j attaining norms | p₁<i ⇒ \|coeff\|<\|P\|; p₁>i ⇒ p₂<j ⇒ \|coeff\|<\|Q\|: strict | hypothesis holds |
| §1.3a ν_N; Check 3 | Mathlib `toSphere_apply_univ`; N=2, `s₁s₂` | mass 2N·vol(ball); torus point norm √2; sup_{S³} = ½ at \|s_i\|=2^{−½} | true (C03 on name) |
| §2.5a whole space | w over v | Σ_{w\|v} mult(w) = [E:K]·mult(v); Σ e·f = [E:K]; exponent mult(v)/[K:ℚ] | = \|det A\|_𝔄 |
| §2.5a change of basis | RT (4.1), Φ=g⁻¹, matrix A·g, B=A | A·g·g⁻¹·A⁻¹ = 1 norm preserving ⇒ H_{Ag}(g⁻¹x)=H_A(x) | holds |
| §2.5a Checks 1–3 | ℚ, diag(1,e^{−c}); ℚ(i), (1,1); ℚ, n=1, A_∞=2 | e^{−c}, e^{−c}; (√2)^{2/2}=√2 vs 2^{1/4}; 2·\|x\|∏\|x\|_p = 2 | true |
| §2.5b and Checks | A=1, ℚe₁, ℚ(1,1); diagonal A, e₁, e₂; V⊂W | 1·1 ≤ 1·√2; \|det A\| = ∏\|a₁\|^{d}·∏\|a₂\|^{d}; identical sides | holds |
| §2.5b route | y_V = y_{V∩W}∧z, y_{V+W} = y_W∧z | \|y_{V+W}\| = \|y_W\|·\|z̄\|_{(V+W)/W} ≤ \|y_W\|·\|y_V\|/\|y_{V∩W}\| | sound at each place |
| §2.5c and Checks | A=1, n=2, B=√2; A_∞=diag(1,e^{−c}); V=0 | lines (1,0),(0,1),(1,±1) plus 0, ℚ²: six; e^{−c} < 1 = e^0; H(0)=1 | holds |
| `adelicHeight` | body of `Matrix.adelicHeight` at the pin | squared Euclidean norm to mult/(2[L:ℚ]); max norm to 1/[L:ℚ]; through `adeleExtension` | same object as §2.5a |
| `adelicSubspaceHeight` | U=⊥; ι empty | one empty minor 1, Plücker vector 1, height 1 = H_A(0) | as §2.5a |
| `adelicSubspaceHeight_one` | U=⊥; ℚ, U=ℚ(1,1); one-tactic probe | 1=1; √2=√2; `rfl`, `simp`, `simp [adelicSubspaceHeight]` leave the goal open | true, not padding |
| `adelicSubspaceHeight_top` | ι empty; ℚ, n=1, A_∞=2 | 1=1; 2 = (idele norm 2)^{1/1}; probe leaves the goal open | true, not padding |
| R01: objects compared | DAT §§2.5a, 1.3a, 2.5b, 2.5c against AdelicHeights §2.5a, Slopes §§6.6, 1.5, 1.6 | same statements, sources, routes and Checks; same four Lean statements | two owners |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3a | BanachSpaceTheory B7 | yes, on main, §7.3 | yes | `volume.toSphere` normalised, invariant under linear isometries; `TauCeti.Probability.uniformSphereMeasure`, `LinearIsometryEquiv.map_uniformSphereMeasure` (N02) |
| Layer 1 Dependencies | BanachSpaceTheory B7 | yes, §7.3 | yes | as above |
| "From other roadmaps" | BanachSpaceTheory, B7 "local theory and Euclidean sections" | yes, heading matches | yes | as above |
| §2.5a | GlobalNumberFields (adeles and local extensions) | yes, Layer 8 of the completed roadmap | yes | `adeleExtension` as a ring map (N02) |

- Source locators read at the text: 16 of 17 in the changed passages. Philippon 1991: Théorème 1 p. 255 (line 64), §1 pp. 257–258 (lines 129–165), Corollaire 2 p. 264 (line 465), Proposition 4 p. 266 (line 571), §2 B p. 273 (lines 882–901). Roy–Thunder: §1 pp. 3–4 (lines 120–177), p. 5 (lines 200–202), Lemma 3.1 p. 8 (line 290), Props 4.1–4.2 with (4.1) p. 11 (lines 400–423). Gaudron: Prop. 4.12 p. 53 (line 1103), Prop. 4.23 p. 61 (lines 1365–1395), Prop. 5.3 p. 64 (lines 1464–1486). Bost 2001: p. 207 (lines 1851–1877).
- Seeded sample: 1.3a and 2.5b fall in the change and were checked as above. The other thirteen targets are in untouched text that the change does not affect.
- Mathlib declarations opened at the pin: `MeasureTheory.Measure.toSphere`, `toSphere_apply_univ`, `MvPowerSeries.gaussNorm_mul_eq_mul` (its dominance hypothesis), `Polynomial.gaussNorm_mul`, `Polynomial.mahlerMeasure`, `circleAverage_log_norm_sub_const_eq_posLog`, `NumberField.prod_abs_eq_one`.
- Tau Ceti declarations opened at the pin: `Matrix.adelicHeight`, `Matrix.adelicHeight_one_eq_absoluteHeight2`, `Matrix.adelicHeight_mul_map_algebraMap`, `NumberField.adeleExtension`, `TauCeti.GlobalNumberFields.ideleNorm`, `coe_ideleNorm`, `Submodule.subspaceHeight_inf_mul_sup_le`, `one_le_subspaceHeight`, `finite_subspaceHeight_le`, `TauCeti.Probability.uniformSphereMeasure`, `map_uniformSphereMeasure`, `TauCeti.coordForms_eq_one`.
- Elaboration: `Suggested.lean` exits 0 with 48 warnings, all `declaration uses sorry`; no `set_option`, no sorried data. The elaborated types of the four new declarations keep every binder of their signatures.
- Dependency check: `depcheck: 37 roadmaps, 144 edges, 0 problem(s)`. The automatic checks all passed. Nothing outside the pull request's own roadmap folders changes.
- The roadmap as a record: 0 headings removed and 4 added; every layer of the README at the merge base keeps its id and subject.
- Pull request text: title and description read against this head (C01). The four sections and four declarations it names are present.

Overlap check: read SubspaceTheorem, HeightsAndUnits, LinearFormsInLogarithms, AdelicHeightsAndSuccessiveMinima (on main), EffectiveDiophantineMethods (at #5417), and, found by searching for the objects, SlopesOfHermitianVectorBundles and ChowFormsAndHeightsOfSubvarieties (on main). Shared objects: the elementary properties of `H_A` (owned on main by AdelicHeightsAndSuccessiveMinima §2.5a), and the spherical height of multiforms, the submodularity of `H_A` and the finiteness of sub-bundles of large degree (owned on main by SlopesOfHermitianVectorBundles §§6.6, 1.5, 1.6). This roadmap, earlier in the order, should be the one owner: R01. HeightsAndUnits defers its heights to this roadmap; SubspaceTheorem, LinearFormsInLogarithms and EffectiveDiophantineMethods share nothing.

Source independence: changed passages only. 8 passages compared with 4 sources (Philippon 1991, Bost 2001, Roy–Thunder, Gaudron), sharing nothing beyond formulas and short definitional clauses. The routes of (iii), §2.5b and §2.5c are written differently from the sources' proofs. Largest share of the changed locators: Philippon 1991, 6 of 17. Contents not compared, because the change adds sections inside existing layers and no layer. BGS94 was not read. The new sections repeat the family roadmaps' own text nearly word for word; that is project text, and R01 covers it.

Research link: §1.3a is the local height at the infinite places of Philippon 1991 and Bost–Gillet–Soulé 1994, used for heights of Chow forms. §§2.5a–2.5c are the twisted heights of Roy–Thunder 1996, with the submodularity and finiteness of Gaudron 2008, which are inputs of Bost's slope method (2001). This rests on the README and the four sources read.

## Not verifiable

- BGS94 (J. Amer. Math. Soc. 7, 1994), Corollary 1.4.3 and (1.4.10): the publisher's page refused the request and no other legal copy is known. The inequality was checked as Bost 2001 states it on p. 207.
- Philippon 1991, Proposition 4, p. 266: the proposition is at its locator, but its displayed formula is illegible in the recognised text. The value −½·harmonic(N−1) was computed independently and agrees with Bost 2001.

Automatic checks set aside as false positives: the citation resolver reports `Baker.schneiderLang` and `Baker.linearIndependent_cons_one_of_linearIndependent_rat` as found nowhere, but this roadmap's `Suggested.lean` declares both; the resolver searched only the pinned libraries.

## Source issues

- none

## For the human reviewers

- BGS94, cited in §1.3a (README line 624) for (iii), was not read: the AMS page refused the request. The cited corollary was checked only through its quotation in Bost 2001, p. 207.
- R01 asks how #3027 is split: either three family roadmap folders join this part, or the four sections wait for the part that revises those folders. In #3027 both sides of the move, out of the family, are one change.
