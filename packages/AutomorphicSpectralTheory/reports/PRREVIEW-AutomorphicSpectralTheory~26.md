# Review of AutomorphicSpectralTheory (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of 49 changed lines: all of them are the text of `main` (the ordering of sections whose needs formed a cycle, which moves the unitary and residual-Speh Shintani lift from §7.0b to a new §7.3), merged into the branch with this pull request's own edits intact. No finding. One small correction: the description still lists #4172 and five other pull requests as conflicting with this README in the Layer 4 dependencies, which is no longer so. Two format notes, one carried. Nothing is left for a human to decide beyond the final approval.

## C01 — The description's list of heads that conflict with this README in the Layer 4 dependencies is out of date

"AutomorphicSpectralTheory is also edited by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629, which in the Layer 4 dependencies cite §4.2 for the isometric packet map … where that paragraph names Layer 3 and Layer 1 … each of these heads conflicts with this one in that paragraph". A reader planning the merges is told of six conflicts that do not exist and given the wrong reason for the two that do. #4172 is on `main` and `main` is merged into this head: the paragraph (README line 2634) now carries both `main`'s citations of §§4.2, 3.7, 3.8, 4.3 and 1.10 and this pull request's clause on §§4.21–4.22. Trial merges of this head with the heads of #4186, #4189, #4349, #4355 and #4396 leave this README without conflict (each changes seven other lines of it). #4628 (`f5fdcf5`) and #4629 (`1a9bcd5`) still conflict in that paragraph and nowhere else in this README, but for another reason: they write "AnalyticNumberTheoryPartI §2.1b; and §4.18" for "§2.1b and §4.18" in its last sentence.

Text that would be right, in place of the bullet: "AutomorphicSpectralTheory is also edited by #4628 and #4629, which in the last sentence of the Layer 4 dependencies write 'AnalyticNumberTheoryPartI §2.1b; and §4.18', while this pull request appends to the same paragraph the clause on the Laplacian of §§4.21–4.22; each of the two heads conflicts with this one in that paragraph and nowhere else in that README, and whichever of a pair merges second keeps both edits. #4172, on `main`, rewrote the same paragraph; `main` is merged into this pull request and both edits are kept. #4186, #4189, #4349, #4355 and #4396 change other lines of that README and merge with this head without conflict there." The bullet on #3027 stands: its head (`61d121e`) conflicts with this one in that paragraph only.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged. "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here" (Scope and ownership, line 3809). SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies now say that §1.12 uses §1.11, which the needs line of §1.12 does not list

The sentence that `main` brought in, "The function-field section normalization of §1.12 uses the character torus of §1.11 and the discrete spectrum and discrete pairs of §§4.11–4.12" (line 1413), agrees with §1.12's twist by an unramified character, but the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. It is `main`'s text on both sides; adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `1aad0c0` had no finding.

