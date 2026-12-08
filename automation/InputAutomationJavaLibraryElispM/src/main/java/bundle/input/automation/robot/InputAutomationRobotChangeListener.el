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
;;;; package bundle.input.automation.robot

(defclass InputAutomationRobotChangeListener (JObject)
  ())

(defun InputAutomationRobotChangeListener.jnew_0 ()
  (let ((this (make-instance 'InputAutomationRobotChangeListener)))
    (InputAutomationRobotChangeListener.jinit_0 this)
    this))

(defun InputAutomationRobotChangeListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onAdd_1) (cl-defgeneric jm_onAdd_1 (this p1)))
(cl-defmethod jm_onAdd_1 ((this InputAutomationRobotChangeListener) l_inputAutomationRobotChangeEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onAdd")))

    
(unless (fboundp 'jm_onRemove_1) (cl-defgeneric jm_onRemove_1 (this p1)))
(cl-defmethod jm_onRemove_1 ((this InputAutomationRobotChangeListener) l_inputAutomationRobotChangeEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onRemove")))


(JR.classPackage "InputAutomationRobotChangeListener" "bundle.input.automation.robot")

