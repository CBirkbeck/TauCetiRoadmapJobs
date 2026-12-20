# Review of UnstableMotivicHomotopyTheory (pull request #7211 at 96c6482)
**Verdict:** needs changes

**Summary.** Changes are still needed, for the one finding of the previous review: this folder is unchanged since that review, so the Downstream consumers paragraph still says that SchemeKTheoryOperations takes `H•(S)` and the Grassmannians from here, which SchemeKTheoryOperations §6.9 and this pull request's own description both deny, and the two constructions still have no stated relation. The two small corrections and the format note of the previous review are carried as they were; none blocks. One point about the merge order is left for a human.

## R01 (P2) — `H•(S)` and `Gr(n, ∞)` have two owners, and the Downstream consumers sentence about SchemeKTheoryOperations is false

An implementer cannot tell which roadmap builds the pointed `𝔸¹`-homotopy category over a regular base. The Downstream consumers paragraph (README lines 1430–1431) says: "The SchemeKTheoryOperations roadmap uses `H•(S)` of §2.3 and the Grassmannians of §4.3 for the representability of algebraic K-theory." At this head SchemeKTheoryOperations names this roadmap nowhere. Its §6.9 (its README line 2682; this pull request changed that paragraph since the previous review, and kept these sentences) says "construct the pointed A¹-homotopy category, infinite Grassmannian and Morel–Voevodsky K-representability on Sm/S as named preliminary targets here" and "No later motivic roadmap is a prerequisite". The pull request's description says the same: "the roadmap takes nothing from `UnstableMotivicHomotopyTheory`, which rests on `MotivesAndAlgebraicCycles`, a consumer of this roadmap's §§7.1–7.2." The open MotivicHomotopyAndCobordismDictionary agrees (the last Check of its §3.2): "SchemeKTheoryOperations §6.9 is the narrower owner."

The scope section here claims "the categories `H_s`, `H(S)`, `H•(S)`" (line 1441) and the models of §4.3, and hands SchemeKTheoryOperations only "Representability of algebraic K-theory by `ℤ × Gr` and operations on K-theory" (lines 1472–1473). So over a regular Noetherian separated base of finite Krull dimension the same category and the same Grassmannian are constructed twice, and the relation between the two constructions is stated nowhere.

The smallest repair is in two places:

- Replace the consumer sentence by one that is true, for example that SchemeKTheoryOperations §6.9 constructs `H•(S)` and the infinite Grassmannian itself over regular bases and takes nothing from this roadmap.
- Add to the scope bullet on SchemeKTheoryOperations that its §6.9 owns that construction over a regular Noetherian separated base of finite Krull dimension; that its category, the localization of pointed simplicial Nisnevich sheaves at the `𝔸¹`-weak equivalences, is `H•(S)` of §2.3 by §2.1 target 3; that its Grassmannian is `Gr(n, ∞)` of §4.3 target 2; and that this roadmap states the construction for every Noetherian `S` of finite Krull dimension and for presheaves and radditive presheaves, which §6.9 does not.

## C01 — The proof of §4.2 target 3 describes the free locus of `GL_n` and `𝔾_m` only for the tautological representation, while the target allows any closed embedding `ρ`

The target (lines 1072–1073) takes "one of `GL_n`, `𝔾_m`, `μ_ℓ` … with a closed embedding `ρ : G → GL_n`". The proof (lines 1082–1083) says "For `GL_n`, `𝔾_m` and `μ_ℓ` the open set is the set of spanning `m`-tuples, respectively of non-zero vectors". For `ρ : 𝔾_m → GL_2`, `t ↦ diag(t, t²)`, the vector `(0, 1)` is non-zero and has stabilizer `μ_2`, so the free locus is `{x ≠ 0}`, not the non-zero vectors. The conclusion is unaffected: for a closed embedding into `GL_N` the tuple of the `N` basis vectors has stabilizer `ker ρ = 1`, so the free locus has a rational point for `m ≥ N`.

Say "in their tautological representations" in that sentence, and add the basis-tuple argument for another `ρ`.

## C02 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.AG"`. The roadmap is algebraic geometry and homotopy theory, which the repository's README counts as core; without the key the roadmap is passed over by workers that choose only core roadmaps.

## N01 — The descent spectral sequence of §1.2 target 4 (lines 560–563) has no locator, and "the usual fringe conventions" are not stated

Brown–Gersten, already in the references, has it.

## Previous findings

- R01 — not repaired: lines 1430–1431 still read "The SchemeKTheoryOperations roadmap uses `H•(S)` of §2.3 and the Grassmannians of §4.3 for the representability of algebraic K-theory"; the scope bullet at lines 1472–1473 is unchanged. Written again as R01.

The small corrections C01 and C02 and the format note N01 of the previous review are also unchanged at this head and are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Downstream consumers sentence on SchemeKTheoryOperations (lines 1430–1431) | SchemeKTheoryOperations README at this head and on main; the description | 0 occurrences of this roadmap's name there; §6.9 "construct … here", "No later motivic roadmap is a prerequisite"; description "takes nothing" | sentence false; two owners | R01 |
| Scope: `H•(S)` here against SchemeKTheoryOperations §6.9 | `S` regular Noetherian separated of finite Krull dimension | §6.9: pointed simplicial Nisnevich sheaves localized at `𝔸¹`-equivalences; here §2.3 with §2.1 target 3 gives the same category; neither says so | relation unstated | R01 |
| §4.2 target 3, proof sentence | `𝔾_m → GL_2`, `t ↦ diag(t, t²)`; basis tuple for `ρ : G → GL_N` | stabilizer of `(0, 1)` is `μ_2`, free locus `{x ≠ 0}`; stabilizer of the basis tuple is `ker ρ = 1` | sentence true only for tautological `ρ`; conclusion holds | C01 |

