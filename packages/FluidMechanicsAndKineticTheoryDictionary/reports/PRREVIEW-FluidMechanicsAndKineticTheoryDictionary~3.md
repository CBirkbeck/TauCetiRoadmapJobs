# Review of FluidMechanicsAndKineticTheoryDictionary (pull request #8428 at 36458f8)
**Verdict:** accepted

**Summary.** Accepted, with no findings: this is an incremental re-review of the 34 lines changed since the previous round, together with the pull request's title and description. The four small corrections of the previous round are repaired and the repairs are correct (the hard-sphere Check of §6.1 recomputed, the added BGSS23 locator read at its page, the fourteen arXiv versions compared with the texts the locators were checked against); the description now agrees with the head. One format note is carried over, not blocking. One fact about overlap with IncompressibleFlows remains for the human reviewers.

## N01 — A parenthesis in the Dependencies of Layer 6 gives another roadmap's ids without its name

Carried from the two previous rounds (Dependencies of Layer 6, lines 1507–1508): "(§§1.1–1.3 on position spaces, §9.7 on Maxwellians of every mass and §10.6 on collision increments)" are HardSphereDynamicsAndKineticLimits ids written bare, which by the README's own convention read as this roadmap's §§1.1–1.3. Naming the roadmap inside the parenthesis, or dropping it, removes the misreading; no edge is lost today.

## Previous findings

The previous report had no finding; its small corrections and format note are accounted for here.

- C01 — repaired: §6.5 now cites "BGSS23 (1.2.2), p. 4, (1.3.4), p. 6, and (6.1.3), p. 58", so the locator that HardSphereDynamicsAndKineticLimits §10.6 uses is one this README gives; (1.2.2) is on printed p. 4.
- C02 — repaired: the description now says "It widens two suppliers" and that FluidInterfacesAndBoundaryLayersDictionary is used "unchanged", and "Besides the two sections, HardSphereDynamicsAndKineticLimits gains one entry in its list of downstream consumers".
- C03 — repaired: each of the fourteen arXiv ids in the References carries its version, and each agrees with the text the locators were checked against.
- C04 — repaired: the Check reads "the integrals of the two kernels against `φ(v′)`, over σ and over ω, are both `≈ 1.83743`"; recomputed, 1.837430 on both sides.
- N01 — not repaired: the parenthesis stands as before; written again above as a format note.

## Verified sound

| statement | instances tried | values computed (README side / my side) | result | change |
| --- | --- | --- | --- | --- |
| §6.1 hard-sphere Check (reworded) | the Check's `v`, `v_*`, φ in d = 3, both representations | `∫(r/4)φ(v′)dσ` = 1.83743 / 1.837430; `∫⟨w−v,ω⟩₊φ(v′)dω` = 1.83743 / 1.837430; with `φ(v′) − φ(v)`: 0.135010 both (`πrφ(v)` = 1.702420) | holds; wording now names the integrand | none |
| §6.5 adjoint `L_t^*ψ`, added locator (1.2.2) | BGSS23 (1.2.2), (1.3.4), (6.1.3) at their pages | (1.2.2): `δ_{y−x}((w−v)·ω)₊ dω dy dw`, printed p. 4, the sign of §10.6's `⟨v_2 − v_1, ω⟩₊`; (1.3.4) p. 6; (6.1.3) `∫dμ_{z_1} f Δψ`, p. 58 | holds | none |
| HardSphereDynamicsAndKineticLimits §10.6 (cites (1.2.2)) | its disintegration `dμ_{z_1}` against BGSS23 (1.2.2) | `δ_{x_2−x_1}⟨v_2 − v_1, ω⟩₊` on both sides; the locator is now in this README's §6.5 | holds | none |
| References, "the arXiv versions named" | the fourteen arXiv ids against the texts read | GS24 v3, CCSV26 v1, HHM25 v2, EHSX26 v2, LLZ26 v4, EFRS25 v2, MZ24 v1, CR26 v1, JS24 v2, CM25 v4, ISV26 v1, Villani25 v5, BGSS23 v2, GuillenSilvestre2025 v2: all as written | holds | none |
| Layer 6 Dependencies paragraph | bare ids in the parenthesis | §§1.1–1.3 here are Layer 1; §§9.7 and 10.6 do not exist here | readable, misleading | N01 |

