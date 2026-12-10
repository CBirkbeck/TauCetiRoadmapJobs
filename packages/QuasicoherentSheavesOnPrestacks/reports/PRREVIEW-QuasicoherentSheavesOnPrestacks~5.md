# Review of QuasicoherentSheavesOnPrestacks (pull request #2450 at ca60629)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, Layer 3 now citing HypercompletenessAndCoherence by the numbers that roadmap carries at its head, and the library locators and the module docstring agree with the pins. No finding remains. There are two small corrections, both left behind by the revision of the two supplier roadmaps in this pull request (the description and two labels of ReductiveGroups §3A.8 describe their earlier state), and no format note; one licence observation is left for the human reviewers.

## C01 — The description says the two roadmaps on main gain sections "changing no existing text", and calls §3A.8 a statement about smooth groups; neither holds at this head

The description says: "The pull request also revises two roadmaps on main, adding the sections that §8.4 of the new roadmap cites and changing no existing text." At this head the change to `TauCetiRoadmap/ReductiveGroups/README.md` against main removes or rewords 28 lines of existing text (the paragraphs of Layer 3A on the pinned orbit theorems, the sentence on `G/P` as a separated scheme, the `*Needs:*` lines of the Borel and parabolic items and the Dependencies of Layers 3A and 7, which now cite §3A.8), and the change to `TauCetiRoadmap/SchemeAndStackFoundations/README.md` rewords 4 (among them, the scope sentence that left descent of quasi-projective schemes with a compatible ample sheaf to StableReduction and ModularCurves is gone, §1.26 stating it). The description also says "§3A.8, homogeneous spaces of smooth affine groups as orbits in projective space"; §3A.8 is now headed "Homogeneous spaces of affine groups as orbits in projective space" and is stated for every affine group scheme of finite type over a field, "smooth or not", and §1.27 is stated over any base scheme with a flat, locally finitely presented group, the case over a field being its corollary.

Text that would be right: "The pull request also revises two roadmaps on main. SchemeAndStackFoundations gains §1.26 and §1.27 (twists over any base scheme, with the case over a field that §8.4 uses), and its scope no longer leaves descent of quasi-projective schemes with an ample module to other roadmaps. ReductiveGroups gains §3A.8, homogeneous spaces of affine groups of finite type over a field, smooth or not, as orbits in projective space; the orbit paragraphs of its Layer 3A and the `*Needs:*` lines of its Borel and parabolic items are reworded to cite it."

## C02 — Scope and ownership and the supplier contract still label ReductiveGroups §3A.8 "homogeneous spaces of smooth affine groups"

In Scope and ownership (line 832) and in the contract "From TauCetiRoadmap.ReductiveGroups" (line 954) the section is called "homogeneous spaces of smooth affine groups as orbits in projective space". At this head §3A.8 is "Homogeneous spaces of affine groups as orbits in projective space", for `G` "smooth or not" with neither `G` nor `H` reduced, so a reader who looks for a section on smooth groups finds another title, and may think the supplier covers less than it does. The statement the contract then gives (for `GL_n` and a closed subgroup `H` of finite type, `GL_n/H` quasi-projective with a `GL_n`-equivariant immersion and a linearized ample `O(1)`) is the case `G = GL_n` of the section and is right as it stands. Dropping the word "smooth" in the two places is enough.

## Previous findings

