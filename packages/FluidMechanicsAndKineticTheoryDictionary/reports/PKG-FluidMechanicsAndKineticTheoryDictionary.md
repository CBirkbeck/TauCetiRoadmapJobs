# PKG-FluidMechanicsAndKineticTheoryDictionary: package report

## What the package contains

- `packages/FluidMechanicsAndKineticTheoryDictionary/README.md`: the accepted design written out in the
  TauCetiRoadmap form, 6 layers and 32 numbered sections (§§1.1–1.7, 2.1–2.6, 3.1–3.6, 4.1–4.4, 5.1, 6.1–6.8),
  every target, Check and example of the design kept. The opening overview, the four headline facts with their
  hypotheses, Conventions, the layers, Downstream consumers, Scope and ownership, Exact supplier contracts and
  References, in that order.
- `Suggested.lean`: 4 definitions and 4 theorems (the headline facts), with `sorry`; module header and
  four explicit imports.
- `metadata.toml`: `topic = "math.AP"`, `core = true` (analysis of fluid and kinetic equations; the content
  repository's rule puts analysis among the core areas; IncompressibleFluids on main has the same two lines).
- Three supplier additions under `additions/` with `additions.json`: IncompressibleFluids §4.5 (Reynolds
  numbers), HardSphereDynamicsAndKineticLimits §9.7 (Maxwellians of every mass) and
  HardSphereDynamicsAndKineticLimits §10.6 (collision increments and the collision measure). No `.lean` unit:
  both suppliers' `Suggested.lean` files state only their headline theorems and the definitions those need
  (HardSphereDynamicsAndKineticLimits §§9.1 and 9.2, the sections nearest to the new §9.7, carry no
  signature), and the new sections state definitions with elementary facts, not headline theorems.
- `sources.toml`: one locator corrected (LLZ26, see below); no source added or removed.
- `design/plan.json`: unchanged. Every `gaps` entry is realised as an addition, so none is removed.

## End goal

The filed "Why it matters for the library" is a census statement (14 papers need these 29 definitions) and
names no end goal; the downstream consumers are roadmaps not yet written. The Summary names no end goal; it
says that a roadmap on one of the papers' theorems cites the sections for its definitions.

## Headline theorems

| headline | where | status |
| --- | --- | --- |
| The axisymmetric Biot–Savart kernel `F(s)` equals `(2/k − k)K(k) − (2/k)E(k)` for `s > 0`, `k = 2/√(4 + s)` | README §1.4 | stated: `axisymmetricBiotSavartKernel_eq_legendre` (with the definition `axisymmetricBiotSavartKernel`) |
| For `0 ≤ ε < 1` the Kelvin–Stuart function solves the Liouville equation `−Δψ = −e^(−2ψ)` on the plane | README §2.3 | stated: `neg_laplacian_kelvinStuart` (with `kelvinStuart`) |
| Bound of the pairing kernel `K_φ` of a measurable collision kernel by the half-angle moment Λ, for φ with M-Lipschitz gradient, `v ≠ v_*`, Λ finite | README §6.1 | stated: `abs_pairingKernel_le` (with `halfAngleMoment`, `pairingKernel`) |
| Divergence of the Landau kernel: `Σ_j ∂_j a_ij(z) = −(d − 1) α(abs z) z_i` for `z ≠ 0`, α differentiable at the norm of z | README §6.4 | stated: `sum_fderiv_landauKernel` (with `landauKernel`) |

These are the four facts of the overview. The roadmap is a dictionary: its targets are definitions, and the
theorems of the papers it serves belong to the roadmaps that consume it (Scope and ownership). No headline is
unstatable at the pins.

`pairingKernel` is the absolutely convergent form of `K_φ` in which the component
`(r/2) ∇φ(v)·(σ − ⟨σ, k̂⟩k̂)` of the first-order term, which has mean zero on every level set
`{⟨k̂, σ⟩ = c}`, is subtracted. It equals the design's iterated level-set integral; the README now states both
forms and their equality (§6.1), so README and Lean agree. The Lean statement uses Λ computed with `e = k̂`;
the README notes that Λ does not depend on e.

## Corrections applied

From the accepting review (REV-DESIGN~2), all applied:

- C01: §6.1's symmetrised weak form is cited to Villani25 (5.9), p. 36, and Section 23.2, p. 112 (checked:
  `Villani25` line 1241 for (5.9) before the page-37 marker; lines 3740–3741 for the symmetrised form on
  p. 112); §6.6's BGSS23 (1.3.5)–(1.3.7) now read "p. 6" (`BGSS23` lines 425–440, marker 14, printed page
  6); §2.3's LLZ26 (1.3)–(1.6) now read "p. 3" (`LLZ26` lines 105–132, all on page 3), and the manifest
  locator of LLZ26 follows.
