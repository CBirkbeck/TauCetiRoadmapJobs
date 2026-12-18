# Review of EtaleCohomologyFoundations (pull request #6701 at 74160cd)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `11b3c3e`, whose review accepted it, so this round read the pull request's title and description against the head. Accepted: no finding. There are two small corrections, both to the description (one sentence the head contradicts, one change of this folder it leaves unstated), and no format note; the earlier deferred finding stands, and one fact is left for the human reviewers.

## C01 — The description says this folder's README is byte-identical to its version in #3027, and it is not

A reader who relies on the sentence expects that merging `main` into #3027 afterwards is a no-op for this file; it is a conflict that must be resolved in favour of this part's text. The description says: "The text of the 15 files is carried from #3027. Apart from the READMEs named next, each is byte-identical to its version there", and the READMEs it then names do not include `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`. Compared with the README at the head of #3027, this head differs in four places, all repairs of earlier reviews here: §F.2.5a is stated for "every automorphism `g` of `X` that commutes with `Γ`" where #3027 has "of finite order", with the locator sentence changed to match; §F.10.4a has the added sentence that begins "The section stops at quasi-projective `X` because …"; the route of §F.10.4a derives the `ℤ_ℓ[Γ]` clause by lifting through the finite levels where #3027 cites Illusie–Zheng for it; and the list of consumer roadmaps ends "…, ReductiveGroups, FiniteReductiveGroups and DeligneLusztigTheory" where #3027 ends "…, ReductiveGroups and FiniteReductiveGroups".

A sentence that would be right, after the others of its kind: "EtaleCohomologyFoundations' README differs as well: §F.2.5a is stated for every automorphism commuting with the group, not only those of finite order; §F.10.4a says why it stops at quasi-projective schemes and derives its `ℤ_ℓ[Γ]` clause from the finite levels instead of citing it; and the list of consumers names DeligneLusztigTheory. #3027 adds both sections under the same numbers and titles with their earlier text, which merging `main` there replaces once this part is merged."

## C02 — The description's line on this roadmap leaves out what the revision changes besides the two sections

The line reads "EtaleCohomologyFoundations (2): compact-support cohomology of finite quotients and equivariant perfectness". Against `main` the README also changes its supplier contracts: the Mathlib and Tau Ceti pins the table states (now `9a422c5…` and `f98bd9c…`, which are the pins of the manifest), a tenth Tau Ceti package consumed as it stands (the glued quotient by a finite group, `TauCeti.InvariantQuotient`), SchemeAndStackFoundations §1.17 as a new supplier section, and two references (Dudas–Michel, Illusie–Zheng). The description says the like for EtaleDualityAndPerverseSheaves ("updates the Mathlib and Tau Ceti pins its supplier contracts state") and not here. A clause that would be right: "It also updates the Mathlib and Tau Ceti pins its supplier contracts state, and lists Tau Ceti's quotients by finite groups and SchemeAndStackFoundations §1.17 among them."

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: unchanged since the previous review; the route of §F.10.4a derives the `ℤ_ℓ[Γ]` clause from the finite levels.
- C02 — repaired: unchanged; §F.2.5a reads "every automorphism `g` of `X` that commutes with `Γ`".
- C03 — repaired: unchanged; "The section stops at quasi-projective `X` because its `Λ[Γ]`-structure is that of `π_*Λ` on the quotient scheme of §F.2.5a".
- N01 — repaired: unchanged; the consumer list ends "…, ReductiveGroups, FiniteReductiveGroups and DeligneLusztigTheory".

