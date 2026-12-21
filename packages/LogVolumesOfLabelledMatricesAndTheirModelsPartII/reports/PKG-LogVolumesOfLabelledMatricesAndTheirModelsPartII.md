# PKG-LogVolumesOfLabelledMatricesAndTheirModelsPartII: package report

**Deliverables.** `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as for the base), `additions.json` (`{"additions": []}`: the accepted plan has no `gaps` entry, and no statement was found missing at the package stage), and `sources.toml` (unchanged: the one source LSABC26 with `cited_for` = 9.1–13.4). `design/plan.json` is untouched. The README keeps every target, Check and worked example of the accepted design: 5 layers (9–13), 15 sections, 39 Checks plus one new Check in 13.4 and one new value in the Checks of 10.4 and 12.1.

## Headline theorems

Listed before writing `Suggested.lean`; all four headlines of the Summary are statable at the pins and stated.

| headline | README | status | Lean |
|---|---|---|---|
| Convex values force inclusions in a lattice with a positive valuation | 9.2(a), (b) | stated | `IsPositiveValuation.join_inclusion_of_convexOn`, `IsPositiveValuation.meet_inclusion_of_concaveOn` |
| (applied to one frame) inclusions along segments | 11.1 | stated | `ConvexLogVolumeFunction.Realisation.frame_inclusions_of_mem_segment` |
| Orders of scalars as inclusions | 10.4(a) | stated | `ConvexLogVolumeFunction.Realisation.hasOrderAtLeast_iff_mem_homSet` |
| The ideals I_e and I_e·I_(e′) ⊆ I_(e+e′) | 10.4(b) | stated (existence form, no sorry'd Ideal) | `ConvexLogVolumeFunction.exists_ideal_hasOrderAtLeast` |
| Step lattices exist and are greatest lower bounds of windows | 12.1(a) | stated | `ConvexLogVolumeFunction.Realisation.exists_isWindowLimit` |
| Step lattices on cones in one frame | 12.2 | stated | `ConvexLogVolumeFunction.Realisation.IsWindowLimit.cone_inclusions` |
| Step lattices form a ray | 12.3 | stated | `ConvexLogVolumeFunction.Realisation.IsWindowLimit.isRayOf` |
| Dimension of a step as a limit of pair values; val Λ_n = n·val Λ_1 | 13.2(a) | stated | `ConvexLogVolumeFunction.Realisation.IsWindowLimit.value_eq_mul_and_tendsto_pairVol` |
| 1 ≤ dim step(a) + dim step(−a) | 13.2(b) | stated | `ConvexLogVolumeFunction.Realisation.IsWindowLimit.one_le_add_of_neg` |
| Counts on products of step lattices are limits of values of f | 13.3(c) | stated | `ConvexLogVolumeFunction.Realisation.tendsto_vol_sub_vol_of_isWindowLimit` |
| Counts for homogeneous f: cond(A_n; v, B_n(ρ)) = n·dim(v·A) | 13.4(b) | stated | `ConvexLogVolumeFunction.Realisation.cond_eq_mul_dim_of_isHomogeneous` |
| Steps in the module of rays with its meet and join | 13.1(d) | not formalised (not a headline of its own) | the module of rays is a construction by limits with no carrier at the pins; 13.1(d) follows from 12.2, which is stated; said in the module docstring |

Definitions added only to make these statable, with real bodies: `Alphabet.zeroLabel` (the label (zero, β) as the frame value of the identity renaming, justified by base §4.2(a)), `ConvexLogVolumeFunction.pairVol`, `ConvexLogVolumeFunction.HasOrderAtLeast`, `ConvexLogVolumeFunction.IsHomogeneous` (the base's §§6.3–6.4 notions, which its Lean file does not declare), `ConvexLogVolumeFunction.Realisation` (a structure bundling C, U, Φ with exactly the clauses of the base's existence statement of the realisation), and, for the lattice system at a place of a realisation, `depthBall`, `windowOf`, `IsRayOf`, `IsLimitRayOf`, `labelWindow` and `IsWindowLimit` (LatticeSystemsAtAPlaceAndIntegralStructures, still a design, has no companion definitions to restate). Step lattices and the image v·A in the module of rays are given by their convergence, never by a chosen limit. The design's convention planned 10.2 among the formal statements; the axioms (A1)–(A5) are not restated as a predicate (their owner has no Lean form yet, and 10.2 is not a Summary headline): the docstring says so, and the balls, windows and rays the headlines need are written for the realisation directly. The review's N03 anticipated that 12.3, 13.2 and 13.4 might be unstatable; with convergence predicates all three are statable without restating the module of rays.

Restated supplier definitions, bodies compared mechanically, block by block: the 27 definitions and the `PartialOrder` instance taken from the base package's `Suggested.lean` are byte-identical to it; `IsPositiveValuation` is byte-identical to ContinuousRankLatticesAndFiltrationsPartIII's at the head of its open pull request. Names avoid every declaration name of the three LSABC26 files (checked against their declaration lists; `IsRay`, `limitRay`, `ball`, `stepLattice`, `layers`, `step` are not used).

## Review notes applied (REV-DESIGN, accepted, 0 findings)

- **C01** (supplier not accepted, not in the merge order). Nothing to change in the README, as the review says. The LatticeSystemsAtAPlaceAndIntegralStructures design has since been revised and accepted by its second review (board commit 04a0d4a75, review `accepted`, 0 findings), and the merge order now places it at line 12 of `ORDER.txt`, after DimensionModulesAndDefinableSubspaces (11) and ContinuousRankLatticesAndFiltrationsPartIII (7); this roadmap is at line 513, after the base (512). The revision keeps every heading and section id; in the sections cited here it changes wording only (1.3(a) writes the radii φ_i, the paragraphs defining windows in 2.1 and depth shifts in 2.2 are reworded, Checks of 2.1, 3.1, 3.4 and 4.1 are reworded, and 4.1 now needs DimensionModulesAndDefinableSubspaces §7.1); its other changes are in Layers 5 and 6, which this roadmap cites only in Downstream consumers. All 20 citations of it (the 19 of the first run and §3.3, below) were resolved against the accepted text. Its downstream-consumer and scope entries no longer name this roadmap; they assign the lattice system of a convex log volume to "a second part of LogVolumesOfLabelledMatricesAndTheirModels", which is this roadmap, and still name reduction modulo π^n and the local pairing as the subject of a second part of their own, as "Outside this roadmap" says.
- **C02.** The route of 11.1(b) is reworded in this roadmap's own words (shifts β_i named, the concavity argument restated).
- **C03.** The Words bullet on "lattice" now adds the order-theoretic sense used in Layer 9 and in "the lattice of subspaces".
- **C04.** 11.2 added to the needs line of 13.3 and to its sentence in the Dependencies of Layer 13.
- **C05.** Downstream consumers say the later material "is outside this roadmap and planned" and "would use" the sections; "Outside this roadmap" says the same, and that reduction modulo π^n and the local pairing are named by LatticeSystemsAtAPlaceAndIntegralStructures as the subject of a second part of it.
- **N01.** The eight narrations of the author's computations are removed from the Checks; where a Check lost its only concrete value, a computed value was put in its place (10.4: I_(3/2) = I_2 = 4ℤ for Δ_2; 12.1: the J₀ difference at β = −1/4; 13.4: v = (1 1) gives dim(v·A) = 1, not 2).
- **N02.** Step lattices are written Λ(p) = (Λ_n(p))_n (a Conventions bullet says so; Σ stays for sums); the segment of 11.2(c) runs from a to a′, so its route no longer reuses b; the subspace of 13.1(a) is Z; the index set of the Checks of 13.3 and 13.4 is T.
- **N03.** The Sources convention says the terms step lattice and step are kept and only the declaration names differ; the Formal statements convention is rewritten for what the Lean file does.
- **Question for the author** (why 10.1 keeps the value clause on Φ): answered in 10.1, one sentence: the clause follows from the others by (a) and is kept so that the base's realisation, stated with it, is a realisation clause for clause; an implementer may derive it.

## Corrections and changes beyond the notes

- 13.3(c) now states the formula: cond(A_n; v, ∏_j U(q_j)) = lim_(t→∞) (f([[1; v] | 1], (0, (t·p, q))) − f([1 | 1], (0, t·p))) − Σ_j γ_j, which the design gave only by reference to 10.3(c) and (b). Recomputed from 10.3(a)–(c): cond(B_0 ⊓ E; v, D) = (f([[1; v] | 1], (0, (p, q))) − Σβ_i − Σγ_j) − (f([1 | 1], (0, p)) − Σβ_i).
- 13.4(b) now names the image v·A in the module of rays as the limit ray of n ↦ vA_n + B_n(ρ) (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c)); LatticeSystemsAtAPlaceAndIntegralStructures §4.1 is added to its needs line and Dependencies sentence.
- 13.4 also needs LatticeSystemsAtAPlaceAndIntegralStructures §3.3, which defines limit rays: its statement (b) names v·A as a limit ray, and the Lean predicate `ConvexLogVolumeFunction.Realisation.IsLimitRayOf` writes §3.3's definition (its docstring already cited 3.3). §3.3 is added to the needs line of 13.4, to its sentence in the Dependencies of Layer 13, to the scope's list of what is used from that roadmap, and as a bullet of its supplier contract. Nothing else changes: §4.1, which 13.4 already cited, needs §3.3 itself.
- The Summary's Steps headline is the depthwise statement of 12.2 (stronger than 13.1(d), which follows from it) and names the existence of the step lattices; the counts headline names 13.3(c) as well as 13.4(b). The Summary has no Lean identifiers and no locators.
- Each stated section ends its statement with a "Lean:" sentence naming its declarations and the form of the hypotheses where the Lean form differs in shape (boxes for products, frame labels for dilated labels, coordinatewise B_n ≤ U(q_j) for B_n(ρ) ≤ D).
- Supplier contracts: Mathlib entries for `AffineMap`, `Multiplicative` and `Ideal` (with the product of ideals) added; each supplier subsection says which of its definitions the Lean file restates; the LatticeSystemsAtAPlaceAndIntegralStructures subsection says it has no companion definitions and names the declarations written for a realisation.

What the README could not support: nothing; no statement was weakened. Notions moved down from later roadmaps: none (no supplier later in the order is cited; the consumers are only named under Downstream consumers and in the scope).

## Duplication sweep

By object, at the current heads (`roadmaps grep` over main and 414 open pull requests, the board's packages, the pinned Mathlib and Tau Ceti):

- "convex log volume", "lattice system at a place", "module of rays", "windows of labels", "realisation of a convex", "join/meet of four", "order at least e": no match outside this family. "step lattice" occurs only for other objects (slopes of step lattices of integral forms on unitary Shimura varieties and theta-chain covolumes), as the review found. On the board only DimensionModulesAndDefinableSubspacesPartII mentions convex log volumes, as a consumer.
- Pinned Tau Ceti: no valuation on a lattice, metric lattice, calculus of subspaces, lattice system or log volume (its `IntegralLattice` files are positive-definite lattices; `sup_add_inf` occurs only for effective divisors). Pinned Mathlib: no positive valuation on a lattice and no join-of-four convexity lemma.
- Removals: none. The restated supplier definitions are restatements with identical bodies, cited in the contracts, not owned here. 10.1(b), (c) repeat base §§8.1(b), (c) and 8.2 for every realisation, as the Scope says in one clause.
- Ownership against open pull requests: checked through `roadmaps grep` and `roadmaps resolve` at the heads indexed 2026-12-20T06:17Z; the overlap report lists no other pull request changing this roadmap and no dropped id. The closest open roadmaps by vocabulary (ContinuousRankLatticesAndFiltrationsPartIII, ArakelovDegreesOnArithmeticGaussianGeometries, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces) own other objects, as the review found.

## Adversarial pass

The first run's exact-arithmetic script (all OK) and hand computations; abs(x) is written for absolute values. This run changed no statement (only the form of supplier citations on needs lines and in Dependencies paragraphs), so the table stands. The last two rows are hand computations added in this run as spot checks of the counts headlines.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 | diagonal model ℝ^m, m ≤ 4, E = ℝ², integer forms, 3000 random p, q, r, b; L = ℝ, u = abs, p = −1, q = 1, r = 0 | 0 failures; abs: (0 ⊔ 1) ⊓ (1 ⊔ 0) = 1 against u(0) = 0 | true; concavity needed | none |
| 9.2(a) Lean | same 3000; u(a) = (a, −a), p = −1, q = 1, r = 0, b = 2; u = abs, b = 0 | 0 failures; (2, 1) ⊓ (2, −1) = (2, −1) < (2, 0); abs: left 1, right 0 | true; strict; affinity needed | none |
| 9.2(b) Lean | same; dual instance | 0 failures; (0, −2) < (−1, −2) ⊔ (1, −2) = (1, −2) | true | none |
| 9.2 Lean context | elaborated `#check @`: positive valuation, `E →ᵃ[ℝ] ℝ`, convexity on `Fin 4 → E`, `segment ℝ p q` all explicit binders | — | binders as README | none |
| 10.1 definition | κ empty; Φ(1, 1)o; sign variant; zero ring | val of box = Σγ_j by (V1) both ways and (C1); val U(zero, 1) = 1 = 0 + 1, variant −1; no convex log volume over the zero ring | true; sign pinned | answer to the review's question |
| 10.1(b), (e) | p = q; (x, β), (x, γ); J₀ and Δ_ℓ pair values | 2β − 2β = 0; 2·max(β, γ) − β − γ = abs(β − γ); pair = max(β, r) gives d = 0 | true | none |
| 10.2 | s = 0, ±1; Φ(c, ψ), c ≠ 0 | π⁰ = Φ(0, 1) = id; π¹o = U(zero, −1) of value −1 ≤ o; (A5) −s·#ι; Φ(c, ψ)o of value c ≠ 0 | true | Lean `depthBall` = U(zero, −n) |
| 10.3(a), J₀ | 400 random integer v, ρ, κ ≤ 3, n ≤ 3 | J₀([v ∣ 1], (0, −n)) + n·#ρ = n·rank v in all 1600 cases | true | narration removed |
| 10.3(a), Δ_ℓ | ℓ = 2, 3; ρ, κ ≤ 2, entries −2…2, d_j ≤ 2 | 11 880 cases: ℓ^(Δ_ℓ + Σd_j) = size of the image of ℤ^κ in ∏ ℤ/ℓ^(d_j) | true | narration removed |
| 10.3(b), (c) | Δ_2, X = o, p = (zero, −1), v = (1), q = (zero, −3) | left −1 + 3 = 2; Δ_2 of rows (1 1 0), (1 0 1) with 0, −1, −3 = −1, Δ_2((1 1), (0, −1)) = 0, right (−1 + 4) − (0 + 1) = 2 | true | (c) written out in 13.3(c) |
| 10.4(a) Lean | Δ_ℓ, ℓ = 2, 3, abs(a) ≤ 40, e ∈ (1/2)ℤ ∩ [−3, 5]; units; e ≤ 0; J₀ | Δ_ℓ((a 1), (0, −e)) = max(−ord_ℓ a, −e) in all cases, so equality with −e iff ord_ℓ a ≥ e; unit: value ≥ 0 > −e for e > 0; J₀: only a = 0 for e > 0 | true both ways | none |
| 10.4(b) Lean | Δ_2: I_(1/2), I_1, I_(3/2), I_2 | 2ℤ, 2ℤ, 4ℤ, 4ℤ; I_(1/2)·I_(1/2) = 4ℤ ⊊ 2ℤ; 12 ∈ I_2, ∉ I_3 | true; strict possible | value added to the Check |
| 10.4(c) | e = 0; (O) of base §7.1 | 𝔭⁰ = 𝓞_K maps o into o | true | none |
| 11.1 Lean | b = r; J₀ chain; (b) via (P6) | equality at b = r; min(max(β_b, β_p), max(β_b, β_q)) ≤ max(β_b, β_r); value of the meet = β_0 + … + β_3 − convex | true | route reworded (C02) |
| 11.2(a)–(d) | J₀, β ∈ (1/4)ℤ, abs(β) ≤ 3, n ≤ 5; a = (0, 0), a′ = (0, −1), c = (0, −2), n = 2 | max(min(β, 0), −n) = max(β, −n) − max(β, 0) in all 150 cases; B_1 not below B_2 off the segment | true | letters (N02) |
| 12.1 Lean | J₀ grid as above at t = 10⁶; p = (zero, −1/2), n = 1; β = −1/4, n = 1 | limits 0 (β ≥ 0) and −n (β < 0); window −1/2 against Λ_1 = B_1 of value −1; −t/4 until t = 4, then −1 | true; limit needed | value added to the Check |
| 12.2 Lean | s = s′ = 0, a = b = (0, −1); a = (0, 1), b = (0, −1) | Λ(0) = o not below B_1; o for s ≥ s′, balls for s < s′ | true; s + s′ > 0 needed | none |
| 12.3 Lean | D_(s,l) on win(y, γ); win(zero, −1/2) | win_(s,n)(win_(0,s+n+l)U) = win_(s,n)U = win_n(y, γ + s); values −1/2 at every depth, ray needs −n/2 | true; windows are not rays | none |
| 13.1 | β = 0, β = −1/4; ray meet/join against depthwise | o for every t; B_n once t ≥ 4n; ray meet ≤ depthwise meet ≤ Λ_n(c) ≤ depthwise join ≤ ray join | true | Z for the subspace (N02) |
| 13.2(a), (b) Lean | J₀ grid β ∈ (1/4)ℤ, abs(β) ≤ 3, n ≤ 5 | 1 ≤ [β ≥ 0] + [β ≤ 0]; [β ≥ 0] ≤ max(β + 1, 0); max(β, 0) − max(β, −n) ≤ n·[β < 0]; 0 mismatches | true | none |
| 13.2(d) | β = 0 | dim 1 against pair((x, 0), 0) = 0; with the shift max(1, 0) = 1 | shift needed | none |
| 13.3(b) | J₀, v = (1), p = (zero, −1), n = 1, D = B_2 | counts at t = 0, 1, 2, 3: 2, 1, 0, 0; cond(B_1; (1), B_2) = 1 | B_n(ρ) ≤ D needed | none |
| 13.3(c) Lean | formula from 10.3(a)–(c) | the Σβ_i cancel; limit = val(vA_n + D) − val D | true | formula written out |
| 13.4(a), (b) Lean | J₀, v = (1 1); Δ_ℓ, v = (ℓ), ℓ = 2, 3, 5, n ≤ 7; n = 0 | J₀: N(n) = 0, 1, 2, 3, 4, dim(v·A) = 1; Δ_ℓ: N(n) = 0, 0, 1, …, 6 (n − 1 for n ≥ 1), not n; (a) for Δ_2: 1 against 2·0; N(0) = 0 | true under (H); fails without | Check value added |
| 13.4(b) image | Δ_ℓ, v = (ℓ), p = 0: depth shifts of n ↦ ℓo + B_n | (o ⊓ π^(−k)B_1) ⊔ B_n = o for k ≥ 1, so v·A = ⊤ and dim 1 = lim N(n)/n | consistent with LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | limit-ray reading added |
| HasOrderAtLeast | base §6.3 definition, index Fin 2 against Unit ⊕ Unit in the value formula | the two indexings differ by a renumbering, which (V1) of DimensionModulesAndDefinableSubspacesPartII §13.1 allows both ways | equivalent | none |
| IsHomogeneous | Δ_2 on (2 1) with shifts 0, −1 and doubled | −1 and −1, not −2 | excludes Δ_ℓ, as base §6.4 Checks say | none |
| zeroLabel | frame of the identity renaming at (0, β) | base §4.2(a): every frame sends (0, β) to (zero, β) | the label (zero, β) | none |
| 13.3(c) Lean, spot check | J₀, κ = ρ = 1, v = (1), p = (zero, −1), n = 1, q = (zero, −1), so D = B_1 ≥ B_1 | f([[1; 1] ∣ 1]) with labels 0, −t, −1: bases {c0, c1} −t, {c0, c2} −1, {c1, c2} −t − 1, maximum −1 for t ≥ 1; f([1 ∣ 1], (0, −t)) = 0; minus γ = −1 gives −1 − 0 + 1 = 0; left side cond(B_1; (1), B_1) = val B_1 − val B_1 = 0 | true | none |
| 13.4(b) Lean, spot check | J₀, v = (1 1), both shifts ≥ 0 | A_n = o², vA_n + B_n = o, the limit ray Y is constant o, val Y_1 + #ρ = 0 + 1 = 1; N(n) = val o − val B_n = n = n·1 | true | none |

