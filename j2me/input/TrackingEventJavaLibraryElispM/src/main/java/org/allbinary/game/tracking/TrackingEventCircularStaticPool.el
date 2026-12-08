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

(defclass TrackingEventCircularStaticPool (JObject)
  ((f_EVENT_POOL :initform nil)))

(defvar TrackingEventCircularStaticPool.jcell_instance :jnone)
(defun TrackingEventCircularStaticPool.jstatic_instance ()
  (when (eq TrackingEventCircularStaticPool.jcell_instance :jnone) (setq TrackingEventCircularStaticPool.jcell_instance nil) (setq TrackingEventCircularStaticPool.jcell_instance (TrackingEventCircularStaticPool.jnew_0)))
  TrackingEventCircularStaticPool.jcell_instance)
(defun TrackingEventCircularStaticPool.jset_instance (value) (setq TrackingEventCircularStaticPool.jcell_instance value))
(gv-define-simple-setter TrackingEventCircularStaticPool.jstatic_instance TrackingEventCircularStaticPool.jset_instance)

(defun TrackingEventCircularStaticPool.jnew_0 ()
  (let ((this (make-instance 'TrackingEventCircularStaticPool)))
    (TrackingEventCircularStaticPool.jinit_0 this)
    this))

(defun TrackingEventCircularStaticPool.jinit_0 (this)
    (setf (slot-value this 'f_EVENT_POOL) (AllBinaryEventCircularPool.jnew_1 20))
  this)

    
(defun TrackingEventCircularStaticPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackingEventCircularStaticPool.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this TrackingEventCircularStaticPool))
  (let ()
    (cl-block jreturn
        (jm_initAllBinaryEventCircularPool_1 (JR.lexicalField this 'f_EVENT_POOL) (TrackingEventFactory.jnew_0)))))

    
(unless (fboundp 'jm_getNextInstance_1) (cl-defgeneric jm_getNextInstance_1 (this p1)))
(cl-defmethod jm_getNextInstance_1 ((this TrackingEventCircularStaticPool) l_layerInterface)
  (let (l_trackingEvent)
    (cl-block jreturn
        (setf l_trackingEvent (jm_getNextInstance_0 (JR.lexicalField this 'f_EVENT_POOL)))
        (jm_setLayerInterfaceForCircularStaticPool_1 l_trackingEvent l_layerInterface)
        (cl-return-from jreturn l_trackingEvent))))


(JR.classPackage "TrackingEventCircularStaticPool" "org.allbinary.game.tracking")

