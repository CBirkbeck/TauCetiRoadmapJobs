# Review of AdicSpacesPartIII (pull request #4629 at 77fcae4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines of §R2.15 changed since `fba72bb`. The one finding of the previous review is repaired: R2.15 now takes the specialization `sp : Spa(A, A) → Spf A`, its section `ι`, the formula for `sp(x)`, `sp ∘ ι = id`, continuity and the naturality of `sp` from the pinned Tau Ceti, by declarations that all exist and state what the text says, and keeps as targets only what the pin lacks. The description now describes R2.15 as it stands. There is no finding, no small correction and no format note; nothing is left for the human reviewers to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "The specialization `sp : Spa(A, A) → Spf A` and its section `ι` are those of the pinned Tau Ceti"; targets are now (i) `x ⤳ ι(sp(x))`, (ii) the localization, (iii) naturality of `ι`, (iv) R2.3.
- C01 — repaired: the description now reads "for an adic ring of finite ideal type it takes the specialization of `Spa(A, A)` onto `Spf A` and its section by trivial valuations (SW13 §2.2) from the pinned Tau Ceti … it states no functor".
- C02 — not repaired: deferred (D01)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15, `sp` = retraction then `ι⁻¹`; `sp(x) = {a : |a(x)| < 1}` | any topologised ring; `A = O_C`; `A = ℚ_p` (not adic) | composite of the pinned homeomorphism's inverse and retraction elaborates; membership `¬(1 ≤ |a(x)|)`; `O_C`: `𝔪_C` at both points; `ℚ_p`: `Spa = ∅ = Spf` | holds, at the pin | none |
| R2.15, `sp(ι(𝔭)) = 𝔭`, `sp` continuous, `sp⁻¹(D(g)) = R(1/g)` | `g = 1`, `g = 0`, `g = T` in `ℤ_p⟨T⟩` and in `ℤ_p⟦T⟧` | proved from the cited lemmas without `sorry`; whole space ↔ `D(1)`; ∅ ↔ ∅; `{|T| = 1}` ↔ `D(T)`; ∅ ↔ ∅ | holds, at the pin | none |
| R2.15, `sp` agrees with the pinned specialization of `(A, ⊤)` and is natural | `φ : ℤ_p → O_C`, `x = η`; `φ = id` | `a ∈ sp(x) ↔ a ∈ specialization(x)` elaborated; `η ∘ φ` is the `p`-adic valuation, `sp = (p) = φ⁻¹(𝔪_C)` | holds, at the pin | none |
| R2.15 (i): `x ⤳ ι(sp(x))` | `O_C`: `η`, `s`; `ℤ_p`; `𝔽_p` | `ι(sp x) ∈ R(T/s)` gives `s ∉ sp(x)`, `|s(x)| = 1 ≥ |t(x)|`: `η ⤳ s`; `ℤ_p`: neighbourhoods of `s` are the whole space; `𝔽_p`: one point | holds; not at the pin (the pinned specialization lemma is the other one, trivial valuation of the support ⤳ `v`) | none |
| R2.15 (ii): `(A, A)⟨1/g⟩ = (A_{g}, A_{g})` | `ℤ_p⟨T⟩`, `g = T`; `g ∈ √I` | `ℤ_p⟨T, T⁻¹⟩`, plus ring whole; `A_{g} = 0` ↔ `R(1/g) = ∅` | holds | none (text unchanged but renumbered) |
| R2.15 (iii): `ι` natural | `φ : ℤ_p → O_C`, `𝔭 = 𝔪_C` | trivial valuation of `𝔪_C` composed with `φ` has support `(p)`, values in `{0, 1}`: `ι((p))` | holds; no pinned lemma on the pullback of a trivial valuation | none |
| R2.15 (iv): agreement with R2.3 | `A = ℤ_p⟨T⟩` | R2.3: `t(Spf A) = Spa(A, A)`, `π_X(x) = {a : |a(x)| < 1}`, `ι_X` trivial valuations: same | holds | none |
| Proof sketch (i): basis of rational subsets | `A` adic of finite ideal type | the pinned basis theorem asks for a Huber ring; the pin has the instance from `IsAdicRing` | holds | none |
| Degenerate: `A = 0` | zero ring | `Spf 0 = ∅ = Spa(0, 0)`; all maps empty | holds | none |

The rows for the untouched statements stand as in the previous review, of `fba72bb`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1 *completed-localization* | yes (line 242) | yes: `A_{g}`, restriction maps for `g ∈ √(fA + I)` | own roadmap |
| R2.15 | AdicSpacesPartIII §F0.2 *formal-spectrum* | yes (line 377) | yes: open primes, `D(f) ≅ Spf A_{f}`, `Spf φ` | own roadmap |
| R2.15 | AdicSpacesPartIII §R2.3 *noetherian-formal-scheme-as-adic-space* | yes (line 4004) | yes: `t(Spf A) = Spa(A, A)`, `π_X`, `ι_X` | own roadmap |
| R2.15 | Tau Ceti: the 16 declarations of its Needs line | yes, all 16 at the pin | yes | no other roadmap is cited |

- Source locators checked against the text: 1. SW13 §2.2 and the proof of Proposition 2.2.1 (SW13 lines 551–577): the base `O_K` with `ϖ ∈ I`, the trivial points as `Spf A`, the continuous map `x ↦ x̄`, and `x` specializing to `x̄`; this supports "gives `ι`, the continuous map `sp` and (i)". None of the seeded sample's targets lies in the changed text.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 16, all those the Needs line of R2.15 names, in `AdicSpace/Spa/Trivial.lean`, `Spa/Specialization.lean`, `Spa/RationalSubset/Basic.lean`, `Spa/RationalSubset/Basis.lean`, `Spa/Comap.lean`, `Spa/Basic.lean`, `RingTheory/AdicRing/Basic.lean` and `RingTheory/AdicRing/CompletedAway/RationalLocalization.lean`. All 16 elaborate under `#check`; the section variables of the retraction file are a commutative ring with a topology and nothing more, as the text says.
- Probe elaborated against the pin: `sp` defined as the text composes it, with its continuity, `a ∈ sp(x) ↔ ¬(1 ≤ |a(x)|)`, `sp(ι(𝔭)) = 𝔭` and the agreement with the pinned `specialization` on `(A, ⊤)`, each proved in one or two lines from the cited declarations, no `sorry`.
- What the pin lacks, searched by object: no lemma that a point of `Spa(A, A)` specializes to its retraction, none on the pullback of a trivial valuation along a ring map, none identifying the rational localization of `(A, A)` at `1/g` as a Huber pair. Targets (i)–(iii) are not duplicates.
- Cross-roadmap passages resolved at this head: the consumer line of this README (line 12019) and the seven places DiamondsAndVStacksPartII names R2.15; none cites a clause number of R2.15, so the renumbering of its clauses breaks no citation. The two passages of D01 are unchanged.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared. The other open pull request that changes this README merges cleanly with this one.
- Supplier order: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean`: `sorry` warnings only; the change touches no Lean declaration. The automatic checks all passed.
- Record: against the merge base the folder has 83 insertions and no deletion; no layer, section or item is removed or renumbered, and R2.15 keeps its id, heading and slug.

Source independence: changed passages only. 3 passages (the restated statement of R2.15, its source sentence, its proof sketch) compared with 1 source, SW13 §2.2; none shared. Largest share of the change's locators: SW13, 1 of 1. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is the specialization map in Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, §2.2), the input for the kimberlites of formal schemes in DiamondsAndVStacksPartII. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud, Kiehl 1967, Köpf's GAGA). Rests on the README summary and References.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
