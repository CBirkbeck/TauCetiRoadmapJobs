# Review of TrainTracks (pull request #6809 at f091887)
**Verdict:** accepted

**Summary.** Accepted: the changed examples and empty-basis convention are correct, and the added justification of the fold step follows from §6.5. There are no findings, small corrections or format notes; the previous correction remains repaired. The three existing matters for human review remain, and the new published-version numbering concordance could not be fully verified.

## Previous findings

- C01 — repaired: `TauCetiRoadmap/TrainTracks/README.md`, lines 869–876, still limits the bestvina11 attribution and explicitly distinguishes the growth-rate equality and conjugation invariance proved here.

## Verified sound

For the valence-two test, take a loop `a` at `u` and a tail `v —b₁→ p —b₂→ u`. Set `f(a)=b₁ b₂ a b̄₂ b̄₁`, `f(b₁)=a`, `f(b₂)=b̄₂ b̄₁`, with vertex images `f(v)=f(p)=u`, `f(u)=v`. This represents the rank-one identity and has irreducible matrix `M=[[1,1,0],[2,0,1],[2,0,1]]`. The positive eigenvector is `(1,√2,√2)` with eigenvalue `1+√2`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2, line 157: nondegenerate illegal turns | All 21 unordered turns for `x↦zy, y↦z, z↦x` | Six diagonal turns collapse at iterate 0; `{x,y}` collapses at iterate 1; the other 14 never collapse. | Exactly one nondegenerate illegal turn | Correct qualifier |
| §1.3, lines 181–182: column at `a` | `a↦ab, b↦b⁻¹`; `k=0,1,2,3,4` | `Mᵏ=[[1,0],[k,1]]`; column sums `(k+1,1)`; actual image lengths of `a` are `1,2,1,2,1`. | `φ²=id`; specified column grows linearly | Corrected column specification |
| §2.3, lines 246–247: empty-basis definition | Empty alphabet; `k=0,1,2` | `N(k)=0`; real root expression is `1,0,0`, then constantly 0; limit and stated growth rate are 0. | Agrees with `Finset.univ.sup` | Explicit empty maximum |
| §2.3, lines 263–265: inner automorphisms | Rank one; rank two conjugation by `a`; empty alphabet | Rank one: `N(k)=1`. Rank two: `N(k)=2k+1`, values `1,3,5,7`; root limits 1. Empty: limit 0. | Lower bound requires nonempty basis | Correct hypothesis |
| §6.4, lines 730–734: valence-one vertices allowed before cleaning | Tail example above; collapse `b₂`, then clean | `Mw=(2.414214,3.414214,3.414214)=λw`; `w_b₁=w_b₂=√2`. Collapse gives `[[1,1],[2,1]]`, eigenvalue `2.414214`; cleaning gives `[1]`, eigenvalue 1. | `1≤1+√2`; cleaning handles the leaf | Source restriction distinguished |
| §7.2, lines 837–842: earliest collision decreases | Local direction model `Dd=x, Dd′=y, Dx=Dy=z`; quotient identifies `x,y` | Old turn: `(d,d′),(x,y),(z,z)`, first collision 2. Quotient turn: `(d,d′),(t,t)`, first collision 1. Valence at `p`: `2→2`. | `k→k−1`; earlier pairs remain distinct | Justification added |
| §7.2, lines 842–844: final fold | `k=1`; two darts at `p` identified by their small fold | Before: two distinct darts, valence 2. After: one dart, valence 1; §6.3 then gives `λ′<λ`. | Contradicts the assumed minimum | Termination step retained |

The rows for untouched statements stand as in the previous review, of `38688af`.

For §6.4, the comparison is valid with leaves: before cleaning, `Bw′=λw′−(w_b−w_a)M_{·b}` on the remaining rows. Cleaning only decreases entries and removes rows and columns. If `w_a<w_b` and equality survived, the removed edges together with `b` would form a proper invariant set, contradicting irreducibility. For §7.2, the direction-map identity and the exact identified-pair condition of §6.5 give the claimed first collision; valence two prevents an earlier fold from having source `p`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | FreeGroupsAndLimitGroups §2.1 | yes, on main | yes | Serre graphs, paths, reversal and reduced-path homotopy. |
| 4.2 | FreeGroupsAndLimitGroups §2.2 | yes, on main | yes | Spanning trees and the free path-group presentation. |
| 4.3 | FreeGroupsAndLimitGroups §2.2 | yes, on main | yes | Based path groups and their free bases. |
| 4.4 | FreeGroupsAndLimitGroups §2.2 | yes, on main | yes | Subgraph compatibility and the finite rank formula. |
| 7.3 | FreeGroupsAndLimitGroups §1.1 | yes, on main | yes | Conjugacy corresponds to rotations of cyclic reductions, preserving cyclic length; decidable equality is retained. |

