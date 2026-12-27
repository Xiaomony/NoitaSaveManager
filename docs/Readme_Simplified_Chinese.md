# Noita Save Manager

|                    GUI(dark)                    |                    GUI(light)                     |                  CMD                  |
| :---------------------------------------------: | :-----------------------------------------------: | :-----------------------------------: |
| ![preview_GUI_dark](./res/preview_GUI_dark.png) | ![preview_GUI_light](./res/preview_GUI_light.png) | ![preview_CMD](./res/preview_CMD.png) |

- [使用说明及注意事项](#使用说明及注意事项)
- [命令行程序使用说明](#命令行程序使用说明)
- [存档信息文件](#存档信息文件)
- [命令列表](#命令列表)
- [Linux安装/卸载](#linux安装卸载)

## 使用说明及注意事项

> Linux下, 将会在`~/.local/share/NoitaSaveManager/`下存储存档和存档信息

1. 本程序运行时会在程序所在目录下建立一个 **_Saves文件夹_** 用于存储日志文件和保存的存档,请勿删除(若删除,则相当于恢复程序第一次运行的状态)

2. 建议将程序放在磁盘中的某个文件夹下,再发送到桌面快捷方式使用(避免程序在桌面创建Saves文件夹后被误删)

3. 请在Noita主界面有 **"继续"** 这一选项时读取存档,若没有则请先 **"新游戏"** 后再关闭游戏读档,重新打开后再点击 **"继续"**

4. 建议关闭Steam云存档

5. 请在Noita **_正常保存、关闭_** 后再进行存档(游戏进行中存档的话保存的是Noita的 **自动存档** ,可能是几分钟前的存档,并非保存时的存档)

6. 游戏进行中请勿读取存档

7. 随着游戏的进行,每次存档 **所用的时间** 和 **占用的空间** 也会不断 **增大** ,请耐心等待

8. **本程序的命令行版本支持 传入命令行参数**

9. **使用GUI版时要注意不要同时点击一个按钮多次**

10. **命令行版本与GUI版本可以共用一个Saves文件夹 但千万不要同时运行两个版本的程序**

11. 使用此程序启动Noita时，如果在Steam未启动时使用此命令，会无法加载Steam中的模组和存档

12. 查看noita路径：Steam库中Noita界面 → 右边的小齿轮图标 → 管理 → 浏览本地文件

## 命令行程序使用说明

1. 命令的输入可以使用全写，也可以使用缩写(括号里的)

2. 命令有两种使用方式：命令参数模式和普通模式
    - 命令参数模式：使用类似命令行的方法进行操作，如
      `save 存档1 存档备注`

        在输入命令的同时将其参数一同输入，每个参数用空格隔开，如果存档名、存档备注等任何参数中含有空格，请用 **_英文引号_**（不要用 **_中文引号_** ） 将参数括起来

        `save "存档 1" "存档  备注"`

        每个命令的命令参数模式的格式不同，请用 `help+命令` 的形式查看某条命令的说明及用法

    - 普通模式：先输入命令，再根据程序的提示输入参数，如

        ```bash
        >>>save
        请输入存档名(直接换行则取消保存):存档 1
        请输入存档备注(直接换行则不填):存档备注
        保存成功
        ```

3. 使用`lock`命令锁定的存档 **不可进行任何修改** ，请先使用`unlock`解锁才能修改

4. 使用 `help+命令` 的形式查看某条命令的说明及用法

5. `del`和`lock`、`unlock`命令可以**批量操作**，具体可使用 `help del` 查看用法

## 存档信息文件

此程序使用`./Saves/infos.json` （对于Linux用户，位于`~/.local/share/NoitaSaveManager/infos.json`）文件存储存档的名称、备注、日期时间等信息，打开此文件，格式如下，如果没有接触过json文件，最好不要动它

```json
{
  "noita_exe_path": "",             //存储noita路径
  "saves": [
    {               //每一个存档都以大括号包裹
      "m_date": "2025年09月20日",   //存储日期
      "m_time": "20时58分40秒",     //存储时间
      "m_name": "as_zjuu6O",       //存档名
      "m_note": "",                //存档备注
      "m_islocked": true           //是否锁定
    },
    ...                            //省略中间的存档
    {
      "m_date": "2025年09月20日",
      "m_time": "20时58分40秒",
      "m_name": "as_zjuu6O",
      "m_note": "",
      "m_islocked": true
    }                              //最后一个存档结尾没有,
  ]
}
```

## 命令列表

|   命令    |     含义     |       简写        |                         说明                         |
| :-------: | :----------: | :---------------: | :--------------------------------------------------: |
|   help    |              |         h         |                  使用教程及帮助说明                  |
|   clear   |              |        cls        |                         清屏                         |
|   quit    |              |     q 或 exit     |                         退出                         |
| startgame |              |        sg         |                      启动Noita                       |
|  setpath  |              |        sp         |                 设置noita.exe的路径                  |
|   save    |              |         s         |                         保存                         |
|   qsave   |  quick save  |        qs         | 快速保存（无需填写存档名称和备注，存档名会自动生成） |
| overwrite |              | ow 或 rsave 或 rs |    覆盖最新存档（存档名与备注不变，存档时间更新）    |
|   asave   |  auto save   |        as         |                       自动存档                       |
|   load    |              |         l         |                         加载                         |
|   qload   |  quick load  |        ql         |                     加载最新存档                     |
|   list    |              |  ls 或 log 或 lg  |                       存档列表                       |
|   slist   |  short list  |    sl 或 slog     |                    近几次存档列表                    |
|  modify   | modify save  |        mo         |                     修改存档信息                     |
|  delete   |              |         d         |                         删除                         |
|  qdelete  | quick delete |        qd         |                     删除最新存档                     |
|   lock    |              |      lc 或 f      |                       锁定存档                       |
|  unlock   |              |     ul 或 uf      |                       解锁存档                       |
|   usage   |              |        use        |                     查看磁盘用量                     |

## Linux安装/卸载

- 安装：<br/>
  可以从 _**Release页面**_ 手动下载，或使用[安装脚本](../Linux/install.sh)<br/>
  也可以执行以下命令：

    ```bash
    sudo -E sh -c "$(curl -L https://raw.githubusercontent.com/Xiaomony/NoitaSaveManager/main/Linux/install.sh)"
    ```

- 卸载：<br/>
    1. 手动删除：
        - 删除 `/opt/NoitaSaveManager/`
        - 删除 `/usr/share/applications/noita-save-manager.desktop`
        - 如有需要，删除存档文件（`~/.local/share/NoitaSaveManager`）
    2. 或使用[卸载脚本](../Linux/uninstall.sh)<br/>
    3. 也可以执行以下命令：

    ```bash
    sudo -E sh -c "$(curl -L https://raw.githubusercontent.com/Xiaomony/NoitaSaveManager/main/Linux/uninstall.sh)"
    ```
