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
;;;; package org.allbinary.logic.visual.transform.template.customizer.bodies

(defclass BodyData (JObject)
  ((f_NAME :initform nil)
   (f_VIEWNAMEKEY :initform nil)
   (f_MIN :initform 0)))

(defvar BodyData.jcell_instance :jnone)
(defun BodyData.jstatic_instance ()
  (when (eq BodyData.jcell_instance :jnone) (setq BodyData.jcell_instance nil) (setq BodyData.jcell_instance (BodyData.jnew_0)))
  BodyData.jcell_instance)
(defun BodyData.jset_instance (value) (setq BodyData.jcell_instance value))
(gv-define-simple-setter BodyData.jstatic_instance BodyData.jset_instance)

    
(defun BodyData.jnew_0 ()
  (let ((this (make-instance 'BodyData)))
    (BodyData.jinit_0 this)
    this))

(defun BodyData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "BODY_NAME")
    (setf (slot-value this 'f_VIEWNAMEKEY) "Body")
    (setf (slot-value this 'f_MIN) 0)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BodyData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BodyData.jstatic_instance)))))


(JR.classPackage "BodyData" "org.allbinary.logic.visual.transform.template.customizer.bodies")

