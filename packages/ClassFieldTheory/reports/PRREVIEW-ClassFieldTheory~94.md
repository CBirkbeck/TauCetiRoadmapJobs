# Review of ClassFieldTheory (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `4936ba9`. The three small corrections and the format note of the previous review are all repaired: the norm condition of §7.3 is now the one direction the argument uses (in the README and in `Suggested.lean`), a witness shows that the norm condition cannot be dropped, and the description states the order of merging with #6714. The weakened statement, its route, the three Checks and the pinned declarations now named were recomputed and hold, so the folder is accepted. There is one format note, not blocking; nothing is left for a human to decide beyond the final approval.

## N01 — Two of the newly named declarations read as if they were in `TauCeti.ClassFieldTheory`, and one sits in a table row on another subject

On the *Needs:* line of 7.3 (`TauCetiRoadmap/ClassFieldTheory/README.md`, line 1206) the names after `TauCeti.ClassFieldTheory.artinMap` carry no namespace; `existsUnique_isUnramified_finrank_eq` is `TauCeti.existsUnique_isUnramified_finrank_eq` (`NumberTheory/LocalField/Unramified/Existence.lean`), not a declaration of `TauCeti.ClassFieldTheory`. In the supplier table it was added to the row "the absolute local Artin map" (line 2838), although it is the existence and uniqueness of the unramified extension of each degree. Writing it with its namespace, and in a row of its own or the row on unramified extensions, would let a reader find it.

## Previous findings

- C01 — repaired: the first Check now ends "the Frobenius condition cannot be dropped", and a new Check gives `r(x) = artinMap K (x · ε^{v(x)})` with a non-norm unit `ε` for the norm condition.
- C02 — repaired: the norm condition reads "if the restriction of `σ` to `L` is trivial then `x ∈ normGroup K L`"; `_hnorm` has `→` in place of `↔`; one sentence says which direction the argument uses.
- C03 — repaired: the description's paragraph "Merge order with #6714" says #6714 merges first and this branch is rebased on it.
- N01 — repaired: the route names `existsUnique_isUnramified_finrank_eq`; the *Needs:* line names it and `mem_normGroup_iff_restrictNormalHom_eq_one_of_mk_eq_artinMap`, and no longer `normResidue_mk`.

## Verified sound