Overlap check: read SphereSystemsInThreeManifolds (open), GraphsOfSpaces, FreeGroupsAndLimitGroups and AutomorphismsOfFreeGroups (main); the diff adds no object. FreeGroupsAndLimitGroups owns cyclic conjugacy and graph foundations; AutomorphismsOfFreeGroups owns Nielsen theory; GraphsOfSpaces owns geometric realizations, excluded here. The unchanged competing ownership of markings, collapse isomorphisms and the edge bound in SphereSystemsInThreeManifolds §7.1 remains for humans. The search of open and main roadmaps found the changed small-fold and valence-two targets only in TrainTracks.

- Source locators checked: 7 in lyman22, arXiv:2102.02848v3: Proposition 2.11 (p. 19), Lemma 2.1 (p. 11), Theorem 2.2 and Lemma 2.3 (p. 14), Lemmas 2.4–2.5 (p. 15), Lemma 2.7 (p. 16); also the proof of Theorem 2.2 (pp. 17–19). The Lemma 2.5 caveat agrees with its hypothesis.
- Pinned declarations opened: 5 `Matrix.IsIrreducible` theorems in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`, lines 170, 179, 211, 236 and 271; these account for all scanner hits.
- Cross-roadmap citations resolved: 5 occurrences, 3 distinct supplier sections. Affected elaborated types agree with the README: the growth-rate definition allows empty alphabets, while the eigenvalue comparison and existence headlines retain nonemptiness; no Lean signature changed.
- Dependency output: `depcheck: 148 roadmaps, 756 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section output: `sections: 0 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Automatic checks rerun: only the 5 library-name false positives remained; the supplier-gap check passed. The targeted build and direct Lean elaboration succeeded, with 36 `sorry` warnings and no other elaboration diagnostics.
- The 30 changed lines add no section, target or source and reorder no layer. The title and description still describe this head; no change outside the folder, and the worktree remains unchanged.
- Filed text: none found.

Source independence: changed passages only; 2 passages compared with 1 source, lyman22 (the §6.4 qualification and §7.2 proof clarification), with no copied expression or reused material found. The changed book Check was computed independently, but its source wording remains unread. No layer changed, so arrangement was not compared again. The previous locator count stands: lyman22, clayMargalit17 and bestvinaHandel92 tie at 7 of 26; the latter two remain unread.

Research link: §7.2 is the train track theorem of Bestvina and Handel (1992), reproved by Bestvina (2011) through the Lipschitz metric and extended to graphs of groups by Lyman (2022); relative train tracks and the dynamics of `Out(F_n)` build on it. Rests on lyman22 §2 and bestvina11 as read, and on the README.

Scope: mainstream mathematics — Bestvina–Handel, Ann. of Math. 135 (1992) (its DOI resolves to the journal's record; text not read); Lyman, read as arXiv:2102.02848v3, Groups Geom. Dyn. 16 (2022) as the README gives it; Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17, Office Hour 6: no legal copy found in the previous reviews; the changed §1.2 Check is mathematically verified above, but its locator and wording remain unverified.
- bestvinaHandel92: behind a paywall, as in the previous reviews; the changed §6.4 attribution was checked through Lyman only.
- lyman22 published numbering: the [publisher record](https://ems.press/journals/ggd/articles/8215360) confirms the venue and open-access status, but the source service refused the PDF host; the full `2.n→3.n` concordance remains unverified. The arXiv v3 locators were read.
- bestvina11 as printed in Fund. Math. 214: not read; the previous review checked arXiv:1001.0325v2, which the README cites.

Automatic checks set aside as false positives: the five names `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.exists_vecMul_eq_smul`, `Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`, `Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul` and `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec` were treated as this roadmap's own declarations; all five exist at the pin in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 and bestvinaHandel92, two of the three sources with the largest share of locators, could not be read; the wording and arrangement of Layers 1–3 were not compared with Office Hour 6.
- Scope: the proof route of §7.2 (subdivide, then fold whole edges) and its auxiliary statements, the exchange of §6.2, the small folds of §6.5 and the bound of §7.1, cite no source; the description says the route is the roadmap's own.
- Ownership: this README claims the marking, the collapse item and the `3n − 3` bound; the open pull request #7149 (SphereSystemsInThreeManifolds, scope section) still says marked graphs "are owned by 7.1 here".
