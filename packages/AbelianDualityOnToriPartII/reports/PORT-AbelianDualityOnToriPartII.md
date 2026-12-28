# PORT-AbelianDualityOnToriPartII

- Branch: `roadmap/abelian-duality-on-tori-part-ii`
- Head commit: `0cf6c37` ("AbelianDualityOnToriPartII: roadmap (README, Suggested.lean, metadata)"), on top of
  `3ea2d26` (the supplier addition SchemeAndStackFoundations §3.9, made by the worker before the port).
- Files: `TauCetiRoadmap/AbelianDualityOnToriPartII/{README.md,Suggested.lean,metadata.toml}`. Nothing else
  changed.

## Build

`lake build TauCetiRoadmap.AbelianDualityOnToriPartII.Suggested`:

    Build completed successfully (5472 jobs).

6 warnings, all `declaration uses 'sorry'` (lines 76, 82, 88, 95, 114, 121); no other warning.

## Gate

    gate AbelianDualityOnToriPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 161 roadmaps, 1045 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The merge order lists AbelianDualityOnTori at line 563 and this roadmap at
line 565.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`origin/main` moved on to `83e3e2c` during the port, with eight unrelated commits. None of them touches
SchemeAndStackFoundations, JacobianChallenge or AbelianSchemesAndArithmeticModuli. The worker rebases.

## Draft pull request body

This roadmap serves the finiteness of the Tate–Shafarevich group, with the rank and leading-coefficient
formula of Birch and Swinnerton-Dyer, for abelian varieties over global function fields.
DivisorClassesOnSurfacesOverFiniteFields states that result given named inputs. One of those inputs (the
formula follows once one primary part of `Ш` is finite) has a formal route through a duality for abelian
schemes over the torus `U_p = Spec 𝔽_p[T, T⁻¹]`. FunctionFieldLeadingTermsPartII applies that duality, and
AbelianDualityOnTori (Part I) states it and proves it at every prime `ℓ ≠ p`. This Part II proves it at the
characteristic and so closes it. It builds the following:

- *laws* on the torus: maps of étale sheaves between groups over `U_p`, each given by one formula on points
  over local rings that carry a unit `p`-basis;
- residue duality on the torus for every commutative coefficient ring `R`: `(R((T)) × R((T)))/R[T, T⁻¹]` is
  identified with the full `R`-linear dual of `R[T, T⁻¹]` through residues of `dT/T` at `0` and `∞`, and over
  `𝔽_p` the Cartier map `π − 1` is the transpose of `z ↦ z^p − z`;
- the residue character: the two boundaries of the logarithmic Cartier sequence followed by a rich trace,
  which makes `HC¹(𝔾_a^m)` dual to `𝔽_p[T, T⁻¹]^m`;
- the Verschiebung and Frobenius sequences of a dual pair, and the transposition of the twisted Cartier
  operator;
- the loom formula, which identifies the pairing `cap` on boundaries with minus the residue character;
- the two watches whose composite is the test at `p`;
- the duality theorem, both in the formal library's form with its fourteen class hypotheses and with no
  class hypothesis.

Residue duality on the torus is the part stated in `Suggested.lean`. The pull request also adds one section
to a supplier, SchemeAndStackFoundations §3.9: residue duality for the completed cohomology with supports
of a vector bundle on an affine curve.

## Roadmaps this one depends on that are still pull requests

- NeronModelsAndHeights (open pull request): §1.1(a) and §1.1(b), the end maps and the line with its torus.
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open pull request): §1.2, the étale sheaf of points of
  a commutative group scheme. Through its supplier addition to SchemeAndStackFoundations Layer 2 it also
  provides the section on torsion of cohomology above the non-torsion locus, which gives (RE) and which the
  README cites by title.
- RankGapsOnThickCrosses (open pull request): its supplier addition to SchemeAndStackFoundations Layer 2,
  the section on Godement cochains on the small étale site, cited by title. That pull request numbers it
  §2.28. DivisorClassesOnSurfacesOverFiniteFieldsPartIII also numbers its own addition §2.28, which is why
  both are cited by title.
- Accepted board designs that are not yet pull requests, all earlier in the merge order:
  AbelianDualityOnTori, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
  CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII.