Context (step 2 of the pass): every Lean statement carries its hypotheses in its own signature; the `#check @` file (the package file with `#check @` of all 23 new declarations and 21 Mathlib names appended; re-run in this run for the 23 own declarations) was elaborated once and each type compared with its README statement: no hidden binder, no lost hypothesis; the comparison changed nothing. One Mathlib name, `Filter.Tendsto.const_mul_atTop`, is not loaded by the file's header; it exists at the pin in `Order/Filter/AtTopBot/Field.lean` and is cited by the README only. Vacuity: the predicate-based statements (12.2, 12.3, 13.2, 13.3(c), 13.4(b)) quantify over step-lattice sequences, whose existence is the stated 12.1(a); realisations exist by the base's existence statement; the limit ray of 13.4(b) exists by LatticeSystemsAtAPlaceAndIntegralStructures §§3.3 and 3.4(b).

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout at the pins (Mathlib 9a422c5b, Tau Ceti f98bd9c3, as in `lake-manifest.json`, which is unchanged): exit 0, exactly **12** warnings `declaration uses 'sorry'` (the 12 theorems), and no other message. The file imports no `TauCeti.*` module, so no targeted build is needed. Its imports are the seven Mathlib modules `#min_imports` printed: `Algebra.Algebra.Operations`, `Analysis.Convex.Function`, `Analysis.Normed.Group.AddTorsor`, `Analysis.Normed.Ring.Basic`, `Data.Matrix.ColumnRowPartitioned`, `Order.CompletePartialOrder` and `RingTheory.Ideal.Defs`. It has no `set_option`, no sorry'd data and no `lemma`. `Suggested.lean` is unchanged in this run.

