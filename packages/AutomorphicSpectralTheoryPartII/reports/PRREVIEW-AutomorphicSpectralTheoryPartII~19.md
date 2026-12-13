# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `5d9c31d`: the *Needs:* lines of §§2.5 and 2.18 now cite SpectralManifolds as "Layer 3" where they said "SM3". That is the id the supplier's heading carries, and the layer states what the two sections use (the open mapping theorem for F-spaces and quotients by closed subspaces). No finding; two format notes, neither blocking (one carried from the previous review), and nothing is left for the human reviewers.

## N01 — The second Check of §5.8 compares two data at one place, where a twist already relates them

Unchanged since the previous review. The Check (line 1561) is true as written: `1+T²` and `1−2T+T²` differ. But occurrence (§5.1) allows a twist by `s ∈ (a_M^G)ℂ*`, which for the diagonal torus of `GL₂` multiplies the two values by `q^{−s}` and `q^{s}`: with `q^{−s} = −i` the pair `(i, −i)` becomes `(1, 1)`. One place therefore cannot show that the data lie in different classes. Two places `v`, `w` outside `T` with the same residue cardinality would: values `(i, −i)` at `v` and `(1, 1)` at `w` against `(1, 1)` at both need `q^{−s} = −i` and `q^{−s} = 1` at once.

## N02 — Four other passages still write "SpectralManifolds SM3"

The two *Needs:* lines now say "SpectralManifolds Layer 3", which is that roadmap's heading ("Layer 3: smooth projective modules, functions and spectral measure"); no heading or label of it reads "SM3". The route of §2.5 (line 607), the Layer 2 Dependencies (line 940), Scope and ownership (line 1587) and the supplier contract "From TauCetiRoadmap.SpectralManifolds" (line 1713, "Consume SM3") keep the old label, so one supplier layer has two names in this README. Writing "Layer 3" in those four places would make them agree; the contract could also name §§3.1–3.2, where the two results it describes are stated.

## Previous findings

- N01 — not repaired: the Check still reads "values `i` and `−i`, or 1 and 1, at a place outside `T`"; written again as N01 (a format note, not blocking).
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial table.** The diff changes no statement; the row is for the statement the changed lines cite the supplier for.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.5, quotient by the kernel is topologically the closed image (via SpectralManifolds §§3.1–3.2) | zero map from `V ≠ 0`; inclusion `ℓ¹ → ℓ²`; identity on `c₀₀`, `ℓ¹` norm to sup norm | zero map: `V/V = 0 ≅ {0}`, holds, not an embedding. `ℓ¹→ℓ²`: image not closed, `(1,…,1,0,…)/k` has norms 1 and `k^{−1/2}`, fails. `c₀₀`: norms 1 and `1/k`, fails without completeness | holds exactly under the stated hypotheses (Fréchet stages, closed image) | none |

The rows for untouched statements stand as in the previous review, of `5d9c31d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | SpectralManifolds Layer 3 | yes, "Layer 3: smooth projective modules, functions and spectral measure" | yes: §3.1 closed subspaces and quotients by closed subspaces of metrizable locally convex spaces; §3.2 open mapping for F-spaces and continuous inverse of a continuous linear bijection | on `main` and at this head; the layer's text is unchanged since `5d9c31d` |
| §2.18 | SpectralManifolds Layer 3 | yes, same heading | yes: §3.2 open mapping, used for the open surjection onto smooth `L²_w` | as above |
| §2.5 | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.7 | yes, five headings (2.1 to 2.4, "2.7 Smooth Fréchet representations and globalization") | yes, as in the previous review | that README changed by one line of citation ids since `5d9c31d` |
| §2.5 | AutomorphicSpectralTheory §0.11 | yes, "0.11 Nuclear Fréchet and LF test spaces" | yes: Fréchet and LF spaces | that README changed by five lines of citation ids since `5d9c31d`, none in §§0.11–0.15 |
| §2.18 | AutomorphicSpectralTheory §§0.11–0.15 | yes, five headings (0.11 to "0.15 Weak and strong meromorphic operator families") | yes, as in the previous review | as above |

- Source locators checked against the text: 0; the changed lines carry none, and no target of the seeded sample lies in a changed passage (§§2.5 and 2.18 are not in it).
- Cross-roadmap citations resolved: 5 (the table above); the tool's list of citations found nowhere is empty.
- Supplier text since `5d9c31d`: SpectralManifolds, AutomorphicFormsOnReductiveGroups and AutomorphicSpectralTheory changed only in how they write other roadmaps' ids; AdelicAlgebraicGroups is unchanged; no heading this README cites was renamed.
- Against `main`: the two changed lines now agree with `main`, which has "Layer 3" in both; the folder differs from the merge base by 138 lines (72 insertions, 66 deletions), no heading or layer removed, no Lean declaration changed.
- Changes outside the folder against `main`: all lie in roadmap folders that are the pull request's own; none elsewhere.
- Dependency check: `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else; the file is unchanged, and the pins are those the README names.
- Title and description: the paragraph on this roadmap (nine contracts cited, seven declared, the pins) holds at this head; the change is not one against `main`, so the description leaves nothing unstated.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. One other open pull request changes this roadmap and merges cleanly with this one. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared, since the changed lines are two supplier ids and hold no prose from a source; largest share bplzz, 49 of 93 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- Whether the base-change embedding of Cartan duals that GanGrossPrasadUnitaryGroups §6.3a uses satisfies the hypothesis of §0.11 at every involution of the real-form set was not computed; that section needs only the moderate clause.
- The description's counts for the whole pull request (106 units, 27 suppliers, 28 consumers) were not recounted here.

## Source issues

- none

## For the human reviewers

- none
