# Review of CongruenceSpectralGap (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `70e094a`. The change makes the three small corrections of the previous review: §0.5a now takes c_N>0, the onto isometry and the component action from AutomorphicFormsOnReductiveGroups §4.7 instead of proving them again, the ownership list names §4.7, and the description states the merge order for the seven other pull requests that edit §2.0's *Needs:* line. It also moves one library file path to where the declaration is at the new pin. Each changed sentence agrees with §4.7 as it is at this head and with the pin. No finding; no small correction; one format note carried over. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 30 lines

§2.0 (lines 327 and 329), the AL.3.6.4/AL.3.3.9 contract paragraph (line 908), the Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 4.2a–4.2b and 5.3–5.5, three supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough, so the "line N" parts can go. None of the 12 changed lines adds one.

## Previous findings

- none: the previous report (of `70e094a`) had no finding (R). Its other remarks:
- C01 — repaired: "take c_N>0 and the onto isometry, restriction multiplied by sqrt(c_N), from §4.7"; both API bullets now open "By AutomorphicFormsOnReductiveGroups §4.7"; the contract paragraph no longer says 0.5a "fixes the scalar normalization".
- C02 — repaired: "and its §4.7 the principal-level comparison at K(N), N≥1" (Scope and ownership, line 830).
- C03 — repaired: the description now names #4172, #4186, #4189, #4349, #4355, #4396 and #4628 and says "Whichever of a pair merges second is rebased on the other and keeps both edits to each line."
- N01 and N02 — not repaired: the "line N" citations are unchanged; written again above as one format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.5a route: c_N and onto isometry taken from AFRG §4.7 `principalLevel_isometry` | N=1; N=2; N=3 | N=1: one component, ‖1‖²=c₁·π/3. N=2: (ℤ/2)ˣ trivial, area 6·π/3=2π, ‖1‖²=c₂·2π. N=3: two components of area 12·π/3=4π, ‖1‖²=c₃·8π | agrees with §4.7 and §0.1's Checks (π/3, 2π) | none |
| §0.5a measure: §4.7's dxdy/y² on Γ(N)\ℍ ↔ §0.1's μΓ(N) | N=2 (−1∈Γ(2)); N=3 (−1∉Γ(3)) | μΓ is dA pushed from a domain of the effective image: index 6 at N=2, 12 at N=3; same measure as dxdy/y² on the quotient | same measure, scalar c_N only | none |
| §0.5a bullet 3: R(k)P_a=P_(a·det(k)⁻¹)R(k), "by §4.7" ↔ `principalLevel_equivariant` | N=5, det k=2; N=3, k=diag(1,−1); det k=1 | N=5: indicator of component 1 ↦ component 1·2⁻¹=3, not 2. N=3: 2=2⁻¹ swaps 1 and 2. d=1: (Res R(k)φ)₁(z)=(Res φ)₁(γ⁻¹z) | agree | none |
| §0.5a bullet 2: onto "by §4.7", inverse fixed on the smooth compactly supported core | N=1 | §4.7: Res maps L²_N onto the sum, ‖φ‖²=c_NΣ‖(Res φ)_a‖², so √c_N·Res is unitary; a bounded inverse is fixed by a dense set | agree | none |
| Contract paragraph: 0.5a's remaining work | closed operator | §4.7: "Closures of the Casimir and their domains are not part of this section"; 0.5a keeps the measure match and domains via §0.2 | consistent, no overlap | none |
| `UpperHalfPlane.riemannianVolume_eq_volume` file path | pin f98bd9c | declared in `TauCeti/Analysis/Complex/UpperHalfPlane/Riemannian/Basic.lean`: `riemannianVolume 𝓘(ℝ, ℂ) ℍ = volume`; no `PoincareMetric.lean` at the pin | new path right | none |

The rows for the untouched statements stand as in the previous review, of `70e094a`.

- Change read: 12 lines of `TauCetiRoadmap/CongruenceSpectralGap/README.md` (5 passages: §0.5a route sentence, two API bullets, the AFRG ownership bullet, the Tau Ceti file path, the §4.7 contract sentence). `Suggested.lean` and every heading unchanged; no layer or item removed or retitled against the merge base.
- Supplier text re-read at this head: AutomorphicFormsOnReductiveGroups §4.7 in full; neither it nor AdelicAlgebraicGroups §5.2 is touched by the changes those two READMEs received since `70e094a` (all in other sections). AL.3.3.9 and AL.3.3.10 gained proof-source citations only (Tadić; Jacquet–Piatetski-Shapiro–Shalika); their statements are unchanged.
- Library at the pin (Tau Ceti f98bd9c, moved since `70e094a`): all 6 `TauCeti/…` and 18 `Mathlib/…` file paths the README names exist; `IsSelfAdjoint.isFormalAdjoint`, `LinearPMap.IsFormalAdjoint.im_inner_self_apply`, `TauCeti.PDE.energyFormH1L0`, `TauCeti.LSeries.wienerIkehara`, `TauCeti.primeCount_univ_isEquivalent_div_log` and `AnalyticLFunctionData` found in the files named.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks rerun at this head: every counter 0 except the count of files changed outside the folder (36, the pull request's own folders). Against the merge base the pull request changes 37 folders under `TauCetiRoadmap/` and nothing else.
- Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean` at the new pin: three `sorry` warnings only (lines 52, 63, 79).
- Declared contracts: only `gap:form-rayleigh-core` remains as a slug in the README (once), untouched.
- Seeded sample: of its targets only §0.5a lies in the change; its one source locator (lrs95 §1, pp.389–390) is untouched and uncertified (below). Pull request text: read against this head; the 12 lines change no section, supplier or declaration that it describes.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and MaassForms as in the previous review, and AutomorphicFormsOnReductiveGroups for the changed passages. The principal-level isometry, its constant c_N and its component action are owned by AutomorphicFormsOnReductiveGroups §4.7, and §0.5a now cites them; the measure match with §0.1 and the closed-operator domains are owned here. The three closest roadmaps own none of these.

Source independence: changed passages only, 5 compared; none cites a source text (they cite AutomorphicFormsOnReductiveGroups §4.7 and a library file), and their wording is not §4.7's. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): §0.5a's locator, §1, pp.389–390, for the classical/adelic eigenvalue dictionary; the sentence is untouched by this change.
- Of the seven pull requests the description now orders against this one, none was re-read at its head in this round; the conflict in §2.0's *Needs:* line is as the previous review found it at #4172 and #4628.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review counts, when the checks are rerun by hand, the 36 other roadmap folders this pull request changes as outside changes; each is one of the pull request's own roadmap folders, with a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link.
