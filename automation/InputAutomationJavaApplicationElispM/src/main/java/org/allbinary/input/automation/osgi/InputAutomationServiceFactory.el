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
;;;; package org.allbinary.input.automation.osgi

(defclass InputAutomationServiceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote InputAutomationServiceFactory) (quote (ServiceFactory )))

(defvar InputAutomationServiceFactory.jcell_inputAutomationServiceFactory :jnone)
(defun InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory ()
  (when (eq InputAutomationServiceFactory.jcell_inputAutomationServiceFactory :jnone) (setq InputAutomationServiceFactory.jcell_inputAutomationServiceFactory nil) (setq InputAutomationServiceFactory.jcell_inputAutomationServiceFactory (InputAutomationServiceFactory.jnew_0)))
  InputAutomationServiceFactory.jcell_inputAutomationServiceFactory)
(defun InputAutomationServiceFactory.jset_inputAutomationServiceFactory (value) (setq InputAutomationServiceFactory.jcell_inputAutomationServiceFactory value))
(gv-define-simple-setter InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory InputAutomationServiceFactory.jset_inputAutomationServiceFactory)

    
(defun InputAutomationServiceFactory.jnew_0 ()
  (let ((this (make-instance 'InputAutomationServiceFactory)))
    (InputAutomationServiceFactory.jinit_0 this)
    this))

(defun InputAutomationServiceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun InputAutomationServiceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputAutomationServiceFactory.jstatic_inputAutomationServiceFactory)))))

    
(unless (fboundp 'jm_getService_2) (cl-defgeneric jm_getService_2 (this p1 p2)))
(cl-defmethod jm_getService_2 ((this InputAutomationServiceFactory) l_bundle l_registration)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getService")
        (cl-return-from jreturn (InputAutomationJFrame.jm_getInstance_0)))))

    
(unless (fboundp 'jm_ungetService_3) (cl-defgeneric jm_ungetService_3 (this p1 p2 p3)))
(cl-defmethod jm_ungetService_3 ((this InputAutomationServiceFactory) l_bundle l_registration l_service)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "InputAutomationServiceFactory" "ServiceFactory")


(JR.classPackage "InputAutomationServiceFactory" "org.allbinary.input.automation.osgi")

