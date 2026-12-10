# Review of IntegralIwasawaTheoryPartII (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `9c39f15`. The change replaces two supplier gaps by citations of NoncommutativeAndEquivariantIwasawa §F.7 (parallel weight one and products of classical Hilbert forms) and §F.8 (the reversed ordinary Eisenstein family `E(χ, 1)`); every use in 2.2, 2.2b, 2.3, 2.5, 2.5a, the Layer 2 Dependencies, the Scope bullet and the supplier contracts was read against those two sections and recomputed: coefficients, Hecke eigenvalues, standard constants, the weight-one member and the hypotheses (odd `p`, conductor prime to `p`, `χ(𝔮) = 1` above `p`, which is the case `R′ = ∅` at odd `p`) agree. There is no finding. Two small corrections and one format note remain from the previous review, none blocking; nothing is left for a human to decide.

## C01 — The dyadic coefficient-family contract still places `E(χ, 1)` in §F.5, while the change makes it §F.8's family

The contract for `p = 2` (line 906) asks for "the §F.5 coefficient families, ordinary projector, ordinary control, Hecke images and fractional ordinary Eisenstein families `E(1,χ)` and `E(χ,1)` also for `p = 2`". After this change the reversed family is stated in §F.8, for odd `p` only, and §F.5 constructs only `ℰ(1, χ)`; so this sentence is the sole source of `E(χ, 1)` at `p = 2` (for instance `F = ℚ`, `χ` of conductor 7, where `χ(2) = 1` and `R′ = ∅`), and it points the reader to a section that does not hold the family nor the hypotheses §F.8 attaches to it.

The smallest change: "… fractional ordinary Eisenstein family `E(1,χ)` of §F.5 and the reversed family `E(χ,1)` of §F.8 (for `χ` of odd conductor with `χ(𝔮) = 1` at every `𝔮 | 2`) also for `p = 2`, …".

## C02 — Six supplier gaps inherited from `main` remain declared

`gap:dyadic-hilbert-coefficient-families`, `gap:p-ramified-hilbert-coefficient-families`, `gap:dyadic-hilbert-hida-localization`, `gap:p-ramified-hilbert-hida-localization`, `gap:weight-one-hilbert-eisenstein-series` and `gap:hida-family-representations-all-degrees` were on `main` before this change, which closes the other two. Layers 2 and 4 still rest on statements no roadmap makes. The same repair applies to each: state the two coefficient-family statements in NoncommutativeAndEquivariantIwasawa as new sections after §F.8, the two localization statements at the end of the PadicFamilies layer holding §§5.10–5.13, the eigenfamily representations at the end of the OrdinaryAutomorphicFormsAndModularityLifting layer holding §6.15, and the general weight-one series `E_1(1, η)` either after §F.8 (whose item 4 already states the case `E_1(1, χ_S)`) or at the end of the layer holding OrdinaryAutomorphicFormsAndModularityLifting §2.12; then cite each section in place of its token.

## N01 — Several *Needs:* lines put §F.7 and §F.8 inside the parenthesis of §F.5

In 2.2 ("§F.5 (… §F.8 for `E(χ, 1)`, and §F.7 for the operators in weight one)"), 2.2b ("§F.5 (through §F.7, …)"), 2.3 and 2.5a the two new sections read as parts of §F.5, or as something §F.5 is reached "through", while the Layer 2 Dependencies list them as sections of their own. "NoncommutativeAndEquivariantIwasawa §§F.5 (…), F.7 (…) and F.8 (…)" would match.

## Verified sound

