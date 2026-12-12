# Review of ModularityAndLanglandsExtensions (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `05cc492`: accepted, with no finding. The rewritten proof route of §3.34 agrees with Mœglin–Renard's §16.2 and with their proofs of Proposition 17.6 and Theorem 17.5, and the new citation of MetaplecticAutomorphicForms §3.12 resolves and states what is used. There are two small corrections (three inputs of the route still have a source locator but no owning unit; the description names one of the two cited sections of MetaplecticAutomorphicForms) and one format note on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — Three inputs of the route of §3.34 are named through the source only

An implementer following the route (line 1987) now finds every tool named, but three of them are owned by no unit of the repository, and the needs line (line 1998) is silent about them, so it reads as complete when it is not.

The first is the global statement that the theta lift of the character is nonzero for `n≥2m` and square-integrable (Mœglin–Renard §16.2, properties (2′), (4′) and (5′), p. 35, which rest on Rallis and on Mœglin–Waldspurger). MetaplecticAutomorphicForms §§5.6–5.7 define the lift and its convergence, its §3.9 is local, and its §6.14 is a first-occurrence criterion; none states the stable-range facts. The second is Mœglin's description of the Jacquet modules of the members of these packets (proof of Theorem 17.5, p. 42): EndoscopicTransferAndUnitaryTraceComparison §11.0g constructs the packets and their pairings only. The third is not in the route: at the base of the induction, `m=n=1`, the source applies the product formula at `n=2m−1`, outside the stable range, where nonvanishing comes from the second half of Proposition 17.6 (p. 41, through Yamana's criterion) and not from the stable range.

The smallest change is a clause in the needs line saying that these three inputs are taken from the source at the locators the route gives, and a clause in the route for the base case. Stating the first as a unit would belong in MetaplecticAutomorphicForms Layer 5. The statement of §3.34 rests on Proposition 18.3 and is not affected.

## C02 — The description names one of the two sections of MetaplecticAutomorphicForms that §3.34 now cites

The description says: "In ModularityAndLanglandsExtensions the theta interfaces of the supplier contracts gain a sentence naming MetaplecticAutomorphicForms §5.6, the global theta lift that the route of the new §3.34 uses." At this head that sentence (line 3023) and the needs line of §3.34 name §3.12, Kudla's filtration of the Jacquet modules of the oscillator representation, as well. The text that would be right: "… naming MetaplecticAutomorphicForms §3.12 (Kudla's Jacquet filtration) and §5.6 (the global theta lift), which the route of the new §3.34 uses."

The same description lists the locators of Mœglin–Renard that §3.34 cites for its route (Lemma 17.1, Theorem 17.5, Propositions 17.6 and 18.1, Corollary 18.2); the route now cites §16.2, properties (1′)–(5′), too.

## N01 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4, while the supplier contracts name that roadmap's §F.2.5 and its Hodge-type loci in prose. A line naming §3.4 would match. The change does not touch this text.

## Previous findings

