# Design report: DESIGN-CrystalsAndSyntomicWindowsPartIII

## 1. What the design covers

`packages/CrystalsAndSyntomicWindowsPartIII/design/README.md` and `design/plan.json` design Part III of the
CrystalsAndSyntomicWindows family in four layers, each named by its mathematics. Layer `k` holds the family's
`§k` of this part as section `k.k`, with the clause letters kept, so the consumers' citations ("Part III
§2(c)", "§3(c)", "§4(f)", …) land on 2.2(c), 3.3(c), 4.4(f).

- **Layer 1, weak universality of universal vector extensions.**
  - 1.1 (filed §1): the headline and its steps (a) probes of an abelian scheme, (b) transitions and
    H¹-surjectivity, (c) dagger-finite bases, (d) descent of the base, (e) splitting, (f) functions on `E`,
    (g) assembly.
  - 1.5 (added): weak universality over every base ring `K` (triage G1).
- **Layer 2, gluing of points and points near zero.** 2.2 (filed §2), clauses (a)–(f).
- **Layer 3, coordinates of universal vector extensions.**
  - 3.3 (filed §3), clauses (a)–(d).
  - 3.6 (added): coordinates exist exactly when the tangent module at the identity is free (triage G4).
- **Layer 4, the weak logarithm.**
  - 4.4 (filed §4), clauses (a)–(g), the Comparison with the formal logarithm, the manuscript contact.
  - 4.7 (added): divisibility and uniqueness under weaker hypotheses (triage G3).
- **One addition to a roadmap on main:** the comparison of algebraic and weakly complete Čech cochains on
  projective schemes over dagger-finite rings, clauses (i) and (iii), as a new section at the end of
  AdicSpacesPartIV Layer F1. It is written in full under "Exact supplier contracts" and is the plan's one gap.
  Clause (ii) is Tau Ceti's and is cited, not added, as filed.

Layers 1, 2 and 3 are independent; Layer 4 uses Layers 2 and 3. No `Suggested.lean` is written at this stage,
so the README backticks no name of this roadmap's own; every backticked name is a Mathlib or Tau Ceti
declaration checked at the pins (§7).

Validator (`tauceti_roadmap_worker.lanes.design.validate_plan` on `design/plan.json`): `[]`.
Summary line: `design of CrystalsAndSyntomicWindowsPartIII: 4 layers, 7 targets, 20 tests, 1 gap (1 for
suppliers)`. The plan has 29 targets at clause level; the README count of 7 is the seven `### k.n` sections.

## 2. Decisions on the triage (target.md), each checked

- **Layering.** The triage's suggestion was Layer 1 = 1.1, 1.2, 1.3 and Layer 2 = 2.4. A layer holding weak
  universality, points near zero and coordinates together has no single mathematical subject. Its own
  condition, that the minor ids stay, is kept by ids 1.1, 2.2, 3.3, 4.4.
- **C1 (applied).** The regularity of `p` on `(R[X])†` in 4.4(c) cites AbelianDualityAndLiftingPartII
  §1.1(a) ("`p` is a nonzerodivisor of `W` if it is one of `A`", in the ADL-II design at board PR head
  0480525). Only the flatness of `R[X]` over `R` is argued in place.
- **C2 (applied).** The object of 1.1(a) is always "probe of an abelian scheme". A Conventions bullet says so.
- **C3.** No comparison line. CrystalsAndSyntomicWindowsPartVII does not cite this part.
- **C4.** The addition goes at the end of AdicSpacesPartIV Layer F1, which holds both §F1.8 and §F1.17. The
  contract says it belongs with §F1.8 and that §F1.17(a) is its affine neighbour.
- **G1 (added as 1.5).** Route written here:
  - descend `A` to a finitely generated `K_λ` (SchemeAndStackFoundations §0.9, *finite_presentation_limits*);
  - shrink to `K₀ = K_λ[a_j]` so that every fibre is geometrically integral (SchemeAndStackFoundations §0.8,
    *flat_proper_fibre_loci* and *rational_point_component*);
  - pass to the dagger-finite `K₀†`;
  - transport probes and transitions along base change;
  - finish with 1.1(e) and (f).

  The triage's open point, that the descended probe keeps the factorisation property, is settled in step
  (4): `P₀ ×_(A₀) A = P₀ ×_(K₀) K`. The step for geometric connectedness of the fibres uses the openness of the
  geometrically integral locus. SchemeAndStackFoundations §0.9 does not list geometric connectedness among
  its descended properties.
