{
  flake.modules.darwin.systemPreferences = {
    system.defaults = {

      dock = {
        autohide = true;
        orientation = "right";
        tilesize = 54;
        largesize = 60;

        show-recents = false;
        minimize-to-application = true;
        mru-spaces = false;
        expose-group-apps = false;
      };

      finder = {
        AppleShowAllFiles = true;
        AppleShowAllExtensions = true;

        FXDefaultSearchScope = "SCcf";
        FXPreferredViewStyle = "Nlsv";

        ShowPathbar = true;
        ShowStatusBar = true;

        # External/removable drives on Desktop
        ShowExternalHardDrivesOnDesktop = true;
        ShowRemovableMediaOnDesktop = true;

        # Don't show internal hard drive
        ShowHardDrivesOnDesktop = false;
      };

      NSGlobalDomain = {

        # 12-hour clock
        AppleICUForce24HourTime = false;

        # Key behavior
        ApplePressAndHoldEnabled = false;

        # Finder/file extensions
        AppleShowAllExtensions = true;

        # Don't automatically capitalize
        NSAutomaticCapitalizationEnabled = false;

        # Don't add periods after double-space
        NSAutomaticPeriodSubstitutionEnabled = false;

        # Natural scrolling
        "com.apple.swipescrolldirection" = true;

        # Trackpad
        "com.apple.trackpad.forceClick" = false;
        "com.apple.trackpad.scaling" = 2.5;
      };

      screencapture = {
        location = "~/Downloads";
        show-thumbnail = false;
        type = "png";
        include-date = true;
        disable-shadow = true;
        target = "file";
      };

      trackpad = {
        Clicking = true;
        TrackpadRightClick = true;
        TrackpadThreeFingerDrag = false;

        TrackpadPinch = true;
        TrackpadRotate = true;
        TrackpadMomentumScroll = true;
      };

      # FIXME: Not working for some reason
      CustomUserPreferences = {
        "com.apple.SoftwareUpdate" = {
          # silences minor update notifications
          UserNotificationDate = "2030-01-01 00:00:00 +0000";

          # silences major os upgrade notifications
          MajorOSUserNotificationDate = "2030-01-01 00:00:00 +0000";
        };
      };
    };
  };
}
