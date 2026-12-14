# FIX-PKG-LanglandsParametersAndPacketsDictionary~2: repair report

Review settled: `REV-PKG-LanglandsParametersAndPacketsDictionary` (two findings F01, F02; small
corrections C01–C08; format notes N01–N02). The review's text calls F01 and F02 "R01" and "R02" in
its tables; they are the same findings. Files changed: `packages/LanglandsParametersAndPacketsDictionary/README.md`,
`packages/LanglandsParametersAndPacketsDictionary/additions/conjugate-self-dual-cuspidal-sign.md`,
`packages/LanglandsParametersAndPacketsDictionary/sources.toml`. `Suggested.lean`, `metadata.toml`,
`additions.json`, the other addition and `design/plan.json` are unchanged.

## F01 (P2) — applied

§5.3 bullet: "bijective over nonarchimedean F, injective over `ℝ` (Kaletha (1.1), for rigid inner
twists)" → for tempered φ, bijective of type (b) over `ℝ` and p-adic F, (d) in characteristic 0,
(c) over p-adic F; type (a) bijective p-adic, injective over `ℝ`; locators (1.2) p. 3, GGP §9 p. 31,
(5.7) p. 41 with §5.6, isocrystals §4 p. 13, (1.1) p. 1.

Evidence: kaletha-rigid line 38 ((1.1): injection, bijection if p-adic, for G alone); line 116
(diagram (1.2): "bijective both in the real and in the p-adic case"); lines 1995 and 2277–2281
((5.7) top arrow a bijection; §5.6 proves all characters occur over `ℝ`); ggp line 1130 (p. 31);
kaletha-rigid-isocrystals lines 582–584 and 625–626 (p. 13). Type (c) is stated only for p-adic F
because that paper works over p-adic fields (kaletha-rigid-isocrystals lines 10 and 185); the
review's "every local field for which the type is defined" would claim more than any source read
states. The pattern occurs only in this bullet (searched "injecti", "bijecti").

## F02 (P2) — applied differently

AL.4.1.3 (ii): "continue meromorphically, nonzero at `s=1`; Shahidi's" → "continue
meromorphically, no zero on `Re(s)=1`", taken from the Langlands–Shahidi theory of the unitary Siegel
parabolic (Flicker, p. 297) for one sign; the other sign derived by twisting by χ with
`χ|_(𝔸_F^×)=ω_(E/F)` (`L_v(μ⊗χ,As^±)=L_v(μ,As^∓)`, extra factors handled by AL.3.3.8). (i), (iii),
Checks unchanged.

Why not the review's repair as written. Option (a) asks for "Shahidi's nonvanishing theorem" at its
own locator. Mok's reference [S] is Shahidi, *On certain L-functions* (1981) (mok-unitary line
12080). I read it (the copy on the author's page, recognised by OCR; not recorded in the manifest
because it is not cited): its §1.2 (p. 300) says that throughout §§4–5, which hold Theorems 4.1 and
5.1, G splits over ℚ (extraction lines 169–171; the examples of §4.1 repeat it, lines 1603 and
1669), and the introduction, p. 300, only remarks that Theorem 5.1 can be generalised to every
quasi-split group (lines 139–142). It is not a primary source for the unitary Siegel case, so it
is not cited. Flicker (Numdam, read in full at the locator:
flicker-twisted-tensors lines 114–132) identifies the twisted tensor representation with the
adjoint action for the Siegel Levi subgroup of the quasi-split unitary group and states, for the
partial product outside V (our S), meromorphic continuation and no zero on `Re s = 1`; this is
exactly (ii) for one sign, at the partial-function level the unit needs, so no ramified or
archimedean comparison (option (b)) is needed. The unit says which sign Flicker's L-action gives
("by `As^+` for the L-action written down by Flicker") and derives the other sign, so the statement
does not depend on a parity convention for the Siegel Levi. Mok §2.5 stays cited for (2.5.9), the
nonvanishing of both functions at `s = 1` and the dichotomy.

Same pattern elsewhere, repaired: the README's `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors`
paragraph ("which are Shahidi's (Mok, §2.5)" → the Langlands–Shahidi sentence with Flicker's
locator and the twist), and `## References` (Flicker added). The Flicker locator is now given in this
README, as the rule for sources of additions requires. The manifest has a new entry
`flicker-twisted-tensors` (certified, open repository).

## C01 (small correction) — applied

§1.7: "(Kaletha, (3.5), p. 12" → "(3.5), p. 13" (kaletha-rigid line 599, after the p. 13 marker at
line 591). The manifest locator now says "(3.5) (p. 13)".

## C02 (small correction) — applied

§5.3: type (a) is now an injection "from the packet `Π_φ(G*)` of the quasi-split group to
`Irr(S̄_φ)`"; types (b)–(d) keep the source `Π_φ`. Pigeonhole witness: for the `SL₂` Klein-four
parameter `Π_φ` has 5 members and `Irr(S̄_φ)` 4, so no injection from `Π_φ` exists.

## C03 (small correction) — applied

