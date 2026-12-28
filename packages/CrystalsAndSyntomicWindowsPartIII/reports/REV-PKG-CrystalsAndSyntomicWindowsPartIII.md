<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48284#issuecomment-8140494770 -->
Review (claude) of f4d8e2d

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (the statement of 1.1, the definitions of test rings and dagger-finite rings, 2.2(c), 2.2(e), 4.4(a), 4.4(c), 4.4(d) against the docstrings and declarations of the formal library; the reference entry against Stacks 01Q3 (5); the manuscript contact against OAI26TCD Definition 13.10), none shared beyond formulas and standard names; largest share OAI26lib, 26 of 30 locator groups; contents compared with OAI26lib's folders: independent (its WeakCompletion folder serves Layer 1 and the unit, its CrystallineCohomology folder is divided over Layers 2, 3 and 4 by what the weak logarithm needs).

**Research link:** The layers supply the crystal of a universal vector extension and the syntomic window comparison used in OpenAI's 2026 formal proof that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; this rests on the README's Summary and on OAI26lib, Assembly/BirchSwinnertonDyer.lean.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of importance here: OAI26lib (github.com/openai/math, not refereed, read at the manifest's commit) carries weak universality, tiny points, coordinates and the weak logarithm. The field is arithmetic algebraic geometry; Stacks is background only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The probe of an abelian scheme in 1.1(a) is built with Jouanolou's device, which is cited as a section of SchemeAndStackFoundations Layer 4 that does not exist, to be added by a roadmap that is not in the merge order.

   An implementer of 1.1 cannot start step (a): the existence of a probe, on which steps (b)–(g) and the whole of 1.5 stand, is taken from "the section on it that TransferToTheTorus adds to SchemeAndStackFoundations Layer 4" (the route of 1.1(a), line 185; the *Needs:* line of 1.1, lines 307–308; the Layer 1 Dependencies, lines 373–374; the contracts "From TauCetiRoadmap.TransferToTheTorus" and "From TauCetiRoadmap.SchemeAndStackFoundations", lines 984–996). I opened `TauCetiRoadmap/SchemeAndStackFoundations/README.md` on main: Layer 4 runs from 4.1 to 4.25 and the word Jouanolou does not occur in the file. A search of every roadmap on main finds the device as a statement nowhere (MotivesAndAlgebraicCycles mentions a Jouanolou torsor only to say it is not a prerequisite), and no open roadmap pull request states it. On the board, `packages/TransferToTheTorus` holds a filed text and a triage only, with no design and no package, and the merge order does not list TransferToTheTorus, so it is not a roadmap this one may consume. The statement used (for a quasi-compact scheme with an ample line bundle, an affine torsor under a vector bundle through which every morphism from an affine scheme lifts) therefore has no owner that can be read today, and the dependency and section checks pass only because the citation names a layer that exists.

   The design stage accepted this as another roadmap's planned work; from the package on, a statement the route needs must be written somewhere. SchemeAndStackFoundations is on main, so the smallest change is to write the unit in this package as a second supplier addition at the end of SchemeAndStackFoundations Layer 4 (the home the filed text gives it, §4.1's layer), in that roadmap's style and generality, with the source the triage of TransferToTheTorus records (Jouanolou, Lecture Notes in Mathematics 341, Lemme 1.5; I did not open it) entered in the manifest, and to cite it as `SchemeAndStackFoundations §<id>` in 1.1(a), on the *Needs:* line of 1.1, in the Dependencies and in the contracts; the contract "From TauCetiRoadmap.TransferToTheTorus" then goes. If instead an earlier package of the family (CrystalsAndSyntomicWindows §1.2(i) uses the same statement) writes the unit first, cite that unit's id. Which roadmap writes it is noted for the human reviewers below, since the filed text names TransferToTheTorus.

