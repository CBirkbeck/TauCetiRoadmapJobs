# Review of InductionRestriction (pull request #6769 at 379b3f9)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 138 changed lines since `d778605`. I checked the new §5.4, the corrected library names in §5.2, §5.3 and the Layer 5 supplier contract, the nine `#check` lines and the docstring of `Suggested.lean`, against the pinned Mathlib and Tau Ceti and the roadmaps on `main`, and checked the previous review's findings one by one. The finding of the previous review is repaired: §5.4 now cites the library's relative Maschke theorem, normal-core restriction and relative norm instead of planning them, its statements and Checks are true on every instance computed, and its one remaining target (the normalised averaging map on intertwining maps) is not in the library. No finding remains; there are three small corrections and three format notes, none blocking, and nothing is left for a human to decide beyond the final approval.

## C01 — The module docstring of `Suggested.lean` lists the library theorems of §5.4 as a headline theorem of the README's overview, which has four headlines and none on §5.4

The docstring now opens its list with "The headline theorems are those of the README's overview" and ends it with a bullet for "the supplied relative Maschke theorem, normal-core restriction and relative norm (README §5.4), recorded by `#check`" (lines 19 and 32–34). The overview of `README.md` states four headline theorems (Clifford's theorem, the Clifford correspondence, the universal central extension, Clifford obstructions) and does not mention §5.4; and theorems the pinned library already proves are inputs of this roadmap, not results it will prove. A reader matching the docstring to the overview finds a fifth item with no counterpart. The smallest change: keep "the four of the README's overview", and move the §5.4 bullet out of the list as a sentence after it, saying that the library inputs of §5.4 are pinned by `#check` and that its one target, the normalised averaging map on intertwining maps, is stated in the README only.

## C02 — The `*Needs:*` line of §5.4 lists §5.2, which no statement of §5.4 uses

The line (README line 901) begins "§5.2; Tau Ceti `Representation.isSemisimpleRepresentation_of_comp_subtype`, …". The characteristic-zero equivalence follows from the two library theorems alone (I elaborated it as a separate statement: two `NeZero` instances from `Subgroup.FiniteIndex.index_ne_zero` and `Nat.cast_ne_zero`, then `isSemisimpleRepresentation_comp_subtype_of_normal_le ρ H.normalCore_le` and `isSemisimpleRepresentation_of_comp_subtype ρ H`), and the averaging map uses only `Representation.relNorm` and `Representation.linHom`. §5.2 is Clifford's theorem over every field, whose own targets are open, so the line schedules §5.4 behind work it does not rest on. Drop "§5.2;" from the line; the library theorem §5.2 also names is already listed there by its name.

## C03 — The description describes the change against an earlier head, not against `main`

"Replace the duplicate finite-index semisimplicity targets with explicit references to the pinned library theorems" and "removes the redundant targets and tautological examples, and withdraws unavailable paper citations" describe what the last commit did to the previous head. Against `main` nothing is replaced, removed or withdrawn: the pull request adds §5.4 (library citations, the characteristic-zero consequence, one target and four Checks), nine `#check` lines and three imports, and drops the wrong `TauCeti.` prefix from ten library names in §5.2, §5.3 and the Layer 5 supplier contract. A first sentence that would be right: "Add §5.4 to Layer 5: the finite-index semisimplicity criterion as a consequence of the pinned library's relative Maschke theorem and normal-core restriction, and one target, the normalised averaging map on intertwining maps." The sentence about ten namespace references is correct (I counted ten).

## N01 — The section comment "Layer 5.4" in `Suggested.lean` has no declaration under it

Line 155 heads nine `#check` lines only. It would read more plainly as an ordinary comment ("library inputs of README §5.4"), since the section comments of the file otherwise mark stated targets.

## N02 — The `### Dependencies` paragraph of Layer 5 does not mention §5.4

It still says what §§5.2–5.3 need (README lines 936–938). One clause would complete it: §5.4 needs only Tau Ceti's relative Maschke theorem, normal restriction and relative norm.

## N03 — The target of §5.4 has no literature locator

The averaging of an `H`-equivariant map over a transversal is classical; the pinned library file `TauCeti/RepresentationTheory/Subrepresentation/RelativeMaschke.lean` names Gaschütz (Math. Z. 56, 1952) and Higman (Duke Math. J. 21, 1954) for it. I did not open either, so this is an offer, not a request: a reference for the paragraph "Normalized averaging on intertwining maps" would let a reader find the classical statement.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.4 ascent, cited as `Representation.isSemisimpleRepresentation_of_comp_subtype` | `C_p`, char `p`, `H = 1`; `H = G`; `H = 1`, `G` finite | index `p = 0` in `k`, hypothesis fails, `(1 1; 0 1)` not semisimple; index 1; Maschke in any dimension | library statement has `[NeZero (H.index : k)]`, no normality, no `FiniteDimensional`: as README says | none |
| §5.4 restriction through `N ≤ H`, `N = H.normalCore` | `GL₂(𝔽₂)` on `𝔽₂²`, `|H| = 2` | 3 nonzero vectors, one orbit: simple; `(g−1)² = 0`, `g ≠ 1`; `[G:H] = 3 = 1` in `𝔽₂`, core trivial, `[H:core] = 2 = 0` | true; `relIndex` is `(N.subgroupOf H).index`, the library's hypothesis | none |
| §5.4 characteristic-zero equivalence | char 0, both directions; `Pₙ ≤ Bₙ` | `[G:H]`, `[H:core]` positive naturals, nonzero in `k`; index `n!` | elaborated as a separate statement from the two library theorems, no `sorry` | C02 |
| §5.4 averaging `Av(p) = d⁻¹ • relNorm (linHom ρ σ) H p` | `r ↦ rh`; `p` already `G`-equivariant; `b∘p∘a`; `p∘i = id`; `H = G` | summand `σ(r)σ(h) p ρ(h⁻¹)ρ(r⁻¹) = σ(r) p ρ(r⁻¹)`; `d⁻¹·d·p = p`; `Σ σ′(r) b p a ρ′(r⁻¹) = b(Σ σ(r) p ρ(r⁻¹))a`; `Av(id) = id`; `d = 1` gives `p` | true; `relNorm_linHom_apply` sums `σ q.out (f (ρ q.out⁻¹ x))`; not packaged on `IntertwiningMap` at the pin, so a real target | none |
| §5.2 action bullet (changed) | `conjSubrepHom` at the pin | `G →* (Subrepresentation (ρ.comp N.subtype) ≃o …)`, value `conjSubrepOrderIso ρ g`, laws `conjSubrep_one`, `conjSubrep_conjSubrep` | as the bullet says; already on the item's *In Tau Ceti* line at the merge base | none |
| §5.3 `*Needs:*` (changed) | `Representation.isSemisimpleRepresentation_comp_subtype` | normal `N`, `FiniteDimensional`, semisimple `ρ`, any field | name resolves without the prefix; statement unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | no other roadmap (this README's §5.2 only) | yes | not used by §5.4 | C02 |
| §5.2, §5.3 (changed lines) | no other roadmap | n/a | n/a | library names only |

- Previous review, finding by finding: R01 repaired (§5.4 "Supplied semisimplicity theorems", the three `sorry` targets gone, supplier contract "Layer 5, finite-index transfer"); C01 repaired (the two paper citations are withdrawn); C02 repaired (the description states the order with #3027; no other open pull request conflicts in this file); C03 repaired (`#check` lines); N01 repaired ("Those are consumers of the criterion"); N02 repaired (ten prefixes dropped; no `TauCeti.Representation.` name remains); N03 repaired (elaboration gives no linter warning); C04: the three names it listed are no longer in the README.
- Library declarations opened at the pin: 16 (the nine `#check`ed ones; `relNorm_linHom_apply`, `isSemisimpleRepresentation_comp_subtype_iff`, `conjSubrepHom`, `conjSubrepOrderIso`, `isAtom_conjSubrep_iff`, `isotypicComponents_eq_range`, `exists_isAtom_forall_nonempty_linearEquiv_conjSubrep`); Mathlib `Representation.linHom`, `Representation.IntertwiningMap` with its `Module` instance, `Subgroup.relIndex`. The three permalinks of §5.4 point at the lines (50, 73, 268) where the named theorems stand at commit `f98bd9c`.
- Source locators: the change adds none; the seeded sample falls in changed text only at §5.2 and §5.3, where the change touches library names alone.
- Dependency check: `depcheck: 90 roadmaps, 369 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d778605f0cc2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, the nine `#check` outputs, no error and no other warning. No declaration added, removed or restated, so the one-tactic probe has nothing new to try.
- Record: the 12 layer ids of the README at the merge base are at the head with their titles; §5.4 is a new id at the end of Layer 5; nothing removed. Fingerprint record: §5.2 and §5.3 `editorial`, read at both ends: only library name prefixes change, and "package … as an action" becomes "use `Representation.conjSubrepHom`", a declaration the item already named as realising it; no hypothesis or conclusion changes. No file changed outside the folder besides that record.
- Downstream use: the characteristic-zero equivalence, 5 clauses: characteristic 0 → Mathlib `CharZero`; finite index → `Subgroup.FiniteIndex`; finite dimension → `FiniteDimensional`; semisimple → `Representation.IsSemisimpleRepresentation`; restriction → `ρ.comp H.subtype`; proved as a separate statement.
- Filed text: none found.

Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, ArtinRepresentations (and ModularCharactersAndBlocks, which uses `Representation.relNormInvariants` for the relative trace on `k[G]`); nothing shared: none states the finite-index criterion or the normalised averaging map on intertwining maps; the relative Maschke theorem and the relative norm are owned by the pinned Tau Ceti.

Source independence: changed passages only; 5 passages of §5.4 compared with the docstrings of the 3 pinned Tau Ceti files it cites (the change adds no literature source), none shared; the change adds no source locator, so no largest share; contents not compared (the change adds no layer).

Research link: from the README's summary and sources: the classical induction–restriction theory of finite groups (Mackey, Clifford, Artin and Brauer induction, Schur multipliers; universal central extensions after Weibel 2013, Ch. III), feeding CharacterTheory, FiniteGroupInvariants and StableHomotopyKTheory; §5.4 is the Gaschütz–Higman relative Maschke criterion, by the library file's references (not opened).

Scope: mainstream mathematics — the change adds one section, asked for by the previous review, whose statements the pinned Tau Ceti proves; that library file attributes them to Gaschütz (Math. Z. 56, 1952) and Higman (Duke Math. J. 21, 1954), venues read from the file, not verified at the publishers; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Gaschütz (1952) and Higman (1954), named in N03 from the library file's references: not opened.

## Source issues

- none

## For the human reviewers

- none
