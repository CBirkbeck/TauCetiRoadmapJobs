# Review of BooleanAlgebrasAndStoneDuality (pull request #3399 at d66c543)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the 59 changed lines introduce no new defect. The Scope section now names HypercompletenessAndCoherence Layer 7, relates the two spectra by the identity on prime ideals and says how the statements differ; the new statement of Sikorski's extension for a test algebra in any universe is true, its `ULift` route is sound, and it does not follow in one step from the single-universe equivalence. There is one small correction and no format note; which of the two open roadmaps' carriers the library takes for Boolean Stone duality remains for the human reviewers.

## C01 — "which that roadmap does not state" is stronger than what HypercompletenessAndCoherence §7.4.1 says

A reader of the last clause of the new Scope paragraph (`TauCetiRoadmap/BooleanAlgebrasAndStoneDuality/README.md`, line 490) would conclude that the other roadmap has no categorical form of the Boolean duality. Its §7.4.1, item 3 (README line 1803 at its head) states in prose that `Spec` is a fully faithful functor from the opposite of Boolean algebras to topological spaces with essential image the Stone spaces; what it lacks is a declaration of that as an equivalence of Mathlib's `Profinite` and `BoolAlg` (its two Lean declarations for level 3 are the pointwise parts, as line 477 here correctly says).

The clause would be exact as: "2.3 states the equivalence for a functor between Mathlib's `Profinite` and `BoolAlg`; that roadmap states full faithfulness and the essential image in prose and declares the two pointwise parts."

## Previous findings

- R01 — repaired: "Related open roadmap. HypercompletenessAndCoherence (in InfinityCategoryTheory), Layer 7, plans Stone duality for bounded distributive lattices on its own carrier `LatticeSpectrum Λ` … `p ↦ p` is a homeomorphism … The statements here differ as follows" (lines 473–490); the description's "Builds on" names the layer. One clause is imprecise (C01).
- C01 (2.1 locator) — repaired: "([GvG] Cor. 3.43 with the construction of `h_f` preceding it, p. 73, …)" (line 153); read again at GvG lines 3056–3062.
- C02 (universe of the test algebra in 3.2) — repaired: `exists_extension_of_complete` is stated in the README (lines 286–288) with a route (lines 304–310) and in `Suggested.lean` (line 111) with `B : Type u`, `C : Type v`.
- N01 (one name for two theorems) — repaired: 4.2 is now `nonempty_homeomorph_primeSpectrum_cantor_iff` in both files; the supplier keeps `nonempty_homeomorph_cantor_iff` (lines 393, 558).
- N02 ("back and forth as in [MW] §4") — repaired: "by the Rasiowa–Sikorski argument of [MW] §4" (lines 412–413); MW line 361 opens the proof of Thm. 4.1 that way.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.2 `exists_extension_of_complete` (new) | `B` one-element; `C` one-element, `B` nontrivial; `B = 2`, `C : Type v`; `u = v` | constant `g` is a bounded lattice hom since `⊤ = ⊥` in `B`; no `f` exists (`f ⊤ = f ⊥` forces `⊤ = ⊥`), vacuous; ultrafilter extension; reduces to (⇒) of the equivalence | holds |
| Route of `exists_extension_of_complete` | `ULift.{v} B`, `ULift.{u} C` | both in `Type (max u v)`; for `a ∈ A`: `g a = down (g' (up a)) = down (f' (up a)) = down (up (f a)) = f a` | sound; uses only (⇒) of `complete_iff_forall_extension` |
| One-step probe on the new theorem | `exact (complete_iff_forall_extension B).mp hB C A f`; `simp`; `rfl`; `infer_instance`; `simp_all`; `exact?` | first fails: `C : Type v` where `Type u` is expected; the other five leave the goal open | not padding |
| 4.2 `nonempty_homeomorph_primeSpectrum_cantor_iff` (renamed) | elaborated type before and after | `Nonempty (PrimeSpectrum (AsBoolRing B) ≃ₜ (ℕ → Bool)) ↔ Countable B ∧ Nontrivial B ∧ ∀ a, ¬IsAtom a`, unchanged | name only |
| Scope: `p ↦ p` is a homeomorphism onto `LatticeSpectrum B` | ring primes against prime order ideals; one-element algebra; four-element algebra | `a ⊔ b = a + b + ab`, `a + b ≤ a ⊔ b`, `a ≤ b ↔ a = ab` give the same ideals; both spectra empty; two points `{⊥,a}`, `{⊥,b}` on both sides; same basic opens `{p : x ∉ p}` | holds |
| Scope: 1.1, 1.2, 2.1 against §7.3.3 and §7.4.1 (level 3) | the three declarations at the other head | `T2Space ↔ ComplementedLattice` (Boolean case gives T2); `∃ Λ, Nonempty (X ≃ₜ LatticeSpectrum Λ)` (homeomorphism unnamed); `Continuous f ↔ ∃! g` with `Λ Λ' : Type u` (one universe) | as the paragraph says, except C01 |
| 2.1 locator | GvG lines 3056–3062 | `h_f` is defined from a continuous `f` before the corollary; the corollary gives a unique `f` for each `h` | supports the bijection |

