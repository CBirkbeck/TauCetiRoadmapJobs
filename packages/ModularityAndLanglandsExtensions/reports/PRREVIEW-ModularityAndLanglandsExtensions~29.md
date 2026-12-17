# Review of ModularityAndLanglandsExtensions (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines changed since `3c041af`: accepted, with no finding. All 59 lines are text of the main branch that the head merged in (the new §2.54 with its two contract entries and consumer sentence, and the generated progress and status files); the pull request's own change to this folder is line for line what the previous review read. §2.54 was nevertheless checked against Emerton–Gee and its suppliers and is sound. The description now states the citation corrections made in this folder, which repairs the previous small correction. There are no small corrections and two format notes, both carried and neither blocking. Nothing is left for a human to decide.

## N01 — The supplier contracts do not name the two sections the repaired needs lines cite

The needs lines of §§2.15 and 2.17 (lines 748 and 783) cite ArithmeticGaloisRepresentations §7.4, and that of §3.3 (line 1390) cites AutomorphicSpectralTheory §2.1; the supplier contracts name ArithmeticGaloisRepresentations §7.10 only, and AutomorphicSpectralTheory Layer 6 and §7.1. A line for each would match. Carried from the previous review.

## N02 — Untouched text: the genus formula that §2.23 uses is ModularForms §10A, not §10B

The needs line of §2.23 (line 870) cites "ModularForms Layer 10B for the full-level genus calculation"; the Riemann–Hurwitz formula and the `Γ(N)` counts are in §10A. "ModularForms §§10A–10B" would name both. Carried from the previous review.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for.

