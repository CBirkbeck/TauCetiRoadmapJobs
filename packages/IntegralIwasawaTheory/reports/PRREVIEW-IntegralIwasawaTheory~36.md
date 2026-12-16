# Review of IntegralIwasawaTheory (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `36dba3e`. The change replaces, in the `*Needs:*` line of §7.1 and in the Dependencies of Layer 7, the citation of LocalFieldsRamification Layers 0–3 by the Tau Ceti declarations that now hold that material; both named declarations exist at the pin, the two prose-named groups resolve to declarations there, and the replacement covers what §7.1 uses. No finding; one small correction (two sentences of the same roadmap still carry the citation the change retires) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The statement paragraph of §7.1 and the supplier contract "Local tower and p-adic powers" still cite the layers this change retires

After the change the `*Needs:*` line of §7.1 (line 1088) and the Dependencies of Layer 7 (line 1197) take the local integer rings and the Eisenstein and unramified theory from the pinned Tau Ceti, but two sentences on the same object still say otherwise: in §7.1, line 1079, "Construct the integer-ring and integral-basis comparisons from LocalFieldsRamification Layers 0–3 and LocalGaloisGroups Layer 0", and in the supplier contracts, line 2057, "LocalFieldsRamification Layers 0–3 and LocalGaloisGroups Layer 0 supply the local integer rings, roots of unity and finite local cyclotomic extensions". A reader who follows either lands in `Completed/LocalFieldsRamification/README.md`, which has Layers 0, 1 and 2 only (complements on the native carriers, lower breaks of cyclic p-power extensions, Hasse–Arf): there is no Layer 3, and none of the three supplies integer rings or cyclotomic extensions. So the section now names two different suppliers for one input, and the description's sentence that the old sections are cited natively "where the old sections have been retired" is true of two of the four places.

The smallest change: give lines 1079 and 2057 the wording of the new `*Needs:*` line (Tau Ceti `TauCeti.normalizedValuation`, `TauCeti.IsUnramified`, the unramified Frobenius and the Eisenstein uniformizer declarations; LocalGaloisGroups Layer 0 for the local tower).

## N01 — "unramified Frobenius and the Eisenstein uniformizer API" names no declaration

In the new `*Needs:*` line of §7.1 and the Dependencies of Layer 7, two of the four Tau Ceti inputs are described rather than named, so a reader cannot search for them. At the pin they are `TauCeti.frobeniusAlgEquiv` (`TauCeti/NumberTheory/LocalField/ResidueCorrespondence.lean`), and `TauCeti.IsTotallyRamified.isEisensteinAt_minpoly`, `TauCeti.isTotallyRamified_of_eisenstein_adjoin_eq_top` (`TauCeti/NumberTheory/LocalField/Eisenstein/TotallyRamified.lean`) with `TauCeti.IsTotallyRamified.integralPowerBasis` (`TauCeti/NumberTheory/LocalField/Monogenic.lean`). Naming them would also say which of the two Frobenius declarations is meant (the finite-level one, not `unramifiedFrobenius` on the maximal unramified extension).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.1 `*Needs:*` (changed): `O_{E_a}=O[ζ_{p^a}]`, relative basis `1,ζ,…,ζ^{p−1}` from the Eisenstein and unramified declarations | E=ℚ_3, a=1; E=ℚ_2, a=1; E unramified over ℚ_p | p=3: minimal polynomial of π_1 is X²+3X+3, Eisenstein at 3, degree 2=e, v(π_1)=1, v(3)=2. p=2: π_1=−2, degree 1, E_1=E (agrees with the Check of §7.1). Unramified E: p stays a uniformizer of O (e=1), so Φ_{p^a}(X+1) stays Eisenstein over O | supported by `isTotallyRamified_of_eisenstein_adjoin_eq_top` and `IsTotallyRamified.integralPowerBasis` | none |
| §7.1 `*Needs:*`: σ arithmetic Frobenius on unramified O, tower coordinates `σ^{1−a}(c)` | Teichmüller constant c, E=ℚ_p and E≠ℚ_p | `frobeniusAlgEquiv_teichmullerLift`: σ(c)=c^q on Teichmüller lifts; for E=ℚ_p, σ=id and Nc=c^p=c only for c∈μ_{p−1} (agrees with the Check on 1+pℤ_p) | supported by `TauCeti.frobeniusAlgEquiv` | none |
| Layer 7 Dependencies (changed) | compared with the §7.1 line, input by input | the same four Tau Ceti inputs and LocalGaloisGroups Layer 0 on both lines | consistent with §7.1 `*Needs:*`; inconsistent with lines 1079, 2057 | C01 |
| `TauCeti.normalizedValuation` | a uniformizer | at the pin: `Kˣ →* Multiplicative ℤ`, sign chosen so a uniformizer has value `ofAdd 1`; README uses v(π_a)=1 | matches | none |
| `TauCeti.IsUnramified` | the definition | class with the single field `ramificationIndex K L = 1`; residue separability is an instance for local fields, not a field | matches the use (E/ℚ_p unramified) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | PadicMeasuresIwasawaAlgebras §§2.2, 2.4 | yes: `### 2.2 Translation, dilation, φ and ψ on power series`, `### 2.4 Root-of-unity averaging and residue projections` | yes | unchanged citation |
| §7.1 | PadicMeasuresIwasawaAlgebras §4.3 | yes: `### 4.3 Weierstrass theory of O⟦T⟧` | yes | unchanged citation |
| §7.1 | LocalGaloisGroups Layer 0 | yes (completed roadmap): `## Layer 0: the arithmetic carrier and intrinsic invariants` | yes: p-power roots of unity, irreducibility of Φ_{p^{n+1}} over ℚ_p by the Eisenstein criterion, local cyclotomic character | parenthetical "(the local tower)" added |
| Layer 7 Dependencies | LocalGaloisGroups Layer 0 | yes | yes | as above |
| Layer 7 Dependencies | ProfiniteArithmetic §1.3 | yes (completed roadmap): `### 1.3 The ℤ_ℓ-power on a pro-ℓ group` | yes | unchanged citation |
| Layer 7 Dependencies | PadicMeasuresIwasawaAlgebras §§1–5 | yes: Layers 1–5 | yes | unchanged citation |

