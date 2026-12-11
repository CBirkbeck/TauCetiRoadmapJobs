# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at 8d7f2ad)

**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `e8a2a56`, together with the pull request's title and description read against this head. Accepted, with no finding: the two repairs (the Barthel–Livné reference entry and Schröer's hypothesis in §R07.6.12) are correct and were checked against the texts they name, and the title and description agree with the change (34 declarations closed in 13 consumers, 35 units in 12 suppliers, 27 files). One small correction and two format notes are carried over from the previous review, all in untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: §R07.4.15, the torsion proof forgets that base change along `φ` twists the coefficients

For a separate pull request: the sentence is not part of this change and nothing in the change depends on it. The proof sketch (line 5865) says the zero sets of `𝔖/I` and `𝔖/φ*I` satisfy `Z′ = {x : x^p ∈ Z}` off the roots of `E`. But `φ(f)(u) = f^σ(u^p)`: for `I = (u − p[a])` with `a ∈ k ∖ F_p`, `φ(I) = (u^p − p[a^p])`, whose roots satisfy `x^p = p[a^p]`, not `x^p ∈ Z = {p[a]}`. The argument survives, since it uses only absolute values and any extension of `σ` to `K̄` preserves them. Write `Z′ = {x : x^p ∈ Z^σ}`, with `Z^σ` the zero set of `I^σ`. The pull request's description already records the point.

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9; in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9305, 9330) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`), while the entry this pull request adds under the second states `f98bd9c`. Update the headings or drop the pins from them. The description says that this is so.

## Previous findings

The previous review, of `e8a2a56`, raised no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 (Barthel–Livné entry) — repaired: Theorems 30, 33–34 and Corollary 36 as Hu (pp. 16, 29–30) and Breuil–Paškūnas (pp. 43–44) cite them; "Proposition 18 as … Paškūnas … (proof of Proposition 5.16, p. 57 of arXiv:1005.2008v3), cites it", with the Colmez–Dospinescu–Nizioł discrepancy stated.
- C02 (Schröer's hypothesis) — repaired: "(Schröer 2021, Proposition 4.2, pp. 15–16, for local `L` over a perfect field.)"
- C03 (§R07.4.15 torsion proof) — not repaired: "`Z′ = {x : x^p ∈ Z}` agree off the roots of `E`" (line 5865); untouched text, carried as C01 above.
- N01 — not repaired: for example the `*Needs:*` line of §R07.4.42 still reads "§R07.4.1"; carried as N01.
- N02 — not repaired: both headings unchanged; carried as N02.

The previous review's question (which Barthel–Livné paper holds Proposition 18) is answered by the repair: Paškūnas 2013 cites "[1, Prop 18]" with [1] the Duke 1994 paper, in agreement with Hu and Breuil–Paškūnas on Prop. 8 and Th. 19; the README now records that Colmez–Dospinescu–Nizioł attach the numbers to the 1995 paper.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.5.16 (cited by the changed reference entry) | `π′ = I(σ)`; `π′ = 0`; `π′ = ker ψ ≠ 0` as Paškūnas uses it | codim `0`; `Tᵐf` independent, infinite codim; Paškūnas p. 57: `(Ker ψ)^{I₁}` of finite codimension in `(c-Ind σ)^{I₁}`, from "[1, Prop 18]", [1] = Duke 1994 | holds; attribution to the Duke paper supported | none |
| §R07.6.12 (changed parenthesis) | `k` perfect not algebraically closed; `k` imperfect | Schröer fixes a perfect `k`, `L = L_mult × U`; README's (b) uses `L = L_lr ⊕ L_ll` over perfect `k`; imperfect `k` excluded on both sides | parenthesis now matches the source | none |

The rows for the untouched statements stand as in the previous review, of `e8a2a56`.

No changed passage cites another roadmap, so there is no table of supplier citations this round.

- Source locators read against the text: 1 new (Paškūnas, arXiv:1005.2008v3, proof of Proposition 5.16, printed p. 57: its text lines 2584–2602, bibliography line 7208; the same text gives Prop. 8, Thm. 30, Thm. 33 to [1] at lines 2369, 2407, 2521). The Hu (p. 30 for Corollary 36), Breuil–Paškūnas (pp. 39–40) and Colmez–Dospinescu–Nizioł (p. 20) statements of the entry are the ones the previous review read.
- Library declarations opened: none new; no changed passage names one.
- Cross-roadmap citations resolved: none in the changed passages; the tool's list of cross-roadmap citations found nowhere is empty.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, unchanged: 7 `sorry` warnings, nothing else. No statement touched, so no one-tactic probe.
- Seeded sample: none of the 15 targets lies in a changed or affected passage; not re-read.
- The pull request's text against the head: gap tokens present at the merge base and absent at the head, counted per README: 34 in 13 consumers (3+1+1+2+6+2+8+1+1+1+3+4+1), as the title and the second and third bullets say; the table of new units sums to 35 in 12 suppliers, and its row for this roadmap lists exactly the 11 headings the folder gains; the 19 rows of the table of declarations kept are 19; 24 README files and 3 `Suggested.lean` files changed, as stated; the corrected formula of §R07.4.15, the unrepaired torsion proof and the older pins in the two headings are each stated. No sentence of the quoted part is contradicted by the head. The description is cut in the quote inside its last note; what follows was not checked.
- Record: 7 layers at the merge base, none removed or retitled; 0 headings removed, 11 added; no Lean declaration removed or restated.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; nothing shared beyond what the previous review records (PrismaticCohomologyPartII owns the Breuil–Kisin twist, PadicLocalLanglandsForGL2Qp the `ℚ_p` classification; both cited). No open pull request drops an id this README cites; the conflicts listed for other open pull requests lie in other folders of this pull request, not in this one.

Source independence: changed passages only. 2 passages compared with 2 sources (the Barthel–Livné reference entry with Paškūnas p. 57; the parenthesis of §R07.6.12 with Schröer Prop. 4.2), none shared: both are bibliographic statements in the roadmap's words. Largest share and contents not compared again, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read; Proposition 18 is checked only through Paškūnas, Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł.
- LLHLM23 Lemma 7.2.10(1): its proof refers to LLHLM18, Lemma 3.11, not read (as in the previous review).
- Kisin 2006: recorded as uncertified; no changed passage cites it.
- The 15 seeded sample targets: untouched and unaffected, not re-read.
- The part of the description after the cut in the quote.

## Source issues

- none

## For the human reviewers

- none
