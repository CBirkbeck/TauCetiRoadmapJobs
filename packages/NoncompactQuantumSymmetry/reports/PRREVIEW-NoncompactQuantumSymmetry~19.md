# Review of NoncompactQuantumSymmetry (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 70 lines changed since `e08abbd`. Eleven of them are the pull request's own: the *Needs:* paragraphs of M3.1 and M3.3 now name P.4's integration isomorphism, and M3.1 no longer credits CompactGroups with the SO(3) labels. Both repairs are correct: I recomputed that the two covers are simply connected, which is what the integration isomorphism requires, and reopened CompactGroups §§E.3 and E.5 on main. The other lines are `STATUS.md` and `PROGRESS.md`, brought in by merging `main`. There is no finding. Three small corrections, all on text this pull request did not write, and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, Layer 6 Dependencies (line 2238) omit VonNeumannAlgebras, which M3.4 uses

The Dependencies list P.3–P.5, Layers 3–5, CompactGroups, LieHighestWeight, UnboundedOperators and SelfAdjointSpectralTheory. M3.4 uses the disintegration of VonNeumannAlgebras V4.0.Decomposition, and its *Needs:* paragraph names it. Adding "VonNeumannAlgebras V4.0.Decomposition" to the Dependencies would make the two agree. For a separate pull request.

## C02 — Untouched text: `README.md`, the supplier gap `gap:banach-gfinite-density` (lines 678, 975, 1026, 9326, 9501), inherited from main, has an owner on main

The CompactGroups README on main hands the G-finite vectors of a Banach representation and their density theorem to CompactGroupsPartII §2.1, which states them and is on main. Citing CompactGroupsPartII §2.1 in place of the token at those lines closes the gap. The text is inherited, so this does not block and is for a separate pull request.

## C03 — Untouched text: `README.md`, Layer 9, `g(x)=f(x/2)√x/2` (line 6115) is unitary only under one reading

With `x=2E`, the reading `(√x)/2` gives `∫|g|²dx=∫|f(E)|²·(2E/4)·2dE=∫|f(E)|²E dE`, a unitary from `L²(E dE)`; the reading `√(x/2)` gives twice that. Writing `(√x)/2` fixes the meaning. For a separate pull request.

## N01 — Residue of the old bold labels in the new sections

M3.4 and M3.5 open with bold labels that repeat their headings word for word (lines 2133 and 2178). M3.3 keeps its earlier inline *Needs:* sentence (line 2078) above the closing one. In M3.4, "M3's preceding ordinary/covered-circle character enumeration" (line 2159) now means M3.1. The repaired *Needs:* line of M3.3 (line 2128) was left unwrapped.

## Previous findings

The previous report (at `e08abbd`) had no finding. Its small corrections and format note stand as follows.

- C01 (M3.1 credits CompactGroups with SO(3) labels) — repaired: "CompactGroups (the spin labels of SU(2) and the circle characters; the SO(3) labels by the descent proved here)".
- C02 (integration isomorphism missing from the P.4 items of M3.1 and M3.3) — repaired: both paragraphs now name "the integration isomorphism for simply connected groups".
- C03, C04, C05 (untouched text) — not repaired, as expected of text the pull request does not own: carried as C01, C02, C03 above.
- N01 — not repaired: carried as N01.

## Verified sound

| # | Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | M3.1 Needs: P.4 integration isomorphism, used for `H²_lc(G̃_E,𝕋)=0` | `G̃_E=ℝ⁴⋊SU(2)`; control `G_E=ℝ⁴⋊SO(3)` | `G̃_E≃ℝ⁴×S³`, π₁=0: P.4 applies. Invariants of `Λ²(ℝ³⊕ℝ)*≅ℝ³⊕ℝ³`: 0. Control: π₁=ℤ/2, `Hom(ℤ/2,𝕋)=ℤ/2`, the spin class | Pass |
| 2 | M3.1 Needs: CompactGroups gives SU(2) and circle labels; SO(3) labels by descent | `Symⁿ(ℂ²)` at θ=π; cover character `e^(inθ)`, φ=2θ | CompactGroups §E.3: `(−1)ⁿ(n+1)`, so −I acts by `(−1)ⁿ`; descends iff n even, j=n/2 integer. Circle: `e^(i(n/2)φ)`, single-valued iff n even | Pass |
| 3 | M3.3 Needs: P.4 integration isomorphism, used on the simply connected rotation cover | Galilei cover, Lie algebra boosts V ⊕ translations A ⊕ time S with so(3) | cover ≃ ℝ⁷×S³, π₁=0. so(3)-invariants: V⊗A=1⊕3⊕5 gives one, Λ²V, Λ²A, V⊗S, A⊗S none; invariant 1-cochain S* has dS*=0: `H²(g,ℝ)` is 1-dimensional (mass) | Pass |

The rows of the previous review, of `e08abbd`, stand for every statement the change does not touch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M3.1 | CompactGroups (the spin labels of SU(2) and the circle characters) | RepresentationTheory/CompactGroups §§E.2, E.3, E.5 on main | yes: `Symⁿ(ℂ²)`, torus weights `e^(i(n−2k)θ)`, classification of the irreducibles | M3.3's changed paragraph cites only P.3, P.4 and Layer 4 of this roadmap |

- Changed passages read in full: 2 (the *Needs:* paragraphs of M3.1 and M3.3); P.4's items Smoothing, Lie extension, Integration and Whitehead lemmas reopened at this head: each object the two paragraphs name is stated there.
- `STATUS.md` and `PROGRESS.md` changed only through the merge of `main`; the change against the merge base is `README.md` alone, 41 insertions and 5 deletions, no heading removed, no Lean declaration touched.
- Cross-roadmap citations resolved: 1 (table above). Library declarations opened: none (the change names none).
- Dependency check: `depcheck: 119 roadmaps, 541 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against b25317fa05fd`.
- Elaboration of `Suggested.lean` at this head: 5 `sorry` warnings (lines 89, 137, 161, 234, 273), nothing else. Automatic checks: all pass; the gap inherited from main is C02.
- Seeded sample: no target of the sample lies in the two changed paragraphs; the sampled M3.5 was read against Brennich (1970) in the previous review and is unchanged.
- Pull-request text: the entry "NoncompactQuantumSymmetry: 6 → 5 (M3.1–M3.5)" agrees with the head; outside the roadmap folders the pull request changes only its fingerprint-change record.
- Filed text: none found.

Overlap check: read RelativisticQuantumFieldTheory, OperatorAlgebraDynamics, QuantumFoundations; nothing shared. No open pull request changes this roadmap or drops an id it cites, and this pull request drops none.

Source independence: changed passages only. 2 passages compared (the two *Needs:* paragraphs) with 0 sources, since they add no locator and no source wording; none shared. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Mackey's imprimitivity theorem and semidirect-product machine (Mackey 1958; Echterhoff 2010), and the unitary duals of the Euclidean, Galilei (Bargmann extension; Brennich 1970), Poincaré and rank-one de Sitter groups (Arends–Bang-Jensen–Frahm 2024). Rests on the README's summary and references, and on Brennich pp.138–146 as read.

Scope: mainstream mathematics — the change adds no target or source. Unitary representation theory: Echterhoff's chapter (Birkhäuser Oberwolfach Seminars, per its first page), Brennich (Ann. IHP A 13, 1970, read at Numdam); Mackey (Acta Math. 99, 1958) as the README cites it, not opened.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given by the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so the record's entry for this roadmap was not checked.
- Mackey1958: settled as uncertified, cited by locator only; not reopened.

## Source issues

- none

## For the human reviewers

- none
