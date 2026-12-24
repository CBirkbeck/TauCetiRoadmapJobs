# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 119 lines changed since `70f8b4d`. The pull request's own change to this folder now repoints every citation of Nagata's theorem from AdicCoefficientsAndComparisons Layer L2 to EtaleCohomologyFoundations §G.2, which is on `main` and states exactly what is used, and adds EllipticCurves §3.3 to the *Needs:* line of §RD.7.11; both small corrections of the previous review are repaired. No finding; one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The supplier contract for EtaleCohomologyFoundations §G.2 lists §RD.3.23 among its users, but the *Needs:* line of §RD.3.23 does not cite §G.2

The new contract line (README line 14534) ends "Used in RD.3.1, RD.3.23, RD.3.24, RD.4.10 and RD.4.12". The *Needs:* lines of RD.3.1, RD.3.24, RD.4.10 and RD.4.12 each carry "EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base*"; that of §RD.3.23 does not, and §RD.3.23 mentions §G.2 only in its *Hypotheses* sentence (line 5721), as a remark that compactifications exist. The theorem of §RD.3.23 takes its compactifications as given and does not need the existence, so the two lists disagree about one edge. Either would make them agree: drop RD.3.23 from the contract line (as the list read before this change), or add §G.2 to the *Needs:* line of §RD.3.23.

## N01 — Step 1 of §RD.7.11 could name the pinned declaration that proves it

The pinned Tau Ceti proves the criterion as `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`), and EllipticCurves §3.3 names it. Naming it in step 1 (line 13650) or under "From Tau Ceti" would point an implementer straight to it.

## Previous findings

- The previous review (accepted at `70f8b4d`) had no finding (no R01). Its C01 is repaired: the *Needs:* line of §RD.7.11 now carries "EllipticCurves §3.3 *The ordinary/supersingular dichotomy*". Its C02 is repaired: §§RD.3.23 and RD.3.24 cite "EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base*". Its N01 is not taken up and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| EtaleCohomologyFoundations §G.2 as the new contract line states it: separated finite-type `f : X → S`, `S` qcqs, factors as quasi-compact open immersion then proper | `𝔸¹_k ⊂ ℙ¹_k`; `X` proper (identity); negative control: affine line with doubled origin | `ℙ¹_k` proper, `𝔸¹` open and quasi-compact; identity is a compactification (`Compactification.identity`); doubled line is not separated, an open subscheme of a proper `k`-scheme is | Contract line equals §G.2 and the pinned `compactificationProperty` (open immersion ∧ quasi-compact ∧ proper); "separated" is needed and present; none |
| §RD.7.11, whose *Needs:* line now cites EllipticCurves §3.3: supersingular over `𝔽_q` ⇔ `p ∣ a` | `y²=x³+x` over `𝔽₃`; wrong variant `a = 0` on `y²+y=x³+x` over `𝔽₂` | `x=0`: 1 point, `x=1`: 0, `x=2`: 2, plus ∞: 4 = 3+1−a, `a=0`, `3∣0`; over `𝔽₂` §3.3 gives `a=−2≠0`, `2∣−2` | Divisibility form is what §3.3 states and what step 1 uses; none |

