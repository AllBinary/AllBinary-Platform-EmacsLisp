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
;;;; package org.allbinary.input.automation.module.game

(defclass BasicGameInputAutomationActionInterface (JObject)
  ())

(JR.registerInterfaces (quote BasicGameInputAutomationActionInterface) (quote (InputAutomationActionInterface )))

(defun BasicGameInputAutomationActionInterface.jnew_0 ()
  (let ((this (make-instance 'BasicGameInputAutomationActionInterface)))
    (BasicGameInputAutomationActionInterface.jinit_0 this)
    this))

(defun BasicGameInputAutomationActionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_attack_1) (cl-defgeneric jm_attack_1 (this p1)))
(cl-defmethod jm_attack_1 ((this BasicGameInputAutomationActionInterface) l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "attack")))

    
(unless (fboundp 'jm_target_1) (cl-defgeneric jm_target_1 (this p1)))
(cl-defmethod jm_target_1 ((this BasicGameInputAutomationActionInterface) l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "target")))
(JR.inheritStatics "BasicGameInputAutomationActionInterface" "InputAutomationActionInterface")


(JR.classPackage "BasicGameInputAutomationActionInterface" "org.allbinary.input.automation.module.game")

