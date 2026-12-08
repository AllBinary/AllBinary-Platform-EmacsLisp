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
;;;; package org.allbinary.logic.io

(defclass OutputTypeData (JObject)
  ((f_NAME :initform nil)))

(defvar OutputTypeData.jcell_instance :jnone)
(defun OutputTypeData.jstatic_instance ()
  (when (eq OutputTypeData.jcell_instance :jnone) (setq OutputTypeData.jcell_instance nil) (setq OutputTypeData.jcell_instance (OutputTypeData.jnew_0)))
  OutputTypeData.jcell_instance)
(defun OutputTypeData.jset_instance (value) (setq OutputTypeData.jcell_instance value))
(gv-define-simple-setter OutputTypeData.jstatic_instance OutputTypeData.jset_instance)

    
(defun OutputTypeData.jnew_0 ()
  (let ((this (make-instance 'OutputTypeData)))
    (OutputTypeData.jinit_0 this)
    this))

(defun OutputTypeData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "OUTPUT_TYPE_NAME")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun OutputTypeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OutputTypeData.jstatic_instance)))))


(JR.classPackage "OutputTypeData" "org.allbinary.logic.io")

