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
;;;; package org.allbinary.input.automation.module.generic

(defclass GenericModuleFactory (AbstractInputAutomationFactory)
  ())

(defvar GenericModuleFactory.jcell_NAME :jnone)
(defun GenericModuleFactory.jstatic_NAME ()
  (when (eq GenericModuleFactory.jcell_NAME :jnone) (setq GenericModuleFactory.jcell_NAME nil) (setq GenericModuleFactory.jcell_NAME (JR.concat "Generic" (InputAutomationModuleData.jstatic_MODULE_NAME_END))))
  GenericModuleFactory.jcell_NAME)
(defun GenericModuleFactory.jset_NAME (value) (setq GenericModuleFactory.jcell_NAME value))
(gv-define-simple-setter GenericModuleFactory.jstatic_NAME GenericModuleFactory.jset_NAME)

    
(defun GenericModuleFactory.jnew_0 ()
  (let ((this (make-instance 'GenericModuleFactory)))
    (GenericModuleFactory.jinit_0 this)
    this))

(defun GenericModuleFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractInputAutomationFactory" 2 this (GenericModuleFactory.jstatic_NAME) (GenericModuleConfigurationJPanel.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this GenericModuleFactory))
  (let (l_genericProfile l_inputAutomationActionInterface)
    (cl-block jreturn
        (setf l_genericProfile (jm_getSelectedGenericProfile_0 (jm_getConfigurationJPanel_0 this)))
        (setf l_inputAutomationActionInterface (GenericInputAutomationAction.jnew_0))
        (cl-return-from jreturn (GenericInputAutomationWorker.jnew_4 l_inputAutomationActionInterface l_genericProfile (NoMotionRectangleConstraints.jnew_0) (NoImageComparatorConstraints.jnew_0))))))
(JR.inheritStatics "GenericModuleFactory" "AbstractInputAutomationFactory")


(JR.classPackage "GenericModuleFactory" "org.allbinary.input.automation.module.generic")