The rows for the other statements stand as in the previous review, of `ae008d8`: the folder has not changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | SchemeKTheoryOperations (no section) | yes | no: §6.9 constructs `H•(S)` and the Grassmannian itself | R01 |
| scope | MotivicHomotopyAndCobordismDictionary §3.2 | yes, open pull request | yes: its last Check cites the comparison and names SchemeKTheoryOperations §6.9 as the narrower owner | R01 |
| §§0.2, 0.4 | KanQuillen §1.4.3 | yes, open pull request, bold label 1.4.3 | yes, as in the previous review | |
| §0.5 | BousfieldLocalization §§1.1.1–1.1.3, 2.1.1, 2.1.3, 2.2.1, 2.2.3 | yes, open pull request | yes, as in the previous review | |

- Change since the previous review: 0 lines in this folder (`git diff ae008d8 HEAD` touches nine files of eight other folders of the pull request and nothing else). The one changed passage that bears on this folder, SchemeKTheoryOperations §6.9, was read: it adds the comparison of the product with Waldhausen's and Soulé's and still takes nothing from this roadmap.
- Seeded sample: the fifteen sampled sections are unchanged; their locators stand as checked in the two previous reviews. No source was opened this round.
- Cross-roadmap citations resolved again this round: 4 (the table above). The sibling folders NormResidueIsomorphism and MotivicSteenrodOperations cite §§0.1–0.5, 1.1–1.3, 2.1, 2.3, 3.1, 3.2, 4.1–4.3, 5.1–5.4 of this roadmap, all of which exist; this pull request drops or renames no id.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`.
- Section check: nine lines, `UNRESOLVED: … KanQuillen §1.4.3: no roadmap has that name` (README lines 196 and 344) and `UNRESOLVED: … BousfieldLocalization §1.1.1 … §2.2.3: no roadmap has that name` (lines 434–435); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 55, 68, 87) and nothing else. The file is unchanged, so the signature comparison and the one-tactic probes of the previous review stand.
- Pull request text against this head: the paragraph on this roadmap is true of it (the Bousfield localization and diagonal lemma citations, the other pull request merging first); the paragraph on SchemeKTheoryOperations is true of §6.9 and is the statement this README contradicts (R01). Changes outside the pull request's fifteen roadmap folders: none.

Overlap check: read BousfieldLocalization, KanQuillen and MotivicHomotopyAndCobordismDictionary (open) and SchemeKTheoryOperations (this pull request and main); EnrichedBousfieldLocalization, CylinderModelStructures, ModelCategories, GeneralizedCohomology and StableHomotopyKTheory as in the previous review. Shared objects and owners: left Bousfield localization, BousfieldLocalization, cited; the diagonal lemma, KanQuillen §1.4.3, cited; ∞-categorical motivic spaces, MotivicHomotopyAndCobordismDictionary, settled in the scope section; model-categorical `H•(S)` and `Gr(n, ∞)` over a regular base, SchemeKTheoryOperations §6.9 and this roadmap both (R01).

Source independence: changed passages only: none changed, so 0 passages compared this round; the previous review's comparison stands (12 passages with 3 sources, none shared; largest share HW19 and MV99, 49 locators each of about 125; contents compared with HW19 Chapter 12 and MV99 §§3–4: independent).

Research link: Layers 0–2 and 5 are the model-categorical foundations that Haesemeyer–Weibel (2019, Chapters 12–13) set up for the proof of the norm residue theorem; Layers 3–4 are Morel–Voevodsky's (1999) purity and classifying-space theorems, which Voevodsky (2003) uses to construct reduced power operations. Rests on the README Summary and on the sources read.

Scope: mainstream mathematics — headline targets in Morel–Voevodsky, Publ. Math. IHÉS 90 (1999); Haesemeyer–Weibel, Princeton University Press (2019); Voevodsky, Publ. Math. IHÉS 98 (2003) and J. K-Theory 5 (2010); venues verified by Crossref DOI records and the Numdam and arXiv texts at the previous head; no source author matches kim-em.

## Not verifiable

- Blander, *Local projective model structures on simplicial presheaves* (K-Theory 24, 2001): paywalled, not read; §1.2 target 6 cites it without a theorem number.
- Quillen, *Homotopical Algebra*, Chapter II §4 (Springer LNM 43), cited in §0.3 target 7: not read, for the same reason.
- Brown–Gersten (Springer LNM 341), the source N01 suggests for §1.2 target 4: not read.
- The numbering of the printed Haesemeyer–Weibel book: only the authors' version of 27 June 2018 was read, whose numbers the README says it uses.

Automatic checks set aside as false positives: the nine unresolved citations of KanQuillen and BousfieldLocalization reported by the section check, because these two Parts are new folders of another author's open pull request, which the description names as merging first, and both Parts have the cited sections at that pull request's head; the report that five declarations lost `[SmallCategory C]`, because the binder is in each elaborated type.

## Source issues

- none

## For the human reviewers

- The description's generated merge-order paragraph says no open pull request must merge before this one, while this folder cites Parts BousfieldLocalization and KanQuillen, which exist only in open pull request #5440; the section check stays red on those nine citations until it merges.
