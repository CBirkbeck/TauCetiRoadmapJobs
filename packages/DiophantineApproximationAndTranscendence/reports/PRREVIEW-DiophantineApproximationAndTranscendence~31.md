# Review of DiophantineApproximationAndTranscendence (pull request #6706 at 750d48d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 117 changed lines since `2eed295`. I checked the three new sections (§§2.5a–2.5c) with their Checks and routes, their locators in Roy–Thunder and Gaudron, the four new Lean declarations, the supplier contracts and the pull request's text. The mathematics holds on every instance computed, the locators are where the text says, and the file elaborates; there is no finding. The earlier finding on ownership is deferred (D01) and is not counted. There are two small corrections (one on the description, one in untouched text) and no format note. Nothing is left for a human to decide beyond the final approval.

## C01 — The description does not say that this folder leaves out §1.3a of #3027

The description says "The text of the 18 files is carried from #3027, with these repairs that #3027 does not have", and its list of repairs has no entry for this roadmap. At this head the README differs from #3027's: §1.3a (spherical heights of multihomogeneous forms) is left out, together with its lines in the Layer 1 Dependencies, the scope paragraph, the "From other roadmaps" contract and the references (Philippon 1991, BGS94, Bost 2001). The *Needs:* line of §2.5a now names GlobalNumberFields Layers 8 and 0, and §2.5c gives the page of Gaudron's Prop. 4.12. A reader of the description would also expect #3027, once `main` is merged there, to carry nothing more of this folder, while it still carries §1.3a.

Suggested addition to the list of repairs: "DiophantineApproximationAndTranscendence: §1.3a (spherical heights of multihomogeneous forms) is left out with the lines that go with it (the Layer 1 Dependencies, the scope, the BanachSpaceTheory contract and three references), since SlopesOfHermitianVectorBundles §6.6 owns that height on `main`; the *Needs:* line of §2.5a names GlobalNumberFields Layers 8 and 0, and §2.5c gives the page of Gaudron's Prop. 4.12." And add "DiophantineApproximationAndTranscendence §1.3a" to the two lists of what stays in #3027 (the opening paragraph and "The rest of #3027 is left to other parts").

## C02 — Untouched text: README §2.5, line 1067, names a Tau Ceti lemma that the pin does not have

`TauCeti.linearIndependent_coordForms` is in neither the pinned Mathlib nor the pinned Tau Ceti, so a reader who searches for it finds nothing. `TauCeti/NumberTheory/Height/Twisted/Basic.lean` has `TauCeti.coordForms_apply` and `TauCeti.coordForms_eq_one` (the coefficient matrix of the coordinate forms is the identity), from which independence follows. Name those, or state the fact in prose. This is for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (BanachSpaceTheory as a new supplier, not in the description): no longer applies. §1.3a is removed at this head and the README cites BanachSpaceTheory nowhere.
- C02 (Gauss norms above `𝔭` in the route of §1.3a) and C03 (the Mathlib name for the mean of `log |P|` in §1.3a): no longer apply; the section is removed.
- C04 (untouched text, `TauCeti.linearIndependent_coordForms`): not repaired, in untouched text; repeated as C02.
- N01: repaired. §2.5c now reads "with Prop. 4.12, p. 53"; the Bost 2001 locator left with §1.3a.
- N02: repaired. The *Needs:* line of §2.5a reads "GlobalNumberFields Layer 8 (the extension of adeles along a finite extension, `NumberField.adeleExtension`) and Layer 0"; the BanachSpaceTheory citation left with §1.3a.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §2.5a definition against `Matrix.adelicHeight` | body at the pin | squared Euclidean norm to `mult(w)/(2[L:ℚ])`; sup norm to `1/[L:ℚ]`; `A` through `adeleExtension` | same object |
| §2.5a whole space, `adelicSubspaceHeight_top` | ι empty; ℚ, n=1, A_∞=2; extension E/K | 1 = 1; 2 = (idele norm 2)^1; Σ local degrees = [E:K], exponent `d_v` | holds |
| §2.5a change of basis | g ∈ GL_n(K) | (A·g)(g⁻¹x) = Ax at every place, both sides equal | holds |
| §2.5a Check 1 | ℚ, A_∞ = diag(1, e^(−c)) | H_A(e₂) = e^(−c); H_A(ℚ²) = \|det A\| = e^(−c) | true |
| §2.5a Check 2 | ℚ(i), x = (1,1) | (√2)^(2/2) = √2; wrong exponent ½ gives 2^(1/4) | true, separates |
| §2.5a Check 3 | ℚ, n=1, A_∞=2 | 2·\|x\|_∞·∏\|x\|_p = 2; infinite place alone 2\|x\| | true, separates |
| `adelicSubspaceHeight`, `adelicSubspaceHeight_one` | U = ⊥; ℚ, U = ℚ(1,1); one-tactic probe | empty minor 1, Plücker 1, height 1; √2 = √2; `rfl`, `simp`, `exact?` leave the goal open | true, not padding |
| §2.5b inequality and Checks | A=1: ℚe₁, ℚ(1,1); diagonal A: Ke₁, Ke₂; V ⊂ W | 1·1 ≤ 1·√2; \|det A\|·1 = ∏\|a₁\|^(d_v)·∏\|a₂\|^(d_v); identical sides | holds |
| §2.5b route | quotient map V/(V∩W) → (V+W)/W | dist to V∩W ≥ dist to W; exterior power norm ≤ 1 at each place | sound |
| §2.5b against Gaudron Prop. 4.23 | Hermitian case, Δ = 1 | error term (n₁+n₂)·log Δ = 0; deĝ = −log H gives the stated inequality | supported |
| §2.5c bound | c(A) = max_p max(0, −log c_p / p); V = 0 | c_p = e^(log c_p) ≥ e^(−c(A)·p); H(0) = 1 ≥ e^0 | holds |
| §2.5c Check 1 | ℚ, A=1, n=2, B=√2 | a²+b² ≤ 2 coprime: (1,0),(0,1),(1,±1); plus 0 and ℚ² (height 1): six | true |
| §2.5c Check 2 | A_∞ = diag(1, e^(−c)), c > 0 | H_A(ℚe₂) = e^(−c) < 1 = e^(−0·1) | true, c(A)=0 fails |
| §2.5c against Gaudron Prop. 5.3 | slope μ_n(F) = −log H_A(F)/dim F | bounded above; finitely many F of slope ≥ a; n+1 dimensions | supported |
| `ideleNorm` contract | `coe_ideleNorm` at the pin | ∏ normalised infinite values · ∏ᶠ finite norms, no degree root | as the contract says |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5a | GlobalNumberFields Layer 8 | yes, completed roadmap, "finite extensions of adeles and ideles" | yes | defines `adeleExtension` with `adeleExtension_algebraMap` and tower compatibility |
| §2.5a | GlobalNumberFields Layer 0 | yes, "places, completions, and the product formula" | yes | functoriality under a finite extension, local degrees in the exponents |

