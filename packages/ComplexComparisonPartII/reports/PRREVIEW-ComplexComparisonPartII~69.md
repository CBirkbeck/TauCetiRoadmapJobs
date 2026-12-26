# Review of ComplexComparisonPartII (pull request #9035 at 4113bca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `2115292`. The change adds one section, §C-1.6 (normal complex spaces): a definition, three short facts and three Checks. I recomputed each of them, opened the cited supplier section and the pinned declarations, reran the dependency and section checks, elaborated `Suggested.lean`, and probed the manifold clause against the pinned Tau Ceti. The mathematics is correct and there is no finding: accepted, with four small corrections and two format notes, none blocking. The previous review of this same head had no findings to repair; its remarks still hold and are repeated here. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different §C-1.6 to the same layer, so one of the two must be renumbered

SeveralComplexVariablesDictionary (#8696) appends its own §C-1.6, "Holomorphic vector fields and holomorphic submersions of complex spaces", at the end of Layer C-1 (line 462 of this README at its head), and cites it four times from its own README. If both merge as they stand, the layer has two sections with that id, and the five citations of §C-1.6 in RicciFlatManifoldsAndSpecialHolonomyDictionary (lines 1396, 1408, 1436, 1507 and 1613) become ambiguous. The second to merge renumbers its addition and its citations; the merge order in this pull request's description puts #8696 first.

## C02 — §C-1.6 defines normality on §C-1.1's `ComplexAnalyticSpace` and applies it to an object of Tau Ceti's category without saying the two agree

The definition (line 464) is for "an object of `ComplexAnalyticSpace`", the category §C-1.1 defines; the third bullet (line 474) applies it to `TauCeti.ComplexAnalyticSpace.ofManifold`, an object of the pinned `TauCeti.ComplexAnalyticSpace`. Nothing in this README identifies the two, and the module docstring of `Suggested.lean` calls `ComplexAnalyticSpace` a missing carrier, so a reader cannot tell that the bullet speaks of the category just used.

They do agree: the pinned `TauCeti.IsComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`) selects the full subcategory of `Over (Spec (ULift ℂ))` in locally ringed spaces whose objects are locally isomorphic to the model cut out by a finitely generated ideal of holomorphic functions on an open subset of ℂⁿ, nilpotents kept, which is §C-1.1's definition (line 253). One clause in the first sentence would say so, for instance "(an object of `ComplexAnalyticSpace`, realised at the pin by Tau Ceti's `TauCeti.ComplexAnalyticSpace`)".

## C03 — The domain and factoriality inputs of the manifold clause are already at the pin; the route could name them and the one step that remains

The route for "complex manifolds are normal" goes through §C-1.1's comparison with `ConvergentGerm n a` and ComplexKahlerGeometry §3.4. At the pin, `TauCeti.holomorphicStructureSheaf.stalkIsDomain` (`…/Complex/StructureSheaf/Domain.lean`) and `TauCeti.holomorphicStructureSheaf.stalkUniqueFactorizationMonoid` (`…/Complex/StructureSheaf/UniqueFactorization.lean`) are instances under the binders `ofManifold` has, and Mathlib's `UniqueFactorizationMonoid.instIsIntegrallyClosed` (`Mathlib/RingTheory/Polynomial/RationalRoot.lean`) is the last step, which the route gives in words only.

Elaborated against the pins: on the stalk of `holomorphicStructureSheaf I X` at `x`, `⟨inferInstance, inferInstance⟩` proves `IsDomain ∧ IsIntegrallyClosed`; on the stalk of `(ofManifold I X).obj.left`, instance search fails for both. So the clause is not empty: what an implementer still owes is the identification of the `ofManifold` stalk with the holomorphic stalk through the universe lift. The route and the *Needs:* line would be more exact if they named these three declarations and that step.

## C04 — Untouched text: the Summary (README line 50), the Lean bullet of the Conventions (line 189) and the C-1 bullet of the `Suggested.lean` docstring (line 44) say the pins have no complex analytic spaces

