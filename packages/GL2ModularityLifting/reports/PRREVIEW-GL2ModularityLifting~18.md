# Review of GL2ModularityLifting (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of six changed lines since `dee488e`, all of them the needs lines of §§5.5, 7.1 and 7.2, where the citations of AlgebraicModularFormsAndSerreWeights now use that roadmap's layer numbers (Layers 2, 5, 7) in place of its older identifiers (R15.2, R15.5, R15.6); the change arrived with the merge of `main` and alters no statement. Each rewritten citation resolves to the layer it names and that layer states what the section uses. There are no findings and no small corrections; one format note, not blocking. Nothing is left for a human to decide beyond the two deferred findings already on record.

## N01 — In the needs lines of §§7.1 and 7.2 the quoted title belongs to a section, not to the layer cited

The needs lines of §7.1 (line 1742) and §7.2 (line 1764) read "AlgebraicModularFormsAndSerreWeights Layer 7, “S-type and modularity predicates”". Layer 7 of that roadmap is titled "Residual modularity and the classical target"; "S-type and modularity predicates" is its §7.5, which is what the two propositions use and what the Conventions and the supplier contracts of this README already cite. "AlgebraicModularFormsAndSerreWeights §7.5, “S-type and modularity predicates”" would match the heading.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- none: the previous report, of `dee488e`, raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.1 odd-prime lifting proposition (needs line changed): residual irreducibility over `ℚ(√p*)`, with `TauCeti.Multiquadratic.oddPrimeDiscriminant` | `p = 3, 5, 7`; junk input `p = 2` | pinned definition: `p` if `p % 4 = 1`, else `−p`: gives −3, 5, −7; `ℚ(√−3) = ℚ(ζ₃)` as the Check says; `p = 2` gives −2, excluded since the proposition takes p odd | agree | none |
| §7.2 dyadic proposition (needs line changed): oddness of the lift kept apart from the residual image | `det ρ(c) = −1` reduced mod 2 | −1 ≡ +1 in characteristic 2; supplier §7.5 says the same ("determinant condition for complex conjugation is automatic"), so S-type there is irreducibility alone at 2 | agree | none |
| §5.5 (needs line changed): lift of the Katz form through Layer 2 surjectivity and Layer 5 Deligne–Serre | `k(ρ̄) = 2`, `p ≥ 5`, `E[p]` irreducible; `k(ρ̄) = p + 1`; supplier's test curve 11a1 at 3 and 5 | weight 2 ≥ 2 so the reduction is onto at `N ≥ 5`; (α) weight `p+1`, (β) weight 2 Steinberg; supplier §7.5: 11a1 at 3 is S-type, at 5 reducible (rational 5-isogeny), so not S-type | agree | none |

The rows for the untouched statements stand as in the previous review, of `dee488e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.5 | AlgebraicModularFormsAndSerreWeights Layer 7, “Residual modularity and the classical target” | yes, under that title | yes: §7.5 defines S-type, `ArisesFrom` and `IsModular` with the integral-model and primitive-associate comparisons §5.5 uses | changed this round |
| §5.5 | AlgebraicModularFormsAndSerreWeights Layer 2, “Integral q-expansion and coherent Hecke theory” | yes, under that title | yes: §§2.8–2.12 give the integral cusp lattice, its reduction image and coherent Hecke on torsion cohomology | changed this round |
| §5.5 | AlgebraicModularFormsAndSerreWeights Layer 5, “Deligne–Serre eigenvalue lifting” | yes, under that title | yes: §5.10 is the lifting lemma, §5.14 the controlled eigenform lifting that the route names | changed this round |
| §5.5 | SerreWeightAndLevelOptimisation §§3.7, 4.2, 4.7, 6.6–6.11 | yes: 3.7 Edixhoven's weight optimisation, 4.2 stripping coefficient-prime powers from the level, 4.7 weight two at level Nℓ, 6.6–6.11 the KW optimisation units | yes, as read in the earlier reviews; headings unchanged | untouched citation |
| §5.5 | GL2AutomorphicRepresentationsAndTransfer §§R17.4.1–R17.4.11, R17.6.19 | yes: R17.4.1 to R17.4.11 (base change), R17.6.19 (transfer interface for potential modularity) | yes | untouched citation |
| §§7.1, 7.2 | AlgebraicModularFormsAndSerreWeights Layer 7, “S-type and modularity predicates” | Layer 7 yes; the quoted title is that of its §7.5 | yes: §7.5 states the residual modularity predicate both propositions assume | changed this round; N01 |
| §§7.1, 7.2 | LocalGaloisDeformationRings §3.1 | yes: p-adic Hodge types and Galois types | yes: the de Rham weights `{0, k−1}` | untouched citation |
| §§7.1, 7.2 | AutomorphicGaloisRepresentations §§4.5–4.7, 4.9 | yes: the coefficient-prime comparison theorems and the KW local forms | yes | untouched citation |
| §§7.1, 7.2 | ArithmeticGaloisRepresentations §§1.5–1.9 | yes: descent from `ℚ̄_ℓ`, lattices, semisimplification, Brauer–Nesbitt, reduction | yes | untouched citation |

- Changed passages: three needs lines (§§5.5, 7.1, 7.2); no statement, Check, locator or Lean declaration changed. The same passages are identical to the README on `main`, whose merge brought them.
- Cross-roadmap citations resolved: 9 rows above, each against the cited README at this head; the three other mentions of "Layer R15.x" (Conventions, §5.5 prose, Layer 5 dependencies, supplier contracts) still resolve, since AlgebraicModularFormsAndSerreWeights keeps a sentence in its Scope naming R15.1–R15.6 as Layers 1–7.
- Library declaration opened at the pin: `TauCeti.Multiquadratic.oddPrimeDiscriminant` (TauCeti/NumberTheory/Multiquadratic/Prime/Discriminant/Basic.lean), the one the changed line of §7.1 names; present, with the body quoted in the table.
- Seeded sample: none of the fifteen targets falls in a changed passage; no source locator was added or changed.
- Pull request text: the title's count of 47 and the sentences on this folder (the `gap:totally-real-weight-two-lifting` citation of §5.19, the table row for §§5.19–5.22, the "Notes for review" bullet, the shared-folder line) were read in the live description; the change touches none of what they describe, and the description already says that the tree-wide renumbering of citations is on `main`, which is merged into this pull request.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The worker's automatic checks all pass on this head. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else.
- Files changed outside the folder since `dee488e` (repository scripts and issue templates) come from the merge of `main`; the pull request's own change against its merge base touches nothing outside the roadmap folders it names.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII as in the previous review; nothing shared, the change being three citation rewrites. The one other open pull request that changes this folder merges cleanly with this one, and the description's shared-folder line names it.

Source independence: changed passages only: 3 needs lines compared, which cite no source and share no wording with one; no layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §5.20) is an author DVI file that the sources service cannot read; nothing read this round rests on it.
- The description's counts for folders other than this one were not recounted here; they belong to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none
