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
;;;; package org.allbinary.logic.visual.transform.info

(defclass CustomTransformInfo (TransformInfo)
  ())

(JR.registerInterfaces (quote CustomTransformInfo) (quote (TransformInfoInterface )))

    
(defun CustomTransformInfo.jnew_8 (l_outputTypeName l_inputOutputTypeName l_inputOutputTypeFile l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)
  (let ((this (make-instance 'CustomTransformInfo)))
    (CustomTransformInfo.jinit_8 this l_outputTypeName l_inputOutputTypeName l_inputOutputTypeFile l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)
    this))

(defun CustomTransformInfo.jinit_8 (this l_outputTypeName l_inputOutputTypeName l_inputOutputTypeFile l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)
  (JR.superInit "TransformInfo" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)
(JR.inheritStatics "CustomTransformInfo" "TransformInfo")
(JR.inheritStatics "CustomTransformInfo" "TransformInfoInterface")


(JR.classPackage "CustomTransformInfo" "org.allbinary.logic.visual.transform.info")