- Source locators read at the text: 8 of 8 in the changed passages. Roy–Thunder §1, pp. 3–4 (Roy–Thunder lines 120–177), p. 5 (lines 196–202), Lemma 3.1, p. 8 (line 290), Propositions 4.1 and 4.2 with (4.1), p. 11 (lines 400–423). Gaudron Prop. 4.12, p. 53 (Gaudron line 1103), Prop. 4.23, p. 61 (lines 1365–1395), Prop. 5.3, p. 64 (lines 1464–1486).
- Seeded sample: 2.5a and 2.5c fall in the change and were checked as above. The other thirteen targets are in untouched text that the change does not affect.
- Tau Ceti declarations opened at the pin: `Matrix.adelicHeight`, `Matrix.GeneralLinearGroup.adelicHeight_smul`, `Matrix.adelicHeight_one_eq_absoluteHeight2`, `Matrix.adelicHeight_one_algebraMap`, `Matrix.adelicHeight_mul_map_algebraMap` (`TauCeti/NumberTheory/Height/Adelic/Basic.lean`), `NumberField.adeleExtension`, `TauCeti.GlobalNumberFields.ideleNorm`, `coe_ideleNorm`, `one_le_subspaceHeight`, `finite_subspaceHeight_le`, `subspaceHeight_inf_mul_sup_le`, `TauCeti.coordForms_eq_one`.
- Cross-roadmap citations resolved: 2 in the changed sections (table above); AdelicHeightsAndSuccessiveMinima §2.5a and SlopesOfHermitianVectorBundles §§1.5, 1.6 read on `main` for D01 (unchanged there).
- Elaboration: `Suggested.lean` elaborates with 48 warnings, all `declaration uses sorry`; no `set_option`, no sorried data. `#check @name` on the four new declarations: every binder of each signature is in the elaborated type.
- Dependency check: `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`. The automatic checks all passed. Nothing outside the pull request's own roadmap folders changes.
- The roadmap as a record: 0 headings removed, 3 added; every layer of the README at the merge base keeps its id and subject.
- Pull request text: the title and the line for this roadmap ("(3): adelic subspace heights") agree with the head; 31+3+3+2+2+2+1+1 = 45 sections in 8 roadmaps. The list of differences from #3027 omits this folder (C01).

Overlap check: read SubspaceTheorem, HeightsAndUnits, LinearFormsInLogarithms, AdelicHeightsAndSuccessiveMinima (on main), EffectiveDiophantineMethods, and SlopesOfHermitianVectorBundles (on main, found by object). SubspaceTheorem and HeightsAndUnits hand twisted heights and subspace heights to this roadmap; LinearFormsInLogarithms and EffectiveDiophantineMethods share nothing. The elementary properties, submodularity and Northcott property of `H_A` are shared with AdelicHeightsAndSuccessiveMinima §2.5a and SlopesOfHermitianVectorBundles §§1.5, 1.6: deferred (D01).

Source independence: changed passages only. 6 passages compared with 2 sources (Roy–Thunder, Gaudron), sharing nothing beyond formulas and short definitional clauses; the routes of §§2.5b and 2.5c are written through Plücker vectors, not as the sources' proofs. Largest share of the changed locators: Roy–Thunder, 5 of 8. Contents not compared, because the change adds sections inside an existing layer and no layer.

Research link: §§2.5a–2.5c are the twisted heights of Roy–Thunder 1996 (absolute Siegel lemma) with the submodularity and finiteness of Gaudron 2008, the inputs of slope theory for adelic vector bundles. This rests on the README and the two sources read.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver reports `Baker.schneiderLang` and `Baker.linearIndependent_cons_one_of_linearIndependent_rat` as found nowhere, but this roadmap's `Suggested.lean` declares both; it searched only the pinned libraries.

## Source issues

- none

## For the human reviewers

- none
