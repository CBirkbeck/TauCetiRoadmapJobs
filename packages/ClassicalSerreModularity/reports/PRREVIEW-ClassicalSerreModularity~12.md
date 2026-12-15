# Review of ClassicalSerreModularity (pull request #4629 at c60dbbb)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0c812c7`, so this round reads the pull request's title and description against the head. Accepted: no finding. The entry "ClassicalSerreModularity: R27.1 → 4, R33.1 → 3" is what the head shows, but the description's general sentence on retargeted citations does not hold for this folder as written, and the entry does not say so (one small correction); the small correction on untouched text ([SW01], Lemma 2.2) carries over. No format note; one licence question is left for the human reviewers.

## C01 — The description says that citations naming a single section's object now name that section "except where an entry below says otherwise"; in this folder eight such citations stay layer citations and the entry says nothing

A reader of the description expects every citation of the twist-two vanishing, of the unitary tower or of the Dickson collection to name §R33.1.3, §R33.1.2 or §R27.1.4, and for most other folders the entry lists the layer citations that stay. Here the entry is only "ClassicalSerreModularity: R27.1 → 4, R33.1 → 3", while the general paragraph says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". At this head the change retargets three citations, all of Lemma 8.2, to §R27.1.3 (Conventions, the API of the auxiliary-prime set, Suggested Lean forms). Under Scope and ownership these stay layer citations although each names the object of one section: "the twist-two vanishing … (R33.1)" and "from which R33.1 deduces it" (line 685, §R33.1.3); "R33.1 uses it at `k = 2` for the twist-two vanishing" (line 707, §R33.1.3); "the unitary tower of R33.1" and "R33.1 builds from these the Hecke-valued representation of its unitary tower" (lines 693, 704, 705, §R33.1.2); "R27.1 also collects … Dickson's classification and Khare–Wintenberger's Lemmas 6.1 and 6.2" and "the Dickson–Lemma 6.2 package of R27.1" (lines 684, 714, §R27.1.4).

The layer citations are correct as they stand (a layer citation reaches every section), so the README needs no change. The entry would read: "ClassicalSerreModularity: R27.1 → 4, R33.1 → 3. Its three citations of Lemma 8.2 name §R27.1.3. Its other citations of the two layers stay layer citations, among them those in Scope and ownership that name the object of a single section: the twist-two vanishing of §R33.1.3, the unitary tower of §R33.1.2 and the Dickson collection of §R27.1.4."

## C02 — Untouched text: README, I.1 (`I.1/residually-irreducible-ordinary-lifting`), line 337: [SW01]'s Lemma 2.2 has no printed proof; the bound the sentence attributes to that proof is stated just before the lemma

A reader who opens [SW01] at Lemma 2.2 to see the estimate that fails over CM fields looks for a proof that is not printed. The source states the bound `≤ d/2` on the `ℤ_p`-rank of the part where `Gal(F′/F)` acts non-trivially, citing Waldschmidt, in the paragraph before the lemma, and calls the lemma a simple consequence (`SW01` lines 241–246). The README says "Lemma 2.2, whose printed proof bounds, through Waldschmidt's theorem, the `ℤ_p`-rank". It would read exactly: "Lemma 2.2, which rests on the bound, stated just before it through Waldschmidt's theorem, of the `ℤ_p`-rank …". This pull request does not touch the line, so the repair can go in a separate one.

## Previous findings

