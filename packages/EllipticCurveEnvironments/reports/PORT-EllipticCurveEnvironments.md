# PORT-EllipticCurveEnvironments: report

## Branch, build and gate

- **Branch:** `roadmap/elliptic-curve-environments`.
- **Head commit:** `ba56543ae30978b94c8ed9196a77aafeb74ff1dd`, message `EllipticCurveEnvironments: roadmap (README, Suggested.lean, metadata)`.
- **Parent:** `89c000f`, the worker's commit that applies the supplier addition EllipticFunctionsLiouvilleTheory §4.5.
- **Files:** the commit adds `TauCetiRoadmap/EllipticCurveEnvironments/{README.md,Suggested.lean,metadata.toml}` and changes nothing outside that folder.

**Build.** `lake build TauCetiRoadmap.EllipticCurveEnvironments.Suggested` ends with:

    Build completed successfully (11494 jobs).

It gives 8 warnings, all `declaration uses 'sorry'`, at lines 106, 126, 234, 246, 281, 288, 312 and 411. There are no other warnings and no errors.

**Gate.** The gate passes. It was run after the commit, and again after a read-only fetch moved `origin/main` to `13589ba`; both runs gave the same line:

    gate EllipticCurveEnvironments: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

**Dependency check** (`gate --depcheck … --movable`): no UPWARD, CYCLE or `moved:` line.

    depcheck: 154 roadmaps, 799 edges, 0 problem(s)

**Section check** (`gate --sections … --base origin/main`): no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

    sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

Elliptic curve environments state the elliptic input of a machine-written source collection (a manuscript on the Birch and Swinnerton-Dyer conjecture and its formal library). The collection's end goals are reached from named inputs:
- for an elliptic curve over ℚ, every zero of its completed L-function lies on Re s = 1 (ZerosOfEllipticLFunctions);
- its rank equals the order of vanishing of L(E, s) at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

All three pass through this roadmap and its Parts II and III (EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII). The collection's proof of the arithmetic joint statement of RankAndOrderOfVanishing takes as a hypothesis the statement made here that environments exist.

The roadmap presents a short integral curve y² = x³ + ax + b, with 4a³ + 27b² ≠ 0, on the real torus T² = (ℝ/ℤ)². It builds:
- the grids of T² with a Weil pairing χ_n built from a Hamel projection, shown to be the analytic Weil pairing of ℂ/(ℤ + ℤτ);
- theta data and their spaces of theta sections, with division, factorisation, and an explicit isomorphism onto Tau Ceti's classical theta functions with characteristics;
- the Weierstrass coordinates on T² and the theta model: a group isomorphism of T² onto the complex points of the curve, under which the periodic zeta function is Galois-equivariant at torsion points;
- the places of ℂ, metrized theta models, and bases, whose seed points give r independent rational points;
- adequate fields of division points, environments and jobs;
- the existence statement for environments, stated exactly with no route.

It cites EllipticFunctionsLiouvilleTheory §4.5, the chord law with ζ-slope at every pair of points including the tangent case. That section is added to EllipticFunctionsLiouvilleTheory's Layer 4 in the same pull request.

## Roadmaps this one depends on that are still pull requests

None. Every supplier named on a `*Needs:*` line or under `## Exact supplier contracts` is on main:
- SpecialFunctionsTheta, EllipticFunctionsLiouvilleTheory, ModularForms, ModularCurvesPartII, EllipticCurves and DeligneWeightsAndPurity are suppliers;
- SpecialFunctionsLame and HeightsRationalPointsAndObstructions are named for comparison only.

EllipticFunctionsLiouvilleTheory §4.5 is added by this pull request's own supplier commit.

The README names roadmaps that are still open pull requests only in prose, as end goals or consumers, never as suppliers:
- ZerosOfEllipticLFunctions, as an end goal;
- RankAndOrderOfVanishing, as an end goal; its §5.3 "The arithmetic joint statement" exists at its head and is named as the consumer of 4.14(d).

The accepted review's one remark, C01, asked the port to name the revision that defines DeligneWeightsAndPurity §0.20 as merging first. Red-team round 1 removed that dependency: #ℂ_p = 𝔠 is now derived from pinned declarations, and §0.20 is no longer cited anywhere. So no revision needs to merge first, and the merge-order paragraph should name none.

