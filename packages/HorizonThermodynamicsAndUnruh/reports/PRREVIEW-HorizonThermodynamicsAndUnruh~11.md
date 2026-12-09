# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 29f49a0)

**Verdict:** accepted

**Summary.** Accepted: no finding. The new Layer 4 (seven statements, four definitions) is true as stated: each statement was recomputed by hand, four of them were proved in a scratch copy, and its inputs agree with Jacobson (1995), Eqs. (2)–(6). There are five small corrections (an attribution to Bekenstein 1973, one sentence of commentary in 4.3, Layer 4 not marked as checks, the summary and docstring not updated, the owner of the Raychaudhuri equation not cited) and four format notes, none blocking. The human reviewers have a licence question (Layer 4 is taken from an outside Apache-2.0 repository) and the standing scope question.

## C01 — The bit area `4 ℓ² log 2` is not a value of Bekenstein (1973)

The *Source* line of 4.3 (line 99) reads "the bit area `4 ℓ² log 2` of Bekenstein (1973), §III–IV". A reader who opens that article for the value will not find it there: the factor 4 comes from Hawking's coefficient `1/4`, which is later. Bekenstein's own surveys say so: arXiv:quant-ph/0311049 (the paragraph after its Eq. (9)) says that Hawking's calculation fixed the coefficient at `1/4`, and arXiv:gr-qc/9808028, Eqs. (4.40)–(4.41), gives the area unit `4 L_P² ln 2` with credit to Mukhanov. I did not read the 1973 article itself (paywalled). Layer 2.1 already has the accurate wording (Hawking 1975 for `1/4`, Bekenstein 1973 for the `log 2` per bit); 4.3 would say "the bit area `4 ℓ² log 2` of 2.1", or cite Bekenstein–Mukhanov for the value.

## C02 — "The entropy per unit area is no longer an input" is not what 4.3 proves

The closing sentence of 4.3 (line 97) says that with the bit cell "the entropy per unit area is no longer an input". The third statement of 4.3 assumes `a ^ 2 = bitAreaOfLength ℓ`, and that hypothesis is the same as fixing the entropy per unit area: `bitEta a = log 2 / a² = 1 / (4 ℓ²)` exactly when `a² = 4 ℓ² log 2`. So `clausius_bitEta_eight_pi` is `eight_pi` with `η` written as `bitEta a`, and the input has been renamed, not removed. Say instead that the input `η` is replaced by the cell area `a²`, and that `η = 1 / (4 ℓ²)` is equivalent to `a² = bitAreaOfLength ℓ`.

## C03 — Layer 4 is a set of short computations and is not marked as such

Layers 1–3 call their items checks; the headings and the scope bullet of Layer 4 (lines 80–97, 103) do not, and 4.2 is titled "The Clausius relation is the null Einstein equation" although `Rkk`, `Tkk`, `A`, `κ` are six free real numbers. As targets they ask an implementer for little: 4.1 is the integral of `λ` on `[l₀, 0]` (the two library lemmas of its proof sketch and `ring` close it in a scratch copy), `entropy_eq_bitEta_mul_area` closes by `unfold bitEta; field_simp`, and `eight_pi` and `clausius_bitEta_eight_pi` are `clausius_iff` at `η = 1/(4ℓ²)` and `η = bitEta a`. If they are kept as sanity checks of the conventions for `TightBindingAlphaModel`, as Layers 2–3 are, say so in the layer's first sentence; the module docstring's closing sentence already describes the file that way.

## C04 — The opening summary and the module docstring do not mention Layer 4

The summary (line 3) says "This roadmap has two parts" and lists the wedge target and the conventions of Layers 1–3; the docstring of `Suggested.lean` ends with "the supporting kinematic, strip-sign, and algebraic consistency checks". Neither names the light-sheet Clausius relation, `areaChange`, `heat`, `Clausius` or `bitEta`, which the scope bullet and the description do. Add a clause to each.

## C05 — The Raychaudhuri equation has an owner on main that Layer 4 does not name

Layer 4 (line 82) takes "the linearized Raychaudhuri expansion `θ = -R_kk λ`" as a definition. The equation it linearizes, `θ' = −θ²/(n − 1) − |σ|² − Ric(L, L)` for the generators of a null hypersurface, is planned by `LorentzianGeometry` §8.2 on main. The scope bullet (line 104) leaves only "causal-curve and singularity theory" to that roadmap. Add "(the null Raychaudhuri equation of `LorentzianGeometry` §8.2, at a point where `θ` and `σ` vanish)" so a reader knows where the geometric input lives; no supplier edge is needed, since no statement of Layer 4 uses it.

## N01 — The summary and the scope bullet name §3.3 and §4.2 only, where 1.4 also uses §4.15

Carried from the previous review: lines 3 and 103 place 1.4 "on `RelativisticQuantumFieldTheory` §3.3, §4.2", the *Suppliers* line of 1.4 and the description also name §4.15. The scope bullet was edited in this change without it.

