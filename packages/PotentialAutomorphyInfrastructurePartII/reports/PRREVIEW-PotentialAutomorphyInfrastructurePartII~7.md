# Review of PotentialAutomorphyInfrastructurePartII (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `6efc72c`. The change replaces the declared archimedean gap of 0.10 by a citation of AutomorphicFormsOnReductiveGroups §2.26, in the *Needs:* line of 0.10 and in that supplier's contract; I checked §2.26 at this head against BLGGT14 Lemma 2.2.3 and against the route and Check of 0.10, the direction of supply, the elaboration and the pull request's text. The cited section exists, states what the route uses with the same hypotheses, and supplies downward with no cycle. There is no finding; one small correction (the *Needs:* line still lists all of Layer 2 beside §2.26, as the previous review noted) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The *Needs:* line of 0.10 still makes the section wait for all of AutomorphicFormsOnReductiveGroups Layer 2, although its route uses only §2.26 from that layer

An implementer of 0.10 reads from the *Needs:* line (line 232) "AutomorphicFormsOnReductiveGroups Layer 2 (real reductive representations), with §2.26 for the archimedean statement" that the whole layer is a prerequisite: globalization (§2.7), the unitary modules of §§2.18 and 2.21, Whittaker decay (§2.24). The route of 0.10 uses none of these. Its only archimedean input is BLGGT14 Lemma 2.2.3, which §2.26 states, and §2.26's own *Needs:* line already carries §§2.2–2.4, 2.6 and 2.10. The layer reference stood in for the statement while it was a declared gap.

The line would be exact as "AutomorphicFormsOnReductiveGroups §2.26 (conjugate self-duality of unitary modules of `GL_n` with half-integral parameter)"; the Layer 0 Dependencies paragraph (line 267), which also names "AutomorphicFormsOnReductiveGroups Layer 2", could name §2.26 the same way.

## N01 — Untouched text: README, Exact supplier contracts, From Mathlib and From Tau Ceti (lines 2038–2056)

Nine library citations carry a file line number after the declaration (for example `Mathlib/FieldTheory/AbsoluteGaloisGroup.lean:42`); the number drifts with the next library commit, and the declaration's name and file suffice.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| Contract (line 2157) against AutomorphicFormsOnReductiveGroups §2.26, `GL_1(ℂ)` | `π(z) = z^p z̄^q`, `p − q ∈ ℤ` | unitary: `p + q ∈ iℝ`; half-integral: `p + q ∈ ½ℤ`; so `p + q = 0`, `π = (z/|z|)^{2p}`, `π^c = π^{−1} = π^∨` | holds |
| same, `GL_1(ℝ)` | `|x|^s sgn^ε` | unitary `s ∈ iℝ`, half-integral `s ∈ ½ℤ`, so `s = 0`; `sgn^ε` self-dual, `c` trivial; `|·|^{it}`, `t ≠ 0`: dual `|·|^{−it}`, excluded | holds; hypothesis needed |
| same, `GL_2(ℝ)` | trivial module; complementary series `β ∈ (0, ½)`; `D_k(0)` | parameters `(½, −½)` self-dual; `(β, −β) ∉ ½ℤ` excluded; `D_k(0)`: `((k−1)/2, (1−k)/2)`, dual has central character `sgn^k` again, so self-dual | holds |
| same, unitarity dropped | `|·|^{1/2}` on `GL_1(ℝ)` | parameter `½ ∈ ½ℤ`; `π^c = |·|^{1/2}`, `π^∨ = |·|^{−1/2}` | fails without unitarity; contract keeps it |
| Contract against BLGGT14 Lemma 2.2.3 | hypotheses, conclusion | source: irreducible, unitary, admissible, half-integral parameter, `π^c ≅ π^∨`, proof by Tadić's classification; contract: the same four hypotheses and conclusion | agree (BLGGT14 lines 1631–1659) |
| 0.10 route, twist step using §2.26 | `π′ = π ⊗ ‖det‖^{−w/4}`, `w = wt(χ)` even | `π′^c ≅ π′^∨` gives `π^c ⊗ |det|^{−w/4} ≅ π^∨ ⊗ |det|^{w/4}`, so `π_v^c ≅ π_v^∨ ⊗ |det|_v^{w/2}` | matches README line 230 and BLGGT14 line 1698 |
| Check of 0.10 (line 238) against §2.26's Checks | `(z/|z|)^k |z|^{it}`, `z = re^{iθ}` | `r^{it}e^{ikθ} = z^{(k+it)/2} z̄^{(−k+it)/2}`; `t = 0`: `π^c = (z/|z|)^{−k} = π^∨`; `t ≠ 0`: `|z|^{it}` against `|z|^{−it}` | true; agrees with supplier's `(m/2, −m/2)` |
| *Needs:* line 232, direction | merge order, reverse citation | supplier at position 66, this roadmap at 306; supplier names this roadmap only as a user of §2.26 (its downstream list) | no upward edge, no cycle |
| *Needs:* line 232, extent | what the route takes from Layer 2 | only §2.26; §§2.7, 2.18, 2.21, 2.24 unused | wider than needed: C01 |

