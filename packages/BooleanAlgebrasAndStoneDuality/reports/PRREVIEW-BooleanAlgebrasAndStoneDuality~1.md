# Review of BooleanAlgebrasAndStoneDuality (pull request #3399 at 964b18b)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the Boolean Stone duality of 1.1, 1.2, 2.1 and 2.3 is also stated, on another carrier, by Layer 7 of the open roadmap HypercompletenessAndCoherence, and this README neither cites that layer nor says how its statements differ, so the object has two owners. The mathematics itself held up: all ten targets, their routes and every Check were recomputed at the degenerate cases and every source locator was read at its place. There are two small corrections and two format notes, none blocking; which of the two open roadmaps owns the Boolean duality is left for the human reviewers.

## R01 (P2) — Boolean Stone duality (1.1, 1.2, 2.1, 2.3) is also planned by HypercompletenessAndCoherence Layer 7, which the Scope section does not mention

Two open roadmaps would each have the library prove that the spectrum of a Boolean algebra is Hausdorff, that every Stone space is such a spectrum, and that continuous maps of spectra are induced by unique homomorphisms, once on `PrimeSpectrum (AsBoolRing B)` and once on a structure of prime order ideals, with nothing connecting the two. An implementer of either cannot tell which statement is the library's.

HypercompletenessAndCoherence (pull request #2270, a new roadmap) has `## Layer 7: Stone duality` in `TauCetiRoadmap/InfinityCategoryTheory/HypercompletenessAndCoherence/README.md`. Its §7.3.3 (line 1772) states that a bounded distributive lattice is complemented exactly when its spectrum is Hausdorff (`LatticeSpectrum.t2Space_iff_complementedLattice`), which contains 1.1 for Boolean algebras. Its §7.4.1, level 3 (line 1803), states that the spectrum functor from the opposite of Boolean algebras is fully faithful with essential image the Stone spaces; `Suggested.lean` there has `exists_homeomorph_latticeSpectrum_of_isTopologicalBasis_isClopen` (line 127, the content of 1.2) and `continuous_iff_existsUnique_boundedLatticeHom` (line 136, the content of 2.1), and together they are 2.3. Its carrier `LatticeSpectrum Λ` is the set of prime order ideals with the topology of basic opens; by the fourth bullet of the Conventions here (line 58) these are exactly the points of `PrimeSpectrum (AsBoolRing B)`. The Scope section (lines 433–457) discusses Mathlib, Forcing, AnalyticStacks 2.10 and CantorSetAndCompactMetricSpaces, and the pull request description's "Builds on" list is the same; neither names this layer.

The smallest change is one more entry in Scope and ownership, of the kind already written for AnalyticStacks 2.10: name HypercompletenessAndCoherence §7.3.3 and §7.4.1 (level 3), and say in a clause how 1.1, 1.2, 2.1 and 2.3 differ (Mathlib's ring spectrum, on which `PrimeSpectrum.isIdempotentElemEquivClopens`, lying over and Gleason's theorem are available; ring homomorphisms in two universes; the equivalence stated for a functor on `Profinite` and `BoolAlg`). The alternative is to cite that layer for 1.1, 1.2 and 2.1 and keep here the transfer along `p ↦ p` between the two spectra, with 2.2, 2.3 and Layers 3–4; that makes #2270 a supplier. Either way the description's "Builds on" list should name the layer. A sentence saying that the two spectra are homeomorphic by the identity on ideals would let either roadmap use the other's results.

## C01 — The locator for 2.1 states the correspondence in the opposite direction

In 2.1 (line 153) the claim "every continuous map equals `PrimeSpectrum.comap h` for exactly one `h`" is cited to [GvG] Cor. 3.43, p. 73. That corollary says that every homomorphism of Boolean algebras is `h_f` for a unique continuous `f` (GvG line 3060); the assignment of a homomorphism to a continuous map, which is the direction of 2.1, is the paragraph before it (GvG lines 3056–3059). The two together give the bijection, so the statement is supported; the citation would be exact as "[GvG] Cor. 3.43 with the construction of `h_f` preceding it, p. 73".

## C02 — Sikorski's theorem in 3.2 is stated only for test algebras `C` in the universe of `B`

A user with a complete `B : Type u` and a subalgebra of some `C : Type v` cannot apply `complete_iff_forall_extension`, although the extension exists: transport `C` and `B` to `Type (max u v)` by `ULift`, where completeness and the Stone space are unchanged. The README explains the restriction by the single universe of Mathlib's `CompactT2.Projective` (line 280; the definition quantifies `{Y Z : Type u}`), which is a property of the route, not of the theorem. The equivalence as stated is true and may stay; the forward direction would be worth stating as well for `C` in an arbitrary universe, in the README or as a second signature.

## N01 — The name `nonempty_homeomorph_cantor_iff` denotes two theorems in 4.2

Target 4.2 is named `nonempty_homeomorph_cantor_iff` (line 355) and its *Needs:* line cites "CantorSetAndCompactMetricSpaces 2.1 `nonempty_homeomorph_cantor_iff`" (line 377), Brouwer's theorem. The namespaces differ, so nothing clashes, but a reader searching the name finds both. A distinct name for 4.2, or the supplier's name written with its roadmap prefix, would remove the ambiguity.

## N02 — "by back and forth as in [MW] §4" (line 396)

[MW] presents its proof of Thm. 4.1 as a replacement for back and forth, by a generic filter from the Rasiowa–Sikorski lemma (MW lines 361–385), and the README's second route does the same with `Order.sequenceOfCofinals`. "By the Rasiowa–Sikorski argument of [MW] §4" would describe both.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `t2Space_primeSpectrum` | zero ring; `P({1..n})`; `ℤ` (non-Boolean) | spectrum empty; `n` primes `{a : i ∉ a}`, `D({i})` one point, discrete; `Spec ℤ` generic point in every nonempty open | holds; hypothesis needed |
| 1.2 `exists_homeomorph_primeSpectrum_clopens` | `X = ∅`; finite discrete; `ℕ ∪ {∞₁,∞₂}` | `Clopens ∅` trivial, spectrum empty; `p_x = {U : x ∉ U}` prime; non-Hausdorff example has `p_{∞₁} = p_{∞₂}` | holds; T2 needed |
| 2.1 `existsUnique_comap_eq` | `S = 0`; `R = 0, S ≠ 0`; universes `u ≠ v` | both sides empty, unique `h`; no `f` exists (empty target); statement has `R : Type u`, `S : Type v` | holds |
| 2.2 `injective_iff_surjective_comap` | `P(m) → P(n)`, `m, n ∈ {0..3}`; `R → 0`; 2 ↪ 4 | `Σ mⁿ = 60` with `0⁰ = 1`; `R → 0`: not injective / comap from ∅ not surjective, surjective / injective; inclusion: dual 2 points → 1 | holds, both parts both directions |
| 2.3 `clopensFunctor_isEquivalence` | empty space; point ↪ two points | `Clopens ∅` = one-element object of `BoolAlg`; `clopensComap` = 4-element → 2-element evaluation | holds; contravariance as stated |
| 3.1 `complete_iff_extremallyDisconnected` | finite `B`; finite–cofinite algebra; `S = ∅` | discrete finite space; evens have no lub, closure of even points = evens ∪ {∞} not open; lub of ∅ is ⊥ | holds |
| 3.2 `complete_iff_forall_extension` | `B` trivial; `B = 2`; `B` finite–cofinite, `C = P(ℕ)` | constant map extends; ultrafilter extension; forced `g(evens)` = evens ∉ `B` | holds for `C : Type u` (C02) |
| 4.1 `existsUnique_hom_coordClopen` | `S = ∅`; `S = Fin n`, `n ≤ 3`; `B` trivial | one point, 2-element algebra; sizes `2, 4, 16, 256 = 2^(2ⁿ)`; `Spec B = ∅`, constant `g` | holds |
| 4.2 `nonempty_homeomorph_cantor_iff` | trivial `B`; finite–cofinite; `P(ℕ)`; `Clopens (ℕ → Bool)` | spectrum empty, RHS fails at `Nontrivial`; isolated points / atoms; uncountable, atomic; countable, cylinder inside cylinder gives `⊥ < b < U` | holds both directions |
| 4.3 `nonempty_orderIso_of_atomless` | trivial algebra; 2 vs 4 elements; `Clopens (ℝ → Bool)` | atomless, countable, not nontrivial; atoms present; continuum many coordinate sets | holds; each hypothesis needed |
| `clopensComap`, `clopensFunctor`, `coordClopen` | real bodies | preimage, `U ↦ f⁻¹U`; `{x : x s = true}` clopen by `continuous_apply` | determine their objects |
| Representation (Conventions) | order on idempotents | `e ≤ f ↔ e * f = e` holds by `Iff.rfl` at the pin | as stated |

- Source locators checked against the text: 15 of 15 (GvG 11, MW 3, RW 1); pages and numbers agree (Prop. 3.28 p. 66, Prop. 3.36 and Def. 3.38 p. 72, Def. 3.40–Thm. 3.44 p. 73, Ex. 3.45 p. 74, Cor. 4.12 p. 86; MW Thm. 4.1 p. 8; RW §1 p. 1).
- Library declarations opened at the pin: 31 names by `#check` on a scratch file, all found; `CompactT2.Projective` printed (single universe); the instance for Hausdorff prespectral spaces at `Mathlib/Topology/Spectral/Prespectral.lean:55`; `PrimeSpectrum.isIdempotentElemEquivClopens` at `Mathlib/RingTheory/Spectrum/Prime/Topology.lean:1402`.
- Cross-roadmap citations resolved: 3 (AnalyticStacks 2.10 on main, `Suggested.lean` lines 206–229; Forcing Layer 2 on main, README line 144; CantorSetAndCompactMetricSpaces 2.1 at its open head, `Suggested.lean` line 48, same five conditions).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a scratch copy: 0 of 10 theorems close; no other error. All ten headline theorems are stated; `#check @name` types compared with the README, no binder lost.
- Automatic checks: all passed, including the targeted build. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Pinned Mathlib and Tau Ceti searched by object (Boolean rings and prime spectra, `BoolAlg` with `Profinite`, Sikorski, atomless, free Boolean algebra): no target already proved.

Overlap check: read HypercompletenessAndCoherence (open), CantorSetAndCompactMetricSpaces (open), SorgenfreyLineAndClassicalCounterexamples (open), Forcing and AnalyticStacks (main); Boolean Stone duality is shared with HypercompletenessAndCoherence Layer 7, owner unsettled (R01); Brouwer's theorem: CantorSetAndCompactMetricSpaces; Boolean completions: Forcing; spectral Stone duality: AnalyticStacks 2.10.

Source independence: 9 passages compared with 3 sources, none shared; largest share GvG, 11 of 15 locators; contents compared with GvG: independent (Layers 1–2 draw jointly on §3.2–3.3, Layer 3 has no GvG locator, Layer 4 uses one corollary of §4.1).

Research link: Layers 1–2 are the Boolean case of the duality theory of Gehrke–van Gool (2023, Ch. 3–4); Layer 3 serves the complete Boolean algebras of Forcing and the extremally disconnected spaces of condensed mathematics in AnalyticStacks; rests on the README overview and GvG.

## Not verifiable

- The four public Lean developments credited in the Prior formalization paragraph (commits, declaration names, licences): the repositories were not opened.
- Koppelberg–Monk–Bonnet 1989, Cor. 5.16, to which GvG line 3578 refers for 4.3: not read; the README does not cite it.

## Source issues

- **Misprint** in MW at proof of Lemma 4.4, p. 8: the source says the second case is that `h(x)` meets the join of the images of the atoms below `u`, repeating the first case; it should be that `h(x)` meets the join of the chosen proper parts `ŷ`; affects nothing.

## For the human reviewers

- Ownership: HypercompletenessAndCoherence Layer 7 (open, #2270) and this roadmap (Layers 1–2) both plan Boolean Stone duality, on different carriers; which owns it, or whether both keep a variant with a comparison, is to be decided (R01).
- Licence: the arXiv copy of GvG carries a notice "not for … use in derivative works" (GvG line 3031); the README cites it by locator in its own words.
- Scope: the only locator for 4.3 is MW, an arXiv preprint based on a bachelor thesis (MW lines 17–20); the theorem is classical (GvG line 3577 gives a textbook reference).
- Licence: the Prior formalization paragraph names StoneDualityInLean as having no licence file (README line 471); the Lean statements here use Mathlib's `PrimeSpectrum`, a carrier the README says none of the four developments uses; not compared against the repositories.
