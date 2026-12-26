# R 机器学习工作坊

> 机器学习基础：从概念到 R 实操。一章一练，边学边做。本地运行，持续完善。

![R 机器学习工作坊封面](assets/cover.png)

这是一个本地运行的机器学习学习项目：**Quarto** 负责把章节编译成教材网站，**learnr** 负责章节后的交互练习，所有 R 代码和练习都在本机 R 里执行，不依赖云端服务。项目会随着学习进度一章一章地补充。

当前版本：**v0.1（第一版）**，已打通「首页 → 第 1 章 → 第 1 章练习」的完整链路。

## 第一版包含什么

- 首页封面与 12 章学习路线（`index.qmd`）
- 第 1 章正文：机器学习是什么（`chapters/01-what-is-ml.qmd`）
- 第 1 章 learnr 练习：读数据、找特征和标签、判断任务类型、画散点图、概念自测（`tutorials/01-what-is-ml.Rmd`）
- 教学示例数据（`data/students.csv`，30 行，自造数据）
- 统一入口脚本 `run.R`，负责检查环境、预览/构建网站、启动指定章节的练习

## 环境要求

| 组件 | 用途 | 说明 |
|---|---|---|
| R | 运行章节代码和练习 | 本机已装 R 4.6.1；其他较新版本也可以 |
| Quarto CLI | 把 `.qmd` 编译成网站 | 安装 RStudio 时通常已自带，`run.R` 会自动查找；也可以单独安装 Quarto CLI |
| learnr | 本地交互练习 | 在 R 里运行 `install.packages("learnr")` |

`shiny`、`rmarkdown` 等会作为 `learnr` 的依赖自动安装。后续建模章节会用到 `tidymodels`，到对应章节时再安装即可。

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

`Rscript run.R site` 和 `Rscript run.R 01` 各占一个终端窗口，按 `Ctrl+C` 结束。练习需要本机运行 R，所以 GitHub Pages 上只能看静态章节，做题仍然在本地启动 learnr。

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
├─ chapters/                # Quarto 教材章节
│  └─ 01-what-is-ml.qmd
├─ tutorials/               # learnr 交互练习
│  └─ 01-what-is-ml.Rmd
├─ data/                    # 本地教学数据
│  └─ students.csv
├─ assets/                  # 封面图、样式
│  ├─ cover.png
│  ├─ cover-art.svg
│  └─ styles.css
└─ _site/                   # Quarto 生成，不提交 Git
```

## 学习路线

| 阶段 | 章节 | 内容 | 状态 |
|---|---|---|---|
| 基础 | 01 机器学习是什么 | 监督/无监督、特征、标签、训练、预测、泛化 | 已开放 |
| 基础 | 02 数据与数据切分 | 训练集、验证集、测试集、数据泄漏、基线模型 | 筹备中 |
| 基础 | 03 模型评估基础 | MSE、RMSE、MAE、R²、准确率、精确率、召回率、AUC | 筹备中 |
| 模型 | 04 线性回归 | 最小二乘、系数含义、预测、残差 | 筹备中 |
| 模型 | 05 逻辑回归与分类 | 概率、分类阈值、混淆矩阵、类别不平衡 | 筹备中 |
| 模型 | 06 过拟合与正则化 | 偏差与方差、岭回归、LASSO | 筹备中 |
| 模型 | 07 树模型 | 决策树、随机森林、变量重要性 | 筹备中 |
| 工作流 | 08 重采样与调参 | K 折交叉验证、重复交叉验证、超参数搜索 | 筹备中 |
| 工作流 | 09 特征工程与预处理 | 缺失值、标准化、编码、特征筛选、防止泄漏 | 筹备中 |
| 工作流 | 10 完整建模项目 | 从读数据到训练、评估、比较、解释 | 筹备中 |
| 选学 | 11 无监督学习 | PCA、K-means、聚类评价 | 筹备中 |
| 选学 | 12 模型解释 | 特征重要性、部分依赖、误差分析 | 筹备中 |

## 新增一章的步骤

1. 在 `chapters/` 新建 `NN-章节名.qmd`，写正文和可运行的 R 代码块；
2. 在 `tutorials/` 新建同名编号的 `NN-章节名.Rmd`，写对应的 learnr 练习；
3. 需要新数据就放到 `data/`，在代码里用相对路径 `data/文件名.csv` 读取；
4. 在 `_quarto.yml` 的 `navbar` 里加入新章节链接，在 `index.qmd` 的学习路线里把状态改成「已开放」；
5. 运行 `Rscript run.R build` 和 `Rscript run.R NN` 确认网站与练习都能正常打开，然后提交一次 Git。

## 说明

课程结构和交互形式参考了 [tidymodels/TMwR](https://github.com/tidymodels/TMwR)、[mlr-org/mlr3book](https://github.com/mlr-org/mlr3book) 和 [rstudio-education/primers](https://github.com/rstudio-education/primers)；正文、练习和示例数据均为本项目原创。参考这些项目时请注意各自仓库的许可证。