- **G2 (not planned; proposed Part II, §5).** The kernel of `G(R) → G(R/J)` for `J² = 0` and `G` not affine
  needs either the identification of lifts along a first-order thickening with `Hom(e^*Ω, J)` or a smoothness
  hypothesis that a tangent basis does not give.
  - For `G` not affine, I found no route from the tangent basis alone. The joint-quotient argument reduces the
    question to the kernel of `G(R ⊕ J) → G(R)`, and identifying that with `J^I` again needs one of the two
    inputs above.
  - Tau Ceti's `TauCeti.AlgebraicGeometry.ThickeningLift.instAddTorsor` gives the torsor of lifts, but its
    docstring says the sheaf identification is not formalised.
  - For affine `G` the general form is Tau Ceti's `TauCeti.HopfAlgebra.congruenceQuotientEquiv` at the
    ideals `J ⊇ 0`. 2.2(c) says this for `J = aR`.
  - The filed theorem (`J = aR`) is unaffected.
- **G3 (added as 4.7).** It is read off the routes, as the triage says. The library's `HasLog.unique`
  (CR/HasLog.lean, file line 107) uses only regularity and separatedness.
- **G4 (added as 3.6).** Both directions are written in the section, including `K = 0`.

## 3. Ownership and overlaps

- **Ownership, by object.** I ran `roadmaps grep -i --readme-only` over main and the open heads for
  Jouanolou, weakly complete, dagger-finite, the square-zero kernel of reduction, weak logarithm, and
  Ferrand/two quotients.
  - Weak logarithm, tiny points, first-order parts, arc-liftability and H¹-surjectivity: no hit anywhere.
  - Jouanolou: only Bertini (Jouanolou 1983), Busé–Jouanolou resultants and the prose of
    SchemeKTheoryOperations and MotivesAndAlgebraicCycles. The device has no statement on main; its planned
    owner is TransferToTheTorus's Addition (4)(ii).
  - "dagger-finite" hits are AdicSpacesPartIV's *dagger-finite-extension* labels, another notion.
  - Ferrand pushouts: NeronModelsAndSemistableAbelianVarietiesPartII §1.1, cited as the home of 2.2(a).

  This roadmap owns weak universality, probes of abelian schemes, tiny points, congruence subgroups of groups
  given by their points, first-order parts, coordinates and the weak logarithm. The family's triage briefs
  (ADL-II, CSW I, CSW IV) assign them here, and nothing else states them.
- **Open pull requests touching cited roadmaps.**
  - AdicSpacesPartIV: #6810.
  - NeronModelsAndSemistableAbelianVarietiesPartII: #4629, #6810.
  - HeightsRationalPointsAndObstructions: #3027, #6810, #7685, #8224.
  - ReductiveGroupsPartII: #3027, #6810, #9115.

  At each head the cited headings are unchanged: Layer F1, §§F1.5, F1.8, F1.17 and F1.18; §1.1 "ferrand
  geometric pushouts"; §§1.15b and 1.16; §RG2.0.3. None drops an id this README cites.
- **Family suppliers.**
  - AbelianDualityAndLifting: design board PR #48149, head 2aa1c3b, §1.1.
  - AbelianDualityAndLiftingPartII: design board PR #48143, head 0480525. It has §§1.1, 1.2 and 3.5, and its
    Addition 5 is the "section added at the end of Layer F1 (… weak completeness relative to a subring)".
  - CrystalsAndSyntomicWindows: design board PR #48147, head 1192303, §§1.1, 1.2 and 2.3. The clause letters
    cited here are present: 1.1(e), 1.1(f)(i), 1.2(a), 1.2(d), 1.2(h), 1.2(i), 2.3(a), 2.3(e), 2.3(f),
    2.3(g).
  - CrystalsAndSyntomicWindowsPartII and TransferToTheTorus: triage only. Their triages bind 1.1 (CSW II
    clauses (c)–(e)) and the label "Addition (4)(ii)" to SchemeAndStackFoundations §4.1.

  None of these suppliers is on main, in a roadmap PR or in ORDER.txt.

## 4. Dependency check and section check

Dependency check (`gate --candidate … --only CrystalsAndSyntomicWindowsPartIII`), final README:

