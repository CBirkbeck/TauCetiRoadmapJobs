# Review of PadicPeriodRings (pull request #7907 at 021968c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `24c1923`. The two changed passages (the public-carrier paragraph of §5.2 and the closing paragraph of §5.7) were recomputed, checked against the pinned Tau Ceti, the sources and the sibling folder of the same pull request, and hold; no layer, section, statement or Lean declaration is removed. Accepted; three small corrections and no format note, none blocking: two untouched passages that the change leaves out of step with it, and one remark on untouched text. Nothing is left for a human to decide.

## C01 — After the change, §5.2 and §7.5 still name the generator-dependent pinned declarations as carriers and as maps, under the name the change reserves for the canonical ring

The new paragraph of §5.2 (line 533) says "The only public carriers for these three rings are `TauCeti.Perfectoid.AMax`, `BMaxPlus` and `BMax` as defined above" and that generator-dependent constructions are exposed "only through presentation theorems … not as separate definitions". It also drops the sentence that attributed the names of that paragraph to revision f98bd9c as presentation APIs. Two untouched passages now read against it. The sentence of §5.2 that follows (line 539) asks to use `TauCeti.Perfectoid.toAMaxPre`, `toAMax`, `toBMaxPlus`, `frobeniusToACris` and `frobeniusToBCrisPlus` "for the corresponding maps"; at the pin the first is a map into `AMaxPre p ε`, a separate generator-dependent definition, and the others have `AMax p ε` and `BMaxPlus p ε` as domain or codomain (`TauCeti/RingTheory/Perfectoid/AMax/ACris.lean`). The route of §7.5 (line 917) takes "the Tau Ceti carriers `TauCeti.Perfectoid.AMax p ε` and `TauCeti.Perfectoid.BMaxPlus p ε`" as `A_max` and `B_max^+`. So one name, `TauCeti.Perfectoid.AMax`, denotes the ideal-based ring in line 533 and the ring with parameter `ε` in line 917, and an implementer cannot tell whether `AMaxPre` and the `ε`-indexed rings survive as definitions.

No stated result changes: the presentation equivalence for `ξ=xi p ε` identifies the two rings compatibly with Frobenius, which is all that §7.5 uses. It would be enough to say in line 539 that these five maps are those of revision f98bd9c on the principal presentation and are to be restated on the canonical carriers through the presentation equivalence, and in line 917 that `AMax p ε` is the presentation of revision f98bd9c of the canonical `A_max` for `ξ=xi p ε`.

## C02 — The pointer of §5.5 to PadicHodgeTheory §0.5 is no longer true for every `K` of §5.5

§5.5 is stated for every `K` with perfect residue field, and its untouched sentence (lines 628–629) says of a logarithm on all of `K̄ˣ`: "PadicHodgeTheory §0.5 constructs that full extension and compares it with this formula." At this head PadicHodgeTheory §0.5 extends the principal-unit logarithm to `λ` on all units, and expresses `λ_st` through it, only when `k` is algebraic over `𝔽_p`; the change updates the parallel sentence of §5.7 to say so and leaves this one. A reader of §5.5 with, say, `k` the perfection of `𝔽_p(T)` is sent to a construction that is not there.

Add the same qualifier ("for `k` algebraic over `𝔽_p`") to the sentence of §5.5. If the pointer is meant to stay general, the construction exists in the cited source: Brinon–Conrad define `λ` on `R^× = k̄^× × (1+m_R)`, trivial on `k̄^×`, for every perfect `k` (text following Lemma 9.2.2, pp. 137–138), the factor `k̄^×` being canonical for `C=C_K` through `W(k̄)⊆O_{C_K}`; that would be a change to PadicHodgeTheory §0.5 and to the new sentence of §5.7 together.

## C03 — Untouched text: the source line of §7.3 (`TauCetiRoadmap/PadicPeriodRings/README.md`, line 849) asks for Frobenius injectivity, which the route of §7.3 does not use

The line ends "Use §7.2 for comparison-map injectivity and §5.3 (Brinon, Theorem 1) for Frobenius injectivity", while the `*Needs:*` line of §7.3 lists "§§5.2, 5.4–5.5, 6.1–6.2, 7.1–7.2" and the converse route applies `φ⊗1` to an equality and then uses injectivity of `B_cris⊗V→B_max⊗V` and of the comparison map only. This was raised in the earlier review of this folder and is in text this pull request does not touch: it is for a separate pull request (drop the clause, or add §5.3 to the needs if the criterion is to be read through `D_cris(V) ≃ D_max(V)`).

## Previous findings

