# Review of SchemeKTheoryOperations (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f141f54`. The one changed line, §6.3.1's *Needs:* citation of ReductiveGroups for split integral groups, now cites §§9B and 9B.1. That is correct: at this head ReductiveGroups states, as §9B.1's target, that the constructed group scheme is split reductive. The citation creates no cycle, and no other citation in this README points at an item the pull request moves. The roadmap is accepted with three small corrections and no format notes, none blocking. The first is a sibling citation in §6.3.1 that the change left behind. The second is a description written for a larger head. The third, in untouched text, is four citations of the wrong SchemeAndStackFoundations section. Two licence questions are left for the human reviewers.

## C01 — The PID comparison in §6.3.1 still cites ReductiveGroups §9B alone for the split integral groups that the changed line now cites as §§9B and 9B.1

After the change, the two *Needs:* lines of §6.3.1 cite the same object, "split integral groups", by different sections. A reader cannot tell whether the generic-fibre and residue comparison over a PID depends on §9B.1. At this head, ReductiveGroups moves the statement that the Kostant toral closure is a split reductive group scheme with root datum Ψ out of §9B's first bullet. That bullet now says it "is the target of §9B.1", and §9B.1 states it as "§9B's headline target". The comparison is a theorem about split reductive groups over A, so it uses that statement exactly as the changed paragraph does.

Smallest change, in the *Needs:* line after the PID paragraph (line 2226): "ReductiveGroups §§9B, 9B.1 and 10B, split integral groups and Weyl lattices." The citation in §6.3.2 (line 2244, "§9B, integral group schemes") is about `GL_n` and its coordinate Hopf algebra and can stay.

## C02 — The description describes a larger head than this one

A reader of the description expects changes that this head does not make. It opens "In 107 roadmaps a section stated a need on a section that … needed it back". It then describes edits to BelyiMaps §§9.1C and 10.5, FuchsianOrbifolds, AdelicAlgebraicGroups §§1.6, 3.4 and 5.4, KleinianGroups and the "79 roadmaps" list.

At this head the pull request changes 42 files in 41 roadmap folders, and none of those five roadmaps is among them. For example, BelyiMaps §9.1C still ends its *Prerequisites:* with the negation the description says it removes (BelyiMaps README, line 3534). This roadmap's own change is covered only by "Eighteen other READMEs: a citation follows the material it uses to its new number."

The repair is to restrict the description to the folders this head changes. For this roadmap it could add: "SchemeKTheoryOperations §6.3.1 cites ReductiveGroups §§9B and 9B.1 for split integral groups, since the split-reductive target of §9B is now stated in §9B.1."

## C03 — Untouched text: four *Needs:* lines cite SchemeAndStackFoundations §5.4 for cycles, Chow groups and length divisors, which are in its §5.1

A reader who follows these citations lands on projective bundles and Chern classes. The places are §3.7 (line 1060, "length divisors") and §4.5 (line 1470, "length divisors"; line 1478, "cycles and rational equivalence"). The others are §7.1 (line 2854, "Chow groups") and, for "cycles", the Dependencies list at line 3114.

SchemeAndStackFoundations §5.4 is "Projective bundles and Chern classes" and does not mention lengths. Its §5.1, "Rational equivalence, Chow groups and the divisor class comparison", holds `RatEquiv`, `AlgebraicCycle.div` and `Scheme.ord`. This was the same at `f141f54`, and the pull request does not touch these lines. The repair, for a separate pull request, is to cite §5.1 in those four lines and add §5.1 to the list at line 3114.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Changed line: ReductiveGroups §9B.1's target, constructed group split reductive with datum Ψ, cited for split integral groups | simply connected A₁; root-free `X=ℤ` | SL₂: dimension rank X+\|Φ\| = 1+2 = 3; over 𝔽₂ charts D(a), D(c): 4+4−2 = 6 = \|SL₂(𝔽₂)\|. `X=ℤ`: 𝔾_m, dimension 1, Ω=T=G | agree; stated at head under §9B.1 | none |
| Description: "a citation follows the material it uses to its new number" | ReductiveGroups at `f141f54` and at head | Split-reductive target: §9B's first bullet at merge base; §9B.1 at head ("§9B's headline target"); line 2206 adds 9B.1 | agree | none |
| §6.3.1 split-torus characters `K₀Rep(T_A) ≅ K₀(A)[X]` | `A=ℤ[√−5]`, X=0; `A=ℤ`, X=ℤ | X=0: K₀(A)=ℤ⊕ℤ/2, `[I]−[A]≠0`, rank 1−1=0. A=ℤ: `ℤ[t^±1]`, weight line n ↦ tⁿ | agree with its Checks | none |
| §6.3.1 generic-fibre and residue decomposition over a PID (C01) | trivial G over ℤ; 𝔾_m over ℤ | Trivial: G₀=ℤ → G₀(ℚ)=ℤ iso; `[𝔽_p] ↦ [ℤ]−[ℤ]=0`. 𝔾_m: `ℤ[t^±1]` on both sides | agree | C01, citation only |
| §3.7 `ord_y(f)=ℓ(O_y/a)−ℓ(O_y/b)` (C03) | `O_y=ℤ_(p)`, `f=p²/p` | `ℓ(ℤ_(p)/p²)−ℓ(ℤ_(p)/p)=2−1=1=v_p(p)` | agree; provider is SchemeAndStackFoundations §5.1 | C03 |
| `IsPerfectComplex.exists_strictlyPerfect` | X = Spec k; X = ∅ | Spec k: E ≃ ⊕Hⁱ(E)[−i], bounded, finite free. ∅: every complex 0, take P=0 | agree | none |
| `groupHomology_stabilizeGL_of_ringKrullDim_le` | R=ℤ (d=1), m=1, n=2,3 | n=2: `(ℤ/2)²→ℤ/2` by det, onto (claimed), not injective (not claimed). n=3: `ℤ/2→ℤ/2` bijective (claimed) | agree | none |
| `groupHomology_stabilizeGL_of_isSemisimpleRing` | R=𝔽₂, m=1, n=1,2,3 | n=1: `0→ℤ/2`, nothing claimed. n=2: `H₁(S₃)=ℤ/2→H₁(GL₃(𝔽₂))=0`, onto. n=3: `0→0`, bijective | agree | none |

