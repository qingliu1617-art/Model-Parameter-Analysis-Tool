# Model Parameter Analysis Tool

🔍 **3D目标检测模型参数分析工具**

基于 MMDetection3D 框架的模型参数分析和可视化工具，用于分析 SparseDrive 等3D检测模型的参数量、计算复杂度等指标。

---

## 📦 项目结构

```
.
├── configs/                    # 模型配置文件
│   ├── sparsedrive_small_stage1.py
│   └── sparsedrive_small_stage2.py
│
└── mmdet3d_plugin/            # MMDetection3D插件
    ├── apis/                  # API接口
    ├── core/                  # 核心功能
    ├── datasets/              # 数据集处理
    │   ├── pipelines/         # 数据处理管道
    │   └── samplers/          # 采样器
    └── models/                # 模型定义
```

## 🎯 功能特性

- ✅ **参数统计** - 统计模型总参数量、可训练参数、冻结参数
- ✅ **FLOPs计算** - 计算模型的浮点运算次数
- ✅ **层级分析** - 逐层分析参数分布
- ✅ **配置解析** - 解析SparseDrive配置文件
- ✅ **对比分析** - Stage 1 vs Stage 2 参数对比

## 🚀 快速开始

### 环境要求

```bash
Python >= 3.7
PyTorch >= 1.9.0
MMDetection3D
```

### 安装依赖

```bash
pip install torch torchvision
pip install mmcv-full
pip install mmdet mmdet3d
```

### 使用方法

```python
# 参数统计示例
from mmdet3d_plugin.models import SparseDrive

model = SparseDrive(...)
total_params = sum(p.numel() for p in model.parameters())
trainable_params = sum(p.numel() for p in model.parameters() if p.requires_grad)

print(f"Total Parameters: {total_params:,}")
print(f"Trainable Parameters: {trainable_params:,}")
```

## 📊 支持的模型

- SparseDrive Small (Stage 1)
- SparseDrive Small (Stage 2)
- 其他基于MMDet3D的3D检测模型

## 🔧 配置文件说明

### Stage 1 配置
```python
# sparsedrive_small_stage1.py
- 任务: 3D检测 + 地图分割
- 训练轮数: 100 epochs
- 不包含运动规划模块
```

### Stage 2 配置
```python
# sparsedrive_small_stage2.py
- 任务: 3D检测 + 地图分割 + 运动规划
- 训练轮数: 10 epochs
- 加载Stage 1权重
```

## 📖 相关项目

- [HE-Drive](https://github.com/jmwang0117/HE-Drive) - 端到端自动驾驶系统
- [MMDetection3D](https://github.com/open-mmlab/mmdetection3d) - 3D目标检测工具箱

## 📄 许可证

本项目采用 MIT 许可证。

## 🙏 致谢

- MMDetection3D 团队
- SparseDrive 项目

---

**创建时间:** 2026-01-28
**用途:** 模型参数分析、可视化、对比
