# Review of EllipticKTheory (pull request #7211 at 9b45194)
**Verdict:** accepted

**Summary.** The replacement citations supply the weight-one identification, finite-extension norms and field-limit comparisons used by the changed passages. No blocking finding remains: accepted with two small corrections and one format note. The pull request description accounts for this folder's changes; no additional human decision is identified.

## C01 — Two inherited supplier requests remain

The requirements for general noetherian-scheme Adams pullback and the motivic-tower comparisons still point beyond what their cited supplier sections state. In `TauCetiRoadmap/EllipticKTheory/README.md`, lines 879–882 and the SchemeKTheoryOperations contract, the requests concern §§6.8 and 4.5, 6.9 respectively. The former supplier retains regularity and its separate singular hypotheses; the latter does not supply the requested tower comparison with its coefficient edge and section maps. Both requests are inherited from main, so this is not blocking. State the missing requirements in new sections of SchemeKTheoryOperations, or here if special to this roadmap, and cite those sections.

## C02 — The fingerprint record no longer matches this folder's changed units

The editorial classification is not attached to the current changes. The EllipticKTheory entry in `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml`, lines 25–31, still specifies `sections = 12` and the earlier digest, whereas this head changes 21 units through Layers 4 and 5. The added supplier citations preserve the requirements, so editorial is appropriate; refresh the entry with `tauceti-roadmap fingerprints --pr 7211 --kinds FILE`, including the weight-one and field-limit citation repair in its note.

## N01 — Five supplier names still look like declarations but are not declared

In `TauCetiRoadmap/EllipticKTheory/README.md`, lines 1207 and 2686–2698, `blochGabberKato`, `motivicCycles`, `motivicToK`, `geisserLevine_motivicConcentration` and `geisserLevine_fieldComparison` occur in neither KTheoryFiniteLocalFields file at this head or on main. Cite the section numbers, or write these proposed names in prose.

## Previous findings

- The report at `ef89d56` had no R findings.
- C01 — partly repaired: lines 2723–2730 replace the field-motivic request by KTheoryFiniteLocalFields §§3.0, 3.0a, 5.17 and 6.10. The two SchemeKTheoryOperations requests remain; carried as C01.
- N01 — not repaired: the five names remain in §5.6 and the KTheoryFiniteLocalFields contract; carried as N01.

## Verified sound

Incremental re-review of 39 changed lines since `ef89d56`. No section, target, source or Lean declaration was added or removed. The main README equals the merge-base README; the requirements of all 21 fingerprint units remain unchanged.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.6 weight-one contribution to K₃ | L=𝔽₂(t), j=1 | `2j−3=−1`; `H⁻¹(L,ℚ(1))=H⁻²(L,𝔾_m)⊗ℚ=0` | Vanishing follows from the supplied shift | Citation repaired |
| Weight-one complex, ownership and both contracts | X=ℙ¹ over 𝔽₂ | `H¹(X,ℤ(1))=𝔽₂×={1}`; `H²(X,ℤ(1))=ℤ=Pic(X)` | Both match `𝔾_m[−1]`; reversed shift fails | Supplier §6.10 suffices |
| Norm compatibility, contract lines 2725–2726 | L=𝔽₂(t), F=𝔽₂(s), s=t² | `N(t)=s`; motivic pushforward `[t]↦[s]`; `N(res(s))=s²` | Degree two, inseparable case included | Supplier §3.0a suffices |
| Integral field-limit diagonal, lines 2726–2730 | F=union of 𝔽₂(t₁,…,tᵣ); symbol `{t₁,t₂}` | Successive last-slot residues give `1∈ℤ` at stage r=2 and after passage to F | Same nonzero symbol through both comparisons | Supplied naturality and colimit suffice |
| Characteristic-p coefficient and logarithmic field limits | Same F, n=2, p=2, ν=1 | `{t₁,t₂}↦dt₁∧dt₂/(t₁t₂)` at stage 2 and F; coefficient `1/(t₁t₂)≠0` | Both paths agree without perfectness | Suppliers §§3.0 and 5.17 suffice |
| Field-limit comparison at weight zero | Same F, n=0, p=2, ν=2 | Integral diagonal `ℤ→ℤ`, `1↦1`; coefficient diagonal `ℤ/4→ℤ/4`, `1↦1` | Degree zero is retained | No positive-weight shortcut |
| §4.5 comparison with the newly cited weight-one complex | X=ℙ¹ over 𝔽₂, z=1−[O(−1)] | `ψ²(z)=1−(1−z)²=2z`; cycle weight one acts by 2 | Rank and divisor weights agree | Citation repair preserves statement |
| §5.7 geometric calculation through the changed comparison citation | X=ℙ¹ over 𝔽₃, ℓ=2, i=1 | `K₂(X̄)=0=J[1/3](1)`; `K₂(X̄;ℚ₂/ℤ₂)=(ℚ₂/ℤ₂(1))²` | Integral and coefficient degrees remain distinct | Citation repair preserves statement |
| §5.9 descent through the changed supplier list | X=ℙ¹ over 𝔽₃, n=1 | `K₁(X)=(ℤ/2)²`; geometric invariants `ker(3−1:D(1)²→D(1)²)=(ℤ/2)²`; `−1↦−1` | Actual restriction gives the equality | Citation repair preserves statement |

