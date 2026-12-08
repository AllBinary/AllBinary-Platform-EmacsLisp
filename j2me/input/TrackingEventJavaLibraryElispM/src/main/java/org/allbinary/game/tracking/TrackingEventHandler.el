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
;;;; package org.allbinary.game.tracking

(defclass TrackingEventHandler (BasicEventHandler)
  ())

(defvar TrackingEventHandler.jcell_instance :jnone)
(defun TrackingEventHandler.jstatic_instance ()
  (when (eq TrackingEventHandler.jcell_instance :jnone) (setq TrackingEventHandler.jcell_instance nil) (setq TrackingEventHandler.jcell_instance (TrackingEventHandler.jnew_0)))
  TrackingEventHandler.jcell_instance)
(defun TrackingEventHandler.jset_instance (value) (setq TrackingEventHandler.jcell_instance value))
(gv-define-simple-setter TrackingEventHandler.jstatic_instance TrackingEventHandler.jset_instance)

    
(defun TrackingEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackingEventHandler.jstatic_instance)))))

    
(defun TrackingEventHandler.jnew_0 ()
  (let ((this (make-instance 'TrackingEventHandler)))
    (TrackingEventHandler.jinit_0 this)
    this))

(defun TrackingEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this TrackingEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_trackingEventListenerInterface)
    (cl-block jreturn
        (setf l_trackingEventListenerInterface l_eventListenerInterface)
        (jm_onMovement_1 l_trackingEventListenerInterface l_eventObject)))))
(JR.inheritStatics "TrackingEventHandler" "BasicEventHandler")


(JR.classPackage "TrackingEventHandler" "org.allbinary.game.tracking")

