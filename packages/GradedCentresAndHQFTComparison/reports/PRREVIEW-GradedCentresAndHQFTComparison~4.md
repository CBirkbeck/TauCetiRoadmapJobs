# Review of GradedCentresAndHQFTComparison (pull request #6725 at ae98422)
**Verdict:** needs changes

**Summary.** Changes are needed to give the general rigid relative-centre construction a single owner: §0.2 and open pull request #6845 both claim it. The two earlier blocking findings are repaired, and the recomputed crossing, dimension, surgery and comparison formulas agree with the readable sources. There are no small corrections or format notes. Three source texts and some graphical details remain unverified for the human reviewers.

## R01 (P2) — The inherited rigid structure on a relative centre has two owners

The shared relative-centre API would acquire two construction targets. In §0.2 of `TauCetiRoadmap/GradedCentresAndHQFTComparison/README.md`, lines 110–111, the target is “Construct duals when C is rigid and D is closed under both duals.” Open pull request #6845 also constructs the rigid tensor structure on Z(S;C), for a tensor-full S⊆C, in `TauCetiRoadmap/BraidedFusionAndModularData/README.md`, §5.2, line 275. This is the same inherited duality on the same relative half-braidings. For example, both apply to S = Vec inside the symmetric finite tensor category Repₖ(C₂), and both construct the ordinary representation dual under Z(S;C) ≃ C. The generality here includes the finite case there; finiteness does not change the construction.

Give this common rigidity theorem one earlier owner and cite it from both targets. A concrete repair is a new section at the end of OcneanuRigidity Layer 1, beside the supplied relative-centre carrier, stating the rigid lift in this section's generality; replace the rigid-lift target here by that citation and coordinate the same citation with #6845. The graded and pivotal comparisons here, and the finite-dimension results of §5.2 there, can retain their respective owners.

## Verified sound

The previous review's R01 is repaired: §0.2 now says “use the native relative centre of F,” cites OcneanuRigidity §§1.1–1.2, and uses the pinned tensor, forgetful functor, additive structures and identity-functor comparison. The module docstring names the remaining graded and geometric carriers. The new finding above concerns the further rigid-lift target shared with another open revision.

The previous R02 is repaired against CrossedModuleHomotopyStateSums #6715 at 4982587: its §3.1 now treats constant maps, push-forwards and phantom maps, while its ownership paragraph assigns the specialization here. This README's §3.3 says “This section owns the entire χ-specialization/K(G,1) comparison”; the two heads now agree. Earlier C01–C04 and N01 are repaired: native universal construction cited, ClassifyingSpaces §§1.1–1.2 moved to the consuming section, description updated, `core = true` present, and “charter” replaced. Earlier C05 is satisfied by the retained declaration's “Sanity check” docstring and the README's explicit identification with native composition; the one-tactic probe still succeeds.

