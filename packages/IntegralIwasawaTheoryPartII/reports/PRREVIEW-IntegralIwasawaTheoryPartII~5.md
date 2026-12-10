# Review of IntegralIwasawaTheoryPartII (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `9c39f15`. The change replaces two supplier gaps with citations of the new NoncommutativeAndEquivariantIwasawa sections. §F.7 covers the parallel-weight-one Hilbert forms and products of classical forms. §F.8 covers the reversed ordinary Eisenstein family `E(χ, 1)`. Each use in 2.2, 2.2b, 2.3, 2.5, 2.5a and the supplier contracts was checked against those sections. The coefficients, Hecke eigenvalues, standard constants and weight-one specialization agree, and the hypotheses (odd `p`, conductor prime to `p`, `χ(𝔮) = 1` above `p`) are exactly those of the case `R′ = ∅` at odd `p`. There is no finding. There are two small corrections: the dyadic contract still places `E(χ, 1)` in §F.5, and six supplier gaps are inherited from `main`. There is one format note. Nothing is left for a human to decide.

## C01 — The dyadic coefficient-family contract still asks for `E(χ, 1)` as part of §F.5, but the change makes it §F.8's family

The contract `gap:dyadic-hilbert-coefficient-families` (line 906) asks for "the §F.5 coefficient families, ordinary projector, ordinary control, Hecke images and fractional ordinary Eisenstein families `E(1,χ)` and `E(χ,1)` also for `p = 2`". This contract is the only source of `E(χ, 1)` at `p = 2`, since §F.8 is stated for odd `p`. A reader who implements it from this sentence looks for the reversed family in §F.5, which constructs only `ℰ(1, χ)`. That reader then misses the hypotheses §F.8 carries: conductor prime to `p` and `χ(𝔮) = 1` at every `𝔮 | p`.

The smallest change is to name the new section in the contract: "… fractional ordinary Eisenstein families `E(1,χ)` of §F.5 and the reversed family `E(χ,1)` of §F.8 (for `χ` of odd conductor with `χ(𝔮) = 1` at every `𝔮 | 2`) also for `p = 2`, …".

## C02 — Six supplier gaps inherited from `main` remain declared

`gap:dyadic-hilbert-coefficient-families`, `gap:p-ramified-hilbert-coefficient-families`, `gap:dyadic-hilbert-hida-localization`, `gap:p-ramified-hilbert-hida-localization`, `gap:weight-one-hilbert-eisenstein-series` and `gap:hida-family-representations-all-degrees` were on `main` before this change. The change closes the other two, but these six still leave Layers 2 and 4 resting on statements that no roadmap makes. Each can be repaired in the same way as the two closed here:

- state the two coefficient-family gaps in NoncommutativeAndEquivariantIwasawa as new sections after §F.8;
- state the two Hida-localization gaps at the end of the PadicFamilies layer that holds §§5.10–5.13;
- state `gap:hida-family-representations-all-degrees` at the end of the OrdinaryAutomorphicFormsAndModularityLifting layer that holds §6.15;
- cite each new section in place of its token.

For `E_1(1, η)`, note that §F.8 item 4 now states the special case `E_1(1, χ_S)` (conductor prime to `p`, `χ(𝔮) = 1` above `p`, zero standard constants). §F.7 already owns the weight-one spaces. So the general series could go either right after §F.8 or at the end of the OrdinaryAutomorphicFormsAndModularityLifting layer that holds §2.12.

## N01 — Several *Needs:* lines put §F.7 and §F.8 inside the parenthesis of §F.5

Examples are 2.2 ("§F.5 (… §F.8 for `E(χ, 1)`, and §F.7 for the operators in weight one)"), 2.2b ("§F.5 (through §F.7, …)"), 2.3 and 2.5a. They read as if §F.7 and §F.8 were parts of §F.5, while the Layer 2 Dependencies list them correctly as separate sections. Writing "NoncommutativeAndEquivariantIwasawa §§F.5 (…), F.7 (…) and F.8 (…)" would match.

