# ABB RobotStudio Pick-and-Place Simulation

This recording shows an ABB robot transferring two parts in RobotStudio. It moves part B from B1 to B2, then moves part A from A1 to A2. It returns part A first and then part B.

## Demo

[View or download the muted demo video (MP4, 51 seconds)](media/robotstudio-demo.mp4)

## RAPID files

- Complete RAPID module reconstructed from the recording, including `main()`, motion targets `p10` through `p100`, and the pick-and-place loop. [Module1.mod](Module1.mod)
- Transcription of the code visible in the recording, with on-screen line numbers and gaps marked. [Module1-main-transcript.txt](Module1-main-transcript.txt)

The module assumes a floor-mounted IRB 1600-6/1.2 with `tool0` and `wobj0`. The target positions, orientations, and speeds were recreated for this simulation. The module passed the RobotStudio 6.08 editor's syntax check, and the targets were checked for reachability against an offline kinematic model. A full run on a RobotStudio virtual controller is still unverified.

## Run in RobotStudio

1. Create an IRB 1600-6/1.2 virtual controller using RobotWare 6.
2. Load `Module1.mod` into `T_ROB1`. Set the program pointer to `main` and start the simulation.
3. To animate the parts, place part B at B1 (`p10`) and part A at A1 (`p60`). Connect `v_do0` and `v_do1` to the corresponding Smart Components that attach and release the parts.

Without those virtual outputs configured, the program exposes the grip states through `gripBState` and `gripAState` in RAPID.
