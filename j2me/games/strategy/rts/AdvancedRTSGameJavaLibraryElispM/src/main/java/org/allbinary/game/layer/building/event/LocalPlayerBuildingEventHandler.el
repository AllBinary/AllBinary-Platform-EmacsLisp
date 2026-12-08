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
;;;; package org.allbinary.game.layer.building.event

(defclass LocalPlayerBuildingEventHandler (BasicEventHandler)
  ())

(defvar LocalPlayerBuildingEventHandler.jcell_eventHandler :jnone)
(defun LocalPlayerBuildingEventHandler.jstatic_eventHandler ()
  (when (eq LocalPlayerBuildingEventHandler.jcell_eventHandler :jnone) (setq LocalPlayerBuildingEventHandler.jcell_eventHandler nil) (setq LocalPlayerBuildingEventHandler.jcell_eventHandler (LocalPlayerBuildingEventHandler.jnew_0)))
  LocalPlayerBuildingEventHandler.jcell_eventHandler)
(defun LocalPlayerBuildingEventHandler.jset_eventHandler (value) (setq LocalPlayerBuildingEventHandler.jcell_eventHandler value))
(gv-define-simple-setter LocalPlayerBuildingEventHandler.jstatic_eventHandler LocalPlayerBuildingEventHandler.jset_eventHandler)

    
(defun LocalPlayerBuildingEventHandler.jnew_0 ()
  (let ((this (make-instance 'LocalPlayerBuildingEventHandler)))
    (LocalPlayerBuildingEventHandler.jinit_0 this)
    this))

(defun LocalPlayerBuildingEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LocalPlayerBuildingEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LocalPlayerBuildingEventHandler.jstatic_eventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this LocalPlayerBuildingEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_buildingEventListenerInterface)
    (cl-block jreturn
        (setf l_buildingEventListenerInterface l_eventListenerInterface)
        (jm_onBuildingEvent_1 l_buildingEventListenerInterface l_eventObject)))))
(JR.inheritStatics "LocalPlayerBuildingEventHandler" "BasicEventHandler")


(JR.classPackage "LocalPlayerBuildingEventHandler" "org.allbinary.game.layer.building.event")

