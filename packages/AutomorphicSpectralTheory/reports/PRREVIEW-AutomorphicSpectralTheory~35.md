# Review of AutomorphicSpectralTheory (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `9b33c79`. Accepted, with no finding: the head applies the previous review's second small correction (the seven passages that cited AutomorphicLFunctionsAndLocalFactors AL.3.10.1 and AL.1.5.3 now cite §AL.0.6.1 and AnalyticNumberTheoryPartI §2.3a), both sections exist on `main` and at this head and state what §§1.10a, 1.15c and 6.24 use, and the Checks of §1.15c agree with the formulas of §2.3a. One small correction (the description does not mention these corrected citations) and eight format notes, five of them carried over, none blocking; nothing is left for a human to decide.

## C01 — The description's paragraph on corrected `*Needs:*` lines does not name this folder

A reader of the description learns that this folder "gains §4.5a … and §6.4a", but not that the pull request also repoints citations in §§1.10a, 1.15c and 6.24 and in the supplier contracts: "AL.3.10.1 (Curve additive analysis)" became "§AL.0.6.1", and "AutomorphicLFunctionsAndLocalFactors AL.1.5.3 (Canonical rank-one comparison)" became "AnalyticNumberTheoryPartI §2.3a". The paragraph "**Corrections to `*Needs:*` lines.** These lines now cite the sections they use: …" lists such changes for eight other roadmaps and not this one.

A clause in that paragraph would do, for example: "AutomorphicSpectralTheory §§1.10a, 1.15c and 6.24 (AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 for the curve additive analysis; AnalyticNumberTheoryPartI §2.3a for the comparison with LFunctions Layers 5–6)". No supplier is added or dropped by the change: both roadmaps were cited before.

## N01 — §1.15c still attributes the Hecke completion to "AutomorphicLFunctionsAndLocalFactors … (AL.1.6.2)", which that roadmap states in AnalyticNumberTheoryPartI §2.3a

The opening of the passage on the unitary Hecke functional equation (line 1120), its needs line (line 1147) and the supplier row "canonical Hecke endpoint" (line 3764) cite "Hecke continuation and functional equation (AL.1.6.2)". AutomorphicLFunctionsAndLocalFactors has no heading AL.1.6.2; its list of identifiers stated elsewhere sends it to AnalyticNumberTheoryPartI §2.3a (line 2415 there), so the citation resolves, but the needs line now names one section twice under two roadmaps. "AnalyticNumberTheoryPartI §2.3a (continuation, functional equation and comparison with LFunctions Layers 5–6)" would be direct.

## N02 — The supplier row for AnalyticNumberTheoryPartI does not list §2.3a

The row (line 3769) lists §§0.23, 2.1a, 2.1b, 2.1c and 3.23b; §2.3a is named only inside the row for AutomorphicLFunctionsAndLocalFactors (line 3764). Adding "§2.3a: the canonical Hecke completion and its comparison with LFunctions Layers 5–6" to the row would let a reader find it under its owner.

## N03 — §1.10a's idele degree has the opposite sign to the degree of the section it now cites

§1.10a (line 968) sets `deg(a)=−Σ_v deg(v)v(a_v)`, so a uniformizer at a point of degree `d` has degree `−d`; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 takes the degree of the valuation divisor `Σ_v ord_v(a_v)[v]`, which gives `+d` (its Check on a uniformizer idele). Each text is consistent in itself, and `|a|_𝔸=q^(deg a)` holds with §1.10a's sign. A clause ("the negative of the valuation-divisor degree of §AL.0.6.1") would save a reader the comparison. `main`'s text.

## N04 — `legendre_q` and `point_pair_invariant` are still in code font in §§0.35 and 0.37, and are declared nowhere

"Define `legendre_q` as follows" (line 561) and "Define `point_pair_invariant` as follows" (line 591) read as names of `Suggested.lean`, which does not have them. Prose would do, the `*In Tau Ceti:*` line under each section giving the declarations.