(The previous report, of `11b3c3e`, raised no remark of its own; these are the points it carried.)

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.5a, `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ` (the statement the description's line names; C01 touches it) | `𝔾_m`, `ℤ/2` by `x ↦ x⁻¹`, every `p` | `H¹_c`: `−1`, invariants `0`; `H²_c`: `+1`, invariants `ℚ̄_ℓ`; quotient `Spec k[x + x⁻¹] = 𝔸¹`: `0`, `ℚ̄_ℓ`; `χ_c`: `1 = 1` | holds | none |
| §F.2.5a, "every automorphism commuting with `Γ`" against #3027's "of finite order" | `x ↦ x + 1` on `𝔸¹`, characteristic `0`, trivial `Γ` | infinite order; descends to `X/1 = X`; both sides `H²_c(𝔸¹)` with the same action | this head's form holds; the two texts differ | none (C01 is about the description) |
| Supplier-table pin labels (C02) | labels against the manifest | Mathlib `9a422c5b…`, Tau Ceti `f98bd9c3…` in both | equal | none |
| Description: "45 sections in eight roadmaps" | sum of the description's own counts | `22 + 14 + 2 + 2 + 2 + 1 + 1 + 1 = 45`; eight roadmaps gain a section | consistent | none |
| Description: "15 files", "five `Suggested.lean` files" | the change against `main` | 15 files; `Suggested.lean` of DeligneLusztigTheory, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants, ReductiveGroups, ReductiveGroupsPartII | consistent | none |

The rows for the untouched statements stand as in the previous review, of `11b3c3e`.

- Changed lines in the folder since `11b3c3e`: 0. No section, target, source, layer or Lean statement is added, removed or changed, so no supplier citation of a changed section exists and that table has no row.
- The description read against the head for this folder: its count (2 sections, the two headings §F.2.5a and §F.10.4a added against `main`, none removed, no Lean declaration changed), "Every citation is to `main` or to this part" (SchemeAndStackFoundations §1.17, EnhancedDerivedSheaves §§0.1–0.4 and FiniteReductiveGroups 3.2, 4.1 on `main`; EtaleDualityAndPerverseSheaves §7.6 and DeligneLusztigTheory Layer 1 in this pull request), and the byte-identity sentence (false for this README: C01).
- Deferred finding D01 checked: FiniteReductiveGroups on `main` still states the quotient and free-action results in its §3.2, cites neither §F.2.5a nor §F.10.4a, and is unchanged by this pull request.
- Changes outside the folder: none beyond the folders the pull request lists as its own.
- Overlaps: no id this README cites is dropped by an open pull request, and this head drops none. #3027 adds §F.2.5a and §F.10.4a too; the second to merge renumbers its addition and its citations unless it takes the first's text, which the description says #3027 does.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else.
- Seeded sample (§§0.5–0.11): none of its targets lies in a changed passage; not re-read.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves and LefschetzPencilsAndVanishingCycles (on main) and FiniteReductiveGroups (on main, found by object). The quotient isomorphism and free-action perfectness are shared with FiniteReductiveGroups §3.2 (c), (d); the owner should be EtaleCohomologyFoundations (D01). EtaleDualityAndPerverseSheaves §7.6 and DeligneLusztigTheory Layer 1 consume them. Nothing else is shared.

Source independence: changed passages only; no passage changed since `11b3c3e`, so 0 passages compared at this round (the previous review compared 8 passages with 3 sources, none shared); largest share the Stacks Project, about 99 of about 250 source mentions; contents not compared, since no layer is added, removed or reordered.

Research link: §§F.2.5a and F.10.4a are the cohomological inputs of Deligne–Lusztig character theory (as used in Dudas–Michel 2015, §13), and §F.10.4a is Illusie–Zheng (2013), Theorem 3.2 (b); the roadmap builds the foundations of SGA 4, SGA 4½ and Bhatt–Scholze. Rests on the README's references and the texts read.

Scope: mainstream mathematics — the added sections state Illusie–Zheng, Theorem 3.2 (b) (Int. Math. Res. Not. 2013, no. 1, 1–62, Oxford University Press; venue verified in Crossref's record) and the finite-quotient isomorphism of Deligne–Lusztig theory (Dudas–Michel's 2015 lecture notes, not refereed; quotient existence in SGA 1, Exposé V).

## Not verifiable

- Illusie–Zheng, Int. Math. Res. Not. 2013: the published text is behind a paywall; the arXiv v3 text the README links was read in the previous review, and its numbering could not be compared with the printed one.
- SGA 4½ [Th. finitude], the source of §F.3's finiteness that §F.10.4a uses: no text is held; the passage is untouched.
- The description's sentences about other folders and about what #3027 does after this part merges were not checked here; each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- §F.2.5a's cohomological clause is stated over every algebraically closed field and for every commuting automorphism; its one locator, Dudas–Michel's 2015 lecture notes (dudas-michel-2015, an author's page, not refereed), covers `𝔽̄_q` and finite order. The rest is the section's own route.