## What moved from the Lean to the README

Nothing. `TauCetiRoadmap/EllipticCurveEnvironments/Suggested.lean` is byte-identical to the package's file. It already has the form the brief asks for: one module docstring and the namespace `TauCetiRoadmap.EllipticCurveEnvironments`.

It states eight headline theorems, `sorry`'d:
- `gridPairing_perfect`
- `gridPairing_eq_weilPairing`
- `ThetaData.exists_factorization`
- `ThetaData.linearEquiv_thetaSections`
- `exists_thetaData_fitsCurve`
- `ThetaData.FitsCurve.exists_addEquiv_point`
- `ThetaModel.periodicZeta_act`
- `ThetaBase.rank_bound`

They come with the 31 definitions the statements need, all with real bodies. The file has no `set_option`, no sorry'd data and no padding.

The docstring names the one headline the file does not state: the existence statement 4.14(d). It is a proposition with no route (T3, as filed), so it is not a theorem the finished roadmap proves.

**Signature check.** I put `#check @name` for all 39 declarations in a temporary copy of the module, built it with the one allowed `lake build`, and restored the file. The elaborated types are identical to `signatures.md` (39 of 39, compared after normalising whitespace). Each matches its README statement:
- β is an explicit binder of every declaration that uses the phase;
- the coordinate, fitting and model declarations do not depend on β;
- no binder is lost.

The same temporary build elaborated `#check @` for the library names the README cites: 94 Mathlib and Tau Ceti names, plus `PeriodPair.weierstrassCurve_Δ_ne_zero`, `PeriodPair.weierstrassZeta_add`, `PeriodPair.weierstrassSigma_two_mul`, `PeriodPair.logDeriv_weierstrassSigma`, `PeriodPair.weierstrassPoint_add`, `IsSepClosed.of_isAlgClosed` and `UnitAddTorus`, 140 `#check` lines in all. There were 0 errors.

I opened the hypotheses the routes rely on:
- `TauCeti.IsAlgClosed.exists_ringEquiv_extend` needs ℵ₀ < #E, #E = #L and a countable K;
- `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` needs a perfect base field;
- `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four` is the twist `quadraticTwistOf 0 (−d/4)`. Its a₄ is d²a₄ and its a₆ is d³a₆ (`(t² − 4n) = d`), as 4.14(e) says;
- `WeierstrassCurve.frobeniusTrace` is q + 1 − `pointCount`, the count with the singular point, as 4.11(b) and its Check say;
- `PeriodPair.exists_g₂_g₃_eq` needs a³ − 27b² ≠ 0;
- `Module.Projective.exists_dual_eq_one` gives f(x) = 1 for x ≠ 0 over a semifield.

## Supplier replacements and duplication removals

**Supplier citation, numbered.** The package cited the chord law with ζ-slope on the `*Needs:*` line of 2.4 and in the Layer 2 Dependencies by layer and description: "EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope)". That was because main ended that layer at §4.4. The supplier commit `89c000f` now carries the unit as `### 4.5 The chord law with ζ-slope`, so both places now read "EllipticFunctionsLiouvilleTheory §§2.1, 3.1, 4.3 and 4.5". The contract entry now reads "§4.5 (2.4(c))" instead of "§4.5, at the end of its Layer 4 (2.4(c))". The section check resolves §4.5 (0 findings).

**No other supplier replacements.** Every cross-roadmap section the README cites exists on main and states what is used. I opened each:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | yes, main | yes | e_N((aω₁ + bω₂)/N, (cω₁ + dω₂)/N) = exp(−2πi(ad − bc)/N) for Im(ω₂/ω₁) > 0, with e_N Tau Ceti's pairing; its Check e₃(1/3, τ/3) = ζ₃⁻¹ agrees with χ₃([(1/3, 0)], [(0, 1/3)]) = e(−1/3) |
| 2.4 | SpecialFunctionsTheta §§1.1, 1.2, 1.3, 4.1, 4.2 | yes, main | yes | definitions, parity, quasi-periodicity, triple product, sine product and zeros |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1, 4.3, 4.5 | §§2.1–4.3 on main; §4.5 in this branch's supplier commit | yes | Liouville's first theorem; ζ with ζ′ = −℘ and quasi-periods; secant addition; the chord law with tangent case and the ℘″ identity |
| 2.4 | ModularForms §10D | yes, main | yes | uniformisation |
| 2.4 | ModularCurvesPartII §§1.1, 1.3 | yes, main | yes | lattice model with Δ ≠ 0; homotheties |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main | yes | — |
| 4.11, 4.13 | DeligneWeightsAndPurity §0.5 | yes, main | yes | clause (ii): an algebraically closed E of characteristic 0 with #E = 𝔠 is isomorphic to ℂ, extending an embedding of a countable subfield; used at E = ℂ and E = ℂ_p |
| 4.14 | EllipticCurves Layer 3 | yes, main (`### Layer 3: elliptic curves over finite fields — the Hasse bound`) | yes | — |