The rows of the previous review, of `70f8b4d`, for untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.3.1 (*Needs:*) | EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base* | yes, on `main` and at this head (README line 64) | yes: `Nonempty (TauCeti.Compactification f)` for separated finite-type `f` to a qcqs base | none |
| §RD.3.23 (*Hypotheses*) | EtaleCohomologyFoundations §G.2 | yes | yes | not on the *Needs:* line (C01) |
| §RD.3.24 (*Needs:* and first bullet) | EtaleCohomologyFoundations §G.2 | yes | yes: existence of a proper `Y ⊃ X` for separated finite-type `X/k` | none |
| §RD.4.10 (*Needs:* and step 1) | EtaleCohomologyFoundations §G.2 | yes | yes | none |
| §RD.4.12 (*Needs:*) | EtaleCohomologyFoundations §G.2 | yes | yes | none |
| §RD.7.11 (*Needs:* and step 1) | EllipticCurves §3.3 *The ordinary/supersingular dichotomy* | yes, at this head (this pull request adds the section heading; README line 889) | yes: `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | none |
| §RD.0.2 (*Needs:* and API) | RestrictedPowerSeries §§1.1–1.2 and §7.1 | yes: §1.1 *Norms, completeness and approximation*, §1.2 *Changing the radii*, §7.1 *Series on an open disc* | yes: restricted series at a radius as a Gauss-normed ring, change of radius, and the open-disc subring with its Gauss-norm topology | the italic title *Closed-disc coefficient algebras* is a description, not a heading of the supplier; main's text, merged in; not the pull request's |
| §RD.0.2 (*Needs:* and API) | LocallyAnalyticDistributions §0.0 (*Locally convex spaces and separation*, *Locally convex limits*) | yes: both are bold items of §0.0 | yes: the category of nonarchimedean locally convex K-spaces, and inductive limits with the finest locally convex topology and their continuity criterion | the diff replaces `Layer 0` and a declaration name by the section; main's text, merged in; not the pull request's |
| §RD.3.1 (*Needs:*) | AdicSpacesPartIII §R2.3 (two items) and §R2.4 (*Tubes `]T[`*) | yes: the three bold items stand in §R2.3 *generic fibres* and §R2.4 *specialisation, tubes and rig-points* | yes: `d(X)` as Raynaud's generic fibre, its compatibility with fibre products and base field extension, and tubes of locally closed subsets | the prose also names `SchemeAndStackFoundations Layer SF.0`, which that roadmap heads `Layer 0`; untouched, main's text, merged in; not the pull request's |
| §RD.3.23 (*Needs:*) | SchemeAndStackFoundations §4.12 | yes: §4.12 *Generic flatness, flattening, domination and Chow's lemma* | yes: every modification of a Noetherian integral scheme is dominated by an admissible blow-up, and two by a common one | the italic title is a description of the statement `modification_domination`; untouched |
| §RD.4.12 (*Needs:*) | AdicSpacesPartIII §R3.2 (*Kiehl's theorem*) and §R3.4 (*Kiehl's Theorem B on quasi-Stein spaces*) | yes: both bold items found under those headings | yes: coherent sheaves on a strongly noetherian Tate affinoid, and vanishing of higher coherent cohomology on quasi-Stein spaces | only the §G.2 item of this line changed |
| §RD.4.43 (*Needs:*) | CrystallineCohomology §CR.5.1 (*Logarithmic differentials*, *Absolute semistable residue maps*) and §CR.5.2 (*Exactification of log immersions*) | yes: the three bold items found | yes: log differentials of a prelog ring map, residue maps of a semistable chart, exactification of a closed immersion of fine log schemes | none; main's text, merged in; not the pull request's |
| §RD.4.43 (*Needs:*) | AdicSpacesPartIV §F1.5 (*The Monsky–Washnitzer weak completion*) and §F1.17 (*Weak formal schemes, their reductions and their completions*) | yes: both bold items found; §F1.17 is on `main` | yes: `S†` of a finitely generated `O_K`-algebra; weak formal schemes over a complete DVR with weakly complete localisations | §F1.17 is the citation the diff adds; main's text, merged in; not the pull request's |
| §RD.4.44 (*Needs:*) | CrystallineCohomology §§CR.5.1–CR.5.4, CR.6.4 and CR.6.5 | yes: all six headings found (§CR.6.4 *Convergent complexes on tubes and Witt models*, §CR.6.5 *Log rigid Hyodo–Kato cohomology*) | yes: log de Rham complexes and exactification; convergent log embedding complexes; log rigid Hyodo–Kato cohomology with a locally constant coefficient sheaf and its proper case | two italic titles (*Ringed-site comparison…*, *Log rigid Hyodo–Kato complex with…*) are descriptions, not the supplier's item titles; main's text, merged in; not the pull request's |
| §RD.4.44 (*Needs:*) | AdicSpacesPartIV §§F1.5, F1.7, F1.9, F1.17 and F1.18 | yes: five headings found, each with the bold item named | yes: weak completions, dagger spaces, `Ω^1_A` of a dagger algebra, weak formal schemes, and the dagger generic fibre of a weak formal scheme | §§F1.17 and F1.18 are the citations the diff adds; main's text, merged in; not the pull request's |
| §RD.4.44 (*Needs:*) | SchemeAndStackFoundations §4.12 (Chow's lemma) | yes | yes: `chow_lemma` for separated finite-type `X → S` with `S` Noetherian | none |
| §RD.4.44 (*Needs:*) | EnhancedDerivedSheaves §§E2.6 and E2:towers.1 | yes: §E2.6 *Hypercovers and descent*, §E2:towers.1 *Derived limits of towers* | yes: hypercover descent for the enhanced derived category and `Rlim` of a coherent tower | none |
| §RD.5.31 (*Needs:*) | EnhancedDerivedSheaves §0.3 and Layer E2:towers | yes: §0.3 *Tensor, internal Hom and derived limits*; Layer E2:towers *Coherent towers and pro-towers* | yes: the module derived limit with its Milnor sequence `0 → lim¹ → H^r(Rlim) → lim → 0` | cites a whole layer where §E2:towers.1 is used; untouched, main's text, merged in; not the pull request's |
| §RD.5.31 (*Needs:*) | AdicSpacesPartIII §§R3.2, R3.4 and R3.7 | yes: *Kiehl's theorem*, *Dense restriction of coherent quasi-Stein sections*, *Proper GAGA: comparison of coherent cohomology (Köpf)* | yes | none |
| §RD.5.31 (*Needs:*) | LocallyAnalyticDistributions §0.0 (*Locally convex limits*) | yes | yes: locally convex inductive and projective limits | the citation the diff changes on this line; main's text, merged in; not the pull request's |
| §RD.5.40 (statement and *Needs:*) | LocallyAnalyticDistributions §0.0 (two items) and §0.2 (*The nonarchimedean Hahn–Banach theorem*) | yes: the Hahn–Banach item stands in §0.2 *Strict sequences and three-space properties* | yes: locally convex K-spaces and their limits; extension of a bounded functional over a spherically complete field | the diff replaces `Layer 0` by `§0.0`; main's text, merged in; not the pull request's |
| §RD.5.41 (API) | LocallyAnalyticDistributions §0.0 | yes | yes: the general locally convex facts the bullet defers to | prose citation, not on the *Needs:* line |
| §RD.5.42 (*Needs:*) | LocallyAnalyticDistributions §0.2 (*Hahn–Banach*) and §0.0 (*Locally convex limits*) | yes | yes | none; main's text, merged in; not the pull request's |
| §RD.5.44 (*Needs:* and step 1) | LocallyAnalyticDistributions §0.0 (*Locally convex spaces and separation*) | yes | yes: the definition of the spaces; the diff drops a citation of §0.3 for the bounded sets and derives them from §RD.5.40 by polars instead | none; main's text, merged in; not the pull request's |
| Scope and ownership; "From TauCetiRoadmap" | EtaleCohomologyFoundations §G.2; EllipticCurves §3.3 | yes | yes, as above | none |

- Change since `70f8b4d`: README 53 lines, `metadata.toml` 1 line (`core = true`), generated `STATUS.md` and `PROGRESS.md` 65 lines; `Suggested.lean` 0 lines. Of the README lines, those citing LocallyAnalyticDistributions §0.0 and AdicSpacesPartIV §§F1.17–F1.18 and the `core` key are `main`'s, brought in by a merge. Against the merge base the folder differs by 33 README lines: the §G.2 and §3.3 citations only; 8 layers, 0 headings, 0 Lean declarations removed, added or restated.
- No citation of AdicCoefficientsAndComparisons remains in the README (11 at the merge base, 0 at this head); the Dependencies paragraphs of Layers RD.3 and RD.4 both name EtaleCohomologyFoundations.
- Source locators checked against a text: 0. No changed line cites a source, and no target of the seeded sample falls in a changed or dependent passage.
- Library declarations opened at the pin: 2, `TauCeti.compactificationProperty` and `TauCeti.Compactification` (`TauCeti/AlgebraicGeometry/Compactification/Basic.lean`).
- Cross-roadmap citations resolved: 7 rows (table); EtaleCohomologyFoundations is on `main` and earlier in the merge order.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no `set_option`. Dependency check: `depcheck: 119 roadmaps, 553 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Title and description against the head: the entry "Nagata compactification is cited to EtaleCohomologyFoundations §G.2 in place of AdicCoefficientsAndComparisons Layer L2, which does not state it. §RD.7.11 needs EllipticCurves §3.3." describes the change exactly, including the supplier exchanged.
- Files changed outside the folder against `main`: only folders this pull request owns under `TauCetiRoadmap/` and its fingerprint-change record. One other open pull request changes this folder and merges cleanly with this head.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); the objects the change concerns are Nagata compactification, owned by EtaleCohomologyFoundations §G.2, and the supersingularity criterion, owned by EllipticCurves §3.3; nothing shared.

Filed text: none found.

Source independence: changed passages only; 4 passages (the contract line for §G.2, the *Hypotheses* sentence of §RD.3.23, step 1 of §RD.4.10, the scope clause) compared with 0 sources, since each is a section id beside a one-sentence statement of a standard theorem; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of its Frobenius slope statements, after Waterhouse (1969). Rests on the README and its source list.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) (journal page read) and Compositio Math. 142 (2006) (publisher's copy found); Duke 134 (2006) for finiteness as the README gives it, arXiv text held; no cited author is the pull request's author; rests on Mathlib and Tau Ceti power-series and derivation API.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report was available for this head, so the kinds were not compared.
- The Duke Math. J. venue of Kedlaya's finiteness paper: not confirmed from the journal's own page; the arXiv text was the only copy read.
- Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, p. 536 (the *Sources* line of §RD.7.11): untouched text, not among the texts held; not opened.

## Source issues

- none

## For the human reviewers

- none
