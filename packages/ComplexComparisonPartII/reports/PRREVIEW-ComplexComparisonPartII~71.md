# Review of ComplexComparisonPartII (pull request #9035 at e8a1c23)
**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed in §C-1.6 (normal complex spaces) since `4113bca`. The change names Tau Ceti's category of complex analytic spaces in the definition and rewrites the route of "a complex manifold is normal" through declarations at the pins; I opened each of the seven declarations it names and elaborated the whole route against the pinned libraries, where it closes as written. There is no finding: accepted, with one small correction on text this pull request did not write and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the Summary (`README.md` line 50), the Lean bullet of the Conventions (line 192) and the C-1 bullet of the `Suggested.lean` docstring (line 45) say the pins have no complex analytic spaces

The Summary lists analytic spaces among objects "missing from the libraries"; the Conventions say the comparison targets need complex analytic spaces "that are not available at the pins"; the docstring calls `ComplexAnalyticSpace` one of "the missing carriers". The pinned Tau Ceti has `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`) with nonreduced local models and `ofManifold`, and §C-1.6 now says so in its first sentence, so the README disagrees with itself on this point. This pull request did not write those three sentences and a supplier addition may not edit old lines: it is for a separate pull request, which would add an *In Tau Ceti:* line under §C-1.1 naming `TauCeti.ComplexAnalyticSpace` and correct the three sentences.

## N01 — The dependency record of §C-1.6 is coarser than its text

On the *Needs:* line (line 494), "ComplexKahlerGeometry K3 (§3.4: …)" cites a layer and puts the section used in a parenthesis; `ComplexKahlerGeometry §3.4` names the section directly. Layer C-1's `### Dependencies` paragraph (line 519) names none of the Tau Ceti and Mathlib declarations §C-1.6 now lists (`TauCeti.ComplexAnalyticSpace.ofManifold`, the two stalk instances, `uliftStalkRingEquiv`, `IsIntegrallyClosed`); a supplier addition may append a sentence there.

## N02 — No Check separates "normal" from "smooth", and the definition has no locator

The node and the cusp are curves, and a curve is normal exactly when it is regular (Demailly, Ch. II, Corollary (7.7)), so the three Checks would pass equally for "smooth". The quadric cone `xy = z²` in ℂ³ tells the two apart: at 0 it is a hypersurface with singular locus {0} of codimension two, hence normal, and its embedding dimension 3 exceeds its dimension 2, hence not a manifold. The definition could cite Demailly, Ch. II, Definition (7.4).

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report, of `4113bca`, had no finding (no R01). Its other remarks: C01 there is deferred (D01); C02 (the two categories not identified) and C03 (the pinned inputs not named) are repaired by the changed passage; C04, N01 and N02 are not repaired and are written again above as C01, N01 and N02.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §C-1.6, manifold ⇒ normal, new route | the route elaborated at the pins for `ofManifold.{u} I X`, stalk at `ULift.up x`; n = 0, 1 by hand | holomorphic stalk: `IsDomain` by instance, `IsIntegrallyClosed` by `UniqueFactorizationMonoid.instIsIntegrallyClosed`; transported along `uliftStalkRingEquiv` by `MulEquiv.isDomain` and `IsIntegrallyClosed.of_equiv`: no error. ℂ a field, ℂ{z} a DVR | true; route closes as written | none |
| §C-1.6 definition, carrier clause | pinned `ComplexAnalyticSpace.ofManifold` | `(ofManifold I X).obj = toOver I X`, whose `.left` is `(locallyRingedSpace I X).ulift` by `toOver_left`, so "the lift of x" is `ULift.up x` | the sentence "Tau Ceti realises as `TauCeti.ComplexAnalyticSpace`" matches the pin | none |
| direction of the two transports | `e : stalk(ulift) ≃+* stalk` | `MulEquiv.isDomain` moves `IsDomain` from codomain to domain: uses `e`; `of_equiv` moves from domain to codomain: uses `e.symm` | both directions available | none |
| consumer: RicciFlatManifoldsAndSpecialHolonomyDictionary §9.7 and its contract | its five citations of §C-1.6 | each cites "normal complex spaces" on `TauCeti.ComplexAnalyticSpace`, the carrier §C-1.6 now names | consistent | none |

The rows for the untouched statements (the definition's domain clause, the three Checks, locality, normal ⇒ reduced) stand as in the previous review, of `4113bca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C-1.6 | ComplexKahlerGeometry K3 (§3.4) | yes: `### 3.4 Local algebra, the Nullstellensatz, coherence and singular loci`, at this head | yes: the analytic local rings are Noetherian and factorial domains (Demailly II (2.7), (2.10) cited there) | layer with the section in parentheses: N01 |

Overlap check: read SingularHermitianMetricsAndL2Methods (main), ComplexKahlerGeometry (main and this head), EtaleCohomologyFoundations (main), and SeveralComplexVariablesDictionary (#8696); the one shared object is the id §C-1.6, which #8696 also adds for another section (D01); normality of complex spaces has the single owner §C-1.6 here.

- Source locators: the changed passages carry none; the 15 seeded targets lie in untouched text (C1.9, C5, C6) and none falls in the change.
- Library declarations opened at the pins: 4 in Tau Ceti (`TauCeti.holomorphicStructureSheaf.stalkIsDomain` in `…/Complex/StructureSheaf/Domain.lean`, `stalkUniqueFactorizationMonoid` in `…/StructureSheaf/UniqueFactorization.lean`, `AlgebraicGeometry.LocallyRingedSpace.uliftStalkRingEquiv` in `TauCeti/Geometry/RingedSpace/LocallyRingedSpace/ULift.lean`, `TauCeti.ComplexAnalyticSpace.ofManifold` with `toOver_left` in `TauCeti/Geometry/ComplexAnalyticSpace/Manifold.lean`), 3 in Mathlib (`UniqueFactorizationMonoid.instIsIntegrallyClosed` in `Mathlib/RingTheory/Polynomial/RationalRoot.lean`, `MulEquiv.isDomain` in `Mathlib/Algebra/Ring/Equiv.lean`, `IsIntegrallyClosed.of_equiv` in `Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean`). All seven exist under the names the README writes.
- Cross-roadmap citations resolved: 1 from the changed section; the consumer's 5 citations of §C-1.6.
- Automatic checks: all passed. Rerun: `depcheck: 168 roadmaps, 952 edges, 0 problem(s)`; `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with `lake env lean`; the only warnings are 10 `declaration uses sorry`. The change touches no Lean declaration, so no padding probe applies.
- Record: against the merge base the folder gains 40 lines and loses none; the 9 layers are present with their titles; no unit fingerprint changes; `metadata.toml` unchanged with `core = true`; nothing changes outside the pull request's own five folders and its fingerprint record.
- The pull request's text: the title names the roadmap the pull request adds; the description lists this folder among the supplier additions, "new sections at the end of a layer, cited from this roadmap", which is what the head shows (one section, §C-1.6, 40 lines added, none removed). No sentence is contradicted and no change to this folder is left unstated.
- Filed text: none found.

Source independence: changed passages only; 2 passages (the first sentence of the definition, the manifold route) compared with 1 source (Demailly Ch. II (7.4), (2.10)), none shared; the changed passages cite no source, so no largest share; contents not compared, no layer being added, removed or reordered.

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
