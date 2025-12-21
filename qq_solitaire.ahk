#Requires AutoHotkey v2.0
#SingleInstance Force ; 强制只保留一个脚本实例运行（保留新启动的实例）

#Include third\ImagePut.ahk

F1::报名信息输入()

Esc::ExitApp

报名信息输入()
{
    表单 := Gui("+AlwaysOnTop", "报名信息输入")
    表单.SetFont("s10", "Arial")
    
    ; 姓名输入
    表单.Add("Text", "x20 y20 w60", "姓名：")
    姓名输入 := 表单.Add("Edit", "x80 y15 w200")
    
    ; 班级输入
    表单.Add("Text", "x20 y60 w60", "学号：")
    学号输入 := 表单.Add("Edit", "x80 y55 w200")
    
    ; 学号输入
    表单.Add("Text", "x20 y100 w60", "联系方式：")
    联系方式输入 := 表单.Add("Edit", "x80 y95 w200")
    
    ; 手机号输入
    表单.Add("Text", "x20 y140 w60", "时间：")
    时间输入 := 表单.Add("Edit", "x80 y135 w200")
    
    ; 按钮 - 使用精确坐标
    开始按钮 := 表单.Add("Button", "x60 y180 w80 h30", "开始填写")
    取消按钮 := 表单.Add("Button", "x180 y180 w80 h30", "取消")
    
    ; 设置按钮点击事件
    开始按钮.OnEvent("Click", 开始填写)
    取消按钮.OnEvent("Click", 取消填写)
    
    ; 显示表单
    表单.Show("w320 h230")
    
    ; 开始填写函数
    开始填写(*) 
    {
        姓名 := 姓名输入.Value
        学号 := 学号输入.Value
        联系方式 := 联系方式输入.Value
        时间 := 时间输入.Value

        ; 构建字段数据
        字段数据 := [
            {图片: ".\img\姓名.png", 内容: 姓名},
            {图片: ".\img\学号.png", 内容: 学号},
            {图片: ".\img\联系方式.png", 内容: 联系方式},
            {图片: ".\img\时间.png", 内容: 时间}
        ]
        
        表单.Destroy()

        ; 获取接龙窗口客户区的左上角绝对坐标和宽高
        WinGetClientPos(&client_x, &client_y, &client_w, &client_h, "报名接龙工具")
        接龙窗口客户区数据 := {X: client_x, Y: client_y, W: client_w, H: client_h}

        时间输入 := InputBox("请输入目标时间：", "定时设置", "w200 h90", FormatTime(, "yyyy-MM-dd HH:mm:ss")) ; 获取当前时间作为InputBox默认时间
        if (时间输入.Result = "Cancel") 
        {
            return
        }
        else
        {
            while(StrCompare(FormatTime(, "yyyy-MM-dd HH:mm:ss"), 时间输入.Value) <= 0)
            {
                Sleep(1000)
            }
            开始报名(字段数据, 接龙窗口客户区数据)
        }
    }

    ; 取消填写函数
    取消填写(*) 
    {
        表单.Destroy()
    }
}

开始报名(字段数据, 接龙窗口客户区数据)
{
    激活报名接龙工具()
    点击点我报名(接龙窗口客户区数据)
    填写报名信息并点击提交报名(字段数据, 接龙窗口客户区数据)
}

激活报名接龙工具()
{    

    WinActivate "报名接龙工具"
    WinWaitActive "报名接龙工具"
}

点击点我报名(接龙窗口客户区数据)
{
    ; 设置为客户区坐标
    CoordMode "Pixel", "Client"
    CoordMode "Mouse", "Client"

    while(true)
    {
        ImageSearch(&点我报名_X, &点我报名_Y, 0, 0, 接龙窗口客户区数据.W, 接龙窗口客户区数据.H, ".\img\点我报名.png") 
        Click(点我报名_X, 点我报名_Y)
        Sleep(2500)

        if(ImageSearch(&我知道了_X, &我知道了_Y, 0, 0, 接龙窗口客户区数据.W, 接龙窗口客户区数据.H, ".\img\我知道了.png"))
        {
            Click(我知道了_X, 我知道了_Y)
            Sleep(500)
        } 
        else
        {
            break
        }
    }
}

填写报名信息并点击提交报名(字段数据, 接龙窗口客户区数据)
{
    ; 设置为客户区坐标
    CoordMode "Pixel", "Client"
    CoordMode "Mouse", "Client"

    for 字段 in 字段数据 
    {
        if(ImageSearch(&图片_X, &图片_Y, 0, 0, 接龙窗口客户区数据.W, 接龙窗口客户区数据.H, 字段.图片))
        {
            图片_W := ImageWidth(字段.图片)
            图片_H := ImageHeight(字段.图片)
            
            Click(图片_X + 图片_W, 图片_Y + 图片_H)
            Sleep(200)

            Send("^a")          ; 尝试全选
            Sleep(50)
            Send("{Delete}")    ; 删除选中的内容
            Sleep(50)
            
            SendText(字段.内容)
            Sleep(200)
        }
        else
        {
            Sleep(500)
        }
    }

    ImageSearch(&提交报名_X, &提交报名_Y, 0, 0, 接龙窗口客户区数据.W, 接龙窗口客户区数据.H, ".\img\提交报名.png")
    Click(提交报名_X, 提交报名_Y)
}