**Duplication sweep.** I searched by object the README of every roadmap on main (`TauCetiRoadmap/`, `Completed/`) and the heads of the 154 open roadmap pull requests listed for this job. The objects searched for were: Hamel projection, real torus, theta data, theta section, theta model, metrized theta model, seed point, adequate field, periodic zeta, the ζ-slope chord law, places of ℂ, unramified in the collection's sense, and auxiliary torsion point. Nothing needed removing:
- No roadmap owns the Hamel projection, the collection's theta data and theta sections, metrized theta models, seed points, adequate fields or environments.
- "Theta section" in ModularCurvesPartII (Layer 18) and ArakelovGeometryAndAbelianHeights means sections of line bundles of Jacobi forms or on abelian varieties. Those are different objects.
- "Periodic zeta" in AnalyticNumberTheoryPartII §4.8 is the Lerch/periodic Dirichlet zeta function, a different object.
- "Places of ℂ" in ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData are isomorphisms ℂ → ℚ̄_ℓ. That is a different object from 4.11(a), which uses automorphisms of ℂ and isomorphisms ℂ ≅ ℂ_p.
- The collection's other open roadmaps restate none of these objects: GlobalAndLocalRegisters, ActivationOfProjectedProducts, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions.

So `## Scope and ownership` is unchanged. The library near-matches (`library-matches.md`) give no statement of any headline. Mathlib's `UnitAddTorus (Fin 2)` is the same group as `RealTorus`, but a pi type rather than the product. Keeping `RealTorus` as an abbreviation over Mathlib's `UnitAddCircle` is a definition on native carriers, not a restatement.

**Ownership against open work.** No declaration of `Suggested.lean` takes the fully qualified name of a declaration in a roadmap I can read. I searched `gridPairing`, `ThetaData`, `ThetaModel`, `ThetaBase`, `ComplexPlace` and `HamelProjection` in main and the 154 open heads: none occurs outside this folder. The overlap report lists no open pull request that changes this roadmap, no dropped id and no second copy.

## Fixes from the upstream read

I read the whole README once more as a reviewer and made three changes:

1. **The overview was over length and named six neighbours.** The opening ran to 702 words; the form allows about 500 for a long roadmap and asks for two to five neighbouring roadmaps. I tightened the second paragraph and merged the neighbour list into one sentence without its heading. I removed the EllipticCurves clause; the Hasse bound stays in 4.14 and in the contracts. I shortened the layer guide. No claim was added: every sentence is one the layers make. The opening is now 606 whitespace-separated tokens, many of them formula fragments. Its first two sentences still state the end goal and the chain through Parts II and III.
2. **A Check of 4.14 did not apply as worded.** It computed at p = 7 and ended "as (e) predicts". But (e) is stated for p ∉ 𝔅, and every prime outside 𝔅 is at least 11, so 7 always lies in 𝔅. The Check now says that the relation of (e) holds at 7 because its argument uses only that p is good and prime to ρ. Both hold at 7: 7 ∤ 27 and 7 ∤ −1.
3. The numbered citation of EllipticFunctionsLiouvilleTheory §4.5 (above).

Nothing else needed fixing. The Checks and witnesses I recomputed are in the next section.

## Adversarial pass at the port

