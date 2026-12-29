# Review of LieHighestWeight (pull request #10128 at e66eda9)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `8e8cc65`. Accepted: removing the GroebnerGeometry comparison from the Needs paragraph changes no mathematical target or proof input, and its editorial fingerprint classification is justified. The affected PBW/Rees interfaces, previous remarks, source convention, overlap evidence and automatic checks were checked. Three small corrections concern untouched text and belong in a separate pull request; there are no blocking findings, format notes or additional questions for human reviewers.

## C01 — Untouched text: Layer 8 and the Suggested.lean docstring omit the pinned compact Albert carrier

The docstring of `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/Suggested.lean`, lines 47–49, says the compact F₄ headline lacks “the Albert carrier over the division octonions”. The pin defines that carrier as `TauCeti.CompactAlbertAlgebra` in `TauCeti/Algebra/AlbertAlgebra/Compact.lean`, line 130; its Jordan instance is in `Compact/Jordan.lean`, line 71, and its determinant in `Compact/Determinant.lean`, line 116. The carrier obstacle stated in the docstring is therefore absent.

In a separate pull request, correct that sentence and record these implementations beside the full statements in the README's “The formally real Albert supplier” paragraph, lines 1632–1644. Retain the mathematical statements and update the compact F₄ acceptance signatures using the available carrier. This carries forward the previous C01; the two-line deletion does not affect it.

## C02 — Untouched text: nine README source citations use private extraction line numbers

Readers holding the sources cannot resolve the extraction numbers in `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 170, 171, 556, 1338, 1498, 1523, 1838, 1848 and 2042. For example, the Poisson convention includes “GuttDeformationQuantization line 902” beside its public slide locator. In a separate pull request, remove these extraction-number parentheticals and retain the source's theorem, equation, section and printed-page or slide locators. This is the previous C02, still present.

## C03 — Untouched text: the PBW supplier inventory overlooks implementations already at the pin

The sentence “The pin has no bracket on the zero fibre, no presentation by generators and relations and no Laurent comparison” in `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 3260–3261, understates the available inputs. `TauCeti.UniversalEnvelopingAlgebra.exists_reesZeroFiberBracket` is proved in `TauCeti/Algebra/Lie/UniversalEnveloping/Rees/PoissonBracket/Basic.lean`, line 175, with exactly the signature of the admitted target in `Suggested.lean`, line 163. The Laurent comparison is `reesLaurentEquiv` in `Rees/Laurent.lean`, line 50. The polynomial evaluation identity is also available as `lift_reesZeroFiberBracket_eq_lie_gradient` in `Rees/PoissonBracket/Evaluation.lean`, line 73; `SymmetricAlgebra.gradient_eq_sum` in `TauCeti/LinearAlgebra/SymmetricAlgebra/Gradient.lean`, line 177, identifies its gradient with the displayed finite-basis formula.

In a separate pull request, update the inventory and add completion references beside the retained Layer 3 statements. Replace the admitted existence target by its supplier citation; a scratch copy closes it with `exact TauCeti.UniversalEnvelopingAlgebra.exists_reesZeroFiberBracket R L`, so it asks for no new proof. The deleted comparison neither introduces nor changes these stale statements.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 divided-commutator bracket, referenced by the changed Needs paragraph | ℝx⊕ℝy, [x,y]=y; ξ(x)=2, ξ(y)=3 | [j(x),j(y)]=t²ι(y)=t·j(y); zero-fibre bracket=y; evaluation=3=ξ([x,y]) | correct sign and parameter | none |
| §3.1 polynomial derivative comparison | p=x², q=y; same algebra and ξ | {x²,y}(ξ)=2·2·3=12; gradients 4x,y give ξ([4x,y])=12 | matches Gutt's convention | none |
| §3.1 basis independence | b=(x,y), b′=(x+y,y), p=x², ξ=(2,3) | b gives 4x; b′ coordinates (5,3) give 4(x+y)−4y=4x | coordinate choices agree | none |
| §3.1 degenerate bracket | L=0; abelian real line; zero coefficient ring | commutator=0; divided bracket=0; differential expression=0 | boundary cases agree | none |
| §3.1 Casimir symbol | sl₂; ξ(e)=1, ξ(f)=3, ξ(h)=2 | symbol=2²+4·1·3=16; {e,symbol}(ξ)=−8+8=0; gradient bracket=−8+8=0 | central-symbol normalization agrees | none |
| Layer 8 compact Albert identity, C01 | diagonal A=(1,2,3), B=(4,5,6) | (A∘B)∘A²=(4,40,162); A∘(B∘A²)=(4,40,162) | agrees with native Jordan instance | separate completion record |
| §3.1 Laurent comparison, C03 | affine algebra, parameter t=2 | j(x)↦2ι(x), j(y)↦2ι(y); commutator=4ι(y)=2·(2ι(y)) | native comparison preserves the relation | separate completion record |

