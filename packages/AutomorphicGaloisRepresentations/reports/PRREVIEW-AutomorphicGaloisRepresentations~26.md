# Review of AutomorphicGaloisRepresentations (pull request #6704 at 2e1b24c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `9c74256`, and a check of the pull request's title and description against this head. The one changed sentence, in §5.2, now names PhiGammaModulesAndIwasawaCohomology §6.4a beside §§6.0–6.1, which repairs the previous review's only small correction; the supplier's §6.4a at this head states the filtered comparison that sentence uses, for every prime and every finite coefficient field. The title and description agree with the head. Accepted: no finding, no small correction, no format note. One ownership question about untouched text is left for the human reviewers.

## Previous findings

- C01 (small correction; the previous review had no finding) — repaired: §5.2 (line 2489) now reads "Use PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a for all primes and finite coefficient fields", as its *Needs:* line (line 2491) does.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2, `D_cris` of `M_f` at `p∤N`, no ordinarity or Fontaine–Laffaille range (the changed paragraph) | `f=Δ`, `k=12`, `p=2<k`, `a_2=−24`, `ψ=1` | polynomial `X²+24X+2¹¹`; `v₂(a_2)=3`, slopes 3 and 8, sum `11=k−1`; Hodge degrees 0, 11; Newton above Hodge, same endpoint | weakly admissible, not ordinary, `p<k`: as stated | none |
| §5.2, "require distinct roots before separating eigenlines" | same instance | discriminant `576−8192=−7616≠0`: two distinct roots after a quadratic extension | hypothesis holds here; not vacuous | none |
| §5.2 prose citation against supplier §6.4a (hypotheses) | "all primes and finite coefficient fields" against §6.4a's standing data | §6.4a: `F=W(k)[1/p]`, `k` perfect, `E/ℚ_p` finite, no condition on `p`; §5.2 uses `F=ℚ_p` | covered, `p=2` included | none |
| §5.2, "`N(T)/π` is an integral lattice; only after inverting `p` does it equal `D_cris`" | `T=ℤ_p` against `pT` (supplier §6.0 Check) | `N(pT)/π=pℤ_p≠ℤ_p=N(T)/π`; both give `ℚ_p=D_cris(ℚ_p)` after inverting `p` | agrees with §6.0 and §6.4a | none |
| §5.2, "changes by `U⁻¹Pφ(U)`, not ordinary conjugation" | rank one over `ℤ_p[[π]]`, `U=1+π`, `P=1` | `φ(U)=(1+π)^p`, so `U⁻¹Pφ(U)=(1+π)^{p−1}≠1`; ordinary conjugation `U⁻¹PU` gives 1 | semilinear rule differs from conjugation, as stated | none |

The rows of the previous review for untouched statements stand as in the previous review, of `9c74256`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes, at this head (§6.0 "Wach modules", §6.1 "Unramified base and coefficient change") | embedded lattice `N(T)`, `N(T)[1/p]=N(V)`, finite flat coefficient change, every `p` | §6.0 itself points to §6.4a for the filtered comparison |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, added by this pull request | `D_cris(V)≅N(V)/πN(V)` with filtration, crystalline Frobenius kept | now named in the prose as well as in the *Needs:* line |
| §5.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, `main` and this head | Wach and Kisin–Ren comparison for a lattice in a crystalline representation | unchanged item |

- Change since `9c74256`: one line of README §5.2 (the words "and 6.4a" added to a prose citation). `Suggested.lean`, every heading and every statement are unchanged; against the merge base the folder differs by 7 lines, each the same addition; no layer or item of the README at the merge base is removed or retitled. `main` has not changed the folder since the merge base, and the head merges with `main` without conflict.
- Supplier since `9c74256`: PhiGammaModulesAndIwasawaCohomology changed in its overview, §§6.4, 6.4b, 6.5 and its analytic contracts; §§6.0, 6.1 and 6.4a, the sections cited here, read as before (opened at this head).
- Source locators checked: none new (the change adds no locator; none of the 15 seeded targets lies in the changed paragraph).
- Cross-roadmap citations resolved: 3 (table above).
- Library declarations: none new; the change names none.
- Dependency check: `depcheck: 40 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: exit 0, `declaration uses sorry` (line 89) the only warning. No Lean statement changed, so the padding probe and the binder pass were not repeated.
- Pull request text, read against this head: the title's "19 sections in twelve roadmaps" matches the list (5+3+2+9 sections; twelve folders); "changes citations in three more (AutomorphicGaloisRepresentations, PadicHodgeTheory and … WachLatticesOverTheCyclotomicTower)" and "AutomorphicGaloisRepresentations and PadicHodgeTheory now cite §6.4a for the filtered reduction" hold (7 citation lines here, no heading or declaration changed); "except in thirteen roadmaps" lists thirteen, among them "In AutomorphicGaloisRepresentations, the prose of §5.2 cites … §6.4a beside §§6.0–6.1, as its `*Needs:*` line and the Layer 5 Dependencies do in #3027", which is exact: the folder differs from #3027's head in that one line only. "It also updates two `Suggested.lean` docstrings" matches the two Lean files the pull request changes, neither in this folder.

Overlap check: read PadicFamilies, ClassicalSerreModularity, QuaternionicModularForms (all on `main`); nothing shared with the changed passage, whose object (the filtered reduction of a Wach module) has the single owner PhiGammaModulesAndIwasawaCohomology §6.4a, cited here. Untouched §§0.2a–0.2f here and QuaternionicModularForms Layers 1–3 share the analytic quaternionic forms (see the human reviewers' section). No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Source independence: changed passages only; the changed line adds the words "and 6.4a" to a citation, so 0 passages compared with 0 sources, none shared; largest share Carayol (91 mentions); arrangement not compared, since no layer is added, removed or reordered.

Research link: the targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986, Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ). The changed citation feeds §5.2's crystalline Wach factors. Rests on the README's summary and sources.

Scope: mainstream mathematics — number theory. Carayol, Ann. Sci. ÉNS (4) 19 (1986) and Deligne–Serre, Ann. Sci. ÉNS (4) 7 (1974), read on the Numdam title pages; Kisin, J. Amer. Math. Soc. 21 (2008), read on its first page; Saito, Invent. Math. 129 (1997), by DOI only. No cited author is the pull request's author.

Scope tests in full (the previous report carried no `Scope:` line). Field: algebraic number theory, the ℓ-adic representations of elliptic and Hilbert modular eigenforms. Published mathematics: the three venues above were read from the texts themselves; Scholl's article was read as the author's preprint and Saito 1997 is known here by its DOI alone. Personal mathematics: none of the cited articles is by `CBirkbeck`; the README's Provenance section names a public formalisation repository as prior art for analytic inputs only, says no target is among its results, and its authorship was not looked up. Importance and fit: the representations are the input of modularity lifting and of the Iwasawa theory of modular forms (Kisin 2008; Darmon–Diamond–Taylor); the lowest rung rests on the modular forms and Hecke rings the pinned libraries have. The change under review adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Ownership, in untouched text: README §§0.2a–0.2f and QuaternionicModularForms Layers 1–3 (on `main`) both state the analytic quaternionic forms, their slash action and compact Hecke theory. This change touches neither.
