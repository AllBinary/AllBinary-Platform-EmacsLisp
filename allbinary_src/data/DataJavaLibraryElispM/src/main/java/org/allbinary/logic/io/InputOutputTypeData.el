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

(defclass InputOutputTypeData (JObject)
  ((f_NAME :initform nil)
   (f_FILE :initform nil)
   (f_RESPONSE :initform nil)
   (f_DB :initform nil)
   (f_JSP :initform nil)
   (f_JSP_FRAGMENT :initform nil)
   (f_PHP :initform nil)
   (f_ASP :initform nil)
   (f_PL :initform nil)
   (f_DEFAULT :initform nil)
   (f_DEFAULT_FRAGMENT :initform nil)))

(defvar InputOutputTypeData.jcell_instance :jnone)
(defun InputOutputTypeData.jstatic_instance ()
  (when (eq InputOutputTypeData.jcell_instance :jnone) (setq InputOutputTypeData.jcell_instance nil) (setq InputOutputTypeData.jcell_instance (InputOutputTypeData.jnew_0)))
  InputOutputTypeData.jcell_instance)
(defun InputOutputTypeData.jset_instance (value) (setq InputOutputTypeData.jcell_instance value))
(gv-define-simple-setter InputOutputTypeData.jstatic_instance InputOutputTypeData.jset_instance)

    
(defun InputOutputTypeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputOutputTypeData.jstatic_instance)))))

    
(defun InputOutputTypeData.jnew_0 ()
  (let ((this (make-instance 'InputOutputTypeData)))
    (InputOutputTypeData.jinit_0 this)
    this))

(defun InputOutputTypeData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "INPUT_OUTPUT_TYPE_NAME")
    (setf (slot-value this 'f_FILE) "INPUT_OUTPUT_TYPE_FILE")
    (setf (slot-value this 'f_RESPONSE) "INPUT_OUTPUT_TYPE_RESPONSE")
    (setf (slot-value this 'f_DB) "INPUT_OUTPUT_TYPE_DB")
    (setf (slot-value this 'f_JSP) "jsp")
    (setf (slot-value this 'f_JSP_FRAGMENT) "jspf")
    (setf (slot-value this 'f_PHP) "php")
    (setf (slot-value this 'f_ASP) "asp")
    (setf (slot-value this 'f_PL) "pl")
    (setf (slot-value this 'f_DEFAULT) (JR.lexicalField this 'f_JSP))
    (setf (slot-value this 'f_DEFAULT_FRAGMENT) (JR.lexicalField this 'f_JSP_FRAGMENT))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "InputOutputTypeData" "org.allbinary.logic.io")