- Source locators checked against the text: none of the seeded sample falls in the changed lines, which carry no source locator; the Sharifi locators of the paragraph above the changed `*Needs:*` line were looked up (see Not verifiable).
- Library declarations opened at the pin: 6 (`TauCeti.normalizedValuation`, `TauCeti.IsUnramified`, `TauCeti.frobeniusAlgEquiv`, `TauCeti.IsTotallyRamified.isEisensteinAt_minpoly`, `TauCeti.isTotallyRamified_of_eisenstein_adjoin_eq_top`, `TauCeti.IsTotallyRamified.integralPowerBasis`).
- Cross-roadmap citations resolved: 6 (table above); the retired citation checked against `Completed/LocalFieldsRamification/README.md` at the merge base and at the head (Layers 0–2 only in both).
- Record: no layer, heading or Lean declaration removed, added or retitled (13 layers at the merge base and at the head).
- Dependency check: `depcheck: 37 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 16 warnings, all `declaration uses sorry`, no error.
- Pull request text: the title and the description's sentences about this folder (native declarations cited where the LocalFieldsRamification layers were retired; no target and no statement added) agree with the head, up to C01.
- Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared in the changed passages (EulerSystemsCyclotomicMainConjecture cites §7.1's unramified interpolation as a consumer; the comparison with ColemanPowerSeries is stated in this roadmap's scope and is untouched). Four other open pull requests change this roadmap and all merge cleanly with this one.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are dependency lines naming library declarations, with no source wording); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap states integral cyclotomic Iwasawa theory (Ferrero–Washington, Sinnott's index, Coleman interpolation, the Mazur–Wiles and Wiles formulations of the main conjecture) as in Sharifi's lecture notes, Rodrigues Jacinto–Williams, Neukirch–Schmidt–Wingberg and Kurihara; this rests on the README's own source list.

## Not verifiable

- Untouched text, §7.1: the Sharifi locators (Proposition 5.4.6, Theorem 5.4.9, Definition 5.4.12, Corollary 5.4.13, pp. 144–147) are given for the 189-page version the References name. The copy read is a 184-page version in which Coleman theory is §5.5 (Theorem 5.5.9, Definition 5.5.12, Corollary 5.5.13, pp. 139–141; `Sharifi` lines 4432–4472): the content agrees, the numbering of the cited version could not be read.

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are lists regenerated from the roadmaps' dependency lines, which the description states; they are no hand edit outside the folders.

## Source issues

- none

## For the human reviewers

- none
