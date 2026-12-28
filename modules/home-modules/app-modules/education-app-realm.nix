{...}: {
  flake.homeModules = {
    "education-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # Classroom & Interactive Teaching
        xournalpp # Hand-written notes & PDF annotation
        rnote # Vector drawing for sketching & hand-writing
        kdePackages.kdeconnect-kde # Device integration & screen control
        qalculate-qt
        komikku

        # Mathematics
        geogebra6 # Interactive geometry & algebra
        #     sagemath                # Open-source mathematics system
        maxima # Computer algebra system
        octaveFull # Scientific programming language (MATLAB alt)

        # Physics & Chemistry
        #     step                    # Interactive physical simulator
        /*
          openmodelica            # Physical modeling & simulation
        avogadro                # Molecular editor & visualizer
        jmol                    # Molecular viewer
        bkchem
        */
        # Chemical structures editor
        thunderbird
        /*
          # Electronics
        kicad                   # Electronic design automation (EDA)
        fritzing                # Electronic schematic & PCB layout
        qucs-s                  # Circuit simulator

        # Staff & School Administration
                     # Email & Calendar client
        simple-scan             # Document scanner
        paperwork               # Personal document manager & OCR
        gnucash
        */
        # Accounting software
      ];
    };
  };
}