The Summary lists "analytic spaces" among objects "missing from the libraries"; the Conventions say the comparison targets need "complex analytic spaces … that are not available at the pins"; the docstring calls `ComplexAnalyticSpace` one of "the missing carriers". The pinned Tau Ceti has `TauCeti.ComplexAnalyticSpace` with nonreduced local models and `ofManifold`, which §C-1.6 itself cites. A supplier addition may not edit old lines, so this is for a separate pull request: an *In Tau Ceti:* line under §C-1.1 naming `TauCeti.ComplexAnalyticSpace`, and the three sentences corrected.

## N01 — The dependency record of §C-1.6 is coarser than its text

On the *Needs:* line, "ComplexKahlerGeometry K3 (§3.4: …)" cites a whole layer and puts the section used in a parenthesis; `ComplexKahlerGeometry §3.4` names the section directly. Layer C-1's `### Dependencies` paragraph does not name `TauCeti.ComplexAnalyticSpace.ofManifold` or Mathlib's `IsIntegrallyClosed`, which §C-1.6 uses; a supplier addition may append a sentence there.

## N02 — No Check separates "normal" from "smooth", and the definition has no locator

The node and the cusp are curves, and a curve is normal exactly when it is regular (Demailly, Ch. II, Corollary (7.7)), so the Checks would pass equally for "smooth". The quadric cone `xy = z²` in ℂ³ would tell the two apart: at 0 it is a hypersurface with singular locus {0} of codimension two, hence normal, and its embedding dimension 3 exceeds its dimension 2, hence not a manifold. The definition could cite Demailly, Ch. II, Definition (7.4), in the chapter that C0.6 already cites.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §C-1.6 definition, domain clause | dual numbers ℂ[ε]/(ε²) | non-zero-divisors = units, so total fraction ring = ring and integral closedness alone holds; ε ≠ 0, ε² = 0, so domain fails | the domain clause is needed and is stated | none |
| Check: node `xy = 0` | 0; (a, 0), a ≠ 0 | at 0: x, y ∉ (xy), x·y = 0; at (a, 0): y-coordinate ideal (xy) = (y) as x is a unit, stalk ℂ{x − a}, a DVR | not normal at 0, normal elsewhere: true | none |
| Check: cusp `y² = x³` | 0 | x ↦ t², y ↦ t³: t⁶ = t⁶, kernel the prime (y² − x³); (y/x)² = x³/x² = x; y/x ↦ t; ℂ{t², t³} has no series with t¹ term | domain, not integrally closed: true | none |
| Check: `Spec ℂ[ε]/(ε²)` analytified | the one point | stalk ℂ[ε]/(ε²) (agrees with the layer's first Example); ε nilpotent, nonzero | not normal: true | none |
| locality and invariance | open U ∋ x; open cover; isomorphism; ∅ | O_(U,x) ≅ O_(T,x) for an open immersion; every point lies in a normal open; ∅ normal vacuously | true | none |
| normal ⇒ reduced | converse on the node at 0 | domain has no nonzero nilpotent; node stalk reduced, not a domain | one direction only, as stated | none |
| manifold ⇒ normal | n = 0, 1, n; the pin | ℂ a field; ℂ{z} a DVR; ℂ{z₁..zₙ} a UFD, UFD ⇒ integrally closed; `inferInstance` closes the holomorphic stalk, fails on the `ofManifold` stalk | true; inputs at the pin | C03 |
| carrier of the manifold clause | README line 253 against the pinned `IsComplexAnalyticSpace` | both: full subcategory of `Over (Spec (ULift ℂ))`, local models V(J), J finitely generated, nilpotents kept | same category; not said | C02 |
| normal against smooth | quadric cone `xy = z²` at 0 | singular locus {0}, codimension 2, hypersurface: normal; embedding dimension 3 > 2: singular | notions differ; no Check shows it | N02 |
| consumer: RicciFlatManifoldsAndSpecialHolonomyDictionary §9.7 | bases ℙ¹, ℙⁿ | manifolds, so normal by the third bullet; its contract (line 1613) restates the definition with `TauCeti.ComplexAnalyticSpace` | provided, same definition | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C-1.6 | ComplexKahlerGeometry K3 (§3.4) | yes: `### 3.4 Local algebra, the Nullstellensatz, coherence and singular loci`, on main and unchanged at this head | yes: the analytic local rings are Noetherian factorial domains, finite-dimensional boundaryless models (Demailly II (2.10) cited there) | written as a layer with the section in parentheses: N01 |

Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §9.7 (Lagrangian fibration onto a normal complex space B), 3 clauses touching this change: B a complex analytic space → §C-1.1 / pinned `TauCeti.ComplexAnalyticSpace`; B normal → §C-1.6; a manifold base is normal → §C-1.6, third bullet.

Overlap check: read SingularHermitianMetricsAndL2Methods (main), ComplexKahlerGeometry (main and this head), EtaleCohomologyFoundations (main), and also BallQuotientsAndComplexHyperbolicLattices (main) and SeveralComplexVariablesDictionary (#8696), which speak of normal complex spaces; the one shared object is normality of complex spaces, owner §C-1.6 here. BallQuotients uses the notion and its two inherited contracts ask for other results (normality under analytification, Riemann extension on normal spaces), not this definition; #8696 defines only normal surface singularities and takes the same id for another section (C01). Neither Mathlib nor the pinned Tau Ceti defines normal complex spaces.

- Source locators: the changed passages carry none; for the wording comparison I read Demailly, Ch. II, Definition (7.4) (`demailly-agbook` line 5528), Examples (7.10) (line 5635) and Theorem (2.10) (line 3931). The 15 seeded targets lie in untouched C1.9, C5 and C6 text and none falls in the change.
- Library declarations opened at the pins: 6 in Tau Ceti (`IsComplexAnalyticSpace`, `ComplexAnalyticSpace`, `ComplexAnalyticSpace.ofManifold`, `holomorphicStructureSheaf.stalkIsDomain`, `stalkUniqueFactorizationMonoid`, `OpenPartialHomeomorph.uniqueFactorizationMonoid_holomorphicStalk`), 1 in Mathlib (`UniqueFactorizationMonoid.instIsIntegrallyClosed`).
- Cross-roadmap citations resolved: 1 from the new section; the consumer's 5 citations of §C-1.6; #8696's different §C-1.6.
- Automatic checks: all passed. Rerun: `depcheck: 159 roadmaps, 834 edges, 0 problem(s)`; `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with `lake env lean`; the only warnings are 10 `declaration uses sorry`. The change adds no Lean declaration, so no signature and no padding probe apply.
- Record: 31 insertions, 0 deletions; the 9 layers of the merge base are all present with their titles; no unit fingerprint changes; no list line and no contents line added; `metadata.toml` unchanged with `core = true`. The pull request's other changes lie in its own four folders.
- The pull request's text: its description names this folder as a supplier addition with a new section at the end of a layer, which is what the head shows; no remark.
- Filed text: none found.

Source independence: changed passages only; 5 passages (the definition, the locality bullet, the manifold route, the node Check, the cusp Check) compared with 1 source (Demailly Ch. II (7.4), (7.10), (2.10)), none shared beyond the forced phrase "integrally closed in its field of"; the changed passages cite no source, so no largest share; contents not compared, no layer being added, removed or reordered.

Research link: §C-1.6 defines the normal complex spaces that RicciFlatManifoldsAndSpecialHolonomyDictionary §9.7 takes as bases of Lagrangian fibrations and that BallQuotientsAndComplexHyperbolicLattices §7.1 proves Γ\𝔹ⁿ to be (Mok 2012, as cited there); the roadmap itself proves GAGA, Grothendieck's de Rham comparison and Artin's comparison. Rests on the READMEs and Demailly II §7.

Scope: mainstream mathematics — normal complex spaces are textbook material (Demailly, Complex Analytic and Differential Geometry, Ch. II (7.4), the author's open text, read). The roadmap's headlines rest on SGA 1 (Springer LNM 224, 1971), Artin (Publ. Math. IHÉS 36, 1969) and Deligne (Publ. Math. IHÉS 40, 1971), venues read on the cached texts.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