- On main: SchemeAndStackFoundations (§§2.6, 2.10, 2.16 and, on this branch, the new §3.9),
  JacobianChallenge §B.2, AbelianSchemesAndArithmeticModuli §A0.3.

No citation depends on an id that only an open revision defines. The overlap report listed
SchemeAndStackFoundations §3.9 in that category, but this branch now defines §3.9. Three pull requests also
add a §3.9 to SchemeAndStackFoundations, with other subjects: the one that opens
TwistedBundlesAndHermitianPencilsPartIV, the one that opens DivisorClassesOnSurfacesOverFiniteFieldsPartIII,
and one more listed in the overlap report. Remark: whichever merges second renumbers its addition and its
citations. Here those citations are in 0.13, the closing paragraph of 1.2, the Statuses convention, Scope
and ownership, `From TauCetiRoadmap.SchemeAndStackFoundations` and the reference [tate1968].

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the form: four definitions and six theorems, which
are the quotient, duality, transposition and image clauses of residue duality on the torus (0.11), the first
headline. Its module docstring names as not statable the residue character, the test at `p`, the two
watches and the duality theorem, with the carriers each one lacks. The file is unchanged byte for byte.

- `#min_imports` reports "Imports are minimal, but can be normalized". It marks the three Mathlib imports
  (`Mathlib.Algebra.Polynomial.Laurent`, `Mathlib.RingTheory.LaurentSeries`, `Mathlib.Data.ZMod.Basic`) as
  redundant, because the Tau Ceti Laurent modules re-export them. They provide the carriers the file uses,
  so they stay.
- Mechanical binder check. I temporarily appended `#check @name` for all ten declarations, plus
  `#check @LaurentPolynomial.toLaurentSeries`, `#check @LaurentSeries.contract` and
  `#check @LaurentPolynomial.invert`, then built once and removed the lines.
  - Seven declarations carry `(R : Type u_1) [CommRing R]`; three carry `(p : ℕ) [Fact (Nat.Prime p)]`.
  - Each elaborated type matches its statement in 0.11, and matches the worker's `signatures.md`. No binder
    was lost and nothing changed.
  - `TauCeti.LaurentSeries.residueForm_single_right` does not elaborate because its module is not
    imported. I confirmed it by reading the pinned file instead: `TauCeti/RingTheory/LaurentSeries/CoefficientDuality.lean`
    line 81, in `namespace TauCeti.LaurentSeries`.

## Supplier replacements and duplication removals

None. Each supplier the package names is cited, and the package restates none of them.

Library declarations named in the README, checked at the pins:

- Mathlib:
  - `LaurentPolynomial.invert` (`Algebra/Polynomial/Laurent.lean:588`)
  - `AlgebraicGeometry.Scheme.smallEtaleTopology` (`AlgebraicGeometry/Sites/Etale.lean:51`)
  - `isConservative_pointSmallEtale` (`AlgebraicGeometry/Sites/EtalePoint.lean:124`)
  - `CategoryTheory.Sheaf.H` (`CategoryTheory/Sites/SheafCohomology/Basic.lean:60`)
  - `ShortComplex.ShortExact.δ` (`Algebra/Homology/HomologySequence.lean:281`)
  - `Abelian.Pseudoelement` (`CategoryTheory/Abelian/Pseudoelements.lean:138`)
  - `IsRegularLocalRing` (`RingTheory/RegularLocalRing/Defs.lean:52`)
  - `Module.Flat`