```
candidate: CrystalsAndSyntomicWindowsPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1022 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

Section check (`gate --sections`), final README, against content main 7614413eb112: 23 findings. All 23 are
`UNRESOLVED … no roadmap has that name`, for the four board-only family suppliers:

- AbelianDualityAndLifting §1.1 (README lines 286, 340, 505, 767);
- AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5 (lines 287, 340, 577, 600, 767, 792);
- CrystalsAndSyntomicWindows §§1.1, 1.2 and 2.3 (lines 288, 341, 506, 579, 599, 768, 769);
- CrystalsAndSyntomicWindowsPartII §1.1 (lines 506, 770).

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The citations of AdicSpacesPartIV Layer F1,
SchemeAndStackFoundations §§0.8, 0.9 and Layer 4, NeronModelsAndSemistableAbelianVarietiesPartII §1.1 and
HeightsRationalPointsAndObstructions §§1.15b and 1.16 resolve.

These lines are sequencing, not defects of the README. The suppliers are the family's earlier parts, with
designs under review (ADL, ADL-II, CSW I) or triage only (CSW II). The brief lets this roadmap state a supplier's
section itself only when the owner is completed or in a pull request. Stating them here would make two owners
of what the suppliers' triage briefs bind them to state. Citing them unsigned would hide the edges.

Proof that the citations are right:

- I built a scratch clone of content at 7614413eb112 with the three supplier design READMEs (fetched from their
  board PR heads) in their folders. For CSW II I used a placeholder README with the one heading `### 1.1` that
  its triage binds.
- `gate --sections … --content <clone>`: `sections: 0 finding(s) against 844db20a018e`.
- Negative control: the same with `AbelianDualityAndLiftingPartII §§1.1 and 1.97` on README line 287 gives
  exactly one line, `UNRESOLVED: … AbelianDualityAndLiftingPartII §1.97: not in the README`.

So the 23 lines clear once these suppliers are roadmap pull requests with the ids their designs carry.

The additions are cited on Needs lines in the title form:

- `AdicSpacesPartIV Layer F1 (its section on algebraic and weakly complete Čech cochains …, which this roadmap
  adds)`;
- `AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring, which
  AbelianDualityAndLiftingPartII adds)`;
- `SchemeAndStackFoundations Layer 4 (its section on Jouanolou's device, which TransferToTheTorus adds)`.

Full gate on a scratch copy (README, a placeholder `Suggested.lean`, `metadata.toml`): every check is 0
except `depcheck=1` and `git=1`. `depcheck` says "NOT IN ORDER", which is expected at the design stage; `git`
fails because the scratch copy is not a git repository.

`roadmaps resolve`: the only leads are the four board-only family suppliers, and no Lean name is reported. The
resolver skips library names, so §7 checks them by hand.

## 5. Proposed Part IIs

**Square-zero kernels of groups given by their points.** For a commutative group `G` over `Spec K` with a
tangent basis indexed by `I`, and an ideal `J` with `J² = 0`, identify `ker(G(R) → G(R/J))` with `J^I`
naturally in `(R, J)`. The inputs are:

- the identification of lifts along a first-order thickening with `Hom(e^*Ω, J)`, of which Tau Ceti has the
  torsor (`TauCeti.AlgebraicGeometry.ThickeningLift.instAddTorsor`) but not the sheaf identification;
- the joint-quotient reduction `R ×_(R/J) R = R ⊕ J`, which follows from 2.2(a).

2.2(c) is its principal case, and Tau Ceti's `TauCeti.HopfAlgebra.congruenceQuotientEquiv` is its affine case.

## 6. Gaps

One gap, `gap:weakly-complete-cech-comparison`:

- supplier `AdicSpacesPartIV`, section "Layer F1: dagger geometry and overconvergent de Rham complexes";
- needed by 1.1(c);
- statement, route, Checks and own prerequisites written under "From TauCetiRoadmap.AdicSpacesPartIV" in the
  README.

It is general: projective schemes over dagger-finite rings, every quasi-coherent module, every `p ∈ ℕ`.

Its prerequisites lie in AdicSpacesPartIV itself or in the pinned libraries:

- ADL-II's added section on weak completeness relative to a subring, in the same layer, so no edge leaves
  AdicSpacesPartIV for a later roadmap;
- the two facts on dagger rings the filed text asks to be written out in the route itself (base change along
  a surjection, and flatness of `C → C†`). They are written there, with Tau Ceti
  `TauCeti.Dagger.weakCompletion.quotientAlgEquiv`, Mathlib `AdicCompletion.flat_of_isNoetherian` and
  Tau Ceti `AdicCompletion.faithfullyFlat_of_le_jacobson`.

The route also needs that every quasi-coherent module on `ℙ^ι_R` is a quotient of a sum of negative twists.
This is cited to the Stacks project, Tag 01Q3, condition (5), which I read in the fetched chapter (Stacks
extraction lines 1942–1976). Tau Ceti has only the finite-type case
(`AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`).

## 7. Library declarations checked at the pins

