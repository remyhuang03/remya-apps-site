#import "/components.typ": *

#title[Calculator]

Press #kbd("Ctrl") + #kbd("5") or type `=` to open the calculator. Quick results also appear in the default *All* scope. Calculations run locally on your machine.

- Everyday math with completions and a history of past results.
- Values with units, and conversions between them.
- Chemistry calculations: molar mass and concentration conversions (provide a chemical formula or molar mass), for example:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Integers in different bases, bit widths and signedness.
- Inspect how a number is stored as FP32, FP16 or BF16.
- Time zone conversions.
- Currency exchange rates from the European Central Bank (fetched only on explicit refresh).

FP8 inspection and general calendar arithmetic remain deferred.
