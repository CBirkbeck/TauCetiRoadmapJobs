# Review of FunctorOfPoints (pull request #2465 at 684de56)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three mathematical findings of the previous review (the route of §4.2, the open-subfunctor comparison of §1.2, the module axioms of §3.1) are repaired, and the adversarial pass over every statement, Check and `Suggested.lean` signature found nothing false. There are six small corrections (the Grassmannian statement carries a finiteness hypothesis the pinned library shows to be unnecessary; one Check that tests nothing; four out-of-date or unclear sentences, among them the pull request description) and four format notes, none blocking. Three questions are left for the human reviewers (scope, the provenance of the draft, one source not compared).

## C01 — Local representability of the Grassmannian functor holds for every module, and the pinned library already gives its representing scheme

An implementer following §5.2 (lines 569–579) would rebuild, chart by chart, a representability that Tau Ceti has, and would prove it under a hypothesis that is not needed. At the pin, `Module.Grassmannian.schemeHomEquiv` (`TauCeti/AlgebraicGeometry/Grassmannian/Points.lean:405`) is a bijection between `G(k, A ⊗[R] M; A)` and the morphisms `Spec A ⟶ scheme R M k` over `Spec R`, natural in `A` by `toSchemeHom_map` (`:297`), with section variables `{M : Type u} [AddCommGroup M] [Module R M]` only (`:64`): no `Module.Finite`. So the functor is isomorphic to the points functor of `Module.Grassmannian.scheme R M k` for every `M`, and `Module.Grassmannian.isLocallyRepresentable` follows from §2.2's `isLocallyRepresentable_iff`; for `M = R^(ℕ)`, `k = 1` this is the infinite projective space, a scheme that is not quasi-compact. Finiteness is needed only for properness (`isProper_toSpec`, `Grassmannian/Proper.lean:230`).

The smallest change: drop `[Module.Finite R M]` from the Lean statement and "for `M` a finitely generated `R`-module" from line 570, and say in §5.2 that local representability and the Zariski-sheaf property follow from `schemeHomEquiv` and §2.2; the chart statements (each chart locus is an open subfunctor of the form `D(det)`, the chart loci are Zariski-jointly surjective) then stand as the comparison of the charts, which is what the section adds.

## C02 — The second Check of §6.4 cannot fail

The Check at lines 750–752 says that `ℤ` and `2ℤ` have isomorphic restrictions to `ℤ[1/2] × ℤ_(2)` with compatible descent data and that "the isomorphism `ℤ ≅ 2ℤ` descends". Multiplication by 2 is already an isomorphism `ℤ ≅ 2ℤ` of `ℤ`-modules, so the statement holds before any descent is used and would hold for a wrong descent theorem too. One that could fail, on the same cover: the inclusion `2ℤ ⊆ ℤ` becomes an isomorphism over `ℤ[1/2]` and not over `ℤ_(2)` (its cokernel `ℤ/2 ⊗ ℤ_(2) = ℤ/2` is nonzero), so it is not an isomorphism, as full faithfulness of the pullback requires; whereas `ℤ → ℚ` alone would make it one.

## C03 — §6.4 lists the stack property under "Consequences" and then uses it as the input

Lines 732–742: the stack property of the module pseudofunctor is introduced by "Consequences, each stated", and the next bullet says it is deduced from SchemeAndStackFoundations §1.1 and that "fpqc-local bijectivity then gives the pullback equivalence above". A reader cannot tell which statement is proved from which, and the `*Needs:*` line names both Mathlib's comonadicity and the supplier's `qcoh_fpqc_descent`. The text is consistent if the stack property is the input: replace "Consequences, each stated:" by "The proof goes through the stack property:", and keep comonadicity in `*Needs:*` only if a route uses it.

## C04 — The guide to the build gives §6.6 a dependency its own section does not have

"How to read the build", line 34, says Layer 6 depends "on §3.1b for §6.6". The `*Needs:*` line of §6.6 (line 784) lists §§1.2, 6.1, 6.4 and Tau Ceti's relative spectra, and nothing in §6.6 uses the tangent-bundle functor (both sections use Tau Ceti's `RelativeSpec/`, which is not a dependency between them). Delete "on §3.1b for §6.6," or add §3.1b to the `*Needs:*` of §6.6 with the statement that uses it.