- The previous report (of `0c812c7`) had no finding (no R01). Its small correction C01 (line 337, [SW01] Lemma 2.2) is not repaired: the line is unchanged, and it is C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Lemma 8.2 (§R27.1.3), the section the three retargeted citations name | `p = 5`, `q = 409`; `p = 5`, `q = 13` | 409 mod 8, 2, 3 = 1, 1, 1; 409 mod 5 = 4 = −1; 13 mod 8 = 5 | README Checks true; lines 31, 254, 672 name the section that states the lemma |
| `lemma_8_2` and `auxiliaryPrimes` (Lean, unchanged) | junk values of `p - 1`, `q % p` | `p % 4 = 1` with `p` prime forces `p ≥ 5`, so `p − 1 ≥ 4` and `q % p = p − 1` is `q ≡ −1` | equals §R27.1.3; no truncation matters |
| Description, entry for this folder | headings added against the merge base `72435ad` | R27.1: 4 headings (R27.1.1–R27.1.4); R33.1: 3 (R33.1.1–R33.1.3); 17 insertions, 3 deletions; 0 headings or declarations removed | true |
| Description, "Text is moved, not rewritten" | the folder's diff against the merge base | 14 added lines are 7 headings and 7 blank lines; 3 changed lines swap "R27.1" for "§R27.1.3" only | true for this folder |
| Description, sentence on single-section citations | citations of R27.1 and R33.1 outside the two layers | 3 retargeted; 8 naming one section's object stay layer citations (lines 684, 685 twice, 693, 704, 705, 707, 714) | C01 |
| Description, "against `main` it changes 88 READMEs" | files changed against `main` | 88 README files in 88 folders; 99 files in all, the others `Suggested.lean` | true |

The rows of the previous review for untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R33.1.1 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.6 | `main` at 05d124a: §AG2.0.8 (line 508), §AG2.3.1 (1371), §AG2.6.3 (2227), §AG2.6.6 (2291) | yes | resolved again on today's `main`; line numbers moved, sections unchanged in subject |
| §R33.1.3 | AnabelianGeometryAndNonabelianChabauty §7.0 | `main`, line 8379 | yes | rational Tate vanishing |
| §R33.1.3 | ArithmeticGaloisDuality §R02.1.2, §R02.4.4 | `main`, lines 164, 3136 | yes | inverse limits; finiteness and cohomological dimension |

No section changed since `0c812c7`; the other rows of the previous review's table stand.

- Source locators checked against the text: none anew; no passage changed. C02 rests on the reading of [SW01] recorded in the previous review.
- Library declarations opened: none anew; `Suggested.lean` is unchanged (9 declarations, elaborated types read against §I.0 and §R27.1.3).
- Cross-roadmap citations resolved: the 8 section headings above on `main` at 05d124a; the consumer citations of §§R27.1.1–R27.1.4 in SerreModularityByCompatibleSystems (its README lines 174, 181, 399) pair each id with the matching label.
- Record: `main` has not changed the folder since the merge base `72435ad`; no layer or item removed, retitled or renumbered; seven headings added.
- Dependency check: `depcheck: 32 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass on this head. Every file the pull request changes is a `README.md` or `Suggested.lean` of a roadmap folder it names.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else.
- Pull-request text: title and the description's prose and merge-order block read against the head for this folder; "Also changed by #5417" agrees with the open heads, which merge cleanly.

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared: §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 are owned here and cited, not restated, by them. The other open change to this folder (#5417) merges cleanly with this head.

Source independence: changed passages only; no passage of the folder changed since `0c812c7`, so none was compared anew (the previous review compared 9 passages with 5 sources, none shared). Largest share of the README's locators: [KW-II], 12 of 56 keyed locators. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

## Not verifiable

- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The description's counts for the whole tree ("Forty-eight layers", the `check_sections.py` figures) were not recomputed: they concern the other folders and a script run on earlier trees.
- The downstream-use check is not run in an incremental re-review.

Automatic checks set aside as false positives: the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 483): that roadmap's sentence on identifiers maps R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Error** in SW01 at the paragraph before Lemma 2.2 and Lemma 2.2: the source says, citing Waldschmidt, that the `ℤ_p`-rank of the minus part of the abelian pro-`p` Galois group attached to `F′` is at most `d/2`; it should be restricted to `F′` not CM (over `ℚ` an imaginary quadratic `F′` has minus rank 1 > 1/2); affects a stated result.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References, lines 779 and 783). The sources service gives `msp.org` no licence class, so [Ri] was not read.
