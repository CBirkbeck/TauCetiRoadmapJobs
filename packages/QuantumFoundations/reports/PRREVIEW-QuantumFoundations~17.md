# Review of QuantumFoundations (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the accepted review of `70f8b4d`, and the current title and description accurately cover its three citation edits against the base. There are no findings, small corrections or format notes. Fingerprint classifications could not be verified because the head conflicts with the merge branch; no new question requires a human decision.

## Previous findings

- None: the review of `70f8b4d` had no findings or outstanding corrections. Its earlier citation repair remains present: §9.1 names M3.1 for the covered-circle convention and M3.2 for the localized decomposition.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §9.8 mass-cocycle comparison citing NoncompactQuantumSymmetry M3.3 | R₂=I, v₂=(2,0,0), a₁=(3,0,0), t₁=σ₁=5; identity controls | τ(g₂,g₁)=6+10=16; c_f(g₂,g₁)=−6−10=−16=−τ. Either identity argument gives 0 on both sides. | Sign and argument order agree | None |

The rows for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | NoncompactQuantumSymmetry M3.1 | yes, README lines 2037–2055 | yes: covering-circle angle and central character | Same pull request; citation remains repaired |
| §9.1 | NoncompactQuantumSymmetry M3.2 | yes, README lines 2057–2073 | yes: localized model, radial measure and little-group characters | Same pull request |
| §9.8 | NoncompactQuantumSymmetry M3.3 | yes, README lines 2075–2099 | yes: Galilei law, mass cocycle and extension sign | Same pull request |

- Diff verified: 0 changed folder lines since `70f8b4d`; against the merge base, only three README citation lines change, with no heading, target, source or Lean declaration added or removed. Pins are unchanged.
- Previous findings: 0 outstanding; supplier citations reopened: 3. No seeded-source target has changed, so 0 source locators or library declarations required a fresh audit.
- PR text: “In the other changed READMEs only citations change, or names and numbers that belong to one” describes this folder exactly; “NoncompactQuantumSymmetry: 6 → 5 (M3.1–M3.5)” matches the supplier headings. No omitted change or contradiction found.
- Outside-folder comparison: all changes against the merge base belong to the expressly listed roadmap folders or the PR's fingerprint-change record; main's intervening changes are not attributed to this PR.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; no failed check was set aside. Fresh dependency check: `depcheck: 170 roadmaps, 1176 edges, 0 problem(s)`.
- Fresh section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Fresh `lake env lean` elaboration: exit 0, six `declaration uses sorry` warnings only. The unchanged nine declarations and pins did not require repeating the earlier binder or one-tactic probes.
- Filed text: none found.

Overlap check: the ownership audit of UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory and QuantumHarmonicOscillator stands as in `70f8b4d`; no new construction or ownership change occurs. NoncompactQuantumSymmetry M3.1–M3.3 were reread and remain the owners of the three cited constructions.

Source independence: changed passages only; 0 passages changed since `70f8b4d`, 0 source comparisons needed. No layer was added, removed or reordered, so the previous arrangement assessment stands.

Research link: the end theorems are the Hilbertization and state-space characterizations of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983) and Connes (1974), and the ray-symmetry theorems of Uhlhorn (1963) and Gehér; rests on the README's summary and References.

Scope: mainstream mathematics — this revision only corrects supplier citations in §§9.1 and 9.8; it adds no section, target, source or personal mathematics. The scope test for a correction therefore passes without reopening the established roadmap.

## Not verifiable

- Fingerprint classifications: no merge-based report could be made because this head conflicts with the branch it merges into; the record's kinds were not inferred.
- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015 and Gudder–Boyce 1970 remain uncertified; no changed passage requires reopening them.
- Description-wide section counts and classifications concern the other folder reviews and were not reproduced here.

## Source issues

- none

## For the human reviewers

- none
