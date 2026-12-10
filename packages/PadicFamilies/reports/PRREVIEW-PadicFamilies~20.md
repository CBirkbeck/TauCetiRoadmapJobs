# Review of PadicFamilies (pull request #5277 at 5eb64da)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `9c39f15`. The change adds §5.15 at the end of Layer 5 and one sentence each to the Layer 5 Dependencies, the downstream consumers and the contract with NoncommutativeAndEquivariantIwasawa. All of it was checked against the four statements it carries over from §§5.10–5.13, against NoncommutativeAndEquivariantIwasawa §F.9 at this head, against the consumers that cite it, and against Dasgupta–Kakde–Ventullo §§3.1, 3.3 and 4 (arXiv text). No finding: the carried-over statements hold at `p = 2` and for characters ramified above `p`, and the new section is placed, numbered and sourced by the rule. Two small corrections (a reducedness condition that holds for every family §5.15 defines, and a description written before §5.15 was added) and one format note, none blocking. One licence question is left for the human reviewers.

## C01 — The reducedness condition in the third bullet of §5.15 holds for every family §5.15 defines, so it restricts nothing

A reader, and the consumers that copy it as a hypothesis (OrdinaryAutomorphicFormsAndModularityLifting §6.16, and IntegralIwasawaTheoryPartII in its contract for §5.15), will look for families where it fails, and there are none. §5.15 (README line 2918) takes `χ` "of conductor `𝔫𝔣_p`, with `𝔫` prime to `p`", as §F.9 does, so the prime-to-`p` part of the conductor is the tame level `𝔫` by definition. The bullet's "when the prime-to-`p` part of the conductor of `χ` equals the tame level `𝔫`" is therefore always true. §5.12 has the same feature relative to §5.10, where `χ` has "conductor `𝔫` prime to `p`". In Dasgupta–Kakde–Ventullo §4 it is likewise a remark and not a hypothesis, because their `𝔫` is the conductor.

The bullet could say "(the tame level `𝔫` being the prime-to-`p` part of the conductor of `χ`, so that there are no tame oldforms)". Alternatively, if families of non-minimal tame level are meant, §F.9 would need to let the tame level be a multiple of the tame conductor, and the condition could then stay.

## C02 — The description still lists PadicFamilies' two declarations as not closed, and omits §5.15

The table of declarations that are not closed has a row for IntegralIwasawaTheoryPartII's `dyadic-hilbert-hida-localization` and `p-ramified-hilbert-hida-localization`, declared on PadicFamilies, with the reason "these two wait for the two coefficient-family gaps of the same consumer". The notes add that IntegralIwasawaTheoryPartII "keeps its two coefficient-family gaps for `p = 2` and for characters ramified above `p`". At this head IntegralIwasawaTheoryPartII carries no gap token, and its Layers 2–4 cite PadicFamilies §5.15 and NoncommutativeAndEquivariantIwasawa §§F.9–F.10 instead. The New units table and the count "23 new units in 9 supplier roadmaps" leave out PadicFamilies §5.15, as well as §§F.9, F.10 and OrdinaryAutomorphicFormsAndModularityLifting §6.16.

The fix is to move the row to the New units table as "PadicFamilies | §5.15 | IntegralIwasawaTheoryPartII (two gaps); OrdinaryAutomorphicFormsAndModularityLifting §6.16", drop the sentence about the kept coefficient-family gaps, and update the counts in the title and in the first bullet.

## N01 — §5.15 ends with `*Needs:* §§5.10–5.13; NoncommutativeAndEquivariantIwasawa §F.9.`, while the other fifteen units of Layer 5 write "This uses §…"; "This uses §§5.10–5.13; NoncommutativeAndEquivariantIwasawa §F.9." would match them.

## Previous findings

