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
;;;; package org.allbinary.input.automation.module

(defclass AbstractInputAutomationFactory (InputAutomationModuleFactoryInterface)
  ((f_name :initform nil)
   (f_jPanel :initform nil)
   (f_helpSet :initform nil)))

    
(defun AbstractInputAutomationFactory.jnew_3 (l_name l_jPanel l_helpSet)
  (let ((this (make-instance 'AbstractInputAutomationFactory)))
    (AbstractInputAutomationFactory.jinit_3 this l_name l_jPanel l_helpSet)
    this))

(defun AbstractInputAutomationFactory.jinit_3 (this l_name l_jPanel l_helpSet)
  (JR.superInit "InputAutomationModuleFactoryInterface" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_jPanel) l_jPanel)
        (setf (JR.lexicalField this 'f_helpSet) l_helpSet)))
  this)

    
(defun AbstractInputAutomationFactory.jnew_2 (l_name l_jPanel)
  (let ((this (make-instance 'AbstractInputAutomationFactory)))
    (AbstractInputAutomationFactory.jinit_2 this l_name l_jPanel)
    this))

(defun AbstractInputAutomationFactory.jinit_2 (this l_name l_jPanel)
  (JR.superInit "InputAutomationModuleFactoryInterface" 0 this)
    
    
    
  (let (l_url)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_jPanel) l_jPanel)
        (setf l_url (jm_getResource_1 (JR.className this) "/help/Help.hs"))
        (setf (JR.lexicalField this 'f_helpSet) (jm_getHelpSet_1 (JavaHelpUtil.jm_getInstance_0) l_url))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AbstractInputAutomationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getConfigurationJPanel_0) (cl-defgeneric jm_getConfigurationJPanel_0 (this)))
(cl-defmethod jm_getConfigurationJPanel_0 ((this AbstractInputAutomationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_jPanel)))))

    
(unless (fboundp 'jm_getHelpSet_0) (cl-defgeneric jm_getHelpSet_0 (this)))
(cl-defmethod jm_getHelpSet_0 ((this AbstractInputAutomationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_helpSet)))))
(JR.inheritStatics "AbstractInputAutomationFactory" "InputAutomationModuleFactoryInterface")


(JR.classPackage "AbstractInputAutomationFactory" "org.allbinary.input.automation.module")