## C05 — FlagVarieties and SchubertGeometry do not use Layer 5

The opening overview (lines 19–20) says the roadmap feeds "FlagVarieties and SchubertGeometry, which use the Grassmannian and projective-space functors of Layer 5", and "Downstream consumers" repeats it. Both roadmaps are on main and neither mentions this roadmap; FlagVarieties consumes Tau Ceti's `Module.Grassmannian.scheme` and `schemeHomEquiv` directly (its README, lines 682–685 and 5019–5020). The sentence that is true: "FlagVarieties and SchubertGeometry work with the same Grassmannian scheme of Tau Ceti; Layer 5 gives its functor-of-points form."

## C06 — The pull request description describes an earlier head

Three sentences no longer hold. "Finding F06 remains for mathematical discussion. Findings F13–F18 are intentionally unchanged": the head rewrites §4.2 with the affine-space criterion as a target, and brings the README and `Suggested.lean` into the standard form. "the comparison with the existing lifted `pointsSheaf` is proved by reflexivity": `Suggested.lean` no longer contains that theorem (the README keeps the statement in §0.2). "This update does not claim that the automated gate passes": the targeted build passes at this head. The text that would be right says that the review findings up to the second review are addressed, that `Suggested.lean` now states nine theorems (full faithfulness of the points functor, the two immersion criteria, the two front-door statements, the affine-space and discrete-valuation-ring criteria, the Grassmannian) and seven definitions, and that SchemeAndStackFoundations §§1.1, 2.9, 4.1, AlgebraicModuliForArithmeticGeometry §1.1 and AlgebraicVectorBundles are the suppliers.

## N01 — Proposed names in code font that are declared nowhere

Many names of this roadmap's own are in backticks without a declaration in `Suggested.lean` (for example `Module.Grassmannian.isSheaf_functor` in §5.2, `closedSubfunctor_iso` in §1.1, `zariskiSheafEquiv_yoneda` in §0.3), so a reader cannot tell a proposal from a declaration. Say once, in Conventions under Naming, that backticked names not in `Suggested.lean` are proposed names, or write them in prose.

## N02 — The Stacks tags of References and of the text differ

References lists 01BG, 0GN7, 01KE and 089R, which no section cites, and omits 0B2E, 05JX, 05JY, 0207, 0208, 00PH, 089T, 01NE and 01NG, which §§3.1, 4.2, 5.2 and 5.3 cite.

## N03 — Sections that state theorems without a locator

§§0.2, 0.3, 1.1, 1.3, 2.3, 3.1b, 6.2, 6.5 and 6.6 carry no source locator at their claims; Demazure–Gabriel I §1 and §2, already in References, cover most of them.

## N04 — Stale entries in two `*Needs:*` lines and two legacy labels

The `*Needs:*` of §4.2 lists `universallyClosed_eq_universallySpecializing`, which the route as now written does not use, and that of §3.2 names SchemeAndStackFoundations §4.1 twice. "ModularCurves §§0F–0G" and "AlgebraicVectorBundles Layers L0A–L1B" resolve only through those roadmaps' tables of former labels (ModularCurves Layers 0.6–0.7; AlgebraicVectorBundles Layers 1–4); the current ids would be easier to follow.

## Verified sound

Previous review (head 2183518), finding by finding:

