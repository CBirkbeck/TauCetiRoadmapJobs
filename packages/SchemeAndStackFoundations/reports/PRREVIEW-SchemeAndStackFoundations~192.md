# Review of SchemeAndStackFoundations (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 133 changed lines since `9b8bfb4`. What was checked: the four added sections (§§2.26–2.28 and 3.9) and the added Lean declaration, with their statements, routes and Checks recomputed, the four Stacks locators read at their tags, the cited Mathlib and Tau Ceti declarations opened at the pins, duplication against the libraries, main and the open pull requests, the consumer's uses, the elaboration, and the dependency and section checks. Accepted: no finding. The head is the one the previous review read, so its six small corrections and one format note stand unrepaired and are repeated; a seventh small correction concerns the pull request's description. None blocks. One fact is left for the human reviewers: where §2.28 comes from.

## C01 — The surjectivity clause of §2.26 names the spectral sequence's map, while its second Check reads injectivity off Tau Ceti's five-term map, and Tau Ceti does not identify the two

The statement says that "the edge map `H¹(C, A) → H⁰(D, R¹f_*A)` of the spectral sequence of §2.2 is onto". The second Check then deduces that "this map" is injective from the recalled sequence, whose middle map is Tau Ceti's `CategoryTheory.Sheaf.H.lerayFiveTermMap`, built from an injective presentation; the module docstring of `TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/FiveTerm/Basic.lean` says its agreement with the spectral sequence's map is not proved. The two maps agree, so nothing stated is false, but an implementer has to choose one, and the consumer uses both (its 3.2(c) this clause, its 3.2(d) the recalled sequence).

Surjectivity of `lerayFiveTermMap` follows from the recalled sequence alone: the degree-two edge map is split injective, so the transgression is zero (`exact_lerayTransgression_lerayEdge_two`) and the five-term map is onto (`exact_lerayFiveTermMap_lerayTransgression`). Either state the clause for `lerayFiveTermMap` with that route, keeping the spectral sequence for the embedding of `H¹(D, R¹f_*A)`, or name the comparison of the two maps as an input of the route.

## C02 — Two steps of §2.28's route use Leray acyclicity, which its *Needs:* line does not name

The steps "each the direct image of a sheaf on such a subset (§2.11)" (replacing `Hⁱ(X, i_*G)` by `Hⁱ(Z, G)`) and "So `Hⁱ(X, g_*g⁻¹V) = 0` for `i > 0`" pass from vanishing higher direct images to an equality of cohomology. §2.1 and §2.11 give the vanishing; the passage is the degenerate Leray comparison, which the pinned Tau Ceti has as `CategoryTheory.Sheaf.H.lerayEdge_sheafAdjunctionContinuous_bijective` (`Leray/Edge/Basic.lean`). Add it, or §2.2, to the *Needs:* line; the schedule does not change, §2.2 being a prerequisite of §2.15 already.

## C03 — The sentence comparing §3.9 with §3.4 claims more than §3.9 gives

"This extends the surjectivity of `picard_excision_sequence` (§3.4)" (§3.9, line 7338): §3.4 takes `X` integral and locally Noetherian, so the complement need not be noetherian, while §3.9 requires `Y` noetherian. The first Check of §3.9 already says "noetherian"; the sentence would read "For `X` noetherian, this extends …".

## C04 — §3.9's route takes from a planned target of §3.4 an input the pinned Tau Ceti already proves

The route cites §3.4's `classGroup_picard_locallyFactorial` for the generation of `Pic Y` by classes of prime divisors. Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective` (`CartierDivisor/Factorial.lean`) proves this for integral noetherian schemes with factorial stalks, which is what each of the finitely many components of `Y` needs. Citing it on the *Needs:* line lets §3.9 be built before §3.4. Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass.pullback_surjective_of_isOpenImmersion` (`CartierDivisor/Excision.lean`), the open-immersion case of §3.9, could be named beside §3.4 in the comparison sentence.

## C05 — The four new ids are also added, with other content, by six other open pull requests

