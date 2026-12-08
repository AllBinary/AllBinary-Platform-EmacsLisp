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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(defclass BasicGenerator (TransformInfoObjectConfigGenerator)
  ((f_logUtil :initform nil)))

    
(defun BasicGenerator.jnew_0 ()
  (let ((this (make-instance 'BasicGenerator)))
    (BasicGenerator.jinit_0 this)
    this))

(defun BasicGenerator.jinit_0 (this)
  (JR.superInit "TransformInfoObjectConfigGenerator" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this BasicGenerator) l_input)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
        (cl-return-from jreturn l_input))))
(JR.inheritStatics "BasicGenerator" "TransformInfoObjectConfigGenerator")


(JR.classPackage "BasicGenerator" "org.allbinary.logic.visual.transform.info.objectConfig.generator")