- Tau Ceti:
  - `LaurentPolynomial.toLaurentSeries` (`RingTheory/LaurentSeries/LaurentPolynomial.lean:91`)
  - `LaurentSeries.contract` with `coeff_contract` (`RingTheory/LaurentSeries/Ramified.lean:293, 309`)
  - `TauCeti.LaurentSeries.residueForm` and `residueForm_single_right` (`CoefficientDuality.lean:63, 81`)
  - `TauCeti.StrictHenselization.isRegularLocalRing` (`RingTheory/RegularLocalRing/StrictHenselization.lean:59`)
  - `TauCeti.IsRegularLocalRing.isDomain` (`RingTheory/RegularLocalRing/Basic.lean:159`)
  - `TauCeti.IsStrictlyHenselianLocalRing` (`RingTheory/Henselian/Strict.lean:99`)
  - `LaurentPolynomial.instIsPrincipalIdealRing` (`Algebra/Polynomial/Laurent/PrincipalIdealRing.lean:35`)
  - `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (`AlgebraicGeometry/Cohomology/Affine.lean:252`)
  - `TauCeti.finsum_repartitionDualComponent_eq_zero`
  - `bijective_residueTraceDualityHom_of_isQuasicoherent`

The library near-matches list holds no statement of the six theorems. Tau Ceti's `residueForm` pairs one
Laurent series ring with itself, so it is not a match.

Duplication sweep, by object, with `roadmaps grep` over main and every open roadmap pull request:

- objects searched: `R((T)) × R((T))`, `L_p × L_p`, residues at two ends, injective specialization maps,
  the logarithmic Cartier sequence, two boundaries in a grid or anticommuting connecting maps, and completed
  cohomology with supports and `k((1/t))/k[t]`;
- hits: FormalConnectionsOpers (a descent datum), ColemanIntegrationPartII and TropicalAndBerkovichArithmetic
  (residues on an annulus over `ℂ_p`), HeightsRationalPointsAndObstructions §5.13b (specialization of
  Mordell–Weil groups), and unrelated "injective specialization" uses. None states one of this roadmap's
  objects.
- The family's board designs were searched too. CrystalsAndSyntomicWindowsPartVI §3.7 "tails" is a
  different object, from the Selmer window. NeronModelsAndHeights §1.1(a) defines the end maps that 0.11
  cites and declares no Lean counterpart.

Ownership against the open pull requests was checked as above. No declaration of `Suggested.lean` shares a
fully qualified name with a declaration of another roadmap.

## Fixes made in the reviewer's read

These apply the accepted review's non-blocking remarks and the brief's overview rules:

1. **C02.** The Summary no longer says "the collection's form" without saying what the collection is. It now
   reads: "the form in which the formal library of the OpenAI Math Release collection states this theorem,
   under fourteen named class hypotheses, is a target too".
   - The Conventions introduce OAI26lib as "the Lean library of the OpenAI Math Release collection
     (References)" and say "the formal library" where they said "the collection's Lean development".
   - The route of 3.12(a) says "the objects of the roadmaps cited" instead of "the tree's objects".
   - Downstream consumers says "the formal library's form".
2. **N01.** A sentence in the Numbering convention says that dotted names in code font (`D.G`, `U.E`,
   `c.pt`, …) are notation for components of structures, not declarations of the Lean file.
3. **Summary, how it sits in Tau Ceti.** The neighbours are cut from seven roadmaps to four entries:
   - Part I;
   - CrystalsAndSyntomicWindows and its Part II;
   - AbelianDualityAndLifting and its Part II;
   - SchemeAndStackFoundations.

   JacobianChallenge stays in the contracts. The guide to the layers is now one compressed sentence.
4. **Summary, duality headline.** "for every proof that the compact frame of `𝔾_m` is good" becomes "if the
   compact frame of `𝔾_m` over `U_p` is good, there is a trace calibrated for it". The statement is the same,
   phrased as mathematics.
5. **Needs lines.**
   - 0.13 cites `SchemeAndStackFoundations §3.9` by id. It used the layer and a description; the addition
     is now on this branch.
   - 0.11, 0.13 and 1.1 cite NeronModelsAndHeights with clause letters (`§1.1(a)`, `§1.1(b)`). Its head
     resolves them, and the section check accepts them.

Not applied: **N03** (put the family's section ids on the `*Needs:*` lines). I tried it. The section check
then reported 75 `UNRESOLVED` findings ("no roadmap has that name") for AbelianDualityOnTori,
CrystalsAndSyntomicWindows and its Parts II and VI, and AbelianDualityAndLifting and its Part II, because
none of them is on main or in an open pull request yet. So I restored the package's wording: the family is
named without ids on the needs lines, and with full ids in each layer's Dependencies. The review itself
marks N03 for when those roadmaps are in the content repository.

Total Summary length: 614 words. The brief suggests about 500 for a long roadmap; this one has 13
sections and four headlines.

## Unresolved

- N03, as above. It waits for the family's roadmaps to reach the content repository. Once they do, the ids
  in each layer's Dependencies can move onto the needs lines unchanged.
- Citations of the family's board-only roadmaps were spot-checked against their accepted designs on the
  board (`design/README.md`). Examples: CrystalsAndSyntomicWindowsPartVI §1.1(e), (f), (i) are pockets, the
  pocket of a group and the compact frame; AbelianDualityOnTori §1.2(b) is specialization maps. The full
  table is the accepted review's. When those designs become packages and renumber a clause, these
  citations follow.
- I did not open the formal library OAI26lib in this port, and fetched nothing. Earlier rounds opened
  `CompactSupportDuality/Duality.lean` and `StatementComparison/EtalePullback.lean` at commit `25d68c0`.
- Suspicious text: none found in any file read.

## Adversarial mathematics pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11(a) `residueDiff_surjective` | `f ≡ 1`; `f = δ_{i,−3}`; `R = 0` | `a = (Σ_{i≥0} T^i, −Σ_{j>0} T^j)`: `i ≥ 0` gives `1 − 0 = 1`, `i < 0` gives `0 − (−1) = 1`. For `δ_{−3}`: `a = (0, −T³)`, `diff a(−3) = 0 − (−1) = 1`, `diff a(i) = 0` otherwise. `R = 0`: both sides `0`. | holds | none |
| 0.11(a) `residueDiff_eq_zero_iff` | `w = T + T⁻²`; `a` with `ord a_0 = m`, `ord a_∞ = m′` | `ι(w) = (T + T⁻², T⁻¹ + T²)`: `diff(1) = 1 − 1`, `diff(−2) = 1 − 1`, the rest `0`. Converse: `a_0[i] = a_∞[−i]` vanishes unless `m ≤ i ≤ −m′`, so `a_0` is a Laurent polynomial `w` and `a_∞[j] = w[−j] = (invert w)[j]`. | holds both ways | none |
| 0.11(b) `⟨a, T^j⟩ = diff a(−j)` | `a = (T⁻¹, 0)`, `j = 1`; `a = (0, T)`, `j = 1` | `(T·T⁻¹)[0] − 0 = 1 = a_0[−1] − a_∞[1]`; `0 − (T⁻¹·T)[0] = −1 = 0 − 1` | holds | none |
| 0.11(b) `exists_torusResiduePairing_eq`, `torusResiduePairing_eq_zero_iff` | `φ = coefficient of T⁵`; `R = ℤ/6` | `f(i) = φ(T^(−i))` is `1` at `i = −5` and `0` elsewhere; `a = (0, −T⁵)` gives `⟨a, T^j⟩ = −(T^(−j)·(−T⁵))[0] = [j = 5]` | holds (any `R`, by linearity on the free basis `T^j`) | none |
| 0.11 sign at `∞` | `a = ι(1)`, `z = 1`, over `ℤ` and over `𝔽_2` | over `ℤ`: `1 − 1 = 0`, the wrong sign gives `2`. Over `𝔽_2` the wrong sign also gives `0`. | the Check correctly uses `ℤ` | none |
| 0.11(c) twists | `a = (T⁻¹, 0)`, `i = 1` | `diff(ι(T)a)(0) = (T·T⁻¹)[0] − 0 = 1 = diff a(−1)` | holds | none |
| 0.11(d) `torusResiduePairing_wildEnds` | `p = 2, 3`; `a = (T⁻¹, 0)`, `z = T`; `a = (1, 0)`, `z = 1`; general `z` | `C₁(T⁻¹, 0) = (−T⁻¹, 0)`, pairing `−1`; `diff a(−p) − diff a(−1) = 0 − 1 = −1`. `(1, 0)`: `π1 − 1 = 0`, pairing `0`; `⟨(1,0), 1 − 1⟩ = 0`. General: both sides are `Σ_j z[j](diff a(−pj) − diff a(−j))`, since `z^p = Σ z[j] T^(pj)` over `𝔽_p`. | holds | none |
| 0.11(d) kernel of `z ↦ z^p − z` | `z = c ∈ 𝔽_p`; `z = T + T^p`; `z = T⁻¹` | `c^p − c = 0`; `T^(p²) − T ≠ 0`; `T^(−p) − T⁻¹ ≠ 0` | kernel `𝔽_p` | none |
| 0.11(d) `exists_wildEnds_eq_add_torusEnds_iff` | `a = (1, 0)`; `a = (T⁻¹, 0)`; `p = 2`, `a` with `diff a = δ_1` | `diff(C₁ b)(0) = b[0] − b[0] = 0 ≠ 1`, so `(1, 0)` is not in the image. `C₁(−T⁻¹, 0) = (T⁻¹, 0)`. For `δ_1`: `β(1) = 0` and `β(2^k) = 1` for `k ≥ 1`, so `β(2) − β(1) = 1 = diff a(1)` and `β(4) − β(2) = 0 = diff a(2)`. | holds both ways | none |
| 0.11 where `p` prime is used | `p = 4` (not prime) | over `ℤ/4`, `(1 + T)^4 − (1 + T) ≠ (1 + T⁴) − (1 + T)`: Frobenius is not additive | the hypothesis `Fact p.Prime` is needed | none |
| 0.11 generality of (d) | `R = 𝔽_4`, `z = c` with `c² ≠ c` | `⟨C₁ a, c⟩ = c·diff(C₁ a)(0) = 0`, but `⟨a, c^2 − c⟩ = (c² − c)·diff a(0) ≠ 0` for `a = (1, 0)` | `𝔽_p` is the right generality | none |
| 0.13(b) | `a = (0, T)`, `z = T`; `a = (T⁻¹, 0)`, `z = T` | at `∞`: `S·S⁻¹·(−dS/S)`, residue `−1`, and `diff a(−1) = −1`. At `0`: `res_0(T⁻¹ dT) = 1 = diff a(−1)`. | agrees with 0.11 | none |
| 1.1(b) seeds | `G_p` with seed `T`, `p = 3` | `T = 1³·T`, so `π T = 0` and `C₁T = −T`; `T³ = T³·T⁰`, so `πT³ = T` and `C₁T³ = T − T³`; `dlog₁ T = T⁻¹·T = 1`. The variant `c_0^p` gives `πT³ = T³` and `C₁ = 0` on cubes. | convention pinned | none |
| 1.1(d) loci | `Spec G_p[X]` at a closed geometric point | strictly henselian, regular of dimension 2 with perfect residue field: rank `p²` over `p`-th powers, not `p` | excluded, as the Check says | none |
| 1.1(f) | sheaves `j_!ℤ` and `i_*ℤ` on the spectrum of a discrete valuation ring | `j_!ℤ`: specialization `0 → ℤ` is injective, and the only section near the closed point is `0`. `i_*ℤ`: `ℤ → 0` is not injective, so the hypothesis excludes it. | consistent | none |
| 1.2(a) the Four on `G_k` | units `cT^i`; `p = 2` | `dlog₁(cT^i) = i`, whose kernel is `{cT^i : p ∣ i}` = image of `power` (`k` perfect); the kernel of `C₁` on `G_k` is `𝔽_p` = image of `dlog₁`. On `G_p`, `(C₁ b)[0] = 0`. Over `G_p[x]/(x^p − x + 1)`, `C₁(x^p) = x − x^p = 1`. | exact at the stalks, not on `G_p` | none |
| 1.2(a) `dlog` not modeled | `h = Σ h_i X^i` with `h(XY) = h(X) + h(Y)` | coefficient of `X^iY^i`: `h_i = 0` for `i ≠ 0`, and `h_0 = 2h_0`, so `h = 0`; but `dlog₁ T = 1` | the route sentence is true | none |
| 1.2(b), (c) | the fibre sequence; `a = ι(z)` | `HC²(𝔾_a)` lies between `H¹` at the ends and `H²(U_p)`, all `0`, so it is `0`. `tails(ι z) = 0`. | holds | none |
| 1.2(d) `f` takes the value `1/p` | rich `tr`, `y` with `p·y = 0`, `tr y = 1/p` | `y ∈ ker(power.compact 3) = im δ_(E₂)`, which equals `im(δ_(E₂) ∘ δ_(E₁))` because `HC²(𝔾_a) = 0`; tails are onto, so `f(diff a(0)) = 1/p` for some `a` | holds | none |
| 1.2(d) detection, residues | `x = tails a`, `z = T^i` | `signal((scale T^i).compact 1 x) = f(diff(ι(T^i)a)(0)) = f(diff a(−i))`; `f` injective, so `diff a = 0` and `x = 0`; general `z`: `diff(ι(z)a)(0) = ⟨a, z⟩` by definition | holds | none |
| 1.2(d) zero trace | `tr = 0` | `signal = 0` and detection fails; `0` is not rich (no value `1/n`) | richness needed | none |
| 1.2(e) | `m = 0`; `m = 1`, `z = 1` | `HC¹(𝔾_a^0) = 0` and the only additive map from `0` is `0`; `dot 1 = id`, so `dual tr x 1 = signal x` | holds | none |
| 1.3 `C₁` onto `G_k` | `p = 2`, `c = T`; `c = 1` | `b[1] = b[2]^(1/2) − 1 = 1`, `b = T`, `C₁T = 0 − T = T`. `c = 1`: `b = e²` with `e − e² = 1`, a root of `x² + x + 1` in `k`. | holds | none |
| 2.4 | `n = 0`; `𝔾_m`, `J = 0` | zero sequences; `C(dlog₁ T) = π(1) = 1 ≠ 0`, so (Cross) is needed | as stated | none |
| 2.5 local identity | `n = 1`, `L = M = (l)`, `l = 1` and `l = 0` | `C₁(z^p w) + (z^p − l z)w = zπ(w) − z^p w + z^p w − l z w = z(π w − l w) = z·C(w)`; without the `pc` term at `z = w = 1`, `l = 0`: `C(1) = 1` against `C₁(1) = 0` | holds; the term is needed | none |
| 2.5 transposition, scalar case | `n = 1`, `l = 1` | `asOp z = z^p − z`, `cLaw = wild`; on tails it is `⟨C₁a, z⟩ = ⟨a, z^p − z⟩` (0.11(d)) | agrees with 0.11 | none |
| 2.6 | `X = Y = 0`; `x = 0` | `whistle = dlog₁ a`, and (5) reads `C₁(dlog₁ a) = 0`, which is (Cart)(8); `shift σ 0 y a = 0 + p·a` | consistent | none |
| 3.7(a) grid | the README's integral grid | `dε = γ + β₁`, `d²ε = β₂ − β₂ = 0`. `t∘m(d₁) = t(γ) = 0`, `m∘u(α) = β₂ = p∘a(α)`, `t∘p(β₁) = φ₁ = r∘b(β₁)`, `q∘m(d₁) = γ̄ = g∘v(d₁)`, `s∘t(ε) = 1 = f∘h∘q(ε)`. `δ_L δ_bot(1) = [α]`, `δ_top δ_R(1) = [−α]`. | the sign `−1` is confirmed | none |
| 3.8 signs | F-character with `χ` | `−χ∘U.p = ψ∘basePC`; the loom formula gives `−ψ(basePC x̃) = χ(U.p x̃)` | the signs cancel | none |
| 3.8 lock at `n = 1` | any pairing `d` | `m = m′` works | trivial, as stated | none |
| 3.9 composite | watches `(B, B′, F_X, V_Y)` and `(B′, B, V_X, F_Y)` | composite for `(V∘F, V∘F)`; for an elliptic curve `deg V·deg F = p·p = p² = deg[p]` | test at `p` | none |
| 3.12 | zero dual pair; `(𝔾_m, 𝔾_m)`; the group `ℚ` | `cap = 0 : 0 → 0`; `𝔾_m` is not an abelian scheme; `ℚ` has no element of prime order and is not `0` | (RE)-torsion is needed, as the Check says | none |
| SchemeAndStackFoundations §3.9 (on this branch) | `S = {0, ∞}`, `E = O`, `ω₀ = dt/t` | `(1, 1)` pairs with `z = 1` to `1 − 1 = 0`; with the wrong sign, `2`; for `S = ∅` and genus `g ≥ 1` the quotient is `0`, while the dual has dimension `g` | consistent with 0.11 | none |

Context: every Lean statement carries its hypotheses in its own signature (the elaborated types above).
Generality: the README's "commutative ring `R`" and "over `𝔽_p`" equal the Lean's `[CommRing R]` and
`ZMod p` with `Fact p.Prime`. No vacuous statement and no hypothesis containing its conclusion.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, Notation | Summary; Conventions ("The torus and its ends", "Groups, sheaves and the site", "Pockets…", "Traces and pairings", "Statuses") | reworded. Site `cited: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2` (Mathlib's small étale site there); Part I's `§9(e)`, `§10(c)`, … follow Part I's ids `3.9(e)`, `3.10(c)`, … |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded, each owner by its current id |
| §1 Local laws (a)–(h), statuses | 1.1 (a)–(h) | reworded; statuses same (T1 for (a)–(e), (g); T1 for (h) given the seeds; T2 for (f)) |
| §2 (a)–(e), facts (i)–(v) about `diff` | 1.2 (a)–(e); facts (i)–(v) in 0.11 | reworded; the facts are moved to 0.11, which states them for every commutative ring and says they are facts (i)–(v); status same (T1 given (Cart) and (QC)) |
| §2 Addition (residue duality on an affine curve) | SchemeAndStackFoundations §3.9 (this branch); its use in 0.13 | moved: the filed text puts it at "§3.3, after curve_serre_duality", but a supplier unit goes at the end of its layer, so it is §3.9 |
| §3 (W_p) | 1.3 | `cited: SchemeAndStackFoundations §2.16`; the library's route recorded; status same |
| Setting of §§4–8 | Layer 2, setting paragraph | reworded |
| §4 the two exact sequences | 2.4 | reworded; status same |
| §5 transposition | 2.5 | reworded; status same (T2 for the local identity, T1 for the rest) |
| §6 extension data | 2.6 | reworded; status same (T2) |
| §7 the loom formula | 3.7 | reworded; (a) is stated in an abelian category, with the filed case (abelian groups) named; status same |
| §8 cotype and watches | 3.8 | reworded; status same |
| §9 the test at `p` and the duality theorem, fourteen classes | 3.9 | same statement, with each class's owner by current id; status same (T1 given the classes). (RE)'s home follows the text: the torsion section DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to SchemeAndStackFoundations Layer 2, cited by title, for the filed "§2.14" |
| §10 comparison | 3.10 (a)–(f) | reworded; `[51]` and `[68]` are MilneADT and Suz20; status same (comparison only) |
| Not in this entry | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- Residue duality on the torus over every commutative ring (0.11), with its six Lean statements, and its
  reading on the projective line (0.13).
- The proof of (QC) on Mathlib's small étale site (1.2(b)).
- The test at `p` and the duality theorem with no class hypothesis (3.12).
- The Checks and worked examples throughout.
- The Conventions sentence on the formal library's site comparison.
- In this port:
  - the Summary rewritten as the overview: neighbours, layer guide, and the collection named;
  - the convention on dotted notation;
  - NeronModelsAndHeights clause ids and SchemeAndStackFoundations §3.9 by id on three needs lines.

## Doubts about the filed text

1. The filed Notation and §3 name "the bridge of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2(e)".
   At that roadmap's open head, Layer 2 holds only §§2.1–2.3 (§2.1 is `Ш` as classes trivial at closed
   points), so nothing there carries that id. The roadmap works on Mathlib's small étale site and needs no
   bridge. The filed clause that the library's term takes (QC) and (Cart) is kept in 1.3. The status stays.
2. The filed statuses of the headline ("proved given fourteen class arguments") and of §§1–9 rest on the
   formal library OAI26lib. I did not open it in this port. The statuses stay as filed, and earlier rounds
   checked `Duality.lean` and `EtalePullback.lean` at commit `25d68c0`.
3. Plain relocations, not departures:
   - The filed addition is placed at SchemeAndStackFoundations "§3.3", but it stands as §3.9 at the end of
     Layer 3.
   - The filed "(RE) … SchemeAndStackFoundations §2.14": §2.14 on main is cohomological dimension and
     Nisnevich points. The torsion statement is the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII
     adds to Layer 2 (§2.28 at its head), cited by title.
4. I believe no filed statement is false.


Pull request: #9800 (roadmap/abelian-duality-on-tori-part-ii at 0cf6c37)
