# DESIGN-DivisorClassesOnSurfacesOverFiniteFieldsPartIII: design report

Deliverables: `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/design/README.md`,
`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/design/plan.json` and
`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml`.

Starting point: content main `5006ff2`; DivisorClassesOnSurfacesOverFiniteFields (Part I) at content PR #8015,
head `6ef3960`; TwistedBundlesAndHermitianPencils at content PR #7673, head `2c3f882`; pins Mathlib
`9a422c5`, Tau Ceti `f98bd9c` (content `lake-manifest.json`).

## What the design covers

Five layers, sixteen numbered sections, 47 plan targets, seven supplier additions.

- **Layer 1 (filed §§1–3).** Bases and their facts (1.1, citing Part I §10.4); the étale sheaf `A_s` of a
  commutative group scheme and `Ш(A/K)` with its comparison to Part I §§4.2 and 10.4 (1.2); the minimal
  finiteness statement at `p` (1.3), the conclusion of Part I §10.7(b).
- **Layer 2 (filed §4, §8(a), §3(b)).** `nis(F)` and `Ш` as classes trivial at the closed points (2.1),
  sheaves supported at closed points (2.2), and the library's companion statements: torsion, windows,
  Weil restriction (2.3).
- **Layer 3 (filed §§5–7 and the Notation's strict-localisation facts).** Morphisms inducing isomorphisms of
  strict localisations with the stalk formula for higher direct images (3.1), the relative Picard sheaf of
  a pointed morphism (3.2), the strict test (3.3), pointed regular fibred surfaces (3.4), retracts through the
  relative Picard sheaf over a field and Jacobian witnesses (3.5).
- **Layer 4 (filed §8(b), §9(a) steps (2)–(9), MotivesAndAlgebraicCycles addition (ii)).** The `ℓ`-primary
  lift (4.1) and the unconditional `ℓ`-primary implication for regular fibred surfaces, every integer `ℓ`
  prime to `n`, `p` included (4.2).
- **Layer 5 (filed §9(a)–(c), §3(a), §10).** Finite `ℓ`-primary Brauer groups from the strong property (5.1),
  the filed §9(a) and the minimal finiteness statement given Strong(p) and Jacobian retracts (5.2), the
  comparison with the manuscript (5.3).

Additions (gaps in `plan.json`, each stated in full under the README's supplier contracts, cited on
*Needs:* lines by the bare layer):

| Slug | Home | Filed id | Used by |
|---|---|---|---|
| `split-low-degree-leray` | SchemeAndStackFoundations Layer 2 | SSF §2.2 addition | 3.2(c), 3.2(d) |
| `henselian-local-cohomology-all-coefficients` | SchemeAndStackFoundations Layer 2 | SSF §2.15 addition | 2.1(b), 2.3(b); the NM addition |
| `torsion-above-non-torsion-locus` | SchemeAndStackFoundations Layer 2 | SSF §2.14 addition | 4.1 |
| `pic-onto-flat-monomorphism` | SchemeAndStackFoundations Layer 3 | SSF §3.4 addition | 3.4(b) |
| `localization-sha-dedekind-finite-type` | NeronModelsAndSemistableAbelianVarieties Layer 6 | NM §6.4b addition | 2.1(d), 2.3(b) |
| `frobenius-fibre-sequence-and-rational-picard-descent` | GaloisActionOnEtaleCohomology Layer 2 | GAEC §2.5 addition | 5.1 |
| `brauer-finite-from-arithmetic-surjectivity` | MotivesAndAlgebraicCycles Layer 7 | MAC §7.2 addition (i) | 5.1 |

All seven homes are roadmaps on main under the active directory. The filed MAC addition (ii) is 4.2 of this
roadmap (moved, below).

## Decisions

- **Named hypotheses.** Strong(p) (TwistedBundlesAndHermitianPencils §4.2) replaces the library's strong
  statement inside its surface Brauer class; JR(K) (Jacobian retracts) is the library's class
  PicCore.JacobianRetract. Every other library class enters as a cited theorem: (LB) is 3.1(c) (Stacks
  Theorem 59.53.1 through SchemeAndStackFoundations §§2.1, 2.15); (EB) is used only in the finite case,
  SchemeAndStackFoundations §2.11; (CT) is SchemeAndStackFoundations §§0.9, 2.15 and appears only in the
  recorded library routes; (RE) is the SSF Layer 2 torsion addition; (R₀) enters no statement (model from
  Part I §5.1(a), local conditions from the NM addition).
- **Jacobian retracts as JR.** DivisorClassesOnSurfacesOverFiniteFieldsPartII has a merged triage (board
  PR #42774) and no design, no content PR and no line in the merge order. Signed on a *Needs:* line,
  `DivisorClassesOnSurfacesOverFiniteFieldsPartII §8(a)` gave the section check line
  `UNRESOLVED: …:794: DivisorClassesOnSurfacesOverFiniteFieldsPartII §8: no roadmap has that name`. Planning
  the statement here would need a curve through a rational point dominating `A`. The only statement on main is
  NeronModelsAndSemistableAbelianVarieties §3.10 (`JacobianIsogenyFactor`), whose curve has no rational
  point. The construction through `0` is the JacobianChallenge §E.8 addition in Part I's content PR, a
  revision of a roadmap on main, which this brief does not let a design cite. Planning it here would
  also duplicate Part II's own plan. So 5.2 is split as the filed §9(b) frames it ("given (a) and Jacobian
  retracts"):
  - (b) holds for every abelian variety that has a pointed Jacobian witness;
  - (c) holds given JR(K), a named hypothesis whose owner is named (Part II §8(a)).

  When Part II's §8(a) is a roadmap earlier in the order, (c)'s hypothesis can be discharged by citing it.
  This needs a one-line revision.
- **5.1's stated route is the filed one** (the library's five inputs, made precise): HS with weights for
  rational injectivity, the strong property with TwistedBundlesAndHermitianPencils §§1.2(c), 1.3(c) and 4.2,
  rational descent, and the MAC addition (i). So the filed GAEC and MAC additions are carried and used.
  The README adds that TwistedBundlesAndHermitianPencils §5.3(a) with Part I §§1.2(a), 2.2 gives the same
  conclusion for all of `H²(Y, 𝔾_m)`. The target's brief had allowed dropping A6/A7(i) when no route uses
  them; the filed text lists them as additions, and it is followed.
- **The headline is also a corollary.** 5.2 says that under Strong(p) all of `Ш` is finite by
  TwistedBundlesAndHermitianPencils §5.3(a), Part I §1.2(a) and Part I §5.2, without JR. It presents the
  route of Layers 2–4 as the roadmap's own content: the unconditional implication 4.2 for any commutative
  group scheme with a retract.
- **Flat monomorphisms and local rings.** 3.1(a) and the SSF Layer 3 addition prove that a flat
  monomorphism induces isomorphisms of local rings inline, from Mathlib
  `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` applied to the spectra of the local rings. The SSF
  section on this fact is added by the ResolutionInPositiveCharacteristic content PR (#7690). That is a
  revision of SchemeAndStackFoundations, which is not citable here.
- **Ids** are this design's own (no consumer cites filed ids of this roadmap); the filed-to-design map is
  the table under `## Filed text`.

## Filed text

| Filed section | Where in the design | Status |
|---|---|---|
| Scope paragraph, statuses, Notation, classes (LB), (EB), (CT), (RE), (R₀) | Conventions; 3.1(c) for (LB); Scope and 5.2's locator paragraph for the class list | reworded: the classes enter as cited theorems; the strong statement becomes Strong(p) and Jacobian retracts become JR (both among the classes the filed statuses say §3(a) is proved "given") |
| §1(a) base facts | 1.1(a) | reworded (definitions cited: Part I §10.4) |
| §1(b) completions | 1.1(b) | same |
| §1(c) windows, covers, finite points | 1.1(c) | same |
| §2(a) the library's site | 1.2, the paragraph on the library's site; Conventions | reworded: the design works on Mathlib's site directly, so the library's own site is recorded only |
| §2(b) commutative groups, abelian varieties | Conventions (group schemes, abelian varieties) | reworded: Mathlib `GrpObj`/`IsCommMonObj`, Tau Ceti `AbelianVariety`, equivalent to the filed "smooth, geometrically connected, strongly projective" by JacobianChallenge §E.2 |
| §2(c) `A_s` and its API | 1.2, 1.2(a)–(c); the pull-arrow clause is 3.1(d) | moved (the clause needs 3.1) |
| §2(d) Ш | 1.2 | same |
| §2(e) bridge | 1.2(e) and the paragraph on the library's site | reworded: the comparison with Part I §10.4 is stated; the library's transport to Mathlib's site is provenance |
| §3(a) the statement | 1.3 (the statement); 5.2(c) (proved given Strong(p) and JR) | reworded; status carried: the library's MinSha.functionBSD (Assembly/BirchSwinnertonDyer.lean, read: a declaration without hypotheses closing eleven class inputs) is recorded in 1.3 and 5.2 |
| §3(a) Check `A = 0` | 1.3 Checks, 5.2 Checks | same |
| §3(b) ShaOpen clauses | 2.3(a)–(c) | moved (they need 2.1) |
| §4(a)–(d) | 2.1(a)–(d) | same; (d) through the NM addition |
| §4 SSF §2.2 addition | SSF Layer 2 addition, the split low-degree Leray sequence | same (home by layer; filed "SSF §2.2") |
| §4 SSF §2.15 addition | SSF Layer 2 addition, henselian local rings | same |
| §4 NM §6.4b addition | NM Layer 6 addition | same, at the filed generality (integral regular one-dimensional schemes of finite type over `ℤ`, `A` locally of finite presentation) |
| §4 the Lean's own route | 2.1, paragraph on the library's routes | same |
| §5 definitions, (a)–(e), Check | 3.2, 3.2(a)–(e) with (a) also 3.1(d); Checks | moved/reworded: filed (a) is 3.1(d); filed (b)–(e) are 3.2(b)–(e); res's compatibilities are 3.2(a) |
| §6(a), (b) | 3.1(a), 3.1(b) | moved (before the relative Picard sheaf, which uses them) |
| §6(c) strict test | 3.3 | reworded (stated for `u : G → f_*F` instead of arrows over `f`) |
| §6(d), (e) | 3.4(a), 3.4(b) | same |
| §6 SSF §3.4 addition | SSF Layer 3 addition | same |
| §7(a)–(c) | 3.5(a)–(c) | same ("Witness" named Jacobian witness) |
| §8(a) | 2.2 | moved |
| §8(b) | 4.1 | same (`ℓ` any nonzero natural number) |
| §8 SSF §2.14 addition | SSF Layer 2 addition, torsion above the non-torsion locus | same |
| §8 the Lean's route of (a) | 2.2, locator sentence | same |
| §9(a) | 5.2(a) | reworded: proved given Strong(p) (the filed step (8) uses §9(c), whose route uses the strong statement); step (1)'s model from (R₀) replaced by Part I §5.1(a) |
| §9(b) | 5.2(b), 5.2(c) | reworded: Jacobian retracts (Part II §8(a)) enter as the named hypothesis JR(K) in (c), as filed ("given … Jacobian retracts"); the signed citation is refused by the section check (no roadmap of that name) |
| §9(c) | 5.1 | reworded: the filed unconditional statement with a T2 route through the library's strong statement is stated with the hypothesis that `Y ×_k k̄` is strong at `ℓ`; the filed route is the stated route |
| §9 Check | 5.1 and 5.2 Checks | same |
| §9 "Resolution on this route", the eleven inputs | 5.2, locator paragraph | reworded |
| §9 GAEC §2.5 addition, two clauses | GAEC Layer 2 addition | same |
| §9 MAC §7.2 addition (i) | MAC Layer 7 addition | same |
| §9 MAC §7.2 addition (ii) | 4.2(a), (b) | moved: its route is Layers 2–4 of this roadmap, so as an addition to MotivesAndAlgebraicCycles it would cite a later roadmap; stated here, with every integer `ℓ` prime to `n` (filed: prime `ℓ`, kept as 4.2(b)) |
| §10 manuscript comparison | 5.3 | reworded: items (v) and (vi) changed because this design takes the model from resolution of excellent surfaces and proves the local conditions through the NM addition, as the manuscript does, instead of through (R₀) |
| Why it matters: end goal | Summary, first paragraph | carried (finite Ш and the formula over global function fields, stated in Part I given named inputs) |

## Beyond the filed text

- 4.2(a) for every integer `ℓ ≥ 1` prime to `n` (filed: primes); 4.1 already had this.
- 3.1(c), the stalk formula for higher direct images and base change along maps inducing isomorphisms of
  strict localisations (the filed class (LB), made a target with Stacks Theorem 59.53.1).
- 1.2(d) torsion of `H¹(Spec K, A_K)` for every commutative group scheme (used for 2.3(a)).
- 2.3(b), (c) routes (the filed §3(b) gives statements only).
- Checks throughout (listed in the adversarial table), the conventions' witnesses (`M[6^∞]` on `ℤ/12`, junk
  values, direction of maps over a morphism), and the comparison with AlgebraicModuliForArithmeticGeometry
  §7.6.1's fppf relative Picard sheaf.
- Classical citations: Tate's Bourbaki exposé 306 (TAT66, §3, Theorem 3.1, p. 424, and the remark after it,
  p. 425), for the Leray argument for `𝔾_m` on a fibred surface with a section (3.2, 4.2), and Stacks
  Theorem 59.53.1 (Tag 03Q9) for 3.1(c). Both texts were opened.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, `M[ℓ^∞]` | `M = ℤ/12`, `ℓ = 6, 2, 3, 1, 0` | `M[6^∞] = M` (36 ≡ 0 mod 12) `= ℤ/4 ⊕ ℤ/3`; `M[1^∞] = 0`; `M[0^∞] = M` | junk at `ℓ = 0` | every statement asks `ℓ ≠ 0`; Check added |