- C01 — partly repaired: the route now names "Rallis's computation of its cuspidal constant terms and Mœglin–Waldspurger's criterion", "Mœglin's results on the Jacquet modules" and "Kudla's filtration", and the needs line cites MetaplecticAutomorphicForms §3.12; the rest is C01 above.
- N01 — not repaired: untouched text; N01 above.

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Route of §3.34: globalisation over `ℚ` | MR proof of Thm. 17.5, p. 41 | source globalises over `ℚ`, `v₀` the real place, signature `(p,q)` with `pq=0`; README: "over `ℚ` … anisotropic at the real place" | agree | none |
| Route: nonzero and square-integrable for `n≥2m` | MR §16.2 (2′)–(5′); cases `n₀=2m=n`, `n₀<n` | (4′) `n₀≤2m` with persistence gives nonvanishing; `n=n₀`: cuspidal by (3′); `n>n₀`: `n₀+n≥2m>2m−1`, so (5′) applies | true as stated | none |
| Route: "the other places are finite" | places of `ℚ` outside `{v₀,v₁}` | `ℚ` has one real place, `v₀`; `v₁` finite; the induction is run at `v∉{v₀,v₁}` | true | none |
| Route: induction step at a finite place | MR p. 42, steps `m→m−1` and `n→n−1` | lift lies in `χ|·|^{m−1}×ρ` (resp. `|·|^{n−1}`), `ρ` on `Sp_{2n−2}` equal to a theta lift by Kudla's filtration, same triplet `(ε₁,ε₂,ε₃)` | agree | none |
| Route: base case `m=n=1` | MR pp. 41–43 | `n=1=2m−1`: not stable range; product formula from the second half of Prop. 17.6 (Yamana), with `τ_{v₀}=τ_{v₁}=0` | route omits it | C01 |
| Needs of §3.34: MetaplecticAutomorphicForms §3.12 | `a=1`, `Q(X₁)` with Levi `GL₁×G(W_{n−1})` | §3.12 gives a filtration of the Jacquet module of `ω` with quotients induced from smaller oscillator representations, `0≤k≤min(1,q_V)`; nonarchimedean, dyadic allowed | covers the use at every finite place of `ℚ` | none |
| Supplier sentence, line 3023 | §§3.12 and 5.6 against the route | route uses Kudla's filtration (finite places) and the global lift for an anisotropic group; nothing else is named | true | none |
| Headline §4.34 `satoTate_elliptic` (unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

The rows for untouched statements stand as in the previous review, of `05cc492`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.34 | ModularityAndLanglandsExtensions §3.17 | yes | yes: the product condition over the places | same roadmap, unchanged |
| §3.34 | ModularityAndLanglandsExtensions §3.22 | yes | yes: membership of `π_g(k)` and branches (i)–(ii) | same roadmap, unchanged |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes: local packets with their pairings | Jacquet modules of packet members are not there: C01 |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | yes: the global multiplicity formula | |
| §3.34 | MetaplecticAutomorphicForms §3.12 | yes, as on `main` | yes: Kudla's filtration of the Jacquet module of the oscillator representation along `Q(X_a)` | new citation |
| §3.34 | MetaplecticAutomorphicForms §5.6 | yes, as on `main` | yes: the global theta lift for an anisotropic orthogonal group | stable-range nonvanishing and square-integrability are not there: C01 |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §2.17 | yes | yes: twisted weighted orbital terms and weighted distributions, extending AutomorphicSpectralTheory §6.10 | new citation; §11.0a itself refers to "the weighted distributions of §2.17" |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §§11.0a–11.0c | yes | yes: the weighted fundamental lemma, local and global stabilization | |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d, 11.0g | yes | yes: tempered packets with the normalized local intertwining relation, unitary and symplectic/orthogonal | |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §§4.7, 4.10, 5.2, 6.18 | yes | yes: smooth transfer, twisted fundamental lemma and transfer, GL intertwiner normalization, stabilization of the elliptic terms | unchanged |
| §3.2 | AutomorphicSpectralTheory AS.6 | yes, as Layer 6 | yes: Paley–Wiener theory and trace distributions, with the weighted orbital integrals of §6.10 | unchanged; the supplier's headings write "Layer 6", and the other roadmap cites it as AS.6.10 |
| §4.34 | RepresentationTheory.CompactGroups Layers 5–6, §§E.2–E.5 | yes | yes: Peter–Weyl, characters, `Symᵈ` of `SU(2)`, torus characters, Weyl integration, and (E.5) each irreducible is one `Symᵈ` | E.5 is what the route's first clause uses |
| §5.8 | AutomorphicGaloisRepresentationsPartII AG2.6 | yes | yes: the unit "The parameter stack and geometric spectral action" defines `parameterStack=Z¹(W_K,Ĝ)/Ĝ` with torsor and integral perfect generation | text unchanged; only the ownership sentence moved to its own paragraph |
| §5.8 | LanglandsParameterStacks §§1.5, 1.8–1.11, 1.16–1.18 | yes | yes: complete-intersection parameter schemes, derived stacks, classicality, Tate duality, cotangent complexes, singularities and dual nullcone, Hochschild operators, nilpotence | unchanged |
| §5.8 | EnhancedDerivedSheaves E5 | yes | yes: the layers E5:abstract (stable monoidal categories) and E5:presentability (Ind-completion, §E5:presentability.1) | unchanged |
| §5.8 | ReductiveGroupsPartII RG2.5 | yes | yes: integral dual data, the dual group with its Galois action (RG2.5.1) | unchanged; the layer stands at this head |
| §5.8 | ClassFieldTheory Layer 9 | yes | yes: the local Weil group with the Weil topology | unchanged |

- Source locators checked against the text: 4 in moeglin-renard-2018. §16.2, properties (1′)–(5′), printed p. 35 (lines 1897–1911, foot at line 1937); Proposition 17.6 with its proof, p. 41 (lines 2209–2232); proof of Theorem 17.5, pp. 41–42 (lines 2233–2287, foot at line 2295); Lemma 17.1, p. 40 (line 2171).
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §3.12 (heading and text at this head, unchanged from `main`) and §5.6; EndoscopicTransferAndUnitaryTraceComparison §§2.17 and 11.0a–11.0h, AutomorphicSpectralTheory §§7.0a–7.0c, 7.1 and 7.3 (headings present).
- Scope of the change: against `main` the folder differs by 21 lines, all in §3.34, the consumer line and the theta-interfaces sentence. The other four passages changed since `05cc492` (§3.2, §4.34, §5.8 and the cyclic base-change contract) are `main`'s text, merged in.
- Library declarations opened: none; the change adds no Lean declaration and `Suggested.lean` is unchanged.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. The dependency check printed `depcheck: 37 roadmaps, 204 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Merge order: EndoscopicTransferAndUnitaryTraceComparison (161) and MetaplecticAutomorphicForms (163) precede this roadmap (270).
- Record: the 6 layers at the merge base are kept with their titles; one heading added (§3.34), none removed or renumbered.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text. The README flags no locator as unverified.
- Pull request's text: read at its live state; two sentences out of date, C02. The sentences on §3.34 as a new unit and on its consumer agree with the head.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. No open pull request drops an id this README cites; the other open pull requests that change this pull request's folders conflict in other roadmaps' files, not in this folder.

Source independence: changed passages only; 3 passages compared with 1 source (the stable-range sentence, the induction sentence and the globalisation clause of the route, against moeglin-renard-2018 pp. 35 and 41–42), none shared beyond names of results and formulas; largest share in the changed text moeglin-renard-2018, 2 of 2 new locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that the consumer's source Chenevier–Taïbi (2020, §5.2.2) combines with Arthur's multiplicity formula to count level-one Siegel cusp forms. Rests on README §§3.22 and 3.34 and on moeglin-renard-2018, read here.

## Not verifiable

- The works the route names through Mœglin–Renard (Rallis 1984, Mœglin–Waldspurger 1995, Mœglin 2006, Yamana 2014) were not read; their content is taken as Mœglin–Renard report it at the locators above.
- The case (3) formulas of §3.34 stand as in the previous review: checked against Mœglin–Renard's statement only.

Automatic checks set aside as false positives: a rerun of the checks without the list of this pull request's other roadmap folders counts each of their changes as a change outside the folder; those folders are the pull request's own and each is reviewed separately.

## Source issues

- **Misprint** in moeglin-renard-2018 at the proof of Theorem 17.5, printed p. 42: the source says the formula to be proved follows from the hypotheses at `v₁` and "lemma 16.4"; it should be Lemma 17.1, the case `η(Q)=η=1` (16.4 is a theorem); affects nothing.
- **Misprint** in moeglin-renard-2018 at the paragraph before Proposition 18.3, printed p. 45: the source says ε₁ and ε₂ are values of the character of `π_n(m)`; it should be the character of `π_n(m)^∗`, as for ε₃ and as Corollary 18.2 requires; affects nothing.

## For the human reviewers

- none