§1.8: the parenthesis is replaced by the definition: for a torus, the torsion of
`X_*(S/Z)/I·X_*(S)` (equivalently the norm kernel modulo `I·X_*(S)`, Fact 4.1, p. 17); for reductive
G, the limit over maximal tori, along Lemma 4.2, of the colimit over E of the norm kernel on
`X_*(S/Z)/X_*(S_sc)` modulo `I·(X_*(S)/X_*(S_sc))` (§4.1, pp. 16–18; kaletha-rigid lines 789–798,
825–829).

## C04 (small correction) — applied

§4.2: the citations (Arthur outline §1, p. 3; Borel §10) now stand after the definition of
temperedness, and the equivalence reads "Prove, by the route below, that …".

## C05 (small correction) — applied

§§7.1 and 7.2 now cite "Arthur, *The endoscopic classification*, §1.4 of the monograph, cited by
locator alone"; the References entry says that §1.4 of the monograph is cited by locator alone and
the other locators are those of the author's outline. The manifest's `version_note` already said so.

## C06 (small correction) — not actionable in this package: an id collision settled at merge

The unit must carry main's next free id in Layer 9D (main ends at 9D.9; no README names 9D.10), and
it does. The open revision of ReductiveGroups that adds a different "9D.10 Unitary groups of Hermitian
spaces" is another adder of the same id: the second to merge renumbers its addition and its
citations. Nothing in this package changes.

## C07 (small correction) — applied

Conventions: "as in Deligne, Gross–Reeder and Haines" → "as in Gross–Reeder and Haines" (no work of
Deligne is cited elsewhere; "Weil–Deligne" occurrences are names of objects).

## C08 (small correction) — applied

§1.8, bullet on the left kernel: added "This departs from the wording of Kaletha's Corollary 5.4,
p. 34, which calls the left kernel trivial for every F: over `ℝ` that holds on `H¹_sc`, not on `H¹`
(the `SU(2)` Check below)." (kaletha-rigid lines 1601–1604.)

## N01 (format note) — applied

§7.2: after `(−1)^{b−1}` added "a type being read as a sign (orthogonal and conjugate orthogonal
`+1`, symplectic and conjugate symplectic `−1`)".

## N02 (format note) — applied

Manifest locator of `kaletha-rigid` now lists the remark after Corollary 3.8 (p. 15), Fact 4.1,
§§4.5–4.6 (pp. 22–25), diagram (1.2) (p. 3) and §5.6 (pp. 45–46); `ggp` lists desideratum (2), p. 31.

## Checks run

- `lake env lean packages/LanglandsParametersAndPacketsDictionary/Suggested.lean` (from the content
  checkout): exit 0, no output. The file is unchanged and declares nothing, so the `#check @name`
  comparison has no declaration to run on; no binder changed.
- Dependency check (`gate --depcheck … --movable --content …`): `depcheck: 24 roadmaps, 108 edges,
  0 problem(s)`. No UPWARD, CYCLE or moved line.
- Scratch full gate (README, `Suggested.lean`, `metadata.toml` in a scratch repository,
  `--supplier-gaps add`): every counter 0, `OK`.