Pins: Mathlib 9a422c5b432b, Tau Ceti f98bd9c3c208.

**Mathlib:**

- `DualNumber`, `DualNumber.lift` (Algebra/DualNumber.lean:46, 147);
- `Derivation`;
- `IsRegular` (Algebra/Regular/Defs.lean:52);
- `Ideal.Quotient.mk` (RingTheory/Ideal/Quotient/Defs.lean:83). The first draft wrote `Ideal.Quotient`, a
  namespace; it was corrected.
- `Polynomial`, `Polynomial.derivative` (Algebra/Polynomial/Derivative.lean:52);
- `Ring.jacobson` (RingTheory/Jacobson/Radical.lean, in `namespace Ring`);
- `Module.Flat` (RingTheory/Flat/Basic.lean:114);
- `AdicCompletion.flat_of_isNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean:375).

**Tau Ceti:**

- `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen` (Cohomology/Affine.lean:270);
- `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (Cohomology/Cech/Basic.lean:116);
- `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology` and `.topHomologyIso`
  (Cohomology/ProjectiveSpace/LaurentCech.lean:376, 690);
- `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`
  (ProjectiveSpectrum/TwistingSheaf/GlobalGeneration.lean:94, finite type, `CompactSpace`);
- `TauCeti.Dagger.weakCompletion.quotientAlgEquiv` (RingTheory/Dagger/WeakCompletion/Presentation.lean:177,
  for a finitely generated algebra with a Noetherian weak completion);
- `AdicCompletion.faithfullyFlat_of_le_jacobson` (RingTheory/AdicCompletion/Flat/Basic.lean:54, assumes
  flatness);
- `TauCeti.HopfAlgebra.congruenceSubgroup` (Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean:70);
- `TauCeti.HopfAlgebra.congruenceCotangentHom` and `.congruenceQuotientEquiv` (Quotient.lean:138, 264).
  `congruenceQuotientEquiv` needs `I·I ≤ J`, `J ≤ I` and lifting along `R → R/J`; at `J = ⊥` all three hold
  for `I = aR`, `a² = 0`.
- `TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ` (ProP.lean:101): affine, any ideal `I ∋ p`,
  written multiplicatively.

The README's Lean name claims are therefore only library names. The formal library's declaration names appear
unbackticked, as locators.

## 8. Adversarial pass