| id | other pull requests and their headings |
|---|---|
| §2.26 | #7673 (ℓ-adic Kummer sequence), #7685 (direct images along integral morphisms), #7710 (two-lattice sequence), #8015 (universe invariance), #8224 (layers of modules along a multiple divisor), #8268 (general position and unit loci) |
| §2.27 | #7685 (Godement cochains), #8268 (generation along thickenings) |
| §2.28 | #7685 (divisor sequences along nilpotent ideals) |
| §3.9 | #8224 (Riemann–Roch along a divisor), #8268 (negative twists and kernel bundles) |

The second to merge renumbers its addition and its citations. The description's merge-order paragraph puts those pull requests first, so that is this one, and the renumbering includes the citations of these ids in DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

## C06 — §3.9 proves inline a statement that another open pull request adds to this roadmap as a section

The route of §3.9 shows that a flat monomorphism induces isomorphisms of local rings, through Mathlib's `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`. Pull request #7690 adds that statement, with the same Mathlib input, as SchemeAndStackFoundations §0.32 "Flat monomorphisms induce isomorphisms of local rings". Whichever merges second would cite the other's section.

## C07 — The description does not say that this folder's `Suggested.lean` changes, and its Validation paragraph says nothing outside the new roadmap's folder changes

The "Supplier additions" paragraph describes the change here as "new sections at the end of a layer, cited from this roadmap" and ends "Nothing else in those folders changes", but the head also adds to `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` the theorem for §3.9 and three import lines. The Validation paragraph ends by saying that the diff has no path outside the roadmap folder, while it changes five files in four supplier folders. Text that would be right: "…`SchemeAndStackFoundations` (§§2.26–2.28 and 3.9, new sections at the end of Layers 2 and 3, with the Lean statement of §3.9 and the three imports it needs)…", and, in the Validation paragraph, "outside the roadmap's folder the diff changes only the supplier additions named above (five files)".

## N01 — The new declaration is not named in §3.9

`Picard.lineBundleClass_pullback_surjective_of_flat_mono` appears nowhere in the README, so §3.9 cannot be matched with its formal statement by name; a parenthetical after "Prove:" would do.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §2.26, split clauses | `f = 𝟙`; `ℙ¹_k → Spec k` with a point; pointless real conic | `R¹ = 0`, clauses trivial; degree map `ℤ → ℤ` bijective; no section: image `2ℤ` in `ℤ`, not onto | holds; Check 3 separates | none |
| §2.26, spectral argument | terms of total degree ≤ 2 | retraction `ρ∘s^*` makes `E_2^{p,0} = E_∞^{p,0}`; `d_2` from `(0,1)` and `(1,1)` zero; `F¹H²/F²H² = E_2^{1,1}`, `F²` a retract, so `E_2^{1,1} ↪ H²` | holds | C01 |
| §2.27 | `R = κ`; `ℤ_p` with `𝔾_m`, `q = 0, 1`; `ℤ_p` with `ℤ`, `q = 2` | identity; `ℤ_p^×` both sides (residue sheaf gives `𝔽_p^×`); `0 = 0`; `ℚ/ℤ` both sides, outside the torsion case | holds | none |
| §2.27, route | `R` strictly henselian; `F` injective | `G = 1`: sections = stalk (Stacks 59.55.1); Čech complex of `Spec R_L → Spec R` is the cochain complex of `Gal(L/κ)` on `F(R_L)`, acyclic for injective `F` | holds | none |
| §2.28, bound | `Spec 𝔽_q`, `ℤ`, `d = 0`; nodal curve, `d = 1`; skyscraper `ℤ` on a curve, `d = 0` | `H⁰ = ℤ` not torsion, `H² = ℚ/ℤ`; `H¹(ℚ) = ℚ` at `i = d`, `H²(ℚ) = 0`; `Hⁱ = 0` for `i > 0` | holds | none |
| §2.28, induction | `d < 0`; generic-point step; affine étale `U` over a noetherian space | `V = 0`; kernel and cokernel of `V → g_*g⁻¹V` vanish at points of closure dimension `d`; sequences give `Hⁱ(V) = 0`, `i > d`; `U → X` quasi-compact since `X` quasi-separated | holds | C02 |
| §2.28, qcqs clause | torsion stalks, `i ≥ 0` | `A = colim A[m]`; `m` kills `Hⁱ(A[m])`; colimit commutes on qcqs `X` | holds | none |
| §3.9 | `∅ → X`; `Spec Frac O → Spec O`; quadric cone minus vertex | trivial; `0 → 0`; `Pic X = 0`, `Pic U = ℤ/2` with cone not factorial | holds; Check 3 separates | C03, C04 |
| §3.9, route | two points over one image; codimension-one points of `j⁻¹Z` | common field forces equality; `O_(Y,y′) ≅ O_(X,j(y′))` of dimension 1 forces `j(y′) = x`, `y′ = y`; uniformiser gives multiplicity 1 | holds | C06 |
| §3.9, Lean declaration | elaborated type; `simp`, `infer_instance`, witness `1` | binders: locally noetherian `X`, domain and UFD stalks, noetherian `Y`, `Flat j`, `Mono j`; all three probes fail | matches README; not padding | N01 |
| Seeded sample: §2.28 locator | Stacks Lemma 59.57.6 (0DV3) | profinite group: positive-degree cohomology torsion, zero on ℚ-vector spaces; the route uses the second | locator correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | none | — | — | no added section cites another roadmap; own ids §§0.14, 2.1, 2.2, 2.5, 2.11, 2.15, 3.4 exist with the named targets |

