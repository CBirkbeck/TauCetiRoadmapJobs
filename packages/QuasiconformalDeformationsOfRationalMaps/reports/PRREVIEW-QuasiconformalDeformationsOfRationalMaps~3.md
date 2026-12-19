# Review of QuasiconformalDeformationsOfRationalMaps (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `7bd4391`. I checked four things and found no error in any of them:

- the new citation, in §4.1 and in the Tau Ceti contract, of Tau Ceti's Riemann–Hurwitz count for self-maps of the sphere;
- the narrowed FatouComponentsOfRationalMaps §0.1 contract, against that section at this head;
- the rewritten `Suggested.lean` docstring, against README 3.2;
- the `d − 1` critical points of 4.1, against Douady–Hubbard.

There is one small correction, on untouched text. The holomorphy of `t ↦ f_{tμ}` (3.2) can be stated at the pins but is missing from `Suggested.lean`. The rewritten docstring now describes this accurately, and the omission predates the change. Nothing is left for a human except that McMullen's course notes could not be read.

## C01 — Untouched text: `Suggested.lean`, Layer 3 — the holomorphy of `t ↦ f_{tμ}` (README 3.2) can be stated at the pins and is absent

The rewritten docstring sentence (lines 31–33) says that this clause is "specified in `README.md` only, through polynomials `P_t`, `Q_t` whose coefficients are holomorphic in `t`". That is accurate, and it replaces an earlier claim that the clause could not be stated. That claim did not hold: README 3.2 already phrases holomorphy through coefficient functions, so no complex manifold of rational maps is needed. The project's rule is that a headline that can be stated is stated, and this clause is half of the first headline of the Summary.

The statement below was appended to a copy of the file as it stands and elaborates with 0 errors; `sorry` is the only warning. It uses only the carriers that `hasDerivAt_deformation` already uses. Coprimality and degree `d` of `P_t`, `Q_t` would be added as the README states them.

```lean
theorem exists_holomorphic_coeff_deformation {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {μ : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume)
    {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C)
    (hinv : pullbackCoefficient (fun z => P.eval z / Q.eval z) μ =ᵐ[volume] μ) {D : Set ℂ}
    {φ : ℂ → ℂ → ℂ} (hφ : ∀ t ∈ D, IsQuasiconformalOn ⊤ (φ t) (fun z => t * μ z) ∧ φ t 0 = 0 ∧ φ t 1 = 1)
    {t₀ : ℂ} (hD : D ∈ 𝓝 t₀) :
    ∃ N ∈ 𝓝 t₀, ∃ p q : ℕ → ℂ → ℂ, (∀ i, DifferentiableOn ℂ (p i) N ∧ DifferentiableOn ℂ (q i) N) ∧
      ∀ t ∈ N, ∀ z : ℂ, Q.eval z ≠ 0 →
        (∑ i ∈ Finset.range (max P.natDegree Q.natDegree + 1), q i t * φ t z ^ i) ≠ 0 ∧
        φ t (P.eval z / Q.eval z) =
          (∑ i ∈ Finset.range (max P.natDegree Q.natDegree + 1), p i t * φ t z ^ i) /
            (∑ i ∈ Finset.range (max P.natDegree Q.natDegree + 1), q i t * φ t z ^ i)
```

The omission predates this change, so it does not block here. A later pull request would add the theorem and replace the sentence with its name.

## Verified sound

| statement | instances tried | README side | computed side | result | change |
|---|---|---|---|---|---|
| 4.1 route (changed): a degree-`d` Blaschke product has `2d − 2` critical points on the sphere, symmetric under `z ↦ 1/z̄`, `d − 1` in `𝔻` | `z^d`; `z`; `z(z − ½)/(1 − z/2)` | `2d − 2` in total, `d − 1` in `𝔻` | `z^d`: `0` and `∞`, each of multiplicity `d − 1`; `z`: none; `d = 2`: `B′ ∝ z² − 4z + 1`, roots `2 ± √3` (product 1), `∞` unramified | holds | none |
| Tau Ceti `FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, as the contract describes it | `spherePow 2`; identity; `z^d` | ramification degree `2 deg − 2` for a finite holomorphic self-map of the sphere | pin: `(ramificationDegree f : ℤ) = 2 * degree f − 2`; `2 = 2·2 − 2`; `0 = 2·1 − 2`; `2(d − 1)` | holds | none |
| Application to a Blaschke product | its sphere map | finite holomorphic map of degree `d` | `FiniteHolomorphicMap.ofMDifferentiable` (compact, nonconstant); degree `d` from FatouComponentsOfRationalMaps §0.1's formula; `ramificationDegree` = Σ(e − 1) | holds | none |
| FatouComponentsOfRationalMaps §0.1 contract (changed) | §0.1 bullets at this head | holomorphic sphere maps, coprime formula, unique continuous extension | bullets 1–3 state all three; the count, now also in bullet 4, is taken from Tau Ceti instead | holds | none |
| `Suggested.lean` docstring on 3.2 (changed) | README 3.2 Holomorphy item | coefficients of `P_t`, `Q_t` holomorphic in `t` | README 3.2 says exactly this; a scratch statement of it elaborates, 0 errors | true; statable | C01 |
| 4.1 (sampled): `g` has `d − 1` critical points in `U` | Douady–Hubbard §I.1, Example (4), p. 295; `z²` on `D(0, 2)` | `d − 1` with multiplicity | p. 295 states `d − 1` critical points counting multiplicity; `z²`: one, at `0` | holds | none |
| 3.2 (sampled): `hasDerivAt_deformation` | `f = z²` with `μ = 0`; with `μ = z/z̄` | derivative `v_μ(f z₀) − f′(z₀) v_μ(z₀)` | `μ = 0`: `φ_t = id`, `v_0 = 0`, derivative 0; `μ = z/z̄`: `f_{tμ} = f`, `δ_f(z log|z|²) = 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ArithmeticDynamics §2.28b | yes (main) | yes | topological discs, quadratic-like maps: the case `d = 2` |
| 4.1 | FatouComponentsOfRationalMaps §0.1 | yes | yes | Blaschke product as a sphere map of degree `d`; the count is now stated there too |
| 4.1 | FatouComponentsOfRationalMaps §0.2 | yes | yes | proper holomorphic maps and their degree |
| contract | FatouComponentsOfRationalMaps §0.1 | yes | yes | three items, all in §0.1 |