One row per statement. Values are computed in the instances named.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 headline | `p = 0`; `p = 1`; `A = Spec K` (`n = 0`) | `p = 0`: every ring has `⋂ 0ⁿA = 0` and is a test ring; dagger-finite at 0 is finite type over `ℤ` (`B† = B` at 0); statement = definition. `p = 1`: only the zero ring is weakly complete, so test rings = `{0}` and the statement is empty. `n = 0`: the only point is 0, so `c(φ; 0) = 0` forces `c = 0`, the splitting is 0, `g` is constant | holds | `p = 0` and `n = 0` added as Checks |
| 1.1(a) probes | `A = Spec K`; `A` of positive dimension; `B ⊗_K k` domain | `Spec K` is its own probe (identity: affine, smooth, connected fibres, factorisation). A positive-dimensional proper `A`, `K ≠ 0`, is not affine, so not its own probe. `Y_k → A_k` smooth onto connected `A_k` with affine-space fibres, so `Y_k` is connected; it has a rational point (lift of 0), so it is geometrically integral (SSF §0.8) | holds | domain argument written out (filed leaves it implicit) |
| 1.1(b) H¹-surjectivity | trivial transitions | `c = 0` is `a = 0`, `b = 0` | definition | none |
| 1.1(c) dagger-finite bases | `ι` = one point (`X` affine) | one chart, so cocycles vanish; local functions for WC rings on `Spec R′` come from `R′† = R′` (`R′` a quotient of dagger-finite, weakly complete) | consistent | none |
| 1.1(d) descent | `K` not dagger-finite | the route needs `s(K)` in a dagger-finite subring (CSW I 1.2(h)(ii)); the hypothesis is used | hypothesis needed by this route | G1 added as 1.5, via `K₀†` |
| 1.1(e) splitting | `c` restricted from all rings | `g` = the splitting on all rings gives `g′(y) − g′(x) = 0` on matched pairs, so `a = 0`, `c′ = 0`, `f = 0`, and the result is the restriction | consistent | none |
| 1.1(f) functions on `E` | `T = ℤ/pᵐ` | `pᵐ = 0`, so every ring over `T` is weakly complete; a function on `E` for WC rings is one for all rings over `T`, hence 0 | holds | none |
| 1.5 any base | `K = 𝔽_p(t)`; `K = ℚ` | `𝔽_p(t)`: not dagger-finite (a dagger-finite ring with `p = 0` is a quotient of `B/pB`, finitely generated; a field finitely generated as a ring is finite); 1.5 covers it. `ℚ`: a test ring at prime `p` under `ℚ` has `pⁿR = R`, so `R = 0` | holds; both Checks | added |
| 1.5 spreading step | `J·K = K` | `V(J)` has empty preimage in `Spec K`, so `1 = Σ a_j f_j`; then `K₀ = K_λ[a_j]` maps into `Ω` | holds | route written |
| 2.2(a) gluing | `R = ℤ` and `R = ℤ/6` with `f`, `g` onto `ℤ/2`, `ℤ/3` | `R = ℤ`: `ker f ∩ ker g = 6ℤ ≠ 0`, and `ℤ → ℤ/2 × ℤ/3` is not injective (`6 ↦ 0`), so (i) fails for `X = Spec ℤ[t]` (points `0` and `6`). `R = ℤ/6`: kernels meet in `0`, `C₀ = 0`, and `ℤ/6 = ℤ/2 × ℤ/3`, so any two points glue | holds; the kernel hypothesis is used | none |
| 2.2(b) jets, tiny | `𝔾_m`, `𝔾_a` over `ℤ/4` | `jet(v) = 1 + vε`, `tiny_2(v) = 1 + 2v`; `(1+2v)(1+2w) = 1 + 2(v+w)` since `4 = 0`; `tiny_0(v) = 1`; `𝔾_a`: `tiny_a(v) = av` | laws hold | convention Check |
| 2.2(c) theorem | `a = 0`; `𝔾_m/ℤ/4`, `a = 2`; `𝔾_m/ℤ/8`, `a = 2` (`a² ≠ 0`) | `a = 0`: subgroup `{0}`, `(0R)^I = 0`. `ℤ/4`: units `{1, 3} = {tiny_2(0), tiny_2(1)}`, `tiny_2(v) = tiny_2(w)` iff `v ≡ w` mod 2, both directions. `ℤ/8`: units `≡ 1` mod 2 form `ℤ/2 × ℤ/2`, while `2ℤ/8` is cyclic of order 4 | holds; `a² = 0` needed | non-example Check added |
| 2.2(c) joint-quotient route | `ker q` | `q(x + yε) = (x, x + ya) = 0` iff `x = 0`, `ya = 0`, so the kernel is `Ann(a)ε`; `j∘q` kills it; `ker f ∩ ker j = 0` | checked | none |
| 2.2(d) multiples | `p = 2`, `a = 2`, `𝔾_m` over `ℤ/16` | `x = 3` is trivial mod 2; `2·x = 3² = 9 ≡ 1` mod 4, so trivial mod `p·a = 4` | holds | none |
| 2.2(e) first-order parts | `d = 0`; `d = 1`; (iv) without regularity | `d = 0`: the condition at `φ = id` forces `x = tiny_0(v) = 0`. `d = 1`: the condition is over the zero ring and always holds. (iv) over `R = ℤ[y]/(2y)`, `G = 𝔾_a`, `d = 2`: `v = y` and `w = 0` are first-order parts of `0` (`2φ(y) = 0`), but `2 ∤ y` | regularity needed in (iv) | `d = 1` Check kept; regularity non-example added |
| 2.2(f) cLog congruence | `𝔾_m` over `ℤ[[t]]`, `δ = d/dt`, `x = 1 + dt` | `v = t`; `cLog = d/(1 + dt)`; `cLog − dδv = −d²t/(1 + dt)`, divisible by `d²` | holds | Check added |
| 3.3(a) coordinates from basis | `n = 0` | empty families are coordinates | holds | Check |
| 3.3(b) existence | `K = 0` excluded; `K` a field | field: Tan free of rank `n` (CSW I 2.3(f)) | holds; `K ≠ 0` is used for rank `n` | none |
| 3.3(c) models | uses `p` prime through ADL-II Addition 5(b) (Noetherian) | the dagger-finite Noetherian clause is for `p` prime | prime in hypotheses | listed in Conventions |
| 3.3(d) tangent maps | `f = id` | `f̃ = id`, `L_f = id` | holds | Check |
| 3.6 iff free | `K = 0`; field; Dedekind non-PID | `K = 0`: both sides true; field: always free. The `ℤ[√−5]` example of ADL-II shows that free flat modules can fail, so 3.6 is strictly more general than 3.3(b), (c) | holds both directions | added |
| 4.4(a) definition | `x = 0`; `p = 0`; `p = 1` | `v = 0` works for `x = 0`. `p = 0`: `p ∣ v` forces `v = 0`, and the condition reads `G(φ)(0·x) = 0 = tiny_0(φ∘v)` for every `φ`. `p = 1`: the condition is over `T = 0` only, so every `v` is a weak logarithm; the only test ring at `1` is `0`, so uniqueness is not contradicted | consistent with 4.4(f) | none |
| 4.4 normalisation witness | `𝔾_m/ℤ_3`, `x = 4` | `4⁹ = 262144 = 3236·81 + 28`, so `9v ≡ 27` mod 81 and `v ≡ 3` mod 9; `log 4 = 3 − 9/2 + 9 − ⋯ ≡ 3` mod 9; the candidate `3v` gives `1 + 27v ≡ 1 ≠ 28` | pinned | Check in Conventions and 4.4 |
| 4.4(b)(i) moments | `p = 2, m = 1, 2, 3`; `p = 3, m = 2`; `R = ℤ`, `p = 3`, `m = 1` | `2 ∣ 2`; `3 ∣ 4` as `3 = 1 − 2(−1)` is a unit; `4 ∣ 8`; `3 ∣ 9`; in `ℤ`, `2 ∤ 3` (weak completeness needed, or `p ∈ Jac`) | holds | 4.7 Check |
| 4.4(b)(ii) moment map | `R = ℤ_p`, `z = X²` | `L(2X) = 2·p/2 = p`, `p·p = p² − 0` | holds | Check |
| 4.4(c) arcs | `R = ℤ_p` | `S = ℤ_p⟨X⟩†`, `λ(X) = 0`, `ρ(X) = p`, `δ = d/dX`. The FTC holds on polynomials and extends by `S = R[X] + pⁿS` and `ℤ`-linearity | holds | separation argument written out |
| 4.4(d) arc-liftable | `𝔾_m` | units lift along surjections with kernel in `pT ⊆ Jac(T)` | consistent | none |
| 4.4(e) interpolation | the hypothesis of 2.2(a)(ii) at `q(d)` | `h(f(q d)) = h(0) = 0`, `k(g(q d)) = k(ρ(p t)) = k(p²)`; `ker q ⊆ dS = ker π ⊆ pS` | checked | none |
| 4.4(f) existence | final divisibility, `e = pᵐ`, `d = p^(m+1)` | `L(e z − d δw) = e v − d L(δw)`, `d L(δw) = e(ρw − λw)`, `d² = e·p·d`; cancel `e` (regular): `v − ρw + λw = p d L(u)` | checked | none |
| 4.4(f) uniqueness | over `ℚ` (not separated) | `T` with `p^(2m+2) = 0` under `ℚ` is 0, so every `v` is a weak log | separation needed | 4.7 Check |
| 4.4(f) torsion | `−1 ∈ 𝔾_m(ℤ₂)` | `2^(m+1)·(−1) = 0`, `tiny(0) = 0`, so `v = 0` | holds | direct check added |
| 4.4(g) values | `a = ε` over `R[ε]` | `tiny_ε(v) = jet(v)` (2.2(b)); `D·tiny_ε(v) = tiny_(Dε)(v) = tiny_D(εv)` | holds | none |
| Comparison | `p = 3`, `O = ℤ_3`, `𝔾_m`, `x = 4`; inequality | `e = 1 > 1/2`; `v = log 4 ≡ 3` mod 9 (matches the witness). `n(m+2) − ord_p n − (2m+2) = (n−2)(m+2) + 2 − ord_p n`: 2 at `n = 2`, `≥ 2n − 2 − ord_p n > 0` for `n ≥ 3` | holds | inequality spelled out |
| 4.7 | `ℤ` vs `ℤ_(3)` at `p = 3`; `ℚ` | `2 ∤ 3` in `ℤ`, 2 a unit in `ℤ_(3)`; `ℚ` non-uniqueness | holds | added |
| addition (i), (iii) | `ι` = point; `X = ℙ¹_R`, `F = O_X`; `p = 0` | point: `R′ = R′†`. `ℙ¹`: `R[t]† × R[t⁻¹]† → R[t, t⁻¹]†` has kernel `R` and is onto by the sign projectors (`H⁰ = R`, `H¹ = 0`). `p = 0`: `A† = A` | consistent | Checks under the contract |