The scope tests pass. The targets are algebra and geometric topology: graded tensor categories, invariants of manifolds and equivalences of cobordism functors. Published sources carrying the targets and central notions are Turaev–Virelizier [GC], [I–III], their Birkhäuser book [TV], Turaev's EMS book [HQFT], Müger [Mü], and Sözer–Virelizier [SV]; venues were checked against the articles' title pages and [Virelizier's publication list](https://www.math.virelizier.com/). Their authors do not match the contributor Jin-Cheng Guu/jcguu95; no target rests on a manuscript or repository of his. [III] Theorems 1.1–1.2 explicitly use the graded centre to compare the state-sum and surgery theories. The lowest rung starts from native monoidal, relative-centre and linear-category APIs, rather than an isolated formalism.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 homogeneous decomposition | Zero object; Vec graded by ℤ | Zero has every component 0; a degree-n line has dimension 1 in n and 0 elsewhere. | Multiple zero presentations allowed; no global finite sum. | none |
| 0.1 neutral dimension | H = G = ℤ, K = 1 | Each component has one simple; D = 1; total number of simples is infinite. | Componentwise finiteness suffices. | none |
| 0.1 nonsingularity | Vec, V = k²; characteristic 2 | d(V) = 2, nonunit in characteristic 2; choosing V = k gives d(V) = 1. | Existential invertible-dimension condition has the stated meaning. | none |
| 0.2 relative half-braiding | Vec; twice the flip | Unit component 2 versus required 1; tensor component 2 versus required 4. | Native unit/tensor laws reject rescaling. | none |
| 0.2 tensor and morphisms | C₂ sign characters | Sign tensor sign = +1; intertwiner from +1 to −1 satisfies f = −f, hence f = 0 over ℂ. | Matches native tensor order and morphism square. | none |
| 0.2 inherited duality | Vec ⊆ Repℂ(C₂), V = 1 ⊕ sign | Both targets give V* = 1 ⊕ sign, dimension 2, and the same evaluation pairing. | Shared rigid-lift target. | R01 |
| 0.2 idempotents, traces, unit comparison | Vec, e = diag(1,0), scalar endomorphism 3 | Image k; e² = e; lifted and underlying trace = 1; unit half-braiding commutes with scalar 3 on both sides. | Checks inherited constructions and purity. | none |
| 1.1 right crossing | g = (12), h = (123) in S₃ | g⁻¹hg = (132), not h; φ_gφ_h degree transport equals conjugation by hg. | Right order required. | none |
| 1.1 crossed braiding and adapters | Degrees a,b; G = 1 | Target degree b(b⁻¹ab) = ab; left adapter at G = 1 gives c_(Y,X)⁻¹. | Positive braiding is preserved only with the specified reversal. | none |
| 1.1 idempotent and splitting | V = ℂ², trivial half-braiding | P = ½[[1,1],[1,1]]; P² = P; pq = 1; qp = P. | Normalization and splitting agree. | none |
| 1.1 sign control | Vec_(C₂), A with sign half-braiding | Q = ½[[1,−1],[−1,1]]; Q² = Q; PQ = 0; Γ on odd X = −1. | Distinguishes relative half-braiding from the ambient flip. | none |
| 1.1 Γ inverse, γ and tensorator | V = ℂ², A = B = 1 | Γ⁻¹Γ = 1; omitting d_V⁻¹ gives 2; contraction tensorator sends 1⊗1 to 1. | Scalars agree in the explicit control. | none |
| 1.1 δ direction | Three splittings of one projector | δ^(U,V) = p_U q_V; δ^(U,V)δ^(V,W) = p_U q_W; δ^(U,U) = 1. | Maps φ_V to φ_U. | none |
| 1.2 coend and product degree | Y in C_g, V in C_h | Y*V*XVY = (VY)*X(VY); VY has degree hg; Z_gZ_h maps to Z_hg. | Product order agrees. | none |
| 1.2 free-object degree | g = (12), X of degree (123) | Underlying Z_g(X) has degree (132); claimed unchanged degree would be (123). | README corrects [GC] §10.1. | none |
| 1.2 Hopf monad comparison | C = Vec, G = 1 | Z_e(X) = X; module action is id_X; induced half-braiding is the flip; both free/forget composites are identity. | Unit case agrees with Lemma 8.4. | none |
| 2.1 relative semisimplicity | C = Vec_ℤ, D = Vec | dim(D) = 1; relative centre ≃ Vec_ℤ; simples indexed by ℤ, each object a finite sum. | No global finiteness of C used. | none |
| 2.1 modularity and Gauss sums | C_e = Vec_(C₃), characteristic 0 | D = 3; centre dimension 9; Δ₊ = Δ₋ = 3; chosen rank = 3. | Matches [Mü] Theorem 1.2. | none |
| 2.1 characteristic boundary | Same C₃ example, characteristics 2 and 3 | In characteristic 2, D = 1 and D² = 1 as scalars; in characteristic 3, D = 0. | First allowed, second excluded; no characteristic-zero hypothesis needed. | none |
| 2.2 extension dimensions | S₃ → C₂, kernel C₃, characteristic 0 | Neutral input 3; neutral centre 9; total relative centre 18; equivariantization 2·18 = 36 = 6². | Neutral and ordinary centres distinguished. | none |
| 3.1 tracks and conjugation | Detour (12), meridian (123) | New meridian (12)(123)(12) = (132); φ_((12)⁻¹) gives the same degree. | Track transport agrees with [II] §5.3. | none |
| 3.1 graph evaluation | Two inverse crossings; identity coupon | τ⁻¹τ = id; inserting id_X leaves the evaluated morphism unchanged. | Matches [II] Theorem 8.1 and §9.2. | none |
| 3.2 surgery normalization | Empty link; 0-framed unknot | S³: r⁻¹; S¹×S²: r⁻²·r² = 1; Δ₋ = r gives r^(−n−1). | Matches [II] Theorem 13.1 and [III] (9). | none |
| 3.2 Kirby blow-up | One added ±1 component | Positive factor Δ₋r⁻²Δ₊ = 1; negative factor Δ₋⁻¹Δ₋ = 1. | Uses Δ₊Δ₋ = r². | none |
| 3.2 native quotient | W:Σ→Σ′ and cap P | Pair(P,Wv) = ev(v≫W≫P) = Pair(W≫P,v); at ∅, [N] maps to τ(N), [∅] to 1. | Descent and unit normalization agree. | none |
| 3.2 handle word | α = (12), β = (123) | α⁻¹β⁻¹αβ = (132); marked word of degree (123) makes total degree 1. | Surface product relation is necessary. | none |
| 3.2 Gram-matrix operators | K = [2], B_W = [6] over ℚ | W = [3]; B_id = [2]; B_(W²) = [18]; operator W² = [9]. | K⁻¹ factors and composition order agree. | none |
| 3.2 tensor and zero state | Two copies of K = [2]; zero module | Disjoint Gram matrix [4]; cylinder on zero module is its unique map, the identity. | No nonzero-state assumption needed. | none |
| 3.2 encircling and anomaly | B = Z(Vec_(C₂)); μ = 1 | r = 2; encircling unit gives 4id, other neutral simples 0; rΔ₋⁻¹ = 1. | Matches [TU00] Lemma 10.5 and (10.2.a). | none |
| 3.3 χ specialization | χ = (1→G) | E-labels all 1; Bχ = BG; filtered surface classes equal pointed classes; neutral dimension stays D. | Matches [SV] Remark 4.11 and §8.8. | none |
| 3.3 state-sum normalization | One glued ball pair and one boundary edge | Complement count b = b₀+b₁−1; region χ = χ₀+χ₁−1; missing product factor is D/d. | Outgoing normalization supplies both factors. | none |
| 3.3 cylinder image | R², p = diag(1,0) | p² = p; image R; p restricted to image = id_R. | Projective image, not an unjustified free-space claim. | none |
| 3.3 graph scalar | Vec_(C₂), empty graph and unit unknot | D = 2; F(empty) = F(unit unknot) = 1; both S³ values = ½. | Matches [III] (12). | none |
| 4.1 handle coend | C = Vec_(C₂), G = 1 | Underlying handle has four unit summands; four centre simples contribute four unit summands after forgetting. | Dimensions agree; actual half-braiding comparison remains a target. | none |
| 4.1 surface and torus vectors | Genus 0; torus of Vec_(C₂) | Sphere space k; torus dimension 4; w = ½([1]+[e]+[m]+[em]). | Matches [III] (13)–(16). | none |
| 4.2 graph-HQFT comparison | Equal-dimensional spaces, dim = 4 | 4 ≤ dim im(a) ≤ 4; hence im(a) has dimension 4, ker(a) = ker(b), comparison invertible. | Spanning follows from the stated pairing argument. | none |
| 4.2 surgery expansion | n = 0,1,2, D = 2 | D⁻¹∏D⁻¹ = ½, ¼, ⅛ respectively; surgery prefactor has the same values. | Closed scalar comparison agrees. | none |
| 4.2 mapping-class restriction | Torus map (α,1), α ≠ 1; interchange loops | Before interchange (α,1), after (1,α); these pointed maps differ. | Only G-map-preserving mapping classes act on the fixed space. | none |
| Lean sanity check | Explicit type and one-tactic probe | Both sides reduce to (σ Y).hom ≫ (F Y ◁ f) ≫ (F Y ◁ g); Category and MonoidalCategory retained. | Probe succeeds; already identified as a sanity check. | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorGroupActionsAndEquivariantization §3.1 | main | yes | Finite fusion comparison only; arbitrary G is constructed here. |
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4, 6.1–6.2 | main | yes | Scalars, split simples, traces and dimension; field hypotheses retained. |
| 0.2 | OcneanuRigidity §§1.1–1.2 | main | yes | Relative-centre carrier and identity-functor comparison, not the further rigid lift. |
| 0.2 | TensorMoritaAndCentres §3.1 | main | yes | Ordinary centre; finite hypotheses not transferred to arbitrary relative centres. |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4 | main | yes | Scalar and split-simple APIs. |
| 1.1 | TensorGroupActionsAndEquivariantization §§0.1, 3.1 | main | yes | Left action/crossing convention; explicit inverse/reversal adapter here. |
| 1.2 | PivotalSpherical §§3.1–3.4, 11.1–11.2 | main | yes | Ordinary induction/averaging; graded coends constructed here. |
| 2.1 | PivotalSpherical §§3.1–3.4, 11.1–11.5 | main | yes | Ordinary finite-centre results keep their characteristic-zero assumptions. |
| 2.1 | BraidedFusionAndModularData §§1.2, 2.1, 2.3, 3.1 | main | yes | S-matrix and Gauss interfaces; nonzero-D extension is a target here. |
| 2.2 | ConcreteFusionCategories §§0.1–0.2 | main | yes | Finite pointed/representation models; infinite-H extension stated here. |
| 2.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1b, 3.1 | main | yes | Action coherence and finite normal-extension section formulas. |
| 3.1 | DiagrammaticCoherence §§1.1–1.4, 6.1, 7.1, 8.1–8.2 | main | yes | Ordinary ribbon words, evaluation, coherence and geometric comparison. |
| 3.1 | GeometricTopology §§1.1, 1.3, 1.5, 1.7, 5.1–5.2, 11.2–11.3 | main | yes | Collars, gluing, tubular neighborhoods, surfaces, surgery and triangulations. |
| 3.1 | ClassifyingSpaces §§1.1–1.2 | main | yes | Existence and uniqueness for pointed maps into K(G,1); surfaces satisfy the CW hypotheses. |
| 3.2 | ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1 | #6675, 25ff4f0 | yes | Ordinary local Kirby identities and normalization; no graded extension presumed. |
| 3.2 | ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4 | #6794, bbe1e28 | yes | Ordinary relative surgery, handlebody operators and anomaly descent. |
| 3.2 | BraidedFusionAndModularData §3.1 | main | yes | Ordinary Gauss identities with their stated hypotheses. |
| 3.3 | TuraevViroStateSum §§0.1–0.2, 1.1–1.2, 2.1–2.3 | #6681, e05b3f7 | yes | Ordinary skeleton/move and cylinder infrastructure. |
| 3.3 | CrossedModuleHomotopyStateSums §§1.2, 2.2 | #6715, 4982587 | yes | Arbitrary E,H, field, fixed finite color sets; specialization is owned here. |
| 4.2 | TuraevViroCentreComparison §3.1 | #6718, 930351e | yes | Ungraded characteristic-zero comparison only. |

- Source checks: all 11 seeded sections examined against 7 readable works; explicit endpoints include [GC] Theorems 4.1/5.1/A.1, Lemmas 5.2–5.4/8.1/8.4, [I] Theorems 7.1/8.4, [II] Theorems 8.1/10.3/13.1 and (63), [III] Theorems 1.1–1.2/8.1–8.2/10.1, (8)–(16), [Mü] Theorem 1.2, [SV] Remark 4.11, Theorems 7.1/9.5 and §8.8, [TU00] Lemmas 6.4–6.5/10.5 and §§10.2–10.4; exceptions below.
- Relative-centre pin checks: 3 files, including `RelativeHalfBraiding` at `TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean:74`, `RelativeCenter` at line 193, its category at line 223 and forgetful functor at line 256; additive instances in `Relative/Preadditive.lean:179`; `centerEquiv` in `Relative/Functoriality.lean:248` and its monoidal instance at line 282.
- Universal-construction pin checks: 3 files; `State`, `statePairing_injective`, `stateFunctor`, `unitEquiv` in `TauCeti/CategoryTheory/Linear/UniversalConstruction/Basic.lean:75`, 93, 154, 224; lax structures in `Monoidal.lean:188` and 252; actual finite-identity-resolution premise in `StrongMonoidal.lean:140`.
- Additional native comparisons: `HalfBraiding` and `Center.Hom` in `Mathlib/CategoryTheory/Monoidal/Center.lean:53` and 81; `GradedObject` in `Mathlib/CategoryTheory/GradedObject.lean:45` is a family β→C, not a grading of a tensor category; `TauCeti/CategoryTheory/Graded/Basic.lean` grades morphism spaces, not the missing object/crossing carrier.
- Supplier audit: 20 citation rows, 14 roadmaps; 9 on main and 5 open heads; no missing cited section, upward edge or cycle. Generic ownership search additionally located #6845 §5.2 (R01).
- Automatic checks: every worker check passed, including targeted build, dependency, section and supplier-gap checks; direct dependency/section reruns passed with the output below; no failed check was set aside.
- Lean: direct elaboration of the 49-line module passed with only the admitted-theorem warning; its one declaration's explicit `#check` retained both required category instances; `intro Y; simp [hg, reassoc_of% hf]` proved the scratch copy.
- Change audit: new folder, 3 added files, no change outside it; no changed pre-existing fingerprint; metadata has `core = true`; title, description and dependency block match this head.

Dependency and section output:

```text
depcheck: 148 roadmaps, 756 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0); ModularFunctorsAndAnomalyReconstruction (#6794 at bbe1e28); TuraevViroStateSum (#6681 at e05b3f7); CrossedModuleHomotopyStateSums (#6715 at 4982587); TuraevViroCentreComparison (#6718 at 930351e)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline audit: the Summary names the pivotal crossed graded centre, G-modularity under D≠0, and the monoidal graph-HQFT comparison. `Suggested.lean` names these construction targets and the missing graded/crossing and graph-cobordism carriers. Neither the pinned graded-object families nor the ordinary cobordism suppliers provide those carriers; the searches found no existing headline signature to import. The retained family-level square is explicitly a sanity check, not a replacement headline.

Downstream use: pivotal G-modular relative centre, 6 clauses: graded input/neutral inclusion → §§0.1–0.2; native relative carrier → OcneanuRigidity §§1.1–1.2 and `Functor.RelativeCenter`; crossing/right braiding → §1.1; coends and componentwise finiteness → §§1.2, 2.1; spherical field and D≠0 → §2.1; neutral modularity/rank/Gauss sums → §2.1 and [Mü] Theorem 1.2. The common inherited rigidity prerequisite is the ownership finding R01.

Downstream use: anomaly-free surgery graph HQFT, 7 clauses: geometric graph category → §3.1; rank/anomaly → §§2.1, 3.2; closed evaluation → §3.2; quotient and state maps → native `UniversalConstruction.State`/`stateFunctor`; finite handlebody realization and cap pairing → §3.2; strong tensor maps and duality → §3.2; actual cobordism operators and honest gluing → §3.2. No finite-dimensional conclusion is inferred from the generic radical quotient.

Downstream use: monoidal state-sum/surgery graph-HQFT isomorphism, 7 clauses: χ-core → CrossedModuleHomotopyStateSums §§1.2, 2.2; pointed specialization and graph extension → §3.3; surface modules/coends → §4.1; torus filling coefficients → §4.1; closed scalar comparison → §4.2; filling span/perfect surgery pairing → §3.2; well-defined natural monoidal isomorphism and restrictions → §4.2's explicit dimension/pairing argument. The full comparison uses the stated algebraically closed field, not the preliminary ring generality.

Overlap check: read TuraevViroCentreComparison, CrossedModuleHomotopyStateSums, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, ModularFunctorsAndAnomalyReconstruction, DiagrammaticCoherence, FusionExtensionsAndBrauerPicard and ConcreteFusionCategories. Owners respectively: ungraded comparison; χ-core; ordinary Kirby invariant; ordinary skeleton/cylinder theory; ordinary modular functor/anomaly; ribbon coherence; finite fusion-extension classification; concrete finite models. Graded enhancements and the χ=(1→G) presentation comparison remain here. Also read OcneanuRigidity and BraidedFusionAndModularData revisions #6762/#6845: native relative carrier belongs to OcneanuRigidity/Tau Ceti; common rigid lift has two open owners (R01). No second copy on main or broken cited id was found.

Source independence: 17 passages compared with 7 readable sources, including the 11 sampled units and six additional overview, convention and proof paragraphs; no copied prose or reused table found. Largest share [III], 16 of 43 source-citation groups before References. Its section sequence was compared with the roadmap: [III] §§3–10 are collected inside Layer 3, while Layers 0–2 develop the algebra needed first; §4.1 combines [GC] Appendix A and [III] §§10–11. The needs from crossing to graph evaluation, modularity to surgery, and both HQFTs to the comparison force that order. No one-to-one contents reproduction; unread texts and diagrams are listed below.

Research link: Turaev–Virelizier (2013, 2020) construct graded centres and use them to identify state-sum and surgery graph HQFTs; [GC] Theorem 5.1 and [III] Theorems 1.1–1.2. Sözer–Virelizier (2023), §8.8 and Theorem 9.5, place the pointed-group theory in crossed-module HQFTs. These connections are explicit in the sources.

Scope: mainstream mathematics — algebra/topology; verified article and author publication records: [GC], JPAA 217 (2013); [I–III], IJM 23/25/31 (2012/2014/2020); [Mü], JPAA 180 (2003); [SV], Advances in Mathematics 428 (2023); [TV], Birkhäuser (2017); [HQFT], EMS (2010).

## Filed text

Filed text: none found.

## Not verifiable

- [UC] Proposition 3.5, Theorems 7.1/7.9 and their printed page locators: the authorized sources service rejected the cited Centre Mersenne publisher host as unclassified; the notes were not read.
- [HQFT] Chapter VII: bibliographic retrieval was unavailable, including an HTTP 429 during lookup and an unclassified EMS landing page; [II] §13.3 does confirm the chapter citation, not its full proof.
- [TV] Theorem 5.4, §15.7, Theorems 16.1–16.2, §17.4 and Lemma 17.2: book retrieval was unavailable; their use in [III] was checked, but the book locators were not independently verified.
- Image-only details of [GC]'s crossing/tensorator diagrams and the graphical moves in [II–III]: extracted text and algebraic morphism types were read, but the diagrams could not be rendered for visual verification; numerical controls do not certify every graphical equality.

## Source issues

- **Misprint** in [GC] at Lemma 4.6(a), printed p. 16: the source describes the comparison in the opposite direction to its displayed morphism; it should be φ_V→φ_U, consistently with the composite and cocycle equation; affects the proof.
- **Misprint** in [GC] at §5.6, printed p. 28: the source extracts the K-action using a section representative outside the neutral component; it should use the homogeneous line of the kernel element k; affects the proof.
- **Misprint** in [GC] at §8.1, printed p. 33: the composed dinatural family uses index X on a map whose displayed source is F(Y,Y); it should use the same index in the map and its source; affects nothing.
- **Misprint** in [GC] at §10.1, printed p. 44: the source places the α-free image of C_β in degree β; it should place it in degree α⁻¹βα, as its defining coend does; affects a stated result.
- **Misprint** in [GC] at §10.4, printed p. 53, the partition identity before Appendix A: the source uses Hom(X,j) while decomposing Hom(U⊗V,i); it should use Hom(U,j); affects the proof.
- **Misprint** in [I] at Lemma 8.3 and equation (9), printed pp. 19–20: the source writes the glued cobordism in both factors of the gluing expression; it should use the two original cobordisms M₁ and M₀ in composition order; affects a stated result.
- **Misprint** in [III] at §12.1, printed p. 39, the two sums following equation (15): the source indexes centre objects by I_β, the simple objects of C; it should index them by J_β, the simple objects of Z_β(C), as equation (15) does; affects the proof.

## For the human reviewers

- [UC] and the [TV]/[HQFT] book passages could not be read through the authorized service. Their independent locator/proof verification remains outstanding; the report distinguishes the article statements actually read from those indirect book references.
- The diagram images in [GC], [II] and [III] were not visually verified. In particular, the full tensorator and colored-move checks exceed the algebraic types and small controls verified here.
