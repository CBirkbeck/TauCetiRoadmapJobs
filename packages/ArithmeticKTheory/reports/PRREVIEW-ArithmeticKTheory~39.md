# Review of ArithmeticKTheory (pull request #7211 at 9b45194)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ef89d56`, and this round reads the pull request's title and description against the head. Accepted, with no finding. The title and the sentence on this roadmap agree with the head; one small correction asks the description's paragraph on the fingerprint record to name the entries that no longer classify anything after the latest repairs to the sibling folders. Two format notes are carried from the previous review, neither blocking, and one fact about the order of supply between roadmaps is left for the human reviewers.

## C01 — The description's paragraph on the fingerprint record names two of the seven roadmaps whose changes the record no longer classifies

A reader of the description would take the record to be complete apart from two named repairs, and it is not. The description says: "Its other entries are editorial; the LogicAndDefinabilityInNumberTheoryPartII entry requires a new digest for the supplier citations, and the changes to LefschetzPencilsAndVanishingCycles Layer LPV.3 require classification" (and, under QuadraticFormInvariantsPartII, that its entry needs a new digest). Running `.github/scripts/check_fingerprint_changes.py` at this head against the merge base `18206f1` gives more: the `[[roadmap]]` entries of `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` for EllipticKTheory, K2SymbolsBrauerPartII, KTheoryFiniteLocalFields, LogicAndDefinabilityInNumberTheoryPartII and QuadraticFormInvariantsPartII each "classify nothing" (their digests predate the latest repairs; 21, 33, 102, 19 and 65 sections are now unclassified), and the sections of LefschetzPencilsAndVanishingCycles Layer LPV.3 (8) and of MotivicEtaleKTheory Layer 3 (5, which the new §§3.5–3.6 and the Dependencies edit re-fingerprint) have no entry at all: 253 unclassified sections in all. The entry for this roadmap is read as written: its 63 units are editorial, and the two `strengthened` sections are read as such.

The text that would be right: "Its other entries are editorial; the entries for EllipticKTheory, K2SymbolsBrauerPartII, KTheoryFiniteLocalFields, LogicAndDefinabilityInNumberTheoryPartII and QuadraticFormInvariantsPartII require new digests, and the changes to LefschetzPencilsAndVanishingCycles Layer LPV.3 and MotivicEtaleKTheory Layer 3 require classification." `tauceti-roadmap fingerprints --pr 7211 --kinds FILE` prints the entries; once the record is renewed the paragraph can simply say that it classifies every change.

## N01 — Six supplier names in code font are declared nowhere

`motivicCycles` and `motivicToK` (§5.2, line 1449, and the contract, line 5028), and `periodicEtaleK`, `etaleKComparison`, `etaleDescentFiltration` and `quillenLichtenbaumField` (lines 1522–1523 and 5032–5033), occur nowhere in KTheoryFiniteLocalFields' README or `Suggested.lean` at this head; its §§3.0a and 6.5a give their constructions no such names, so a reader who searches the supplier for them finds nothing. One option is to say that they are labels for the constructions of §§3.0a and 6.5a; another is to drop the code font. The text is inherited from `main`.

## N02 — Untouched text: §7.5, Layer 7's Dependencies and the GeneralizedCohomology contract write "G3 item 9" beside "G3.9"

Layer 7's Dependencies (line 3893) and the GeneralizedCohomology contract (line 5078) say "G3 item 9"; §7.5's *Needs:* line (line 3759) says "G3.9", which is how GeneralizedCohomology numbers that section. One form throughout would be easier to search. This is untouched text of `main`, for a separate pull request.

## Previous findings

The previous review (of `ef89d56`) raised no finding (no R item) and no small correction. Its other remarks:

- N01 — not repaired: the folder is unchanged; carried as N01.
- N02 — not repaired: the folder is unchanged; carried as N02.

## Verified sound

The folder's diff since `ef89d56` is empty, so no statement changed; the rows are for the statements the pull request's change to this folder cites, read again at this head.

| Statement | Instance | Values computed (one side / other side) | Result |
| --- | --- | --- | --- |
| Contract: NormResidueIsomorphism §7.3, every field F, m invertible, every n | F = 𝔽₅, m = 4, n = 1 and n = 2 | `𝔽₅×/4 = ℤ/4` / `H¹(Ẑ, μ₄) = ℤ/4` (μ₄ ⊂ 𝔽₅, trivial action); `K₂(𝔽₅)/4 = 0` / `H²(Ẑ, −) = 0` | holds; §7.3 at this head states m ≥ 1 invertible, n ≥ 0 |
| same | F = ℝ, m = 2, n = 3 | `ℤ/2` on `{−1,−1,−1}` / `H³(ℤ/2, ℤ/2) = ℤ/2` | holds |
| Contract: §7.4, complexes over a perfect field, groups for p ≤ i over every field | X = Spec k, p = i = 1; X smooth, i = 1, p = 2 | `k×/k×ᵐ` / `H¹(k, μ_m)`; `Pic(X)/m ↪ H²_ét(X, μ_m)` with cokernel `Br(X)[m]` | isomorphism for p ≤ i, injective only at i + 1; contract claims p ≤ i, as §7.4's first bullet does |
| §5.2: KTheoryFiniteLocalFields §3.0b states the comparison on the shared complexes | F separably closed, m invertible, weight i | `H⁰ = μ_m^⊗i`, `H^p = 0` for 0 < p ≤ i / étale side the same | §3.0b at this head states it for every field with m invertible, no perfectness |