Previous review (at `329dc8e`; the folder is unchanged since): it raised no finding. Its small corrections C01 (the dyadic contract, line 906: "fractional ordinary Eisenstein families `E(1,χ)` and `E(χ,1)` also for `p = 2`") and C02 (six inherited gaps) and its format note N01 are not repaired at this head; none blocks, and they are restated above.

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| 2.2, §F.8 contract: weight-`k` member of `E(χ, 1)` is `E_k(χ, ω^{1−k})` | `ℚ`, `p = 5`, `χ₄`, `k = 5` | §F.8 coordinates at `n = 1,2,3,5`: `1, 16, 80, 1` / DDP (48), `η = χ₄`, `ψ = 1` mod 5: `1, 0+16, −1+81, χ₄(5) = 1` | agree | none |
| 2.2: eigenvalues `χ(𝔩)+ε(𝔩)`, `ε(𝔩)` at `𝔩 ∣ 𝔫`, `1` at `𝔮 ∣ p` | same; `𝔩 = 3, 2, 5` | `ν₅`: `−1+3⁴ = 80`, `2⁴ = 16`, `1` / `c(3), c(2), c(5)` of the member: `80, 16, 1` | agree | none |
| 2.2: weight-one member of `E(χ, 1)` equals `E_1(1, χ_S)` | general; `ℚ`, `p = 5`, `χ₄`; control `p = 3`, `χ₄(3) = −1` | `Σ_{𝔯∣𝔞,(𝔯,p)=1}χ(𝔞𝔯⁻¹)` at `n = 1,2,3,5`: `1,1,0,1` / `Σ_{(d,10)=1}χ₄(d)`: `1,1,0,1`; control: `c(3) = −1` against `1` | agree; hypothesis `χ(𝔮) = 1` needed and stated | none |
| §F.8 contract: constants `0` (`𝔫 ≠ 1`), `2^{−n}χ⁻¹(λ)ℒ_{χ⁻¹}` (`𝔫 = 1`) | DDP (49) with `η = χ`, `ψ = ω^{1−k}` mod `∏𝔮`; `k = 1` | `2^{−n}χ⁻¹(t_λ)L(ω^{1−k}χ⁻¹, 1−k) = 2^{−n}χ⁻¹(t_λ)f_{χ⁻¹}(1−k)`; at `k = 1`: `L(χ⁻¹,0)∏(1−χ⁻¹(𝔮)) = 0` / §F.8 items 1, 4 | agree | none |
| 2.5, `R′ = ∅`, `𝔫 = 1`: standard constants of `F̃` vanish | symbolic, component `λ`, times `2ⁿ` | `ℒ_χ − (L(χ,0)+χ⁻¹(λ)L(χ⁻¹,0))ℒ_χ/L(χ,0) + χ⁻¹(λ)ℒ_{χ⁻¹}·ℒ_χL(χ⁻¹,0)/(ℒ_{χ⁻¹}L(χ,0))` / `0` | `0` | none |
| 2.5, `R′ = ∅`, `𝔫 ≠ 1` | symbolic | `ℒ_χ − L(χ,0)·1·ℒ_χ/L(χ,0) + 0·W` / `0` | `0` | none |
| 2.5a: `a_k` and the vanishing coefficient | ratio of constants at `A_λ`; `ℚ`, `χ₄`, `p = 5`, `k = 3`, `W = 1` control | `κ_λ2^{−n}L(χ⁻¹,0) / (κ_λ⟨N𝔫⟩^{1−k}2^{−n}f_{χ⁻¹}(1−k)) = ⟨N𝔫⟩^{k−1}L(χ⁻¹,0)/f_{χ⁻¹}(1−k)`; `ν_k(W) − (f_χ/L(χ,0))a_k = 0`; control `1 − (−4)² = −15` | agree | none |
| 2.5a: §F.7 covers the slash by `A_λ` | `A_λ = [[1,x],[α,y]]` | `det = y − xα = 1`, so `A_λ ∈ SL₂(F)` / §F.7: `(fg)∣γ = (f∣γ)(g∣γ)` for `γ ∈ SL₂(F)` | covered | none |
| 2.2b: `g·ν_{k−1}(ℋ′)` under §F.7 | `g`: weight 1, level `∣ 𝔫_S`, `χ`; `ν_{k−1}(ℋ′)`: weight `k−1 ≥ 2`, level `∏𝔮`, `ω^{1−k}` | weight `k`, level `lcm ∣ 𝔫_S`, character `χω^{1−k}`; parities `−1` and `(−1)^{k−1}` / §F.7: `k, k′ ≥ 1`, `lcm(𝔟,𝔠)`, `ηψ` | agree | none |
| 2.3: powers `f^j` under §F.7 | `f` level one, weight `w` even, trivial character | `f^j`: weight `wj`, level one, trivial character / §F.7 product, `k, k′ ≥ 1` | covered | none |
| 2.4 (affected): eigenvalues of `E(χ,1)` and `E(1,χ)` agree mod `π` | `ε ≡ 1`; `ℚ`, `χ₄`, `p = 5`, `𝔩 = 3`, `k = 5` and `1` | `T_𝔩`: `χ(𝔩)+1` both; `U_𝔩`, `𝔩∣𝔫`: `1`, `1`; `U_𝔮`: `1`, `1`; `k = 5`: `80`, `−80`; `k = 1`: `0`, `0` | agree | none |
| §F.7 Checks (new supplier text relied on) | `θ²`, `θ⁴` over `ℚ` | `r₂(1,2,3,4,5,25) = 4,4,0,4,8,12`; `T₅`: `8 = 2·4`, `12+4 = 2·8`; `r₄(1) = 8` / convolution `16` | true, separates | none |
| Weight-one Eisenstein contract (changed: spaces of §F.7) | `η = χ_S`; `ℚ`, `χ₄`, `p = 5` | `2^{−1}L(χ₄,0)(1−χ₄(5)) = 0`; `χ₄` odd, sign `−1` / §F.8 item 4: zero constants; §F.7 requires sign `−1` | agree | none |
| Dyadic contract against §F.8 | `ℚ`, `p = 2`, `χ` of conductor 7 (`χ(2) = 1`) | `R′ = ∅`, `𝔣_p = 1`, `p = 2`: outside §F.8 / contract names §F.5 for `E(χ,1)` | pointer out of date | C01 |
| Headline of 0.7 in `Suggested.lean` (unchanged) | `S = 1`; `S = G` | `S = 1`: hypothesis holds, map is the identity; `S = G`: both sides `A_G` at `n = 0`, `0` for `n > 0` | isomorphism | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.8 | yes | yes: `E(χ,1)`, eigenvalues, constants, weight-one member, for odd `p`, tame `χ`, `χ(𝔮) = 1` | `p = 2` through the dyadic contract (C01) |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: weight-one Hecke and level-dividing operators with Fourier formulas | |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes: `M`, `M°`, `S°`, `T̃`, `T`, `ℰ(1,χ)` for odd `p`, tame conductor | unchanged item |
| 2.2 | PadicFamilies §§5.9a–5.10 | yes | yes: classical Hilbert expansions; `Λ`-adic forms and ordinary parts | unchanged item |
| 2.2 | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | weights `≥ 2`; `E_1(1, χ_J)` through an inherited gap | C02 |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: weight-one spaces for totally odd characters; `M_k × M_{k′} → M_{k+k′}(lcm, ηψ)`; constants multiply | |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.5; PadicFamilies §5.10 | yes | yes; character `ω⁻¹` through the inherited p-ramified gap | unchanged items |
| 2.2b | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | weights `≥ 2` only; weight one through the inherited gap | C02 |
| 2.3 | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: products of classical forms (the powers `f^j`) | |
| 2.3 | IntegralIwasawaTheory §9.3 | yes | yes: `hilbertHasseLift` | unchanged item |
| 2.3 | PadicFamilies §§5.9a–5.10; OrdinaryAutomorphicFormsAndModularityLifting §2.12(a); Chebotarev Layer 10 | yes | yes (constants of `E_k(1, ψ)` equal on every component) | unchanged items |
| 2.5a | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: slash compatibility for `SL₂(F)`; expansions at every cusp multiply | |
| 2.5a | NoncommutativeAndEquivariantIwasawa §F.5; LFunctions Layer 5; DirichletPadicLFunctions §0.6 | yes | yes | unchanged items |
| 2.5a | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | weights `≥ 3` yes; `E_1(1, χ)` through the inherited gap | C02 |
| Layer 2 Dependencies | NoncommutativeAndEquivariantIwasawa §§F.5, F.7, F.8 | yes | yes | |
| §F.8 contract | NoncommutativeAndEquivariantIwasawa §F.8 | yes | every clause is in §F.8 items 1–4 | |
| Weight-one Eisenstein contract | NoncommutativeAndEquivariantIwasawa §F.7 | yes | weight-one spaces, levels, totally odd characters | gap itself inherited (C02) |