- Source locators checked against the text: 1, Douady–Hubbard §I.1, Example (4), p. 295 (Numdam text, line 217). The running head (lines 199–201) confirms Ann. Sci. ÉNS (4) 18 (1985).
- Library declarations opened at the pin:
  - `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, in `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`, the path the contract gives;
  - `FiniteHolomorphicMap`, `degree` and `FiniteHolomorphicMap.ofMDifferentiable`, in `RiemannSurface/Degree.lean`;
  - `ramificationDegree`, in `RiemannSurface/Ramification.lean`.
- Cross-roadmap citations of the changed lines resolved: 4 of 4.
- Record check against the merge base: no layer, heading, item or Lean declaration is removed, renumbered or retitled.
- Automatic checks:
  - the worker's run passed every check;
  - my run of the gate fails only as described in the last line of the next section;
  - dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`;
  - section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else. No declaration changed and the file has no section `variable`s, so no binder can have been lost. No one-tactic probe was needed, since no statement was added.
- `metadata.toml`: `math.DS`, `core = true`, which is right for complex dynamics.

Overlap check: I read the closest roadmaps on main where the change touches them: FatouComponentsOfRationalMaps §§0.1–0.2 at this head and ArithmeticDynamics §2.28b. Every open head was searched for Blaschke-product critical points and polynomial-like maps, including the five closest open roadmaps (GeometricallyFiniteKleinianGroups, HyperbolizationOfHakenManifolds, DiscSelfMapsAndDenjoyWolff, SurfaceSubgroupsOfHyperbolicThreeManifolds, QuasiregularMaps). One object is shared: the `2d − 2` count of critical points of a rational map. FatouComponentsOfRationalMaps §0.1 states it, ArithmeticDynamics §0.31 has it as a Check, and Tau Ceti realises it. This roadmap owns none of it and cites the Tau Ceti declaration. Nothing else is shared.

Source independence: changed passages only. 4 passages were compared with 2 sources: Douady–Hubbard p. 295, and the docstring of the cited Tau Ceti declaration. Nothing is shared beyond the formula `2 deg − 2` and standard names. The largest share of locators is McMullen's course notes, about 14 of 40, which could not be read. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layer 5 proves Sullivan's no-wandering-domains theorem (Sullivan 1985). Layer 4 proves the straightening theorem of Douady and Hubbard (1985), on which renormalization theory rests. The Herman-ring bound of §5.4 is a weak form of Shishikura (1987), Theorem 3. This rests on the README's sources and on the Douady–Hubbard text read.

Scope: mainstream mathematics — the change adds no section, target or source. Sullivan, Ann. of Math. 122 (1985), and McMullen–Sullivan, Adv. Math. 135 (1998), confirmed through Crossref; Douady–Hubbard, Ann. Sci. ÉNS (4) 18 (1985), read on Numdam. No cited author is the pull request's author.

## Not verifiable

- McMullen, *Riemann Surfaces, Dynamics and Geometry*, §5.10 (locator of 3.2): the author-page URLs are refused, and the Harvard notes that are cached are a different course (Math 213b).
- McMullen–Sullivan, §6 (locator of 3.2): Adv. Math. (Elsevier), paywalled.

Automatic checks set aside as false positives: the check that a pull request edits nothing outside the roadmap folder under review, which keeps other roadmaps from being changed without a review, counted as outside edits the eighteen changed files of the fifteen other roadmap folders when I ran the checks on this folder alone; the pull request names those folders as its own, and each has a review of its own.

## Source issues

- none

## For the human reviewers

- Not tested: McMullen's course notes carry the largest share of locators (about 14 of 40) and have no legal copy that the sources service reads. The changed passages cite none of them.
