# Review of PadicFamilies (pull request #5277 at 5eb64da)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `9c39f15`. The change adds §5.15 at the end of Layer 5 and one sentence each to the Layer 5 Dependencies, the downstream consumers and the contract with NoncommutativeAndEquivariantIwasawa; each was checked against §§5.10–5.13, against NoncommutativeAndEquivariantIwasawa §F.9 at this head, against the consumers named, and against Dasgupta–Kakde–Ventullo §§3.1, 3.3 and 4 (arXiv text). No finding: the four carried-over statements hold at `p = 2` and for characters ramified above `p`, and the section is placed, numbered and sourced by the rule. Two small corrections (a reducedness condition that every family of §5.15 satisfies, and sentences of the description that this head contradicts), no format note, none blocking. One licence question is left for the human reviewers.

## C01 — The reducedness condition in the third bullet of §5.15 holds for every family §5.15 defines, so it restricts nothing

A reader, and the consumers that repeat it as a hypothesis (OrdinaryAutomorphicFormsAndModularityLifting §6.16, and IntegralIwasawaTheoryPartII in its contract for §5.15), will look for the families it excludes, and there are none. The opening of §5.15 (README line 2918) takes `χ` "of conductor `𝔫𝔣_p`, with `𝔫` prime to `p`", as §F.9 does, so the prime-to-`p` part of the conductor is the tame level `𝔫` by definition; the bullet's "when the prime-to-`p` part of the conductor of `χ` equals the tame level `𝔫`" (line 2922) is always true. In Dasgupta–Kakde–Ventullo §4 it is likewise an observation and not a hypothesis, their `𝔫` being the conductor.

The bullet could read "(the tame level `𝔫` being the prime-to-`p` part of the conductor of `χ`, so that there are no tame oldforms)". If families of non-minimal tame level are meant, §F.9 would have to allow a tame level that is a proper multiple of the tame conductor, and the condition could then stay.

## C02 — The description says NoncommutativeAndEquivariantIwasawa has no §§F.7, F.8 and F.10 at this head, and it has them

A reader of the description concludes that §F.9, on which §5.15 rests, cites sections that do not exist. The third bullet says four declarations "rest, wholly or in part, on sections this head does not have", naming NoncommutativeAndEquivariantIwasawa §§F.7, F.8 and F.10, and the paragraph under the table of new units says "§F.9 follows §F.5 with §§F.7 and F.8 unused". At this head that README has `### F.7`, `### F.8`, `### F.9` and `### F.10` after `### F.5` (on `main` it has §§F.0–F.6 only), and §F.9's needs line cites §F.8. The table's row for NoncommutativeAndEquivariantIwasawa lists §F.9 without §§F.7, F.8 and F.10, so the count "24 new units in 11 supplier roadmaps" is short by three. The row for PadicFamilies names IntegralIwasawaTheoryPartII alone, while the README's consumer sentence also names OrdinaryAutomorphicFormsAndModularityLifting §6.16.

The text that would be right: drop the third bullet, or say that §§F.7, F.8 and F.10 are added here; write "§§F.7–F.10 follow §F.5" ; add §§F.7, F.8, F.10 to the row and correct the count; and add "OrdinaryAutomorphicFormsAndModularityLifting §6.16" to the PadicFamilies row.

## Previous findings