| Previous | Passage at 684de56 | Status |
|---|---|---|
| R01 | lines 522–524, 533–546: "First prove `universallyClosed_iff_isClosedMap_affineSpace`"; route through 05JX, Chevalley, 00PH; both in `*Needs:*` | repaired |
| R02 | lines 249–258: "on the affine site open subfunctors are not relatively representable. Prove the comparison with Mathlib's relative open immersions on `Scheme` instead" | repaired |
| R03 | lines 421–424, 447–450: `IsInfinitesimallyLinear` on `A ⊕ (M × N)` for finite free `M`, `N`; Check with `M = A²`, `N = A` | repaired |
| R04 | lines 736–738: "proves comonadicity … and does not state the stack property" | repaired |
| R05 | the seven names are gone; other proposed names remain in code font | partly (N01) |
| R06 | `Suggested.lean`: no `rfl` theorem, no `fpqcTopology`, one Tau Ceti import | repaired |
| R07 | `Suggested.lean` lines 6–26, layer comments, a docstring on each declaration, names agree with the README | repaired |
| R08 | "## Exact supplier contracts" with per-supplier lists; no pull-request link; §5.5 gone; `*Needs:*` on every section | repaired |
| R09 | line 190: `𝔸¹_R` and `𝔾_m` Check; line 167: "if `R ≠ 0` has no nontrivial idempotents" | repaired |
| R10 | locators added at §§2.2, 3.2, 5.2, 5.3, 6.4; nine sections still without | partly (N03) |
| R11 | lines 580–581: "with a unit `k × k` minor (equivalently, defining a surjection `Aⁿ → Aᵏ`)" | repaired |
| R12 | lines 682–685 (explicit families, limit over affine opens); lines 777–779 (locally bijective `α`) | repaired |

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 topologies, sheaf criteria | `A × B` with `(1,0)`, `(0,1)`; `A = 0`; `{ℤ→ℤ[1/p], ℤ→ℤ_(p)}`; `{ℤ→ℚ, ℤ→ℤ_p}` | equalizer gives `F(A×B) = F(A)×F(B)`, `F(0) = pt`; no `ℤ[1/f]` receives `ℤ_(p)`; image `{0,(p)}` | holds; 03O1 is Lemma 59.15.6, scheme form | none |
| 0.2 points functor; `pointsFunctor_full`, `_faithful` | empty scheme; `Spec R ⊔ Spec R` at `R×R`, at `0`; `infer_instance` | `∅` for `A ≠ 0`, one point at `0`; 4 idempotents; 1; instance not found | holds; not one-tactic | none |
| 0.3 sheaf equivalence | `𝔸¹`, `𝔾_m`; `X = ⊔ Spec R`; `T = T₁ ⊔ T₂` | `A`, `Aˣ`; limit over affine opens is `∏`; index poset in `Type u` | holds | none |
| 1.1 `V(I)`, `D(I)` | `B = 0`; `(xy) ⊂ k[x,y]`; `(2,x) ⊂ ℤ[x]`; `B = A/I` | `V(⊤)(0)` one point; `V(I∩J) ⊆ V(IJ)`; `D(I)` non-affine; `V(I)=V(J)` forces `I=J` | holds | none |
| 1.2 open, closed subfunctors | open in open; nilradical in `𝔸¹` at `k(t)`, `t ↦ 0` | `H_x` open in sheaf `D(I)`, so `D(K)`; `I·k(t) ≠ ⊤` forces `I·k[t]=0`, contradiction at `t ↦ 0` | holds | none |
| 1.3 dictionary; `IsOpenImmersion.iff_pointsFunctor`, `IsClosedImmersion.iff_pointsFunctor` | `∅ → X`; `ℙ¹` at `k[x]`, `(x, 1−x)`; `V(t²)`; `simp` | `I = ⊥` open, `I = ⊤` closed; no chart on `A`, charts on `A_x`, `A_{1−x}`; `simp` no progress | holds | none |
| 2.1 `IsLocallyRepresentable`, `JointlySurjectiveZariski` | `ι` empty; `φ.op` typing | empty sieve covers iff `A = 0`: empty scheme; `F.map φ.op : F(op op A) → F(op B)` | holds; 01JJ (a)–(c) match | none |
| 2.2 front door; `isLocallyRepresentable_iff`, `pointsFunctor_isLocallyRepresentable` | idempotents functor; `simp`; `constructor <;> simp` | `Spec (R × R)`; no progress; no progress | holds; 01JJ is Lemma 26.15.4 | none |
| 2.3 closure, Checks | `Aˣ/μ₂` at `2 ∈ ℚ`, `ℚ(√2)`; rank-one modules | `√2⊗1`, `1⊗√2` differ by a square root of 1; locally trivial, sheafification terminal | holds | none |
| 2.5 presheaves on `Scheme` | `yoneda X` | restriction is `A ↦ Hom(Spec A, X)` | holds | none |
| 3.1 tangent spaces | `μ_p/𝔽_p`; cusp; `A[ε₃]`; `R = ℤ`, `k = 𝔽_p` | `k`; `k²`; `ε₁ε₃ ≠ 0`; lifts over `ℤ` unique, so base must be `k` | holds with `R = k`; 0B2E needs `κ(x) = κ(s)` | none |
| 3.2 infinitesimal lifting | origin in `𝔸¹_k`; `k[t]/(t²)`; `μ₂`, `𝔽₂[u]/(u⁴)`, `I=(u²)` | `t ↦ ε` no lift; `0`, `ε` collide; `(1+u+cu²+du³)² = 1+u² ≠ 1` | holds; 02H0, 02HG are 37.11.1, 37.8.1; no scheme-level `FormallySmooth` at pins | none |
| 4.2; `universallyClosed_iff_isClosedMap_affineSpace`, `universallyClosed_iff_dvr` | 05JX, 05JY, 0207, 0208, 00PH hypotheses; diagonal; `simp` with Mathlib's criteria | quasi-compact; finite type; locally finite type; finite type; `R` not a field; diagonal quasi-compact as `X` locally Noetherian; goals open | holds; route complete | none |
| 5.1 affine space | `n = 0` | one point for every `A` | holds | none |
| 5.2 Grassmannians; `Module.Grassmannian.isLocallyRepresentable` | `ℤ_(p)`, `k=n=1`; `M = R^(ℕ)`, `k = 1`; Stacks `G(n−k,n)` | `(p)` no unit minor; scheme by `schemeHomEquiv` without `Module.Finite`; quotients of rank `k` | holds; hypothesis unneeded | C01 |
| 5.3 projective space | `n = 0`; `A = 0`; `ℤ[√−5]`, `(2, 1+√−5)` | `Spec R`; one point; non-free rank-one quotient of `A²` | holds; 01NE, 01NG are 27.13.1, 27.13.3 | none |
| 5.4 Weil restriction | `ℂ/ℝ`, `𝔾_m`; `A[ε]/A`, `D(t)`; `V(I)` image | `ℂˣ`; `t₀+t₁ε` unit iff `t₀` unit; finite map closed, complement open | holds | none |
| 6.2 affine case | `B = R` | `Module(∗) ≌ ModuleCat R` | holds | none |
| 6.4 fpqc invariance | `ℝ→ℂ`; `ℤ→ℤ[1/2]×ℤ_(2)`; `ℤ→ℚ` | involution; `B⊗B = ℤ[1/2]×ℚ×ℚ×ℤ_(2)`, `ℤ ≅ 2ℤ` already over `ℤ`; `ℤ/2⊗ℚ = 0` | holds; one Check vacuous; 023T is Proposition 35.5.2 | C02, C03 |
| 6.6 affine morphisms | `F = ∗`; `Spec Sym(L)` over `ℙ¹` | affine `R`-schemes; points `A² ↠ L_x → A`, total space of `𝒪(−1)`, blow-up of `𝔸²` at 0 | holds | C04 |

