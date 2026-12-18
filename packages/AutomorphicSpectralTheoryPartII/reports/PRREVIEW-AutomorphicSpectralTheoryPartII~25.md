# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at a9a8991)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `05a3627`, so this round reads the title and description against this head. The small correction of the previous review is repaired: the description now says that `Suggested.lean` drops three theorems and seven definitions and states no theorem, and that Tau Ceti realises §§0.1–0.3. Every sentence of the description about this roadmap agrees with the head. No finding and no small correction; the two format notes of the previous review are carried, neither blocking. Nothing is left for the human reviewers.

## N01 — The second Check of §5.8 compares two data at one place, where a twist already relates them

Unchanged. The Check (line 1567) is true as written: `1+T²` and `1−2T+T²` differ. But occurrence (§5.1) allows a twist by `s ∈ (a_M^G)ℂ*`, which for the diagonal torus of `GL₂` multiplies the two values by `q^{−s}` and `q^{s}`: with `q^{−s} = −i` the pair `(i, −i)` becomes `(1, 1)`. One place therefore cannot show that the data lie in different classes. Two places `v`, `w` outside `T` with the same residue cardinality would: values `(i, −i)` at `v` and `(1, 1)` at `w` against `(1, 1)` at both need `q^{−s} = −i` and `q^{−s} = 1` at once.

## N02 — Four passages still write "SpectralManifolds SM3"

Unchanged. The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3", which is that roadmap's heading; the route of §2.5 (line 613), the Layer 2 Dependencies (line 946), Scope and ownership (line 1593) and the supplier contract (line 1719, "Consume SM3") keep the old label, so one supplier layer has two names in this README. Writing "Layer 3" in those four places would make them agree.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the description now reads "Tau Ceti realises §§0.1–0.3, which keep their statements and name the declarations on *In Tau Ceti:* lines; `Suggested.lean` drops their three theorems and seven definitions and states no theorem".
- N01 — not repaired: the Check still reads "values `i` and `−i`, or 1 and 1, at a place outside `T`"; written again as N01 (a format note, not blocking).
- N02 — not repaired: lines 613, 946, 1593 and 1719 still read "SM3"; written again as N02 (a format note, not blocking).
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Verified sound

**Adversarial table.** The folder's diff since `05a3627` is empty, so no statement changed. The rows are for the two sections the description names as new in this roadmap (§§0.11 and 5.8), with the values of their Checks recomputed.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.11, the condition `ι(Y_{ϑ₁}) ⊂ Y_{ϑ₂}` is needed | `ι(z) = z/2` on `U(1)`, `f(z) = exp(z²)sin(πz)/(πz)`, at `w = 2n+1` | `f(w/2) = exp((2n+1)²/4)·sin(π(n+½))/(π(n+½)) = exp((2n+1)²/4)(−1)ⁿ/(π(n+½)) ≠ 0` at infinitely many lattice points; `ι(ℤ) = ½ℤ ⊄ ℤ` | Check true; pullback not sharp | none |
| §0.11, composition with a retraction need not be sharp | `ℓ(a,b) = (a+b)/2`, same `f`, at `(n, −n)` | `f(ℓ(n,−n)) = f(0) = 1` (removable value) at every `n`; `ℓ(z,z) = z`, a retraction of the diagonal | Check true | none |
| §0.11, injectivity is needed | zero map, seed with `μ(0) ≠ 0` | pullback is the constant `μ(0)`, nonzero at every point of an infinite `Y_{ϑ₁}` | Check true | none |
| §5.8, Satake polynomials of the Check | values `(i, −i)` and `(1, 1)` | `(1−iT)(1+iT) = 1 − i²T² = 1+T²`; `(1−T)² = 1−2T+T²`; product of values 1 in both | differ, central value equal; see N01 for the twist | none |

The rows for untouched statements stand as in the previous review, of `05a3627`.

- No section of the folder changed, so the table of supplier citations of changed sections has no row. The suppliers' sections the description names for this roadmap were opened at this head: AdelicAlgebraicGroups §3.9 ("Heights, fibres and volumes on parabolic quotients") and §4.15, AutomorphicFormsOnReductiveGroups §§2.10 and 2.12–2.14, AutomorphicLFunctionsAndLocalFactors AL.3.7.2; all present, and none changed since `05a3627`.
- Title and description against the head (the live text, read in full): 16 distinct contract labels on `main`, 7 at this head, and none of the nine labels the description lists occurs at the head; AdelicAlgebraicGroups §3.9 is cited in Scope and ownership (line 1595); the Tau Ceti contract (line 1613) names the pins `f98bd9c` and Mathlib `9a422c5`, which are those of the manifest; `Suggested.lean` has an empty namespace; §§0.5, 2.15a, 3.1, 3.3–3.4, 3.8–3.10, 4.3, 5.3, 0.11 and 5.8, which the paragraph on GanGrossPrasadUnitaryGroups cites, all exist; "51 README files and fifteen Lean files" agrees with the diff from the merge base (51 and 15), which touches no other file; the list of new units gives "§0.11, §5.8"; the merge-order block names the one other pull request that changes this roadmap. The description has no summary block.
- Against `main`: 259 lines, 0 headings removed, 2 added, no layer removed or retitled; 10 Lean declarations removed, as the description says.
- Dependency check: `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Run again here, the only refusals are for the other roadmap folders of this pull request, which are its own. Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: no error and no warning (the file has no declaration, so there is no signature to compare).
- Source venues verified from the publishers' Crossref records: 3 (bplzz, bpcz, bernstein). No target of the seeded sample lies in a changed passage.
- Files changed outside the folder since `05a3627`: a merge of `main` and review repairs in other roadmap folders of this pull request, each with a review of its own; no supplier section this README cites changed.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. One other open pull request changes this roadmap and merges cleanly with this one. The ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared; largest share bplzz, 49 of 93 locators, as in the previous review; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

Scope: mainstream mathematics — headline targets are in Beuzart-Plessis–Liu–Zhang–Zhu, Annals of Mathematics 194 (2021), with Beuzart-Plessis–Chaudouard–Zydor, Publ. math. IHÉS 135 (2022), and Bernstein, J. Geom. Phys. 5 (1988); venues verified from Crossref records. No cited author is the pull request's author.

## Not verifiable

- The description's counts for the whole pull request (186 declarations, 106 units, 27 suppliers, 28 consumers) were not recounted.
- The published venue of Lapid's text was not verified; the README cites it as an ESI preprint.

## Source issues

- none

## For the human reviewers

- none