- C02: the collision-increment unit says that BGSS2023 (1.2.2) writes the disintegration in the supplier's
  sign and BGSS2023 (1.3.6) the image of μ under `ω ↦ −ω`.
- C03: concerns the wording of one test line in `design/plan.json`, which a package does not edit (the plan
  changes only by removing a gap stated elsewhere). The README's Check carries the value `4π` of
  `∮ Δψ ∂_xψ dx` and the sentence of the strip identity, as before; nothing in the package reads "−4π".
- N01: §2.1's last Check now opens "A field with a stream function only locally falls outside the
  stream-function form" and states the nonzero vertical flux `2π` and the unboundedness.

The review's question on §4.2 (whether FluidInterfacesAndBoundaryLayersDictionary §2.4 is the closer
citation for the infinite-Prandtl balance) was checked at the head of that open pull request: §2.4 poses the
Stokes resolvent problem `−Δu + ∇p + λu = F`, `div u = 0` with the no-slip condition on every open subset of
ℝ^d, λ = 0 allowed. §4.2 now cites it for the equation on the interior `ℝ^(d−1) × (0, H)` of the layer (read
on periodic lifts) and keeps EllipticSystemsAndElasticity §10.1, which the filed text names. Its Needs line,
Dependencies, Scope and the supplier contract say so. The review's other question (an end goal) is answered
above: the filed text gives none.

Other changes to the design's text:

- Summary: the sentence listing the results the roadmap does not state is moved out of the overview (the
  brief: the overview does not list what the roadmap does not contain); the same content stays in Scope and
  ownership. The four facts now carry their hypotheses (`s > 0`; a measurable kernel, φ with M-Lipschitz
  gradient, `v ≠ v_*`; α differentiable at the norm of z, `z ≠ 0`). "Sits on four others" listed five
  roadmaps: now "rests mainly on five others".
- §1.4: the elliptic form moved from Checks into the section's facts (it is a headline and names a Lean
  declaration, which a Check may not); the numerical value at `s = 1` stays a Check, with a new negative
  control (the parameter reading gives `−0.177026`).
- §2.3: the Liouville computation moved from Checks into the facts as the route of the headline; a new Check
  separates the normalised function from `log(cosh y + ε cos x)`.
- §6.1: the pairing kernel is defined in its subtracted, absolutely convergent form beside the iterated
  one; the bound is stated with its hypotheses in every dimension; the planned-section citations follow the
  new ids. Two new Checks (the subtracted bracket at `v = (1, 0)`; a kernel `θ^(−2)` in `d = 2` with finite Λ
  and no absolute convergence without the subtraction).
- §6.4: the divergence identity moved into the facts (headline), its route kept; the numerical Check now
  states what it separates (the factor `d − 1` against `d`).
