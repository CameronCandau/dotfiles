let
  colors = {
    base = "#1e1e2e";
    surface0 = "#313244";
    surface1 = "#45475a";
    surface2 = "#585b70";
    text = "#cdd6f4";
  };
in {
  settings = {
    "browser.startup.homepage" = "about:blank";
    "browser.newtabpage.enabled" = false;
    "browser.sessionstore.resume_from_crash" = false;
    "browser.shell.checkDefaultBrowser" = false;
    "mousewheel.default.delta_multiplier_x" = 180;
    "mousewheel.default.delta_multiplier_y" = 180;
    "layout.css.prefers-color-scheme.content-override" = 0;
    "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
    "svg.context-properties.content.enabled" = true;
    "userChrome.theme-material" = true;
    "browser.profiles.enabled" = false;
    "browser.profiles.created" = false;
  };

  userChrome = ''
    :root {
      color-scheme: dark !important;
      --lwt-accent-color: ${colors.base} !important;
      --lwt-text-color: ${colors.text} !important;
      --toolbar-bgcolor: ${colors.base} !important;
      --toolbar-color: ${colors.text} !important;
      --lwt-toolbar-field-background-color: ${colors.surface0} !important;
      --lwt-toolbar-field-color: ${colors.text} !important;
      --lwt-toolbar-field-border-color: ${colors.surface1} !important;
      --tab-selected-bgcolor: ${colors.surface0} !important;
      --tab-selected-textcolor: ${colors.text} !important;
      --chrome-content-separator-color: ${colors.surface2} !important;
      --toolbarbutton-icon-fill: ${colors.text} !important;
      --toolbarbutton-hover-background: color-mix(in srgb, ${colors.text} 8%, transparent) !important;
      --toolbarbutton-active-background: color-mix(in srgb, ${colors.text} 12%, transparent) !important;
    }
    #navigator-toolbox, #TabsToolbar, #nav-bar, #PersonalToolbar, #sidebar-box {
      background: ${colors.base} !important;
      color: ${colors.text} !important;
    }
    #urlbar, #searchbar {
      background-color: ${colors.surface0} !important;
      color: ${colors.text} !important;
    }
  '';

  userContent = ''
    @-moz-document url("about:blank"), url("about:newtab"), url("about:home") {
      :root, html, body, .activity-stream, .outer-wrapper, .search-wrapper,
      .search-inner-wrapper, .logo-and-wordmark {
        color-scheme: dark !important;
        background-color: ${colors.base} !important;
        color: ${colors.text} !important;
      }
    }
  '';

  search = {
    default = "ddg";
    force = true;
  };
}
