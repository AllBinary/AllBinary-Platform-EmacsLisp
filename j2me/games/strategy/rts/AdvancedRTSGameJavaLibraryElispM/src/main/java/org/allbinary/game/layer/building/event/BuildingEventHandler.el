;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.building.event

(defclass BuildingEventHandler (BasicEventHandler)
  ())

(defvar BuildingEventHandler.jcell_eventHandler :jnone)
(defun BuildingEventHandler.jstatic_eventHandler ()
  (when (eq BuildingEventHandler.jcell_eventHandler :jnone) (setq BuildingEventHandler.jcell_eventHandler nil) (setq BuildingEventHandler.jcell_eventHandler (BuildingEventHandler.jnew_0)))
  BuildingEventHandler.jcell_eventHandler)
(defun BuildingEventHandler.jset_eventHandler (value) (setq BuildingEventHandler.jcell_eventHandler value))
(gv-define-simple-setter BuildingEventHandler.jstatic_eventHandler BuildingEventHandler.jset_eventHandler)

    
(defun BuildingEventHandler.jnew_0 ()
  (let ((this (make-instance 'BuildingEventHandler)))
    (BuildingEventHandler.jinit_0 this)
    this))

(defun BuildingEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BuildingEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BuildingEventHandler.jstatic_eventHandler)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this BuildingEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_buildingEventListenerInterface)
    (cl-block jreturn
        (setf l_buildingEventListenerInterface l_eventListenerInterface)
        (jm_onBuildingEvent_1 l_buildingEventListenerInterface l_eventObject)))))
(JR.inheritStatics "BuildingEventHandler" "BasicEventHandler")


(JR.classPackage "BuildingEventHandler" "org.allbinary.game.layer.building.event")

