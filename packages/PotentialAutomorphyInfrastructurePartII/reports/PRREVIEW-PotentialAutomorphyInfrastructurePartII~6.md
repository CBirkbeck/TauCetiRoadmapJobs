# Review of PotentialAutomorphyInfrastructurePartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `6efc72c`. The change turns the declared archimedean gap of 0.10 into a citation of AutomorphicFormsOnReductiveGroups §2.26, in the *Needs:* line of 0.10 and in that supplier's contract. §2.26 exists at this head and states exactly what the route of 0.10 uses (BLGGT14 Lemma 2.2.3), with the same hypotheses and the same notion of half-integral parameter. It supplies in the right direction and creates no cycle. There is no finding. There is one small correction, that the *Needs:* line still lists the whole of Layer 2 next to §2.26, and one format note on untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* line of 0.10 still makes the section wait for all of AutomorphicFormsOnReductiveGroups Layer 2, although its route uses only §2.26 from that layer

The tools read every reference in a *Needs:* line as a need. The line of 0.10 (line 232) reads "AutomorphicFormsOnReductiveGroups Layer 2 (real reductive representations), with §2.26 for the archimedean statement", so 0.10 now waits for all of that layer: globalization (§2.7), the unitary modules of split G₂ and PGSp₆ (§§2.18, 2.21) and Whittaker decay (§2.24). The route uses none of them. Its only archimedean input is BLGGT14 Lemma 2.2.3, which §2.26 states, and the *Needs:* line of §2.26 already brings in §§2.2–2.4, 2.6 and 2.10 for the parameter and the classification. The layer reference stood in for the statement while it was a declared gap.

One option would be "AutomorphicFormsOnReductiveGroups §2.26 (conjugate self-duality of unitary modules of `GL_n` with half-integral parameter)", or `§§2.2, 2.26` if you want the Harish-Chandra parameter named. The Layer 0 Dependencies block (line 267) could name §2.26 in the same way.

## N01 — Untouched text: README, Exact supplier contracts, From Mathlib and From Tau Ceti (lines 2038–2056)

Nine library citations put a file line number after the declaration, for example `Mathlib/FieldTheory/AbsoluteGaloisGroup.lean:42`. These numbers go stale with the next commit, and the declaration name with its file is enough.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| Contract (line 2157) = AutomorphicFormsOnReductiveGroups §2.26, `GL_1(ℂ)` | `π(z) = z^p z̄^q`, `p − q ∈ ℤ` | unitary ⇒ `p + q ∈ iℝ`; half-integral ⇒ `p + q ∈ ½ℤ ∩ iℝ = {0}`; `π = (z/|z|)^{2p}`, `π^c = π^{−1} = π^∨` | holds |
| same, `GL_1(ℝ)` | `|x|^s sgn^ε`; `|·|^{it}`, `t ≠ 0` | unitary `s ∈ iℝ`, half-integral `s ∈ ½ℤ` ⇒ `s = 0`, `sgn^ε` self-dual (`c` trivial); `|·|^{it}`: parameter `it ∉ ½ℤ`, dual `|·|^{−it}` | holds; hypothesis needed |
| same, `GL_2(ℝ)` | trivial module; `Ind(|·|^β, |·|^{−β})`, `0 < β < ½`; `D_k(0)` | `(½, −½)` self-dual; `(β, −β) ∉ ½ℤ`, excluded; `((k−1)/2, −(k−1)/2)`, central character `sgn^k` equals its dual's | holds |
| same, unitarity | `|·|^{1/2}` on `GL_1(ℝ)` | parameter `½ ∈ ½ℤ`, dual `|·|^{−1/2}` not isomorphic | unitarity needed; supplier's Check agrees |
| Contract against BLGGT14 Lemma 2.2.3, p. 36 | notion of half-integral | source: half the cocharacter lattice of a maximal torus of the complexified group; `GL_n(ℂ)` complexifies to `GL_n × GL_n`, lattice `ℤ^n × ℤ^n`; supplier: both tuples in `½ℤ` | same notion; Tadić's classification is the proof's input (BLGGT14 line 1646) |
| 0.10 route, twist step | `π′ = π ⊗ ‖det‖^{−w/4}`, `w = wt(χ)` even | `π′^c ≅ π′^∨` ⇒ `π^c ⊗ ‖det‖^{−w/4} ≅ π^∨ ⊗ ‖det‖^{w/4}` ⇒ `π^c ≅ π^∨ ⊗ ‖det‖^{w/2}`; `w/4 ∈ ½ℤ` | matches source conclusion (BLGGT14 line 1698) |
| Check at line 238 against §2.26 | `z = re^{iθ}`, `(z/|z|)^k |z|^{it}` | `= r^{it}e^{ikθ} = z^{(k+it)/2} z̄^{(−k+it)/2}`; `t = 0`: `π^c = (z/|z|)^{−k} = π^∨`; `t ≠ 0`: `|z|^{it}` against `|z|^{−it}` | correct; agrees with supplier's `(m/2, −m/2)` Check |
| *Needs:* line 232, direction | merge order, reverse citations | supplier at line 66 of the order, this roadmap at 306, both on main; §2.26 needs §§2.2–2.4, 2.6, 2.10; supplier names this roadmap only as a consumer | no cycle, no upward edge |
| *Needs:* line 232, extent (C01) | what the route takes from the supplier | only the archimedean statement; Layer 2 also holds §§2.7, 2.18, 2.21, 2.24, all unused | wider than needed: C01 |

