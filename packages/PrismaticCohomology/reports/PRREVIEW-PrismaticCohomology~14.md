# Review of PrismaticCohomology (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted with no blocking findings, one carried small correction and no format notes. The 72 changed lines are generated progress and status updates inherited from main; the README and Lean signatures are unchanged since the previous review. The pull request's two supplier-citation edits still resolve, the checks pass, and nothing requires a separate human decision.

## C01 — Untouched text: README §2.24 should cite Lurie's Remark 2.2.7 for the vanishing of P⁰

The locators in the prerequisite paragraph and proof route of §2.24 (TauCetiRoadmap/PrismaticCohomology/README.md, lines 2528 and 2532) omit the result proving the property used. Construction 2.2.6 constructs the operation; Remark 2.2.7, printed p.35, proves its vanishing on positive homotopy and its Frobenius action on π₀. BS22's proof of Lemma 8.4 explicitly cites that remark on printed p.64.

In a separate pull request, add Remark 2.2.7 to both citations and change the duplicated p.63 locator at line 2524 to “Lemma 8.4 and its proof, pp.63–64.” These source locators are unchanged from main.

## Previous findings

The previous report contained no blocking findings.

- C01 — not repaired: §2.24 still cites “Lur11 Construction 2.2.6 and Warnings 2.2.8, 2.2.10”; the omission remains in main's untouched text and is carried above as a nonblocking correction.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| §2.24's cited finite-group Tate construction | Trivial C₂-actions on H𝔽₂ and Hℤ | π₁((H𝔽₂)^{tC₂}) = ker(2 : 𝔽₂ → 𝔽₂) = 𝔽₂ | π₁((Hℤ)^{tC₂}) = ker(2 : ℤ → ℤ) = 0 | The characteristic-p class used by Construction 2.2.6 exists; none |
| §2.24 P⁰, C01 | p = 2; 𝔽₂[t]; square-zero 𝔽₂ ⊕ 𝔽₂[1] | P⁰(t) = t²; P⁰(ε) = 0 for ε in π₁ | Frobenius(t) = t²; identity(ε) = ε ≠ 0 | Remark 2.2.7 supplies the distinction; locator correction only |
| §2.24's warning against coefficient linearity | 𝔽₄ = 𝔽₂[α]/(α² + α + 1) | P⁰(α·1) = α² = α + 1 | αP⁰(1) = α ≠ α + 1 | Warning 2.2.8 agrees; none |

The rows for untouched statements stand as in the previous review, of 5ec944d.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.24, line 2526 | AInfCohomology §AI.7.2 | yes, lines 3529 and 3561 | yes: finite-group Tate constructions and the spectral Tate diagonal | both named units remain present |
| §2.24 | EnhancedDerivedSheaves §E5:presentability.2 | yes, line 1682 | yes: spectra and stabilization | unchanged citation |
| §2.24 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, line 1931 | yes: HR and Mod_HR(Sp) ≃ D(R) | the section numbered by this pull request |
| §2.24 | EnhancedDerivedSheaves §E5:abstract.2 | yes, line 1457 | yes: operadic algebras and modules | unchanged citation |
| Supplier row, line 2797 | AInfCohomology §AI.7.2; EnhancedDerivedSheaves §§E5:presentability.2, E5:spectra-comparison.1 | yes | yes, as above | agrees with §2.24 |

- Changes: 0 README or Lean lines since 5ec944d; PROGRESS.md and STATUS.md equal their merge-base versions. Against main: 2 citation lines replaced, 3 layers retained, no target or source added; all 107 changed files belong to the named pull-request folders or its record file.
- Sources reopened: Lur11 Construction 2.2.6, Remark 2.2.7, Warnings 2.2.8 and 2.2.10, p.35; BS22 Lemma 8.4 and proof, pp.63–64. None of the 15 seeded targets is changed or affected.
- Lean: 13 elaborated signatures inspected; no missing binder identified. The four unchanged headline targets are free δ-rings, cofree Witt δ-rings, perfect Witt reconstruction and general orientable envelopes; their prior mathematical checks stand. No newly cited library declaration needed checking.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent reruns: “depcheck: 169 roadmaps, 1168 edges, 0 problem(s)” and “sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)”.
- Independent elaboration: lake env lean succeeded with only four sorry warnings, at lines 58, 70, 80 and 129.
- Pull-request text: the title and the sentence naming PrismaticCohomology still describe its citation changes; no omitted change in this folder. The stated file counts agree: 91 READMEs + 15 Lean files + 1 record = 107.
- Filed text: none found.

Overlap check: read PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, AInfCohomology, PerfectoidQuotients and DerivedDeRhamCohomology on main and the relevant supplier passages at this head. No newly shared object: AInfCohomology §AI.7.2 owns the spectral Tate diagonal, EnhancedDerivedSheaves owns spectra and the module comparison, and this roadmap consumes them. The ownership search also locates the Tate diagonal in AInfCohomology at #6810; no second owner was found. The supplied overlap analysis reports #6810 merges cleanly and no dropped cited id; the collisions in other folders belong to their separate reviews.

Source independence: changed passages only. No README or Lean passage changed since 5ec944d; the pull request's own two lines are citations. Two existing passages were rechecked against Lur11 and BS22 without finding copied prose. BS22 remains the largest source (260 of 394 source-key mentions, including the bibliography). No layer was added, removed or reordered, so the prior arrangement check stands.

Research link: The roadmap builds the relative prismatic cohomology of Bhatt–Scholze (BS22): δ-rings, prisms, the Hodge–Tate, crystalline and de Rham comparisons, perfectoidization and almost purity. Anschütz–Le Bras (ALB23) and Bhatt–Lurie (BL22, 2022) build on these. Rests on the README's overview and its sources.

Scope: mainstream mathematics — the headline targets are theorems of Bhatt–Scholze, Prisms and prismatic cohomology (Annals of Mathematics 196, 2022; read here in its arXiv version 4, whose text is the cited one; the journal reference is the bibliographic record's, not reopened in this re-review). The change adds no target, and no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report was available for this head; the recorded kinds were not assessed.
- Full ownership comparison against the closest open revisions: their checkout paths are absent from the supplied index; the targeted ownership search and main's scope paragraphs were checked.

## Source issues

- none

## For the human reviewers

- none
