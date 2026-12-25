# Review of ComplexComparisonPartII (pull request #9035 at 4113bca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `2115292`. The change adds one section, §C-1.6 (normal complex spaces): a definition, three short facts and three Checks. I recomputed all of them, checked the supplier citation and its consumer's use, ran the dependency and section checks, and elaborated `Suggested.lean` and a probe statement of the manifold clause against the pinned Tau Ceti. The mathematics is correct and there is no finding. The review is accepted with four small corrections and two format notes, none blocking. The corrections are: the id §C-1.6 is also taken by a different section in another open pull request; the new section does not say that Tau Ceti's `TauCeti.ComplexAnalyticSpace` realises §C-1.1's category; the manifold clause's key inputs are already at the pin; and some untouched text still says the pins lack analytic spaces. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different §C-1.6 to the same layer, so one of the two must be renumbered

SeveralComplexVariablesDictionary (#8696) appends its own §C-1.6, "Holomorphic vector fields and holomorphic submersions of complex spaces", at the end of Layer C-1. If both merge as they stand, the README has two sections with that id. The citations of §C-1.6 in RicciFlatManifoldsAndSpecialHolonomyDictionary (README lines 1396, 1408, 1436, 1507 and 1613) would then point at both. The second pull request to merge renumbers its addition and its citations. The merge order in this pull request's description puts #8696 first.

## C02 — §C-1.6 defines normality for §C-1.1's `ComplexAnalyticSpace` but applies it to an object of Tau Ceti's category, and never says the two are the same

The definition (line 463) is made for "an object of `ComplexAnalyticSpace`", the category of §C-1.1. The third bullet (lines 473–474) applies it to `TauCeti.ComplexAnalyticSpace.ofManifold`. At the pin, that is an object of `TauCeti.ComplexAnalyticSpace`. Nothing in this README identifies the two categories, and the module docstring of `Suggested.lean` calls `ComplexAnalyticSpace` a missing carrier. A reader therefore cannot tell that the bullet is about objects of the category just defined.

They are in fact the same. Tau Ceti's `IsComplexAnalyticSpace` is a full subcategory of `Over (Spec (ULift ℂ))` in `LocallyRingedSpace.{u}`, with local models given by finitely generated ideals of holomorphic functions on opens of ℂⁿ. Nilpotents are kept and no Hausdorff condition is imposed. That is §C-1.1's definition, and the file's docstring explains why finitely generated ideals and ideal sheaves give the same spaces (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`). The RicciFlatManifoldsAndSpecialHolonomyDictionary supplier contract for §C-1.6 already says "an object of Tau Ceti's `TauCeti.ComplexAnalyticSpace`". One clause in §C-1.6's first sentence would close the gap: "(an object of `ComplexAnalyticSpace`, which Tau Ceti's `TauCeti.ComplexAnalyticSpace` realises at the pin)".

## C03 — The domain and factoriality inputs of the manifold clause are already at the pin, so its route can drop the convergent-germ detour

The route for "complex manifolds are normal" passes through §C-1.1's stalk comparison with `ConvergentGerm n a` and cites ComplexKahlerGeometry §3.4 for factoriality. At the pin, Tau Ceti has:

- `TauCeti.holomorphicStructureSheaf.stalkIsDomain` (`…/Complex/StructureSheaf/Domain.lean`);
- `TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid` (`…/Complex/StructureSheaf/UniqueFactorization.lean`).

Both are instances for finite-dimensional boundaryless models, the same binders as `ofManifold`. Mathlib's `UniqueFactorizationMonoid.instIsIntegrallyClosed` (`Mathlib/RingTheory/Polynomial/RationalRoot.lean`) supplies the last step, which the route states in words without a name.

Elaborated against the pins: on the stalk of `TauCeti.holomorphicStructureSheaf I X` at `x`, `⟨inferInstance, inferInstance⟩` proves `IsDomain ∧ IsIntegrallyClosed`. On the stalk of `(ofManifold I X).obj.left`, instance search fails. So the clause is not padding: what remains is identifying that stalk with the holomorphic stalk through the universe lift. The route and the *Needs:* line would be more exact if they named these three declarations and that one remaining step.

## C04 — Untouched text: the Summary, the Lean bullet of the Conventions and the module docstring of `Suggested.lean` say the pins have no complex analytic spaces

These passages say the pins lack complex analytic spaces:

- README line 51 lists "analytic spaces" among the "objects missing from the libraries".
- README line 189 says the comparison targets need "complex analytic spaces … that are not available at the pins".
- The C-1 bullet of the `Suggested.lean` docstring (line 45) calls `ComplexAnalyticSpace` one of "the missing carriers".

The pinned Tau Ceti has `TauCeti.ComplexAnalyticSpace`, with nonreduced local models, open subspaces (`…/ComplexAnalyticSpace/OpenSubspace.lean`), gluing (`…/Gluing.lean`), the affine analytic models (`…/Affine/Scheme.lean`) and `ofManifold`. §C-1.6 itself cites `ofManifold`. A supplier addition may not edit old lines, so this is for a separate pull request: add an *In Tau Ceti:* line under §C-1.1 naming `TauCeti.ComplexAnalyticSpace`, and correct the three sentences.

## N01 — The dependency record of §C-1.6 is coarser than its text

On the *Needs:* line, "ComplexKahlerGeometry K3 (§3.4: …)" is read by the repository's parser as an edge to ComplexKahlerGeometry's Layer K3 only; the `§3.4` inside the parentheses is not recorded. I confirmed this by running the content repository's citation parser (`gen_umbrella`) on the line. Writing `ComplexKahlerGeometry §3.4` would record the section used. Separately, Layer C-1's `### Dependencies` paragraph does not name `TauCeti.ComplexAnalyticSpace.ofManifold` or Mathlib's `IsIntegrallyClosed`, which §C-1.6 uses. A supplier addition may append a sentence there.

## N02 — Neither the Checks nor the definition have something that tells "normal" apart from "smooth"

The Checks show three non-normal spaces, plus manifolds as the normal ones. Every curve is normal exactly when it is regular (Demailly, Ch. II, (7.7)), so the node and the cusp cannot separate the two notions. One Check would: the quadric cone `xy = z²` in ℂ³ is normal at 0, since it is a hypersurface (so S₂) with singular locus {0} of codimension two (so R₁), but it is not a manifold there, its embedding dimension being 3. The definition also carries no locator. Demailly's Chapter II §7, which C0.6 already cites, gives it as Definition (7.4), p. 112, for reduced spaces through irreducible germs. The domain form used here is the right extension to spaces with nilpotents.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §C-1.6 definition, domain clause | dual-number point; Mathlib `IsIntegrallyClosed` alone | ℂ[ε]/(ε²): non-zero-divisors are the units, so `FractionRing` is the ring and `IsIntegrallyClosed` holds; `IsDomain` fails (ε ≠ 0, ε² = 0) | the stated `IsDomain` clause is needed and present | none |
| definition on the node Check | `xy = 0` at 0 and at (a, 0), a ≠ 0 | at 0: x·y = 0 with x, y ∉ (xy), not a domain; at (a, 0): (xy) = (y), stalk ≅ ℂ{x − a}, a DVR | not normal at 0, normal elsewhere, as the Check says | none |
| definition on the cusp Check | `y² = x³` at 0 | x ↦ t², y ↦ t³ injective; (y/x)² = x³/x² = x; y/x ↦ t; ℂ{t², t³} has no t¹ term | domain, not integrally closed: Check true | none |
| definition against "smooth" | quadric cone `xy = z²` at 0 | hypersurface (S₂), singular locus {0} of codimension 2 (R₁): normal; embedding dimension 3 > 2: singular | normal ≠ smooth; no Check shows it | N02 |
| locality and invariance | open U ∋ x; cover; isomorphism | open immersion gives O_{U,x} ≅ O_{T,x}; each point lies in a normal open; isomorphisms give stalk isomorphisms | true | none |
| normal ⇒ reduced | converse on the node | domain ⇒ no nonzero nilpotent; the node's stalk is reduced and not a domain | one direction, as stated | none |
| manifold ⇒ normal | n = 0, 1, general n; the pin | n = 0: ℂ, a field; n = 1: ℂ{z}, a DVR; n: UFD ⇒ integrally closed; `inferInstance` closes it on the holomorphic stalk, not on the `ofManifold` stalk | true; inputs at the pin | C03 |
| carrier of the manifold clause | `ofManifold.{0}`, `ofManifold.{3}` | both statements elaborate; `ofManifold : TauCeti.ComplexAnalyticSpace.{u}`; Basic.lean's definition = §C-1.1's | same category, not said | C02 |
| degenerate spaces | ∅; ℂ⁰; reduced point | ∅ is normal vacuously; the point ℂ⁰ has stalk ℂ, normal; the dual-number point is not | consistent | none |
| consumer RicciFlat §9.7 | elliptic K3 → ℙ¹; S^[n] → ℙⁿ | bases ℙ¹, ℙⁿ are manifolds, so normal by bullet 3; dimension from C0.6, applicable since normal ⇒ reduced | provided | none |
| ComplexKahlerGeometry §3.4 citation | its hypotheses against `ofManifold`'s | §3.4: holomorphic stalks factorial, finite-dimensional boundaryless models; `ofManifold` has the same binders | covers the use | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C-1.6 | ComplexKahlerGeometry §3.4 (written "K3 (§3.4 …)") | yes, on main; unchanged at this head | yes: the holomorphic stalks are factorial domains (`uniqueFactorizationMonoid_holomorphicStalk`) | realised at the pin by `TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid`; the parser records only the layer edge |

Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §9.7 (Lagrangian fibration f : X → B proper, surjective, holomorphic, connected fibres, B normal of dimension n), 6 clauses: X a complex manifold → `TauCeti.ComplexAnalyticSpace.ofManifold`; holomorphic map → morphisms of `ComplexAnalyticSpace` (§C-1.1); proper → §C-1.1's proper analytic morphisms; connected fibres → Mathlib connectedness; B normal → §C-1.6; dim B = n → C0.6 `analyticSetGeometry` on reduced spaces, applicable by §C-1.6's "normal ⇒ reduced".

Overlap check: read SingularHermitianMetricsAndL2Methods (main, #3027, #6810), ComplexKahlerGeometry (main, #3027, #6810, this head), EtaleCohomologyFoundations (main, #8113); also BallQuotientsAndComplexHyperbolicLattices (main) and SeveralComplexVariablesDictionary (#8696), which use normal complex spaces. The one shared object is normality of complex spaces, and its owner is §C-1.6 here. The first three define nothing about it. BallQuotients uses "normal complex analytic space (ComplexComparisonPartII's `ComplexAnalyticSpace`)" and asks this roadmap for results on normality. #8696 §4.6 defines only normal surface singularities, with the same condition on the local ring.

- Source locators: the changed passages carry none. For the wording comparison I read Demailly, Ch. II, Definition (7.4) and the remark after it (p. 112) and Examples (7.10) (p. 114). The 15 seeded targets all lie in untouched C1.9, C5 and C6 text, so they were not checked in a review of a change.
- Library declarations opened at the pins: Tau Ceti `IsComplexAnalyticSpace` and `ComplexAnalyticSpace` (Geometry/ComplexAnalyticSpace/Basic.lean), `ComplexAnalyticSpace.ofManifold` (…/Manifold.lean), `holomorphicStructureSheaf.stalkIsDomain` (…/StructureSheaf/Domain.lean), `stalkUniqueFactorizationMonoid` and `OpenPartialHomeomorph.uniqueFactorizationMonoid_holomorphicStalk` (…/UniqueFactorization.lean); Mathlib `IsIntegrallyClosed` (RingTheory/IntegralClosure/IntegrallyClosed.lean) and `UniqueFactorizationMonoid.instIsIntegrallyClosed` (RingTheory/Polynomial/RationalRoot.lean).
- Cross-roadmap citations resolved: 1 from the new section (ComplexKahlerGeometry §3.4); the consumer's 5 citations of §C-1.6; BallQuotients' 2 normality contracts; #8696's different §C-1.6.
- Automatic checks: all of the worker's checks passed. The dependency check, rerun, printed `depcheck: 138 roadmaps, 685 edges, 0 problem(s)`. The section check, rerun, printed `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`. The parser probe on lines 449 and 490 gives `ComplexKahlerGeometry §K3`.
- Elaboration: `Suggested.lean` is unchanged and elaborates with `lake env lean`; the only warnings are 10 `declaration uses sorry`. A probe file against the pins elaborates two `ofManifold` statements; `inferInstance` closes the holomorphic-stalk one and fails on the `ofManifold` stalk.
- Record: the README at `2115292` and at this head have the same 9 layers; 0 lines are removed and no unit fingerprint changes. Nothing changes outside the pull request's own folders. The diff has no hidden characters, HTML comments or gap wording, and `metadata.toml` has `core = true` (math.AG).
- Filed text: none found.

Source independence: changed passages only; 5 passages (the definition, the locality bullet, the manifold route, the node and cusp Checks) compared with 1 source (Demailly Ch. II, (7.4), p. 112 and (7.10), p. 114). The longest shared run is the standard phrase "integrally closed in its field of" (6 words). The changed passages cite no source, so there is no largest share. Contents were not compared, since no layer was added, removed or reordered.

Research link: §C-1.6 defines the normal complex spaces that RicciFlatManifoldsAndSpecialHolonomyDictionary §9.7 takes as bases of Lagrangian fibrations (Matsushita 1999–2001, as cited there) and that BallQuotientsAndComplexHyperbolicLattices §7.1 needs for Γ\𝔹ⁿ (Mok 2012). The roadmap proves GAGA, Grothendieck's de Rham comparison and Artin's comparison. Rests on the READMEs and Demailly II §7.

Scope: mainstream mathematics — normal complex spaces are textbook material (Demailly, Complex Analytic and Differential Geometry, Ch. II (7.4), the author's open text, read). The roadmap's headlines rest on SGA 1 (Springer LNM 224, 1971), Artin (Publ. Math. IHÉS 36, 1969) and Deligne (Publ. Math. IHÉS 40, 1971), venues read on the cached texts.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
