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
;;;; package org.allbinary.logic.io.path

(defclass AbFilePath (AbPath)
  ())

    
(defun AbFilePath.jnew_1 (l_aPath)
  (let ((this (make-instance 'AbFilePath)))
    (AbFilePath.jinit_1 this l_aPath)
    this))

(defun AbFilePath.jinit_1 (this l_aPath)
  (let (l_pathData l_abPathUtil)
    (cl-block jreturn
        (progn (JR.superInit "AbPath" 2 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (setf l_pathData (AbPathData.jm_getInstance_0))
        (setf l_abPathUtil (PathUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_schema) (jm_getSchema_1 this l_aPath))
        (jm_setName_1 this (jm_getNameFromPath_1 l_pathData l_aPath))
        (jm_setPath_1 this (jm_adjust_1 l_abPathUtil (jm_getPathFromPath_1 this (JR.toString (jm_removeNameFromPath_1 l_abPathUtil l_aPath)))))))
  this)
(JR.inheritStatics "AbFilePath" "AbPath")


(JR.classPackage "AbFilePath" "org.allbinary.logic.io.path")