- Source locators checked against the text: 16 (Stacks 03O1, 01JJ, 02H0, 02HG, 05JX, 05JY, 0207, 0208, 00PH, 089R/089T, 01NE, 01NG, 023T, 0B2E; Strickland Definition 2.42, Proposition 3.3).
- Library declarations opened at the pin: 46 (among them `spec_of_surjective` `Morphisms/ClosedImmersion.lean:97`, `specULiftZIsTerminal` `Limits.lean:50`, `Scheme.Hom.isLocallyConstructible_image` `Morphisms/FinitePresentation.lean:118`, `FormallyUnramified.of_hom_ext` `Morphisms/FormallyUnramified.lean:237`, `comonadicExtendScalars` `ModuleCat/Descent.lean:62`, Tau Ceti `IsFirstOrderThickening.SpecMap_iff` `Morphisms/Thickening.lean:203`, `schemeHomEquiv` `Grassmannian/Points.lean:405`, `WeilRestriction.homEquiv` `RingTheory/WeilRestriction/Basic.lean:248`, `exists_isAffine_baseChange_hom_isIso` `Descent/Affine.lean:532`).
- Cross-roadmap citations resolved: 17 (SchemeAndStackFoundations §§1.1, 1.3, 1.22, 2.9, 4.1, 4.6, 4.14 and four names; AlgebraicModuliForArithmeticGeometry §§1.1, 1.3, 3.4 and two names; ModularCurves 0F–0G and AlgebraicVectorBundles L0A–L1B through their label tables; ReductiveGroups Layers 1, 2; SemiringSchemes §§4.1, 5.3 at its open head; QuasicoherentSheavesOnPrestacks scope).
- Automatic checks: the targeted build passes; no `set_option`, no sorry'd data, no file outside the folder; one form check failed (three backticked names, below).
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (9 theorems); `#check @name` of the declarations compared with the README, no binder lost; `Module.Finite` is carried and unneeded (C01).
- One-tactic probe on a scratch copy: `infer_instance` fails on full and faithful; `simp` makes no progress on the two front-door statements and the open-immersion criterion; `simp` with Mathlib's criteria leaves both §4.2 statements open. Nothing is padding.
- Pull request text read against the head: three sentences out of date (C06); the pull request changes no file outside the folder.

