# Git Workflow and Merge Conflict Resolution

## Branching Strategy
The project uses separate Git branches for feature development. Changes are developed independently and merged into the main branch through pull requests.

## Feature Branches
Two feature branches were created:
- feature/health-check-details
- feature/monitoring-summary

Both feature branches were merged into main through GitHub pull requests.

## Merge Conflict Demonstration
A deliberate merge conflict was created in README.md.

1. A different version of the Project Overview paragraph was committed on feature/conflict-demo.
2. Another version of the same paragraph was committed on main.
3. The main branch was merged into feature/conflict-demo.
4. Git detected a content conflict because both branches modified the same paragraph.
5. The conflict markers were removed and the paragraph was replaced with a combined description.
6. The resolved file was staged and committed.

## Resolution
The conflict was resolved successfully using Nano and Git commands:
- git merge main
- git add README.md
- git commit -m "Resolve README merge conflict"

The final README contains one clean Project Overview paragraph without conflict markers.
