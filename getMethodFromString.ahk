;==============================================================
; getMethodFromString — Resolves a dotted method path to a bound callable, with optional parameter-count validation
;
; GitHub: https://github.com/SevenKeyboard/get-method-from-string
; Author: SevenKeyboard Ltd. (2026)
; License: MIT License
;
; Documentation / References:
;   Dynamically calling a class's method?
;     https://www.autohotkey.com/boards/viewtopic.php?p=539499#p539442
;==============================================================

/*
#Requires AutoHotkey v2.0
#SingleInstance Force

TopLevelClass.staticMethod("a0")
if (fn:=getMethodFromString("TopLevelClass.staticMethod"))
    fn("a1")
if (fn:=getMethodFromString("TopLevelClass.staticMethod",1))
    fn("a2")
if (fn:=getMethodFromString("TopLevelClass.staticMethod",2))
    fn("a3")
TopLevelClass.InnerClass.staticMethod("b0")
if (fn:=getMethodFromString("TopLevelClass.InnerClass.staticMethod"))
    fn("b1")
if (fn:=getMethodFromString("TopLevelClass.InnerClass.staticMethod",1))
    fn("b2")
if (fn:=getMethodFromString("TopLevelClass.InnerClass.staticMethod",2)) ;  Failed!
    fn("b3")

NC:=TopLevelClass()
NC.method("c0")
if (fn:=getMethodFromString("NC.method"))
    fn("c1")
if (fn:=getMethodFromString("NC.method",1))
    fn("c2")
if (fn:=getMethodFromString("NC.method",2)) ;  Failed!
    fn("c3")
IC:=TopLevelClass.InnerClass()
IC.method("d0")
if (fn:=getMethodFromString("IC.method"))
    fn("d1")
if (fn:=getMethodFromString("IC.method",1))
    fn("d2")
if (fn:=getMethodFromString("IC.method",2)) ;  Failed!
    fn("d3")


Class TopLevelClass
{
    static staticMethod(param)    {
        msgBox "Succeed!`nname`t: " A_ThisFunc "`nparam`t: " param
    }
    method(param)    {
        msgBox "Succeed!`nname`t: " A_ThisFunc "`nparam`t: " param
    } 
    Class InnerClass
    {
        static staticMethod(param)    {
            msgBox "Succeed!`nname`t: " A_ThisFunc "`nparam`t: " param
        }
        method(param)    {
            msgBox "Succeed!`nname`t: " A_ThisFunc "`nparam`t: " param
        }
    }
}
*/

class VersionManager_getMethodFromString
{
    static _ := this._init()
    static _init()    {
        global
        GETMETHODFROMSTRING_VERSION := "1.0.0"
    }
}
getMethodFromString(methodString, paramCount?)    {
    objStrs:=strSplit(methodString,".")
    switch (objStrs.Length)
    {
        case 0:     return
        case 1:     return (hasMethod(%objStrs[1]%, paramCount??unset)?%objStrs[1]%:"")
    }
    n:=objStrs.Length-1, i:=0, b:=false
    loop n    {
        switch (i:=A_Index)
        {
            case 1:
                if !(b:=hasMethod(%objStrs[i]%, objStrs[i+1], i==n&&isSet(paramCount)?paramCount:unset))
                    break
                obj:=%objStrs[i]%
            default:
                if !(b:=hasMethod(obj.%objStrs[i]%, objStrs[i+1], i==n&&isSet(paramCount)?paramCount:unset))
                    break
                obj:=obj.%objStrs[i]%
        }
    }
    return (b?objBindMethod(obj, objStrs[n+1]):"")
}