The rows for the untouched statements stand as in the previous review, of `af8355a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2, 9.7, 10.2 and 10.6 | yes | yes: position spaces, scattering map, pre/post-collisional variables, Maxwellians of every mass, hard-sphere `Q(g, g)` with kernel `⟨w − v, ω⟩₊`, collision increments | §§9.7, 10.6 added by this pull request; the reworded Check uses §10.2 only |
| 6.5 | HardSphereDynamicsAndKineticLimits §§3.4, 10.2, 10.3 and 10.6 | yes | yes: free transport, `Q(g, g)`, mild solutions, Δψ and `dμ_{z_1}` in the sign of BGSS23 (1.2.2) | |

- Changed passages: three (the §6.1 Check, the §6.5 locator list, fourteen reference entries); no section, target, source, layer or Lean declaration is added, removed or renumbered; `Suggested.lean` is unchanged.
- Source locators checked this round: BGSS23 (1.2.2), (1.3.4) and (6.1.3) at printed pp. 4, 6 and 58 (BGSS23 lines 306, 414, 3468); fourteen arXiv versions read from the texts' own stamps or fetch records. None of the fifteen sampled targets lies in a changed passage.
- Cross-roadmap citations resolved for the changed sections: twelve section ids of HardSphereDynamicsAndKineticLimits, all present at this head.
- Automatic checks: the dependency check printed `depcheck: 158 roadmaps, 826 edges, 0 problem(s)`; the section check printed `sections: 0 finding(s)`, reading FluidInterfacesAndBoundaryLayersDictionary at its open head; no supplier gap; `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else.
- Pull request's text against the head: title and every sentence of the prose and of the summary block compared with the diff against the base (three files added in the folder, 64 headings, 9 declarations; two sections and one consumers entry in HardSphereDynamicsAndKineticLimits; §4.5, the rewrapped §4.2 bullet and the reworded scope bullet in IncompressibleFluids; one fingerprint record); no sentence contradicted, no change left unstated. Neither the README nor the filed text names an end goal, and the description says so.
- Filed text: one section's passages compared (the filed linearized Boltzmann operator, §6.5, and the Check of §6.1, which is beyond the filed text); departures: none.
- `metadata.toml` unchanged: `topic = "math.AP"`, `core = true`.

Overlap check: read FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids, HardSphereDynamicsAndKineticLimits; nothing shared. The change adds no object; the ownership stands as the previous review recorded it.

Source independence: changed passages only — 3 passages compared with 1 source (BGSS23), none shared beyond equation numbers; largest share GS24, 17 of 116 locators (the previous round's count of 115 and the one locator this change adds, not counted again); the arrangement is unchanged (no layer added, removed or reordered) and was not compared again.

Research link: §§1.3–1.7 are the notions of Gallay–Šverák 2024; §§2.2–2.3 of Liao–Lin–Zhu 2026; §§6.1–6.3 of Imbert–Silvestre–Villani 2026; §§6.4 and 6.8 of Guillen–Silvestre 2025; Layer 4 of Chanillo–Malchiodi 2025. Rests on the README's Downstream consumers and those sources read at their locators.

Scope: mainstream mathematics — PDE and kinetic definitions from refereed work: Gallay–Šverák, Invent. Math. 237 (2024); Liao–Lin–Zhu, Invent. Math. 245 (2026); Imbert–Silvestre–Villani, Invent. Math. 243 (2026); Guillen–Silvestre, Acta Math. 234 (2025); venues read from Crossref DOI records; no source by the pull request's author.

## Not verifiable

- The remaining twelve sources and the locators outside the changed passages were not reopened in this incremental round; they stand as checked in the previous review.
- LLZ26 and Villani25 are OCR extractions without a legible arXiv stamp; their versions (v4, v5) were read from the address the text was fetched from.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap's folder flagged a rewrapped line of IncompressibleFluids §4.2; that folder is this pull request's own and is reviewed separately, the rewrap changes no word, and the pull request records it as editorial and says so in its description.

## Source issues

- none

## For the human reviewers

- IncompressibleFlows (open, on the list of roadmaps never to be cited) plans transport and periodic Navier–Stokes theory on the unit torus; README §§3.1–3.3 define Sobolev scales, transport and Leray–Hopf solutions on lattice tori without citing it. Who owns the periodic notions is yours to settle.
