# Review of FunctionFieldLeadingTermsPartIV (pull request #9893 at 0c284aa)
**Verdict:** accepted

**Summary.** Accepted: the changed explanation and pull request description now retain the resolution hypothesis of the sign theorem. No blocking findings or small corrections remain; one optional format note is carried forward. The external formalisation's reuse licence remains for human review, and the supplier numbering collision remains deferred to integration.

## N01 — The lead prerequisite of §3.9 could be cited explicitly

In `TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md`, line 812, the needs paragraph could also name FunctionFieldLeadingTerms §1.3(a), which defines leads. That dependency already holds through §2.4; this is the previous optional note, not a scheduling defect.

## Deferred findings

- D01 — stands.

## Previous findings

The preceding review had no R-numbered findings.

- C01 — not repaired: deferred (D01).
- C02 — repaired: the downstream-consumer sentence at lines 1368–1369 and both explanatory sign claims in the description now say “given (R₀) over every prime field”, matching §3.9(c) and `sign_on_torus`.
- N01 — not repaired: the needs paragraph of §3.9 still reaches FunctionFieldLeadingTerms §1.3 through §2.4; the optional explicit citation remains N01.

## Verified sound

For the first row, take `E/𝔽₂ : y² + y = x³`, with three rational points and trace zero.

| statement | instances tried | left-hand value | right-hand value | result | change |
| --- | --- | --- | --- | --- | --- |
| §3.9(c), cited by the changed sentence; `sign_on_torus` | `E × 𝕋₂`; zero abelian scheme | elliptic lead `(0,(3/2)/3)=(0,1/2)`; zero lead `(0,1)` | required coefficients `1/2>0`, `1>0`; at `n=2`, corrected ghosts `−3+4=1≤2` | agrees; resolution remains an explicit hypothesis | explanation repaired |
| DeligneWeightsAndPurity §4.8, added prerequisite citations | `ℙ¹/𝔽₂`; two disjoint copies | arithmetic traces `1+1/2=3/2`; `2+2/2=3` | normalised counts `3/2`; `6/2=3` | pairing and rational-realisation inputs fit | no formula changed |
| SchemeAndStackFoundations §2.27, two Godement forms and revised Check | one-point space, coefficient group `ℤ` | cosimplicial differentials `0,id,0,id`; cokernel complex `ℤ→0→0` | both `H⁰=ℤ`, `Hⁿ=0` for `n>0`; unsigned first map `×2` has kernel `0` | both forms compute the same cohomology | clarification preserves §5.12's comparison |

The other adversarial rows stand as in the previous review of `17cf8a3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers; §3.9 | FunctionFieldLeadingTerms §1.5(b) | #9842, §1.5 | yes | sign class quantifies over every prime and every lead |
| §3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4(c) | main | yes | resolution is a hypothesis; it supplies smooth projective compactification |
| N01; §2.4 | FunctionFieldLeadingTerms §1.3(a) | #9842, §1.3 | yes | lead and nonzero leading coefficient; existing indirect prerequisite |
| §3.8 | DeligneWeightsAndPurity §4.8 | this head | yes | added §0.16 pairing and EtaleCohomologyFoundations §F.4.5 inputs support the same trace statement |
| DeligneWeightsAndPurity §4.8 | EtaleCohomologyFoundations §§F.2.2, F.4.5, F.5, F.6, F.10.2 and F.10.2b | main | yes | base extension, rational finiteness, duality, trace and inverse Frobenius |
| DeligneWeightsAndPurity §4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | main | yes | rational trace formula, specialised to constant coefficients |
| §5.12 | SchemeAndStackFoundations §2.27 | this head | yes | naturality, connecting maps and pullback now explicitly cover both Godement forms |

- Sources: three OAI26lib locators reopened at commit 25d68c0: LFunctions/Special.lean, GmSign; LFunctions/Sign.lean, its instance; LFunctions/NonProper.lean, smooth_qp. The latter two retain the resolution input.
- Library: three declarations opened at the pin: `TauCeti/Topology/Sheaves/Godement/Basic.lean:437`, `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48`, `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176`; the comparison uses the iterated-cokernel resolution as the revised supplier says.
- Lean: direct elaboration passed with exactly six `sorry` warnings. The elaborated type of `sign_on_torus` retains its resolution argument and matches §3.9(c); the Lean file and its other signatures are unchanged.
- Automatic checks: every worker check passed at this head, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent dependency and section results follow below.
- Filed text: one section compared, §9 of board issue 45413; departures: none. The changed explanation preserves the filed resolution hypothesis and leaves the theorem and its status unchanged.
- PR text and scope of change: title, summary block and prose match the new folder, six Lean headlines, conditional sign and two supplier additions. No excluded-folder changes, no fingerprint transitions in this folder, and `core = true`.

```text
depcheck: 167 roadmaps, 1147 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); AbelianDualityAndLifting (#9810 at 49522a4); NeronModelsAndHeights (#9780 at 5ba7b08); NeronModelsAndHeightsPartII (#9835 at 0cb9f20); FunctionFieldLeadingTerms (#9842 at 8ed44a0); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 10d011f5fe4c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous audit of NeronModelsAndHeightsPartII, FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencils and ResolutionInPositiveCharacteristic stands. The change introduces no object or ownership edge. Reopened FunctionFieldLeadingTerms: it owns the sign class and leads; ResolutionInPositiveCharacteristic owns (R₀) and compactification; this roadmap owns the conditional sign theorem. The supplier id collision remains D01.

Source independence: changed passages only — one roadmap paragraph compared with three locators in OAI26lib; no copied wording or reused material. Supplier clarifications were compared with their cited sections and pinned definitions. No layer was added, removed or reordered; the previous independent-arrangement assessment and largest locator share, OAI26lib 22 of 27, stand.

Research link: the one-primary implication is Kato–Trihan's function-field BSD theorem (2003); MilneADT III Corollary 9.7 treats the stated Jacobian case. The comparison connects to OpenAI's Theorem 1.2 (2026), via its formal FunctionFieldBSD development. These connections are stated in the README and supported by the readable source passages; KT03 itself remains uncertified.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by” the OpenAI mathematics collection, covers the non-refereed formal targets and their research fit. The field is arithmetic geometry. No source author matches CBirkbeck. Kato–Trihan's one-primary theorem is in Inventiones Mathematicae 153 (2003), verified through [Trihan's institutional bibliography](https://redb.cc.sophia.ac.jp/cvclients/researchers/7000007568?achievement_type=published_papers&lang=en). The lowest layer uses pinned scheme, group and analytic carriers.

## Not verifiable

- KT03, Chapter I main theorem, p. 541: remains settled as uncertified/paywalled; no new check of its theorem text was required by this change.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` adapts six OAI26lib definitions, including `Leading`, `Continuation`, `lValue`, `Germ`, `IsLead` and `ghost` (openai/math, commit 25d68c0, FunctionFieldBSD and LFunctions). Check the reuse terms; the filed licence field names Apache-2.0.