- Previous review: accepted with no open finding, so there was nothing to repair.
- Source locators checked against the text: 1. BLGGT14 Lemma 2.2.3, p. 36: the statement is at BLGGT14 lines 1631–1635, the proof with Tadić's classification at lines 1636–1659, and the use in the proof of Lemma 2.2.4 at lines 1692–1698. None of the 15 seeded targets lies in a changed or affected passage: 0.10 is not in the sample, and no sampled section cites 0.10, §2.26 or Layer 2 of the supplier.
- Cross-roadmap citations resolved: AutomorphicFormsOnReductiveGroups §2.26 at this head (`TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md`, heading at line 648), with its *Needs:* line and its downstream list, which names this roadmap's use of §2.26. A search of main and every open head for the lemma (half-integral Harish-Chandra parameter, BLGGT14 Lemma 2.2.3) finds only §2.26 and this roadmap.
- Declared gaps: `gap:unitary-dual-conjugate-self-duality` is now a citation of an existing section, so it is not a gap written as if supplied. The board's design plan still lists the slug, and the README no longer does.
- Other open pull request on this roadmap: #4629 changes other lines of this README. A three-way merge of its copy with this head gives 0 conflicts, and #4629 adds no §2.26 to AutomorphicFormsOnReductiveGroups.
- Library declarations opened: `Field.absoluteGaloisGroup` (pinned Mathlib, `Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`), for N01. The change touches no Lean statement.
- Automatic checks: the worker's run passes, including the targeted build. My own gate run shows 0 on every counter except the count of changes outside the folder, which lists the pull request's own folders (below). Dependency check: `depcheck: 48 roadmaps, 196 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Nothing changes outside the 37 roadmap folders of the pull request.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. `Suggested.lean` is unchanged and declares nothing, so the one-tactic probe and the `#check @name` comparison have nothing to run on. This is an incremental review, so no downstream-use line is written.

Overlap check: I read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII and PotentialAutomorphyInfrastructure (scope and ownership) and searched all of them for the archimedean lemma. The only object the change touches is the conjugate self-duality of half-integral unitary modules of `GL_n`. Its owner is AutomorphicFormsOnReductiveGroups §2.26, which cites the unitary dual of §2.6 (the sole owner of that classification), and this roadmap cites it. Nothing else is shared.

Source independence: changed passages only. I compared 2 passages with 1 source: the contract at line 2157 and the *Needs:* line 232 against BLGGT14 Lemma 2.2.3 and its proof (BLGGT14 lines 1631–1659). The longest shared run is 5 words, the standard phrase for a half-integral Harish-Chandra parameter. Nothing is copied. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 0.10 is Lemma 2.2.4 of Barnet-Lamb–Gee–Geraghty–Taylor (2014), used in potential automorphy arguments. The roadmap's headlines are the lifting theorems of Thorne (2012, 2015, 2017), Allen–Newton–Thorne (2020) and the integral `R = T` theorem of Liu–Tian–Xiao–Zhang–Zhu (2021), which feed symmetric power functoriality. This rests on the README's Summary and Downstream consumers.

## Not verifiable

- The seeded-sample locators outside the change were not reopened. The change does not touch them, and earlier reviews checked them.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its own roadmap folders exists so that no file slips into the repository without a review. Run without the pull request's list of its folders, it flagged the 36 other roadmap folders this pull request revises. Each of those folders belongs to this pull request and gets its own review, so none of them is a change outside it.

## Source issues

- none

## For the human reviewers

- none
