;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.capital.event

(defclass CapitalEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote CapitalEventListenerInterface) (quote (EventListenerInterface )))

(defun CapitalEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'CapitalEventListenerInterface)))
    (CapitalEventListenerInterface.jinit_0 this)
    this))

(defun CapitalEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onCapitalChangeEvent_1) (cl-defgeneric jm_onCapitalChangeEvent_1 (this p1)))
(cl-defmethod jm_onCapitalChangeEvent_1 ((this CapitalEventListenerInterface) l_event)
  (JR.throw (JR.newException "AbstractMethodError" "onCapitalChangeEvent")))
(JR.inheritStatics "CapitalEventListenerInterface" "EventListenerInterface")


(JR.classPackage "CapitalEventListenerInterface" "org.allbinary.game.layer.capital.event")

