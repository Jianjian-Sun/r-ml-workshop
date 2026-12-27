# R 机器学习工作坊

> 机器学习基础：从概念到 R 实操。一章一练，边学边做。本地运行，持续完善。

![R 机器学习工作坊封面](assets/cover.png)

**Quarto** 将章节编译成教材网站，**learnr** 在本机 R 中运行交互练习。

当前版本为 **v0.2**，包含 12 章正文与 12 份练习。

## 从哪里开始

从 `index.qmd` 的学习路线进入章节。前几章用 `data/students.csv` 的 30 行教学数据认识特征、标签和留出评估，后续使用 R 自带的 `iris`、`mtcars` 和 `airquality`。第 10 章把预测时点、按月验证、模型选择和误差报告串成一个项目。

## 环境要求

| 组件 | 用途 | 说明 |
|---|---|---|
| R | 运行章节代码和练习 | 本机已装 R 4.6.1；其他较新版本也可以 |
| Quarto CLI | 把 `.qmd` 编译成网站 | 安装 RStudio 时通常已自带，`run.R` 会自动查找；也可以单独安装 Quarto CLI |
| learnr | 本地交互练习 | 在 R 里运行 `install.packages("learnr")` |
| `rpart`、`cluster` | 拟合树模型和计算聚类轮廓系数 | R 推荐包，标准安装通常已包含 |

## 快速开始

在项目根目录打开终端（PowerShell 或 RStudio Terminal）：

```powershell
# 1. 检查环境
Rscript run.R check

# 2. 预览教材网站（终端 A），浏览器打开 http://localhost:4321
Rscript run.R site

# 3. 启动第 1 章练习（终端 B），浏览器打开 http://localhost:3838
Rscript run.R 01

# 只渲染网站到 _site/，不启动预览
Rscript run.R build

# 查看已有章节和练习
Rscript run.R list
```

`run.R` 收到 `site` 或 `build` 后，会调用 Quarto 依次渲染 `index.qmd` 及 `chapters/` 下的正文，输出到 `_site/`。收到两位章节编号时，它会在 `tutorials/` 找到对应的 `.Rmd`，通过 `learnr::run_tutorial()` 在 `http://localhost:3838` 启动练习。预览和练习各用一个终端窗口。切换练习前，按 `Ctrl+C` 停止当前练习，再运行新章节的命令。

如果提示找不到 Quarto，先设置环境变量再运行：

```powershell
$env:QUARTO_PATH = "C:\Program Files\RStudio\resources\app\bin\quarto\bin\quarto.exe"
Rscript run.R site
```

## 目录结构

```text
r-ml-workshop/
├─ _quarto.yml              # 网站标题、导航、输出目录
├─ index.qmd                # 首页封面和学习路线
├─ run.R                    # 本地入口脚本
├─ README.md
├─ .gitignore
├─ chapters/                # 01–12 Quarto 教材章节
├─ tutorials/               # 01–12 learnr 交互练习
├─ data/                    # 本地教学数据
│  └─ students.csv
├─ assets/                  # 封面图、样式
│  ├─ cover.png
│  ├─ cover-art.svg
│  └─ styles.css
└─ _site/                   # Quarto 生成，不提交 Git
```

## 学习路线

| 阶段 | 章节 | 内容 |
|---|---|---|
| 基础 | [01 机器学习是什么](chapters/01-what-is-ml.qmd) | 监督与无监督学习、特征、标签和泛化 |
| 基础 | [02 数据与数据切分](chapters/02-data-splitting.qmd) | 训练、验证与测试，分层切分和数据泄漏 |
| 基础 | [03 模型评估基础](chapters/03-evaluation.qmd) | 回归误差、R²、混淆矩阵、F1 和 AUC |
| 模型 | [04 线性回归](chapters/04-linear-regression.qmd) | 最小二乘、系数、预测区间和残差 |
| 模型 | [05 逻辑回归与分类](chapters/05-logistic-regression.qmd) | 二分类概率、阈值和误判成本 |
| 模型 | [06 过拟合与正则化](chapters/06-regularization.qmd) | 偏差与方差、岭回归和 LASSO |
| 模型 | [07 树模型](chapters/07-tree-models.qmd) | 决策树、随机浅树投票和变量重要性 |
| 工作流 | [08 重采样与调参](chapters/08-resampling-tuning.qmd) | 重复 K 折、候选配置比较与最终评估 |
| 工作流 | [09 特征工程与预处理](chapters/09-preprocessing.qmd) | 缺失值插补、标准化、编码和折内筛选 |
| 工作流 | [10 完整建模项目](chapters/10-modeling-project.qmd) | 按月份验证臭氧模型并汇报留出误差 |
| 选学 | [11 无监督学习](chapters/11-unsupervised-learning.qmd) | PCA、K-means 和轮廓系数 |
| 选学 | [12 模型解释](chapters/12-model-interpretation.qmd) | 置换重要性、部分依赖和分组误差 |

## 新增一章的步骤

1. 在 `chapters/` 新建 `NN-章节名.qmd`，写正文和可运行的 R 代码块；
2. 在 `tutorials/` 新建同名编号的 `NN-章节名.Rmd`，写对应的 learnr 练习；
3. 需要新数据就放到 `data/`，在代码里用相对路径 `data/文件名.csv` 读取；
4. 在 `_quarto.yml` 的 `navbar` 和 `index.qmd` 的学习路线里加入新章节链接；
5. 运行 `Rscript run.R build` 和 `Rscript run.R NN` 确认网站与练习都能正常打开，然后提交一次 Git。

## 说明

正文、练习与 `data/students.csv` 为本项目编写，其余数据例子使用 R 内置数据。课程结构和交互形式参考 [tidymodels/TMwR](https://github.com/tidymodels/TMwR)、[mlr-org/mlr3book](https://github.com/mlr-org/mlr3book) 和 [rstudio-education/primers](https://github.com/rstudio-education/primers)。
