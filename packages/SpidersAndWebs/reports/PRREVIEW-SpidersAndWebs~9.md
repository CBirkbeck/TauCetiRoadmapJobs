# Review of SpidersAndWebs (pull request #4036 at 2d3fda1)

**Verdict:** accepted

**Summary.** Accepted: the one line changed since the previous review repairs its small correction (the supplier contract now gives the Tau Ceti file that holds the tensor-ideal quotient at the pin), and the pull request's title and description, read against this head, agree with it. There are no findings, no small corrections and no format notes. Two facts are left for the human reviewers, as before.

## Previous findings

- C01 — repaired: the bullet of "From Tau Ceti" now reads "(`CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`)"; at the pin that file declares `MonoidalIdeal`, `MonoidalQuotient`, `toMonoidalQuotient` and both instances on the quotient.

The previous report, of `f69020e`, had no finding and no format note.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.2 explicit description, `tensorIdealSpan_hom_eq` (its carrier `TauCeti.MonoidalIdeal` is in the file the changed line cites) | `S = ∅`; one generator `s : A ⟶ B`; whiskering by `Z` | `∅`: left is the infimum over all tensor ideals, the zero ideal; right is the closure of `∅`, zero. Generator: `s = λ⁻¹ρ⁻¹ ≫ (𝟙 ◁ s ▷ 𝟙) ≫ ρλ`, in the right side. `Z ◁ (a ≫ (W ◁ s ▷ W') ≫ b)` has the same shape with `Z ⊗ W` after associators | true; elaborates | none |
| "From Tau Ceti", tensor-ideal bullet (the changed line) | the path at the pin; the old path | `Quotient/Basic.lean`: structure `MonoidalIdeal`, abbreviations `MonoidalQuotient`, `toMonoidalQuotient`, instances `MonoidalPreadditive`, `MonoidalLinear` all present. `Envelope/Quotient.lean`: absent; the directory holds `Basic.lean` and `FactorThrough.lean` | path right | none |

The rows for the untouched statements stand as in the previous review, of `f69020e`.

- The change: one line of the README (a file path in "From Tau Ceti"); no statement, no source locator, no Lean line. The path now equals the module `Suggested.lean` imports; no other mention of the old path remains in the folder.
- Library declarations opened at the pin: `TauCeti.MonoidalIdeal`, `TauCeti.MonoidalQuotient`, `TauCeti.toMonoidalQuotient` and the `MonoidalPreadditive` and `MonoidalLinear` instances (`CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean`); the six other paths of "From Tau Ceti" exist at the pin.
- Cross-roadmap citations: the seven supplier roadmaps of the supplier contracts (QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity, TemperleyLieb, Foams, DiagrammaticCoherence, PivotalSpherical, TypeAHeckeAlgebras) are all on main; TwoKacMoodyAlgebras is named as an owner outside the roadmap, not as a supplier.
- Pull request text, 13 sentences read against the head: a new roadmap (title, "adds"); `n ≥ 2` and every commutative `ℤ[v, v⁻¹]`-algebra (Summary, §3.3); tilting modules over a field at every `q ∈ kˣ` (Layer 4); Cautis–Kamnitzer–Morrison over `ℂ(q)` and the first fundamental theorem at `q = 1` (§3.3, Specializations); residue fields and Hom ranks (§3.3 route); Sikora–Westbury's diamond lemma for graphs (§7.2); type `C` and `BCD` over `ℚ(v)` (Conventions, Layers 8–9); the `q`-Brauer embeddings (§9.4); Temperley–Lieb as `n = 2` (§2.4). None contradicted; the change of this round alters nothing they describe.
- Elaboration: `Suggested.lean` elaborates against the pins, `sorry` the only warning (four theorems); no `set_option`.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against main the pull request changes nothing outside the roadmap folder.
- Automatic checks on this head: all passed.
- Seeded sample: none of its targets falls in the changed passage (a file path in the supplier contracts).

Overlap check: read TemperleyLieb, QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, EquivariantGlNLinkHomology, TensorProductAlgebrasAndKnotHomology, Foams in the earlier reviews; the change adds no object and no open pull request changes this roadmap or drops an id it cites, so the owners stand: the `n = 2` comparison with tilting modules, QuantumGroupsAtRootsOfUnity 10.2–10.7 (cited); categorified skew Howe duality, TwoKacMoodyAlgebras (named, not a supplier); the raw web syntax, Foams 0.9 (cited); the `SL_n` spiders for `n ≥ 3`, this roadmap.

Source independence: changed passages only; the change is one file path of a library, with no prose and no source locator, so 0 passages were compared; largest share Elias, about 25 of 105 source citations, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again (independent there).

Research link: Layers 2–5 are Cautis–Kamnitzer–Morrison's presentation theorem and skew Howe duality (2014) and Elias's light ladder basis (2015); Layers 6–9 are Tubbenhauer–Vaz–Wedrich (2017), Kuperberg (1996) with Sikora–Westbury (2007), Bodish–Elias–Rose–Tatham (2021) and Sartori–Tubbenhauer (2019). Rests on the README's Summary and References and on the texts read.

## Not verifiable

- Doty 2003, Theorem 4.2; Berenstein–Zwicknagl, Propositions 2.28 and 2.33; Andersen–Stroppel–Tubbenhauer; Robert–Wagner, Theorem 3.30: not opened at their locators (untouched by this change).
- Numbering in the published versions was not compared: the arXiv versions were read in the earlier reviews.

## Source issues

- none

## For the human reviewers

- Scope: the integral presentation theorem of Layer 3 rests on Elias, arXiv:1510.06840, for which the README gives no journal reference; the source calls its proof of Theorem 2.58 a sketch quoting standard facts (README References, Elias entry).
- Licence: the README gives no journal reference for Bodish–Elias–Rose–Tatham, arXiv:2103.14997; both texts were read on arXiv.
