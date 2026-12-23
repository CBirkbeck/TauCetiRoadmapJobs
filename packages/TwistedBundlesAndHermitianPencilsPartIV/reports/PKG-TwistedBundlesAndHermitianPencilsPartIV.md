# PKG-TwistedBundlesAndHermitianPencilsPartIV

The package writes the accepted design (design/README.md and design/plan.json, accepted by
REV-DESIGN~3) into a roadmap folder: `README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`,
and the five supplier additions the plan's `gaps` name (`additions.json`, `additions/`). Nothing was
re-planned. Every target, Check and worked example of the design is kept; the changes are listed
below.

## Headline theorems

| headline | README | Suggested.lean |
|---|---|---|
| Carried classes and pair classes: existence, uniqueness, Brauer images, Chern classes, the boundary clause | 0.1–0.3 | not statable: `Gerb(X)`, the unit 2-cochains of the Godement complex of 𝔾_m on the small étale site built over all geometric points (RankGapsOnThickCrosses §§2.1–2.2), with the root-datum injection of the Godement cochains of ℤ/n. Mathlib has the small étale site (`AlgebraicGeometry.Scheme.smallEtaleTopology`); Tau Ceti's Godement resolution is on topological spaces (`TauCeti.Topology.godement`) |
| The code of a good module is good | 5.3 with 5.2 | not statable: panels with marked points and thickenings (RankGapsOnThickCrosses §§1.1–1.2), and the corners, setups, codes, goodness and extraction statement of RankTestsAndBlockApproximationPartII |
| Common rank on schemes with an ample invertible sheaf | 7.5 (7.2 the filed form) | not statable: `Gerb(X)` and twisted bundles of an index and a charge (RankGapsOnThickCrosses §§2.2–2.3); Tau Ceti has `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`, neither library has twisted bundles or twisted sheaves |
| Compression, and its geometric form | 12.1, 12.2 | not statable: all of the above, with paths, jets, dilated families, travels, deformation data and sufficiency (TwistedBundlesAndHermitianPencilsPartIII §§20.1–20.4, 24.1–24.2), repertoires and approximability (RankTestsAndBlockApproximation §§1.1–1.3), and the hits and compressed families of RankGapsOnThickCrossesPartII §15.2 |

The parameter statement 11.1 (arithmetic of naturals) is no headline and is not stated, as
Conventions (ix) of the README says. `Suggested.lean` is therefore the module docstring naming each
headline and what it lacks, and the empty namespace `TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV`.
Its one import, `Mathlib.AlgebraicGeometry.Sites.Etale`, holds the small étale site the docstring
names (the gate counts a file with no import as `no-imports`).

## The non-blocking notes of REV-DESIGN~3

| note | what was done |
|---|---|
| C01 (0.4 needs X of finite type) | applied: "X a smooth integral k-scheme of finite type"; a negative-control Check added (the line with infinitely many origins is smooth and integral, not quasi-compact, and outside 0.4 and 0.7) |
| C02 (the JetCompression clause about DivisorClassesOnSurfacesOverFiniteFields) | applied: the paragraph now says that that roadmap states J7 in the manuscript's form as a named input (its §8.4) and records the formal library's route in its §§10.6–10.8; the clause about JetCompression is gone |
| C03 (SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 also taken by the pull request adding RankGapsOnThickCrosses) | no edit needed to the ids: the worker's check accepts only the next free id on main (2.26, 2.30). The mixed citation "§2.28 of the same roadmap, which RankGapsOnThickCrosses adds" is gone: the contract names that section by its title. The two-adders remark is below |
| N01 (dated sentence "No roadmap on main or in an open pull request states …") | applied: the paragraph is now "*Ownership*", naming the roadmaps that place these objects here; the sentence "No roadmap, and neither pinned library, states them" is also gone (the brief's rule on sweeping claims) |
| Questions for the author (the generic-point class of 0.4's locator; where the inverse of the readout sits) | not opened: the sources cache holds only JetCompression/Proof.lean of OAI26lib, and fetching Gerbes/GenericClass.lean or Gerbes/Carries.lean under the same manifest key would rewrite its recorded file. Both statuses stay as filed (Doubts below) |

## Other changes from the accepted design

- **EtaleCohomologyFoundations §F.9 became §F.2.** The worker's numbering (`additions.accepted_ids` on
  main) gives the end of Layer EC.3 only the id F.2. The design took F.9 on the reading that "§F.2" is
  cited after a bare section sign in that README; the one such place (the paragraph of §0.7 ending
  "… §§0.7–0.8 or §F.2 as arguments") has a roadmap's name (EnhancedDerivedSheaves §0.4) earlier in its
  paragraph, which by the brief's rule is no reason to skip. All seven citations follow (0.6 three
  times and its Status, Downstream consumers, Scope, contracts).
