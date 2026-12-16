# Review of AdicSpacesPartIII (pull request #4629 at fba72bb)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 72 changed lines since `72435ad`. It checks the new §R2.15 (its six clauses, route, Needs line and three Checks), the consumer line and the reference line it adds, against Scholze–Weinstein §2.2, the pinned Tau Ceti and the consuming sections of DiamondsAndVStacksPartII. The mathematics of R2.15 is correct, and both findings of the previous review are repaired. One finding remains: clauses (i)–(iii) and half of (v) are already theorems of the pinned Tau Ceti (Wedhorn's retraction of `Spa(A, A)` onto its trivial points and the specialization map of an adic spectrum), which R2.15 neither cites nor builds on. There are two small corrections and no format note; nothing is left for the human reviewers to decide.

## R01 (P2) — R2.15 sets as targets, under new names, the retraction `Spa(A, A) → Spf A` that the pinned Tau Ceti already proves

An implementer who takes R2.15 would rebuild, as *AdicRing.spaSpecialization* and its two companions, a map the library has, and DiamondsAndVStacksPartII would cite a roadmap target for facts it can use today. The section says "Prove: (i) `sp(x)` is an open prime ideal of `A` … (ii) … `sp⁻¹(D(g))` is the rational subset `R(1/g)` … (iii) … `ι` is a homeomorphism of `Spf A` onto the subspace of points with trivial value group" (README.md, §R2.15, lines 8317–8325). Its Needs line cites two lemmas from neighbouring files of the library, but not the files that hold the statement.

At the pinned Tau Ceti, for any commutative ring `A` with a topology (no adic or finiteness hypothesis):

- `TauCeti.ValuationSpectrum.spaTrivialRetraction : spa ⊤ → spaTrivial ⊤` and `mem_supp_spaTrivialRetraction_iff` (`TauCeti/AlgebraicGeometry/AdicSpace/Spa/Trivial.lean`) give the trivial valuation with support `{a : |a(x)| < 1}`. This is (i) together with the map `ι ∘ sp`.
- `continuous_spaTrivialRetraction` (same file) proves continuity through the preimage formula `R({1}/s)`. This is (ii). `TauCeti.ValuationSpectrum.specialization_preimage_basicOpen` and `continuous_specialization` (`Spa/Specialization.lean`) give the same for every plus ring.
- `spaTrivialHomeomorph : FormalScheme.Spf.carrier A ≃ₜ spaTrivial Aplus` and `spaTrivialRetraction_coe` (same file) are the homeomorphism `ι` of `Spf A` onto the trivial points and `sp ∘ ι = id`. This is (iii) except for its last clause.
- `specialization_spaComap` (`Spa/Specialization.lean`) is the naturality of `sp` in (v).

Composing them gives a continuous `sp : spa ⊤ → FormalScheme.Spf.carrier A` with `a ∈ sp(x) ↔ ¬(1 ≤ |a(x)|)` and `sp(ι(𝔭)) = 𝔭`. I elaborated this as a four-line term from the four declarations above, with no `sorry`.

The smallest repair keeps the section and its id. State `sp` and `ι` as Tau Ceti's `spaTrivialRetraction` and `spaTrivialHomeomorph` (read through each other), cite the declarations above in the statement and the Needs line, and drop the three suggested names that duplicate them. The targets are then what the pin lacks: that every `x` specializes to `ι(sp(x))` (the last clause of (iii)), clause (iv), the `ι` half of (v), and clause (vi). The Checks stand as they are.

## C01 — The description still describes R2.15 as the pre-adic functor of an earlier head

The description says "AdicSpacesPartIII gains R2.15 (formal schemes of finite ideal type over ℤ_p as pre-adic spaces, after GLE Proposition 4.16 and SW13 Proposition 2.2.1), cited by D9.7 and D11.4". At this head R2.15 is the specialization of `Spa(A, A)` onto `Spf A` for an adic ring of finite ideal type, with no base ring, no functor and no claim of full faithfulness, and it cites only SW13 §2.2. A sentence that would be right: "AdicSpacesPartIII gains R2.15 (the specialization of `Spa(A, A)` onto `Spf A` for an adic ring of finite ideal type and its section by trivial valuations, with the rational localization at `{|g| = 1}`; SW13 §2.2), cited by D9.7 and D11.4."

