# Review of BasedRingsAndFusionGradings (pull request #6418 at c41f2cf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `c6b93de`, and this round read the pull request's title and description against the head. There are no findings; one small correction concerns a sentence of the description that overstates which sections of BraidedFusionAndModularData cite this roadmap's commutator material, and there are no format notes. The automatic checks pass and `Suggested.lean` elaborates with `sorry` warnings only. The three matters for the human reviewers stand.

## C01 — The description's scan under F02 says §§4.4, 4.5 and 4.6 of BraidedFusionAndModularData cite this roadmap's §§3.1–3.2 and 3.4 "for the same material", which holds for §4.5 only

A reader who relies on the description to learn which sections consume the commutator construction of §§3.2 and 3.4 here gets the wrong list. The sentence is "§§4.4, 4.5 and 4.6 already cite BasedRingsAndFusionGradings §§3.1–3.2 and 3.4 for the same material". At the head, the *Needs:* line of BraidedFusionAndModularData §4.4 cites §3.4 alone (README line 502); that of §4.5 cites §§3.1–3.2 and 3.4 (line 511); that of §4.6 cites §§1.2 and 3.2 (line 524), and uses them for the universal grading and the dimension-one/basis-inverse theorem, not for the commutator subcategory.

A sentence that would be right: "§4.4 already cites BasedRingsAndFusionGradings §3.4 and §4.5 cites §§3.1–3.2 and 3.4 for the same material; §4.6 cites §§1.2 and 3.2 for the universal grading and the dimension-one criterion." Nothing in either README needs to change.

## Previous findings

The review of `c6b93de` had no findings, small corrections or format notes; there is nothing to account for.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.4 inclusions `(S^co)_ad ⊆ S ⊆ (S_ad)^co`, newly cited by BraidedFusionAndModularData §0.3 | Ising ring (σ²=1+ψ), S=ℤ𝟙 and S=⟨1,ψ⟩ | S=ℤ𝟙: S^co=⟨1,ψ⟩, (S^co)_ad=ℤ𝟙, (S_ad)^co=⟨1,ψ⟩. S=⟨1,ψ⟩: S^co=R, (S^co)_ad=⟨1,ψ⟩, (S_ad)^co=⟨1,ψ⟩ | both inclusions hold, with equality where expected | none |
| §3.4 `R^(n)=ℤ𝟙 iff R_(n)=R` and `R^(j) ⊆ R_(c−j)` | Ising (c=2); K₀(Rep S₃) (ρ²=1+ε+ρ) | Ising: R^(1)=⟨1,ψ⟩=R_(1), R^(2)=ℤ𝟙, R_(2)=R. S₃: R^(n)=R, R_(n)=⟨1,ε⟩ for n≥1 | iff holds on both sides (nilpotent and not); j=1 inclusion is an equality | none |
| §0.3 Check on ℤ[x]/(x²−2), named in the description as the dual-positive control | r=1+√2x; character x↦−√2 | xr=2√2+x, χ(x)r=√2+2x; z_+ ↦ 1−2=−1 | regular-element formula fails as the Check says | none |
| §2.3 Check, the description's positive-module bound | s=1+x; M_x=[[0,2],[1,0]] | s²=3+2x, N=3; M_x²=2I; M_x≠M_xᵗ | as stated | none |

The rows for untouched statements stand as in the previous review, of `c6b93de`.

- Change checked: 0 lines in the folder since `c6b93de`; README, all 27 Lean declarations and `metadata.toml` (`core = true`) unchanged. Outside the folder the head changes BraidedFusionAndModularData's README and `Suggested.lean` and the pull request's own fingerprint record; the merge-base diff shows no change outside the ten folders the pull request owns and that record.
- Description against the head, sentences about this roadmap: adds the roadmap (folder is new, 3 files, 450 lines); six new roadmaps each with `core = true` (six `metadata.toml` added); "16 based-ring targets" (16 numbered sections); seven `Suggested` modules added or changed; BraidedFusionAndModularData uses §§1.2, 3.1–3.2, 3.4, 4.1–4.2 (union of its *Needs:* lines at lines 82, 502, 511, 524, 556); FusionArithmeticAndLifting §0.4 uses §§3.5–3.6; BraidedFusionWittAndCores §4.3 uses §3.3; ModularDataClassificationCertificates §3.3.5 uses §4.2; "only three files changed against `c6b93de`". All agree with the head except the sentence of C01.
- New citation of this roadmap by a changed passage: BraidedFusionAndModularData §0.3 cites §§3.2 and 3.4 for the commutator subcategory, its unit, dual and multiplication closure and the two inclusions; §3.2 defines the commutator (README line 120) and §3.4 proves the closure, both inclusions and the transfer to braided fusion categories (lines 138–140). The citation holds. No section of this folder changed, so no supplier-citation table is owed.
- Automatic checks: every worker check passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside. Fresh elaboration of `TauCetiRoadmap/BasedRingsAndFusionGradings/Suggested.lean` exited 0 with 14 `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Fingerprints: no unit of this folder changes fingerprint; there is no kind to read.
- Filed text: none found.

Overlap check: the prior ownership audit stands for FusionCategoriesOverArbitraryFields, PivotalSpherical, TensorMoritaAndCentres, BraidedFusionAndModularData and FusionArithmeticAndLifting; categorical cyclotomic characters belong to BraidedFusionAndModularData §4.7 and abstract formal codegrees to this roadmap §4.2. The repair at this head makes BraidedFusionAndModularData §0.3 cite §§3.2 and 3.4 here for the commutator subcategory, so that object has this roadmap as its single owner. No conflicting revision and no dropped cited id.

Source independence: changed passages only; 0 passages changed in the folder, 0 new source comparisons. Largest share remains EGNO, 10 of 16 section source lines. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The description's historical "35 direct edges" count was not reproduced; the fresh dependency check reports 1166 edges across 169 roadmaps and no problem.
- The description's cross-references to other open pull requests by number (their section numbers at their heads) were not opened in this round; they concern other folders.
- The description is longer than the part quoted to this review; what follows the cut was not read.
- Ostrik's publication venue was not confirmed from the publisher; no source passage changed in this round.

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.