- `roadmaps resolve` on the README: one lead, "AutomorphicLFunctionsAndLocalFactors has no
  AL.4.1.3": that id is this package's own addition (no README on main or at an open head has a
  heading AL.4.1.3; checked with `roadmaps grep`).

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §5.3 bullet, type (b) over `ℝ` | `U(1)` of `ℂ/ℝ`, tempered character | `H¹(ℝ,U(1)) = ℤ/2`: 2 members (one per pure twist); `π₀(S_φ) = {±1}`: 2 characters | bijective | F01 |
| §5.3 bullet, types (a)/(b) over `ℝ` | quasi-split `U(2,1)`, discrete φ | `S_φ = (ℤ/2)³`, `S̄_φ = (ℤ/2)²`: 4 characters vs `\|W_ℂ/W_K\| = 6/2 = 3` members: injective, not onto; pure forms `U(3,0),U(2,1),U(1,2),U(0,3)`: `1+3+3+1 = 8 = \|Irr (ℤ/2)³\|` | (a) injection, (b) bijection, as now stated | F01 |
| §5.3 type (a) source | `SL₂` p-adic Klein-four φ, `Z = μ₂` | `\|Π_φ\| = 4+1 = 5 > 4 = \|Irr S̄_φ\|`; `\|Π_φ(SL₂)\| = 4` | injection only from `Π_φ(G*)` | C02 |
| §1.8 `Ȳ_{+,tor}` | `SL₂` p-adic, `Z = μ₂`; `SU(2)/ℝ`, `Z = 1`; `U(1)/ℝ`, `Z = 1` | `X_*(S/μ₂)/X_*(S) = ℤ/2`, norm `[E:F]` kills it for even degree: `ℤ/2` (2 rigid twists ✓); quotient by `X_*(S_sc) = X_*(S)`: 0 (`H¹_sc` a point ✓); `Y = ℤ`, σ = −1, `IY = 2ℤ`, `(Y/IY)_tor = ℤ/2`, norm `1+σ = 0` so kernel `ℤ` mod `2ℤ` = `ℤ/2` | agrees with the Checks of §§1.7–1.8 | C03 |
| §1.8 left kernel clause | `SU(2)/ℝ` | `\|H¹\| = 2`, `π₀(Z(Ĝ̄)⁺) = 1`: left kernel of order 2 | clause correct | C08 |
| §7.2 parity as signs | `N = 1`, `κ = +1`; `SO_{2n+1}`, `1 ⊠ ν_{2n}` | `(−1)^0·1 = +1`: conjugate orthogonal, pole of `As⁺` (Mok 2.5.4(a): η = `(−1)^{N−1}κ`); `(+1)(−1)^{2n−1} = −1`, symplectic = parity of `Sp_{2n}` | consistent | N01 |
| AL.4.1.3 twist identity | inert v, `α = (2,3)`, `χ_w(ϖ_v) = −1`; split v | `As⁺(μ⊗χ)`: `(1+2X)(1+3X)` = diagonal of `As⁻(μ)`; pairs `(−2)(−3) = 6 = 2·3`; split: `χ_w(ϖ)χ_w̄(ϖ) = ω(ϖ_v) = 1` keeps `A_w⊗A_w̄` | `L_v(μ⊗χ,As^±) = L_v(μ,As^∓)` | F02 |
| AL.4.1.3 (ii) on a non-self-dual μ | `m = 1`, μ = χ unitary, arbitrary | `L^S(s,χ,As⁺) = L^S(s,χ\|_{𝔸_F^×})`, `As⁻`: `L^S(s,χ\|ω)`: Hecke, no zero on `Re s = 1`, pole iff the character is 1 | (ii) holds | none |
| AL.4.1.3 extra factors at places where χ ramifies | `q_v = 3`, inert, `\|α_i\| < 3`; pair `\|α_iα_j\| < 9`; split `\|a_ib_j\| < 3` | poles at `Re s = log\|α\|/log 3 < 1`, `log\|α_iα_j\|/(2 log 3) < 1`; factors `1/P` never vanish | holomorphic, nonzero on `Re s ≥ 1` | F02 |
| AL.4.1.3 (iii) from (ii) | `m = 1`, `χ\|_{𝔸_F^×} = 1` | orders at 1: `As⁺ = ζ_F^S`: −1; `As⁻ = L^S(ω)`: 0; sum −1 = order of `L^S(χ×χ^∨) = ζ_E^S` | exactly one simple pole | none |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | EndoscopicTransferAndUnitaryTraceComparison §§1.2, 1.9, 1.11 | yes | yes | unchanged citations; Kottwitz's pairing and Tate–Nakayama |
| §1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | unchanged |
| §1.8 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | unchanged |
| §4.2 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §4.3 | yes | yes | unchanged |
| §7.1 | AutomorphicLFunctionsAndLocalFactors §§AL.R.4, AL.3.7.2 | yes | yes | unchanged |
| §7.2 | ModularityAndLanglandsExtensions §3.4 | yes | yes | unchanged |
| §7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | this package's addition | yes | (ii) now sourced (F02) |
| AL.4.1.3 (addition) | AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 (main) | yes | yes for (i), (iii) and the twist; (ii) imported from Flicker and Mok | AL.3.3.8 also bounds the extra unramified factors of the twist |
| AL.4.1.3 (addition) | ReductiveGroupsPartII RG2.5.2 | yes | yes | L-group of `Res_{E/F}GL_m` |

## For the maintainer

- Source issue, for the record: Mok §2.5, p. 36 (mok-unitary lines 1487–1488) and Flicker p. 297
  both attribute the continuation and the nonvanishing for the unitary Siegel case to Shahidi's
  *On certain L-functions* (1981), Theorems 4.1 and 5.1, which that paper proves for groups split
  over ℚ (its §1.2). The quasi-split case is Shahidi's later work (Ann. of Math. 1988 and 1990),
  which was not read on this host and is not cited; the roadmap cites the published statements of
  Flicker and Mok. No text was requested (`needs-references.toml` not written).
- Ownership: no roadmap on main or at an open head states the continuation of the Asai
  L-functions or the global dichotomy (`roadmaps grep`). The open revision of
  AutomorphicLFunctionsAndLocalFactors in #4856 adds local signed Asai factors (AL.4.2.5–AL.4.2.6)
  and sections that presuppose the dichotomy (AL.5.1.3, AL.5.3.3); it adds no AL.4.1.3 and drops no
  id this package cites. GanGrossPrasadUnitaryGroups and TwistedAutomorphicDescents on main consume
  the dichotomy as if supplied; AL.4.1.3 can serve them once ported.
- The overlaps lead "ReductiveGroups §9D.10 only an open revision defines … must merge first" is a
  false positive: the id cited is this package's own addition (C06).
- No name that another roadmap cites changed; the addition ids (9D.10, AL.4.1.3) are unchanged.
- Ownership against the 26 open pull requests listed in the brief was checked through
  `roadmaps grep` for the objects changed here (Asai L-functions, rigid-inner-twist duality,
  enhancements); nothing shared.
