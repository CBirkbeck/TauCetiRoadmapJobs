# Review of TwistedAutomorphicDescents (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since 3d146e2, and the title and description accurately describe its citation repairs. Two small corrections and one format note remain from the previous review, none blocking. Final approval remains with a human.

## C01 — The supplier contracts retain the inherited gaps

In TauCetiRoadmap/TwistedAutomorphicDescents/README.md, the two edited contracts at lines 1133 and 1135 still request all-place comparisons and the completed type-factor assertions. Naming the available signed Asai factors and tempered regularity does not supply those remaining results. State the remaining results in their supplier as new sections, or here if special to twisted descent, and cite them. These obligations already existed on main and do not block this citation repair.

There are 18 inherited contracts in total. The other 16 are untouched by this pull request; addressing those belongs in a separate pull request.

## C02 — The Layer 5 dependency list still uses a singular section sign for two supplier ids

In the Layer 5 Dependencies of TauCetiRoadmap/TwistedAutomorphicDescents/README.md, line 837, “ModularityAndLanglandsExtensions §3.17 and 3.23” leaves the second id ambiguous to the prerequisite reader. Use “ModularityAndLanglandsExtensions §§3.17 and 3.23”. This spelling was passed as a small correction at 3d146e2 and remains nonblocking.

The related lists at lines 259, 308 and 705 are unchanged from main; their correction belongs in a separate pull request.

## N01 — Section 3.5 retains an extraction-line locator

In TauCetiRoadmap/TwistedAutomorphicDescents/README.md, line 501, omit “JZ2020 line 2223”; the accompanying Proposition 5.6 and (B.5)–(B.7) locators are usable by readers of the article. Extraction-line references elsewhere in untouched main text, including line 673, belong to a separate correction.

## Previous findings

There were no P1 or P2 findings at 3d146e2.

- C01 — not repaired: all 18 inherited supplier obligations remain; C01 covers the two edited contracts, with the other 16 outside this pull request's repair scope.
- C02 — not repaired: the four lists at lines 259, 308, 705 and 837 remain; C02 distinguishes the edited dependency paragraph from the three unchanged passages.
- N01 — not repaired: the extraction-line locators remain; N01 covers line 501 and distinguishes references in untouched main text.

## Verified sound

The folder has no changed statements. This fresh instance tests the regularity statement cited by §3.5 and described by the pull request.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.3.3.11 at §3.5's shifted tensor arguments | q=4; trivial tempered GL₁ factors; α=β=1/4 | arguments 1−α−β=1/2 and 3/2−α−β=1; factors (1−4^(−1/2))⁻¹=2 and (1−4⁻¹)⁻¹=4/3 | both positive arguments; both factors finite and nonzero | none |

Untouched adversarial rows stand as in the previous review, of 3d146e2.

- Sources: 0 locators added or changed; the seeded sample is untouched and stands as reviewed at 3d146e2.
- Suppliers reopened on main: AutomorphicLFunctionsAndLocalFactors §§AL.3.3.11, AL.4.2.5 and AL.4.2.6; their tensor regularity and signed Asai statements match the description.
- Automatic checks at this head: all passed, including the targeted build, dependency check, section check and supplier-gap check; the 18 inherited gaps are nonblocking.
- Dependency check rerun: `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`.
- Section check rerun: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/TwistedAutomorphicDescents/Suggested.lean exits 0 without warnings; 0 declarations require signature or one-tactic probes; `core = true` is present.
- PR text and scope: 0 lines since 3d146e2; all 14 edited base-to-head lines fit the description; no headings, declarations or supplier roadmaps added or dropped; outside-scope diff empty.
- Filed text: none found.

Overlap check: read the main-branch scopes of GanGrossPrasadUnitaryGroups (unitary Bessel data and periods), AutomorphicSpectralTheory (Eisenstein continuation and residual spectra), and AutomorphicLFunctionsAndLocalFactorsPartII (generalized doubling); AutomorphicLFunctionsAndLocalFactors owns the cited factor regularity. No object or ownership changed since 3d146e2. Ownership against open pull requests was not rechecked: their relevant heads are not among the supplied checkouts.

Source independence: changed passages only: 0 passages and 0 source comparisons this round; no source or layer changed. The wording and arrangement assessment at 3d146e2 stands; JZ2020 remains the principal source.
Research link: The roadmap formalises the twisted automorphic descent and the reciprocal Bessel-period non-vanishing of Jiang–Zhang (2020), resting on Ginzburg–Rallis–Soudry descent (2011), the Gan–Gross–Prasad conjectures (2012) and local multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2010; Sun–Zhu 2012); from the README's summary and sources and JZ2020 §§5–6.
Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only); the headline source is Jiang–Zhang, Annals of Mathematics 191 (2020), 739–827, venue read from the article's first page; no cited manuscript or repository is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made because its check failed or timed out; the kinds in the pull request's record were not assessed this round.
- GRS2011 remains settled as uncertified, cited by locator only; no changed passage requires it.
- The reported clean overlap with pull request #6810 was not independently compared: its head is absent from the supplied checkout list.

## Source issues

- none

## For the human reviewers

- none
