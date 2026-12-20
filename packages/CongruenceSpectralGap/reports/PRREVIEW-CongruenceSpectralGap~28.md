# Review of CongruenceSpectralGap (pull request #7284 at 5d4d636)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 28 changed lines since `7bd4391`. The change replaces whole-layer citations of AutomorphicLFunctionsAndLocalFactors by section ids in fourteen lines of the README; each new id was opened in that roadmap at this head and compared with what the citing passage uses. One finding: the Dependencies paragraph of Layer 1 now names §AL.3.3.9, which no section of Layer 1 uses, in place of §AL.3.4.2, which §1.1 uses. Two small corrections and four format notes do not block; nothing is left for a human to decide.

## R01 (P2) — The Dependencies paragraph of Layer 1 cites AutomorphicLFunctionsAndLocalFactors §AL.3.3.9, which Layer 1 does not use, and omits §AL.3.4.2, which it does

The paragraph (README line 319) is read for the layer's prerequisites, so it now puts the local block-factor and positivity theorem for self-pair factors in front of Layer 1 and drops the layer's one real need from AL.3. On `main` it read "AL.1 and AL.3"; the head reads "AL.1.4.2 and §AL.3.3.9".

§AL.3.3.9 is *Block factors and positivity of the self-pair factor*: nonnegative coefficients of `L(s,σ×σ∨)` at a finite place. Layer 1 has three sections. §1.1 applies §AL.3.4.2 (*Global Whittaker factorization*) for genericity of the local components, in its route and on its `*Needs:*` line (line 275); §1.2 cites nothing from this supplier; §1.3 cites AL.1.4.2 (line 311). No sentence of Layer 1 uses a self-pair factor: §AL.3.3.9 is first used in §2.0.

Replace `§AL.3.3.9` by `§AL.3.4.2` in that paragraph.

## C01 — The route of §2.1 imports its strip estimates from §AL.3.9.2, which only defines the predicate; the bounds for the pair are in §AL.3.9.4

In the route of §2.1 (line 356): "Import AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.2 and AL.3.9.2 for global poles, functional equation and strip estimates for this equal-rank pair". §AL.3.9.2 defines boundedness on finite vertical strips of a function `ℂ→ℂ` and proves its closure under products, translations and reflection; it states no bound for a Rankin–Selberg function. The bound for the completed pair function outside the norm-twist pole case is the third instance of §AL.3.9.4 ("Prove the needed strip bounds for all ranks"), and that is the section the `*Needs:*` line of §2.1 lists; §AL.3.9.2 is not on it. Writing `AL.3.9.4` for `AL.3.9.2` in the route makes route and `*Needs:*` line agree.

## C02 — The Dependencies paragraph of Layer 2 does not match the `*Needs:*` lines of its sections

The paragraph (line 396) lists §§AL.1.3.2, AL.2.4.1, AL.3.2.3, AL.3.3.2, AL.3.4.2, AL.3.6.1, AL.3.6.2, AL.3.6.3 and AL.3.9.7. It omits four sections that §2.0 and §2.1 list as needs (§AL.1.3.5 and §AL.3.3.1 in §2.0, line 348; §AL.1.4.2 and §AL.3.9.4 in §2.1, line 370), and it names §AL.2.4.1 (*The global standard L-function*), which no `*Needs:*` line of the layer lists. If the standard conductor `fπ` and `L∞(s,π)` of §§2.1–2.2 are taken from §AL.2.4.1, add it to the `*Needs:*` line of §2.1; otherwise drop it from the paragraph. Add the four omitted ids.

## N01 — Four of the new citations carry no section sign

"AutomorphicLFunctionsAndLocalFactors AL.1.4.2" in the `*Needs:*` lines of §1.3 and §3.3 and in the Dependencies of Layers 1 and 3 (lines 311, 319, 463, 489), beside `§AL.1.4.2` in §2.1. Write `§AL.1.4.2` throughout.

## N02 — The supplier-contract paragraph keeps commas from the removed titles

