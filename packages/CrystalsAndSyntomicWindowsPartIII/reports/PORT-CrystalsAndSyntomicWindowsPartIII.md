# PORT-CrystalsAndSyntomicWindowsPartIII

- Branch: `roadmap/crystals-and-syntomic-windows-part-iii`, from `6a6bf68` (main with the supplier addition
  AdicSpacesPartIV §F1.19 applied).
- Head commit: `bf267df35` — `CrystalsAndSyntomicWindowsPartIII: roadmap (README, Suggested.lean, metadata)`.
- Files: `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIII/{README.md,Suggested.lean,metadata.toml}`. Nothing
  outside the folder is changed by this commit.

## Build

`lake build TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII.Suggested`:

```
Build completed successfully (5174 jobs).
```

6 warnings, all `declaration uses 'sorry'`: `Suggested.lean` lines 142, 152, 203, 212, 221 and 230 (the six
headline theorems). No other warning or error.

## Gate

```
gate CrystalsAndSyntomicWindowsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 160 roadmaps, 1039 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

```
sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the rank and
leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global function
fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs: one of those inputs, that
the formula holds once one primary part of Ш is finite, rests at the characteristic on the crystal of a
universal vector extension and its syntomic window comparison, which CrystalsAndSyntomicWindowsPartIV,
CrystalsAndSyntomicWindowsPartV and CrystalsAndSyntomicWindowsPartVI build from this part and
FunctionFieldLeadingTermsPartIV applies. This third part supplies three things they need. First, weak
universality: over a base that is a quotient of the weak completion of a finitely generated ring (and, in a
general form, over every base ring), a universal vector extension of an abelian scheme keeps its three
universal properties (existence and uniqueness of splittings of normalised cocycles, and rigidity of natural
functions of two points) when cocycles and functions are only defined on weakly complete test rings; the
route goes through affine smooth probes of the abelian scheme, cocycle transitions and their
H¹-surjectivity, descent to dagger-finite bases, and a new section added to AdicSpacesPartIV (§F1.19)
comparing algebraic and weakly complete Čech cochains of quasi-coherent modules on projective schemes over
dagger-finite rings. Second, points near zero of a commutative group with a tangent basis: gluing of points
along two quotients, jets and tiny points, and the theorem that for `a² = 0` the points dying modulo `a` are
exactly the tiny points `tiny_a(v)`, with `tiny_a(v) = tiny_a(w)` exactly when `a·v = a·w`, together with
first-order parts and the congruence for the logarithmic derivative. Third, the weak logarithm: for a prime
`p`, a group whose points lift along surjections of weakly complete rings with kernel in `p` times the ring,
and a test ring `R` at `p`, every point dying modulo `p` has exactly one weak logarithm in `(pR)^I`,
characterised by congruences at every level `p^(m+1)`, additive and natural, `p = 2` included and with no
radius; it is compared with the formal logarithm of HeightsRationalPointsAndObstructions for odd `p`. The
acceptance test states the tiny-point theorem and the four clauses of the weak logarithm for commutative
group objects of `Over (Spec K)` with a tangent basis; weak universality is not statable at the pins, which
lack universal vector extensions in cocycle form.

## Dependencies still outside main

No supplier of this roadmap is an open pull request. Four suppliers, all earlier in the merge order, are
board packages not yet on main or in an open pull request: AbelianDualityAndLifting,
AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII. Two of
their supplier additions are cited here by layer and title, and are likewise not on main yet:
- the section *Jouanolou's device: affine torsors under vector bundles* that CrystalsAndSyntomicWindows adds
  at the end of SchemeAndStackFoundations Layer 4 (cited in 1.1(a), the 1.1 Needs and the supplier
  contracts);
- the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds at the end
  of AdicSpacesPartIV Layer F1 (cited in the Conventions, 1.1(c), 1.5, 3.3(c), 4.4(b)–(c) and 4.7). Since
  §F1.19 is now taken by this roadmap's addition, that unit is expected to take §F1.20 when it is applied.

