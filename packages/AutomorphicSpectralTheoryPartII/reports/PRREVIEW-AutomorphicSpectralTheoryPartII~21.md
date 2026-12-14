# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at a2703e5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a3c0f35`, and this round read the pull request's title and description against the folder's change from `main`. What the description says of this roadmap holds at this head: nine contracts become citations of new supplier units, seven stay declared, the two new sections §§0.11 and 5.8 are named, and the pins are those of the manifest. No finding; two format notes carried from the previous review, neither blocking, and nothing is left for the human reviewers.

## N01 — The second Check of §5.8 compares two data at one place, where a twist already relates them

Unchanged. The Check (line 1561) is true as written: `1+T²` and `1−2T+T²` differ. But occurrence (§5.1) allows a twist by `s ∈ (a_M^G)ℂ*`, which for the diagonal torus of `GL₂` multiplies the two values by `q^{−s}` and `q^{s}`: with `q^{−s} = −i` the pair `(i, −i)` becomes `(1, 1)`. One place therefore cannot show that the data lie in different classes. Two places `v`, `w` outside `T` with the same residue cardinality would: values `(i, −i)` at `v` and `(1, 1)` at `w` against `(1, 1)` at both need `q^{−s} = −i` and `q^{−s} = 1` at once.

## N02 — Four passages still write "SpectralManifolds SM3"

Unchanged. The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3", which is that roadmap's heading; the route of §2.5 (line 607), the Layer 2 Dependencies (line 940), Scope and ownership (line 1587) and the supplier contract (line 1713, "Consume SM3") keep the old label, so one supplier layer has two names in this README. Writing "Layer 3" in those four places would make them agree.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: the Check still reads "values `i` and `−i`, or 1 and 1, at a place outside `T`"; written again as N01 (a format note, not blocking).
- N02 — not repaired: lines 607, 940, 1587 and 1713 still read "SM3"; written again as N02 (a format note, not blocking).
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Verified sound

**Adversarial table.** The folder is unchanged, so the diff changes no statement; the rows are for the two sections the description names as new in this roadmap.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.11, pullback of a sharp symbol along an injective Weyl-compatible `ι` is sharp | diagonal `λ ↦ (λ, λ)`; zero map; retraction `ℓ(a,b) = (a+b)/2` on `U(1)×U(1)` | diagonal: `(μ₁⊗μ₂)(λ,λ) = μ₁(λ)μ₂(λ)`, sharp. Zero map: constant `μ(0) ≠ 0`, no decay on infinite `Y`. `ℓ(n,−n) = 0`: value `μ(0) = 1` at infinitely many lattice points | holds with injectivity; both negative controls fail as the Checks say | none |
| §5.8, second Check (`GL₂ × GL₂`, one place) | twist `q^{−s} = −i` of `(i, −i)` | `i·(−i) = 1`, `(−i)·i = 1`: the pair becomes `(1, 1)`; polynomials `1+T²` against `1−2T+T²` differ as stated | Check true; it does not separate twist classes (N01) | none required |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§2.1–2.4 | AdelicAlgebraicGroups §3.9 | yes, "3.9 Heights, fibres and volumes on parabolic quotients" | yes: the four labelled items (height, fibres, deep separation, volumes) each occur there | supplier folder unchanged since `a3c0f35` |
| §§4.1, 4.5–4.8 | AdelicAlgebraicGroups §4.15 | yes, "4.15 Central characters of a Levi subgroup at fixed level" | yes, as in the previous review | unchanged since `a3c0f35` |
| §§1.4–1.6, 3.x | AutomorphicFormsOnReductiveGroups §§2.10, 2.12–2.14 | yes, four headings | yes, as in the previous review | unchanged since `a3c0f35` |
| §5.8 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes, "AL.3.7.2 Strong multiplicity one for isobaric sums" | yes: equality almost everywhere determines the multiset of cuspidal constituents | unchanged since `a3c0f35` |

- Source locators checked against the text: 0; no passage changed, so no target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: the four rows above, and the citation resolver lists none found nowhere. Supplier text since `a3c0f35`: AutomorphicSpectralTheory changed in three lines (§1.10a, §6.24 and a contract; only how it writes AL.0.6.1 and one id repointed to AnalyticNumberTheoryPartI §2.3a, both headings present); SmoothRepresentationsOfLocalGroups changed in SR.3.5 and SR.6.1 only, not in SR.4.1–SR.4.2, which this README cites. No heading this README cites was renamed.
- Title and description against the head: gap tokens 16 at the merge base, 7 at the head (nine closed, the seven of D01 remain); the nine named contracts map to AdelicAlgebraicGroups §§3.9, 4.15 and AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13, 2.14 as the description says; AdelicAlgebraicGroups §3.1 carries the archimedean Cartan-involution condition and the admissibility of `K ∩ M_P(𝔸)` as described; the pins `f98bd9c` and `9a422c5` are those of the README's contract and of `lake-manifest.json`; the two headings the change adds (§§0.11, 5.8) are named in the description's paragraph on GanGrossPrasadUnitaryGroups; no heading, layer or Lean declaration is removed, and no supplier is added or dropped. The description leaves nothing about this folder unstated.
- Against `main`: 138 lines (72 insertions, 66 deletions), 0 headings removed, 2 added, no layer removed or retitled, no Lean declaration changed. Changes outside roadmap folders: none; every other folder changed is the pull request's own.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. One other open pull request changes this roadmap and merges cleanly with this one. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared, since no passage changed; largest share bplzz, 49 of 93 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- The description's counts for the whole pull request (149 declarations, 106 units, 27 suppliers, 28 consumers) were not recounted; only their sum (128 + 21 = 149) and the nine of this roadmap were checked.
- The description is longer than the quoted part; what follows the cut was not read.
- Whether the base-change embedding of Cartan duals that GanGrossPrasadUnitaryGroups §6.3a uses satisfies the hypothesis of §0.11 at every involution of the real-form set was not computed; that section needs only the moderate clause.

## Source issues

- none

## For the human reviewers

- none