- Downstream use: `F̃` of 2.5 when `R′ = ∅`, 7 clauses: `E(1, χ)` → NoncommutativeAndEquivariantIwasawa §F.5 (dyadic gap at `p = 2`); `E_1(1, χ)` → inherited weight-one gap (C02); `𝒢^♭` → 2.3; product → 2.2b over §F.7; `ℒ_χ` → 2.1 and IntegralIwasawaTheory §6.3; `E(χ, 1)` → §F.8 (C01 at `p = 2`); `W` → 2.4.
- Source locators checked against the text: 12. DKV16 (25)–(27), p. 846 (lines 513–536); §3.1, p. 847 with footnote 6 (lines 541–579); Lemma 3.1 and (28)–(29), p. 848 (lines 589–610); (30)–(31) and Theorem 3.2, p. 849 (lines 620–645); (35), p. 851 (line 692); §3.4, p. 854 (line 809). DDP11 Proposition 2.1 with (48)–(50), p. 459 (lines 853–879); (51), pp. 459–460 (line 900); (68), p. 465 (line 1156). All exact.
- Seeded sample: 2.2, 2.4 and 2.5a lie in changed or affected text and were checked, with 2.1 read for `ε` and `ℒ_χ`. The other targets lie in untouched, unaffected text and were not re-read.
- Library declarations opened at the pin: Tau Ceti `TauCeti.HilbertModularForm.IsHolomorphic` and `IsHolomorphic.mul` (`NumberTheory/ModularForms/Hilbert/Holomorphy.lean`), `slash_apply` and `mdifferentiable_slash` (`NumberTheory/ModularForms/Hilbert/Slash.lean`), the four §F.7 names.
- Cross-roadmap citations resolved at this head: 17 rows above. Neither closed gap token occurs anywhere in the repository any more; §§F.7 and F.8 exist once each in NoncommutativeAndEquivariantIwasawa, which lists this roadmap's uses under its downstream consumers.
- Record: no layer, heading or item removed, retitled or added; `Suggested.lean` unchanged; the diff touches only `README.md` (10 insertions, 10 deletions). No file outside the roadmap folders is changed.
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa (position 32) precedes this roadmap (position 340).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: only `declaration uses sorry` at 66:8; the elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLifting, IntegralIwasawaTheory and PadicFamilies (the closest on `main`; the closest open entries are revisions of the same three, none changing this roadmap or dropping an id it cites), and NoncommutativeAndEquivariantIwasawa §§F.5, F.7, F.8. Shared objects and owners: Hilbert families and `ℰ(1, χ)`: NoncommutativeAndEquivariantIwasawa §F.5; weight-one spaces and products: §F.7; `E(χ, 1)`: §F.8; two-character series of weight `≥ 2`: OrdinaryAutomorphicFormsAndModularityLifting §2.12(a); Hida localization: PadicFamilies §§5.10–5.13. This roadmap cites each and owns none.

Source independence: changed passages only; 9 passages (the changed sentences of 2.2, 2.2b, 2.3, 2.5a, the Layer 2 Dependencies, the Scope bullet, the §F.7 and §F.8 contract paragraphs and the weight-one contract) compared with 2 sources (DKV16 §§3.1–3.2, DDP11 Proposition 2.1 and (68)), none shared beyond formulas and standard names; largest share DKV16, 60 of about 135 author citations; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans the proof of the Gross–Stark conjecture by Dasgupta–Kakde–Ventullo (2018) for every prime; the changed citations supply the ingredients of the semi-cusp family of their (28)–(30): weight-one forms, products with Ventullo's (2013) family, and the reversed family `E(χ, 1)`. Rests on the README's Summary and DKV16 §3.2.

## Not verifiable

- Sc93, W86, Br82, AL13: settled as uncertified, cited by locator; none lies in changed or affected text.

## Source issues

- **Misprint** in DKV16 at §3.1, footnote 6, p. 847: the source writes the modulus-one weight-one constant with `χ` although the series is for a general `η`; it should be `2^{−[F:ℚ]}(L(η, 0) + η⁻¹(λ)L(η⁻¹, 0))`; affects nothing.

## For the human reviewers

- none