- C01 — repaired: the description's sentence on corrected owners now opens "Here and in EndoscopicTransferAndUnitaryTraceComparison and SmoothRepresentationsOfLocalGroups §SR.6.1", directly after the sentence on this roadmap's theta interfaces, so it covers this folder's citation corrections.
- N01 — not repaired: N01 above.
- N02 — repaired by the merge of main: the supplier contracts now have "From LocalGaloisDeformationRings, §§3.4, 3.10 and 6.8" (line 3091), which names §3.4.
- N03 — not repaired: untouched text; N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54 statement: every `ρ̄:G_K→GL_n(k)` has, after finite `E′/E`, a regular crystalline potentially diagonalizable lift | Emerton–Gee Thm 1.2.2 and Thm 6.4.4(1) (emerton-gee-2023 lines 193–196, 6961–6965); printed pages 3, 168–169 read from running heads | source: `Z̄_p`-valued lift of `F̄_p`-valued ρ̄, no hypothesis on p, K, d; README: `O′`-valued, a compact subgroup of `GL_n(Z̄_p)` lying in `GL_n(O′)` for finite `E′` | same statement; locators and pages agree | none |
| §2.54 route, irreducible case: `Ind ψ` with ψ twisted by `u↦∏σ(u)^{(q−1)m_σ}` | reduction of the twist; weight shift under the Conventions (uniformizer ↦ geometric Frobenius, `HT(ε)=−1`) | `σ̄(ū)^{q−1}=1` on `𝔽_q^×`, value 1 at the uniformizer: trivial reduction; `ε∘Art(u)=u` has weight −1, so exponent `(q−1)m_σ` shifts the weight by `−(q−1)m_σ`; distinct `m_σ` far apart separate the n weights above τ | correct; source uses the same step (line 6979–6986) | none |
| §2.54 route, inductive step: twist `ρ₁`, apply the extension theorem of §2.53, then the extension lemma | weight hypothesis of §2.53 (quotient weights ≥ sub weights + 1 at all τ, + 2 at one); Emerton–Gee Lemma 6.4.3 and proof of 6.4.4 (lines 6951–6958, 6987–6998) | twist by exponent `(q_K−1)m`, m large, lowers every weight of `ρ₁` by `(q_K−1)m`: hypothesis met; weights of `θ₁` and `ρ₂` then disjoint, so ρ regular | follows the source's proof; the extension lemma is declared part of the target | none |
| §2.54 Check 2: `1⊕ε⁻¹` lifts `1⊕ω̄⁻¹` | weights with `HT(ε)=−1` | `{0, 1}`, distinct; sum of two crystalline characters | true | none |
| §2.54 Check 3: `K=ℚ_p`, `n=2`, weights `(b,b)` give a reducible induction | ψ on `ℤ_{p²}^×` and at p, conjugated by the Frobenius σ | on units `(u·σu)^{−b}=N(u)^{−b}`, σ-invariant; `σ(p)=p`, so `ψ̄^σ=ψ̄` and `Ind ψ̄` is reducible | true; the sign `−b` agrees with the Conventions | none |
| Headline §4.34 `satoTate_elliptic` (file unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

The rows for untouched statements stand as in the previous review, of `3c041af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.54 | §2.1 (this roadmap) | yes | yes: potential diagonalizability; connects, restriction and twists transport the component witness | |
| §2.54 | §2.53 (this roadmap), lifting theorem for extensions | yes | yes: lift `ρ₁′` on the component of `ρ₁`, `ρ₂` crystalline, under the weight hypothesis the route arranges | |
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes | yes: §3.6 gives, after coefficient extension, a crystalline character with a given reduction, and the all-unit criterion for crystalline characters | §3.6 writes weights with the opposite sign; §2.54 states its own shift in this roadmap's convention |
| §2.54 | LocalGaloisDeformationRings §3.4 | yes | yes: crystalline quotients of fixed labelled Hodge type | |
| §2.54 | LocalGaloisDeformationRings §3.10 | yes | yes: regular crystalline generic fibres | |
| §2.54 | LocalGaloisDeformationRings §6.8 | yes | yes: the relation "connects" | |
| Downstream consumers | CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 | yes, on main | yes: its §1.2 takes the lift from §2.54 | consumer, not a supplier |

- Scope of the change: 59 lines, all from the merge of main: README +24 −2 (§2.54, one consumer sentence, two contract entries), and the generated `PROGRESS.md` and `STATUS.md`. The folder's diff against the base is identical, line for line, to the one at `3c041af` (35 lines, one heading added, §3.34). `Suggested.lean` is unchanged.
- Source locators checked: 4 in emerton-gee-2023 (Theorem 1.2.2 p. 3; Definition 6.4.2, Lemma 6.4.3 and Theorem 6.4.4 with its proof, pp. 168–169). None of the seeded sample's fifteen targets lies in a changed passage; the README flags no locator as unverified.
- Cross-roadmap citations resolved: 7 rows above, each opened at its heading at this head. No other roadmap, on main or open, states Emerton–Gee's Theorem 6.4.4: CompletedCohomologyAndLocalGlobalCompatibility keeps the lift as a hypothesis and its Part II cites §2.54.
- Library declarations opened: none; no Lean statement changed.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. Dependency check: `depcheck: 39 roadmaps, 170 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Record: the 6 layers at the merge base are kept with their titles; one heading added by the pull request (§3.34), none removed or renumbered.
- Changes outside the folder: 51 READMEs and 13 Lean files in 51 roadmap folders, every one a folder the pull request names as its own.
- Pull request's text: title and description read against the folder's change. "51 README files and thirteen Lean files" agrees with the head; the sentences on §3.34, the theta interfaces, the consumer line and the corrected citations agree with the folder's diff.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. No open pull request drops an id this README cites; the reported conflicts with one open pull request lie in other READMEs, and the description names it.

Source independence: changed passages only; 5 passages of §2.54 compared with 1 source (emerton-gee-2023), none shared (the longest common run is four words, a standard phrase); largest share unchanged from the previous review; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that the consumer's source Chenevier–Taïbi (2020, §5.2.2) combines with Arthur's multiplicity formula to count level-one Siegel cusp forms. Rests on README §§3.22 and 3.34 and on moeglin-renard-2018, as read in an earlier review.

Scope: mainstream mathematics — the pull request adds §3.34 only: Mœglin–Renard, Nagoya Math. J. 241 (2021), 44–124. §2.54, from main, is Emerton–Gee, Annals of Mathematics Studies 215, Princeton University Press (2023). Both venues verified in the Crossref records; neither author is the pull request's author.

## Not verifiable

- The works the route of §3.34 names through Mœglin–Renard (Rallis 1984, Mœglin–Waldspurger 1995, Mœglin 2006, Yamana 2014) were not read; their content is taken as Mœglin–Renard report it. Unchanged from the previous review.
- The case (3) formulas of §3.34 stand as in the previous reviews: checked against Mœglin–Renard's statement only.
- Gee–Herzig–Savitt's Lemma 7.1.1, which Emerton–Gee cite for the crystalline lift of the character in the irreducible case, was not read; §2.54 replaces it by PadicHodgeTheory §3.6 and an explicit twist, which was computed above.

## Source issues

- none

## For the human reviewers

- none