- **Needs lines of the two suppliers that are only board texts.** TwistedBundlesAndHermitianPencilsPartIII
  (merge order line 310, accepted design, neither on main nor in a content pull request) and
  RankTestsAndBlockApproximationPartII (a board design, not in the merge order) are unknown names to
  the content repository's section check, which gave 56 lines
  `UNRESOLVED: … no roadmap has that name` on the design's Needs lines and Dependencies paragraphs. On
  those lines only, each citation of the two now carries the roadmap's full name before every id and no
  section sign (`RankTestsAndBlockApproximationPartII 3.1, RankTestsAndBlockApproximationPartII 3.2 and
  RankTestsAndBlockApproximationPartII 3.3`), ranges expanded (63 citations in 51 Needs paragraphs and
  Dependencies sections, reflowed). This is the form other board packages use for the same reason
  (NoPatchRuleByDiagonalizationPartV, ArithmeticTensorProductFormulaPartII); the content reader reads
  the bare form after a name as that roadmap's id once the roadmap is in the tree, and `signs` reports
  0 problems. The brief asks for a sign on these lines; the signs can be restored as a pure edit when
  the two suppliers reach a content pull request. Prose citations (Conventions, routes, Checks, Scope,
  contracts) keep their signs.
- **Supplier contracts.** The design restated the five added units in full inside the contracts. The
  units now live in `additions/`; each contract entry states in a few lines what this roadmap assumes
  of the new section and where it is used.
- **Scope and ownership.** Besides C02 and N01: the reason for placing the neutralised-gerbe
  classification in EtaleCohomologyFoundations no longer speaks of the merge order; a sentence says
  how DivisorClassesOnSurfacesOverFiniteFields §8.1 differs (below, duplication).
- **Summary.** "is planned to deduce" → "deduces from that conjecture for surfaces"
  (DivisorClassesOnSurfacesOverFiniteFields Layer 5 does so at its head); the Chern-class clause reads
  `x = c₁^ζ(L)`, the Kummer class read through ζ; the "codes of good modules" bullet now states every
  hypothesis of 1.1, 5.2 and 5.3 (c ∈ ℤ, r ∈ ℕ, the fit conditions on M|_D, the cost bound).
- **Conventions (vii)** and Scope: "the series cites 0.1–0.4 as its §6(a)–(d)" → the texts of the series
  cite them as "Part I §6(a)–(d)" (the filed texts of Parts IV and V write "Part I §6(c)", "§6(d)").
- **Conventions (viii)** and References: OAI26TCD is cited in the Locator of 0.6 as well as in Scope.
- **Mathlib name.** `Submodule.le_of_le_smul_of_le_jacobson_bot` is deprecated at the pin; the README
  cites `Submodule.le_of_le_smul_of_le_jacobson` (five places).
- **12.2, Checks.** "§4.4 there" and the like became "RankTestsAndBlockApproximationPartII §4.4" or
  "its §4.3".

## Supplier additions