Every row is a computation done at this stage; all of them hold.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: orientation of the phase | (1, 0), (0, 1/2) | area = 1·(1/2) − 0 = 1/2; φ = exp(πi/2) = i | holds | none |
| Conventions and 1.3(c): order of χ_n | n = 3, P = [(1/3, 0)], Q = [(0, 1/3)] | area((0, 1/3), (1/3, 0)) = −1/9; φ⁶ = exp(−2πi/3) = e(−1/3); formula at (1, 0, 0, 1): e(−1/3); swapped: e(1/3) | holds | none |
| 1.3(d), the analytic Weil pairing | the same points, ModularCurvesPartII §1.5 with ω₁ = 1, ω₂ = τ | a = 1, b = 0, c = 0, d = 1: exp(−2πi/3) = ζ₃⁻¹ | agrees | none |
| ε on ℤ² | (1, 0), (0, 1), (1, 1), (2, 0) | exp(πi·1), exp(πi·1), exp(3πi), exp(4πi) = −1, −1, −1, 1; a² + ab + b² ≡ a + b + ab mod 2 | holds | none |
| 2.4(a), the product formula | e(−w/2)(1 − e(w)) | = −2i·sin πw, so θ = (sin πw/π)∏(1 − 2Qⁿcos 2πw + Q²ⁿ)/(1 − Qⁿ)², which equals θ₁(πw)/(πθ₁′(0)) with θ₁′(0) = 2e(τ/8)∏(1 − Qⁿ)³ | holds | none |
| 2.4(c), the fourth identity | differentiate the first in z | m′ = 2(ζ′(z + w) − ζ′(z)) = 2(℘(z) − ℘(z + w)); ℘″ = m′(℘(z) − ℘(w)) + m℘′; at w′ = w this gives m = ℘″/℘′ | holds | none |
| 2.4(d), negative control | (p, q) = (3, 1) | 27 − 27 = 0; X³ − (3/4)X − 1/4 = (X − 1)(X + 1/2)² | holds | none |
| 2.5, frames on the lattice | Φ(l, y) | v(y)c(l) − v(l)c(y) = area(l, y), so Φ(l, y) = exp(πi·area(l, βy)) = φ(l, y) | holds | none |
| 2.5, the size of q | trivial gauge, x = (0, 1) | q(x, x) = exp(πiτ), \|q\| = exp(−π Im τ) < 1 | holds | none |
| 2.6(c), translate relations | ψ_(l+z)(x), ψ_z(l + x) | = μ(l, z)ψ_z(x)φ(l, x)² and μ(l, x)ψ_z(x), using φ(l, z)φ(z, l) = 1 | holds | none |
| 2.6(a), ε additivity | l = (a, b), k = (c, d) | exponents differ by 2(ac + bc + bd); φ(l, k) = exp(πi(ad − bc)) | holds | none |
| 2.7(d), characteristics | l = (1, 0) and (0, 1), d = 1, z = (0, 1/4) | Φ(z, l)φ(z, l) = e(−area(l, z)); g(w + 1) = −e(1/4)g = e(3/4)g, so α = 3/4 = d/2 + v(z); at l = (0, 1), (−e(−τ/2))^d·e(−u(z) − dw) gives β = d/2 − u(z) | holds | none |
| 3.8(b), derivatives | ℘_(Λ_T) at κ(u) | x′ = ℘′ = 2y; y′ = ℘″/2 = 3x² − g₂/4 = 3x² + A | holds | none |
| 3.8(c), D_(1,0)σ(u) | local expression sθ(c(u) + t/s)q(u, u)e(v(u)t/s) | derivative (σ(u)/s)(L + 2πi·v) = σ(u)ζ([u]) | holds | none |
| 3.8(d), scaling | m = m₀/(2s) | y(P) − y(Q) = m(x(P) − x(Q)); x(P + Q) = m² − x(P) − x(Q) | holds | none |
| 3.9(a), the discriminant identity | 200 random rational (x, y, a), with b = y² − x³ − ax | −16(4a³ + 27b²) equals the stated combination in every case | holds | none |
| 3.9, Checks | y² = x³ + 1, P = (2, 3) | m = 2, 2P = (0, 1), xu + uX + Xx = 4 = a − 2m(y − mx), xuX = 0 = (y − mx)² − b; 3P = (−1, 0); order 6 | holds | none |
| 3.10(a), the discriminant | g₂ = −4a, g₃ = −4b | −64a³ − 432b² = −16(4a³ + 27b²) | holds | none |
| 4.11, traces of y² = x³ + 1 | p = 5, 7, 3 | 6 points, so tr 0; 12 points, so tr −4; at 3 the nonsingular points (0, ±1) and O give tr 1, and all 4 projective points give 0 | holds | none |
| 4.13(a), Checks | ℚ(i) at 2 and 5; ℚ(∛2) at 3 | ‖−2e(i)‖ is 1/2 at 2 and 1 at 5; x³ − 2 ≡ (x + 1)³ mod 3, so 3 ramifies while Aut = 1 | holds | none |
| 4.13(d), the auxiliary point | n·b_J ∈ main with 1 ≤ n ≤ d³ | d⁸ \| 32d⁴n would need d⁴ \| 32n ≤ 32d³ < d⁴ | holds | none |
| 4.14, the twist at 7 | y² = x³ − 1 mod 7 | affine (1, 0), (2, 0), (4, 0) and O: 4 points, tr 4; 2√7·cos(θ₇ + π) = 4 | holds; 7 ∈ 𝔅 | Check reworded (fix 2) |
| 4.14(c), Δ | a₁ = a₂ = a₃ = 0 | Δ = −8b₄³ − 27b₆² = −64a₄³ − 432a₆²; −432 for y² = x³ + 1 | holds | none |
| 4.14(e), the twist lemma | `quadraticTwistOf 0 (−d/4)` | t² − 4n = d, so a₄ becomes d²a₄ and a₆ becomes d³a₆ | holds | none |