**Summary.** The package needs one change before it can be accepted: the route of weak universality (1.1(a), and through it 1.5) rests on Jouanolou's device, which is cited as a section of SchemeAndStackFoundations Layer 4 that no roadmap, open pull request or board package has written, and whose named author, TransferToTheTorus, is not in the merge order. Everything else I checked holds: the Lean file elaborates with `sorry` as its only warning, no theorem in it is padding, the seven sampled sections agree with the formal library at their locators, every worked value recomputes, and the filed text is carried without departure. There are two small corrections and three format notes, none blocking.

## C01 — On the *Needs:* lines and in the Dependencies paragraphs the suppliers' sections are not written in the form the section check reads, so its clean result says nothing about them.

The new supplier section is cited there as "AdicSpacesPartIV Layer F1 (its section on algebraic and weakly complete Čech cochains …)" (lines 308–309 and 374–375) although the prose and the contracts call it `AdicSpacesPartIV §F1.19`, and the four family suppliers are cited without a section sign (`AbelianDualityAndLifting 1.1`, `CrystalsAndSyntomicWindows 2.3`, on the *Needs:* lines of all seven sections). I tried both repairs on a copy: with `AdicSpacesPartIV §F1.19` on line 308 the section check reports that id as not in the supplier's README, and with signs on line 359 it reports thirteen citations of roadmaps it cannot find. Both reports are true of the present state (the unit is applied at the port; the four family roadmaps are accepted designs on the board, not yet readable roadmaps), and no edge is lost by the present form. The correction is for the port: once the unit is in AdicSpacesPartIV and the family roadmaps are readable, write `AdicSpacesPartIV §F1.19`, `AbelianDualityAndLifting §1.1`, `AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5`, `CrystalsAndSyntomicWindows §§1.1, 1.2, 1.6 and 2.3`, `CrystalsAndSyntomicWindowsPartII §1.1` on those lines.

## C02 — Two additions are planned for the end of AdicSpacesPartIV Layer F1, and 3.3(c) cites the other one by a description only.

3.3(c) uses clauses (b) and (c) of "the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1" (lines 586–588, 610–611, 1016–1020). I read that section in the accepted design of AbelianDualityAndLiftingPartII (its contract "From TauCetiRoadmap.AdicSpacesPartIV"): clause (c) is the statement used, for a Noetherian ring weakly complete at `p` with `p` a nonzerodivisor and `R/pR` with free flat modules. It is not yet a unit with an id, and it is planned for the same place as this package's §F1.19. The second of the two to merge renumbers its addition and its citations; when the supplier's unit has its id, 3.3(c), its *Needs:* line and the contract should cite it by that id.

## N01 — The new unit lists clauses (i) and (iii) as bullets and gives (ii) in the paragraph after them.

A reader of AdicSpacesPartIV §F1.19 sees a list that jumps from (i) to (iii). A half-line before the list ("(ii), for all rings, is recorded after the list as the library's") would do, or (ii) could stand between them as a bullet saying the same.

## N02 — "Status, as filed" in the contract for §F1.19 (line 1048) is a process phrase.

"Status:" alone says the same to a reader a year from now.

## N03 — `IsTestRing` in the Lean file shares its short name with Tau Ceti's `TauCeti.IsTestRing`, which is another notion.

Tau Ceti's predicate (`TauCeti/RingTheory/TestRing.lean`) is about absolutely integrally closed reduced rings. The fully qualified names differ, so nothing clashes; a clause in the docstring ("not Tau Ceti's `TauCeti.IsTestRing`") would spare a reader the confusion.

## Questions for the author

- 1.1 is stated for "every commutative group `A` over `Spec K`" with a universal vector extension, 1.5 for "every abelian scheme `A`". The definition of a universal vector extension makes `A` an abelian scheme in both, so the two agree; would 1.1 read more plainly with "abelian scheme" too? (The filed text has the wording of 1.1, so this is an offer, not a request.)
- In the unit, noetherianity of `B†` for `p` not prime is "obtained from the faithful flatness of the `p`-adic completion of `B` over it". I could not check this step beyond the filed text, which calls it a step of the collection; is there a declaration of the formal library to name for it in the contract of §F1.19?

## Verified sound

