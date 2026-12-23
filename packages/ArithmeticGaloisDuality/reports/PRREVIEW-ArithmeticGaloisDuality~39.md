# Review of ArithmeticGaloisDuality (pull request #7247 at 05827e7)
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `962a306`: accepted. The one change repoints the Brauer embedding in the proof sketch of §R02.7.2 to §§R02.3.3 and R02.4.4, which is where the roadmap states it; the pointer was checked against §R02.4.4 and holds. No finding and no small correction; one inherited format note, not blocking. The NSW locators of Layer R02.7 still could not be read against the book, which is left to the human reviewers.

## N01 — Untouched text: the tower comparison names of §D7.1 still omit their namespace.

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4625–4626, 4648, 7860–7861 and 8103, `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` live under `TauCeti.CompactCoefficients` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`). Inherited; it belongs to a separate change.

## Previous findings

The previous report had no finding (no R item); its other remarks:

- C01 — repaired: §R02.7.2, lines 7565–7568: “embeds into the sum of the `p`-parts of the Brauer groups of the completions of `F'` at `S` (§§R02.3.3 and R02.4.4; [NSW, Prop. 8.3.11 (iii)])”. No new problem: both sections were already on the `*Needs:*` line.
- N01 — not repaired: untouched; written again above as a format note.

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| R02.7.2 sketch: `H²(G_S(F'), E_S)(p)` embeds into `⊕_{w∈S} Br(F'_w)(p)`, cited to §§R02.3.3 and R02.4.4 | finite level `L`, then the limit over finite subextensions of `F'` | §R02.3.3 gives `0 → E_S → J_S → C_S → 0`; §R02.4.4 gives `H¹(C_S)=0`, so `H²(E_S)(p) ↪ H²(J_S)(p)` | §R02.4.4: `H²(G_{L,S_L}, J_S)(p) ≅ ⊕_{w∈S_{L,f}} Br(L_w)(p)`; injectivity passes to the filtered limit | Embedding holds; both sections needed, as now cited | None |
| Same step, target vanishing | `F'` with local degrees divisible by `p^∞` | restriction multiplies invariants by local degree: `lim Br(L_w)(p) = 0` | `H²(G_S(F'),E_S)[p] = 0`, so `H²(μ_p) ≅ Cl_S(F')/p` as the next sentence uses | Consistent with the sketch | None |

The rows of the previous review for untouched statements stand as in that review, of `962a306`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.7.2 | ClassFieldTheory Layer 5 | yes | yes | Unchanged by this diff; as resolved in the previous review, and the section check resolves it at this head. |
| R02.7.2 | ClassFieldTheory Layer 11 | yes | yes | Unchanged; as above. |
| R02.7.2 | ProfiniteCohomology Layer 9 | yes | yes | Unchanged; as above. |
| R02.7.2 | ProfiniteCohomology Layer 11 | yes | yes | Unchanged; as above. |

- Changed passages: 1 (three lines of the proof sketch of §R02.7.2); the diff changes no statement, no `*Needs:*` line, no source and no Lean declaration.
- In-roadmap sections opened: §R02.4.4 (the equivariant S-unit comparisons, README lines 3470–3498: `H²(E_S)(p) ≅ B_S(L)(p)`, `H²(J_S)(p) ≅ ⊕ Br(L_w)(p)`), §R02.3.3 (heading at line 1869; the sequence `0 → E_S → J_S → C_S → 0`). Both are on the `*Needs:*` line of §R02.7.2 (line 7588).
- Automatic checks: the worker reports every check passed. Own runs: `depcheck: 85 roadmaps, 346 edges, 0 problem(s)`; `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`; elaboration of `Suggested.lean` gives 12 `sorry` warnings and nothing else.
- Fingerprints: 243 transitions, all recorded and read as editorial, 0 problems with the record; §R02.7.2 is new in this pull request and has no entry to classify.
- Outside the folder: nothing beyond the pull request's own three folders and its record file; since `962a306` the only other change is a line break in a docstring of `TauCetiRoadmap/StableSetsOfPrimes/Suggested.lean`. `core = true` is present.
- Pull request text: no sentence contradicted by this head; the description of §R02.7.2 is unaffected by the change.
- Seeded sample: none of its targets falls in the changed passage.
- Filed text: none found.

Overlap check: read SelmerIwasawaCohomology, NoncommutativeAndEquivariantIwasawa, EulerSystemsAndKolyvaginSystems; nothing shared (the change adds no object; ownership as in the previous review).

Source independence: changed passages only; 0 passages could be compared, since the one source of the changed text, NSW, is not readable; the change adds a section pointer and no prose. No layer added, removed or reordered.

Research link: the added layer provides the prime-space, cohomological and localization inputs used for stable-set Riemann existence and dimension results in StableSetsOfPrimes §§3.2, 4.1–4.3, which cite Ivanov (2016). This connection rests on those README statements; the arithmetic tools are attributed to Neukirch–Schmidt–Wingberg, Chapters IX–X.

Scope: mainstream mathematics — arithmetic Galois cohomology; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323, second edition (2008), verified on the publisher and author pages. The added targets are established number-field theory, with no source owned by `0stellensatz` identified; the existing Galois-cohomology library and cited suppliers provide their foundation.

## Filed text

Filed text: none found.

## Not verifiable

- NSW Thm. 10.4.2, Lemma 10.4.6, Cors. 10.4.3 and 10.4.7, Prop. 8.3.11 (iii) and Thm. 7.1.8 (i): no legal copy of the book could be read. The step the changed lines cite was recomputed from §§R02.3.3 and R02.4.4; the NSW numbers were not checked.
- The seeded sample targets lie outside the changed passage and were not reopened.

## Source issues

- none

## For the human reviewers

- Not tested: NSW is the principal source for Layer R02.7. Its publisher and author records are readable, but its text was not; the wording, the exact locators (7.1.8, 8.3.11, 10.4.1–10.4.8) and the arrangement still require comparison with the book.