## C02 — The consumer still cites R2.15 under its former slug and for a statement it no longer makes

The consumer line added here, "DiamondsAndVStacksPartII D9.7 and D11.4 use R2.15 (*finite-ideal-spa-specialization*)" (line 12008), is true of the Needs lines of D9.7 and D11.4. But D9.7 in DiamondsAndVStacksPartII/README.md (line 762) reads "the fully faithful pre-adic comparison t is AdicSpacesPartIII R2.15 (*finite-ideal-pre-adic-comparison*)", and its supplier contract (line 1828) describes R2.15 as a fully faithful functor over `ℤ_p` glued along `{|g| = 1}`. R2.15 at this head is affine and states neither a functor nor full faithfulness, so a reader following the citation finds no such statement. Nothing changes in this folder: the two passages of DiamondsAndVStacksPartII are reworded to what R2.15 states, or the gluing they need is stated there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15 (i): `sp(x)` open prime | `x ∈ Spa(A, A)`; `A = O_C`; `A = 𝔽_p` | all values ≤ 1, so `{<1}` is closed under sums and `A`-multiples, complement multiplicative; contains `I` (topologically nilpotent); `O_C`: `𝔪_C` for both points | holds; at the pin | R01 |
| R2.15 (ii): `sp⁻¹(D(g)) = R(1/g)` | `g = 1`; `g = 0`; `g = T` in `ℤ_p⟨T⟩`; `g = T` in `ℤ_p⟦T⟧` | whole space ↔ `D(1)`; ∅ ↔ ∅; `{|T| = 1}` ↔ `D(T)`; ∅ ↔ ∅ (`T ∈ √I`) | holds; at the pin | R01 |
| R2.15 (iii): `ι`, `sp ∘ ι = id`, `x ⤳ ι(sp x)` | `O_C`: `η`, `s`; rational `R(T/s)` containing `ι(sp x)` | `ι(𝔪_C) = s`; `s ∉ sp(x)` gives `|s(x)| = 1 ≥ |t(x)|`, so `x ∈ R(T/s)`: `η ⤳ s` | holds; first two clauses at the pin | R01 |
| R2.15 (iv): `(A, A)⟨1/g⟩ = (A_{g}, A_{g})` | `ℤ_p⟨T⟩`, `g = T`; `g ∈ √I` | ring of definition `A[1/g]`, plus ring `A[1/g]` whole; completion `ℤ_p⟨T, T⁻¹⟩`; `A_{g} = 0` ↔ `R(1/g) = ∅`; `D(g) ⊆ D(f)` iff `g ∈ √(fA + I)` | holds | none |
| R2.15 (v): naturality | `φ : ℤ_p → O_C`; `φ = id` | `{b : |φ(b)(x)| < 1} = φ⁻¹(sp x)`: `η ↦ (p)`-centred point, `sp = (p) = φ⁻¹(𝔪_C)`; trivial valuation of `𝔭` pulls back to that of `φ⁻¹(𝔭)` | holds; `sp` half at the pin | R01 |
| R2.15 (vi): agreement with R2.3 | noetherian `A = ℤ_p⟨T⟩` | R2.3: `t(Spf A) = Spa(A, A)`, `π_X(x) = {a : |a(x)| < 1}`, `ι_X` by trivial valuations: same formulas | holds | none |
| Check 1: `Spa(O_C, O_C)` | valuation rings of `C` over `O_C`; support `𝔪_C` | `O_C` gives `η`; `C` gives a trivial valuation with support `0`, not open, so not continuous; `k_C`: trivial only. 2 points; `C′` over `ℂ((t))`: `p` a unit | holds | none |
| Check 2: `ℤ_p⟨T⟩`, `ℤ_p⟦T⟧` | integrality of `T⁻¹` over `ℤ_p⟨T⟩` | equation times `Tⁿ`: `1 ∈ T·A`, but `T ↦ 0` sends it to `1 = 0`; `ℤ_p⟦T⟧`: only open prime `(p, T) ∋ T`, `A_{T} = 0` | holds | none |
| Check 3: `Spa(𝔽_p, 𝔽_p)` | discrete field | one prime `0`, open; valuations ≤ 1 on a field are trivial: 1 point each side | holds | none |
| Degenerate: `A = 0` | zero ring | `Spf 0 = ∅`, `Spa(0, 0) = ∅`, `sp` and `ι` empty maps | holds | none |
| Pinned retraction against (i)–(iii) | any topologised ring `A` | composite of `spaTrivialHomeomorph.symm` and `spaTrivialRetraction`: continuous, `a ∈ sp x ↔ ¬(1 ≤ᵥ a)`, `sp(ι p) = p`; elaborates without `sorry` | duplicate | R01 |
| Reference line [SW13] | arXiv stamp | v2, 13 Apr 2013 (SW13 line 5) | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1 *completed-localization* | yes (line 242) | yes: `A_{g}`, restriction maps for `g ∈ √(fA + I)`, comparison with `A⟨1/f⟩` | |
| R2.15 | AdicSpacesPartIII §F0.2 *formal-spectrum* | yes (line 377) | yes: open primes `V(I)`, `D(f) ≅ Spf A_{f}`, `Spf φ` | |
| R2.15 | AdicSpacesPartIII §R2.3 *noetherian-formal-scheme-as-adic-space* | yes (line 4004) | yes: `t(Spf A) = Spa(A, A)`, affine formula for `π_X`, `ι_X` | |
| R2.15 | Tau Ceti `IsAdicRing`, `ValuationSpectrum.spa`, `rationalSubset`, `trivialSection_mem_spa_iff`, `trivialSection_mem_rationalSubset_iff`, `spaComap`, `AdicRing.CompletedAway.completionLocEquiv` | yes, all seven at the pin | yes | the retraction itself is not cited (R01) |

