# Review of TwistedAutomorphicDescents (pull request #7284 at 3d146e2)
**Verdict:** accepted

**Summary.** Accepted: the change names AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 as the supplier of the tempered regularity of the tensor factors in §3.5, in the statement, its Needs line, the Layer 3 Dependencies and the supplier contract, and the cited section states exactly what §3.5 uses. Two small corrections and one format note remain, all in text this change does not touch and none blocking. Nothing is left for a human to decide beyond final approval.

## C01 — The supplier gaps inherited from main remain

The README still carries the 18 “must provide” contracts it has on main; this pull request adds none. For each, state the missing result in its supplier, as a new section at the end of the relevant layer, and cite it; or state it here when it is special to this roadmap.

## C02 — Four supplier lists on Needs lines are written so that the tools can drop an id

In the Needs lines at lines 259 and 308, “SmoothRepresentationsOfLocalGroups SR.0.1–SR.0.4 … SR.2.2 … and SR.3.1–SR.3.2” has no section sign, and at lines 705 and 837 “ModularityAndLanglandsExtensions §3.17 and 3.23” has a singular sign before a list. The repository's reader of these lines is not sure that the later ids belong to the named roadmap and drops them if this roadmap ever has a section of that number, so a supplier edge can be lost silently. No edge is lost today (this roadmap has no section 3.23 and no SR ids), and the four lines are as on main. Write “SmoothRepresentationsOfLocalGroups §§SR.0.1–SR.0.4, SR.2.2 and SR.3.1–SR.3.2” and “ModularityAndLanglandsExtensions §§3.17 and 3.23”.

## N01 — Extraction-line locators remain in the unchanged text

For example, lines 501 and 673 give “JZ2020 line” numbers beside usable published locators. A reader of the article cannot resolve them; keep the theorem, equation, section and printed-page references alone.

## Previous findings

There were no P1 or P2 findings at b41d2ab.

- C01 — repaired: line 501 applies “the tempered tensor-factor regularity of AutomorphicLFunctionsAndLocalFactors §AL.3.3.11”; the Needs line 505, the Layer 3 Dependencies (534) and the Consume list (1131) cite §AL.3.3.11.
- C02 — not repaired: the 18 inherited “must provide” contracts are unchanged; carried as C01.
- N01 — not repaired: the extraction-line references are unchanged; carried as N01.

## Verified sound

The diff changes no statement; the rows compute the supplier statement the changed text now cites, at the arguments §3.5 uses.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.3.3.11 at §3.5's numerator argument | finite place, q=2, unramified blocks, exponents α=1/3, β=1/4, s=1/2 | factor (1−2^(−5/12))^(−1) ≈ 3.99, finite and nonzero; argument 1−α−β=5/12>0 | inside Re(s)>0, regular | none |
| AL.3.3.11 at the boundary | α=β=1/2, trivial characters | argument 0; (1−q^0)^(−1) is a pole | outside the range; §3.5 excludes it by strict exponents, as its Check says | none |
| AL.3.3.11 at the cross denominator | α=1/3, β=1/4 | 3/2−α−β=11/12>0; (1−2^(−11/12))^(−1) ≈ 2.13 | regular, nonzero | none |
| AL.3.3.11 sharpness (its own Check) | St×St on GL₂, q=2 | poles at Re(s)=0 and −1; none on Re(s)>0 | open half-plane is the right range | none |
| AL.3.3.11 at an archimedean place | F=ℝ, trivial characters, argument 5/12 | Γ_ℝ(5/12)=π^(−5/24)Γ(5/24) ≈ 0.788·4.37 ≈ 3.44 | finite, nonzero | none |
| Type denominator of §3.5, unitary case | reached through §3.3, whose Needs cite §§AL.4.2.5–AL.4.2.6; argument 2−2α=4/3 at α=1/3 | signed Asai regular on Re(s)>0; 4/3>0 | covered; “tensor-factor” wording at line 505 is accurate | none |

Untouched adversarial rows stand as in the previous review, of b41d2ab.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 (statement and Needs) | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 | yes, on main and at this head, same text | yes: L(s,π) and L(s,π×π′) holomorphic and nowhere zero on Re(s)>0 for tempered π, π′ | characteristic zero, ℝ, ℂ and quadratic étale E included; matches §3.5's all-place use at shifted positive arguments |
| §3.5 (Needs) | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes, on main and at this head | yes: transports supplied parameter equalities | unchanged use |
| §3.5 (Needs) | ModularityAndLanglandsExtensions §3.25; AutomorphicFormsOnReductiveGroups §2.6; AutomorphicSpectralTheory §2.9 | yes | yes, as in the previous reviews | citations unchanged by this diff |
| Layer 3 Dependencies; contracts line 1131 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.11 and AL.4.2.1 | yes | yes | same two sections as §3.5 |

- Source locators: none added or changed; JZ2020 Proposition 5.6 and (B.5)–(B.7) for §3.5 stand as checked at b41d2ab. The other seeded targets are untouched.
- Supplier section opened: AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 (statement, route, Check), identical on main and at this head; this pull request does not edit it.
- Automatic checks: all passed in the worker's run. Run again: `depcheck: 87 roadmaps, 357 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`; `lake env lean` on Suggested.lean exits 0 with no error or warning. The citation-sign check reports the four lists of C02, none in a changed line.
- The repository's fingerprint-record check, run against the merge base: 1888 sections of 33 roadmaps, 0 unclassified, 0 problems with the record files; the record's entry for this roadmap (25 sections, editorial) had its digest refreshed with this change.
- Suggested.lean is unchanged and declares nothing, so there are no signatures or one-tactic probes.
- Record: no layer, item, heading or declaration is added, removed or renumbered; `core = true` is present.
- Pull request text: “record the signed Asai factors and tempered regularity as supplied and specify the remaining factor comparisons” matches lines 501, 505 and 1131–1135; no sentence about this folder is contradicted.
- Filed text: none found.

Overlap check: the change introduces no object and assigns no new owner; read AutomorphicLFunctionsAndLocalFactors (owner of the tempered tensor and signed Asai factor regularity cited here), with GanGrossPrasadUnitaryGroups and AutomorphicSpectralTheory standing as in the previous review; nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: four edited sentences compared with AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 and with JZ2020 pp.789–790; none shared. JZ2020 remains the principal source; no layer is added, removed or reordered, so the arrangement was not compared again.
Research link: The roadmap formalises the twisted automorphic descent and the reciprocal Bessel-period non-vanishing of Jiang–Zhang (2020), resting on Ginzburg–Rallis–Soudry descent (2011), the Gan–Gross–Prasad conjectures (2012) and local multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2010; Sun–Zhu 2012); from the README's summary and sources and JZ2020 §§5–6.
Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only); the headline source is Jiang–Zhang, Annals of Mathematics 191 (2020), 739–827, venue read from the article's first page; no cited manuscript or repository is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made (the check failed or ran out of time), so the kinds in the pull request's fingerprint record were not compared with it; the repository's own record check, run by hand, reports no problem.
- GRS2011 is cited by locator only, as settled earlier; the change does not use it.

## Source issues

- none

## For the human reviewers

- none