Line 906: "Use §AL.3.4.2, for local genericity", "§AL.3.9.4, supplies", "§AL.3.9.1, supplies". Remove the commas, or restore the section titles after the ids.

## N03 — Untouched text: `rsDatum`, `IsNicePinned` and `LDatum` in the supplier contracts (README line 906) are declared nowhere

The sentence attributes these names to §AL.3.9.4 and §AL.3.9.1. Those sections speak of the Rankin–Selberg datum, pinned niceness and the L-function datum in prose; neither that roadmap's README or `Suggested.lean` nor the pinned Tau Ceti has the three names. Say they are proposed names, or use the supplier's words.

## N04 — Untouched text: locators of the form `rs96 line N` and `gj78 line N` in the README (§1.2, §2.0, the supplier contracts)

A reader of the published texts cannot resolve them; the equation and page locators beside them suffice.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.0 block factor for St(2,ρ) self-pair, cited to AL.3.3.9 | n=n′=2, e=1, shifts (n+n′)/2−h, h=1,2 | shifts 1, 0 → ((1−T)(1−p⁻¹T))⁻¹; AL.3.6.4 Check gives the same, b(p)=1+p⁻¹ | agree | none |
| §2.0 logarithmic coefficient formula | one block n=2, s=0, e=1, z=p⁻¹ | formula: (1/a)(pᵃp⁻²ᵃ+p²ᵃp⁻²ᵃ)=(1+p⁻ᵃ)/a; log of the factor above: (1+p⁻ᵃ)/a | agree | none |
| §2.0 pole at 1 "supplied by §AL.3.6.4" | trivial character of GL₁; χ of conductor 4 | L_f=ζ, residue 1>0; χ×χ⁻¹ has factor (1−2⁻ˢ)⁻¹ at 2, L_f=ζ | AL.3.6.4 states simple pole, positive residue | none |
| §2.1 epsilon at q, against AL.3.9.7 | m=1 and m=2 at s=1/2 | README: \|τ(χ)\|^d q^(−d/2)=q^(d/2)/q^(d/2)=1; AL.3.9.7: unit root number τ_πχ(f)τ(χ)^(m²)(fq^(m²))^(−1/2), conductor fq^(m²) | agree, d=m² | none |
| §2.1 no norm self-twist, against AL.3.9.7 pole case | π_q unramified, χ_q ramified | π_q⊗χ_q ramified, π_q⊗\|det\|^(it) unramified: not isomorphic | outside pole case, AL.3.9.4 niceness applies | none |
| §1.3 adjoint parameters, against AL.1.4.2 | r=1/5, either parity | ratios \|·\|^(2/5), 1, \|·\|^(−2/5); AL.1.4.2 with a=0, t=−μ: Γ_ℝ(s−2/5)Γ_ℝ(s)Γ_ℝ(s+2/5) | agree | none |
| §0.6 boundary regularity, against AL.3.6.3 | n=m=1 | AL.3.6.3 has no rank restriction: L^S(1+it,χ₁×χ₂)≠0, the Eisenstein scattering input | covers the use | none |
| Layer 1 Dependencies | sections 1.1, 1.2, 1.3 | AL ids used: AL.3.4.2 (1.1), none (1.2), AL.1.4.2 (1.3); paragraph: AL.1.4.2, AL.3.3.9 | mismatch | R01 |
| §2.1 route, strip estimates | AL.3.9.2 against AL.3.9.4 | AL.3.9.2: predicate on `ℂ→ℂ` only; AL.3.9.4 third instance: bounds for the completed pair | mismatch | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 Needs | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | nonvanishing and regularity on Re s ≥ 1, all ranks |
| §1.1 route and Needs | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2 | yes | yes | genericity of cuspidal π and its local components |
| §1.3 Needs | AutomorphicLFunctionsAndLocalFactors AL.1.4.2 | yes | yes | Γ_ℝ, Γ_ℂ factors; no sign (N01) |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.4.2 and §AL.3.3.9 | yes | AL.1.4.2 yes; AL.3.3.9 no | R01 |
| §2.0 text | §AL.3.6.4 | yes | yes | simple pole at 1, positive residue |
| §2.0 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.6.1 | yes | yes | titles equal the names the base text used |
| §2.0 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2 and AL.1.3.5 | yes | yes | rank-one local equation; explicit ε-factors |
| §2.1 route | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2; §§AL.3.6.1, AL.3.6.2 and AL.3.9.2; §§AL.3.6.1 and AL.3.6.3 | yes | all but AL.3.9.2 | C01 |
| §2.1 Needs | AutomorphicLFunctionsAndLocalFactors §§AL.3.9.7, AL.3.4.2, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.6.1, AL.3.6.2, AL.3.6.3 and AL.3.9.4; §AL.1.4.2 | yes | yes | AL.3.9.7 has the prime-twist record with conductor fq^(m²) |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.2, AL.2.4.1, AL.3.2.3, AL.3.3.2, AL.3.4.2, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.7 | yes | yes, AL.2.4.1 on no Needs line | C02 |
| §3.3 Needs | AutomorphicLFunctionsAndLocalFactors AL.1.4.2 | yes | yes | no sign (N01) |
| §3.4 Needs | AutomorphicLFunctionsAndLocalFactors §AL.3.9.4 | yes | yes | Rankin–Selberg datum, pinned niceness outside the pole case |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.1.4.2 and §AL.3.9.4 | yes | yes | |
| Supplier contracts | §AL.3.4.2, §AL.3.9.4, §AL.3.9.1 | yes | yes | AL.3.9.1: datum with no analytic assertion; names in code font, N03 |
| §0.6 Needs | AutomorphicSpectralTheory §4.6 | yes | yes | Hecke and central-character compatibility of the spectral decomposition; citation unchanged by this pull request |
| §0.6 Needs | AutomorphicFormsOnReductiveGroups §§3.1 and 4.5 | yes | yes | §3.1 classical components at a level; §4.5 Maass cusp forms for a congruence subgroup; unchanged |
| §1.1 Needs | AutomorphicFormsOnReductiveGroups §§2.5–2.7, 3.1 and 4.5 | yes | yes | §2.6 classification of irreducible `(𝔤𝔩₂,O(2))`-modules and Casimir; §4.5 defines `MaassCuspForm(Γ,λ)`; unchanged |
| §1.1 Needs | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | item (iv) of ALS.F.6: the cuspidal spectrum is discrete with finite multiplicities; unchanged |
| §1.3 Needs | GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | `Ad(π)=Sym²π⊗ω_π⁻¹`, self-dual on GL₃, cuspidal iff no nontrivial self-twist; read at this head; unchanged |
| §1.3 Needs | AutomorphicFormsOnReductiveGroups §§2.5–2.7 | yes | yes | archimedean parameters of §2.5 give the adjoint exponents; unchanged |
| Layer 1 Dependencies | AutomorphicFormsOnReductiveGroups §§2.5–2.7 and 3.1; ArithmeticLocallySymmetricSpaces ALS.F.6; GlobalNumberFields Layers 9–10; GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | GlobalNumberFields is a completed roadmap whose build has twelve layers; unchanged |
| §2.0 Needs | AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10 and AL.3.6.4 | yes | yes | AL.3.3.9 block factors and positivity; AL.3.3.10 unramified twists and multiplicativity; AL.3.6.4 pole and residue; unchanged |
| §2.0 Needs | AutomorphicSpectralTheory §7.0b | yes | yes | the unit *Unitary induction classification* of §7.0b: blocks `u(δ,k)` and complementary blocks at finite places; read at this head; unchanged |
| §2.0 Needs | SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2 | yes | yes | SR.2.2 normalised parabolic induction; SR.3.3 tempered representations; the unit *Segments and their two representations* stands in SR.5.2; unchanged |
| §2.1 Needs | AutomorphicFormsOnReductiveGroups §2.6 | yes | yes | generic unitary dual at the real place, for the spherical `π∞`; unchanged |
| Layer 2 Dependencies | AutomorphicFormsOnReductiveGroups §2.6; SmoothRepresentationsOfLocalGroups SR.2–SR.3 and SR.5.2; AutomorphicSpectralTheory §7.0b; ZerosOfLFunctions Layer 1 | yes | yes | as in the rows of §2.0 and §2.1; unchanged |
| §3.3 Needs | ZerosOfLFunctions Layer 1, items 3 and 5 | yes | yes | read as §1.3 *Vertical strips* and §1.5 *The gamma factor of a record*: uniform gamma asymptotics on compact σ-ranges; unchanged |
| §3.4 Needs | ZerosOfLFunctions Layer 3, items 1–3 | yes | yes | read as §§3.1–3.3: finite order, the Phragmén–Lindelöf input, the two edge bounds of `continuedL d`; unchanged |
| Layer 3 Dependencies | LFunctions Layer 0; ZerosOfLFunctions Layers 1 and 3 | yes | yes | LFunctions Layer 0 is the completed L-function data record; unchanged |