Overlap check: read SemiringSchemes (open), SchemeAndStackFoundations, SchemeAndStackFoundationsPartII (open), QuasicoherentSheavesOnPrestacks (open), AlgebraicModuliForArithmeticGeometry, AlgebraicVectorBundles, ModularCurves, FlagVarieties; the generic open-immersion layer is SemiringSchemes §4.1's, which consumes §§0.1, 1.2, 2.4 here in one direction; scheme-level fpqc descent and formal smoothness are SchemeAndStackFoundations §§1.1, 4.1's; the Grassmannian scheme and its universal property are Tau Ceti's (C01); derived quasi-coherent complexes are QuasicoherentSheavesOnPrestacks'; nothing else shared.

Source independence: 21 passages compared with 2 sources (Stacks project, Strickland), none shared; largest share Stacks project, 18 of 28 in-text locators; contents compared with the Stacks project: independent (the tags lie in Chapters 10, 26, 27, 32, 33, 35, 37, 59, in no common order with the layers). Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II, Bosch–Lütkebohmert–Raynaud and Milne could not be read.

Research link: Layers 0–2 are the commutative-ring case of the relative schemes of Toën–Vaquié (2009), which the SemiringSchemes roadmap consumes; Layer 6 is the module theory over functors of Strickland (1999), §§2.6 and 3. Rests on the README's Scope and References and on Strickland's text.

## Not verifiable

- Demazure–Gabriel I.1.3.6, I.2.4.1, I.1.3.11 (§§1.2, 2.1): no legal copy found.
- Jantzen I.1.7, I.1.12 (§1.2) and the References entry for its Chapter 2: no legal copy found.
- Eisenbud–Harris Theorem VI-14 (§2.1): no legal copy found.
- EGA II, Théorème 7.3.8 (§4.2): the sources service resolved it only to a paywalled page; the sentence it supports is also Stacks 0208, which was read.
- Bosch–Lütkebohmert–Raynaud 7.6/4 (§5.4): paywalled; cited by locator.
- Milne, Chapter 1 and Appendix A (References only): not read.

Automatic checks set aside as false positives: of the three backticked names reported as claimed declarations of this roadmap, two are library declarations the README cites as suppliers, Mathlib's closed-immersion lemma for a surjective ring map and Tau Ceti's properness instance of the Grassmannian; the third is a proposed name and is covered by N01.

## Source issues

- none

## For the human reviewers

- Scope: the headline theorems are textbook results (Demazure–Gabriel 1970, EGA II 1961, Stacks project); the only research articles in `TauCetiRoadmap/FunctorOfPoints/README.md` References are Toën–Vaquié 2009 (out-of-scope extension) and Strickland 1999.
- Licence: the pull request description says the folder was adapted from a "supplied draft" whose "original repository and source PR are preserved"; neither that repository nor its licence is named in the folder or the description.
- Not tested: among the books, Layers 1, 2 and 6 cite Demazure–Gabriel Chapitre I most; its table of contents could not be read, so their arrangement was not compared with it.
- Process: the description asks "Do not merge without his explicit approval" (James Borger's) and names AI assistance for the adaptation of the draft.