The rows for untouched statements stand as in the previous review, of `ef89d56`.

Supplier citations below were opened at this pull request's head for its own supplier folders and on main otherwise. Grouped section ranges are the ranges cited by the changed passage.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | SchemeKTheoryOperations §§2.6, 3.3, 4.5, 5.1–5.2, 6.8–6.11 | yes | Cartan, localization, homotopy invariance, weights and Gysin: yes; inherited extensions: C01 | Regular curves satisfy the supplied regular hypotheses |
| 4.5 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8 | yes | yes | Suslin weight one; shared Bloch cycles and transfers |
| 4.5 | KTheoryFiniteLocalFields §§3.0, 3.0a, 5.17, 6.10 | yes | yes | Milnor colimits, diagonal/tower, characteristic-p comparison, Bloch weight one |
| 4.5 | StableHomotopyKTheory §§7.21–7.29 | yes | yes | Filtered spectra, exact couples, convergence and coefficient products with their hypotheses |
| 4.5 | MotivicEtaleKTheory §§2.2–2.3 | yes | yes | Rational cycle-weight comparison; §2.3 includes regular nonsmooth schemes |
| 4.6 | K3BlochGroups §§2.1–2.2, 2.5 | yes | yes | Indecomposable quotient, integral edge equivalence and number-field rank |
| 4.6 | KTheoryFiniteLocalFields §§3.0a, 6.10 | yes | yes | Integral diagonal and the missing weight-one identification |
| 4.6 | MotivicEtaleKTheory §2.3 | yes | yes | Full-support rational comparison |
| 4.6 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8 | yes | yes | Same units complex, cycles and maps |
| 4.6 | SchemeKTheoryOperations §§6.8, 6.11 | yes | yes in the regular scope | Adams operations and codimension-one Gysin weight shift |
| 5.7 | SchemeKTheoryOperations §2.7 | yes | yes | Continuity along qcqs inverse limits with affine transitions |
| 5.7 | KTheoryFiniteLocalFields §§1.6, 3.0, 3.0a–3.0b, 5.17, 6.10 | yes | yes | Finite-field coefficients, shared comparisons and weight one |
| 5.7 | SchemeKTheoryOperations §§4.5, 6.9 | yes | inherited comparison request remains | C01 |
| 5.7 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8 | yes | yes | Suslin weight one and the shared Bloch complexes |
| 5.7 | EtaleDualityAndPerverseSheaves §0.3 | yes | yes | Curve trace with prime-to-characteristic coefficients |
| 5.7 | StableHomotopyKTheory §§7.4, 7.8 | yes | yes | Finite and divisible coefficient exact sequences |
| 5.9 | KTheoryFiniteLocalFields §§3.0, 3.0a–3.0b, 5.17, 6.10 | yes | yes | Same comparisons, field naturality and colimits |
| 5.9 | SchemeKTheoryOperations §§4.5, 6.9 | yes | inherited comparison request remains | C01 |
| 5.9 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8 | yes | yes | Shared complexes and maps |
| 5.9 | StableHomotopyKTheory §§7.4, 7.8 | yes | yes | Bockstein and divisible coefficient sequence |
| Ownership and supplier contracts | KTheoryFiniteLocalFields §§3.0, 3.0a–3.0b, 5.17, 6.10 | yes | yes | §6.10 explicitly requires the units identification on smooth schemes over every field |
| MotivesAndAlgebraicCycles contract | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8, 4.17 | yes | yes | Norm-compatible Suslin weight one; general perfect-field comparison stays separate |
| Ownership and KTheoryFiniteLocalFields contract | NormResidueIsomorphism §§7.3–7.4 | yes | yes, through §3.0b's comparison | No new supplier introduced in this round |

