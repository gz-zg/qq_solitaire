#Requires AutoHotkey v2.0
#SingleInstance Force ; 强制只保留一个脚本实例运行（保留新启动的实例）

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
    表单.Add("Text", "x20 y60 w60", "班级：")
    班级输入 := 表单.Add("Edit", "x80 y55 w200")
    
    ; 学号输入
    表单.Add("Text", "x20 y100 w60", "学号：")
    学号输入 := 表单.Add("Edit", "x80 y95 w200")
    
    ; 手机号输入
    表单.Add("Text", "x20 y140 w60", "手机号：")
    手机号输入 := 表单.Add("Edit", "x80 y135 w200")
    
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
        班级 := 班级输入.Value
        学号 := 学号输入.Value
        手机号 := 手机号输入.Value

        ; 100%
        ; 构建字段数据
        ; 字段数据 := [
        ;     {X: 33, Y: 160, 内容: 姓名},
        ;     {X: 33, Y: 243, 内容: 班级},
        ;     {X: 33, Y: 325, 内容: 学号},
        ;     {X: 33, Y: 407, 内容: 手机号}
        ; ]

        ; 150%
        ; 构建字段数据
        字段数据 := [
            {X: 100, Y: 245, 内容: 姓名},
            {X: 100, Y: 370, 内容: 班级},
            {X: 100, Y: 495, 内容: 学号},
            {X: 100, Y: 620, 内容: 手机号}
        ]
        
        表单.Destroy()

        时间输入 := InputBox("请输入目标时间：", "定时设置", "w200 h90", FormatTime(, "yyyy-MM-dd HH:mm:ss")) ; 获取当前时间作为InputBox默认时间

        while(StrCompare(FormatTime(, "yyyy-MM-dd HH:mm:ss"), 时间输入.Value) <= 0)
        {
            Sleep(1000)
        }

        开始报名(字段数据)
    }

    ; 取消填写函数
    取消填写(*) 
    {
        表单.Destroy()
    }
}



开始报名(字段数据)
{
    激活报名接龙工具()
    点击点我报名()
    填写报名信息(字段数据)
    点击提交报名()
}

激活报名接龙工具()
{    

    WinActivate "报名接龙工具"
    WinWaitActive "报名接龙工具"
}

点击点我报名()
{
    CoordMode "Mouse", "Window"

    while(true)
    {
        ; 100%
        ; Click(371, 859)
        ; Sleep(2500)

        ; if(PixelGetColor(371, 859) == "0x00CAFC")
        ; {
        ;     break
        ; }
        ; else
        ; {
        ;     Click(206, 538)
        ;     Sleep(500)
        ; }

        ; 150%
        Click(560, 1180)
        Sleep(2500)

        if(PixelGetColor(560, 1180) == "0x00CAFC")
        {
            break
        }
        else
        {
            Click(310, 750)
            Sleep(500)
        }
    }
}

填写报名信息(字段数据)
{
    CoordMode "Mouse", "Window"

    for 字段 in 字段数据 
    {
        Click(字段.X, 字段.Y)
        Sleep(200)

        Send("^a")          ; 尝试全选
        Sleep(50)
        Send("{Delete}")    ; 删除选中的内容
        Sleep(50)
        
        SendText(字段.内容)
        Sleep(200)
    }
}

点击提交报名()
{
    ; 100%
    ; Click(207, 865)

    ; 150%
    Click(310, 1180)
}