- The previous review (of another pull request on this README, at `4cdc0a8`) raised no finding. Its one small correction, an unstated order against #3027, does not apply here: this description's merge-order block orders PadicFamilies as this pull request, then #3027, then #4628.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.15 data reduce to §5.10 | odd `p`, `𝔣_p = 1` | `1+2pℤ_p = 1+pℤ_p`; level `𝔫·lcm(1,∏𝔮) = 𝔫∏𝔮`; character `χω^{1−k}` on both sides | agrees | none |
| §5.15 level at `p = 2` | `F = ℚ`, `χ = χ₋₇` | `𝔫 = 7`, `𝔣_2 = 1`, level `7·lcm(1,4) = 28`; weight-2 character `χ₋₇ω = χ₂₈`, even as `k = 2` needs | true | none |
| §5.15 bullet 3, Eisenstein generators | `χ₋₇`, `p = 2`, `𝔩 = 3, 11` | `⟨3⟩ = −3`, `ν_2(χε(3)) = 3`; at `T = 0`: `1+χ₋₇(3) = 0`, `1+χ₋₇(11) = 2`; `U₂−1`, `U₇−1` | match DKV §4 generators | none |
| §5.15 bullet 4, modulus of `χ_S` | modulus `𝔫·lcm(𝔣_p,∏𝔮)`, `χ₋₇`: 14 | `c(2) = c(4) = c(7) = 1`, `c(3) = 0`, `c(11) = 2` (§F.10 formula) | agrees with the congruences | none |
| §5.15 bullet 3 condition | any `χ` of conductor `𝔫𝔣_p` | prime-to-`p` part of the conductor is `𝔫` by definition | always holds | C01 |
| §5.15 ramified case, vacuity | `F = ℚ`, `p = 3`, `χ = ω⁻¹` | level `lcm(3,3) = 3`; `k = 2` character `ω⁻² = 1`; `dim S₂(Γ₀(3)) = 0`, so `S° = 0` and no proper `𝔪` | vacuous, consistent | none |
| §5.15 route: §5.12 at `p` | `p = 2`, `f` of odd level, at level 4 | `U₂` on `⟨f(z), f(2z), f(4z)⟩`: eigenvalues `α, β, 0`, `αβ = χ(2)2^{k−1}`; one unit root | ordinary multiplicity one | none |
| §5.15 route: ramified `𝔮 | 𝔣_p` | `π(μ₁, μ₂)`, `μ₂` ramified | `U_𝔮` acts by `μ₁`-eigenvalue on the new vector and nilpotently on old vectors; `e` keeps one line | multiplicity one | none |
| §5.15 source | DKV §3.1, §4 (arXiv v1 pp. 13–14, 24) | `𝔫` is the conductor; `u` generates `1+2pℤ_p` (`u = 5` at 2); reducedness remark; product of fields; congruences | supports the statement | none |
| §5.11 (sample, cited by §5.15) | DKV §3.3 (arXiv v1 p. 17) | canonical embedding `S°(𝔫,χ)_(1) → ∏_𝔞 Λ_(1)`, every `p` | supports | none |
| Layer 5 Dependencies sentence | §F.9 at this head | §F.9 builds `M, M′, S`, Hecke operators, `e`, control `k ≥ 2`, pairings, `C`, finite freeness for every `p` and `𝔣_p` | true | none |
| Downstream consumers sentence | IntegralIwasawaTheoryPartII 2.6, 3.7, 4.1; OAFML §6.16 | Layer 2, 3, 4 Dependencies cite §5.15 for `p = 2` or `𝔣_p ≠ 1`; §6.16 Needs cites §5.15 | true | none |
| Supplier-contract sentence | §F.9 | extends §F.5's families to `p = 2` and `𝔣_p ≠ 1`; odd `p`, `𝔣_p = 1` give §F.5 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | NoncommutativeAndEquivariantIwasawa §F.9 | yes, at this head (added by this pull request) | yes: families at level `𝔫·lcm(𝔣_p,𝔠_p)`, `T_𝔩`, `U_𝔮`, `e`, control, `T̃→T`, perfect pairings, `C`, finite freeness | every `p`, `𝔣_p` |
| Layer 5 Dependencies | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes | names only what §5.15 uses |
| From NoncommutativeAndEquivariantIwasawa | NoncommutativeAndEquivariantIwasawa §F.9 | yes | yes | sentence appended at the line's end |
| Downstream consumers | IntegralIwasawaTheoryPartII §§2.6, 3.7, 4.1 | yes | they use §5.15's objects (`S°_(1)`, Fourier map, `T_(𝔪)`) | consumer |
| Downstream consumers | OrdinaryAutomorphicFormsAndModularityLifting §6.16 | yes | its Needs cites §5.15 | consumer |

- Source locators checked against the text: 4 (DKV §3.1 with (24)–(26), §3.3, §4 opening paragraph, and the product of fields and the congruences), read in arXiv v1.
- Library declarations opened: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 5 (rows above); #5162's head of OrdinaryAutomorphicFormsAndModularityLifting checked: it adds no §6.16 and no dyadic Hida statement.
- Record kept: no layer or item removed, retitled or renumbered; §5.15 is the next free id after §5.14 (no mention of 5.15 at the merge base), placed before Layer 5's Examples; three list lines grown at their ends only.
- Dependency check: `depcheck: 28 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: NoncommutativeAndEquivariantIwasawa (32) < PadicFamilies (184) < OrdinaryAutomorphicFormsAndModularityLifting (185) < IntegralIwasawaTheoryPartII (340).
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120), nothing else; the file is unchanged by the pull request.
- Changes outside the folder: only roadmap folders this pull request owns.
- Duplication: no other roadmap on main or at an open head states Hilbert Hida families at `p = 2` with their Eisenstein localization. A search for the dyadic weight generator `1+2pℤ_p` finds only §F.9, its consumers and unrelated cyclotomic uses.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared (OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16 consume §§5.10–5.13 and §5.15; PadicFamilies owns them).

Source independence: 5 passages compared with 1 source (changed passages only: the four bullets and the route of §5.15 against DKV §§3.1, 4), nothing shared beyond formulas and the forced list of generators; largest share bellaiche09, 39 linked citations (the change adds one DKV locator); contents not compared (no layer added, removed or reordered).

Research link: §5.15 extends to `p = 2` and to characters ramified above `p` the Hilbert Hida families and Eisenstein localization that Dasgupta–Kakde–Ventullo (2018) use to prove the Gross–Stark conjecture; the roadmap's other layers rest on Hida (1986), Emerton–Pollack–Weston (2006), Bellaïche (2012), Ochiai (2005) and Kings–Loeffler–Zerbes (2017). From the README's citations, with DKV read.

## Not verifiable

- The Annals text of Dasgupta–Kakde–Ventullo cited by the README could not be fetched (its host is not classified by the sources service); arXiv v1 was read. There the product of fields is (49) and the congruences (50), both on its p. 24. The README's (50)–(51) and p. 857 fit a uniform shift of one equation number and one page, which its other DKV locators (§3.1, (25)–(27), pp. 846–847; §3.3, p. 850) also show, but the journal numbering was not seen.

## Source issues

- **Misprint** in dkv at §3.1, arXiv v1 p. 14: the source says the weight-`k` specialization lies at level `𝔫p` with character `χω^{1−k}`; for `p = 2`, `χ` unramified at 2 and even `k`, that character has conductor divisible by 4; it should be level `𝔫·lcm(𝔣_2, 4)`; affects nothing.

## For the human reviewers

- Licence: the README cites Dasgupta–Kakde–Ventullo through the Annals' free PDF on annals.math.princeton.edu, a host the sources service does not classify; this review read the arXiv v1 text (1605.08169v1) instead.
