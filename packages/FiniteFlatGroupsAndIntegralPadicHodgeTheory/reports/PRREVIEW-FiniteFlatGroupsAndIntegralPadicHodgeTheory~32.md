# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at cc53cfa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `8d7f2ad`, together with the pull request's title and description read against this head. Accepted, with no finding: the one change, the torsion step of the proof sketch of §R07.4.15, now twists the coefficients by `σ` and the argument was recomputed and holds; the title and description agree with the head (36 declarations closed in 13 consumers, 35 units in 12 suppliers, 27 files). One small correction to the description and two format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — The description counts six units written for LocalGaloisDeformationRingsPartII, and its own table lists seven

In the note "Statements that are targets resting on a cited source", the sentence "The locators of the six units written for LocalGaloisDeformationRingsPartII were read in the arXiv texts …" does not match the table of new units, where seven units close declarations of that roadmap: §R07.4.42 of this roadmap, PadicLocalLanglandsForGL2Qp §4.12, LocalGaloisDeformationRings §§6.36, 6.37 and 8.20, ModpRepresentationsOfGL2OverLocalFields §5.7 and DeformationAndDerivedPatchingAlgebra §1.17. Each of the seven carries a source locator, so a reader cannot tell which one's locators were not read. Write "seven", or name the six and say of the seventh what was read (for §R07.4.42 the earlier reviews read LLHLM23, Lemma 7.2.10(1), but not LLHLM18, Lemma 3.11, which its proof refers to).

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

Untouched since the previous review. In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9; in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9308, 9333) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`), while the entry this pull request adds under the second states `f98bd9c`. Update the headings or drop the pins from them. The description says that this is so.

## Previous findings

The previous review, of `8d7f2ad`, raised no finding (no R-numbered point). Its small correction and format notes at this head:

- C01 (§R07.4.15 torsion proof) — repaired: "Since `φ(f)(u) = f^σ(u^p)` … `Z` and `Z′ = {x : x^p ∈ Z^σ}` agree off the roots of `E`, where `Z^σ` … is the image of `Z` under an automorphism of `C` extending `σ`" (lines 5864–5867). No new problem: recomputed below.
- N01 — not repaired: the `*Needs:*` line of §R07.4.42 still reads "§R07.4.1"; carried as N01.
- N02 — not repaired: both headings unchanged; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.4.15, torsion step (changed) | `I = (u − p[a])`, `a ∈ k ∖ F_p`; `I = (u)`; `I = (E)`, `E = u − p`; general `x ∈ Z` of maximal `|x| ≥ |π|` | `φ(I)𝔖 = (u^p − p[a^p])`: zeros `x^p = p[a^p] = σ(p[a])`, so `Z′ = {x^p ∈ Z^σ}`, not `{x^p ∈ Z}`; `(u)`: `d = pd` forces `d = 0`; `(E)`: `Z ∖ {p} = ∅`, `Z′ ∖ {p}` has `p` points, excluded; `|y| = |x|^{1/p} > |x| ≥ |π|`, so `y` is no root of `E` | holds; each step uses absolute values only, and `Z` lies in `K̄₀`, where every extension of `σ` is an isometry | none |
| §R07.4.15, descent `|x| < |π| ⇒ x = 0` (changed) | `x ≠ 0`, `|x| < |π|` | `x` is no root of `E`, so `x ∈ Z′`, `x^p ∈ Z^σ`, and `Z` has a point of absolute value `|x|^p < |π|`; iterating gives infinitely many absolute values `|x|^{p^m}` in the finite set `Z` | holds | none |

The rows for the untouched statements stand as in the previous review, of `8d7f2ad`.

The changed passage cites no other roadmap, so there is no table of supplier citations this round.

- Source locators read against the text: none new; the changed sentences add no locator (the BMS locators of §R07.4.15 are untouched).
- Library declarations opened: none; the changed passage names none.
- Cross-roadmap citations resolved: none in the changed passage.
- Dependency check: `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, unchanged since the base: exit status 0, 7 warning lines, no error. No statement touched, so no one-tactic probe.
- Seeded sample: none of the 15 targets lies in the changed passage or depends on it; not re-read.
- The pull request's text against the head. Gap tokens present at the merge base `c62fffa` and absent at the head, counted per README: 36 in 13 consumers (5+1+1+2+6+2+8+1+1+1+3+4+1), as the title says; the bullets give 32 + 2 + 2 = 36, with 6 citations of statements on main (3 in AdicCoefficientsAndComparisonsPartII, 1 in LocalGaloisDeformationRingsPartII, 2 in EnriquesSurfacesAndIntegralNonexistence) and 26 of new units (7+2+2+2+3+4+1+1+1+1+1+1); no README gains a token. The table of new units sums to 35 in 12 suppliers and its row for this roadmap lists exactly the 11 headings the folder gains. 24 README files and 3 `Suggested.lean` files changed, as stated; nothing changes outside the 24 folders. The two notes on §R07.4.15 (the formula `x ↦ c_E E^{−1}φ(x)`, line 5851, and the torsion step with `Z^σ`) describe the head; the note on the two older pins in the library headings is true of lines 9308 and 9333. The description was read whole, as it stands on the pull request.
- Record: 7 layers at the merge base, none removed or retitled; 0 headings removed, 11 added; no Lean declaration removed or restated. The folder's 7 deleted lines are the formula, the four lines of the torsion step and two list lines that gain a sentence.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; nothing shared beyond what the earlier reviews record (PrismaticCohomologyPartII owns the Breuil–Kisin twist, PadicLocalLanglandsForGL2Qp the `ℚ_p` classification; both cited). No open pull request drops an id this README cites; the open pull requests that change this folder merge cleanly with this one, and the two listed conflicts lie in other folders of this pull request. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests (the second to merge renumbers its addition and its citations); the description says so.

Source independence: changed passages only. 1 passage compared with 1 source (the torsion step of §R07.4.15 with Bhatt–Morrow–Scholze, Proposition 4.3 and its proof, as the earlier reviews read it), none shared: the root-counting argument is the roadmap's own wording. Largest share and contents not compared again, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read; Proposition 18 is checked only through Paškūnas, Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł (as in the previous review).
- LLHLM23 Lemma 7.2.10(1): its proof refers to LLHLM18, Lemma 3.11, not read (as in the previous review).
- Kisin 2006: recorded as uncertified; the changed passage does not cite it.
- The 15 seeded sample targets: untouched and unaffected, not re-read.
- The description's statements about the other 23 folders beyond the counts above (for example the eight reworded citations in PadicDifferentialEquationsAndRigidCohomology): left to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none