## N02 — `eight_pi` is in the prose of 4.2 without its hypothesis and not in the heading

4.2 states `eight_pi` in one sentence ("With `η = 1 / (4 ℓ²)` the coupling is `8π ℓ²`"); the Lean statement assumes `ℓ ≠ 0`, and needs it (at `ℓ = 0` Lean's `1 / 0 = 0` gives `η = 0`, and `Rkk = 1`, `Tkk = 0` satisfies the Clausius relation but not `Rkk = 0`). Write "for `ℓ ≠ 0`", and list the name in the heading as the other sections do.

## N03 — The paths into the outside repository omit a prefix and a commit

The files cited in 4.3 are at `src/ProperTimeGeneralRelativity/Gravity/Clausius.lean`, `…/CubeClausius.lean` and `…/EinsteinEquation.lean` in `naype888-cloud/Proper-Time-General-Relativity`; the README gives `Gravity/…`, and no commit (I read `4c2a5d9`, where the three names `LightSheet.clausius_iff`, `LightSheet.eight_pi`, `LightSheet.clausius_bitEta_eight_pi` exist and the three files contain no `sorry`).

## N04 — The Jacobson citation has no equation numbers

"(the local Rindler horizon argument)" can be made exact: the heat flux is Eq. (2), the area variation Eqs. (3) and (5), the Raychaudhuri equation Eq. (4), the resulting equation Eq. (6), and `G = (4ħη)⁻¹` is the sentence after Eq. (6).

## Questions for the author

- In 1.3 (line 32) the words "thermal bath of scalar photons of temperature `a / 2π`" stand in quotation marks as the article's own. Are they verbatim from the sentence after Eq. (3.10), p. 885 of Unruh (1976)? If the phrase is a paraphrase, drop the quotation marks. I could not check: the article is behind the publisher's paywall and no legal copy was found.
- For the same reason the locators "§II, Eqs. (2.1)–(2.2), p. 878" (1.1) and "§III, Eq. (3.10), p. 885" (1.3) are recorded as unverified, not as wrong.

## Previous findings

The previous report had no finding and no small correction; its one format note:

- N01 — not repaired: line 103 still reads "Layer 1.4, on `RelativisticQuantumFieldTheory` §3.3, §4.2 and `VonNeumannAlgebras` `V10.KMS`"; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 `areaChange_eq` | `Rkk = A = 1`, `l₀ = −1`; `l₀ = +1`; `l₀ = 0` | `∫_{−1}^0 −λ dλ = 1/2 = 1·1·1/2`; `∫_1^0 −λ dλ = 1/2`; `0 = 0`. Proved in scratch copy | true, no hypothesis needed | none |
| 4.1 `heat_eq` | `κ = 2`, `Tkk = 3`, `A = 1`, `l₀ = −1` | `∫_{−1}^0 6(−λ) dλ = 3 = 2·3·1·1/2`. Proved in scratch copy | true | none |
| 4.2 `clausius_iff` | `η = π`, `κ = 2π`, `Rkk = 2 Tkk`; `η = 0`; `κ = 0` | both sides `π Tkk A l₀²`; `η = 0`, `Rkk = 1`, `Tkk = 0`: left true, right `1 = 0`; `κ = 0`: left always true | true; all four hypotheses needed. Proved from 4.1 in scratch copy | none |
| 4.2 `eight_pi` | `ℓ = 1`; `ℓ = 0` | `2π / (1/4) = 8π`; `ℓ = 0` gives `η = 0`, fails as above | true with `ℓ ≠ 0` | N02 |
| 4.3 `entropy_eq_bitEta_mul_area` | `a = 2`, `N = 3`; `a = 0`, `N = 1` | `(log 2 / 4)·12 = 3 log 2`; `a = 0`: right side `0 ≠ log 2` | true with `a ≠ 0`; excludes `log 2 / a` | none |
| 4.3 `coupling_eq_eight_pi_iff` | `ℓ = 1`, `a² = 4 log 2`; `a = ℓ = 0`; `a = 1`, `ℓ = 0` | `2π·4 log 2 / log 2 = 8π`; `0 = 0 ↔ 0 = 0`; `2π/log 2 ≠ 0 ↔ 1 ≠ 0`. Proved in scratch copy | true, no hypothesis needed | none |
| 4.3 `clausius_bitEta_eight_pi` | `a² = 4 ℓ² log 2` | `bitEta a = 1/(4ℓ²)`, `2π/η = 8π ℓ²`; `a ≠ 0` forces `ℓ ≠ 0` | true; equals `eight_pi` | C02 |
| Definitions `areaChange`, `heat`, `Clausius` against Jacobson | Eqs. (2), (5), `T = ħκ/2π`, Eq. (6) | `δQ = −κ∫λ T_kk`, `δA = −∫λ R_kk`, `λ < 0` to the past; result `2π/(ħη)`, `G = (4ħη)⁻¹` | signs and factor agree; sign-flipped `θ` would give `−Rkk A l₀²/2` in 4.1 | none |

The rows for the untouched statements stand as in the previous review, of `1b1b51e`.

- Source locators checked against the text: Jacobson 1995 (arXiv gr-qc/9504004v2, its text lines 142–208): Eqs. (1)–(6) and the sentence on `G`; all agree with Layer 4. Bekenstein's surveys quant-ph/0311049 (lines 384–396) and gr-qc/9808028v3 (lines 1660–1681) for C01.
- Outside repository read at `4c2a5d9`: three files, three cited names present, `grep -c sorry` gives 0 in each; `einstein_equation` concludes `Ric − (tr Ric / 2) g + Λ g = (2π/η) T` from the Clausius relation on all null vectors, with symmetry and a differentiated-trace hypothesis.
- Library and roadmap search for the objects (Clausius, Raychaudhuri, light sheet, `bitEta`, `areaChange`): nothing in pinned Mathlib or Tau Ceti; `LorentzianGeometry` §8.2 on main (Raychaudhuri, C05); TightBindingAlphaModel (open) restates the four definitions in its own file and names this roadmap's Layer 4 as supplier.
- `#check @name` on the seven new theorems in a scratch copy: each elaborated type equals its README statement; no binder lost (the declarations use no section variables).
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and no other message; the automatic checks all passed; no file changed outside the folder.
- Pull request text: the title is the README's; the description names Layer 4, `4.1`–`4.3`, `bitEta`, Jacobson (1995) and the outside repository, as the head has them; no sentence contradicted.
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory, LorentzianGeometry; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; Reeh–Schlieder by RelativisticQuantumFieldTheory §4.15; the Raychaudhuri equation by LorentzianGeometry §8.2; `areaChange`, `heat`, `Clausius`, `bitEta`, `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 4 passages compared with 2 sources (Jacobson 1995; the outside repository's `Clausius.lean` and `CubeClausius.lean`): none shared with Jacobson; the Layer 4 introduction shares a run of about 20 words with the docstring of `Clausius.lean` and the Lean declarations are that repository's (see the human reviewers' section); largest share Unruh 1976, Jacobson 1995 and Bekenstein 1973, 2 locators each of 8; contents: Jacobson's letter has no sections, and 4.1 → 4.2 → 4.3 is forced by the *Needs* lines, but the three sections match `Clausius.lean` §A, §B and `CubeClausius.lean` one to one.
- Research link: Layer 1.4 is the Bisognano–Wichmann theorem for the massive free scalar field (Bisognano and Wichmann 1975), the operator-algebraic form of the Unruh effect (Unruh 1976); this rests on the README. Layer 4 is the scalar computation inside Jacobson (1995), Eqs. (2)–(6), which I read; Layers 2 and 3 link to no result.

## Not verifiable

- The locators of 1.1 and 1.3 into Unruh (1976) and the quoted phrase of 1.3: the article is available only on the publisher's paywalled page; no legal copy found.
- Bekenstein (1973), §III–IV, cited in 2.1 and 4.3: paywalled; C01 rests on Bekenstein's own later surveys on arXiv.
- "A complete formalization over Mathlib and Physlib": the three files were read and contain no `sorry`; the repository was not built, and the Physlib dependency of its other files was not traced.
- The rest of the seeded sample: 1.2, 1.5, 2.2, 3.1, 3.3 cite no external source; the locators of 2.1 (Hawking 1975), 3.2 (Gibbons–Hawking 1977) and the source of 1.4 (Bisognano–Wichmann 1975, no theorem number) are in paywalled journals, as earlier reviews found. None of these passages changed.

## Source issues

- none

## For the human reviewers

- Licence: the four definitions and seven theorems of Layer 4 agree in name, binders and statement with `naype888-cloud/Proper-Time-General-Relativity`, `src/ProperTimeGeneralRelativity/Gravity/Clausius.lean` and `CubeClausius.lean` (Apache 2.0, copyright Eduardo Nava-Hernandez; the repository belongs to the pull request's author's account).
- Licence: the Layer 4 introduction (README line 82) shares about 20 consecutive words, and its order of ideas, with the module docstring of that `Clausius.lean`.
- Scope: one target (1.4) is a theorem of mathematical physics, attributed to Bisognano–Wichmann 1975 without a theorem number; the other twenty-three Lean statements, Layer 4 included, are identities among free real scalars or functions. The only consumer found is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the six listed references are physics articles and none of their results is stated on mathematical carriers; Layer 4 takes the geometric inputs of Jacobson's argument as definitions on real numbers.
- Not tested: Unruh 1976, Bekenstein 1973 and Bisognano–Wichmann 1975 could not be read, so wording and the Unruh locators were not compared with them.