Scope: mainstream mathematics — §7.3 is the uniqueness clause of the local reciprocity law, stated in Milne, *Class Field Theory* v4.03, I Theorem 1.1 and Theorem 1.13 (author's notes, read), and in the roadmap's refereed sources (Neukirch, *Algebraic Number Theory*, Springer 1999; Serre, *Local Fields*, Springer 1979; venues from the manifest, texts not read). No source is the pull request author's.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.3 with the one-directional norm condition ⇒ `r = artinMap K` | route recomputed with the weak hypothesis: `[L:K] ∣ d`, `M` = fixed field of `r(π)` in `LK_d` | order of `r(π)` on `LK_d` = lcm(divisor of `[L:K]`, `d`) = `d`; `[LK_d:M] = d`; `M ∩ K_d = K`; `[MK_d:M] = d`, so `MK_d = LK_d`; `r(π)` trivial on `M` ⇒ `π ∈ N(Mˣ)` | holds; only "trivial ⇒ norm" at `x = π` is used | none |
| 7.3 hypotheses on `artinMap K` (non-vacuity) | `r = artinMap K` | Frobenius: `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer`; norms: pinned equivalence, whose direction "restriction 1 ⇒ norm" is the hypothesis | both hold at the pin | none |
| Check 1, `geometricArtinMap`, weak norm condition | `r(x) = artinMap(x)⁻¹` | `σ` lifts `artin(x)⁻¹`, `σ|L = 1` ⇒ `artin(x)|L = 1` ⇒ `x ∈ N(Lˣ)` ✓; Frobenius ✗ (`Frob⁻¹ ≠ Frob` on `K^ur`) | true as reworded | none |
| new Check, `r(x) = artinMap K (x · ε^{v(x)})` | `L/K` totally ramified quadratic (`X² − π`; `X² + πX + π` in characteristic 2, separable) | index of `N(Lˣ)` = 2, contains `N(π_L)`, a uniformizer, so some unit `ε ∉ N`, `artin(ε)|L ≠ 1`; `x ↦ xε^{v(x)}` multiplicative; `πε` uniformizer; `r(π) = artin(π)artin(ε) ≠ artin(π)` | true; Frobenius ✓, so by 7.3 norms ✗ | none |
| Check 3, trivial homomorphism, weak norm condition | `r = 1`, `L` unramified quadratic | lift `σ = 1` restricts to 1 on `L`; condition demands every `x ∈ N(Lˣ)`; `π ∉ N(Lˣ)` (index 2) | still fails the weakened condition: true | none |
| `eq_artinMap_of_isArithFrobeniusLift_of_normGroup` vs README | signature read at lines 153–165 | `_hnorm`: `restrictNormalHom L σ = 1 → x ∈ normGroup K L`, all `x`, `L : IntermediateField K (AlgebraicClosure K)` finite Galois commutative | same generality as the README; no binder lost | none |

The rows of the previous review for statements this change does not touch stand as in the previous review, of `4936ba9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 *Needs:* | §7.1 (own), Tau Ceti declarations | yes | yes: seven declarations at the pin | no other roadmap cited |
| Downstream consumers (unchanged since `4936ba9`) | HigherLocalClassFieldTheoryFesenko §4.7, HigherLocalClassFieldTheoryKato §2.4 | yes, at this head | yes, as in the previous review | consumers, same pull request |

- Source locators checked against the text: 0 new; the Milne locators of 7.3 (I Theorems 1.1 and 1.13) are unchanged and stand as checked at `4936ba9`. Of the seeded sample only 7.3 lies in the change.
- Library declarations opened at the pin: 4 (`mem_normGroup_iff_restrictNormalHom_eq_one_of_mk_eq_artinMap` and `mem_normGroup_of_mk_eq_artinMap_of_fixes` in `NumberTheory/ClassFieldTheory/Local/ArtinMap.lean`; `existsUnique_isUnramified_finrank_eq` in `NumberTheory/LocalField/Unramified/Existence.lean`; `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer` in `NumberTheory/ClassFieldTheory/Local/Unramified.lean`).
- Duplication and record: no pinned declaration concludes `r = artinMap K` for a general `r`; no layer, section or item of the README at the merge base is removed or retitled (1 heading added, 0 removed).
- Overlap check: read FilteredLocalGaloisGroups, FunctionFieldArithmetic (main and #6714) as in the previous review; nothing shared. The conflict with #6714 has a stated order.
- Automatic checks: text scanners clean; dependency check `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 76eb366d317c`.
- Elaboration of `TauCetiRoadmap/ClassFieldTheory/Suggested.lean`: `sorry` warnings only (11). Padding: the restated theorem is not closed by one tactic (no pinned lemma has its conclusion).
- `metadata.toml` gains `core = true`: right for a `math.NT` roadmap.
- Pull request text: the paragraph on `ClassFieldTheory` §7.3 ("trivial on `L` only on `N_{L/K}Lˣ`") agrees with the head; the order with #6714 is stated.

Source independence: 3 passages compared with 1 source (changed passages only: the reworded norm condition, the added sentence on the direction used and the new Check, against Milne CFT I Theorems 1.1 and 1.13), none shared; arrangement not compared, no layer added, removed or reordered.

Research link: Layer 7's characterization of the local Artin map is what Fesenko's and Kato's higher local class field theories (Fesenko 2001; Kato 1979–1982, as the consuming roadmaps in this pull request cite them) reduce to in dimension one; rests on the README and on Milne CFT I §1.

## Not verifiable

- Neukirch, Serre and Artin–Tate were not read (settled in the manifest as uncertified or waived); 7.3 does not cite them.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder flagged the record file of fingerprint changes under `goals/fingerprint-changes/`, which the repository's rule on changing a section requires in the same pull request (its two entries are for LocalFieldsRamificationPartII and ProfiniteCohomology, none for this folder), and the three new roadmap folders, which are the pull request's own.

## Source issues

- none

## For the human reviewers

- none