DivisorClassesOnSurfacesOverFiniteFields, which is an open pull request, is named only as the end goal (in
the Summary and Downstream consumers). It is not a supplier.

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` already has the required form:
- one module docstring that names the two statable headlines and the one that is not statable
  (1.1/1.5, which lack universal vector extensions in cocycle form);
- only the definitions those statements need, each with a real body: `Points`, `Points.map`, `dualMap`,
  `scaleEps`, `evalEps`, `TangentBasis`, `TangentBasis.tiny`, `IsTrivialMod`, `IsWeaklyComplete`,
  `IsTestRing`, `IsArcLiftable` and `TangentBasis.IsWeakLog`;
- six headline theorems.

`IsWeakLog.mul` and `IsWeakLog.map` stay. They are the additivity and naturality clauses of the filed
headline §4(f) ("unique, additive and natural"), not API padding. The file is byte-identical to the
package's, and so is `metadata.toml` (`topic = "math.AG"`, `core = true`: algebraic geometry is a core
area).

**`#check @name` pass.** I appended `#check @…` for all 18 declarations to the module, built it once with
the allowed command, and then restored the file. Every elaborated type matches its README statement, and no
binder was lost:
- the theorems carry `[GrpObj G] [IsCommMonObj G]`;
- `exists_isWeakLog` carries `Nat.Prime p`, `IsArcLiftable G p`, `IsTestRing p R` and `IsTrivialMod x ↑p`;
- `IsWeakLog.unique` carries `IsTestRing p R`;
- `mul` and `map` carry no hypothesis on `p` or `R`, as the README says.

Nothing changed as a result.

## Changes made in the port

1. **AdicSpacesPartIV §F1.19 cited by id.** The 1.1 *Needs:* line and the Layer 1 Dependencies paragraph now
   cite AdicSpacesPartIV §F1.19, which this branch adds (it is identical to the package unit
   `additions/weakly-complete-cech-comparison.md`). They no longer cite "AdicSpacesPartIV Layer F1 (its
   section on algebraic and weakly complete Čech cochains …)". The relative weak-completeness unit is still
   cited as "AdicSpacesPartIV Layer F1 (its section on …, which AbelianDualityAndLiftingPartII adds)".
2. **4.4(d) wording.** "CrystalsAndSyntomicWindows §1.2(i), `pT` lying in its own radical" now reads
   "CrystalsAndSyntomicWindows §1.2(i), the kernel of `q` lying in `pT`, hence in the radical of `pT`".
   The old clause was a tautology; the new one states the hypothesis of §1.2(i) that is actually used.

No other text changed. The README was already in the upstream shape: Summary, How to read the build,
Conventions, Layers 1–4 with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact
supplier contracts, References.

## Supplier replacements and duplication removals

