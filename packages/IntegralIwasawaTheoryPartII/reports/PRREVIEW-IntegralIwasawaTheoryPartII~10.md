# Review of IntegralIwasawaTheoryPartII (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `45c28d2`, with the title and description read against this head. The one small correction of the previous review is repaired: 2.2, 2.2b and 2.5a now cite OrdinaryAutomorphicFormsAndModularityLifting §2.14(a)–(c) for `E_1(1, χ_J)` and its character, and I checked that (b) and (c) give that character under the hypotheses in force. No finding, no small correction and no format note; the description agrees with the head, and nothing is left for a human to decide.

## Previous findings

- C01 — repaired: the *Needs:* lines of 2.2 and 2.2b read "2.14(a)–(c)" (2.2: "`E_1(1, χ_J)` and its character `χ`"), and 2.5a reads "2.14(a)–(c) (`E_1(1, χ)`, its character `χ` and its constant terms at every cusp)".

The previous review had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| 2.2 and 2.2b, `E_1(1, χ_J)` has character `χ` by §2.14(a)–(c) | `(φ₁, φ₂) = (χ_J, 1)`, `φ₂` of modulus `𝒪_F` | (c) needs `φ₂` primitive and `𝔞 + 𝔟 = 𝒪_F`: `1` of modulus `𝒪_F` is primitive, `𝔞 + 𝒪_F = 𝒪_F`, so `E_1(χ_J, 1) = E_1(1, χ_J)`; (b): `E_1(φ₁, 1) ∈ M_1(𝔞, φ₁)` / "character `χ`", level dividing `𝔫_S` | covered | none |
| same, hypotheses of §2.14 on the modulus and sign | modulus `𝔫𝔣_p∏_{𝔮∈J, 𝔮∤𝔣_p}𝔮`; `k = 1` | `𝔞₁ = ∏_{𝔮∈J, 𝔮∤𝔣_p}𝔮` squarefree and prime to the conductor `𝔫𝔣_p`; `r(χ) + r(1) = (1, …, 1)` since `χ` is totally odd; excluded case is `k = 2` only | covered | none |
| same, eigenvalues of (b) against the identity of 2.2 | `𝔮 ∈ J`; `𝔮 ∉ J`, `χ(𝔮) = 1` | (b): `U_𝔮`-eigenvalue `1` for `𝔮 ∣ 𝔞` / 2.2: `(U_𝔮 − 1)E_1(1, χ_J) = 0` for `𝔮 ∈ J`; for `𝔮 ∉ J` the `T_𝔮`-eigenvalue `χ(𝔮) + 1 = 2` is no contradiction (`T_𝔮 ≠ U_𝔮`) | agree | none |
| 2.5a, `E_1(1, χ)` with `R′ = ∅`, `𝔫 ≠ 1` | `φ₁ = 1`, `φ₂ = χ` primitive of conductor `𝔫` | (c) applies directly (`𝔞 = 𝒪_F`); character from (b) for `E_1(χ, 1)` and the symmetry of (c): `M_1(𝔫, χ)` / "its character `χ`" | covered | none |

The rows for untouched statements stand as in the previous review, of `45c28d2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a), §2.13, §2.14(a)–(c) | yes (also on `main`) | yes: (a) the series with coefficients and constants; (b) `E_1(φ₁, 1) ∈ M_1(𝔞, φ₁)` with eigenvalues; (c) `E_1(φ₁, φ₂) = E_1(φ₂, φ₁)` | |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.5, §F.9; PadicFamilies §§5.9a–5.10 | yes | yes, as in the previous review; the cited sections are unchanged since `45c28d2` | |
| 2.2b | OrdinaryAutomorphicFormsAndModularityLifting §2.13, §2.14(a)–(c) | yes | yes: spaces, slash, expansions; the series and its character | |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.5, §F.9; PadicFamilies §5.10 | yes | yes, unchanged since `45c28d2` | |
| 2.5a | OrdinaryAutomorphicFormsAndModularityLifting §§2.12(a), 2.13, 2.14(a)–(c) | yes | yes: constants at every pair for `φ₂` primitive with coprime moduli in weight one; the character | |
| 2.5a | NoncommutativeAndEquivariantIwasawa §F.5; LFunctions Layer 5; DirichletPadicLFunctions §0.6 | yes | unchanged items, as in the previous review | |

- Supplier text read at this head: OrdinaryAutomorphicFormsAndModularityLifting §2.14, its standing hypotheses and (a), (b), (c); that README is unchanged since `45c28d2`, and §§2.13–2.14 are on `main`.
- Supplier changes since `45c28d2`: NoncommutativeAndEquivariantIwasawa, IntegralIwasawaTheory and PadicFamilies changed outside the cited sections, except one reworded sentence of PadicFamilies §5.15 (the prime-to-`p` part of the conductor of `χ` excludes tame oldforms in the proof of §5.12), which states the same thing. Headings §F.5, §F.9, §§5.9a–5.13, 5.15, §§0.1, 6.3, 9.3 are present.
- Source locators: the diff adds or changes none. Seeded sample: 2.2, 2.2b and 2.5a fall in the changed lines, which are supplier citations only; the other sampled targets lie in text unchanged since `45c28d2`.
- Record: against the merge base, 0 headings removed, added or retitled; `Suggested.lean` unchanged (0 declarations removed, added or restated). No file outside the pull request's own folders is changed against `main`.
- Dependency check: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: only `declaration uses sorry` at 66:8; the elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis.
- Pull request text: the paragraph on this roadmap's eight declarations agrees with this head and with `main`. The README on `main` has exactly the eight `gap:` slugs it names and the head has none; §F.9, §5.15 and §6.16 are new at this head and §§2.13–2.14 are on `main`; "a citation of §2.14(a)–(c): (a) gives the series, and (b)–(c) give its character" is what 2.2 and 2.2b now cite; the product is in 2.2b and the reversed family in 2.2, with members "the series of §2.14(a)–(b)" as its *Needs:* line has it. The counts agree (5 of new units, 1 of a section on `main`, 2 stated here). No headline, section or declaration of this folder is removed, so nothing is left unstated.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLifting, IntegralIwasawaTheory and PadicFamilies (the closest on `main`; the closest open entries are revisions of these, none dropping an id cited here, and the one other open pull request changing this roadmap merges cleanly). Owners as in the previous review: weight-one spaces and `E_k(φ₁, φ₂)`, `k ≥ 1`: OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14; Hilbert families and `ℰ(1, χ)`: NoncommutativeAndEquivariantIwasawa §§F.5, F.9; Hida localization: PadicFamilies §§5.10–5.13, 5.15; the reversed family `E(χ, 1)` and the product of classical forms with level, character and cusp expansions: this roadmap (2.2, 2.2b). The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one; it concerns another folder of the pull request (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; the 3 changed passages are supplier citations in *Needs:* lines, with no prose taken from or comparable with a source (0 passages compared with 0 sources, none shared); largest share DKV16, 60 of about 135 author citations, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans the proof of the Gross–Stark conjecture by Dasgupta–Kakde–Ventullo (2018) for every prime; the changed citations concern the weight-one Eisenstein series entering the semi-cusp family of their (28)–(30), with Ventullo's (2013) family and the reversed family `E(χ, 1)`. Rests on the README's Summary and DKV16 §3.2.

## Not verifiable

- Sc93, W86, Br82, AL13: settled as uncertified, cited by locator; none lies in changed or affected text.

## Source issues

- none

## For the human reviewers

- none
