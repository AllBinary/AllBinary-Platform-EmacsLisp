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
;;;; package org.allbinary.graphics.j2me

(defclass StatusFactory (JObject)
  ((f_logUtil :initform nil)
   (f_SETSTATUS :initform nil)
   (f_STATUS_LABEL :initform nil)))

(defvar StatusFactory.jcell_instance :jnone)
(defun StatusFactory.jstatic_instance ()
  (when (eq StatusFactory.jcell_instance :jnone) (setq StatusFactory.jcell_instance nil) (setq StatusFactory.jcell_instance (StatusFactory.jnew_0)))
  StatusFactory.jcell_instance)
(defun StatusFactory.jset_instance (value) (setq StatusFactory.jcell_instance value))
(gv-define-simple-setter StatusFactory.jstatic_instance StatusFactory.jset_instance)

(defun StatusFactory.jnew_0 ()
  (let ((this (make-instance 'StatusFactory)))
    (StatusFactory.jinit_0 this)
    this))

(defun StatusFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SETSTATUS) "setStatus")
    (setf (slot-value this 'f_STATUS_LABEL) "Status: ")
  this)

    
(defun StatusFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StatusFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setStatusNoLog_1) (cl-defgeneric jm_setStatusNoLog_1 (this p1)))
(cl-defmethod jm_setStatusNoLog_1 ((this StatusFactory) l_status)
  (let ()
    (cl-block jreturn
        (jm_setText_1 (MyFrame.jstatic_statusJLabel) l_status))))

    
(unless (fboundp 'jm_setStatus_1) (cl-defgeneric jm_setStatus_1 (this p1)))
(cl-defmethod jm_setStatus_1 ((this StatusFactory) l_status)
  (let ()
    (cl-block jreturn
        (jm_setStatusNoLog_1 this l_status)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_STATUS_LABEL) l_status) this (JR.lexicalField this 'f_SETSTATUS)))))


(JR.classPackage "StatusFactory" "org.allbinary.graphics.j2me")

