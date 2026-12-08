# Review of PadicPeriodRings (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d71f6a3`, no finding remains, and this folder is ready for a human's final approval. This round read the pull request's title and description against the head: its layer list, the count of 42 sections, the migration table, the ownership boundaries and the statement that `Suggested.lean` changes in comments only all agree with the head. There are two small corrections (one carried, one on the description's validation lines) and two carried format notes, none blocking; nothing new is left for a human to decide.

## C01 — The crystalline step of §7.2 is not a Frobenius or valuation argument

(C01 of the previous review, not repaired.) The proof route of the stable-period-line target (§7.2, line 743) says that "the Frobenius/valuation argument of Brinon–Conrad Proposition 9.1.6 identifies the normalized factor with a unit in the unramified constants". The proof at that locator (pp. 131–132) uses neither Frobenius nor a valuation estimate: with `b=a·t^i` and `a` algebraic over `P₀`, it puts `L=P₀(a)`, applies the injectivity of `L⊗_{L₀}B_cris→B_dR` over the base `L` (their Theorem 9.1.5, here §5.4), and concludes `L=L₀` because `L⊗_{L₀}L` embeds in a domain. An implementer looking for a Frobenius argument at the locator finds none. Replace the phrase by "the tensor-embedding argument of Brinon–Conrad Proposition 9.1.6, which applies §5.4 over the finite extension `P₀(a)`"; the statement and the *Needs:* line are unaffected.

## C02 — The description's validation lines describe the commit before the head

Under "Validation" the description says "This repair changes two READMEs", and its paragraph beginning "This repair also restores" lists the changes of `d71f6a3`. The head is one commit later: that commit changes one README, PadicHodgeTheory's, in three sentences (§0.5 says under which branch `u_π` has the stated image; §3.1 defines `P₀=W(k̄)[1/p]` where it imports §7.2; §5.3 cites §2.5 alone for completed unramified descent, where it cited §§2.1–2.8). A reader of the description cannot tell that these were made. Would read correctly as: "The last two repairs change two READMEs (PadicPeriodRings, PadicHodgeTheory); the second narrows PadicHodgeTheory §5.3's descent citation to PadicPeriodRings §2.5 and states `P₀` in §3.1."

## N01 — One code-maintenance instruction remains in §5.1

(Carried, not repaired.) Line 505 still ends "Update affected declarations and consumers together, removing obsolete specialized names rather than retaining compatibility aliases", which describes an edit of the library, not a statement to prove.

## N02 — The sentence on Fontaine–Ouyang editions in §5.5 comments on a source the passage no longer cites

(Carried, not repaired.) The source line of the semistable tensor embedding (lines 623–624) ends "These locators specify the edition; Fontaine–Ouyang editions use different chapter and proposition numbering." No Fontaine–Ouyang locator stands there, so the sentence would read better removed.

## Previous findings

- C01 — not repaired: §7.2 still reads "the Frobenius/valuation argument of Brinon–Conrad Proposition 9.1.6 identifies the normalized factor with a unit in the unramified constants"; written again as C01.
- N01 — not repaired: §5.1 still ends "Update affected declarations and consumers together, removing obsolete specialized names rather than retaining compatibility aliases"; written again as N01.
- N02 — not repaired: §5.5 still has "These locators specify the edition; Fontaine–Ouyang editions use different chapter and proposition numbering"; written again as N02.