- Every citation of a planned supplier section is written with its id outside the *Needs* lines
  (IncompressibleFluids §4.5, HardSphereDynamicsAndKineticLimits §§9.7 and 10.6), and in the title form
  "<Supplier> Layer N (its section on …, which this roadmap adds)" on the *Needs* lines, so that the content
  repository's section check, which reads the README against main without the additions, finds every
  citation; the Dependencies paragraphs, Scope and the supplier contracts carry the ids.
- Supplier contracts: the three "section the package adds" paragraphs are replaced by the sections consumed
  (with what is assumed of each); FluidInterfacesAndBoundaryLayersDictionary gains §2.4; Mathlib gains
  `Matrix.vecMulVec`, `Laplacian.laplacian` (`InnerProductSpace.instLaplacian`), `fderiv`, `LipschitzWith`.

## Supplier additions

| slug | supplier | layer | id | placement |
| --- | --- | --- | --- | --- |
| reynolds-numbers | IncompressibleFluids | Layer 4: Leray–Hopf weak solutions | 4.5 | after `### 4.4 Weak–strong uniqueness (W15)`, before `### Examples` |
| maxwellians-of-every-mass | HardSphereDynamicsAndKineticLimits | Layer 9: Equilibria and grand canonical ensembles | 9.7 | after `### 9.6`, before `### Examples` |
| collision-increments | HardSphereDynamicsAndKineticLimits | Layer 10: The Boltzmann–Grad limit | 10.6 | after `### 10.5`, before `### Examples` |

- Ids: the next free ids of each layer on main (2d69cd0); neither README names them as unused or cites them
  after a bare section sign (`4.5` occurs in IncompressibleFluids only as "Definition 4.5" and "Theorem 4.5" of
  cited books, which are no reason to skip). No board package or open pull request adds to these layers
  (the board's `additions.json` files and plans searched). IncompressibleFluids' headings carry labels
  `(W12)`–`(W15)` that run on into Layer 5 (`M16`); the new heading carries no label, so as not to collide.
- Each unit is in its supplier's style (IncompressibleFluids: a definition, facts, Checks, *Needs*;
  HardSphereDynamicsAndKineticLimits: "API:" bullets, Checks, *Needs* in `§x.y` form), states no gap, has no
  record line, introduces no backticked Lean name, and cites only sections earlier in its supplier: §4.5
  needs IncompressibleFluids' Conventions and §4.3 (it defines circulation in words rather than through
  §6.1, a later layer); §9.7 needs §§2.1 and 9.1; §10.6 needs §§2.1, 2.2 and 10.2.