- Source locators checked against the text: 0. The changed passages add no locator; the sampled targets inside them (1.1, 1.3, 3.3) cite lrs95, which is not readable.
- Supplier sections opened in AutomorphicLFunctionsAndLocalFactors at this head: 16 (AL.1.3.2, AL.1.3.5, AL.1.4.2, AL.2.4.1, AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.3.9, AL.3.4.2, AL.3.6.1–AL.3.6.4, AL.3.9.1, AL.3.9.2, AL.3.9.4, AL.3.9.7 in part); all exist. Sections opened in the other cited roadmaps: 19 (AutomorphicSpectralTheory §§4.6, 7.0b; AutomorphicFormsOnReductiveGroups §§2.5–2.7, 3.1, 4.5; ArithmeticLocallySymmetricSpaces ALS.F.6; GL2AutomorphicRepresentationsAndTransfer R17.4.13; SmoothRepresentationsOfLocalGroups SR.2.2, SR.3.3, SR.5.2; ZerosOfLFunctions §§1.3, 1.5, 3.1–3.3; LFunctions Layer 0; AL.3.3.10); all exist.
- Library declarations opened: none; `Suggested.lean` is unchanged, and `rsDatum`, `IsNicePinned` were searched for in the pinned Tau Ceti and found absent.
- Record against the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 52 roadmaps, 192 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- The worker's automatic checks, the targeted build included, passed at this head; the elaboration was not run again, the Lean file being unchanged. `metadata.toml` has `core = true`.
- Changes outside the folder: 27 other roadmap folders and the family index, all the pull request's own; none else.
- The pull request's title and description agree with the folder's change: citations only, no section, target, supplier or declaration added or removed.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SchrodingerOperatorsAndSpectralTypes; nothing shared. The change moves no ownership: every object the changed lines name stays with AutomorphicLFunctionsAndLocalFactors. The other open pull request that changes this roadmap merges cleanly with this head.

Downstream use: not repeated; the change alters no statement, hypothesis or declaration.

Source independence: changed passages only; 14 changed lines compared, all replacing supplier section ids and titles, none carrying wording of a source; 0 passages compared with sources, lrs95 and rs96 being unreadable here; the arrangement was not compared, the change adding, removing and reordering no layer.

Research link: the headline is the bound λ₁ ≥ 21/100 for congruence quotients of Luo, Rudnick and Sarnak (1995), through the Gelbart–Jacquet adjoint lift (1978) and Rankin–Selberg positivity of Rudnick and Sarnak (1996); rests on the README's summary and its source list.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the headline is carried by lrs95 (Luo–Rudnick–Sarnak, 1995) and gj78 (Gelbart–Jacquet, 1978) as the README cites them; venues not verified again in this review.

## Not verifiable

- lrs95 (Theorem 1.1, Theorem 1.2, §1, §2.1, Lemma 2.1, Lemmas 3.1–3.2): no legally readable text; the locators on the changed sections were not checked.
- rs96 (Appendix §5.2, (5.4)–(5.14), Lemma 5.1): no legally readable text; the locator on the changed line of §2.0 was not checked.

## Source issues

- none

## For the human reviewers

- none