**Elaboration.** `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean` from the content checkout: no error, six warnings, all `declaration uses sorry` (lines 140, 150, 199, 208, 217, 226). No `set_option`, no sorry'd data (12 definitions, all with bodies), 235 lines, three Mathlib module imports, no machine path in any file of the package.

**Padding probe, all six theorems.** On a copy, each `sorry` replaced by `first | rfl | simp | infer_instance | simp_all | exact?`: all six fail (`exact?` closes none). None restates a definition or a Check. Elaborated types compared with the README statements: 2.2(c) (`IsTrivialMod x a ↔ ∃ w, b.tiny a ha w = x`; `b.tiny a ha v = b.tiny a ha w ↔ a • v = a • w`, both with `a * a = 0` and `[IsCommMonObj G]`), 4.4(f) (existence with `p.Prime`, `IsArcLiftable G p`, `IsTestRing p R`, `IsTrivialMod x ↑p`; uniqueness with `IsTestRing p R`; additivity and naturality with no hypothesis on `p` or `R`): the same generality as the prose.

**Headline theorems.** Weak universality (1.1, 1.5): not stated, named in the module docstring with the missing carrier (universal vector extensions in cocycle form); I searched the pinned Mathlib and Tau Ceti and the Lean files of the roadmaps on main and found no such carrier. Points near zero (2.2(c)): stated. The weak logarithm (4.4(f)): stated, all four clauses. Every backticked name the README gives as this roadmap's (`Points`, `Points.map`, `dualMap`, `scaleEps`, `evalEps`, `TangentBasis`, `TangentBasis.jet`, `TangentBasis.tiny`, `IsTrivialMod`, `IsWeaklyComplete`, `IsTestRing`, `IsArcLiftable`, `TangentBasis.IsWeakLog` and the six theorems) is declared.

**Library names opened at the pins.** Tau Ceti: `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (`AlgebraicGeometry/Cohomology/Cech/Basic.lean`; a cover with affine finite intersections, quasi-coherent `M`), `…subsingleton_cohomologyOn_succ_of_isAffineOpen` (`Cohomology/Affine.lean`), `TauCeti.HopfAlgebra.congruenceSubgroup` (`Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean`), `congruenceQuotientEquiv` and `congruenceCotangentHom` (`…/Quotient.lean`; hypotheses `I * I ≤ J`, `J ≤ I` and lifting along `R → R/J`, trivial at `J = 0`), `pow_pow_mem_congruenceSubgroup_pow_succ` (`…/ProP.lean`), `TauCeti.Dagger.weakCompletion` (for `S` of finite type over any `O` with any `π`, as the unit says), `weakCompletion.quotientPowEquiv`, `weakCompletion.algHom_ext` (`RingTheory/Dagger/WeakCompletion/Quotient.lean`), `weakCompletion.quotientAlgEquiv` (`…/Presentation.lean`, with `IsNoetherianRing` of the weak completion, as the unit uses it), `AdicCompletion.faithfullyFlat_of_le_jacobson`, `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`, `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`, `…topHomologyIso`. Mathlib: `AdicCompletion.flat_of_isNoetherian`, `Ring.jacobson`, `DualNumber.lift`, `TrivSqZeroExt.fstHom`, `TrivSqZeroExt.inlAlgHom`, `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`, `Hom.commGroup` (`CategoryTheory/Monoidal/Cartesian/Grp.lean`). All exist.

**Sampled targets against the source** (OAI26lib, files under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` at the manifest's commit; no locator was flagged unverified).

