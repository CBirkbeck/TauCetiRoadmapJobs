# Review of ReductiveGroupsPartII (pull request #9836 at 4e128d6)
**Verdict:** accepted

**Summary.** Accepted: the revised square-zero lifting argument and its cited prerequisites introduce no mathematical defect, and both earlier small corrections are repaired. There are no blocking findings or small corrections; one inherited format note concerns text unchanged by this pull request and belongs in a separate change. No new question is left for human reviewers.

## N01 — Untouched text: README, RG2.5.3 Check labels look like declared Lean names

In `TauCetiRoadmap/ReductiveGroupsPartII/README.md`, line 7036, `twistingElement_gl_n` remains in code font although neither `Suggested.lean` nor the pinned libraries declares it. Italicizing such Check labels would distinguish them from declarations; this is for a separate pull request, leaving this revision's untouched text alone.

## Previous findings

The review of `7c16df9` had no P1 or P2 findings. Its three remarks are accounted for here:

- C01 — repaired: RG2.3.11, lines 5166–5194, expands the augmentation-ideal calculation, restricts lifting to affine opens and names all four library prerequisites in its *Needs:* line.
- C02 — repaired: the downstream-consumer sentence, lines 7316–7317, explicitly names CrystalsAndSyntomicWindowsPartII §2.4(5) and the vector-group case it uses.
- N01 — not repaired: the Check label `twistingElement_gl_n` remains in code font at line 7036; inherited format note N01 above.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.11: open factorization survives square-zero thickening | `B = k[ε]/(ε²)`, `I = (ε)`; `U′ = D(X) ⊂ 𝔾_a` | Both spectra have one point; `1 + bε` reduces to `1`, and its inverse is `1 − bε`. | Holds | none |
| An affine open containing the closed unit contains the unit section | `R = k[[t]]`; pull back the open along the unit | An open containing `(t)` contains `(0)`; the inverse image is all `Spec R`. Generally every prime specializes to the maximal ideal. | Holds | none |
| Zero differential kills the reduction kernel | `𝔾_a`, `f(X)=X²`, characteristic `2`; augmentation ideal `J=(X)` | `f*(J) ⊂ J²`; `D(X²)=2ε(X)D(X)=0`; `f(bε)=0`. With `f=id`, `f(bε)=bε`. | Holds; wrong differential distinguished | none |
| Kernel argument does not require commutativity | `GL₂`, entrywise square Frobenius, characteristic `2`; `k=I₂+εA` | `F(k)=I₂`; hence `F(x′k)=F(x′)`. The calculation permits arbitrary matrices `A` and noncommuting points. | Holds | none |
| Affine-open lift exists and is unique | `𝔾_a`, characteristic `2`, `U′=D(X)`, `x=1`, `y=bε`, `x′=1+cε` | `x̃=y+F(x′)=1+bε`; `Φ(x̃)=bε=y`; every lift `1+dε` has image `dε`. | Unique lift stays in `U′` | none |
| Multiplication order in the general lift | Noncommutative `G`; `x̃=yf(x′)` and equal reductions | `x̃ mod I=ȳf(x)=x`; `f(x̃)=f(x′)`; `Φ(x̃)=yf(x′)f(x′)⁻¹=y`. | Holds without commuting factors | none |
| Formal étaleness yields étaleness on the affine cover | Same `𝔾_a` example; `Φ(X)=X−X²` | `dΦ/dX=1`; for every `(x,y)` lifting square the fibre of lifts has exactly one element. | Matches cited criteria | none |
| Added consumer sentence: §2.4(5) uses the vector-group case | Finite `I`, `π(x^(p))=x`; also `I=∅` | `C(x^(p))=π(x^(p))−L(x^(p))=x−L(x^(p))=y`; empty tuple maps to the unique empty tuple. | Correct use | none |

