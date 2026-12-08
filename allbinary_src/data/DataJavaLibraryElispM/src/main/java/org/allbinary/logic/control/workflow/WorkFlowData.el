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
;;;; package org.allbinary.logic.control.workflow

(defclass WorkFlowData (JObject)
  ((f_WORKFLOWS :initform nil)
   (f_WORKFLOW :initform nil)
   (f_NAME :initform nil)
   (f_DATA :initform nil)))

(defvar WorkFlowData.jcell_instance :jnone)
(defun WorkFlowData.jstatic_instance ()
  (when (eq WorkFlowData.jcell_instance :jnone) (setq WorkFlowData.jcell_instance nil) (setq WorkFlowData.jcell_instance (WorkFlowData.jnew_0)))
  WorkFlowData.jcell_instance)
(defun WorkFlowData.jset_instance (value) (setq WorkFlowData.jcell_instance value))
(gv-define-simple-setter WorkFlowData.jstatic_instance WorkFlowData.jset_instance)

    
(defun WorkFlowData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WorkFlowData.jstatic_instance)))))

    
(defun WorkFlowData.jnew_0 ()
  (let ((this (make-instance 'WorkFlowData)))
    (WorkFlowData.jinit_0 this)
    this))

(defun WorkFlowData.jinit_0 (this)
    (setf (slot-value this 'f_WORKFLOWS) "WORKFLOWS")
    (setf (slot-value this 'f_WORKFLOW) "WORKFLOW")
    (setf (slot-value this 'f_NAME) "WORKFLOW_NAME")
    (setf (slot-value this 'f_DATA) "WORKFLOW_DATA")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "WorkFlowData" "org.allbinary.logic.control.workflow")