- R01 — repaired: 3.1–3.4, the Dependencies of Layer 3, Scope and ownership and the contract now cite HypercompletenessAndCoherence §§11.4.1–11.4.3, §1.2.5 and §2.4.4; each carries the statement given for it at that roadmap's head.
- C01 — repaired, with a new slip (C01 above): the description now has a paragraph on §1.26, §1.27 and §3A.8 and a validation line about "the three folders".
- C02 — repaired: the docstring lists `SSet.HasLimitsOfSize`, `SSet.catInfty`, `SSet.spaces`, `SSet.IsStable`, `SSet.SymmetricMonoidal`, ∞-operads and `TauCeti.AlgebraicGeometry.Coherent.DQCoh` as present, and names what is still missing.
- C03 — repaired: `TauCeti.Module.balancedFlat_lazard_tfae`, `CategoryTheory.nerve.kanComplex` and the file of `qcohPseudofunctor` are as at the pin; no line number follows a file name anywhere in the README.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3 Lazard, discrete case (`balancedFlat_lazard_tfae`) | ℚ and `ℤ/2` over ℤ | ℚ = colimit of `ℤ → ℤ` by n!: flat; `Tor₁(ℤ/2, ℤ/2) = ℤ/2 ≠ 0`, and `ℤ → ℤ/2` equalizes 0 and 2 with no coequalizing map of free modules | holds; pin: `Ring A`, M in the universe of A, `balancedFlat_iff_flat` for `CommRing` | none |
| 2.5 nerve of a groupoid is Kan (`nerve.kanComplex`) | trivial groupoid; the poset `[1]` | `Δ⁰`: every horn fills; `[1]`: the horn `Λ²₀` on `0→1`, `id₀` needs an inverse of `0→1`, none | holds; pin has `kanComplex` and `kanComplex_iff` with `IsGroupoid` | none |
| 3.1 flat hypercovers, §11.4.1 | empty cover; `ℤ → ℤ[1/2] × ℤ[1/3]` | n = 0 matching object is `A`, so `A → A₀` flat cover: `(2,3) = 1`, faithfully flat | cited section is the S-hypercovering definition (SAG Def. A.5.7.1) | none |
| 3.2 hypercomplete sheaf criterion, §§11.4.2–11.4.3 | `ℤ → 𝔽_p` (not flat) | cobar totalization `ℤ_p ≠ ℤ`: flatness needed, criterion applies to Φ = flat covers only | cited sections state the valued sheaf and SAG Prop. A.5.7.2 | none |
| 3.1, 3.3 hypercompletion, §1.2.5 with §1.1.1 | a 0-truncated object | truncated ⇒ hypercomplete (§6.1.1), so discrete sheaves are fixed by the localization | §1.2.5 is HTT Prop. 6.5.2.8, the strongly saturated class of small generation | none |
| 3.4 realization of a hypercovering, §2.4.4 | constant simplicial object on V | colimit V, map `V → V` an equivalence, ∞-connective | §2.4.4 is HTT Lemma 6.5.3.11 | none |
| 8.4 `GL_n/H`, §3A.8 | `μ_p ⊂ GL₁`, characteristic p; `B ⊂ GL₂` | `GL₁/μ_p ≅ GL₁` by `t ↦ t^p`, affine; `GL₂/B = ℙ¹`, `O(1)` ample | §3A.8 covers non-reduced H; contract statement is its case `G = GL_n` | C02 (label) |
| 8.4 twist, §1.27 | trivial torsor; `Spec ℚ(i)` under `ℤ/2` | `Y = X_R`, `L_P = L`; twist of `ℤ/2` is `Spec ℚ(i)`, affine | over-a-field corollary of §1.27 gives the contract: flat, finitely presented, ample class | none |
| 8.6 `not_preservesCoproducts_trivial` | `p = 0`; `Γ = 1` | `0 ∤ card Γ ≥ 1`; `p ∤ 1` for prime p: hypothesis excludes both | unchanged; elaborates with `sorry` only | none |

The rows for the untouched statements stand as in the previous review, of `6487559`.

