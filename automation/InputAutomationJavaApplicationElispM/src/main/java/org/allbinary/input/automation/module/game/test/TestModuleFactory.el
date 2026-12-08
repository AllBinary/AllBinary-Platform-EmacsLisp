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
;;;; package org.allbinary.input.automation.module.game.test

(defclass TestModuleFactory (AbstractInputAutomationFactory)
  ((f_blankModuleConfigurationJPanel :initform nil)))

(defvar TestModuleFactory.jcell_NAME :jnone)
(defun TestModuleFactory.jstatic_NAME ()
  (when (eq TestModuleFactory.jcell_NAME :jnone) (setq TestModuleFactory.jcell_NAME nil) (setq TestModuleFactory.jcell_NAME (JR.concat "Test New Game" (InputAutomationModuleData.jstatic_MODULE_NAME_END))))
  TestModuleFactory.jcell_NAME)
(defun TestModuleFactory.jset_NAME (value) (setq TestModuleFactory.jcell_NAME value))
(gv-define-simple-setter TestModuleFactory.jstatic_NAME TestModuleFactory.jset_NAME)

    
(defun TestModuleFactory.jnew_0 ()
  (let ((this (make-instance 'TestModuleFactory)))
    (TestModuleFactory.jinit_0 this)
    this))

(defun TestModuleFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractInputAutomationFactory" 2 this (TestModuleFactory.jstatic_NAME) (BlankModuleConfigurationJPanel.jnew_0))
     nil)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TestModuleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TestModuleFactory.jstatic_NAME)))))

    
(unless (fboundp 'jm_getConfigurationJPanel_0) (cl-defgeneric jm_getConfigurationJPanel_0 (this)))
(cl-defmethod jm_getConfigurationJPanel_0 ((this TestModuleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_blankModuleConfigurationJPanel)))))

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this TestModuleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "TestModuleFactory" "AbstractInputAutomationFactory")


(JR.classPackage "TestModuleFactory" "org.allbinary.input.automation.module.game.test")

