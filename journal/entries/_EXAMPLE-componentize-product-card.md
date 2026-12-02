---
date: 2026-11-20
task: Componentize the product card
kind: componentize
status: done
---

(Example entry showing the expected level of detail. Delete it once you have a real one.)

## Request
"Pull the product card out of ProductList.tsx into its own component. Keep the styling as is, I don't want a visual change."
Follow-up during the task: "Add a story for it while you're there."

## Discussion and decisions
- Proposed `src/components/ProductCard.tsx` as a single file; user preferred a folder per component so tests and stories sit next to it → `src/components/ProductCard/`.
- Asked whether price formatting should move into the component; user said no, keep it a presentational component and pass the formatted string in.
- Rejected CSS-in-JS; the project uses CSS modules.

## Actions taken
- Files created: `src/components/ProductCard/ProductCard.tsx`, `ProductCard.module.css`, `ProductCard.stories.tsx`, `index.ts`
- Files changed: `src/pages/ProductList.tsx` (replaced inline markup with `<ProductCard …/>`), `src/components/index.ts` (added export)
- Commands run: `npm run lint` (clean), `npm test` (41 passing), `npm run storybook` (story renders)

## The pattern (reusable)
1. Create `src/components/<Name>/` containing `<Name>.tsx`, `<Name>.module.css`, `<Name>.stories.tsx`, `index.ts` (re-export default).
2. Define `interface <Name>Props` at the top of the component file; every value the markup needs is a prop. No data fetching or formatting inside.
3. Move the exact class rules from the parent stylesheet into the module; rename classes to camelCase; leave the parent's layout rules behind.
4. Replace the original markup in the parent with the component; pass props explicitly (no spreading objects).
5. Add the export to `src/components/index.ts`.
6. Write one default story plus one per visual variant.
7. Run lint, tests, and storybook before finishing.
Conventions: PascalCase folder and file names; props interface exported; no `any`.

## Follow-ups / open questions
- Hover state is duplicated in two modules now; consider a shared token.