## Verified sound

Previous findings: the previous review raised no finding. Its one small correction asked to replace the §2.12(b) pointers for the eigenfamily representations. That correction is repaired at this head (already on `main`). The *Needs:* line of 4.1 now reads "OrdinaryAutomorphicFormsAndModularityLifting §6.15 (for odd `p` with `𝔣_p = 1`) and §2.12(b) (through gap:hida-family-representations-all-degrees where `p = 2` or `𝔣_p ≠ 1`)". The Layer 4 Dependencies and the Scope bullet read the same way.

| Statement | Instances tried | Values computed (roadmap side / other side) | Result | Change |
|---|---|---|---|---|
| 2.2, 2.5a: weight-`k` member of `E(χ, 1)` is `E_k(χ, ω^{1−k})` (cites §F.8 item 1) | `ℚ`, `p = 5`, `χ₄`, `k = 5` (`ω⁻⁴ = 1`) | §F.8 coordinates at `n = 1, 2, 3, 5`: `1, 16, 80, 1` / DDP (48) with `5`-divisors removed: `1, 0+16, −1+81, χ₄(5)=1` | agree | none |
| 2.2: `T_𝔩`, `U_𝔩`, `U_𝔮` eigenvalues of `E(χ, 1)` | same, `𝔩 = 3`, `2`, `5` | `ν₅(χ(3)+ε(3)) = −1+⟨3⟩⁴ = 80`; `ν₅(ε(2)) = 16`; `1` / `c(3), c(2), c(5)/c(1)` = `80, 16, 1` | agree | none |
| 2.2: weight-one specialization equals `E_1(1, χ_S)` | general identity; `ℚ`, `p = 5`, `χ₄` | `Σ_{𝔯∣𝔞,(𝔯,p)=1} χ(𝔞𝔯⁻¹)`, substituting `𝔰 = 𝔞/𝔯` with `χ(𝔮) = 1` / `Σ_{𝔯∣𝔞,(𝔯,𝔫p)=1} χ(𝔯)`; both `1,1,0,1` at `n = 1,2,3,5` | agree | none |
| 2.5, `𝔫 = 1`: standard constants of `F̃` vanish using §F.8 constants | symbolic, component `λ` | `2^{−n}ℒ_χ − 2^{−n}ℒ_χ − 2^{−n}χ⁻¹(λ)L(χ⁻¹,0)ℒ_χ/L(χ,0) + 2^{−n}χ⁻¹(λ)ℒ_{χ⁻¹}W` with `W = ℒ_χL(χ⁻¹,0)/(ℒ_{χ⁻¹}L(χ,0))` / `0` | agree | none |
| §F.8 contract: constants for `𝔫 = 1` against DDP (49) | `η = χ` (modulus 1), `ψ = ω^{1−k}` (modulus `∏𝔮`) | `2^{−n}χ⁻¹(t_λ)L_p(χ⁻¹ω,1−k)`; at `k = 1`: `L(χ⁻¹,0)∏(1−χ⁻¹(𝔮)) = 0` / DDP (49): `2^{−n}η⁻¹(t_λ)L(ψη⁻¹,1−k)` | agree | none |
| §F.8 hypotheses against `R′ = ∅` | `ℚ`, `p = 2`, `χ_{−7}` (`χ(2) = 1`) | `R′ = ∅`, `𝔣_p = 1`, but `p = 2`: outside §F.8 / dyadic contract still names §F.5 for `E(χ,1)` | pointer out of date | C01 |
| Degenerate branch: `𝔫 = 1`, `χ⁻¹ω = 1` | `F = ℚ(√6)`, `p = 3`, `χ = ω⁻¹` | `−2 ≡ 1 (3)` is a 3-adic square, so `𝔮∣3` splits in `H = F(√−2)`: `R′ = ∅`; `ℒ = ζ_{F,3}(1−k)`, pole only at `k = 0` / §F.8: regular at `k ≥ 1`; at `k = 6`, `2⁻²(1−3⁵)ζ_F(−5) = −438383/12` | agree | none |
| 2.2b: weight, level and character of `g·ν_{k−1}(ℋ)` under §F.7 | `g`: weight 1, level `∣𝔫_S`, `χ`; `ν_{k−1}(ℋ)`: weight `k−1`, level `∏𝔮`, `ω⁻¹ω^{2−k}` | product: weight `k`, level `lcm ∣ 𝔫_S`, character `χω^{1−k}` / §F.7: `k, k′ ≥ 1`, `lcm(𝔟,𝔠)`, `ηψ` | agree | none |
| §F.7 Check, weight-one Hecke and product | `θ²`, `θ⁴` over `ℚ` | `r₂(1..5) = 4,4,0,4,8`; `T₅`: `8 = 2·4`, `12+4 = 16 = 2·8`; `r₄(1) = 8` / convolution `4·4 = 16` | Check true, separates | none |
| 2.5a: constants of the product at `A_λ` by §F.7 | `A_λ = [[1,x],[α,y]]`; `ℚ`, `N = 4`, `p = 5`, `A = [[1,0],[5,1]]` | `det A_λ = y − xα = 1`, so `A_λ ∈ SL₂(F)`; `det A = 1` / §F.7: `(fg)∣γ = (f∣γ)(g∣γ)` for `γ ∈ SL₂(F)` | covered | none |
| 2.4 Check: Hecke eigenvalues of `E(χ,1)`, `E(1,χ)` agree mod `π` | `ℚ`, `p = 5`, `χ₄`, `𝔩 = 3` | `k = 5`: `80` and `−80`; `k = 1`: `χ(3)+1 = 0` and `1+χ(3) = 0`; `U_𝔩`, `𝔩∣𝔫`: `ε(𝔩) ≡ 1` and `1` | agree | none |
| Weight-one Eisenstein contract (changed: spaces of §F.7) | `η = χ_S`; `ℚ`, `χ₄`, `p = 5` | `2^{−n}L_{𝔫p}(χ,0) = 2⁻¹·(1/2)·(1−χ₄(5)) = 0` / §F.8 item 4: zero standard constants; §F.7 requires sign `−1`: `χ₄` odd | agree | none |
| Headline §0.7 (`Suggested.lean`, unchanged) | `S = 1`; `S = G` | `S = 1`: hypothesis holds (`H_q(1,A) = 0`, `q > 0`), map is the identity; `S = G`: both sides `0` for `n > 0` and `A_G` at `n = 0` | isomorphism | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.8 | yes | yes: `E(χ,1)`, its eigenvalues, constants and weight-one member `E_1(1, χ_S)`, for odd `p`, tame `χ`, `χ(𝔮) = 1` | `p = 2` through the dyadic contract (C01) |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: weight-one Hecke and level-dividing operators with Fourier formulas | |
| 2.2 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes: `M`, `M°`, `S°`, `T̃`, `T`, `ℰ(1,χ)`, odd `p`, conductor prime to `p` | unchanged item |
| 2.2 | PadicFamilies §§5.9a–5.10 | yes | yes: Hilbert expansions; `Λ`-adic forms and ordinary parts | unchanged item |
| 2.2 | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | weight `≥ 2` two-character series; `E_1(1, χ_J)` through an inherited gap | C02 |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: weight-one spaces for totally odd characters; `M_k × M_{k′} → M_{k+k′}(lcm, ηψ)`, `k, k′ ≥ 1`; constants multiply | |
| 2.2b | NoncommutativeAndEquivariantIwasawa §F.5; PadicFamilies §5.10 | yes | yes; character `ω⁻¹` through the inherited p-ramified gap | unchanged items |
| 2.2b | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | weight `n ≥ 2` only; `E_1(1, χ_J)` is its `n = 1` case (coefficients `Σ_{𝔯∣𝔪,(𝔯,J)=1} χ(𝔯)`, constant `2^{−d}L(χ,0)∏_{𝔮∈J}(1−χ(𝔮))`) through the inherited weight-one gap | unchanged item; C02 |
| 2.3 | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: products of classical forms in weights `≥ 2` (the powers `f^j`) | |
| 2.3 | IntegralIwasawaTheory §9.3; Completed Chebotarev Layer 10 | yes | `hilbertHasseLift` named in §9.3; Dirichlet-density Chebotarev | unchanged items |
| 2.3 | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | yes: with `φ₁ = 1`, `𝔞 = 1`, the normalized constant of `E_k(1, φ₂)` is `2^{−d}L(F, 1−k, φ₂)` on every component; `k ≥ 3` is in its range | unchanged item; `ℚ`, `p = 5`, `k = 4`: `2⁻¹ζ(−3)(1−5³) = −31/60` |
| 2.3 | PadicFamilies §§5.9a–5.10 | yes | §5.9a yes for odd `p` (level `𝔫p^r`, any character of the right parity: covers level `∏𝔮`, `ω^{−k}`); §5.10 only for conductor prime to `p` | unchanged item; `M°(1, ω⁻¹)` and `p = 2` come from §F.5 through the inherited gaps (C02) |
| 2.5a | NoncommutativeAndEquivariantIwasawa §F.7 | yes | yes: slash compatibility for `SL₂(F)`, expansions at every cusp multiply | |
| 2.5a | LFunctions Layer 5; DirichletPadicLFunctions §0.6 | yes | Hecke `L`-functions with functional equation; Iwasawa logarithm and `⟨·⟩` | unchanged items |
| 2.5a | OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) | yes | yes for `E_k(η, φ_S)`, `k ≥ 3`: coefficients, level, character `ηφ`; `E_1(1, χ)` through the inherited weight-one gap; constants at `A_λ` are proved in 2.5a | unchanged item; C02 |
| Layer 2 Dependencies | NoncommutativeAndEquivariantIwasawa §§F.5, F.7, F.8 | yes | yes | |
| §F.8 contract | NoncommutativeAndEquivariantIwasawa §F.8 | yes | every clause of the contract is in §F.8 items 1–4 | |
| Weight-one Eisenstein contract | NoncommutativeAndEquivariantIwasawa §F.7 | yes | weight-one spaces, levels and totally odd characters | gap itself inherited (C02) |

