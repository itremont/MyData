# biostat-methods: evidence and design. A local Shiny app with two tools.
#   1. Evidence calibrator: what a P value can and cannot say about the null.
#   2. Bayesian design simulator: frequentist operating characteristics of a
#      posterior-probability decision rule in a two-arm binary trial.
# Launch: Rscript "<skill>/shiny/launch.R" evidence_and_design   (binds to 127.0.0.1)

suppressPackageStartupMessages({ library(shiny); library(bslib); library(ggplot2) })
source(file.path(getwd(), "design_core.R"), local = TRUE)
options(shiny.host = "127.0.0.1")
pct <- function(x, d = 1) sprintf(paste0("%.", d, "f%%"), 100 * x)

ui <- page_navbar(
  title = "biostat-methods: evidence and design",
  theme = bs_theme(version = 5, base_font = font_collection("Times New Roman", "serif")),
  nav_panel("Evidence calibrator",
    layout_sidebar(
      sidebar = sidebar(width = 300,
        numericInput("p", "Two-sided P value", value = 0.05, min = 1e-6, max = 0.999, step = 0.001),
        sliderInput("pi0", "Prior probability that the null is true", 0.01, 0.99, 0.5, step = 0.01),
        helpText("Both curves are bounds: no prior on the alternative in their class gives stronger evidence against the null.")),
      uiOutput("calib_text"),
      plotOutput("calib_plot", height = "420px"))),
  nav_panel("Bayesian design simulator",
    layout_sidebar(
      sidebar = sidebar(width = 330,
        numericInput("pc", "Control response rate", 0.20, 0.01, 0.99, step = 0.01),
        numericInput("pt", "Experimental response rate under the alternative", 0.35, 0.01, 0.99, step = 0.01),
        numericInput("n", "Patients per arm (maximum)", 60, 5, 1000, step = 5),
        sliderInput("looks", "Analyses (equally spaced; 1 = final only)", 1, 6, 3, step = 1),
        sliderInput("thr", "Efficacy threshold on P(p_T > p_C | data)", 0.90, 0.999, 0.975, step = 0.001),
        numericInput("fut", "Futility threshold (blank = none)", value = 0.10, min = 0, max = 0.5, step = 0.01),
        numericInput("a", "Beta prior a (both arms)", 1, 0.01, step = 0.5),
        numericInput("b", "Beta prior b (both arms)", 1, 0.01, step = 0.5),
        numericInput("alpha", "Target one-sided type I error", 0.025, 0.001, 0.2, step = 0.005),
        numericInput("nsim", "Simulated trials per scenario", 2000, 200, 20000, step = 500),
        numericInput("seed", "Seed", 1, 1, step = 1),
        actionButton("go", "Run simulation", class = "btn-primary"),
        actionButton("cal", "Calibrate threshold to target type I error")),
      uiOutput("oc_note"), tableOutput("oc_table"), uiOutput("cal_text"),
      plotOutput("oc_plot", height = "320px"))),
  nav_panel("About", uiOutput("about"))
)

