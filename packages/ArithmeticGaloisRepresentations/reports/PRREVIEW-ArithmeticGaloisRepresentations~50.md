# Review of ArithmeticGaloisRepresentations (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `17bb72a`, together with the pull request's title and description as they now stand. The three source locators the change adds (Deligne 1973, 1.1, p. 507 and 2.3, p. 523; Khare–Wintenberger 2009 (I), §5.1, p. 7) were read and support what is said of them, the identification of `R_ℂ(G_F)` with ArtinRepresentations §1.6's ring is correct, and the reworded sentences on PadicHodgeTheory §3.8 now agree with §2.10 and with that section. All four small corrections of the previous review are repaired. Accepted; one small correction (a sentence of the description) and four format notes, none blocking, and nothing is left for a human to decide.

## C01 — The description says §4.1 was not compared with Khare–Wintenberger, but the pull request does not change §4.1

Under "Not included, and open points" the description reads: "Khare–Wintenberger 2009 (I) and (II) are not on arXiv, so ArithmeticGaloisRepresentations §§4.1 and 2.10 were not compared with their wording". No hunk of the change against `main` falls in §4.1 (Complex conjugation and oddness, lines 3004–3041 of the README); the text on oddness that the pull request adds is in §7.4, which the description elsewhere says is compared with Calegari–Geraghty 2018, §8.4. A reader looks for a change to §4.1 and finds none. Either drop "4.1 and" from the sentence, or name §7.4 if that is the section meant.

## N01 — `deRham_iff_potentiallySemistable` is in code font in §5.13a (line 3825), in Layer 5's Dependencies (line 3883) and in the supplier contracts (line 6360), but is declared nowhere

Carried over. NoncommutativeAndEquivariantIwasawa §F.6.3 gives it as a proposed name; "the de Rham ⇔ potentially semistable theorem of §F.6.3" would not suggest a declaration.

## N02 — §1.18 ("the Lean carries `ψ` with the hypothesis …", line 1098) and §2.8 ("the Lean reads them as …", line 2232) describe Lean forms that `Suggested.lean` does not contain

Carried over. "A formal statement would carry …" says what is meant.

## N03 — Untouched text: the References entry for Neukirch (line 6517) lists only Ch. VII, §§7–8

Carried over. §2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9; for a separate pull request.

## N04 — The description repeats one bullet

Under "Citations in other roadmaps", the bullet beginning "CrystallineCohomology §§CR.6.4–CR.6.5 also state what their frames and admissible lifts use" appears twice in a row, word for word.

## Previous findings

The previous review, of `17bb72a`, had no finding (R). Its small corrections and format notes:

- C01 — repaired: §1.19 cites "Deligne 1973, 1.1, p. 507", §2.8 "Deligne 1973, 2.3, p. 523", §5.13a "Khare–Wintenberger 2009 (I), §5.1, p. 7"; §§1.18, 2.9 and 2.10 say their statements are derived from what their *Needs:* lines cite.
- C02 — repaired: the description now says "§§2.10 and 5.13a add PadicPeriodRings §§7.2–7.3 and NoncommutativeAndEquivariantIwasawa §F.6.3 as suppliers, with a new supplier-contract subsection".
- C03 — repaired: the description now says "2.10 leaves stability under tensor operations, and 5.13a stability under tensor operations and finite restriction, to the new 3.8"; the build guide (line 97) and the Scope (line 5884) say the same.
- C04 — repaired: §1.19 says that `[V] ↦ [V]` identifies `R_ℂ(G_F)` "with the Grothendieck ring *VirtualArtinRep* `F` of the downstream ArtinRepresentations §1.6".
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.
- N03 — not repaired: N03 above.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §1.19: Deligne 1973, 1.1 defines this ring for an abstract group | Source: free on irreducible classes of `K[G]`-modules, tensor product, any group, no topology (`deligne-1973-constantes` lines 138–145; printed 507) | Holds |
| §1.19: `R_ℂ(G_F)` = `VirtualArtinRep F` | No small subgroups in `GL_n(ℂ)`: finite image; Maschke: both free on irreducibles, product `⊗`. `F = 𝔽_q`: both the group ring `ℤ[ℚ/ℤ]` | Holds |
| §2.8: Deligne 1973, 2.3 for representations of `W_K` | Source: a representation of `W(K̄/K)` is unramified (tamely ramified) when trivial on `I` (on `P`) (line 629–630; printed 523); same as `ρ(I_K) = 1`, `ρ(P_K) = 1` | Holds |
| §5.13a: Khare–Wintenberger (I) §5.1 defines geometric by the last form | Source: unramified outside a finite set, potentially semistable above `ℓ` (`khare-wintenberger-2009-i` lines 254–258; preprint page 7) | Holds |
| §5.13a: "equivalent by §2.10's local criterion" | §2.10: with finite ramification set, global potential semistability ⇔ local at each `v \| ℓ`; `η` of `ℚ(i)/ℚ`: both forms hold | Holds |
| Build guide and Scope: §3.8 proves tensor stability for both, restriction for §5.13a only; §2.10 proves restriction for semistability | §3.8 at this head: sums, tensors, duals, subquotients for all three conditions; restriction for geometric only; cites §2.10 for semistable restriction | Holds |

