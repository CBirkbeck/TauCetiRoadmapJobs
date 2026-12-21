# Review of ClassicalSerreModularity (pull request #7280 at 4ba3c23)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `dea87c1`, together with the pull request's title and description. The previous small correction is repaired correctly: the route over `ℚ` of `I.1/residually-reducible-ordinary-lifting` now points to the roadmap's own abelian-tower construction, and "Corrections to the sources" records the departure from Skinner–Wiles §4.6, whose obstruction computation agrees with ArithmeticGaloisDuality §R02.4.6. The title and description match the head for this folder. No findings; one small correction and one format note, both in text the change did not touch, neither blocking; nothing is left for a human to decide.

## C01 — Four `*Needs:*` lists name another roadmap's layers after a bare name, in a form the section reader can misread

On a `*Needs:*` line the content repository's tools keep an id listed after the first only when it carries a sign of its own or is clearly the cited roadmap's; a list after a bare name loses those ids as soon as this roadmap has a section of the same number, and the supplier edge then disappears without a warning. Today no section here carries such a number and the section check resolves all four, so nothing is wrong at this head; the form is the risk.

The lists are "HilbertModularVarietiesAndShimuraCurves H1, §§H6.2–H6.5 and H6.9" (line 293), "GlobalGaloisDeformations R04.3 and R04.6" (line 358) and "AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3 and AG2.6" (lines 603 and 615). In the suppliers on main, H1, R04.3, R04.6, AG2.0, AG2.3 and AG2.6 are layers. The forms that are read as meant: "HilbertModularVarietiesAndShimuraCurves Layer H1 and HilbertModularVarietiesAndShimuraCurves §§H6.2–H6.5 and H6.9", "GlobalGaloisDeformations Layers R04.3 and R04.6", "AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6".

## N01 — The need on ArithmeticGaloisDuality §R02.4.6 could name the unit used

§R02.4.6 holds the all-place Sha duality, Grunwald–Wang with its exact dyadic obstruction, and character roots; the construction uses only the Grunwald–Wang unit, including its order-`2n` alternative. The supplier cites that unit by title ("§R02.4.6 *Grunwald–Wang with its exact dyadic obstruction*"); the same form on the `*Needs:*` line of `I.1/residually-reducible-ordinary-lifting` (line 336) would take an implementer straight to it. Carried from the previous review.

## Previous findings

The previous review, of `dea87c1`, had no finding (no R01). Its other remarks:

- C01 — repaired: line 333 now reads "as the abelian-tower construction below prescribes", and line 650 adds the bullet on [SW99] §4.6, p. 76 under "Corrections to the sources". The repair introduces no new problem.
- N01 — not taken up: the `*Needs:*` line still cites §R02.4.6 whole; repeated above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| New bullet, line 650: unramified `θ` of `ℚ₂^×` of order `n`, `8 | n`, has obstruction `θ(2^{n/2}) = −1` | `F = ℚ` in §R02.4.6: `s = 2` (`η₂ = 0 ∈ ℚ`, `η₃ = √2 ∉ ℚ`), `S_ℚ = {2}`, `a = (2+0)^{n/2}`; `n = 8` | `θ(2) = ζ_n` primitive; `θ(2)^{n/2} = −1`; `n = 8`: `θ(16) = ζ₈⁴ = −1`; special case needs `v₂(n) > 2`, i.e. `8 | n` | true | none |
| Same bullet: no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert | `n = 8`; `n = 4` as control | `n = 8`: inert gives local character unramified of order 8, obstruction `−1`, so no global character of order 8 (supplier's "if and only if"); `n = 4`: `v₂(n) = 2 = s`, not special, exists (`ℚ(ζ₅)`, 2 inert) | true; the bound 8 is sharp | none |
| Same bullet: locator [SW99] §4.6, p. 76 | source at the locator | `SW99` lines 2519–2530: running head 76; `E = F·E′`, `E′` real cyclic, sufficiently divisible degree, `p` split, `q ≠ p` below `Σ` inert | correct | none |
| Same bullet: the replacement keeps `E/F` permissible and gives `χ|D_w = 1` | `q` unramified in `E′`; `χ(Frob_q)` of order 4, residue degree 8 against 2 | `I_w = I_v`; `χ(Frob_q)⁸ = 1`, `χ(Frob_q)² = −1` | holds; divisibility needed | none |
| Route over `ℚ`, line 333: `F′/ℚ` totally real with soluble Galois closure | `F = ℚ` in (b): `L_n/E_n` abelian `p`-extension over `E_n` abelian over `ℚ` | closure of `L` over `ℚ` soluble, not abelian in general; matches (a)(i) and [SW99] p. 76 condition (i) | the new wording is the true one ("abelian" was not) | none |
| Headline theorems of `Suggested.lean` (unchanged; cited by the changed text's layer) | elaboration at the pins | `sorry` warnings at lines 81 and 120 only | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `dea87c1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `I.1/residually-reducible-ordinary-lifting` | ArithmeticGaloisDuality §R02.4.6 | main, "Grunwald–Wang with its exact dyadic obstruction" | yes: existence iff the obstruction is `1`, order `2n` otherwise; read again this round | also cited by the new bullet of "Corrections to the sources" |
| `I.1/residually-reducible-ordinary-lifting` | `GL2AutomorphicRepresentationsAndTransfer:R17.4` | main, Layer R17.4 "Cyclic, solvable and cubic base change" | yes, as in the previous review; heading confirmed | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | main: 1.5, 4.10, 4.11, 4.12 | yes, as in the previous review; headings confirmed | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3 | main: 2.7a, 4.1, 6.0, 6.3 | yes, as in the previous review; headings confirmed | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | ClassFieldTheory Layer 13 | main, "norm theorems and class fields" | yes, as in the previous review | unchanged |

- Source locators checked against the text: 1 ([SW99] §4.6, p. 76, printed page read from the running head). No target of the seeded sample falls in the changed passages.
- Supplier sections opened on main: ArithmeticGaloisDuality §R02.4.6 (statement read in full); headings of the four other citations of the changed section confirmed. The layer headings H1, R04.3, R04.6, AG2.0, AG2.3, AG2.6 confirmed for C01.
- Merge base against head: 11 changed lines in the README, no heading, layer, id or Lean declaration removed, retitled or added.
- Dependency check: `depcheck: 56 roadmaps, 211 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: two `sorry` warnings, no other message; the file is unchanged, so no padding probe or binder check was needed.
- Fingerprint record: the six units of this folder are recorded `editorial`. For `I.1` the theorem over `ℚ` and results (a), (b) are word for word the base's; only the route, the construction's choice of `E′` and the `*Needs:*` line changed. The other five change only through the split of Layer I's Dependencies paragraph. The kind is right for each.
- Pull request text: the title, the table row and the bullet on this roadmap agree with the head (the construction now asks for unramifiedness with sufficiently divisible residue degree); no section is removed or renumbered, no Lean declaration changes, and ArithmeticGaloisDuality was already a supplier of Layer I, so no supplier is added. Nothing outside roadmap folders changes except the fingerprint record. `metadata.toml`: `math.NT`, `core = true`.
- Overlap facts: no cited id dropped by an open pull request; of the two open pull requests that also change this folder, one merges cleanly with this head and the other conflicts only in other folders; the description's shared-folders paragraph names both.

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, GL2ModularityLifting; nothing shared by the change. The abelian-tower construction is owned here; Grunwald–Wang is owned by ArithmeticGaloisDuality §R02.4.6 and cited.

Source independence: 2 changed passages compared with 1 source (the new bullet and the reworded route against [SW99] §4.6, p. 76), none shared; largest share [KW-II], 20 of 121 locators (count of an earlier review, text unchanged); contents not compared, since the diff adds, removes or reorders no layer; changed passages only.

Research link: Layer I states the Skinner–Wiles ordinary lifting theorems (1999), with the abelian-tower construction their proof uses, and Khare–Wintenberger's lifting inputs, which with SerreModularityByCompatibleSystems give Khare–Wintenberger's proof of Serre's conjecture (2009); rests on the README summary and [SW99] §4.6.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam with its printed pages; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Not verifiable

- The counts of the description's table for this roadmap (1 blocking, 3 small) refer to a reading this review cannot see; the one blocking correction it describes is the one at this head.
- The venues of [KW-I] and [KW-II] were taken from the README, not opened; the changed passages do not cite them.

Automatic checks set aside as false positives: the citation scan's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (line 484); that roadmap's README maps R15.1–R15.5 to its Layers 1–5, so the id resolves.

## Source issues

- **Error** in SW99 at proof of Theorem A, §4.6, p. 76: the source says one may take `E′` real cyclic over `ℚ` of sufficiently divisible degree with `p` split completely and every prime `q ≠ p` below `Σ` inert; it should be unramified at those `q` with sufficiently divisible residue degree, since no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert (Grunwald–Wang); affects the proof.

## For the human reviewers

- none
