enum ProjectCategory { all, mobileApp, web, automation, experiment }

class PortfolioLabels {
  const PortfolioLabels({
    this.viewProjects = '',
    this.contact = '',
    this.caseStatus = '',
    this.casePlatform = '',
    this.caseRole = '',
    this.caseProblem = '',
    this.caseAnalysis = '',
    this.caseDecision = '',
    this.caseImplementation = '',
    this.caseValidation = '',
    this.caseResult = '',
    this.projectRole = '',
    this.projectTech = '',
    this.githubLink = '',
    this.demoLink = '',
    this.storeLink = '',
    this.categoryAll = '',
    this.categoryMobileApp = '',
    this.categoryWeb = '',
    this.categoryAutomation = '',
    this.categoryExperiment = '',
    this.profilePlaceholder = '',
    this.projectPlaceholder = '',
    this.placeholderSuffix = '',
    this.noSections = '',
    this.noCapabilities = '',
    this.noProjects = '',
    this.noCategoryProjects = '',
  });

  final String viewProjects;
  final String contact;
  final String caseStatus;
  final String casePlatform;
  final String caseRole;
  final String caseProblem;
  final String caseAnalysis;
  final String caseDecision;
  final String caseImplementation;
  final String caseValidation;
  final String caseResult;
  final String projectRole;
  final String projectTech;
  final String githubLink;
  final String demoLink;
  final String storeLink;
  final String categoryAll;
  final String categoryMobileApp;
  final String categoryWeb;
  final String categoryAutomation;
  final String categoryExperiment;
  final String profilePlaceholder;
  final String projectPlaceholder;
  final String placeholderSuffix;
  final String noSections;
  final String noCapabilities;
  final String noProjects;
  final String noCategoryProjects;

  String categoryName(ProjectCategory category) => switch (category) {
    ProjectCategory.all => categoryAll,
    ProjectCategory.mobileApp => categoryMobileApp,
    ProjectCategory.web => categoryWeb,
    ProjectCategory.automation => categoryAutomation,
    ProjectCategory.experiment => categoryExperiment,
  };
}

enum PortfolioSection {
  intro,
  about,
  capabilities,
  caseStudies,
  projects,
  stack,
  contact,
}

class SectionIndexItem {
  const SectionIndexItem({required this.id, required this.label});

  final PortfolioSection id;
  final String label;
}

class MetaItem {
  const MetaItem({required this.label, required this.value});

  final String label;
  final String value;
}

class Capability {
  const Capability({
    required this.navLabel,
    required this.title,
    required this.description,
    required this.tools,
    required this.experiences,
  });

  final String navLabel;
  final String title;
  final String description;
  final List<String> tools;
  final List<String> experiences;
}

class CaseStudy {
  const CaseStudy({
    required this.number,
    required this.title,
    required this.summary,
    required this.status,
    required this.platform,
    required this.role,
    required this.problem,
    required this.analysis,
    required this.decision,
    required this.implementation,
    required this.validation,
    required this.result,
  });

  final String number;
  final String title;
  final String summary;
  final String status;
  final String platform;
  final String role;
  final String problem;
  final String analysis;
  final String decision;
  final String implementation;
  final String validation;
  final String result;
}

class ProjectItem {
  const ProjectItem({
    required this.id,
    required this.title,
    this.image = '',
    required this.subtitle,
    required this.category,
    required this.year,
    required this.status,
    required this.description,
    required this.role,
    required this.techStack,
    required this.highlights,
    required this.githubUrl,
    required this.demoUrl,
    required this.storeUrl,
  });

  final String id;
  final String title;
  final String image;
  final String subtitle;
  final ProjectCategory category;
  final String year;
  final String status;
  final String description;
  final String role;
  final List<String> techStack;
  final List<String> highlights;
  final String githubUrl;
  final String demoUrl;
  final String storeUrl;
}

class TechStackGroup {
  const TechStackGroup({required this.title, required this.items});

  final String title;
  final List<String> items;
}

class ContactItem {
  const ContactItem({required this.label, required this.value});

  final String label;
  final String value;
}

class PortfolioData {
  const PortfolioData({
    this.labels = const PortfolioLabels(),
    this.siteTitle = '',
    this.name = '',
    this.profileImage = '',
    this.role = '',
    this.tagline = '',
    this.heroDescription = '',
    this.introMeta = const [],
    this.sections = const [],
    this.aboutParagraphs = const [],
    this.capabilities = const [],
    this.caseStudies = const [],
    this.projects = const [],
    this.techStackGroups = const [],
    this.contacts = const [],
    this.contactMessage = '',
    this.contactMessageAccent = '',
    this.creditLine1 = '',
    this.creditLine2 = '',
  });

  final PortfolioLabels labels;
  final String siteTitle;
  final String name;
  final String profileImage;
  final String role;
  final String tagline;
  final String heroDescription;
  final List<MetaItem> introMeta;
  final List<SectionIndexItem> sections;
  final List<String> aboutParagraphs;
  final List<Capability> capabilities;
  final List<CaseStudy> caseStudies;
  final List<ProjectItem> projects;
  final List<TechStackGroup> techStackGroups;
  final List<ContactItem> contacts;
  final String contactMessage;
  final String contactMessageAccent;
  final String creditLine1;
  final String creditLine2;
}