## 9. Notions moved down from later roadmaps

None. Every notion used is earlier in the family (ADL, ADL-II, CSW I, CSW II, TransferToTheTorus's addition), on
main, or in the pinned libraries.

## 10. Sources

- **OAI26lib** (certified). The 51 files were read at commit 25d68c0 from the sources cache, each its own
  extraction (file line = extraction line + 4).
  - I checked the declarations cited in the README at their filed lines: Probe, Relation, Discrepancy, H1,
    H1Descend, Split, Unique, ChartGAGA, Tiny, TinyExact, Faint, First, FirstD, CoordMake, ModelCoord,
    TanOver, Moment, Point, Arc, Interpolate, LogCoord, LogJet, HasLog, WeakRing.
  - I read whole the definitions behind the statements (HasLog, First, Faint, tiny, ArcLiftable, Arc,
    GoodTest, ChartGAGA's Local/Cocycle/Comparison/Theorem, WeakUniversality).
  - The closed term `WeakUniversality.functionBSD` is at Assembly/BirchSwinnertonDyer.lean, file line 365,
    as `@weakUniversality` with no class argument.
- **OAI26TCD** (certified): §13.3.1, Definition 13.10, printed p. 68, as the triage recorded; carried as the
  one manuscript contact.
- **Stacks** (certified, open repository, added): Tag 01Q3, condition (5), fetched through the sources
  service (Properties of Schemes chapter) and read. The README cites it by tag only: the chapter PDF numbers
  the proposition differently from the web page.
- Classical facts the README states are cited through the supplier roadmaps that carry their sources: Ferrand
  (NMSAV-II §1.1), Jouanolou (TransferToTheTorus, Jou73), the formal logarithm (HRPO §§1.15b, 1.16,
  Katz/Mattuck), spreading out and fibre loci (SSF §§0.8, 0.9, Stacks/EGA). The quotient-by-twists fact is
  cited to Stacks.
- Statements I take to be new with the formal library, and cited to it alone: weak universality on test rings
  and its steps; the comparison of algebraic and weakly complete Čech cochains over dagger-finite rings for
  every `p`; tiny points, first-order parts and the congruence for the logarithmic derivative in this form;
  arcs, interpolation and the weak logarithm. 1.5, 3.6, 4.7 and the Comparison are written here.
- Not needed: D. Meredith, *Weak formal schemes* (the triage's lead). No `needs-references.toml` was
  written: no text is missing.

## 11. Untrusted text

Nothing in the filed text, the supplier designs, the fetched files or pages asked for an action outside this
job.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope (seven parts, headlines, this part's four sections) | Summary; How to read the build; Downstream consumers | reworded |
| What the statuses mean (T1, T2; "Lean accepts a proof, by the repository's own account") | Conventions, *Routes and statuses* and *Rings and universes* | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; ids follow the family's numbering, as in §1 Needs below |
| Notation and conventions (p, rings, `G(s)`, vector extensions, `Tan_s`, weakly complete, test ring, dagger-finite, `A†`, good test ring, `a·v`, files FF/WK/IL/CR/TR) | Conventions | reworded; the file abbreviations become the *Locators* convention |
| §1 headline (weak universality) | 1.1 | reworded; status as filed: T2, proved in the collection's Lean development with a closed term |
| §1(a) probes | 1.1(a) | reworded (the domain clause of Taylor-good argued in place, §8) |
| §1(b) transitions | 1.1(b) | reworded |
| §1(c) dagger-finite bases | 1.1(c) | reworded |
| §1(d) descent of the base | 1.1(d) | reworded |
| §1(e) splitting | 1.1(e) | reworded |
| §1(f) functions on `E` | 1.1(f) | reworded |
| §1(g) assembly | 1.1(g) | reworded |
| §1 Check | 1.1 Checks, first bullet | same |
| §1 Needs | 1.1 *Needs* | cited: Part I §2(d), (h), (i) = CrystalsAndSyntomicWindows §1.2(d), (h), (i); ADL-II §1(a), §2(b), (c) = AbelianDualityAndLiftingPartII §§1.1(a), 1.2(b), 1.2(c); TransferToTheTorus §2 Addition (4)(ii) at SSF §4.1 = `SchemeAndStackFoundations Layer 4 (its section on Jouanolou's device, which TransferToTheTorus adds)` (the addition is a new section of the layer holding §4.1); the 23 section-check lines are sequencing (§4) |
| §1 Addition at AdicSpacesPartIV §F1.8, clauses (i) and (iii) | Exact supplier contracts, "From TauCetiRoadmap.AdicSpacesPartIV", the section added at the end of Layer F1; plan gap `weakly-complete-cech-comparison` | moved: a new section at the end of Layer F1, beside §F1.8 as filed; statement and status (T2) as filed |
| §1 Addition clause (ii) | same place | cited: Tau Ceti `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen` and `homologyCechComplexIsoCohomology`, not added, as filed |
| §2(a) gluing | 2.2(a) | reworded; status as filed |
| §2(b) jets and tiny points | 2.2(b) | reworded |
| §2(c) congruence subgroups and the theorem | 2.2(c) | reworded |
| §2(d) multiples | 2.2(d) | reworded (adds Tau Ceti's affine counterpart) |
| §2(e) first-order parts | 2.2(e) | reworded |
| §2(f) logarithmic derivative | 2.2(f) | reworded |
| §2 Needs | 2.2 *Needs* | cited: Part I §3(a), (g) = CrystalsAndSyntomicWindows §§2.3(a), 2.3(g); Part II §1(c)–(e) = CrystalsAndSyntomicWindowsPartII §1.1(c)–(e). ReductiveGroupsPartII §RG2.0.3 ("the name in (c)") is moved to the prose of 2.2(c) and the supplier contracts: it names an object and is not a prerequisite, and Needs lines hold prerequisites only |
| §2 Check | 2.2 Checks, first bullet | same |
| §3(a)–(d) coordinates | 3.3(a)–(d) | reworded; statuses as filed |
| §3 Needs | 3.3 *Needs* | cited: ADL-II §1(a), (b), (d), §2(c), §5(e) = AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5; Addition 5(b), (c) = `AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring, which AbelianDualityAndLiftingPartII adds)`; Part I §3(a), (e), (f), (g) = CrystalsAndSyntomicWindows §2.3 |
| §4(a)–(g) weak logarithm | 4.4(a)–(g) | reworded; (c)'s inline argument for `p` regular on the dagger ring cited from AbelianDualityAndLiftingPartII §1.1(a) (triage C1) |
| §4 Known and Comparison | 4.4, *Comparison with the formal logarithm* | reworded; status T1, not in the library, as filed |
| §4 Manuscript contact | 4.4, *Manuscript contact* | same |
| §4 Check | 4.4 Checks, first two bullets | same (one direct verification added) |
| §4 Needs | 4.4 *Needs* | cited: Part I §2(a), (d), (i), §3(g) = CrystalsAndSyntomicWindows §§1.2, 2.3; Part I §1(e), (f)(i) (in the Check) = CrystalsAndSyntomicWindows §1.1, for the first Check only; HRPO §§1.15b, 1.16 for the Comparison only |
| Not in this entry | Scope and ownership (left to named roadmaps) | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; Conventions *Locators* | reworded |

The cited names that follow other texts are "Part I" = CrystalsAndSyntomicWindows and "Part II" =
CrystalsAndSyntomicWindowsPartII. Their section ids (filed `§N(x)` = section `N` of its layer, clause `x`) are
the ids the supplier designs carry (§3). No citation was re-pointed to another roadmap.

## Beyond the filed text

- 1.5, weak universality over every base ring (triage G1), with its route through SchemeAndStackFoundations
  §§0.8 and 0.9.
- 3.6, coordinates exist exactly when the tangent module at the identity is free (triage G4).
- 4.7, the divisibility of 4.4(b)(i) for `p` in the Jacobson radical, and uniqueness over `p`-adically separated
  rings (triage G3).
- The convention Checks (jets and tiny points on `𝔾_m` over `ℤ/4`; the normalisation `4⁹ ≡ 28` mod 81 on
  `𝔾_m` over `ℤ_3`), the non-examples over `ℤ/8` and over `ℤ[y]/(2y)`, the Check of 2.2(f) on `ℤ[[t]]`, the Checks of 1.1 (`p = 0`,
  `A = Spec K`), 1.5 (`𝔽_p(t)`, `ℚ`), 3.3, 3.6, 4.4 (moment map on `ℤ_p`, `log 4`) and 4.7, and the Checks
  of the added section.
- The Taylor-good domain argument in 1.1(a), through SchemeAndStackFoundations §0.8.
- AbelianDualityAndLifting §1.1 as an explicit supplier of the notions of group over a base and tangent module,
  which the filed text uses "as in Part I".
- The Tau Ceti counterparts for affine groups in 2.2(c)–(e), and the Stacks citation in the added section.

## Doubts about the filed text

None that bear on truth. The filed status "proved in the collection's Lean development (closed term at the
assembly)" for §1 is borne out by the text of Assembly/BirchSwinnertonDyer.lean, file line 365; nothing was
built. The filed T2 steps rely on the library's side conditions, which I did not elaborate; this is the meaning
of T2.