- Source evidence: weibel VI.4.1–4.3.1, pp.480–482; VI.4.7, p.485; VI.6.3–6.4, pp.503–504; VI.6.7, p.505. Changed supplier references checked in the 23 rows above; the other seeded targets were not re-reviewed.
- Field-limit argument: the natural diagonal isomorphisms identify the canonical colimit maps with the Milnor colimit of KTheoryFiniteLocalFields §3.0; quotient by p^ν commutes with that colimit. Its §3.0a and MotivesAndAlgebraicCycles §4.4 both identify degree-one transfer with the field norm.
- Fingerprints: all 21 affected Layer 4–5 units compared with main; no hypothesis, conclusion or required result changes. The record's stale digest is C02.
- Automatic gate: every check passed, including the targeted build, dependency, section and supplier-gap checks; two gaps are inherited. Independent reruns returned `depcheck: 67 roadmaps, 257 edges, 0 problem(s)` and `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllipticKTheory/Suggested.lean` succeeded with six `declaration uses sorry` warnings and no other warnings. All 14 declarations are unchanged; no new signature or padding probe was needed.
- Pull request text: the EllipticKTheory paragraph accurately describes revision of the existing roadmap, §§4.5, 4.6, 5.7, 5.9, both Dependencies blocks, ownership and contracts, including the two remaining requests. No headline, section number or Lean declaration is removed; no additional description correction is required.
- Scope of files: the diff outside the named roadmap folders and fingerprint record is empty; `core = true` is present. No overlapping revision, dropped cited id or second copy was reported for this folder.
- Filed text: none found.

Overlap check: read KTheoryFiniteLocalFields, SchemeKTheoryOperations, ArithmeticKTheory, K2SymbolsBrauer, MotivesAndAlgebraicCycles, MotivicEtaleKTheory, K3BlochGroups and NormResidueIsomorphism at the relevant scopes and supplier sections. For the changed objects, K2SymbolsBrauer §10.25 owns Milnor colimits; KTheoryFiniteLocalFields §§3.0a, 5.17, 6.10 own the Bloch diagonal, characteristic-p and weight-one comparisons; MotivesAndAlgebraicCycles §4.4 owns Suslin weight one. EllipticKTheory imports these results. The remaining ownership audit stands as in `ef89d56`.

Source independence: changed passages only; five edited prose passages compared with one published source (weibel) and the cited supplier passages, with no copied expression found. Largest share remains weibel, 64 source mentions in the previous audit. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layer 5 is Harder's theorem (Invent. Math. 1977) and the finite-field K-groups of Weibel's K-book VI.6.4–6.7. Layers 6–7 build the integral K₂ classes of Bloch (ICM 1978) used in Dokchitser–de Jeu–Zagier's tests of Beilinson's conjecture (2006) and in Dummigan–Golyshev–de Jeu–Kerr on the 2-part of Bloch–Kato (2026). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Weibel's K-book (AMS GSM 145, 2013, as recorded), Harder, Invent. Math. 42 (1977), and Bass–Milnor–Serre, Publ. IHÉS 33 (1967); the last two were verified from their GDZ and Numdam records. No cited author is the pull request's author.

## Not verifiable

- bloch and young remain settled as waived; geisser-levine and grayson remain settled as uncertified. No new source request.

## Source issues

- **Misprint** in weibel at proof of Theorem VI.6.4, printed p.504: the source says the splitting e-invariant starts on the arithmetic curve; it should be `K₂ᵢ(X̄;ℚ_ℓ/ℤ_ℓ)`, the geometric coefficient group; affects the proof.

## For the human reviewers

- none