## N05 — "Canonical rank-one comparison" is not the title of AnalyticNumberTheoryPartI §2.3a

The needs lines of §§1.25 and 1.26 (lines 1330 and 1349) cite "AnalyticNumberTheoryPartI §2.3a, Canonical rank-one comparison"; the section is headed "Hecke continuation and functional equation". The needs line of §1.15c now has the exact form, "§2.3a (comparison with LFunctions Layers 5–6)". `main`'s text.

## N06 — In §4.5a (line 2241) "there is `k`" would read better as "there is `k≥0`"

The "In particular" bound `S(1+R²+λ_τ²)^k` is derived for a nonnegative exponent; for the trivial group the sum is finite for `k=−1` too, and the dimension bound then reads `1≤(1+R²)^{−1}`, which fails.

## N07 — In the source lines of §7.0b and §7.3, "Theorem E, pp.19–20" of [BH16] would be "p.20"

In the arXiv text of [BH16] the global results and Theorem E begin on the page numbered 20 (lines 3590 and 3730). `main`'s text.

## N08 — In the needs line of §7.0a, restriction of scalars is in AdelicAlgebraicGroups §1.4, not in the sections cited

The line (3557) cites "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients"; adding §1.4 would make it exact. `main`'s text.

## Deferred findings

- D01 — stands

## Previous findings

The previous review (of `9b33c79`) had no finding. Its two small corrections and five format notes:

- C01 (the description does not say that two definitions left `Suggested.lean`) — not repaired: deferred (D01)
- C02 (six passages cite AL.3.10.1 and AL.1.5.3) — repaired: "from AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (Curve additive analysis)"; "through AnalyticNumberTheoryPartI §2.3a, which identifies LFunctions' finite-order completion with the same germ". No occurrence of either old id remains. The repair leaves C01, N01 and N02 of this report.
- N01 (`legendre_q`, `point_pair_invariant` in code font) — not repaired: "Define `legendre_q` as follows" (line 561). Written again as N04.
- N02 (title of §2.3a) — not repaired: "AnalyticNumberTheoryPartI §2.3a, Canonical rank-one comparison" (lines 1330, 1349). Written again as N05.
- N03 ("there is `k`") — not repaired: "Then there is `k` with" (line 2241). Written again as N06.
- N04 ([BH16] Theorem E, pp.19–20) — not repaired: "Theorem E, pp.19–20" (lines 3590, 3730). Written again as N07.
- N05 (restriction of scalars in §7.0a) — not repaired: "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients" (line 3557). Written again as N08.

## Verified sound

The diff changes no statement; the rows are for the statements the changed text cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.15c Check, finite-order character, against §2.3a | odd quadratic character of conductor 4 over `ℚ` | Gauss sum `i−(−i)=2i`; `W=2i/(i·√4)=1`; README: root number 1, factor `Γ_ℝ(u+1)`; §2.3a Check: `W=1`, `ε=1` | agree | none |
| §1.15c Check, norm character, against §2.3a first bullet | `ω=\|·\|^(ir)`, `D=\|disc F\|` | README: `D^(−ir/2)Λ_F(u+ir)`, `W=D^(−ir)`, poles `−ir`, `1−ir`; §2.3a: `\|D_K\|^(−it/2)Λ_H(1,s+it)`, `W=\|D_K\|^(−it)`, poles `−it`, `1−it` | agree | none |
| §1.15c Check, algebraic character, against §2.3a twist law | `ω=η^u\|·\|^(it)`, imaginary quadratic | twist law at `u′=it`: `A^(−it/2)Λ_H(η^u,u+it)`; two functional equations give `W(ω)=A^(−it/2)·W(η^u)·A^(−it/2)=A^(−it)W(η^u)`; README states both | agree | none |
| §1.10a volume `vol(F\𝔸_F)=q^(g−1)`, from §AL.0.6.1 | `X=ℙ¹`, `g=0` | `𝔸=F+∏𝒪_v` (`H¹(𝒪)=0`), `F∩∏𝒪_v=𝔽_q`: volume `1/q`; formula `q^(−1)` | agree | none |
| §1.10a degree against §AL.0.6.1 (N03) | uniformizer idele at a point of degree `d` | README `deg=−d`, `\|a\|=q^(−d)=q^(deg a)`; supplier valuation-divisor degree `+d` | opposite signs, each consistent | N03 |
| §6.24 twist by a degree-one line bundle (cites §AL.0.6.1) | rank `r`, degree `d`, `deg L=1` | `deg(E⊗L)=d+r`; README `m_{r,d+r}=m_{r,d}`; degree surjectivity in §AL.0.6.1 ("supplied degree-surjectivity", `C_K/∏𝒪_v×≅Pic(X)` respecting degree) | agree | none |
| §1.15c needs line, AL.1.6.2 (N01) | search of the supplier's headings | AL.1.6.2: 0 headings; 1 line mapping it to AnalyticNumberTheoryPartI §2.3a | resolves through the mapping | N01 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `9b33c79`.

