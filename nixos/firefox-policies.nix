{...}: {
  programs.firefox = {
    enable = true;
    policies = {
      Homepage = {
        URL = "about:blank";
        Locked = true;
        StartPage = "homepage-locked";
      };
      NewTabPage = false;
      FirefoxHome = {
        Search = false;
        TopSites = false;
        Highlights = false;
        Pocket = false;
        Stories = false;
        SponsoredTopSites = false;
        SponsoredPocket = false;
        SponsoredStories = false;
        Snippets = false;
        Locked = true;
      };
      SearchEngines = {
        Default = "ddg";
        PreventInstalls = true;
      };
      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
      };
      CrashReportsSubmit.ForceAutoSubmit = false;
      AIChatbot = {
        Providers.BuiltIn = {
          "Anthropic Claude" = false;
          ChatGPT = false;
          Copilot = false;
          "Google Gemini" = false;
          HuggingChat = false;
          "Le Chat Mistral" = false;
          localhost = false;
        };
        Prompts = {
          Enabled = false;
          BuiltIn = {
            Summarize = false;
            Explain = false;
            Quiz = false;
            Proofread = false;
          };
        };
      };
      AIControls = {
        Default = {
          Value = "blocked";
          Locked = true;
        };
        Translations = {
          Value = "blocked";
          Locked = true;
        };
        PDFAltText = {
          Value = "blocked";
          Locked = true;
        };
        SmartTabGroups = {
          Value = "blocked";
          Locked = true;
        };
        LinkPreviewKeyPoints = {
          Value = "blocked";
          Locked = true;
        };
        SidebarChatbot = {
          Value = "blocked";
          Locked = true;
        };
        SmartWindow = {
          Value = "blocked";
          Locked = true;
        };
      };
      GenerativeAI = {
        Enabled = false;
        Chatbot = false;
        LinkPreviews = false;
        TabGroups = false;
        Locked = true;
      };
      OverrideFirstRunPage = "";
      OverridePostUpdatePage = "";
      NoDefaultBookmarks = true;
      DisplayBookmarksToolbar = "always";
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisableFirefoxScreenshots = true;
      DisableFeedbackCommands = true;
      DisablePocket = true;
      DisablePasswordReveal = true;
      PasswordManagerEnabled = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      OfferToSaveLogins = false;
      SearchSuggestEnabled = false;
      NetworkPrediction = false;
      TranslateEnabled = false;
      VisualSearchEnabled = false;
      IPProtectionAvailable = false;
      DisableAccounts = true;
      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        UrlbarInterventions = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
        FirefoxLabs = false;
        Locked = true;
      };
    };
  };
}