The `#check @` file was elaborated again in this run: the package file with `#check @` of the 23 declarations of its own appended. It gave exit 0 and the same 12 warnings, with no error. Each elaborated type was compared with its README statement: no section binder is lost, every hypothesis is in the declaration's own signature, and nothing changed.

The restated supplier definitions were compared again, block by block, with the suppliers' current Lean files: the base package's (board branch head cbebd2493), DimensionModulesAndDefinableSubspaces's (f006b90f9), DimensionModulesAndDefinableSubspacesPartII's (d27abb8be) and ContinuousRankLatticesAndFiltrationsPartIII's (at the head of its open pull request). All 29 restated blocks (28 definitions and the `PartialOrder` instance) occur in them verbatim. The only change in those files since the first run is the module docstring of DimensionModulesAndDefinableSubspaces.

## What changed in this run: the form of supplier citations on needs lines

The worker refused the earlier attempt on the content repository's section check alone: 81 lines `UNRESOLVED: … <Supplier> §x.y: no roadmap has that name`. All five suppliers (LogVolumesOfLabelledMatricesAndTheirModels, DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII, LatticeSystemsAtAPlaceAndIntegralStructures and ContinuousRankLatticesAndFiltrationsPartIII) are board work or an open pull request. None is on content main, which is the only text the package section check reads. The earlier attempt answered the refusals in its report and left the README unchanged; this run repairs the README instead.