Supplier citations of the changed passages, opened on `main` and at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.10a (body) | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes (Curve additive analysis, on `main` and at this head) | yes: completion-valued adeles, residue characters, discrete cocompact diagonal of volume `q^(g−1)` | sign of the degree (N03) |
| §1.10a (body) | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes (Restricted tensor realizations) | yes, with §AL.0.6.1's compact rational unipotent quotients | as in the previous review |
| §1.10a (body, needs) | AdelicAlgebraicGroups §§0.1–0.3 | yes (Borel structure and local normalization; Compatible measures on principal pieces; Products, transport and changes of normalization) | yes: second countability and Borel boxes of the restricted product, the restricted Haar product and its finite rescaling | the carrier and topology are Mathlib's and the glued measure is AnalyticNumberTheoryPartII §5.3f, both named there; untouched clause |
| §1.10a (body, needs) | AlgebraicCurves Layers 0–5 and 9 | yes (Layers 0, 3, 4, 5 and 9 on `main`; the folder is not changed here) | yes: places and their degrees (§§0.3–0.4), `deg (div f) = 0` (§3.2), Riemann–Roch (§4.4), local components and completions (§5.7), residues (§§9.2–9.3) | untouched needs line |
| §1.10a (needs) | ReductiveGroups Layer 7 | yes (Structure theory) | yes: parabolic subgroup schemes and Levi decompositions (§7.3) for the block Levis and unipotent radicals | untouched needs line |
| §1.10a (needs) | ReductiveGroupsPartII RG2.0 and RG2.4 | yes (Topologies on rational points; Decompositions and double cosets) | yes: the topological group of local points and integral points (RG2.0.2–RG2.0.3), local Haar measures (RG2.0.2), Cartan and Iwasawa decompositions (RG2.4.4) | untouched needs line |
| §6.24 (body) | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: degree surjectivity and the divisor/Picard comparison respecting degree | — |
| §6.24 (body) | SchemeAndStackFoundations §3.3 | yes (Degrees of vector bundles, Riemann–Roch and Serre duality on curves) | yes | untouched clause of the changed paragraph |
| §1.15c (body, Check, needs) | AnalyticNumberTheoryPartI §2.3a | yes (Hecke continuation and functional equation, on `main` and at this head) | yes: fifth bullet identifies `Λ_H` with LFunctions Layer 5's primitive completion and Layer 6's balanced completion, same root number | — |
| §1.15c (needs) | AutomorphicLFunctionsAndLocalFactors AL.1.3.2 | yes (Rank-one local zeta integral and functional equation) | yes | — |
| §1.15c (needs) | AutomorphicLFunctionsAndLocalFactors AL.1.6.2 | no heading; mapped by that roadmap to AnalyticNumberTheoryPartI §2.3a | yes, there: completion, continuation, inverse-character equation, polar divisor | N01 |
| §1.15c (needs) | LFunctions Layers 5–6 | yes (finite-order Hecke L-functions; Grossencharacters) | yes | — |
| §1.15c (needs) | GlobalNumberFields Layers 9–10 | yes (Hecke and ray class characters; archimedean characters, infinity types) | yes | — |
| §1.15c (needs) | ArithmeticGaloisRepresentations §2.7 | yes (Local constants: Arithmetic character constants, Standard-test-function evaluations, Root-number product formula) | yes | — |
| supplier contracts (rows at lines 3764, 3835) | AnalyticNumberTheoryPartI §2.3a; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes, as above | row for AnalyticNumberTheoryPartI lacks §2.3a (N02) |

