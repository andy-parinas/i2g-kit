# <ID> <Title>
Module: <Module>   Rules: BR-<MOD>-n   Size: S | M   Depends on: <IDs or none>

As a <user> I want <behaviour> so that <outcome>.

context:
  - {{modules_dir}}/<Module>/SPEC.md            # which rules
  - {{modules_dir}}/<Other>/contract.md         # contract only
  - docs/adr/<nnnn-title>.md

do-not-touch:
  - {{modules_dir}}/<Other>/**

Acceptance: ./scenarios.feature