The rows for the untouched statements stand as in the previous review, of `964b18b`.

- Source locators checked against the text: 2 (the changed ones: GvG Cor. 3.43 with the preceding paragraph, p. 73; MW §4, Thm. 4.1, p. 8).
- Library declarations opened at the pin: `Function.Injective.booleanAlgebra` (`Mathlib/Order/BooleanAlgebra/Basic.lean:635`), `CompactT2.ExtremallyDisconnected.projective`, `BooleanSubalgebra.map`, `PrimeSpectrum.continuous_comap` by `#check`; no Boolean algebra instance on `ULift` and no Sikorski extension theorem found in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: HypercompletenessAndCoherence §7.3.2, §7.3.3, §7.4.1 at its open head (README lines 1738, 1780–1785, 1803–1828; `Suggested.lean` lines 57–76, 122–144); CantorSetAndCompactMetricSpaces 2.1 `nonempty_homeomorph_cantor_iff` at its open head (`Suggested.lean` line 48, same five conditions).
- `#check @name` on a scratch copy for the two declarations the change touches; types agree with the README, no binder lost. All eleven theorems are stated in `Suggested.lean`; the module docstring says every headline is statable.
- Elaboration of `TauCetiRoadmap/BooleanAlgebrasAndStoneDuality/Suggested.lean`: eleven `sorry` warnings, nothing else.
- Automatic checks: all passed, run again on this head. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. No file changed outside the folder.
- Pull request title and description read against this head: 11 theorems and 3 definitions, the any-universe extension half, and the HypercompletenessAndCoherence entry are all stated; nothing contradicted.

Overlap check: read HypercompletenessAndCoherence (open), CantorSetAndCompactMetricSpaces (open), Forcing (main); Boolean Stone duality is stated by HypercompletenessAndCoherence Layer 7 on `LatticeSpectrum` and here on `PrimeSpectrum`, as variants whose difference and comparison the Scope section now states (owner of the library's carrier: for the human reviewers); Brouwer's theorem: CantorSetAndCompactMetricSpaces; Boolean completions: Forcing.

Source independence: changed passages only; 2 passages compared with 2 sources (GvG, MW), none shared; largest share GvG, 11 of 15 locators; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 1–2 are the Boolean case of the duality theory of Gehrke–van Gool (2023, Ch. 3–4); Layer 3 serves the complete Boolean algebras of Forcing and the extremally disconnected spaces of condensed mathematics in AnalyticStacks; rests on the README overview and GvG.

## Not verifiable

- The four public Lean developments credited in the Prior formalization paragraph (commits, declaration names, licences): the repositories were not opened; the paragraph is unchanged.

## Source issues

- none

## For the human reviewers

- Ownership: HypercompletenessAndCoherence Layer 7 (open, #2270) and Layers 1–2 here both state Boolean Stone duality, on different carriers; the README (lines 473–490) now gives the comparison. Which carrier the library takes is to be decided.
- Licence: the arXiv copy of GvG carries a notice "not for … use in derivative works"; the README cites it by locator in its own words.
- Scope: the only locator for 4.3 is MW, an arXiv preprint based on a bachelor thesis; the theorem is classical (GvG gives a textbook reference after Cor. 4.12).
- Licence: the Prior formalization paragraph names StoneDualityInLean as having no licence file (README line 507); the Lean statements here use Mathlib's `PrimeSpectrum`; not compared against the repositories.
