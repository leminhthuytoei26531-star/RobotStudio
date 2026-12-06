MODULE Module1
    ! Reconstructed from the System1600 screen recording.
    ! Simulation only. All Cartesian targets and speeds are reconstructed.
    ! IRB 1600-6/1.2, floor-mounted, tool0 and wobj0. Targets are in millimetres.
    ! Start with block B at B1 and block A at A1.

    LOCAL CONST jointtarget homePosition :=
        [[0,0,0,0,90,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    LOCAL CONST robtarget p10 :=
        [[630,-220,320],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! B1
    LOCAL CONST robtarget p20 :=
        [[630,-220,470],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! B1 approach
    LOCAL CONST robtarget p30 :=
        [[630,400,470],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! B2 approach
    LOCAL CONST robtarget p40 :=
        [[630,400,320],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! B2
    LOCAL CONST robtarget p50 :=
        [[630,-400,470],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! A1 approach
    LOCAL CONST robtarget p60 :=
        [[630,-400,320],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! A1
    LOCAL CONST robtarget p70 :=
        [[630,-400,470],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! A1 retreat
    LOCAL CONST robtarget p80 :=
        [[630,220,470],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! A2 approach
    LOCAL CONST robtarget p90 :=
        [[630,220,320],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! A2
    LOCAL CONST robtarget p100 :=
        [[630,220,560],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]]; ! Wait above A2

    ! Watch these values in RAPID to see the simulated grip states (0/1).
    PERS num gripBState := 0;
    PERS num gripAState := 0;

    LOCAL VAR signaldo gripBOutput;
    LOCAL VAR signaldo gripAOutput;
    LOCAL VAR bool hasGripBOutput := FALSE;
    LOCAL VAR bool hasGripAOutput := FALSE;

    PROC main()
        IF RobOS() THEN
            TPWrite "Run this module on a RobotStudio virtual controller.";
            RETURN;
        ENDIF

        ! If configured, the station outputs can drive the block attachments.
        hasGripBOutput := BindOutput("v_do0",gripBOutput);
        hasGripAOutput := BindOutput("v_do1",gripAOutput);
        SetGripB 0;
        SetGripA 0;

        ! Use the nearest arm configuration for reconstructed targets.
        ConfJ \Off;
        ConfL \Off;
        MoveAbsJ homePosition,v200,fine,tool0;

        WHILE TRUE DO
            ! B1 to B2.
            MoveJ p20,v200,fine,tool0;
            MoveL p10,v80,fine,tool0;
            SetGripB 1;
            WaitTime 0.2;
            MoveL p20,v80,z1,tool0;
            MoveJ p30,v200,z1,tool0;
            MoveL p40,v80,fine,tool0;
            SetGripB 0;
            WaitTime 0.2;
            MoveL p30,v80,z1,tool0;

            ! A1 to A2.
            MoveJ p50,v200,z1,tool0;
            MoveL p60,v80,fine,tool0;
            SetGripA 1;
            WaitTime 0.2;
            MoveL p70,v80,z1,tool0;
            MoveJ p80,v200,z1,tool0;
            MoveL p90,v80,fine,tool0;
            SetGripA 0;
            WaitTime 0.2;
            MoveL p100,v200,fine,tool0;

            ! A2 back to A1.
            MoveL p90,v80,fine,tool0;
            SetGripA 1;
            WaitTime 0.2;
            MoveL p80,v80,z1,tool0;
            MoveL p70,v200,z1,tool0;
            MoveL p60,v80,fine,tool0;
            SetGripA 0;
            WaitTime 0.2;
            MoveL p50,v80,z1,tool0;

            ! B2 back to B1.
            MoveJ p30,v200,z1,tool0;
            MoveL p40,v80,fine,tool0;
            SetGripB 1;
            WaitTime 0.2;
            MoveL p30,v80,z1,tool0;
            MoveL p20,v200,z1,tool0;
            MoveL p10,v80,fine,tool0;
            SetGripB 0;
            WaitTime 0.2;
            MoveL p20,v80,fine,tool0;

            MoveAbsJ homePosition,v200,fine,tool0;
            WaitTime 1;
        ENDWHILE
    ENDPROC

    LOCAL FUNC bool BindOutput(string signalName,VAR signaldo output)
        AliasIO signalName,output;
        RETURN TRUE;
    ERROR
        IF ERRNO = ERR_ALIASIO_DEF THEN
            RETURN FALSE;
        ENDIF
        RAISE;
    ENDFUNC

    LOCAL PROC SetGripB(num value)
        IF hasGripBOutput THEN
            SetDO gripBOutput,value;
        ENDIF
        gripBState := value;
    ENDPROC

    LOCAL PROC SetGripA(num value)
        IF hasGripAOutput THEN
            SetDO gripAOutput,value;
        ENDIF
        gripAState := value;
    ENDPROC
ENDMODULE