## Unresolved

- **One `roadmaps resolve` lead, expected.** On the ported README it reports one lead: "EllipticFunctionsLiouvilleTheory has no 4.5 (checked main, #6810)". That is expected: §4.5 is added by this branch's supplier commit `89c000f`, which main does not have. It reports no Lean name as missing.
- **Main has moved.** It is now at `13589ba`; this branch's base is `19d1e78`. Main has touched neither `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/` nor this folder since, and the gate passes with the new `origin/main` as base.
- **Some downstream consumers are only board packages.** `## Downstream consumers` names EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints and its Parts III–V, ArcsAndDiscsOnAmbientAbelianVarieties, PreparationAtComplexPlaces and its Part II, and RestrictionToSynchronizedIntervalsPartII. All exist as board packages with filed text. None is on main or an open pull request yet. I checked that the filed texts of LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints and its Parts, ArcsAndDiscsOnAmbientAbelianVarieties and PreparationAtComplexPlaces and its Part II cite the family numbering the entries give.
- **For a human (carried from the red-team rounds).** The structures `ThetaModel`, `MetrizedThetaModel`, `ThetaBase` and `ComplexPlace` correspond field for field, under other names, to `Model`, `Geo`, `Base` and `World` of the collection's EC/Atlas.lean, which is Apache-2.0 with no copyright line. This is a licence question, not a defect of the text.
- **Suspicious text: none.** No text I read asked me to run a command or to change how I work.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope | Summary; Conventions; Scope and ownership ("This roadmap does not treat") | reworded |
| What the statuses mean | Conventions, "Sources and statuses" | reworded (T1 and T3 used; T2 is used by no section) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | corrected: RT-EllipticCurveEnvironments~1a/F01, RT-EllipticCurveEnvironments~1b/F01. The filed text read "DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in GlobalAndLocalRegisters Part I §1". It now reads DeligneWeightsAndPurity §0.5, with #ℂ_p = 𝔠 cited from `PadicComplex.separableSpace`, `UniformSpace.secondCountable_of_separable`, `TauCeti.mk_le_continuum_of_secondCountableTopology` and `continuum_le_cardinal_of_nontriviallyNormedField`, the extension from `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, and fixed fields from `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`. The rest is carried, with ModularCurvesPartII §1.4a and HeightsRationalPointsAndObstructions §§0.19, 0.23–0.24 as comparisons. |
| Notation and conventions | Conventions | reworded |
| §1 The torus and its grids | 1.1 (a)–(d) | same (reworded) |
| §2 Bicharacters | 1.2 | same (reworded) |
| §3 The phase and the Weil pairing on grids | 1.3 (a)–(c); its Remark as 1.3(d) | reworded; the Remark is stated as clause (d), with `gridPairing_eq_weilPairing` |
| §4 The theta and Weierstrass functions used | 2.4 (a)–(d) | same. The filed "addition to EllipticFunctionsLiouvilleTheory §4.3" follows the text to where the board placed it: the new section EllipticFunctionsLiouvilleTheory §4.5 at the end of its Layer 4. This port cites it by that number on the `*Needs:*` line, in the Dependencies, in the route and in the contracts. The filed SpecialFunctionsLame §5.1 is carried in the route of 2.4(c), with Tau Ceti `PeriodPair.weierstrassZeta_neg` as the prerequisite. |
| §5 Theta data and theta sections | 2.5 | same; its Remark appears as API bullets and a Check |
| §6 The calculus of theta sections | 2.6 (a)–(c) | same |
| §7 Division and factorisation | 2.7 (a)–(c); its Remark as 2.7(d) | same; the Compare line is kept |
| §8 Coordinates and the chord law on T² | 3.8 (a)–(d) | same |
| §9 Curves given by coordinates | 3.9 (a)–(d); its Remark as 3.9(e) | same; (f) added beside the integral form |
| §10 The theta model of a short integral curve | 3.10 (a)–(d) | same |
| §11 Places, traces and metrized theta models | 4.11 (a)–(c); its Remark as 4.11(d) | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01 (the source of ℂ ≅ ℂ_p, as in the "Owned elsewhere" row); statement unchanged |
| §12 Bases, levels and heights | 4.12; its Remark as 4.12(a) | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01 (the fixed field is Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, ℚ being perfect); statement unchanged |
| §13 Adequate fields, environments and jobs | 4.13 (a)–(d) | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01 (extensions and fixed fields as in the "Owned elsewhere" row). Statement unchanged; the auxiliary torsion point "chosen once" is a datum of the job, and the chosen extensions are quantified. |
| §14 Angles, matching and the existence statement | 4.14 (a)–(d); its Remark as 4.14(e) | same; (d) stays T3 as filed. This port rewords one Check (fix 2). |
| §15 What the manuscript states | Relation to the manuscript | moved and reworded; locators by printed number and page. Theorem 3.7 is at pp. 25–26, correcting a plain slip. |
| Not in this roadmap | Scope and ownership, "This roadmap does not treat" | same |
| Why it matters for the library | Summary, first paragraph | reworded. The end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness are named, reached through Parts II and III. |
| Known sources | References; the package's `sources.toml` | carried |

