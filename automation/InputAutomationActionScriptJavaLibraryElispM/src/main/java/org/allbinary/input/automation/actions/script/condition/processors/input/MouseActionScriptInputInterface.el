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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass MouseActionScriptInputInterface (JObject)
  ())

(JR.registerInterfaces (quote MouseActionScriptInputInterface) (quote (ProfileActionScriptInputInterface )))

(defun MouseActionScriptInputInterface.jnew_0 ()
  (let ((this (make-instance 'MouseActionScriptInputInterface)))
    (MouseActionScriptInputInterface.jinit_0 this)
    this))

(defun MouseActionScriptInputInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this MouseActionScriptInputInterface) l_point)
  (JR.throw (JR.newException "AbstractMethodError" "setPoint")))

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this MouseActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPoint")))

    
(unless (fboundp 'jm_getButtonClicks_0) (cl-defgeneric jm_getButtonClicks_0 (this)))
(cl-defmethod jm_getButtonClicks_0 ((this MouseActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getButtonClicks")))

    
(unless (fboundp 'jm_setButtonClicks_1) (cl-defgeneric jm_setButtonClicks_1 (this p1)))
(cl-defmethod jm_setButtonClicks_1 ((this MouseActionScriptInputInterface) l_buttons)
  (JR.throw (JR.newException "AbstractMethodError" "setButtonClicks")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this MouseActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))
(JR.inheritStatics "MouseActionScriptInputInterface" "ProfileActionScriptInputInterface")


(JR.classPackage "MouseActionScriptInputInterface" "org.allbinary.input.automation.actions.script.condition.processors.input")