The rows for the untouched statements stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.19 (pointer) | ArtinRepresentations §1.6 | yes, on `main` and at this head | yes: `VirtualArtinRep F`, Grothendieck group of Artin representations under direct sum with ring structure from the tensor product | named as downstream, not a need |
| §2.8 | ClassFieldTheory Layer 9 | yes | yes: inertia into the Weil group is an open embedding | citation unchanged; a source locator added beside it |
| §5.13a | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes, as in the previous review | sentence added after it cites §2.10 only |
| build guide, Scope | PadicHodgeTheory §3.8 | yes, at this head | yes: see the table above | named as downstream, not a need |

- Source locators checked against the text: 3 (the two of Deligne 1973 and the one of Khare–Wintenberger 2009 (I)); the page numbers are the printed ones (`-507-`, `-523-`; the preprint's running heads).
- Cross-roadmap citations resolved: 4, as in the table. No *Needs:* line changed; no gap token or "must provide" in the changed lines; the folder's change since `17bb72a` is `README.md` only.
- Dependency check: `depcheck: 32 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks all passed at this head.
- Elaboration of `Suggested.lean` (unchanged): 20 `declaration uses sorry` warnings and nothing else. No declaration added or restated, so no `#check` comparison or one-tactic probe was needed; the seeded sample's sections other than §§2.8 and 2.9 are untouched since `17bb72a`, and §2.9's change is the one derivation sentence.
- Record: against the merge base no layer or item is removed, renumbered or retitled; seven headings added, none since `17bb72a`.
- Title and description, read in full from the live pull request: the title's "57 sections in seventeen roadmaps" matches the table (17 rows, 57 sections, six of them this roadmap's: 1.18, 1.19, 2.8, 2.9, 2.10, 5.13a, the headings the head adds); 38 definition sections in twelve roadmaps recounted; the bullet on this roadmap names its two new suppliers, the sections added to existing ones, the division of the stability statements and the §7.4 comparison, each as the head has it. One sentence does not match the change (C01).

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties. Shared: virtual classes over `ℂ` (ArtinRepresentations §1.6 `VirtualArtinRep F` = §1.19's `R_ℂ(G_F)`); the general notion is this roadmap's, ArtinRepresentations being downstream, and §1.19 now states the identification. Nothing else shared, as in the previous review. Open pull request #5417 changes this folder and merges cleanly; the description's shared-folder list names it.

Source independence: changed passages only; 3 passages compared with 2 sources (§1.19 with Deligne 1973, 1.1; §2.8 with Deligne 1973, 2.3; §5.13a with Khare–Wintenberger 2009 (I) §5.1), none shared beyond forced terms; largest share among the changed passages Deligne 1973, 2 of 3 locators; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language of Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Calegari–Geraghty 2018); §5.13a is the "geometric" hypothesis of Khare–Wintenberger 2009 (I) §5.1 and §7.4's oddness that of Calegari–Geraghty §8.4. Rests on the README's summary and those two texts.

## Not verifiable

- Khare–Wintenberger 2009 (I) was read in its HAL preprint; that "§5.1, p. 7" is also the place in the Inventiones edition was not checked (the README's other locators into this paper use the same preprint pages).
- Khare–Wintenberger 2009 (II): settled as uncertified; not needed by the changed text.

## Source issues

- none

## For the human reviewers

- none
