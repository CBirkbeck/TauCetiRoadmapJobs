# DESIGN-AbelianDualityAndLifting: design report

Deliverables: `packages/AbelianDualityAndLifting/design/README.md`, `packages/AbelianDualityAndLifting/design/plan.json`
and `packages/AbelianDualityAndLifting/sources.toml` (one entry added). Both checks are clean (outputs at the end).
`plan.json` passes the design lane's `validate_plan`, and every gap passes `supplier_gap_problems`.

## 1. What the design covers

The roadmap is Part I of the AbelianDualityAndLifting family. It is a supplier roadmap: the result it serves is the
Birch–Swinnerton-Dyer theorem over global function fields, which DivisorClassesOnSurfacesOverFiniteFields states
given named inputs. It reaches that result through the planned AbelianDualityAndLiftingPartII and the
FunctionFieldLeadingTerms family. The Summary opens with this end goal, as the filed "Why it matters" asks.

Following the shape of DivisorClassesOnSurfacesOverFiniteFieldsPartII, every filed statement is made on Tau Ceti's
carriers (Mathlib's group objects of `Over S`, `AbelianScheme`, `AbelianVariety`, `LineBundleClass`). The objects of
the formal library are described, together with what would identify them with Tau Ceti's carriers, and no section
asserts that identification. This matches the filed T1 status.

Layers, numbered as filed, so that consumers' citations `§N(x)` resolve as `N.M(x)`:

- **Layer 1: groups over a base, pairings and `h¹`.**
  - §1.1 holds filed §1 (a)–(g): groups over a base, pairings, rows, same row and faithfulness, adjoint pairs,
    representing classes and tangent modules. It also gives the list of Additions 1–8 with their homes.
  - §1.2 holds filed §2: `h¹ ≤ rdim`, `rdim ≤ h¹`.
- **Layer 2: isogenies and duality over a field.**
  - §2.3 holds the fourteen isogeny statements.
  - §2.4 holds the polarisation equation, biproduct presentations, the sixteen statements on the dual, and the
    comparison clause.
- **Layer 3: Frobenius, biextensions and spreading over a base.**
  - §3.5 holds filed §5 (a)–(c), plus (b′), (c′) and (d).
  - §3.6 holds filed §6 (a)–(e).
  - §3.7 holds filed §7 as (a), plus (b).

Eight filed Additions go to the roadmaps that own their subjects, each as a new section at the end of a layer. They
are listed in §1.1 and written out under the README's supplier contracts:

| Addition | Planned home | Subject |
|---|---|---|
| Addition 1 + G1 | AbelianSchemesAndArithmeticModuli §A1.10 | isomorphism locus open and closed |
| Addition 2 + G1 | AbelianSchemesAndArithmeticModuli §A2.11 | duality locus open and closed |
| Addition 7 | AbelianSchemesAndArithmeticModuli §A2.12 | biextensions by `𝔾_m` |
| Addition 3 (i) | AbelianSchemesAndArithmeticModuli §A3.14 | trivial pullbacks ↔ characters |
| Addition 5 | AbelianSchemesAndArithmeticModuli §A7.10 | boundary form and splittings |
| Addition 4 | ShimuraCompactifications §6.19 | iterated F and V |
| Addition 6 | GroupSchemesOverABase §5.6 | étale `[n]` over any base |
| Addition 8 | SchemeAndStackFoundations §3.15 | tangent modules over a base |

The ids were checked with the worker's `additions.accepted_ids` on main:
- ASAM: A1.10, A2.11, A3.14 and A7.10 are the only ids accepted in their layers. A2.12 is the second unit of
  Layer A2.
- GroupSchemesOverABase: `5.6`–`5.10` are accepted. I took `5.6`; the skipped tokens are SGA 3 locators, not ids.
- ShimuraCompactifications: `6.19`–`6.22` are accepted. I took `6.19`; the skipped tokens are Pink locators.
- SchemeAndStackFoundations: `3.9`–`3.15` are accepted. I took `3.15`, the worker's default.
  - `§3.9` is added by three open PRs (#8224, #8268, #8864) and `§3.10` by #8268. The overlaps tool lists
    `SchemeAndStackFoundations §3.9` among ids two open PRs add.
  - So I avoided the low ids.
- `roadmaps grep` finds no citation of any of these ids on main, at an open head, or in a board design.

Addition 3 (ii) is filed as a citation of HodgeTateAndCanonicalSubgroups §0.27. Its `n`-fold instance is stated as
§3.5 (d) of this roadmap, with a sentence saying that it belongs beside §0.27.

## 2. The adversarial pass

Notation: `E` is an elliptic curve with origin `0`; `p` is the characteristic where it matters. Each row gives the
instances tried, the values computed on each side, and what changed.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 (b) dual pair, empty base | `S = ∅` | `Pic(∅) = 0`; no field points, so the fibre condition is vacuous | holds | Check kept |
| 1.1 zero-group Check (filed: "every pairing 0") | `G = H = S`, `Pic S ≠ 0` (e.g. `S = ℙ¹_k`) | a pairing is a class in `Pic(S ×_S S) = Pic S = ℤ`, so `O(1)` is a nonzero pairing; a biadditive `P` has `P = P(0, id) = 0` | filed claim false for pairings in general, true for biadditive ones | Check restricted to biadditive pairings; listed under Doubts |
| 1.1 (b) biadditivity | `P = pr₁^*O(0)` on `E × E` | `P(id, 0) = O(0)`, degree 1, `≠ 0` | not biadditive | negative-control Check added |
| 1.1 (d) faithfulness | `P = 0` on `E × E` | `row y = 0` for all `y`; `y ≠ 0` and `0` have the same row | not faithful | Check added |
| 1.1 (e) kernel clause | `f = g = [2]`, `j : E[2] → E` | `([2] × j)^*P = 2·(1 × j)^*P = (1 × 2j)^*P = (1 × 0)^*P = 0` | holds | Check added |
| 1.1 (e) adjoint = dual map | Poincaré classes, `f = [n]` | `[n]^∨ = [n]` (A3.5); `(1 × [n])^*P = nP = ([n] × 1)^*P` | holds | none |
| 1.1 (f) isomorphism criterion | `i = [2] : E → E` | `(1 × [2])^*P = 2P`; it classifies `[2]`, whose kernel has 4 geometric points (char `≠ 2`) | `2P` does not represent | Check added |
| 1.1 (f) "B geometrically connected" | `B = (ℤ/2)_k`, `Q(·,1) = O([t] − [0])`, `t ∈ E[2]` | `Q` is biadditive (`2·O([t]−[0]) = 0`, `O([t]−[0]) ∈ Pic⁰`); `g(1) = t` exists and is unique | statement holds without the hypothesis | unused hypothesis kept as filed (§9) |
| 1.1 (g) scalar direction | `𝔾_m` over `R`, `a = 2` | `(1 + bε) ↦ 1 + 2bε`: multiplication by `a`, not `a⁻¹`; group law `(1+bε)(1+b′ε) = 1+(b+b′)ε` | holds | Check |
| 1.1 (g) nilpotents | `μ_p` over `𝔽_p`-algebra | `(1 + bε)^p = 1 + pbε = 1`, so `Tan = R`; `μ_p(k̄) = 1` | holds | Check |
| 1.1 (a1) good+projective ⇔ proper+geom. integral | `Spec k`; `E`; `𝔾_m` (good, not proper); `μ_p` (proper, not smooth) | `Spec k` and `E` both sides true; `𝔾_m` both false; `μ_p` both false (not geometrically integral, not smooth) | holds | none |
| 1.2 (a) `h¹ ≤ rdim` | `Spec k`; `E`; `E₁ × E₂`; `E × α_p` (non-smooth) | `0 ≤ 0`; `1 ≤ 1`; `2 ≤ 2`; `E × α_p`: `h¹ = 1·p + 1·0 = p > 1` | holds for abelian varieties; fails without smoothness | negative-control Check |
| 1.2 (b) `rdim ≤ h¹` | `𝔾_a` | `h¹ = 0 < 1` | needs properness | negative-control Check |
| 2.3 (residue degree) | relative Frobenius of `E` | `[K(E) : k·K(E)^p] = p = deg F` | holds; inseparable degree counted | Check |
| 2.3 (quasi-inverse) | `F : E → E^(p)` | `V ∘ F = [p]`, `n = p`; no `g ∘ F = 1` since `deg F = p ≠ 1` | `n = 1` impossible in general | Check |
| 2.3 dimension hypotheses | `x ↦ (x, 0)`; `E × E → E` | dims `1 → 2` (finite, not surjective); `2 → 1` (surjective, not finite) | neither an isogeny | Check |
| 2.3 (étale multiplication) | `[2]` on `𝔾_a/𝔽_2`; `[n]` on `𝔾_m/ℤ[1/n]` | `[2] = 0`, differential `0`; differential of `[n]` is `n`, a unit | invertibility needed | Check; general base kept |
| 2.3 (degree of a composite) | `[2] ∘ [3] = [6]` on `E` | `deg = 36 = 4·9` (`deg [n] = n²`) | holds | Check |
| 2.3 (fibrewise criterion), any base | `[2]` on `E/ℤ` | fibre over `𝔽_2`: `[2] = V∘F`, degree 4; finite + surjective ⇒ flat (Tau Ceti) | holds without Noetherian hypothesis | general form stated, filed form beside it |
| 2.3 (finite) "A an abelian variety" | any `G` over a field | GSB §4.9: `G → G/ker f → B` is finite flat then a closed immersion | holds for every `G` | unused hypothesis kept as filed (§9) |
| 2.4 (polar) sign | `L = O(0)` | `φ(a) = O([−a] − [0])`; the alternative `a ↦ O([a] − [0]) = −φ(a)` gives `(1, −φ)^*P` of degree `−2 ≠ 2` | ASAM sign fixed | Check |
| 2.4 (diagonal) | `L = O(0)` on `E` | `[2]^*O(0) = O(E[2])` (degree 4) `− 2·O(0)` (degree 2) `= 2·O(0)`; `E[2]` divisor `~ 4[0]` since `t₁+t₂+t₃ = 0` (char `≠ 2`), and `2[0]+2[t] ~ 4[0]` in char 2 ordinary | holds | Check |
| 2.4 (cube) vs Tau Ceti `ParallelogramLaw` | `L = O([a])`, `2a ≠ 0`, `x = y = id` | cube: `[2]^*L + 0 = 2L + L + [−1]^*L` matches A1.5 (`[2]^*L = L³ ⊗ [−1]^*L`); parallelogram: `[2]^*L = 4L` needs `O([−a] − [a])` principal, i.e. `−2a = 0` | different statements | Check added; the cube is not stated through `ParallelogramLaw` |
| 2.4 (torsion) | `L = O([t] − [0])`, `t ∈ E[2]`, char `≠ 2` | `2L = O(2[t] − 2[0])`, principal since `2t = 0`; `y = t`, `2y = 0` | holds | Check |
| 2.4 (universal) needs biadditivity | `Q = pr₂^*M`, `M ≠ 0` | `Q(0, y) = y^*M ≠ 0` while `(1 × g)^*P` vanishes on `{0} × B` | no `g` | Check |
| 2.4 (split) | `A = Spec k`; diagonal `E → E × E` | `n = 1`; `r(a, b) = a` gives `r ∘ Δ = 1` | holds | Check (`n = 1` for `Spec k`) |
| 2.4 (multiplication), any base | abelian scheme `S` of relative dimension 0, `n = p` | `[p] = id`, rank `1 = |p|^0` (ASAM A3.2) | holds | general base stated |
| 2.4 (comparison) | `S = Spec k`; `S` a DVR with `P` = Poincaré class | over a field: DIV-II (c)(iv); over a DVR: iso on both fibres, so iso by Addition 2 | holds | made a stated clause |
| 3.5 `n = 0` | any `G` | `F_S^0 = id`, `F = V = 1`, `[p⁰] = [1]` | holds | Check |
| 3.5 (a) `𝔾_m` | `𝔾_m/𝔽_p`, `n = 1` | `F: x ↦ x^p`, `V = 1`, `V∘F = x^p = [p]` (written multiplicatively) | holds | Check |
| 3.5 (a) uniqueness needs smoothness | `α_p/𝔽_p` | `F = 0`, `[p] = 0`, so every `V` has `V∘F = 0 = [p]` | uniqueness fails | negative-control Check |
| 3.5 (c) needs an abelian variety | `𝔾_a` | `V = 0`, `V∘F = 0 = [p]`; `V` is not surjective | not an isogeny | negative-control Check |
| 3.5 (c) degree | `E`, `n = 1`; `A = Spec k` | `deg V = p = (p¹)^1`, `deg[p] = p·p = p²`; `Spec k`: `1 = (pⁿ)^0` | holds | Check |
| 3.5 (b′) route over any base | `M` on `A × D′` trivial on the axes, with `(1×F_d)^*M = 0` | character `χ` on `A × ker F_d`, `χ(0, ·) = 1`, `χ` pulled back from `ker F_d` (A0.3 (1)), so `χ ≡ 1` | holds; no Noetherian hypothesis used | general form (b′) added |
| 3.5 (d) `n`-fold duality | `n = 2`, `g = 1` | `F₂ = F_{A^(p)} ∘ F_A`, `F₂^∨ = F_A^∨ ∘ F_{A^(p)}^∨ = V_A ∘ V_{A^(p)} = V₂`; degree `p·p = p²` | holds | stated as 3.5 (d) |
| 3.6 row extension sign | line of `y`, `y` of order 3 | scaling frames: weight-one functions satisfy `f(λv) = λf(v)`, i.e. sections of `L^{-1}`, so `E_{−y}`; Tau Ceti frame torsor (`g·φ = φ∘g⁻¹`): weight-one functions are sections of `L`, so `E_y`; `E_y ≠ E_{−y}` since `2y ≠ 0` | sign depends on the action; fixed by Convention (iv) | Check added |
| 3.6 (e) (realize) sign | `c` of order 3 on `E[3]` | `∂c ≠ −∂c`; at `y = ∂c` the row extension is the push-out along `c⁻¹`, and a lift over `[3]` restricts to `c⁻¹ ≠ c` (the restriction determines the class, `∂` injective) | filed "negative of the point of c" confirmed | Check added |
| 3.6 (e) `n = 1` | any | `A[1] = 0`; divide: `z = y`; realize: `y = 0`, `s` = identity then splitting | holds | Check |
| 3.6 (e) over any base | `S` arbitrary | Ext sequence in abelian fppf sheaves over `S`: `0 → Hom(A[n],𝔾_m) → A^∨(S) →[n] A^∨(S) → Ext¹(A[n],𝔾_m)` | holds over any `S` | general form; filed `Spec k` form beside it |
| 3.6 trivial biextension | `L = O`, `l = r = 0` | rows split `𝔾_m × Y`; class 0 is a dual pair only if `dim = 0` | holds | Check |
| 3.7 / Addition 1 closedness | `x ↦ px` on `𝔾_a/ℤ_(p)` | iso on `ℚ`-fibre, zero on `𝔽_p`-fibre: locus `{η}`, open, not closed | closedness needs properness | negative-control Check |
| 3.7 (b) loci | `E/ℤ_(p)`, `P` = Poincaré class transported by `[p]` | classifying map `[p]`, degree `p²` on both fibres: `U_P = ∅`; Poincaré class itself: `U_P = S` | clopen in both cases | Check |
| Addition 1 (b) route | DVR specialisation | Stacks Tag 054F gives `Spec R → S`; A1.8 (2) extends `f_η⁻¹`; composites are id by uniqueness | holds | G1 adopted |
| Addition 3 (i) | `f = [2]` on `E`, `k̄`, char `≠ 2` | `#Hom(E[2], 𝔾_m) = 4 = #{O([t] − [0]) : t ∈ E[2]}` | holds | Check |
| Addition 5 (i) inverse to β | push-out `E_c` | weight-one functions `t·F(a)` with `F(a − h) = c(h)⁻¹F(a)`, i.e. `F(v + h) = c(h)F(v)`: exactly A3.5's `β(M) = c` | boundary `= β⁻¹`, as filed | none |
| Addition 6 | `[p]` on `𝔾_a/𝔽_p`; non-Noetherian `S` | `[p] = 0`; the route uses only SSF §§3.8, 4.1 | holds | Check |
| Addition 8 | `𝔾_m`, `𝔾_a` over `R` | `{1 + bε} ≅ R ≅ Hom_R(R·du/u, R)`; `{bε}` with addition | holds | Check |

Context, generality and vacuity:
- Every statement quantifies over data tied to the construction: pairings on the given products, sections over a
  common base, Cartesian arrows along the given Frobenius. No statement quantifies over arbitrary data.
- The README's generality equals what each route proves. Where it exceeds the filed statement, the filed form is
  stated beside it and said to follow:
  - §2.3 (étale multiplication) and (fibrewise criterion);
  - §2.4 (multiplication);
  - §3.5 (b′) and (c′);
  - §3.6 over any `S`;
  - §3.7 (b).

## 3. Notions moved down from later roadmaps

None.

## 4. Proposed Part IIs

None. Part II (AbelianDualityAndLiftingPartII) already exists as a board target.

## 5. Gaps (planned supplier additions)

There are eight `gaps` entries in `plan.json`. Each names a supplier on main under the active directory, the new
section and its layer, and its full statement in `detail`; each is also written out in the README's contracts.

| Slug | Home |
|---|---|
| isomorphism-locus-open-closed | AbelianSchemesAndArithmeticModuli §A1.10 |
| duality-locus-open-closed | AbelianSchemesAndArithmeticModuli §A2.11 |
| biextensions-by-gm | AbelianSchemesAndArithmeticModuli §A2.12 |
| line-bundles-trivial-pullback-characters | AbelianSchemesAndArithmeticModuli §A3.14 |
| boundary-and-splittings-gm-extensions | AbelianSchemesAndArithmeticModuli §A7.10 |
| iterated-frobenius-verschiebung | ShimuraCompactifications §6.19 |
| multiplication-etale-over-base | GroupSchemesOverABase §5.6 |
| tangent-modules-group-scheme-over-base | SchemeAndStackFoundations §3.15 |

Direction of each addition's own needs:
- Each cites only sections of its home and of roadmaps upstream of the home: ASAM already cites SSF, GSB cites SSF,
  ShimuraCompactifications cites itself and Tau Ceti.
- Addition 8 deliberately does not cite FunctorOfPoints. FunctorOfPoints cites SchemeAndStackFoundations 13 times
  and SchemeAndStackFoundations never cites FunctorOfPoints, so an SSF section citing FunctorOfPoints would invert
  the supply.
- The comparison of Addition 8 with FunctorOfPoints §5.1 is made in this roadmap's §1.1 (g), which may cite both.

Citation form:
- On `*Needs:*` lines and in Dependencies paragraphs the additions are cited in the layer form, e.g.
  "AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality locus, which this roadmap adds)". This is
  the precedent of earlier designs: signed new ids are refused by the section check until applied.
- The signed ids appear in prose and in the contracts.

## 6. Sources

Added:
- **Stacks**: Tag 054F (Properties of Schemes, Lemma 28.5.10). I read it: Stacks line 269.
  - Fetched through the service: open repository, certified.
  - Cited for Addition 1 (b), the realisation of a specialisation by a DVR.

Reused:
- **EGA4-4**: Corollaire 17.9.5 (p. 80; EGA4-4 line 3056) and Corollaire 18.12.6 (p. 182; EGA4-4 line 3398). The
  locator was extended to 18.12.6; the printed page was read from the running head at line 3376.
- **OAI26lib**: these files were read at commit 25d68c0. File line = extraction line − 4; all filed lines agree:
  - DualSpec.lean: class at OAI26lib line 46, file line 42;
  - IsDual.lean, Bi.lean;
  - IsogenySpec.lean: line 23 → file line 19;
  - PairSpec.lean: line 32 → 28;
  - FrobSpec.lean, VerschSpec.lean, ExtensionSpec.lean, HopSpec.lean, RigidSpec.lean;
  - PadicHeights/Frame.lean: `Biext` at line 163 → file line 159;
  - PadicHeights/IntegralFrame.lean, Biextensions/Bend.lean, PairAdj.lean.
- **OAI26TCD**: provenance only, with the locators the triage verified.
- **SGA7VII**: settled as uncertified, cited by exposé.

Fetches into scratch manifests, which did not touch the package manifest:
- Bi.lean, Frame.lean, IntegralFrame.lean, Bend.lean and PairAdj.lean were fetched.
- Slice.lean failed with HTTP 503.

Not read:
- the other library files named in the provenance section (Slice, BiAPI, Sec, Tan, Rdim, PicBridge, the instance
  and proof files, the assembly file's closed terms);
- for these I rely on the triage's line checks of the assembly file. See Doubts.

No `needs-references.toml` was written: every text the design relies on was read, or is settled.

## 7. Dependency check (`gate --candidate`)

```
candidate: AbelianDualityAndLifting is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

## 8. Section check (`gate --sections`)

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 1a92c4f48867 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Control: on a scratch copy, a Needs line with four bogus ids gave 4 UNRESOLVED lines. The four were:
- `DivisorClassesOnSurfacesOverFiniteFieldsPartII §9.99`;
- `AbelianSchemesAndArithmeticModuli §A9.99`;
- `DivisorClassesOnSurfacesOverFiniteFields §10.99`;
- `AbelianSchemesAndArithmeticModuli Layer A99`.

So the signed citations and the layer form are read.

Other scans:
- the worker's residue and private-path scans: `[]` and `[]`;
- no name of `dropped-names.txt` occurs.

`roadmaps resolve`:
- It lists only the six signed new ids this roadmap adds: ASAM A1.10, A2.11, A2.12, A3.14, A7.10 and SSF 3.15.
  These are expected.
- No Lean name is unresolved.
- Library names were checked by elaboration at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):
  - 35 names elaborated in a scratch `#check` file;
  - names in modules without a built `.olean` on this host were confirmed in the pinned source with file and line:
    - `AbelianScheme`: AbelianScheme/Basic.lean:72;
    - `AbelianScheme.isIsogeny_iff_isFinite_and_surjective`: Isogeny.lean:52;
    - `AbelianScheme.isClopen_setOf_baseChange_eq`: Rigidity.lean:73;
    - `AbelianVariety.image`, `toImage`, `imageι`, `toImage_imageι`: Image.lean:51–116;
    - `AbelianVariety.flat_of_surjective`: FaithfullyFlat.lean:59;
    - `AbelianVariety.isIsogeny_of_surjective_of_dim_eq`: Isogeny/Dimension.lean:31;
    - `EllipticCurveGeom.verschiebung`: Frobenius/Isogeny.lean:94;
    - `EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero`: MulBy/Etale.lean:45;
    - `FunctorOfPoints.tangentSpace`: Infinitesimal/TangentSpace.lean:61;
    - `Scheme.Modules.frameTorsor`: LineBundle/FrameTorsor.lean:340.

Ownership against open pull requests was checked with `roadmaps grep` (main and 547 open heads) for the objects this
roadmap owns:
- partial composition laws / biextensions, isomorphism locus, duality locus, iterated Verschiebung, row extension;
- the hits are formal-group cocycles (RiemannHypothesisForDirichletLFunctions family), local uses in proofs, and the
  ASAM Part II remark;
- no roadmap owns biextensions by `𝔾_m` with their partial laws, the openness of isomorphism or duality loci of
  abelian schemes, or the `n`-fold Verschiebung.

`roadmaps overlaps`:
- no open PR drops an id this README cites;
- the only open-PR conflict near a supplier is GroupSchemesOverABase §4.10 (#7673, #8589). This roadmap does not
  cite it.

## 9. Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph (two parts, headlines, top, additions list) | Summary; §1.1 "The additions"; Scope and ownership | reworded; Part II's headlines are named as the planned AbelianDualityAndLiftingPartII's |
| Statuses (T1, T2) | Conventions, Statuses; a Status paragraph in each section | reworded |
| Instance arguments (Rig), (Pic), (Tan) | Conventions, Instance arguments | cited: (Rig) = AbelianSchemesAndArithmeticModuli §A0.3 (1) with AlgebraicModuliForArithmeticGeometry §7.2; (Pic) = DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3; (Tan) = its §2.4 |
| Conventions (universes, abbreviations, names) | Conventions | reworded; abbreviations written out |
| §1 (a) groups over a base, good, abelian scheme, sections, Cartesian arrows, rdim, dim | Conventions; §1.1 (a) (a1)–(a3) | reworded. Library comparisons in prose; coverage = (a2); "argued here" = (a3). The FunctionFieldLeadingTermsPartIV remark is moved to Downstream consumers |
| §1 (b) pairings, biadditive, duality, dual pair | §1.1 (b) | reworded; defined for abelian schemes, the library's projective case stated as a special case |
| §1 (c) rows | §1.1 (c) | reworded |
| §1 (d) same row, faithful | §1.1 (d) | same |
| §1 (e) adjoint pairs, with "argued here" | §1.1 (e) | reworded; `n ∈ ℤ` (filed `n ∈ ℕ` is its case) |
| §1 (f) representing classes | §1.1 (f) | reworded |
| §1 (g) tangent modules | §1.1 (g) | reworded; identified with FunctorOfPoints §5.1 for every `R`, the filed local-`R` case being its instance |
| §1 Check | §1.1 Checks | corrected Check: "every pairing 0" for `G = S` holds for biadditive pairings only (see Doubts) |
| §1 Needs (DIV-II §§1–2, JC E.2, Tau Ceti fibrewise flatness) | §1.1 Needs; Addition 1 | moved: the DIV-II numbering at the head is §§1.1, 1.2; Tau Ceti fibrewise flatness is used in Addition 1 |
| Addition 1 (ASAM §A1.2 clause (5)) | AbelianSchemesAndArithmeticModuli §A1.10 (a), written in the contracts | moved: a new section at the end of Layer A1, by the brief's form of additions; the route uses Mathlib's quasi-finite locus in place of semicontinuity, EGA IV 18.12.6 and 17.9.5 |
| Addition 2 (ASAM §A2.2 clause) | AbelianSchemesAndArithmeticModuli §A2.11 | moved, as above |
| Addition 3 (i) (ASAM §A3.5) | AbelianSchemesAndArithmeticModuli §A3.14 | moved; the part §A3.5 states is cited there |
| Addition 3 (ii) (citation of HodgeTateAndCanonicalSubgroups §0.27 with instance) | §3.5 (d) | cited: HodgeTateAndCanonicalSubgroups §0.27; the `n`-fold instance stated in §3.5 (d) |
| Addition 4 (ShimuraCompactifications §6.18 iterates) | ShimuraCompactifications §6.19 | moved |
| Addition 5 (ASAM §A7.2 two clauses) | AbelianSchemesAndArithmeticModuli §A7.10 | moved |
| Addition 6 (GSB Layer 5 paragraph) | GroupSchemesOverABase §5.6 | moved (new section at the end of Layer 5) |
| Addition 7 (ASAM new paragraph after §A2.3) | AbelianSchemesAndArithmeticModuli §A2.12 | moved (end of Layer A2) |
| Addition 8 (SSF §3.8 clause) | SchemeAndStackFoundations §3.15 | moved. Without the FunctorOfPoints comparison (direction of supply); that comparison is in §1.1 (g) |
| §1 Source / Status | Provenance §1.1; §1.1 Status | reworded |
| §2 (a), (b) | §1.2 (a), (b) | same; the library's route (ESU §0.4 Künneth) is in Provenance |
| §2 Needs (ESU §0.4, ASAM §A4.4) | §1.2 prose (A4.4); Provenance (ESU §0.4) | moved: neither is used by the T1 route, so neither is on the Needs line |
| §3, fourteen fields | §2.3 | reworded. (étale multiplication) and (fibrewise criterion) stated over every base, filed locally Noetherian forms beside them. Several fields cite Tau Ceti (image, flat, surjectivity criterion, killed, quasi-inverse) |
| §4 definitions (polarisation equation, biproduct presentation) | §2.4 | reworded |
| §4, sixteen fields | §2.4 | reworded. Integer `n` in (torsion), (split), (multiplication), the library's natural forms being the cases `n > 0`. (multiplication) over every base, filed form beside it. (split) cited: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b) |
| §4 Comparison | §2.4 (comparison) | reworded; the "argued here" identification made a stated clause; the FunctionFieldLeadingTermsPartIV remark is moved to Downstream consumers |
| §4 Class arguments and deep terms | Provenance, closed terms | moved; (R) ⇒ (R₀) cited as ResolutionInPositiveCharacteristic §8.1 (filed "§3", a stale number) |
| §4 Recorded routes (all sections) | Provenance | moved |
| §5 (a), (b), (c) | §3.5 (a), (b), (c) | same; (b′), (c′), (d) added beside them |
| §6 (a) frames dictionary | §3.6 (a) | reworded |
| §6 (b) bends | §3.6 (b) | reworded |
| §6 (c) classes | §3.6 (c) | reworded; the filed `Spec k` / (Rig) form named as the library's |
| §6 (d) row extensions | §3.6 (d) | reworded |
| §6 (e) extension criteria | §3.6 (e) | reworded; stated over every `S`, the filed `Spec k` locally Noetherian form named |
| §7 | §3.7 (a) | same; (b) added |
| The manuscript | Provenance, last paragraph | reworded |
| End goal (Why it matters) | Summary, first two sentences | reworded |
| Citations of the top (DIV §§1(a), 3(b), 5(b), 12(a)) | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.4, 10.6, 10.7 | moved: the board placed these texts in Layer 10 of DIV's PR head; the citations follow them there |
| Citations of DIV-II §§1, 2, 3, 4, 6 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1, 1.2, 2.3, 2.4, 3.6 | moved: the numbering at #8589's head |

## 10. Beyond the filed text

- G1, the closedness of the isomorphism and duality loci:
  - Addition 1 (b) and Addition 2 (closed), with their routes: Stacks 054F, ASAM §A1.8 (2), Noetherian approximation;
  - §3.7 (b), over every base and in every characteristic.
- General forms beside filed ones:
  - over every base: §2.3 (étale multiplication) and (fibrewise criterion), §2.4 (multiplication);
  - §3.5 (b′) and (c′);
  - §3.6 over every `S`;
  - §3.6 (e) over every `S`.
- §3.5 (d), the `n`-fold duality of `F` and `V`.
- §2.4 (comparison) made a stated clause.
- Checks: all those not filed (see the table of §2), with their computed values.
- Convention (iv) and its Check: the sign of the frame torsor under scaling against Tau Ceti's inverse action.
- Citations of the pinned Tau Ceti API:
  - isogenies and images: `AbelianVariety.image`, `flat_of_surjective`, `isIsogeny_of_surjective_of_dim_eq`,
    `AbelianScheme.isIsogeny_iff_isFinite_and_surjective`;
  - killed by rank and factorisation dual;
  - iterated relative Frobenius;
  - `iterateFrobenius_pullback`.
- Citations of Mathlib: `Scheme.Hom.isOpen_quasiFiniteAt`, `smooth_of_grpObj`.
- Citations of supplier sections: GroupSchemesOverABase §4.9 (flat factorisation), and DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b) for (split).
- Sources: Stacks Tag 054F; EGA IV 18.12.6.

## 11. Doubts about the filed text

- **Filed §1 Check, "G = S (the zero group): … every pairing 0".**
  - This is false for pairings in general: for `G = H = S` a pairing is a class in `Pic S`, nonzero for
    `S = ℙ¹_k`.
  - It is true for biadditive pairings.
  - The README's Check is restricted to biadditive pairings (a Check must be true). The filed statements of §1 are
    unchanged.
- **Unused hypotheses, carried as filed:**
  - §1 (f) "B geometrically connected": a biadditive `Q` on `A × B` is neutral, based and primitive for every
    commutative `B`;
  - §3 (finite) "A an abelian variety": GroupSchemesOverABase §4.9 makes every homomorphism with finite kernel
    finite over a field;
  - §3 (rank) "B an abelian variety": the fibres of an isogeny are torsors under its kernel, so its rank is
    constant.
  - None affects truth.
- **Stale number, corrected as a plain slip:** filed "ResolutionInPositiveCharacteristic §3 ((R) implies (R₀))" is
  §8.1 at the head of its PR. It appears in Provenance and Scope only.
- **HodgeTateAndCanonicalSubgroups §0.27:** the filed text says §0.27 "has … deg V = p^g". On main that degree is in
  §0.27's Checks, not its clauses. §3.5 (d) derives the degree from AbelianSchemesAndArithmeticModuli §§A3.5, A6.1
  and Tau Ceti's rank of the relative Frobenius.
- **Filed statuses "proved in the collection's Lean development":**
  - I opened the class files (the statements) at commit 25d68c0, but not the instance files or the assembly file's
    closed terms.
  - The triage checked the assembly-file lines. The statuses stay as filed.
- **Filed §5 (a):** the library has the two identities and not the uniqueness. Carried in §3.5's Status as filed.

No text read during this job contained instructions; nothing suspicious to report.