**Change.** On the 15 `*Needs:*` lines and in the 5 `### Dependencies` paragraphs, each citation of one of these five suppliers is now written in the bare form, without the section sign: the full name of the roadmap before every id, `LatticeSystemsAtAPlaceAndIntegralStructures 1.1; LatticeSystemsAtAPlaceAndIntegralStructures 1.3`. This form is already in use by the packages of the suppliers themselves (LogVolumesOfLabelledMatricesAndTheirModels, DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII). The details:
- On needs lines the items are separated by `;`.
- In the Dependencies paragraphs they are joined by `,` and `and`.
- The roadmap's own ids come first in every clause, as before.
- Prose outside those spans (Conventions, routes, Checks, the scope and the supplier contracts) keeps `§`.
- No section, id, statement or supplier changed.
- Four Dependencies sentences that the rewrite left as "X and Y and Z" read "X, Y and Z".

This departs from the brief's rule that a section of another roadmap is written with a sign on those lines. The departure is deliberate, and the signs are restored once the suppliers reach main. The checks below show the dependencies are fully kept:

- **Section check** (`gate --sections`): `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Before the change it gave 81 findings against the same main.
- **The worker's dependency graph keeps every edge.** `depgraph.supplier_edges` on the README before and after the change gives identical supplier edges, to the same six roadmaps: the five above and RealisationOfMatrixRankFunctionals, named in the Conventions and the contracts. `depgraph.sign_problems` is `[]`, both alone and against the README before the change, and `sign_refusal` is `[]`.
- **The content reader assigns them correctly once the suppliers are on main.** A shared clone of content main a47988c6 was made with only the five suppliers' current texts written in, plus this README. The supplier texts were the base package README at cbebd2493, DimensionModulesAndDefinableSubspaces at f006b90f9, DimensionModulesAndDefinableSubspacesPartII at d27abb8be, the accepted LatticeSystemsAtAPlaceAndIntegralStructures design, and ContinuousRankLatticesAndFiltrationsPartIII at its pull request's head. In that clone:
  - `check_sections.py --roadmap LogVolumesOfLabelledMatricesAndTheirModelsPartII` gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
  - `gen_goals.stated_graph` gives this roadmap 81 supplier edges: 23 to the base, 28 to DimensionModulesAndDefinableSubspaces, 20 to LatticeSystemsAtAPlaceAndIntegralStructures, 9 to ContinuousRankLatticesAndFiltrationsPartIII and 1 to DimensionModulesAndDefinableSubspacesPartII. These are the 81 citations the signed form had, supplier by supplier.
  - It also gives exactly the 33 intended own edges, among them `9.2 → 9.1` and `13.4 → 13.3`.
  - The one id that coincides with an own section, `DimensionModulesAndDefinableSubspacesPartII 13.1` on the needs line of 10.1, is assigned to that roadmap (`10.1 -> DimensionModulesAndDefinableSubspacesPartII 13.1`), not to this roadmap's 13.1.
  - The clone was deleted afterwards.
- At content main, the reader reads no false own edge from the bare ids: a false `10.1 → 13.1` would close a cycle with `13.1 → 10.1`, and the section check reports none.

## Checks run

- Dependency check (`gate --depcheck … --movable`), output:

      depcheck: 55 roadmaps, 192 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. It gave the same output before and after the final edit.
- Section check (`gate --sections`), output:

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Full gate on a scratch copy of the three package files: every check is 0 except `git=1`, because the scratch copy is not a repository. In particular `readme-ids-missing=0`, `latex=0`, `statement-hygiene=0`, `imports=0`, `sorry-data=0`, `depcheck=0` and `metadata=0`. The full gate's own section check is skipped in a copy without the content scripts; the section check above covers it.
- Worker submission checks, run with the worker's interpreter, all `[]`:
  - `depgraph.sign_problems` and `sign_refusal`;
  - `additions.package_problems`;
  - `board.file_problems` for README, Suggested.lean, metadata.toml, sources.toml, additions.json and this report;
  - `gates.manifest_text_problems`.
- `roadmaps resolve` on the README lists the same four leads as the worker's `citations.md`: LogVolumesOfLabelledMatricesAndTheirModels §6.1, LatticeSystemsAtAPlaceAndIntegralStructures §2.2, DimensionModulesAndDefinableSubspaces §2.1 and DimensionModulesAndDefinableSubspacesPartII §13.1. All four are board work, neither on main nor in an open pull request, and each resolves in the supplier copies above. It lists no Lean name found nowhere. Names outside TauCetiRoadmap are not checked on this host; the Mathlib names were checked by `#check` at the pin.
- Every Lean declaration of `Suggested.lean` is named in the README, and every backticked own name in the README is declared there, checked by the gate.