- Previous review (at `34bb553`): accepted with no finding, so nothing to repair. Its C01 and N01 are unchanged at this head and stand above. The folder is identical to the head it read; the supplier's README changed since (54 lines), but no hunk touches §2.26 (heading at line 648, statement, *Needs:* and four Checks reread in full).
- Source locators checked against the text: 1 (BLGGT14 Lemma 2.2.3, printed p. 36, statement at BLGGT14 lines 1631–1635, proof 1636–1659, use in Lemma 2.2.4 at 1692–1698). None of the 15 seeded targets lies in a changed or affected passage: 0.10 is not sampled and no sampled section cites 0.10 or the supplier's Layer 2.
- Cross-roadmap citations resolved: 1 (AutomorphicFormsOnReductiveGroups §2.26 at this head, with its *Needs:* line §§2.2, 2.3, 2.4, 2.6, 2.10 and its downstream list).
- Declared gaps: `gap:unitary-dual-conjugate-self-duality` no longer occurs in the README; it is a citation of an existing section, not a gap written as if supplied. The board's design plan still lists the slug.
- Other open pull requests: #4867 and #4629 change other lines of this README; a trial merge of #4867 with this head merges this README automatically (its conflicts lie in three other folders), and neither touches line 232 or line 2157.
- Library declarations opened: none new; the change touches no Lean statement. `Suggested.lean` is unchanged, declares nothing (its docstring names each headline as not statable), so the one-tactic probe and the `#check @name` comparison have nothing to run on.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 36 roadmaps, 175 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. `lake env lean` on `Suggested.lean` exits 0 with no message. The pull request changes 37 README files, all in roadmap folders of its own.
- Pull request text: the description lists §2.26 among the new units of AutomorphicFormsOnReductiveGroups and counts this gap among those that become citations; nothing in it contradicts this folder at the head. Incremental review: no downstream-use line.

Overlap check: read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure; the one object the change touches, conjugate self-duality of half-integral unitary modules of `GL_n`, is owned by AutomorphicFormsOnReductiveGroups §2.26 and cited here; nothing else shared.

Source independence: changed passages only; 2 passages (the contract at line 2157, the *Needs:* line 232) compared with 1 source (BLGGT14 Lemma 2.2.3 and proof), longest shared run 5 words, the standard phrase for the parameter hypothesis; none copied. No layer added, removed or reordered, so the arrangement was not compared.

Research link: 0.10 is Lemma 2.2.4 of Barnet-Lamb–Gee–Geraghty–Taylor (2014); the roadmap's headlines are the lifting theorems of Thorne (2012, 2015, 2017), Allen–Newton–Thorne (2020), Newton–Thorne (2021, 2023) and the `R = T` theorem of Liu–Tian–Xiao–Zhang–Zhu (2021), used for symmetric power functoriality. Rests on the README's Summary and References.

## Not verifiable

- The seeded-sample locators were not reopened: none lies in changed or affected text.

## Source issues

- none

## For the human reviewers

- none
