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
;;;; package org.allbinary.game.configuration.event

(defclass GameFeatureListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote GameFeatureListenerInterface) (quote (EventListenerInterface )))

(defun GameFeatureListenerInterface.jnew_0 ()
  (let ((this (make-instance 'GameFeatureListenerInterface)))
    (GameFeatureListenerInterface.jinit_0 this)
    this))

(defun GameFeatureListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onGameFeatureChange_1) (cl-defgeneric jm_onGameFeatureChange_1 (this p1)))
(cl-defmethod jm_onGameFeatureChange_1 ((this GameFeatureListenerInterface) l_gameFeatureEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onGameFeatureChange")))
(JR.inheritStatics "GameFeatureListenerInterface" "EventListenerInterface")


(JR.classPackage "GameFeatureListenerInterface" "org.allbinary.game.configuration.event")