| target | declarations opened | result |
| --- | --- | --- |
| 1.1 | `WeakUniversality.lean`: class `WeakUniversality`, one field, `DagFinite p K`, `U : A.UVE`, `WTest p R`, `s`, `p : ℕ`; `WeakUniversalityProof.lean`: `instance weakUniversality`, no class argument; `Assembly/BirchSwinnertonDyer.lean`: `WeakUniversality.functionBSD`; `Defs.lean`: `WC`, `WTest` (`p = 0 ∨ IsRegular p`), `DagFinite`; `Unique.lean`: `FunctionOn`, `split_unique`, `universal` | hypotheses and status as stated |
| 1.5 | written in the roadmap; `Unique.lean`: `universal` takes H¹-surjectivity at every dagger-finite base as a hypothesis and `DagFinite p K` only for `h1_descend` | consistent with the remark that dagger-finiteness enters in step (d) only; route recomputed below |
| 2.2 | `TinyExact.lean`: `Faint`, `faint_tiny`, `exists_tiny`, `tiny_eq_iff` (`a • v = a • w`); `First.lean`: `First`, `exists_first`, `add`, `map`, `change`, `unique_mod` (with `IsRegular d`) | as stated |
| 3.3 | `CoordMake.lean`: `exists_of_aBasis` (basis indexed by `Fin U.n`); `ModelCoord.lean`: `Coord.exists_of_ffree` (`[Nontrivial k]`), `ffree`, `exists_coord`, `exists_coordB` | as stated, the nonzero ring included |
| 3.6 | written in the roadmap; rests on `exists_of_aBasis` and CrystalsAndSyntomicWindows §2.3(f), (g) | both directions recomputed below |
| 4.4 | `HasLog.lean`: `HasLog` (`dvd`, `first` at `p^(n+1)`), `exists_log` (`p.Prime`, `ArcLiftable`, `WTest`, `Faint p x`), `unique` (`WTest`), `add`, `map`; `Interpolate.lean`: `ArcLiftable` (kernel inside `pT`, `WC p T`), `interpolate`; `Arc.lean`: `Arc` (the seven data and five laws of 4.4(c)), `exists_arc` (`p.Prime`, `GoodTest`); `Moment.lean`: `primitive_moment` | as stated; no oddness in existence |
| 4.7 | written in the roadmap; `HasLog.unique` uses `hausdorff` and regularity only | both clauses recomputed below |

Also read: Stacks, Proposition 27.13 (Tag 01Q3), condition (5), for a quasi-compact scheme (Stacks line 1942–1954), as the unit uses it on `ℙ^ι` over `R`; OAI26TCD §13.3.1 and Definition 13.10 (OAI26TCD line 3399–3407, the page before the one headed 69): curves in a smooth commutative formal group over a finite field, another object, as 4.4 says.