None needed. Duplication sweep, by object, against main and the open roadmap pull requests (`roadmaps grep`):
- *weak logarithm*, *tiny point*, *arc-liftable*, *H¹-surjective*, *weakly complete at*: no match.
- *universal vector extension*: AbelianSchemesAndArithmeticModuli and its Part II, SheafConvolutionOnAbelianVarieties, ProetaleCohomologyOfPAdicCurvesAndTowers and others use the object; none states weak universality on test rings. This roadmap takes the cocycle form from AbelianDualityAndLiftingPartII §1.2, as before.
- *dagger-finite*: only AdicSpacesPartIV, at the §F1.19 this roadmap adds.
- *Jouanolou*: MultivariateResultantsAndDiscriminants and Resultants (Jouanolou's resultants), and Bertini citations in LefschetzPencilsAndVanishingCycles and DynamicalDegreesOfRationalMaps. None states the affine-torsor device.
- *test ring*: QuasicoherentSheavesOnPrestacks, AlgebraicModuliForArithmeticGeometry and others use other notions. Tau Ceti's `TauCeti.IsTestRing` is also another notion; the Lean docstring says so.
- *tangent basis*, *logarithmic derivative*, *trivial modulo*: only other meanings (differential geometry, analytic number theory, Galois representations).
- *Ferrand*: NeronModelsAndSemistableAbelianVarietiesPartII §1.1, already cited as the owner of 2.2(a)'s general case.

AbelianDualityAndLiftingPartII §1.6 (in its design: existence of universal vector extensions over every
ring) is a different statement from 1.5 here (weak universality over every base).

Library near-matches (`scratch/library-matches.md`): the two "same-name hits" (`Points.map`,
`IsWeakLog.map`) share only the short name `map`. Mathlib and Tau Ceti have no statement of these
declarations.

Pinned declarations checked at the Tau Ceti pin:
- `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (`Cohomology/Cech/Basic.lean:116`);
- `…subsingleton_cohomologyOn_succ_of_isAffineOpen` (`Cohomology/Affine.lean:270`);
- `TauCeti.HopfAlgebra.congruenceSubgroup` (`CongruenceSubgroup/Basic.lean:70`);
- `congruenceCotangentHom` (`Quotient.lean:138`, for `I*I ≤ J`);
- `congruenceQuotientEquiv` (`Quotient.lean:264`, which needs lifting along `R → R/J`, trivial at `J = 0`, so the README's "at the ideals `aR ⊇ 0`" is right);
- `pow_pow_mem_congruenceSubgroup_pow_succ` (`ProP.lean:101`: `(p : R) ∈ I` and `x ∈ G(R)_I` give `x^(p^n) ∈ G(R)_{I^(n+1)}`, which is 2.2(d)(ii) at `I = pR`);
- `TauCeti.AlgebraicGeometry.AbelianScheme` (`AbelianScheme/Basic.lean:72`);
- `TauCeti.IsTestRing` (`RingTheory/TestRing.lean`, another notion).

## Ownership against open pull requests

Checked by object with `roadmaps grep` against the heads of the open roadmap pull requests and against main
(above). No open pull request plans weak universality, tiny points, first-order parts, arcs, arc-liftability
or the weak logarithm. This roadmap owns them, as its Scope and ownership says. The overlap report lists no
pull request that changes this roadmap, no dropped id, and no second adder of an id.

## Citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AdicSpacesPartIV §F1.19 | yes, on this branch | yes: (i) for dagger-finite `R` and `X` closed in `Spec R × ℙ^ι`; companion (ii); (iii) for quasi-coherent `F` | identical to the package unit |
| 1.1, 1.5 | SchemeAndStackFoundations §0.8 | yes, main | yes: `rational_point_component`, `flat_proper_fibre_loci` | |
| 1.5 | SchemeAndStackFoundations §0.9 | yes, main | yes: `finite_presentation_limits` | |
| 1.1 | SchemeAndStackFoundations Layer 4 (the Jouanolou section CrystalsAndSyntomicWindows adds) | layer yes; unit is a CrystalsAndSyntomicWindows addition | yes, per the package review's reading of that unit | not on main yet |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes, main | yes: for `B → C` surjective and `A′ → C` finite, `Spec(B ×_C A′)` is the finite-pinching square; maps out of a Ferrand pushout | |
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | yes, main | yes: the name *congruence subgroup* | name only |
| 4.4 | HeightsRationalPointsAndObstructions §§1.15b, 1.16 | yes, main | yes: étale identity charts; formal logarithm, denominators dividing `n`, `r > e/(p−1)` | Comparison only |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c)–(e) | its package README in the board's history | yes: `edge_D`, fixed points, `dlog_D x = G(edge_D)(x) − G(edge_0)(x)` | not on main |
| 1.1, 2.2, 4.4 | AbelianDualityAndLifting §1.1(a), (g) | its package README in the board's history | yes: groups over a base; tangent modules | not on main |
| 1.1, 1.5, 3.3, 4.4, 4.7 | AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5 | its design README (section numbers and clauses); package head as read by the accepted review | yes | not on main |
| 1.1, 3.3, 4.4 | CrystalsAndSyntomicWindows §§1.1(e), (f), 1.2(c)–(e), (h), (i), 1.6, 2.3(a), (e)–(g) | its design README | yes: clause letters match | not on main |

## Unresolved

1. **The family citations on the *Needs:* lines and in the Dependencies paragraphs are still unsigned.** They
   read, for example, `AbelianDualityAndLifting 1.1` and `CrystalsAndSyntomicWindows 2.3(g)` (the package's
   form), not `… §1.1`. Writing them with `§` is the house rule, and I first did so. The section check then
   gave 24 `UNRESOLVED: … no roadmap has that name` lines, and the gate failed with `section-needs=24`. The
   cause is that the four suppliers above exist only as board packages. I traced how the repository's
   reader handles each form:
   - Signing the Dependencies paragraphs makes the reader treat the four names as unknown roadmap names,
     and every citation of them then counts as an unresolved need.
   - In the unsigned form, ids after these unknown names are not read at all.
   - A bare id after a *known* name is read as a citation: `SchemeAndStackFoundations 0.8` on a *Needs:*
     line resolved to §0.8.

   So the unsigned citations become section edges automatically once the suppliers are on main. Every id
   here follows its own roadmap name (no list after a single opener), so none is lost as another roadmap's
   or this roadmap's own. The accepted review settled this the same way: normalise "at the port, after the
   family suppliers become visible to the section checker". That condition does not hold yet. Adding the
   `§` signs to these citations is a mechanical follow-up for when the suppliers have landed, for example
   at the rebase before this pull request leaves draft.
2. **Id of the relative weak-completeness unit.** AbelianDualityAndLiftingPartII's unit for AdicSpacesPartIV
   Layer F1 will take §F1.20, because §F1.19 is now this roadmap's. Once it is on main, its title citations
   here (Conventions, 1.1, 1.5, 3.3(c), 4.4, 4.7, the supplier contract) can be replaced by `AdicSpacesPartIV
   §F1.20`. The sentence the red team asked for in §F1.19's setting also waits for that unit (§F1.19's
   notions are that unit's for `C` the image of `ℤ`). It is a change to AdicSpacesPartIV, outside this port.
3. **For the human reviewers (carried from the reviews).** OAI26lib is Apache-2.0, and `Suggested.lean`
   parallels its `tiny_eq_iff`, `exists_tiny`, `ArcLiftable`, `HasLog` and `exists_log` on Mathlib carriers
   under other names. 1.5, 3.6, 4.7 and the Comparison of 4.4 have no source beyond the routes written in the
   README.
4. **Tooling side effect, repaired.** Running the repository's own reader from the scratch directory twice
   rewrote three tracked files under `.github/scripts/__pycache__`. I restored them with `git checkout`, and
   the commit does not contain them; the gate reports `outside-folder=0`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: weakly complete, test ring | `p = 0`; `p = 1`; `ℤ/4` at `2` | `p = 0`: `⋂ 0ⁿA = 0` (`n ≥ 1`), the sum is `x₀`, every ring is a test ring; `p = 1`: `⋂ 1ⁿA = A`, so only `A = 0`; `ℤ/4`: `⋂ 2ⁿ = 0`, sums exist (`4 = 0`), `2·2 = 0` with `2 ≠ 0`, not a test ring | consistent with 1.1, 4.4(f), 4.7 Checks | none |
| 1.1 headline | `p = 0`; `A = Spec K`, `n = 0` | `p = 0`: every ring is a test ring, so (1)–(3) are the definition; `A = Spec K`: `c(φ; 0) = 0` forces `c = 0`, the only splitting is `f = 0`, `g` is constant | holds | none |
| 1.1(a) probes | `A = Spec K`; positive-dimensional `A`; `P ×_A Q` | `Spec K` is a probe; a proper `A` of positive relative dimension is not affine, so not a probe of itself; `P ×_A Q` is closed in the affine `P ×_K Q` (`A` separated) | holds | none |
| 1.1(c), (d) | `p = 1` | dagger-finite at `1` means `0`, so the statement is empty | holds | none |
| 1.5 | `K = 𝔽_p(t)`; `K = ℤ_p[[t]]`; `K = ℚ`, `p` prime | `𝔽_p(t)`: not a quotient of a finitely generated `𝔽_p`-algebra (infinite field), `p = 0`, so 1.5 is the definition; `ℤ_p[[t]]`: `K/pK = 𝔽_p[[t]]` is uncountable, a dagger-finite ring mod `p` is countable, and `ℤ_p[[t]][1/p]` has `⋂ pⁿT = T`; `ℚ`: a test ring under `ℚ` has `⋂ pⁿR = R`, so `R = 0` | holds | none |
| 2.2(a) gluing | `f = g = id`; `R = ℤ/6 → 𝔽₂, 𝔽₃` | `id`: `C₀ = R`, trivial; `ℤ/6`: kernels `(2) ∩ (3) = 0`, `C₀ = ℤ/(2,3) = 0`, so `X(ℤ/6) = X(𝔽₂) × X(𝔽₃)` (Chinese remainder) | holds | none |
| 2.2(b) jets, tiny points | `𝔾_m` over `ℤ/4`, `a = 2` | `jet(v) = 1 + vε`, `tiny_2(0) = 1`, `tiny_2(1) = 3`; `(1+2v)(1+2w) = 1 + 2(v+w) + 4vw = 1 + 2(v+w)` | holds | none |
| 2.2(c) theorem, both directions | `ℤ/4`, `a = 2`; `ℤ/8`, `a = 2` (`a² ≠ 0`); `a = 0` | `ℤ/4`: congruence subgroup `{1, 3}`, `aR = {0, 2}`, `2v ↦ 1 + 2v` is bijective; `1+2v = 1+2w ⇔ 2v = 2w`; `ℤ/8`: `{1,3,5,7} ≅ ℤ/2 × ℤ/2` against cyclic `{0,2,4,6}`, so no isomorphism and the hypothesis is needed; `a = 0`: only `1` | holds; negative control present | none |
| 2.2(d)(i), (ii) | `𝔾_m(ℤ_3)`, `x = 4` | `3·x = 4³ = 64 = 1 + 9·7`, trivial modulo `9`; `9·x = 4⁹`, and `4⁹ − 1 = 262143 = 27·9709`, trivial modulo `27` | holds | none |
| 2.2(e)(iv) | `ℤ[y]/(2y)`, `𝔾_a`, `d = 2` | `v = y` and `w = 0` both give `2φ(y) = 0`; `2 ∤ y` | regularity needed; Check present | none |
| 2.2(f) | `𝔾_m` over `ℤ[[t]]`, `δ = d/dt`, `x = 1 + dt` | `cLog(x) − d·δ(t) = d/(1+dt) − d = −d²t/(1+dt)`; at `d = 3`: `−9t/(1+3t)` | divisible by `d²` | none |
| 3.3(b), 3.6 | `K = 0`; `n = 0` | `K = 0`: the tangent module is `0 = Kⁿ`, the zero family is a basis; `n = 0`: empty coordinates | holds | none |
| 3.3(d) | `f = id`, `V = U` | `f̃ = id`, `L_f = id`; both identities hold trivially | holds | none |
| 4.4(a) normalisation | `𝔾_m(ℤ_3)`, `x = 4`, `m = 0, 1, 2`; rescaled `3v` | `m = 0`: `4³ ≡ 1 (mod 9)`, so `3 ∣ v`; `m = 1`: `4⁹ ≡ 28 = 1 + 9·3 (mod 81)`, so `v ≡ 3 (mod 9)`; `m = 2`: `4²⁷ ≡ 568 = 1 + 27·21 (mod 729)`, so `v ≡ 21 (mod 27)`; `3`-adic `log 4 ≡ 3 (mod 9)`, `≡ 21 (mod 27)`; `3v`: `1 + 9·9 = 82 ≡ 1 ≠ 28 (mod 81)` | holds; Checks agree with each other | none |
| 4.4(b)(i) | `p = 2`, `m = 1, 2, 3`; `p = 3`, `m = 2`; `ℤ`, `p = 3`, `m = 1` | `2 ∣ 2`; `3 ∣ 4` (`3 = 1 − 2·(−1)` a unit); `4 ∣ 8`; `3 ∣ 9`; in `ℤ`, `2 ∤ 3` (not weakly complete) | holds; negative control in 4.7 | none |
| 4.4(b)(ii) | `R = ℤ_p`, `z = X²`, `X³` | `L(2X) = 2·p/2 = p`, `p·p = p² = z(p) − z(0)`; `L(3X²) = 3·p²/3 = p²`, `p·p² = p³` | holds | none |
| 4.4(c) arc | `S = (ℤ_p[X])†`, `x = X²` | `p·L(δX²) = p·L(2X) = p² = ρ(X²) − λ(X²) = p² − 0` | holds | none |
| 4.4(e), (f) existence | `p = 0` in `R`; `−1 ∈ 𝔾_m(ℤ₂)` | `p = 0`: trivial modulo `0` gives `x = 0`, `v = 0`; `−1`: `(−1)^(2^(m+1)) = 1 = tiny(0)`, `v = 0`; `2·v = 0` gives `v = 0` (torsion is killed) | holds | none |
| 4.4(f) uniqueness | `ℤ/4` at `2` (not a test ring); `ℚ`, `p = 2`; `ℚ`, `p = 0` | `ℤ/4`: `v = 0, 2` both weak logarithms of `1` (`2^(m+1)·2 = 0`); `ℚ`, `p = 2`: `T` with `2^(2m+2) = 0` under `ℚ` is `0`, every `v` qualifies; `ℚ`, `p = 0`: `0 ∣ v` forces `v = 0` | hypotheses needed, as stated | none |
| 4.4(g)(i), (ii) | `𝔾_a`; `𝔾_m` over `ℤ[ε]` | `𝔾_a`: `p^(m+1)·(av) = tiny_{p^(m+1)}(av)` exactly; `jet(1) = 1 + ε` is not `1` in `𝔽₂[ε]` (and `2 ∤ 1`); `jet(2) = 1 + 2ε ≡ 1` | holds | none |
| 4.4 Comparison | `p = 3`, `O = ℤ_3`, `𝔾_m`, `t = x − 1`; degree bound | `log 4 ≡ 21 (mod 27)` matches the `m = 2` congruence; `n(m+2) − ord_p(n) − (2m+2) = (n−2)(m+2) + 2 − ord_p(n)`: `m = 0, n = 2`: `2`; `n = 3`: `2+2−1 = 3`; `m = 1, n = 3`: `3+2−1 = 4` | holds (`p` odd) | none |
| 4.7(i) | `p = 6`, `R` = fractions with denominators prime to `6`, `m = 4`; `p = 0` | `6⁴ = 1296`, residues mod `2, 3, 4, 5`: `0, 0, 0, 1`; `5` is a unit of `R`; `p = 0`: `l ∣ 0` for `m ≥ 1`, `l = 1` for `m = 0` | holds | none |
| AdicSpacesPartIV §F1.19 (this roadmap's addition) | `ι` a point; `ℙ¹_R`; `p = 0`; `p = 1` | one chart: `R′ → R′†` bijective; `ℙ¹`: kernel of `R[t]† × R[t⁻¹]† → R[t,t⁻¹]†` is `R`, onto by the exponent projectors; `p = 0`: `A† = A`; `p = 1`: everything is `0` | holds (its own Checks) | none |
| Lean context | all six theorems | `#check @`: `[IsCommMonObj G]` on each; prime, arc-liftability, test ring and triviality on existence; test ring on uniqueness | matches the README's generality | none |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement or topic: Scope (the seven parts, the headlines of this part) | Summary; How to read the build; Downstream consumers; Scope and ownership | reworded |
| What the statuses mean (T1, T2) | Conventions, *Routes and statuses* | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts. Family citations: AbelianDualityAndLiftingPartII §1(a)–(d) → §1.1(a)–(d), §2(b), (c) → §1.2(b), (c), §5(e) → §3.5(e); Part I §2(x) → CrystalsAndSyntomicWindows §1.2(x), §3(x) → §2.3(x); Part II §1(c)–(e) → CrystalsAndSyntomicWindowsPartII §1.1(c)–(e) | reworded |
| Owned elsewhere: Jouanolou's device ("Addition (4)(ii) in the Needs of TransferToTheTorus §2, at SchemeAndStackFoundations §4.1") | 1.1(a); 1.1 Needs; contract From TauCetiRoadmap.SchemeAndStackFoundations | moved: the board placed that unit in CrystalsAndSyntomicWindows' additions, as the section *Jouanolou's device: affine torsors under vector bundles* at the end of SchemeAndStackFoundations Layer 4. TransferToTheTorus has a triage only. The citation follows the unit. |
| Owned elsewhere: AdicSpacesPartIV §F1.5 comparison | Scope and ownership, last paragraph | same |
| Notation and conventions | Conventions | reworded |
| §1 Weak universality, headline (1)–(3) | 1.1 | same |
| §1 (a)–(g) | 1.1(a)–(g) | same; in (a) the device follows its unit, as above |
| §1 Addition at AdicSpacesPartIV §F1.8 | AdicSpacesPartIV §F1.19 (applied on this branch); summarised under contract From TauCetiRoadmap.AdicSpacesPartIV | moved: written as a new unit at the end of Layer F1, which says it belongs with §F1.8. Clause (ii) is recorded there as the library's, as filed. |
| §1 Source, Status, Check | 1.1 locators, Status, first Check | same |
| §2 (a)–(f), Source, Status, Check | 2.2(a)–(f); Checks | same; in (b), `tiny_ε(v) = jet(v)` is written `tiny_ε(c∘v) = jet(v)` (the family lives over `R[ε]`) |
| §3 (a)–(d), Source, Status | 3.3(a)–(d) | same |
| §4 (a)–(g), Source, Status | 4.4(a)–(g) | same. The step in (c) that extends `d/dX` to `(R[X])†` cites CrystalsAndSyntomicWindows §1.6, which states it, instead of the filed one-line argument through Part I §2(a) (dual numbers of weakly complete rings). The Needs line keeps CrystalsAndSyntomicWindows §1.2, which contains that clause. |
| §4 Known / Comparison | 4.4, *Comparison with the formal logarithm* | same; the degree inequality is spelled out |
| §4 Manuscript contact | 4.4, *Manuscript contact* | same |
| §4 Check | 4.4 Checks | same, with values added |
| Not in this entry | Scope and ownership | same |
| Why it matters (end goal) | Summary, first sentence; Downstream consumers | reworded: the end goal and the named-input qualification as filed, with the chain through CrystalsAndSyntomicWindowsPartIV–VI and FunctionFieldLeadingTermsPartIV from the consumers' texts |

No filed statement is NOT CARRIED, and none was corrected by a finding.

## Beyond the filed text

All of the following come from the accepted package. The port adds nothing beyond the wording in "Changes
made in the port".
- **General forms, stated beside the filed ones, each of which stays a target:**
  - 1.5, weak universality over every base ring, with spreading out through SchemeAndStackFoundations
    §§0.8 and 0.9;
  - 3.6, coordinates exist if and only if the tangent module at the identity is free;
  - 4.7, divisibility when `p` is in the Jacobson radical, and uniqueness under `p = 0` or `p` regular with
    separation.
- **The Lean acceptance test:** native definitions on `Over (Spec K)` and six theorems.
- **Added Checks:**
  - `𝔾_m` and `𝔾_a` conventions;
  - the `ℤ/8`, `ℤ[y]/(2y)` and `ℤ/4` negative controls;
  - the `ℤ[[t]]` congruence of 2.2(f);
  - the 1.5 bases `𝔽_p(t)`, `ℤ_p[[t]]` and `ℚ`;
  - the moments over `ℤ_p`;
  - the `ℤ_3` values `v ≡ 3 (mod 9)` and `v ≡ 21 (mod 27)`;
  - the 4.7 controls at `ℤ`, at the localisation of `ℤ` with denominators prime to `6`, and at `ℚ`.
- **Other additions:**
  - the end-goal chain naming CrystalsAndSyntomicWindowsPartIV, PartV, PartVI and
    FunctionFieldLeadingTermsPartIV;
  - Stacks Tag 01Q3 (5) as a source of the route of §F1.19;
  - the Checks of §F1.19;
  - CrystalsAndSyntomicWindows §1.6 and §1.1(e), (f)(i) as suppliers.

## Doubts about the filed text

- No filed statement seems false to me. Every Check and route step I recomputed holds (table above).
- **Status "proved in the collection's Lean development".** I opened two files at the recorded commit
  `25d68c0`:
  - `WeakCompletion/WeakUniversality.lean`: the `Prop` class `WeakUniversality`, with one field
    `universal`, for `DagFinite p K`, `A : AGp (Sp K)`, `U : A.UVE`, `WTest p R` and `s : K →+* R`;
  - `WeakCompletion/WeakUniversalityProof.lean`: `instance weakUniversality : WeakUniversality`, with no
    binders.

  Both bear out the filed status of §1 as far as text can, since nothing was built. I did not reopen the
  other locators of §§2–4. The accepted reviews read them at the same commit.
- **Plain slips.** None corrected. The filed "Addition at AdicSpacesPartIV §F1.8" is a placement, not a slip:
  the addition rule puts the unit at the end of Layer F1 (§F1.19), and the unit names §F1.8 as the section
  it belongs with.


Pull request: #9802 (roadmap/crystals-and-syntomic-windows-part-iii at bf267df)