- Earlier review: no finding to recheck; its C01–C06 and N01 are in untouched state at this unchanged head and are repeated above.
- Source locators read at their tags: 4, all correct (Stacks 59.55.1 (03QO), 59.57.6 (0DV3), 59.82.6 (09ZH), 59.82.7 (09ZI)); each is given by the consumer README or this README at the merge base.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` (`Morphisms/FlatMono.lean`, needs quasi-compact and surjective, as the route supplies); Tau Ceti: the four five-term theorems, `lerayEdge_sheafAdjunctionContinuous_bijective`, `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`, `LineBundleClass.pullback`, `weilToLineBundleClassHom_surjective`, `pullback_surjective_of_isOpenImmersion`.
- Consumer uses read in DivisorClassesOnSurfacesOverFiniteFieldsPartIII: §2.26 in 3.2(c)–(d), §2.27 in 2.1(b) and 2.3(b), §3.9 in 3.4(b) (regular `X′`, noetherian `Y′`), §2.28 in prose of 4.x and 5.x; each within the section's hypotheses.
- Record: 133 insertions, 0 deletions; no layer or id removed or retitled; no record line, gap wording or HTML comment in the added text; `metadata.toml` unchanged with `core = true`.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 157 roadmaps, 845 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: 67 warnings, all `declaration uses sorry`, no error.
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII; nothing shared with the added sections. Shared ids and the shared flat-monomorphism statement are under C05 and C06.

Filed text: none found.

Source independence: changed passages only. 6 passages compared with 1 source (the Stacks étale cohomology chapter at Lemmas 59.55.1, 59.57.6, 59.82.6 and Theorem 59.82.7, against §2.27's statement, route and Checks and §2.28's route), none shared beyond formulas; largest share stacks-project, 4 of 4 locators in the changed passages; arrangement not compared, no layer being added, removed or reordered.

Research link: §§2.26 and 3.9 are steps of the Artin–Tate Leray argument for the Brauer group of a fibred surface with a section (Tate, Séminaire Bourbaki 306, 1966, §3), which DivisorClassesOnSurfacesOverFiniteFieldsPartIII uses toward finiteness of Ш over global function fields; rests on that README and on this README's Layers 2–3.

Scope: mainstream mathematics — foundational algebraic geometry; the roadmap rests on EGA IV (Publ. Math. IHÉS, 1964–67), Hartshorne (Springer GTM 52, 1977) and the Stacks Project; the additions derive from Stacks Lemmas 59.57.6, 59.82.6 and Theorem 59.82.7 (Gabber), read at their tags; other venues as the README's References give them.

## Not verifiable

- Tate, Séminaire Bourbaki 306: cited by the consumer for its use of §2.26, not by the changed text here; not opened.
- Seeded-sample targets outside the changed text were not checked, this being a review of a change.

## Source issues

- none

## For the human reviewers

- §2.28's theorem is stated in no source the READMEs cite; Stacks 59.57.6 covers one step and the route derives the rest. The consumer README (line 685) attributes its form to the formal library it follows. No consumer *Needs:* line cites §2.28.
