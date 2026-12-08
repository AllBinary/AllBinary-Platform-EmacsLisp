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
;;;; package org.allbinary.game.midlet

(defclass DemoGameMidletEventListener (JObject)
  ())

(JR.registerInterfaces (quote DemoGameMidletEventListener) (quote (EventListenerInterface )))

(defun DemoGameMidletEventListener.jnew_0 ()
  (let ((this (make-instance 'DemoGameMidletEventListener)))
    (DemoGameMidletEventListener.jinit_0 this)
    this))

(defun DemoGameMidletEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onDemoStart_0) (cl-defgeneric jm_onDemoStart_0 (this)))
(cl-defmethod jm_onDemoStart_0 ((this DemoGameMidletEventListener))
  (JR.throw (JR.newException "AbstractMethodError" "onDemoStart")))

    
(unless (fboundp 'jm_onGameStart_0) (cl-defgeneric jm_onGameStart_0 (this)))
(cl-defmethod jm_onGameStart_0 ((this DemoGameMidletEventListener))
  (JR.throw (JR.newException "AbstractMethodError" "onGameStart")))

    
(unless (fboundp 'jm_onDemoGameMidletEvent_1) (cl-defgeneric jm_onDemoGameMidletEvent_1 (this p1)))
(cl-defmethod jm_onDemoGameMidletEvent_1 ((this DemoGameMidletEventListener) l_demoGameMidletEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onDemoGameMidletEvent")))
(JR.inheritStatics "DemoGameMidletEventListener" "EventListenerInterface")


(JR.classPackage "DemoGameMidletEventListener" "org.allbinary.game.midlet")