- Previous findings: R01 (full faithfulness into `TauCeti.PreAdicSpace`) repaired, the section claims no functor: "with no noetherian hypothesis and no base ring". R02 (base narrowed to `ℤ_p`) repaired, same sentence; the instance `O_{C′}` over `ℂ((t))` is now Check 1. C01 (Needs line) repaired: the gluing and morphism inputs are no longer used, `rationalSubset` is listed. N01 repaired at line 12008.
- Source locators checked against the text: 1. SW13 §2.2 and the proof of Proposition 2.2.1, printed p. 15 (SW13 lines 551–577): the setting over `O_K` with `ϖ ∈ I`, the trivial points as `Spf A`, the continuous map `x ↦ x̄` and the specialization `x ⤳ x̄`. The locator is the one the consumer's README gives. None of the seeded sample's targets lies in the changed or affected text.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 16, in `AdicSpace/Spa/Trivial.lean`, `Spa/Specialization.lean`, `Spa/Basic.lean`, `Spa/RationalSubset/Basic.lean`, `Spa/Comap.lean`, `ValuationSpectrum/Basic.lean`, `FormalScheme/Spf/Carrier.lean`, `RingTheory/AdicRing/Basic.lean` and `RingTheory/AdicRing/CompletedAway/RationalLocalization.lean`. Eleven were elaborated with `#check`.
- Cross-roadmap passages resolved at this head: DiamondsAndVStacksPartII D9.7 (statement and Needs), D11.4 (Needs), Layer D9 and D11 Dependencies, and its supplier contract for this roadmap.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared. The object of R2.15 is stated in no roadmap on main or open head other than this pull request; its owner at the pin is Tau Ceti (R01). The other open pull request that changes this README merges cleanly with this one.
- Supplier order: `depcheck: 35 roadmaps, 133 edges, 0 problem(s)`. R2.15 cites only this roadmap and Tau Ceti.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` gives `sorry` warnings and nothing else. The change touches no Lean declaration. The automatic checks all passed.
- Record and placement: no layer, section or item of the README at `72435ad` is removed, renumbered or retitled; the diff is 72 insertions. R2.15 stands at the end of Layer R2, after R2.14 and before the layer's Examples, under the next free id, with no record line and no gap. The two added list lines are true and carry no statement.

Source independence: changed passages only. 6 passages (the statement of R2.15, its source sentence, its proof sketch and three Checks) compared with 1 source, SW13 §2.2 (p. 15); none shared. Largest share of the change's locators: SW13, 1 of 1. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is the specialization map in Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, §2.2), the input for the kimberlites of formal schemes in DiamondsAndVStacksPartII. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud, Kiehl 1967, Köpf's GAGA). Rests on the README summary and References.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