The previous review had no finding (R); these three are its small correction and format notes.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.5 image of `u_π`, as PadicHodgeTheory §0.5 now cites it | `π=p` (`e=1`, `v=1`); `π^e=p·v`, `e>1` | `e·(log_dR([π^♭]/π)+(c+log v)/e)=ℓ_p+c+log_dR([v^♭]/v)+log v`; `π=p` gives `ℓ_p+c`, the stated image of `u`; consumer's `log_K(π)` equals supplier's `ℓ_c(π)` | agree | none |
| §7.2 `P₀=W(k̄)[1/p]`, as PadicHodgeTheory §3.1 now states it | `K=ℚ_p`; `K=Frac W(F̄_p)`; `η(Frob)=1+p` | `P₀` = completion of `ℚ_p^nr`; `P₀=K₀=K`; period `a` with `φ(a)=(1+p)a` lies in `P₀`, not in `ℚ_p^nr` | consumer's definition is the supplier's | none |
| §2.5 completed unramified descent, as PadicHodgeTheory §5.3 now cites it | `M=R′^r`, `r=0,1`; `M=R′/πⁿ` | invariants `R^r` (0 for `r=0`), `R/πⁿ`; `R′⊗_R M^{G_k}→M` bijective; the statement cited is in §2.5 and in no other section of Layer 2 | citation points to the section that states it | none |
| §7.2 `a∈P₀ˣ` for `b∈B_cris` (C01) | `L=P₀(a)`, `L≠L₀` | `L⊗_{L₀}L` is not a domain when `L≠L₀`, yet embeds in `B_dR` by §5.4 over `L`; so `L=L₀` | statement true; route misdescribed | C01 |

The rows for the statements not listed here stand as in the previous review, of `d71f6a3`.

- Change since `d71f6a3`: 0 lines in the folder. Outside it: three sentences of the PadicHodgeTheory README (§§0.5, 3.1, 5.3), a roadmap of this pull request; each cites this folder and each citation was resolved at this head (§§5.5, 7.2, 2.5).
- Pull request text against the head: 8 layers and 42 numbered sections counted; layer titles identical; merge base `e13c39f` as stated; the `Suggested.lean` diff against the base touches docstrings and comments only (0 declarations removed, added or restated); the supplier table has the same nine rows as on `main`; the Colmez example is in §5.6 with `p=2`; the relative localisation sentence is in §5.1; `Frac W(𝔽_p(s)^perf)` is tested in Checks of Layers 0, 1, 2, 5 and 7.
- Cross-roadmap citations of the description resolved at this head: PadicHodgeTheory §§3.1, 3.3, 3.5 (import §7.2 and §7.3), FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5 (imports the crystalline-to-de Rham implication of §7.3), SelmerLengthBoundsAndLocalLifting (companion sequence attributed to NoncommutativeAndEquivariantIwasawa §F.6), PadicLocalLanglandsForGL2Qp §0.2 (exists, filtered periods).
- Migration table against the README of `main`: its five top-level sections and the subsections 1.3–1.6, 4.1–4.3 named in the table are the headings `main` has; each maps to a head section with that subject.
- Dependency check: `depcheck: 46 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`. The file is unchanged since the previous review, so the one-tactic probe and the signature comparison were not rerun.
- Source locators: none changed; the seeded sample falls in no changed passage. No library declaration is newly cited.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the field period rings, invariant functors, predicates, the semistable tensor embedding and the concrete stable-period-line classification are owned here (§§5–7) and imported there; the abstract regular-period-ring theorem stays in PadicHodgeTheory §3.1. Nothing has two owners. Eight other open pull requests change this README and conflict with this head; the description lists them and says that those merging after this one keep the migrated references.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share Brinon–Conrad, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Serre, Local Fields, III §3, Proposition 7 (§1.4) and I §7, IV §4 (§§0.5, 0.6): no legal copy available; cited by locator only.
- Tate 1967, §3.3, and Ax 1970 (§§1.2, 1.9, 2.8): not read; the statements were checked in Brinon–Conrad and Fontaine–Ouyang in an earlier review.
- Fontaine, Le corps des périodes p-adiques, Theorem 4.2.4, p. 86, and Représentations p-adiques semi-stables, §5.1.7, pp. 157–158: not reopened in this round.
- The description's counts of its own audit (406 open pull requests, 309 files read, 2,326 citations resolved, 977 roadmaps): not recomputed.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- **Misprint** in Brinon–Conrad at Theorem 9.2.10, proof, p. 143: the source says the displayed logarithm, and the sentence after it, are of the Teichmüller lift of the uniformizer symbol divided by p; it should be the Teichmüller lift of the chosen compatible system of roots of p, as two lines earlier; affects nothing.

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers was applied: the reuse of ids of `main` is not raised; every statement of `main` is present at the head, and the description maps old numbers to new.