- C01 of the earlier review (the surplus clause in the source line of §7.3): not repaired; it lies in untouched text the change does not affect, and is C03 above.
- N01 of the earlier review ("by equality of invariants under a surjection" in §7.2): repaired; the phrase is gone and the text says the fixed scalar fields remain `K₀` and `K`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.2 | (no other roadmap on its `*Needs:*` line: §§3.1–3.3, 5.1 and Mathlib) | — | — | line unchanged |
| 5.7 | PerfectoidSpaces §P1.6 | yes, on main: "functoriality of tilting" | yes | line unchanged |
| 5.7 | PerfectoidSpaces §§P1.16–P1.18 | yes, on main: primitive elements of degree one; `θ` is Mathlib's `fontaineTheta`; the primitive kernel | yes | line unchanged |
| 5.2 (prose, consumer) | ShortGRH/CrystallineRepresentationsAndKisinModules §1.3 | yes, on main | yes: it takes the generator-independent `A_max`, `B_max⁺`, `B_max` and the presentations for chosen `ξ`, `ε` | not a need |
| 5.7 (prose, consumer) | PadicHodgeTheory §0.5 at this head | yes | yes: `λ` on all units for `k` algebraic over `𝔽_p`, with Galois and de Rham properties | not a need |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.2: `A[I/p]=A[ξ/p]` for every generator `ξ` of `I=ker θ` | `x=aξ`; `ξ'=uξ`, `u` a unit; `ξ=[p^♭]−p` against `Σ_{j<p}[ε^{1/p}]^j`; `p=2`, `ξ=1+[ε^{1/2}]`; `p∈I`? | `x/p=a(ξ/p)`; `ξ'/p=u(ξ/p)`; both generate `ker θ`; `θ(p)=p≠0`, so `p∉I` | holds | none |
| §5.2: only public carriers `AMax`, `BMaxPlus`, `BMax`; generator constructions as presentation theorems | pin: `AMaxPre (ε : S)`, `AMax (ε : S)`, `BMaxPlus (ε : S)` in `Perfectoid/AMax.lean`; `BMax` | pinned three take `ε`; `BMax` absent at the pin; `xi` in `Perfectoid/Cyclotomic/Period/Basic.lean` | consistent as a requirement; names collide with lines 539, 917 | C01 |
| §5.2 against its source | Colmez 1998, §III.2 | source: `ω` may be replaced by any generator of `A_inf∩ker θ` in `A_max`, `A_cris` | supported | none |
| §5.7 new sentence: `λ` kills prime-to-`p` roots of unity when `k_C` algebraic over `𝔽_p` | `k_C=𝔽̄_p`, unit `y=ζx`, `ζ` of order `m`, `x∈1+m`; `p=2`; `k_C` the perfection of `𝔽_p(T)` | `m⁻¹log[y^m]=m⁻¹log[x^m]=log[x]`; `m` odd, same; a lift of `T` is not torsion, so the recipe gives nothing: restriction needed for this recipe | holds as stated | none |
| §5.7: "apply to every `C`" | bullets of §5.7 | each is stated "for every such `C`", no base field | holds | none |
| §7.5 item 1 route (C01 touches it) | `AMax p ε` against canonical `A_max`, `ξ=xi p ε` | presentation equivalence commutes with `φ`; `(B_max^+)^{φ=1}` unchanged, `=ℚ_p` | holds | C01 wording |
| §5.5 pointer (C02) | `k` finite; `k` perfection of `𝔽_p(T)` | first: PadicHodgeTheory §0.5 gives `λ_st`; second: not given at this head | pointer partly false | C02 |

- Source locators checked against the text: 2 (Colmez98 lines 1236–1244; Brinon–Conrad lines 5765–5804, printed pp. 137–138). The changed passages add no locator.
- Library declarations opened at the pin: `TauCeti.Perfectoid.AMaxPre`, `AMax`, `BMaxPlus` (`TauCeti/RingTheory/Perfectoid/AMax.lean`), `toAMaxPre`, `toAMax`, `toBMaxPlus`, `frobeniusToACris`, `frobeniusToBCrisPlus` (`TauCeti/RingTheory/Perfectoid/AMax/ACris.lean`), `xi`.
- Cross-roadmap citations resolved: 5 (table above).
- Record: 8 layers at the merge base and at the head; no heading, item or Lean declaration removed. The sentences the change deletes in §5.2 were instructions on naming, replaced by the two new ones; every statement of the paragraph is kept.
- Fingerprint kinds: §5.2 `strengthened` (the paragraph now forbids separate generator-dependent definitions: requires more) and §5.7 `editorial` (the paragraph changed is a pointer to a consumer; hypotheses, conclusions and needs of §5.7 are as on main): both correct, and the recorded digests are those of this head.
- Dependency check: `depcheck: 96 roadmaps, 417 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 24c1923d74b6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, nothing else; the file is unchanged by the pull request, so no signature or padding probe was repeated. The automatic checks all passed; no change outside the two folders and the record files the pull request owns; `metadata.toml` has `core = true`.
- Pull request text: title and both bullets agree with the head (canonical carriers and presentation theorems in §5.2; principal-unit input for every perfect residue field, all-units extension for residue fields algebraic over `𝔽_p`). Seeded sample: none of its targets lies in the changed passages; §5.5 is touched only through the pointer of C02. Downstream use: not repeated (a review of a change; no statement altered).
- Filed text: none found.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The canonical `A_max`, `B_max⁺`, `B_max` and the principal-unit logarithm are owned here; PadicHodgeTheory §0.5 (this pull request) and CrystallineRepresentationsAndKisinModules §1.3 cite them and own only the all-units extension and the chosen-generator use; nothing else shared.

Source independence: changed passages only; 2 passages compared with 2 sources (Colmez98, Brinon–Conrad), none shared. Largest share Brinon–Conrad, 26 citing lines. No layer added, removed or reordered, so contents not compared.

Research link: Layers 5–7 are the period rings and admissibility predicates of Fontaine (1994) and Colmez (1998, 2002); the changed paragraphs fix the generator-independent form of `A_max` (Colmez 1998, §III.2) and the unit logarithm of Brinon–Conrad §9.2, used by PadicHodgeTheory and ShortGRH/CrystallineRepresentationsAndKisinModules. Rests on the README and the texts read.

Scope: mainstream mathematics — the change adds no section, target or source; the passages it rewords rest on Fontaine, Le corps des périodes p-adiques (Astérisque 223, 1994; venue read on the Numdam cover sheet) and Colmez, Théorie d'Iwasawa des représentations de de Rham d'un corps local (Annals of Mathematics 148, 1998; read in the author-posted copy, venue not re-read).

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's targets and the source lines outside the two changed paragraphs were not re-read: a review of the change, and none of them lies in or depends on the changed text.

## Source issues

- none

## For the human reviewers

- none