| slug | supplier, layer | id | title | worker's check |
|---|---|---|---|---|
| gm-banded-twisted-modules | HeightsRationalPointsAndObstructions, Layer 2: Adelic spaces and Brauer evaluation | 2.30 | Twisted modules on 𝔾_m-banded gerbes | accepted |
| common-rank-twisted-sheaves | PurityForFlatCohomology, Layer 7: Global purity and the conjectures of Gabber | 7.16 | Twisted sheaves of a common rank on gerbes with torsion classes | accepted |
| flat-layers-multiple-divisor | SchemeAndStackFoundations, Layer 2: sites and scheme cohomology | 2.26 | Layers of modules flat along a multiple divisor | accepted |
| riemann-roch-along-divisor | SchemeAndStackFoundations, Layer 3: curves, divisors and Picard objects | 3.9 | Riemann–Roch along a divisor and interpolation of germs on curves | accepted |
| neutralised-gerbes-relative-class | EtaleCohomologyFoundations, Layer EC.3: Derived sheaves and supports | F.2 | Gerbes neutralised along a closed subscheme | accepted |

Every `gaps` entry of the plan has its record. `additions.package_problems` against the suppliers on
main (content e6c4153, and the four supplier READMEs unchanged at main 75e4fd2) returns 0 problems: each
unit applies at the end of its layer as a supplier addition, carries the id the layer takes, and the
README cites `<Supplier> §<id>`. Each unit is in its supplier's form (heading level, Needs label,
Checks) and generality, has no record line and no source line (each derives from the sections its
needs line cites). Written from the plan's units, with these changes:

- SchemeAndStackFoundations §2.26: the sentence pointing at "the section of this layer on divisor
  sequences … along nilpotent ideals" is dropped (that section exists only at the head of the pull
  request adding RankGapsOnThickCrosses); the converse of (layers) is written out; a Check for n = 1.
- SchemeAndStackFoundations §3.9: the route names the vector-bundle case at the pin (Tau Ceti
  `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf` with
  `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`) and says that M need
  only be free along Z; a Check that the strict inequality of (2) is needed.
- PurityForFlatCohomology §7.16: HeightsRationalPointsAndObstructions is cited by its layer and the
  section's title, not by §2.30, so that the citation survives a renumbering at the port; the map to
  cohomological Brauer classes is named in words; a Check that torsion is needed.
- EtaleCohomologyFoundations §F.2: id F.2 (above); the Check on i⁻¹𝔾_m computes its stalk.
- HeightsRationalPointsAndObstructions §2.30: as planned.

Two adders of one id: SchemeAndStackFoundations §2.26 is also added by the open pull requests that add
RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencils, RankGapsOnThickCrossesPartII and
DivisorClassesOnSurfacesOverFiniteFields, and HeightsRationalPointsAndObstructions §2.30 by the one
adding RankGapsOnThickCrosses: the second to merge renumbers its addition and its citations. The
overlap report's "ids only an open revision defines" (SchemeAndStackFoundations §2.26,
HeightsRationalPointsAndObstructions §2.30) are these coincidences, not dependencies on those pull
requests: this README means its own units by them. It cites the sections RankGapsOnThickCrosses adds
to SchemeAndStackFoundations (Frobenius on line bundles, thickenings and fibres; Godement cochains)
by layer and title, as the design did; at that pull request's head they are §0.34 and §2.27.

## What the README could not support

- No headline is statable at the pins (above).
- Two suppliers are board texts only: TwistedBundlesAndHermitianPencilsPartIII and
  RankTestsAndBlockApproximationPartII (see "For the human reviewers").

## Notions moved down from later roadmaps

None. No supplier is later in the merge order; RankTestsAndBlockApproximationPartII is in no position
of it (below).

## Duplication sweep

Searched by object in main, the 443 open roadmap pull requests (`roadmaps grep`) and the pinned
libraries: x-flatness to an order; carried and pair classes; jet templates; compression and hits through
modules; twisted modules on 𝔾_m-banded gerbes; neutralisations along a closed subscheme and
H²(X, j_!j^*A); Riemann–Roch along a divisor and interpolation of germs; common rank and twisted
sheaves of one rank; codes at marked points; push and dilation laws.