- Sources in the units: §4.5 cites none (a definition, with Checks derived from the Conventions' scaling and
  §4.3's Lamb–Oseen formula); the reference GS24 of the design's draft (p. 3) is not in IncompressibleFluids'
  references and a package cannot add list lines. §10.6 cites BGSS2023 (1.2.2) and (1.3.6), equations within
  the locators the supplier's README already gives (BGSS2023 (1.2.1)–(1.2.3)) and this README gives
  (BGSS23 (1.3.5)–(1.3.7)), in the supplier's key. §9.7 cites none.
- Worker checks: `additions.package_problems` returns 0 problems.

## What the README could not support

Nothing was dropped. The design's plan proposed namespaces `TauCeti.` and `TauCeti.Kinetic.` for names; the
Lean file uses `TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary`, and only for the eight
declarations above.

## Notions moved down

None. Every supplier is on main or is FluidInterfacesAndBoundaryLayersDictionary, an open pull request
adding a new roadmap earlier in the merge order; no later roadmap is cited.

## Duplication sweep (removals: none)

- By object, on main and at the open heads (`roadmaps grep -i --readme-only`): Kelvin–Stuart, Nusselt,
  Rayleigh–Bénard, point vortex, Landau equation/kernel/operator, non-cutoff or Grad's cutoff, Batchelor,
  anomalous dissipation, inviscid damping, Reynolds number, Stokes stream function, swirl, vortex ring or
  filament, Boltzmann–Langevin or tilted Boltzmann, linearized Boltzmann, MHD, Kelvin–Saffman, momentum
  transfer, collision increment, Maxwellian. Hits: "Landau equation" on main only in a reference title of
  TaubesGromov (Ginzburg–Landau); "Reynolds number" on main only in a book title cited by StokesReciprocity,
  and in the draft PlanarDeformingSwimmers (zero Reynolds number, no definition); "momentum transfer" on
  main only as a "finite momentum set" of RelativisticQuantumFieldTheory; "Maxwellian" on main only in
  HardSphereDynamicsAndKineticLimits (cited, §§9.1 and 9.7); "inviscid damping" only among
  FluidInterfacesAndBoundaryLayersDictionary's consumers; MHD on main in QuasilinearHyperbolicSystems §5.3
  (compressible; cited and distinguished). One open pull request (#7627) matched several of these words at
  the time of the first search; it is a progress report on another roadmap (never a dependency), and its
  ref had gone from the index by the second search.
- Pinned Tau Ceti and Mathlib, by object: no axisymmetric-field, swirl, Kelvin–Stuart, Nusselt, Reynolds,
  collision-kernel, Landau-kernel or Boltzmann declaration (the hits for "Reynolds" are the Reynolds operator
  of invariant theory, for "Rayleigh" Rayleigh quotients). The Tau Ceti incompressible files (circular flows,
  Lamb–Oseen, the Bernoulli lemma, the Biot–Savart kernel, `BiotSavart/Radial.lean`, `Symmetry.lean`) are
  cited where used and define none of this roadmap's objects. The periodic Sobolev scale is cited
  (`TauCeti.UnitAddTorus.MemSobolev`), as in the design.

## Ownership against open work

The 104 open roadmap pull requests listed for this job were searched through `roadmaps grep` (above), and
`roadmaps overlaps` lists no pull request that changes this roadmap and no dropped id. The closest open
roadmap, FluidInterfacesAndBoundaryLayersDictionary, owns slabs, wall conditions, distributional Euler
solutions, the Stokes problem on open sets, shear flows and vorticity functions; this roadmap cites them and
owns none of them. IncompressibleFlows and the conservation-law and rigid-body roadmaps on the closest lists
are not cited (IncompressibleFlows is on the list of roadmaps never to be cited and in no merge order). No
declaration of `Suggested.lean` reuses the name of a declaration in another roadmap.

## Adversarial pass

Numerical values by pure-Python quadrature and finite differences in the scratch directory.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.4 elliptic form (Lean headline) | s = 0.01, 1, 10, 100 | F: 2.3896130, 0.3931751, 0.0382887, 0.00152510; elliptic side equal to 10⁻¹¹ | true | none |
| §1.4 hypothesis s > 0 | s = 0 | integrand ~ cos 2a / sin a at a → 0, not integrable; k = 1, K(1) infinite | needed | kept |
| §1.4 parameter-slip Check | k = 2/√5 read as m = 0.8 | 0.393175 against −0.177026 | separates the conventions | new Check |
| §1.4 asymptotics | s = 100; s = 0.01 | 1.52510e−3 against 1.57080e−3; 2.38961 against 2.38203 | consistent with the error terms | none |
| §2.1 strip non-example (N01) | u = (−2y, 1) on (ℝ/2πℤ) × ℝ | ∮ u₂ dx = 2π; Δψ = 2; (u·∇)u = (−2, 0); ∮ Δψ ∂ₓψ dx = 4π; u₁u₂ = −2y gives 4π(y₂ − y₁) on both sides | true | wording |
| §2.3 Liouville (Lean headline) | (ε, x, y) = (0.5, 0.7, −0.4), (0, 1.3, 2), (0.9, 3, 0.1), (0.5, 0, 0) | −Δψ by finite differences −0.3501706, −0.0706508, −14.617082, −0.3333333; −e^(−2ψ) the same to 10⁻⁷ | true | none |
| §2.3 range of ε | ε = 1 | √(1 − ε²) = 0: the normalisation is undefined | hypothesis ε < 1 needed | kept |
| §2.3 normalisation Check | log(cosh y + ε cos x) at ε = 1/2, (0, 0) | Δ = 0.3333333, e^(−2ψ) = 0.4444444 | the wrong variant fails | new Check |
| §4.2 Stokes balance citation | FIBL §2.4 at λ = 0, Ω = ℝ^(d−1) × (0, H) | −Δu + ∇p = Ra T e_d, div u = 0, no-slip: the same equation | true | citation added |
| §4.2 elimination of p | d-th component | Δ²u_d = Ra(∂_d²T − ΔT) = −Ra Δ′T | true | none |
| §6.1 subtracted form equals iterated integral | d = 3, B = θ^(−3), v = (0.3, −0.2, 0.5), w = (−0.4, 0.6, 0.1), φ = e^(−dist(·,(0.2, 0.1, −0.3))²) | ring-first 0.46568745, subtracted 0.46568745; Λ = 2.546239 | equal | definition |
| §6.1 bound (Lean headline) | the same instance, M = 2 | bound 5.658545 against 0.465687 | holds | none |
| §6.1 bound, d = 1 | S⁰ = {k̂, −k̂} | bracket 0 at k̂, φ(w) − φ(v) at −k̂; Taylor: abs(φ(w) − φ(v)) ≤ norm(∇φ(v)) r + M r²/2, and Λ = B(r, −1) | holds | "every dimension" |
| §6.1 hypotheses v ≠ w and Λ finite | v = w; Λ = ∞ | k̂ undefined (Lean: norm inverse 0); toReal(∞) = 0 makes the right side 0 | both needed | kept |
| §6.1 Check at v = (1, 0) | σ = (cos θ, ±sin θ), φ = v₁v₂ | raw ±cos θ sin θ; subtracted ±sin θ (cos θ − 1); bound 2(1 − cos θ) ≥ abs(sin θ)(1 − cos θ) | true | extended |
| §6.1 θ^(−2) Check | d = 2, B = θ^(−2) | Λ(2) integrand → 1/4 at θ = 0, finite; ∫ B abs(cos θ sin θ) ~ ∫ dθ/θ = ∞ | true | new Check |
| §6.4 divergence (Lean headline) | α = r^(−1.3), z = (0.4, −0.7, 0.9); d = 1; z = 0 | difference quotient (−0.6255480, 1.0947090, −1.4074830) = formula; with d in place of d − 1: −0.9383220; d = 1: a ≡ 0, b = 0; z = 0 excluded | true | Check states what it separates |
| §6.4 positive semidefinite, trace | a(z)z; w ⊥ z | a(z)z = 0; a(z)w = α(norm z) norm(z)² w; trace (d − 1) α(norm z) norm(z)² | true | none |
| §6.8 energy conservation | φ = norm(v)² | 2 tr a + 2 b·z = 2(d − 1)α norm(z)² − 2(d − 1)α norm(z)² = 0 | true | none |
| Conventions Maxwellian | d = 1, ρ = 2, u = 0, T = 1 | 2/√(2π) = 0.7978846 | true | citation now §9.7 |
| §4.5 unit-change invariance | u′ = (a/b)u(x/a, t/b), ν′ = (a²/b)ν | each term gains a/b²; U′L′/ν′ = UL/ν, Γ′/ν′ = Γ/ν | true | unit |
| §4.5 Navier–Stokes scaling | a = λ⁻¹, b = λ⁻² | a/b = λ, ν′ = ν | true | unit |
| §4.5 Lamb–Oseen | L = √(νt) | (1 − e^(−1/4))/(2π) = 0.0352049 | true | unit |
| §4.5 lengths only (b = 1) | u′ = a u(x/a, t), p′ = a² p(x/a, t) | ∂ₜ, convective, pressure gain a; viscous a⁻¹ | fails unless a = 1 or Δu = 0 | unit Check |
| §9.7 moments | d = 3, ρ = 2, β = 2, u = (1, 0, 0) | 2(1 + 3/2) = 5; with dβ: 14 | true | unit Check |
| §9.7 mixture non-example | M₁,₀ + M₂,₀, d = 2, v = (1, 0), w = 0, ω = (1, 1)/√2 | before 0.2136320 × 0.4774648 = 0.1020018; after 0.3170147² = 0.1004983 | not invariant | unit Check |
| §9.7 ρ = 0 | zero function | both sides of the invariance 0 | true | unit Check |
| §10.6 increments | v = (1, 0), w = 0, ω = (1, 1)/√2 | σ_ω = ((½, −½), (½, ½)); norm² gives 0; v₁² gives −½, and +½ at the Θ-image | true | unit Check |
| §10.6 weak form with ½ | §10.2's ¼ form | gain part −¼∫k g′g′_* Δψ becomes +¼∫k g g_* Δψ under Θ; total ½ | true | unit |
| §10.6 loss rate | total cross-section of §2.2 | ∫⟨v₂ − v₁, ω⟩₊ dσ_S = ω_(d−1) norm(v₂ − v₁) | true | unit |
| §10.6 sign of μ | F = ⟨v₂ − v₁, ω⟩h | positive under μ, negative under its ω-reflection; equal on abs(F) | true | unit Check |
| §10.6 d = 1 | σ_ω(v, w) = (w, v) | Δψ ≡ 0; Q ≡ 0 since g(v′)g(w′) = g(w)g(v) | true | unit Check |

The rows of the design's text that this package did not change rest on the two review rounds' tables, which
carry computed values; the arithmetic of the values those sections print was rechecked where it is used
above.

## Elaboration

`lake env lean packages/FluidMechanicsAndKineticTheoryDictionary/Suggested.lean`, run from the content
checkout after `lake build TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Legendre` (its object file was
missing): exit 0, exactly 4 warnings, each `declaration uses 'sorry'` (lines 51, 69, 109, 128); no other
message. The header was obtained from `#min_imports` on a copy with `import Mathlib`; the file elaborates with
the explicit header (`Mathlib.Analysis.InnerProductSpace.Laplacian`, `Mathlib.Analysis.Normed.Lp.MeasurableSpace`,
`Mathlib.MeasureTheory.Constructions.HaarToSphere`, `TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Legendre`).
No `set_option`, no sorry'd data; every definition has a real body.

`#check @` of all eight declarations in one scratch file, compared with the README statements: every binder
is in the declaration's own signature (`0 < s`; `0 ≤ ε`, `ε < 1`; `Measurable (Function.uncurry B)`,
`Differentiable ℝ φ`, `LipschitzWith M (fderiv ℝ φ)`, `v ≠ w`, finite Λ; `z ≠ 0`, `DifferentiableAt ℝ α ‖z‖`),
there are no section variables but the implicit dimension `d`, and nothing changed.

## Dependency check

    depcheck: 103 roadmaps, 449 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Other checks

- Full gate on a scratch copy of the three package files: every count 0 (set_option, latex, tex, residue,
  readme-ids-missing, statement-hygiene, imports, metadata, layer-ids, target-ids, depcheck, …) except `git=1`,
  which comes from the scratch directory not being a git repository.
- Worker checks run locally: `depgraph.sign_problems` 0; `additions.package_problems` 0;
  `board.file_problems` empty for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json.

## Sources

No new source was fetched. The 16 works of `sources.toml` are all cited in the README. One locator changed:
LLZ26 now reads "Section 1.1.1, (1.3)-(1.6), p. 3; …" (C01). The locators checked this round against the cached
extractions: Villani25 (5.9), p. 36, and Section 23.2, p. 112, with (23.5) (`Villani25` lines 1241, 3727–3741);
BGSS23 (1.2.2) and (1.3.5)–(1.3.7) (`BGSS23` lines 306, 425–440; printed pages 4 and 6, the extraction's page
markers being 8 more); LLZ26 (1.3)–(1.6) and (1.8)–(1.9) (`LLZ26` lines 105–132, 199–204). No text is asked for.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Layer 1: Axisymmetric flow | §1.1 | reworded: centre or axis arbitrary (filed: origin, fixed axis); Checks 1–4 carried, Check 4 cited: CompressibleEulerEquations §1.3 |
| Layer 1: Swirl velocity | §1.2 | same |
| Layer 1: Axisymmetric flow without swirl | §1.3 | same |
| Layer 1: Stokes stream function | §1.4 | reworded: "decaying vorticity" made a stated integrability condition; the elliptic-integral form ("a combination of complete elliptic integrals") stated as a headline fact |
| Layer 1: Point-vortex system | §1.5 | same; the filed citation of PlanePotentialFlowAndLift (pr 4677) is refused (closed, in no merge order, not on main) and the point-vortex velocity cited: IncompressibleFluids §6.2, Tau Ceti `Orientation.biotSavartKernel` |
| Layer 1: Vortex filament | §1.6 | same |
| Layer 1: Kelvin–Saffman vortex-ring speed | §1.7 | same; the filed "Reynolds number (IncompressibleFluids, planned after §4.3)" is IncompressibleFluids §4.5, written as a supplier addition at the end of its Layer 4 |
| Layer 2: Steady Euler flow | §2.1 | reworded: also on periodic slabs; the stream-function equivalence carried with its hypotheses; FluidInterfacesAndBoundaryLayers names cited: FluidInterfacesAndBoundaryLayersDictionary §§1.2, 6.1; the filed PlanePotentialFlowAndLift §§1.2, 2.1 refused (as above), the flow past a disc cited from FluidInterfacesAndBoundaryLayersDictionary §1.2 |
| Layer 2: Ideal magnetohydrodynamics equations | §2.2 | reworded: the weak form of the planar equations written out |
| Layer 2: Kelvin–Stuart vortex | §2.3 | same; Check 1 (the Liouville computation) is the section's headline fact, with its route |
| Layer 2: Locally radial flow | §2.4 | same; the filed IncompressibleFlows Layer 12 citation refused (never-cite list, no merge order) and replaced by FluidInterfacesAndBoundaryLayersDictionary §2.1 |
| Layer 2: Rayleigh operator | §2.5 | reworded: real k ≠ 0, complex L², and the whole line for the strip; PDE cited: PDE §4.2 |
| Layer 2: Inviscid damping | §2.6 | reworded: for velocity–pressure solutions of FluidInterfacesAndBoundaryLayersDictionary §2.1 (the IncompressibleFlows Layer 8 citation refused) |
| Layer 3: Exponential mixing of a passive scalar | §3.4 (with §§3.1–3.2) | reworded: s′ ≥ 0 (the filed s′ > 0 included); tori and compact boundaryless Riemannian manifolds; "Mathlib Bessel-potential Sobolev spaces" on tori cited: Tau Ceti `TauCeti.UnitAddTorus.MemSobolev`, §3.1 its lattice-torus variant |
| Layer 3: Anomalous dissipation | §3.5 (with §§3.2–3.3) | same; the IncompressibleFlows citations refused, the torus notions stated in §§3.2–3.3 |
| Layer 3: Batchelor spectrum | §3.6 | reworded: any mean-zero L²-valued process, every d; the papers' forced scalar defined |
| Layer 3: Rayleigh number | §4.1 | same (in Layer 4 with the other convection notions) |
| Layer 3: Rayleigh–Bénard convection | §4.2 | reworded: d ≥ 2 and any lattice or none; the filed EllipticSystemsAndElasticity Layer 10 cited as §10.1, and the Stokes balance also cited to FluidInterfacesAndBoundaryLayersDictionary §2.4 |
| Layer 3: Long-time horizontal average | §4.3 | same |
| Layer 3: Nusselt number | §4.4 | same |
| Layer 4: L² distance on the volume-preserving diffeomorphism group | §5.1 | same; the IncompressibleFlows citation refused, the divergence-free Check routed through DifferentialGeometry 12.4 |
| Layer 5: Boltzmann collision operator | §6.1 | same; the K_φ bound stated as a headline with its hypotheses (the filed C‖φ‖_(W^(2,∞)) made explicit as norm(∇φ(v)) r + M r²/2); Check 2 with the widened test class, Check 3 with the exact σ-kernel |
| Layer 5: Boltzmann equation | §6.2 | same; Check 1 with the integrability at r = 0; Check 3's "converse fails" not a Check (it needs an existence theorem), as in the design |
| Layer 5: Finite momentum-transfer condition | §6.3 | same |
| Layer 5: Landau collision kernel | §6.4 | reworded: ℝ^d, d ≥ 2, with the filed ℝ³ values; the divergence b of the filed Landau-equation entry stated here as a headline |
| Layer 5: Linearized Boltzmann operator | §6.5 | same; the filed "Collision increment" need is HardSphereDynamicsAndKineticLimits §10.6 |
| Layer 5: Boltzmann–Langevin equation | §6.6 | same |
| Layer 5: Tilted Boltzmann equation | §6.7 | same |
| Layer 5: Landau equation | §6.8 | reworded: ℝ^d, d ≥ 2, with the filed ℝ³ Coulomb case; Maxwellians of every mass from HardSphereDynamicsAndKineticLimits §9.7 |
| Builds on: "§9.1 Maxwellians and the widening after it" | HardSphereDynamicsAndKineticLimits §9.7 | written as a supplier addition at the end of its Layer 9 |
| Builds on: "§10.2 … the collision-increment unit after it" | HardSphereDynamicsAndKineticLimits §10.6 | written as a supplier addition at the end of its Layer 10 |
| Builds on: the other roadmaps and Mathlib areas | §§1.1, 3.2, 3.4, 5.1, 6.x | cited as filed, except PlanePotentialFlowAndLift and IncompressibleFlows (refused, as above) and FluidInterfacesAndBoundaryLayers (its units are in FluidInterfacesAndBoundaryLayersDictionary, the name the board gave that text) |
| Rules for this roadmap | whole README | carried: one place per notion, no gaps (three supplier additions), one numbered section per definition with its Needs line. The rule on Suggested.lean (declare every expressible definition and the short checks) is not followed: the brief's binding principle makes Suggested.lean the acceptance test of the headline theorems, with only the definitions they need, and keeps definitions, API facts and Checks in the README |

## Beyond the filed text

- The four Lean headline statements and their definitions; the subtracted, absolutely convergent form of
  K_φ and the half-angle moment Λ as named objects.
- New Checks: the parameter reading of the elliptic form (§1.4), the normalisation of the Kelvin–Stuart
  function (§2.3), the subtracted bracket and the kernel θ^(−2) (§6.1), the factor d − 1 (§6.4).
- The citation of FluidInterfacesAndBoundaryLayersDictionary §2.4 for the Stokes balance (§4.2).
- The three supplier units, beyond the design's drafts: the forced form and the lengths-only Check of §4.5,
  the second-moment Check of §9.7, the loss-rate fact and the sign Check of §10.6.
- No statement about the literature beyond the sources read.

## Doubts about the filed text

None new. The design's doubts stand as its report lists them (the stream-function equivalence needs its
hypotheses; a discontinuous locally radial field need not be divergence-free; `v_i`, `|v|²`-type test
functions are outside W^(2,∞); the Maxwellian integrability at r = 0; s′ = 0 for exponential mixing).

## Suspicious text

None: no fetched text, issue, pull request or file asked for any action.
