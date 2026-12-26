# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at a634f00)
**Verdict:** accepted

**Summary.** Accepted: the four-line update repairs the previous correction by citing LieHighestWeight §9.4 for reductive central characters, their exhaustiveness and the ordinary Weyl-orbit theorem. Its hypotheses and shifted parameters agree with the supplier on main and the pinned declarations. There are no findings, small corrections or format notes; no new question requires a human decision.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no blocking findings and one small correction.

- C01 — repaired: README §2.2's Needs paragraph, line 329, now cites LieHighestWeight §9.4; the supplier contract, line 1613, replaces the derivation with that section's highest-weight action, orbit theorem and exhaustiveness statements.

## Verified sound

| Statement | Instances tried | Left-side values | Right-side values | Result / change |
|---|---|---|---|---|
| §2.2 / contract: centre acts on highest weight λ−ρ by χ_λ | gl₂; λ(I)=7, λ(h)=2, ρ(h)=1; C=h²+2h+4fe | Highest weight m=1: I acts by 7; C by 1²+2=3 | χ_λ(I)=7; χ_λ(C)=2²−1=3 | Equal; correct shifted label |
| §2.2 / contract: χ_λ=χ_μ iff μ∈Wλ | gl₂; λ=(7,2); μ=(7,−2), (8,2), (7,3) | (I,C) values: (7,3); respectively (7,3), (8,3), (7,8) | Wλ={(7,2),(7,−2)}; membership respectively true, false, false | Both directions agree; centre stays fixed |
| Contract: every central character is some χ_λ | gl₂ character I↦7, C↦9; abelian ℂ; zero Lie algebra | Required generator values: (7,9); t↦b; scalar r↦r | λ=(7,√10): (7,10−1); λ=b: t↦b; λ=0: r↦r | Exhaustiveness agrees; algebraic closure retained |

Untouched statements and their adversarial rows stand as in the previous review of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | LieHighestWeight §9.2 | yes, main, README line 2060 | yes: reductive centre and Harish-Chandra maps | finite-dimensional characteristic-zero hypotheses; algebraic closure for stated HC refinements |
| §2.2 | LieHighestWeight §7.1 | yes, main, README line 992 | yes: raw/dot and translated/ordinary conventions | HC_lin evaluates HC_dot at λ−ρ |
| §2.2 | LieHighestWeight §7.2 | yes, main, README line 1409 | yes: invariant polynomial carriers and filtration | ordinary Weyl invariants distinguished from dot invariants |
| §2.2 | LieHighestWeight §9.4 | yes, main, README line 2202 | yes: highest-weight action, ordinary orbit theorem, exhaustiveness | ordinary-orbit paragraph assumes algebraic closure; matches ℂ |
| §2.2 | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes, main, README line 706 | yes: finite fibres for irreducible admissible compatible modules | unchanged prerequisite reread |

- Incremental scope: 2 changed passages, no new section, target, source or Lean declaration; the affected seeded target is §2.2. Five supplier sections opened; no new external-source locator requires verification.
- Pinned declarations opened: 4, in TauCeti `Algebra/Lie/HighestWeight/CentralCharacter/Reductive/Basic.lean`, lines 100, 246, 259 (`reductiveCentralCharacter`, its translated evaluation and orbit theorem), and `Reductive/Points.lean`, line 71 (`exists_eq_reductiveCentralCharacter`); algebraic closure is present for exhaustiveness.
- Automatic checks supplied for this head: all passed, including the targeted build, dependency check, section check and supplier-gap check. Independent dependency rerun: `depcheck: 149 roadmaps, 769 edges, 0 problem(s)`.
- Independent section rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Direct `lake env lean` elaboration passed silently. Independent targeted build passed, with a module-system import warning. Zero declarations: no signature or one-tactic probe applies.
- PR title and description checked against this folder's base diff and head: no contradiction introduced; the citation repair retains the supplier and mathematical targets. Totals independently confirmed: 91 READMEs and 15 Suggested.lean files. Changed paths are within the brief's named folders and fingerprint record; worktree remains unchanged.
- Filed text: none found.

Overlap check: read scope and ownership in AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicLFunctionsAndLocalFactors; their real representation inputs remain owned here, spectral extensions and local-factor applications remain theirs. The changed algebraic central-character contract is owned by LieHighestWeight §9.4 on main; the roadmap search confirms that owner. No ownership changes arise from this repair.

Source independence: changed passages only; 2 passages compared with 1 internal supplier (LieHighestWeight §§7.1, 7.2, 9.2, 9.4); only standard formulas and mathematical terminology retained. No external-source passage added. Largest share remains Bernstein–Krötz, 22 of about 90 named locators (previous review's count); no layer added, removed or reordered, so arrangement not rechecked.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

Scope: mainstream mathematics — automorphic forms and real reductive groups: Bernstein–Krötz, Israel J. Math. 199 (2014); Vogan, Ann. of Math. 120 (1984); Kostant, Ann. of Math. 74 (1961); Lapid, Israel J. Math. 112 (1999), venues verified in Crossref's records; Borel–Jacquet and Flath, Proc. Sympos. Pure Math. 33 (1979), as the README gives them. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; the record's classifications were not verified or inferred.
- Previously unavailable source texts remain unverified; this citation-only update adds no external locator requiring them.
- The description's fingerprint totals (2468 sections, 2420 editorial, 48 strengthened) were not recounted.

## Source issues

- none

## For the human reviewers

- none