server <- function(input, output, session) {
  # ---- evidence calibrator ----
  bounds <- reactive({
    validate(need(isTRUE(input$p > 0 && input$p < 1), "Enter a P value between 0 and 1."))
    list(sbb = bf_bound_sbb(input$p), goodman = bf_bound_goodman(input$p))
  })
  output$calib_text <- renderUI({
    b <- bounds()
    tagList(
      p(sprintf("P = %s. Smallest Bayes factor for the null: %.3f (Sellke-Bayarri-Berger) and %.3f (Goodman, normal test).",
                format(input$p), b$sbb, b$goodman)),
      p(strong(sprintf("If the null had a %s chance of being true before the study, it still has at least a %s chance after it (calibration bound), or %s under the Goodman bound.",
                       pct(input$pi0, 0), pct(post_null(b$sbb, input$pi0)), pct(post_null(b$goodman, input$pi0))))),
      p("A P value is the probability of data this extreme if the null were true. It is not the probability that the null is true; that number needs a prior, and the bounds show how far apart the two can be."))
  })
  output$calib_plot <- renderPlot({
    b <- bounds()
    pi <- seq(0.01, 0.99, length.out = 199)
    d <- rbind(data.frame(pi0 = pi, post = post_null(b$sbb, pi), bound = "Sellke-Bayarri-Berger calibration"),
               data.frame(pi0 = pi, post = post_null(b$goodman, pi), bound = "Goodman minimum Bayes factor"))
    ggplot(d, aes(pi0, post, colour = bound)) + geom_line(linewidth = 1) +
      geom_abline(linetype = "dotted") + geom_vline(xintercept = input$pi0, linetype = "dashed") +
      scale_colour_manual(values = c("#1565C0", "#C2185B"), name = NULL) +
      coord_equal() + labs(x = "Prior probability that the null is true",
                           y = "Lowest posterior probability that the null is true") +
      theme_minimal(base_size = 14, base_family = "serif") + theme(legend.position = "bottom")
  })

  # ---- design simulator ----
  fut <- reactive(if (is.na(input$fut) || input$fut <= 0) NA else input$fut)
  sims <- eventReactive(input$go, {
    validate(need(input$pt > input$pc, "The alternative must favor the experimental arm (p_T > p_C)."))
    withProgress(message = "Simulating", value = 0.1, {
      null <- simulate_design(input$pc, input$pc, input$n, input$looks, input$thr, fut(), input$a, input$b, input$nsim, input$seed)
      setProgress(0.55)
      alt <- simulate_design(input$pc, input$pt, input$n, input$looks, input$thr, fut(), input$a, input$b, input$nsim, input$seed + 1)
      list(null = null, alt = alt, thr = input$thr, n = input$n, looks = input$looks, fut = fut())
    })
  })
  output$oc_note <- renderUI(p(em("Operating characteristics come from simulation and hold only for the scenarios simulated. ",
    "Put the scenario list, the seed and the number of simulated trials in the protocol.")))
  output$oc_table <- renderTable({
    s <- sims()
    rows <- lapply(list(`Null (p_T = p_C)` = s$null, `Alternative` = s$alt), summarise_oc, n_per_arm = s$n)
    data.frame(Scenario = names(rows),
               `P(declare efficacy)` = vapply(rows, function(r) sprintf("%s (MC SE %s)", pct(r$p_efficacy), pct(r$mcse, 2)), ""),
               `P(stop early)` = vapply(rows, function(r) pct(r$p_stop_early), ""),
               `P(stop for futility)` = vapply(rows, function(r) pct(r$p_futility), ""),
               `Expected patients per arm` = vapply(rows, function(r) sprintf("%.1f", r$expected_n_per_arm), ""),
               check.names = FALSE)
  })
  output$oc_plot <- renderPlot({
    s <- sims()
    d <- rbind(data.frame(max_prob = s$null$max_prob, scenario = "Null"),
               data.frame(max_prob = s$alt$max_prob, scenario = "Alternative"))
    ggplot(d, aes(max_prob, fill = scenario)) + geom_histogram(bins = 50, alpha = 0.6, position = "identity") +
      geom_vline(xintercept = s$thr, linetype = "dashed") +
      scale_fill_manual(values = c(Null = "#7A7A7A", Alternative = "#1565C0"), name = NULL) +
      labs(x = "Highest P(p_T > p_C | data) reached across analyses", y = "Simulated trials") +
      theme_minimal(base_size = 14, base_family = "serif") + theme(legend.position = "bottom")
  })

  calib <- eventReactive(input$cal, {
    withProgress(message = "Calibrating", value = 0.1, {
      # Calibrate on null trials without futility (conservative), then check the
      # threshold on a fresh set of null trials, with futility as specified.
      null_cal <- simulate_design(input$pc, input$pc, input$n, input$looks, 0.9999999, NA, input$a, input$b, input$nsim, input$seed + 100)
      thr <- calibrate_thr(null_cal, input$alpha)
      setProgress(0.5)
      check <- summarise_oc(simulate_design(input$pc, input$pc, input$n, input$looks, thr, fut(), input$a, input$b, input$nsim, input$seed + 200), input$n)
      power <- summarise_oc(simulate_design(input$pc, input$pt, input$n, input$looks, thr, fut(), input$a, input$b, input$nsim, input$seed + 300), input$n)
      list(thr = thr, check = check, power = power)
    })
  })
  output$cal_text <- renderUI({
    k <- calib()
    tagList(h5("Calibrated threshold"),
      p(sprintf("Threshold %.4f holds simulated type I error at or below %s across %d analyses (found on one set of null trials). On a fresh set of null trials it gives %s (MC SE %s); power under the alternative is %s.",
                k$thr, pct(input$alpha, 1), input$looks, pct(k$check$p_efficacy), pct(k$check$mcse, 2), pct(k$power$p_efficacy))),
      if (k$check$p_efficacy > input$alpha + 2 * k$check$mcse)
        p(class = "text-danger", "The fresh-set type I error exceeds the target by more than two Monte Carlo standard errors: increase the number of simulated trials and calibrate again."),
      p(em("A threshold calibrated on simulated nulls controls type I error only for the null scenarios simulated. Check it under drift in the control rate before it goes into a protocol.")))
  })

  output$about <- renderUI(tagList(
    h5("Evidence calibrator"),
    p("Lower bounds on the Bayes factor for a point null from a two-sided P value: -e p ln(p) for p < 1/e (Sellke, Bayarri, Berger. Calibration of p values for testing precise null hypotheses. Am Stat. 2001;55(1):62-71. doi:10.1198/000313001300339950) ",
      "and exp(-z^2/2) for a normal test (Goodman SN. Toward evidence-based medical statistics. 2: The Bayes factor. Ann Intern Med. 1999;130(12):1005-1013. doi:10.7326/0003-4819-130-12-199906150-00019; PMID 10383350)."),
    h5("Bayesian design simulator"),
    p("Independent beta priors per arm; P(p_T > p_C | data) by quadrature; equally spaced analyses; efficacy at the first look whose probability reaches the threshold; optional futility. ",
      "Operating characteristics by simulation, as Berry et al require for any design beyond the simplest (Berry SM, Carlin BP, Lee JJ, Muller P. Bayesian Adaptive Methods for Clinical Trials. CRC Press; 2010. doi:10.1201/EBK1439825488). ",
      "Design taxonomy, failure modes, and the simulation checklist: references/adaptive-bayesian-trials.md in this skill."),
    p("Limits: two arms, binary outcome, fixed 1:1 allocation, no response-adaptive randomization, no delayed outcomes, no accrual model. For anything beyond that, write the simulation in R and keep this app as the sanity check."),
    p("Software: shiny ", as.character(packageVersion("shiny")), ". Runs on this computer only.")))
}

shinyApp(ui, server)
