# Review of SieveMethodsAndPrimePatterns (pull request #7214 at e93baed)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f50dae0`. The change is one paragraph of two sentences in §2.4; it was checked against the two sections of PrimeDetectingSieves it cites, against every place in this README that could state either identity, and for the direction of supply. The paragraph is true: this README states neither Heath-Brown's nor Buchstab's identity, PrimeDetectingSieves states them at this head in §0.3 and §0.2 in the order the sentence gives, and the sentence creates no supplier edge back to PrimeDetectingSieves, which takes §1.2 from here. Accepted with no findings and two format notes, neither blocking; one question on two sources in untouched text is carried over for the human reviewers.

## N01 — Scope and ownership does not say where the two identities live
The section Scope and ownership (line 4168) says this roadmap "also owns Vaughan's identity" and does not name PrimeDetectingSieves, so a reader who looks up ownership there does not learn what line 1927 says. One clause there would do, for example "Heath-Brown's identity and Buchstab's identity for sifted sums belong to PrimeDetectingSieves §§0.3 and 0.2"; the sentence in §2.4 can stay.

## N02 — Downstream consumers does not list PrimeDetectingSieves
PrimeDetectingSieves, added by this pull request, takes Brun's fundamental estimate of §1.2 in its §§1.4 and 3.2 and lists it among its supplier contracts. A bullet "PrimeDetectingSieves: Brun's fundamental estimate (§1.2)" under Downstream consumers (lines 4008–4020) would record it.

## Verified sound

Previous findings: the previous review, of this same head, had none; its two format notes stand as N01 and N02 (the head has not changed).

**Adversarial table** (the diff changes no statement; the rows are the identity the new sentence says §2.4 states, the two statements it cites, and its claim that neither is restated).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.4 Vaughan's identity with boundary term (line 1996) | every 0≤U,V≤7, 1≤n≤199, including U=0, V=0, n≤V | 12 736 triples, 0 failures at 10⁻⁹; for n≤V the boundary term carries Λ(n) | holds |
| PrimeDetectingSieves §0.3 Heath-Brown's identity, for Λ and for μ | every 1≤K≤4, 1≤z≤7, 1≤n≤min(z^K,400); z=1, K=1 | 2 506 cases, 0 failures for Λ and μ; (K,z,n)=(2,2,4): 2 log 2 − log 2 = log 2 = Λ(4) | holds; an identity for Λ, as the sentence frames it |
| PrimeDetectingSieves §0.2 Buchstab's identity | w=1_[1,30], d=1, z₁=2, z₂=6; 300 random real weights, X≤120, d≤5, real and integer z₁≤z₂ (z₁=z₂ included) | 8 = 30 − 15 − 5 − 2; 300 cases, 0 failures with roughness "no prime factor < z" | holds in its convention p ≥ z |
| "are not restated here" | README searched for "Buchstab" and "Heath-Brown's identity" in any case | 1 line each, both line 1927 itself; §5.2 states its sieve without naming or stating Buchstab's identity | true |

**Citations of the changed section**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4, paragraph at line 1927 | PrimeDetectingSieves §0.3 | yes, at this head (`TauCetiRoadmap/PrimeDetectingSieves/README.md`, heading "0.3 Heath-Brown's identity") | yes: Heath-Brown's identity for Λ, with the companion for μ | a pointer, not a need: no statement of §2.4 uses it |
| §2.4, paragraph at line 1927 | PrimeDetectingSieves §0.2 | yes, at this head (heading "0.2 Buchstab's identity") | yes: the one-step and iterated identity for S(w; d, z) | a pointer, not a need |

- The change: one paragraph after the opening paragraph of §2.4; no heading, layer, item, Check or Lean declaration added, removed or renumbered; the six layers of the README at the merge base stand under their ids and titles.
- Dependency check: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`. PrimeDetectingSieves cites this roadmap's §1.2 on four needs and dependency lines; the new sentence is on no `*Needs:*` line and adds no edge back.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean` gives 43 `declaration uses sorry` warnings and nothing else; the file is unchanged since the merge base.
- Automatic checks on this head: all passed; the bare `import Mathlib` note is form and is not raised.
- Ownership, by object, over main and the open heads: Heath-Brown's identity and Buchstab's identity are stated only in PrimeDetectingSieves. ExplicitCharacterSumsAndSieves on main (README line 1605) names Buchstab's identity only in describing an outside development whose material it leaves to this roadmap's §5.2. The pinned Mathlib and Tau Ceti declare neither identity (one hit for the names, a reference entry in `Mathlib/NumberTheory/SelbergSieve.lean`).
- Source text: KED-ANT-18 §18.2, display (18.2.1) (KED-ANT-18 line 515) opened; the new paragraph carries no locator and shares no wording with it.
- Pull request text: "adds one boundary paragraph to `SieveMethodsAndPrimePatterns`" and "§2.4 gains a paragraph saying that Heath-Brown's identity and Buchstab's identity for sifted sums are stated in `PrimeDetectingSieves` and not restated there" match the head; no supplier of this roadmap is added or dropped. This head merges cleanly with the present `main`.
- Seeded sample: none of the 15 sampled targets lies in the changed passage or is affected by it; none was read again. The downstream-use check belongs to full reviews.

Overlap check: read AnalyticNumberTheoryPartI, ExplicitCharacterSumsAndSieves, ProbabilisticAndMetricNumberTheory. Heath-Brown's identity and Buchstab's identity for sifted sums: owner PrimeDetectingSieves (§§0.3, 0.2), stated nowhere else. Vaughan's identity: owner this roadmap (§2.4). The three roadmaps read share none of these; no other open pull request changes this folder.

Source independence: changed passages only; 1 passage compared with 1 source (KED-ANT-18 §18.2), none shared; largest share MAYNARD-2015, 35 of 254 locators; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 3 is the Bombieri–Vinogradov theorem, Layer 4 Maynard's bounded gaps (Maynard 2015), Layer 5 Chen's theorem (Chen 1973), joint spins (Friedlander–Iwaniec–Mazur–Rubin 2013; Koymans–Milovic 2021) and affine saturation (Bourgain–Gamburd–Sarnak 2010). CircleMethodThreePrimes uses Vaughan's identity, PrimeDetectingSieves Brun's estimate. Rests on the README's summary and references and on MAYNARD-2015 §1.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources include Maynard, Annals of Mathematics 181 (2015), and Iwaniec, Acta Arithmetica 36 (1980); both venues were verified on the first page of the cached texts. Bombieri's large-sieve note (Acta Arithmetica 18, 1971) was verified the same way.

## Not verifiable

- DAVENPORT-51 and LANG-WEIL-54 (untouched text, lines 917, 3470, 3486): cited by locator, with no recorded copy; not requested again.
- Settled and cited by locator: FIMR-ERRATUM-2015, BGS-10, DFI-1997, SCHNEIDER-11 (uncertified); CHEN-73-CN, HR-SIEVE, HR-1974, RICHERT-1969, KM-16RANK-published, KM-KERNEL-PUBLISHED (waived).
- The source locators of PrimeDetectingSieves §§0.2–0.3 (Heath-Brown 1982, Lemma 1; Iwaniec–Kowalski, Proposition 13.3) belong to that roadmap's own review; the identities were checked here as mathematics only.

## Source issues

- none

## For the human reviewers

- **Licence** (untouched text, carried over): DAVENPORT-51 and LANG-WEIL-54 are cited by locator in `TauCetiRoadmap/SieveMethodsAndPrimePatterns/README.md` with no recorded legal copy. A ruling is pending: waive them, or name a legal copy.