- The previous review read this same head and raised no finding. Its C01 (the condition of the third bullet) stands, since the text is unchanged: C01 above.
- Its C02 (the description omitted §5.15 and kept two coefficient-family gaps as open) is partly repaired in the description: the table of new units now has the row "PadicFamilies | §5.15 | IntegralIwasawaTheoryPartII" and the two rows of unclosed declarations are gone. What remains is C02 above.
- Its N01 (the label of the needs line of §5.15) is withdrawn: a unit added to a supplier writes its needs under the label `*Needs:*`, as §5.15 does.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.15 data reduce to §5.10 | odd `p`, `𝔣_p = 1` | `1+2pℤ_p = 1+pℤ_p`; level `𝔫·lcm(1,∏𝔮) = 𝔫∏𝔮`; character `χω^{1−k}` both sides | agrees | none |
| §5.15 level at `p = 2` | `F = ℚ`, `χ = χ₋₇`, `k = 2` | `𝔫 = 7`, `𝔣_2 = 1`, `𝔠_2 = 4`: level 28; `χ₋₇ω` has conductor 28, even; not defined mod 14 | true | none |
| §5.15 bullet 2 (§5.11) | `p = 2`, `Λ_(1)` | `(T)` is `ker ν_1`; `2 ∉ (T)`, so `2` is a unit; DVR | holds for every `p` | none |
| §5.15 bullet 3, generators of `𝔪` | `χ₋₇`, `p = 2`, `𝔩 = 3`; `𝔮 | 𝔣_p` | `⟨3⟩ = −3 ∈ 1+4ℤ_2`, `ε(3) ≡ 1 mod T`, so `T_3 ≡ 1+χ(3) = 0`; `χ(𝔮) = 0`, `U_𝔮 ≡ 1` | match DKV §4 | none |
| §5.15 bullet 3, condition | any `χ` of conductor `𝔫𝔣_p` | prime-to-`p` part of the conductor is `𝔫` by definition | always true | C01 |
| §5.15 bullet 4, modulus of `χ_S` | `p = 2`: `𝔫∏𝔮` against `𝔫·4` | `c(𝔪) = Σ_{𝔯|𝔪,(𝔯,𝔟)=1} χ(𝔯)` depends on the support of `𝔟` only: same coefficients | consistent with level `𝔫·lcm(𝔣_2,4)` | none |
| §5.15 route, multiplicity one above `p` | `p = 2`, `f` of odd level, level 4; `𝔮 | 𝔣_p` | `U_2` on `⟨f(z), f(2z), f(4z)⟩`: `α, β, 0`, `αβ = χ(2)2^{k−1}`, one unit root; ramified: one `U_𝔮`-unit line | `e` keeps one line per newform | none |
| §5.15 ramified case | `F = ℚ`, `p = 3`, `χ = ω⁻¹` | level `lcm(3,3) = 3`; `k = 2`: `dim S_2(Γ₀(3)) = 0`, no proper `𝔪` | vacuous, consistent | none |
| §5.15 source | DKV §3.1, §4 (arXiv v1 pp. 13–14, 23–24; dkv lines 442–444, 461–468, 814–838) | `u` generates `1+2pℤ_p`; `𝔫` is the conductor; reducedness; product of fields; congruences | supports the statement | none |
| §5.11 (cited by §5.15) | DKV §3.3 (arXiv v1 p. 17; dkv lines 570–574) | embedding `S°(𝔫,χ)_(1) → ∏_𝔞 Λ_(1)` | supports | none |
| Layer 5 Dependencies sentence | §F.9 at this head | builds `M, M′, S`, `T_𝔩`, `U_𝔮`, `e`, control `k ≥ 2`, pairings, `C`, freeness, every `p`, `𝔣_p` | true | none |
| Downstream consumers sentence | IntegralIwasawaTheoryPartII 2.6, 3.7, 4.1; OrdinaryAutomorphicFormsAndModularityLifting §6.16 | Layer 2, 3, 4 Dependencies cite §5.15 where `p = 2` or `𝔣_p ≠ 1`; §6.16 needs line cites §5.15 | true | none |
| Supplier-contract sentence | §F.9 | "For odd `p` and `𝔣_p=1` these are the objects of §F.5" | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | NoncommutativeAndEquivariantIwasawa §F.9 | yes, at this head (added by this pull request) | yes: families at level `𝔫·lcm(𝔣_p,𝔠_p)`, `T_𝔩`, `U_𝔮`, `e`, control, `T̃→T`, perfect pairings, `C`, finite freeness | every `p` and `𝔣_p` |
| Layer 5 Dependencies | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes | names only what §5.15 uses |
| From NoncommutativeAndEquivariantIwasawa | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes | sentence at the line's end |
| Downstream consumers | IntegralIwasawaTheoryPartII §§2.6, 3.7, 4.1 | yes | they use the Fourier map, `T_(𝔪)` and the eigenfamilies of §5.15 | consumer |
| Downstream consumers | OrdinaryAutomorphicFormsAndModularityLifting §6.16 | yes | its needs line cites §5.15 | consumer |

- Source locators checked against the text: 4 (DKV §3.1 with (24)–(26), §3.3, the opening of §4, the product of fields with the congruences), in arXiv v1. The seeded sample falls in no changed or affected passage; §5.11, which §5.15 cites, was checked instead.
- Library declarations opened: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 5 (rows above), each at this head.
- Record kept: no layer or item removed, retitled or renumbered; 5.15 does not occur in the README at the merge base; the section stands after §5.14 and before the Examples of Layer 5; three list lines grow at their ends only; no hidden text in the added lines.
- Dependency check: `depcheck: 28 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: NoncommutativeAndEquivariantIwasawa (32) before PadicFamilies (184) before OrdinaryAutomorphicFormsAndModularityLifting (185) and IntegralIwasawaTheoryPartII (340).
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else; the pull request does not change the file.
- Duplication: a search of the open heads and `main` for the dyadic weight generator `1+2pℤ_p` and for Hida families at `p = 2` finds only §F.9, its consumers and unrelated cyclotomic uses. Other open pull requests changing this README (#3027, #4628) add no §5.15; the description's merge-order block orders them after this one.
- Changes outside the folder: only roadmap folders the pull request owns.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared (OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16 consume §§5.10–5.13 and §5.15, which PadicFamilies owns).

Source independence: 5 passages compared with 1 source (changed passages only: the four bullets and the route of §5.15 against DKV §§3.1 and 4), nothing shared beyond formulas and the forced list of generators; largest share of linked citations Hida, 37 (the change adds one DKV locator); contents not compared (no layer added, removed or reordered).

Research link: §5.15 extends to `p = 2` and to characters ramified above `p` the Hilbert Hida families and Eisenstein localization that Dasgupta–Kakde–Ventullo (2018) use for the Gross–Stark conjecture; the other layers rest on Hida (1986, 1988), Emerton–Pollack–Weston (2006) and Kings–Loeffler–Zerbes (2017). From the README's citations, with DKV read.

## Not verifiable

- The Annals text of Dasgupta–Kakde–Ventullo that the README cites was not read; arXiv v1 was. There the product of fields is (49) and the congruences are (50), on its p. 24; the README's (50)–(51) and p. 857 fit the shift of one equation number that its other DKV locators show, but the journal numbering was not seen.
- The pull request's branch has moved past `5eb64da` since this head was taken; this review reads `5eb64da` only.

## Source issues

- **Misprint** in dkv at §3.1, arXiv v1 p. 14: the source says the weight-`k` specialization has level `𝔫p` and character `χω^{1−k}`; at `p = 2`, with `χ` unramified at 2 and `k` even, that character has conductor divisible by 4; it should be level `𝔫·lcm(𝔣_2, 4)`; affects nothing.

## For the human reviewers

- Licence: the README cites Dasgupta–Kakde–Ventullo through the Annals' free PDF on annals.math.princeton.edu (README line 3113), a host this review could not classify; the arXiv v1 text (1605.08169v1) was read instead.
