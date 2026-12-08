;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.system

;ActualPlatform
(defclass Memory (JObject)
  ())

(defun Memory.jnew_0 ()
  (let ((this (make-instance 'Memory)))
    (Memory.jinit_0 this)
    this))

(defun Memory.jinit_0 (this)
  this)

    
(defun Memory.jm_getInfo_0 ()
  (let (l_stringBuffer l_maxUtilizedMemoryAvailable l_memoryUsed)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_maxUtilizedMemoryAvailable (jm_maxMemory_0 (Runtime.jm_getRuntime_0)))
        (setf l_memoryUsed (jm_totalMemory_0 (Runtime.jm_getRuntime_0)))
        (jm_append_1 l_stringBuffer "APK Memory: Available: ")
        (jm_appendlong_1 l_stringBuffer l_maxUtilizedMemoryAvailable)
        (jm_append_1 l_stringBuffer "/")
        (jm_appendlong_1 l_stringBuffer (jm_maxMemory_0 (Runtime.jm_getRuntime_0)))
        (jm_append_1 l_stringBuffer " Used: ")
        (jm_appendlong_1 l_stringBuffer l_memoryUsed)
        (jm_append_1 l_stringBuffer " Free: ")
        (jm_appendlong_1 l_stringBuffer (JR.i64 (- l_maxUtilizedMemoryAvailable l_memoryUsed)))
        (jm_append_1 l_stringBuffer "/")
        (jm_appendlong_1 l_stringBuffer (JR.i64 (- (jm_maxMemory_0 (Runtime.jm_getRuntime_0)) l_memoryUsed)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "Memory" "org.allbinary.system")