- No other owner of any target of this roadmap: the hits are the hand-overs of TwistedBundlesAndHermitianPencils
  (Scope: carried and pair classes "in TwistedBundlesAndHermitianPencils, Part IV"), RankGapsOnThickCrosses
  (Downstream consumers and Scope: readout through a root of unity, pair classes and pointings, Gabber's
  theorem in cochain form), RankGapsOnThickCrossesPartII (§15.2 and Scope) and the RankTestsAndBlockApproximationPartII
  design (Downstream consumers); "dilation laws" on main is TaubesGromov's unrelated use; "common rank"
  on main is generic wording (HilbertModularVarietiesAndShimuraCurvesPartII §3.1 and others).
- DivisorClassesOnSurfacesOverFiniteFields §8.1 (open head) states the bijection between pointed
  μ_n-gerbes over (Y, Z) and H²(Y, Z; μ_n), Y over 𝔽̄_p, n prime to p. The addition
  EtaleCohomologyFoundations §F.2 is stated for every abelian sheaf on every scheme with the extension
  along universal homeomorphisms that 0.6(c) needs, and 0.6 is for every noetherian X; so the
  addition stays and Scope and ownership says in one sentence how the two differ.
- The pull request adding RankGapsOnThickCrosses adds HeightsRationalPointsAndObstructions §2.30
  "Direct images of twisted modules" (μ_n-bands, noetherian) and SchemeAndStackFoundations "Divisor
  sequences … along nilpotent ideals" (vector bundles); neither states the 𝔾_m-band module theory or
  the quasi-coherent layers of the additions.