Statements the change does not touch stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.2 and its *Needs:* line | NormResidueIsomorphism §§7.3–7.4 | yes, at this head | yes | §7.3: every field, m ≥ 1 invertible, n ≥ 0; §7.4: groups p ≤ q over every field, complexes over perfect k |
| §5.2 and its *Needs:* line | KTheoryFiniteLocalFields §§3.0a, 3.0b | yes, at this head | yes | §3.0b: "The norm-residue comparison on the shared complexes" |
| contract, NormResidueIsomorphism subsection | NormResidueIsomorphism §§7.3, 7.4; KTheoryFiniteLocalFields §3.0b | yes, at this head | yes | unchanged since `ef89d56` |

- Pull request text: the title names the added roadmaps and the citations from consumers; the six roadmaps it says are added are absent from `main`, and every other folder it changes is on `main`. The sentence on this roadmap ("the sections that use the norm residue theorem cite `NormResidueIsomorphism` §§7.3–7.4") agrees with the 38-line change against the merge base: §5.2 with its *Needs:* line, the overview, the scope and ownership paragraphs, the KTheoryFiniteLocalFields contract and the new contract `From TauCetiRoadmap.NormResidueIsomorphism`. No heading, layer or Lean declaration is removed. The paragraph on the record is C01. The description states how the shared folder is ordered against the two other open pull requests that change it.
- Cross-roadmap citations resolved at this head: NormResidueIsomorphism §§7.3 and 7.4 (unchanged since `ef89d56`); KTheoryFiniteLocalFields §§3.0a and 3.0b (that README changed by one line since `ef89d56`, in a *Needs:* sentence of its tame-symbol section; §§3.0a–3.0b are untouched).
- Record: against the merge base the head keeps Layers 1–9 with their titles, adds one heading (the NormResidueIsomorphism contract), and changes no Lean declaration.
- Fingerprints: the record classifies the 63 units of this roadmap as editorial and the check reads every one so. Only §5.2 changes in its own text (the norm-residue citation is re-pointed to NormResidueIsomorphism §§7.3–7.4 and KTheoryFiniteLocalFields §3.0b; hypotheses and conclusions unchanged); the others change through the opening overview. Editorial is right.
- Dependency check: `depcheck: 67 roadmaps, 256 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` gives `declaration uses sorry` at lines 67, 73, 98 and 115 and nothing else. Outside the seventeen folders this pull request owns, it changes only its record file.
- Source locators checked against the text: 0 (no source locator lies in changed text); library declarations opened: 0 new (the Lean file and the contracts are unchanged).
- Filed text: none found.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII (the list by results is empty); the shared object the change touches is the norm-residue theorem, owned by NormResidueIsomorphism §§7.3–7.4 with KTheoryFiniteLocalFields §3.0b for its form on Bloch's complexes, and this roadmap cites both. Nothing else is shared.

Source independence: changed passages only; the folder has no changed passage since `ef89d56`, so 0 passages compared with 0 sources. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 5–6 compute the K-groups of S-integer rings through the motivic-to-K spectral sequence and the norm residue theorem of Rost and Voevodsky, as Rognes–Weibel (2000) do for the two-primary part and Weibel's K-book (2013, VI.4 and VI.8–9) for odd primes. This rests on the README's overview and §5.2, and on kbook VI.4.1.1 and VI.8.2.

Scope: mainstream mathematics — the pull request adds no section, target or source to this roadmap (Layer 9 and its Soulé reference, J. reine angew. Math. 517 (1999), are on `main`). Headline sources, venues read from their first pages: Borel, Ann. Sci. ÉNS (4) 7 (1974), 235–272; Rognes–Weibel, J. Amer. Math. Soc. 13 (2000), 1–54.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen sampled targets (2.4, 3.5, 5.3, 6.1, 6.3, 6.4, 6.5, 6.11, 6.12, 6.15, 6.16, 7.1, 8.2, 8.9, 9.1) lie in text unchanged since `ef89d56`, so this re-review does not check them.
- Haesemeyer–Weibel, which NormResidueIsomorphism §§7.3–7.4 cite, is not in the sources cache; those sections were read as that roadmap states them.

## Source issues

- none

## For the human reviewers

- Supply order: §5.2 needs NormResidueIsomorphism, which needs SeveriBrauerVarietiesAndMerkurjevSuslin, which needs K2SymbolsBrauerPartII (merge order 229), itself a consumer of ArithmeticKTheory (161) in its §§5.0c, 5.0e and 5.3. Acyclic by section, cyclic by roadmap; the dependency check does not report it.