- Change read: 58 lines. This pull request's own are the seven replaced citations in `README.md` (14 lines); `PROGRESS.md` and `STATUS.md` are identical to `main`'s, brought in by the merge. Against `main` the folder differs in `README.md` and `Suggested.lean` only; 8 layers before and after, no heading removed, two added (§§4.5a, 6.4a).
- Seeded sample: none of the fifteen sampled sections is changed or cited by a changed line; no source locator is added or changed, so none was opened.
- Cross-roadmap citations resolved: 11 (table above), each on `main` and at this head; AnalyticNumberTheoryPartI §2.3a has the comparison bullet on `main` as well.
- Library declarations opened: none; the change names none.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 135 edges, 0 problem(s)`, no UPWARD or CYCLE line; AnalyticNumberTheoryPartI and AutomorphicLFunctionsAndLocalFactors are on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 43, 73) and nothing else; the file is unchanged since the previous review and its three signatures stand as compared there.
- Other open pull requests: #4856 conflicts in this README, #5417 merges cleanly; the description's shared-folders line names both for this folder. No id cited here is dropped by one, and this pull request drops none.
- Pull request text: the live description read at this head; its sentence on this folder agrees with the head and leaves out the corrected citations (C01) and the Lean change (D01).

Overlap check: read AutomorphicLFunctionsAndLocalFactors (main and this head) and AnalyticNumberTheoryPartI at the sections the changed lines cite; AutomorphicSpectralTheoryPartII and EndoscopicTransferAndUnitaryTraceComparison stand as read in the earlier reviews, since the change adds no object. Shared object as before: the polynomial count of the discrete spectrum, owner AutomorphicSpectralTheory (on main, earlier). The canonical Hecke completion is owned by AnalyticNumberTheoryPartI §2.3a and cited here.

Source independence: changed passages only; 7 passages compared, each the replacement of a section identifier of another roadmap, with no wording a source could share (0 sources opened); largest share Yu22, 63 of 310 bracketed locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: §§4.5a and 6.4a are Müller's bound on the discrete spectrum and the trace-class theorem (Müller 1989, 1998; Ji 1998), which Finis, Lapid and Müller (2011, §5.1) use for the absolute convergence of the spectral side of Arthur's trace formula, built in Layer 6. Rests on the README and [FLM11] Remark 3 and §5.1.

## Not verifiable

- [AC89] (Arthur–Clozel), Chapter I, Lemma 6.5, p.54, and Chapter II, Theorems A and B, cited in §7.3: the text is not among the sources held; untouched by this change.
- [Mül98] Corollary 0.3 and [GZ86] Chapter II, §2, (2.4)–(2.9): settled as uncertified (paywalled); untouched by this change.

Automatic checks set aside as false positives: the citation resolver reports two Lean names as found nowhere (`Modular.automorphic_green`, `Modular.green_kernel_continuation`) although `Suggested.lean` declares them inside a nested namespace, and two (`LocallySymmetric.FrankeInput`, `LocallySymmetric.realPoints_lieGroup`) that are proposed names of ArithmeticLocallySymmetricSpaces' README.

## Source issues

- none

## For the human reviewers

- none