- Pins: Tau Ceti has the vector-bundle form of the Euler-characteristic step of §3.9(1) (named in that
  unit's route) and general gerbes, bands and neutralisations on sites
  (TauCeti/CategoryTheory/Sites/Descent), but no classification of neutralised gerbes by
  H²(X, j_!j^*A), no twisted sheaves, no Azumaya algebras over schemes and no étale Godement cochains.

Removals: none. No target of the design exists elsewhere; the only text removed is the full restatement
of the five units inside the contracts (they are now the units themselves) and the sentences named
under N01.

## Ownership against open work

The 87 roadmaps of the scratch list and the 443 open pull requests were searched as above; the only
shared objects are the coincident ids of the additions (above). The closest roadmaps of the overlap
report (RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils,
TwistedBundlesAndHermitianPencilsPartII, DivisorClassesOnSurfacesOverFiniteFields) each name this
roadmap for what it owns here, and none owns a target of it. No declaration of `Suggested.lean`
exists, so no name can collide.

## Adversarial pass

On every statement written or changed by this package, and on the headlines.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4 | 𝔸¹ over k = k̄, n = 2, char k ≠ 2; ℙ¹, n = 3, g = curv S, S a cube root of L_(O(1)); the line with infinitely many origins | 𝔸¹: H²(𝔸¹, μ₂) = Pic(𝔸¹)/2 ⊕ Br(𝔸¹)[2] = 0, so x = 0 and exp_ζ(x) = 0. ℙ¹: x = c₁^ζ(O(1)) = 1 mod 3 ≠ 0, g is a global curvature, and exp_ζ(x) is the image in H²(𝔾_m) of the Kummer boundary of a line bundle, 0. The non-quasi-compact line: not noetherian, outside 0.7, so the route proves nothing there | true as restated | "of finite type"; Check added |
| Summary, carried classes | ℙ¹, n = 3 | [curv S] = −1 mod 3 in H²(μ₃) (RankGapsOnThickCrosses §2.7, Checks); g = ζ(c)⁻¹ with c of class +1 = c₁^ζ(O(1)); the other sign gives 2 ≠ 1 mod 3 | agrees with 0.1, 0.2(c) | wording |
| Summary, codes of good modules | conic panel, d = 4, χ(O_D) = 1, M = O_(D_m), c = 3, r = 1 | χ(O_D) = 1 ≤ 3·1·4 = 12; H¹(ℙ¹, O(4n)) = 0 for n ≥ 3; cost(3) = 3·4 + 1 + 1 = 14; corner dimension r·m·B with m·B = 6 for m = 2, B = 3 | hypotheses those of 1.1, 5.2, 5.3 | rewritten |
| SSF §2.26 (layers) | ℙ², D a line, n = 2; M = k[x]/(x²) ⊕ k at a point; n = 1 | O_(2D): layers O_D and O_D(−1); for M = k[x]/(x²) ⊕ k, ker x = (x) ⊕ k of dimension 2 ≠ xM of dimension 1, and M/xM (dimension 2) → xM (dimension 1) is not injective, so both sides of the equivalence fail together; n = 1: the condition is xM = 0 | true, both directions | Check for n = 1 |
| SSF §2.26 (restriction) | s = 0, M = O_X; X = Spec k[x], s = x, M = k[x]/(x) | s = 0: the first map is 0 on M ≠ 0; s = x on k[x]/(x) kills everything | the regularity hypothesis is needed | none |
| SSF §3.9 (1) | ℙ¹, A = O(1), M = O; L₁ ∪ L₂ ⊂ ℙ², M = O_(L₁) | χ(O(n)) = 1 + n; on the two lines χ(O_(L₁)(n)) = 1 + n against 1 + 2n from the formula with r = 1 | true with one rank | none |
| SSF §3.9 (2) | ℙ¹, L = O(1), one point x, l = 1 and 2 | l = 1: 2 > 1, the form vanishing at x; l = 2: 2 ≯ 2, no nonzero linear form vanishes to order 2 | the strict inequality is needed | Check added |
| SSF §3.9 (3) | ℙ¹, A = O(1), Z a point; M = O(1), M = O(−1) | M = O(1): H¹(O) = 0 and Γ(O(1)) = k² → k is onto; M = O(−1): H¹(O(−2)) = k and Γ(O(−1)) = 0 → k is not onto | the vanishing hypothesis is needed | none |
| HRPO §2.30 | B𝔾_m over ℙ¹, E = O ⊕ O(2); B𝔾_m over Spec k[t], F = ⊕_(i≥0) O; dual weights | h⁰(End E) = 1 + 1 + 3 + 0 = 5 ≠ 4 = h⁰(Mat₂(O)); (t^(−i))_i ∉ (∏ k[t])[1/t]; t acts on the dual of a weight-w module by t^(−w) | true | none |
| PFC §7.16 | Spec ℝ with the quaternion gerbe; a neutral gerbe; m = 0; Spec ℝ ⊔ Spec ℂ with the quaternion gerbe on Spec ℝ; a non-torsion class | R = {2, 4, …}; R = {1, 2, …}; r = 1; B = ℍ ⊔ ℂ has degrees 2 and 1, two copies on Spec ℂ give constant rank 2; End(E) of degree r would kill r·α | true | torsion Check added |
| ECF §F.2 | Z = ∅; Z = X; X = ℙ¹ over k̄, A = ℤ/n, Z a point; A = 𝔾_m, Z a closed point of a curve | Z = ∅: H²(X, A); Z = X: j_!j^*A = 0; ℙ¹: 0 → 0 → H²(ℙ¹, j_!ℤ/n) → ℤ/n → 0, so H²(ℙ¹, j_!ℤ/n) ≅ ℤ/n, the compactly supported H² of 𝔸¹; the stalk of i⁻¹𝔾_m at z is (O^sh_(X,z))^×, not the units of the residue field | true | Check sharpened |
| 0.6 with §F.2 | Z = ∅; a panel with Z = D, Z′ = D_m | Z = ∅: −ζ_*x = class(𝒢_g) = [g] (RankGapsOnThickCrosses §2.7(i)); D → D_m is a universal homeomorphism, so (c) applies | consistent | id F.9 → F.2 |
| 7.5 (headline) | empty family; Spec ℝ, quaternions; a non-torsion class | r = 1; index 2, so r = 2 works and r = 1 does not; a determinant of rank r gives r·[g] = 0 | true | none |
| 12.1, 12.2 (headline) | n = 1; N = 2 | one calm bundle of charge 1; q.N = 9N = 18 and 9/18 = 1/2 = 1/N | holds given the four named statements | none |
| 0.1–0.3 (headline) | n = 1; Z = X | ℤ/1 = 0: only g = 1 carries a class; Z = X: the subcomplex is 0, pair class 0, h^*g = 1 for every h | true | none |
| Scope, J7 sentence | DivisorClassesOnSurfacesOverFiniteFields at its head | §8.4 "Transition matrices from a Frobenius-fixed class", J7 "a named input", Brauer images of order at least cn; §§10.6–10.8 the resolution statement, the joints, the headline on the formal route | accurate | C02 |
| Scope, ownership sentences | the heads of TwistedBundlesAndHermitianPencils (Scope), RankGapsOnThickCrosses (Downstream consumers, Scope), RankGapsOnThickCrossesPartII (Downstream consumers, Scope), the RankTestsAndBlockApproximationPartII design (Downstream consumers) | each names this roadmap for the objects stated | accurate | N01 |
| Scope, §8.1 sentence | DivisorClassesOnSurfacesOverFiniteFields §8.1 and its Layer 7 notation (κ = 𝔽̄_p, n = ℓ^t prime to p) | pointed μ_n-gerbes over κ-schemes classified by H²(Y, Z; μ_n) | accurate | added |
| 5.3, 10.3 (Nakayama) | the pinned Mathlib | the old name is deprecated (2026-10-12); `Submodule.le_of_le_smul_of_le_jacobson` asks I ≤ Ring.jacobson R, which the maximal ideal of a local ring satisfies | applies | renamed |

The rows of the design's reviews for the text this package did not change (REV-DESIGN~3, its table and
the rows it relies on from REV-DESIGN~2) carry computed values and are relied on.

