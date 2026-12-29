# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff00df2`; the folder is unchanged, and this round read the pull request's title and description against the head. The description's entry for this roadmap (Nagata compactification cited to EtaleCohomologyFoundations §G.2; §RD.7.11 needs EllipticCurves §3.3) is exactly what the folder's 33-line change against the merge base does, and both cited sections exist and state what is used. No finding; one small correction and one format note, both carried from the previous review and neither blocking; nothing is left for a human to decide.

## C01 — The supplier contract for EtaleCohomologyFoundations §G.2 lists §RD.3.23 among its users, but the *Needs:* line of §RD.3.23 does not cite §G.2

The contract line (README line 14534) ends "Used in RD.3.1, RD.3.23, RD.3.24, RD.4.10 and RD.4.12". The *Needs:* lines of RD.3.1, RD.3.24, RD.4.10 and RD.4.12 each carry "EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base*"; that of §RD.3.23 does not, and §RD.3.23 mentions §G.2 only in its *Hypotheses* sentence (line 5721), as a remark that compactifications exist. The theorem of §RD.3.23 takes its compactifications as given and does not need the existence, so the two lists disagree about one edge. Either would make them agree: drop RD.3.23 from the contract line, or add §G.2 to the *Needs:* line of §RD.3.23.

## N01 — Step 1 of §RD.7.11 could name the pinned declaration that proves it

The pinned Tau Ceti proves the criterion as `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`), and EllipticCurves §3.3 names it. Naming it in step 1 (line 13650) or under "From Tau Ceti" would point an implementer straight to it.

## Previous findings

The previous review, of `ff00df2`, had no finding (no R01). Its C01 is not repaired (the folder is unchanged) and is written again above as C01. Its N01 is not taken up and is written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.7.11 step 1, citing EllipticCurves §3.3: over `𝔽_q`, supersingular ⇔ `p ∣ a` | `y²=x³+x` over `𝔽₇`; negative control the same equation over `𝔽₅` | `𝔽₇`: affine points 1+2+2+2 = 7, with ∞ 8 = 7+1−a, `a=0`, `7∣0`; `𝔽₅`: 1+1+1 = 3, with ∞ 4 = 6−a, `a=2`, `5∤2` | Supersingular for `7 ≡ 3 mod 4`, ordinary for `5 ≡ 1 mod 4`, as §3.3's criterion (and its own `5 ∤ 2` Check) gives; none |
| EtaleCohomologyFoundations §G.2 as the contract line states it: separated finite-type `f : X → S`, `S` qcqs, is a quasi-compact open immersion followed by a proper map | `𝔾_m ⊂ ℙ¹_k`; `X` proper; negative control: line with doubled origin | `ℙ¹_k` proper, `𝔾_m` open and quasi-compact; identity factorisation; doubled line non-separated, so it embeds in no proper `k`-scheme | Contract line equals §G.2 and the pinned `compactificationProperty_iff` (open immersion ∧ quasi-compact ∧ proper); none |

The diff changes no statement; the rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.3.1 (*Needs:*) | EtaleCohomologyFoundations §G.2 *Nagata compactification over a qcqs base* | yes, on `main` and at this head (heading at README line 64) | yes: `Nonempty (TauCeti.Compactification f)` for separated finite-type `f` to a qcqs base | none |
| §RD.3.23 (*Hypotheses*) | EtaleCohomologyFoundations §G.2 | yes | yes | not on the *Needs:* line (C01) |
| §RD.3.24 (*Needs:*) | EtaleCohomologyFoundations §G.2 | yes | yes | none |
| §RD.4.10 (*Needs:* and step 1) | EtaleCohomologyFoundations §G.2 | yes | yes | none |
| §RD.4.12 (*Needs:*) | EtaleCohomologyFoundations §G.2 | yes | yes | none |
| §RD.7.11 (*Needs:* and step 1) | EllipticCurves §3.3 *The ordinary/supersingular dichotomy* | yes, at this head (heading at README line 889; this pull request adds it) | yes: `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | none |

- Change since `ff00df2`: 0 lines in the folder (README, `Suggested.lean`, `metadata.toml` all identical); neither EtaleCohomologyFoundations nor EllipticCurves changed since `ff00df2` either. Against the merge base `b25317f` the folder differs by 33 README lines (15 insertions, 18 deletions): the §G.2 and §3.3 citations only; 0 layers, headings or Lean declarations removed, added or restated.
- Title and description against the head: the entry "Nagata compactification is cited to EtaleCohomologyFoundations §G.2 in place of AdicCoefficientsAndComparisons Layer L2, which does not state it. §RD.7.11 needs EllipticCurves §3.3." matches the change (0 citations of AdicCoefficientsAndComparisons remain in the README; 11 at the merge base). Its closing count, 91 READMEs and 15 `Suggested.lean` files changed against `main` plus the classification file, was recomputed at this head: 91, 15, and the one file `goals/fingerprint-changes/section-remaining-layers.toml`. No sentence about this folder is contradicted, and no change to it is left unstated.
- Source locators checked against a text: 0. No line changed, and no target of the seeded sample falls in a changed or dependent passage.
- Library declarations opened at the pin: 2, `TauCeti.compactificationProperty` with `compactificationProperty_iff` (`TauCeti/AlgebraicGeometry/Compactification/Basic.lean`) and `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`).
- Cross-roadmap citations resolved: 6 rows (table); both suppliers are on `main`. `metadata.toml` has `core = true`.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no `set_option`. Dependency check: `depcheck: 168 roadmaps, 1167 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Files changed outside the folder against `main`: only roadmap folders this pull request owns under `TauCetiRoadmap/` and its fingerprint-change record. One other open pull request changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); the objects the pull request's change concerns are Nagata compactification, owned by EtaleCohomologyFoundations §G.2, and the supersingularity criterion, owned by EllipticCurves §3.3; nothing shared.

Filed text: none found.

Source independence: changed passages only; no passage changed since `ff00df2`, so 0 passages compared with 0 sources; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of its Frobenius slope statements, after Waterhouse (1969). Rests on the README and its source list.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) (journal page read) and Compositio Math. 142 (2006) (publisher's copy found); Duke 134 (2006) for finiteness as the README gives it, arXiv text held; no cited author is the pull request's author; rests on Mathlib and Tau Ceti power-series and derivation API.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report could be made for this head (it conflicts with the branch it merges into, so there is no merge to check), and the kinds were not compared.
- The Duke Math. J. venue of Kedlaya's finiteness paper: not confirmed from the journal's own page; the arXiv text was the only copy read.
- Waterhouse, *Abelian varieties over finite fields*, Theorem 4.1, p. 536 (the *Sources* line of §RD.7.11): untouched text, not among the texts held; not opened.

## Source issues

- none

## For the human reviewers

- none
