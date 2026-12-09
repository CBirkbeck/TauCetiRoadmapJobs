# Review of IntegralIwasawaTheory (pull request #4800 at 9e9b31c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `7de5ab8`: accepted, with no finding, no small correction and no format note. Both earlier small corrections are repaired: §0.2a now proves the duality between the discrete Prüfer p-group and `ℤ_p` itself, by a route whose inputs LocallyCompactAbelianGroups §§1.1 and 1.7 state as targets, and the description gives the order against the other open revision of this README. `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning. Two licence questions and one untested source remain for the human reviewers.

## Previous findings

- C01 — repaired: "Prove that the Pontryagin dual of the discrete Prüfer p-group ℚ_p/ℤ_p is topologically isomorphic to ℤ_p … Apply the directed-union duality of §1.7"; listed as a target in `*Needs:*` and in the supplier contract.
- C02 — repaired: the description says "This PR and #3027 both add a reference at the same location … Whichever PR merges second should retain both entries, with Rubin followed by Schneider."

The previous report had no finding (no R-numbered point) to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2a: dual of cyclic `p⁻ⁿℤ_p/ℤ_p` is `ℤ/pⁿ`, restriction is reduction | `χ(p⁻ⁿ) = e^(2πi·a/pⁿ)`; n = 0; p = 2, n = 2, a = 3 | restriction: `χ(p^(1−n)) = e^(2πi·a/p^(n−1))`, so `a mod p^(n−1)`; n = 0 trivial; `3 ↦ 1 mod 2` | true | none |
| §0.2a: dual of discrete `ℚ_p/ℤ_p` is topologically `ℤ_p` | supplier §1.7 directed-union target with `H n = p⁻ⁿℤ_p/ℤ_p` | `H n` open (discrete group), directed, union everything; dual closed-embeds in `∏ ℤ/pⁿ` with range the compatible families, i.e. `lim ℤ/pⁿ = ℤ_p` with the p-adic topology | true; the input is a stated target, not a Check | none |
| §0.2a: "Biduality gives the converse identification" | `G = ℚ_p/ℤ_p` discrete, hence LCA | dual of `ℤ_p` ≅ bidual of `ℚ_p/ℤ_p` ≅ `ℚ_p/ℤ_p` (supplier §1.1); discrete, as §1.5 predicts for compact `ℤ_p` | true | none |
| §0.2a: dualizing a sum of Prüfer groups gives a product of `ℤ_p` | index set empty, one point, ℕ | trivial; `ℤ_p` by the new target; `ℤ_p^ℕ` by supplier §1.7 (discrete summands, product topology) | true; the gap noted last round is closed | none |
| Supplier contract: §1.7 covers "directed unions and projective limits" | heading and targets of §1.7 on `main` | heading "Products, direct sums, directed unions and projective limits"; three targets on unions and limits | contract matches the supplier | none |

The rows for untouched statements stand as in the previous review, of `7de5ab8`.

- Source locators checked against the text: 0; the change adds or alters no source locator.
- Library declarations opened: none needed; `Suggested.lean` is unchanged since `7de5ab8`. The four flagged `sorry` sites were read in the file.
- Cross-roadmap citations resolved on `main`: LocallyCompactAbelianGroups §1.1, §1.7 (targets and both Prüfer Checks read), §3.2 (second Check read); that roadmap does not cite this one.
- Record: no layer, heading or Lean declaration removed; no file changed outside the three roadmap folders of the pull request.
- Dependency check output: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates; 20 warnings, all `declaration uses sorry`; no `set_option`.
- Sample: none of the seeded targets lies in a changed passage or cites one.
- Pull request text: title and description read against this head; nothing contradicted, and the new target of §0.2a is stated in the description.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared. The general character-group duality stays with LocallyCompactAbelianGroups, which states the Prüfer identification only in Checks; this roadmap now owns that one identification as a target, and no other roadmap read states it as one.

Source independence: changed passages only; 3 passages compared with 1 text (LocallyCompactAbelianGroups §§1.7 and 3.2, a roadmap, not an external source), none shared; the change adds no source locator and adds, removes or reorders no layer, so no arrangement was compared; Ribes–Zalesskii could not be read.

Research link: §§0.2b and 2.7a give the `ℤ_p^d`-towers used in Rubin's Euler-system theorems (EulerSystemsAndKolyvaginSystems §8.1) and the two-variable CM main conjecture (ModularIwasawaMainConjecturesPartII §0.1); the rank formula is Sharifi, Proposition 3.1.13. Rests on the README's consumers section and Sharifi's text.

## Not verifiable

- Ribes–Zalesskii, *Profinite Groups*: no text available; §0.2a's closed-subgroup statement is supported by Kiehlmann's Corollary 1.2 (read last round) and by computation.
- The targets of the seeded sample lie in text the change neither alters nor affects and were not re-read.

Automatic checks set aside as false positives: the four reported uses of `sorry` inside a definition or instance are all proofs of propositions (closedness and openness of the layer subgroup, the layers being abelian Galois and finite-dimensional, both `Prop`-valued classes); no data is admitted.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` `MvZpExtension.finrank_layer` and the structure's fields agree in statement with `finrank_Kn` and `MvZpExtension` of the linked repository `acmepjz/lean-iwasawa` (`Iwasawalib/FieldTheory/ZpExtension/Basic.lean`, Apache 2.0, by the pull request's author) and with Tau Ceti's `ZpExtension`.
- **Licence.** The Rubin reference links the 1999 draft of *Euler Systems* on the Arizona Winter School notes archive (`swc-math.github.io`), a host that is neither the author's page nor the publisher's; the book is published by Princeton University Press.
- **Not tested.** Ribes–Zalesskii, a listed reference for §0.2a's subject, could not be read; wording and arrangement were not compared with it.