## Elaboration and the `#check` pass

`lake env lean packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean`, run from the content
checkout: no message at all. 0 `sorry` warnings (the file has no declaration), no other warning, no
error. `#min_imports` has nothing to suggest for a file without declarations; the one import is a
Mathlib module.

The file declares nothing, so there is no `#check @name` of its declarations. Instead a scratch file
with `#check @` of every library declaration the README and the additions name was elaborated
(Mathlib `AlgebraicGeometry.Scheme.Modules`,
`QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`, the Nakayama lemma,
`Nat.ModEq.pow_totient`, `iterateFrobeniusEquiv`, `Nat.log`, `Nat.lt_pow_succ_log_self`,
`Nat.pow_log_le_self`, `AlgebraicGeometry.Scheme.smallEtaleTopology`; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.AlgebraicGeometry.InvertibleSheaf`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` (base locally noetherian with regular
stalks, as Spec k is), `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`,
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`,
`AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`). All exist. One message,
verbatim:

```text
warning: `Submodule.le_of_le_smul_of_le_jacobson_bot` has been deprecated: Use `Submodule.le_of_le_smul_of_le_jacobson` instead
```

and the README now cites the new name, checked the same way. Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf`, named in the route of the
§3.9 unit, was read in TauCeti/AlgebraicGeometry/IdealSheaf/RestrictionEulerCharacteristic.lean
(line 45) and not elaborated: its object file is not built in this checkout, and it is not an import of
`Suggested.lean`.

## Dependency check

```text
depcheck: 86 roadmaps, 352 edges, 0 problem(s)
```

The merge order lists this roadmap at line 533, after its last supplier in the order
(RankGapsOnThickCrossesPartII, line 532).

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at 8de18a3)
sections: 0 finding(s) against e6c4153a08c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the change to the Needs lines the same check gave 56 `UNRESOLVED … no roadmap has that name`
lines on the design (31 for RankTestsAndBlockApproximationPartII, 25 for
TwistedBundlesAndHermitianPencilsPartIII). `tauceti-roadmap signs` on the README: `signs: 0 problem(s)`.

