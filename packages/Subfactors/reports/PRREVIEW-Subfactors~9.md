# Review of Subfactors (pull request #8629 at 7f4d15a)
**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has 0 changed lines since the previous review of `7f4d15a`, so this round checked the pull request's title and description against the head and reran the checks. Accepted, with no finding: the description's account of the Subfactors change (§2.7 at the end of Layer 2, the consumer entry, the sentence in the VonNeumannAlgebras contract, the Hiai reference, the fingerprint record) matches the diff line for line. There are two small corrections and no format notes, none blocking, both carried and about text this pull request does not change. One licence question about an existing reference is still left for the human reviewers.

## C01 — Untouched text: README, 2.5: the operator-valued-weight bullets do not say that M and N are arbitrary von Neumann algebras

In 2.5 (the Haagerup bullet and the inverse-weight bullet, lines 365 and 370) neither names its setting, and the Conventions make `N ⊆ M` an inclusion of II₁ factors "unless a statement says otherwise". Section 2.7 applies both to arbitrary inclusions, MathematicalQuantumTheoryDictionary 4.5 applies them to type III factors, and 2.5's own Checks (`ℂ ⊂ M_n(ℂ)`, `D₂ ⊂ M₂(ℂ)`) need the general reading. Adding "for a unital inclusion `N ⊆ M` of arbitrary von Neumann algebras" to 2.5's opening sentence, in a separate pull request, would make it explicit.

## C02 — Untouched text: README, 6.2: a Burns locator attributes the tangle to the wrong definition

Line 1066 reads "the annular tangle `TJ_k^(r)` defined in Burns, Definition 2.2.9 (printed p. 34)". Definition 2.2.9 defines the closure `Φ′_k` and ends on printed page 33; the tangle is introduced in the sentence after it, on page 34. "Introduced after Burns, Definition 2.2.9 (printed p. 34)" would be right, in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `7f4d15a`) had no finding; its two small corrections are accounted for here.

- C01 (setting of 2.5) — not repaired: text this pull request does not change; C01 above.
- C02 (Burns locator) — not repaired: text this pull request does not change; C02 above.

## Verified sound

The diff since `7f4d15a` changes no statement; the rows are for the statements of 2.7 that the pull request's description cites.

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 2.7 inverse weights, `Ind(E₁ ⊗ E₂) = Ind(E₁) Ind(E₂)` | `ℂ ⊂ M₂(ℂ)` twice, `h₁ = diag(1/5, 4/5)`, `h₂ = diag(1/2, 1/2)` | `Tr(h₁⁻¹) = 5 + 5/4 = 25/4`; `Tr(h₂⁻¹) = 4`; `Tr((h₁ ⊗ h₂)⁻¹) = 10 + 10 + 5/2 + 5/2 = 25 = (25/4)·4`; sum would be `41/4` | Pass |
| 2.7 Check, `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)` | `E = id ⊗ tr`, `tr = Tr((1/n)·)` | `Ind(id) = 1`; `Ind(tr) = Tr((1/n)⁻¹·1) = n·n = n²`; product `n²`, the Jones index of `N ⊂ N ⊗ M_n` | Pass |
| Description: "§2.7, at the end of Layer 2" | diff against the merge base | 2.7 inserted after 2.6's Needs line and before Layer 2's `### Examples`; 99 insertions, 0 deletions; one heading added, none removed | Pass |
| Description: V11 contract "now also assumes … (§§11.2 and 11.7)" | added sentence in the V11 bullet; fingerprint record | sentence names `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` (§11.2) and Pedersen–Takesaki (§11.7); record: one unit, `Subfactors.V11`, `strengthened` | Pass |

The rows for the untouched statements stand as in the previous review, of `7f4d15a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | VonNeumannAlgebras §11.2 | yes, on main | yes | heading present on main this round; content as read in the previous review |
| 2.7 | VonNeumannAlgebras §11.3 | yes | yes | as above |
| 2.7 | VonNeumannAlgebras §11.4 | yes | yes | as above |
| 2.7 | VonNeumannAlgebras §11.6 | yes | yes | as above |
| 2.7 | VonNeumannAlgebras §11.7 | yes | yes | as above |

Overlap check: read CategoricalOperatorAlgebras, FactorRigidity and TemperleyLiebOperatorAlgebras; nothing shared, as in the previous review (no change since). The other open pull request that changes this folder merges cleanly with this one.

- Changed passages since `7f4d15a`: none (0 lines); no section, target or source added, and no file changed outside the folder.
- Pull request's text: the title names the new roadmap the pull request adds; the description states that Subfactors is revised by a supplier addition and names all four parts of the 99-line change (§2.7, the consumer entry, the V11 sentence, the Hiai reference); its Validation paragraph names the fingerprint record and its kind correctly. No section is removed or renumbered and no Lean declaration changes, so nothing is left unstated. No sentence about this folder is contradicted by the head.
- Cross-roadmap citations: 5 of 5 section headings found on main (table above); MathematicalQuantumTheoryDictionary at this head cites Subfactors Layer 1 and §§1.2, 2.4, 2.5 and 2.7, as the consumer entry says.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 158 roadmaps, 1033 edges, 0 problem(s)`; section check rerun: `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD block)`; `Suggested.lean` elaborates with exactly two `declaration uses sorry` warnings, lines 67 and 82. No change outside the pull request's four folders and its fingerprint record (the outside diff is empty).
- Fingerprints: one unit changes, the V11 supplier contract, recorded `strengthened`, which is right: the contract assumes two more statements. `metadata.toml` has `core = true`.
- Source locators: none new; no seeded-sample target falls in a changed passage.
- Filed text: none found.

Source independence: changed passages only. 0 passages compared, since no passage changed since `7f4d15a`; Hiai has 5 of the 5 locators of the pull request's change, as in the previous review; the diff adds no layer, so the arrangement was not compared.

Research link: Layer 2's index of expectations serves Jones's index theorem (Jones, Invent. Math. 72, 1983) and Pimsner–Popa's entropy (Ann. Sci. ÉNS 19, 1986). 2.7 supplies the index multiplicativity that MathematicalQuantumTheoryDictionary 4.5 uses for μ-indices of tensor products of conformal nets (Kawahigashi–Longo–Müger). Based on the README and that roadmap's README.

Scope: mainstream mathematics — subfactor theory: Pimsner–Popa, Ann. Sci. ÉNS (4) 19 (1986), read at Numdam; Jones, Invent. Math. 72 (1983), and Popa, Acta Math. 172 (1994), by DOI (paywalled). Added §2.7 rests on Haagerup's composite-weight theorem, J. Funct. Anal. 32 (1979) per Hiai's bibliography; its tensor laws are derived, unsourced.

## Not verifiable

- Kosaki's *Type III factors and index theory* (2.5's locators): the README links a copy on another author's page, which is not a legal place to read it. Not read.
- The published (EMS) numbering of Hiai's notes: only arXiv v1 was read, in an earlier review.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Licence: the README's References link Kosaki's lecture notes at a page of another author (`pages.uoregon.edu/njp/lec-f.pdf`, the Kosaki entry). Whether that copy is a legal source is unsettled, so 2.5's Kosaki locators were not checked.