- Incremental scope: 1 changed line (§6.3.1 *Needs:*); 0 headings and 0 Lean declarations changed. The README at `f141f54` and at the head both have 7 layers, none removed or retitled. The previous review (of another pull request) had no findings to check.
- Affected text read: the other two ReductiveGroups citations in §6.3 (lines 2226 and 2244), and every citation of the four other suppliers this pull request edits. Those edits are SchemeAndStackFoundations §§0.13–0.14, 1.7, 2.18 and 5.2 → 5.13 (`chow_affine_bundle`); GeneralAlgebraicKTheory §1.8 → §7.9; StableHomotopyKTheory §§6.1–6.2; and EnhancedDerivedSheaves E0 and Section 0.1. None of this roadmap's citations points at a moved item.
- Cross-roadmap citations resolved: ReductiveGroups §9B (README line 4540) and §9B.1 (line 4621), at this head and at `f141f54`. Open heads #4186, #4189, #4355 and #4396 carry the same line 2206; #2772's head leaves it alone. No cross-roadmap citation of the README is missing on main or at the open heads.
- Source locators newly checked: 0. The changed line carries no locator, and no target of the seeded sample falls in changed or affected text. Pinned declarations opened: 0.
- Automatic checks: rerun, every check 0 except the check for files changed outside the folder (set aside below). The dependency check prints `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`, with no UPWARD or CYCLE line. ReductiveGroups is on main and never cites this roadmap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeKTheoryOperations/Suggested.lean` gives three `sorry` warnings (lines 74, 92, 110) and nothing else. The file is unchanged since `f141f54`; its 5 elaborated signatures keep the binders of their README statements. Downstream-use check: not run (incremental review).
- Overlap check: read GeneralAlgebraicKTheory, KTheoryFiniteLocalFields and MotivicEtaleKTheory. This roadmap owns the exact integral representation rings (§6.3), and KTheoryFiniteLocalFields consumes them. GeneralAlgebraicKTheory's complex representation ring of a finite group is another object. Nothing else is shared, and no open pull request drops an id this roadmap cites.
- Source independence: changed passages only. 1 passage changed (a supplier citation, no source wording) and 0 comparisons were needed; the largest share is Weibel, 209 of 732 linked locators. No layer was added, removed or reordered, so the earlier contents comparison stands.
- Research link: Layers 1–5 build Thomason–Trobaugh K-theory of qcqs schemes (TT90, 1990) with localisation, Bass and Bloch's formula (Quillen, 1973). Layer 6's λ-structures and Adams operations are those of Soulé and Gillet–Soulé (GS87, 1987), and §6.7 is van der Kallen's stability theorem (Kal80, 1980). This rests on the README summary and its references.

## Not verifiable

- The description's claim that no cycle remains among the stated needs of the whole tree: only this roadmap's dependency check was run.
- Gillet.1981: settled as uncertified and cited by locator only; no changed passage depends on it.

Automatic checks set aside as false positives: rerun against main, the check for files changed outside the folder lists 41 files. All of them belong to the 40 other roadmap folders this pull request revises, each of which has its own review.

## Source issues

- none

## For the human reviewers

- **Licence.** The README links TT90 to a copy on gwern.net, a third party's site (`TauCetiRoadmap/SchemeKTheoryOperations/README.md` line 270 and others). Open #2772 removes the Quillen and Schlichting third-party links but keeps this one.
- **Licence.** Quillen is linked at another person's university page (line 937) and Schlichting at another author's page (line 233). The host status of these copies is unsettled at this head.
