# Review of EulerSystemsAndKolyvaginSystems (pull request #4458 at 14ff4c5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `2f85327`, all in `README.md`: §4.10's Hom-vanishing branch no longer asks for absolute irreducibility, and §8.41 gains code spans. The repaired branch is correct as it stands: the irreducibility in `Hyp(K,T)(ii)` is what its argument uses. Accepted, with no finding; one small correction (the description does not say that this pull request adds the Conventions paragraph and the §4.10 branch) and two format notes, none blocking. One licence point and one untested source are left for the human reviewers, as before.

## C01 — The description does not say that the pull request adds the Conventions paragraph and the §4.10 Hom-vanishing branch

The description's only words on §4.10 are "EulerSystemsAndKolyvaginSystems §4.10 no longer adds unnecessary absolute irreducibility to its Hom-vanishing alternative", and it names §§8.40–8.41 as what this roadmap gains. A reader takes the alternative to be text already on `main`. It is not: against `main` this pull request adds the Conventions paragraph "Alternative proof hypotheses" (line 33) and, in §4.10 (lines 2875–2877), the whole Hom-vanishing branch with its Checks, a simultaneous-selection statement at every prime including `p=2`.

Text that would be right: "EulerSystemsAndKolyvaginSystems also gains a Conventions paragraph keeping the Rubin and Mazur–Rubin hypothesis branches apart, and in §4.10 a Hom-vanishing alternative to `p>2` for the simultaneous selection (under `Hyp(K,T)`, any prime); no dyadic Selmer bound follows from it."

## N01 — Two formulas of §8.41's Checks are still outside code spans

In the Checks of §8.41 (line 5775), "χ=0" and "(X)" remain bare beside `χ=1` and `Λ/(X)` in the same sentence.

## N02 — Untouched text: §1.12 (line 989), a reference by label

"the counterexample in arbitrary-subquotient counterexample" still points at nothing a reader can find. The change does not touch it.

## Previous findings

The previous review had no finding (R-numbered); its small correction and format notes are accounted for here.

- C01 — repaired: "under `Hyp(K,T)` for any prime, including `p=2`, when `Hom_(𝔽_p[G_K])(T/𝔭T,T^*[𝔭])=0`"; the later "use residual irreducibility" is `Hyp(K,T)(ii)` (line 2634). No new problem.
- N01 — partly repaired: §8.41 now has `(H.0)–(H.5)`, `H̃²(ℤ[1/S],𝐓;Δ⁺)`, `T⁺=T`, `χ=1` in code spans; "χ=0" and "(X)" stay bare; written again as N01.
- N02 — not repaired (untouched text): "excluded by the counterexample in arbitrary-subquotient counterexample", line 989; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.10 branch without absolute irreducibility: restriction of `T/𝔭T` to `𝔽_p` is isotypic | `T̄` simple over `k`, `S` a simple `𝔽_p[G_K]`-submodule | `Σ_{λ∈k^×} λS` is `k[G_K]`-stable, nonzero, so equals `T̄`; `T̄ ≅ S^a`, dual `≅ S′^b`; Hom-vanishing ⇔ `S ≇ S′` | true | none |
| Same, on a representation irreducible but not absolutely irreducible | `G=C₅ ⊂ 𝔽₁₆^×` on `𝔽₁₆` as a plane over `k=𝔽₄`, `p=2` | `5 ∤ 3`: irreducible over `𝔽₄`, splits over `𝔽₁₆`; over `𝔽₂` simple of dimension 4 (order of 2 mod 5); isotypic, `a=1` | hypothesis (ii) suffices | none |
| Same instance against the Hom-vanishing hypothesis | dual of the above, character `ζ⁻¹=ζ⁴` | `ζ⁴` is in the `𝔽₂`-Frobenius orbit `{ζ,ζ²,ζ⁴,ζ³}`: `S ≅ S′`, Hom `≠ 0`, branch not applicable; agrees with Check 3 | consistent | none |
| §4.10 branch: joint image is the product | images `A ⊆ W_M`, `B ⊆ W_M^*`, Goursat on `J ⊆ A×B` | `J` is the graph of `A/A′ ≅ B/B′`; factors of `A` all `S`, of `B` all `S′`; `S≇S′` ⇒ quotient 0, `J=A×B` | true | none |
| §8.41 Checks (now in code spans): `χ` for rank four | two `−1` eigenvectors of complex conjugation | `rank(T⁺)=3`: `3−2=1`; `rank(T⁺)=2`: `2−2=0` | true | none |
| §8.41 Checks: local image `Λ/(X)` against `Λ/(ϖ,X)` | `Λ=O[[X]]` | `char Λ/(X)=(X)`; `(ϖ,X)` has height two, quotient finite length at no height-one prime: characteristic ideal `Λ` | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `2f85327`.