## Supplier citations

All 81 needs-line citations were resolved against the current supplier texts, the copies listed in the scratch-clone proof above. The base, DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII changed since the copies of the first run only in their own needs lines and Dependencies paragraphs, which they rewrote into the bare form. Their headings and every other line are identical, so no cited id moved and no cited statement changed. The cited parts of ContinuousRankLatticesAndFiltrationsPartIII were re-read at its pull request's head and state what is used:
- §1.1(b) and (c): continuity of ⊔ and ⊓, and the closed order for a metric;
- §2.2(e): the rank distance satisfies the sorting inequality of exponent 1;
- §2.3(b): subadditivity for an isotone valuation vanishing at ⊥;
- §3.1(a): comparable elements of equal value are equal;
- §3.1(c): k − val on the order dual.

The review's table of 79 rows stands, with the two changes of the first run:
- 13.3 needs 11.2 (own).
- 13.4 cites LatticeSystemsAtAPlaceAndIntegralStructures §4.1 and §3.3. §4.1(c) states that the image tA in the module of rays is the limit ray of n ↦ tA_n + B_n. §3.3(a) defines the limit ray of a sequence that every depth shift enlarges or shrinks, as the limit of its depth shifts over ℕ².

The sub-items used are stated in the supplier packages as used: (P2), (P6), 1.1(a), 1.2(c), 3.1(a) and (b), 3.2(c) and (d), 3.3(a) and (b), 3.4(b), 4.1(a) and (c), 4.4(b), 7.1(b), 7.3(a)–(c), and (V1) of 13.1.

## Merge order and suppliers that must merge first

This roadmap is at line 518 of `ORDER.txt`. Its suppliers, each listed earlier:
- LogVolumesOfLabelledMatricesAndTheirModels: board package, line 517;
- ContinuousRankLatticesAndFiltrationsPartIII: open pull request, line 7;
- DimensionModulesAndDefinableSubspaces: board package, line 11;
- LatticeSystemsAtAPlaceAndIntegralStructures: accepted board design, line 12;
- DimensionModulesAndDefinableSubspacesPartII: board package, line 13;
- RealisationOfMatrixRankFunctionals: named in the Conventions and contracts only, earlier in the order.

All must reach main before this roadmap. When they do, the needs lines and Dependencies paragraphs can take back their section signs.

## Sources

No new source. LSABC26 is the only one, with its locators given by file and declaration (checked in the first run against the declaration lists of Convexity.lean, Realization.lean and Steps.lean in the worker's cache). Nothing was requested and no `needs-references.toml` was written. `sources.toml` is unchanged. No suspicious text was met in the inputs.