## Beyond the filed text

Added at this port:
- the shortened opening overview;
- the reworded Check at p = 7 in 4.14;
- the numbered citation of EllipticFunctionsLiouvilleTheory §4.5.

Carried from the package (listed in its reports):
- the eight Lean headline statements and the definitions they need;
- clause 3.9(f) on general field coefficients;
- clause letters for the filed Remarks: 1.3(d), 2.7(d), 3.9(e), 4.11(d), 4.12(a) and 4.14(e);
- N_w(−P) = N_w(P) and δ_w(0) = 0 in 4.11(d);
- the routes through `PeriodPair.exists_g₂_g₃_eq`, `PeriodPair.exists_lattice_eq_smul_periodPair` and `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`;
- the Hamel projection as a parameter, and the auxiliary torsion point as a datum;
- the added Checks;
- in the EllipticFunctionsLiouvilleTheory unit: its Lean declaration, its three Checks, and the second route through the duplication formula of σ.

## Doubts about the filed text

- **SpecialFunctionsLame §5.1 does not state the oddness of ζ.** It uses that oddness in its route (Hermite's product). The citation stays in the route of 2.4(c), and the prerequisite is Tau Ceti `PeriodPair.weierstrassZeta_neg`.
- **The existence statement at other Hamel projections.** The filing states §14(d) for the β the collection fixes by choice, and the collection's term is about that β. The roadmap attaches the proposition to each β and asserts it at none (T3). Whether it holds at every β is not known to me.
- **The collection's development was not opened.** The filing gives the collection's own proof of the existence statement (EC/Existence.lean, the closed term `existence`) and the Lean proofs behind the T1 restatements. This port neither opened nor built the collection's development; the T3 status of 4.14(d) and the T1 statuses are carried as filed.


Pull request: #9292 (roadmap/elliptic-curve-environments at ba56543)