**Adversarial table** (sampled targets, headlines, the target the finding touches).

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| Conventions Check, `𝔾_m` over `ℤ/4`, `a = 2` | `v = 0, 1`; additivity | `tiny_2(0) = 1`, `tiny_2(1) = 3`; `(1+2v)(1+2w) = 1 + 2(v+w) + 4vw = 1 + 2(v+w)` | true |
| Conventions Check, normalisation on `𝔾_m(ℤ_3)`, `x = 4` | `m = 1`; rescaled candidate `3v` | `4⁹ mod 81 = 28 = 1 + 9·3`; `3236·81 + 28 = 262144 = 4⁹`; `1 + 9·9 = 82 ≡ 1 ≠ 28` | true; excludes the rescaled logarithm |
| 1.1, Checks | `p = 0`; `A = Spec K` | at `p = 0`: `⋂ 0ⁿA = 0`, sum `x₀`, so every ring is a test ring and `B† = B`; `n = 0`: only point `0`, cocycle `0`, splitting `0` | true; (1)–(3) reduce to the definition |
| 1.1(a) probe | fibres of `P ×_A Q → A`; `B ⊗_K k` | product of two affine spaces, connected; `Y_k` smooth, connected, with a rational point, so integral | sound given the device; the device is R01 |
| 1.5 route | `K = 𝔽_p(t)`; `K = ℚ`; the step `J·K = K` | a field finitely generated as a ring is finite, so `𝔽_p(t)` is not dagger-finite; over `ℚ`, `p` a unit gives `⋂ pⁿR = R`, `R = 0`; `1 = Σ a_j f_j` puts `Spec K₀` inside the open locus | true; steps (5), (6) use nothing of `K` beyond testers and the universality of `U` |
| 2.2(c), theorem | `a = 0`; `𝔾_a`; `𝔾_m` over `ℤ/4`; `ℤ/8`, `a = 2` | `a = 0`: only `0`, all `tiny_0` equal; `𝔾_a`: `tiny_a(v) = av`, subgroup `aR`; `ℤ/4`: `1 + 2v = 1 + 2w ⇔ 2v = 2w`; `ℤ/8`: units `{1,3,5,7}`, every square is `1` (Klein), `aR = {0,2,4,6}` cyclic | true in both directions; `a² = 0` needed |
| 2.2(c), route | joint quotient of `ε ↦ 0` and `ev_a` | image of `x + yε` is `(x, x + ya)`; kernel `Ann(a)·ε`; at `q(ε) = (0, a)`: `0 = k(a)`; `ker f ∩ ker j`: `x = 0`, `y ∈ Ann(a)`, so `(0, ya) = 0` | each step holds |
| 2.2(d)(i) | `p ∣ a` | `a² ∈ (pa)`, so `φ(a)² = 0`; `p·tiny_φ(a)(v) = tiny_φ(a)(pv)`, and `φ(a)·p·v = 0` | true |
| 2.2(e)(iv), Check | `R = ℤ[y]/(2y)`, `𝔾_a`, `d = 2` | `2φ(y) = φ(2y) = 0`, so `y` and `0` are both first-order parts of `0`; `R/2 = 𝔽₂[y]`, `y ≠ 0` | true; regularity needed |
| 2.2(f), Check | `𝔾_m` over `ℤ[[t]]`, `x = 1 + dt` | `d/(1+dt) − d = −d²t/(1+dt)` | true |
| 3.6 | `K = 0`; a field; converse with basis `b` | `K = 0`: module `0 = Kⁿ`; over a residue field the basis has `n` elements | both directions hold |
| 4.4(b)(i), Checks | `(p, m) = (2,1), (2,3), (3,2), (2,2)` | `2 ∣ 2`, `4 ∣ 8`, `3 ∣ 9`; `3 = 1 − 2·(−1)` a unit, so `3 ∣ 4` | true |
| 4.4(b)(ii), Check | `R = ℤ_p`, `z = X²` | `L(2X) = 2·p/2 = p`; `p·p = p² = z(p) − z(0)` | true |
| 4.4(e), route | `d = pt` | `ρ(d) = p²`, `λ(d) = 0`; `ker q ⊂ dS ⊂ pS` | holds |
| 4.4(f), existence route | `e = pᵐ`, `d = p^(m+1)` | `e·v_i − d·L(δw_i) = d²L(u)`; `d·L(δw_i) = e(ρ(w_i) − λ(w_i))`; `d² = e·p·d`; cancel `e`: `v_i − ρ(w_i) + λ(w_i) = p·d·L(u)` | holds |
| 4.4(f), headline in Lean | `p = 0`; `p = 1`; `R = 0`; `p = 0` in `R` | `p = 0`: `span{0ⁿ} = ⊥` for `n ≥ 1`, sum `x₀`, every ring weakly complete; `p = 1`: only `R = 0`; `R = 0`: one point; `p = 0` in `R`: `x = 1`, `v = 0` | no degenerate failure |
| 4.4, Checks | `−1 ∈ 𝔾_m(ℤ₂)`; `4 ∈ 𝔾_m(ℤ_3)`, `m = 2` | `(−1)^(2^(m+1)) = 1`, `v = 0`; `4²⁷ mod 729 = 568 = 1 + 27·21`; `3 − 9/2 + 9 − ⋯ ≡ 21 mod 27`, `≡ 3 mod 9` | true |
| 4.4, Comparison | degrees `n = 2`, `n ≥ 3`; where oddness enters | `n(m+2) − ord_p(n) − (2m+2) = (n−2)(m+2) + 2 − ord_p(n)`: `2` at `n = 2`, positive after; `e > e/(p−1)` needs `p > 2` | true |
| 4.7(i), (ii), Checks | `ℤ`, `p = 3`, `m = 1`; `ℚ`; `ℤ/4` on `𝔾_m` | `2 ∤ 3` in `ℤ`; in `ℚ` only `T = 0` has `p^(2m+2) = 0`; `ℤ/4`: `1 + 2^(m+1)·2 = 1`, so `0` and `2` are both weak logarithms of `1` | true; each hypothesis needed |
| AdicSpacesPartIV §F1.19, Checks | `ι` a point; `p = 0`; `p = 1` | `ℙ^ι = Spec ℤ`, one chart, `R′ = R′†`; `A† = A`; only the zero ring, `X` empty | true |

