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
;;;; package org.allbinary.game.terrain

(defclass TerrainEventCircularStaticPool (JObject)
  ((f_EVENT_POOL :initform nil)))

(defvar TerrainEventCircularStaticPool.jcell_instance :jnone)
(defun TerrainEventCircularStaticPool.jstatic_instance ()
  (when (eq TerrainEventCircularStaticPool.jcell_instance :jnone) (setq TerrainEventCircularStaticPool.jcell_instance nil) (setq TerrainEventCircularStaticPool.jcell_instance (TerrainEventCircularStaticPool.jnew_0)))
  TerrainEventCircularStaticPool.jcell_instance)
(defun TerrainEventCircularStaticPool.jset_instance (value) (setq TerrainEventCircularStaticPool.jcell_instance value))
(gv-define-simple-setter TerrainEventCircularStaticPool.jstatic_instance TerrainEventCircularStaticPool.jset_instance)

(defun TerrainEventCircularStaticPool.jnew_0 ()
  (let ((this (make-instance 'TerrainEventCircularStaticPool)))
    (TerrainEventCircularStaticPool.jinit_0 this)
    this))

(defun TerrainEventCircularStaticPool.jinit_0 (this)
    (setf (slot-value this 'f_EVENT_POOL) (AllBinaryEventCircularPool.jnew_1 20))
  this)

    
(defun TerrainEventCircularStaticPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TerrainEventCircularStaticPool.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this TerrainEventCircularStaticPool))
  (let ()
    (cl-block jreturn
        (jm_initAllBinaryEventCircularPool_1 (JR.lexicalField this 'f_EVENT_POOL) (TerrainEventFactory.jnew_0)))))

    
(unless (fboundp 'jm_getNext_1) (cl-defgeneric jm_getNext_1 (this p1)))
(cl-defmethod jm_getNext_1 ((this TerrainEventCircularStaticPool) l_basicTerrainInfo)
  (let (l_trackingEvent)
    (cl-block jreturn
        (setf l_trackingEvent (jm_getNextInstance_0 (JR.lexicalField this 'f_EVENT_POOL)))
        (jm_setBasicTerrainInfoForCircularStaticPool_1 l_trackingEvent l_basicTerrainInfo)
        (cl-return-from jreturn l_trackingEvent))))


(JR.classPackage "TerrainEventCircularStaticPool" "org.allbinary.game.terrain")