- Downstream use: `F̃` of 2.5 when `R′ = ∅`, 7 clauses: `E(1, χ)` → NoncommutativeAndEquivariantIwasawa §F.5 (dyadic gap at `p = 2`); `E_1(1, χ)` → OrdinaryAutomorphicFormsAndModularityLifting §2.12(a) through `gap:weight-one-hilbert-eisenstein-series` (C02); `𝒢^♭` → 2.3; product → 2.2b over §F.7; `ℒ_χ` → 2.1 and IntegralIwasawaTheory §6.3; `E(χ, 1)` → §F.8 (dyadic gap at `p = 2`, C01); `W` → 2.4.
- Source locators checked against the text: 18. These are DKV16 §3.1 (25)–(27) and footnote 6, pp. 846–847; Lemma 3.1, the weight-shift identity and (28)–(31), pp. 848–849; (35), p. 851. In DDP11: Proposition 2.1 with (48)–(51), pp. 459–460; (58) and Proposition 2.3, p. 462; Proposition 2.4, p. 463; (68), p. 465; Proposition 2.7, p. 467; (73), p. 468; (79), p. 469. In V15: Theorem 2, p. 14; §4.1, p. 15; §4.2, p. 18; Lemma 4 and the choice of `r`, p. 19. All are exact.
- Seeded sample: 2.2b, 2.3 and 2.5 lie in changed or affected text and were checked. The other targets lie in untouched, unaffected text and were not re-read.
- Library declarations opened at the pin: Tau Ceti `TauCeti.HilbertModularForm.IsHolomorphic` and `IsHolomorphic.mul` (`NumberTheory/ModularForms/Hilbert/Holomorphy.lean`), and `slash_apply` and `mdifferentiable_slash` (`Hilbert/Slash.lean`). Tau Ceti has no Hilbert form space at the pin, and Mathlib has none.
- Cross-roadmap citations resolved: 18 rows above, at this head. No remaining occurrence of the two closed gap tokens exists anywhere in the repository. NoncommutativeAndEquivariantIwasawa §F.6 is an existing unit of another layer, so §§F.7 and F.8 are the next free ids. No other open pull request adds an `F.7` or `F.8` to that roadmap.
- Record: 0 layers or items removed, retitled or added; 0 headings and 0 Lean declarations changed. The diff touches only `README.md` (10 insertions, 10 deletions).
- Dependency check: `depcheck: 31 roadmaps, 149 edges, 0 problem(s)`. No UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa (position 32) precedes this roadmap (340).
- Automatic checks: every check passed. Elaboration of `Suggested.lean` gives only `declaration uses sorry` at 66:8. The elaborated type of its one theorem keeps `CommRing k`, `Group G`, `S.Normal` and the vanishing hypothesis. The file is unchanged by the pull request.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLifting, IntegralIwasawaTheory and PadicFamilies, the closest roadmaps on `main`. The closest open entries are revisions of the first two, read as on `main`; none changes this roadmap or drops an id it cites. Also read NoncommutativeAndEquivariantIwasawa §§F.5, F.7 and F.8 and HilbertModularForms §2.3. Shared objects and their owners:

- Hilbert families and `ℰ(1, χ)`: NoncommutativeAndEquivariantIwasawa §F.5.
- Weight-one spaces and products: §F.7. HilbertModularForms §2.3, later in the merge order, also specifies spaces of every weight with multiplication; §F.7 notes the overlap.
- `E(χ, 1)`: §F.8.
- Two-character `E_k(η, ψ)`, `k ≥ 2`: OrdinaryAutomorphicFormsAndModularityLifting §2.12(a).
- Hida localization: PadicFamilies §§5.10–5.13.

This roadmap cites each of them and owns none.

Source independence: changed passages only. 8 passages were compared with 3 sources (DKV16 §§3.1–3.2, DDP11 Proposition 2.1 and (68), V15 §4.2): the changed sentences of 2.2, 2.2b, 2.3 and 2.5a, the Layer 2 Dependencies, the Scope bullet, and the §F.7 and §F.8 contract paragraphs. None shares wording with them beyond formulas and standard names. Largest share: DKV16, 54 of 85 parenthesised locators. Contents were not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap plans Dasgupta–Kakde–Ventullo's 2018 proof of the Gross–Stark conjecture for every prime `p`. The changed citations supply what the semi-cusp family of their (28)–(30) is built from: the weight-one forms, their products with Ventullo's (2013) constant-term-one family, and the reversed Eisenstein family `E(χ, 1)`. This rests on the README's Summary and DKV16 §3.2.

## Not verifiable

- Sc93, W86, Br82, AL13: settled as uncertified and cited by locator. None lies in changed or affected text.

## Source issues

- **Misprint** in DKV16 at §3.1, footnote 6, p. 847: the source gives the modulus-one weight-one constant with `χ` where the series is for a general `η`; it should read `2^{−[F:ℚ]}(L(η, 0) + η⁻¹(λ)L(η⁻¹, 0))`; affects nothing.
- **Error** in DDP11 at Proposition 2.3, p. 462: the source puts `⟨N𝔫⟩^{k−1}` in the constant of `E_k(χν⁻¹, ω^{1−k}ν)|A`; it should be `⟨N𝔫⟩^{1−k}`, which is what Proposition 2.7 and (79) need; affects a stated result.

## For the human reviewers

- none