- Source locators checked against the text: 0 new; the diff changes no locator. The seeded sample's fifteen targets lie outside the changed passages (§§4.10, 8.41) and are not cited by them.
- Sections of this README resolved for the changed sentences: §1.12 `(H.0)–(H.5)`, `(H.4a)` (line 948); `Hyp(K,T)` (i)–(ii) (line 2634); Conventions paragraph (line 33); §§8.40, 4.20 present with the subjects assumed.
- Cross-roadmap citations: the change adds none. No id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id.
- Record: no layer or item removed, retitled or renumbered against the merge base (`e13c39f`); headings added by the pull request: 8.40, 8.41 and the `klz17` reference entry.
- Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Automatic checks at this head: all pass. Against `main` the pull request changes no file outside the four folders it owns.
- Elaboration of `Suggested.lean` (unchanged): two warnings, both `declaration uses sorry` (102:8, 120:8). No Lean statement is changed; the selection lemma is not statable at the pins and nothing is stated in its place.
- Title and description against the head: "§4.10 no longer adds unnecessary absolute irreducibility" and "No dyadic Euler-system Selmer bound is asserted" hold (§4.17(a) keeps `p>2`); one omission, C01.

Overlap check: read HeegnerPointEulerSystems, SelmerIwasawaCohomology, EulerSystemsCyclotomicMainConjecture (and ModularIwasawaMainConjecturesPartII by search), as in the previous review; nothing shared. Four open pull requests conflict with this one in other roadmaps' folders only, not in this one.

Source independence: changed passages only; 1 passage with changed wording (the §4.10 branch sentence, a deletion of five words) and code-span edits in §8.41 compared with klz17 §12.3: nothing shared. Rubin, Euler Systems, the source with the largest share of locators, is not legally readable here. Arrangement not compared (no layer added, removed or reordered).

Research link: Sections 8.40–8.41 are the Greenberg-condition refinement of Mazur–Rubin (2004) proved in Kings–Loeffler–Zerbes (2017), §12, which those authors use for their Rankin–Selberg Iwasawa divisibility and Bloch–Kato vanishing (their Theorems 11.4.3, 11.6.4). Rests on klz17, read, and the README's References.

## Not verifiable

- Rubin, Euler Systems, Chapter V, Lemmas 2.1 and 2.3: the sources service finds no legal copy (the host the README links is in no licence class). The §4.10 branch was checked by computation, not against the text.
- Mazur–Rubin 2004 (the memoir), §3.5 and Proposition 3.6.1: paywalled, and the copy the README links is on a third party's page; `(H.4a)` was checked against §1.12 of this README only.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, §§1.12, 4.20, 8.5, 8.18, 8.19 (text already on `main`): the Mazur–Rubin "Kolyvagin systems" links point to a copy on a third party's institutional page, not an author's page or the publisher.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators and the one §4.10 cites, could not be read legally (its linked host is unclassified); the §4.10 branch was verified by computation, not against the text.