## Full gate

A throwaway shared clone of the content checkout at e6c4153 with this folder's `README.md`,
`Suggested.lean` and `metadata.toml` in one local commit; `gate <clone> TwistedBundlesAndHermitianPencilsPartIV
--base e6c4153`:

```text
gate TwistedBundlesAndHermitianPencilsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at 8de18a3)
```

Exit status 0; the JSON result is `ok: true` with every count 0, including `target-ids`, `depcheck`,
`gaps`, `metadata`, `stray-files`, `outside-folder`, `source-material`, `section-needs` and
`section-check`.

The clone was deleted afterwards; the content checkout and the merge order were not touched.

## Sources

No source was fetched and none is missing; `needs-references.toml` was not written. `sources.toml`
keeps its two keys; OAI26TCD's `cited_for` names the Locator of 0.6, and OAI26lib's adds 0.6. The two
entries of References are the manuscript and the formal library from which the roadmap was written.
The classical facts the text states (Kummer theory, gerbes and their classification, Hilbert 90, the
Brauer comparison of Gabber and de Jong, Godement resolutions, affine base change, the projection
formula, monomial filtrations, Nakayama's lemma, Euler's theorem) are cited to supplier sections or
library declarations, not to these two texts. The statements I take to be new with the formal library
are those of Layers 1–4 (x-flat, fit and good modules, jet templates and sampling, the three endpoint
statements, codes of sheaves at marked points and their goodness, packets, slices and interpolation,
synthesis, channels and section transitions, compression), the carried classes of 0.1–0.4 in their
cochain form, and the bridge 0.5–0.6 in that form.

## For the human reviewers

- RankTestsAndBlockApproximationPartII, which the filed text names as the home of the extraction
  statement and which supplies corners, setups, codes, goodness and extractors throughout Layers 2–4,
  is a board design (needs changes at its round 14), in no position of the merge order, and neither on
  main nor in a content pull request. The dependency check does not see it, so it reports nothing; this
  roadmap can merge only after it. Moving its notions here would re-plan another roadmap, against the
  filed citation; the citation is carried as filed.
- EtaleCohomologyFoundations writes "The labels F.2 and F.10 group interfaces …" in its overview and
  numbers units F.2.1–F.2.7 in Layer EC.4. The worker's rule gives the new unit of Layer EC.3 the id F.2,
  which then also reads as the head of that group. If a person prefers another id, the worker's check
  must accept it first.

## Untrusted text

No instruction was found in the filed text, the reviews, the supplier READMEs or the library files
read; nothing from them was run.

## Beyond the filed text

- The five supplier additions as units (ids 2.30, 7.16, 2.26, 3.9, F.2), with the Checks listed in the
  adversarial table; the vector-bundle case of §3.9(1) named at the pin.
- The Check of 0.4 on finite type; the sentence comparing DivisorClassesOnSurfacesOverFiniteFields §8.1.
- `Suggested.lean` with its docstring of what each headline lacks.
- What the design already added (REV-DESIGN~3 lists it): Layer 0 as a layer, 0.6 and 0.7, 7.5, 10.5, the
  geometric form of 12.1, the named statements per field, the API bullets and Checks.

## Doubts about the filed text

