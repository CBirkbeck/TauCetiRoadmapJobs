# PKG-RankGapsOnThickCrosses

Package of the accepted design of RankGapsOnThickCrosses (part I). Deliverables:
`packages/RankGapsOnThickCrosses/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json`
(`{"additions": []}`), `sources.toml` (unchanged: no source was added or dropped). `design/plan.json`
is untouched; its `gaps` list is empty, and no statement was found missing from a supplier at the
package stage, so there is no unit under `additions/`.

The accepted review (REV-DESIGN~6) had no findings, no small corrections and no format notes; its
one forward remark ("a package will need the four-headline acceptance test under the stated rules")
is answered by `Suggested.lean` below.

## Headline theorems

| Headline (README) | Status at the pins | Lean name / what it lacks |
|---|---|---|
| Uniform regularity: generation, §0.4(b) | stated | `exists_generatingSections_of_isRegularAt` |
| Uniform regularity: tensor rule, §0.4(c) | stated | `exists_isRegularAt_tensor` |
| Uniform regularity: pull-back rule, §0.4(d) (finite locally free `M`) | stated | `exists_isRegularAt_pullback` |
| Uniform regularity: push rule, §0.4(e) | stated | `exists_hasBound_pushforward` |
| Uniform regularity: one constant for all iterates, §0.4(e) | stated | `exists_hasBound_pushforward_iterate` |
| The bridge, §2.7 (gerbe `𝒢_g`, its class, equivalence with weight-`a` twisted modules, generic lines vs Brauer classes) | not statable | needs the Godement cochain rings of the étale structure sheaf over all geometric points with algebraically closed fields (§§0.3, 2.1), which neither library builds (Tau Ceti's Godement resolution is on topological spaces), and twisted modules of a weight on a banded gerbe (HeightsRationalPointsAndObstructions §2.6a), absent from both libraries |
| The rank-one threshold, §5.1, and the barrier, §5.2 | not statable | twisted bundles of opposite charges are invertible matrices over the cochain ring `C¹(X)`; generic lines are cochain statements |
| Regular alphabets, §4.2 | not statable | boards (with the map `[y : w]` to `ℙ¹` and tilts carrying specified isomorphisms), levels of the cochain model, batches of twisted classes |

Definitions added to make the stated headline statable: `IsRegularAt` (`H^i(X, M ⊗ L^n) = 0` for
`i > 0`, `n ≥ b`, with Tau Ceti's `InvertibleSheaf.tensorZPow` and `Scheme.Modules.Cohomology`) and
`HasBound` (`M` and its internal-Hom dual both regular). Global generation is Mathlib's
`SheafOfModules.GeneratingSections` (Tau Ceti's `LineBundle/GlobalGeneration/Basic.lean` docstring
identifies it with global generation for line bundles); no new carrier was introduced for it. The
module docstring names the three unstatable headlines and what each lacks. Nothing is stated in
their place.

## Elaboration

`lake env lean packages/RankGapsOnThickCrosses/Suggested.lean`, run from the content checkout
(pins: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52, Tau Ceti
f98bd9c3c208db35fc8f57a4d28b8c152fb83008). All imported Tau Ceti object files were present; nothing
was built. Output: exactly **5** warnings `declaration uses 'sorry'` (lines 79, 91, 103, 118, 133:
the five theorems), no errors, no other message. File header: `module`, then nine `public import`
lines (four Mathlib, five Tau Ceti modules), no `set_option`, no sorry'd data.

`#min_imports` on a scratch copy reported "Imports are minimal, but can be normalized" (four of the
modules are re-exported by the others). The explicit list is kept; it names the modules whose
declarations the file uses.

**Binder check.** A scratch file (scratch only, not delivered) held the file followed by
`#check @IsRegularAt`, `#print IsRegularAt`, `#check @HasBound` and `#check @` of each of the five
theorems; it was elaborated once. Every hypothesis is in the declaration's own signature (there is
no `variable` block): properness over a Noetherian ring (`[IsProper π]`, `[IsNoetherianRing R]`),
ampleness (`(LineBundleClass.mk L).IsAmple`), finiteness and flatness (`[IsFinite f] [Flat f]`),
`0 < q`/`0 < r`/`2 ≤ q`, the line-bundle isomorphisms, coherence (`[M.IsQuasicoherent]
[M.IsFiniteType]`) and finite local freeness (`Scheme.Modules.isFiniteLocallyFree X M`) all appear
in the elaborated types. Comparison with the README: the README's §0.4 was rewritten to the Lean
generality (see "Changes" below): (d) over two possibly different Noetherian rings; (e) with `L`
not assumed ample and `X` not assumed proper (both follow from `f` finite and `f^*K ≅ L^r`); the
constant placed before the morphism in (d) and before `n` in the iterate statement, as in the Lean.

## Changes to the design, and corrections

- **§0.4 definitions and statements** rewritten to name `IsRegularAt`, `HasBound` and the five
  theorems of `Suggested.lean`, with the hypotheses of the Lean signatures; three API bullets in
  prose (monotonicity, the zero module, twisting shifts regularity by `−t`). The iterate statement
  stays inside (e), since §1 Examples and §3.1 cite §0.4(e) for it.
- **Correction, §0.4(d) coherent clause.** The design stated it "for coherent `M` when `f` is
  finite and flat", with the constant chosen before `f`, but routed it through the projection
  formula `H^i(f^*M ⊗ K^n) = H^i(M ⊗ f_*K^s ⊗ L^m)`, whose constant depends on the bounds of
  `f_*K^s` for `s < q`, that is on `f`. The route is replaced by the resolution argument: a coherent
  `M` regular at `a` has a resolution of any length `ℓ` by sums of `L^{−c}` with twists and
  kernels controlled by `(X, L, ℓ)` only (the kernel of the generation step is coherent and
  regular by the surjectivity of the Koszul step on `H⁰`); pulling it back along a flat `f` keeps
  it exact; dimension shifting with `n ≥ q(b + C)` and `q ≥ 1` needs no constant of `f`. This needs
  only flatness, so the clause now reads "when `f` is flat". Example of a flat, non-finite `f` that
  the generalisation admits: the generic fibre `ℙ¹_ℚ → ℙ¹_ℤ`, with `K = L = O(1)`, `q = 1`.
- **New Check in §0.4** ("A bound needs the dual"), with computed values; a first draft of its last
  clause (that the push rule fails without the dual) was wrong, since `f_*M` regular at `d` needs no
  dual, and was replaced by the computation against §0.5 below.
- `Gerb` alone in backticks (two places, §§2.2 and 2.10) rewritten as `Gerb(X)`, so that no
  backticked token reads as an undeclared Lean name of this roadmap.
- Supplier contracts: Mathlib `SheafOfModules.GeneratingSections`,
  `AlgebraicGeometry.Scheme.Modules.pullback`, `AlgebraicGeometry.Scheme.Modules.pushforward`; Tau
  Ceti `InvertibleSheaf.tensorZPow`, `InvertibleSheaf.pullback`,
  `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree`, `FiniteLocallyFreeSheaf.dual`, each with
  its file, and 0.4 added to the uses of `InvertibleSheaf` and `Scheme.Modules.Cohomology`. §0.4's
  needs line lists the same declarations.
- Everything else (every target, Check and worked example of the design, the section numbering,
  the letter-position convention for consumers' `§k(x)` citations and the table of inputs) is kept
  as accepted.

## What the README could not support; notions moved down

- Nothing in the README is unsupported: every target has a route whose inputs are this roadmap's
  sections, named supplier sections on main, or pinned declarations.
- No notion was moved down from a later roadmap; the roadmap names no later roadmap as a supplier.

## Duplication sweep

No removal. By object, against the pins, main and the open roadmap pull requests:

- Pinned Tau Ceti: étale direct images (`Sites/Etale/DirectImage/BaseChange.lean`,
  `Local.lean`: base change along étale maps and colimit preservation; `FiniteStrictSections.lean`:
  sections of finite algebras over a strictly henselian base; `TopologicalInvariance.lean`: full
  faithfulness half of 04DZ). These are pieces of what SchemeAndStackFoundations §2.11 and
  EtaleCohomologyFoundations §F.0.4 own; none states §0.2's integral exactness, lifts, stalk formula
  or counit. Godement resolutions exist only on topological spaces (`Topology/Sheaves/Godement`),
  cited through SchemeAndStackFoundations §2.5. Gerbes and bandings exist
  (`CategoryTheory/Sites/Descent/IsGerbe.lean`, `Banding.lean`), owned by
  AlgebraicModuliForArithmeticGeometry Layer 4; no twisted modules on gerbes. `𝔾_m` and `μ_n` on the
  small étale site exist (`Sites/Etale/MultiplicativeGroup.lean`); not used. No Frobenius pull-back
  of line bundles (`F^*L ≅ L^{p^e}`, §0.8(a)), no regularity for an ample line bundle, no diagonal
  nilpotence of universally injective maps (only `UniversallyInjective.iff_diagonal`), no right
  exactness of top cohomology.
- Mathlib: `universallyInjective_eq_diagonal`, `pointSmallEtale`, skyscraper adjunction, enough
  points, `Sheaf.H`, `Matrix.kronecker`, `Matrix.rank`, `GeneratingSections`: all already cited.
- Roadmaps on main and the open pull requests (`roadmaps grep`, fixed and regex): "unit 2-cochain",
  "twisted line" (only "twisted linear subvarieties" of SeveriBrauerVarietiesAndMerkurjevSuslin and
  unrelated hits), "evaluation-complete", "thick cross", "rank-one threshold", "radicial trade",
  "split evaluation" (unrelated loop-group usage), "Godement" (only SchemeAndStackFoundations §2.5
  on spaces, on main and in its open revisions), "L-regular / regularity for an ample line bundle"
  (none; AlgebraicModuliForArithmeticGeometry §1.5 owns `cmRegularity` on `ℙⁿ` only, cited by
  §0.4(g)). No second owner.
- Board packages: DivisorClassesOnSurfacesOverFiniteFields and RankTestsAndBlockApproximation
  (scope notes kept as in the design); RankGapsOnThickCrossesPartII has no design yet;
  TwistedBundlesAndHermitianPencils' design cites this roadmap by name only.
- Ownership against open pull requests was checked through the tool's index of the open heads (the
  65 listed roadmaps among them); no open roadmap owns a board, cochain, regularity, motion,
  threshold, reservoir or comparison object of this roadmap. No `Suggested.lean` declaration
  repeats the fully qualified name of a roadmap declaration (Tau Ceti's
  `CategoryTheory.SpectralSequence.IsRegularAt` is a different library name in another namespace).

## Supplier citations (resolved on main 8c9484b)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | yes (heading at line 362) | yes | direct images of quasi-coherent modules |
| 0.2, 0.3 | SchemeAndStackFoundations §2.1 | yes (4650) | yes | sites, pull-back of cohomology |
| 0.3, 0.9, 7.2 | SchemeAndStackFoundations §2.5 | yes (4827) | yes | Godement on spaces, `noetherianSpace_vanishing` |
| 0.4, 0.6, 6.2 | SchemeAndStackFoundations §2.6 | yes (4913) | yes | quasi-coherent cohomology, Serre vanishing, finiteness |
| 0.2 | SchemeAndStackFoundations §2.11 | yes (5389) | yes | `finite_pushforward_exact` |
| 2.7 | SchemeAndStackFoundations §§2.3, 2.15 | yes (4762, 5597) | yes | torsors; `etale_galois_comparison` |
| 0.5 | SchemeAndStackFoundations §2.20 | yes (6064) | yes | `cm_serre_duality` |
| 0.9 | SchemeAndStackFoundations §3.3 | yes (6861) | yes | bundles on curves |
| 1.4 | SchemeAndStackFoundations §0.9 | yes (767) | yes | spreading out |
| 0.7 | SchemeAndStackFoundations §0.23 | yes (2046) | yes | universal homeomorphisms |
| 0.8, 1.4 | SchemeAndStackFoundations §0.29 | yes (2458) | yes | scheme Frobenius |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | yes (551; `cmRegularity` at 620) | yes | CM regularity on `ℙⁿ` |
| 0.10, 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3, 4.20 | yes (1672, 1746, 1873, 6952) | yes | gerbes, bandings, neutralisations, derived classification |
| 0.2, 2.8 | EtaleCohomologyFoundations §F.0.4 | yes (423) | yes | topological invariance |
| 0.10, 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes (1018) | yes | `TwistedModule(𝒢, i)` with pull-back, tensor, dual |

Pinned library names: every backticked Mathlib and Tau Ceti name of the README was found at the pins
by a scripted search of the pinned sources (the resolver does not check library names on this
host); the supplier-roadmap names `finite_pushforward_exact`, `etale_galois_comparison`,
`cm_serre_duality`, `sheafH_iso_godement`, `noetherianSpace_vanishing` are in
SchemeAndStackFoundations on main. `roadmaps resolve` on the README: no cross-roadmap citation and
no Lean name found nowhere.

## Adversarial pass

Statements written or changed in this package, with spot re-checks of design statements whose route
the package touched or relied on.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `IsRegularAt` (index `n ≥ b`, degrees `i > 0`) | `O(−1)` on `ℙ¹`, `L = O(1)`; variants `n > b`, `i ≥ 0`; `M = 0`; `X = ∅` | at `b = 0`: `h¹(O(−1+n)) = 0` for `n ≥ 0`; at `b = −1`: `h¹(O(−2)) = 1`. With `n > b` it would be regular at `−1`; with `i ≥ 0`, `h⁰(O(n−1)) = n ≥ 1` for `n ≥ 1`, regular nowhere. `M = 0`, `X = ∅`: every group 0 | definition pinned by the §0.4 Check; degenerate cases regular at every `b` | API bullet for the zero module |
| `HasBound` (both `M` and `Hom(M, O)`) | `O(a)` on `ℙ¹` | `O(a)` regular iff `b ≥ −a−1`; `O(−a)` iff `b ≥ a−1`; `a = 5`: least bound 4, `O(5)` alone −6. §0.5 (`e = 1`, `i = 0`): `h⁰(O(a+n)) = 0` iff `n ≤ −a−1` = `−(b+2)` with `b = a−1`; with `b = −a−1` it is `−(b+2a+2)` | dual-free variant gives no uniform constant | new Check |
| (b) generation | `ℙ¹`, `M = O(−1)`, `b = 0`; `M = 0` | `O(−1+t)` g.g. iff `t ≥ 1`, so `C ≥ 1`, and `C = 1 = N` works (CM: regular at `b` ⇒ `(b+1)`-regular ⇒ `F(t)` g.g. for `t ≥ b+1`); `M = 0`: empty family, `free ∅ → 0` epi | `C = 0` refuted; statement holds | none |
| (c) tensor rule | `ℙ¹`, `M = O(a)`, `N = O(c)` | regularities `−a−1`, `−c−1`; product `O(a+c)` regular at `−a−c−1 = (−a−1)+(−c−1)+1` | needs `C ≥ 1`; "`a + b`" without `C` fails (`O ⊗ O`: `−2` vs true `−1`) | none |
| (d) pull-back, constant before `f` and `q` | `f = [x^q : y^q]` on `ℙ¹`, `f^*O(1) = O(q)`, `M = O(a)` | `b = −a−1`; `f^*M = O(qa)` regular at `−qa−1`; `q(b+C) = −qa−q+qC ≥ −qa−1` iff `C ≥ 1 − 1/q`: `C = 1` for every `q`. Variant `qb + C`: needs `C ≥ q−1`, not uniform | form `q(b + C)` is the uniform one | none |
| (d) coherent clause | route via `f_*K^s` (design) vs resolution; `Spec k → X` a point; `ℙ¹_ℚ → ℙ¹_ℤ` | design route: constant `max_{s<q} b(f_*K^s) + C_⊗` depends on `f`; resolution: twists `n − qc ≥ b_Y` once `n ≥ q(b + C″) + max(b_Y, 0)` since `q ≥ 1`. Point: all higher cohomology 0. Generic fibre: flat, not finite, `q = 1` | uniform constant needs the resolution route; flatness suffices | route replaced; "finite and flat" → "flat" |
| (e) push rule, `L` not assumed ample | char 2 Frobenius of `ℙ¹`, `r = 2`; `M = O(1)`, `O(−5)` | `O(1)`: bound 0 (`O(1)` at `−2`, `O(−1)` at 0), `d = 0`; `F_*O(1) = O²`: bound `−1 ≤ 0 + C`. `O(−5)`: bound 4 = 2·2; `F_*O(−5) = O(−3)²`: regular at 2, dual `O(3)²` at `−4`, bound 2 = `d` | holds with `C = 0` here; ampleness of `L` follows from `L^r ≅ f^*K`, `f` finite | README states the derived properness and ampleness |
| (e) iterates | induction with single-step `c`, `q = 2`, `c = 3`, `d = −5`, `n = 2` | input bound `q²d = −20`; IH with `qd = −10`: `Q_*M` bound `−10 + 6 = −4 ≤ q(d+c) = −4`; one more push: `−5 + 3 + 3 = 1 = d + 2c`. `n = 0`: `M` itself, bound `d ≤ d + C` | `2c` serves all `n` because `qd + 2c ≤ q(d + c)` iff `q ≥ 2` | none |
| (e) iterates, degenerate data | `L = O`, `Q = id` (finite flat, `Q^*O ≅ O^q` for every `q`) | `HasBound O M b` iff `H^{>0}(M) = H^{>0}(M^∨) = 0`, independent of `b`; `Q^n_*M = M`, so both sides read the same condition | holds trivially; `IsAmple` is the standing polarisation, used by the route through Serre vanishing for `ω_Q` | none |
| §0.4(g) comparison | `O(−1)` on `ℙ¹` | CM regularity: `h¹(O(m−2)) = 0` iff `m ≥ 1`; `L`-regular at `0 = m − 1`; back: `0 + N = 1` | both directions agree | none |
| §0.4 API: twist shifts regularity | `M ⊗ L^t` | `H^i(M ⊗ L^{t+n}) = 0` iff `t + n ≥ b` iff `n ≥ b − t` | holds; "`b + t`" would be wrong | none |
| §5.1 route, choice `C = 2c_D + 2c_X + c_⊗` for very negative `b` | need `d ≥ b + c_X` for the extension step | a nonzero section of `E` gives a nonzero layer section at order `j ≥ 0`, so `j < b + c_D` forces `b ≥ 1 − c_D`; then `2b + C − (b + c_X) = b + 2c_D + c_X + c_⊗ ≥ 1 + c_D + c_X + c_⊗ > 0` | route's constant suffices (the hypothesis rules out very negative `b`) | none |
| §5.1 rank-one step | `((2, 4), (3, 6))` | det 0; column `(1, 3/2)` times row `(2, 4)` | as stated | none |
| §2.2 `L_M` has curvature 1 (wording changed nearby) | cofaces of `e` | numerator `d₁₂d₁e / d₀₁d₀e`, denominator the same after `d₁₂d₀ = d₀₁d₁`, `d₀₂d₀ = d₀₁d₀`, `d₀₂d₁ = d₁₂d₁` | ratio 1 | none |
| §2.3 dual of charge `g` | `(XY)^{−T} = X^{−T}Y^{−T}` applied to `d₀₂A = g·d₁₂A·d₀₁A` | `d₀₂(A^∨) = g^{−1}·d₁₂(A^∨)·d₀₁(A^∨)` | charge `g^{−1}` as stated | none |
| Headline docstring claims | Tau Ceti Godement, twisted modules | `Topology/Sheaves/Godement` on spaces only; no `TwistedModule` carrier in Mathlib or Tau Ceti | non-statability claims hold at the pins | none |

## Dependency check

First run (after the §0.4 rewrite), exact output:

    depcheck: 63 roadmaps, 227 edges, 0 problem(s)

Final run (after the last README edit, with the refreshed index of open pull requests), exact
output:

    depcheck: 64 roadmaps, 230 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The merge order lists RankGapsOnThickCrosses (line 169); all
four roadmap suppliers (SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry,
EtaleCohomologyFoundations, HeightsRationalPointsAndObstructions) are on main.

## Section check

    sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Overlaps and untrusted text

The overlap report lists no open pull request that changes this roadmap, drops an id it cites, or
defines an id only in a revision; closest roadmaps (SchemeAndStackFoundations, PurityForFlatCohomology,
StackPointsAndResidualGerbes) own the cited foundations, not this roadmap's objects. No suspicious
instruction was found in any text read (design, reviews, supplier READMEs, library sources).

## Sources

No source was fetched or added; `sources.toml` is unchanged and lists the five works the README
cites (OAI26TCD, OAI26lib, StacksEtale, LIE08, Nit05). No missing text; no
`needs-references.toml` request.