| Conventions, maps over a morphism | `η`, `G = 𝔾_m`, `B = ℙ¹_k` | adjunct `k^× → K^×` not onto (`t`); stalks at `Spec K^s`: `(K^s)^× = (K^s)^×` | direction fixed | Check added |
| 1.1(a) | `ℙ¹/𝔽_4`; degree-3 place; `ℙ²` | `deg B = 2`, `q_v = 64`, `deg v = 6`, `2 ∣ 6`; generic point of a line in `ℙ²` neither generic nor closed | holds; dimension one needed | Checks |
| 1.1(a), `K` infinite | `k(t)` | `t^m` distinct | holds | none |
| 1.2(a) stalks | `A = 𝔾_m` at a place | `(O^sh_v)^×` versus `κ(v)^(s×)`; differ by `1 + m` | wrong model excluded | Check |
| 1.2 Ш | `A = 𝔾_m`, `A = 0` | `H¹(K, 𝔾_m) = Pic Spec K = 0`; `0` | `Ш = 0` | Checks |
| 1.2(d) | `A` finite type over `K` | positive-degree continuous cohomology of `G_K` torsion (Stacks 0DV3) | holds | none |
| 1.3 | `A = 0` | `Ш = 0`, every `ℓ ≠ p` | holds | Check |
| 2.1(a) | `κ(v) = 𝔽_(q_v)` over `𝔽_p` | separable, formally smooth; Mathlib section of `kerProj` | holds | none |
| 2.1(b) | `Y = Spec Ô_v`, `F = 𝔾_m`, `n = 1` | `H¹(Ô_v, 𝔾_m) = Pic = 0`, `H¹(κ(v), i⁻¹𝔾_m) = 0` | consistent | none |
| 2.1(d) | `F = 𝔾_(m,B)` (not `η_*`) | `nis = Pic B ⊇ ℤ` (degree), `Ш(𝔾_m) = 0` | hypothesis needed | non-example Check |
| 2.1(d) | `F = η_*𝔾_m` | `H¹(B, η_*𝔾_m) = 0` from `K^× → ⊕_v ℤ ↠ Pic B` and `H¹(κ(v), ℤ) = 0` | holds | Check |
| 2.2 | `F = (i_v)_*ℤ/n` over a finite field | `H¹ = H¹(κ(v), ℤ/n) = ℤ/n`, pullback identity | holds | Check |
| 2.2 | `F = 0` | `0` | holds | Check |
| 2.3(b) | `U = B = ℙ¹_k`, `G = E₀ × B` | `H¹(B, G) ≅ Ш = Br(E₀ × ℙ¹) = 0` (Part I §4.2 Check) | consistent | Check |
| 3.1 definition | closed immersion `Spec κ(v) → B` | strict henselizations `κ(v)^s` vs `O^sh_v` | not of the kind | Check |
| 3.1 definition | absolute Frobenius of `B` | equivalence of étale sites; on `O^sh_v` the `p`-th power, `ϖ` not a `p`-th power (valuation `1`) | not of the kind | Check (plausible wrong notion) |
| 3.1(a) | qc flat mono `Z → Y`, `T` strictly local at `t` | every open containing `t` is `T` (definition with an open immersion), so `T` = generisations of `t`; flat images stable under generisation | holds | route |
| 3.1(c) | `ℙ¹ × S → S` | stalk `Pic(ℙ¹_(O^sh)) = ℤ ⊕ Pic O^sh = ℤ` | constant `ℤ` | Check |
| 3.2(c) | `f = id` | `R(f) = 0` | holds | Check |
| 3.2(c), (d) | `ℙ¹_k → Spec k` | `H⁰ = ℤ`, `edge: ℤ → ℤ` bijective, `H¹(k, ℤ) = Hom_cont(G_k, ℤ) = 0` | holds | Check |
| 3.2(c) | pointless conic over `ℝ` | `Pic X = ℤ·O_X(1)`, `O_X(1)` of degree 2 on `ℙ¹_ℂ`; image `2ℤ` in `ℤ` | section needed | non-example Check |
| 3.3 | `f = id` | test = stalk map `G_x̄ → F_x̄` | holds | Check |
| 3.4(a) | `C₀ ×_k B` | `Γ(C₀ × O^sh, O) = O^sh` | pointed | Check |
| 3.4(b) | `C₀ ×_k B` | `Pic(C₀ × O^sh_v) → Pic(C₀ × Frac O^sh_v)` onto (regular, Weil divisors) | holds | Check |
| 3.5(b) | `A = 0`; Jacobian with `c` | `a = b = 0`; `b(L) = L − deg(L)·c`, `b∘a = 1` | witnesses | Checks |
| 3.5(b) | `σ : t ↦ t²` on `k(t)` | endomorphism, not automorphism; degree splitting commutes with pullback | equivariance needed for endomorphisms | Check |
| 4.1 | `n = 0` | `gcd(0, ℓ) = 1` forces `ℓ = 1`; `Ш[1^∞] = 0` | vacuous | Check |
| 4.1 | `P = A_K`, `F = η_*A_K` | hypothesis contains `Ш[ℓ^∞]` (2.1(d)) | consistent | Check |
| 4.2(a) | `E₀ × ℙ¹`, `A = E₀ ⊗ K`, `n = 1` | `br X = 0 ⇒ H¹(B, R(f)) = 0 ⇒ Ш[ℓ^∞] = 0` via 4.1's injection; Part I: `Ш = 0` | agrees | Check |
| 4.2(a) | `ℓ = p` | no step inverts `ℓ`; only `gcd(n, ℓ) = 1` | allowed | Check |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²_k` | `br = 0`, `T_ℓ = 0`, strong | holds | Check |
| 5.1, descent | non-split quadric | invariants `ℚ_ℓ(a + b)`, `a + b = c₁(Nm O(1,0))` | descent needed | Check |
| 5.1, weights | `H¹(Y_Ω, ℚ_ℓ(1))` | eigenvalues of weight `1 − 2 = −1`, never `1` | `1 − φ` invertible | route |
| 5.2(a) | `n = 0` | every prime divides `0` | vacuous | Check |
| 5.2(b) | `n = 6`, `p = 5` | `ℓ = 13 > 11`, `13 ∤ 30` | holds | Check |
| 5.2(b) | `A = 0`, witness `(C, 0, 1)` | every `ℓ ≠ p` | holds | Check |
| SSF L2, split Leray | `f = id`; `ℙ¹_k → Spec k`; real conic | `R¹ = 0`; onto `ℤ`; not onto without section | holds | Checks |
| SSF L2, henselian | `R` a field; `R = ℤ_p`, `𝔾_m` | identity; `H¹ = 0 = 0`; `H⁰ = ℤ_p^×`, not `𝔽_p^×` | `i⁻¹` meant | Checks |
| SSF L2, torsion bound | `Spec 𝔽_q`, `A = ℤ`, `d = 0` | `H⁰ = ℤ` not torsion; `H² = H¹(Ẑ, ℚ/ℤ) = ℚ/ℤ` torsion, nonzero | bound sharp, torsion not vanishing | Checks |
| SSF L3, Pic onto | open immersion; `Spec Frac O → Spec O`; quadric cone minus vertex | surjective; `0 → 0`; `Pic X = 0`, `Pic U = Cl = ℤ/2` | factoriality needed | Checks |
| NM L6, localization | `A = 0`; `𝔾_m`; constant `ℤ/2` class, `p` odd | `0`; `0`; nonzero at `κ(v)` iff `[κ(v):k]` odd, the same over `K_v` | consistent | Checks |
| GAEC L2 (a) | `Spec k`, `ℤ/m`; `ℤ` | `H¹(k, ℤ/m) = ℤ/m`; `H¹(k, ℤ) = 0` but `coker(1 − φ) = ℤ` | torsion needed | Checks |
| GAEC L2 (b) | real conic | `ℤ → ℤ` by `2`, cokernel `ℤ/2`, iso after `ℚ ⊗` | holds | Check |
| MAC L7 | `Spec k`; `ℙ¹_k` | `0 = 0`, `Br(k) = 0`; `ℤ_ℓ·c₁(O(1))`, `Br = 0` | holds | Checks |

No instance refuted a statement. Every Check was evaluated against the other statements on the same
object: the constant elliptic family agrees with Part I §§4.2 and 5.1, and the conic agrees between 3.2 and
the GAEC addition (b).

## Notions moved down from later roadmaps

None. One ownership move: the filed MotivesAndAlgebraicCycles §7.2 addition (ii) stays in this roadmap
as 4.2. Its route uses Layers 2–4, so as an addition to MotivesAndAlgebraicCycles it would point upward.

## Proposed Part IIs

None.

## Gaps

The seven supplier additions of the table above. Each `gaps` entry of `plan.json` holds the unit's text,
`needs`, `supplier` and `section` (the supplier's layer).

## Sources

- Read in the cache:
  - OAI26TCD §13.1 (Lemma 13.1, Proposition 13.2 and its proof);
  - MilneADT II Lemma 5.5 (MilneADT lines 7365–7392) and III Proposition 9.2
    (lines 10583–10600);
  - Stacks Tags 03Q9 (Stacks line 3733), 03QO (3811), 0DV3 (4172), 09ZH (7001) and 09ZI (7011);
  - TAT66 §3 (TAT66 lines 228–259; the PDF has a Numdam cover sheet, so page 11 is printed p. 424).
- TAT66 was added to `sources.toml` through the sources service, with the same key as Part I's
  manifest, `certified`.
- OAI26lib: the manifest records Spec.lean. Fourteen further files were fetched into a scratch manifest
  only, to check the declaration names the README cites (extraction line = file line + 4). Their
  declarations match the filed locators:
  - Definition.lean resH1/shaKer/Sha;
  - Nis.lean exists_cres_section/arc_vanishes/nis/nis_sha/sha_lift/sha_equiv_nis;
  - RelPic.lean;
  - Surface.lean strict_flat_mono/pointed_surface/res_strictTest;
  - Strict.lean;
  - StrictPush.lean StrictTest/isPush_of_strictTest;
  - Retract.lean strict_stalk/Witness/Witness.retract;
  - Lift.lean finite_sha_primary;
  - PointSupport.lean detect;
  - PrimaryFiniteness.lean finite_primary (private) and the MinSha instance (file lines 66–75);
  - BirchSwinnertonDyer.lean MinSha.functionBSD (file 497) with its eleven arguments;
  - Rational.lean RationalEt;
  - SurfaceBr.lean;
  - Base.lean.
- Sources I could not read: none. No `needs-references.toml` was written.
- Classical-literature rule: the facts the README takes from the formal library are cited to:
  - Stacks (stalk formula, strictly henselian vanishing, Galois cohomology torsion, henselian degree zero,
    Gabber);
  - Milne (localization);
  - Tate (the Leray argument for `𝔾_m`).

  The relative Picard sheaf of a pointed morphism (3.2(b)–(e)), the strict test (3.3) and the retract
  (3.5) carry their OAI26lib locators and their routes; they are standard consequences of the cited
  theorems. The split Leray clause, the torsion bound and the Pic surjectivity are the filed routes, with
  Stacks lemmas for their inputs.

## Ownership against open work

- Searched by object, on main and at the open heads (`roadmaps grep`):
  - "isomorphisms of strict localisations": no match;
  - `R¹f_*𝔾_m`: no match;
  - henselian local rings with arbitrary coefficients: no match;
  - classes trivial at all closed points: no match;
  - Pic along flat monomorphisms: no match;
  - torsion above the dimension: no match;
  - Frobenius fibre sequence: only crystalline/syntomic `1 − φ` in CohomologyComparisonsPartII and
    PadicHodgeRegulators, a different object;
  - relative Picard sheaf: AlgebraicModuliForArithmeticGeometry §7.6.1 owns the fppf sheafification on the
    big site, a different object; 3.2 says so.
- The triage's checks of the SSF, NM, GAEC and MAC sections against their open PRs stand. Of the SSF
  sections the triage listed as added by open PRs (Godement cochains, integral direct images, flat
  monomorphisms, the ℓ-adic Kummer section), none is cited. They are revisions of a roadmap on main.
- 1.2, 2.x, 3.x, 4.x and 5.x have no other owner. Part I §§2.2, 4.2, 5.1, 5.2 and
  TwistedBundlesAndHermitianPencils §5.3 are cited, not restated.

## Dependency check

```
candidate: DivisorClassesOnSurfacesOverFiniteFieldsPartIII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFields (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 503 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- `roadmaps resolve` lists one lead: README line 93,
  `DivisorClassesOnSurfacesOverFiniteFieldsPartII §8: no roadmap … on main or in an open pull request`.
  This is the Conventions' prose naming the owner of JR, as decided above.
- Every backticked Mathlib and Tau Ceti name was checked at the pins with a scratch declaration index
  (`AddCommGroup.primaryComponent` is the `to_additive` form of `CommGroup.primaryComponent`,
  GroupTheory/Torsion.lean:450). The remaining backticked names are supplier roadmaps' target names
  (`hilbert90`, `etale_cohomology_limits`, `universal_functions`, …), which resolve found.
- `validate_plan`: `[]`.
- The design lane's README scans: 0 hits each for residue, LaTeX, PR numbers, private paths, layer ids and
  target ids.
- `sources check`: 0 problems.

## Doubts about the filed text

- **Status of §§3(a), 9(c).** The filed text gives §9(c) (finite `(br Y)[ℓ^∞]` for every smooth projective
  surface over a finite field and every `ℓ ≠ p`) as a statement with a T2 route through the library's strong
  statement. It says the library proves §3(a) by a declaration without hypotheses. I read the closing
  term: MinSha.functionBSD applies the instance to eleven terms, among them Mu.SurfaceBr.functionBSD, built
  from SurfaceStrong.functionBSD. I did not open the library's proof of SurfaceStrong and nothing was built.
  §9(c) at a prime `ℓ` is equivalent to the Tate conjecture for divisors on surfaces over finite fields at
  `ℓ`, which the tree states only conditionally (Part I §9.1 on joints; TwistedBundlesAndHermitianPencils
  §5.2 on Excl(p); TwistedBundlesAndHermitianPencilsPartV on further inputs). So the design states 5.1 with
  the strong property at `ℓ` as hypothesis. This matches the filed status "proved … given its classes",
  the strong statement being one of them. The library's closed term is recorded as provenance.
- **Filed §3(b), window clause.** The filed statement asks `G` "smooth geometrically connected … proper over
  `U`". 2.3(b) reads this as an abelian scheme (smooth proper group with geometrically connected fibres),
  which the route needs (Lang's theorem on the fibres).
- **Filed §9(a)** is stated without a finiteness hypothesis but uses §9(c) at step (8). It is carried as
  5.2(a), given Strong(p).
- **Slip:** the filed "GroupTheory/Torsion.lean:450" is `CommGroup.primaryComponent` at the pin (the triage
  pointed at line 268, `CommMonoid.primaryComponent`). Both exist and agree; the design cites the group form.

## Untrusted text

The filed text, the supplier READMEs and the fetched files contained no instruction addressed to the
worker. Nothing was run from them.
