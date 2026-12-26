#!/usr/bin/env Rscript

usage <- function() {
  cat(
    "用法：\n",
    "  Rscript run.R site      渲染并预览教材网站（http://localhost:4321）\n",
    "  Rscript run.R build     只渲染教材网站到 _site/\n",
    "  Rscript run.R 01        启动第 1 章练习（http://localhost:3838）\n",
    "  Rscript run.R list      列出章节和练习\n",
    "  Rscript run.R check     检查本地环境\n",
    sep = ""
  )
}

find_quarto <- function() {
  candidates <- c(
    Sys.getenv("QUARTO_PATH"),
    unname(Sys.which("quarto")),
    Sys.getenv("RSTUDIO_QUARTO"),
    rstudio_quarto()
  )
  candidates <- candidates[nzchar(candidates)]
  candidates <- candidates[file.exists(candidates)]
  if (length(candidates) == 0) {
    stop(
      "没有找到 Quarto。请安装 Quarto CLI，或把环境变量 QUARTO_PATH 设为 quarto 可执行文件的完整路径。",
      call. = FALSE
    )
  }
  normalizePath(candidates[[1]])
}

rstudio_quarto <- function() {
  if (.Platform$OS.type != "windows") return(character())
  keys <- tryCatch(
    utils::readRegistry("SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Uninstall", "HLM", maxdepth = 2),
    error = function(e) NULL
  )
  if (is.null(keys)) return(character())
  dirs <- character()
  for (key in keys) {
    if (isTRUE(grepl("RStudio", key$DisplayName)) && !is.null(key$InstallLocation)) {
      dirs <- c(dirs, key$InstallLocation)
    }
  }
  file.path(dirs, "resources", "app", "bin", "quarto", "bin", "quarto.exe")
}

run_quarto <- function(...) {
  status <- system2(find_quarto(), c(...))
  if (!identical(status, 0L)) stop("Quarto 命令失败，退出码：", status, call. = FALSE)
  invisible(status)
}

cmd_site <- function() {
  run_quarto("preview", "--port", "4321")
}

cmd_build <- function() {
  run_quarto("render")
  cat("网站已生成到 _site/\n")
}

cmd_list <- function() {
  chapters <- sort(list.files("chapters", pattern = "\\.qmd$", full.names = FALSE))
  tutorials <- sort(list.files("tutorials", pattern = "\\.Rmd$", full.names = FALSE))
  cat("章节：\n")
  cat(paste0("  chapters/", chapters, "\n"), sep = "")
  cat("\n练习：\n")
  cat(paste0("  tutorials/", tutorials, "\n"), sep = "")
  cat("\n运行 Rscript run.R <编号> 启动对应练习，例如 Rscript run.R 01\n")
}

find_tutorial <- function(arg) {
  if (grepl("^[0-9]+$", arg)) arg <- sprintf("%02d", as.integer(arg))
  files <- list.files("tutorials", pattern = "\\.Rmd$", full.names = TRUE)
  matched <- files[startsWith(basename(files), arg)]
  if (length(matched) == 0) {
    stop("没有找到编号为 ", arg, " 的练习。运行 Rscript run.R list 查看已有练习。", call. = FALSE)
  }
  matched[[1]]
}

cmd_tutorial <- function(arg) {
  if (!requireNamespace("learnr", quietly = TRUE)) {
    stop("还没有安装 learnr。请先在 R 里运行 install.packages(\"learnr\")。", call. = FALSE)
  }
  file <- find_tutorial(arg)
  cat("正在启动练习：", file, "\n浏览器打开 http://localhost:3838 ，按 Ctrl+C 结束。\n", sep = "")
  learnr::run_tutorial(file, shiny_args = list(port = 3838, launch.browser = TRUE))
}

cmd_check <- function() {
  cat("R：", R.version.string, "\n", sep = "")
  quarto <- tryCatch(find_quarto(), error = function(e) NULL)
  if (is.null(quarto)) {
    cat("Quarto：未找到（请安装 Quarto CLI，或设置 QUARTO_PATH）\n")
  } else {
    version <- system2(quarto, "--version", stdout = TRUE, stderr = TRUE)
    cat("Quarto：", quarto, "（", paste(version, collapse = " "), "）\n", sep = "")
  }
  learnr_dir <- find.package("learnr", quiet = TRUE)
  if (length(learnr_dir) == 1) {
    learnr_version <- read.dcf(file.path(learnr_dir, "DESCRIPTION"), fields = "Version")[1, "Version"]
    cat("learnr：", learnr_version, "\n", sep = "")
  } else {
    cat("learnr：未安装（在 R 里运行 install.packages(\"learnr\")）\n")
  }
  data_files <- sort(list.files("data", full.names = FALSE))
  cat("数据：", paste0("data/", data_files, collapse = "、"), "\n", sep = "")
  ok <- !is.null(quarto) && length(learnr_dir) == 1
  if (ok) {
    cat("环境检查通过：Rscript run.R site 预览网站，Rscript run.R 01 启动练习。\n")
  } else {
    cat("环境还没准备好，请先补齐上面标出的缺失项。\n")
  }
  invisible(ok)
}

args <- commandArgs(trailingOnly = TRUE)
command <- if (length(args) == 0) "" else args[[1]]

if (command == "site") {
  cmd_site()
} else if (command == "build") {
  cmd_build()
} else if (command == "list") {
  cmd_list()
} else if (command == "check") {
  cmd_check()
} else if (grepl("^[0-9]+$", command)) {
  cmd_tutorial(command)
} else {
  usage()
  if (nzchar(command)) quit(status = 1)
}
