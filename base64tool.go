package main

import (
	"encoding/base64"
	"io/ioutil"
	"os"
	"unsafe"

	"github.com/atotto/clipboard"
	"golang.org/x/sys/windows"
)

func main() {
	if len(os.Args) < 2 {
		msgBox("请将文件拖拽到此程序，或从右键菜单运行。", "Base64工具")
		return
	}

	filePath := os.Args[1]
	info, err := os.Stat(filePath)
	if err != nil {
		msgBox("无法读取文件信息: "+err.Error(), "错误")
		return
	}

	if info.Size() > 1*1024*1024 {
		msgBox("文件过大，超过1MB，未生成Base64。", "提示")
		return
	}

	data, err := ioutil.ReadFile(filePath)
	if err != nil {
		msgBox("读取文件失败: "+err.Error(), "错误")
		return
	}

	encoded := base64.StdEncoding.EncodeToString(data)

	err = clipboard.WriteAll(encoded)
	if err != nil {
		msgBox("复制Base64失败: "+err.Error(), "错误")
		return
	}

	msgBox("Base64已复制到剪贴板。", "成功")
}

// Windows MessageBox 提示
func msgBox(text, title string) {
	user32 := windows.NewLazySystemDLL("user32.dll")
	proc := user32.NewProc("MessageBoxW")
	textUTF16, _ := windows.UTF16PtrFromString(text)
	titleUTF16, _ := windows.UTF16PtrFromString(title)
	proc.Call(0,
		uintptr(unsafe.Pointer(textUTF16)),
		uintptr(unsafe.Pointer(titleUTF16)),
		0)
}
