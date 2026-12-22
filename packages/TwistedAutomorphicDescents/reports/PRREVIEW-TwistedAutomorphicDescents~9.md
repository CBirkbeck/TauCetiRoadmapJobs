# Review of TwistedAutomorphicDescents (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: the three edited supplier-contract sentences agree with the sections they cite and introduce no blocking defect. Two small corrections and one format note remain, none blocking. The first small correction is new: with the regularity request narrowed to signed Asai factors, the text no longer names a supplier for the regularity of the tempered tensor factors that §3.5 uses, although AutomorphicLFunctionsAndLocalFactors states it. Nothing is left for a human to decide beyond final approval.

## C01 — The narrowed contract no longer says where the tempered regularity of the tensor factors comes from

Section 3.5 (line 501) applies “the supplied tempered-factor regularity” to L_v(1,τ×φ_π) and L_v(3/2,τ×φ_σ∨) as well as to the type factor. The contract at line 1133 used to ask for all of this. It now credits §§AL.4.2.5–AL.4.2.6 with the signed Asai part, and its list of remaining inputs does not mention regularity. An implementer of §3.5 therefore finds no source for the tensor factors: its Needs line (505) cites only §AL.4.2.1, which transports factor equalities and says nothing about poles.

The result is already in the supplier: AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 proves that L(s,π×π′) is holomorphic and nowhere zero on Re(s)>0 for tempered π, π′, at every place of characteristic zero. It also covers the orthogonal type factors, since L(s,φ×φ)=L(s,φ,∧²)L(s,φ,Sym²) and neither factor on the right has a zero. This README never cites it. Add §AL.3.3.11 to the Consume list at line 1131 and to the Needs line of §3.5. The narrowing itself follows the previous review, which should have named this section.

## C02 — The supplier gaps inherited from main remain

The README still carries the 18 “must provide” contracts it has on main; this pull request adds none and narrows one. For each, state the missing result in its supplier, as a new section at the end of the relevant layer, and cite it; or state it here when it is special to this roadmap.

## N01 — Extraction-line locators remain in the unchanged text

For example, lines 501 and 673 give “JZ2020 line” numbers beside usable published locators. A reader of the article cannot resolve them; keep the theorem, equation, section and printed-page references alone.

## Previous findings

There were no P1 or P2 findings at 7ae4c71.

- C01 — partly repaired: lines 1131–1135 now credit §§AL.4.2.5–AL.4.2.6, list the remaining comparisons, and align the type-pole inputs with the Needs lines; the 18 inherited gaps remain (C02), and the narrowing leaves C01 above.
- N01 — not repaired: the extraction-line references are unchanged; carried as N01.

## Verified sound

No mathematical statement changes. The rows compute the supplier statements that the edited sentences now rely on.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.4.2.5 (1), cited at line 1133 | E/F inert, q=2, M=1⊕1, s=1 | As⁺(M)=1⊕1⊕Ind(1): 2·2·(2·2/3)=16/3; product 2·2·L_E(1,1)=4·4/3=16/3 | equal | contract wording only |
| AL.4.2.6 sign hypothesis against §3.5's blocks | bounded N of any sign; M=N⊕(N^c)^∨, dimension 2n | M has both signs, so (−1)^(2n−1)=−1 is allowed; As^±(N) is a zero-free factor of a holomorphic product | regularity holds for every bounded N, both Asai signs | none needed |
| AL.4.2.6, boundedness | μ=1, β=1/4 | As⁺ contains exponent −2β; pole at s=1/2>0 | unbounded case excluded; exponents enter by shift | none |
| Orthogonal type factors in §3.5 from AL.3.3.11 | φ=(1,−1), q=2, s=1 | φ×φ: 2·2·(2/3)·(2/3)=16/9; ∧²·Sym²=(2/3)·(8/3)=16/9 | equal; regularity descends | C01 |
| §3.5 shifted arguments | α=1/3, β=1/4; boundary α=β=1/2 | 5/12, 11/12, 4/3; boundary numerator argument 0 | positive; boundary excluded by strictness | none |
| §3.3 ratio, Asai⁺ at m=0 | split U(1,1), q=3, s=1/2, trivial characters | L-ratio (9/4)/(9/8)=2; orbit series (8/9)/(4/9)=2 | equal | none |

Untouched adversarial rows stand as in the previous review, of 7ae4c71.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contracts, line 1133 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes, main and head | yes: signed Asai factors, additivity | characteristic zero, split E included |
| contracts, line 1133 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.6 | yes, main and head | yes: regularity on Re(s)>0 | signed Asai only; tensor case is C01 |
| contracts, lines 1133 and 1135 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes, main and head | yes: transports supplied equalities | ramified equalities are inputs there |
| contracts, line 1135 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes, main and head | yes: continuation and poles | unitary cuspidal pairs |
| contracts, line 1135 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, main and head | yes: functional equation | completed factors |
| contracts, line 1135 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, main and head | yes: nonvanishing on Re(s)≥1 | partial L-function |

- Source locators: JZ2020, Proposition 5.6 and its proof, pp.789–790, and (B.5)–(B.7) opened for §3.5, the one seeded target the change bears on; the other seeded targets are untouched.
- Supplier sections: the ten this README cites from AutomorphicLFunctionsAndLocalFactors, and §AL.3.3.11, have identical text on main and at this head.
- Library declarations opened: none; the change cites none.
- Automatic checks: all passed in the worker's run, the targeted build included. Run again independently: `depcheck: 74 roadmaps, 270 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`; `lake env lean` on Suggested.lean exits 0 with no error or warning.
- Suggested.lean is unchanged and declares nothing, so there are no signatures or one-tactic probes.
- Record: no layer, item, heading or declaration is added, removed or renumbered; `core = true` is present.
- Pull request text: the sentence on twisted descent matches lines 1131–1135; no sentence about this folder is contradicted.
- Filed text: none found.

Overlap check: the change introduces no object and assigns no new owner; read the L-factor sections of AutomorphicLFunctionsAndLocalFactors, which owns the signed Asai, tensor and Rankin–Selberg factors cited here. No open pull request changes this roadmap or drops an id it cites; the comparison with GanGrossPrasadUnitaryGroups, AutomorphicLFunctionsAndLocalFactorsPartII and AutomorphicSpectralTheory stands as in the previous review.

Source independence: changed passages only: three edited contract paragraphs compared with the supplier sections they cite and with JZ2020 pp.789–790; none shared. JZ2020 remains the principal source; no layer is added, removed or reordered, so the arrangement was not compared again.
Research link: The roadmap formalises the twisted automorphic descent and the reciprocal Bessel-period non-vanishing of Jiang–Zhang (2020), resting on Ginzburg–Rallis–Soudry descent (2011), the Gan–Gross–Prasad conjectures (2012) and local multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2010; Sun–Zhu 2012); from the README's summary and sources and JZ2020 §§5–6.
Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only); the headline source is Jiang–Zhang, Annals of Mathematics 191 (2020), 739–827, venue read from the article's first page; no cited manuscript or repository is the pull request author's.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time), so the kinds given in the pull request's fingerprint record were not compared with it.
- GRS2011 is cited by locator only, as settled earlier; the change does not use it.

## Source issues

- none

## For the human reviewers

- none
