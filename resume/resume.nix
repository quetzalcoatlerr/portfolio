{
  "$schema" = "https://raw.githubusercontent.com/jsonresume/resume-schema/v1.0.0/schema.json";

  basics = {
    name = "Fiodar Manko";
    label = "Nix & NixOS Platform Engineer";
    image = "";
    email = "hi@quetzalcoatlerr.net";
    phone = "+421 944 216 258";
    url = "https://quetzalcoatlerr.net";
    summary = "";
    
    location = {
      address = "Devätinova 31";
      postalCode = "821 06";
      city = "Bratislava";
      countryCode = "SK";
      region = "Bratislava Self-governing District";
    };
    
    profiles = [
      {
        network = "Instagram";
        username = "cassovarka";
        url = "https://www.instagram.com/cassovarka";
      }
      {
        network = "LinkedIn";
        username = "Fiodar Manko";
        url = "https://www.linkedin.com/in/fiodar-manko-5b78723a4";
      }
      {
        network = "GitHub";
        username = "quetzalcoatlerr";
        url = "https://github.com/quetzalcoatlerr";
      }
      {
        network = "Sifa ID";
        username = "quetzalcoatlerr.net";
        url = "https://sifa.id/p/quetzalcoatlerr.net";
      }
    ];
  };

  education = [
    {
      institution = "Technical University of Košice";
      url = "https://tuke.sk/";
      area = "Mechanical engineering";
      studyType = "Bachelor";
      startDate = "2024-09-24";
      endDate = "2025-07-04";
      score = "1.7";
      courses = [
        "PMS_BD_PrM - Mechatronical assembly prototyping"
        "Stat_BD - Statics"
        "SaVM_BD - Materials Structure and Properties"
      ];
    }
    {
      institution = "Slovak University of Technology";
      url = "https://stuba.sk/";
      area = "Applied mathematics";
      studyType = "Bachelor";
      startDate = "2025-09-16";
      endDate = "2028-07-04";
      score = "2.1";
      courses = [
        "B1-PJC - Programming in C"
        "B1-SPR - Advanced C Programming"
        "B1-OOP - Object-Oriented Programming"
        "B1-OS - Operating Systems"
        "B1-O - Optimization"
        "BV1-TH - Games Theory"
      ];
    }
  ];

  skills = [
    {
      name = "Infrastructure-as-Code";
      level = "Advanced";
      keywords = [
        "NixOS"
        "Flake Parts"
        "Terraform"
      ];
    }
    {
      name = "Software Engineering";
      level = "Intermediate";
      keywords = [
        "C/C++"
        "Make"
        "Haskell"
        "Cabal"
        "Nix"
      ];
    }
    {
      name = "Data Engineering";
      level = "Beginner";
      keywords = [
        "Clojure"
        "Leiningen"
        "Babashka"
      ];
    }
  ];

  languages = [
    {
      language = "English";
      fluency = "Fluent";
    }
    {
      language = "Russian";
      fluency = "Native speaker";
    }
    {
      language = "Slovak";
      fluency = "Fluent";
    }
    {
      language = "Polish";
      fluency = "Intermediate";
    }
  ];

  interests = [
    {
      name = "PL and Compiler Design";
      keywords = [
        "Types"
        "Type systems"
        "Backus-Naur form"
        "Compilers"
        "Semantical analysis"
        "eDSL"
      ];
    }
    {
      name = "Urban planning";
      keywords = [
        "Architecture"
        "Brutalism"
        "Public transport"
      ];
    }
  ];

  # references = [
  #   {
  #     name = "";
  #     reference = "";
  #   }
  # ];

  projects = [
    {
      name = "Portfolio website with Nix Flakes";
      description = "Deployment of my personal website to Cloudflare Pages with nix flake & GitHub Actions CI/CD";
      highlights = [
        "Flake Parts modularity"
        "Same packages across development and CI/CD"
      ];
      keywords = [
        "Cloudflare"
        "GitHub Actions"
        "Nix Flakes"
        "Flake Parts"
        "Portfolio"
      ];
      startDate = "2026-12-01";
      endDate = "2026-12-12";
      url = "https://quetzalcoatlerr.net";
      roles = [
        "Designer"
        "Platform engineer"
      ];
      entity = "Self-employed";
      type = "website";
    }
  ];

  meta = {
    canonical = "https://raw.githubusercontent.com/jsonresume/resume-schema/master/schema.json";
    version = "v1.0.0";
    lastModified = "2026-12-05";
    # see themes here: https://jsonresume.org/themes/
    theme = "papirus";
  };
}