- Incremental re-review of the 113 lines changed since `6487559`: the README changes are the renumbered citations, the locators of the two library contracts and the replacement of InfinityCategoryFoundations §5.1.1 by the pinned instance; `Suggested.lean` changes its docstring only. No layer, section or Lean statement is added, removed or restated.
- Source locators: the diff adds none. The five renumbered sections of HypercompletenessAndCoherence were read at that roadmap's head and carry the SAG and HTT numbers this README gives (SAG Definition A.5.7.1, Proposition A.5.7.2; HTT Proposition 6.5.2.8, Lemma 6.5.3.11); those numbers were checked against the texts in the previous review. Of the seeded sample, 1.3, 3.1, 3.3 and 3.4 fall in changed passages and were read.
- Library declarations opened at the pins: `TauCeti.Module.balancedFlat_lazard_tfae` (TauCeti/RingTheory/Flat/Balanced/Lazard.lean), `TauCeti.Module.balancedFlat_iff_flat` (…/Balanced/Basic.lean), `CategoryTheory.nerve.kanComplex` and `kanComplex_iff` (TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Groupoid.lean), `qcohPseudofunctor` (…/Descent/QuasicoherentSheaf/Basic.lean), `Subcomodule.iUnion_finiteSubcomodules_eq_univ` (hypothesis `Module.Projective R C`, as the contract now says), `SSet.fullEnhancedSubcategory` with its quasicategory instance, the three `CommAlgCat` fppf declarations, and for the docstring `SSet.HasLimitsOfSize`, `SSet.catInfty`, `SSet.spaces`, `SSet.IsStable`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad` with `InfinityOperad.Hom`, `SSet.CartesianFibration`, `SSet.CoCartesianFibration`, `Coherent.DQCoh`. Mathlib at the pin has no Kan-complex instance for a nerve; Tau Ceti's quasicategory files define no presentable quasicategory, no algebra or module objects and no straightening, and no animated rings were found, as the docstring says.
- Cross-roadmap citations resolved: HypercompletenessAndCoherence §§1.1.1, 1.2.5, 2.4.4, 2.5.1, 2.5.2, 4.2.1, 6.1.1, 9.3.2, 9.4.1, 11.4.1–11.4.3 at its head; SchemeAndStackFoundations §§1.26, 1.27 and ReductiveGroups §3A.8 at this head, whose statements changed since the previous review and still give what 8.4 and the contracts take from them. No citation of InfinityCategoryFoundations remains.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside the three folders of the pull request the diff against main is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks/Suggested.lean` gives the `sorry` of `not_preservesCoproducts_trivial` as the only warning; its elaborated type keeps `Field k`, `Group Γ`, `Finite Γ`, `CharP k p`, `p ∣ Nat.card Γ` and `HasDerivedCategory`, as README 8.6 states. The statement is unchanged, so the one-tactic probes of the previous review stand.
- Headlines: 8.6 is stated; the others are named in the docstring as not statable, with reasons that now match the pins.

Overlap check: read EnhancedDerivedSheaves, AnalyticStacks and FunctorOfPoints (main); nothing shared — as in the previous review, FunctorOfPoints owns the ordinary module families on set-valued functors, AnalyticStacks consumes the animated `QCoh`, and `D∞`, `QuasicoherentDerived` and descendable descent stay with EnhancedDerivedSheaves, cited. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 3 passages compared (the Lazard and nerve contracts, the docstring paragraph), which describe pinned library declarations and rest on no source text, none shared with a source; the arrangement was not compared again, no layer being added, removed or reordered; largest share SAG, 68 of about 213 locators, contents independent as found in the previous review.

Research link: Layers 2–6 are the quasi-coherent sheaf theory of Lurie (SAG, 2018) and Gaitsgory–Rozenblyum (2017); Layer 8 states the perfect stacks of Ben-Zvi–Francis–Nadler (2010) and the non-compactness phenomena of Hall–Rydh and Hall–Neeman–Rydh; AnalyticStacks consumes the animated theory. It rests on the README's sources, which were read.

## Not verifiable

- None.

## Source issues

- **Gap** in BZFN at Corollary 3.22, p. 24: the source says, without argument, that the map from the quotient to the classifying stack is quasi-projective; it should cite effective descent of schemes with a relatively ample linearized module, torsors not being Zariski-locally trivial; affects the proof.

## For the human reviewers

- Licence: SAG (68 of about 213 locators) and HA (37) are author-posted PDFs of unpublished books; the title page of SAG (SAG line 5) reads "Under Construction". GR-I, BZFN, HR-perf and HTT are published.