**Supplier citations of the sections** (the family's four roadmaps read in their accepted designs on the board, the others on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting 1.1 | yes, design | yes: (a) groups over a base, (a3) good projective groups are the projective abelian schemes | |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes, design | yes: (a)(ii) extension property and `W/pⁿW = A/pⁿA`, (iii) dagger-finite rings Noetherian and `R′†` dagger-finite | |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | yes, design | yes: (b) vector extensions, (c) universality for a class of rings | |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | yes, design | yes: (d) testers, (h)(i), (ii) descent with `K` dagger-finite, (i) lifting | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes, main | yes: `rational_point_component` | |
| 1.1 | SchemeAndStackFoundations Layer 4 (Jouanolou's device) | no | no | R01 |
| 1.1 | AdicSpacesPartIV Layer F1 (the Čech section, §F1.19) | the unit of this package | yes: (i), with (ii) as Tau Ceti's | C01 |
| 1.5 | AbelianDualityAndLifting 1.1 | yes, design | yes | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes, design | yes: `K₀†` dagger-finite, unique extension to `K₀†` | |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | yes, design | yes: (d) | |
| 1.5 | SchemeAndStackFoundations §§0.8 and 0.9 | yes, main | yes: `flat_proper_fibre_loci`, `rational_point_component`, `finite_presentation_limits` (smooth, proper, closed immersion inherited) | |
| 2.2 | AbelianDualityAndLifting 1.1 | yes, design | yes: (g) tangent modules | |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | yes, design | yes: (g) tangent bases, natural `R`-linear isomorphisms | |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | yes, design | yes: (e) `dlog_D = G(edge_D) − G(edge_0)`, additive, for every ring | |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes, main | yes: `Spec(B ×_C A′)` for `B → C` onto and `A′ → C` finite, and the unique map from a Ferrand square | |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | yes, design | yes: (b) reductions, (d) free flat modules | |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | yes, design | yes | |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | yes, design | yes: (e) models, with the fields 3.3(c) lists | |
| 3.3 | AdicSpacesPartIV Layer F1 (weak completeness relative to a subring) | planned in the supplier's accepted design | yes: its clause (c) | C02 |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | yes, design | yes: (a), (e), (f), (g) | |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | yes, design | yes: (f) dimension `n` over a field; (g) a finite basis at the identity extends, for `G` smooth | |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | yes, design | yes | |
| 4.4 | AbelianDualityAndLifting 1.1 | yes, design | yes | |
| 4.4 | AbelianDualityAndLiftingPartII 1.1 | yes, design | yes: `1 − pa` a unit; `p` a nonzerodivisor of `W` when of `A` | |
| 4.4 | CrystalsAndSyntomicWindows 1.2 | yes, design | yes: (i), kernels in the radical of `pR` cover kernels in `pT` | |
| 4.4 | CrystalsAndSyntomicWindows 1.6 | yes, design | yes: a derivation with `d(C) ⊂ C` extends uniquely; `C` the image of `ℤ` | |
| 4.4 | CrystalsAndSyntomicWindows 2.3 | yes, design | yes | |
| 4.4 | CrystalsAndSyntomicWindows 1.1 | yes, design | yes: (e), (f)(i), for a Check | |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | yes, design | yes | |
| 4.4 | HeightsRationalPointsAndObstructions §§1.15b and 1.16 | yes, main | yes: identity charts on `(𝔪^r)^g`; unique logarithm, denominators dividing `n`, isomorphism for `r > e/(p−1)`, the `p = 2` torsion Check | |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | yes, design | yes | |
| AdicSpacesPartIV §F1.19 | §F1.5 (*weak-completion*, *weak-completion-presentation*) | yes, main | yes: (b) noetherian, (d) parameter in the Jacobson radical | |

ReductiveGroupsPartII §RG2.0.3 (cited in 2.2(c) for a name) exists on main under the heading "integral points and congruence subgroups".

**The supplier addition.** `additions.json` has one record, for AdicSpacesPartIV, Layer F1, id F1.19; on main the layer's last unit is `### F1.18`, the file mentions neither F1.19 nor F1.20, and the unit has the form of F1.18 (a heading, a bold label with an italic tag, a *Needs:* line, Checks) with no record line. It is general (every `p`, every dagger-finite `R`, every closed subscheme of `Spec R × ℙ^ι`, every quasi-coherent `F`); it belongs beside the weak completions of §F1.5; its one source locator, Stacks Tag 01Q3 (5), is given by this README's references; its Checks hold (table above). No roadmap on main and no open pull request states a comparison of algebraic and weakly complete Čech cochains (searched by "weakly complete", "dagger-finite", "Čech" with "dagger").

**Duplication audit.** Searched the roadmaps on main and the open roadmap pull requests for "weak logarithm", "tiny point", "arc-liftable", "weak universality" (no match anywhere) and "universal vector extension" (matches only in roadmaps on other statements); the pinned libraries for `TangentBasis`, `IsWeakLog`, `IsArcLiftable`, `IsTrivialMod`, `IsWeaklyComplete` (none; `IsWeaklyCompleteFG` of AdicSpacesPartIV is the finitely generated notion over a discrete valuation ring). The affine cases of 2.2(c)–(e) in Tau Ceti are cited, not restated, and the statements here are for groups that need not be affine. 2.2(a) is cited to NeronModelsAndSemistableAbelianVarietiesPartII §1.1 as its case of two surjections.

Overlap check: read TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartIII, DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII; nothing shared.

**Dependency check.** Output: `depcheck: 179 roadmaps, 1072 edges, 0 problem(s)`. No UPWARD or CYCLE line. **Section check.** Output: `sections: 0 finding(s)` (see C01 for what it does not look up).

**Downstream use.**

- Downstream use: weak universality (1.1), taken from the filed headline and the consumers CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTermsPartIV, 6 clauses: `K` dagger-finite at `p` → AbelianDualityAndLiftingPartII §1.1(a); `A` over `Spec K` → AbelianDualityAndLifting §1.1(a); universal vector extension of rank `n` → AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c); test ring `R` and `s` → AbelianDualityAndLiftingPartII §1.1(a); universal for the test rings over `s` → AbelianDualityAndLiftingPartII §1.2(c), written out in 1.1; the route's probe → 1.1(a), whose device has no provider (R01). Not in Lean, by the docstring's reason, which holds at the pins.
- Downstream use: the weak logarithm (4.4(f)), taken from the filed headline and the consumer CrystalsAndSyntomicWindowsPartIV, 6 clauses: `p` prime → Mathlib `Nat.Prime`; `G` with a tangent basis → 2.2(b), `TangentBasis`; arc-liftable → 4.4(d), `IsArcLiftable`; test ring → `IsTestRing`; `x` trivial modulo `p` → 2.2(c), `IsTrivialMod`; weak logarithm, unique, additive, natural → 4.4(a), `TangentBasis.IsWeakLog`. In Lean as four theorems; the statement needed no hypothesis the README lacks.
- Downstream use: points near zero (2.2(c)), 3 clauses: `a² = 0` → hypothesis `ha`; tiny points → 2.2(b), `TangentBasis.tiny`; trivial modulo `a` → `IsTrivialMod`. In Lean as two theorems.

**Filed text.** Compared section by section with the filed text (board issue 45403): Scope and statuses; Owned elsewhere; Notation; §1 with its steps (a)–(g), its addition and its Check; §2(a)–(f); §3(a)–(d); §4(a)–(g) with the Comparison, the manuscript contact and the Check; Why it matters. All statements, statuses and hypotheses are carried. Three things are placed or worded otherwise and are no departure: the addition filed "at AdicSpacesPartIV §F1.8" stands at the end of that layer as §F1.19, where an addition goes; the inline arguments of the filed §4(c) (regularity of `p` on the dagger ring, extension of a derivation) are carried as citations of their owners, AbelianDualityAndLiftingPartII §1.1(a) and CrystalsAndSyntomicWindows §1.6; and ReductiveGroupsPartII §RG2.0.3, filed on the Needs of §2 for a name, is cited in 2.2(c) and the contracts and not on the *Needs:* line, which holds prerequisites only. Beyond the filed text the package states 1.5, 3.6 and 4.7, further Checks and the Lean file; each was reviewed above.

Filed text: 9 sections compared; departures: none

Source independence: 9 passages compared with 3 sources (the statement of 1.1, the definitions of test rings and dagger-finite rings, 2.2(c), 2.2(e), 4.4(a), 4.4(c), 4.4(d) against the docstrings and declarations of the formal library; the reference entry against Stacks 01Q3 (5); the manuscript contact against OAI26TCD Definition 13.10), none shared beyond formulas and standard names; largest share OAI26lib, 26 of 30 locator groups; contents compared with OAI26lib's folders: independent (its WeakCompletion folder serves Layer 1 and the unit, its CrystallineCohomology folder is divided over Layers 2, 3 and 4 by what the weak logarithm needs).

Research link: The layers supply the crystal of a universal vector extension and the syntomic window comparison used in OpenAI's 2026 formal proof that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; this rests on the README's Summary and on OAI26lib, Assembly/BirchSwinnertonDyer.lean.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of importance here: OAI26lib (github.com/openai/math, not refereed, read at the manifest's commit) carries weak universality, tiny points, coordinates and the weak logarithm. The field is arithmetic algebraic geometry; Stacks is background only.

## Not verifiable

- Jouanolou, Lecture Notes in Mathematics 341, Lemme 1.5: not opened (the package does not cite it; the triage of TransferToTheTorus records it as paywalled). R01 rests on the absence of the section, not on the source.
- The routes marked T2 were checked against the signatures and proof skeletons of the formal library read as text; nothing of that library was built.
- The noetherianity of `B†` for `p` not prime, in the route of the unit, could be compared only with the filed text (see the questions).
- The four family suppliers were read in their accepted designs; their packages may move a clause letter cited here.
- The pull request's author was not named to me, so no comparison with the sources' authors was made; the maintainers' decision covers the source.

Automatic checks set aside as false positives: the report that AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII exist on no main and in no open roadmap pull request (they are accepted designs on the board, earlier in the merge order); the report that AdicSpacesPartIV has no F1.19 (it is this package's addition); the four theorem names reported as found in no library (they are this roadmap's own declarations).

## Source issues

- none

## For the human reviewers

- Ownership: the filed text (board issue 45403) assigns Jouanolou's device to TransferToTheTorus, which has no design and is not in the merge order. R01 asks this package to write the unit; CrystalsAndSyntomicWindows §1.2(i) needs it too.
- Merge order: CrystalsAndSyntomicWindowsPartVI stands directly before this roadmap, and its design cites this roadmap (good test rings; probes of §1.1(a)); the order of the two looks reversed.
- Licence: OAI26lib is Apache-2.0 by its repository. `TangentBasis.tiny_eq_tiny_iff` has the statement shape and binder names (`b`, `a`, `ha`, `v`, `w`) of its `tiny_eq_iff` (CrystallineCohomology/TinyExact.lean); the other declarations differ in names and structure.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f4d8e2d403a6a4afeccae1bcf090064db1bd2a42", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