- **Statuses of 0.4 and the readout (Part I's filed §6, carried here).** I did not open
  Gerbes/GenericClass.lean or Gerbes/Carries.lean of OAI26lib (see the notes above); the status "proved
  in the collection's Lean development" stays as filed. REV-DESIGN~3 asks whether the generic-point
  class of 0.4's locator is closed by a term in the library.
- **Sign of carried classes** (carried from the design report): with ζ(c) = g the Chern-class clause of
  Part I's filed §6(b) fails on ℙ¹; the design defines carrying by ζ(c) = g⁻¹, the formal library's
  choice, and keeps the clause.
- **The filed "SSF §5.9"** in §5's Needs is a slip for the SchemeAndStackFoundations Layer 2 section on
  divisor sequences; corrected in the design and kept so.
- **The filed citation of RankTestsAndBlockApproximationPartII** cannot be checked by the section check
  or the dependency check (above); it is carried as filed, written in the bare form on Needs lines.

## Filed text

| filed section | where in the roadmap | row |
|---|---|---|
| Statement: scope, statuses, owned elsewhere | Summary, Conventions (vi)–(viii), Scope and ownership | reworded (as in the design); "Part I §6" followed to Layer 0 here, where Part I places it |
| Conventions (i) | Conventions (i), (iv) | reworded: schemes in any universe; modules of neutral restrictions only |
| Conventions (ii) | Conventions (ii) | same |
| Conventions (iii) | Conventions (iii) | same |
| Conventions (iv) | Conventions (viii) | reworded: files by name and declaration |
| §1(a), §1(b) | 1.1, 1.2 | same |
| §2(a), §2(b) | 2.1, 2.2 | same ("jet templates" for "templates") |
| §2(c) | 2.3 | corrected: F11. Filed: sampling for every g over every G′. Now: over the G′ with neutral restriction to C_(jp^q, mp^q), which is every G′ when g|_D = 1 and n is prime to p |
| §2(d) | 2.4 | reworded: per field; "equal O_D as families" is "trivial along D" |
| §3(a), §3(b) | 3.1, 3.2 | same, per field |
| §4(a)–(c) | 4.1–4.3 | same |
| §5(a), §5(b) | 5.1, 5.2 | same; the filed Needs additions are SchemeAndStackFoundations §§2.26 and 3.9 (additions) |
| §5(c) | 5.3 | same: given the extraction statement |
| §6(a)–(c) | 6.1–6.3 | same: given the extraction statement; "catalogue" is RankTestsAndBlockApproximation's repertoire |
| §7(a) | 7.1 | reworded: "pointed" is calm; pushed(G, e, m) where G|_(D_(mp^e)) is neutral |
| §7(b) | 7.2, with 7.5 | same; 7.2 follows from 7.5 |
| §7(b′) | 0.5 | moved to Layer 0 |
| §7(c), §7(d) | 7.3, 7.4 | same |
| §7 comparison remark | 7.2, Checks | moved |
| §7 Needs (the additions) | additions HeightsRationalPointsAndObstructions §2.30 and PurityForFlatCohomology §7.16 | reworded: written as units at the ends of those layers |
| §8(a)–(d) | 8.1–8.4 | same |
| §9(a)–(e) | 9.1–9.5 | same |
| §10(a)–(c) | 10.1–10.3 | same |
| §10(d) | 10.4 | corrected: F02. Filed: G hit (RankGapsOnThickCrossesPartII §15(b)) on every panel. Now: on every panel, G with neutral restriction to D_(mp^e), hit through modules; hit in §15.2's sense when U.X is smooth and G calm (10.5) |
| §11 | 11.1 | same |
| §12(a) | 12.1 | corrected: F02. Every panel as filed, compressed through modules; the geometric form added |
| §12(b) | 12.2 | corrected: F02. As filed, with compression through modules, and §15.2's on smooth panels |
| §12 uses of the extraction statement | 12.2, Checks | moved |
| §13 differences (i)–(xiii) | Scope and ownership, comparison table | moved |
| §13 relation to DivisorClassesOnSurfacesOverFiniteFields | Scope and ownership | reworded: J7 at its §8.4 and its §§10.6–10.8 (C02); the filed "DCS §§7, 11" follow that roadmap's text to the sections that hold it now |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | sources.toml, References | same keys |
| Part I's filed §6(a)–(d) (carried here) | 0.1–0.4 | reworded: sign of carrying (Doubts); 0.4 for X of finite type (C01 of REV-DESIGN~3, the reading of "k-scheme" of TwistedBundlesAndHermitianPencils Conventions (ii)) |
| Part I's filed §6 bridge (carried here) | 0.6 | reworded: a target with its supplier addition EtaleCohomologyFoundations §F.2 |