The other remarks of that review: C01 repaired (the description now says "The two heads conflict in the Layer 4 dependencies, where #3027 inserts a sentence on the polynomial bound …", and lists this README in the bullets on #4628 and #4629; the bullet it gained on the eight other heads is what C01 above now corrects, after #4172 merged). N01 not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer 4 dependencies (line 2634), merged paragraph | this pull request's diff against the old and the new merge base, sorted and compared | identical but for this paragraph; head has "of §4.2 … §3.7 … §3.8 … §4.3 … §1.10" and "; the Laplacian … §§4.21–4.22 … §§5.2, 5.3, 6.2 and 7.1" | both edits kept | none |
| Description: eight heads conflict in that paragraph | trial merges of `4276caa` with eight heads | #4186, #4189, #4349, #4355, #4396: 0 conflicts in this README; #4628, #4629: 1 hunk each, differing at "§2.1b; and §4.18"; #4172 merged | false for six | C01 |
| Description: #3027 conflicts in the Layer 4 dependencies only | trial merge with `61d121e` | 1 hunk, the paragraph; theirs adds the sentence on the polynomial bound; contract rows merge | true | none |
| §7.3 Speh lifting formula | ranks: `δ` of `GL_d(F)`, `δ′` of `GL_(d/r)(E)`; `k=1` | left `dk`; right `r·(d/r)·k=dk`; at `k=1` right side is `δ′×⋯×δ′^(σ^(r−1))=δ_E` | consistent with [BH16] Theorem D(a) | none |
| §7.3 Check, `γ` a `GL₁` character, `k=2` | `γν^(1/2)×γν^(−1/2)` on `GL₂` | length 2: subrepresentation twisted Steinberg (generic), quotient `γ∘det` (dimension 1, no Whittaker functional, unitary) | true | none |
| §7.0b Check, `α=1/2` | `δ=1`, `k=1`: `ν^(1/2)×ν^(−1/2)` | reducible (Steinberg and trivial); for `0<α<1/2` `ν^α×ν^(−α)` irreducible | true; open range needed | none |
| Order §7.0a → §7.0b → §7.0c → §7.3 → §7.1 | internal needs of each | §7.0b: 7.0a, 6.1, 6.2, 6.9, 4.14a; §7.0c: 7.0a–7.0b, Layers 2–4, 6.1–6.18; §7.3: 7.0a–7.0c, 4.14a, 0.48–0.50; §7.1: 7.0a–7.0c, 7.3 | acyclic; §7.0c's text assigns the residual identities to §7.3 | none |
| Layer 1 dependencies sentence (line 1413) | *Needs:* of §1.12; headings of §§1.11, 4.11, 4.12 | §1.12 lists §4.11, §4.12, §1.10a, §1.10b; §1.11 is the character torus, §§4.11–4.12 discrete spectrum and pairs | §1.11 not listed | N02 |

The rows for the untouched statements stand as in the previous review, of `1aad0c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.0a | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes, Layers SR.1–SR.4 | yes: Hecke algebras, induction and Jacquet functors, admissible representations, Satake | needs line as on `main` |
| §7.0a | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.4 | yes | yes: archimedean Whittaker comparisons and parameters, restricted tensor realizations, isobaric sums | |
| §7.0a | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes | yes: local Whittaker uniqueness, used to normalize `A_Π` | |
| §7.0a | AdelicAlgebraicGroups §§0.1–0.3, 2.1–2.3 | yes | yes for measures (§§0.1–0.3), characters, modulus and rational quotients (§§2.1–2.3); restriction of scalars itself is stated in its §1.4 | needs line as on `main`, not changed by this pull request |
| §7.0a | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.7, 3.4–3.5 | yes | yes: admissibility, real induction, Langlands quotients, Fréchet globalization, restricted tensor products, Flath | |
| §7.0b (transfer) | SmoothRepresentationsOfLocalGroups SR.4 | yes, Layer SR.4 | yes: Satake transform and isomorphism, `GLₙ` case in SR.4.3 | |
| §7.0b (transfer) | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes | yes: local Whittaker uniqueness | |
| §7.0b (transfer) | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.1.5 | yes | yes: standard local L-factor; Godement–Jacquet functional equation | |
| §7.0b (transfer) | GL2AutomorphicRepresentationsAndTransfer R17.4.1 | yes | named as a consumer of the unramified rule, not as a supplier | no supply edge |
| §7.0b (classification) | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes, Layers SR.2 and SR.3 | yes: induction, Jacquet functors, admissible representations | on `main`'s text |
| §7.0b (classification) | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes: §2.6 states Speh modules, complementary pairs `0<β<1/2`, product irreducibility, exhaustion, and calls itself sole owner; §2.7 Fréchet realization | |
| §7.0c | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.7.2 | yes | yes: continuation and pole criterion; nonvanishing on the boundary; strong multiplicity one for isobaric sums | |
| §7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | yes: `GLₙ` isobaric sums | |
| §7.1 | ClassFieldTheory §4, Layers 11–12 | yes: Layer 4 (abstract Artin map), Layers 11 and 12 | yes: global Artin reciprocity, norm index, global correspondence | |
| §7.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.7.2 | yes | yes, as for §7.0c | the added item of this needs line is internal (§7.3) |
| §7.1a | AutomorphicLFunctionsAndLocalFactors Layers AL.2–AL.3 | yes | yes: standard factors (AL.2.1), Rankin–Selberg continuation and pole criterion (AL.3.6.1), isobaric sums (AL.R.4, AL.3.7.2) | cited by layer; as on `main` |
| §7.1b | ArithmeticGaloisDuality §§R02.3.0d, R02.4.5a–R02.4.5b, R02.4.6 | yes | yes: Sha kernels, finite-coefficient Poitou–Tate, Grunwald–Wang with its exceptional class, character roots | as on `main` |
| §7.1b | ClassFieldTheory Layers 11–12 | yes | yes: characters and cyclic extensions through the global correspondence | |
| §7.1b | Chebotarev Layer 10 | yes (completed roadmap) | yes: Dirichlet-density Chebotarev | |
| §7.1b, §7.1c | GlobalNumberFields | yes (completed roadmap); no section cited | yes for places and completions (its Layer 0) and finite extensions of adeles (Layer 8); it has no statement on composita or decomposition groups under those words | as on `main`, not changed by this pull request |
| §7.1b, §7.1c | LocalFieldsRamification | yes (completed roadmap); no section cited | yes for `e` and `f` of finite extensions of local fields (its Layer 0); its scope leaves decomposition groups to another roadmap | as on `main`, not changed by this pull request |
| §7.1d | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes: AL.3.6.1, AL.3.6.3, AL.3.7.2 | the change only moves a sentence out of the needs line |
| §7.1d | Chebotarev Layer 10 | yes | yes | |
| §7.3 | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.6–2.7, 3.4–3.5 | yes | yes: admissibility, induction, Langlands quotients; unitary blocks and Fréchet realization; restricted tensor products, Flath | |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.4 | yes | yes: archimedean Whittaker and parameters, restricted tensors, isobaric sums | |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.6.1 | yes | yes: Rankin–Selberg local factor; continuation and pole criterion | |
| §7.3 | ClassFieldTheory Layers 11–12 | yes | yes: global Artin reciprocity, norm index, global correspondence | |
| §7.3 | SmoothRepresentationsOfLocalGroups SR.2–SR.3 | yes | yes | |

- Change since `1aad0c0`: 32 insertions, 17 deletions, all equal to `main`'s change to this README; this pull request's own change against `main` is 113 insertions and 7 deletions as before, 0 headings removed, 0 layers changed, 0 Lean declarations changed. §7.3 is a new id of `main`; no id is dropped.
- Source locators checked: 3, in [BH16] (Theorem D, pp. 14–15, BH16 line 581; Theorem E, pp. 19–20, line 827; §6.7, pp. 37–39, line 1575); each supports §7.3 as written. No seeded target lies in a changed passage except the Layer 1 dependencies sentence on §§1.11–1.12 (row above).
- Cross-roadmap citations resolved: 28 (table above; §7.2 cites no other roadmap). Citations of §7.0b and §7.3 from other folders of the pull request read: CongruenceSpectralGap, EndoscopicTransferAndUnitaryTraceComparison and SmoothRepresentationsOfLocalGroupsPartII cite §7.0b for the unitary classification, which stays there; GL2AutomorphicRepresentationsAndTransfer cites §7.3 for the unitary and residual classes.
- Changes outside the roadmap folders of the pull request: none (51 folders changed against `main`, all named).
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared with the changed text. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. Three open heads conflict with this README, on one paragraph (C01).

Source independence: changed passages only; 3 passages of §7.3 compared with 1 source ([BH16]), none shared beyond the formula of the lift; largest share Yu22, as in the previous review; the change adds a section to Layer 7 and no layer, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request, and its counts: each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
