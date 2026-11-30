# Review of TiltingTheory (pull request #3310 at d2fba92)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** accepted

**Summary.** Accepted: no finding, and the previous review had none to carry. The eight changed lines are four bibliography entries; they repair the small correction and the format note of the previous review (Weibel's entry now links the publisher, Krause's entry names arXiv:1410.2822v1 and its year), and the in-text citations of T0.1, T0.3, T3.1 and T3.3 agree with the entries as rewritten. There are no small corrections and no format notes. The new page for Bass (§5, p. 478) and the first page of Happel's Chapter III, §2 (p. 103) could not be opened, which is recorded below and for the human reviewers together with the two unread primary sources of the earlier reviews.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for here.

- C01 — repaired: "**[W94]** C. A. Weibel, *An Introduction to Homological Algebra* (1994), Theorems 2.7.2 and 2.7.6 (balancing Tor and Ext). [Publisher](https://doi.org/10.1017/CBO9781139644136)."
- N01 — repaired: "**[KRS]** H. Krause, *Krull-Schmidt categories and projective covers*, arXiv:1410.2822v1 (2014), Theorem 4.2"; the text read (KRS line 5) is that version, and its Theorem 4.2 (KRS line 451) is the cited one.
- Question on [Bass] — answered in the text, not verified: "In §5, p. 478, Bass defines the little finitistic projective dimension for left modules immediately before Proposition 5.1."
- Question on [Ha88] — settled: the end page is no longer asserted ("begins on p. 103").

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T0.1, uniqueness of decomposition, [KRS, Theorem 4.2] as the entry now cites it | `A = k × k`, `M = S₁ ⊕ S₁ ⊕ S₂`, `N = S₁ ⊕ S₂`; control `ℤ[√−5]`, `R ⊕ R ≅ I ⊕ I⁻¹` | `add M = add N`, both have summand classes `{S₁, S₂}`, basic representative `S₁ ⊕ S₂`; control: `End(R) = R` not local, hypothesis of KRS line 451–455 fails, as it must | holds; locator and version agree | none |
| T0.3, little finitistic dimension, [Bass, §5, before Proposition 5.1] | `A = k[ε]/(ε²)`; `A = k` | finite projective dimension ⇒ projective, supremum 0, although `pd k = ∞` (so the supremum over finite values is not the global dimension); `findim k = 0` | holds; Bass p. 478 not read | none |
| T3.1 item 3, [W94, Theorems 2.7.2, 2.7.6] | `A = B = ℤ`, `U = ℤ/2` (so `d = e = 1`), `X = ℤ/2` in degree 0 | Tor from a resolution of either variable: `ℤ/2` in degrees `−1, 0` ⊆ `[−1,0]`; Ext: `ℤ/2` in degrees `0, 1` ⊆ `[0,1]` | holds; theorem numbers not read | none |

The rows for the untouched statements stand as in the previous review, of `7dfb933`. The diff changes no statement and no Lean declaration.

- Source locators checked against the text: 1 (KRS line 451, Theorem 4.2; KRS line 5 for the version); 3 not readable (Bass, W94, Ha88).
- In-text citations compared with the four rewritten entries: T0.1 (line 30), T0.3 (line 38), T3.1 item 3 (line 95), T3.3 (line 113); each agrees with its entry.
- Cross-roadmap citations: none changed; the one name reported as found nowhere, `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction`, is the target of NoncommutativeFlatness (`TauCetiRoadmap/NoncommutativeFlatness/Suggested.lean`, line 1002, on main), as the README says.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; none set aside. Elaboration of `Suggested.lean`: six `sorry` warnings (lines 122, 144, 180, 192, 218, 234) and nothing else; the file is unchanged since the previous review, so its signatures and the one-tactic probe stand.
- Pull request text: title and description agree with this head (new roadmap, both files only, six `sorry` warnings, suppliers as stated); the bibliography change alters nothing they describe. Changes outside the folder: none.
- Overlap check: read ArtinAlgebras, NoncommutativeFlatness, GrothendieckEulerForms and QuiverRepresentations as in the previous review; the change touches no object; the derived bimodule tensor–Hom adjunction stays with DGAInfinity §5.1, cited; nothing else shared.

Source independence: changed passages only; 1 passage compared with 1 source (KRS), none shared; Bass, W94 and Ha88 not readable; largest share AR, 5 of 27 locators, its text not readable; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layer 2 is the correspondence of Auslander–Reiten (1991, Theorem 5.5) that Iyama–Zhang (2019, Theorem 2.1) restate and build on; Layer 4 is Iyama's rejective-chain interface used by Tsukamoto (2020); Layer 3 is the Cline–Parshall–Scott, Happel, Rickard tilting equivalence. Rests on the README's references and the three texts read.

## Not verifiable

- [Bass] §5, p. 478, before Proposition 5.1: the publisher's page refused the request again; the new page number is unverified.
- [W94] Theorems 2.7.2 and 2.7.6: the publisher's page is paywalled; cited by locator.
- [Ha88] Chapter III, §2, from p. 103: the publisher's contents file is on a host that could not be read here.
- [CPS86]: paywalled; cited as history, without a locator.
- [AR], [AS], [Miy86], [Ri]: as in the earlier reviews (paywalled or refused); [IZ] read as arXiv:1801.04738v3.

## Source issues

- none

## For the human reviewers

- **Not tested.** Auslander–Reiten 1991, the source with the largest share of locators (5 of 27), could not be read: wording and arrangement were not compared with it.
- **Not tested.** Auslander–Smalø 1981, Theorem 2.4, the only source of the headline T1.4, could not be read; the statement in the README is the standard one.
- **Not tested.** The page added for Bass 1960 (§5, p. 478, README line 175) and Happel's p. 103 (line 182) could not be opened; neither supports a stated theorem beyond a definition and a historical pointer.