Rows for untouched statements stand as in the previous review, of `7c16df9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | CrystalsAndSyntomicWindowsPartII §2.4(5) | yes, README lines 592 and 619–621 at #9836 | yes: obtains `x−L(x^(p))=y` from RG2.3.11 | Consumer, not a prerequisite. |

RG2.3.11's changed *Needs:* paragraph cites only pinned library declarations, no other roadmap.

- Source locators: 0 external locators added or changed; no seeded target falls in the changed passages. The unchanged Milne AG, Proposition 27.54 comparison retains the preceding review's verification.
- Library declarations opened: 5 at the Tau Ceti pin: `FormallySmooth.of_smooth_of_isAffine` and `formallyEtale_iff_existsUnique_lift_quotient` in `TauCeti/AlgebraicGeometry/Morphisms/FormallySmooth.lean`, lines 363 and 286; `etale_of_formallyEtale` in `TauCeti/AlgebraicGeometry/Morphisms/Etale/FormallyEtale.lean`, line 58; `existsUnique_algHom_comap_maximalIdeal_of_etale` in `TauCeti/RingTheory/Henselian/Strict.lean`, line 141; `formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id` in `TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.lean`, line 56. Their hypotheses cover the stated uses and comparison.
- Cross-roadmap citations: 1 changed consumer citation resolved at its head, including its matching supplier contract; 0 changed supplier citations. The unchanged theorem supplies exactly the equation used in §2.4(5).
- Automatic checks: the targeted build, dependency check, section check and supplier-gap check passed in the supplied results; only the outside-folder flag below was set aside. Independent reruns returned `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)` and `sections: 0 finding(s) against 9839cf057eb4 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` succeeded with 11 `sorry` warnings and no errors. No Lean declaration changed, so no new signature or one-tactic probe was needed.
- Record: the total change against the merge base is 59 inserted README lines, no deletions; all seven layer ids and titles remain. No existing unit's fingerprint requires classification here; `metadata.toml` has `core = true`; the diff outside the four explicitly included folders and the named fingerprint record is empty.
- Pull-request text: its title names the primary roadmap; the prose explicitly describes RG2.3.11 as an addition to ReductiveGroupsPartII and records the added downstream-consumer sentence. This agrees with the head; no section, declaration or supplier removal is omitted.
- Filed text: none found.

Overlap check: read the scope and ownership of ReductiveGroupsPartIII, AdelicAlgebraicGroups and ReductiveGroups. ReductiveGroups owns finite-field Lang in §7a.2; AdelicAlgebraicGroups consumes RG2.3.7; ReductiveGroupsPartIII owns arithmetic conjugacy and global tori. The revised proof introduces no new object or competing ownership. The search across main and open heads found RG2.3.11 and its consumers, not another strictly henselian Lang target.

Source independence: changed passages only; two revised proof passages compared with two pinned Tau Ceti source files (`Morphisms/FormallySmooth.lean` and `Morphisms/Etale/FormallyEtale.lean`), with only standard mathematical wording shared. The augmentation calculation was expanded independently. No external locator changed; no layer was added, removed or reordered, so the previous arrangement comparison stands.

Research link: Layer RG2.3's Lang's theorem and integral models are inputs of Kisin–Pappas (2018) and Kisin–Zhou (2025) on integral models of Shimura varieties (README, RG2.3.7). The addition carries Lang (1956) and Steinberg (1977), as cited in Milne AG v2.00 p. 488, to strictly henselian bases for CrystalsAndSyntomicWindowsPartII's Cartier sequence. Rests on the README and Milne's notes.

Scope: mainstream mathematics — the added section extends Lang's theorem (Lang, Amer. J. Math. 78, 1956; Steinberg, Contributions to Algebra, Academic Press, 1977; venues from Milne's bibliography, not publishers) to strictly henselian bases; the roadmap rests on Bruhat–Tits, Publ. Math. IHÉS 41 (1972), 60 (1984). No cited work is by the author.

## Not verifiable

- The preceding review verified the venues of Lang (1956) and Steinberg (1977) through Milne's notes and bibliography, not publisher pages; this unchanged limitation remains.

Automatic checks set aside as false positives: the rule excluding unrelated changes flags AbelianSchemesAndArithmeticModuli, but that roadmap is explicitly included in this pull request and reviewed separately; its section numbering belongs to that review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