Previous findings: the supplied previous review had no R-numbered findings. C01 and C02 remain as quoted above. Its N01 concerned a Needs paragraph naming `TauCeti.E6Minuscule`, `TauCeti.E7Minuscule` and unqualified exterior powers; that paragraph is absent at this head. The Layer 8 Dependencies now say “native split Lie algebras of the Dynkin types and integral Serre representations of types F₄, E₆, E₇” (README line 1932), so that particular note is superseded. These differences from the earlier review are not changes made by this pull request.

- Sources: 1 contextual locator opened, GuttDeformationQuantization, Lecture 1, slide 14 (2019), supports the positive real linear Poisson convention; no new locator is introduced. The other seeded targets are unchanged and unaffected by this deletion.
- Library evidence: 3 Mathlib interfaces opened, `SymmetricAlgebra.lift` (`LinearAlgebra/SymmetricAlgebra/Basic.lean:99`), `equivMvPolynomial` (`Basis.lean:50`) and `MvPolynomial.pderiv` (`Algebra/MvPolynomial/PDeriv.lean:60`); native PBW basis (`PBW/Basis.lean:96`), Rees carrier/injective parameter/generator relation (`Rees/Basic.lean:53,71,101`) and zero-fibre kernel/equivalence (`Rees/ZeroFiber.lean:107,132`) supply the remaining reviewed inputs.
- Signatures: all 25 actual declarations printed with `#check @name`; the 3 Layer 3 types agree with their README hypotheses, including module freeness and the finite basis. No signature changed; no missing binder was found in the affected interface.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent direct elaboration and the signature probe passed, with 15 `sorry` warnings only. The additional pinned Poisson-evaluation module built successfully; the one-lemma existence probe passed with 14 remaining `sorry` warnings.
- Dependency output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 8e8cc65b523f (CYCLE, UNRESOLVED and HELD block)`.
- Record and PR text: 8 layer ids retained, 0 headings or Lean declarations changed, 0 unauthorized outside changes; the family metadata has `core = true`. The sole transition, `LieHighestWeight.3.1`, is correctly read as editorial in `goals/fingerprint-changes/LieHighestWeight-06acfea8.toml`; comparison with both the merge base and the receiving branch shows no lost mathematical input. The PR title and both description paragraphs match the deletion.
- Filed text: none found.

The changed Needs paragraph has no remaining cross-roadmap prerequisite. Its removed GroebnerGeometry Layer 4 pointer described a distinction, not an input: GroebnerGeometry §4.1 constructs weight filtrations on commutative polynomial algebras, whereas the retained carrier is the native PBW filtration in `U_R(L)[t]`. The common coefficient-subalgebra machinery is already in Tau Ceti.

Overlap check: read LieHighestWeightPartII, ClassicalGroups and SpinRepresentations on main, the relevant open-head scopes, and GroebnerGeometry Layer 4. Triple weight filtrations belong to Part II; rational classical-group characters to ClassicalGroups; spin comparisons to SpinRepresentations; commutative weight degenerations to GroebnerGeometry; the native PBW Rees carrier to Tau Ceti and its roadmap record to LieHighestWeight. No ownership changes. The §3.1 text at #4629, #6810 and #6892 retains the comparison this PR removes and introduces no competing replacement; their other §3.1 difference is an older center-module path. The reported #4629 conflicts concern four other roadmap folders, outside this change; no ordering correction is needed for this folder. No cited id is dropped or newly dependent on an open revision.

Source independence: changed passages only; 0 added passages or reused material. One contextual paragraph compared with one source, GuttDeformationQuantization, which supplies both locators in §3.1; no copied expression introduced. No layer was added, removed or reordered, so arrangement was not re-audited.

Research link: The README connects §3.1 to the smooth Lie–Poisson structure used by LieGroupoidsPoisson G4.6A. Gutt (2019), Lecture 1, slide 14, relates this positive linear Poisson convention to PBW symmetrization and star products. This connection rests on the README and the source text opened here.

Scope: mainstream mathematics — highest-weight theory of Lie algebras (math.RT). The change adds no target of its own; §9.4 arrives from `main`. Stembridge, Electron. J. Combin. 9 (2002) verified from the journal's host; Baez, Garibaldi, Landsberg–Manivel and Etingof read as arXiv texts; Humphreys, Bourbaki and Goodman–Wallach (Springer) not opened. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry remain settled as uncertified; their unchanged locators were not reopened. No changed source claim depends on them.

## Source issues

- none

## For the human reviewers

- none
