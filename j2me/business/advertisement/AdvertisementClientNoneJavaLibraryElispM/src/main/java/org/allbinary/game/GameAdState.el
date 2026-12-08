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
;;;; package org.allbinary.game

(defclass GameAdState (GameAdStateBase)
  ())

(JR.registerInterfaces (quote GameAdState) (quote (VirtualKeyboardEventListenerInterface )))

    
(defun GameAdState.jnew_1 (l_adConfiguration)
  (let ((this (make-instance 'GameAdState)))
    (GameAdState.jinit_1 this l_adConfiguration)
    this))

(defun GameAdState.jinit_1 (this l_adConfiguration)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameAdStateBase" 1 this l_adConfiguration) nil)
        (jm_addListenerInterface_1 (VirtualKeyboardEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_onVirtualKeyboardEvent_1) (cl-defgeneric jm_onVirtualKeyboardEvent_1 (this p1)))
(cl-defmethod jm_onVirtualKeyboardEvent_1 ((this GameAdState) l_virtualKeyboardEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameAdState) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote GameAdStateBase) (function jm_onEvent_1) this l_eventObject)))))
(JR.inheritStatics "GameAdState" "GameAdStateBase")
(JR.inheritStatics "GameAdState" "VirtualKeyboardEventListenerInterface")


(JR.classPackage "GameAdState" "org.allbinary.game")

